
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Verificar si el usuario tiene una sesion activa
    boolean usuarioConectado =
        session.getAttribute("usuarioId") != null;
 //hola
    // Verificar si el usuario es administrador
    boolean esAdmin =
        usuarioConectado &&
        "ADMIN".equals(session.getAttribute("usuarioRol"));

    String enlaceCuenta;
    String textoCuenta;

    // Redireccion segun el tipo de usuario
    if (esAdmin) {

        enlaceCuenta = request.getContextPath()
                + "/admin/panel.jsp";

        textoCuenta = "Panel administrativo";

    } else if (usuarioConectado) {

        enlaceCuenta = request.getContextPath()
                + "/MiCuentaServlet";

        textoCuenta = "Mi cuenta";

    } else {

        enlaceCuenta = request.getContextPath()
                + "/usuario/login.jsp";

        textoCuenta = "Iniciar sesión";
    }
%>

<header class="site-header">
   

    <div class="header-container">

        <!-- LOGO -->
        <a href="${pageContext.request.contextPath}/index.jsp"
           class="brand">

            <img src="${pageContext.request.contextPath}/img/logo/logo-puriq.png"
                 alt="PURIQ">

        </a>

        <!-- NAVEGACIÓN -->
        <nav class="main-nav" id="mainNav">

            <a href="${pageContext.request.contextPath}/pages/destinos.jsp">
                Destinos
            </a>

            <a href="${pageContext.request.contextPath}/pages/paquetes.jsp">
                Paquetes
            </a>

            <a href="${pageContext.request.contextPath}/pages/experiencias.jsp">
                Experiencias
            </a>

            <a href="${pageContext.request.contextPath}/pages/nosotros.jsp">
                Nosotros
            </a>

            <a href="${pageContext.request.contextPath}/pages/contacto.jsp">
                Contacto
            </a>

        </nav>

        <!-- ACCIONES -->
        <div class="header-actions">

            <a href="<%= enlaceCuenta %>" class="account-link">
                <%= textoCuenta %>
            </a>

            <button type="button"
                    class="menu-toggle"
                    id="menuToggle"
                    aria-label="Abrir menú"
                    aria-expanded="false">

                <span></span>
                <span></span>

            </button>

        </div>

    </div>

    <!-- MENÚ MÓVIL -->
    <div class="mobile-menu" id="mobileMenu">

        <a href="${pageContext.request.contextPath}/pages/destinos.jsp">
            Destinos
        </a>

        <a href="${pageContext.request.contextPath}/pages/paquetes.jsp">
            Paquetes
        </a>

        <a href="${pageContext.request.contextPath}/pages/experiencias.jsp">
            Experiencias
        </a>

        <a href="${pageContext.request.contextPath}/pages/nosotros.jsp">
            Nosotros
        </a>

        <a href="${pageContext.request.contextPath}/pages/contacto.jsp">
            Contacto
        </a>

        <a href="<%= enlaceCuenta %>">
            <%= textoCuenta %>
        </a>

    </div>

</header>
