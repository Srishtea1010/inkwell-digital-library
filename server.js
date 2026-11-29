require("dotenv").config();

const express = require("express");
const path = require("path");
const mysql = require("mysql2/promise");
const bcrypt = require("bcryptjs");
const session = require("express-session");
const Razorpay = require("razorpay");
const crypto = require("crypto");
const MySQLStore = require("express-mysql-session")(session);

const app = express();
const PORT = process.env.PORT || 3000;
// ======================================
// RAZORPAY CONFIGURATION
// ======================================

const razorpay = new Razorpay({
    key_id: process.env.RAZORPAY_KEY_ID,
    key_secret: process.env.RAZORPAY_KEY_SECRET
});

// ======================================
// MIDDLEWARE
// ======================================

app.use(express.json());
app.use(express.urlencoded({ extended: true }));


// ======================================
// MYSQL CONNECTION
// ======================================

const db = mysql.createPool({
    host: process.env.DB_HOST || "127.0.0.1",
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER || "root",
    password: process.env.DB_PASSWORD || "",
    database: process.env.DB_NAME || "inkwell",
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});


// ======================================
// SESSION STORAGE
// ======================================

const sessionStore = new MySQLStore({
    host: process.env.DB_HOST || "127.0.0.1",
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER || "root",
    password: process.env.DB_PASSWORD || "",
    database: process.env.DB_NAME || "inkwell",
    createDatabaseTable: true
});

app.use(session({
    name: "inkwell.sid",
    secret: process.env.SESSION_SECRET,
    store: sessionStore,
    resave: false,
    saveUninitialized: false,
    cookie: {
        httpOnly: true,
        secure: false,
        sameSite: "lax",
        maxAge: 24 * 60 * 60 * 1000
    }
}));


// ======================================
// AUTHENTICATION MIDDLEWARE
// ======================================

function requireAuth(req, res, next) {
    if (!req.session.user) {
        return res.status(401).json({
            success: false,
            message: "Please log in to access this page."
        });
    }

    next();
}


// ADMIN AUTHORIZATION MIDDLEWARE

function requireAdmin(req, res, next) {
    if (!req.session.user) {
        return res.status(401).json({
            success: false,
            message: "Please log in first."
        });
    }

    if (req.session.user.role !== "admin") {
        return res.status(403).json({
            success: false,
            message: "Administrator access required."
        });
    }

    next();
}

// ======================================
// CREATE RAZORPAY PAYMENT ORDER
// ======================================

app.post("/api/payments/create-order", requireAuth, async (req, res) => {
    try {
        const userId = req.session.user.id;
        const { item_type, item_id, plan } = req.body;

        let amount;
        let purchaseId = null;
        let subscriptionId = null;
        let finalItemType;
        let finalItemId = null;

        // ----------------------------------
        // SUBSCRIPTION PAYMENT
        // ----------------------------------

        if (plan) {

            if (!["monthly", "yearly"].includes(plan)) {
                return res.status(400).json({
                    success: false,
                    message: "Invalid subscription plan."
                });
            }

            amount = plan === "monthly" ? 149 : 999;
            finalItemType = "subscription";

            const [subscription] = await db.query(
                `INSERT INTO subscriptions
                (user_id, plan, amount, status)
                VALUES (?, ?, ?, 'pending')`,
                [userId, plan, amount]
            );

            subscriptionId = subscription.insertId;
        }

        // ----------------------------------
        // INDIVIDUAL BOOK / MANGA PURCHASE
        // ----------------------------------

        else {

            const allowedTypes = [
                "book",
                "manga_volume",
                "manga_chapter"
            ];

            if (!allowedTypes.includes(item_type) || !item_id) {
                return res.status(400).json({
                    success: false,
                    message: "Invalid purchase details."
                });
            }

            let result;

            if (item_type === "book") {
                [result] = await db.query(
                    "SELECT id, price FROM books WHERE id = ?",
                    [item_id]
                );
            }

            else if (item_type === "manga_volume") {
                [result] = await db.query(
                    "SELECT id, price FROM manga_volumes WHERE id = ?",
                    [item_id]
                );
            }

            else {
                [result] = await db.query(
                    "SELECT id, price FROM manga_chapters WHERE id = ?",
                    [item_id]
                );
            }

            if (!result.length) {
                return res.status(404).json({
                    success: false,
                    message: "The selected item was not found."
                });
            }

            amount = Number(result[0].price);

            if (!Number.isFinite(amount) || amount <= 0) {
                return res.status(400).json({
                    success: false,
                    message: "This item cannot be purchased at the current price."
                });
            }

            finalItemType = item_type;
            finalItemId = item_id;

            const [purchase] = await db.query(
                `INSERT INTO purchases
                (user_id, item_type, item_id, amount, payment_status)
                VALUES (?, ?, ?, ?, 'pending')`,
                [userId, item_type, item_id, amount]
            );

            purchaseId = purchase.insertId;
        }

        // ----------------------------------
        // CREATE RAZORPAY ORDER
        // ----------------------------------

        const receipt = `inkwell_${userId}_${Date.now()}`;

        const order = await razorpay.orders.create({
            amount: Math.round(amount * 100),
            currency: "INR",
            receipt,
            notes: {
                user_id: String(userId),
                item_type: finalItemType
            }
        });

        // ----------------------------------
        // SAVE PAYMENT TRANSACTION
        // ----------------------------------

        const [transaction] = await db.query(
            `INSERT INTO payment_transactions
            (
                user_id,
                purchase_id,
                subscription_id,
                item_type,
                item_id,
                amount,
                currency,
                razorpay_order_id,
                status
            )
            VALUES (?, ?, ?, ?, ?, ?, 'INR', ?, 'created')`,
            [
                userId,
                purchaseId,
                subscriptionId,
                finalItemType,
                finalItemId,
                amount,
                order.id
            ]
        );

        res.json({
            success: true,
            message: "Payment order created successfully.",
            order: {
                id: order.id,
                amount: order.amount,
                currency: order.currency
            },
            transaction_id: transaction.insertId,
            key_id: process.env.RAZORPAY_KEY_ID
        });

    } catch (error) {
        console.error("Payment order creation error:", error);

        res.status(500).json({
            success: false,
            message: "Unable to create payment order."
        });
    }
});
// ======================================
// VERIFY RAZORPAY PAYMENT
// ======================================

app.post("/api/payments/verify", requireAuth, async (req, res) => {

    const connection = await db.getConnection();

    try {

        const userId = req.session.user.id;

        const {
            razorpay_order_id,
            razorpay_payment_id,
            razorpay_signature
        } = req.body;

        if (
            !razorpay_order_id ||
            !razorpay_payment_id ||
            !razorpay_signature
        ) {
            return res.status(400).json({
                success: false,
                message: "Payment verification details are missing."
            });
        }

        // Find the transaction belonging to this user

        const [transactions] = await connection.query(
            `SELECT *
             FROM payment_transactions
             WHERE razorpay_order_id = ?
             AND user_id = ?
             LIMIT 1`,
            [razorpay_order_id, userId]
        );

        if (!transactions.length) {
            return res.status(404).json({
                success: false,
                message: "Payment transaction not found."
            });
        }

        const transaction = transactions[0];

        if (transaction.status === "paid") {
            return res.json({
                success: true,
                message: "Payment was already verified."
            });
        }

        // Generate expected Razorpay signature

        const expectedSignature = crypto
            .createHmac(
                "sha256",
                process.env.RAZORPAY_KEY_SECRET
            )
            .update(
                razorpay_order_id + "|" + razorpay_payment_id
            )
            .digest("hex");

        // Compare signatures securely

        const expectedBuffer = Buffer.from(expectedSignature);
        const receivedBuffer = Buffer.from(razorpay_signature);

        if (
            expectedBuffer.length !== receivedBuffer.length ||
            !crypto.timingSafeEqual(expectedBuffer, receivedBuffer)
        ) {
            return res.status(400).json({
                success: false,
                message: "Invalid payment signature."
            });
        }
        // Confirm payment directly with Razorpay

const payment = await razorpay.payments.fetch(
    razorpay_payment_id
);

if (
    payment.order_id !== razorpay_order_id ||
    payment.status !== "captured" ||
    Number(payment.amount) !== Math.round(Number(transaction.amount) * 100) ||
    payment.currency !== "INR"
) {
    return res.status(400).json({
        success: false,
        message: "Payment could not be confirmed."
    });
}

        // Begin database transaction

        await connection.beginTransaction();

        // Mark payment transaction as paid

        await connection.query(
            `UPDATE payment_transactions
             SET status = 'paid',
                 razorpay_payment_id = ?,
                 razorpay_signature = ?
             WHERE id = ?`,
            [
                razorpay_payment_id,
                razorpay_signature,
                transaction.id
            ]
        );

        // Complete individual purchase

        if (transaction.purchase_id) {

            await connection.query(
                `UPDATE purchases
                 SET payment_status = 'completed'
                 WHERE id = ?
                 AND user_id = ?`,
                [transaction.purchase_id, userId]
            );

        }

        // Activate subscription

        if (transaction.subscription_id) {

            const startDate = new Date();
            const expiryDate = new Date(startDate);

            if (transaction.item_type === "subscription") {

                const [subscriptions] = await connection.query(
                    `SELECT plan
                     FROM subscriptions
                     WHERE id = ?
                     AND user_id = ?`,
                    [transaction.subscription_id, userId]
                );

                if (!subscriptions.length) {
                    throw new Error("Subscription record not found.");
                }

                if (subscriptions[0].plan === "monthly") {
                    expiryDate.setMonth(expiryDate.getMonth() + 1);
                } else {
                    expiryDate.setFullYear(expiryDate.getFullYear() + 1);
                }

                await connection.query(
                    `UPDATE subscriptions
                     SET status = 'active',
                         started_at = ?,
                         expires_at = ?
                     WHERE id = ?
                     AND user_id = ?`,
                    [
                        startDate,
                        expiryDate,
                        transaction.subscription_id,
                        userId
                    ]
                );

            }
        }

        await connection.commit();

        res.json({
            success: true,
            message: "Payment verified successfully. Thank you!",
            payment_id: razorpay_payment_id
        });

    } catch (error) {

        await connection.rollback();

        console.error("Payment verification error:", error);

        res.status(500).json({
            success: false,
            message: "Payment verification failed."
        });

    } finally {

        connection.release();

    }

});

// ======================================
// PROTECTED DASHBOARD
// ======================================

app.get("/dashboard.html", requireAuth, (req, res) => {
    res.sendFile(path.join(__dirname, "public", "dashboard.html"));
});


// ======================================
// SERVE PUBLIC FILES
// ======================================

app.use(express.static(path.join(__dirname, "public")));


// ======================================
// HOMEPAGE
// ======================================

app.get("/", (req, res) => {
    res.sendFile(path.join(__dirname, "public", "index.html"));
});


// ======================================
// HEALTH CHECK
// ======================================

app.get("/api/health", async (req, res) => {
    try {
        await db.query("SELECT 1");

        res.json({
            success: true,
            message: "The server and database are connected!"
        });

    } catch (error) {
        console.error("Health check failed:", error.message);

        res.status(500).json({
            success: false,
            message: "Database connection failed."
        });
    }
});


// ======================================
// USER REGISTRATION
// ======================================

app.post("/api/auth/register", async (req, res) => {
    try {
        const { username, email, password } = req.body;

        if (!username || !email || !password) {
            return res.status(400).json({
                success: false,
                message: "Please fill in all required fields."
            });
        }

        const cleanUsername = username.trim();
        const cleanEmail = email.trim().toLowerCase();

        if (cleanUsername.length < 3 || cleanUsername.length > 50) {
            return res.status(400).json({
                success: false,
                message: "Username must be between 3 and 50 characters."
            });
        }

        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (cleanEmail.length > 150 || !emailPattern.test(cleanEmail)) {
            return res.status(400).json({
                success: false,
                message: "Please enter a valid email address."
            });
        }

        if (
            typeof password !== "string" ||
            password.length < 8 ||
            password.length > 72
        ) {
            return res.status(400).json({
                success: false,
                message: "Password must contain between 8 and 72 characters."
            });
        }

        const [existingUsers] = await db.query(
            "SELECT id FROM users WHERE email = ?",
            [cleanEmail]
        );

        if (existingUsers.length > 0) {
            return res.status(409).json({
                success: false,
                message: "An account with this email already exists."
            });
        }

        const passwordHash = await bcrypt.hash(password, 12);

        const [result] = await db.query(
            `INSERT INTO users (username, email, password_hash)
             VALUES (?, ?, ?)`,
            [cleanUsername, cleanEmail, passwordHash]
        );

        res.status(201).json({
            success: true,
            message: "Account created successfully!",
            userId: result.insertId
        });

    } catch (error) {
        console.error("REGISTRATION ERROR:", error.message);

        if (error.code === "ER_DUP_ENTRY") {
            return res.status(409).json({
                success: false,
                message: "An account with this email already exists."
            });
        }

        res.status(500).json({
            success: false,
            message: "Something went wrong during registration."
        });
    }
});


// ======================================
// USER LOGIN
// ======================================

app.post("/api/auth/login", async (req, res) => {
    try {
        const { email, password } = req.body;

        if (
            !email ||
            !password ||
            typeof email !== "string" ||
            typeof password !== "string"
        ) {
            return res.status(400).json({
                success: false,
                message: "Please enter your email and password."
            });
        }

        const cleanEmail = email.trim().toLowerCase();

        const [users] = await db.query(
            `SELECT id, username, email, password_hash, role
             FROM users
             WHERE email = ?`,
            [cleanEmail]
        );

        if (users.length === 0) {
            return res.status(401).json({
                success: false,
                message: "Invalid email or password."
            });
        }

        const user = users[0];

        const passwordMatches = await bcrypt.compare(
            password,
            user.password_hash
        );

        if (!passwordMatches) {
            return res.status(401).json({
                success: false,
                message: "Invalid email or password."
            });
        }

        req.session.regenerate((error) => {
            if (error) {
                console.error("SESSION ERROR:", error);

                return res.status(500).json({
                    success: false,
                    message: "Could not create login session."
                });
            }

            req.session.user = {
                id: user.id,
                username: user.username,
                email: user.email,
                role: user.role
            };

            req.session.save((saveError) => {
                if (saveError) {
                    console.error("SESSION SAVE ERROR:", saveError);

                    return res.status(500).json({
                        success: false,
                        message: "Could not save login session."
                    });
                }

                res.json({
                    success: true,
                    message: "Login successful!",
                    user: {
                        id: user.id,
                        username: user.username,
                        email: user.email,
                        role: user.role
                    }
                });
            });
        });

    } catch (error) {
        console.error("LOGIN ERROR:", error.message);

        res.status(500).json({
            success: false,
            message: "Something went wrong during login."
        });
    }
});


// ======================================
// ADMIN REGISTRATION
// ======================================

app.post("/api/admin/register", async (req, res) => {
    try {
        const { username, email, password, setupKey } = req.body;

        if (!username || !email || !password || !setupKey) {
            return res.status(400).json({
                success: false,
                message: "All fields are required."
            });
        }

        const cleanUsername = username.trim();
        const cleanEmail = email.trim().toLowerCase();

        if (cleanUsername.length < 3 || cleanUsername.length > 50) {
            return res.status(400).json({
                success: false,
                message: "Username must be between 3 and 50 characters."
            });
        }

        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (cleanEmail.length > 150 || !emailPattern.test(cleanEmail)) {
            return res.status(400).json({
                success: false,
                message: "Please enter a valid email address."
            });
        }

        if (
            typeof password !== "string" ||
            password.length < 8 ||
            password.length > 72
        ) {
            return res.status(400).json({
                success: false,
                message: "Password must contain between 8 and 72 characters."
            });
        }

        if (setupKey !== process.env.ADMIN_SETUP_KEY) {
            return res.status(403).json({
                success: false,
                message: "Invalid admin registration key."
            });
        }

        // Check whether an administrator already exists

        const [admins] = await db.query(
            "SELECT COUNT(*) AS total FROM users WHERE role = 'admin'"
        );

        if (admins[0].total > 0) {
            return res.status(403).json({
                success: false,
                message: "Admin registration is already closed."
            });
        }

        // Check existing email

        const [existingUsers] = await db.query(
            "SELECT id FROM users WHERE email = ?",
            [cleanEmail]
        );

        if (existingUsers.length > 0) {
            return res.status(409).json({
                success: false,
                message: "This email is already registered."
            });
        }

        // Hash administrator password

        const passwordHash = await bcrypt.hash(password, 12);

        // Create administrator account

        const [result] = await db.query(
            `INSERT INTO users (username, email, password_hash, role)
             VALUES (?, ?, ?, 'admin')`,
            [cleanUsername, cleanEmail, passwordHash]
        );

        res.status(201).json({
            success: true,
            message: "Administrator account created successfully!",
            adminId: result.insertId
        });

    } catch (error) {
        console.error("ADMIN REGISTRATION ERROR:", error);

        res.status(500).json({
            success: false,
            message: "Something went wrong during admin registration."
        });
    }
});


// ======================================
// CURRENT LOGGED-IN USER
// ======================================

app.get("/api/auth/me", requireAuth, (req, res) => {
    res.json({
        success: true,
        user: req.session.user
    });
});


// ======================================
// USER LOGOUT
// ======================================

app.post("/api/auth/logout", requireAuth, (req, res) => {
    req.session.destroy((error) => {
        if (error) {
            console.error("LOGOUT ERROR:", error);

            return res.status(500).json({
                success: false,
                message: "Could not log out."
            });
        }

        res.clearCookie("inkwell.sid", {
            httpOnly: true,
            sameSite: "lax",
            secure: false
        });

        res.json({
            success: true,
            message: "You have been logged out successfully."
        });
    });
});


// ======================================
// GET ALL BOOKS
// ======================================

// ======================================
// GET ALL AVAILABLE BOOKS
// ======================================

app.get("/api/books", async (req, res) => {
    try {
        const [books] = await db.query(
            "SELECT * FROM books WHERE is_available = 1 ORDER BY id DESC"
        );

        res.json({
            success: true,
            count: books.length,
            books
        });

    } catch (error) {
        console.error("BOOKS ERROR:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not retrieve books."
        });
    }
});

// ======================================
// GET ONE BOOK
// ======================================

app.get("/api/books/:id", async (req, res) => {
    try {
        const bookId = Number(req.params.id);

        if (!Number.isInteger(bookId) || bookId < 1) {
            return res.status(400).json({
                success: false,
                message: "Invalid book ID."
            });
        }

        const [books] = await db.query(
            "SELECT * FROM books WHERE id = ?",
            [bookId]
        );

        if (books.length === 0) {
            return res.status(404).json({
                success: false,
                message: "Book not found."
            });
        }

        res.json({
            success: true,
            book: books[0]
        });

    } catch (error) {
        console.error("Could not fetch book:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not retrieve this book."
        });
    }
});

// ======================================
// ADMIN BOOK MANAGEMENT
// ======================================

// ADD BOOK
app.post("/api/admin/books", requireAdmin, async (req, res) => {
    try {
        const {
            title,
            author,
            genre,
            description,
            cover_image,
            price,
            published_year
        } = req.body;

        if (!title || !author || !genre || price === undefined || price === "") {
            return res.status(400).json({
                success: false,
                message: "Title, author, genre and price are required."
            });
        }

        if (Number(price) < 0 || isNaN(Number(price))) {
            return res.status(400).json({
                success: false,
                message: "Price must be a valid non-negative number."
            });
        }

        const [result] = await db.query(
            `INSERT INTO books
            (title, author, genre, description, cover_image, price, published_year, is_available)
            VALUES (?, ?, ?, ?, ?, ?, ?, 1)`,
            [
                title.trim(),
                author.trim(),
                genre.trim(),
                description || "",
                cover_image || "",
                Number(price),
                published_year || null
            ]
        );

        res.status(201).json({
            success: true,
            message: "Book added successfully.",
            bookId: result.insertId
        });

    } catch (error) {
        console.error("Add book error:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not add book."
        });
    }
});


// EDIT BOOK
app.put("/api/admin/books/:id", requireAdmin, async (req, res) => {
    try {
        const bookId = Number(req.params.id);

        if (!Number.isInteger(bookId) || bookId < 1) {
            return res.status(400).json({
                success: false,
                message: "Invalid book ID."
            });
        }

        const {
            title,
            author,
            genre,
            description,
            cover_image,
            price,
            published_year
        } = req.body;

        if (!title || !author || !genre || price === undefined || price === "") {
            return res.status(400).json({
                success: false,
                message: "Title, author, genre and price are required."
            });
        }

        if (Number(price) < 0 || isNaN(Number(price))) {
            return res.status(400).json({
                success: false,
                message: "Price must be a valid non-negative number."
            });
        }

        const [result] = await db.query(
            `UPDATE books
            SET title = ?,
                author = ?,
                genre = ?,
                description = ?,
                cover_image = ?,
                price = ?,
                published_year = ?
            WHERE id = ?`,
            [
                title.trim(),
                author.trim(),
                genre.trim(),
                description || "",
                cover_image || "",
                Number(price),
                published_year || null,
                bookId
            ]
        );

        if (result.affectedRows === 0) {
            return res.status(404).json({
                success: false,
                message: "Book not found."
            });
        }

        res.json({
            success: true,
            message: "Book updated successfully."
        });

    } catch (error) {
        console.error("Edit book error:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not update book."
        });
    }
});


// REMOVE BOOK (SOFT DELETE)
// This marks a book as unavailable instead of permanently deleting it.
app.delete("/api/admin/books/:id", requireAdmin, async (req, res) => {
    try {
        const bookId = Number(req.params.id);

        if (!Number.isInteger(bookId) || bookId < 1) {
            return res.status(400).json({
                success: false,
                message: "Invalid book ID."
            });
        }

        const [result] = await db.query(
            "UPDATE books SET is_available = 0 WHERE id = ?",
            [bookId]
        );

        if (result.affectedRows === 0) {
            return res.status(404).json({
                success: false,
                message: "Book not found."
            });
        }

        res.json({
            success: true,
            message: "Book removed from the active collection."
        });

    } catch (error) {
        console.error("Remove book error:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not remove book."
        });
    }
});

// ======================================
// DATABASE DIAGNOSTICS
// ======================================

app.get("/api/database-info", async (req, res) => {
    try {
        const [tables] = await db.query("SHOW TABLES");

        res.json({
            success: true,
            database: process.env.DB_NAME,
            tables
        });

    } catch (error) {
        res.status(500).json({
            success: false,
            message: error.message
        });
    }
});


app.get("/api/table-structures", async (req, res) => {
    try {
        const tableNames = [
            "users",
            "books",
            "purchases",
            "manga_series",
            "manga_volumes",
            "manga_chapters"
        ];

        const structures = {};

        for (const table of tableNames) {
            const [columns] = await db.query(
                `DESCRIBE \`${table}\``
            );

            structures[table] = columns;
        }

        res.json({
            success: true,
            structures
        });

    } catch (error) {
        res.status(500).json({
            success: false,
            message: error.message
        });
    }
});


app.get("/api/database-counts", async (req, res) => {
    try {
        const tables = [
            "users",
            "books",
            "purchases",
            "manga_series",
            "manga_volumes",
            "manga_chapters"
        ];

        const counts = {};

        for (const table of tables) {
            const [result] = await db.query(
                `SELECT COUNT(*) AS total FROM \`${table}\``
            );

            counts[table] = result[0].total;
        }

        res.json({
            success: true,
            counts
        });

    } catch (error) {
        res.status(500).json({
            success: false,
            message: error.message
        });
    }
});

// ======================================
// MANGA & COMICS API
// ======================================

// GET ALL MANGA AND COMICS
app.get("/api/manga", async (req, res) => {
    try {
        const [series] = await db.query(`
            SELECT 
                id,
                title,
                author,
                genre,
                description,
                cover_image
            FROM manga_series
            ORDER BY title ASC
        `);

        res.json({
            success: true,
            count: series.length,
            manga: series
        });

    } catch (error) {
        console.error("MANGA FETCH ERROR:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not retrieve manga and comics."
        });
    }
});


// GET ONE MANGA OR COMIC SERIES
// ======================================
// GET ONE MANGA OR COMIC SERIES WITH VOLUMES & CHAPTERS
// ======================================

app.get("/api/manga/:id", async (req, res) => {
    try {
        const mangaId = Number(req.params.id);

        if (!Number.isInteger(mangaId) || mangaId < 1) {
            return res.status(400).json({
                success: false,
                message: "Invalid series ID."
            });
        }

        // Fetch series
        const [series] = await db.query(
            `SELECT * FROM manga_series WHERE id = ?`,
            [mangaId]
        );

        if (series.length === 0) {
            return res.status(404).json({
                success: false,
                message: "Series not found."
            });
        }

        // Fetch volumes
        const [volumes] = await db.query(
            `SELECT * FROM manga_volumes
             WHERE series_id = ?
             ORDER BY volume_number ASC`,
            [mangaId]
        );

        // Fetch chapters belonging to this series
        const [chapters] = await db.query(
            `SELECT 
                mc.id,
                mc.volume_id,
                mc.chapter_number,
                mc.title,
                mc.price
             FROM manga_chapters mc
             INNER JOIN manga_volumes mv
                ON mc.volume_id = mv.id
             WHERE mv.series_id = ?
             ORDER BY mv.volume_number ASC, mc.chapter_number ASC`,
            [mangaId]
        );

        // Attach chapters to their respective volumes
        volumes.forEach(volume => {
            volume.chapters = chapters.filter(
                chapter => chapter.volume_id === volume.id
            );
        });

        res.json({
            success: true,
            manga: series[0],
            volumes,
            chapters
        });

    } catch (error) {
        console.error("MANGA DETAILS ERROR:", error.message);

        res.status(500).json({
            success: false,
            message: "Could not retrieve series details."
        });
    }
});
// ======================================
// UNKNOWN API ROUTES
// ======================================

app.use("/api", (req, res) => {
    res.status(404).json({
        success: false,
        message: "API endpoint not found."
    });
});


// ======================================
// START SERVER
// ======================================

async function startServer() {
    try {
        if (!process.env.SESSION_SECRET) {
            throw new Error("SESSION_SECRET is missing from .env");
        }

        if (!process.env.ADMIN_SETUP_KEY) {
            throw new Error("ADMIN_SETUP_KEY is missing from .env");
        }

        await db.query("SELECT 1");

        app.listen(PORT, () => {
            console.log("");

            console.log("======================================");
            console.log("               INKWELL");
            console.log("======================================");

            console.log(`Website: http://localhost:${PORT}`);
            console.log(`Health:  http://localhost:${PORT}/api/health`);
            console.log(`Books:   http://localhost:${PORT}/api/books`);

            console.log("MySQL connected successfully!");
            console.log("Session storage configured!");

            console.log("======================================");
            console.log("");
        });

    } catch (error) {
        console.error("Server startup failed:", error.message);
        process.exit(1);
    }
}

startServer();