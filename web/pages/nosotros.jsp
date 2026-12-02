<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Nosotros - PURIQ</title>

        <!-- Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <!-- Google Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap"
              rel="stylesheet">

        <!-- Font Awesome -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
              rel="stylesheet">

        <!-- CSS PURIQ -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/header.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/nosotros.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/responsive.css">
    </head>

    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>


        <!-- =========================
             HERO
        ========================== -->

        <section class="nosotros-hero">

            <div class="nosotros-hero-overlay"></div>

            <div class="nosotros-hero-content">

                <span class="section-label">
                    CONÓCENOS
                </span>

                <h1>
                    Viajes con<br>
                    <em>sentido</em>
                </h1>

                <p>
                    Somos una agencia peruana que busca conectar
                    a cada viajero con experiencias únicas.
                </p>

            </div>

        </section>


        <!-- =========================
     INTRODUCCIÓN
========================== -->

        <section class="nosotros-intro">

            <div class="nosotros-intro-content">

                <span class="section-label">
                    SOBRE PURIQ
                </span>

                <h2>
                    Descubre el Perú
                    <span>de una manera diferente.</span>
                </h2>

                <div class="intro-text">

                    <p>
                        En PURIQ creemos que viajar no consiste solamente
                        en conocer nuevos lugares, sino en vivir experiencias
                        que permanezcan en la memoria.
                    </p>

                    <p>
                        Nuestra propuesta busca presentar de manera clara
                        y organizada los destinos y paquetes turísticos,
                        facilitando que cada viajero encuentre una experiencia
                        adecuada para su próximo viaje.
                    </p>

                </div>

            </div>

        </section>


        <!-- =========================
             ESTADÍSTICAS
        ========================== -->

        <section class="nosotros-stats">

            <div class="stats-grid">

                <div class="stat-item">

                    <span class="stat-number">
                        100%
                    </span>

                    <h3>
                        Empresa peruana
                    </h3>

                    <p>
                        Orgullosos de nuestras raíces
                        y tradiciones.
                    </p>

                </div>


                <div class="stat-item">

                    <span class="stat-number">
                        43
                    </span>

                    <h3>
                        Años de experiencia
                    </h3>

                    <p>
                        Brindando servicios de calidad
                        desde 1980.
                    </p>

                </div>


                <div class="stat-item">

                    <span class="stat-number">
                        22
                    </span>

                    <h3>
                        Destinos nacionales
                    </h3>

                    <p>
                        Explora la diversidad
                        de nuestro hermoso país.
                    </p>

                </div>


                <div class="stat-item">

                    <span class="stat-number">
                        +5M
                    </span>

                    <h3>
                        Clientes
                    </h3>

                    <p>
                        Confianza respaldada
                        por millones de viajeros.
                    </p>

                </div>

            </div>

        </section>


        <!-- =========================
             MISIÓN Y VISIÓN
        ========================== -->

        <section class="mision-vision">

            <div class="mv-container">

                <div class="mv-image">

                    <img
                        src="https://terandes.com/wp-content/uploads/2024/02/Trekking.webp"
                        alt="Paisaje de Perú">

                </div>


                <div class="mv-content">

                    <span class="section-label">
                        NUESTRO PROPÓSITO
                    </span>

                    <div class="mv-item">

                        <div class="mv-icon">
                            <i class="fas fa-compass"></i>
                        </div>

                        <div>
                            <h2>
                                Misión
                            </h2>

                            <p>
                                Brindar información turística clara,
                                atractiva y accesible sobre paquetes
                                y destinos, mediante una plataforma
                                web moderna que mejore la experiencia
                                del usuario y fortalezca la presencia
                                digital de la Agencia de Viajes PURIQ.
                            </p>
                        </div>

                    </div>


                    <div class="mv-item">

                        <div class="mv-icon">
                            <i class="fas fa-eye"></i>
                        </div>

                        <div>
                            <h2>
                                Visión
                            </h2>

                            <p>
                                Ser una agencia de viajes reconocida
                                por su imagen digital, la presentación
                                organizada de sus servicios y por
                                ofrecer a sus usuarios una experiencia
                                web confiable, dinámica y responsiva.
                            </p>
                        </div>

                    </div>

                </div>

            </div>

        </section>


        <!-- =========================
             VALORES
        ========================== -->

        <section class="valores">

            <div class="valores-header">

                <span class="section-label">
                    LO QUE NOS DEFINE
                </span>

                <h2>
                    Más que un viaje,
                    <span>una experiencia.</span>
                </h2>

            </div>


            <div class="valores-grid">

                <article class="valor-card">

                    <span class="valor-number">
                        01
                    </span>

                    <i class="fas fa-heart"></i>

                    <h3>
                        Pasión
                    </h3>

                    <p>
                        Nos apasiona mostrar la riqueza
                        cultural y natural del Perú.
                    </p>

                </article>


                <article class="valor-card">

                    <span class="valor-number">
                        02
                    </span>

                    <i class="fas fa-handshake"></i>

                    <h3>
                        Confianza
                    </h3>

                    <p>
                        Buscamos generar seguridad y
                        confianza en cada experiencia.
                    </p>

                </article>


                <article class="valor-card">

                    <span class="valor-number">
                        03
                    </span>

                    <i class="fas fa-map-marked-alt"></i>

                    <h3>
                        Experiencia
                    </h3>

                    <p>
                        Diseñamos alternativas para que
                        cada viaje sea especial.
                    </p>

                </article>


                <article class="valor-card">

                    <span class="valor-number">
                        04
                    </span>

                    <i class="fas fa-leaf"></i>

                    <h3>
                        Identidad
                    </h3>

                    <p>
                        Valoramos nuestras raíces,
                        tradiciones y destinos.
                    </p>

                </article>

            </div>

        </section>


        <!-- =========================
             CTA
        ========================== -->

        <section class="nosotros-cta">

            <div class="nosotros-cta-content">

                <span class="section-label">
                    TU PRÓXIMA AVENTURA
                </span>

                <h2>
                    El Perú está
                    esperando por ti.
                </h2>

                <p>
                    Explora nuestros destinos y encuentra
                    el paquete perfecto para tu próxima aventura.
                </p>

                <a href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                   class="btn-puriq">

                    Ver paquetes

                    <i class="fas fa-arrow-right"></i>

                </a>

            </div>

        </section>


        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>


        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

        <!-- PURIQ JS -->
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

    </body>

</html>