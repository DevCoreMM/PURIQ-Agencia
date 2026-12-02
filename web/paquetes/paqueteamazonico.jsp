
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Aventura Amazónica en Iquitos - PURIQ</title>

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
                --hero-image: url("https://www.camepe.com/wp-content/uploads/2020/02/iquitos1.jpg");
            }
        </style>
    </head>

    <body>

        <jsp:include page="/componentes/header.jsp"/>

        <!-- HERO -->
        <section class="paquete-hero">
            <div class="paquete-hero-content">
                <span class="section-label">PAQUETE TURÍSTICO</span>

                <h1>Aventura Amazónica en Iquitos</h1>

                <p>
                    Adéntrate en la selva peruana, descubre su
                    biodiversidad y vive una experiencia rodeado
                    de naturaleza y cultura amazónica.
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
                        src="https://www.camepe.com/wp-content/uploads/2020/02/iquitos1.jpg"
                        alt="Paisaje de Iquitos y la Amazonía peruana">

                    <div class="paquete-meta">
                        <span class="meta-badge">
                            <i class="far fa-clock"></i>
                            4 días / 3 noches
                        </span>

                        <span class="meta-badge">
                            Desde S/ 1,599.00 por persona
                        </span>
                    </div>

                    <p class="paquete-description">
                        Descubre la increíble biodiversidad de la
                        Amazonía peruana. Explora los paisajes de
                        Iquitos, conoce las tradiciones de las
                        comunidades locales y disfruta de una
                        experiencia natural en uno de los ecosistemas
                        más importantes del mundo.
                    </p>

                    <h2>¿Qué incluye el paquete?</h2>

                    <ul class="itinerario">
                        <li>
                            Orientación turística durante las
                            actividades programadas.
                        </li>
                        <li>
                            Recorridos por los atractivos turísticos
                            de Iquitos.
                        </li>
                        <li>
                            Experiencia de naturaleza en la Amazonía,
                            según el programa contratado.
                        </li>
                        <li>
                            Tiempo para conocer la gastronomía
                            y cultura de la región.
                        </li>
                        <li>
                            Alojamiento durante las noches del paquete,
                            sujeto a la opción seleccionada.
                        </li>
                    </ul>

                    <h2 style="margin-top: 50px;">Itinerario sugerido</h2>

                    <ul class="itinerario">
                        <li>
                            <strong>Día 1 — Llegada a Iquitos:</strong>
                            recepción, instalación en el alojamiento
                            y recorrido inicial por la ciudad.
                        </li>
                        <li>
                            <strong>Día 2 — Exploración amazónica:</strong>
                            excursión de naturaleza para conocer
                            los paisajes y la biodiversidad de la región.
                        </li>
                        <li>
                            <strong>Día 3 — Naturaleza y cultura:</strong>
                            actividades programadas para descubrir
                            las tradiciones y el entorno amazónico.
                        </li>
                        <li>
                            <strong>Día 4 — Retorno:</strong>
                            tiempo libre según el horario de salida
                            y finalización del viaje.
                        </li>
                    </ul>

                    <p class="paquete-description" style="margin-top: 25px;">
                        Las excursiones, comidas, traslados y entradas
                        deben confirmarse según el programa definitivo
                        del viaje y las condiciones de reserva.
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

                    <input type="hidden" name="paquete" value="amazonico">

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
                                Lodge estándar - Incluido
                            </option>
                            <option value="Premium">
                                Lodge superior - + S/ 150 por persona
                            </option>
                            <option value="Lujo">
                                Lodge premium - + S/ 300 por persona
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

                            Incluir alimentación adicional
                            (+ S/ 60 por persona)
                        </label>
                    </div>


                    <div class="paquete-option">
                        <label for="tourAdicional">Experiencia adicional</label>

                        <select id="tourAdicional" name="tourAdicional">
                            <option value="0">Ninguna</option>
                            <option value="80">Excursión adicional - S/ 80</option>
                            <option value="120">Experiencia guiada de naturaleza - S/ 120</option>
                        </select>
                    </div>


                    <div class="paquete-price">
                        <span class="paquete-price-label">
                            Precio por persona
                        </span>

                        <span class="paquete-price-total" id="precioUnitario">
                            S/ 1,599.00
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
                            S/ 1,599.00
                        </span>

                        <span class="paquete-price-label">
                            Precios referenciales sujetos a confirmación.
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
            <h2>Conecta con la naturaleza.</h2>

            <p>
                Vive la magia de la Amazonía peruana y descubre
                una nueva forma de viajar.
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

        <!-- CÁLCULO REFERENCIAL -->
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
                        Premium: 150,
                        Lujo: 300
                    };

                    const adicionalHotel = suplementosHotel[hotel.value] || 0;
                    const adicionalComidas = comidas.checked ? 60 : 0;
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
                                return;
                            }

                            if (!hotel.value || !tour.value) {
                                evento.preventDefault();
                                alert("Selecciona las opciones de tu paquete.");
                            }
                        }
                );

                actualizarPrecio();
            });
        </script>

    </body>
</html>
