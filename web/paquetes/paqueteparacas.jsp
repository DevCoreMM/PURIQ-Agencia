
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Aventura en Paracas y Huacachina - PURIQ</title>

        <!-- Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- Fuentes -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">

        <!-- Iconos -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

        <!-- CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/detalle-paquete.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">

        <style>
            .paquete-hero {
                --hero-image: url("https://machupicchuviajesperu.com/wp-content/uploads/2025/02/oasis-de-Huacachina-ica-paracas-nazca.webp");
            }
        </style>
    </head>

    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>


        <!-- HERO -->
        <section class="paquete-hero">
            <div class="paquete-hero-content">

                <span class="section-label">PAQUETE TURÍSTICO</span>

                <h1>
                    Aventura en Paracas
                    y Huacachina
                </h1>

                <p>
                    Descubre la belleza de la costa peruana, conoce
                    su fauna marina y vive la adrenalina de las dunas
                    del desierto con PURIQ.
                </p>

            </div>
        </section>


        <!-- INFORMACIÓN DEL PAQUETE -->
        <section class="paquete-detail">

            <div class="paquete-detail-container">

                <main class="paquete-main">

                    <img
                        class="paquete-main-image"
                        src="https://machupicchuviajesperu.com/wp-content/uploads/2025/02/oasis-de-Huacachina-ica-paracas-nazca.webp"
                        alt="Paisaje de Paracas y la costa peruana">

                    <div class="paquete-meta">

                        <span class="meta-badge">
                            <i class="far fa-clock"></i>
                            3 días / 2 noches
                        </span>

                        <span class="meta-badge">
                            Desde S/ 899.00
                        </span>

                    </div>

                    <p class="paquete-description">
                        Descubre la belleza de la costa peruana con una
                        experiencia que combina naturaleza, aventura y
                        paisajes inolvidables. Visita las Islas Ballestas,
                        conoce el entorno natural de la Reserva Nacional
                        de Paracas y disfruta de las dunas de Huacachina.
                    </p>


                    <!-- SERVICIOS -->
                    <h2>¿Qué incluye el paquete?</h2>

                    <ul class="itinerario">

                        <li>
                            Tour a las Islas Ballestas para descubrir
                            la fauna marina de la zona.
                        </li>

                        <li>
                            Visita a Paracas y sus paisajes costeros.
                        </li>

                        <li>
                            Experiencia de aventura en las dunas
                            de Huacachina.
                        </li>

                        <li>
                            Actividad de sandboarding incluida.
                        </li>

                        <li>
                            Transporte desde Lima según el servicio
                            contratado.
                        </li>

                    </ul>


                    <!-- ITINERARIO -->
                    <h2 style="margin-top: 50px;">Itinerario sugerido</h2>

                    <ul class="itinerario">

                        <li>
                            <strong>Día 1 — Llegada a Paracas:</strong>
                            salida desde Lima, llegada a Paracas y tiempo
                            para conocer el entorno costero.
                        </li>

                        <li>
                            <strong>Día 2 — Islas Ballestas:</strong>
                            excursión para observar la fauna marina y
                            disfrutar de los paisajes de la reserva.
                        </li>

                        <li>
                            <strong>Día 3 — Huacachina:</strong>
                            visita al oasis, recorrido por las dunas y
                            actividad de sandboarding antes del retorno.
                        </li>

                    </ul>

                    <p class="paquete-description" style="margin-top: 25px;">
                        El orden de las actividades puede variar según
                        la disponibilidad y las condiciones del servicio.
                        Consulta los detalles al confirmar tu reserva.
                    </p>

                </main>




                <!-- PANEL DE RESERVA -->
                <form class="paquete-sidebar"
                      action="${pageContext.request.contextPath}/ReservaServlet"
                      method="post">

                    <!-- Proteccion CSRF -->
                    <input type="hidden"
                           name="csrfToken"
                           value="${sessionScope.csrfToken}">

                    <input type="hidden" name="paquete" value="paracas">

                    <h2>Personaliza tu paquete</h2>


                    <!-- FECHA DE VIAJE -->
                    <div class="paquete-option">
                        <label for="fechaViaje">Fecha de viaje</label>
                        <input
                            type="date"
                            id="fechaViaje"
                            name="fechaViaje"
                            required>
                    </div>

                    <!-- ADULTOS -->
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

                    <!-- NIÑOS -->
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

                    <!-- ALOJAMIENTO -->
                    <div class="paquete-option">
                        <label for="hotel">Alojamiento</label>
                        <select id="hotel" name="hotel">
                            <option value="Estandar">Estándar — incluido</option>
                            <option value="Premium">Hotel superior — + S/ 100 por persona</option>
                            <option value="Lujo">Hotel premium — + S/ 200 por persona</option>
                        </select>
                    </div>

                    <!-- ALIMENTACIÓN -->
                    <div class="paquete-option">
                        <label class="paquete-checkbox">
                            <input
                                type="checkbox"
                                id="comidas"
                                name="comidas"
                                value="true">
                            Incluir alimentación adicional (+ S/ 50 por persona)
                        </label>
                    </div>

                    <!-- ACTIVIDAD ADICIONAL -->
                    <div class="paquete-option">
                        <label for="tourAdicional">Actividad adicional</label>
                        <select id="tourAdicional" name="tourAdicional">
                            <option value="0">Ninguna</option>
                            <option value="80">Paseo adicional — S/ 80 por persona</option>
                            <option value="120">Actividad de aventura — S/ 120 por persona</option>
                        </select>
                    </div>

                    <div class="resumen-precio">
                        <h3>Resumen de tu reserva</h3>

                        <p>Precio base por viajero:
                            <span id="precioBase">S/ 899.00</span>
                        </p>

                        <p>Suplemento de hotel:
                            <span id="precioHotel">S/ 0.00</span>
                        </p>

                        <p>Suplemento de comidas:
                            <span id="precioComidas">S/ 0.00</span>
                        </p>

                        <p>Tour adicional:
                            <span id="precioTour">S/ 0.00</span>
                        </p>

                        <hr>
                    </div>


                    <!-- PRECIO -->

                    <div class="paquete-price">
                        <span class="paquete-price-label">
                            Precio por viajero
                        </span>

                        <span class="paquete-price-total" id="precioUnitario">
                            S/ 899.00
                        </span>

                        <span class="paquete-price-label">
                            Total para <strong id="cantidadViajeros">1</strong> viajero(s)
                        </span>

                        <span class="paquete-price-total" id="precioTotal">
                            S/ 899.00
                        </span>
                    </div>


                    <!-- BOTÓN DE RESERVA -->
                    <button type="submit" class="btn-reservar" id="btnReservar">
                        <i class="fas fa-calendar-check"></i>
                        Reservar paquete
                    </button>

                </form>






            </div>

        </section>


        <!-- CTA -->
        <section class="paquete-cta">

            <h2>El Perú tiene mucho por descubrir.</h2>

            <p>
                Vive una experiencia diferente entre el mar,
                el desierto y los paisajes de Ica.
            </p>

            <a
                href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                class="btn-volver">

                <i class="fas fa-arrow-left"></i>
                Ver todos los paquetes

            </a>

        </section>


        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>

        <script>



            document.addEventListener("DOMContentLoaded", function () {
                console.log("PURIQ: JavaScript iniciado");

                const formulario = document.querySelector(".paquete-sidebar");

                if (!formulario) {
                    console.error("No se encontró el formulario .paquete-sidebar");
                    return;
                }

                const hotel = document.getElementById("hotel");
                const comidas = document.getElementById("comidas");
                const tour = document.getElementById("tourAdicional");
                const adultos = document.getElementById("adultos");
                const ninos = document.getElementById("ninos");

                const precioBase = 899;

                function actualizarPrecio() {
                    const suplementoHotel = {
                        Estandar: 0,
                        Premium: 100,
                        Lujo: 200
                    };

                    const precioHotel = suplementoHotel[hotel.value] ?? 0;
                    const precioComidas = comidas.checked ? 50 : 0;
                    const precioTour = Number(tour.value) || 0;

                    const precioUnitario =
                            precioBase + precioHotel + precioComidas + precioTour;

                    const cantidad =
                            Math.max(1, Number(adultos.value) || 1) +
                            Math.max(0, Number(ninos.value) || 0);

                    const precioTotal = precioUnitario * cantidad;

                    document.getElementById("precioBase").textContent =
                            "S/ " + precioBase.toFixed(2);

                    document.getElementById("precioHotel").textContent =
                            "S/ " + precioHotel.toFixed(2);

                    document.getElementById("precioComidas").textContent =
                            "S/ " + precioComidas.toFixed(2);

                    document.getElementById("precioTour").textContent =
                            "S/ " + precioTour.toFixed(2);

                    document.getElementById("precioUnitario").textContent =
                            "S/ " + precioUnitario.toFixed(2);

                    document.getElementById("cantidadViajeros").textContent =
                            cantidad;

                    document.getElementById("precioTotal").textContent =
                            "S/ " + precioTotal.toFixed(2);

                    console.log("Precio actualizado:", precioTotal);
                }

                hotel.addEventListener("change", actualizarPrecio);
                comidas.addEventListener("change", actualizarPrecio);
                tour.addEventListener("change", actualizarPrecio);
                adultos.addEventListener("input", actualizarPrecio);
                ninos.addEventListener("input", actualizarPrecio);

                actualizarPrecio();
            });


        </script>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

    </body>
</html>
