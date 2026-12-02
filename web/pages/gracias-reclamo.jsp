
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String idTexto = request.getParameter("id");
    int idReclamo = 0;

    if (idTexto != null && idTexto.matches("\\d{1,10}")) {
        try {
            idReclamo = Integer.parseInt(idTexto);
        } catch (NumberFormatException e) {
            idReclamo = 0;
        }
    }

    if (idReclamo <= 0) {
        response.sendRedirect(
            request.getContextPath() + "/pages/reclamos.jsp"
        );
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reclamo registrado | PURIQ</title>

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
        .gracias-reclamo {
            min-height: 75vh;
            padding: 80px 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #F7F5F0;
            font-family: 'DM Sans', sans-serif;
        }

        .gracias-card {
            width: 100%;
            max-width: 720px;
            padding: 60px 45px;
            text-align: center;
            background: #FFFFFF;
            border: 1px solid #E8E3D9;
            border-radius: 18px;
            box-shadow: 0 20px 60px rgba(32, 44, 40, 0.08);
            animation: aparecer 0.7s ease both;
        }

        .gracias-icono {
            width: 82px;
            height: 82px;
            margin: 0 auto 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: #E4EEE7;
            color: #315C48;
            font-size: 42px;
            animation: crecer 0.6s ease 0.2s both;
        }

        .gracias-etiqueta {
            color: #C87955;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .gracias-card h1 {
            margin: 16px 0;
            color: #202C28;
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 5vw, 46px);
            font-weight: 600;
            line-height: 1.2;
        }

        .gracias-texto {
            max-width: 540px;
            margin: 0 auto;
            color: #666C67;
            font-size: 15px;
            line-height: 1.9;
        }

        .gracias-numero {
            margin: 30px auto;
            padding: 20px;
            max-width: 360px;
            background: #F7F5F0;
            border-radius: 10px;
        }

        .gracias-numero span {
            display: block;
            margin-bottom: 8px;
            color: #727771;
            font-size: 12px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .gracias-numero strong {
            color: #202C28;
            font-size: 27px;
            letter-spacing: 2px;
        }

        .gracias-aviso {
            margin: 25px 0 30px;
            padding: 17px 20px;
            border-left: 3px solid #C87955;
            background: #FBF4EF;
            color: #555B56;
            text-align: left;
            font-size: 14px;
            line-height: 1.8;
        }

        .gracias-boton {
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

        .gracias-boton:hover {
            background: #C87955;
            border-color: #C87955;
            transform: translateY(-3px);
        }

        @keyframes aparecer {
            from {
                opacity: 0;
                transform: translateY(22px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes crecer {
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
            .gracias-reclamo {
                padding: 45px 15px;
            }

            .gracias-card {
                padding: 40px 22px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .gracias-card, .gracias-icono {
                animation: none;
            }
        }
    </style>
</head>
<body>

    <jsp:include page="/componentes/header.jsp" />

    <main class="gracias-reclamo">
        <section class="gracias-card">

            <div class="gracias-icono" aria-hidden="true">✓</div>

            <span class="gracias-etiqueta">PURIQ · Atención al cliente</span>

            <h1>¡Gracias por comunicarte con nosotros!</h1>

            <p class="gracias-texto">
                Tu reclamo ha sido registrado correctamente.
                Agradecemos que nos hayas informado sobre tu experiencia.
                Tu opinión nos ayuda a identificar oportunidades de mejora
                y a brindarte un mejor servicio.
            </p>

            <div class="gracias-numero">
                <span>Número de tu reclamo</span>
                <strong>#<%= idReclamo %></strong>
            </div>

            <div class="gracias-aviso">
                <strong>¿Qué sigue ahora?</strong><br>
                Revisaremos la información que nos proporcionaste y nos
                pondremos en contacto contigo a través de los datos registrados
                para atender tu solicitud. Gracias por tu paciencia mientras
                continuamos mejorando nuestros servicios.
            </div>

            <a class="gracias-boton"
               href="${pageContext.request.contextPath}/index.jsp">
                Volver al inicio <span>→</span>
            </a>

        </section>
    </main>

    <jsp:include page="/componentes/footer.jsp" />

</body>
</html>
