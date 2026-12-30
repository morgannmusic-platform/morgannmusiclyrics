const API_BASE = "https://api.worker.mm-cp.uk";
const DEFAULT_IMAGE = "https://mm-cp.uk/assets/img/icons/sombre.png";

function slugify(text) {
    return String(text || "")
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "") || "inconnu";
}

function resolveMediaUrl(url) {
    if (!url) return "";
    const val = String(url).trim();
    if (!val) return "";
    if (val.startsWith("http://") || val.startsWith("https://")) {
        if (val.includes("stock.mm-cp.uk") || val.includes(API_BASE)) return val;
        return `${API_BASE}/api/proxy-download?url=${encodeURIComponent(val)}`;
    }
    if (val.startsWith("/")) return `${API_BASE}${val}`;
    return `${API_BASE}/api/files/${encodeURIComponent(val)}`;
}

// Resolut les URL d'images pour les metadonnees SEO (og:image, twitter:image,
// JSON-LD) : les URL externes sont conservees telles quelles (sans proxy) afin
// que Google puisse crawler directement les octets de l'image.
function resolveSeoImageUrl(url) {
    if (!url) return "";
    const val = String(url).trim();
    if (!val) return "";
    if (val.startsWith("http://") || val.startsWith("https://")) return val;
    if (val.startsWith("/")) return `${API_BASE}${val}`;
    return `${API_BASE}/api/files/${encodeURIComponent(val)}`;
}

function extractSameAs(record) {
    if (!record || typeof record !== "object") return [];
    const urls = new Set();

    const addUrl = (val) => {
        if (!val) return;
        if (Array.isArray(val)) {
            val.forEach(addUrl);
            return;
        }
        if (typeof val === "object") {
            Object.values(val).forEach(addUrl);
            return;
        }
        const str = String(val).trim();
        if (str.startsWith("http://") || str.startsWith("https://")) {
            urls.add(str);
        }
    };

    for (const [key, value] of Object.entries(record)) {
        if (
            /url|link|same_?as|spotify|apple|youtube|deezer|tidal|amazon|soundcloud|instagram|tiktok|website|wikidata|musicbrainz|socials|platforms/i.test(key) &&
            !/cover|audio|file|lyrics|lrc|avatar|banner|image|animated|motion|video/i.test(key)
        ) {
            if (typeof value === "string" && (value.trim().startsWith("{") || value.trim().startsWith("["))) {
                try { addUrl(JSON.parse(value)); } catch (_) { }
            } else {
                addUrl(value);
            }
        }
    }

    return Array.from(urls);
}

function cleanLyricsPlainText(raw) {
    if (!raw) return "";
    const txt = String(raw).trim();
    if (txt.startsWith("<") && (txt.includes("<tt") || txt.includes("<p"))) {
        return txt
            .replace(/<span[^>]*role=["']x-(?:translation|roman)["'][^>]*>[\s\S]*?<\/span>/gi, "")
            .replace(/<br\s*\/?>/gi, "\n")
            .replace(/<\/p>/gi, "\n")
            .replace(/<[^>]+>/g, "")
            .replace(/[ \t]+\n/g, "\n")
            .replace(/\n{3,}/g, "\n\n")
            .trim();
    }
    return txt
        .split(/\r?\n/)
        .map((line) =>
            line
                .replace(/\[(\d{1,3}):(\d{2})(?:[.:](\d{1,3}))?\]/g, "")
                .replace(/<\d+:\d+(?:[.:]\d+)?>/g, "")
                .trim()
        )
        .filter((line) => line && !/^\[(ti|ar|al|au|by|offset|length|re|ve):/i.test(line))
        .join("\n");
}

function parseTracks(release) {
    let tracks = release?.tracks || [];
    if (typeof tracks === "string") {
        try { tracks = JSON.parse(tracks); } catch (_) { tracks = []; }
    }
    return Array.isArray(tracks) ? tracks : [];
}

function escapeAttr(str) {
    return String(str || "")
        .replace(/&/g, "&amp;")
        .replace(/"/g, "&quot;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;");
}

function injectSeoIntoHtml(response, seo) {
    if (!seo) return response;
    let headInjected = false;

    return new HTMLRewriter()
        .on("title", {
            element(el) {
                el.setInnerContent(seo.title);
            }
        })
        .on('meta[name="description"], meta[property^="og:"], meta[name^="twitter:"], link[rel="canonical"], script#schemaOrgData', {
            element(el) {
                el.remove();
            }
        })
        .on("head", {
            element(el) {
                if (headInjected) return;
                headInjected = true;

                const ogAudioTag = seo.audioUrl
                    ? `<meta property="og:audio" content="${escapeAttr(seo.audioUrl)}">\n    <meta property="og:audio:type" content="audio/mpeg">`
                    : "";

                el.append(
                    `
    <meta name="description" content="${escapeAttr(seo.description)}">
    <link rel="canonical" href="${escapeAttr(seo.canonicalUrl)}">
    <meta property="og:title" content="${escapeAttr(seo.title)}">
    <meta property="og:description" content="${escapeAttr(seo.description)}">
    <meta property="og:image" content="${escapeAttr(seo.imageUrl)}">
    <meta property="og:image:alt" content="${escapeAttr(seo.imageAlt || seo.title)}">
    <meta property="og:url" content="${escapeAttr(seo.canonicalUrl)}">
    <meta property="og:type" content="${escapeAttr(seo.ogType)}">
    <meta property="og:site_name" content="Morgann Music Lyrics">
    ${ogAudioTag}
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="${escapeAttr(seo.title)}">
    <meta name="twitter:description" content="${escapeAttr(seo.description)}">
    <meta name="twitter:image" content="${escapeAttr(seo.imageUrl)}">
    <meta name="twitter:image:alt" content="${escapeAttr(seo.imageAlt || seo.title)}">
    <script type="application/ld+json" id="schemaOrgData">${JSON.stringify(seo.schema).replace(/<\/script/gi, "<\\/script")}</script>
`,
                    { html: true }
                );
            }
        })
        .transform(response);
}

export async function onRequest(context) {
    const { request, env } = context;
    const url = new URL(request.url);
    const pathname = url.pathname;
    const baseUrl = `https://${url.hostname.toLowerCase()}`;

    if (
        pathname === "/" ||
        pathname === "/sitemap.xml" ||
        pathname.startsWith("/assets/") ||
        pathname.startsWith("/api/") ||
        /\.[a-z0-9]+$/i.test(pathname)
    ) {
        return context.next();
    }

    const segments = pathname.split("/").filter(Boolean).map((s) => slugify(decodeURIComponent(s)));
    let target = "/index.html";

    if (segments.length === 1) {
        target = "/_artiste.tpl";
    } else if (segments.length === 2) {
        target = "/_sortie.tpl";
    } else if (segments.length >= 3) {
        target = "/_piste.tpl";
    }

    const assetResponse = await env.ASSETS.fetch(new URL(target, url.origin));
    const headers = new Headers(assetResponse.headers);
    headers.set("Content-Type", "text/html; charset=utf-8");

    const baseResponse = new Response(assetResponse.body, {
        status: assetResponse.status,
        headers
    });

    if (!env.DB) return baseResponse;

    try {
        const [releasesRes, artistsRes] = await Promise.all([
            env.DB.prepare(
                `SELECT * FROM releases WHERE LOWER(status) IN ('direct', 'livrée', 'livree') ORDER BY created_at DESC`
            ).all(),
            env.DB.prepare(`SELECT * FROM artists`).all()
        ]);

        const releases = (releasesRes.results || []).filter(
            (r) => r.showOnMmcpCatalog !== false && r.show_on_mmcp_catalog !== 0
        );
        const artists = artistsRes.results || [];

        const artistSlug = segments[0];
        const releaseSlug = segments[1] || "";
        const trackSlug = segments[2] || "";

        const artistReleases = releases.filter(
            (r) => slugify(r.artist_name || r.artistName || "") === artistSlug
        );
        const artistRecord = artists.find(
            (a) => slugify(a.name || a.artist_name || "") === artistSlug
        );

        const artistName =
            artistRecord?.name ||
            artistRecord?.artist_name ||
            artistReleases[0]?.artist_name ||
            artistReleases[0]?.artistName ||
            "Artiste";

        const artistSameAs = extractSameAs(artistRecord);
        const artistPhoto = resolveSeoImageUrl(artistRecord?.avatar_url || artistRecord?.avatarUrl || artistRecord?.photo || artistRecord?.photoUrl || artistRecord?.photo_url || artistRecord?.profile_picture || artistRecord?.image_url);
        const artistLogo = resolveSeoImageUrl(artistRecord?.logoUrl || artistRecord?.logo_url);
        const artistBanner = resolveSeoImageUrl(artistRecord?.bannerUrl || artistRecord?.banner_url);
        const artistImages = [artistPhoto, artistLogo, artistBanner].filter(Boolean);
        const artistImage = artistImages[0] ||
            resolveSeoImageUrl(artistReleases[0]?.cover_url || artistReleases[0]?.coverUrl || artistReleases[0]?.pochetteHauteDefinition) ||
            DEFAULT_IMAGE;
        const artistImageAlt = artistPhoto ? `Photo de profil de ${artistName}` : artistLogo ? `Logo de ${artistName}` : `Bannière de ${artistName}`;

        if (segments.length === 1) {
            const canonicalUrl = `${baseUrl}/${artistSlug}/`;
            const description = `Retrouvez toutes les sorties et les paroles officielles de ${artistName} sur Morgann Music Lyrics.`;

            return injectSeoIntoHtml(baseResponse, {
                title: `${artistName} — Paroles et sorties sur Morgann Music Lyrics`,
                description,
                imageUrl: artistImage,
                imageAlt: artistImageAlt,
                canonicalUrl,
                ogType: "profile",
                schema: {
                    "@context": "https://schema.org",
                    "@type": "MusicGroup",
                    name: artistName,
                    url: canonicalUrl,
                    image: artistImages.length ? artistImages : artistImage,
                    ...(artistLogo ? { logo: artistLogo } : {}),
                    description,
                    ...(artistSameAs.length ? { sameAs: artistSameAs } : {}),
                    album: artistReleases.map((r) => ({
                        "@type": "MusicAlbum",
                        name: r.title,
                        url: `${baseUrl}/${artistSlug}/${slugify(r.title)}/`
                    }))
                }
            });
        }

        const release =
            artistReleases.find((r) => slugify(r.title || "") === releaseSlug || String(r.id) === releaseSlug) ||
            releases.find((r) => slugify(r.title || "") === releaseSlug || String(r.id) === releaseSlug);

        if (!release) return baseResponse;

        const releaseTitle = release.title || "Sortie";
        const releaseVersion = release.version_line || release.versionLine || release.version || "";
        const displayReleaseTitle = releaseVersion ? `${releaseTitle} (${releaseVersion})` : releaseTitle;
        const releaseCover = resolveSeoImageUrl(release.cover_url || release.coverUrl || release.pochetteHauteDefinition) || DEFAULT_IMAGE;
        const releaseSameAs = extractSameAs(release);

        if (release.id) {
            const mmLink = `https://link.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`;
            if (!releaseSameAs.includes(mmLink)) releaseSameAs.unshift(mmLink);
        }

        const tracks = parseTracks(release);

        if (segments.length === 2) {
            const canonicalUrl = `${baseUrl}/${artistSlug}/${releaseSlug}/`;
            const description = `Découvrez la tracklist et les paroles officielles de ${displayReleaseTitle} par ${artistName} sur Morgann Music Lyrics.`;

            return injectSeoIntoHtml(baseResponse, {
                title: `${displayReleaseTitle} de ${artistName} sur Morgann Music Lyrics`,
                description,
                imageUrl: releaseCover,
                imageAlt: `Pochette de ${displayReleaseTitle} de ${artistName}`,
                canonicalUrl,
                ogType: "music.album",
                schema: {
                    "@context": "https://schema.org",
                    "@type": "MusicAlbum",
                    name: displayReleaseTitle,
                    url: canonicalUrl,
                    image: releaseCover,
                    description,
                    ...(releaseSameAs.length ? { sameAs: releaseSameAs } : {}),
                    byArtist: {
                        "@type": "MusicGroup",
                        name: artistName,
                        url: `${baseUrl}/${artistSlug}/`,
                        ...(artistSameAs.length ? { sameAs: artistSameAs } : {})
                    },
                    track: tracks.map((t, idx) => {
                        const tTitle = typeof t === "object" ? (t.title || t.name || `Piste ${idx + 1}`) : String(t);
                        return {
                            "@type": "MusicRecording",
                            position: idx + 1,
                            name: tTitle,
                            url: `${baseUrl}/${artistSlug}/${releaseSlug}/${slugify(tTitle)}/`
                        };
                    })
                }
            });
        }

        const track =
            tracks.find((t, idx) => {
                const tTitle = typeof t === "object" ? (t.title || t.name || `Piste ${idx + 1}`) : String(t);
                return slugify(tTitle) === trackSlug || String(t?.id || "") === trackSlug;
            }) || (tracks.length === 1 ? tracks[0] : null);

        if (!track) return baseResponse;

        const isObj = typeof track === "object";
        const rawTrackTitle = isObj ? (track.title || track.name || "Piste") : String(track);
        const trackVersion = isObj ? (track.version || track.versionLine || track.version_line || "") : "";
        const displayTrackTitle = trackVersion ? `${rawTrackTitle} (${trackVersion})` : rawTrackTitle;

        const isSingleTrackRelease =
            tracks.length === 1 || (String(release.type || "").toLowerCase() === "single" && tracks.length <= 1);

        const pageTitle = isSingleTrackRelease
            ? `Paroles de ${displayReleaseTitle} de ${artistName} sur Morgann Music Lyrics`
            : `Paroles de ${displayTrackTitle} (${displayReleaseTitle}) de ${artistName} sur Morgann Music Lyrics`;

        const rawLyrics = isObj
            ? String(track.lyricsText || track.lyrics_text || track.lyrics || track.paroles || "").trim()
            : "";

        const plainLyrics = cleanLyricsPlainText(rawLyrics);
        const audioRaw = isObj ? (track.audioUrl || track.audio_url || track.fileUrl || track.file_url || track.url) : "";
        const audioUrl = audioRaw ? resolveMediaUrl(audioRaw) : "";

        const canonicalUrl = `${baseUrl}/${artistSlug}/${releaseSlug}/${trackSlug}/`;
        const excerpt = plainLyrics
            ? plainLyrics.split("\n").slice(0, 3).join(" / ").slice(0, 155)
            : `Paroles officielles de ${displayTrackTitle} par ${artistName} (${displayReleaseTitle}).`;

        return injectSeoIntoHtml(baseResponse, {
            title: pageTitle,
            description: `${displayTrackTitle} — ${artistName} (${displayReleaseTitle}) : ${excerpt}`,
            imageUrl: releaseCover,
            imageAlt: `Pochette de ${displayReleaseTitle} de ${artistName}`,
            audioUrl,
            canonicalUrl,
            ogType: "music.song",
            schema: {
                "@context": "https://schema.org",
                "@type": "MusicComposition",
                name: displayTrackTitle,
                url: canonicalUrl,
                image: releaseCover,
                description: `Paroles de ${displayTrackTitle}, interprété par ${artistName} sur la sortie ${displayReleaseTitle}.`,
                composer: {
                    "@type": "MusicGroup",
                    name: artistName,
                    url: `${baseUrl}/${artistSlug}/`,
                    ...(artistSameAs.length ? { sameAs: artistSameAs } : {})
                },
                inAlbum: {
                    "@type": "MusicAlbum",
                    name: displayReleaseTitle,
                    url: `${baseUrl}/${artistSlug}/${releaseSlug}/`,
                    ...(releaseSameAs.length ? { sameAs: releaseSameAs } : {})
                },
                recordedAs: {
                    "@type": "MusicRecording",
                    name: displayTrackTitle,
                    ...(audioUrl ? { audio: audioUrl } : {}),
                    byArtist: {
                        "@type": "MusicGroup",
                        name: artistName,
                        ...(artistSameAs.length ? { sameAs: artistSameAs } : {})
                    }
                },
                lyrics: {
                    "@type": "CreativeWork",
                    text: plainLyrics
                }
            }
        });
    } catch (err) {
        console.error("Erreur SSR SEO middleware :", err);
        return baseResponse;
    }
}
