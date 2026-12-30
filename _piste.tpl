<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Piste — Morgann Music Lyrics</title>
    <meta name="description" id="metaDesc"
        content="Découvrez les paroles officielles et synchronisées sur Morgann Music Lyrics.">
    <link rel="canonical" id="canonicalLink" href="https://lyrics.morgannmusic.uk/">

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
    <link rel="stylesheet" href="/assets/amll/amll-lyric-player.css">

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

        /* La pochette statique reste presente dans le DOM pour les robots d'indexation ;
           la video animee la recouvre (position absolute, z-index: 2). */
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

        .track-feats-line {
            font-size: 1rem;
            font-weight: 600;
            color: var(--text-secondary);
            margin-bottom: 6px;
        }

        .track-feats-line a {
            color: var(--text-primary);
            font-weight: 700;
            text-decoration: none;
        }

        .track-feats-line a:hover {
            text-decoration: underline;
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
            filter: blur(42px) saturate(1.25);
            transform: translateZ(0);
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

        .lyrics-header-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .lyrics-trad-btn {
            display: none;
            background: rgba(255, 255, 255, 0.14);
            color: #fff;
            border: none;
            height: 36px;
            padding: 0 14px;
            border-radius: 18px;
            font-size: 13px;
            font-weight: 700;
            font-family: inherit;
            cursor: pointer;
            align-items: center;
            justify-content: center;
            transition: background 0.2s, color 0.2s;
        }

        .lyrics-trad-btn.dispo {
            display: inline-flex;
        }

        .lyrics-trad-btn:hover {
            background: rgba(255, 255, 255, 0.26);
        }

        .lyrics-trad-btn.actif {
            background: #fff;
            color: #111;
        }

        .sing-dock {
            position: absolute;
            right: calc(12px + env(safe-area-inset-right, 0px));
            bottom: calc(24px + env(safe-area-inset-bottom, 0px));
            width: 88px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 10px;
            z-index: 7;
            color: #fff;
            transition: opacity 0.4s ease;
        }

        .sing-dock[hidden] {
            display: none !important;
        }

        .sing-capsule {
            --v: 0.5;
            position: relative;
            width: 56px;
            height: 56px;
            border-radius: 28px;
            overflow: hidden;
            isolation: isolate;
            background: rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(24px) saturate(180%);
            -webkit-backdrop-filter: blur(24px) saturate(180%);
            touch-action: none;
            outline: none;
            transition: height 0.45s cubic-bezier(0.32, 1.25, 0.5, 1), transform 0.2s ease;
        }

        .sing-dock.deplie .sing-capsule {
            height: min(232px, 42vh);
            cursor: ns-resize;
        }

        .sing-capsule.glisse {
            transform: scale(1.06);
        }

        .sing-capsule:focus-visible {
            box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.8);
        }

        .sing-fill {
            position: absolute;
            left: 0;
            right: 0;
            bottom: 0;
            height: calc(56px + (100% - 56px) * var(--v));
            background: #fff;
            opacity: 0;
            pointer-events: none;
            transition: height 0.12s ease-out, opacity 0.25s ease;
        }

        .sing-capsule.glisse .sing-fill {
            transition: opacity 0.25s ease;
        }

        .sing-dock.actif:not(.chargement) .sing-fill {
            opacity: 1;
        }

        .lyrics-sing-btn {
            position: absolute;
            left: 0;
            bottom: 0;
            width: 56px;
            height: 56px;
            padding: 0;
            border: none;
            border-radius: 50%;
            background: transparent;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            z-index: 1;
            transition: color 0.25s ease, transform 0.15s ease;
        }

        .lyrics-sing-btn:active {
            transform: scale(0.9);
        }

        .lyrics-sing-btn:focus-visible {
            box-shadow: inset 0 0 0 3px rgba(127, 127, 127, 0.8);
        }

        .sing-dock.actif:not(.chargement) .lyrics-sing-btn {
            color: #1c1c1e;
        }

        .lyrics-sing-btn .ico-instru,
        .sing-dock.instru .lyrics-sing-btn .ico-voix {
            display: none;
        }

        .sing-dock.instru .lyrics-sing-btn .ico-instru {
            display: block;
        }

        .sing-socle {
            position: relative;
            width: 56px;
        }

        .sing-halo {
            position: absolute;
            inset: -4px;
            pointer-events: none;
            opacity: 0;
            transition: opacity 0.35s ease;
        }

        /* Anneau lumineux + son éclat flou, qui tournent ensemble */
        .sing-halo::before,
        .sing-halo::after {
            content: "";
            position: absolute;
            inset: 0;
            border-radius: 50%;
            background: conic-gradient(transparent 0 15%, #c6f36b 40%, #FC8FB0 70%, #fff 92%, transparent);
            -webkit-mask: radial-gradient(farthest-side, transparent calc(100% - 4px), #000 calc(100% - 3px));
            mask: radial-gradient(farthest-side, transparent calc(100% - 4px), #000 calc(100% - 3px));
            animation: singTourne 1.1s linear infinite;
            animation-play-state: paused;
        }

        .sing-halo::after {
            inset: -5px;
            -webkit-mask: none;
            mask: none;
            z-index: -1;
            filter: blur(11px);
            opacity: 0.75;
        }

        .sing-dock.chargement .sing-halo {
            opacity: 1;
        }

        .sing-dock.chargement .sing-halo::before,
        .sing-dock.chargement .sing-halo::after {
            animation-play-state: running;
        }

        @keyframes singTourne {
            to { transform: rotate(1turn); }
        }

        .sing-inverser {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            height: 32px;
            padding: 0 12px;
            border: none;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(24px) saturate(180%);
            -webkit-backdrop-filter: blur(24px) saturate(180%);
            color: #fff;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
            cursor: pointer;
            opacity: 0;
            visibility: hidden;
            transform: translateY(12px);
            transition: opacity 0.25s ease, transform 0.25s ease, visibility 0.25s ease, background 0.2s ease;
        }

        .sing-dock.deplie .sing-inverser {
            opacity: 1;
            visibility: visible;
            transform: none;
        }

        .sing-inverser:hover {
            background: rgba(255, 255, 255, 0.28);
        }

        .sing-statut {
            position: absolute;
            right: calc(100% - 8px);
            bottom: 12px;
            padding: 8px 13px;
            border-radius: 16px;
            background: rgba(20, 20, 28, 0.72);
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }

        .sing-statut:empty {
            display: none;
        }

        /* Écran étroit : la barre de lecture passe devant, le bouton se place au-dessus */
        @media (max-width: 880px) {
            .sing-dock {
                bottom: calc(104px + env(safe-area-inset-bottom, 0px));
            }
        }

        .lyrics-overlay.tv-mode.tv-idle .sing-dock {
            opacity: 0;
            pointer-events: none;
        }

        @media (prefers-reduced-motion: reduce) {

            .sing-capsule,
            .sing-fill,
            .sing-inverser {
                transition: none;
            }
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
            -webkit-mask-image: linear-gradient(to bottom, transparent 0%, #000 10%, #000 84%, transparent 100%);
            mask-image: linear-gradient(to bottom, transparent 0%, #000 10%, #000 84%, transparent 100%);
        }

        .lyrics-body.amll {
            touch-action: none;
        }

        .lyrics-body.amll .amll-lyric-player {
            font-family: inherit;
            font-weight: 800;
            --amll-lp-color: #fff;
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
            backface-visibility: hidden;
            will-change: transform, opacity;
            transition: background-color 0.22s ease;
        }

        .lg.right {
            left: auto;
            right: 0;
            text-align: right;
            transform-origin: right center;
        }

        .lg:hover {
            background-color: rgba(255, 255, 255, 0.08);
            filter: none !important;
            opacity: 1 !important;
        }

        .lyrics-body.user-scrolling .lg {
            filter: none !important;
            opacity: 0.92 !important;
        }

        .ln {
            --dim: rgba(255, 255, 255, 0.32);
            font-weight: 800;
            line-height: 1.24;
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
            transition: grid-template-rows 0.45s cubic-bezier(0.22, 1, 0.36, 1), opacity 0.35s ease;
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
            --dim: rgba(255, 255, 255, 0.28);
            font-size: calc(var(--fs) * 0.62);
            font-weight: 700;
            padding: 8px 2px 2px;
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
            will-change: transform;
        }

        .sylw {
            display: inline-block;
            white-space: pre;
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
            background-image: linear-gradient(90deg, #fff 0%, #fff 46%, rgba(255, 255, 255, 0) 56%, rgba(255, 255, 255, 0) 100%);
            background-size: 250% 100%;
            background-repeat: no-repeat;
            background-position-x: calc((1 - var(--p, 0)) * 100%);
            -webkit-background-clip: text;
            background-clip: text;
            opacity: 0;
            transition: opacity 0.35s ease;
        }

        .ln.hot .syl::after,
        .ln.hot .ch::after {
            opacity: 1;
            transition: opacity 0.1s ease;
        }

        .ln.bg.hot .syl::after,
        .ln.bg.hot .ch::after {
            opacity: 0.88;
        }

        .ln.lineonly.hot .syl::after {
            transition: opacity 0.28s ease calc(min(var(--wi, 0), 10) * 35ms);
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
            transition: opacity 0.35s ease;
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

        .lyrics-card-actions {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
        }

        .btn-trad-static {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 9px 16px;
            border-radius: 999px;
            border: 1px solid var(--border-color);
            background: var(--pill-bg);
            color: var(--text-primary);
            font-family: inherit;
            font-size: 0.85rem;
            font-weight: 700;
            cursor: pointer;
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .btn-trad-static:hover {
            transform: translateY(-2px);
        }

        .btn-trad-static.actif {
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            color: #111215;
            border-color: transparent;
        }

        .static-lyrics-body .sl-trad {
            display: none;
            color: var(--text-secondary);
            font-size: 0.88em;
            font-weight: 500;
        }

        .static-lyrics-body.show-trad .sl-trad {
            display: block;
        }

        .static-lyrics-body.show-trad .sl {
            margin-bottom: 0.55em;
        }

        .static-lyrics-body,
        .lyrics-overlay {
            -webkit-user-select: none;
            user-select: none;
            -webkit-touch-callout: none;
        }

        html.protege .static-lyrics-body,
        html.protege .lyrics-body {
            filter: blur(16px) !important;
        }

        @media print {

            .static-lyrics-body,
            .lyrics-overlay {
                display: none !important;
            }
        }

        /* ===== Mode TV / projection AirPlay ===== */
        .lyrics-close-btn.actif {
            background: #fff;
            color: #111;
        }

        .tv-progress {
            display: none;
            position: absolute;
            left: 0;
            right: 0;
            bottom: 0;
            height: 5px;
            background: rgba(255, 255, 255, 0.12);
            z-index: 6;
        }

        .tv-progress i {
            display: block;
            height: 100%;
            width: 0;
            background: rgba(255, 255, 255, 0.88);
        }

        .tv-aide {
            position: absolute;
            left: 50%;
            bottom: 6vh;
            transform: translate(-50%, 16px);
            width: min(580px, calc(100% - 32px));
            box-sizing: border-box;
            padding: 16px 46px 16px 18px;
            border-radius: 22px;
            background: rgba(20, 20, 28, 0.7);
            backdrop-filter: blur(18px) saturate(160%);
            -webkit-backdrop-filter: blur(18px) saturate(160%);
            border: 1px solid rgba(255, 255, 255, 0.14);
            color: #fff;
            font-size: 14px;
            line-height: 1.45;
            z-index: 7;
            opacity: 0;
            visibility: hidden;
            transition: opacity 0.3s ease, transform 0.3s ease, visibility 0.3s ease;
        }

        .tv-aide.visible {
            opacity: 1;
            visibility: visible;
            transform: translate(-50%, 0);
        }

        .tv-aide strong {
            display: block;
            margin-bottom: 6px;
            font-size: 15px;
        }

        .tv-aide-close {
            position: absolute;
            top: 10px;
            right: 10px;
            width: 28px;
            height: 28px;
            border: none;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.14);
            color: #fff;
            font-size: 13px;
            cursor: pointer;
        }

        .lyrics-overlay.tv-mode {
            display: grid;
            grid-template-columns: minmax(300px, 34%) 1fr;
            grid-template-rows: 100%;
        }

        .lyrics-overlay.tv-mode .tv-progress {
            display: block;
        }

        .lyrics-overlay.tv-mode .lyrics-header {
            z-index: auto;
            flex-direction: column;
            justify-content: center;
            align-items: stretch;
            border-bottom: none;
            padding: 5vh 2vw 5vh 4vw;
            min-width: 0;
        }

        .lyrics-overlay.tv-mode .lyrics-header-info {
            flex-direction: column;
            align-items: flex-start;
            gap: 3vh;
        }

        .lyrics-overlay.tv-mode .lyrics-header-cover {
            width: min(100%, 52vh);
            height: auto;
            aspect-ratio: 1 / 1;
            border-radius: 2.2vh;
            box-shadow: 0 3vh 8vh rgba(0, 0, 0, 0.5);
        }

        .lyrics-overlay.tv-mode .lyrics-header-info h4 {
            font-size: clamp(22px, 3.6vh, 52px);
            line-height: 1.15;
        }

        .lyrics-overlay.tv-mode .lyrics-header-info p {
            font-size: clamp(16px, 2.5vh, 36px);
            margin-top: 0.8vh;
        }

        .lyrics-overlay.tv-mode .lyrics-header-actions {
            position: fixed;
            top: 20px;
            right: 24px;
            z-index: 8;
            transition: opacity 0.4s ease;
        }

        .lyrics-overlay.tv-mode.tv-idle .lyrics-header-actions {
            opacity: 0;
            pointer-events: none;
        }

        .lyrics-overlay.tv-mode.tv-idle {
            cursor: none;
        }

        .lyrics-overlay.tv-mode .lyrics-body {
            max-width: none;
            margin: 0;
            min-width: 0;
            padding: 0 4vw 6vh 1vw;
        }

        .lyrics-overlay.tv-mode .lyrics-body.amll .amll-lyric-player {
            font-size: clamp(30px, 3.6vw, 78px);
        }

        .lyrics-overlay.tv-mode .lg {
            --fs: clamp(36px, 4.2vw, 80px);
        }

        .lyrics-overlay.tv-mode .plain-text {
            font-size: clamp(26px, 3vw, 54px);
        }

        @media (max-aspect-ratio: 1/1) {
            .lyrics-overlay.tv-mode {
                grid-template-columns: 1fr;
                grid-template-rows: auto 1fr;
            }

            .lyrics-overlay.tv-mode .lyrics-header {
                padding: 4vh 6vw 1vh;
            }

            .lyrics-overlay.tv-mode .lyrics-header-info {
                flex-direction: row;
                align-items: center;
                gap: 16px;
            }

            .lyrics-overlay.tv-mode .lyrics-header-cover {
                width: 18vh;
                max-width: 30vw;
            }

            .lyrics-overlay.tv-mode .lyrics-body {
                padding: 0 6vw 6vh;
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
            <div class="lyrics-header-actions">
                <button id="lyrics-tv-btn" class="lyrics-close-btn lyrics-tv-btn" type="button" onclick="basculerModeTV()"
                    aria-pressed="false" aria-label="Projeter sur TV (AirPlay)" title="Projeter sur TV (AirPlay)">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"
                        stroke-linecap="round" stroke-linejoin="round">
                        <path d="M5 17H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2h-1"></path>
                        <polygon points="12 15 17 21 7 21 12 15"></polygon>
                    </svg>
                </button>
                <button id="lyrics-fs-btn" class="lyrics-close-btn lyrics-fs-btn" type="button" onclick="basculerPleinEcran()"
                    aria-label="Plein écran" title="Plein écran">
                    <svg id="fs-icon-enter" width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                        stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M8 3H5a2 2 0 0 0-2 2v3m18 0V5a2 2 0 0 0-2-2h-3m0 18h3a2 2 0 0 0 2-2v-3M3 16v3a2 2 0 0 0 2 2h3"></path>
                    </svg>
                    <svg id="fs-icon-exit" style="display:none" width="17" height="17" viewBox="0 0 24 24" fill="none"
                        stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M8 3v3a2 2 0 0 1-2 2H3m18 0h-3a2 2 0 0 1-2-2V3m0 18v-3a2 2 0 0 1 2-2h3M3 16h3a2 2 0 0 1 2 2v3"></path>
                    </svg>
                </button>
                <button id="lyrics-trad-btn" class="lyrics-trad-btn" type="button" onclick="basculerTraduction()"
                    aria-pressed="false" title="Afficher la traduction">Traduction</button>
                <button class="lyrics-close-btn" onclick="fermerParoles()">✕</button>
            </div>
        </div>
        <div class="lyrics-body" id="lyrics-container-box"></div>

        <div id="sing-dock" class="sing-dock" hidden>
            <div id="sing-statut" class="sing-statut" aria-live="polite"></div>
            <button id="sing-inverser" class="sing-inverser" type="button" onclick="inverserSing()">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4"
                    stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M7 4v16M3 8l4-4 4 4M17 20V4M13 16l4 4 4-4"></path>
                </svg>
                <span id="sing-cible">Voix</span>
            </button>
            <div class="sing-socle">
            <div class="sing-halo" aria-hidden="true"></div>
            <div id="sing-slider" class="sing-capsule">
                <div class="sing-fill"></div>
                <button id="lyrics-sing-btn" class="lyrics-sing-btn" type="button" onclick="basculerSing()"
                    aria-pressed="false" aria-label="Sing">
                    <svg class="ico-voix" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <rect x="6" y="6" width="6" height="10" rx="3"></rect>
                        <path d="M3.500 13a5.5 5.5 0 0 0 11 0M9 18.500V22"></path>
                        <path fill="currentColor" stroke="none" d="M18.5 2l1 2.7 2.7 1-2.7 1-1 2.7-1-2.7-2.7-1 2.7-1zM21 12l.6 1.6 1.6.6-1.6.6L21 16.4l-.6-1.6-1.6-.6 1.6-.6z"></path>
                    </svg>
                    <svg class="ico-instru" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <circle cx="6" cy="18.500" r="2.500"></circle>
                        <path d="M8.500 18.500V7l5-1.500"></path>
                        <path fill="currentColor" stroke="none" d="M18.5 2l1 2.7 2.7 1-2.7 1-1 2.7-1-2.7-2.7-1 2.7-1zM21 12l.6 1.6 1.6.6-1.6.6L21 16.4l-.6-1.6-1.6-.6 1.6-.6z"></path>
                    </svg>
                </button>
            </div>
            </div>
        </div>

        <div id="tv-progress" class="tv-progress" aria-hidden="true"><i id="tv-progress-fill"></i></div>

        <div id="tv-aide" class="tv-aide" role="status" aria-hidden="true">
            <strong>Mode TV activé</strong>
            <span id="tv-aide-texte"></span>
            <button class="tv-aide-close" type="button" onclick="fermerAideTV()" aria-label="Fermer l'aide">✕</button>
        </div>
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
    <script src="/assets/amll/amll-lyric-player.js"></script>
    <script>
        /* ===== Liquid Glass (intégré à la page piste) ===== */
        (() => {
            /* =====================================================================
               LIQUID GLASS : navbar, sidebar et menus
               Chromium (Chrome, Edge, Brave, Opera) : vraie réfraction (sans franges de couleur).
               Safari / Firefox : verre givré avec les mêmes reflets.
               ===================================================================== */

            // ---------- Réglages ----------
            const SITE = ".navbar-inner, .responsive-nav, .nav-dropdown, .more-menu, .navbar, .popup-content";
            // Éléments propres à la page piste
            const PETITS = ".sing-capsule, .sing-inverser, .lyrics-header .lyrics-close-btn, .lyrics-trad-btn";
            const PISTE = PETITS + ", .player-bar";
            const SELECTEUR = SITE + ", " + PISTE;
            // Si le liquid-glass.js partagé tourne déjà, il garde la navbar et les menus
            const partage = () => !!document.getElementById("mm-liquid-css");
            const REGLAGES = {
                // force = déformation, biseau = largeur de la lentille, flou = lisibilité
                // intensite ≤ courbe : l'image ne se replie jamais (pas de rayures)
                barre: { force: 60, biseau: 34, flou: 2, intensite: 1.25, courbe: 1.5 },
                accueil: { force: 55, biseau: 30, flou: 2 },
                // Même givre et réfraction que la navbar
                menu: { force: 60, biseau: 34, flou: 5 },
                petit: { force: 30, biseau: 18, flou: 2 },
            };

            // Déformation : 1 = discrète, 1.6 = marquée, au-delà de 2 les petites rayures reviennent
            const INTENSITE = 1.6;
            // Reflets de couleur au bas des barres
            const BARRES = ".navbar-inner, .responsive-nav";
            const HAUTEUR_REFLET = 10;

            const NS = "http://www.w3.org/2000/svg";
            // Safari et Chrome sur iOS ("CriOS") ne gèrent pas url() dans backdrop-filter
            const refraction = /Chrome\//.test(navigator.userAgent);
            const suivis = new Set();
            let compteur = 0;

            // ---------- Style (suit le mode clair / sombre en direct) ----------
            const CSS_VERRE = `
            :root {
                --lg-teinte: rgba(255,255,255,.26);
                --lg-teinte-menu: rgba(255,255,255,.26);
                --lg-texte: #0b0b0d;
                --lg-halo: 0 0 6px rgba(255,255,255,.95), 0 1px 2px rgba(255,255,255,.9);
                --lg-ombre:
                        inset 1.5px 1.5px 1px -0.5px rgba(255, 255, 255, 1),
                        inset -1.5px -1.5px 1px -0.5px rgba(255, 255, 255, 0.85),
                        inset 0 0 0 1px rgba(255, 255, 255, 0.35),
                        inset 0 0 18px rgba(255, 255, 255, 0.40),
                        0 0 0 0.5px rgba(216, 124, 152, 0.18),
                        0 14px 36px #d87c9847,
                        0 3px 8px #d87c973b;
            }
            @media (prefers-color-scheme: dark) {
                :root {
                    --lg-teinte: rgba(14,14,18,.34);
                    --lg-teinte-menu: rgba(14,14,18,.34);
                    --lg-texte: #ffffff;
                    --lg-halo: 0 1px 3px rgba(0,0,0,.9), 0 0 8px rgba(0,0,0,.7);
                    --lg-ombre:
                        inset 1.5px 1.5px 1px -0.5px rgba(255,255,255,.65),
                        inset -1.5px -1.5px 1px -0.5px rgba(255,255,255,.40),
                        inset 0 0 0 1px rgba(255,255,255,.10),
                        inset 0 0 18px rgba(255,255,255,.10),
                        0 14px 36px rgba(0,0,0,.55),
                        0 3px 8px rgba(0,0,0,.35);
                }
            }
            html .navbar-inner, html .responsive-nav, html .nav-dropdown, html .more-menu, html .popup-content {
                background: var(--lg-teinte) !important;
                border: 1px solid transparent !important;
                box-shadow: var(--lg-ombre) !important;
                -webkit-backdrop-filter: blur(16px) saturate(130%);
                backdrop-filter: var(--lg-filtre, blur(16px) saturate(130%)) !important;
            }
            html .nav-dropdown, html .more-menu { background: var(--lg-teinte-menu) !important; }
            /* Barre du portail moins floue (Safari / Firefox compris) */
            html .navbar-inner {
                -webkit-backdrop-filter: blur(9px) saturate(130%);
                backdrop-filter: var(--lg-filtre, blur(9px) saturate(130%)) !important;
            }
            /* Menus animés (morph) : flou simple constant, pendant ET après l'animation.
               Le filtre SVG (feDisplacementMap) serait recalculé à chaque frame = saccades. */
            html .nav-dropdown.morph, html .morph-libre {
                -webkit-backdrop-filter: blur(3px) saturate(130%) !important;
                backdrop-filter: blur(3px) saturate(130%) !important;
            }
            html .navbar[data-lg]:not(.login-page .navbar) {
                background: linear-gradient(180deg,
                    color-mix(in srgb, var(--bg-nb) 80%, transparent),
                    color-mix(in srgb, var(--bg-nb) 35%, transparent));
            }

            /* Reflets : couleurs de ce qui se trouve juste sous la barre */
            .lg-reflet {
                position: fixed; pointer-events: none; z-index: 10000;
                opacity: .6;
                -webkit-mask-image: var(--lg-zones), linear-gradient(180deg, transparent, #000 50%, transparent 50%);
                -webkit-mask-composite: source-in;
                mask-image: var(--lg-zones), linear-gradient(180deg, transparent, #000 50%, transparent 50%);
                mask-composite: intersect;
            }
            body:has(.morph-actif) .lg-reflet { display: none; }
            @media (prefers-reduced-transparency: reduce) { .lg-reflet { display: none; } }

            /* Lisibilité */
            html .nav-dropdown a:not(:hover), html .responsive-nav a:not(:hover):not(.active),
            html .notif-title, html .notif-body, html .dropdown-header, html .notif-item-empty,
            html .sidebar-footer, html .sidebar-footer a, html .site-version {
                color: var(--lg-texte) !important;
                text-shadow: var(--lg-halo);
            }
            html .nav-dropdown a, html .responsive-nav a { font-weight: 650; }
            html .notif-body { opacity: .82; }
            html .dropdown-btn-logout:not(:hover) { color: #c2185b !important; text-shadow: var(--lg-halo); }
            @media (prefers-color-scheme: dark) {
                html .dropdown-btn-logout:not(:hover) { color: #ff9dbd !important; }
            }

            /* Accessibilité : "réduire la transparence" */
            @media (prefers-reduced-transparency: reduce) {
                html .navbar-inner, html .responsive-nav, html .nav-dropdown, html .more-menu {
                    background: Canvas !important;
                    backdrop-filter: none !important;
                    -webkit-backdrop-filter: none !important;
                }
            }
            /* ---------- Page piste ---------- */
            /* Le lecteur de paroles est toujours sombre, quel que soit le thème */
            .lyrics-overlay, .lyrics-overlay.active ~ .player-bar {
                --lg-teinte: rgba(255,255,255,.10);
                --lg-texte: #ffffff;
                --lg-ombre:
                        inset 1.5px 1.5px 1px -0.5px rgba(255,255,255,.65),
                        inset -1.5px -1.5px 1px -0.5px rgba(255,255,255,.40),
                        inset 0 0 0 1px rgba(255,255,255,.12),
                        inset 0 0 14px rgba(255,255,255,.12),
                        0 10px 28px rgba(0,0,0,.40);
            }
            html .lyrics-overlay .sing-capsule,
            html .lyrics-overlay .sing-inverser,
            html .lyrics-overlay .sing-statut,
            html .lyrics-header .lyrics-close-btn:not(.actif),
            html .lyrics-header .lyrics-trad-btn:not(.actif),
            html .player-bar {
                background: linear-gradient(160deg, rgba(255,255,255,.22), rgba(255,255,255,0) 45%, rgba(255,255,255,.10)), var(--lg-teinte) !important;
                border: 1px solid transparent !important;
                box-shadow: var(--lg-ombre) !important;
                -webkit-backdrop-filter: blur(14px) saturate(170%);
                backdrop-filter: var(--lg-filtre, blur(14px) saturate(170%)) !important;
            }
            html .player-bar { color: var(--lg-texte); box-sizing: border-box; }
            html .player-bar .player-time, html .player-bar .btn-play-pause { color: var(--lg-texte); }
            html .lyrics-overlay .sing-capsule:focus-visible { box-shadow: 0 0 0 3px rgba(255,255,255,.8) !important; }
            @media (prefers-reduced-transparency: reduce) {
                html .lyrics-overlay .sing-capsule, html .lyrics-overlay .sing-inverser, html .player-bar {
                    background: #2a2a30 !important; color: #fff; backdrop-filter: none !important; -webkit-backdrop-filter: none !important;
                }
            }`;

            // ---------- Carte de déplacement (lentille aux coins arrondis) ----------
            // Cache : la carte ne dépend que des dimensions, elle est coûteuse à générer
            // (boucle pixel par pixel + toDataURL) et souvent demandée plusieurs fois
            // pour la même taille (pré-génération puis finalize de l'animation).
            const cacheCartes = new Map();
            function creerCarte(w, h, rayon, biseau, courbe = 2) {
                const cle = `${w}x${h}x${Math.round(rayon)}x${Math.round(biseau)}x${courbe}`;
                const enCache = cacheCartes.get(cle);
                if (enCache) return enCache;
                const canvas = document.createElement("canvas");
                canvas.width = w;
                canvas.height = h;
                const ctx = canvas.getContext("2d");
                const img = ctx.createImageData(w, h);

                for (let y = 0; y < h; y++) {
                    for (let x = 0; x < w; x++) {
                        const px = x + 0.5 - w / 2;
                        const py = y + 0.5 - h / 2;
                        const qx = Math.abs(px) - (w / 2 - rayon);
                        const qy = Math.abs(py) - (h / 2 - rayon);

                        // Distance au bord et direction perpendiculaire au bord
                        let dist, nx = 0, ny = 0;
                        if (qx > 0 && qy > 0) {
                            const l = Math.hypot(qx, qy);
                            dist = rayon - l;
                            nx = qx / l;
                            ny = qy / l;
                        } else {
                            dist = rayon - Math.max(qx, qy);
                            if (qx > qy) nx = 1; else ny = 1;
                        }

                        // Fort au bord, nul au centre
                        const t = Math.max(0, Math.min(1, 1 - dist / biseau));
                        const m = Math.pow(t, courbe);

                        const i = (y * w + x) * 4;
                        img.data[i] = 128 - Math.sign(px) * nx * m * 127;
                        img.data[i + 1] = 128 - Math.sign(py) * ny * m * 127;
                        img.data[i + 2] = 128;
                        img.data[i + 3] = 255;
                    }
                }
                ctx.putImageData(img, 0, 0);
                const url = canvas.toDataURL();
                if (cacheCartes.size >= 24) cacheCartes.delete(cacheCartes.keys().next().value);
                cacheCartes.set(cle, url);
                return url;
            }

            // ---------- Filtre SVG ----------
            function noeud(nom, attributs, parent) {
                const el = document.createElementNS(NS, nom);
                for (const [cle, valeur] of Object.entries(attributs)) el.setAttribute(cle, valeur);
                parent.appendChild(el);
                return el;
            }

            async function dessiner(el, forceRedessin = false, tailleCible = null) {
                // Menus animés : flou simple constant géré en CSS, aucun filtre SVG à générer
                if (el.matches(".morph-libre, .nav-dropdown.morph")) return;
                // Capsule en train de grandir : flou simple jusqu'à la fin
                if (el.matches(".lg-bouge")) return;
                // Menu fermé : rien à recalculer
                if (el.matches(".morph:not(.morph-actif), .morph-libre:not(.morph-actif)")) return;

                const w = Math.round(tailleCible?.w || el.offsetWidth);
                const h = Math.round(tailleCible?.h || el.offsetHeight);
                if (!w || !h) return;

                const r = REGLAGES[el.matches(PETITS) ? "petit" : el.matches(".navbar") ? "accueil" : el.matches(".nav-dropdown, .more-menu") ? "menu" : "barre"];
                const rayon = Math.min(tailleCible?.r ?? (parseFloat(getComputedStyle(el).borderTopLeftRadius) || 0), w / 2, h / 2);
                const cleTaille = `${w}x${h}x${Math.round(rayon)}`;

                // Si le filtre correspond déjà exactement à ces dimensions, on ne recalcule pas (évite le flash)
                if (!forceRedessin && el.dataset.lgTaille === cleTaille && el.dataset.lgFiltre) {
                    if (el.classList.contains("morph-pret-retrait")) {
                        el.classList.remove("morph-bouge", "morph-pret-retrait");
                    }
                    return;
                }

                const biseau = Math.min(r.biseau, Math.min(w, h) * 0.48);
                // Au-delà de la largeur du biseau, l'image se replie sur elle-même (petites rayures)
                const force = Math.min(r.force, biseau * (r.intensite ?? INTENSITE));

                let svg = document.getElementById("mm-piste-svg");
                if (!svg) {
                    svg = noeud("svg", { id: "mm-piste-svg", width: 0, height: 0, "aria-hidden": "true" }, document.body);
                    svg.style.position = "absolute";
                }

                // La carte est chargée AVANT de remplacer l'ancien filtre (sinon : flash)
                const carte = creerCarte(w, h, rayon, biseau, r.courbe);
                const id = `mm-piste-${++compteur}`;
                el.dataset.lg = id;
                const image = new Image();
                image.src = carte;
                await image.decode().catch(() => { });
                if (el.dataset.lg !== id) return; // un calcul plus récent a pris le relais

                const ancien = el.dataset.lgFiltre;
                el.dataset.lgFiltre = id;
                el.dataset.lgTaille = cleTaille;

                const zone = { x: 0, y: 0, width: w, height: h };
                const filtre = noeud("filter", {
                    id, ...zone,
                    filterUnits: "userSpaceOnUse",
                    "color-interpolation-filters": "sRGB",
                }, svg);

                noeud("feImage", { ...zone, href: carte, preserveAspectRatio: "none", result: "carte" }, filtre);
                noeud("feGaussianBlur", { in: "SourceGraphic", stdDeviation: r.flou, edgeMode: "duplicate", result: "flou" }, filtre);

                noeud("feDisplacementMap", {
                    in: "flou", in2: "carte", scale: force,
                    xChannelSelector: "R", yChannelSelector: "G", result: "deforme",
                }, filtre);
                // Lisse les marches d'escalier laissées par la déformation
                noeud("feGaussianBlur", { in: "deforme", stdDeviation: 0.8, edgeMode: "duplicate" }, filtre);

                el.style.setProperty("--lg-filtre", `url(#${id})`);

                // On retire le flou de transition une fois le nouveau filtre SVG appliqué
                if (el.classList.contains("morph-pret-retrait")) {
                    requestAnimationFrame(() => {
                        el.classList.remove("morph-bouge", "morph-pret-retrait");
                    });
                }

                if (ancien) {
                    // Laisse une frame au navigateur pour basculer sur le nouveau filtre avant de supprimer l'ancien
                    requestAnimationFrame(() => document.getElementById(ancien)?.remove());
                }
            }

            // ---------- Reflets ----------
            // Le calque dépasse sous la barre : il "voit" ce qui est dessous et le remonte sur le bord
            const reflets = new Map();

            // Un "objet" = image, vidéo, ou fond nettement coloré (pas le fond de page ni le texte)
            function estColore(el) {
                if (el.matches("img, video, canvas")) return true;
                const st = getComputedStyle(el);
                if (st.backgroundImage.includes("url(")) return true;
                const [r, g, b, a = 1] = (st.backgroundColor.match(/[\d.]+/g) || [0, 0, 0, 0]).map(Number);
                return a > 0.4 && Math.max(r, g, b) - Math.min(r, g, b) > 60;
            }

            // Portions horizontales (en px dans le calque) où un objet passe juste sous la barre
            function zonesColorees(barre, gauche, largeur, y) {
                const zones = [];
                for (let x = gauche + 4; x < gauche + largeur; x += 16) {
                    const objet = document.elementsFromPoint(x, y).find(el =>
                        !barre.contains(el) && !el.contains(barre) && el !== document.body && el !== document.documentElement && estColore(el));
                    if (!objet) continue;
                    const o = objet.getBoundingClientRect();
                    const debut = Math.max(0, o.left - gauche), fin = Math.min(largeur, o.right - gauche);
                    const derniere = zones[zones.length - 1];
                    if (derniere && debut <= derniere[1] + 24) derniere[1] = Math.max(derniere[1], fin);
                    else zones.push([debut, fin]);
                }
                return zones;
            }

            function placerReflets() {
                for (const [barre, calque] of reflets) {
                    if (!barre.isConnected) {
                        calque.remove();
                        document.getElementById(calque.dataset.filtre)?.remove();
                        reflets.delete(barre);
                        continue;
                    }
                    const b = barre.getBoundingClientRect();
                    const marge = Math.min(parseFloat(getComputedStyle(barre).borderBottomLeftRadius) || 0, b.height / 2) * 0.5;
                    const w = Math.round(b.width - marge * 2), H = HAUTEUR_REFLET;
                    const zones = w > 0 && b.height ? zonesColorees(barre, b.left + marge, w, b.bottom + 5) : [];
                    // Rien de coloré dessous : aucun reflet
                    calque.style.display = zones.length ? "" : "none";
                    if (!zones.length) continue;
                    calque.style.setProperty("--lg-zones", `linear-gradient(90deg, transparent, ${zones.map(([d, f]) =>
                        `transparent ${d}px, #000 ${d + 14}px, #000 ${f - 14}px, transparent ${f}px`).join(", ")}, transparent)`);
                    Object.assign(calque.style, {
                        left: `${b.left + marge}px`, top: `${b.bottom - H}px`, width: `${w}px`, height: `${H * 2}px`,
                    });
                    if (calque.dataset.largeur === String(w)) continue;
                    calque.dataset.largeur = w;

                    let svg = document.getElementById("mm-piste-reflet-svg");
                    if (!svg) {
                        svg = noeud("svg", { id: "mm-piste-reflet-svg", width: 0, height: 0, "aria-hidden": "true" }, document.body);
                        svg.style.position = "absolute";
                    }
                    document.getElementById(calque.dataset.filtre)?.remove();
                    const id = `mm-piste-reflet-${++compteur}`;
                    calque.dataset.filtre = id;
                    const zone = { x: 0, y: 0, width: w, height: H * 2 };
                    const filtre = noeud("filter", { id, ...zone, filterUnits: "userSpaceOnUse", "color-interpolation-filters": "sRGB" }, svg);
                    noeud("feOffset", { in: "SourceGraphic", dy: -H }, filtre);
                    noeud("feGaussianBlur", { stdDeviation: 5, edgeMode: "duplicate" }, filtre);
                    noeud("feColorMatrix", { type: "saturate", values: 1.15 }, filtre);
                    calque.style.backdropFilter = `url(#${id})`;
                }
            }

            function ajouterReflets() {
                document.querySelectorAll(BARRES).forEach(barre => {
                    // .navbar qui contient .navbar-inner : un seul reflet, sur la barre visible
                    if (reflets.has(barre) || barre.querySelector(".navbar-inner")) return;
                    const calque = document.createElement("div");
                    calque.className = "lg-reflet";
                    calque.setAttribute("aria-hidden", "true");
                    document.body.appendChild(calque);
                    reflets.set(barre, calque);
                    tailles.observe(barre, { box: "border-box" });
                    requestAnimationFrame(placerReflets);
                });
            }
            let prevu = 0;
            function prevoirReflets() {
                prevu ||= requestAnimationFrame(() => { prevu = 0; placerReflets(); });
            }
            window.addEventListener("scroll", prevoirReflets, { passive: true, capture: true });
            window.addEventListener("resize", prevoirReflets);
            document.addEventListener("load", prevoirReflets, true); // images chargées après coup

            // ---------- Démarrage ----------
            // Envoyé par les menus une fois leur transformation terminée
            document.addEventListener("lg:piste", e => {
                const el = e.target;
                if (refraction) {
                    dessiner(el, true, e.detail);
                } else {
                    el.classList.remove("morph-bouge", "morph-pret-retrait");
                }
            });

            const tailles = refraction && new ResizeObserver(entrees => {
                requestAnimationFrame(() => entrees.forEach(e => {
                    if (!e.target.matches(".morph-bouge")) dessiner(e.target);
                }));
                // Pendant l'animation d'un menu, les reflets sont masqués (CSS) : n'y passe pas de temps
                if (!document.querySelector(".morph-bouge")) requestAnimationFrame(placerReflets);
            });

            function initLiquidGlassForChromium() {
                if (!document.getElementById("mm-piste-css")) {
                    const style = document.createElement("style");
                    style.id = "mm-piste-css";
                    style.textContent = CSS_VERRE;
                    document.head.appendChild(style);
                }
                if (!refraction) return;

                document.querySelectorAll(partage() ? PISTE : SELECTEUR).forEach(el => {
                    if (suivis.has(el)) return;
                    suivis.add(el);
                    tailles.observe(el, { box: "border-box" });
                });
                if (!partage()) ajouterReflets();
                prevoirReflets();
            }

            // La navbar et la sidebar arrivent par fetch : on surveille leur arrivée
            // en ignorant les nœuds SVG / reflets ajoutés par liquid-glass lui-même (évite les boucles)
            function demarrer() {
                initLiquidGlassForChromium();
                new MutationObserver(mutations => {
                    const pertinent = mutations.some(m =>
                        [...m.addedNodes].some(n =>
                            n.nodeType === 1 &&
                            !n.matches?.("svg, filter, feImage, feGaussianBlur, feDisplacementMap, feOffset, feColorMatrix, .lg-reflet") &&
                            (n.matches?.(SELECTEUR) || n.querySelector?.(SELECTEUR))
                        )
                    );
                    if (pertinent) initLiquidGlassForChromium();
                }).observe(document.body, { childList: true, subtree: true });
            }

            if (document.body) demarrer();
            else document.addEventListener("DOMContentLoaded", demarrer);
        })();
    </script>
    <script>
        const API_BASE = "https://api.worker.mm-cp.uk";

        let lecteurActif = null;
        let pisteCourante = null;
        let sortieCourante = null;
        let parolesBrutes = "";
        let audioUrlCourante = "";
        let instUrlCourante = "";
        let acapUrlCourante = "";
        let featsMapGlobale = new Map();
        let featsCourants = [];

        let tvActif = false;
        let tvFsAuto = false;
        let tvWakeLock = null;
        let tvIdleTimer = null;
        let tvAideTimer = null;
        let tvRelayoutTimers = [];

        let singActif = false;
        let singPret = false;
        let singCible = "voix";
        const singNiveaux = { voix: 0.5, instru: 0.5 };
        let singReplierTimer = null;
        let singBuffers = null;
        let singNodes = null;
        let singEnLecture = false;
        let singStartTime = 0;
        let singPauseOffset = 0;
        let singAbortCtrl = null;

        let pochetteGlobaleUrl = "https://mm-cp.uk/assets/img/icons/sombre.png";
        let mediaMetaCourante = {
            title: "Piste",
            artist: "Morgann Music",
            album: "Morgann Music Lyrics",
            cover: "https://mm-cp.uk/assets/img/icons/sombre.png"
        };

        function slugify(text) {
            return String(text || "")
                .normalize("NFD")
                .replace(/[\u0300-\u036f]/g, "")
                .toLowerCase()
                .replace(/[^a-z0-9]+/g, "-")
                .replace(/^-+|-+$/g, "") || "inconnu";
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

        function resolveFeatsList(rawFeats, featsMap = featsMapGlobale) {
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

        function resolveArtworkAbsoluteUrl(url) {
            if (!url) return "https://mm-cp.uk/assets/img/icons/sombre.png";
            try {
                return new URL(url, window.location.origin).href;
            } catch (e) {
                return url;
            }
        }

        function majMediaSessionMetadata() {
            if (!("mediaSession" in navigator)) return;
            const artUrl = resolveArtworkAbsoluteUrl(mediaMetaCourante.cover);
            navigator.mediaSession.metadata = new MediaMetadata({
                title: mediaMetaCourante.title || "Piste",
                artist: mediaMetaCourante.artist || "Morgann Music",
                album: mediaMetaCourante.album || "Morgann Music Lyrics",
                artwork: [
                    { src: artUrl, sizes: "96x96" },
                    { src: artUrl, sizes: "128x128" },
                    { src: artUrl, sizes: "192x192" },
                    { src: artUrl, sizes: "256x256" },
                    { src: artUrl, sizes: "384x384" },
                    { src: artUrl, sizes: "512x512" }
                ]
            });
            navigator.mediaSession.playbackState = estEnLecture() ? "playing" : "paused";
        }

        function majMediaSessionPosition() {
            if (!("mediaSession" in navigator) || !("setPositionState" in navigator.mediaSession)) return;
            const dur = getDureeCourante();
            if (!dur || isNaN(dur) || !isFinite(dur) || dur <= 0) return;
            const cur = clamp(getPositionCourante(), 0, dur);
            try {
                navigator.mediaSession.setPositionState({
                    duration: dur,
                    playbackRate: 1,
                    position: cur
                });
            } catch (e) { }
        }

        function initialiserMediaSessionHandlers() {
            if (!("mediaSession" in navigator)) return;

            navigator.mediaSession.setActionHandler("play", () => {
                if (!audioUrlCourante) return;
                if (!lecteurActif) {
                    lancerAudio(audioUrlCourante, true);
                    return;
                }
                if (ana.ctx && ana.ctx.state === "suspended") ana.ctx.resume();
                if (singActif && singPret) {
                    const dur = getDureeCourante();
                    const repartirDe = singPauseOffset >= dur - 0.05 ? 0 : singPauseOffset;
                    demarrerSourcesSing(repartirDe);
                } else if (lecteurActif.paused) {
                    lecteurActif.play().catch(() => { });
                }
            });

            navigator.mediaSession.setActionHandler("pause", () => {
                if (singActif && singPret) {
                    mettreEnPauseSing();
                } else if (lecteurActif && !lecteurActif.paused) {
                    lecteurActif.pause();
                }
            });

            navigator.mediaSession.setActionHandler("seekto", (details) => {
                if (details.seekTime === undefined || isNaN(details.seekTime)) return;
                const dur = getDureeCourante();
                const targetSec = dur > 0 ? clamp(details.seekTime, 0, dur) : Math.max(0, details.seekTime);
                if (singActif && singPret) {
                    allerTempsSing(targetSec, singEnLecture);
                } else if (lecteurActif) {
                    lecteurActif.currentTime = targetSec;
                    horloge.ct = -1;
                    horloge.last = 0;
                    majBarre();
                    if (AP) { AP.setCurrentTime(targetSec * 1000, true); AP.resetScroll(); }
                }
            });

            navigator.mediaSession.setActionHandler("seekbackward", (details) => {
                const skip = details.seekOffset || 10;
                const targetSec = Math.max(getPositionCourante() - skip, 0);
                if (singActif && singPret) {
                    allerTempsSing(targetSec, singEnLecture);
                } else if (lecteurActif) {
                    lecteurActif.currentTime = targetSec;
                    horloge.ct = -1;
                    horloge.last = 0;
                    majBarre();
                    if (AP) { AP.setCurrentTime(targetSec * 1000, true); AP.resetScroll(); }
                }
            });

            navigator.mediaSession.setActionHandler("seekforward", (details) => {
                const skip = details.seekOffset || 10;
                const dur = getDureeCourante();
                const targetSec = dur > 0 ? Math.min(getPositionCourante() + skip, dur) : getPositionCourante() + skip;
                if (singActif && singPret) {
                    allerTempsSing(targetSec, singEnLecture);
                } else if (lecteurActif) {
                    lecteurActif.currentTime = targetSec;
                    horloge.ct = -1;
                    horloge.last = 0;
                    majBarre();
                    if (AP) { AP.setCurrentTime(targetSec * 1000, true); AP.resetScroll(); }
                }
            });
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
                featsMapGlobale = await loadFeatsMap();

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

            const trackFeats = isObj ? resolveFeatsList(track.feats) : [];
            const releaseFeats = resolveFeatsList(release.feats);
            featsCourants = trackFeats.length > 0 ? trackFeats : releaseFeats;
            const artistWithFeats = formatArtistWithFeats(artistName, featsCourants);

            const rawCoverForOs = release.coverUrl || release.cover_url || release.pochetteHauteDefinition || defaultCover;
            const coverUrl = resolveMediaUrl(rawCoverForOs) || defaultCover;
            const animatedCoverUrl = resolveMediaUrl(release.animatedCoverUrl || release.animated_cover_url || release.appleMotion11);
            pochetteGlobaleUrl = coverUrl;

            mediaMetaCourante = {
                title: fullTrackTitle,
                artist: artistWithFeats,
                album: releaseTitle,
                cover: rawCoverForOs.startsWith("http") ? rawCoverForOs : coverUrl
            };
            majMediaSessionMetadata();

            const audioRaw = isObj ? (track.audioUrl || track.audio_url || track.fileUrl || track.file_url || track.url) : null;
            audioUrlCourante = audioRaw ? resolveMediaUrl(audioRaw) : "";

            const instRaw = isObj ? (track.instrumentalAudioUrl || track.instrumental_audio_url || track.instUrl || track.inst_url || track.instrumentalUrl || track.instrumental_url) : null;
            const acapRaw = isObj ? (track.acappellaAudioUrl || track.acappella_audio_url || track.acapUrl || track.acap_url || track.acappellaUrl || track.acappella_url || track.acapellaAudioUrl || track.acapella_audio_url || track.acapellaUrl || track.acapella_url) : null;
            const urlValide = (v) => typeof v === "string" && v.trim() && !["null", "undefined"].includes(v.trim());
            instUrlCourante = urlValide(instRaw) ? resolveMediaUrl(instRaw) : "";
            acapUrlCourante = urlValide(acapRaw) ? resolveMediaUrl(acapRaw) : "";

            singBuffers = null;

            const format = detecterFormatParoles(rawLyrics);
            const staticLyricsHtml = extraireParolesStatiquesHtml(rawLyrics, format);
            const aTrad = format === "ttml" && parserTtml(rawLyrics).some((g) => g.tr && g.tr.length);
            const staticLyricsPlain = extraireParolesStatiquesTexte(rawLyrics, format);

            const canonicalUrl = `${window.location.origin}/${artistSlug}/${releaseSlug}/${trackSlug}/`;
            const shareDesc = `Paroles de "${fullTrackTitle}" par ${artistWithFeats} (${releaseTitle}) sur Morgann Music Lyrics.`;

            document.title = `Paroles de ${fullTrackTitle} — ${artistWithFeats} | Morgann Music Lyrics`;
            document.getElementById("metaDesc")?.setAttribute("content", shareDesc);
            document.getElementById("canonicalLink")?.setAttribute("href", canonicalUrl);
            document.getElementById("metaOgTitle")?.setAttribute("content", `${fullTrackTitle} — ${artistWithFeats} | Morgann Music Lyrics`);
            document.getElementById("metaOgDesc")?.setAttribute("content", shareDesc);
            document.getElementById("metaOgImage")?.setAttribute("content", coverUrl);
            document.getElementById("metaTwitterTitle")?.setAttribute("content", `${fullTrackTitle} — ${artistWithFeats} | Morgann Music Lyrics`);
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
                            name: artistWithFeats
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
            window.MMNavbarColors?.setFromImage(coverUrl);

            const mmLinkUrl = release.id
                ? `https://link.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`
                : `https://link.morgannmusic.uk/`;

            const mmPlayUrl = release.id
                ? `https://play.morgannmusic.uk/sortie?id=${encodeURIComponent(release.id)}`
                : `https://play.morgannmusic.uk/`;

            const formatLabel = format === "ttml"
                ? "Synchronisé TTML"
                : (format === "lrc" ? "Synchronisé LRC" : "Texte");

            const featsHtml = featsCourants.length > 0
                ? `<div class="track-feats-line">feat. ${featsCourants.map((f) => `<a href="/${slugify(f)}/">${escapeHtml(f)}</a>`).join(", ")}</div>`
                : "";

            wrapper.innerHTML = `
                <section class="track-hero-section">
                    <div class="cover-wrapper" id="coverWrapper">
                        <img src="${coverUrl}" alt="Pochette de ${escapeHtml(releaseTitle)} de ${escapeHtml(artistName)}" class="cover-img" onerror="this.src='${defaultCover}'">
                        ${animatedCoverUrl ? `<video src="${animatedCoverUrl}" poster="${coverUrl}" autoplay loop muted playsinline preload="metadata" class="cover-video"></video>` : ""}
                    </div>
                    <h1 class="track-title">${escapeHtml(fullTrackTitle)}</h1>
                    ${featsHtml}
                    <div class="track-sub-links">
                        <a href="/${artistSlug}/">${escapeHtml(artistName)}</a>
                        <span>•</span>
                        <a href="/${artistSlug}/${releaseSlug}/">${escapeHtml(releaseTitle)}</a>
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
                            <div class="lyrics-card-actions">
                                ${aTrad ? `
                                <button type="button" class="btn-trad-static" aria-pressed="false" onclick="basculerTraductionTexte(this)">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="m5 8 6 6"></path>
                                        <path d="m4 14 6-6 2-3"></path>
                                        <path d="M2 5h12"></path>
                                        <path d="M7 2h1"></path>
                                        <path d="m22 22-5-10-5 10"></path>
                                        <path d="M14 18h6"></path>
                                    </svg>
                                    <span>Traduction</span>
                                </button>` : ""}
                                <button type="button" class="btn-open-karaoke" onclick="ouvrirLecteurParoles()">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M9 18V5l12-2v13"></path>
                                        <circle cx="6" cy="18" r="3"></circle>
                                        <circle cx="18" cy="16" r="3"></circle>
                                    </svg>
                                    <span>Lecteur synchronisé</span>
                                </button>
                            </div>
                        </div>

                        <div class="static-lyrics-body">${staticLyricsHtml}</div>
                    </div>

                    <div class="back-links-row">
                        <a href="/${artistSlug}/${releaseSlug}/" class="back-btn">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                                <line x1="19" y1="12" x2="5" y2="12"></line>
                                <polyline points="12 19 5 12 12 5"></polyline>
                            </svg>
                            <span>Retour à ${escapeHtml(releaseTitle)}</span>
                        </a>
                        <a href="/${artistSlug}/" class="back-btn">
                            <span>Page de ${escapeHtml(artistName)}</span>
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
            majBoutonSing();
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
                            return `<div class="bg-vocal">(${txt})</div>`;
                        });
                        const trLines = (g.tr || []).map((t) => `<div class="sl-trad">${escapeHtml(t)}</div>`);
                        return `<div class="sl">${mainLine ? `<div class="sl-main">${mainLine}</div>` : ""}${bgLines.join("")}${trLines.join("")}</div>`;
                    }).join("");
                }
            }

            const plain = extraireParolesStatiquesTexte(raw, format);
            return escapeHtml(plain).replace(/\r?\n/g, "<br>");
        }

        function getPositionCourante() {
            if (singActif && singPret && singBuffers && ana.ctx) {
                const dur = singBuffers.inst.duration || 0;
                const pos = singEnLecture
                    ? (ana.ctx.currentTime - singStartTime)
                    : singPauseOffset;
                return clamp(pos, 0, dur);
            }
            return lecteurActif ? (lecteurActif.currentTime || 0) : 0;
        }

        function getDureeCourante() {
            if (singActif && singPret && singBuffers) {
                return singBuffers.inst.duration || 0;
            }
            return lecteurActif ? (lecteurActif.duration || 0) : 0;
        }

        function estEnLecture() {
            if (singActif && singPret) {
                return singEnLecture;
            }
            return Boolean(lecteurActif && !lecteurActif.paused && !lecteurActif.ended);
        }

        function setPlayIcon(playing) {
            document.getElementById("bar-play-btn").textContent = playing ? "❚❚" : "▶";
            if ("mediaSession" in navigator) {
                navigator.mediaSession.playbackState = playing ? "playing" : "paused";
            }
            majMediaSessionPosition();
        }

        function majBarre() {
            const cur = getPositionCourante();
            const dur = getDureeCourante();
            document.getElementById("bar-current-time").textContent = formatTime(cur);
            document.getElementById("bar-duration").textContent = formatTime(dur);
            document.getElementById("bar-progress-fill").style.width = `${dur > 0 ? (cur / dur) * 100 : 0}%`;
            majMediaSessionPosition();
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

            majMediaSessionMetadata();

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
                majBarre();
            });
            a.addEventListener("timeupdate", () => {
                if (!singActif || !singPret) majBarre();
            });
            a.addEventListener("play", () => {
                if (a === lecteurActif && (!singActif || !singPret)) {
                    majMediaSessionMetadata();
                    setPlayIcon(true);
                    if (AP) AP.resume();
                }
            });
            a.addEventListener("pause", () => {
                if (a === lecteurActif && (!singActif || !singPret)) {
                    setPlayIcon(false);
                    if (AP) AP.pause();
                }
            });
            a.addEventListener("ended", () => {
                if (!singActif || !singPret) {
                    setPlayIcon(false);
                    if (AP) AP.pause();
                }
            });

            if (cors && (L || AP)) brancherAnalyseur(a);

            if (singActif && singPret) {
                a.muted = true;
                a.pause();
                demarrerSourcesSing(seekEnAttente ?? singPauseOffset);
                seekEnAttente = null;
            } else {
                a.play().catch((e) => console.log("Autoplay bloqué :", e));
            }
        }

        window.togglePlayPauseBar = function () {
            if (!audioUrlCourante) return;
            if (!lecteurActif) {
                lancerAudio(audioUrlCourante, true);
                return;
            }
            if (ana.ctx && ana.ctx.state === "suspended") ana.ctx.resume();

            if (singActif && singPret) {
                if (singEnLecture) {
                    mettreEnPauseSing();
                } else {
                    const dur = getDureeCourante();
                    const repartirDe = singPauseOffset >= dur - 0.05 ? 0 : singPauseOffset;
                    demarrerSourcesSing(repartirDe);
                }
                return;
            }

            if (lecteurActif.paused) lecteurActif.play();
            else lecteurActif.pause();
        };

        window.seekAudioBar = function (e) {
            const dur = getDureeCourante();
            if (!dur) return;
            const rect = e.currentTarget.getBoundingClientRect();
            const ratio = clamp((e.clientX - rect.left) / rect.width, 0, 1);
            const targetSec = ratio * dur;

            if (singActif && singPret) {
                allerTempsSing(targetSec, singEnLecture);
                return;
            }

            if (!lecteurActif) return;
            lecteurActif.currentTime = targetSec;
            horloge.ct = -1;
            horloge.last = 0;
            majBarre();
            if (AP) { AP.setCurrentTime(targetSec * 1000, true); AP.resetScroll(); }
        };

        function formatTime(secs) {
            const safe = Math.max(0, Number(secs) || 0);
            const m = Math.floor(safe / 60);
            const s = Math.floor(safe % 60);
            return `${m}:${s < 10 ? "0" : ""}${s}`;
        }

        const LEAD = 0.28, GAP_INTERLUDE = 4.5, DOTS_H = 56, PAD = 20, SYNC = 0;
        const BLUR = [0, 1.1, 1.9, 2.7, 3.4, 4.0];
        const CJK = /[\u3040-\u30ff\u3400-\u9fff\uac00-\ud7af]/;
        const clamp = (v, a, b) => Math.min(b, Math.max(a, v));
        let L = null, ouvert = false, rafId = null, seekEnAttente = null;
        let AP = null, APlines = null;
        let APlinesTrad = null, tradActive = false;
        const horloge = { ct: -1, perf: 0, last: 0 };
        const ana = { ctx: null, node: null, src: null, freq: null, ok: false, bass: 0, beat: 0, hit: false, peak: 0.3, prev: 0, fluxAvg: 0.01, lastBeat: 0 };

        const gAttr = (el, n) => {
            if (!el || !el.attributes) return null;
            for (const a of el.attributes) {
                if (a.localName === n || a.name === n || a.name.endsWith(":" + n)) return a.value;
            }
            return null;
        };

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
                    if (c.nodeValue.trim()) {
                        out.push({ text: c.nodeValue, b: ctx.b, e: ctx.e, bg: ctx.bg });
                    } else if (c.nodeValue.length > 0) {
                        out.push({ ws: true });
                    }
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
                    if (!p) return;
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

        function lireTraductions(p, mapTrad) {
            const main = [], bg = [];
            const parcourir = (node, inBg) => {
                node.childNodes.forEach(c => {
                    if (c.nodeType !== 1 || c.localName.toLowerCase() !== "span") return;
                    const role = gAttr(c, "role") || "";
                    if (role === "x-translation") {
                        const t = c.textContent.replace(/\s+/g, " ").trim();
                        if (t) (inBg ? bg : main).push(t);
                        return;
                    }
                    parcourir(c, inBg || role === "x-bg");
                });
            };
            parcourir(p, gAttr(p, "role") === "x-bg");
            const key = gAttr(p, "key");
            if (!main.length && !bg.length && key && mapTrad[key]) main.push(mapTrad[key]);
            return [...main, ...bg.map(t => "(" + t + ")")];
        }

        function parserTtml(xml) {
            const doc = new DOMParser().parseFromString(xml, "application/xml");
            if (doc.getElementsByTagName("parsererror").length) return [];
            const mapTrad = {};
            [...doc.getElementsByTagNameNS("*", "text")].forEach(t => {
                const par = t.parentElement;
                if (!par || par.localName.toLowerCase() !== "translation") return;
                const k = gAttr(t, "for");
                if (k && !(k in mapTrad)) mapTrad[k] = t.textContent.replace(/\s+/g, " ").trim();
            });
            const agents = [...doc.getElementsByTagNameNS("*", "agent")].map(a => gAttr(a, "id")).filter(Boolean);
            let left = agents[0] || null;
            const entries = [];
            [...doc.getElementsByTagNameNS("*", "p")].forEach(p => {
                const pB = parseTime(gAttr(p, "begin")), pE = parseTime(gAttr(p, "end"));
                const ag = gAttr(p, "agent") || (p.parentElement ? gAttr(p.parentElement, "agent") : null);
                if (!left && ag) left = ag;
                const standalone = gAttr(p, "role") === "x-bg";
                const raw = [];
                collecter(p, { b: pB, e: pE, bg: standalone }, raw);
                const syl = versSyllabes(raw);
                const main = faireLigne(syl.filter(x => !x.bg), pB, pE, false);
                const bg = faireLigne(syl.filter(x => x.bg), pB, pE, true);
                if (main || bg) entries.push({ main, bgs: bg ? [bg] : [], right: !!ag && ag !== left, tr: lireTraductions(p, mapTrad) });
            });
            const groups = [];
            entries.forEach((en, i) => {
                if (!en.main) {
                    const bg = en.bgs[0], prev = groups[groups.length - 1], nx = entries[i + 1];
                    if (prev && !prev.small && bg.b <= prev.e + 1.5 && bg.e >= prev.b - 0.3) { prev.bgs.push(bg); prev.tr.push(...en.tr); prev.e = Math.max(prev.e, bg.e); return; }
                    if (nx && nx.main && bg.b >= nx.main.b - 2 && bg.b < nx.main.e) { nx.bgs.unshift(bg); nx.tr.unshift(...en.tr); return; }
                    groups.push({ main: bg, bgs: [], tr: en.tr.slice(), small: true, right: en.right, b: bg.b, e: bg.e });
                    return;
                }
                groups.push({
                    main: en.main, bgs: en.bgs, tr: en.tr.slice(), right: en.right,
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
                    s.p = -1; s.ly = 0; s.sc = 1; s.on = false;
                    const sp = document.createElement("span");
                    sp.className = "syl"; sp.textContent = s.text; sp.dataset.t = s.text;
                    if (line.lineOnly) { sp.style.setProperty("--p", "1"); if (!line.lrc) sp.style.setProperty("--wi", wi++); }
                    s.el = sp;
                    wEl.appendChild(sp);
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
            L.viewH = L.box.clientHeight || window.innerHeight;
            L.anchor = Math.max(70, Math.round(L.viewH * 0.3));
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

        function animerRessort(dt, instant) {
            if (!L) return;
            const gs = L.groups;
            L.since = (L.since || 0) + dt;
            const base = gs[L.base] ? gs[L.base].y : 0;
            const viewH = L.viewH || 800;

            gs.forEach((g, i) => {
                const targetY = g.y - base + L.anchor + L.off;
                const calm = g.hot || g.type === "dots";
                const targetSc = calm ? 1 : 0.965;

                if (instant || g.curY === undefined) {
                    g.curY = targetY; g.goal = targetY;
                    g.velY = 0;
                    g.curSc = targetSc;
                } else if (L.user) {
                    g.curY += (targetY - g.curY) * Math.min(1, dt * 24);
                    g.velY = 0;
                    g.curSc += (targetSc - g.curSc) * Math.min(1, dt * 14);
                } else {
                    const d = i - L.target;
                    const delay = d > 0 ? Math.min(d, 7) * 0.05 : 0;
                    if (L.since >= delay || g.goal === undefined) g.goal = targetY;
                    const stiffness = 105 - Math.min(Math.max(d, 0), 7) * 6;
                    const damping = 2 * Math.sqrt(stiffness) * 0.98;
                    const force = (g.goal - g.curY) * stiffness - g.velY * damping;
                    g.velY += force * dt;
                    g.curY += g.velY * dt;
                    g.curSc += (targetSc - g.curSc) * Math.min(1, dt * 6);
                }

                const isVisible = g.curY > -260 && g.curY < viewH + 220;
                if (!isVisible) {
                    if (g.vis !== false) {
                        g.vis = false;
                        g.el.style.visibility = "hidden";
                        g.el.style.filter = "none";
                        g.bl = -1;
                    }
                    return;
                }

                if (g.vis !== true) {
                    g.vis = true;
                    g.el.style.visibility = "visible";
                }

                g.el.style.transform = `translate3d(0,${g.curY.toFixed(2)}px,0) scale(${g.curSc.toFixed(4)})`;

                const dist = Math.abs(i - L.target);
                const bT = calm ? 0 : BLUR[Math.min(dist, BLUR.length - 1)];
                const oT = calm ? 1 : Math.max(0.45, 1 - dist * 0.08);
                if (g.cb === undefined || instant) { g.cb = bT; g.co = oT; }
                else {
                    const k = 1 - Math.exp(-dt * 5);
                    g.cb += (bT - g.cb) * k;
                    g.co += (oT - g.co) * k;
                }
                const b = Math.round(g.cb * 10) / 10;
                if (b !== g.bl) {
                    g.bl = b;
                    g.el.style.filter = b > 0 ? `blur(${b}px)` : "none";
                }
                const op = Math.round(g.co * 100) / 100;
                if (op !== g.op) {
                    g.op = op;
                    g.el.style.opacity = op.toFixed(2);
                }
            });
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
                    if (!ana.ok && estEnLecture()) impulsion(s.dur > 0.5 ? 0.9 : 0.55);
                } else if (r <= 0) s.on = false;
                if (line.lineOnly) continue;
                const u = clamp(r, 0, 1), sm = u * u * (3 - 2 * u);
                setN(s, "p", s.el, "--p", u, 0.002);
                setN(s, "ly", s.el, "--ly", 0.045 * sm, 0.001);
            }
        }

        function reposer(line) {
            for (const s of line.sylls) {
                if (s.el) {
                    s.el.style.setProperty("--ly", 0); s.el.style.setProperty("--sc", 1);
                    s.ly = 0; s.sc = 1;
                }
            }
        }

        function majDots(g, t) {
            const p = clamp((t - g.b) / (g.e - g.b), 0, 1);
            g.dots.forEach((d, k) => { d.style.opacity = (0.3 + 0.7 * clamp(p * 3 - k, 0, 1)).toFixed(2); });
            const ease = x => 1 - Math.pow(1 - clamp(x, 0, 1), 3);
            const sc = (1 + 0.07 * Math.sin(t * 2.4) + 0.08 * ana.beat) * (0.15 + 0.85 * ease((t - g.b) / 0.4)) * (0.15 + 0.85 * ease((g.e - t) / 0.45));
            g.dotsEl.style.transform = `scale(${sc.toFixed(3)})`;
        }

        function majParoles(t, dt) {
            const gs = L.groups;
            let relay = false;
            let target = 0;
            for (let i = 0; i < gs.length && t >= gs[i].b - LEAD; i++) target = i;
            if (target !== L.target) {
                L.target = target;
                if (!L.user) L.base = target;
                L.since = 0;
            }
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
                g.hot = hot;
                if (bgOpen !== g.bgOpen) { g.bgOpen = bgOpen; g.el.classList.toggle("bg-open", bgOpen); relay = true; }
            }
            if (relay) relayout();
            animerRessort(dt, false);
        }

        function tempsAudio() {
            if (!L) return -1;
            if (singActif && singPret) {
                return getPositionCourante();
            }
            const a = lecteurActif;
            if (!a) return -1;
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

            if (singActif && singPret) {
                allerTempsSing(time, true);
                return;
            }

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
            L.ut = setTimeout(() => {
                if (!L) return;
                L.user = false; L.off = 0; L.base = L.target;
                L.box.classList.remove("user-scrolling");
            }, 2600);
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
        document.addEventListener("keydown", e => { if (e.key === "Escape" && ouvert) { if (tvActif) quitterModeTV(); else fermerParoles(); } });

        function assurerAudioContext() {
            const AC = window.AudioContext || window.webkitAudioContext;
            if (!AC) return null;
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
            if (ana.ctx.state === "suspended") {
                ana.ctx.resume().catch(() => { });
            }
            ana.ok = true;
            return ana.ctx;
        }

        function brancherAnalyseur(audio) {
            if (audio.__ana || audio.crossOrigin !== "anonymous") return;
            try {
                const ctx = assurerAudioContext();
                if (!ctx) return;
                if (ana.src) { try { ana.src.disconnect(); } catch (e) { } }
                ana.src = ctx.createMediaElementSource(audio);
                const gainPrincipal = ctx.createGain();
                ana.src.connect(gainPrincipal);
                gainPrincipal.connect(ana.node);
                audio.__gain = gainPrincipal;
                audio.__ana = true;
            } catch (e) {
                console.warn("Analyse audio indisponible :", e);
                ana.ok = false;
            }
        }

        function singDisponible() {
            return !!(audioUrlCourante && instUrlCourante && acapUrlCourante
                && instUrlCourante !== audioUrlCourante
                && acapUrlCourante !== audioUrlCourante
                && instUrlCourante !== acapUrlCourante);
        }

        function gainSing(piste) {
            return singCible === piste ? singNiveaux[piste] : 1;
        }

        function majBoutonSing() {
            const dock = document.getElementById("sing-dock");
            if (!dock) return;
            dock.hidden = !singDisponible();
            dock.classList.toggle("actif", singActif);
            dock.classList.toggle("chargement", singActif && !singPret);
            dock.classList.toggle("instru", singCible === "instru");
            if (!singActif) deplierSing(false);

            const deplie = dock.classList.contains("deplie");
            const nom = singCible === "voix" ? "la voix" : "l'instru";
            const b = document.getElementById("lyrics-sing-btn");
            b.setAttribute("aria-pressed", String(singActif));
            b.setAttribute("aria-busy", String(singActif && !singPret));
            b.title = !singActif ? "Sing : chanter avec l'artiste"
                : !singPret ? "Préparation des pistes… (appuyer pour annuler)"
                : deplie ? "Quitter le mode Sing" : "Régler " + nom;

            const pct = Math.round(singNiveaux[singCible] * 100);
            const c = document.getElementById("sing-slider");
            c.style.setProperty("--v", singNiveaux[singCible]);
            if (deplie) {
                c.setAttribute("role", "slider");
                c.setAttribute("tabindex", "0");
                c.setAttribute("aria-orientation", "vertical");
                c.setAttribute("aria-valuemin", "0");
                c.setAttribute("aria-valuemax", "100");
                c.setAttribute("aria-valuenow", String(pct));
                c.setAttribute("aria-label", "Niveau de " + nom);
            } else {
                ["role", "tabindex", "aria-orientation", "aria-valuemin", "aria-valuemax", "aria-valuenow", "aria-label"]
                    .forEach((a) => c.removeAttribute(a));
            }

            document.getElementById("sing-cible").textContent = singCible === "voix" ? "Voix" : "Instru";
            document.getElementById("sing-inverser").title =
                singCible === "voix" ? "Baisser l'instru à la place" : "Baisser la voix à la place";
        }

        function deplierSing(oui) {
            const dock = document.getElementById("sing-dock");
            if (!dock) return;
            clearTimeout(singReplierTimer);
            if (dock.classList.contains("deplie") !== oui) {
                // Flou simple pendant le mouvement, réfraction à la taille finale
                const c = document.getElementById("sing-slider");
                c.classList.add("lg-bouge");
                c.style.removeProperty("--lg-filtre");
                clearTimeout(c.__lg);
                c.__lg = setTimeout(() => {
                    c.classList.remove("lg-bouge");
                    c.dispatchEvent(new CustomEvent("lg:piste", { bubbles: true }));
                }, 500);
            }
            dock.classList.toggle("deplie", oui);
            if (oui) planifierRepliSing();
        }

        // Comme Apple Music : la capsule se replie toute seule après quelques secondes
        function planifierRepliSing() {
            clearTimeout(singReplierTimer);
            singReplierTimer = setTimeout(() => {
                const c = document.getElementById("sing-slider");
                if (c.classList.contains("glisse")) return planifierRepliSing();
                deplierSing(false);
                majBoutonSing();
            }, 4000);
        }

        let singMsgTimer = null;
        function singMessage(txt, dureeMs) {
            const el = document.getElementById("sing-statut");
            if (!el) return;
            el.textContent = txt || "";
            clearTimeout(singMsgTimer);
            if (txt && dureeMs) singMsgTimer = setTimeout(() => { el.textContent = ""; majBoutonSing(); }, dureeMs);
        }

        function arreterSourcesSing() {
            if (!singNodes) return;
            const nodes = singNodes;
            singNodes = null;
            [nodes.instSrc, nodes.acapSrc].forEach((src) => {
                if (!src) return;
                src.onended = null;
                try { src.stop(); } catch (e) { }
                try { src.disconnect(); } catch (e) { }
            });
            [nodes.instGain, nodes.acapGain].forEach((g) => {
                if (!g) return;
                try { g.disconnect(); } catch (e) { }
            });
        }

        function demarrerSourcesSing(offsetSec) {
            const ctx = assurerAudioContext();
            if (!ctx || !singBuffers) return;

            arreterSourcesSing();

            const dur = singBuffers.inst.duration || 0;
            const safeOffset = clamp(Number(offsetSec) || 0, 0, Math.max(0, dur - 0.01));

            const instSrc = ctx.createBufferSource();
            instSrc.buffer = singBuffers.inst;
            const instGain = ctx.createGain();
            instGain.gain.value = gainSing("instru");
            instSrc.connect(instGain);
            instGain.connect(ana.node);

            const acapSrc = ctx.createBufferSource();
            acapSrc.buffer = singBuffers.acap;
            const acapGain = ctx.createGain();
            acapGain.gain.value = gainSing("voix");
            acapSrc.connect(acapGain);
            acapGain.connect(ana.node);

            const startAt = ctx.currentTime + 0.025;
            instSrc.start(startAt, safeOffset);
            acapSrc.start(startAt, safeOffset);

            singNodes = { instSrc, acapSrc, instGain, acapGain };
            singStartTime = startAt - safeOffset;
            singPauseOffset = safeOffset;
            singEnLecture = true;

            instSrc.onended = () => {
                if (singNodes && singNodes.instSrc === instSrc && singEnLecture) {
                    singEnLecture = false;
                    singPauseOffset = dur;
                    arreterSourcesSing();
                    setPlayIcon(false);
                    majBarre();
                    if (AP) AP.pause();
                }
            };

            majMediaSessionMetadata();
            setPlayIcon(true);
            majBarre();
            if (AP) {
                AP.setCurrentTime(safeOffset * 1000, true);
                AP.resume();
            }
        }

        function mettreEnPauseSing() {
            if (!singEnLecture) return;
            singPauseOffset = getPositionCourante();
            singEnLecture = false;
            arreterSourcesSing();
            setPlayIcon(false);
            majBarre();
            if (AP) AP.pause();
        }

        function allerTempsSing(targetSec, lancerLecture) {
            const dur = getDureeCourante();
            const safeSec = clamp(Number(targetSec) || 0, 0, Math.max(0, dur - 0.01));
            singPauseOffset = safeSec;
            if (lancerLecture) {
                demarrerSourcesSing(safeSec);
            } else {
                arreterSourcesSing();
                singEnLecture = false;
                majBarre();
                if (AP) {
                    AP.setCurrentTime(safeSec * 1000, true);
                    AP.resetScroll();
                }
            }
        }

        async function chargerEtDecoderAudio(url, ctx, signal) {
            const res = await fetch(url, { mode: "cors", signal });
            if (!res.ok) throw new Error(`HTTP ${res.status}`);
            const arrayBuf = await res.arrayBuffer();
            return await ctx.decodeAudioData(arrayBuf);
        }

        async function activerSing() {
            if (singActif || !singDisponible()) return;

            const ctx = assurerAudioContext();
            if (!ctx) {
                singMessage("Audio avancé non supporté par ce navigateur.", 4000);
                return;
            }

            if (!lecteurActif && audioUrlCourante) {
                lancerAudio(audioUrlCourante, true);
            }

            singActif = true;
            singPret = Boolean(singBuffers);
            majBoutonSing();

            if (!singBuffers) {
                if (singAbortCtrl) singAbortCtrl.abort();
                singAbortCtrl = new AbortController();

                try {
                    const [instBuf, acapBuf] = await Promise.all([
                        chargerEtDecoderAudio(instUrlCourante, ctx, singAbortCtrl.signal),
                        chargerEtDecoderAudio(acapUrlCourante, ctx, singAbortCtrl.signal)
                    ]);
                    if (!singActif) return;
                    singBuffers = { inst: instBuf, acap: acapBuf };
                    singPret = true;
                    singMessage("");
                } catch (err) {
                    if (err && err.name === "AbortError") return;
                    console.error("Erreur chargement mode Sing :", err);
                    desactiverSing("Impossible de charger les pistes karaoké.");
                    return;
                }
            }

            const m = lecteurActif;
            const etaitEnLecture = m ? (!m.paused && !m.ended) : true;
            const positionActuelle = m ? (m.currentTime || 0) : 0;

            if (m) {
                m.pause();
                m.muted = true;
            }

            deplierSing(true);
            majBoutonSing();
            if (etaitEnLecture) {
                demarrerSourcesSing(positionActuelle);
            } else {
                singEnLecture = false;
                singPauseOffset = positionActuelle;
                majBarre();
            }
        }

        function desactiverSing(message) {
            if (singAbortCtrl) {
                singAbortCtrl.abort();
                singAbortCtrl = null;
            }

            const etaitPret = singPret;
            const etaitEnLecture = singEnLecture;
            const posFinale = etaitPret ? getPositionCourante() : (lecteurActif ? lecteurActif.currentTime : 0);

            arreterSourcesSing();
            singActif = false;
            singPret = false;
            singEnLecture = false;

            const m = lecteurActif;
            if (m) {
                m.muted = false;
                if (m.__gain && ana.ctx) {
                    m.__gain.gain.setTargetAtTime(1, ana.ctx.currentTime, 0.03);
                } else {
                    m.volume = 1;
                }
                if (etaitPret && isFinite(posFinale)) {
                    try { m.currentTime = posFinale; } catch (e) { }
                    horloge.ct = -1;
                    horloge.last = 0;
                    if (etaitEnLecture) {
                        m.play().catch(() => { });
                    } else {
                        setPlayIcon(false);
                        majBarre();
                    }
                }
            }

            singMessage(message || "", message ? 4000 : 0);
            majBoutonSing();
        }

        window.basculerSing = function () {
            const dock = document.getElementById("sing-dock");
            if (!singActif) {
                activerSing();
            } else if (!singPret) {
                desactiverSing(); // second appui pendant la préparation : annule
            } else if (!dock.classList.contains("deplie")) {
                deplierSing(true);
            } else {
                desactiverSing();
            }
            majBoutonSing();
        };

        function appliquerGainsSing() {
            if (!singActif || !singPret || !singNodes || !ana.ctx) return;
            const t = ana.ctx.currentTime;
            singNodes.instGain.gain.setTargetAtTime(gainSing("instru"), t, 0.02);
            singNodes.acapGain.gain.setTargetAtTime(gainSing("voix"), t, 0.02);
        }

        window.reglerSing = function (v) {
            singNiveaux[singCible] = clamp(Number(v), 0, 1);
            appliquerGainsSing();
            planifierRepliSing();
            majBoutonSing();
        };

        window.inverserSing = function () {
            singCible = singCible === "voix" ? "instru" : "voix";
            appliquerGainsSing();
            planifierRepliSing();
            majBoutonSing();
        };

        const singDockEl = document.getElementById("sing-dock");
        if (singDockEl) {
            ["touchstart", "touchmove", "wheel"].forEach((ev) =>
                singDockEl.addEventListener(ev, (e) => e.stopPropagation(), { passive: true })
            );

            const capsule = document.getElementById("sing-slider");
            let glisse = null;

            // Glisser : relatif à la valeur de départ. Simple toucher : va au point touché.
            capsule.addEventListener("pointerdown", (e) => {
                if (!singDockEl.classList.contains("deplie") || e.target.closest("button")) return;
                e.preventDefault();
                glisse = { y: e.clientY, v: singNiveaux[singCible], bouge: false };
                capsule.setPointerCapture(e.pointerId);
                capsule.classList.add("glisse");
                planifierRepliSing();
            });
            capsule.addEventListener("pointermove", (e) => {
                if (!glisse) return;
                const dy = glisse.y - e.clientY;
                if (Math.abs(dy) > 3) glisse.bouge = true;
                if (glisse.bouge) reglerSing(glisse.v + dy / (capsule.clientHeight - 56));
            });
            const finGlisse = (e) => {
                if (!glisse) return;
                if (!glisse.bouge && e.type === "pointerup") {
                    const r = capsule.getBoundingClientRect();
                    reglerSing((r.bottom - e.clientY - 56) / (r.height - 56));
                }
                glisse = null;
                capsule.classList.remove("glisse");
                planifierRepliSing();
            };
            capsule.addEventListener("pointerup", finGlisse);
            capsule.addEventListener("pointercancel", finGlisse);

            capsule.addEventListener("wheel", (e) => {
                if (!singDockEl.classList.contains("deplie")) return;
                e.preventDefault();
                reglerSing(singNiveaux[singCible] - Math.sign(e.deltaY) * 0.05);
            }, { passive: false });

            capsule.addEventListener("keydown", (e) => {
                if (e.target !== capsule) return;
                const pas = { ArrowUp: 0.05, ArrowRight: 0.05, ArrowDown: -0.05, ArrowLeft: -0.05, Home: -1, End: 1 }[e.key];
                if (!pas) return;
                e.preventDefault();
                reglerSing(singNiveaux[singCible] + pas);
            });
        }

        function majAnalyse(dt, now) {
            const playing = estEnLecture();
            let target = 0;
            if (playing && ana.ok && ana.node && ana.freq) {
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

            const posSec = getPositionCourante();
            if (tvActif) majProgressTV(posSec);
            if (singActif && singPret && singEnLecture) {
                majBarre();
            }

            if (L) majParoles(tempsAudio() + SYNC, dt);
            if (AP) {
                AP.setCurrentTime(posSec * 1000);
                AP.update(dt * 1000);
            }
            dessinerFond(dt);
            coverEl.style.transform = `scale(${(1 + ana.beat * 0.04 + ana.bass * 0.02).toFixed(3)})`;
            rafId = requestAnimationFrame(boucle);
        }

        function arreterParoles() {
            majBoutonTrad(false);
            if (L) { clearTimeout(L.ut); clearTimeout(L.rt); L.ro && L.ro.disconnect(); }
            L = null;
            if (AP) {
                try { const el = AP.getElement(); AP.dispose(); el && el.remove(); } catch (e) { }
                AP = null; APlines = null; APlinesTrad = null;
            }
        }

        function normaliserTtml(raw) {
            let n = 0;
            let x = String(raw).replace(/<p(\s[^>]*?)?(\/?)>/g, (m, attrs, sl) => {
                attrs = attrs || "";
                return /itunes:key\s*=/.test(attrs) ? m : `<p${attrs} itunes:key="L${++n}"${sl}>`;
            });
            if (!/xmlns:itunes\s*=/.test(x)) x = x.replace(/<tt(\s)/, '<tt xmlns:itunes="http://music.apple.com/lyric-ttml-internal"$1');
            return x;
        }

        function lignesAMLL(fmt, raw) {
            if (!window.AMLL) return null;
            try {
                if (fmt === "ttml") {
                    const r = window.AMLL.parseTTML(normaliserTtml(raw));
                    return r && r.lines && r.lines.length ? r.lines : null;
                }
                if (fmt === "lrc") {
                    const gs = parserLrc(raw);
                    if (!gs.length) return null;
                    return gs.map(g => ({
                        words: [{ word: g.main.sylls.map(s => s.text).join(" "), startTime: Math.round(g.b * 1000), endTime: Math.round(g.e * 1000) }],
                        translatedLyric: "", romanLyric: "",
                        startTime: Math.round(g.b * 1000), endTime: Math.round(g.e * 1000),
                        isBG: false, isDuet: false
                    }));
                }
            } catch (e) { console.warn("AMLL indisponible, moteur de secours :", e); }
            return null;
        }

        function seekAMLL(ms) {
            if (!audioUrlCourante) return;
            const t = Math.max(0, ms / 1000 - 0.05);

            if (singActif && singPret) {
                allerTempsSing(t, true);
                return;
            }

            if (!lecteurActif) { seekEnAttente = t; lancerAudio(audioUrlCourante, true); return; }
            lecteurActif.currentTime = t;
            horloge.ct = -1; horloge.last = 0;
            if (AP) { AP.setCurrentTime(t * 1000, true); AP.resetScroll(); }
            if (lecteurActif.paused) lecteurActif.play().catch(() => { });
        }

        function majBoutonTrad(dispo) {
            const b = document.getElementById("lyrics-trad-btn");
            if (!b) return;
            b.classList.toggle("dispo", !!dispo);
            b.classList.toggle("actif", !!dispo && tradActive);
            b.setAttribute("aria-pressed", String(!!dispo && tradActive));
            b.title = tradActive ? "Masquer la traduction" : "Afficher la traduction";
        }

        window.basculerTraduction = function () {
            if (!AP || !APlinesTrad) return;
            tradActive = !tradActive;
            APlines = tradActive ? APlinesTrad.avec : APlinesTrad.sans;
            const t = getPositionCourante() * 1000;
            AP.setLyricLines(APlines, t);
            AP.setCurrentTime(t, true);
            AP.resetScroll();
            majBoutonTrad(true);
        };

        function demarrerAMLL(box, lignes) {
            box.classList.add("amll");
            AP = new window.AMLL.LyricPlayer();

            const aTrad = lignes.some(l => l && l.translatedLyric && String(l.translatedLyric).trim());
            if (aTrad) {
                APlinesTrad = {
                    avec: lignes,
                    sans: lignes.map(l => Object.assign({}, l, { translatedLyric: "" }))
                };
                APlines = tradActive ? APlinesTrad.avec : APlinesTrad.sans;
            } else {
                APlinesTrad = null;
                APlines = lignes;
            }
            majBoutonTrad(aTrad);

            box.appendChild(AP.getElement());
            AP.setLyricLines(APlines, 0);
            AP.addEventListener("line-click", e => {
                const l = APlines && APlines[e.lineIndex];
                if (l) seekAMLL(l.startTime);
            });
            AP.update(0);
        }

        function construire(groups, box) {
            const track = document.createElement("div");
            track.className = "lyrics-track";
            box.appendChild(track);
            groups.forEach(g => { g.el = elGroupe(g); g.hot = false; g.open = false; g.bgOpen = false; g.bl = -1; track.appendChild(g.el); });
            L = { groups, box, track, target: 0, base: 0, off: 0, user: false, anchor: 100, viewH: 800 };
            mesurer(); relayout(); animerRessort(0.016, true);
            const refit = () => {
                if (!L || L.track !== track) return;
                mesurer(); relayout(); animerRessort(0.016, true);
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
            const artistBase = sortieCourante?.artistName || sortieCourante?.artist_name || "Artiste";

            document.getElementById("lyrics-modal-title").textContent = fullTrackTitle;
            document.getElementById("lyrics-modal-artist").textContent = formatArtistWithFeats(artistBase, featsCourants);
            coverEl.src = pochetteGlobaleUrl;

            arreterParoles();
            const box = document.getElementById("lyrics-container-box");
            box.innerHTML = "";
            box.className = "lyrics-body";

            const fmt = detecterFormatParoles(parolesBrutes);
            const lignes = lignesAMLL(fmt, parolesBrutes);
            const groups = lignes ? [] : (fmt === "ttml" ? parserTtml(parolesBrutes) : (fmt === "lrc" ? parserLrc(parolesBrutes) : [])).sort((a, b) => a.b - b.b);

            if (!lignes && !groups.length) {
                box.classList.add("plain");
                const d = document.createElement("div");
                d.className = "plain-text";
                d.textContent = extraireParolesStatiquesTexte(parolesBrutes, fmt);
                box.appendChild(d);
            }

            overlayEl.classList.add("active");
            document.body.style.overflow = "hidden";
            ajusterFond();

            if (lignes) demarrerAMLL(box, lignes);
            else if (groups.length) construire(avecInterludes(groups), box);

            if (audioUrlCourante && !lecteurActif) {
                lancerAudio(audioUrlCourante, true);
            } else if ((L || AP) && lecteurActif) {
                brancherAnalyseur(lecteurActif);
                if (AP && !estEnLecture()) AP.pause();
            }
            if (ana.ctx && ana.ctx.state === "suspended") ana.ctx.resume();

            ouvert = true;
            if (!rafId) {
                dernierFrame = performance.now();
                rafId = requestAnimationFrame(boucle);
            }
        };

        window.fermerParoles = function () {
            quitterModeTV(true);
            desactiverSing();
            ouvert = false;
            if (fsActif()) quitterPleinEcran();
            arreterParoles();
            overlayEl.classList.remove("active");
            document.body.style.overflow = "";
        };

        window.basculerTraductionTexte = function (btn) {
            const body = document.querySelector(".static-lyrics-body");
            if (!body) return;
            const on = body.classList.toggle("show-trad");
            btn.classList.toggle("actif", on);
            btn.setAttribute("aria-pressed", String(on));
        };

        const fsBtn = document.getElementById("lyrics-fs-btn");
        const fsRoot = document.documentElement;
        const fsActif = () => !!(document.fullscreenElement || document.webkitFullscreenElement);
        const fsDispo = !!(document.fullscreenEnabled || document.webkitFullscreenEnabled);
        if (!fsDispo && fsBtn) fsBtn.style.display = "none";

        function quitterPleinEcran() {
            try {
                const f = document.exitFullscreen || document.webkitExitFullscreen;
                const r = f && f.call(document);
                if (r && r.catch) r.catch(() => { });
            } catch (e) { }
        }

        function majIconePleinEcran() {
            const on = fsActif();
            document.getElementById("fs-icon-enter").style.display = on ? "none" : "";
            document.getElementById("fs-icon-exit").style.display = on ? "" : "none";
            if (fsBtn) {
                fsBtn.title = on ? "Quitter le plein écran" : "Plein écran";
                fsBtn.setAttribute("aria-label", fsBtn.title);
            }
        }

        window.basculerPleinEcran = function () {
            if (fsActif()) { quitterPleinEcran(); return; }
            try {
                const f = fsRoot.requestFullscreen || fsRoot.webkitRequestFullscreen;
                const r = f && f.call(fsRoot);
                if (r && r.catch) r.catch(() => { });
            } catch (e) { }
        };
        document.addEventListener("fullscreenchange", majIconePleinEcran);
        document.addEventListener("webkitfullscreenchange", majIconePleinEcran);

        function textesAideTV() {
            const ua = navigator.userAgent || "";
            const ios = /iPhone|iPad|iPod/.test(ua) || (/Macintosh/.test(ua) && navigator.maxTouchPoints > 1);
            const mac = !ios && /Macintosh/.test(ua);
            if (ios) return "Ouvre le Centre de contrôle, touche « Recopie de l'écran » puis choisis ton Apple TV. Les paroles et le son partent ensemble.";
            if (mac) return "Centre de contrôle → « Recopie de l'écran » → ton Apple TV (ou une TV compatible AirPlay). Choisis « Utiliser comme écran séparé » pour garder ton Mac libre, puis glisse cette fenêtre sur la TV et passe en plein écran. Le son suit automatiquement.";
            return "AirPlay est réservé aux appareils Apple. Depuis cet appareil, utilise la recopie d'écran du système (Chromecast, Miracast…) : le mode TV est prêt à être projeté.";
        }

        function majProgressTV(posSec) {
            const f = document.getElementById("tv-progress-fill");
            if (!f) return;
            const dur = getDureeCourante();
            f.style.width = `${dur > 0 ? clamp((posSec / dur) * 100, 0, 100) : 0}%`;
        }

        function relayoutApresChangementTaille() {
            if (L) { try { mesurer(); relayout(); animerRessort(0.016, true); } catch (e) { } }
            if (AP && APlines) {
                try {
                    const t = getPositionCourante() * 1000;
                    AP.setLyricLines(APlines, t);
                    AP.setCurrentTime(t, true);
                    AP.resetScroll();
                } catch (e) { }
            }
            if (ouvert) ajusterFond();
        }

        function planifierRelayoutTV() {
            tvRelayoutTimers.forEach(clearTimeout);
            tvRelayoutTimers = [80, 500].map(ms => setTimeout(relayoutApresChangementTaille, ms));
        }

        async function demanderWakeLockTV() {
            try {
                if (!tvActif || !navigator.wakeLock || tvWakeLock) return;
                tvWakeLock = await navigator.wakeLock.request("screen");
                tvWakeLock.addEventListener("release", () => { tvWakeLock = null; });
            } catch (e) { tvWakeLock = null; }
        }

        function relacherWakeLockTV() {
            try { if (tvWakeLock) tvWakeLock.release(); } catch (e) { }
            tvWakeLock = null;
        }

        function reveillerTV() {
            overlayEl.classList.remove("tv-idle");
            clearTimeout(tvIdleTimer);
            if (tvActif) tvIdleTimer = setTimeout(() => overlayEl.classList.add("tv-idle"), 3500);
        }

        function montrerAideTV(ms) {
            const a = document.getElementById("tv-aide");
            a.classList.add("visible");
            a.setAttribute("aria-hidden", "false");
            clearTimeout(tvAideTimer);
            if (ms) tvAideTimer = setTimeout(fermerAideTV, ms);
        }

        window.fermerAideTV = function () {
            clearTimeout(tvAideTimer);
            const a = document.getElementById("tv-aide");
            a.classList.remove("visible");
            a.setAttribute("aria-hidden", "true");
        };

        function activerModeTV() {
            if (tvActif) return;
            tvActif = true;
            overlayEl.classList.add("tv-mode");
            const b = document.getElementById("lyrics-tv-btn");
            b.classList.add("actif");
            b.setAttribute("aria-pressed", "true");
            if (fsDispo && !fsActif()) { tvFsAuto = true; basculerPleinEcran(); }
            document.getElementById("tv-aide-texte").textContent = textesAideTV();
            montrerAideTV(15000);
            demanderWakeLockTV();
            reveillerTV();
            planifierRelayoutTV();
        }

        function quitterModeTV(silencieux) {
            if (!tvActif) return;
            tvActif = false;
            clearTimeout(tvIdleTimer);
            overlayEl.classList.remove("tv-mode", "tv-idle");
            const b = document.getElementById("lyrics-tv-btn");
            b.classList.remove("actif");
            b.setAttribute("aria-pressed", "false");
            fermerAideTV();
            relacherWakeLockTV();
            if (tvFsAuto && fsActif()) quitterPleinEcran();
            tvFsAuto = false;
            if (!silencieux) planifierRelayoutTV();
        }

        window.basculerModeTV = function () {
            if (tvActif) quitterModeTV(); else activerModeTV();
        };

        ["mousemove", "pointerdown", "touchstart", "keydown"].forEach((ev) => {
            document.addEventListener(ev, () => { if (tvActif) reveillerTV(); }, { passive: true });
        });
        document.addEventListener("visibilitychange", () => {
            if (document.visibilityState === "visible" && tvActif) demanderWakeLockTV();
        });
        const relayoutSiTV = () => { if (tvActif) planifierRelayoutTV(); };
        document.addEventListener("fullscreenchange", relayoutSiTV);
        document.addEventListener("webkitfullscreenchange", relayoutSiTV);

        const PROTEGER_AU_BLUR = true;
        const TV_SANS_FLOU_AU_BLUR = false;
        const dansParoles = (n) => {
            const el = n && (n.nodeType === 1 ? n : n.parentElement);
            return !!(el && el.closest && el.closest(".static-lyrics-body, #lyrics-overlay"));
        };
        ["copy", "cut", "dragstart", "selectstart", "contextmenu"].forEach((ev) => {
            document.addEventListener(ev, (e) => {
                const sel = window.getSelection && window.getSelection();
                if (dansParoles(e.target) || (sel && (dansParoles(sel.anchorNode) || dansParoles(sel.focusNode)))) {
                    e.preventDefault();
                    if (e.clipboardData) e.clipboardData.setData("text/plain", "");
                }
            }, true);
        });

        let protTimer = null;
        function masquerParoles(ms) {
            document.documentElement.classList.add("protege");
            clearTimeout(protTimer);
            if (ms) protTimer = setTimeout(() => document.documentElement.classList.remove("protege"), ms);
        }
        function demasquerParoles() {
            clearTimeout(protTimer);
            document.documentElement.classList.remove("protege");
        }
        document.addEventListener("keydown", (e) => {
            const k = String(e.key || "").toLowerCase();
            if (k === "printscreen" || k === "snapshot" || (e.shiftKey && e.metaKey) || ((e.ctrlKey || e.metaKey) && k === "p")) {
                masquerParoles(2500);
            }
        }, true);
        document.addEventListener("keyup", (e) => {
            if (String(e.key || "").toLowerCase() === "printscreen") {
                masquerParoles(2500);
                try { navigator.clipboard && navigator.clipboard.writeText(""); } catch (err) { }
            }
        }, true);
        window.addEventListener("blur", () => { if (PROTEGER_AU_BLUR && !(tvActif && TV_SANS_FLOU_AU_BLUR)) masquerParoles(0); });
        window.addEventListener("focus", demasquerParoles);

        initialiserMediaSessionHandlers();
        window.addEventListener("DOMContentLoaded", loadTrackPage);
    </script>
</body>

</html>
