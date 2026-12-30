<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sortie — Morgann Music Lyrics</title>
    <meta name="description" id="metaDesc"
        content="Découvrez les paroles officielles de cette sortie sur Morgann Music Lyrics.">
    <link rel="canonical" id="canonicalLink" href="https://lyrics.morgannmusic.uk/">

    <meta property="og:title" id="metaOgTitle" content="Sortie — Morgann Music Lyrics">
    <meta property="og:description" id="metaOgDesc"
        content="Découvrez les paroles officielles de cette sortie sur Morgann Music Lyrics.">
    <meta property="og:image" id="metaOgImage" content="https://mm-cp.uk/assets/img/icons/sombre.png">
    <meta property="og:type" content="music.album">
    <meta property="og:site_name" content="Morgann Music Lyrics">

    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" id="metaTwitterTitle" content="Sortie — Morgann Music Lyrics">
    <meta name="twitter:description" id="metaTwitterDesc"
        content="Découvrez les paroles officielles de cette sortie sur Morgann Music Lyrics.">
    <meta name="twitter:image" id="metaTwitterImage" content="https://mm-cp.uk/assets/img/icons/sombre.png">

    <script type="application/ld+json" id="schemaOrgData"></script>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="/assets/navbar/navbar.css">
    <link rel="stylesheet" href="/assets/css/style.css">

    <style>
        body {
            position: relative;
            overflow-x: hidden;
        }

        .flipped-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100vh;
            z-index: -1;
            pointer-events: none;
            overflow: hidden;
        }

        .flipped-backdrop-layer {
            position: absolute;
            top: 0;
            left: -5%;
            width: 110%;
            height: 92vh;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            transform: scaleY(-1) scale(1.12);
            filter: blur(54px) saturate(165%) brightness(1.04);
            opacity: 0.62;
            -webkit-mask-image: linear-gradient(to top,
                    rgba(0, 0, 0, 0.95) 0%,
                    rgba(0, 0, 0, 0.72) 38%,
                    rgba(0, 0, 0, 0.25) 72%,
                    rgba(0, 0, 0, 0) 100%);
            mask-image: linear-gradient(to top,
                    rgba(0, 0, 0, 0.95) 0%,
                    rgba(0, 0, 0, 0.72) 38%,
                    rgba(0, 0, 0, 0.25) 72%,
                    rgba(0, 0, 0, 0) 100%);
            transition: opacity 0.5s ease;
        }

        @media (prefers-color-scheme: dark) {
            .flipped-backdrop-layer {
                filter: blur(58px) saturate(180%) brightness(0.68);
                opacity: 0.72;
            }
        }

        .release-page-wrapper {
            width: 100%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .release-hero-section {
            width: 100%;
            max-width: 780px;
            padding: 48px 20px 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .cover-wrapper {
            width: 300px;
            height: 300px;
            position: relative;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            border: 1px solid var(--border-color);
            background: var(--bg-card);
            margin-bottom: 22px;
        }

        .cover-img,
        .cover-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .cover-video {
            position: absolute;
            inset: 0;
            opacity: 0;
            visibility: hidden;
            z-index: 2;
            transition: opacity 0.3s ease;
        }

        /* La pochette statique reste presente dans le DOM pour les robots d'indexation ;
           la video animee la recouvre (position absolute, z-index: 2). */
        .cover-wrapper.is-video-ready .cover-video {
            opacity: 1;
            visibility: visible;
        }

        .release-title {
            font-size: clamp(1.75rem, 4vw, 2.5rem);
            font-weight: 800;
            color: var(--text-primary);
            line-height: 1.15;
            letter-spacing: -0.03em;
            margin-bottom: 6px;
        }

        .release-artist-meta {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: baseline;
            gap: 6px 10px;
            margin-bottom: 20px;
        }

        .release-artist-link {
            font-size: 1.05rem;
            font-weight: 700;
            color: var(--text-secondary);
            text-decoration: none;
            transition: color 0.2s ease, opacity 0.2s ease;
        }

        .release-artist-link:hover {
            color: var(--text-primary);
            text-decoration: underline;
        }

        .release-feats-text {
            font-size: 0.98rem;
            font-weight: 600;
            color: var(--text-secondary);
        }

        .release-feat-link {
            color: var(--text-primary);
            font-weight: 700;
            text-decoration: none;
        }

        .release-feat-link:hover {
            text-decoration: underline;
        }

        .mm-link-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 13px 24px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.92rem;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 8px 22px rgba(252, 143, 176, 0.28);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .mm-link-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(252, 143, 176, 0.4);
        }

        .mm-link-btn svg {
            width: 18px;
            height: 18px;
            flex-shrink: 0;
        }

        .release-content {
            width: 100%;
            max-width: 780px;
            padding: 12px 20px 80px;
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .tracks-card {
            background: var(--bg-card);
            backdrop-filter: blur(22px) saturate(160%);
            -webkit-backdrop-filter: blur(22px) saturate(160%);
            border: 1px solid var(--border-color);
            border-radius: 26px;
            padding: 22px;
            box-shadow: var(--shadow-soft);
        }

        .tracks-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
            padding: 0 4px;
        }

        .tracks-header h2 {
            font-size: 1.15rem;
            font-weight: 800;
            color: var(--text-primary);
            letter-spacing: -0.02em;
        }

        .tracks-badge {
            font-size: 0.78rem;
            font-weight: 600;
            padding: 4px 11px;
            border-radius: 999px;
            background: var(--pill-bg);
            color: var(--text-secondary);
        }

        .tracks-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .track-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding: 13px 16px;
            border-radius: 18px;
            background: var(--pill-bg);
            border: 1px solid var(--border-color);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .track-item:not(.is-disabled):hover {
            transform: translateX(3px);
            background: var(--bg-card-hover);
        }

        .track-item.is-disabled {
            opacity: 0.48;
            filter: grayscale(0.85);
        }

        .track-left {
            display: flex;
            align-items: center;
            gap: 12px;
            flex: 1;
            min-width: 0;
        }

        .track-num {
            font-size: 0.85rem;
            font-weight: 800;
            color: var(--text-secondary);
            width: 24px;
            flex-shrink: 0;
        }

        .track-info {
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .track-name {
            font-size: 0.96rem;
            font-weight: 700;
            color: var(--text-primary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .track-feats-line {
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--text-secondary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 2px;
        }

        .track-no-lyrics-hint {
            font-size: 0.74rem;
            font-weight: 500;
            color: var(--text-secondary);
            margin-top: 2px;
        }

        .track-actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-shrink: 0;
        }

        .btn-track-lyrics {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 15px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 700;
            text-decoration: none;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 4px 14px rgba(252, 143, 176, 0.25);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-track-lyrics:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(252, 143, 176, 0.38);
        }

        .btn-track-play {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 14px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 600;
            text-decoration: none;
            color: var(--text-primary);
            background: var(--bg-card);
            border: 1px solid var(--border-color);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .btn-track-play:hover {
            transform: translateY(-1px);
            background: var(--bg-card-hover);
        }

        .back-links-row {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 12px;
            margin-top: 8px;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 22px;
            border-radius: 999px;
            background: var(--bg-card);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid var(--border-color);
            color: var(--text-primary);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            box-shadow: var(--shadow-soft);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .back-btn:hover {
            transform: translateY(-2px);
            background: var(--bg-card-hover);
        }

        .state-box {
            padding: 90px 20px;
            text-align: center;
            color: var(--text-secondary);
            font-weight: 600;
            font-size: 1rem;
        }

        @media (max-width: 680px) {
            .cover-wrapper {
                width: 240px;
                height: 240px;
            }

            .track-item {
                flex-direction: column;
                align-items: stretch;
                gap: 12px;
            }

            .track-actions {
                width: 100%;
                justify-content: flex-end;
            }

            .btn-track-lyrics,
            .btn-track-play {
                flex: 1;
                justify-content: center;
                text-align: center;
            }
        }
    </style>
</head>

<body>
    <div class="flipped-backdrop" id="flippedBackdrop" hidden>
        <div class="flipped-backdrop-layer" id="flippedBackdropLayer"></div>
    </div>

    <div id="navbar-root"></div>

    <div class="release-page-wrapper" id="releasePageWrapper">
        <div class="state-box">Chargement de la sortie...</div>
    </div>

    <footer class="footer">
        <p>&copy; 2026 Morgann Music Platforms — Morgann Music Lyrics</p>
    </footer>

    <script src="/assets/navbar/navbar.js"></script>
    <script>
        const API_BASE = "https://api.worker.mm-cp.uk";

        function slugify(text) {
            return String(text || "")
                .normalize("NFD")
                .replace(/[\u0300-\u036f]/g, "")
                .toLowerCase()
                .replace(/[^a-z0-9]+/g, "-")
                .replace(/^-+|-+$/g, "") || "inconnu";
        }

        function escapeHtml(text) {
            return String(text || "").replace(/[&<>"']/g, (c) => ({
                "&": "&amp;",
                "<": "&lt;",
                ">": "&gt;",
                '"': "&quot;",
                "'": "&#39;"
            }[c]));
        }

        function parseArrayField(val) {
            if (Array.isArray(val)) return val;
            if (typeof val === "string" && val.trim()) {
                try {
                    const parsed = JSON.parse(val);
                    if (Array.isArray(parsed)) return parsed;
                } catch (e) { }
            }
            return [];
        }

        async function loadFeatsMap() {
            const map = new Map();
            try {
                const res = await fetch(`${API_BASE}/api/feats`);
                if (!res.ok) return map;
                const data = await res.json();
                const all = [];
                if (Array.isArray(data)) all.push(...data);
                else {
                    if (Array.isArray(data.feats)) all.push(...data.feats);
                    if (Array.isArray(data.legacyFeats)) all.push(...data.legacyFeats);
                }
                all.forEach((item) => {
                    if (!item) return;
                    if (item.id !== undefined && item.id !== null && item.name) {
                        map.set(String(item.id), String(item.name));
                    }
                    if (item.name) {
                        map.set(String(item.name), String(item.name));
                    }
                });
            } catch (e) {
                console.warn("Impossible de charger les feats :", e);
            }
            return map;
        }

        function resolveFeatsList(rawFeats, featsMap) {
            const list = parseArrayField(rawFeats);
            const names = [];
            list.forEach((entry) => {
                if (!entry && entry !== 0) return;
                if (typeof entry === "object") {
                    const label = entry.name || featsMap.get(String(entry.id ?? "")) || "";
                    if (label && !names.includes(label)) names.push(label);
                } else {
                    const key = String(entry).trim();
                    if (!key) return;
                    const label = featsMap.get(key) || key;
                    if (!names.includes(label)) names.push(label);
                }
            });
            return names;
        }

        function formatArtistWithFeats(artistName, featNames) {
            if (!featNames || featNames.length === 0) return artistName;
            return `${artistName} feat. ${featNames.join(", ")}`;
        }

        function resolveMediaUrl(url) {
            if (!url) return "";
            const val = String(url).trim();
            if (!val) return "";
            if (val.startsWith("http://") || val.startsWith("https://")) {
                if (val.includes("stock.mm-cp.uk")) return val;
                if (!val.includes(API_BASE)) {
                    return `${API_BASE}/api/proxy-download?url=${encodeURIComponent(val)}`;
                }
                return val;
            }
            if (val.startsWith("/")) return `${API_BASE}${val}`;
            return `${API_BASE}/api/files/${encodeURIComponent(val)}`;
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

        function getRouteParams() {
            const urlParams = new URLSearchParams(window.location.search);
            const idParam = urlParams.get("id");
            const artistParam = urlParams.get("artiste") || urlParams.get("artist");
            const releaseParam = urlParams.get("sortie") || urlParams.get("release") || urlParams.get("slug");

            if (idParam) {
                return {
                    releaseId: idParam,
                    artistSlug: artistParam ? slugify(decodeURIComponent(artistParam)) : "",
                    releaseSlug: releaseParam ? slugify(decodeURIComponent(releaseParam)) : ""
                };
            }

            const segments = window.location.pathname
                .replace(/\.html$/i, "")
                .split("/")
                .filter(Boolean);

            if (segments.length >= 2) {
                return {
                    releaseId: "",
                    artistSlug: slugify(decodeURIComponent(segments[0])),
                    releaseSlug: slugify(decodeURIComponent(segments[1]))
                };
            }

            return {
                releaseId: "",
                artistSlug: artistParam ? slugify(decodeURIComponent(artistParam)) : "",
                releaseSlug: releaseParam ? slugify(decodeURIComponent(releaseParam)) : ""
            };
        }

        function applyFlippedBackdrop(imageUrl) {
            if (!imageUrl) return;
            const backdrop = document.getElementById("flippedBackdrop");
            const layer = document.getElementById("flippedBackdropLayer");
            if (!backdrop || !layer) return;

            layer.style.backgroundImage = `url("${imageUrl.replace(/"/g, '\\"')}")`;
            backdrop.hidden = false;
        }

        async function loadReleasePage() {
            const wrapper = document.getElementById("releasePageWrapper");
            const { releaseId, artistSlug, releaseSlug } = getRouteParams();

            try {
                let release = null;
                const featsMap = await loadFeatsMap();

                if (releaseId) {
                    const res = await fetch(`${API_BASE}/api/releases/${encodeURIComponent(releaseId)}`);
                    if (res.ok) {
                        const data = await res.json();
                        release = data.release || data;
                    }
                }

                if (!release && releaseSlug) {
                    const res = await fetch(`${API_BASE}/api/releases`);
                    if (res.ok) {
                        const data = await res.json();
                        const releases = data.releases || [];
                        release = releases.find((r) => {
                            if (r.showOnMmcpCatalog === false) return false;
                            const rSlug = slugify(r.title || "");
                            const aSlug = slugify(r.artistName || r.artist_name || "");
                            const titleMatch = rSlug === releaseSlug || String(r.id) === releaseSlug;
                            if (!titleMatch) return false;
                            return artistSlug ? aSlug === artistSlug : true;
                        });
                    }
                }

                if (!release) {
                    wrapper.innerHTML = `<div class="state-box">Sortie introuvable sur Morgann Music Lyrics.</div>`;
                    return;
                }

                renderReleasePage(release, featsMap);
            } catch (err) {
                console.error("Erreur chargement page sortie :", err);
                wrapper.innerHTML = `<div class="state-box">Erreur lors du chargement de la sortie.</div>`;
            }
        }

        function renderReleasePage(release, featsMap = new Map()) {
            const wrapper = document.getElementById("releasePageWrapper");
            const defaultCover = "https://mm-cp.uk/assets/img/icons/sombre.png";

            const title = release.title || "Sortie sans titre";
            const releaseVersion = release.versionLine || release.version_line || release.version || "";
            const displayTitle = releaseVersion ? `${title} (${releaseVersion})` : title;
            const artistName = release.artistName || release.artist_name || "Artiste";
            const releaseFeats = resolveFeatsList(release.feats, featsMap);
            const artistWithFeats = formatArtistWithFeats(artistName, releaseFeats);

            const artistSlug = slugify(artistName);
            const releaseSlug = slugify(title);

            const coverUrl = resolveMediaUrl(release.coverUrl || release.cover_url || release.pochetteHauteDefinition) || defaultCover;
            const animatedCoverUrl = resolveMediaUrl(release.animatedCoverUrl || release.animated_cover_url || release.appleMotion11);

            const canonicalUrl = `${window.location.origin}/${artistSlug}/${releaseSlug}/`;
            const shareDesc = `Découvrez la tracklist et les paroles officielles de "${displayTitle}" par ${artistWithFeats} sur Morgann Music Lyrics.`;

            document.title = `${displayTitle} — ${artistWithFeats} | Morgann Music Lyrics`;
            document.getElementById("metaDesc")?.setAttribute("content", shareDesc);
            document.getElementById("canonicalLink")?.setAttribute("href", canonicalUrl);
            document.getElementById("metaOgTitle")?.setAttribute("content", `${displayTitle} — ${artistWithFeats} | Morgann Music Lyrics`);
            document.getElementById("metaOgDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaOgImage")?.setAttribute("content", coverUrl);
            document.getElementById("metaTwitterTitle")?.setAttribute("content", `${displayTitle} — ${artistWithFeats} | Morgann Music Lyrics`);
            document.getElementById("metaTwitterDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaTwitterImage")?.setAttribute("content", coverUrl);

            const schemaTag = document.getElementById("schemaOrgData");
            if (schemaTag) {
                schemaTag.textContent = JSON.stringify(
                    {
                        "@context": "https://schema.org",
                        "@type": "MusicAlbum",
                        name: displayTitle,
                        url: canonicalUrl,
                        image: coverUrl,
                        description: shareDesc,
                        byArtist: {
                            "@type": "MusicGroup",
                            name: artistWithFeats
                        }
                    },
                    null,
                    2
                );
            }

            applyFlippedBackdrop(coverUrl);
            window.MMNavbarColors?.setFromImage(coverUrl);

            const mmLinkUrl = release.id
                ? `https://link.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`
                : `https://link.morgannmusic.uk/`;

            const mmPlayUrl = release.id
                ? `https://play.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`
                : `https://play.morgannmusic.uk/`;

            const tracks = parseArrayField(release.tracks);

            const releaseFeatsHtml = releaseFeats.length > 0
                ? `<span class="release-feats-text">feat. ${releaseFeats.map((f) => `<a href="/${slugify(f)}/" class="release-feat-link">${escapeHtml(f)}</a>`).join(", ")}</span>`
                : "";

            const tracksHtml = tracks.length > 0
                ? tracks.map((track, index) => {
                    const isObj = track && typeof track === "object";
                    const rawTrackTitle = isObj ? (track.title || track.name || `Piste ${index + 1}`) : String(track);
                    const trackVersion = isObj ? (track.version || track.versionLine || track.version_line || "") : "";
                    const fullTrackTitle = trackVersion ? `${rawTrackTitle} (${trackVersion})` : rawTrackTitle;
                    const trackSlug = slugify(rawTrackTitle);
                    const hasLyrics = isObj && trackHasLyrics(track);
                    const trackLyricsUrl = `/${artistSlug}/${releaseSlug}/${trackSlug}/`;
                    const trackFeats = isObj ? resolveFeatsList(track.feats, featsMap) : [];
                    const trackFeatsHtml = trackFeats.length > 0
                        ? `<span class="track-feats-line">feat. ${escapeHtml(trackFeats.join(", "))}</span>`
                        : "";

                    return `
                        <li class="track-item ${hasLyrics ? "" : "is-disabled"}">
                            <div class="track-left">
                                <span class="track-num">${String(index + 1).padStart(2, "0")}</span>
                                <div class="track-info">
                                    <span class="track-name">${escapeHtml(fullTrackTitle)}</span>
                                    ${trackFeatsHtml}
                                    ${!hasLyrics ? `<span class="track-no-lyrics-hint">Aucune parole disponible</span>` : ""}
                                </div>
                            </div>
                            <div class="track-actions">
                                ${hasLyrics ? `
                                    <a href="${trackLyricsUrl}" class="btn-track-lyrics">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M9 18V5l12-2v13"></path>
                                            <circle cx="6" cy="18" r="3"></circle>
                                            <circle cx="18" cy="16" r="3"></circle>
                                        </svg>
                                        <span>Paroles</span>
                                    </a>
                                ` : ""}
                                <a href="${mmPlayUrl}" target="_blank" rel="noopener noreferrer" class="btn-track-play">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor">
                                        <polygon points="5 3 19 12 5 21 5 3"></polygon>
                                    </svg>
                                    <span>Écouter sur Morgann Music Play</span>
                                </a>
                            </div>
                        </li>
                    `;
                }).join("")
                : `<li style="text-align:center; padding: 18px; color: var(--text-secondary); font-size: 0.92rem;">Aucune piste enregistrée pour cette sortie.</li>`;

            wrapper.innerHTML = `
                <section class="release-hero-section">
                    <div class="cover-wrapper" id="coverWrapper">
                        <img src="${coverUrl}" alt="Pochette de ${escapeHtml(displayTitle)} de ${escapeHtml(artistName)}" class="cover-img" onerror="this.src='${defaultCover}'">
                        ${animatedCoverUrl ? `<video src="${animatedCoverUrl}" poster="${coverUrl}" autoplay loop muted playsinline preload="metadata" class="cover-video"></video>` : ""}
                    </div>
                    <h1 class="release-title">${escapeHtml(displayTitle)}</h1>
                    <div class="release-artist-meta">
                        <a href="/${artistSlug}/" class="release-artist-link">${escapeHtml(artistName)}</a>
                        ${releaseFeatsHtml}
                    </div>

                    <a href="${mmLinkUrl}" target="_blank" rel="noopener noreferrer" class="mm-link-btn">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path>
                            <polyline points="15 3 21 3 21 9"></polyline>
                            <line x1="10" y1="14" x2="21" y2="3"></line>
                        </svg>
                        <span>Morgann Music Link</span>
                    </a>
                </section>

                <main class="release-content">
                    <div class="tracks-card">
                        <div class="tracks-header">
                            <h2>Tracklist</h2>
                            <span class="tracks-badge">${tracks.length} ${tracks.length > 1 ? "pistes" : "piste"}</span>
                        </div>
                        <ul class="tracks-list">${tracksHtml}</ul>
                    </div>

                    <div class="back-links-row">
                        <a href="/${artistSlug}/" class="back-btn">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                                <line x1="19" y1="12" x2="5" y2="12"></line>
                                <polyline points="12 19 5 12 12 5"></polyline>
                            </svg>
                            <span>Page de ${escapeHtml(artistName)}</span>
                        </a>
                        <a href="/" class="back-btn">
                            <span>Accueil Lyrics</span>
                        </a>
                    </div>
                </main>
            `;

            const coverWrapper = document.getElementById("coverWrapper");
            if (coverWrapper) {
                const video = coverWrapper.querySelector("video");
                if (video) {
                    video.addEventListener("loadeddata", () => coverWrapper.classList.add("is-video-ready"), { once: true });
                }
            }
        }

        window.addEventListener("DOMContentLoaded", loadReleasePage);
    </script>
</body>

</html>
