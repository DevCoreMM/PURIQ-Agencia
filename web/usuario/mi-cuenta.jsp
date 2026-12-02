
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Reserva"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>

<%!
    // Escapar textos antes de mostrarlos en HTML
    private String escaparHtml(String texto) {

        if (texto == null) {
            return "";
        }

        return texto.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    // Proteccion basica de la sesion
    if (session.getAttribute("usuarioId") == null) {

        response.sendRedirect(
            request.getContextPath()
            + "/usuario/login.jsp?sesion=1");

        return;
    }

    // Verificar rol del cliente
    if (!"CLIENTE".equals(
            session.getAttribute("usuarioRol"))) {

        response.sendError(403);
        return;
    }

    String nombres =
            (String) session.getAttribute("usuarioNombres");

    String apellidos =
            (String) session.getAttribute("usuarioApellidos");

    String correo =
            (String) session.getAttribute("usuarioCorreo");

    String telefono =
            (String) session.getAttribute("usuarioTelefono");

    // Redirigir al controlador si se accede directamente al JSP
    if (request.getAttribute("reservas") == null) {

        response.sendRedirect(
            request.getContextPath() + "/MiCuentaServlet");

        return;
    }

    // Recuperar reservas enviadas por MiCuentaServlet
    List<Reserva> reservas =
            (List<Reserva>) request.getAttribute("reservas");

    String errorReservas =
            (String) request.getAttribute("errorReservas");

    // Mensajes de las operaciones
    String mensaje = request.getParameter("mensaje");
    String error = request.getParameter("error");

    // NUEVO: resultado de la edicion
    String editar = request.getParameter("editar");

    response.setHeader("Cache-Control", "no-store");
%>

<!DOCTYPE html>
<html lang="es">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport"
              content="width=device-width, initial-scale=1.0">

        <title>Mi cuenta | PURIQ</title>

        <!-- BOOTSTRAP -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <!-- GOOGLE FONTS -->
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600&display=swap"
              rel="stylesheet">

        <!-- FONT AWESOME -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
              rel="stylesheet">

        <!-- CSS -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/header.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/mi-cuenta.css?v=4">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/responsive.css">

    </head>

    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>

        <main class="account-page">

            <!-- ENCABEZADO -->
            <section class="account-heading">

                <span class="section-label">
                    ESPACIO PERSONAL
                </span>

                <h1>Mi cuenta</h1>

                <p>
                    Administra tus datos y prepárate
                    para tu próximo viaje.
                </p>

            </section>


            <!-- INFORMACION DEL CLIENTE -->
            <section class="account-card">

                <div class="account-avatar">

                    <i class="fas fa-user"></i>

                </div>

                <h2>

                    <%= escaparHtml(
                        nombres != null
                        ? nombres : "Viajero PURIQ") %>

                    <%= escaparHtml(
                        apellidos != null
                        ? apellidos : "") %>

                </h2>

                <p class="account-email">

                    <%= escaparHtml(correo) %>

                </p>

                <div class="account-info">

                    <div>

                        <span>Nombres</span>

                        <strong>

                            <%= escaparHtml(
                                nombres != null
                                ? nombres : "No disponible") %>

                        </strong>

                    </div>

                    <div>

                        <span>Apellidos</span>

                        <strong>

                            <%= escaparHtml(
                                apellidos != null
                                ? apellidos : "No disponibles") %>

                        </strong>

                    </div>

                    <div>

                        <span>Correo electrónico</span>

                        <strong>

                            <%= escaparHtml(
                                correo != null
                                ? correo : "No disponible") %>

                        </strong>

                    </div>

                    <div>

                        <span>Teléfono</span>

                        <strong>

                            <%= escaparHtml(
                                telefono != null
                                && !telefono.isBlank()
                                ? telefono : "No registrado") %>

                        </strong>

                    </div>

                </div>


                <!-- ACCIONES DE LA CUENTA -->
                <div class="account-actions">

                    <a href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                       class="auth-button">

                        Explorar paquetes

                        <i class="fas fa-arrow-right"></i>

                    </a>

                    <!-- CERRAR SESION -->
                    <form action="${pageContext.request.contextPath}/LogoutServlet"
                          method="post">

                        <input type="hidden"
                               name="csrfToken"
                               value="${sessionScope.csrfToken}">

                        <button type="submit"
                                class="account-logout">

                            <i class="fas fa-sign-out-alt"></i>

                            Cerrar sesión

                        </button>

                    </form>

                </div>

            </section>


            <!-- MIS RESERVAS -->
            <section class="account-reservations">

                <div class="reservations-heading">

                    <span class="section-label">
                        TUS VIAJES
                    </span>

                    <h2>Mis reservas</h2>

                    <p>
                        Consulta los detalles de tus próximas
                        experiencias con PURIQ.
                    </p>

                </div>


                <!-- =====================================
                     MENSAJES DE CONFIRMACION Y ERROR
                ====================================== -->

                <% if ("ok".equals(editar)) { %>

                <div class="account-alert alert-success"
                     role="status">

                    <i class="fas fa-check-circle"></i>

                    ¡Reserva actualizada correctamente!
                    Los cambios se han guardado exitosamente.

                </div>

                <% } else if ("estado".equals(editar)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    <i class="fas fa-exclamation-circle"></i>

                    Solo se pueden editar reservas pendientes.

                </div>

                <% } else if ("datos".equals(editar)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    <i class="fas fa-exclamation-circle"></i>

                    No se pudieron recuperar los datos
                    necesarios para editar la reserva.

                </div>

                <% } else if ("error".equals(editar)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    <i class="fas fa-exclamation-circle"></i>

                    No se pudo procesar la edición.
                    Inténtalo nuevamente.

                </div>

                <% } else if ("ok".equals(
                        request.getParameter("reserva"))) { %>

                <div class="account-alert alert-success"
                     role="status">

                    <i class="fas fa-check-circle"></i>

                    La reserva se registró correctamente.

                </div>

                <% } else if ("pago_demo".equals(mensaje)) { %>

                <div class="account-alert alert-success"
                     role="status">

                    <i class="fas fa-check-circle"></i>

                    Pago de demostración registrado correctamente.

                </div>

                <% } else if ("eliminada".equals(mensaje)) { %>

                <div class="account-alert alert-success"
                     role="status">

                    <i class="fas fa-check-circle"></i>

                    La reserva se eliminó correctamente.

                </div>

                <% } else if ("pago".equals(error)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    No se pudo registrar el pago.
                    Comprueba el estado de la reserva.

                </div>

                <% } else if ("eliminar".equals(error)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    No se pudo eliminar. La reserva puede
                    estar pagada o no pertenecer a tu cuenta.

                </div>

                <% } else if ("servidor".equals(error)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    Ocurrió un error en el servidor.
                    Inténtalo nuevamente.

                </div>

                <% } else if ("reserva".equals(error)) { %>

                <div class="account-alert alert-error"
                     role="alert">

                    El identificador de la reserva no es válido.

                </div>

                <% } %>


                <!-- ERROR AL CONSULTAR RESERVAS -->
                <% if (errorReservas != null) { %>

                <div class="alert alert-danger"
                     role="alert">

                    <%= escaparHtml(errorReservas) %>

                </div>


                <!-- CLIENTE SIN RESERVAS -->
                <% } else if (reservas.isEmpty()) { %>

                <div class="empty-reservations">

                    <i class="fas fa-suitcase-rolling"></i>

                    <h3>Aún no tienes reservas</h3>

                    <p>
                        Explora nuestros paquetes y encuentra
                        tu próximo destino.
                    </p>

                    <a href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                       class="auth-button">

                        Explorar paquetes

                        <i class="fas fa-arrow-right"></i>

                    </a>

                </div>

                <% } else { %>


                <!-- LISTADO DE RESERVAS -->
                <% for (Reserva r : reservas) { %>

                <article class="reservation-card">

                    <div class="reservation-top">

                        <div>

                            <span class="reservation-label">

                                PAQUETE TURÍSTICO
                                #<%= r.getIdReserva() %>

                            </span>

                            <h3>

                                <%= escaparHtml(
                                    r.getNombrePaquete()) %>

                            </h3>

                        </div>

                        <span class="reservation-status">

                            <%= escaparHtml(r.getEstado()) %>

                        </span>

                    </div>


                    <!-- DETALLES DE LA RESERVA -->
                    <div class="reservation-details">

                        <div>

                            <span>Fecha del viaje</span>

                            <strong>

                                <%= r.getFechaViaje() != null
                                    ? new SimpleDateFormat(
                                        "dd/MM/yyyy")
                                        .format(r.getFechaViaje())
                                    : "No disponible" %>

                            </strong>

                        </div>

                        <div>

                            <span>Viajeros</span>

                            <strong>

                                <%= r.getAdultos() %> adulto(s),

                                <%= r.getNinos() %> niño(s)

                            </strong>

                        </div>

                        <div>

                            <span>Alojamiento</span>

                            <strong>

                                <%= escaparHtml(r.getHotel()) %>

                            </strong>

                        </div>

                        <div>

                            <span>Alimentación</span>

                            <strong>

                                <%= r.isComidas()
                                    ? "Incluida"
                                    : "No incluida" %>

                            </strong>

                        </div>

                        <div>

                            <span>Actividad adicional</span>

                            <strong>

                                <%= escaparHtml(
                                    r.getTipoTour() != null
                                    ? r.getTipoTour()
                                    : "Ninguna") %>

                            </strong>

                        </div>

                        <div>

                            <span>Precio por viajero</span>

                            <strong>

                                S/ <%= r.getPrecioUnitario() %>

                            </strong>

                        </div>

                    </div>


                    <!-- PRECIO TOTAL -->
                    <div class="reservation-total">

                        <span>Total de la reserva</span>

                        <strong>

                            S/ <%= r.getPrecioTotal() %>

                        </strong>

                    </div>


                    <!-- =====================================
                         ACCIONES DE LA RESERVA
                    ====================================== -->

                    <div class="reservation-actions">

                        <% if ("Pendiente".equalsIgnoreCase(
                                r.getEstado())) { %>


                        <!-- BOTON PAGAR -->
                        <form action="${pageContext.request.contextPath}/PagoDemoServlet"
                              method="post"
                              onsubmit="return confirm('¿Deseas simular el pago de esta reserva?');">

                            <input type="hidden"
                                   name="csrfToken"
                                   value="${sessionScope.csrfToken}">

                            <input type="hidden"
                                   name="idReserva"
                                   value="<%= r.getIdReserva() %>">

                            <button type="submit"
                                    class="btn-pay">

                                <i class="fas fa-credit-card"></i>

                                Pagar (demostración)

                            </button>

                        </form>


                        <!-- NUEVO: BOTON EDITAR RESERVA -->
                        <a href="${pageContext.request.contextPath}/EditarReservaClienteServlet?id=<%= r.getIdReserva() %>"
                           class="btn-edit">

                            <i class="fas fa-edit"></i>

                            Editar reserva

                        </a>


                        <!-- BOTON ELIMINAR -->
                        <form action="${pageContext.request.contextPath}/EliminarReservaServlet"
                              method="post"
                              onsubmit="return confirm('¿Estás seguro de eliminar esta reserva pendiente?');">

                            <input type="hidden"
                                   name="csrfToken"
                                   value="${sessionScope.csrfToken}">

                            <input type="hidden"
                                   name="idReserva"
                                   value="<%= r.getIdReserva() %>">

                            <button type="submit"
                                    class="btn-delete">

                                <i class="fas fa-trash-alt"></i>

                                Eliminar reserva

                            </button>

                        </form>


                        <!-- RESERVA PAGADA -->
                        <% } else if ("Pagada (demo)"
                                .equalsIgnoreCase(r.getEstado())) { %>

                        <span class="reservation-paid">

                            <i class="fas fa-check-circle"></i>

                            Pago de demostración registrado

                        </span>


                        <!-- OTROS ESTADOS -->
                        <% } else { %>

                        <span class="reservation-unavailable">

                            <i class="fas fa-lock"></i>

                            Esta reserva no admite modificaciones.

                        </span>

                        <% } %>

                    </div>

                </article>

                <% } %>

                <% } %>

            </section>

        </main>


        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>

    </body>

</html>
