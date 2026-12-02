<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Experiencias | PURIQ</title>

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
        <!-- CSS -->
        <!-- CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">

        <!-- CSS de experiencias -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/experiencias.css">
    </head>

    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>


        <!-- HERO -->
        <section class="experiencias-hero">

            <div class="experiencias-hero-content">

                <span class="section-label">
                    EXPERIENCIAS PURIQ
                </span>

                <h1>
                    Descubre el Perú<br>
                    antes de viajar
                </h1>

                <p>
                    Explora experiencias, destinos y aventuras antes
                    de realizar tu próximo viaje con Agencia PURIQ.
                </p>

                <a href="#videos-experiencias"
                   class="experiencias-hero-btn">

                    Explorar experiencias
                    <i class="fas fa-arrow-down"></i>

                </a>

            </div>

        </section>


        <!-- INTRODUCCIÓN -->
        <section class="experiencias-intro">

            <div class="experiencias-intro-content">

                <span class="section-label">
                    INSPÍRATE
                </span>

                <h2>
                    Vive la experiencia<br>
                    antes de viajar
                </h2>

                <p>
                    Conoce algunos de los destinos más increíbles del Perú
                    a través de nuestros videos. Descubre sus paisajes,
                    cultura, historia y aventuras.
                </p>

            </div>

        </section>


        <!-- VIDEOS -->
        <section class="videos-section" id="videos-experiencias">

            <div class="videos-container">

                <div class="videos-grid">


                    <!-- 01 MACHU PICCHU -->
                    <article class="video-card">

                        <div class="video-container">

                            <iframe
                                src="https://www.youtube.com/embed/nK3-GEL5jCY"
                                title="Machu Picchu"
                                loading="lazy"
                                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                allowfullscreen>
                            </iframe>

                        </div>

                        <div class="video-info">

                            <span class="video-number">
                                01
                            </span>

                            <h3>
                                Machu Picchu — La ciudad perdida
                            </h3>

                            <p>
                                Descubre la magia de la ciudadela inca más famosa
                                del mundo y conoce uno de los principales atractivos
                                turísticos del Perú.
                            </p>

                        </div>

                    </article>


                    <!-- 02 PARACAS -->
                    <article class="video-card">

                        <div class="video-container">

                            <iframe
                                src="https://www.youtube.com/embed/NHSYM0U90w4"
                                title="Paracas y las Islas Ballestas"
                                loading="lazy"
                                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                allowfullscreen>
                            </iframe>

                        </div>

                        <div class="video-info">

                            <span class="video-number">
                                02
                            </span>

                            <h3>
                                Paracas y las Islas Ballestas
                            </h3>

                            <p>
                                Conoce la Reserva Nacional de Paracas, las Islas
                                Ballestas y los increíbles paisajes donde el
                                desierto se encuentra con el mar.
                            </p>

                        </div>

                    </article>


                    <!-- 03 PUNO -->
                    <article class="video-card">

                        <div class="video-container">

                            <iframe
                                src="https://www.youtube.com/embed/X16unz44D-Q"
                                title="Puno y el Lago Titicaca"
                                loading="lazy"
                                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                allowfullscreen>
                            </iframe>

                        </div>

                        <div class="video-info">

                            <span class="video-number">
                                03
                            </span>

                            <h3>
                                Puno y el Lago Titicaca
                            </h3>

                            <p>
                                Explora Puno, el Lago Titicaca, las islas de Los Uros
                                y Taquile en una experiencia por el altiplano peruano.
                            </p>

                        </div>

                    </article>


                    <!-- 04 LIMA -->
                    <article class="video-card">

                        <div class="video-container">

                            <iframe
                                src="https://www.youtube.com/embed/JWZhT3Jik0c"
                                title="Lima y la Costa Verde"
                                loading="lazy"
                                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                allowfullscreen>
                            </iframe>

                        </div>

                        <div class="video-info">

                            <span class="video-number">
                                04
                            </span>

                            <h3>
                                Lima y la Costa Verde
                            </h3>

                            <p>
                                Descubre la Costa Verde y los paisajes de
                                Miraflores desde una perspectiva diferente.
                            </p>

                        </div>

                    </article>


                    <!-- 05 PERÚ -->
                    <article class="video-card video-card-full">

                        <div class="video-container">

                            <iframe
                                src="https://www.youtube.com/embed/4iNuB7Ii3zg"
                                title="Maravillas del Perú"
                                loading="lazy"
                                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                allowfullscreen>
                            </iframe>

                        </div>

                        <div class="video-info">

                            <span class="video-number">
                                05
                            </span>

                            <h3>
                                Maravillas del Perú
                            </h3>

                            <p>
                                Un recorrido por algunos de los lugares más
                                impresionantes del Perú, desde Lima y Cusco
                                hasta los Andes y la Amazonía.
                            </p>

                        </div>

                    </article>

                </div>

            </div>

        </section>


        <!-- CTA -->
        <section class="experiencias-cta">

            <div class="experiencias-cta-content">

                <span class="section-label">
                    TU PRÓXIMA AVENTURA
                </span>

                <h2>
                    ¿Listo para<br>
                    conocer el Perú?
                </h2>

                <p>
                    Encuentra el destino perfecto y comienza a planificar
                    una experiencia que recordarás para siempre.
                </p>

            </div>

            <a href="${pageContext.request.contextPath}/pages/paquetes.jsp"
               class="btn-puriq">

                Ver paquetes

                <i class="fas fa-arrow-right"></i>

            </a>

        </section>


        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>


        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

        <!-- App JS -->
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

    </body>

</html>