```jsp
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar sesión | PURIQ</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/registro.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive.css">
</head>
<body>

<jsp:include page="/componentes/header.jsp"/>

<main class="auth-page">
    <section class="auth-image">
        <div class="auth-image-content">
            <span>BIENVENIDO A PURIQ</span>
            <h1>Tu próxima aventura comienza aquí.</h1>
            <p>Ingresa a tu cuenta y continúa descubriendo el Perú.</p>
        </div>
    </section>

    <section class="auth-content">
        <div class="auth-card">
            <span class="section-label">TU CUENTA PURIQ</span>
            <h2>Iniciar sesión</h2>
            <p class="auth-description">
                Ingresa tus datos para acceder a tu cuenta.
            </p>

            <% if ("1".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger" role="alert">
                    Correo o contraseña incorrectos.
                </div>
            <% } %>

            <% if ("1".equals(request.getParameter("registro"))) { %>
                <div class="alert alert-success" role="alert">
                    Registro completado. Ya puedes iniciar sesión.
                </div>
            <% } %>

            <% if ("1".equals(request.getParameter("sesion"))) { %>
                <div class="alert alert-info" role="alert">
                    Inicia sesión para continuar.
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/LoginServlet" method="post" class="auth-form">
                <div class="auth-field">
                    <label for="correo">Correo electrónico</label>
                    <input type="email" id="correo" name="correo"
                           placeholder="tucorreo@ejemplo.com" required autocomplete="email">
                </div>

                <div class="auth-field">
                    <label for="password">Contraseña</label>
                    <input type="password" id="password" name="password"
                           placeholder="Ingresa tu contraseña" required autocomplete="current-password">
                </div>

                <button type="submit" class="auth-button">
                    Iniciar sesión <i class="fas fa-arrow-right"></i>
                </button>
            </form>

            <p class="auth-switch">
                ¿Todavía no tienes una cuenta?
                <a href="${pageContext.request.contextPath}/usuario/registro.jsp">Regístrate aquí</a>
            </p>
        </div>
    </section>
</main>

<jsp:include page="/componentes/footer.jsp"/>

</body>
</html>
```