const API_BASE = "https://api.worker.mm-cp.uk";
const SITE_ORIGIN = "https://lyrics.morgannmusic.uk";

function slugify(text) {
    return String(text || "")
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "") || "inconnu";
}

function escapeXml(str) {
    return String(str || "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&apos;");
}

function trackHasLyrics(track) {
    if (!track || typeof track !== "object") return false;
    const text = String(
        track.lyricsText ||
        track.lyrics_text ||
        track.lyrics ||
        track.paroles ||
        ""
    ).trim();
    const fileUrl = String(
        track.lyricsUrl ||
        track.lyrics_url ||
        track.lrcUrl ||
        track.lrc_url ||
        track.lyricsFile ||
        ""
    ).trim();
    return Boolean(text || fileUrl);
}

function formatLastMod(rawDate) {
    if (!rawDate) return new Date().toISOString().split("T")[0];
    const parsed = new Date(rawDate);
    if (Number.isNaN(parsed.getTime())) return new Date().toISOString().split("T")[0];
    return parsed.toISOString().split("T")[0];
}

export async function onRequestGet() {
    try {
        const [releasesRes, artistsRes] = await Promise.all([
            fetch(`${API_BASE}/api/releases`),
            fetch(`${API_BASE}/api/artists`).catch(() => null)
        ]);

        let releases = [];
        let artists = [];

        if (releasesRes && releasesRes.ok) {
            const data = await releasesRes.json();
            releases = (data.releases || []).filter((r) => r.showOnMmcpCatalog !== false);
        }

        if (artistsRes && artistsRes.ok) {
            const data = await artistsRes.json();
            artists = data.artists || data || [];
            if (!Array.isArray(artists)) artists = [];
        }

        const urls = new Map();
        const today = new Date().toISOString().split("T")[0];

        urls.set(`${SITE_ORIGIN}/`, {
            loc: `${SITE_ORIGIN}/`,
            lastmod: today,
            changefreq: "daily",
            priority: "1.0"
        });

        for (const artist of artists) {
            const name = artist.name || artist.artistName || artist.stageName;
            if (!name) continue;
            const artistSlug = slugify(name);
            const loc = `${SITE_ORIGIN}/${artistSlug}/`;
            urls.set(loc, {
                loc,
                lastmod: formatLastMod(artist.updatedAt || artist.updated_at || artist.createdAt),
                changefreq: "weekly",
                priority: "0.8"
            });
        }

        for (const release of releases) {
            const artistName = release.artistName || release.artist_name;
            const releaseTitle = release.title;
            if (!artistName || !releaseTitle) continue;

            const artistSlug = slugify(artistName);
            const releaseSlug = slugify(releaseTitle);
            const lastmod = formatLastMod(
                release.updatedAt || release.updated_at || release.releaseDate || release.originalReleaseDate
            );

            const artistLoc = `${SITE_ORIGIN}/${artistSlug}/`;
            if (!urls.has(artistLoc)) {
                urls.set(artistLoc, {
                    loc: artistLoc,
                    lastmod,
                    changefreq: "weekly",
                    priority: "0.8"
                });
            }

            const releaseLoc = `${SITE_ORIGIN}/${artistSlug}/${releaseSlug}/`;
            urls.set(releaseLoc, {
                loc: releaseLoc,
                lastmod,
                changefreq: "weekly",
                priority: "0.85"
            });

            let tracks = release.tracks || [];
            if (typeof tracks === "string") {
                try { tracks = JSON.parse(tracks); } catch (_) { tracks = []; }
            }

            if (Array.isArray(tracks)) {
                tracks.forEach((track, index) => {
                    if (!trackHasLyrics(track)) return;
                    const trackTitle = track.title || track.name || `Piste ${index + 1}`;
                    const trackSlug = slugify(trackTitle);
                    const trackLoc = `${SITE_ORIGIN}/${artistSlug}/${releaseSlug}/${trackSlug}/`;

                    urls.set(trackLoc, {
                        loc: trackLoc,
                        lastmod,
                        changefreq: "monthly",
                        priority: "0.9"
                    });
                });
            }
        }

        const xmlEntries = Array.from(urls.values())
            .map(
                (entry) => `  <url>
    <loc>${escapeXml(entry.loc)}</loc>
    <lastmod>${entry.lastmod}</lastmod>
    <changefreq>${entry.changefreq}</changefreq>
    <priority>${entry.priority}</priority>
  </url>`
            )
            .join("\n");

        const xml = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${xmlEntries}
</urlset>`;

        return new Response(xml, {
            status: 200,
            headers: {
                "Content-Type": "application/xml; charset=utf-8",
                "Cache-Control": "public, max-age=300, s-maxage=300"
            }
        });
    } catch (err) {
        console.error("Erreur génération sitemap.xml :", err);
        return new Response(
            `<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"></urlset>`,
            {
                status: 500,
                headers: { "Content-Type": "application/xml; charset=utf-8" }
            }
        );
    }
}