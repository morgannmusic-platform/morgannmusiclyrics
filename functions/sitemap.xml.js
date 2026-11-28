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

async function fetchJsonWithRetry(url, retries = 2) {
    let lastError = null;
    for (let i = 0; i <= retries; i++) {
        try {
            const res = await fetch(url, {
                headers: {
                    "Accept": "application/json",
                    "User-Agent": "MorgannMusicLyrics-SitemapBot/1.0"
                }
            });
            if (res.ok) {
                return { ok: true, status: res.status, data: await res.json() };
            }
            lastError = `HTTP ${res.status}`;
        } catch (err) {
            lastError = err.message || String(err);
        }
        if (i < retries) {
            await new Promise((r) => setTimeout(r, 600 * (i + 1)));
        }
    }
    return { ok: false, status: 0, error: lastError, data: null };
}

function extractArray(payload, keys) {
    if (Array.isArray(payload)) return payload;
    if (!payload || typeof payload !== "object") return [];
    for (const key of keys) {
        if (Array.isArray(payload[key])) return payload[key];
    }
    return [];
}

export async function onRequestGet(context) {
    const reqUrl = new URL(context.request.url);
    const isDebug = reqUrl.searchParams.get("debug") === "1";

    try {
        const [releasesResp, artistsResp] = await Promise.all([
            fetchJsonWithRetry(`${API_BASE}/api/releases`),
            fetchJsonWithRetry(`${API_BASE}/api/artists`, 1)
        ]);

        const rawReleases = extractArray(releasesResp.data, ["releases", "results", "data", "items"]);
        const releases = rawReleases.filter(
            (r) => r && r.showOnMmcpCatalog !== false && r.show_on_mmcp_catalog !== 0
        );
        const artists = extractArray(artistsResp.data, ["artists", "results", "data", "items"]);

        if (isDebug) {
            return new Response(
                JSON.stringify(
                    {
                        releasesFetch: { ok: releasesResp.ok, status: releasesResp.status, error: releasesResp.error, count: releases.length },
                        artistsFetch: { ok: artistsResp.ok, status: artistsResp.status, error: artistsResp.error, count: artists.length },
                        sampleRelease: releases[0] || null
                    },
                    null,
                    2
                ),
                {
                    status: 200,
                    headers: { "Content-Type": "application/json; charset=utf-8" }
                }
            );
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
            const name = artist.name || artist.artistName || artist.artist_name || artist.stageName;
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

            let tracks = release.tracks;
            if (typeof tracks === "string") {
                try { tracks = JSON.parse(tracks); } catch (_) { tracks = []; }
            }

            // Si la route liste /api/releases ne retourne pas le tableau tracks, on récupère la fiche complète
            if ((!Array.isArray(tracks) || tracks.length === 0) && release.id) {
                const detailResp = await fetchJsonWithRetry(`${API_BASE}/api/releases/${encodeURIComponent(release.id)}`, 1);
                const fullRelease = detailResp.data?.release || detailResp.data;
                let fullTracks = fullRelease?.tracks || [];
                if (typeof fullTracks === "string") {
                    try { fullTracks = JSON.parse(fullTracks); } catch (_) { fullTracks = []; }
                }
                tracks = fullTracks;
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