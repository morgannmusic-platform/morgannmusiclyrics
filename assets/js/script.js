const WORKER_BASE_URL = "https://api.worker.mm-cp.uk";

let ALL_LYRICS_RELEASES = [];
let ALL_ARTISTS_MAP = new Map();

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
    if (val.startsWith("http://") || val.startsWith("https://")) return val;
    if (val.startsWith("/")) return `${WORKER_BASE_URL}${val}`;
    return `${WORKER_BASE_URL}/api/files/${encodeURIComponent(val)}`;
}

function extractTrackLyricsInfo(track) {
    if (!track || typeof track !== "object") return null;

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

    if (!text && !fileUrl) return null;

    const isSynced =
        Boolean(fileUrl) ||
        /\[\d{2}:\d{2}(?:\.\d{2,3})?\]/.test(text) ||
        /<tt\b/i.test(text);

    const plainSnippet = text
        .replace(/<[^>]+>/g, " ")
        .replace(/\[\d{2}:\d{2}(?:\.\d{2,3})?\]/g, " ")
        .replace(/\s+/g, " ")
        .trim();

    return {
        text,
        fileUrl,
        isSynced,
        snippet: plainSnippet
    };
}

function buildCatalogFromReleases(releases, artistsList) {
    const artistByName = new Map();
    (artistsList || []).forEach((a) => {
        if (a && a.name) {
            artistByName.set(a.name.trim().toLowerCase(), a);
        }
    });

    const releasesMap = new Map();
    const artistsWithLyrics = new Map();

    (releases || []).forEach((release) => {
        if (release.showOnMmcpCatalog === false) return;

        const tracks = Array.isArray(release.tracks) ? release.tracks : [];
        const cover =
            resolveMediaUrl(release.coverUrl || release.pochetteHauteDefinition) ||
            "https://mm-cp.uk/assets/img/icons/sombre.png";

        const artistName = (release.artistName || "Artiste inconnu").trim();
        const artistSlug = slugify(artistName);
        const releaseTitle = (release.title || "Sortie").trim();
        const releaseSlug = slugify(releaseTitle);
        const releaseKey = release.id != null
            ? String(release.id)
            : `${artistSlug}/${releaseSlug}`;

        const matchingTracks = [];

        tracks.forEach((track, index) => {
            const lyricsInfo = extractTrackLyricsInfo(track);
            if (!lyricsInfo) return;

            const trackTitle = (track.title || releaseTitle || `Piste ${index + 1}`).trim();
            const trackSlug = slugify(trackTitle);

            matchingTracks.push({
                title: trackTitle,
                slug: trackSlug,
                synced: lyricsInfo.isSynced,
                snippet: lyricsInfo.snippet
            });
        });

        // N'affiche la sortie que si au moins une piste a des paroles
        if (matchingTracks.length === 0) return;

        if (!releasesMap.has(releaseKey)) {
            releasesMap.set(releaseKey, {
                releaseId: release.id,
                artist: artistName,
                artistSlug,
                release: releaseTitle,
                releaseSlug,
                cover,
                tracksCount: matchingTracks.length,
                synced: matchingTracks.some((t) => t.synced),
                tracks: matchingTracks,
                searchBlob: [
                    releaseTitle,
                    artistName,
                    ...matchingTracks.flatMap((t) => [t.title, t.snippet])
                ]
                    .join(" ")
                    .toLowerCase()
            });
        } else {
            const existing = releasesMap.get(releaseKey);
            existing.tracks.push(...matchingTracks);
            existing.tracksCount = existing.tracks.length;
            existing.synced = existing.synced || matchingTracks.some((t) => t.synced);
            existing.searchBlob +=
                " " +
                matchingTracks.flatMap((t) => [t.title, t.snippet]).join(" ").toLowerCase();
        }

        if (!artistsWithLyrics.has(artistSlug)) {
            const artistRecord = artistByName.get(artistName.toLowerCase());
            const avatar =
                resolveMediaUrl(
                    artistRecord?.photo ||
                    artistRecord?.logoUrl ||
                    artistRecord?.bannerUrl
                ) || cover;

            artistsWithLyrics.set(artistSlug, {
                name: artistName,
                slug: artistSlug,
                avatar
            });
        }
    });

    return {
        releases: Array.from(releasesMap.values()),
        artists: Array.from(artistsWithLyrics.values())
    };
}

function getReleaseUrl(item) {
    const params = new URLSearchParams();
    if (item.releaseId != null && String(item.releaseId).trim() !== "") {
        params.set("id", String(item.releaseId));
    }
    params.set("artist", item.artistSlug);
    params.set("release", item.releaseSlug);
    return `/_sortie.tpl?${params.toString()}`;
}

function renderReleases(items) {
    const grid = document.getElementById("tracks-grid");
    const empty = document.getElementById("empty-state");
    if (!grid || !empty) return;

    grid.innerHTML = "";

    if (items.length === 0) {
        empty.hidden = false;
        return;
    }

    empty.hidden = true;

    items.forEach((item) => {
        const url = getReleaseUrl(item);
        const labelTitres = item.tracksCount > 1 ? `${item.tracksCount} titres` : "1 titre";
        const card = document.createElement("a");
        card.href = url;
        card.className = "track-card";
        card.innerHTML = `
      <img src="${item.cover}" alt="${item.release}" class="track-cover" loading="lazy">
      <div class="track-title">${item.release}</div>
      <div class="track-artist">${item.artist}</div>
      <div class="track-meta">
        <span class="tag-sync">${item.synced ? "Paroles synchronisées" : "Paroles"} · ${labelTitres}</span>
      </div>
    `;
        grid.appendChild(card);
    });
}

function renderArtists(artists) {
    const grid = document.getElementById("artists-grid");
    if (!grid) return;

    grid.innerHTML = "";

    artists.forEach((artist) => {
        const card = document.createElement("a");
        card.href = `/${artist.slug}/`;
        card.className = "artist-card";
        card.innerHTML = `
      <img src="${artist.avatar}" alt="${artist.name}" class="artist-avatar" loading="lazy">
      <div class="artist-name">${artist.name}</div>
    `;
        grid.appendChild(card);
    });
}

async function initCatalog() {
    const grid = document.getElementById("tracks-grid");
    const empty = document.getElementById("empty-state");

    try {
        const [releasesRes, artistsRes] = await Promise.all([
            fetch(`${WORKER_BASE_URL}/api/releases`),
            fetch(`${WORKER_BASE_URL}/api/artists`)
        ]);

        if (!releasesRes.ok) {
            throw new Error(`Erreur HTTP ${releasesRes.status}`);
        }

        const releasesData = await releasesRes.json();
        const artistsData = artistsRes.ok ? await artistsRes.json() : { artists: [] };

        const { releases, artists } = buildCatalogFromReleases(
            releasesData.releases || [],
            artistsData.artists || []
        );

        ALL_LYRICS_RELEASES = releases;
        ALL_ARTISTS_MAP = new Map(artists.map((a) => [a.slug, a]));

        renderReleases(ALL_LYRICS_RELEASES);
        renderArtists(artists);

        if (ALL_LYRICS_RELEASES.length === 0 && empty) {
            empty.textContent = "Aucune sortie avec paroles enregistrées pour le moment.";
            empty.hidden = false;
        }
    } catch (err) {
        console.error("Erreur chargement catalogue :", err);
        if (grid) grid.innerHTML = "";
        if (empty) {
            empty.textContent = "Impossible de charger le catalogue pour le moment.";
            empty.hidden = false;
        }
    }
}

document.addEventListener("DOMContentLoaded", () => {
    initCatalog();

    const searchInput = document.getElementById("search-input");
    if (searchInput) {
        searchInput.addEventListener("input", (e) => {
            const q = e.target.value.trim().toLowerCase();
            if (!q) {
                renderReleases(ALL_LYRICS_RELEASES);
                return;
            }

            const filtered = ALL_LYRICS_RELEASES.filter((item) =>
                item.searchBlob.includes(q)
            );

            renderReleases(filtered);
        });
    }
});