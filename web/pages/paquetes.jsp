<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>PURIQ - Paquetes de viaje</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/header.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/footer.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/paquetes.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/responsive.css">

</head>

<body>

    <jsp:include page="/componentes/header.jsp"/>


    <!-- =========================================
         HERO
    ========================================== -->

    <section class="paquetes-hero">

        <div class="paquetes-hero-overlay"></div>

        <div class="paquetes-hero-content">

            <span class="section-label">
                EXPERIENCIAS PURIQ
            </span>

            <h1>
                Descubre la magia<br>
                del Perú
            </h1>

            <p>
                Explora destinos increíbles y vive experiencias únicas
                con nuestros paquetes turísticos personalizados.
            </p>

            <a href="#paquetes"
               class="btn-puriq">

                Explora ahora

                <i class="fas fa-arrow-down"></i>

            </a>

        </div>

    </section>


    <!-- =========================================
         PAQUETES
    ========================================== -->

    <section class="paquetes-section"
             id="paquetes">

        <div class="paquetes-container">

            <div class="paquetes-heading">

                <span class="section-label">
                    NUESTROS PAQUETES
                </span>

                <h2>
                    Paquetes de viaje<br>
                    en Perú
                </h2>

                <p>
                    Descubre los mejores destinos de nuestro país con
                    nuestros paquetes turísticos diseñados para brindarte
                    una experiencia inolvidable. Desde las alturas de los
                    Andes hasta las profundidades de la Amazonía,
                    tenemos el viaje perfecto para ti.
                </p>

            </div>


            <div class="packages-grid">


                <!-- CUSCO -->

                <article class="package-card">

                    <div class="package-image">

                        <img src="https://www.machupicchu.gob.pe/wp-content/uploads/2020/07/000085043M.jpg"
                             alt="Cusco y Machu Picchu">

                        <span class="package-tag">
                            Más vendido
                        </span>

                        <span class="package-duration">
                            5 días / 4 noches
                        </span>

                    </div>

                    <div class="package-content">

                        <span class="package-number">
                            01
                        </span>

                        <h3>
                            Tour Cusco y Machu Picchu Mágico
                        </h3>

                        <p>
                            Explora la antigua capital inca y maravíllate
                            con una de las 7 maravillas del mundo.
                        </p>

                        <div class="package-features">

                            <span>
                                <i class="fas fa-check"></i>
                                Guía turístico profesional
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Alojamiento 4 estrellas
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Entradas incluidas
                            </span>

                        </div>

                        <div class="package-footer">

                            <div class="package-price">

                                <span class="original-price">
                                    S/ 2,499.00
                                </span>

                                <strong>
                                    S/ 1,999.00
                                </strong>

                            </div>

                            <a href="${pageContext.request.contextPath}/paquetes/paquetecusco.jsp"
                               class="package-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </div>

                </article>


                <!-- PARACAS -->

                <article class="package-card">

                    <div class="package-image">

                        <img src="https://machupicchuviajesperu.com/wp-content/uploads/2025/02/oasis-de-Huacachina-ica-paracas-nazca.webp"
                             alt="Paracas y Huacachina">

                        <span class="package-tag">
                            Oferta
                        </span>

                        <span class="package-duration">
                            3 días / 2 noches
                        </span>

                    </div>

                    <div class="package-content">

                        <span class="package-number">
                            02
                        </span>

                        <h3>
                            Aventura en Paracas y Huacachina
                        </h3>

                        <p>
                            Descubre la belleza de la costa peruana y vive
                            la adrenalina en las dunas.
                        </p>

                        <div class="package-features">

                            <span>
                                <i class="fas fa-check"></i>
                                Tour a Islas Ballestas
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Sandboarding incluido
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Transporte desde Lima
                            </span>

                        </div>

                        <div class="package-footer">

                            <div class="package-price">

                                <strong>
                                    S/ 899.00
                                </strong>

                            </div>

                            <a href="${pageContext.request.contextPath}/paquetes/paqueteparacas.jsp"
                               class="package-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </div>

                </article>


                <!-- IQUITOS -->

                <article class="package-card">

                    <div class="package-image">

                        <img src="https://cuscoperu.b-cdn.net/wp-content/uploads/2025/03/Iquitos.webp"
                             alt="Iquitos">

                        <span class="package-duration">
                            4 días / 3 noches
                        </span>

                    </div>

                    <div class="package-content">

                        <span class="package-number">
                            03
                        </span>

                        <h3>
                            Aventura Amazónica en Iquitos
                        </h3>

                        <p>
                            Sumérgete en la biodiversidad de la selva
                            amazónica peruana.
                        </p>

                        <div class="package-features">

                            <span>
                                <i class="fas fa-check"></i>
                                Lodge en medio de la selva
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Observación de delfines rosados
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Vuelos internos incluidos
                            </span>

                        </div>

                        <div class="package-footer">

                            <div class="package-price">

                                <strong>
                                    S/ 1,999.00
                                </strong>

                            </div>

                            <a href="${pageContext.request.contextPath}/paquetes/paqueteamazonico.jsp"
                               class="package-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </div>

                </article>


                <!-- CORDILLERA -->

                <article class="package-card">

                    <div class="package-image">

                        <img src="https://www.mafearoundtheworld.com/wp-content/uploads/2021/12/IMG_7512-scaled.jpg"
                             alt="Cordillera Blanca">

                        <span class="package-duration">
                            4 días / 3 noches
                        </span>

                    </div>

                    <div class="package-content">

                        <span class="package-number">
                            04
                        </span>

                        <h3>
                            Trekking en la Cordillera Blanca
                        </h3>

                        <p>
                            Aventúrate en las montañas más espectaculares
                            de los Andes peruanos.
                        </p>

                        <div class="package-features">

                            <span>
                                <i class="fas fa-check"></i>
                                Guía de montaña certificado
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Equipo de camping incluido
                            </span>

                            <span>
                                <i class="fas fa-check"></i>
                                Visita a la Laguna 69
                            </span>

                        </div>

                        <div class="package-footer">

                            <div class="package-price">

                                <strong>
                                    S/ 1,999.00
                                </strong>

                            </div>

                            <a href="${pageContext.request.contextPath}/paquetes/paquetecordillera.jsp"
                               class="package-button">

                                Ver detalles

                                <i class="fas fa-arrow-right"></i>

                            </a>

                        </div>

                    </div>

                </article>


            </div>

        </div>

    </section>


    <jsp:include page="/componentes/footer.jsp"/>


    <script src="${pageContext.request.contextPath}/js/app.js"></script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
s
</html>