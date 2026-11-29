document.addEventListener("DOMContentLoaded", () => {
    initializeMobileMenu();
    initializeBookSearch();
    loadBooks();
});

// ==========================================
// MOBILE NAVIGATION
// ==========================================

function initializeMobileMenu() {
    const menuButton = document.querySelector(
        ".menu-toggle, #menuToggle, .mobile-menu-toggle"
    );

    const navigation = document.querySelector(
        ".nav-links, #navLinks, .navigation-links"
    );

    if (!menuButton || !navigation) return;

    menuButton.addEventListener("click", () => {
        const isOpen = navigation.classList.toggle("active");

        menuButton.classList.toggle("active", isOpen);
        menuButton.setAttribute("aria-expanded", String(isOpen));
    });

    navigation.querySelectorAll("a").forEach(link => {
        link.addEventListener("click", () => {
            navigation.classList.remove("active");
            menuButton.classList.remove("active");
            menuButton.setAttribute("aria-expanded", "false");
        });
    });
}

// ==========================================
// BOOK SEARCH
// ==========================================

function initializeBookSearch() {
    const searchInput = document.querySelector(
        "#bookSearch, #searchInput, #search-input, .search-input"
    );

    const searchForm = document.querySelector(
        "#searchForm, #bookSearchForm"
    );

    if (!searchInput) return;

    if (searchForm) {
        searchForm.addEventListener("submit", event => {
            event.preventDefault();
            filterBooks(searchInput.value);
        });
    } else {
        searchInput.addEventListener("input", () => {
            filterBooks(searchInput.value);
        });
    }
}

// ==========================================
// LOAD BOOKS FROM DATABASE
// ==========================================

async function loadBooks() {
    try {
        const response = await fetch("/api/books");

        if (!response.ok) {
            throw new Error(`Server error: ${response.status}`);
        }

        const data = await response.json();

        if (!data.success) {
            throw new Error(data.message || "Unable to load books.");
        }

        window.libraryBooks = Array.isArray(data.books)
            ? data.books
            : [];

        displayBooks(window.libraryBooks);

        updateBookStatistics(window.libraryBooks);

        console.log(
            `INKWELL: ${window.libraryBooks.length} books loaded.`
        );

    } catch (error) {
        console.error("INKWELL loading error:", error);

        getBookContainers().forEach(container => {
            container.innerHTML = `
                <p class="book-message">
                    Unable to load the collection.
                    Please try again later.
                </p>
            `;
        });
    }
}

// ==========================================
// BOOK CONTAINERS
// ==========================================

function getBookContainers() {

    const selectors = [
        "#book-container",
        "#books-container",
        "#bookGrid",
        "#booksGrid",
        "#booksContainer",
        "#bookList",
        "#featuredBooks",
        "#featured-books",
        "#catalogueBooks",
        "#catalogue-books",
        ".book-grid",
        ".books-grid"
    ];

    const containers = [];

    selectors.forEach(selector => {

        document.querySelectorAll(selector).forEach(element => {

            if (!containers.includes(element)) {
                containers.push(element);
            }

        });

    });

    return containers;
}

// ==========================================
// DISPLAY BOOKS
// ==========================================

function displayBooks(books) {

    const containers = getBookContainers();

    if (containers.length === 0) {
        console.warn("No book containers found.");
        return;
    }

    if (!books || books.length === 0) {

        containers.forEach(container => {

            container.innerHTML = `
                <div class="book-message">
                    <h3>No books found</h3>
                    <p>Try exploring another collection.</p>
                </div>
            `;

        });

        return;
    }

    const bookCards = books.map(book => {

        const title = escapeHTML(book.title || "Untitled");

        const author = escapeHTML(
            book.author || "Unknown Author"
        );

        const genre = escapeHTML(
            book.genre || "Literature"
        );

        const description = escapeHTML(
            book.description ||
            "Discover a story waiting to be explored."
        );

        const price = Number(book.price || 0);

        const formattedPrice = Number.isFinite(price)
            ? price.toFixed(2)
            : "0.00";

        const cover = book.cover_image
            ? escapeHTML(book.cover_image)
            : "";

        const coverContent = cover
            ? `
                <img
                    src="${cover}"
                    alt="${title} cover"
                    class="book-cover-image"
                    loading="lazy"
                    onerror="this.style.display='none'"
                >
              `
            : `
                <div class="book-cover-placeholder">
                    <span>✧</span>
                </div>
              `;

        return `
            <article class="book-card">

                <div class="book-cover">
                    ${coverContent}
                </div>

                <div class="book-card-content">

                    <p class="book-genre">
                        ${genre}
                    </p>

                    <h3 class="book-title">
                        ${title}
                    </h3>

                    <p class="book-author">
                        By ${author}
                    </p>

                    <p class="book-description">
                        ${description}
                    </p>

                    <div class="book-card-footer">

                        <span class="book-price">
                            ₹${formattedPrice}
                        </span>

                        <a
                            class="book-details-button"
                            href="book-details.html?id=${encodeURIComponent(book.id)}"
                        >
                            Explore Book →
                        </a>

                    </div>

                </div>

            </article>
        `;

    }).join("");

    containers.forEach(container => {
        container.innerHTML = bookCards;
    });
}

// ==========================================
// BOOK STATISTICS
// ==========================================

function updateBookStatistics(books) {

    const bookStat = document.querySelector("#bookStat");

    if (!bookStat) return;

    bookStat.textContent = books.length;
}

// ==========================================
// SEARCH FILTER
// ==========================================

function filterBooks(searchTerm) {

    const books = window.libraryBooks || [];

    const query = searchTerm.trim().toLowerCase();

    const filteredBooks = books.filter(book => {

        const searchableContent = [
            book.title,
            book.author,
            book.genre,
            book.category,
            book.description
        ];

        return searchableContent.some(value =>
            String(value || "")
                .toLowerCase()
                .includes(query)
        );

    });

    displayBooks(filteredBooks);

}

// ==========================================
// HTML SECURITY
// ==========================================

function escapeHTML(value) {

    return String(value).replace(/[&<>"']/g, character => {

        const entities = {

            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"

        };

        return entities[character];

    });

}
/* ==========================================
   INKWELL — SCROLL REVEAL ANIMATION
========================================== */

document.addEventListener("DOMContentLoaded", () => {

    const revealElements = document.querySelectorAll(
        ".categories-section, " +
        ".category-card, " +
        ".featured-section, " +
        ".book-card, " +
        ".quote-section, " +
        ".about-section"
    );

    revealElements.forEach((element) => {
        element.classList.add("reveal");
    });

    const observer = new IntersectionObserver(
        (entries, observer) => {

            entries.forEach((entry) => {

                if (entry.isIntersecting) {
                    entry.target.classList.add("visible");
                    observer.unobserve(entry.target);
                }

            });

        },
        {
            threshold: 0.15
        }
    );

    revealElements.forEach((element) => {
        observer.observe(element);
    });

});