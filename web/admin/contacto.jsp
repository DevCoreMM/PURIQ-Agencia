
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dao.ContactoAdminDAO"%>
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
    String contexto = request.getContextPath();

    Object usuarioId = session.getAttribute("usuarioId");
    String rol = (String) session.getAttribute("usuarioRol");

    if (usuarioId == null || rol == null
            || !"ADMIN".equalsIgnoreCase(rol)) {
        response.sendRedirect(contexto + "/usuario/login.jsp");
        return;
    }

    List<String[]> contactos =
            (List<String[]>) request.getAttribute("listaContactos");

    String error = (String) request.getAttribute("error");

    if (contactos == null) {
        try {
            ContactoAdminDAO dao = new ContactoAdminDAO();
            contactos = dao.listarContactos();
        } catch (SQLException e) {
            contactos = new ArrayList<>();
            error = "No se pudieron cargar los contactos desde MySQL.";
            application.log("Error al cargar contactos de PURIQ", e);
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de contactos | PURIQ</title>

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

        .back:hover {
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
            min-width: 1000px;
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
            background: #E3EAF8;
            color: #35558B;
        }

        .btn-detalle {
            display: inline-block;
            background: #202C28;
            color: white;
            text-decoration: none;
            padding: 9px 12px;
            border: none;
            border-radius: 7px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            white-space: nowrap;
        }

        .btn-detalle:hover {
            background: #35473F;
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

        @media (max-width: 600px) {
            .container {
                margin: 25px auto;
                padding: 0 14px;
            }

            h1 {
                font-size: 28px;
            }
        }
    </style>
</head>

<body>

    <header class="topbar">
        <a class="brand" href="<%= contexto %>/admin/panel.jsp">PURIQ</a>
        <a class="back" href="<%= contexto %>/admin/panel.jsp">
            ← Volver al panel
        </a>
    </header>

    <main class="container">

        <div class="heading">
            <div>
                <h1>Gestión de contactos</h1>
                <p class="subtitle">
                    Consulta los mensajes enviados por los visitantes de PURIQ.
                </p>
            </div>

            <div class="count">
                <strong><%= contactos.size() %></strong>
                contactos registrados
            </div>
        </div>

        <% if (error != null) { %>
            <div class="message"><%= escapar(error) %></div>
        <% } %>

        <% if (contactos.isEmpty()) { %>

            <div class="table-card empty">
                <h3>No hay contactos para mostrar</h3>
                <p>Cuando se envíe un mensaje, aparecerá aquí.</p>
            </div>

        <% } else { %>

            <div class="table-card">
                <div class="table-scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre completo</th>
                                <th>Correo</th>
                                <th>Asunto</th>
                                <th>Fecha de envío</th>
                                <th>Acción</th>
                            </tr>
                        </thead>

                        <tbody>
                            <% for (String[] c : contactos) { %>
                            <tr>
                                <td>#<%= escapar(c[0]) %></td>
                                <td><%= escapar(c[1]) %> <%= escapar(c[2]) %></td>
                                <td><%= escapar(c[3]) %></td>
                                <td>
                                    <span class="badge">
                                        <%= escapar(c[4]) %>
                                    </span>
                                </td>
                                <td><%= escapar(c[5]) %></td>
                                <td>
                                    <form action="<%= contexto %>/DetalleContactoAdminServlet"
                                          method="get">
                                        <input type="hidden"
                                               name="idContacto"
                                               value="<%= escapar(c[0]) %>">

                                        <button type="submit" class="btn-detalle">
                                            Ver detalle
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

        <% } %>

    </main>

</body>
</html>
