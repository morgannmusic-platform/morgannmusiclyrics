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

function formatDate(dateString) {
    try {
        if (!dateString) return new Date().toISOString().split("T")[0];
        const d = new Date(dateString);
        if (!isNaN(d.getTime())) {
            return d.toISOString().split("T")[0];
        }
    } catch (e) { }
    return new Date().toISOString().split("T")[0];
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

export async function onRequest(context) {
    const { request, env } = context;
    const url = new URL(request.url);
    const baseUrl = `https://${url.hostname.toLowerCase()}`;

    try {
        const releasesRes = await env.DB.prepare(
            `SELECT * FROM releases 
       WHERE LOWER(status) IN ('direct', 'livrée', 'livree') 
       ORDER BY created_at DESC`
        ).all();
        const releases = (releasesRes.results || []).filter(
            (r) => r.showOnMmcpCatalog !== false && r.show_on_mmcp_catalog !== 0
        );

        const artistsRes = await env.DB.prepare(
            `SELECT DISTINCT a.* 
       FROM artists a
       JOIN releases r ON (r.user_uid = a.user_uid OR LOWER(r.artist_name) = LOWER(a.name))
       WHERE LOWER(r.status) IN ('direct', 'livrée', 'livree')
       ORDER BY a.created_at DESC`
        ).all();
        const artists = artistsRes.results || [];

        const urls = new Map();
        const today = formatDate(null);

        urls.set(`${baseUrl}/`, {
            loc: `${baseUrl}/`,
            lastmod: today,
            changefreq: "daily",
            priority: "1.0"
        });

        for (const artist of artists) {
            const name = artist.name || artist.artist_name;
            if (!name) continue;
            const artistSlug = slugify(name);
            const loc = `${baseUrl}/${artistSlug}/`;
            urls.set(loc, {
                loc,
                lastmod: formatDate(artist.updated_at || artist.created_at),
                changefreq: "weekly",
                priority: "0.8"
            });
        }

        for (const release of releases) {
            const artistName = release.artist_name || release.artistName;
            const releaseTitle = release.title;
            if (!artistName || !releaseTitle) continue;

            const artistSlug = slugify(artistName);
            const releaseSlug = slugify(releaseTitle);
            const lastmod = formatDate(
                release.updated_at || release.release_date || release.original_release_date || release.created_at
            );

            const artistLoc = `${baseUrl}/${artistSlug}/`;
            if (!urls.has(artistLoc)) {
                urls.set(artistLoc, {
                    loc: artistLoc,
                    lastmod,
                    changefreq: "weekly",
                    priority: "0.8"
                });
            }

            const releaseLoc = `${baseUrl}/${artistSlug}/${releaseSlug}/`;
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
                    const trackLoc = `${baseUrl}/${artistSlug}/${releaseSlug}/${trackSlug}/`;

                    urls.set(trackLoc, {
                        loc: trackLoc,
                        lastmod,
                        changefreq: "monthly",
                        priority: "0.9"
                    });
                });
            }
        }

        let xml = `<?xml version="1.0" encoding="UTF-8"?>\n`;
        xml += `<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n`;

        for (const entry of urls.values()) {
            xml += `  <url>\n`;
            xml += `    <loc>${escapeXml(entry.loc)}</loc>\n`;
            xml += `    <lastmod>${entry.lastmod}</lastmod>\n`;
            xml += `    <changefreq>${entry.changefreq}</changefreq>\n`;
            xml += `    <priority>${entry.priority}</priority>\n`;
            xml += `  </url>\n`;
        }

        xml += `</urlset>`;

        return new Response(xml, {
            status: 200,
            headers: {
                "Content-Type": "application/xml; charset=utf-8",
                "Cache-Control": "public, max-age=3600",
                "Access-Control-Allow-Origin": "*"
            }
        });
    } catch (err) {
        return new Response(`<error>${escapeXml(err.message)}</error>`, {
            status: 500,
            headers: { "Content-Type": "application/xml; charset=utf-8" }
        });
    }
}