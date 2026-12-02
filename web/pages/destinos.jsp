<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>PURIQ - Destinos</title>

        <!-- Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <!-- Google Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap"
              rel="stylesheet">

        <!-- Font Awesome -->
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

        <!-- CSS -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/header.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/destinos.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/responsive.css">

    </head>


    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>


        <!-- =========================================
             HERO
        ========================================== -->

        <section class="destinos-hero">

            <div class="destinos-hero-overlay"></div>

            <div class="destinos-hero-content">

                <span class="section-label">
                    DESCUBRE EL PERÚ
                </span>

                <h1>
                    Explora nuestros destinos
                </h1>

                <p>
                    Descubre los lugares más increíbles del Perú y vive
                    experiencias inolvidables con Agencia PURIQ.
                </p>

            </div>

        </section>


        <!-- =========================================
             TÍTULO
        ========================================== -->

        <section class="destinos-section">

            <div class="container">

                <div class="section-heading destinos-heading">

                    <span class="section-label">
                        VIAJA POR EL PERÚ
                    </span>

                    <h2>
                        Destinos disponibles
                    </h2>

                    <p>
                        Elige el próximo lugar que deseas conocer
                    </p>

                </div>


                <!-- =====================================
                     DESTINOS
                ====================================== -->

                <div class="destinations-grid">


                    <!-- CUSCO -->

                    <article class="destination-card">

                        <div class="destination-image">

                            <img src="https://traveler.marriott.com/es/wp-content/uploads/sites/2/2020/12/GI-930824730_MachuPicchu.jpg"
                                 alt="Cusco">

                        </div>

                        <div class="destination-content">

                            <span class="destination-number">
                                01
                            </span>

                            <h3>
                                Cusco
                            </h3>

                            <p>
                                Descubre la magia de la antigua capital inca
                                y maravíllate con Machu Picchu.
                            </p>

                            <a href="${pageContext.request.contextPath}/destinos/destinocusco.jsp"
                               class="destination-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>


                    <!-- LIMA -->

                    <article class="destination-card">

                        <div class="destination-image">

                            <img src="https://media.vogue.mx/photos/5e19fa7ba3810f0008d96d3e/4:3/w_2880,h_2160,c_limit/Lima-%20La%20Costa%20Verde.jpg"
                                 alt="Lima">

                        </div>

                        <div class="destination-content">

                            <span class="destination-number">
                                02
                            </span>

                            <h3>
                                Lima
                            </h3>

                            <p>
                                Explora la vibrante capital peruana, su gastronomía
                                y su rica historia colonial.
                            </p>

                            <a href="${pageContext.request.contextPath}/destinos/destinolima.jsp"
                               class="destination-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>


                    <!-- AREQUIPA -->

                    <article class="destination-card">

                        <div class="destination-image">

                            <img src="https://www.peru.travel/Contenido/Destino/Imagen/es/3/1.2/Principal/Plaza%20de%20Armas%20Arequipa.jpg"
                                 alt="Arequipa">

                        </div>

                        <div class="destination-content">

                            <span class="destination-number">
                                03
                            </span>

                            <h3>
                                Arequipa
                            </h3>

                            <p>
                                Visita la Ciudad Blanca y admira su impresionante
                                arquitectura colonial.
                            </p>

                            <a href="${pageContext.request.contextPath}/destinos/destinoarequipa.jsp"
                               class="destination-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>


                    <!-- IQUITOS -->

                    <article class="destination-card">

                        <div class="destination-image">

                            <img src="https://www.metropolitan-touring.com/wp-content/uploads/2023/10/destination-peru-iquitos-matriz-church-iquitos.webp"
                                 alt="Iquitos">

                        </div>

                        <div class="destination-content">

                            <span class="destination-number">
                                04
                            </span>

                            <h3>
                                Iquitos
                            </h3>

                            <p>
                                Adéntrate en la Amazonía peruana y descubre
                                su increíble biodiversidad.
                            </p>

                            <a href="${pageContext.request.contextPath}/destinos/destinoiquitos.jsp"
                               class="destination-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>


                    <!-- TRUJILLO -->

                    <article class="destination-card">

                        <div class="destination-image">

                            <img src="https://media.traveler.es/photos/62dd18bea031e21bace8385e/master/w_1600%2Cc_limit/GettyImages-694466288.jpg"
                                 alt="Trujillo">

                        </div>

                        <div class="destination-content">

                            <span class="destination-number">
                                05
                            </span>

                            <h3>
                                Trujillo
                            </h3>

                            <p>
                                Conoce la Ciudad de la Eterna Primavera y sus
                                impresionantes ruinas prehispánicas.
                            </p>

                            <a href="${pageContext.request.contextPath}/destinos/destinotrujillo.jsp"
                               class="destination-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>


                    <!-- PUNO -->

                    <article class="destination-card">

                        <div class="destination-image">

                            <img src="https://www.raptravelperu.com/wp-content/uploads/plaza-de-armas-puno.jpg"
                                 alt="Puno">

                        </div>

                        <div class="destination-content">

                            <span class="destination-number">
                                06
                            </span>

                            <h3>
                                Puno
                            </h3>

                            <p>
                                Navega por el Lago Titicaca y descubre las antiguas
                                culturas del altiplano.
                            </p>

                            <a href="${pageContext.request.contextPath}/destinos/destinopuno.jsp"
                               class="destination-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </article>


                </div>

            </div>

        </section>


        <!-- =========================================
             CTA
        ========================================== -->

        <section class="destinos-cta">

            <div class="container">

                <div class="destinos-cta">
                    <div>
                        <span class="section-label">TU PRÓXIMA AVENTURA</span>
                        <h2>¿Ya elegiste tu destino?</h2>
                        <p>Encuentra el paquete ideal para vivir una experiencia inolvidable.</p>
                    </div>

                    <a href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                       class="btn-puriq">
                        Ver paquetes
                        <i class="fas fa-arrow-right"></i>
                    </a>
                </div>

            </div>

        </section>


        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>


        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js">
        </script>

        <!-- JS -->
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

    </body>

</html>