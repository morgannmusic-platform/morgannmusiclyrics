(() => {
    const root = document.documentElement;

    function setFromRgb(color) {
        if (!Array.isArray(color) || color.length < 3) return;
        const values = color.slice(0, 3).map(value => {
            const number = Number(value);
            return Number.isFinite(number) ? Math.max(0, Math.min(255, Math.round(number))) : 0;
        });
        const average = values.reduce((sum, value) => sum + value, 0) / 3;
        const [r, g, b] = values.map(value => Math.round(value * 0.82 + average * 0.18));
        const [lr, lg, lb] = [r, g, b].map(value => {
            const channel = value / 255;
            return channel <= 0.04045 ? channel / 12.92 : ((channel + 0.055) / 1.055) ** 2.4;
        });
        const luminance = 0.2126 * lr + 0.7152 * lg + 0.0722 * lb;
        const useDarkText = (luminance + 0.05) / 0.05 >= 1.05 / (luminance + 0.05);
        const text = useDarkText ? "#12121a" : "#ffffff";
        const textRgb = useDarkText ? "18, 18, 26" : "255, 255, 255";
        const variables = {
            "--nav-bg": `rgba(${r}, ${g}, ${b}, 0.88)`,
            "--nav-text": text,
            "--nav-muted": `rgba(${textRgb}, 0.72)`,
            "--nav-border": `rgba(${textRgb}, 0.16)`,
            "--nav-field": `rgba(${textRgb}, 0.08)`,
            "--nav-hover": `rgba(${textRgb}, 0.12)`,
            "--nav-logo-filter": useDarkText ? "none" : "invert(1)"
        };
        Object.entries(variables).forEach(([name, value]) => root.style.setProperty(name, value));
    }

    function setFromImage(url, allowProxy = true) {
        if (!url) return;
        const image = new Image();
        const useProxy = () => {
            if (!allowProxy || !/^https?:\/\//.test(url) || url.includes("/api/proxy-download")) return;
            setFromImage(`https://api.worker.mm-cp.uk/api/proxy-download?url=${encodeURIComponent(url)}`, false);
        };
        image.crossOrigin = "anonymous";
        image.onload = () => {
            try {
                const canvas = document.createElement("canvas");
                canvas.width = canvas.height = 24;
                const context = canvas.getContext("2d", { willReadFrequently: true });
                context.drawImage(image, 0, 0, 24, 24);
                const pixels = context.getImageData(0, 0, 24, 24).data;
                let r = 0, g = 0, b = 0, count = 0;
                for (let i = 0; i < pixels.length; i += 4) {
                    if (pixels[i + 3] < 128) continue;
                    r += pixels[i];
                    g += pixels[i + 1];
                    b += pixels[i + 2];
                    count++;
                }
                if (count) setFromRgb([r / count, g / count, b / count]);
            } catch (error) {
                useProxy();
            }
        };
        image.onerror = () => {
            if (allowProxy) useProxy();
            else console.warn("Image de pochette inaccessible :", url);
        };
        image.src = url;
    }

    window.MMNavbarColors = { setFromRgb, setFromImage };
})();

document.addEventListener("DOMContentLoaded", async () => {
    const root = document.getElementById("navbar-root");
    if (!root) return;

    try {
        const response = await fetch("/assets/navbar/navbar.html");
        if (!response.ok) return;
        root.innerHTML = await response.text();
        import("/assets/navbar/liquid-glass.js")
            .then(({ initLiquidGlassForChromium }) => initLiquidGlassForChromium())
            .catch((err) => console.error("Erreur de chargement de liquid-glass:", err));

        const isHome = window.location.pathname === "/" || window.location.pathname === "/index.html";
        const explorerLink = root.querySelector('.mm-nav-link[href="/"]');
        if (explorerLink && !isHome) {
            explorerLink.classList.remove("active");
        }

        document.dispatchEvent(new CustomEvent("mm:navbar-ready"));
    } catch (err) {
        console.error(err);
    }
});