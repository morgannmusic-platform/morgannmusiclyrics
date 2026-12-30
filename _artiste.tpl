<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Artiste — Morgann Music Lyrics</title>
    <meta name="description" id="metaDesc"
        content="Découvrez les paroles officielles et les sorties de l'artiste sur Morgann Music Lyrics.">
    <link rel="canonical" id="canonicalLink" href="https://lyrics.morgannmusic.uk/">

    <meta property="og:title" id="metaOgTitle" content="Artiste — Morgann Music Lyrics">
    <meta property="og:description" id="metaOgDesc"
        content="Découvrez les paroles officielles et les sorties de l'artiste.">
    <meta property="og:image" id="metaOgImage" content="https://mm-cp.uk/assets/img/icons/sombre.png">
    <meta property="og:type" content="profile">
    <meta property="og:site_name" content="Morgann Music Lyrics">

    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" id="metaTwitterTitle" content="Artiste — Morgann Music Lyrics">
    <meta name="twitter:description" id="metaTwitterDesc"
        content="Découvrez les paroles officielles et les sorties de l'artiste.">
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
            background-position: center top;
            background-repeat: no-repeat;
            transform: scaleY(-1) scale(1.12);
            filter: blur(52px) saturate(165%) brightness(1.04);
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
                filter: blur(56px) saturate(180%) brightness(0.68);
                opacity: 0.72;
            }
        }

        .artist-page-wrapper {
            width: 100%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .header-section {
            width: 100%;
            position: relative;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .banner-wrapper {
            width: 100%;
            height: 460px;
            margin-top: -62px;
            position: relative;
            overflow: hidden;
        }

        .banner-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            filter: brightness(0.92);
            will-change: filter;
            transition: filter 0.1s ease-out;
            -webkit-mask-image: linear-gradient(to bottom,
                    rgba(0, 0, 0, 1) 52%,
                    rgba(0, 0, 0, 0.55) 78%,
                    rgba(0, 0, 0, 0) 100%);
            mask-image: linear-gradient(to bottom,
                    rgba(0, 0, 0, 1) 52%,
                    rgba(0, 0, 0, 0.55) 78%,
                    rgba(0, 0, 0, 0) 100%);
        }

        .banner-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 170px;
            display: flex;
            align-items: flex-end;
            justify-content: center;
            padding-bottom: 24px;
            pointer-events: none;
        }

        .profile-hero-section {
            width: 100%;
            padding: 52px 20px 28px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 18px;
            text-align: center;
        }

        .profile-avatar-wrapper {
            width: 164px;
            height: 164px;
            border-radius: 50%;
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            border: 3px solid var(--border-color);
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
        }

        .profile-avatar-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .artist-title-container {
            position: relative;
            text-align: center;
            z-index: 10;
            pointer-events: auto;
        }

        .artist-name-blurred {
            font-size: clamp(2rem, 4.5vw, 3.1rem);
            font-weight: 800;
            color: #ffffff;
            position: relative;
            padding: 6px 22px;
            display: inline-block;
            letter-spacing: -0.03em;
            text-shadow: 0 4px 16px rgba(0, 0, 0, 0.65);
        }

        .artist-name-blurred::before {
            content: attr(data-text);
            position: absolute;
            inset: 0;
            z-index: -1;
            filter: blur(10px);
            background: rgba(0, 0, 0, 0.45);
            border-radius: 16px;
        }

        .artist-name-plain {
            font-size: clamp(2rem, 4.5vw, 2.8rem);
            font-weight: 800;
            letter-spacing: -0.03em;
            color: var(--text-primary);
        }

        .artist-logo {
            max-height: 120px;
            max-width: 360px;
            object-fit: contain;
            filter: drop-shadow(0 6px 16px rgba(0, 0, 0, 0.5));
        }

        .artist-content {
            width: 100%;
            max-width: 1040px;
            padding: 16px 20px 80px;
            display: flex;
            flex-direction: column;
            gap: 28px;
        }

        .artist-top-bar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            background: var(--bg-card);
            backdrop-filter: blur(22px) saturate(160%);
            -webkit-backdrop-filter: blur(22px) saturate(160%);
            border: 1px solid var(--border-color);
            border-radius: 24px;
            padding: 18px 22px;
            box-shadow: var(--shadow-soft);
        }

        .artist-meta-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
            flex: 1;
            min-width: 220px;
        }

        .artist-genres {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .genre-tag {
            background: var(--pill-bg);
            color: var(--text-primary);
            padding: 5px 13px;
            border-radius: 999px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .artist-bio {
            font-size: 0.92rem;
            color: var(--text-secondary);
            line-height: 1.55;
        }

        .mm-link-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 13px 22px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.92rem;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 8px 22px rgba(252, 143, 176, 0.28);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            white-space: nowrap;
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

        .release-meta-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
            margin-top: 8px;
        }

        .release-type-badge {
            font-size: 0.72rem;
            font-weight: 600;
            padding: 3px 9px;
            border-radius: 8px;
            background: var(--pill-bg);
            color: var(--text-secondary);
        }

        .release-tracks-count {
            font-size: 0.75rem;
            font-weight: 500;
            color: var(--text-secondary);
        }

        .back-home-container {
            display: flex;
            justify-content: center;
            margin-top: 12px;
        }

        .back-home-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 24px;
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

        .back-home-btn:hover {
            transform: translateY(-2px);
            background: var(--bg-card-hover);
        }

        .hidden {
            display: none !important;
        }

        @media (max-width: 768px) {

            .banner-wrapper,
            .mobile-pdp-banner {
                width: 100%;
                height: 360px;
                margin-top: -62px;
                position: relative;
                overflow: hidden;
            }

            .mobile-pdp-img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                filter: brightness(0.92);
                -webkit-mask-image: linear-gradient(to bottom,
                        rgba(0, 0, 0, 1) 52%,
                        rgba(0, 0, 0, 0.55) 78%,
                        rgba(0, 0, 0, 0) 100%);
                mask-image: linear-gradient(to bottom,
                        rgba(0, 0, 0, 1) 52%,
                        rgba(0, 0, 0, 0.55) 78%,
                        rgba(0, 0, 0, 0) 100%);
            }

            .mobile-pdp-overlay {
                position: absolute;
                bottom: 0;
                left: 0;
                width: 100%;
                height: 150px;
                display: flex;
                align-items: flex-end;
                justify-content: center;
                padding-bottom: 20px;
            }

            .artist-top-bar {
                flex-direction: column;
                align-items: stretch;
            }

            .mm-link-btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>
    <div class="flipped-backdrop" id="flippedBackdrop" hidden>
        <div class="flipped-backdrop-layer" id="flippedBackdropLayer"></div>
    </div>

    <div id="navbar-root"></div>

    <div class="artist-page-wrapper" id="artistPageWrapper">
        <div id="headerSectionContainer" style="width: 100%;"></div>

        <main class="artist-content">
            <div class="artist-top-bar" id="artistTopBar">
                <div class="artist-meta-group" id="artistMetaGroup">
                    <div class="artist-genres" id="artistGenresList"></div>
                    <div class="artist-bio hidden" id="artistBio"></div>
                </div>
                <a href="https://link.morgannmusic.uk" target="_blank" rel="noopener" class="mm-link-btn"
                    id="mmLinkBtn">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"
                        stroke-linejoin="round">
                        <path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path>
                        <polyline points="15 3 21 3 21 9"></polyline>
                        <line x1="10" y1="14" x2="21" y2="3"></line>
                    </svg>
                    <span>Afficher sur Morgann Music Link</span>
                </a>
            </div>

            <section class="section-block">
                <div class="section-header">
                    <h2 id="releasesSectionTitle">Sorties avec paroles</h2>
                </div>
                <div class="grid-tracks" id="artistReleasesGrid"></div>
                <div class="empty-state hidden" id="artistReleasesEmpty">
                    Aucune sortie avec paroles enregistrées pour cet artiste.
                </div>
            </section>

            <div class="back-home-container">
                <a href="/" class="back-home-btn">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                        stroke-width="2.2">
                        <line x1="19" y1="12" x2="5" y2="12"></line>
                        <polyline points="12 19 5 12 12 5"></polyline>
                    </svg>
                    Retour à l'accueil
                </a>
            </div>
        </main>
    </div>

    <footer class="footer">
        <p>&copy; 2026 Morgann Music Platforms — Morgann Music Lyrics</p>
    </footer>

    <script src="/assets/navbar/navbar.js"></script>
    <script>
        const API_BASE = "https://api.worker.mm-cp.uk";
        let HAS_HERO_BANNER = false;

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

        function getArtistSlugFromLocation() {
            const urlParams = new URLSearchParams(window.location.search);
            const paramSlug = urlParams.get("slug") || urlParams.get("artiste") || urlParams.get("id") || urlParams.get("name");
            if (paramSlug) return slugify(decodeURIComponent(paramSlug));

            const segments = window.location.pathname
                .replace(/\.html$/i, "")
                .split("/")
                .filter(Boolean);

            if (segments.length > 0 && segments[0].toLowerCase() !== "artiste") {
                return slugify(decodeURIComponent(segments[0]));
            }
            return "";
        }

        function syncNavbarBannerState() {
            const navbar = document.querySelector(".mm-navbar");
            if (!navbar) return;

            if (HAS_HERO_BANNER && window.scrollY < 260) {
                navbar.classList.add("on-hero-banner");
            } else {
                navbar.classList.remove("on-hero-banner");
            }
        }

        document.addEventListener("mm:navbar-ready", syncNavbarBannerState);
        window.addEventListener("scroll", syncNavbarBannerState, { passive: true });

        function applyFlippedBackdrop(imageUrl) {
            if (!imageUrl) return;
            const backdrop = document.getElementById("flippedBackdrop");
            const layer = document.getElementById("flippedBackdropLayer");
            if (!backdrop || !layer) return;

            layer.style.backgroundImage = `url("${imageUrl.replace(/"/g, '\\"')}")`;
            backdrop.hidden = false;
        }

        async function loadArtistPage() {
            const targetSlug = getArtistSlugFromLocation();

            try {
                const [artistsRes, releasesRes] = await Promise.all([
                    fetch(`${API_BASE}/api/artists`).then((r) => r.json()).catch(() => ({ artists: [] })),
                    fetch(`${API_BASE}/api/releases`).then((r) => r.json()).catch(() => ({ releases: [] }))
                ]);

                const artists = artistsRes.artists || [];
                const releases = releasesRes.releases || [];

                let artist = null;
                if (targetSlug) {
                    artist = artists.find(
                        (a) =>
                            String(a.id) === targetSlug ||
                            (a.name && slugify(a.name) === targetSlug)
                    );
                }

                if (!artist && targetSlug) {
                    const matchingRelease = releases.find(
                        (r) => r.artistName && slugify(r.artistName) === targetSlug
                    );
                    if (matchingRelease) {
                        artist = {
                            id: "",
                            name: matchingRelease.artistName,
                            photo: matchingRelease.coverUrl || ""
                        };
                    }
                }

                if (!artist) {
                    document.getElementById("artistPageWrapper").innerHTML =
                        '<div style="padding: 80px 20px; text-align: center;">Artiste introuvable.</div>';
                    return;
                }

                renderArtist(artist, releases);
            } catch (err) {
                console.error("Erreur chargement page artiste :", err);
                document.getElementById("artistPageWrapper").innerHTML =
                    '<div style="padding: 80px 20px; text-align: center;">Erreur lors du chargement des données.</div>';
            }
        }

        function renderArtist(artist, allReleases) {
            const name = artist.name || "Artiste";
            const artistSlug = slugify(name);
            const bannerUrl = resolveMediaUrl(artist.bannerUrl || artist.banner_url || "");
            const photoUrl = resolveMediaUrl(artist.photo || artist.photoUrl || artist.photo_url || "");
            const logoUrl = resolveMediaUrl(artist.logoUrl || artist.logo_url || "");
            const defaultAvatar = "https://mm-cp.uk/assets/img/icons/sombre.png";

            const shareDesc = artist.biographie || artist.description
                ? String(artist.biographie || artist.description).substring(0, 155)
                : `Découvrez les paroles officielles et les sorties de ${name} sur Morgann Music Lyrics.`;
            const shareImage = photoUrl || bannerUrl || defaultAvatar;
            const canonicalUrl = `${window.location.origin}/${artistSlug}/`;

            document.title = `Paroles de ${name} — Morgann Music Lyrics`;
            document.getElementById("metaDesc")?.setAttribute("content", shareDesc);
            document.getElementById("canonicalLink")?.setAttribute("href", canonicalUrl);
            document.getElementById("metaOgTitle")?.setAttribute("content", `Paroles de ${name} — Morgann Music Lyrics`);
            document.getElementById("metaOgDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaOgImage")?.setAttribute("content", shareImage);
            document.getElementById("metaTwitterTitle")?.setAttribute("content", `Paroles de ${name} — Morgann Music Lyrics`);
            document.getElementById("metaTwitterDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaTwitterImage")?.setAttribute("content", shareImage);

            const schemaTag = document.getElementById("schemaOrgData");
            if (schemaTag) {
                schemaTag.textContent = JSON.stringify(
                    {
                        "@context": "https://schema.org",
                        "@type": "MusicGroup",
                        name,
                        url: canonicalUrl,
                        image: shareImage,
                        description: shareDesc
                    },
                    null,
                    2
                );
            }

            const mmLinkBtn = document.getElementById("mmLinkBtn");
            if (mmLinkBtn) {
                mmLinkBtn.href = artist.id
                    ? `https://link.morgannmusic.uk/artiste?id=${encodeURIComponent(artist.id)}`
                    : `https://link.morgannmusic.uk/artiste?name=${encodeURIComponent(name)}`;
            }

            const headerContainer = document.getElementById("headerSectionContainer");
            const isMobile = window.innerWidth <= 768;

            const artistReleases = (allReleases || [])
                .filter((r) => {
                    const rArtist = r.artistName || r.artist_name || "";
                    const sameArtist =
                        rArtist.toLowerCase() === name.toLowerCase() ||
                        slugify(rArtist) === artistSlug;
                    if (!sameArtist) return false;
                    if (r.showOnMmcpCatalog === false) return false;

                    const tracks = Array.isArray(r.tracks) ? r.tracks : [];
                    return tracks.some((t) => trackHasLyrics(t));
                })
                .sort((a, b) => {
                    const dateA = new Date(a.releaseDate || a.release_date || a.createdAt || 0);
                    const dateB = new Date(b.releaseDate || b.release_date || b.createdAt || 0);
                    return dateB - dateA;
                });

            const backgroundSource =
                bannerUrl ||
                photoUrl ||
                resolveMediaUrl(artistReleases[0]?.coverUrl || artistReleases[0]?.pochetteHauteDefinition) ||
                defaultAvatar;

            applyFlippedBackdrop(backgroundSource);

            if (bannerUrl) {
                HAS_HERO_BANNER = true;
                headerContainer.innerHTML = `
                    <div class="banner-wrapper" id="headerWrapper">
                        <img src="${bannerUrl}" alt="Bannière de ${name}" class="banner-img" id="headerImg">
                        <div class="banner-overlay">
                            <div class="artist-title-container" id="titleContainer">
                                ${logoUrl ? `<img src="${logoUrl}" alt="Logo de ${name}" class="artist-logo">` : `<h1 class="artist-name-blurred" data-text="${name}">${name}</h1>`}
                            </div>
                        </div>
                    </div>
                `;
                initBannerBlurOnScroll();
            } else {
                const finalPhoto = photoUrl || defaultAvatar;
                if (isMobile) {
                    HAS_HERO_BANNER = true;
                    headerContainer.innerHTML = `
                        <div class="mobile-pdp-banner">
                            <img src="${finalPhoto}" alt="Photo de ${name}" class="mobile-pdp-img" onerror="this.src='${defaultAvatar}'">
                            <div class="mobile-pdp-overlay">
                                <div class="artist-title-container">
                                    ${logoUrl ? `<img src="${logoUrl}" alt="Logo de ${name}" class="artist-logo">` : `<h1 class="artist-name-blurred" data-text="${name}">${name}</h1>`}
                                </div>
                            </div>
                        </div>
                    `;
                } else {
                    HAS_HERO_BANNER = false;
                    headerContainer.innerHTML = `
                        <div class="profile-hero-section">
                            <div class="profile-avatar-wrapper">
                                <img src="${finalPhoto}" alt="Photo de profil de ${name}" class="profile-avatar-img" onerror="this.src='${defaultAvatar}'">
                            </div>
                            <div class="artist-title-container">
                                ${logoUrl ? `<img src="${logoUrl}" alt="Logo de ${name}" class="artist-logo">` : `<h1 class="artist-name-plain">${name}</h1>`}
                            </div>
                        </div>
                    `;
                }
            }

            syncNavbarBannerState();

            const primaryGenre = artist.primaryGenre || artist.genre || "";
            const secondaryGenre = artist.secondaryGenre || "";
            const bioText = artist.biographie || artist.description || "";

            const genresList = document.getElementById("artistGenresList");
            const bioEl = document.getElementById("artistBio");
            const metaGroup = document.getElementById("artistMetaGroup");

            let genresHtml = "";
            if (primaryGenre) genresHtml += `<span class="genre-tag">${primaryGenre}</span>`;
            if (secondaryGenre) genresHtml += `<span class="genre-tag">${secondaryGenre}</span>`;

            if (genresHtml) {
                genresList.innerHTML = genresHtml;
            } else {
                genresList.classList.add("hidden");
            }

            if (bioText) {
                bioEl.textContent = bioText;
                bioEl.classList.remove("hidden");
            }

            if (!genresHtml && !bioText) {
                metaGroup.classList.add("hidden");
            }

            const releasesGrid = document.getElementById("artistReleasesGrid");
            const emptyState = document.getElementById("artistReleasesEmpty");

            if (artistReleases.length === 0) {
                emptyState.classList.remove("hidden");
                return;
            }

            releasesGrid.innerHTML = artistReleases
                .map((release) => {
                    const rTitle = release.title || "Sortie";
                    const rSlug = slugify(rTitle);
                    const cover =
                        resolveMediaUrl(release.coverUrl || release.pochetteHauteDefinition) ||
                        defaultAvatar;
                    const tracksWithLyrics = (release.tracks || []).filter((t) => trackHasLyrics(t));
                    const count = tracksWithLyrics.length;
                    const releaseUrl = `/${artistSlug}/${rSlug}/`;

                    return `
                        <a href="${releaseUrl}" class="track-card">
                            <img src="${cover}" alt="Pochette de ${rTitle} de ${name}" class="track-cover" loading="lazy">
                            <div class="track-title">${rTitle}</div>
                            <div class="track-artist">${name}</div>
                            <div class="release-meta-row">
                                <span class="release-type-badge">${release.type || "Single"}</span>
                                <span class="release-tracks-count">${count} ${count > 1 ? "pistes" : "piste"}</span>
                            </div>
                        </a>
                    `;
                })
                .join("");
        }

        function initBannerBlurOnScroll() {
            window.addEventListener("scroll", () => {
                const scrollY = window.scrollY;
                const headerImg = document.getElementById("headerImg");

                if (headerImg) {
                    const blurAmount = Math.min(14, scrollY * 0.04);
                    headerImg.style.filter = `brightness(${Math.max(0.6, 0.92 - scrollY * 0.001)}) blur(${blurAmount}px)`;
                }
            }, { passive: true });
        }

        window.addEventListener("DOMContentLoaded", loadArtistPage);
    </script>
</body>

</html>