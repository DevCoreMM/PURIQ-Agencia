
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="dao.AdminDAO"%>
<%@page import="java.sql.SQLException"%>

<%
    String contexto = request.getContextPath();

    Object usuarioId = session.getAttribute("usuarioId");
    Object usuarioRol = session.getAttribute("usuarioRol");

    // Protección del panel administrativo
    if (usuarioId == null || usuarioRol == null
            || !"ADMIN".equals(usuarioRol.toString())) {
        response.sendRedirect(contexto + "/usuario/login.jsp");
        return;
    }

    String nombres = String.valueOf(
            session.getAttribute("usuarioNombres"));

    // Estadísticas del sistema
    int totalUsuarios = 0;
    int usuariosActivos = 0;
    int totalReservas = 0;
    int totalContactos = 0;
    int totalReclamos = 0;

    boolean errorEstadisticas = false;

    try {
        AdminDAO adminDAO = new AdminDAO();

        totalUsuarios = adminDAO.contarUsuarios();
        usuariosActivos = adminDAO.contarUsuariosActivos();
        totalReservas = adminDAO.contarReservas();
        totalContactos = adminDAO.contarContactos();
        totalReclamos = adminDAO.contarReclamos();

    } catch (SQLException e) {
        application.log(
                "Error al cargar estadísticas del panel PURIQ.", e);
        errorEstadisticas = true;
    }
%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Panel administrativo | PURIQ</title>

        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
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

            .admin-layout {
                display: flex;
                min-height: 100vh;
            }

            .sidebar {
                width: 245px;
                min-height: 100vh;
                background: #202C28;
                color: white;
                padding: 30px 20px;
                flex-shrink: 0;
            }

            .brand {
                font-family: 'Playfair Display', serif;
                font-size: 30px;
                letter-spacing: 3px;
                margin-bottom: 8px;
            }

            .brand-subtitle {
                color: #C9C7BE;
                font-size: 12px;
                margin-bottom: 38px;
            }

            .nav-title {
                color: #B6B9B1;
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-bottom: 15px;
            }

            .nav-link {
                display: block;
                color: #F7F5F0;
                text-decoration: none;
                padding: 13px 12px;
                border-radius: 8px;
                margin-bottom: 8px;
                font-size: 14px;
                transition: background 0.2s;
            }

            .nav-link.active,
            .nav-link:hover {
                background: #35443D;
            }

            .main-content {
                flex: 1;
                min-width: 0;
                padding: 35px;
            }

            .topbar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                gap: 20px;
                margin-bottom: 35px;
            }

            .eyebrow {
                color: #C87955;
                font-size: 12px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-bottom: 8px;
            }

            h1 {
                font-family: 'Playfair Display', serif;
                font-size: clamp(26px, 3vw, 36px);
                font-weight: 600;
            }

            .welcome {
                color: #737970;
                font-size: 14px;
                margin-top: 8px;
            }


            .logout {
                color: #202C28;
                background: transparent;
                border: 1px solid #D8D7CF;
                padding: 11px 16px;
                border-radius: 8px;
                text-decoration: none;
                font-family: 'DM Sans', sans-serif;
                font-size: 13px;
                white-space: nowrap;
                cursor: pointer;
            }

            .logout:hover {
                background: #EAE7DE;
            }


            .section-heading {
                font-family: 'Playfair Display', serif;
                font-size: 23px;
                margin-bottom: 18px;
            }

            .stats-grid {
                display: grid;
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 18px;
                margin-bottom: 35px;
            }

            .stat-card {
                background: white;
                border: 1px solid #E9E6DE;
                border-radius: 14px;
                padding: 23px;
                min-height: 145px;
                transition: transform 0.2s;
            }

            .stat-card:hover {
                transform: translateY(-3px);
            }

            .stat-icon {
                font-size: 24px;
                margin-bottom: 17px;
            }

            .stat-label {
                color: #777D74;
                font-size: 13px;
                margin-bottom: 7px;
            }

            .stat-number {
                font-family: 'Playfair Display', serif;
                font-size: 30px;
                font-weight: 600;
            }

            .modules-grid {
                display: grid;
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 18px;
            }

            .module-card {
                background: white;
                border: 1px solid #E9E6DE;
                border-radius: 14px;
                padding: 24px;
            }

            .module-card h3 {
                font-size: 16px;
                margin-bottom: 9px;
            }

            .module-card p {
                color: #777D74;
                font-size: 13px;
                line-height: 1.7;
                margin-bottom: 17px;
            }

            .module-link {
                color: #A75E3E;
                text-decoration: none;
                font-size: 13px;
                font-weight: 700;
            }

            .module-link:hover {
                text-decoration: underline;
            }

            .notice {
                background: #EFECE3;
                border-radius: 10px;
                padding: 15px 18px;
                color: #62675F;
                font-size: 13px;
                line-height: 1.7;
                margin-top: 25px;
            }

            .notice.error {
                background: #F8E8E4;
                color: #8C382C;
            }

            @media (min-width: 1100px) {
                .stats-grid {
                    grid-template-columns: repeat(4, minmax(0, 1fr));
                }
            }

            @media (max-width: 700px) {
                .admin-layout {
                    display: block;
                }

                .sidebar {
                    width: 100%;
                    min-height: auto;
                    padding: 20px;
                }

                .brand-subtitle {
                    margin-bottom: 20px;
                }

                .main-content {
                    padding: 22px 16px;
                }

                .topbar {
                    align-items: flex-start;
                    flex-direction: column;
                }

                .stats-grid,
                .modules-grid {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </head>

    <body>

        <div class="admin-layout">

            <aside class="sidebar">
                <div class="brand">PURIQ</div>
                <div class="brand-subtitle">Administración de viajes</div>

                <div class="nav-title">Menú principal</div>

                <a class="nav-link active"
                   href="<%= contexto%>/admin/panel.jsp">
                    ▦ &nbsp; Resumen
                </a>

                <a class="nav-link"
                   href="<%= contexto%>/admin/usuarios.jsp">
                    ♙ &nbsp; Usuarios
                </a>

                <a class="nav-link"
                   href="<%= contexto%>/admin/reservas.jsp">
                    ▣ &nbsp; Reservas
                </a>

                <a class="nav-link"
                   href="<%= contexto%>/ContactoAdminServlet">
                    ✉ &nbsp; Contacto
                </a>

                <a class="nav-link"
                   href="<%= contexto%>/ReclamosAdminServlet">
                    ▤ &nbsp; Reclamos
                </a>
            </aside>

            <main class="main-content">

                <header class="topbar">
                    <div>
                        <div class="eyebrow">Panel de control</div>

                        <h1>Resumen administrativo</h1>

                        <p class="welcome">
                            Bienvenido,
                            <%= nombres%>.
                            Gestiona la información de PURIQ.
                        </p>
                    </div>



                    <form action="<%= contexto%>/LogoutServlet" method="post">

                        <!-- Proteccion CSRF -->
                        <input type="hidden"
                               name="csrfToken"
                               value="${sessionScope.csrfToken}">

                        <button type="submit" class="logout">
                            Cerrar sesión
                        </button>

                    </form>


                </header>

                <h2 class="section-heading">Indicadores generales</h2>

                <section class="stats-grid">

                    <article class="stat-card">
                        <div class="stat-icon">♙</div>
                        <div class="stat-label">Usuarios registrados</div>
                        <div class="stat-number">
                            <%= errorEstadisticas ? "—" : totalUsuarios%>
                        </div>
                    </article>

                    <article class="stat-card">
                        <div class="stat-icon">▣</div>
                        <div class="stat-label">Reservas registradas</div>
                        <div class="stat-number">
                            <%= errorEstadisticas ? "—" : totalReservas%>
                        </div>
                    </article>

                    <article class="stat-card">
                        <div class="stat-icon">✉</div>
                        <div class="stat-label">Mensajes de contacto</div>
                        <div class="stat-number">
                            <%= errorEstadisticas ? "—" : totalContactos%>
                        </div>
                    </article>

                    <article class="stat-card">
                        <div class="stat-icon">▤</div>
                        <div class="stat-label">Reclamos registrados</div>
                        <div class="stat-number">
                            <%= errorEstadisticas ? "—" : totalReclamos%>
                        </div>
                    </article>

                </section>

                <h2 class="section-heading">Gestión del sistema</h2>

                <section class="modules-grid">

                    <article class="module-card">
                        <h3>Usuarios</h3>
                        <p>
                            Consulta las cuentas registradas,
                            sus roles y su estado.
                        </p>
                        <a class="module-link"
                           href="<%= contexto%>/admin/usuarios.jsp">
                            Ver usuarios →
                        </a>
                    </article>

                    <article class="module-card">
                        <h3>Reservas</h3>
                        <p>
                            Revisa las reservas y los datos de los viajes.
                        </p>
                        <a class="module-link"
                           href="<%= contexto%>/admin/reservas.jsp">
                            Ver reservas →
                        </a>
                    </article>

                    <article class="module-card">
                        <h3>Contacto</h3>
                        <p>
                            Consulta los mensajes enviados por los visitantes.
                        </p>
                        <a class="volver" href="<%= contexto%>/admin/panel.jsp">
                            ← Volver al panel
                        </a>
                    </article>

                    <article class="module-card">
                        <h3>Reclamos</h3>
                        <p>
                            Consulta los reclamos registrados y su seguimiento.
                        </p>
                        <a class="module-link"
                           href="<%= contexto%>/ReclamosAdminServlet">
                            Ver reclamos →
                        </a>
                    </article>

                </section>

                <% if (errorEstadisticas) { %>
                <div class="notice error">
                    No se pudieron cargar las estadísticas.
                    Verifica la conexión con MySQL y los métodos de AdminDAO.
                </div>
                <% } else {%>
                <div class="notice">
                    Hay <strong><%= usuariosActivos%></strong>
                    usuarios con la cuenta activa de un total de
                    <strong><%= totalUsuarios%></strong> registrados.
                    Este indicador refleja el estado de las cuentas,
                    no quién está conectado en este momento.
                </div>
                <% }%>

            </main>
        </div>

    </body>
</html>
