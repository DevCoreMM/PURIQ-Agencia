
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    public String escapar(String texto) {
        if (texto == null) return "";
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

    String[] r = (String[]) request.getAttribute("reclamo");

    if (r == null) {
        response.sendRedirect(contexto + "/ReclamosAdminServlet");
        return;
    }

    String estado = r[15] == null ? "Pendiente" : r[15];
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle del reclamo | PURIQ</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #F7F5F0;
            color: #202C28;
            font-family: 'DM Sans', sans-serif;
        }

        .contenedor {
            width: min(1000px, calc(100% - 36px));
            margin: 35px auto;
        }

        .superior {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
        }

        .marca {
            font-family: 'Playfair Display', serif;
            font-size: 25px;
            letter-spacing: 2px;
        }

        .etiqueta {
            color: #C87955;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.5px;
            margin-top: 5px;
        }

        h1, h2 {
            font-family: 'Playfair Display', serif;
            font-weight: 600;
        }

        h1 {
            font-size: 34px;
            margin: 10px 0;
        }

        h2 {
            font-size: 21px;
            margin: 0 0 20px;
        }

        .subtitulo {
            color: #78817C;
            font-size: 13px;
        }

        .boton {
            display: inline-block;
            border: 1px solid #D9D5CC;
            border-radius: 7px;
            padding: 11px 15px;
            color: #202C28;
            text-decoration: none;
            font-size: 12px;
            background: white;
        }

        .tarjeta {
            background: white;
            border: 1px solid #E7E2D9;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 20px;
        }

        .datos {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 22px;
        }

        .campo {
            min-width: 0;
        }

        .campo.completo {
            grid-column: 1 / -1;
        }

        .campo label {
            display: block;
            color: #78817C;
            font-size: 11px;
            margin-bottom: 7px;
        }

        .valor {
            font-size: 13px;
            line-height: 1.7;
            overflow-wrap: anywhere;
            white-space: pre-wrap;
        }

        .estado {
            display: inline-block;
            border-radius: 20px;
            padding: 7px 12px;
            background: #F5E8D6;
            color: #8A612B;
            font-size: 12px;
        }

        .acciones {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }

        .acciones select {
            padding: 11px;
            border: 1px solid #D9D5CC;
            border-radius: 7px;
            background: white;
            font: inherit;
        }

        .guardar {
            background: #35463E;
            color: white;
            border: 0;
            border-radius: 7px;
            padding: 12px 17px;
            font: inherit;
            font-size: 12px;
            cursor: pointer;
        }

        @media (max-width: 600px) {
            .contenedor {
                margin: 20px auto;
            }

            .datos {
                grid-template-columns: 1fr;
            }

            .campo.completo {
                grid-column: auto;
            }

            .tarjeta {
                padding: 18px;
            }

            h1 {
                font-size: 28px;
            }

            .superior {
                align-items: flex-start;
            }
        }
    </style>
</head>

<body>
<main class="contenedor">

    <header class="superior">
        <div>
            <div class="marca">PURIQ</div>
            <div class="etiqueta">GESTIÓN ADMINISTRATIVA</div>
        </div>

        <a class="boton"
           href="<%= contexto %>/ReclamosAdminServlet">
            ← Volver a reclamos
        </a>
    </header>

    <div style="margin-bottom:25px">
        <h1>Reclamo #<%= escapar(r[0]) %></h1>
        <div class="subtitulo">
            Registrado el <%= escapar(r[16]) %>
        </div>
    </div>

    <section class="tarjeta">
        <h2>Datos del reclamante</h2>

        <div class="datos">
            <div class="campo">
                <label>Nombres y apellidos</label>
                <div class="valor"><%= escapar(r[1]) %> <%= escapar(r[2]) %></div>
            </div>

            <div class="campo">
                <label>Documento</label>
                <div class="valor"><%= escapar(r[3]) %> - <%= escapar(r[4]) %></div>
            </div>

            <div class="campo">
                <label>Correo electrónico</label>
                <div class="valor"><%= escapar(r[6]) %></div>
            </div>

            <div class="campo">
                <label>Teléfono</label>
                <div class="valor"><%= escapar(r[7]) %></div>
            </div>

            <div class="campo completo">
                <label>Domicilio</label>
                <div class="valor"><%= escapar(r[5]) %></div>
            </div>
        </div>
    </section>

    <section class="tarjeta">
        <h2>Información de la solicitud</h2>

        <div class="datos">
            <div class="campo">
                <label>Tipo de solicitud</label>
                <div class="valor"><%= escapar(r[8]) %></div>
            </div>

            <div class="campo">
                <label>Tipo de bien o servicio</label>
                <div class="valor"><%= escapar(r[9]) %></div>
            </div>

            <div class="campo completo">
                <label>Descripción del bien o servicio</label>
                <div class="valor"><%= escapar(r[10]) %></div>
            </div>

            <div class="campo">
                <label>Monto reclamado</label>
                <div class="valor">
                    <%= r[11] == null || r[11].isEmpty()
                            ? "No especificado" : "S/ " + escapar(r[11]) %>
                </div>
            </div>

            <div class="campo">
                <label>Fecha del incidente</label>
                <div class="valor">
                    <%= r[12] == null || r[12].isEmpty()
                            ? "No especificada" : escapar(r[12]) %>
                </div>
            </div>

            <div class="campo completo">
                <label>Detalle del reclamo</label>
                <div class="valor"><%= escapar(r[13]) %></div>
            </div>

            <div class="campo completo">
                <label>Pedido del reclamante</label>
                <div class="valor"><%= escapar(r[14]) %></div>
            </div>
        </div>
    </section>

    <section class="tarjeta">
        <h2>Estado del reclamo</h2>

        <p>
            Estado actual:
            <span class="estado"><%= escapar(estado) %></span>
        </p>

        <form action="<%= contexto %>/ActualizarEstadoReclamoServlet"
              method="post" class="acciones">

            <input type="hidden" name="idReclamo"
                   value="<%= escapar(r[0]) %>">

            <label for="estado">Cambiar estado:</label>

            <select name="estado" id="estado" required>
                <option value="Pendiente"
                    <%= "Pendiente".equalsIgnoreCase(estado) ? "selected" : "" %>>
                    Pendiente
                </option>
                <option value="En proceso"
                    <%= "En proceso".equalsIgnoreCase(estado) ? "selected" : "" %>>
                    En proceso
                </option>
                <option value="Resuelto"
                    <%= "Resuelto".equalsIgnoreCase(estado) ? "selected" : "" %>>
                    Resuelto
                </option>
            </select>

            <button type="submit" class="guardar">
                Guardar estado
            </button>
        </form>
    </section>

</main>
</body>
</html>
