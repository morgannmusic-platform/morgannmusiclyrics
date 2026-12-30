function slugify(text) {
    return String(text || "")
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "") || "inconnu";
}

const API_BASE = "https://api.worker.mm-cp.uk";

// URL d'image directe (sans proxy) pour les balises image:image du sitemap.
function resolveSeoImageUrl(url) {
    if (!url) return "";
    const val = String(url).trim();
    if (!val) return "";
    if (val.startsWith("http://") || val.startsWith("https://")) return val;
    if (val.startsWith("/")) return `${API_BASE}${val}`;
    return `${API_BASE}/api/files/${encodeURIComponent(val)}`;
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

        const artistsRes = await env.DB.prepare(`SELECT * FROM artists`).all();
        const artists = artistsRes.results || [];

        // Image de chaque artiste (photo, logo ou banniere) indexee par slug
        const artistImages = new Map();
        for (const a of artists) {
            const aName = a.name || a.artist_name || "";
            const aSlug = slugify(aName);
            if (!aSlug || aSlug === "inconnu") continue;
            const aImages = [
                resolveSeoImageUrl(a.avatar_url || a.avatarUrl || a.photo || a.photoUrl || a.photo_url || a.profile_picture || a.image_url),
                resolveSeoImageUrl(a.logoUrl || a.logo_url),
                resolveSeoImageUrl(a.bannerUrl || a.banner_url)
            ].filter(Boolean);
            if (aImages.length) artistImages.set(aSlug, aImages);
        }

        const releases = (releasesRes.results || []).filter(
            (r) => r.showOnMmcpCatalog !== false && r.show_on_mmcp_catalog !== 0
        );

        const urls = new Map();
        const today = formatDate(null);

        urls.set(`${baseUrl}/`, {
            loc: `${baseUrl}/`,
            lastmod: today,
            changefreq: "daily",
            priority: "1.0"
        });

        for (const release of releases) {
            const artistName = release.artist_name || release.artistName;
            const releaseTitle = release.title;
            if (!artistName || !releaseTitle) continue;

            let tracks = release.tracks || [];
            if (typeof tracks === "string") {
                try { tracks = JSON.parse(tracks); } catch (_) { tracks = []; }
            }
            if (!Array.isArray(tracks)) continue;

            // On garde uniquement les pistes qui ont des paroles
            const tracksWithLyrics = tracks
                .map((track, index) => ({ track, index }))
                .filter(({ track }) => trackHasLyrics(track));

            // Si aucune piste de cette sortie n'a de paroles, on ignore complètement la sortie
            if (tracksWithLyrics.length === 0) continue;

            const artistSlug = slugify(artistName);
            const releaseSlug = slugify(releaseTitle);
            const releaseCover = resolveSeoImageUrl(release.cover_url || release.coverUrl || release.pochetteHauteDefinition);
            const lastmod = formatDate(
                release.updated_at || release.release_date || release.original_release_date || release.created_at
            );

            // Page artiste (uniquement parce qu'il a au moins une sortie avec paroles)
            const artistLoc = `${baseUrl}/${artistSlug}/`;
            if (!urls.has(artistLoc)) {
                urls.set(artistLoc, {
                    loc: artistLoc,
                    lastmod,
                    changefreq: "weekly",
                    priority: "0.8",
                    images: Array.from(new Set([
                        ...(artistImages.get(artistSlug) || []),
                        ...(releaseCover ? [releaseCover] : [])
                    ]))
                });
            }

            // Page sortie
            const releaseLoc = `${baseUrl}/${artistSlug}/${releaseSlug}/`;
            urls.set(releaseLoc, {
                loc: releaseLoc,
                lastmod,
                changefreq: "weekly",
                priority: "0.85",
                images: [releaseCover].filter(Boolean)
            });

            // Pages pistes avec paroles
            for (const { track, index } of tracksWithLyrics) {
                const trackTitle = track.title || track.name || `Piste ${index + 1}`;
                const trackSlug = slugify(trackTitle);
                const trackLoc = `${baseUrl}/${artistSlug}/${releaseSlug}/${trackSlug}/`;

                urls.set(trackLoc, {
                    loc: trackLoc,
                    lastmod,
                    changefreq: "monthly",
                    priority: "0.9",
                    images: [releaseCover].filter(Boolean)
                });
            }
        }

        let xml = `<?xml version="1.0" encoding="UTF-8"?>\n`;
        xml += `<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">\n`;

        for (const entry of urls.values()) {
            xml += `  <url>\n`;
            xml += `    <loc>${escapeXml(entry.loc)}</loc>\n`;
            xml += `    <lastmod>${entry.lastmod}</lastmod>\n`;
            xml += `    <changefreq>${entry.changefreq}</changefreq>\n`;
            xml += `    <priority>${entry.priority}</priority>\n`;
            for (const img of entry.images || []) {
                xml += `    <image:image>\n`;
                xml += `      <image:loc>${escapeXml(img)}</image:loc>\n`;
                xml += `    </image:image>\n`;
            }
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