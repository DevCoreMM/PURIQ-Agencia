
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Reserva"%>
<%@page import="java.time.LocalDate"%>

<%
    Reserva reserva =
            (Reserva) request.getAttribute("reserva");

    String codigoPaquete =
            (String) request.getAttribute("codigoPaquete");

    Integer codigoTour =
            (Integer) request.getAttribute("codigoTour");

    String context = request.getContextPath();

    if (reserva == null || codigoPaquete == null
            || codigoTour == null) {

        response.sendRedirect(
                context + "/MiCuentaServlet");
        return;
    }

    String error = request.getParameter("error");

    String mensajeError = "";

    if (error != null) {

        switch (error) {

            case "paquete":
                mensajeError =
                    "Selecciona un paquete valido.";
                break;

            case "fecha":
                mensajeError =
                    "Selecciona una fecha de viaje valida.";
                break;

            case "viajeros":
                mensajeError =
                    "Se permite un maximo de 20 viajeros.";
                break;

            case "hotel":
                mensajeError =
                    "Selecciona un alojamiento valido.";
                break;

            case "tour":
                mensajeError =
                    "Selecciona una actividad valida.";
                break;

            case "datos":
                mensajeError =
                    "Revisa los datos ingresados.";
                break;

            default:
                mensajeError =
                    "No se pudo actualizar la reserva. Intentalo nuevamente.";
        }
    }
%>

<!DOCTYPE html>
<html lang="es">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Editar reserva | PURIQ</title>

        <!-- Bootstrap -->
        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">

        <!-- Google Fonts -->
        <link rel="preconnect"
              href="https://fonts.googleapis.com">

        <link rel="preconnect"
              href="https://fonts.gstatic.com"
              crossorigin>

        <link rel="stylesheet"
              href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap">

        <!-- Font Awesome -->
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

        <!-- CSS -->
        <link rel="stylesheet"
              href="<%= context %>/css/header.css">

        <link rel="stylesheet"
              href="<%= context %>/css/index.css">

        <link rel="stylesheet"
              href="<%= context %>/css/responsive.css">

        <link rel="stylesheet"
              href="<%= context %>/css/footer.css">

        <link rel="stylesheet"
              href="<%= context %>/css/editar-reserva.css">

    </head>

    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>

        <!-- HERO -->
        <section class="editar-hero">

            <div class="editar-hero-content">

                <span class="section-label">
                    PERSONALIZA TU VIAJE
                </span>

                <h1>Editar mi reserva</h1>

                <p>
                    Modifica los detalles de tu proxima
                    aventura con Agencia PURIQ.
                </p>

            </div>

        </section>

        <!-- CONTENIDO -->
        <main class="editar-section">

            <div class="editar-container">

                <div class="editar-card">

                    <div class="editar-card-header">

                        <div>

                            <span class="section-label">
                                GESTION DE RESERVA
                            </span>

                            <h2>
                                Reserva #<%= reserva.getIdReserva() %>
                            </h2>

                        </div>

                        <span class="editar-estado">
                            Pendiente
                        </span>

                    </div>

                    <!-- MENSAJE DE ERROR -->
                    <% if (!mensajeError.isEmpty()) { %>

                    <div class="alert alert-danger"
                         role="alert">

                        <%= mensajeError %>

                    </div>

                    <% } %>

                    <!-- FORMULARIO -->
                    <form id="formEditarReserva"
                          action="<%= context %>/ActualizarReservaClienteServlet"
                          method="POST">

                        <input type="hidden"
                               name="id"
                               value="<%= reserva.getIdReserva() %>">

                        <input type="hidden"
                               name="csrfToken"
                               value="${sessionScope.csrfToken}">

                        <!-- PAQUETE -->
                        <div class="editar-campo">

                            <label for="paquete">
                                Paquete turistico
                            </label>

                            <select name="paquete"
                                    id="paquete"
                                    class="form-select"
                                    required>

                                <option value="paracas"
                                    <%= "paracas".equals(codigoPaquete)
                                            ? "selected" : "" %>>
                                    Paracas y Huacachina
                                </option>

                                <option value="cusco"
                                    <%= "cusco".equals(codigoPaquete)
                                            ? "selected" : "" %>>
                                    Cusco
                                </option>

                                <option value="amazonico"
                                    <%= "amazonico".equals(codigoPaquete)
                                            ? "selected" : "" %>>
                                    Amazonia - Iquitos
                                </option>

                                <option value="cordillera"
                                    <%= "cordillera".equals(codigoPaquete)
                                            ? "selected" : "" %>>
                                    Cordillera Blanca
                                </option>

                                <option value="arequipa"
                                    <%= "arequipa".equals(codigoPaquete)
                                            ? "selected" : "" %>>
                                    Arequipa y Colca
                                </option>

                                <option value="trujillo"
                                    <%= "trujillo".equals(codigoPaquete)
                                            ? "selected" : "" %>>
                                    Trujillo Cultural
                                </option>

                            </select>

                        </div>

                        <!-- FECHA DE VIAJE -->
                        <div class="editar-campo">

                            <label for="fechaViaje">
                                Fecha de viaje
                            </label>

                            <input type="date"
                                   id="fechaViaje"
                                   name="fechaViaje"
                                   class="form-control"
                                   min="<%= LocalDate.now() %>"
                                   value="<%= reserva.getFechaViaje() %>"
                                   required>

                        </div>

                        <!-- VIAJEROS -->
                        <div class="row g-3">

                            <div class="col-md-6 editar-campo">

                                <label for="adultos">
                                    Adultos
                                </label>

                                <input type="number"
                                       name="adultos"
                                       id="adultos"
                                       class="form-control"
                                       min="1"
                                       max="20"
                                       value="<%= reserva.getAdultos() %>"
                                       required>

                            </div>

                            <div class="col-md-6 editar-campo">

                                <label for="ninos">
                                    Niños
                                </label>

                                <input type="number"
                                       name="ninos"
                                       id="ninos"
                                       class="form-control"
                                       min="0"
                                       max="19"
                                       value="<%= reserva.getNinos() %>"
                                       required>

                            </div>

                        </div>

                        <!-- ALOJAMIENTO -->
                        <div class="editar-campo">

                            <label for="hotel">
                                Tipo de alojamiento
                            </label>

                            <select name="hotel"
                                    id="hotel"
                                    class="form-select"
                                    required>

                                <option value="Estandar"
                                    <%= "Estandar".equals(reserva.getHotel())
                                            ? "selected" : "" %>>
                                    Estandar - Incluido
                                </option>

                                <option value="Premium"
                                    <%= "Premium".equals(reserva.getHotel())
                                            ? "selected" : "" %>>
                                    Premium (+ S/ 100)
                                </option>

                                <option value="Lujo"
                                    <%= "Lujo".equals(reserva.getHotel())
                                            ? "selected" : "" %>>
                                    Lujo (+ S/ 200)
                                </option>

                            </select>

                        </div>

                        <!-- COMIDAS -->
                        <div class="editar-campo">

                            <div class="form-check">

                                <input type="checkbox"
                                       class="form-check-input"
                                       name="comidas"
                                       id="comidas"
                                       value="true"
                                       <%= reserva.isComidas()
                                               ? "checked" : "" %>>

                                <label class="form-check-label"
                                       for="comidas">

                                    Incluir alimentacion
                                    (+ S/ 50 por viajero)

                                </label>

                            </div>

                        </div>

                        <!-- TOUR ADICIONAL -->
                        <div class="editar-campo">

                            <label for="tourAdicional">
                                Actividad adicional
                            </label>

                            <select name="tourAdicional"
                                    id="tourAdicional"
                                    class="form-select"
                                    required>

                                <option value="0"
                                    <%= codigoTour == 0
                                            ? "selected" : "" %>>
                                    Ninguna
                                </option>

                                <option value="80"
                                    <%= codigoTour == 80
                                            ? "selected" : "" %>>
                                    Paseo adicional (+ S/ 80)
                                </option>

                                <option value="120"
                                    <%= codigoTour == 120
                                            ? "selected" : "" %>>
                                    Actividad de aventura (+ S/ 120)
                                </option>

                            </select>

                        </div>

                        <!-- RESUMEN -->
                        <div class="editar-resumen">

                            <span class="section-label">
                                RESUMEN DE TU RESERVA
                            </span>

                            <div class="editar-resumen-fila">

                                <span>Precio total actual</span>

                                <strong>
                                    S/ <%= reserva.getPrecioTotal() %>
                                </strong>

                            </div>

                            <div class="editar-resumen-fila">

                                <span>Precio por viajero</span>

                                <strong id="precioUnitario">
                                    S/ 0.00
                                </strong>

                            </div>

                            <div class="editar-resumen-fila">

                                <span>Cantidad de viajeros</span>

                                <strong id="cantidadViajeros">
                                    0
                                </strong>

                            </div>

                            <hr>

                            <span>Nuevo precio total estimado</span>

                            <h3 id="precioTotal">
                                S/ 0.00
                            </h3>

                            <small>
                                El precio definitivo sera calculado
                                y validado por nuestro servidor.
                            </small>

                        </div>

                        <!-- BOTONES -->
                        <div class="editar-acciones">

                            <a href="<%= context %>/MiCuentaServlet"
                               class="editar-btn-cancelar">

                                <i class="fas fa-arrow-left"></i>

                                Cancelar

                            </a>

                            <button type="submit"
                                    id="btnGuardar"
                                    class="editar-btn-guardar">

                                <i class="fas fa-save"></i>

                                Guardar cambios

                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </main>

        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

        <!-- App JS -->
        <script src="<%= context %>/js/app.js"></script>

        <!-- Calculo del precio estimado -->
        <script>

            const preciosPaquetes = {
                paracas: 899,
                cusco: 1999,
                amazonico: 1999,
                cordillera: 1999,
                arequipa: 1999,
                trujillo: 1999
            };

            const preciosHoteles = {
                Estandar: 0,
                Premium: 100,
                Lujo: 200
            };

            const formulario =
                    document.getElementById("formEditarReserva");

            const adultosInput =
                    document.getElementById("adultos");

            const ninosInput =
                    document.getElementById("ninos");

            const formato = new Intl.NumberFormat("es-PE", {
                style: "currency",
                currency: "PEN"
            });

            function calcularPrecio() {

                const paquete =
                        document.getElementById("paquete").value;

                const hotel =
                        document.getElementById("hotel").value;

                const comidas =
                        document.getElementById("comidas").checked;

                const tour = Number(
                        document.getElementById("tourAdicional").value);

                const adultos = Number(adultosInput.value);

                const ninos = Number(ninosInput.value);

                const viajeros = adultos + ninos;

                const viajerosValidos =
                        Number.isInteger(adultos)
                        && Number.isInteger(ninos)
                        && adultos >= 1
                        && ninos >= 0
                        && viajeros <= 20;

                ninosInput.setCustomValidity(
                    viajerosValidos
                    ? ""
                    : "Debe viajar al menos un adulto y un maximo de 20 personas."
                );

                const precioUnitario =
                        preciosPaquetes[paquete]
                        + preciosHoteles[hotel]
                        + (comidas ? 50 : 0)
                        + tour;

                const precioTotal =
                        precioUnitario * viajeros;

                document.getElementById(
                        "precioUnitario").textContent =
                        formato.format(precioUnitario);

                document.getElementById(
                        "cantidadViajeros").textContent =
                        viajerosValidos ? viajeros : "No valido";

                document.getElementById(
                        "precioTotal").textContent =
                        viajerosValidos
                        ? formato.format(precioTotal)
                        : "Datos invalidos";

                document.getElementById(
                        "btnGuardar").disabled =
                        !viajerosValidos;
            }

            formulario.addEventListener(
                    "input", calcularPrecio);

            formulario.addEventListener(
                    "change", calcularPrecio);

            calcularPrecio();

        </script>

    </body>

</html>
