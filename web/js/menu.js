
document.addEventListener("DOMContentLoaded", function () {
    const menuToggle = document.getElementById("menuToggle");
    const mobileMenu = document.getElementById("mobileMenu");

    if (!menuToggle || !mobileMenu) {
        return;
    }

    menuToggle.addEventListener("click", function () {
        const abierto = mobileMenu.classList.toggle("active");

        menuToggle.classList.toggle("active", abierto);
        menuToggle.setAttribute("aria-expanded", String(abierto));
        menuToggle.setAttribute(
            "aria-label",
            abierto ? "Cerrar menú" : "Abrir menú"
        );
    });

    mobileMenu.querySelectorAll("a").forEach(function (enlace) {
        enlace.addEventListener("click", function () {
            mobileMenu.classList.remove("active");
            menuToggle.classList.remove("active");
            menuToggle.setAttribute("aria-expanded", "false");
            menuToggle.setAttribute("aria-label", "Abrir menú");
        });
    });
});
