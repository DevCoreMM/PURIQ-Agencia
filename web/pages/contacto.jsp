
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Contacto - PURIQ</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">

        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/contacto.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
    </head>

    <body>

        <jsp:include page="/componentes/header.jsp"/>

        <!-- HERO -->
        <section class="contacto-hero">
            <div class="contacto-hero-content">
                <span class="section-label">CONTACTO</span>

                <h1>
                    Estamos aquí
                    <span>para ayudarte.</span>
                </h1>

                <p>
                    ¿Tienes alguna consulta sobre nuestros destinos,
                    paquetes o servicios? Escríbenos y estaremos
                    encantados de ayudarte.
                </p>
            </div>
        </section>

        <!-- INFORMACIÓN Y FORMULARIO -->
        <section class="contacto-section">
            <div class="contacto-container">

                <!-- INFORMACIÓN -->
                <div class="contacto-info">
                    <span class="section-label">HABLEMOS</span>

                    <h2>
                        Cuéntanos
                        <span>qué necesitas.</span>
                    </h2>

                    <p class="contacto-intro">
                        Nuestro equipo está disponible para resolver
                        tus dudas y ayudarte a encontrar la experiencia
                        de viaje ideal.
                    </p>

                    <div class="contacto-items">

                        <div class="contacto-item">
                            <div class="contacto-icon">
                                <i class="fas fa-map-marker-alt"></i>
                            </div>
                            <div>
                                <h3>Ubicación</h3>
                                <p>Ica, Perú</p>
                            </div>
                        </div>

                        <div class="contacto-item">
                            <div class="contacto-icon">
                                <i class="fas fa-phone-alt"></i>
                            </div>
                            <div>
                                <h3>Teléfono</h3>
                                <p>+51 900 000 000</p>
                            </div>
                        </div>

                        <div class="contacto-item">
                            <div class="contacto-icon">
                                <i class="fas fa-envelope"></i>
                            </div>
                            <div>
                                <h3>Correo electrónico</h3>
                                <p>contacto@puriq.pe</p>
                            </div>
                        </div>

                        <div class="contacto-item">
                            <div class="contacto-icon">
                                <i class="fas fa-clock"></i>
                            </div>
                            <div>
                                <h3>Horario de atención</h3>
                                <p>Lun - Sáb: 9:00 AM - 6:00 PM</p>
                            </div>
                        </div>

                    </div>
                </div>

                <!-- FORMULARIO -->
                <div class="contacto-form-container">

                    <form class="contacto-form"
                          id="contactForm"
                          action="${pageContext.request.contextPath}/ContactoServlet"
                          method="post">

                        <h2>Envíanos un mensaje</h2>

                        <p class="contacto-intro">
                            Completa los siguientes campos para realizar tu consulta.
                        </p>

                        <div class="form-row">

                            <div class="form-group">
                                <label for="nombre">Nombre</label>
                                <input
                                    type="text"
                                    id="nombre"
                                    name="nombre"
                                    placeholder="Tu nombre"
                                    minlength="2"
                                    maxlength="60"
                                    autocomplete="given-name"
                                    required>
                            </div>

                            <div class="form-group">
                                <label for="apellido">Apellido</label>
                                <input
                                    type="text"
                                    id="apellido"
                                    name="apellido"
                                    placeholder="Tu apellido"
                                    minlength="2"
                                    maxlength="60"
                                    autocomplete="family-name"
                                    required>
                            </div>

                        </div>

                        <div class="form-group">
                            <label for="correo">Correo electrónico</label>
                            <input
                                type="email"
                                id="correo"
                                name="correo"
                                placeholder="tucorreo@email.com"
                                maxlength="120"
                                autocomplete="email"
                                required>
                        </div>

                        <div class="form-group">
                            <label for="asunto">Asunto</label>
                            <select id="asunto" name="asunto" required>
                                <option value="" selected disabled>
                                    Selecciona una opción
                                </option>
                                <option value="paquetes">
                                    Información sobre paquetes
                                </option>
                                <option value="destinos">
                                    Información sobre destinos
                                </option>
                                <option value="reservas">
                                    Reservas
                                </option>
                                <option value="otros">
                                    Otra consulta
                                </option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="mensaje">Mensaje</label>
                            <textarea
                                id="mensaje"
                                name="mensaje"
                                rows="6"
                                minlength="10"
                                maxlength="1500"
                                placeholder="Cuéntanos cómo podemos ayudarte..."
                                required></textarea>
                            <small id="contadorMensaje">0 / 1500 caracteres</small>
                        </div>

                        <div
                            id="contactoAviso"
                            role="status"
                            aria-live="polite"
                            hidden>
                        </div>

                        <button type="submit" class="btn-puriq">
                            Enviar mensaje
                            <i class="fas fa-arrow-right"></i>
                        </button>

                    </form>
                </div>

            </div>
        </section>

        <!-- UBICACIÓN -->
        <section class="contacto-location">
            <div class="contacto-location-content">
                <span class="section-label">VISÍTANOS</span>

                <h2>
                    Encuéntranos
                    <span>en Perú.</span>
                </h2>

                <p>
                    Estamos listos para ayudarte a comenzar
                    tu próxima aventura.
                </p>
            </div>

            <div class="contacto-map">
                <iframe
                    src="https://www.google.com/maps?q=Ica,Peru&output=embed"
                    title="Ubicación de PURIQ en Ica, Perú"
                    loading="lazy"
                    referrerpolicy="no-referrer-when-downgrade"
                    allowfullscreen>
                </iframe>
            </div>
        </section>

        <jsp:include page="/componentes/footer.jsp"/>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

        <!-- VALIDACIÓN DEL FORMULARIO -->

        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const mensaje = document.getElementById("mensaje");
                const contador = document.getElementById("contadorMensaje");
                const aviso = document.getElementById("contactoAviso");

                mensaje.addEventListener("input", function () {
                    contador.textContent =
                            mensaje.value.length + " / 1500 caracteres";
                });

                const resultado = new URLSearchParams(window.location.search)
                        .get("contacto");

                const mensajes = {
                    ok: "Tu mensaje se registró correctamente. Gracias por contactar con PURIQ.",
                    datos: "Revisa los datos ingresados. Algunos campos son incorrectos.",
                    error: "No se pudo registrar tu mensaje. Inténtalo nuevamente."
                };

                if (resultado && mensajes[resultado]) {
                    aviso.hidden = false;
                    aviso.textContent = mensajes[resultado];
                    aviso.className = "contacto-aviso";

                    if (resultado === "ok") {
                        aviso.classList.add("contacto-aviso-exito");
                    } else {
                        aviso.classList.add("contacto-aviso-error");
                    }
                }
            });
        </script>


    </body>
</html>
