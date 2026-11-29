require("dotenv").config();

const mysql = require("mysql2/promise");
const axios = require("axios");

const db = mysql.createPool({
    host: process.env.DB_HOST || "127.0.0.1",
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER || "root",
    password: process.env.DB_PASSWORD || "",
    database: process.env.DB_NAME || "inkwell"
});

const DELAY_MS = 1200;

function sleep(ms) {
    return new Promise(resolve => setTimeout(resolve, ms));
}

function normalizeTitle(title) {
    return (title || "")
        .toLowerCase()
        .replace(/[^a-z0-9]/g, "");
}

async function searchCover(title) {
    try {
        const response = await axios.get(
            "https://api.jikan.moe/v4/manga",
            {
                params: {
                    q: title,
                    limit: 10
                },
                timeout: 15000
            }
        );

        const results = response.data.data || [];

        // Only accept exact title matches
        const match = results.find(item =>
            normalizeTitle(item.title) === normalizeTitle(title) ||
            normalizeTitle(item.title_english) === normalizeTitle(title)
        );

        if (!match) {
            return null;
        }

        const image =
            match.images?.jpg?.large_image_url ||
            match.images?.jpg?.image_url ||
            match.images?.webp?.large_image_url ||
            match.images?.webp?.image_url ||
            null;

        if (!image) {
            return null;
        }

        return {
            matchedTitle: match.title,
            image
        };

    } catch (error) {
        console.log("API error:", error.message);
        return null;
    }
}

async function previewCovers() {
    try {
        const [series] = await db.query(`
            SELECT id, title
            FROM manga_series
            WHERE cover_image IS NULL OR cover_image = ''
            ORDER BY id ASC
        `);

        console.log("\n======================================");
        console.log("       INKWELL COVER PREVIEW");
        console.log("======================================\n");

        console.log(`Titles to check: ${series.length}\n`);

        let found = 0;
        let notFound = 0;

        for (const manga of series) {
            console.log(`[${manga.id}] ${manga.title}`);

            const result = await searchCover(manga.title);

            if (result) {
                console.log(`   Match: ${result.matchedTitle}`);
                console.log(`   Image: ${result.image}\n`);
                found++;
            } else {
                console.log("   No exact match found. Skipped.\n");
                notFound++;
            }

            await sleep(DELAY_MS);
        }

        console.log("======================================");
        console.log("PREVIEW SUMMARY");
        console.log("======================================");
        console.log(`Potential matches: ${found}`);
        console.log(`Not found: ${notFound}`);
        console.log("Database updated: NO");
        console.log("======================================\n");

    } catch (error) {
        console.error("Preview failed:", error.message);

    } finally {
        await db.end();
    }
}

previewCovers();