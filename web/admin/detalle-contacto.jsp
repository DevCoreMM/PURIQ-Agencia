
<%@page contentType="text/html" pageEncoding="UTF-8"%>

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

    String[] contacto = (String[]) request.getAttribute("contacto");
    String error = (String) request.getAttribute("error");

    if (contacto == null && error == null) {
        response.sendRedirect(contexto + "/ContactoAdminServlet");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Detalle del contacto | PURIQ</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600&display=swap"
          rel="stylesheet">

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
            max-width: 950px;
            margin: 40px auto;
            padding: 0 22px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 34px;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #737A75;
            font-size: 14px;
            line-height: 1.7;
        }

        .card {
            margin-top: 25px;
            background: white;
            border: 1px solid #E5E1D8;
            border-radius: 14px;
            overflow: hidden;
        }

        .card-header {
            background: #202C28;
            color: white;
            padding: 20px 25px;
            font-weight: 600;
        }

        .card-body {
            padding: 28px;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 24px;
        }

        .field label {
            display: block;
            color: #737A75;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .field p {
            font-size: 14px;
            line-height: 1.7;
            overflow-wrap: anywhere;
        }

        .message-field {
            grid-column: 1 / -1;
        }

        .message-content {
            background: #F7F5F0;
            border: 1px solid #E5E1D8;
            border-radius: 10px;
            padding: 20px;
            min-height: 130px;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
            line-height: 1.8;
            font-size: 14px;
        }

        .badge {
            display: inline-block;
            background: #E3EAF8;
            color: #35558B;
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .actions {
            display: flex;
            justify-content: flex-end;
            margin-top: 28px;
        }

        .btn-back {
            display: inline-block;
            background: #202C28;
            color: white;
            text-decoration: none;
            padding: 11px 17px;
            border-radius: 7px;
            font-size: 13px;
            font-weight: 600;
        }

        .btn-back:hover {
            background: #35473F;
        }

        .error {
            margin-top: 25px;
            background: white;
            border: 1px solid #E5E1D8;
            border-radius: 12px;
            padding: 25px;
            color: #8D3B30;
        }

        @media (max-width: 600px) {
            .container {
                margin: 25px auto;
                padding: 0 14px;
            }

            h1 {
                font-size: 28px;
            }

            .card-body {
                padding: 20px;
            }

            .details-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .message-field {
                grid-column: auto;
            }
        }
    </style>
</head>

<body>

<header class="topbar">
    <a class="brand" href="<%= contexto %>/admin/panel.jsp">PURIQ</a>

    <a class="back" href="<%= contexto %>/ContactoAdminServlet">
        ← Volver a contactos
    </a>
</header>

<main class="container">

    <h1>Detalle del contacto</h1>
    <p class="subtitle">
        Consulta la información y el mensaje enviado por el visitante.
    </p>

    <% if (error != null) { %>

        <div class="error">
            <strong>No se encontró el contacto.</strong>
            <p><%= escapar(error) %></p>

            <div class="actions">
                <a class="btn-back"
                   href="<%= contexto %>/ContactoAdminServlet">
                    Volver a contactos
                </a>
            </div>
        </div>

    <% } else { %>

        <section class="card">

            <div class="card-header">
                Contacto #<%= escapar(contacto[0]) %>
            </div>

            <div class="card-body">

                <div class="details-grid">

                    <div class="field">
                        <label>Nombre completo</label>
                        <p>
                            <%= escapar(contacto[1]) %>
                            <%= escapar(contacto[2]) %>
                        </p>
                    </div>

                    <div class="field">
                        <label>Correo electrónico</label>
                        <p><%= escapar(contacto[3]) %></p>
                    </div>

                    <div class="field">
                        <label>Asunto</label>
                        <p>
                            <span class="badge">
                                <%= escapar(contacto[4]) %>
                            </span>
                        </p>
                    </div>

                    <div class="field">
                        <label>Fecha de envío</label>
                        <p><%= escapar(contacto[6]) %></p>
                    </div>

                    <div class="field message-field">
                        <label>Mensaje completo</label>
                        <div class="message-content"><%= escapar(contacto[5]) %></div>
                    </div>

                </div>

                <div class="actions">
                    <a class="btn-back"
                       href="<%= contexto %>/ContactoAdminServlet">
                        ← Volver a contactos
                    </a>
                </div>

            </div>
        </section>

    <% } %>

</main>

</body>
</html>
