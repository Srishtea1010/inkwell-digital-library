document.addEventListener("DOMContentLoaded", () => {

    // ======================================
    // SHOW / HIDE PASSWORD
    // ======================================

    document.querySelectorAll(".toggle-password").forEach(button => {
        button.addEventListener("click", () => {
            const input = document.getElementById(button.dataset.target);

            if (!input) return;

            const isPassword = input.type === "password";

            input.type = isPassword ? "text" : "password";
            button.textContent = isPassword ? "HIDE" : "SHOW";
        });
    });

    // ======================================
    // MESSAGE DISPLAY
    // ======================================

    function showMessage(text, type) {
        const message = document.getElementById("formMessage");

        if (!message) return;

        message.textContent = text;
        message.className = `message ${type}`;
    }

    // ======================================
    // USER REGISTRATION
    // ======================================

    const registerForm = document.getElementById("registerForm");

    if (registerForm) {
        registerForm.addEventListener("submit", async event => {
            event.preventDefault();

            const username = document.getElementById("username").value.trim();
            const email = document.getElementById("email").value.trim();
            const password = document.getElementById("password").value;
            const confirmPassword = document.getElementById("confirmPassword").value;

            const registerBtn = document.getElementById("registerBtn");

            showMessage("", "");

            if (password.length < 8) {
                showMessage("Password must contain at least 8 characters.", "error");
                return;
            }

            if (password !== confirmPassword) {
                showMessage("Passwords do not match.", "error");
                return;
            }

            registerBtn.disabled = true;
            registerBtn.textContent = "Creating account...";

            try {
                const response = await fetch("/api/auth/register", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json"
                    },
                    body: JSON.stringify({
                        username,
                        email,
                        password
                    })
                });

                const data = await response.json();

                if (!response.ok) {
                    throw new Error(data.message || "Registration failed.");
                }

                showMessage(
                    "Account created successfully! Redirecting to login...",
                    "success"
                );

                registerForm.reset();

                setTimeout(() => {
                    window.location.href = "login.html";
                }, 1800);

            } catch (error) {
                showMessage(error.message, "error");

            } finally {
                registerBtn.disabled = false;
                registerBtn.textContent = "Create Account";
            }
        });
    }

    // ======================================
    // USER LOGIN
    // ======================================

    const loginForm = document.getElementById("loginForm");

    if (loginForm) {
        loginForm.addEventListener("submit", async event => {
            event.preventDefault();

            const email = document.getElementById("email").value.trim();
            const password = document.getElementById("password").value;

            const loginBtn = document.getElementById("loginBtn");

            showMessage("", "");

            loginBtn.disabled = true;
            loginBtn.textContent = "Signing in...";

            try {
                const response = await fetch("/api/auth/login", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json"
                    },
                    body: JSON.stringify({
                        email,
                        password
                    })
                });

                const data = await response.json();

                if (!response.ok) {
                    throw new Error(data.message || "Login failed.");
                }

                showMessage(
                    "Welcome back! Opening your library...",
                    "success"
                );

                setTimeout(() => {
                    window.location.href = "dashboard.html";
                }, 1000);

            } catch (error) {
                showMessage(error.message, "error");

            } finally {
                loginBtn.disabled = false;
                loginBtn.textContent = "Sign In";
            }
        });
    }

});