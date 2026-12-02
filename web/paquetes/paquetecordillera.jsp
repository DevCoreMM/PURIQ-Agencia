
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Trekking en la Cordillera Blanca - PURIQ</title>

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
                --hero-image: url("https://www.peruvianandes.com/es/wp-content/uploads/2026/09/Escalada-segura.webp");
            }
        </style>
    </head>

    <body>

        <jsp:include page="/componentes/header.jsp"/>

        <!-- HERO -->
        <section class="paquete-hero">
            <div class="paquete-hero-content">
                <span class="section-label">PAQUETE TURÍSTICO</span>

                <h1>Trekking en la Cordillera Blanca</h1>

                <p>
                    Explora las montañas de los Andes peruanos,
                    contempla paisajes impresionantes y disfruta
                    de una aventura rodeada de naturaleza.
                </p>
            </div>
        </section>

        <!-- DETALLE DEL PAQUETE -->
        <section class="paquete-detail">
            <div class="paquete-detail-container">

                <!-- INFORMACIÓN -->
                <main class="paquete-main">

                    <img
                        class="paquete-main-image"
                        src="https://www.peruvianandes.com/es/wp-content/uploads/2026/09/Escalada-segura.webp"
                        alt="Montañas de la Cordillera Blanca">

                    <div class="paquete-meta">
                        <span class="meta-badge">
                            <i class="far fa-clock"></i>
                            4 días / 3 noches
                        </span>

                        <span class="meta-badge">
                            Desde S/ 1,299.00 por persona
                        </span>
                    </div>

                    <p class="paquete-description">
                        Vive una experiencia de aventura en la
                        Cordillera Blanca, en Áncash. Descubre
                        lagunas de aguas turquesas, montañas
                        imponentes y senderos andinos mientras
                        conoces algunos de los paisajes naturales
                        más espectaculares del Perú.
                    </p>

                    <h2>¿Qué incluye el paquete?</h2>

                    <ul class="itinerario">
                        <li>Orientación para las actividades de trekking.</li>
                        <li>
                            Excursiones a atractivos naturales según
                            el programa seleccionado.
                        </li>
                        <li>
                            Tiempo para disfrutar de los paisajes
                            de la región de Áncash.
                        </li>
                        <li>
                            Alojamiento durante las noches del paquete,
                            de acuerdo con la opción elegida.
                        </li>
                        <li>
                            Recomendaciones de seguridad y preparación
                            para las caminatas.
                        </li>
                    </ul>

                    <h2 style="margin-top: 50px;">Itinerario sugerido</h2>

                    <ul class="itinerario">
                        <li>
                            <strong>Día 1 — Llegada a Huaraz:</strong>
                            recepción, instalación en el alojamiento
                            y tiempo para aclimatarse a la altura.
                        </li>
                        <li>
                            <strong>Día 2 — Exploración andina:</strong>
                            excursión a un atractivo natural de la
                            Cordillera Blanca, según las condiciones
                            y el programa contratado.
                        </li>
                        <li>
                            <strong>Día 3 — Trekking:</strong>
                            caminata guiada por senderos de montaña
                            y tiempo para contemplar el paisaje.
                        </li>
                        <li>
                            <strong>Día 4 — Retorno:</strong>
                            desayuno, actividades según el horario
                            disponible y fin del viaje.
                        </li>
                    </ul>

                    <p class="paquete-description" style="margin-top: 25px;">
                        Las rutas de trekking dependen del clima,
                        la aclimatación y la condición física de
                        los viajeros. Confirma la dificultad,
                        el equipo requerido y los servicios incluidos
                        antes de reservar.
                    </p>

                </main>

                <!-- FORMULARIO DE RESERVA -->
                <form
                    class="paquete-sidebar"
                    action="${pageContext.request.contextPath}/ReservaServlet"
                    method="post">

                    <!-- Proteccion CSRF -->
                    <input type="hidden"
                           name="csrfToken"
                           value="${sessionScope.csrfToken}">

                    <h2>Personaliza tu paquete</h2>

                    <input type="hidden" name="paquete" value="cordillera">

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
                        <select id="hotel" name="hotel" required>
                            <option value="Estandar">Estándar - Incluido</option>
                            <option value="Premium">Hotel superior - + S/ 100 por persona</option>
                            <option value="Lujo">Hotel premium - + S/ 200 por persona</option>
                        </select>
                    </div>



                    <div class="paquete-option">
                        <label class="paquete-checkbox">
                            <input type="checkbox" id="comidas" name="comidas" value="true">
                            Alimentación adicional (+ S/ 50 por persona)
                        </label>
                    </div>


                    <
                    <div class="paquete-option">
                        <label for="tourAdicional">Actividad adicional</label>
                        <select id="tourAdicional" name="tourAdicional" required>
                            <option value="0">Ninguna</option>
                            <option value="80">Paseo adicional - S/ 80 por persona</option>
                            <option value="120">Actividad de aventura - S/ 120 por persona</option>
                        </select>
                    </div>


                    <div class="paquete-price">
                        <span class="paquete-price-label">
                            Precio por persona
                        </span>

                        <span class="paquete-price-total" id="precioUnitario">
                            S/ 1,299.00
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
                            S/ 1,299.00
                        </span>

                        <span class="paquete-price-label">
                            Precio referencial sujeto a confirmación.
                        </span>
                    </div>

                    <button type="submit" class="btn-reservar">
                        <i class="fas fa-calendar-check"></i>
                        Reservar paquete
                    </button>

                </form>

            </div>
        </section>

        <!-- CTA -->
        <section class="paquete-cta">
            <h2>Tu próxima aventura te espera.</h2>

            <p>
                Descubre los Andes peruanos y contempla
                la naturaleza desde una perspectiva diferente.
            </p>

            <a
                href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                class="btn-volver">

                <i class="fas fa-arrow-left"></i>
                Ver todos los paquetes
            </a>
        </section>

        <jsp:include page="/componentes/footer.jsp"/>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

        <!-- CÁLCULO REFERENCIAL DE PRECIOS -->
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const precioBase = 1999;

                const formulario = document.querySelector(".paquete-sidebar");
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

                    const suplementosHotel = {
                        Estandar: 0,
                        Premium: 100,
                        Lujo: 200
                    };

                    const adicionalHotel = suplementosHotel[hotel.value] || 0;
                    const adicionalComidas = comidas.checked ? 50 : 0;
                    const adicionalTour = Number(tour.value) || 0;

                    const precioPorPersona =
                            precioBase +
                            adicionalHotel +
                            adicionalComidas +
                            adicionalTour;

                    precioUnitario.textContent =
                            formatoSoles.format(precioPorPersona);

                    precioTotal.textContent =
                            formatoSoles.format(precioPorPersona * viajeros);

                    cantidadViajeros.textContent = viajeros;
                }

                [adultos, ninos, hotel, comidas, tour].forEach(function (campo) {
                    campo.addEventListener("change", actualizarPrecio);
                    campo.addEventListener("input", actualizarPrecio);
                });

                formulario.addEventListener("submit", function (evento) {
                    const cantidadAdultos = Number(adultos.value);
                    const cantidadNinos = Number(ninos.value);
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
                });

                actualizarPrecio();
            });
        </script>

    </body>
</html>
