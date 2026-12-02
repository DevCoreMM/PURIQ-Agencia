<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dao.UsuarioDAO"%>
<%@page import="modelo.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="java.sql.SQLException"%>

<%
    Object usuarioId = session.getAttribute("usuarioId");
    String rol = (String) session.getAttribute("usuarioRol");

    if (usuarioId == null || rol == null || !"ADMIN".equalsIgnoreCase(rol)) {
        response.sendRedirect(request.getContextPath() + "/usuario/login.jsp");
        return;
    }

    List<Usuario> usuarios = null;
    String error = null;

    
try {
    UsuarioDAO dao = new UsuarioDAO();

    String buscar = request.getParameter("buscar");

    if (buscar != null && !buscar.trim().isEmpty()) {
        usuarios = dao.buscarUsuarios(buscar);
    } else {
        usuarios = dao.listarUsuarios();
    }

} catch (SQLException e) {
  
        error = "No se pudieron cargar los usuarios. Verifica la conexión con MySQL.";
        application.log("Error al listar usuarios de PURIQ", e);
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestión de usuarios | PURIQ</title>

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

            .container {
                max-width: 1250px;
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
                min-width: 850px;
            }

            th {
                background: #202C28;
                color: white;
                text-align: left;
                padding: 16px;
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
            }

            td {
                padding: 15px 16px;
                border-bottom: 1px solid #EEECE6;
                font-size: 13px;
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
            }

            .admin {
                background: #F5E5D9;
                color: #94502F;
            }

            .cliente {
                background: #E4EEE7;
                color: #326448;
            }

            .activo {
                background: #E4EEE7;
                color: #326448;
            }

            .inactivo {
                background: #F6E4E1;
                color: #A13D32;
            }

            .message {
                background: white;
                border: 1px solid #E5E1D8;
                border-radius: 12px;
                padding: 22px;
                color: #8D3B30;
            }

            .empty {
                text-align: center;
                padding: 35px;
                color: #737A75;
            }

            @media (max-width: 600px) {
                .container {
                    margin: 25px auto;
                    padding: 0 14px;
                }

                h1 {
                    font-size: 28px;
                }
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

            .btn-eliminar {
                background: #A94438;
                color: white;
                border: none;
                padding: 9px 13px;
                border-radius: 7px;
                font-family: inherit;
                font-size: 12px;
                font-weight: 600;
                cursor: pointer;
            }

            .btn-eliminar:hover {
                background: #85352C;
            }

            .busqueda-usuarios {
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
                margin-top: 20px;
                margin-bottom: 25px;
            }

            .busqueda-usuarios input {
                flex: 1;
                min-width: 220px;
                padding: 12px 15px;
                border: 1px solid #DDD9D0;
                border-radius: 8px;
                font-family: inherit;
                font-size: 14px;
            }

            .busqueda-usuarios button {
                padding: 12px 20px;
                background: #202C28;
                color: white;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-family: inherit;
            }

            .busqueda-usuarios a {
                display: inline-flex;
                align-items: center;
                padding: 12px 15px;
                color: #202C28;
                border: 1px solid #DDD9D0;
                border-radius: 8px;
                text-decoration: none;
                font-size: 13px;
            }

        </style>
    </head>

    <body>

        <header class="topbar">
            <a class="brand" href="<%= request.getContextPath()%>/admin/panel.jsp">PURIQ</a>
            <a class="back" href="<%= request.getContextPath()%>/admin/panel.jsp">
                ← Volver al panel
            </a>
        </header>

        <main class="container">


            <%
                String eliminado = request.getParameter("eliminado");
                String errorAccion = request.getParameter("error");
            %>

            <% if ("1".equals(eliminado)) { %>
            <div class="alerta alerta-ok">
                Usuario eliminado correctamente.
            </div>
            <% } else if (errorAccion != null) { %>
            <div class="alerta alerta-error">
                <% if ("propio".equals(errorAccion)) { %>
                No puedes eliminar tu propia cuenta de administrador.
                <% } else if ("relacion".equals(errorAccion)) { %>
                No se pudo eliminar el usuario. Puede tener reservas u otros registros relacionados.
                <% } else if ("noexiste".equals(errorAccion)) { %>
                El usuario ya no existe o no se pudo eliminar.
                <% } else { %>
                El identificador del usuario no es válido.
                <% } %>
            </div>
            <% }%>


            <div class="heading">
                <div>
                    <h1>Gestión de usuarios</h1>
                    <p class="subtitle">Consulta las cuentas registradas en PURIQ.</p>

                    <form method="get"
                          action="<%= request.getContextPath()%>/admin/usuarios.jsp"
                          class="busqueda-usuarios">

                        <input type="text"
                               name="buscar"
                               placeholder="Buscar por nombre, correo o teléfono..."
                               value="<%= request.getParameter("buscar") == null
                                       ? "" : request.getParameter("buscar")%>">

                        <button type="submit">Buscar</button>

                        <a href="<%= request.getContextPath()%>/admin/usuarios.jsp">
                            Limpiar
                        </a>
                    </form>

                </div>

                <% if (usuarios != null) {%>
                <div class="count">
                    <strong><%= usuarios.size()%></strong> usuarios registrados
                </div>
                <% } %>
            </div>

            <% if (error != null) {%>

            <div class="message"><%= error%></div>

            <% } else if (usuarios != null && usuarios.isEmpty()) { %>

            <div class="table-card empty">
                Todavía no hay usuarios registrados.
            </div>

            <% } else if (usuarios != null) { %>

            <div class="table-card">
                <div class="table-scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombres</th>
                                <th>Correo</th>
                                <th>Teléfono</th>
                                <th>Registro</th>
                                <th>Rol</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>
                            <% for (Usuario u : usuarios) {%>
                            <tr>
                                <td><%= u.getIdUsuario()%></td>
                                <td>
                                    <%= u.getNombres()%>
                                    <%= u.getApellidos()%>
                                </td>
                                <td><%= u.getCorreo()%></td>
                                <td>
                                    <%= u.getTelefono() == null || u.getTelefono().trim().isEmpty()
                                            ? "No registrado" : u.getTelefono()%>
                                </td>
                                <td>
                                    <%= u.getFechaRegistro() == null
                                            ? "Sin fecha" : u.getFechaRegistro()%>
                                </td>
                                <td>
                                    <% if ("ADMIN".equalsIgnoreCase(u.getRol())) { %>
                                    <span class="badge admin">ADMIN</span>
                                    <% } else { %>
                                    <span class="badge cliente">CLIENTE</span>
                                    <% } %>

                                </td>

                                <td>
                                    <% if (u.isEstado()) { %>
                                    <span class="badge activo">Activo</span>
                                    <% } else { %>
                                    <span class="badge inactivo">Inactivo</span>
                                    <% } %>
                                </td>

                                <td>
                                    <% if (u.getIdUsuario() != Integer.parseInt(
                                                session.getAttribute("usuarioId").toString())) {%>

                                    <form method="post"
                                          action="<%= request.getContextPath()%>/EliminarUsuarioServlet"
                                          onsubmit="return confirm('¿Estás seguro de eliminar este usuario? Esta acción no se puede deshacer.');">

                                        <input type="hidden"
                                               name="idUsuario"
                                               value="<%= u.getIdUsuario()%>">

                                        <button type="submit" class="btn-eliminar">
                                            Eliminar
                                        </button>
                                    </form>

                                    <% } else { %>
                                    <span class="subtitle">Tu cuenta</span>
                                    <% } %>
                                </td>

                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

            <% }%>

        </main>

    </body>
</html>
