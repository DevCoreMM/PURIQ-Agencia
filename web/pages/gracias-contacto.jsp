
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Gracias por contactarnos | PURIQ</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/header.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/responsive.css">

    <style>
        .contacto-gracias {
            min-height: 75vh;
            padding: 80px 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #F7F5F0;
            font-family: 'DM Sans', sans-serif;
        }

        .contacto-gracias-card {
            width: 100%;
            max-width: 720px;
            padding: 60px 45px;
            text-align: center;
            background: #FFFFFF;
            border: 1px solid #E8E3D9;
            border-radius: 18px;
            box-shadow: 0 20px 60px rgba(32, 44, 40, 0.08);
            animation: aparecerContacto 0.7s ease both;
        }

        .contacto-gracias-icono {
            width: 82px;
            height: 82px;
            margin: 0 auto 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: #E4EEE7;
            color: #315C48;
            font-size: 40px;
            animation: crecerContacto 0.6s ease 0.2s both;
        }

        .contacto-gracias-etiqueta {
            color: #C87955;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .contacto-gracias-card h1 {
            margin: 16px 0;
            color: #202C28;
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 5vw, 46px);
            font-weight: 600;
            line-height: 1.2;
        }

        .contacto-gracias-texto {
            max-width: 540px;
            margin: 0 auto;
            color: #666C67;
            font-size: 15px;
            line-height: 1.9;
        }

        .contacto-gracias-aviso {
            margin: 30px 0;
            padding: 20px;
            border-left: 3px solid #C87955;
            border-radius: 4px;
            background: #FBF4EF;
            color: #555B56;
            text-align: left;
            font-size: 14px;
            line-height: 1.9;
        }

        .contacto-gracias-boton {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 14px 25px;
            border: 1px solid #202C28;
            border-radius: 6px;
            background: #202C28;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .contacto-gracias-boton:hover {
            background: #C87955;
            border-color: #C87955;
            transform: translateY(-3px);
        }

        .contacto-gracias-secundario {
            display: inline-block;
            margin: 22px 0 0;
            color: #59645D;
            font-size: 13px;
            text-decoration: underline;
            text-underline-offset: 4px;
        }

        .contacto-gracias-secundario:hover {
            color: #C87955;
        }

        @keyframes aparecerContacto {
            from {
                opacity: 0;
                transform: translateY(22px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes crecerContacto {
            from {
                opacity: 0;
                transform: scale(0.6);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        @media (max-width: 600px) {
            .contacto-gracias {
                padding: 45px 15px;
            }

            .contacto-gracias-card {
                padding: 40px 22px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .contacto-gracias-card,
            .contacto-gracias-icono {
                animation: none;
            }
        }
    </style>
</head>

<body>

    <jsp:include page="/componentes/header.jsp" />

    <main class="contacto-gracias">
        <section class="contacto-gracias-card">

            <div class="contacto-gracias-icono" aria-hidden="true">✓</div>

            <span class="contacto-gracias-etiqueta">
                PURIQ · Estamos para ayudarte
            </span>

            <h1>¡Gracias por escribirnos!</h1>

            <p class="contacto-gracias-texto">
                Hemos recibido tu mensaje y agradecemos que te hayas
                puesto en contacto con nosotros. Nos alegra poder ayudarte
                a resolver tus dudas y acompañarte en la planificación
                de tu próxima experiencia de viaje.
            </p>

            <div class="contacto-gracias-aviso">
                <strong>¿Qué sucede ahora?</strong><br>
                Nuestro equipo revisará tu consulta y pronto nos
                comunicaremos contigo a través de los datos que
                proporcionaste para brindarte la información o asistencia
                que necesitas.
                <br><br>
                <strong>¡Gracias por confiar en PURIQ!</strong>
            </div>

            <a class="contacto-gracias-boton"
               href="${pageContext.request.contextPath}/index.jsp">
                Volver al inicio <span>→</span>
            </a>

            <br>

            <a class="contacto-gracias-secundario"
               href="${pageContext.request.contextPath}/pages/paquetes.jsp">
                Explorar nuestros paquetes
            </a>

        </section>
    </main>

    <jsp:include page="/componentes/footer.jsp" />

</body>
</html>
