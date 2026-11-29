<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Piste — Morgann Music Lyrics</title>
    <meta name="description" id="metaDesc"
        content="Découvrez les paroles officielles et synchronisées sur Morgann Music Lyrics.">
    <link rel="canonical" id="canonicalLink" href="https://lyrics.mm-cp.uk/">

    <meta property="og:title" id="metaOgTitle" content="Piste — Morgann Music Lyrics">
    <meta property="og:description" id="metaOgDesc"
        content="Découvrez les paroles officielles et synchronisées sur Morgann Music Lyrics.">
    <meta property="og:image" id="metaOgImage" content="https://mm-cp.uk/assets/img/icons/sombre.png">
    <meta property="og:type" content="music.song">
    <meta property="og:site_name" content="Morgann Music Lyrics">

    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" id="metaTwitterTitle" content="Piste — Morgann Music Lyrics">
    <meta name="twitter:description" id="metaTwitterDesc"
        content="Découvrez les paroles officielles et synchronisées sur Morgann Music Lyrics.">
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

        .track-page-wrapper {
            width: 100%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .track-hero-section {
            width: 100%;
            max-width: 780px;
            padding: 48px 20px 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .cover-wrapper {
            width: 280px;
            height: 280px;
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

        .cover-wrapper.is-video-ready .cover-img {
            opacity: 0;
        }

        .cover-wrapper.is-video-ready .cover-video {
            opacity: 1;
            visibility: visible;
        }

        .track-title {
            font-size: clamp(1.75rem, 4vw, 2.45rem);
            font-weight: 800;
            color: var(--text-primary);
            line-height: 1.15;
            letter-spacing: -0.03em;
            margin-bottom: 6px;
        }

        .track-sub-links {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-bottom: 20px;
            font-size: 1rem;
            font-weight: 700;
            color: var(--text-secondary);
        }

        .track-sub-links a {
            color: var(--text-secondary);
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .track-sub-links a:hover {
            color: var(--text-primary);
            text-decoration: underline;
        }

        .hero-actions-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: center;
            gap: 12px;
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
            border: none;
            cursor: pointer;
            font-family: inherit;
        }

        .mm-link-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(252, 143, 176, 0.4);
        }

        .mm-play-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 9px;
            padding: 13px 22px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.92rem;
            color: var(--text-primary);
            background: var(--bg-card);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            border: 1px solid var(--border-color);
            box-shadow: var(--shadow-soft);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .mm-play-btn:hover {
            transform: translateY(-2px);
            background: var(--bg-card-hover);
        }

        .track-content {
            width: 100%;
            max-width: 780px;
            padding: 12px 20px 110px;
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .lyrics-card {
            background: var(--bg-card);
            backdrop-filter: blur(22px) saturate(160%);
            -webkit-backdrop-filter: blur(22px) saturate(160%);
            border: 1px solid var(--border-color);
            border-radius: 26px;
            padding: 26px 28px;
            box-shadow: var(--shadow-soft);
        }

        .lyrics-card-header {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 22px;
            padding-bottom: 16px;
            border-bottom: 1px solid var(--border-color);
        }

        .lyrics-card-title-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .lyrics-card-header h2 {
            font-size: 1.18rem;
            font-weight: 800;
            color: var(--text-primary);
            letter-spacing: -0.02em;
        }

        .lyrics-format-badge {
            font-size: 0.75rem;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 999px;
            background: var(--pill-bg);
            color: var(--text-secondary);
            text-transform: uppercase;
        }

        .btn-open-karaoke {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 9px 18px;
            border-radius: 999px;
            border: none;
            font-family: inherit;
            font-size: 0.85rem;
            font-weight: 700;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 6px 18px rgba(252, 143, 176, 0.28);
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-open-karaoke:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(252, 143, 176, 0.42);
        }

        .static-lyrics-body {
            font-size: clamp(1.05rem, 2.2vw, 1.22rem);
            font-weight: 600;
            line-height: 1.78;
            color: var(--text-primary);
            white-space: pre-wrap;
            word-break: break-word;
            letter-spacing: -0.01em;
        }

        .static-lyrics-body .bg-vocal {
            color: var(--text-secondary);
            font-size: 0.92em;
            font-weight: 500;
        }

        .back-links-row {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 12px;
            margin-top: 4px;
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

        /* =========================================================
           OVERLAY LECTEUR PAROLES SYNCHRONISÉES (LRC / TTML)
           ========================================================= */
        .lyrics-overlay {
            position: fixed;
            inset: 0;
            background: #0b0b10;
            z-index: 9999;
            display: flex;
            flex-direction: column;
            opacity: 0;
            visibility: hidden;
            transition: opacity 0.35s ease, visibility 0.35s ease;
            overflow: hidden;
        }

        .lyrics-overlay.active {
            opacity: 1;
            visibility: visible;
        }

        .lyrics-bg {
            position: absolute;
            inset: 0;
            z-index: 0;
            overflow: hidden;
            pointer-events: none;
        }

        .lyrics-bg canvas {
            position: absolute;
            left: -8%;
            top: -8%;
            width: 116%;
            height: 116%;
            filter: blur(40px) saturate(1.2);
        }

        .lyrics-header {
            position: relative;
            z-index: 2;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 36px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
        }

        .lyrics-header-info {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .lyrics-header-cover {
            width: 44px;
            height: 44px;
            border-radius: 10px;
            object-fit: cover;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.35);
            will-change: transform;
        }

        .lyrics-header-info h4 {
            color: #fff;
            margin: 0;
            font-size: 17px;
            font-weight: 700;
        }

        .lyrics-header-info p {
            color: rgba(255, 255, 255, 0.6);
            margin: 3px 0 0 0;
            font-size: 13px;
        }

        .lyrics-close-btn {
            background: rgba(255, 255, 255, 0.14);
            color: #fff;
            border: none;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            font-size: 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.2s;
        }

        .lyrics-close-btn:hover {
            background: rgba(255, 255, 255, 0.26);
        }

        .lyrics-body {
            position: relative;
            z-index: 2;
            flex: 1;
            width: 100%;
            max-width: 860px;
            margin: 0 auto;
            padding: 0 24px 96px;
            box-sizing: border-box;
            overflow: hidden;
            touch-action: none;
            -webkit-mask-image: linear-gradient(to bottom, transparent 0%, #000 9%, #000 84%, transparent 100%);
            mask-image: linear-gradient(to bottom, transparent 0%, #000 9%, #000 84%, transparent 100%);
        }

        .lyrics-body.plain {
            overflow-y: auto;
            touch-action: pan-y;
            -webkit-mask-image: none;
            mask-image: none;
        }

        .plain-text {
            white-space: pre-wrap;
            color: rgba(255, 255, 255, 0.88);
            font-size: 22px;
            font-weight: 700;
            line-height: 1.55;
            padding: 40px 0 120px;
        }

        .lyrics-track {
            position: absolute;
            left: 24px;
            right: 24px;
            top: 0;
            bottom: 0;
        }

        .lg {
            --fs: clamp(27px, 4.6vw, 42px);
            position: absolute;
            left: 0;
            top: 0;
            width: 92%;
            box-sizing: border-box;
            padding: 10px 14px;
            border-radius: 16px;
            cursor: pointer;
            transform-origin: left center;
            filter: blur(var(--b, 0px));
            backface-visibility: hidden;
            will-change: transform, filter;
            transition: transform 0.8s cubic-bezier(0.22, 1, 0.36, 1) var(--td, 0s),
                filter 0.5s ease,
                background-color 0.25s ease;
        }

        .lg.right {
            left: auto;
            right: 0;
            text-align: right;
            transform-origin: right center;
        }

        .lg:hover {
            background-color: rgba(255, 255, 255, 0.07);
            filter: none !important;
        }

        .lyrics-track.no-anim .lg {
            transition: none !important;
        }

        .lyrics-body.user-scrolling .lg {
            filter: none !important;
            transition: transform 0.14s linear, background-color 0.25s ease !important;
        }

        .ln {
            --dim: rgba(255, 255, 255, 0.3);
            font-weight: 800;
            line-height: 1.22;
            letter-spacing: -0.015em;
        }

        .ln.main {
            font-size: var(--fs);
        }

        .ln.small {
            font-size: calc(var(--fs) * 0.62);
            font-weight: 700;
        }

        .lg-bgwrap {
            display: grid;
            grid-template-rows: 0fr;
            opacity: 0;
            transition: grid-template-rows 0.5s cubic-bezier(0.22, 1, 0.36, 1), opacity 0.4s ease;
        }

        .lg.bg-open .lg-bgwrap {
            grid-template-rows: 1fr;
            opacity: 1;
        }

        .bginner {
            min-height: 0;
            overflow: hidden;
        }

        .ln.bg {
            --dim: rgba(255, 255, 255, 0.26);
            font-size: calc(var(--fs) * 0.62);
            font-weight: 700;
            padding: 10px 4px 4px;
        }

        .w {
            display: inline-block;
            white-space: nowrap;
        }

        .syl,
        .ch {
            position: relative;
            display: inline-block;
            white-space: pre;
            color: var(--dim);
            transform: translate3d(0, calc(var(--ly, 0) * -1em), 0) scale(var(--sc, 1));
            transform-origin: 50% 75%;
            transition: transform 0.7s cubic-bezier(0.22, 1, 0.36, 1);
        }

        .sylw {
            display: inline-block;
            white-space: pre;
        }

        .ln.hot .syl,
        .ln.hot .ch {
            transition: none;
        }

        .syl::after,
        .ch::after {
            content: attr(data-t);
            position: absolute;
            left: 0;
            top: 0;
            white-space: pre;
            color: transparent;
            pointer-events: none;
            background-image: linear-gradient(90deg, #fff 0%, #fff 44%, rgba(255, 255, 255, 0) 56%, rgba(255, 255, 255, 0) 100%);
            background-size: 250% 100%;
            background-repeat: no-repeat;
            background-position-x: calc((1 - var(--p, 0)) * 100%);
            -webkit-background-clip: text;
            background-clip: text;
            opacity: 0;
            transition: opacity 0.5s ease;
        }

        .ln.hot .syl::after,
        .ln.hot .ch::after {
            opacity: 1;
            transition: opacity 0.12s ease;
        }

        .ln.bg.hot .syl::after,
        .ln.bg.hot .ch::after {
            opacity: 0.88;
        }

        .ln.lineonly.hot .syl::after {
            transition: opacity 0.3s ease calc(min(var(--wi, 0), 10) * 40ms);
        }

        .lg.dots {
            width: auto;
            padding: 0 14px;
            cursor: default;
            pointer-events: none;
        }

        .dots-in {
            display: inline-flex;
            gap: 9px;
            align-items: center;
            height: 56px;
            opacity: 0;
            transition: opacity 0.4s ease;
        }

        .lg.dots.open .dots-in {
            opacity: 1;
        }

        .dots-in i {
            display: block;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #fff;
            opacity: 0.3;
        }

        /* =========================================================
           BARRE DE LECTURE FLOTTANTE
           ========================================================= */
        .player-bar {
            position: fixed;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%) translateY(110px);
            width: calc(100% - 32px);
            max-width: 680px;
            background: rgba(255, 255, 255, 0.72);
            backdrop-filter: blur(18px) saturate(160%);
            -webkit-backdrop-filter: blur(18px) saturate(160%);
            border: 1px solid rgba(255, 255, 255, 0.75);
            border-radius: 999px;
            padding: 12px 20px;
            display: flex;
            align-items: center;
            gap: 14px;
            box-shadow: 0 14px 36px rgba(0, 0, 0, 0.22);
            z-index: 10000;
            transition: transform 0.38s cubic-bezier(0.22, 1, 0.36, 1);
            color: #111215;
        }

        .player-bar.visible {
            transform: translateX(-50%) translateY(0);
        }

        .player-track-title {
            font-weight: 700;
            font-size: 0.86rem;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            max-width: 150px;
        }

        .player-controls-main {
            display: flex;
            align-items: center;
            gap: 10px;
            flex: 1;
        }

        .player-time {
            font-size: 0.74rem;
            font-weight: 600;
            color: #444;
            font-variant-numeric: tabular-nums;
            min-width: 34px;
            text-align: center;
        }

        .player-progress {
            flex: 1;
            height: 6px;
            background: rgba(0, 0, 0, 0.12);
            border-radius: 999px;
            overflow: hidden;
            cursor: pointer;
            position: relative;
        }

        .player-progress-bar {
            height: 100%;
            background: linear-gradient(90deg, var(--accent-lime), var(--accent-pink));
            width: 0%;
            transition: width 0.1s linear;
        }

        .btn-play-pause {
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            border: none;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            color: #111215;
            font-size: 14px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            box-shadow: 0 4px 12px rgba(252, 143, 176, 0.35);
        }

        .btn-bar-sync {
            background: #111215;
            color: #ffffff;
            border: none;
            padding: 7px 13px;
            border-radius: 999px;
            font-weight: 700;
            font-size: 0.76rem;
            cursor: pointer;
            flex-shrink: 0;
            transition: opacity 0.2s;
        }

        .btn-bar-sync:hover {
            opacity: 0.85;
        }

        @media (max-width: 680px) {
            .cover-wrapper {
                width: 235px;
                height: 235px;
            }

            .lyrics-card {
                padding: 20px 18px;
            }

            .lyrics-header {
                padding: 16px 18px;
            }

            .player-track-title {
                display: none;
            }
        }
    </style>
</head>

<body>
    <div class="flipped-backdrop" id="flippedBackdrop" hidden>
        <div class="flipped-backdrop-layer" id="flippedBackdropLayer"></div>
    </div>

    <div id="navbar-root"></div>

    <div class="track-page-wrapper" id="trackPageWrapper">
        <div class="state-box">Chargement des paroles...</div>
    </div>

    <div id="lyrics-overlay" class="lyrics-overlay">
        <div class="lyrics-bg"><canvas id="lyrics-bg-canvas"></canvas></div>

        <div class="lyrics-header">
            <div class="lyrics-header-info">
                <img id="lyrics-modal-cover" class="lyrics-header-cover" src="" alt="Cover">
                <div>
                    <h4 id="lyrics-modal-title">Titre de la piste</h4>
                    <p id="lyrics-modal-artist">Artiste</p>
                </div>
            </div>
            <button class="lyrics-close-btn" onclick="fermerParoles()">✕</button>
        </div>
        <div class="lyrics-body" id="lyrics-container-box"></div>
    </div>

    <div id="player-bar" class="player-bar">
        <button class="btn-play-pause" id="bar-play-btn" onclick="togglePlayPauseBar()">▶</button>
        <div class="player-track-title" id="bar-title">Lecture</div>
        <div class="player-controls-main">
            <span class="player-time" id="bar-current-time">0:00</span>
            <div class="player-progress" id="bar-progress-container" onclick="seekAudioBar(event)">
                <div class="player-progress-bar" id="bar-progress-fill"></div>
            </div>
            <span class="player-time" id="bar-duration">0:00</span>
        </div>
        <button class="btn-bar-sync" id="bar-lyrics-btn" onclick="ouvrirLecteurParoles()">Paroles sync</button>
    </div>

    <footer class="footer">
        <p>&copy; 2026 Morgann Music Platforms — Morgann Music Lyrics</p>
    </footer>

    <script src="/assets/navbar/navbar.js"></script>
    <script>
        const API_BASE = "https://api.worker.mm-cp.uk";

        let lecteurActif = null;
        let pisteCourante = null;
        let sortieCourante = null;
        let parolesBrutes = "";
        let audioUrlCourante = "";
        let pochetteGlobaleUrl = "https://mm-cp.uk/assets/img/icons/sombre.png";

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
            if (val.startsWith("http://") || val.startsWith("https://") || val.startsWith("data:")) {
                if (val.includes("stock.mm-cp.uk")) return val;
                if (!val.includes(API_BASE) && !val.startsWith("data:")) {
                    return `${API_BASE}/api/proxy-download?url=${encodeURIComponent(val)}`;
                }
                return val;
            }
            if (val.startsWith("/")) return `${API_BASE}${val}`;
            return `${API_BASE}/api/files/${encodeURIComponent(val)}`;
        }

        function getRawLyricsFromTrack(track) {
            if (!track || typeof track !== "object") return "";
            return String(
                track.lyricsText ||
                track.lyrics_text ||
                track.lyrics ||
                track.paroles ||
                ""
            ).trim();
        }

        function getLyricsFileUrlFromTrack(track) {
            if (!track || typeof track !== "object") return "";
            return String(
                track.lyricsUrl ||
                track.lyrics_url ||
                track.lrcUrl ||
                track.lrc_url ||
                track.lyricsFile ||
                ""
            ).trim();
        }

        function getRouteParams() {
            const urlParams = new URLSearchParams(window.location.search);
            const idParam = urlParams.get("id");
            const artistParam = urlParams.get("artiste") || urlParams.get("artist");
            const releaseParam = urlParams.get("sortie") || urlParams.get("release");
            const trackParam = urlParams.get("piste") || urlParams.get("track") || urlParams.get("slug");

            const segments = window.location.pathname
                .replace(/\.html$/i, "")
                .split("/")
                .filter(Boolean);

            if (segments.length >= 3) {
                return {
                    releaseId: idParam || "",
                    artistSlug: slugify(decodeURIComponent(segments[0])),
                    releaseSlug: slugify(decodeURIComponent(segments[1])),
                    trackSlug: slugify(decodeURIComponent(segments[2]))
                };
            }

            return {
                releaseId: idParam || "",
                artistSlug: artistParam ? slugify(decodeURIComponent(artistParam)) : "",
                releaseSlug: releaseParam ? slugify(decodeURIComponent(releaseParam)) : "",
                trackSlug: trackParam ? slugify(decodeURIComponent(trackParam)) : ""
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

        async function loadTrackPage() {
            const wrapper = document.getElementById("trackPageWrapper");
            const { releaseId, artistSlug, releaseSlug, trackSlug } = getRouteParams();

            try {
                let release = null;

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

                let tracks = release.tracks || [];
                if (typeof tracks === "string") {
                    try { tracks = JSON.parse(tracks); } catch (e) { tracks = []; }
                }
                if (!Array.isArray(tracks) || tracks.length === 0) {
                    wrapper.innerHTML = `<div class="state-box">Aucune piste enregistrée pour cette sortie.</div>`;
                    return;
                }

                let trackIndex = -1;
                if (trackSlug) {
                    trackIndex = tracks.findIndex((t, idx) => {
                        const tTitle = typeof t === "object" ? (t.title || t.name || `Piste ${idx + 1}`) : String(t);
                        return slugify(tTitle) === trackSlug || String(t?.id || "") === trackSlug;
                    });
                }

                if (trackIndex === -1 && tracks.length === 1) {
                    trackIndex = 0;
                }

                if (trackIndex === -1) {
                    wrapper.innerHTML = `<div class="state-box">Piste introuvable dans cette sortie.</div>`;
                    return;
                }

                const track = tracks[trackIndex];
                let rawLyrics = getRawLyricsFromTrack(track);
                const lyricsFileUrl = getLyricsFileUrlFromTrack(track);

                if (!rawLyrics && lyricsFileUrl) {
                    try {
                        const resolvedLrcUrl = resolveMediaUrl(lyricsFileUrl);
                        const lrcRes = await fetch(resolvedLrcUrl);
                        if (lrcRes.ok) {
                            rawLyrics = (await lrcRes.text()).trim();
                        }
                    } catch (e) {
                        console.warn("Impossible de charger le fichier de paroles distant :", e);
                    }
                }

                if (!rawLyrics) {
                    wrapper.innerHTML = `<div class="state-box">Aucune parole disponible pour cette piste.</div>`;
                    return;
                }

                sortieCourante = release;
                pisteCourante = track;
                parolesBrutes = rawLyrics;

                renderTrackPage(release, track, trackIndex, rawLyrics);
            } catch (err) {
                console.error("Erreur chargement page piste :", err);
                wrapper.innerHTML = `<div class="state-box">Erreur lors du chargement de la piste.</div>`;
            }
        }

        function renderTrackPage(release, track, trackIndex, rawLyrics) {
            const wrapper = document.getElementById("trackPageWrapper");
            const defaultCover = "https://mm-cp.uk/assets/img/icons/sombre.png";

            const releaseTitle = release.title || "Sortie";
            const artistName = release.artistName || release.artist_name || "Artiste";
            const artistSlug = slugify(artistName);
            const releaseSlug = slugify(releaseTitle);

            const isObj = track && typeof track === "object";
            const rawTrackTitle = isObj ? (track.title || track.name || `Piste ${trackIndex + 1}`) : String(track);
            const trackVersion = isObj ? (track.version || track.versionLine || track.version_line || "") : "";
            const fullTrackTitle = trackVersion ? `${rawTrackTitle} (${trackVersion})` : rawTrackTitle;
            const trackSlug = slugify(rawTrackTitle);

            const coverUrl = resolveMediaUrl(release.coverUrl || release.cover_url || release.pochetteHauteDefinition) || defaultCover;
            const animatedCoverUrl = resolveMediaUrl(release.animatedCoverUrl || release.animated_cover_url || release.appleMotion11);
            pochetteGlobaleUrl = coverUrl;

            const audioRaw = isObj ? (track.audioUrl || track.audio_url || track.fileUrl || track.file_url || track.url) : null;
            audioUrlCourante = audioRaw ? resolveMediaUrl(audioRaw) : "";

            const format = detecterFormatParoles(rawLyrics);
            const staticLyricsHtml = extraireParolesStatiquesHtml(rawLyrics, format);
            const staticLyricsPlain = extraireParolesStatiquesTexte(rawLyrics, format);

            const canonicalUrl = `${window.location.origin}/${artistSlug}/${releaseSlug}/${trackSlug}/`;
            const shareDesc = `Paroles de "${fullTrackTitle}" par ${artistName} (${releaseTitle}) sur Morgann Music Lyrics.`;

            document.title = `Paroles de ${fullTrackTitle} — ${artistName} | Morgann Music Lyrics`;
            document.getElementById("metaDesc")?.setAttribute("content", shareDesc);
            document.getElementById("canonicalLink")?.setAttribute("href", canonicalUrl);
            document.getElementById("metaOgTitle")?.setAttribute("content", `${fullTrackTitle} — ${artistName} | Morgann Music Lyrics`);
            document.getElementById("metaOgDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaOgImage")?.setAttribute("content", coverUrl);
            document.getElementById("metaTwitterTitle")?.setAttribute("content", `${fullTrackTitle} — ${artistName} | Morgann Music Lyrics`);
            document.getElementById("metaTwitterDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaTwitterImage")?.setAttribute("content", coverUrl);

            const schemaTag = document.getElementById("schemaOrgData");
            if (schemaTag) {
                schemaTag.textContent = JSON.stringify(
                    {
                        "@context": "https://schema.org",
                        "@type": "MusicComposition",
                        name: fullTrackTitle,
                        url: canonicalUrl,
                        image: coverUrl,
                        description: shareDesc,
                        composer: {
                            "@type": "MusicGroup",
                            name: artistName
                        },
                        inAlbum: {
                            "@type": "MusicAlbum",
                            name: releaseTitle,
                            url: `${window.location.origin}/${artistSlug}/${releaseSlug}/`
                        },
                        lyrics: {
                            "@type": "CreativeWork",
                            text: staticLyricsPlain
                        }
                    },
                    null,
                    2
                );
            }

            applyFlippedBackdrop(coverUrl);
            preparerFond(coverUrl);

            const mmLinkUrl = release.id
                ? `https://link.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`
                : `https://link.morgannmusic.uk/`;

            const mmPlayUrl = release.id
                ? `https://play.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`
                : `https://play.morgannmusic.uk/`;

            const formatLabel = format === "ttml"
                ? "Synchronisé TTML"
                : (format === "lrc" ? "Synchronisé LRC" : "Texte");

            wrapper.innerHTML = `
                <section class="track-hero-section">
                    <div class="cover-wrapper" id="coverWrapper">
                        <img src="${coverUrl}" alt="${fullTrackTitle}" class="cover-img" onerror="this.src='${defaultCover}'">
                        ${animatedCoverUrl ? `<video src="${animatedCoverUrl}" autoplay loop muted playsinline preload="metadata" class="cover-video"></video>` : ""}
                    </div>
                    <h1 class="track-title">${fullTrackTitle}</h1>
                    <div class="track-sub-links">
                        <a href="/${artistSlug}/">${artistName}</a>
                        <span>•</span>
                        <a href="/${artistSlug}/${releaseSlug}/">${releaseTitle}</a>
                    </div>

                    <div class="hero-actions-row">
                        <a href="${mmLinkUrl}" target="_blank" rel="noopener noreferrer" class="mm-link-btn">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"></path>
                                <polyline points="15 3 21 3 21 9"></polyline>
                                <line x1="10" y1="14" x2="21" y2="3"></line>
                            </svg>
                            <span>Morgann Music Link</span>
                        </a>

                        <a href="${mmPlayUrl}" target="_blank" rel="noopener noreferrer" class="mm-play-btn">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="currentColor">
                                <polygon points="5 3 19 12 5 21 5 3"></polygon>
                            </svg>
                            <span>Écouter sur Morgann Music Play</span>
                        </a>
                    </div>
                </section>

                <main class="track-content">
                    <div class="lyrics-card">
                        <div class="lyrics-card-header">
                            <div class="lyrics-card-title-group">
                                <h2>Paroles</h2>
                                <span class="lyrics-format-badge">${formatLabel}</span>
                            </div>
                            <button type="button" class="btn-open-karaoke" onclick="ouvrirLecteurParoles()">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M9 18V5l12-2v13"></path>
                                    <circle cx="6" cy="18" r="3"></circle>
                                    <circle cx="18" cy="16" r="3"></circle>
                                </svg>
                                <span>Lecteur synchronisé</span>
                            </button>
                        </div>

                        <div class="static-lyrics-body">${staticLyricsHtml}</div>
                    </div>

                    <div class="back-links-row">
                        <a href="/${artistSlug}/${releaseSlug}/" class="back-btn">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                                <line x1="19" y1="12" x2="5" y2="12"></line>
                                <polyline points="12 19 5 12 12 5"></polyline>
                            </svg>
                            <span>Retour à ${releaseTitle}</span>
                        </a>
                        <a href="/${artistSlug}/" class="back-btn">
                            <span>Page de ${artistName}</span>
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

            if (audioUrlCourante) {
                document.getElementById("bar-title").textContent = fullTrackTitle;
                document.getElementById("player-bar").classList.add("visible");
            }
        }

        function escapeHtml(str) {
            return String(str || "")
                .replace(/&/g, "&amp;")
                .replace(/</g, "&lt;")
                .replace(/>/g, "&gt;")
                .replace(/"/g, "&quot;");
        }

        function extraireParolesStatiquesTexte(raw, format) {
            if (format === "ttml") {
                const groups = parserTtml(raw);
                if (groups.length) {
                    return groups.map((g) => {
                        const mainLine = g.main.sylls.map((s) => s.text + (s.sp ? " " : "")).join("").trim();
                        const bgLines = g.bgs.map((b) => "(" + b.sylls.map((s) => s.text + (s.sp ? " " : "")).join("").trim() + ")");
                        return [mainLine, ...bgLines].filter(Boolean).join("\n");
                    }).join("\n");
                }
                return raw.replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim();
            }

            if (format === "lrc") {
                return raw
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

            return raw.trim();
        }

        function extraireParolesStatiquesHtml(raw, format) {
            if (format === "ttml") {
                const groups = parserTtml(raw);
                if (groups.length) {
                    return groups.map((g) => {
                        const mainLine = escapeHtml(g.main.sylls.map((s) => s.text + (s.sp ? " " : "")).join("").trim());
                        const bgLines = g.bgs.map((b) => {
                            const txt = escapeHtml(b.sylls.map((s) => s.text + (s.sp ? " " : "")).join("").trim());
                            return `<span class="bg-vocal">(${txt})</span>`;
                        });
                        return [mainLine, ...bgLines].filter(Boolean).join("<br>");
                    }).join("<br>");
                }
            }

            const plain = extraireParolesStatiquesTexte(raw, format);
            return escapeHtml(plain).replace(/\r?\n/g, "<br>");
        }

        /* =========================================================
           CONTRÔLE AUDIO & BARRE FLOTTANTE
           ========================================================= */
        function setPlayIcon(playing) {
            document.getElementById("bar-play-btn").textContent = playing ? "❚❚" : "▶";
        }

        function majBarre() {
            const a = lecteurActif;
            if (!a) return;
            const cur = a.currentTime, dur = a.duration || 0;
            document.getElementById("bar-current-time").textContent = formatTime(cur);
            document.getElementById("bar-duration").textContent = formatTime(dur);
            document.getElementById("bar-progress-fill").style.width = `${dur > 0 ? (cur / dur) * 100 : 0}%`;
        }

        function lancerAudio(url, cors) {
            if (lecteurActif) lecteurActif.pause();
            const a = new Audio();
            if (cors) a.crossOrigin = "anonymous";
            a.preload = "auto";
            a.src = url;
            lecteurActif = a;
            horloge.ct = -1;
            horloge.last = 0;

            a.addEventListener("error", () => {
                if (a === lecteurActif && cors && a.readyState === 0) {
                    ana.ok = false;
                    lancerAudio(url, false);
                }
            });
            a.addEventListener("loadedmetadata", () => {
                if (seekEnAttente != null) {
                    a.currentTime = seekEnAttente;
                    seekEnAttente = null;
                }
            });
            a.addEventListener("timeupdate", majBarre);
            a.addEventListener("play", () => a === lecteurActif && setPlayIcon(true));
            a.addEventListener("pause", () => a === lecteurActif && setPlayIcon(false));
            a.addEventListener("ended", () => setPlayIcon(false));

            if (cors && L) brancherAnalyseur(a);
            a.play().catch((e) => console.log("Autoplay bloqué :", e));
        }

        window.togglePlayPauseBar = function () {
            if (!audioUrlCourante) return;
            if (!lecteurActif) {
                lancerAudio(audioUrlCourante, true);
                return;
            }
            if (ana.ctx && ana.ctx.state === "suspended") ana.ctx.resume();
            if (lecteurActif.paused) lecteurActif.play();
            else lecteurActif.pause();
        };

        window.seekAudioBar = function (e) {
            if (!lecteurActif || !lecteurActif.duration) return;
            const rect = e.currentTarget.getBoundingClientRect();
            lecteurActif.currentTime = ((e.clientX - rect.left) / rect.width) * lecteurActif.duration;
            horloge.ct = -1;
        };

        function formatTime(secs) {
            const m = Math.floor(secs / 60);
            const s = Math.floor(secs % 60);
            return `${m}:${s < 10 ? "0" : ""}${s}`;
        }

        /* =========================================================
           MOTEUR PAROLES SYNCHRONISÉES (LRC / TTML)
           ========================================================= */
        const LEAD = 0.32, GAP_INTERLUDE = 4.5, DOTS_H = 56, PAD = 20, SYNC = 0;
        const BLUR = [0, 1.1, 1.9, 2.6, 3.2, 3.8];
        const CJK = /[\u3040-\u30ff\u3400-\u9fff\uac00-\ud7af]/;
        const clamp = (v, a, b) => Math.min(b, Math.max(a, v));
        let L = null, ouvert = false, rafId = null, seekEnAttente = null;
        const horloge = { ct: -1, perf: 0, last: 0 };
        const ana = { ctx: null, node: null, src: null, freq: null, ok: false, bass: 0, beat: 0, hit: false, peak: 0.3, prev: 0, fluxAvg: 0.01, lastBeat: 0 };

        const gAttr = (el, n) => { for (const a of el.attributes) if (a.localName === n || a.name === n) return a.value; return null; };

        function parseTime(v) {
            if (v == null) return null;
            const s = String(v).trim();
            if (!s) return null;
            const m = /^(\d+(?:\.\d+)?)(ms|s|m|h)$/.exec(s);
            if (m) return parseFloat(m[1]) * { ms: 0.001, s: 1, m: 60, h: 3600 }[m[2]];
            const p = s.split(":").map(parseFloat);
            if (p.some(isNaN)) return null;
            return p.length >= 3 ? p[0] * 3600 + p[1] * 60 + p[2] : p.length === 2 ? p[0] * 60 + p[1] : p[0];
        }

        function collecter(node, ctx, out) {
            node.childNodes.forEach(c => {
                if (c.nodeType === 3) {
                    out.push(c.nodeValue.trim() ? { text: c.nodeValue, b: ctx.b, e: ctx.e, bg: ctx.bg } : { ws: true });
                } else if (c.nodeType === 1) {
                    const n = c.localName.toLowerCase();
                    if (n === "br") { out.push({ ws: true }); return; }
                    if (n !== "span") return;
                    const role = gAttr(c, "role") || "";
                    if (role === "x-translation" || role === "x-roman") return;
                    collecter(c, {
                        b: parseTime(gAttr(c, "begin")) ?? ctx.b,
                        e: parseTime(gAttr(c, "end")) ?? ctx.e,
                        bg: ctx.bg || role === "x-bg"
                    }, out);
                }
            });
        }

        function versSyllabes(raw) {
            const out = [];
            const sp = () => { if (out.length) out[out.length - 1].sp = true; };
            for (const t of raw) {
                if (t.ws) { sp(); continue; }
                const txt = t.text.replace(/\s+/g, " ");
                if (txt.startsWith(" ")) sp();
                const parts = txt.trim().split(" ");
                const total = parts.reduce((a, p) => a + p.length, 0) || 1;
                const timed = t.b != null && t.e != null;
                let acc = 0, cur = t.b;
                parts.forEach((p, i) => {
                    acc += p.length;
                    const e = timed ? t.b + (t.e - t.b) * (acc / total) : null;
                    out.push({ text: p, b: cur, e, bg: t.bg, sp: i < parts.length - 1 || txt.endsWith(" ") });
                    cur = e;
                });
            }
            return out;
        }

        function faireLigne(s, pB, pE, bg) {
            if (bg && s.length) {
                if (s[0].text.startsWith("(")) s[0].text = s[0].text.slice(1);
                const l = s[s.length - 1];
                if (l.text.endsWith(")")) l.text = l.text.slice(0, -1);
                s = s.filter(x => x.text);
            }
            if (!s.length) return null;
            const tb = s.filter(x => x.b != null).map(x => x.b), te = s.filter(x => x.e != null).map(x => x.e);
            const b = tb.length ? Math.min(...tb) : pB, e = te.length ? Math.max(...te) : pE;
            if (b == null || e == null) return null;
            const lineOnly = !tb.length || (s.length > 1 && s.every(x => x.b === s[0].b && x.e === s[0].e));
            s.forEach(x => {
                if (x.b == null) x.b = b;
                if (x.e == null) x.e = e;
                x.e = Math.max(x.e, x.b + 0.03);
                x.dur = x.e - x.b;
                x.brk = x.sp || CJK.test(x.text);
            });
            s.forEach(x => { x.dur0 = x.dur; });
            const ord = s.slice().sort((p, q) => p.b - q.b);
            for (let i = 0; i < ord.length - 1; i++) {
                const a = ord[i], nx = ord[i + 1], gap = nx.b - a.e;
                if (nx.b > a.b && gap > -0.15 && gap < 0.5) { a.e = nx.b; a.dur = Math.max(0.03, a.e - a.b); }
            }
            const words = []; let cur = [];
            s.forEach(x => { cur.push(x); if (x.brk) { words.push(cur); cur = []; } });
            if (cur.length) words.push(cur);
            return { b, e, words, lineOnly, sylls: s };
        }

        function parserTtml(xml) {
            const doc = new DOMParser().parseFromString(xml, "application/xml");
            if (doc.getElementsByTagName("parsererror").length) return [];
            const agents = [...doc.getElementsByTagNameNS("*", "agent")].map(a => gAttr(a, "id")).filter(Boolean);
            let left = agents[0] || null;
            const entries = [];
            [...doc.getElementsByTagNameNS("*", "p")].forEach(p => {
                const pB = parseTime(gAttr(p, "begin")), pE = parseTime(gAttr(p, "end"));
                const ag = gAttr(p, "agent");
                if (!left && ag) left = ag;
                const standalone = gAttr(p, "role") === "x-bg";
                const raw = [];
                collecter(p, { b: pB, e: pE, bg: standalone }, raw);
                const syl = versSyllabes(raw);
                const main = faireLigne(syl.filter(x => !x.bg), pB, pE, false);
                const bg = faireLigne(syl.filter(x => x.bg), pB, pE, true);
                if (main || bg) entries.push({ main, bgs: bg ? [bg] : [], right: !!ag && ag !== left });
            });
            const groups = [];
            entries.forEach((en, i) => {
                if (!en.main) {
                    const bg = en.bgs[0], prev = groups[groups.length - 1], nx = entries[i + 1];
                    if (prev && !prev.small && bg.b <= prev.e + 1.5 && bg.e >= prev.b - 0.3) { prev.bgs.push(bg); prev.e = Math.max(prev.e, bg.e); return; }
                    if (nx && nx.main && bg.b >= nx.main.b - 2 && bg.b < nx.main.e) { nx.bgs.unshift(bg); return; }
                    groups.push({ main: bg, bgs: [], small: true, right: en.right, b: bg.b, e: bg.e });
                    return;
                }
                groups.push({
                    main: en.main, bgs: en.bgs, right: en.right,
                    b: Math.min(en.main.b, ...en.bgs.map(x => x.b)),
                    e: Math.max(en.main.e, ...en.bgs.map(x => x.e))
                });
            });
            return groups;
        }

        function parserLrc(txt) {
            const re = /\[(\d{1,3}):(\d{2})(?:[.:](\d{1,3}))?\]/g, ent = [];
            txt.split(/\r?\n/).forEach(l => {
                const st = []; let m;
                re.lastIndex = 0;
                while ((m = re.exec(l))) st.push(+m[1] * 60 + +m[2] + (m[3] ? parseInt(m[3].padEnd(3, "0"), 10) / 1000 : 0));
                if (!st.length) return;
                const text = l.replace(re, "").replace(/<\d+:\d+(?:[.:]\d+)?>/g, "").trim();
                st.forEach(t => ent.push({ t, text }));
            });
            ent.sort((a, b) => a.t - b.t);
            const groups = [];
            ent.forEach((en, i) => {
                if (!en.text) return;
                const nx = ent[i + 1];
                const e = nx ? Math.min(nx.t, en.t + Math.max(6, en.text.length * 0.15)) : en.t + 6;
                const sy = en.text.split(/\s+/).map((w, k, arr) => ({ text: w, b: en.t, e, dur: e - en.t, sp: k < arr.length - 1, brk: true }));
                groups.push({ main: { b: en.t, e, words: sy.map(s => [s]), lineOnly: true, lrc: true, sylls: sy }, bgs: [], right: false, b: en.t, e });
            });
            return groups;
        }

        function avecInterludes(gs) {
            const out = []; let maxE = 0;
            gs.forEach(g => {
                if (g.b - maxE >= GAP_INTERLUDE) out.push({ type: "dots", b: maxE + 0.35, e: g.b - 0.3 });
                out.push(g);
                maxE = Math.max(maxE, g.e);
            });
            return out;
        }

        function detecterFormatParoles(rawText) {
            const t = String(rawText || "").trim();
            if (t.startsWith("<") && (t.includes("<tt") || t.includes("<p ") || t.includes("<p>"))) return "ttml";
            if (/\[(\d{1,3}):(\d{2})(?:[.:](\d{1,3}))?\]/.test(t)) return "lrc";
            return "plain";
        }

        function elLigne(line, cls) {
            const el = document.createElement("div");
            el.className = `ln ${cls}${line.lineOnly ? " lineonly" : ""}${line.lrc ? " lrc" : ""}`;
            line.el = el; line.hot = false;
            let wi = 0;
            line.words.forEach((w, k) => {
                const wEl = document.createElement("span");
                wEl.className = "w";
                w.forEach(s => {
                    const chars = Array.from(s.text);
                    s.p = -1; s.ly = 0; s.on = false;
                    if (!line.lineOnly && (s.dur0 || s.dur) >= 1 && chars.length >= 2 && chars.length <= 14) {
                        const sw = document.createElement("span");
                        sw.className = "sylw";
                        s.chars = chars.map(ch => {
                            const c = document.createElement("span");
                            c.className = "ch"; c.textContent = ch; c.dataset.t = ch;
                            sw.appendChild(c);
                            return { el: c, p: -1, ly: 0, sc: 1, gs: "" };
                        });
                        s.amp = clamp(((s.dur0 || s.dur) - 0.6) / 1.4, 0.5, 1);
                        wEl.appendChild(sw);
                    } else {
                        const sp = document.createElement("span");
                        sp.className = "syl"; sp.textContent = s.text; sp.dataset.t = s.text;
                        if (line.lineOnly) { sp.style.setProperty("--p", "1"); if (!line.lrc) sp.style.setProperty("--wi", wi++); }
                        s.el = sp;
                        wEl.appendChild(sp);
                    }
                });
                line.el.appendChild(wEl);
                if (w[w.length - 1].sp && k < line.words.length - 1) el.appendChild(document.createTextNode(" "));
            });
            return el;
        }

        function elGroupe(g) {
            const el = document.createElement("div");
            el.className = "lg" + (g.right ? " right" : "");
            if (g.type === "dots") {
                el.classList.add("dots");
                const d = document.createElement("div");
                d.className = "dots-in"; d.innerHTML = "<i></i><i></i><i></i>";
                el.appendChild(d);
                g.dotsEl = d; g.dots = [...d.children];
                return el;
            }
            el.appendChild(elLigne(g.main, g.small ? "main small" : "main"));
            if (g.bgs.length) {
                const wrap = document.createElement("div"), inner = document.createElement("div");
                wrap.className = "lg-bgwrap"; inner.className = "bginner";
                g.bgs.forEach(b => inner.appendChild(elLigne(b, "bg")));
                wrap.appendChild(inner); el.appendChild(wrap);
                g.bgInner = inner;
            }
            el.addEventListener("click", () => chercherTemps(g.b));
            return el;
        }

        function mesurer() {
            L.anchor = Math.max(70, Math.round(L.box.clientHeight * 0.3));
            for (const g of L.groups) if (g.type !== "dots") {
                g.hM = g.main.el.offsetHeight;
                g.hB = g.bgInner ? g.bgInner.scrollHeight : 0;
            }
        }

        function relayout() {
            let y = 0;
            for (const g of L.groups) {
                g.y = y;
                y += g.type === "dots" ? (g.open ? DOTS_H : 0) : PAD + g.hM + (g.bgOpen ? g.hB : 0);
            }
        }

        function appliquer() {
            const gs = L.groups, base = gs[L.base] ? gs[L.base].y : 0;
            gs.forEach((g, i) => {
                const calm = g.hot || g.type === "dots";
                g.el.style.transform = `translate3d(0,${(g.y - base + L.anchor + L.off).toFixed(1)}px,0) scale(${calm ? 1 : 0.965})`;
                const b = calm ? 0 : BLUR[Math.min(Math.abs(i - L.target), BLUR.length - 1)];
                if (b !== g.bl) { g.bl = b; g.el.style.setProperty("--b", b + "px"); }
                g.el.style.setProperty("--td", L.stagger && i >= L.target ? Math.min(i - L.target, 7) * 0.045 + "s" : "0s");
            });
            L.stagger = false;
        }

        function impulsion(v) { ana.beat = Math.max(ana.beat, v); ana.hit = true; }

        function setN(o, k, el, css, v, eps) {
            if (v !== o[k] && (Math.abs(v - o[k]) > eps || v === 0 || v === 1)) { o[k] = v; el.style.setProperty(css, v.toFixed(3)); }
        }

        function majMots(line, t) {
            for (const s of line.sylls) {
                const r = (t - s.b) / s.dur;
                if (!s.on && r > 0 && r < 1.5) {
                    s.on = true;
                    if (!ana.ok && lecteurActif && !lecteurActif.paused) impulsion(s.dur > 0.5 ? 0.9 : 0.55);
                } else if (r <= 0) s.on = false;
                if (line.lineOnly) continue;
                if (s.chars) {
                    const n = s.chars.length, sig = clamp(n * 0.22, 0.9, 1.5), front = clamp(r, -1, 3) * n;
                    s.chars.forEach((c, i) => {
                        const lp = clamp(front - i, 0, 1);
                        const d = (i + 0.5 - front) / sig, w = Math.exp(-d * d) * s.amp;
                        setN(c, "p", c.el, "--p", lp, 0.003);
                        setN(c, "ly", c.el, "--ly", 0.03 * lp * lp * (3 - 2 * lp) + 0.13 * w, 0.0015);
                        setN(c, "sc", c.el, "--sc", 1 + 0.1 * w, 0.0015);
                        const ga = 0.8 * w > 0.03 ? (0.8 * w).toFixed(2) : "";
                        if (ga !== c.gs) { c.gs = ga; c.el.style.filter = ga ? `drop-shadow(0 0 .22em rgba(255,255,255,${ga})) drop-shadow(0 0 .6em rgba(255,255,255,${(ga * 0.55).toFixed(2)}))` : ""; }
                    });
                } else {
                    setN(s, "p", s.el, "--p", clamp(r, 0, 1), 0.003);
                    const u = clamp(r, 0, 1);
                    setN(s, "ly", s.el, "--ly", 0.05 * u * u * (3 - 2 * u), 0.0015);
                }
            }
        }

        function reposer(line) {
            for (const s of line.sylls) {
                if (s.chars) s.chars.forEach(c => {
                    c.el.style.setProperty("--ly", 0); c.el.style.setProperty("--sc", 1); c.el.style.filter = "";
                    c.ly = 0; c.sc = 1; c.gs = "";
                });
                else if (s.el) { s.el.style.setProperty("--ly", 0); s.ly = 0; }
            }
        }

        function majDots(g, t) {
            const p = clamp((t - g.b) / (g.e - g.b), 0, 1);
            g.dots.forEach((d, k) => { d.style.opacity = (0.3 + 0.7 * clamp(p * 3 - k, 0, 1)).toFixed(2); });
            const ease = x => 1 - Math.pow(1 - clamp(x, 0, 1), 3);
            const sc = (1 + 0.07 * Math.sin(t * 2.4) + 0.08 * ana.beat) * (0.15 + 0.85 * ease((t - g.b) / 0.4)) * (0.15 + 0.85 * ease((g.e - t) / 0.45));
            g.dotsEl.style.transform = `scale(${sc.toFixed(3)})`;
        }

        function majParoles(t) {
            const gs = L.groups;
            let relay = false, dirty = L.dirty;
            L.dirty = false;
            let target = 0;
            for (let i = 0; i < gs.length && t >= gs[i].b - LEAD; i++) target = i;
            if (target !== L.target) { L.target = target; if (!L.user) L.base = target; L.stagger = true; dirty = true; }
            for (const g of gs) {
                if (g.type === "dots") {
                    const o = t >= g.b && t <= g.e;
                    if (o !== g.open) { g.open = o; g.el.classList.toggle("open", o); relay = true; }
                    if (o) majDots(g, t);
                    continue;
                }
                let hot = false, bgOpen = false;
                [g.main, ...g.bgs].forEach((ln, k) => {
                    const h = t >= ln.b - 0.05 && t <= ln.e + 0.08;
                    if (h !== ln.hot) { ln.hot = h; ln.el.classList.toggle("hot", h); if (!h) reposer(ln); }
                    if (h) { majMots(ln, t); hot = true; }
                    if (k > 0 && t >= ln.b - 0.3 && t <= ln.e + 0.45) bgOpen = true;
                });
                if (hot !== g.hot) { g.hot = hot; dirty = true; }
                if (bgOpen !== g.bgOpen) { g.bgOpen = bgOpen; g.el.classList.toggle("bg-open", bgOpen); relay = true; }
            }
            if (relay || dirty) { relayout(); appliquer(); }
        }

        function tempsAudio() {
            const a = lecteurActif;
            if (!L || !a) return -1;
            const ct = a.currentTime, now = performance.now();
            if (ct !== horloge.ct) { horloge.ct = ct; horloge.perf = now; }
            let t = ct;
            if (!a.paused && !a.ended && a.readyState >= 3) t += Math.min(0.15, (now - horloge.perf) / 1000) * a.playbackRate;
            if (t < horloge.last && horloge.last - t < 0.12) t = horloge.last;
            return (horloge.last = t);
        }

        function chercherTemps(time) {
            if (!L || !audioUrlCourante) return;
            L.user = false; clearTimeout(L.ut); L.off = 0; L.base = L.target;
            L.box.classList.remove("user-scrolling");
            time = Math.max(0, time - 0.05);
            if (!lecteurActif) {
                seekEnAttente = time;
                lancerAudio(audioUrlCourante, true);
                return;
            }
            lecteurActif.currentTime = time;
            horloge.ct = -1; horloge.last = 0;
            if (lecteurActif.paused) lecteurActif.play().catch(() => { });
        }

        function defiler(dy) {
            if (!L) return;
            L.user = true; clearTimeout(L.ut);
            const gs = L.groups, base = gs[L.base].y;
            L.off = clamp(L.off + dy, -(gs[gs.length - 1].y - base), base - gs[0].y);
            L.box.classList.add("user-scrolling");
            appliquer();
            L.ut = setTimeout(() => {
                if (!L) return;
                L.user = false; L.off = 0; L.base = L.target; L.stagger = true; L.dirty = true;
                L.box.classList.remove("user-scrolling");
            }, 3000);
        }

        const overlayEl = document.getElementById("lyrics-overlay");
        overlayEl.addEventListener("wheel", e => { if (L) { e.preventDefault(); defiler(-e.deltaY * (e.deltaMode === 1 ? 16 : 1)); } }, { passive: false });
        let touchY = null;
        overlayEl.addEventListener("touchstart", e => { touchY = e.touches[0].clientY; }, { passive: true });
        overlayEl.addEventListener("touchmove", e => {
            if (!L || touchY == null) return;
            e.preventDefault();
            const y = e.touches[0].clientY;
            defiler(y - touchY);
            touchY = y;
        }, { passive: false });
        document.addEventListener("keydown", e => { if (e.key === "Escape" && ouvert) fermerParoles(); });

        function brancherAnalyseur(audio) {
            if (audio.__ana || audio.crossOrigin !== "anonymous") return;
            try {
                const AC = window.AudioContext || window.webkitAudioContext;
                if (!AC) return;
                if (!ana.ctx) {
                    ana.ctx = new AC();
                    ana.node = ana.ctx.createAnalyser();
                    ana.node.fftSize = 1024;
                    ana.node.smoothingTimeConstant = 0.4;
                    ana.node.minDecibels = -90;
                    ana.node.maxDecibels = -10;
                    ana.node.connect(ana.ctx.destination);
                    ana.freq = new Uint8Array(ana.node.frequencyBinCount);
                }
                if (ana.src) { try { ana.src.disconnect(); } catch (e) { } }
                ana.src = ana.ctx.createMediaElementSource(audio);
                ana.src.connect(ana.node);
                audio.__ana = true;
                ana.ok = true;
                if (ana.ctx.state === "suspended") ana.ctx.resume();
            } catch (e) {
                console.warn("Analyse audio indisponible :", e);
                ana.ok = false;
            }
        }

        function majAnalyse(dt, now) {
            const a = lecteurActif, playing = a && !a.paused && !a.ended;
            let target = 0;
            if (playing && ana.ok) {
                const f = ana.freq;
                ana.node.getByteFrequencyData(f);
                let b = 0;
                for (let i = 1; i <= 4; i++) b += f[i];
                b /= 4 * 255;
                ana.peak = Math.max(b, ana.peak * Math.pow(0.9, dt), 0.2);
                const flux = Math.max(0, b - ana.prev);
                ana.prev = b;
                ana.fluxAvg += (flux - ana.fluxAvg) * Math.min(1, dt * 5);
                if (flux > ana.fluxAvg * 2 + 0.03 && now - ana.lastBeat > 170) {
                    ana.lastBeat = now;
                    impulsion(Math.min(1, 0.55 + flux * 6));
                }
                const bn = Math.min(1, b / ana.peak);
                target = bn * bn;
            } else if (playing) {
                target = 0.12 + ana.beat * 0.8;
            }
            ana.bass += (target - ana.bass) * (1 - Math.exp(-dt * (target > ana.bass ? 22 : 4)));
            ana.beat *= Math.exp(-dt * 5.5);
        }

        const fond = {
            ctx: null, img: null, t: 0, w: 160, h: 90,
            pal: [[252, 143, 176], [108, 66, 246], [217, 91, 138]]
        };

        function extrairePalette(img) {
            try {
                const c = document.createElement("canvas");
                c.width = c.height = 24;
                const x = c.getContext("2d", { willReadFrequently: true });
                x.drawImage(img, 0, 0, 24, 24);
                const d = x.getImageData(0, 0, 24, 24).data, bins = Array.from({ length: 12 }, () => [0, 0, 0, 0]);
                for (let i = 0; i < d.length; i += 4) {
                    const r = d[i], g = d[i + 1], b = d[i + 2], mx = Math.max(r, g, b), mn = Math.min(r, g, b);
                    if (mx < 40) continue;
                    const dl = (mx - mn) || 1, s = (mx - mn) / mx;
                    const h = mx === r ? ((g - b) / dl + 6) % 6 : mx === g ? (b - r) / dl + 2 : (r - g) / dl + 4;
                    const w = 0.05 + s * s, k = bins[Math.floor(h * 2) % 12];
                    k[0] += w; k[1] += r * w; k[2] += g * w; k[3] += b * w;
                }
                const top = bins.filter(k => k[0] > 0).sort((a, b) => b[0] - a[0]).slice(0, 3).map(k => {
                    const c3 = [k[1] / k[0], k[2] / k[0], k[3] / k[0]], f = Math.min(255 / Math.max(...c3, 1), 1.6);
                    return c3.map(v => Math.round(v * f));
                });
                if (top.length) {
                    while (top.length < 3) top.push(top[top.length - 1]);
                    fond.pal = top;
                }
            } catch (e) { }
        }

        function preparerFond(url) {
            const essai = cors => {
                const img = new Image();
                if (cors) img.crossOrigin = "anonymous";
                img.onload = () => { fond.img = img; if (cors) extrairePalette(img); };
                img.onerror = () => { if (cors) essai(false); };
                img.src = url;
            };
            essai(true);
        }

        function ajusterFond() {
            const c = document.getElementById("lyrics-bg-canvas");
            fond.ctx = c.getContext("2d");
            fond.w = c.width = 160;
            fond.h = c.height = Math.max(60, Math.round(160 * innerHeight / Math.max(1, innerWidth)));
        }
        window.addEventListener("resize", () => { if (ouvert) ajusterFond(); });

        function dessinerFond(dt) {
            const c = fond.ctx;
            if (!c) return;
            const W = fond.w, H = fond.h, pal = fond.pal;
            fond.t += dt;
            const t = fond.t;
            fond.pulse = (fond.pulse || 0) + ((ana.bass * 0.6 + ana.beat * 0.4) - (fond.pulse || 0)) * (1 - Math.exp(-dt * 2.5));
            c.globalCompositeOperation = "source-over";
            c.fillStyle = "#0b0b10";
            c.fillRect(0, 0, W, H);
            c.globalCompositeOperation = "screen";
            [[0.30, 0.35], [0.72, 0.65], [0.55, 0.25]].forEach(([bx, by], k) => {
                const x = W * (bx + 0.10 * Math.sin(t * 0.18 + k * 2.1)), y = H * (by + 0.10 * Math.cos(t * 0.15 + k * 1.7));
                const r = Math.max(W, H) * (0.62 + 0.08 * fond.pulse);
                const rgb = pal[k % pal.length].join(",");
                const g = c.createRadialGradient(x, y, 0, x, y, r);
                g.addColorStop(0, `rgba(${rgb},${(0.55 + 0.08 * fond.pulse).toFixed(3)})`);
                g.addColorStop(1, `rgba(${rgb},0)`);
                c.fillStyle = g;
                c.fillRect(0, 0, W, H);
            });
            c.globalCompositeOperation = "source-over";
            c.fillStyle = "rgba(6,6,10,0.16)";
            c.fillRect(0, 0, W, H);
        }

        const coverEl = document.getElementById("lyrics-modal-cover");
        let dernierFrame = 0;
        function boucle(now) {
            if (!ouvert) { rafId = null; return; }
            const dt = clamp((now - dernierFrame) / 1000, 0.001, 0.05);
            dernierFrame = now;
            majAnalyse(dt, now);
            if (L) majParoles(tempsAudio() + SYNC);
            dessinerFond(dt);
            coverEl.style.transform = `scale(${(1 + ana.beat * 0.04 + ana.bass * 0.02).toFixed(3)})`;
            rafId = requestAnimationFrame(boucle);
        }

        function arreterParoles() {
            if (L) { clearTimeout(L.ut); clearTimeout(L.rt); L.ro && L.ro.disconnect(); }
            L = null;
        }

        function construire(groups, box) {
            const track = document.createElement("div");
            track.className = "lyrics-track no-anim";
            box.appendChild(track);
            groups.forEach(g => { g.el = elGroupe(g); g.hot = false; g.open = false; g.bgOpen = false; g.bl = -1; track.appendChild(g.el); });
            L = { groups, box, track, target: 0, base: 0, off: 0, user: false, stagger: false, dirty: true, anchor: 100 };
            mesurer(); relayout(); appliquer();
            requestAnimationFrame(() => requestAnimationFrame(() => track.classList.remove("no-anim")));
            const refit = () => {
                if (!L || L.track !== track) return;
                track.classList.add("no-anim");
                mesurer(); relayout(); appliquer();
                clearTimeout(L.rt);
                L.rt = setTimeout(() => track.classList.remove("no-anim"), 150);
            };
            L.ro = new ResizeObserver(refit);
            L.ro.observe(box);
            if (document.fonts && document.fonts.ready) document.fonts.ready.then(refit);
        }

        window.ouvrirLecteurParoles = function () {
            if (!parolesBrutes) return;

            const isObj = pisteCourante && typeof pisteCourante === "object";
            const rawTrackTitle = isObj ? (pisteCourante.title || pisteCourante.name || "Piste") : String(pisteCourante || "Piste");
            const trackVersion = isObj ? (pisteCourante.version || pisteCourante.versionLine || pisteCourante.version_line || "") : "";
            const fullTrackTitle = trackVersion ? `${rawTrackTitle} (${trackVersion})` : rawTrackTitle;

            document.getElementById("lyrics-modal-title").textContent = fullTrackTitle;
            document.getElementById("lyrics-modal-artist").textContent = sortieCourante?.artistName || sortieCourante?.artist_name || "Artiste";
            coverEl.src = pochetteGlobaleUrl;

            arreterParoles();
            const box = document.getElementById("lyrics-container-box");
            box.innerHTML = "";
            box.className = "lyrics-body";

            const fmt = detecterFormatParoles(parolesBrutes);
            const groups = (fmt === "ttml" ? parserTtml(parolesBrutes) : (fmt === "lrc" ? parserLrc(parolesBrutes) : [])).sort((a, b) => a.b - b.b);

            if (!groups.length) {
                box.classList.add("plain");
                const d = document.createElement("div");
                d.className = "plain-text";
                d.textContent = extraireParolesStatiquesTexte(parolesBrutes, fmt);
                box.appendChild(d);
            }

            overlayEl.classList.add("active");
            document.body.style.overflow = "hidden";
            ajusterFond();

            if (groups.length) construire(avecInterludes(groups), box);

            if (audioUrlCourante && !lecteurActif) {
                lancerAudio(audioUrlCourante, true);
            } else if (L && lecteurActif) {
                brancherAnalyseur(lecteurActif);
            }
            if (ana.ctx && ana.ctx.state === "suspended") ana.ctx.resume();

            ouvert = true;
            if (!rafId) {
                dernierFrame = performance.now();
                rafId = requestAnimationFrame(boucle);
            }
        };

        window.fermerParoles = function () {
            ouvert = false;
            arreterParoles();
            overlayEl.classList.remove("active");
            document.body.style.overflow = "";
        };

        window.addEventListener("DOMContentLoaded", loadTrackPage);
    </script>
</body>

</html>