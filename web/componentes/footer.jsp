<%@page contentType="text/html" pageEncoding="UTF-8"%>

<footer class="site-footer">

    <div class="footer-container">

        <!-- MARCA -->
        <div class="footer-brand">

            <a href="${pageContext.request.contextPath}/index.jsp">

                <img src="${pageContext.request.contextPath}/img/logo/logo-puriq.png"
                     alt="PURIQ">

            </a>

            <p>
                Viajes que se convierten
                <br>
                en historias.
            </p>

        </div>


        <!-- EXPLORA -->
        <div class="footer-column">

            <h3>
                Explora
            </h3>

            <a href="${pageContext.request.contextPath}/pages/destinos.jsp">
                Destinos
            </a>

            <a href="${pageContext.request.contextPath}/pages/paquetes.jsp">
                Paquetes
            </a>

            <a href="${pageContext.request.contextPath}/pages/experiencias.jsp">
                Experiencias
            </a>

        </div>


        <div class="footer-column">

            <h3>PURIQ</h3>

            <a href="${pageContext.request.contextPath}/pages/nosotros.jsp">
                Nosotros
            </a>

            <a href="${pageContext.request.contextPath}/pages/contacto.jsp">
                Contacto
            </a>

            <a href="${pageContext.request.contextPath}/pages/preguntas-frecuentes.jsp">
                Preguntas frecuentes
            </a>


            <a href="${pageContext.request.contextPath}/pages/reclamos.jsp"
               class="btn-footer-reclamos">
                <span>Presentar un reclamo</span>
                <span class="btn-reclamos-flecha" aria-hidden="true">↗</span>
            </a>

        </div>

        <!-- CONTACTO -->
        <div class="footer-column footer-contact">

            <h3>
                Contacto
            </h3>

            <p>
                Ica, Perú
            </p>

            <p>
                contacto@puriq.pe
            </p>

            <p>
                +51 900 000 000
            </p>

        </div>

    </div>


    <!-- PARTE INFERIOR -->

    <div class="footer-bottom">

        <p>
            © 2026 PURIQ. Todos los derechos reservados.
        </p>


        <div class="footer-social">

            <a href="#">
                Instagram
            </a>

            <a href="#">
                Facebook
            </a>

            <a href="#">
                TikTok
            </a>

        </div>

    </div>

    <script src="${pageContext.request.contextPath}/js/menu.js"></script>

</footer>