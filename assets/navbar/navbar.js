document.addEventListener("DOMContentLoaded", async () => {
    const root = document.getElementById("navbar-root");
    if (!root) return;

    try {
        const response = await fetch("/assets/navbar/navbar.html");
        if (!response.ok) return;
        root.innerHTML = await response.text();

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