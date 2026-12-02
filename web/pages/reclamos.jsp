<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Libro de Reclamaciones | PURIQ</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/header.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/reclamos.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/responsive.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/footer.css">

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600&display=swap"
          rel="stylesheet">
</head>
<body>

    <jsp:include page="/componentes/header.jsp"/>

    <main class="reclamos-page">

        <section class="reclamos-hero">
            <div class="reclamos-hero-contenido">
                <span class="reclamos-etiqueta">
                    TU OPINIÓN NOS AYUDA A MEJORAR
                </span>

                <h1>Libro de <span>Reclamaciones</span></h1>

                <p>
                    Queremos escucharte. Cuéntanos lo ocurrido y
                    ayúdanos a mejorar cada experiencia de viaje.
                </p>

                <div class="reclamos-linea"></div>
            </div>
        </section>

        <section class="reclamos-contenedor">

            <div class="reclamos-intro">
                <div>
                    <span class="reclamos-numero">PURIQ · ATENCIÓN AL CLIENTE</span>
                    <h2>Estamos aquí para escucharte</h2>
                    <p>
                        Completa los datos solicitados para registrar
                        tu reclamo o queja.
                    </p>
                </div>

                <div class="reclamos-sello">
                    <span class="sello-icono">✦</span>
                    <span>Tu voz<br>importa</span>
                </div>
            </div>

            <form class="reclamos-form"
                  id="reclamosForm"
                  action="${pageContext.request.contextPath}/ReclamosServlet"
                  method="post">

                <div class="reclamos-seccion-titulo">
                    <span>01</span>
                    <div>
                        <h3>Datos del consumidor</h3>
                        <p>Información de la persona que presenta la solicitud.</p>
                    </div>
                </div>

                <div class="reclamos-grid">
                    <div class="campo-reclamo">
                        <label for="nombres">Nombres *</label>
                        <input type="text" id="nombres" name="nombres"
                               maxlength="100" autocomplete="given-name"
                               placeholder="Ingresa tus nombres" required>
                    </div>

                    <div class="campo-reclamo">
                        <label for="apellidos">Apellidos *</label>
                        <input type="text" id="apellidos" name="apellidos"
                               maxlength="100" autocomplete="family-name"
                               placeholder="Ingresa tus apellidos" required>
                    </div>

                    <div class="campo-reclamo">
                        <label for="tipoDocumento">Tipo de documento *</label>
                        <select id="tipoDocumento" name="tipoDocumento" required>
                            <option value="">Selecciona una opción</option>
                            <option value="DNI">DNI</option>
                            <option value="CE">Carné de extranjería</option>
                            <option value="Pasaporte">Pasaporte</option>
                            <option value="Otro">Otro</option>
                        </select>
                    </div>

                    <div class="campo-reclamo">
                        <label for="numeroDocumento">Número de documento *</label>
                        <input type="text" id="numeroDocumento"
                               name="numeroDocumento" maxlength="20"
                               placeholder="Número de documento" required>
                    </div>

                    <div class="campo-reclamo campo-completo">
                        <label for="domicilio">Domicilio *</label>
                        <input type="text" id="domicilio" name="domicilio"
                               maxlength="200" autocomplete="street-address"
                               placeholder="Dirección de domicilio" required>
                    </div>

                    <div class="campo-reclamo">
                        <label for="correo">Correo electrónico *</label>
                        <input type="email" id="correo" name="correo"
                               maxlength="120" autocomplete="email"
                               placeholder="tucorreo@ejemplo.com" required>
                    </div>

                    <div class="campo-reclamo">
                        <label for="telefono">Teléfono *</label>
                        <input type="tel" id="telefono" name="telefono"
                               maxlength="20" autocomplete="tel"
                               placeholder="Tu número de contacto" required>
                    </div>
                </div>

                <div class="reclamos-separador"></div>

                <div class="reclamos-seccion-titulo">
                    <span>02</span>
                    <div>
                        <h3>Información del reclamo</h3>
                        <p>Indica el servicio relacionado con tu solicitud.</p>
                    </div>
                </div>

                <div class="reclamos-grid">
                    <div class="campo-reclamo">
                        <label for="tipoSolicitud">Tipo de solicitud *</label>
                        <select id="tipoSolicitud" name="tipoSolicitud" required>
                            <option value="">Selecciona una opción</option>
                            <option value="Reclamo">Reclamo</option>
                            <option value="Queja">Queja</option>
                        </select>
                        <small>
                            Reclamo: disconformidad con un producto o servicio.
                            Queja: disconformidad con la atención recibida.
                        </small>
                    </div>

                    <div class="campo-reclamo">
                        <label for="tipoBienServicio">Servicio relacionado *</label>
                        <select id="tipoBienServicio" name="tipoBienServicio" required>
                            <option value="">Selecciona una opción</option>
                            <option value="Paquete turístico">Paquete turístico</option>
                            <option value="Reserva">Reserva</option>
                            <option value="Alojamiento">Alojamiento</option>
                            <option value="Transporte">Transporte</option>
                            <option value="Otro">Otro</option>
                        </select>
                    </div>

                    <div class="campo-reclamo campo-completo">
                        <label for="descripcionBienServicio">
                            Descripción del producto o servicio *
                        </label>
                        <input type="text" id="descripcionBienServicio"
                               name="descripcionBienServicio" maxlength="250"
                               placeholder="Ej.: paquete turístico a Cusco" required>
                    </div>

                    <div class="campo-reclamo">
                        <label for="montoReclamado">Monto reclamado (S/)</label>
                        <input type="number" id="montoReclamado"
                               name="montoReclamado" min="0" step="0.01"
                               placeholder="0.00">
                        <small>Si corresponde, indica el importe relacionado.</small>
                    </div>

                    <div class="campo-reclamo">
                        <label for="fechaIncidente">Fecha del incidente</label>
                        <input type="date" id="fechaIncidente" name="fechaIncidente">
                    </div>

                    <div class="campo-reclamo campo-completo">
                        <label for="detalle">Detalle del reclamo o queja *</label>
                        <textarea id="detalle" name="detalle" rows="5"
                                  maxlength="3000"
                                  placeholder="Describe qué ocurrió, incluyendo los datos relevantes..."
                                  required></textarea>
                        <div class="contador-texto">
                            <span>Describe los hechos de forma clara.</span>
                            <span id="contadorDetalle">0/3000</span>
                        </div>
                    </div>

                    <div class="campo-reclamo campo-completo">
                        <label for="pedido">Pedido del consumidor *</label>
                        <textarea id="pedido" name="pedido" rows="4"
                                  maxlength="2000"
                                  placeholder="¿Qué solución solicitas?"
                                  required></textarea>
                        <div class="contador-texto">
                            <span>Indica qué solución esperas.</span>
                            <span id="contadorPedido">0/2000</span>
                        </div>
                    </div>
                </div>

                <div class="reclamos-nota">
                    <span class="nota-icono">i</span>
                    <p>
                        La presentación de este formulario no limita el
                        ejercicio de otros derechos que te correspondan.
                        Revisa tus datos antes de enviar.
                    </p>
                </div>

                <label class="reclamos-checkbox">
                    <input type="checkbox" name="confirmacion" value="si" required>
                    <span>
                        Confirmo que la información proporcionada es correcta.
                    </span>
                </label>

                <button type="submit" class="btn-enviar-reclamo" id="btnEnviarReclamo">
                    <span>Enviar reclamación</span>
                    <span class="btn-enviar-flecha">↗</span>
                </button>

                <p class="reclamos-privacidad">
                    Tus datos serán tratados de acuerdo con la política
                    de privacidad aplicable.
                </p>

            </form>
        </section>

    </main>

    <jsp:include page="/componentes/footer.jsp"/>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const campos = [
                { id: "detalle", contador: "contadorDetalle", max: 3000 },
                { id: "pedido", contador: "contadorPedido", max: 2000 }
            ];

            campos.forEach(function (campo) {
                const textarea = document.getElementById(campo.id);
                const contador = document.getElementById(campo.contador);

                function actualizarContador() {
                    contador.textContent =
                        textarea.value.length + "/" + campo.max;
                }

                textarea.addEventListener("input", actualizarContador);
                actualizarContador();
            });

            const fecha = document.getElementById("fechaIncidente");
            const hoy = new Date();
            const anio = hoy.getFullYear();
            const mes = String(hoy.getMonth() + 1).padStart(2, "0");
            const dia = String(hoy.getDate()).padStart(2, "0");

            fecha.max = anio + "-" + mes + "-" + dia;
        });
    </script>

</body>
</html>
