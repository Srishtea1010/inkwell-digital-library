// ==========================================
// INKWELL - ADMIN SYSTEM
// ==========================================

document.addEventListener("DOMContentLoaded", () => {

    // ======================================
    // HELPER FUNCTIONS
    // ======================================

    async function apiRequest(url, options = {}) {
        const response = await fetch(url, {
            credentials: "same-origin",
            ...options,
            headers: {
                "Content-Type": "application/json",
                ...(options.headers || {})
            }
        });

        const data = await response.json();

        if (!response.ok) {
            throw new Error(data.message || "Something went wrong.");
        }

        return data;
    }

    function showMessage(element, message, type = "success") {
        if (!element) return;

        element.textContent = message;
        element.style.color = type === "error" ? "#c0392b" : "#52745a";
    }


    // ======================================
    // ADMIN REGISTRATION
    // ======================================

    const adminRegisterForm = document.getElementById("adminRegisterForm");

    if (adminRegisterForm) {
        adminRegisterForm.addEventListener("submit", async (e) => {
            e.preventDefault();

            const username = document.getElementById("adminUsername")?.value.trim();
            const email = document.getElementById("adminEmail")?.value.trim();
            const password = document.getElementById("adminPassword")?.value;
            const setupKey = document.getElementById("adminSetupKey")?.value;

            const message = document.getElementById("adminRegisterMessage");

            try {
                const data = await apiRequest("/api/admin/register", {
                    method: "POST",
                    body: JSON.stringify({
                        username,
                        email,
                        password,
                        setupKey
                    })
                });

                showMessage(message, data.message || "Admin registered successfully.");

                adminRegisterForm.reset();

            } catch (error) {
                showMessage(message, error.message, "error");
            }
        });
    }


    // ======================================
    // ADMIN LOGIN
    // ======================================

    const adminLoginForm = document.getElementById("adminLoginForm");

    if (adminLoginForm) {
        adminLoginForm.addEventListener("submit", async (e) => {
            e.preventDefault();

            const email = document.getElementById("adminLoginEmail")?.value.trim();
            const password = document.getElementById("adminLoginPassword")?.value;

            const message = document.getElementById("adminLoginMessage");

            try {
                const data = await apiRequest("/api/auth/login", {
                    method: "POST",
                    body: JSON.stringify({
                        email,
                        password
                    })
                });

                if (!data.user || data.user.role !== "admin") {
                    await apiRequest("/api/auth/logout", {
                        method: "POST"
                    });

                    throw new Error("This account does not have administrator access.");
                }

                showMessage(message, "Login successful!");

                window.location.href = "/admin-dashboard.html";

            } catch (error) {
                showMessage(message, error.message, "error");
            }
        });
    }


    // ======================================
    // ADMIN DASHBOARD
    // ======================================

    const adminNameElement = document.getElementById("adminName");

    if (adminNameElement && !document.getElementById("adminLoginForm")) {
        loadAdminDashboard();
    }

    async function loadAdminDashboard() {
        try {
            const data = await apiRequest("/api/auth/me");

            if (!data.user || data.user.role !== "admin") {
                window.location.href = "/admin-login.html";
                return;
            }

            const user = data.user;

            const nameElement = document.getElementById("adminName");
            const avatarElement = document.getElementById("adminAvatar");

            if (nameElement) {
                nameElement.textContent = user.username;
            }

            if (avatarElement) {
                avatarElement.textContent = user.username
                    .charAt(0)
                    .toUpperCase();
            }

            loadAdminStats();

        } catch (error) {
            window.location.href = "/admin-login.html";
        }
    }


    // ======================================
    // ADMIN STATISTICS
    // ======================================

    async function loadAdminStats() {
        try {
            const data = await apiRequest("/api/admin/stats");

            if (!data.success) return;

            const stats = data.stats || data;

            const totalUsers = document.getElementById("totalUsers");
            const totalBooks = document.getElementById("totalBooks");
            const totalManga = document.getElementById("totalManga");
            const totalPurchases = document.getElementById("totalPurchases");

            if (totalUsers) totalUsers.textContent = stats.totalUsers ?? 0;
            if (totalBooks) totalBooks.textContent = stats.totalBooks ?? 0;
            if (totalManga) totalManga.textContent = stats.totalManga ?? 0;
            if (totalPurchases) totalPurchases.textContent = stats.totalPurchases ?? 0;

        } catch (error) {
            console.error("Stats error:", error.message);
        }
    }


    // ======================================
    // ADMIN LOGOUT
    // ======================================

    const adminLogoutBtn = document.getElementById("adminLogoutBtn");

    if (adminLogoutBtn) {
        adminLogoutBtn.addEventListener("click", async () => {
            try {
                await apiRequest("/api/auth/logout", {
                    method: "POST"
                });
            } catch (error) {
                console.error("Logout error:", error.message);
            }

            window.location.href = "/admin-login.html";
        });
    }


    // ======================================
    // ADMIN BOOK MANAGEMENT
    // ======================================

    const bookTableBody = document.getElementById("bookTableBody");

    if (bookTableBody) {
        initializeBookManagement();
    }

    async function initializeBookManagement() {

        const bookSearch = document.getElementById("bookSearch");
        const bookModal = document.getElementById("bookModal");
        const bookForm = document.getElementById("bookForm");
        const addBookBtn = document.getElementById("addBookBtn");
        const closeModalBtn = document.getElementById("closeModalBtn");
        const cancelBookBtn = document.getElementById("cancelBookBtn");
        const refreshBooksBtn = document.getElementById("refreshBooksBtn");
        const bookFormMessage = document.getElementById("bookFormMessage");

        let books = [];

        // ----------------------------------
        // CHECK ADMIN SESSION
        // ----------------------------------

        try {
            const authData = await apiRequest("/api/auth/me");

            if (!authData.user || authData.user.role !== "admin") {
                window.location.href = "/admin-login.html";
                return;
            }

            const nameElement = document.getElementById("adminName");
            const avatarElement = document.getElementById("adminAvatar");

            if (nameElement) {
                nameElement.textContent = authData.user.username;
            }

            if (avatarElement) {
                avatarElement.textContent = authData.user.username
                    .charAt(0)
                    .toUpperCase();
            }

        } catch (error) {
            window.location.href = "/admin-login.html";
            return;
        }


        // ----------------------------------
        // FETCH BOOKS
        // ----------------------------------

        async function fetchBooks() {
            bookTableBody.innerHTML = `
                <tr>
                    <td colspan="7" style="text-align:center;padding:30px;">
                        Loading books...
                    </td>
                </tr>
            `;

            try {
                const data = await apiRequest("/api/books");

                books = data.books || [];

                renderBooks();
                updateBookStats();

            } catch (error) {
                bookTableBody.innerHTML = `
                    <tr>
                        <td colspan="7" style="text-align:center;padding:30px;">
                            ${error.message}
                        </td>
                    </tr>
                `;
            }
        }


        // ----------------------------------
        // RENDER BOOK TABLE
        // ----------------------------------

        function renderBooks() {
            const searchTerm = bookSearch?.value.toLowerCase().trim() || "";

            const filteredBooks = books.filter(book => {
                const title = (book.title || "").toLowerCase();
                const author = (book.author || "").toLowerCase();
                const genre = (book.genre || "").toLowerCase();

                return title.includes(searchTerm)
                    || author.includes(searchTerm)
                    || genre.includes(searchTerm);
            });

            const resultCount = document.getElementById("bookResultCount");

            if (resultCount) {
                resultCount.textContent = `${filteredBooks.length} books found`;
            }

            if (filteredBooks.length === 0) {
                bookTableBody.innerHTML = `
                    <tr>
                        <td colspan="7" style="text-align:center;padding:30px;">
                            No books found.
                        </td>
                    </tr>
                `;
                return;
            }

            bookTableBody.innerHTML = filteredBooks.map(book => {

                const available = Number(book.is_available) === 1;

                return `
                    <tr>
                        <td>
                            <div style="display:flex;align-items:center;gap:12px;">
                                <img
                                    src="${escapeHTML(book.cover_image || "")}"
                                    alt=""
                                    style="width:45px;height:60px;object-fit:cover;border-radius:5px;"
                                    onerror="this.style.display='none'"
                                >
                                <strong>${escapeHTML(book.title)}</strong>
                            </div>
                        </td>

                        <td>${escapeHTML(book.author)}</td>

                        <td>${escapeHTML(book.genre)}</td>

                        <td>₹${Number(book.price || 0).toFixed(2)}</td>

                        <td>${book.published_year || "—"}</td>

                        <td>
                            <span class="status-badge ${available ? "available" : "unavailable"}">
                                ${available ? "Available" : "Unavailable"}
                            </span>
                        </td>

                        <td>
                            <div style="display:flex;gap:8px;">
                                <button
                                    class="edit-book-btn"
                                    data-id="${book.id}"
                                    type="button"
                                >
                                    Edit
                                </button>

                                <button
                                    class="delete-book-btn"
                                    data-id="${book.id}"
                                    type="button"
                                >
                                    Remove
                                </button>
                            </div>
                        </td>
                    </tr>
                `;
            }).join("");

            attachBookActions();
        }


        // ----------------------------------
        // UPDATE BOOK STATISTICS
        // ----------------------------------

        function updateBookStats() {
            const total = books.length;

            const available = books.filter(book =>
                Number(book.is_available) === 1
            ).length;

            const genres = new Set(
                books.map(book => book.genre).filter(Boolean)
            );

            const bookTotal = document.getElementById("bookTotal");
            const availableTotal = document.getElementById("availableTotal");
            const genreTotal = document.getElementById("genreTotal");

            if (bookTotal) bookTotal.textContent = total;
            if (availableTotal) availableTotal.textContent = available;
            if (genreTotal) genreTotal.textContent = genres.size;
        }


        // ----------------------------------
        // ESCAPE HTML
        // ----------------------------------

        function escapeHTML(value) {
            return String(value ?? "").replace(/[&<>"']/g, char => ({
                "&": "&amp;",
                "<": "&lt;",
                ">": "&gt;",
                '"': "&quot;",
                "'": "&#39;"
            })[char]);
        }


        // ----------------------------------
        // OPEN MODAL
        // ----------------------------------

        function openModal(book = null) {
            bookForm.reset();

            bookFormMessage.textContent = "";

            const bookIdInput = document.getElementById("bookId");
            const modalTitle = document.getElementById("modalTitle");

            if (book) {
                modalTitle.textContent = "Edit Book";

                bookIdInput.value = book.id;

                document.getElementById("bookTitle").value = book.title || "";
                document.getElementById("bookAuthor").value = book.author || "";
                document.getElementById("bookGenre").value = book.genre || "";
                document.getElementById("bookPrice").value = book.price || 0;
                document.getElementById("bookYear").value = book.published_year || "";
                document.getElementById("bookCover").value = book.cover_image || "";
                document.getElementById("bookDescription").value = book.description || "";

            } else {
                modalTitle.textContent = "Add New Book";
                bookIdInput.value = "";
            }

            bookModal.classList.add("active");
        }


        // ----------------------------------
        // CLOSE MODAL
        // ----------------------------------

        function closeModal() {
            bookModal.classList.remove("active");
        }


        // ----------------------------------
        // ADD / EDIT BUTTON EVENTS
        // ----------------------------------

        function attachBookActions() {

            document.querySelectorAll(".edit-book-btn").forEach(button => {
                button.addEventListener("click", () => {
                    const id = Number(button.dataset.id);
                    const book = books.find(b => Number(b.id) === id);

                    if (book) {
                        openModal(book);
                    }
                });
            });


            document.querySelectorAll(".delete-book-btn").forEach(button => {
                button.addEventListener("click", async () => {
                    const id = Number(button.dataset.id);
                    const book = books.find(b => Number(b.id) === id);

                    if (!book) return;

                    const confirmDelete = confirm(
                        `Remove "${book.title}" from the active collection?`
                    );

                    if (!confirmDelete) return;

                    try {
                        const data = await apiRequest(`/api/admin/books/${id}`, {
                            method: "DELETE"
                        });

                        alert(data.message || "Book removed successfully.");

                        await fetchBooks();

                    } catch (error) {
                        alert(error.message);
                    }
                });
            });
        }


        // ----------------------------------
        // SAVE BOOK
        // ----------------------------------

        bookForm.addEventListener("submit", async (e) => {
            e.preventDefault();

            const id = document.getElementById("bookId").value;

            const bookData = {
                title: document.getElementById("bookTitle").value.trim(),
                author: document.getElementById("bookAuthor").value.trim(),
                genre: document.getElementById("bookGenre").value,
                price: document.getElementById("bookPrice").value,
                published_year: document.getElementById("bookYear").value || null,
                cover_image: document.getElementById("bookCover").value.trim(),
                description: document.getElementById("bookDescription").value.trim()
            };

            const saveButton = document.getElementById("saveBookBtn");

            saveButton.disabled = true;
            saveButton.textContent = "Saving...";

            try {
                const url = id
                    ? `/api/admin/books/${id}`
                    : "/api/admin/books";

                const method = id ? "PUT" : "POST";

                const data = await apiRequest(url, {
                    method,
                    body: JSON.stringify(bookData)
                });

                showMessage(
                    bookFormMessage,
                    data.message || "Book saved successfully."
                );

                setTimeout(async () => {
                    closeModal();
                    await fetchBooks();
                }, 500);

            } catch (error) {
                showMessage(bookFormMessage, error.message, "error");

            } finally {
                saveButton.disabled = false;
                saveButton.textContent = "Save Book";
            }
        });


        // ----------------------------------
        // OTHER EVENTS
        // ----------------------------------

        if (addBookBtn) {
            addBookBtn.addEventListener("click", () => openModal());
        }

        if (closeModalBtn) {
            closeModalBtn.addEventListener("click", closeModal);
        }

        if (cancelBookBtn) {
            cancelBookBtn.addEventListener("click", closeModal);
        }

        if (refreshBooksBtn) {
            refreshBooksBtn.addEventListener("click", fetchBooks);
        }

        if (bookSearch) {
            bookSearch.addEventListener("input", renderBooks);
        }

        if (bookModal) {
            bookModal.addEventListener("click", (e) => {
                if (e.target === bookModal) {
                    closeModal();
                }
            });
        }

        fetchBooks();
    }

});