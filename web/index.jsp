<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

    <head>

        <meta charset="UTF-8">

        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>PURIQ - Viajes con sentido</title>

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

        <!-- CSS PURIQ -->

        <!-- CSS PURIQ -->
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/header.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/footer.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/index.css">

        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/responsive.css">




    </head>

    <body>

        <!-- HEADER -->
        <jsp:include page="/componentes/header.jsp"/>


        <!-- HERO -->
        <section class="puriq-hero">

            <div class="hero-overlay"></div>

            <div class="hero-content">

                <p class="hero-label">
                    AGENCIA DE VIAJES PURIQ
                </p>

                <h1>
                    Descubre el mundo
                    <br>
                    <span>con nosotros</span>
                </h1>

                <div class="registro-banner">

                    <p>
                        Regístrate gratis y recibe promociones exclusivas
                        y novedades sobre nuestros destinos.
                    </p>

                    <a href="${pageContext.request.contextPath}/usuario/registro.jsp"
                       class="btn-puriq">
                        Regístrate
                    </a>

                </div>

            </div>

        </section>


        <!-- VIAJAR SEGURO -->
        <section class="travel-safe">

            <div class="container">

                <div class="section-heading">

                    <span class="section-label">
                        VIAJA CON CONFIANZA
                    </span>

                    <h2>
                        ¡A viajar seguro!
                    </h2>

                    <p>
                        Preocupados por nuestros pasajeros y colaboradores en brindarles
                        la confianza y garantizarles que estamos cumpliendo con los más
                        altos estándares de calidad en seguridad vial y sanitaria.
                    </p>

                </div>


                <div class="row g-4 travel-safe-items">

                    <div class="col-lg-6">

                        <article class="travel-safe-item">

                            <div class="travel-image">

                                <img src="${pageContext.request.contextPath}/img/logo/nuestraflota.jpg"
     alt="Nuestra flota">

                            </div>

                            <div class="travel-text">

                                <span class="card-number">
                                    01
                                </span>

                                <h3>
                                    Nuestra flota
                                </h3>

                                <p>
                                    Contamos con la flota de bus más moderna en Perú
                                    para garantizar un viaje cómodo y tranquilo.
                                </p>

                            </div>

                        </article>

                    </div>


                    <div class="col-lg-6">

                        <article class="travel-safe-item">

                            <div class="travel-image">

                                <img src="https://wapa.cronosmedia.glr.pe/original/2021/09/08/61390f4650af5e556075cc0d.jpg"
                                     alt="Destinos">

                            </div>

                            <div class="travel-text">

                                <span class="card-number">
                                    02
                                </span>

                                <h3>
                                    Destinos
                                </h3>

                                <p>
                                    ¡Enamórate más del Perú! Aquí podrás conocer un poco
                                    más de cada destino al que vamos.
                                </p>

                            </div>

                        </article>

                    </div>

                </div>

            </div>

        </section>


        <!-- CARACTERÍSTICAS -->
        <section class="features">

            <div class="container">

                <div class="row g-0">

                    <div class="col-lg-3 col-md-6">

                        <div class="feature">

                            <i class="fas fa-building"></i>

                            <h3>
                                Empresa 100% Peruana
                            </h3>

                            <p>
                                Orgullosos de nuestras raíces y tradiciones
                            </p>

                        </div>

                    </div>


                    <div class="col-lg-3 col-md-6">

                        <div class="feature">

                            <i class="fas fa-clock"></i>

                            <h3>
                                43 Años de experiencia
                            </h3>

                            <p>
                                Brindando servicios de calidad desde 1980
                            </p>

                        </div>

                    </div>


                    <div class="col-lg-3 col-md-6">

                        <div class="feature">

                            <i class="fas fa-map-marked-alt"></i>

                            <h3>
                                22 Destinos nacionales
                            </h3>

                            <p>
                                Explora la diversidad de nuestro hermoso país
                            </p>

                        </div>

                    </div>


                    <div class="col-lg-3 col-md-6">

                        <div class="feature">

                            <i class="fas fa-users"></i>

                            <h3>
                                +5 Millones de clientes
                            </h3>

                            <p>
                                Confianza respaldada por millones de viajeros
                            </p>

                        </div>

                    </div>

                </div>

            </div>

        </section>


        <!-- PAQUETES POPULARES -->
        <section class="popular-packages">

            <div class="container">

                <div class="section-heading">

                    <span class="section-label">
                        DESCUBRE EL PERÚ
                    </span>

                    <h2>
                        Paquetes más populares
                    </h2>

                    <p>
                        Escoge el destino de tus sueños y déjanos el resto
                    </p>

                </div>


                <div class="row g-4 packages">


                    <!-- CUSCO -->
                    <div class="col-lg-4 col-md-6">

                        <article class="package">

                            <div class="package-image">

                                <img src="https://machupicchuviajesperu.com/wp-content/uploads/2022/05/packages-in-cusco.jpg"
                                     alt="Cusco y Machu Picchu">

                            </div>

                            <div class="package-content">

                                <span class="package-location">
                                    CUSCO
                                </span>

                                <h3>
                                    Paquete a Cusco
                                </h3>

                                <p>
                                    Duración: 5 días / 4 noches
                                </p>

                                <p class="package-price">
                                    Desde:
                                    <strong>S/ 1,999.00</strong>
                                </p>

                                <a href="${pageContext.request.contextPath}/paquetes/paquetecusco.jsp"
                                   class="package-button">
                                    Ver detalles
                                    <i class="fas fa-arrow-right"></i>
                                </a>

                            </div>

                        </article>

                    </div>


                    <!-- PARACAS -->
                    <div class="col-lg-4 col-md-6">

                        <article class="package">

                            <div class="package-image">

                                <img src="https://taitalindo.com/media/images/big/main_345-768.jpg"
                                     alt="Paracas y Huacachina">

                            </div>

                            <div class="package-content">

                                <span class="package-location">
                                    ICA
                                </span>

                                <h3>
                                    Paquete a Paracas
                                </h3>

                                <p>
                                    Duración: 3 días / 2 noches
                                </p>

                                <p class="package-price">
                                    Desde:
                                    <strong>S/ 899.00</strong>
                                </p>

                                <a href="${pageContext.request.contextPath}/paquetes/paqueteparacas.jsp"
                                   class="package-button">
                                    Ver detalles
                                    <i class="fas fa-arrow-right"></i>
                                </a>

                            </div>

                        </article>

                    </div>


                    <!-- IQUITOS -->
                    <div class="col-lg-4 col-md-6">

                        <article class="package">

                            <div class="package-image">

                                <img src="https://www.camepe.com/wp-content/uploads/2020/02/iquitos1.jpg"
                                     alt="Iquitos">

                            </div>

                            <div class="package-content">

                                <span class="package-location">
                                    IQUITOS
                                </span>

                                <h3>
                                    Paquete a Iquitos
                                </h3>

                                <p>
                                    Duración: 4 días / 3 noches
                                </p>

                                <p class="package-price">
                                    Desde:
                                    <strong>S/ 1,999.00</strong>
                                </p>

                                <a href="${pageContext.request.contextPath}/paquetes/paqueteamazonico.jsp"
                                   class="package-button">
                                    Ver detalles
                                    <i class="fas fa-arrow-right"></i>
                                </a>

                            </div>

                        </article>

                    </div>

                </div>

            </div>

        </section>


        <!-- CTA FINAL -->
        <section class="puriq-cta">

            <div class="container">

                <div class="cta-content">

                    <span class="section-label">
                        TU PRÓXIMA AVENTURA
                    </span>

                    <h2>
                        El Perú te está esperando
                    </h2>

                    <p>
                        Explora nuestros destinos y encuentra la experiencia
                        perfecta para tu próximo viaje.
                    </p>

                    <a href="${pageContext.request.contextPath}/pages/paquetes.jsp"
                       class="btn-puriq btn-light">
                        Explorar paquetes
                    </a>

                </div>

            </div>

        </section>


        <!-- FOOTER -->
        <jsp:include page="/componentes/footer.jsp"/>


        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js">
        </script>

        <!-- JS PURIQ -->
        <script src="${pageContext.request.contextPath}/js/app.js"></script>

    </body>

</html>