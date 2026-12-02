
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Tour Cusco y Machu Picchu Mágico - PURIQ</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle-paquete.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">

        <style>
            .paquete-hero {
                --hero-image: url("https://machupicchuviajesperu.com/wp-content/uploads/2022/05/packages-in-cusco.jpg");
            }
        </style>
    </head>

    <body>

        <jsp:include page="/componentes/header.jsp"/>

        <!-- HERO -->
        <section class="paquete-hero">
            <div class="paquete-hero-content">
                <span class="section-label">PAQUETE TURÍSTICO</span>

                <h1>Tour Cusco y Machu Picchu Mágico</h1>

                <p>
                    Descubre la magia del antiguo imperio inca y
                    personaliza tu experiencia de viaje con PURIQ.
                </p>
            </div>
        </section>

        <!-- DETALLE DEL PAQUETE -->
        <section class="paquete-detail">
            <div class="paquete-detail-container">

                <!-- INFORMACIÓN DEL PAQUETE -->
                <main class="paquete-main">

                    <img
                        class="paquete-main-image"
                        src="https://machupicchuviajesperu.com/wp-content/uploads/2022/05/packages-in-cusco.jpg"
                        alt="Paisaje de Cusco y Machu Picchu">

                    <div class="paquete-meta">
                        <span class="meta-badge">5 días / 4 noches</span>
                        <span class="meta-badge">Desde S/ 1,999.00 por persona</span>
                    </div>

                    <p class="paquete-description">
                        Descubre la magia del antiguo imperio inca en este
                        fascinante recorrido por Cusco y Machu Picchu.
                        Explora la ciudad imperial, conoce el Valle Sagrado
                        y maravíllate con la impresionante ciudadela inca.
                        Personaliza tu experiencia y disfruta de un viaje
                        inolvidable con PURIQ.
                    </p>

                    <h2>Itinerario</h2>

                    <ul class="itinerario">
                        <li>
                            <strong>Día 1:</strong> Llegada a Cusco,
                            recorrido por la ciudad y sitios arqueológicos cercanos.
                        </li>
                        <li>
                            <strong>Día 2:</strong> Excursión por el
                            Valle Sagrado de los Incas.
                        </li>
                        <li>
                            <strong>Día 3:</strong> Viaje en tren a
                            Aguas Calientes y visita a Machu Picchu.
                        </li>
                        <li>
                            <strong>Día 4:</strong> Día libre en Cusco
                            con posibilidad de contratar tours adicionales.
                        </li>
                        <li>
                            <strong>Día 5:</strong> Retorno y fin de los servicios.
                        </li>
                    </ul>

                </main>

                <!-- FORMULARIO DE RESERVA -->
                <form
                    class="paquete-sidebar"
                    action="${pageContext.request.contextPath}/ReservaServlet"
                    method="post">
                    <input type="hidden"
                           name="csrfToken"
                           value="${sessionScope.csrfToken}">
                    <h2>Personaliza tu paquete</h2>

                    <input type="hidden" name="paquete" value="cusco">

                    <div class="paquete-option">
                        <label for="fechaIda">Fecha de viaje</label>
                        <input
                            type="date"
                            id="fechaIda"
                            name="fechaViaje"
                            required>
                    </div>

                    <div class="paquete-option">
                        <label for="adultos">Adultos</label>
                        <input
                            type="number"
                            id="adultos"
                            name="adultos"
                            min="1"
                            max="20"
                            value="1"
                            required>
                    </div>

                    <div class="paquete-option">
                        <label for="ninos">Niños</label>
                        <input
                            type="number"
                            id="ninos"
                            name="ninos"
                            min="0"
                            max="19"
                            value="0">
                    </div>

                    <div class="paquete-option">
                        <label for="hotel">Alojamiento</label>
                        <select id="hotel" name="hotel">
                            <option value="Estandar">
                                Hotel 3 estrellas - Incluido
                            </option>
                            <option value="Premium">
                                Hotel 4 estrellas - + S/ 100 por persona
                            </option>
                            <option value="Lujo">
                                Hotel 5 estrellas - + S/ 200 por persona
                            </option>
                        </select>
                    </div>

                    <div class="paquete-option">
                        <label class="paquete-checkbox">
                            <input
                                type="checkbox"
                                id="comidas"
                                name="comidas"
                                value="true">

                            Incluir pensión completa (+ S/ 50 por persona)
                        </label>
                    </div>

                    <div class="paquete-option">
                        <label for="tourAdicional">Tour adicional</label>
                        <select id="tourAdicional" name="tourAdicional">
                            <option value="0">Ninguno</option>
                            <option value="80">Tour gastronómico - S/ 80</option>
                            <option value="120">Montaña de 7 Colores - S/ 120</option>
                        </select>
                    </div>

                    <div class="paquete-price">
                        <span class="paquete-price-label">
                            Precio por persona
                        </span>

                        <span class="paquete-price-total" id="precioUnitario">
                            S/ 1,999.00
                        </span>

                        <hr>

                        <span class="paquete-price-label">
                            Total de viajeros:
                            <strong id="cantidadViajeros">1</strong>
                        </span>

                        <span class="paquete-price-label">
                            Total de la reserva
                        </span>

                        <span class="paquete-price-total" id="precioTotal">
                            S/ 1,999.00
                        </span>
                    </div>

                    <button type="submit" class="btn-reservar">
                        <i class="fas fa-calendar-check"></i>
                        Reservar paquete
                    </button>

                </form>

            </div>
        </section>

        <!-- LLAMADO A LA ACCIÓN -->
        <section class="paquete-cta">
            <h2>Tu aventura comienza aquí.</h2>

            <p>
                Descubre Cusco y Machu Picchu y vive una
                experiencia inolvidable con PURIQ.
            </p>

            <a
                href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                class="btn-volver">

                Ver todos los paquetes
                <i class="fas fa-arrow-right"></i>
            </a>
        </section>

        <jsp:include page="/componentes/footer.jsp"/>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

        <!-- CÁLCULO REFERENCIAL DE PRECIOS -->
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const precioBase = 1999;

                const fecha = document.getElementById("fechaIda");
                const adultos = document.getElementById("adultos");
                const ninos = document.getElementById("ninos");
                const hotel = document.getElementById("hotel");
                const comidas = document.getElementById("comidas");
                const tour = document.getElementById("tourAdicional");

                const precioUnitario = document.getElementById("precioUnitario");
                const precioTotal = document.getElementById("precioTotal");
                const cantidadViajeros = document.getElementById("cantidadViajeros");

                const formatoSoles = new Intl.NumberFormat("es-PE", {
                    style: "currency",
                    currency: "PEN",
                    minimumFractionDigits: 2
                });

                // Evitar seleccionar una fecha anterior al día actual.
                const hoy = new Date();
                const fechaLocal = new Date(
                        hoy.getTime() - hoy.getTimezoneOffset() * 60000
                        ).toISOString().split("T")[0];

                fecha.min = fechaLocal;

                function actualizarPrecio() {
                    const cantidadAdultos = Math.max(
                            1, parseInt(adultos.value, 10) || 1
                            );

                    const cantidadNinos = Math.max(
                            0, parseInt(ninos.value, 10) || 0
                            );

                    const viajeros = cantidadAdultos + cantidadNinos;

                    const suplementoHotel = {
                        Estandar: 0,
                        Premium: 100,
                        Lujo: 200
                    };

                    const adicionalHotel = suplementoHotel[hotel.value] || 0;
                    const adicionalComidas = comidas.checked ? 50 : 0;
                    const adicionalTour = Number(tour.value) || 0;

                    const precioPorPersona =
                            precioBase +
                            adicionalHotel +
                            adicionalComidas +
                            adicionalTour;

                    const total = precioPorPersona * viajeros;

                    precioUnitario.textContent =
                            formatoSoles.format(precioPorPersona);

                    precioTotal.textContent =
                            formatoSoles.format(total);

                    cantidadViajeros.textContent = viajeros;
                }

                [adultos, ninos, hotel, comidas, tour].forEach(function (campo) {
                    campo.addEventListener("change", actualizarPrecio);
                    campo.addEventListener("input", actualizarPrecio);
                });

                document.querySelector(".paquete-sidebar").addEventListener(
                        "submit", function (evento) {
                            const cantidadAdultos = parseInt(adultos.value, 10);
                            const cantidadNinos = parseInt(ninos.value, 10);
                            const viajeros = cantidadAdultos + cantidadNinos;

                            if (!fecha.value || fecha.value < fechaLocal) {
                                evento.preventDefault();
                                alert("Selecciona una fecha de viaje válida.");
                                fecha.focus();
                                return;
                            }

                            if (
                                    !Number.isInteger(cantidadAdultos) ||
                                    !Number.isInteger(cantidadNinos) ||
                                    cantidadAdultos < 1 ||
                                    cantidadNinos < 0 ||
                                    viajeros > 20
                                    ) {
                                evento.preventDefault();
                                alert("La reserva debe tener entre 1 y 20 viajeros.");
                            }
                        }
                );

                actualizarPrecio();
            });
        </script>

    </body>
</html>
