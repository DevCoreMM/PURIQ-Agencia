<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="api.ReservaApiClient"%>
<%@page import="modelo.Reserva"%>
<%@page import="java.io.IOException"%>
<%@page import="java.net.http.HttpResponse"%>
<%@page import="java.time.LocalDate"%>

<%!
    public String escapar(String texto) {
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
    String contexto = request.getContextPath();

    Object usuarioId = session.getAttribute("usuarioId");
    String rol = (String) session.getAttribute("usuarioRol");

    if (usuarioId == null || rol == null
            || !"ADMIN".equalsIgnoreCase(rol)) {
        response.sendRedirect(contexto + "/usuario/login.jsp");
        return;
    }

    response.setHeader("Cache-Control", "no-store");
    String token = (String) session.getAttribute("apiToken");
    String csrf = (String) session.getAttribute("csrfToken");
    if (token == null || token.isBlank() || csrf == null || csrf.isBlank()) {
        session.invalidate();
        response.sendRedirect(contexto + "/usuario/login.jsp?sesion=1");
        return;
    }

    String error = null;
    Reserva reserva = null;
    try {
        int idReserva = Integer.parseInt(request.getParameter("idReserva"));
        if (idReserva <= 0) {
            throw new NumberFormatException();
        }
        HttpResponse<String> consulta = ReservaApiClient.buscarReserva(token, idReserva);
        application.log("API REST - GET /api/reservas/" + idReserva
                + " - HTTP " + consulta.statusCode());
        switch (consulta.statusCode()) {
            case 200:
                reserva = ReservaApiClient.convertirReserva(consulta.body());
                if (!"Pendiente".equalsIgnoreCase(reserva.getEstado())) {
                    error = "Solo se pueden editar reservas pendientes.";
                } else if (reserva.getFechaViaje() == null
                        || !java.util.Set.of("Estandar", "Estándar", "Premium", "Lujo")
                                .contains(reserva.getHotel() == null ? "" : reserva.getHotel())
                        || (reserva.isTourAdicional()
                            && !java.util.Set.of("Paseo adicional", "Actividad de aventura")
                                .contains(reserva.getTipoTour() == null ? "" : reserva.getTipoTour()))) {
                    error = "La reserva contiene datos que requieren revisión antes de editar.";
                }
                break;
            case 401:
                session.invalidate();
                response.sendRedirect(contexto + "/usuario/login.jsp?sesion=1");
                return;
            case 403:
                response.sendError(403);
                return;
            case 404:
                error = "No se encontró la reserva solicitada.";
                break;
            default:
                error = "No se pudieron cargar los datos desde la API.";
        }
    } catch (NumberFormatException e) {
        error = "El identificador de la reserva no es válido.";
    } catch (InterruptedException e) {
        Thread.currentThread().interrupt();
        error = "La consulta a la API fue interrumpida.";
    } catch (IOException e) {
        application.log("Error al consultar la reserva mediante REST", e);
        error = "No se pudieron cargar los datos de la reserva.";
    }

%>


<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar reserva | PURIQ</title>

        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600&display=swap" rel="stylesheet">

        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                font-family: 'DM Sans', sans-serif;
                background: #F7F5F0;
                color: #202C28;
            }

            .topbar {
                background: #202C28;
                color: white;
                padding: 22px 5%;
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 15px;
                flex-wrap: wrap;
            }

            .brand {
                font-family: 'Playfair Display', serif;
                font-size: 28px;
                color: #C87955;
                text-decoration: none;
            }

            .back {
                color: white;
                text-decoration: none;
                font-size: 14px;
            }

            .container {
                max-width: 850px;
                margin: 40px auto;
                padding: 0 20px;
            }

            h1 {
                font-family: 'Playfair Display', serif;
                font-size: 34px;
                margin-bottom: 8px;
            }

            .subtitle {
                color: #737A75;
                margin-bottom: 25px;
                font-size: 14px;
            }

            .card {
                background: white;
                border: 1px solid #E5E1D8;
                border-radius: 15px;
                padding: 28px;
            }

            .grid {
                display: grid;
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 20px;
            }

            .campo {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }

            .campo label {
                font-size: 13px;
                font-weight: 600;
            }

            .campo input,
            .campo select {
                width: 100%;
                padding: 12px;
                border: 1px solid #DDD9D0;
                border-radius: 8px;
                background: white;
                color: #202C28;
                font-family: inherit;
                font-size: 14px;
            }

            .acciones {
                display: flex;
                gap: 12px;
                flex-wrap: wrap;
                margin-top: 25px;
            }

            .btn {
                padding: 12px 18px;
                border-radius: 8px;
                font-family: inherit;
                font-size: 14px;
                font-weight: 600;
                text-decoration: none;
                cursor: pointer;
                border: none;
            }

            .guardar {
                background: #202C28;
                color: white;
            }

            .cancelar {
                background: #EEECE6;
                color: #202C28;
            }

            .error {
                padding: 16px;
                background: #F6E4E1;
                color: #A13D32;
                border-radius: 10px;
                margin-bottom: 20px;
            }

            .nota {
                margin-top: 20px;
                font-size: 12px;
                color: #737A75;
                line-height: 1.6;
            }

            @media (max-width: 600px) {
                .grid {
                    grid-template-columns: 1fr;
                }

                .card {
                    padding: 20px;
                }

                h1 {
                    font-size: 28px;
                }
            }

            /* Desplegables del formulario */
            .form-group select {
                width: 100%;
                padding: 13px 16px;
                border: 1px solid #d8d8d2;
                border-radius: 10px;
                background-color: #F7F5F0;
                color: #202C28;
                font-family: 'DM Sans', sans-serif;
                font-size: 14px;
                outline: none;
                cursor: pointer;
                transition: border-color 0.25s ease, box-shadow 0.25s ease;
                appearance: auto;
                box-sizing: border-box;
            }

            .form-group select:focus {
                border-color: #C87955;
                box-shadow: 0 0 0 3px rgba(200, 121, 85, 0.15);
            }

            .form-group select option {
                background-color: #F7F5F0;
                color: #202C28;
                padding: 10px;
            }

            .form-group select:hover {
                border-color: #C87955;
            }

        </style>
    </head>

    <body>

        <header class="topbar">
            <a class="brand"
               href="<%= request.getContextPath()%>/admin/panel.jsp">PURIQ</a>

            <a class="back"
               href="<%= request.getContextPath()%>/admin/reservas.jsp">
                ← Volver a reservas
            </a>
        </header>

        <main class="container">

            <h1>Editar reserva</h1>
            <p class="subtitle">
                Modifica los datos permitidos y guarda los cambios.
            </p>

            <% if (error != null) {%>

            <div class="error"><%= escapar(error)%></div>

            <% } else if (reserva != null) {%>

            <div class="card">

                <form id="formEditarAdmin" method="post"
                      action="<%= request.getContextPath()%>/EditarReservaServlet">

                    <input type="hidden"
                           name="idReserva"
                           value="<%= reserva.getIdReserva()%>">

                    <input type="hidden" name="csrfToken" value="<%= escapar(csrf)%>">
                    <input type="hidden" name="estado" value="Pendiente">

                    <div class="grid">
                        <div class="campo">
                            <label>Paquete turístico</label>
                            <input readonly value="<%= escapar(reserva.getNombrePaquete())%>">
                        </div>
                        <div class="campo">
                            <label>Precio total actual (S/)</label>
                            <input readonly value="<%= reserva.getPrecioTotal()%>">
                        </div>

                        <div class="campo">
                            <label for="fechaViaje">Fecha de viaje</label>
                            <input type="date"
                                   id="fechaViaje"
                                   name="fechaViaje"
                                   min="<%= LocalDate.now()%>"
                                   value="<%= reserva.getFechaViaje()%>"
                                   required>
                        </div>

                        <div class="campo">
                            <label for="adultos">Cantidad de adultos</label>
                            <input type="number"
                                   id="adultos"
                                   name="adultos"
                                   min="1"
                                   max="20"
                                   value="<%= reserva.getAdultos()%>"
                                   required>
                        </div>

                        <div class="campo">
                            <label for="ninos">Cantidad de niños</label>
                            <input type="number"
                                   id="ninos"
                                   name="ninos"
                                   min="0"
                                   max="19"
                                   value="<%= reserva.getNinos()%>"
                                   required>
                        </div>

                        <div class="campo">
                            <label for="hotel">Tipo de hotel</label>
                            <select id="hotel" name="hotel" required>
                                <option value="Estandar"
                                        <%= "Estandar".equalsIgnoreCase(reserva.getHotel())
                                                || "Estándar".equalsIgnoreCase(reserva.getHotel())
                                                ? "selected" : ""%>>
                                    Estándar
                                </option>
                                <option value="Premium"
                                        <%= "Premium".equalsIgnoreCase(reserva.getHotel())
                                                ? "selected" : ""%>>
                                    Premium
                                </option>
                                <option value="Lujo"
                                        <%= "Lujo".equalsIgnoreCase(reserva.getHotel())
                                                ? "selected" : ""%>>
                                    Lujo
                                </option>
                            </select>
                        </div>

                        <div class="campo">
                            <label for="comidas">Servicio de comidas</label>
                            <select id="comidas" name="comidas" required>
                                <option value="1"
                                        <%= reserva.isComidas()
                                                ? "selected" : ""%>>
                                    Incluido
                                </option>
                                <option value="0"
                                        <%= !reserva.isComidas()
                                                ? "selected" : ""%>>
                                    No incluido
                                </option>
                            </select>
                        </div>

                        <div class="campo">
                            <label for="tourAdicional">Tour adicional</label>
                            <select id="tourAdicional"
                                    name="tourAdicional" required>
                                <option value="1"
                                        <%= reserva.isTourAdicional()
                                                ? "selected" : ""%>>
                                    Sí
                                </option>
                                <option value="0"
                                        <%= !reserva.isTourAdicional()
                                                ? "selected" : ""%>>
                                    No
                                </option>
                            </select>
                        </div>



                        <div class="form-group">
                            <label for="tipoTour">Tipo de tour</label>
                            <select id="tipoTour" name="tipoTour" required>
                                <option value="Ninguna"
                                        <%= !reserva.isTourAdicional() ? "selected" : ""%>>
                                    Ninguna (S/ 0)
                                </option>

                                <option value="Paseo adicional"
                                        <%= reserva.isTourAdicional() && "Paseo adicional".equals(reserva.getTipoTour()) ? "selected" : ""%>>
                                    Paseo adicional (S/ 80)
                                </option>

                                <option value="Actividad de aventura"
                                        <%= reserva.isTourAdicional() && "Actividad de aventura".equals(reserva.getTipoTour()) ? "selected" : ""%>>
                                    Actividad de aventura (S/ 120)
                                </option>
                            </select>
                        </div>



                        <div class="campo">
                            <label for="estado">Estado de la reserva</label>
                            <input id="estado" value="Pendiente" readonly>
                        </div>

                    </div>

                    <p class="nota">
                        El cliente y el paquete se conservan. Solo se editan reservas pendientes.
                        El precio se recalcula automáticamente en Spring Boot.
                        Máximo 20 viajeros por reserva.
                    </p>

                    <div class="acciones">
                        <button type="submit" class="btn guardar">
                            Guardar cambios
                        </button>

                        <a class="btn cancelar"
                           href="<%= request.getContextPath()%>/admin/reservas.jsp">
                            Cancelar
                        </a>
                    </div>

                </form>
            </div>

            <% }%>

        </main>

        <script>
            const form = document.getElementById("formEditarAdmin");
            if (form) {
                const adultos = document.getElementById("adultos");
                const ninos = document.getElementById("ninos");
                const tour = document.getElementById("tourAdicional");
                const tipo = document.getElementById("tipoTour");
                function validarViajeros() {
                    ninos.setCustomValidity(Number(adultos.value) + Number(ninos.value) > 20
                        ? "Máximo 20 viajeros por reserva." : "");
                }
                function sincronizarTour() {
                    if (tour.value === "0") tipo.value = "Ninguna";
                    else if (tipo.value === "Ninguna") tipo.value = "Paseo adicional";
                    tipo.setCustomValidity("");
                }
                adultos.addEventListener("input", validarViajeros);
                ninos.addEventListener("input", validarViajeros);
                tour.addEventListener("change", sincronizarTour);
                tipo.addEventListener("change", function () {
                    tour.value = tipo.value === "Ninguna" ? "0" : "1";
                });
                validarViajeros();
                sincronizarTour();
            }
        </script>
    </body>
</html>
