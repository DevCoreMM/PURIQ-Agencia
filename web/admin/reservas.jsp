
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dao.ReservaAdminDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.sql.SQLException"%>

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
    Object usuarioId = session.getAttribute("usuarioId");
    String rol = (String) session.getAttribute("usuarioRol");

    if (usuarioId == null || rol == null || !"ADMIN".equalsIgnoreCase(rol)) {
        response.sendRedirect(request.getContextPath() + "/usuario/login.jsp");
        return;
    }

    response.setHeader("Cache-Control", "no-store");
    String contexto = request.getContextPath();
    List<String[]> reservas = null;
    String error = null;

    String buscar = request.getParameter("buscar");
    String estadoFiltro = request.getParameter("estado");

    try {
        ReservaAdminDAO dao = new ReservaAdminDAO();
        reservas = dao.listarReservas();
    } catch (SQLException e) {
        error = "No se pudieron cargar las reservas. Verifica la conexión con MySQL.";
        application.log("Error al listar reservas de PURIQ", e);
    }

    int totalReservas = reservas == null ? 0 : reservas.size();
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de reservas | PURIQ</title>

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

            .topbar a.back {
                color: white;
                text-decoration: none;
                font-size: 14px;
            }

            .topbar a.back:hover {
                color: #C87955;
            }

            .container {
                max-width: 1500px;
                margin: 40px auto;
                padding: 0 22px;
            }

            .heading {
                display: flex;
                justify-content: space-between;
                align-items: center;
                flex-wrap: wrap;
                gap: 15px;
                margin-bottom: 25px;
            }

            h1 {
                font-family: 'Playfair Display', serif;
                font-size: 34px;
                margin-bottom: 8px;
            }

            .subtitle {
                color: #737A75;
                font-size: 14px;
            }

            .count {
                background: white;
                border: 1px solid #E5E1D8;
                padding: 14px 20px;
                border-radius: 12px;
                font-size: 14px;
            }

            .count strong {
                color: #C87955;
                font-size: 22px;
                margin-right: 6px;
            }

            .busqueda-reservas {
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
                margin-top: 20px;
                margin-bottom: 25px;
            }

            .busqueda-reservas input,
            .busqueda-reservas select {
                padding: 12px 15px;
                border: 1px solid #DDD9D0;
                border-radius: 8px;
                font-family: inherit;
                font-size: 14px;
                background: white;
                color: #202C28;
            }

            .busqueda-reservas input {
                flex: 1;
                min-width: 240px;
            }

            .busqueda-reservas select {
                min-width: 180px;
            }

            .btn-buscar {
                padding: 12px 20px;
                background: #202C28;
                color: white;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-family: inherit;
                font-weight: 600;
            }

            .btn-buscar:hover {
                background: #35473F;
            }

            .btn-limpiar {
                display: inline-flex;
                align-items: center;
                padding: 12px 15px;
                color: #202C28;
                border: 1px solid #DDD9D0;
                border-radius: 8px;
                text-decoration: none;
                font-size: 13px;
                background: white;
            }

            .table-card {
                background: white;
                border: 1px solid #E5E1D8;
                border-radius: 14px;
                overflow: hidden;
            }

            .table-scroll {
                width: 100%;
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                min-width: 1550px;
            }

            th {
                background: #202C28;
                color: white;
                text-align: left;
                padding: 16px 13px;
                font-size: 11px;
                font-weight: 600;
                text-transform: uppercase;
                white-space: nowrap;
            }

            td {
                padding: 14px 13px;
                border-bottom: 1px solid #EEECE6;
                font-size: 13px;
                vertical-align: middle;
            }

            tbody tr:hover {
                background: #FAF9F6;
            }

            .badge {
                display: inline-block;
                padding: 6px 10px;
                border-radius: 20px;
                font-size: 11px;
                font-weight: 700;
                white-space: nowrap;
            }

            .pendiente {
                background: #FFF0D5;
                color: #93631A;
            }

            .confirmada {
                background: #E4EEE7;
                color: #326448;
            }

            .cancelada {
                background: #F6E4E1;
                color: #A13D32;
            }

            .completada {
                background: #E3EAF8;
                color: #35558B;
            }

            .estado-otro {
                background: #ECEBE7;
                color: #555A56;
            }

            .acciones {
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .btn-editar {
                display: inline-block;
                background: #202C28;
                color: white;
                text-decoration: none;
                padding: 9px 12px;
                border-radius: 7px;
                font-size: 12px;
                font-weight: 600;
                white-space: nowrap;
            }

            .btn-editar:hover {
                background: #35473F;
            }

            .btn-eliminar {
                background: #A94438;
                color: white;
                border: none;
                padding: 9px 12px;
                border-radius: 7px;
                font-family: inherit;
                font-size: 12px;
                font-weight: 600;
                cursor: pointer;
                white-space: nowrap;
            }

            .btn-eliminar:hover {
                background: #85352C;
            }

            .form-eliminar {
                margin: 0;
            }

            .message {
                background: white;
                border: 1px solid #E5E1D8;
                border-radius: 12px;
                padding: 22px;
                color: #8D3B30;
                margin-bottom: 20px;
            }

            .empty {
                text-align: center;
                padding: 35px;
                color: #737A75;
            }

            .alerta {
                padding: 14px 18px;
                margin-bottom: 20px;
                border-radius: 10px;
                font-size: 14px;
            }

            .alerta-ok {
                background: #E4EEE7;
                color: #326448;
                border: 1px solid #C5DCCB;
            }

            .alerta-error {
                background: #F6E4E1;
                color: #A13D32;
                border: 1px solid #EBC9C4;
            }

            .precio {
                font-weight: 700;
                white-space: nowrap;
            }

            .contador-resultados {
                color: #737A75;
                font-size: 13px;
                margin-bottom: 12px;
            }

            @media (max-width: 600px) {
                .container {
                    margin: 25px auto;
                    padding: 0 14px;
                }

                h1 {
                    font-size: 28px;
                }

                .busqueda-reservas input,
                .busqueda-reservas select,
                .btn-buscar,
                .btn-limpiar {
                    width: 100%;
                }
            }
        </style>
    </head>

    <body>

        <header class="topbar">
            <a class="brand" href="<%= contexto%>/admin/panel.jsp">PURIQ</a>
            <a class="back" href="<%= contexto%>/admin/panel.jsp">
                ← Volver al panel
            </a>
        </header>

        <main class="container">

            <%
                String actualizado = request.getParameter("actualizada");
                if (actualizado == null) {
                    actualizado = request.getParameter("actualizado");
                }
                String eliminado = request.getParameter("eliminado");
                String errorAccion = request.getParameter("error");
            %>

            <% if ("1".equals(actualizado)) { %>
            <div class="alerta alerta-ok">
                Reserva actualizada correctamente.
            </div>
            <% } %>

            <% if ("1".equals(eliminado)) { %>
            <div class="alerta alerta-ok">
                Reserva eliminada correctamente.
            </div>
            <% } %>

            <% if (errorAccion != null) { %>
            <div class="alerta alerta-error">
                <% if ("noexiste".equals(errorAccion)) { %>
                La reserva no existe o ya fue eliminada.
                <% } else if ("relacion".equals(errorAccion)) { %>
                No se pudo eliminar la reserva porque tiene registros relacionados.
                <% } else if ("estado".equals(errorAccion)) { %>
                Solo se pueden editar o eliminar reservas pendientes. No se permite cambiar su estado desde este formulario.
                <% } else if ("datos".equals(errorAccion)) { %>
                Revisa la fecha, los viajeros y los servicios seleccionados.
                <% } else if ("api".equals(errorAccion)) { %>
                No se pudo completar la comunicación con la API REST. Inténtalo nuevamente.
                <% } else if ("id".equals(errorAccion)) { %>
                El identificador de la reserva no es válido.
                <% } else { %>
                No se pudo completar la operación solicitada.
                <% } %>
            </div>
            <% }%>

            <div class="heading">
                <div>
                    <h1>Gestión de reservas</h1>
                    <p class="subtitle">
                        Consulta y administra las reservas registradas en PURIQ.
                    </p>

                    <form method="get"
                          action="<%= contexto%>/admin/reservas.jsp"
                          class="busqueda-reservas">

                        <input type="text"
                               name="buscar"
                               placeholder="Buscar por cliente, correo o paquete..."
                               value="<%= escapar(buscar)%>">

                        <select name="estado">
                            <option value="">Todos los estados</option>
                            <option value="pendiente"
                                    <%= "pendiente".equalsIgnoreCase(estadoFiltro) ? "selected" : ""%>>
                                Pendiente
                            </option>
                            <option value="pagada (demo)"
                                    <%= "pagada (demo)".equalsIgnoreCase(estadoFiltro) ? "selected" : ""%>>
                                Pagada (demo)
                            </option>
                            <option value="confirmada"
                                    <%= "confirmada".equalsIgnoreCase(estadoFiltro) ? "selected" : ""%>>
                                Confirmada
                            </option>
                            <option value="cancelada"
                                    <%= "cancelada".equalsIgnoreCase(estadoFiltro) ? "selected" : ""%>>
                                Cancelada
                            </option>
                            <option value="completada"
                                    <%= "completada".equalsIgnoreCase(estadoFiltro) ? "selected" : ""%>>
                                Completada
                            </option>
                        </select>

                        <button type="submit" class="btn-buscar">Buscar</button>

                        <a class="btn-limpiar"
                           href="<%= contexto%>/admin/reservas.jsp">
                            Limpiar
                        </a>
                    </form>
                </div>

                <% if (reservas != null) {%>
                <div class="count">
                    <strong><%= totalReservas%></strong> reservas registradas
                </div>
                <% } %>
            </div>

            <% if (error != null) {%>

            <div class="message"><%= error%></div>

            <% } else if (reservas != null && reservas.isEmpty()) { %>

            <div class="table-card empty">
                Todavía no hay reservas registradas.
            </div>

            <% } else if (reservas != null) { %>

            <p class="contador-resultados">
                Las reservas que coincidan con tu búsqueda aparecerán en la tabla.
            </p>

            <div class="table-card">
                <div class="table-scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Cliente</th>
                                <th>Correo</th>
                                <th>Paquete</th>
                                <th>Fecha de viaje</th>
                                <th>Adultos</th>
                                <th>Niños</th>
                                <th>Hotel</th>
                                <th>Comidas</th>
                                <th>Tour adicional</th>
                                <th>Tipo de tour</th>
                                <th>Precio total</th>
                                <th>Estado</th>
                                <th>Fecha de reserva</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>
                            <% for (String[] r : reservas) {
                                    String nombreCliente = (r[2] == null ? "" : r[2])
                                            + " " + (r[3] == null ? "" : r[3]);

                                    String estado = r[14] == null ? "" : r[14].trim();
                                    String estadoClase = estado.toLowerCase(java.util.Locale.ROOT);

                                    String textoBusqueda = (nombreCliente + " "
                                            + (r[4] == null ? "" : r[4]) + " "
                                            + (r[5] == null ? "" : r[5])).toLowerCase(java.util.Locale.ROOT);
                            %>

                            <tr class="fila-reserva"
                                data-busqueda="<%= escapar(textoBusqueda)%>"
                                data-estado="<%= escapar(estadoClase)%>">

                                <td><%= escapar(r[0])%></td>

                                <td><%= escapar(nombreCliente.trim())%></td>

                                <td><%= escapar(r[4])%></td>

                                <td><%= escapar(r[5])%></td>

                                <td><%= escapar(r[6])%></td>

                                <td><%= escapar(r[7])%></td>

                                <td><%= escapar(r[8])%></td>

                                <td><%= escapar(r[9])%></td>

                                <td><%= escapar(r[10])%></td>

                                <td><%= escapar(r[11])%></td>

                                <td><%= escapar(r[12])%></td>

                                <td class="precio">
                                    S/ <%= escapar(r[13])%>
                                </td>

                                <td>
                                    <% if ("pendiente".equalsIgnoreCase(estado)) { %>
                                    <span class="badge pendiente">Pendiente</span>
                                    <% } else if ("Pagada (demo)".equalsIgnoreCase(estado)) { %>
                                    <span class="badge confirmada">Pagada (demo)</span>
                                    <% } else if ("confirmada".equalsIgnoreCase(estado)) { %>
                                    <span class="badge confirmada">Confirmada</span>
                                    <% } else if ("cancelada".equalsIgnoreCase(estado)) { %>
                                    <span class="badge cancelada">Cancelada</span>
                                    <% } else if ("completada".equalsIgnoreCase(estado)) { %>
                                    <span class="badge completada">Completada</span>
                                    <% } else {%>
                                    <span class="badge estado-otro">
                                        <%= escapar(estado.isEmpty() ? "Sin estado" : estado)%>
                                    </span>
                                    <% }%>
                                </td>

                                <td><%= escapar(r[15])%></td>

                                <td>
                                    <div class="acciones">
                                        <% if ("Pendiente".equalsIgnoreCase(estado)) { %>
                                            <a class="btn-editar"
                                               href="<%= contexto %>/admin/editar-reserva.jsp?idReserva=<%= java.net.URLEncoder.encode(r[0], "UTF-8") %>">
                                                Editar
                                            </a>

                                            <form class="form-eliminar"
                                                  method="post"
                                                  action="<%= contexto %>/EliminarReservaAdminServlet"
                                                  onsubmit="return confirm('¿Estás seguro de eliminar esta reserva? Esta acción no se puede deshacer.');">
                                                <input type="hidden" name="csrfToken"
                                                       value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="idReserva"
                                                       value="<%= escapar(r[0]) %>">
                                                <button type="submit" class="btn-eliminar">
                                                    Eliminar
                                                </button>
                                            </form>
                                        <% } else { %>
                                            <span class="badge estado-otro">No editable</span>
                                        <% } %>
                                    </div>
                                </td>
                            </tr>

                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

            <script>
                function normalizar(texto) {
                    return (texto || "")
                            .toLowerCase()
                            .normalize("NFD")
                            .replace(/[\u0300-\u036f]/g, "")
                            .trim();
                }

                function filtrarReservas() {
                    const texto = normalizar(
                            document.querySelector('input[name="buscar"]').value
                            );

                    const estado = normalizar(
                            document.querySelector('select[name="estado"]').value
                            );

                    const filas = document.querySelectorAll(".fila-reserva");
                    let visibles = 0;

                    filas.forEach(function (fila) {
                        const contenido = normalizar(fila.dataset.busqueda);
                        const estadoFila = normalizar(fila.dataset.estado);

                        const coincideTexto = contenido.includes(texto);
                        const coincideEstado = estado === "" || estadoFila === estado;

                        if (coincideTexto && coincideEstado) {
                            fila.style.display = "";
                            visibles++;
                        } else {
                            fila.style.display = "none";
                        }
                    });

                    const contador = document.querySelector(".contador-resultados");

                    if (contador) {
                        contador.textContent = "Reservas encontradas: " + visibles;
                    }
                }

                document.querySelector('input[name="buscar"]')
                        .addEventListener("input", filtrarReservas);

                document.querySelector('select[name="estado"]')
                        .addEventListener("change", filtrarReservas);

                filtrarReservas();
            </script>

            <% }%>

        </main>

    </body>
</html>
