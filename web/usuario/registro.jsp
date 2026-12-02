
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Crear cuenta - PURIQ</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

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
                    <span>VIAJA CON PURIQ</span>
                    <h1>Tu próxima historia comienza aquí.</h1>
                    <p>Crea tu cuenta y prepárate para descubrir nuevos destinos.</p>
                </div>
            </section>

            <section class="auth-content">
                <div class="auth-card">
                    <span class="section-label">ÚNETE A PURIQ</span>
                    <h2>Crea tu cuenta</h2>
                    <p class="auth-description">Completa tus datos para registrarte.</p>


                    <%
                        String error = request.getParameter("error");
                        String mensaje = null;

                        if ("datos".equals(error)) {
                            mensaje = "Completa correctamente todos los campos obligatorios.";
                        } else if ("password".equals(error)) {
                            mensaje = "Las contraseñas no coinciden.";
                        } else if ("longitud".equals(error)) {
                            mensaje = "La contraseña debe tener al menos 8 caracteres.";
                        } else if ("correo".equals(error)) {
                            mensaje = "Este correo ya está registrado.";
                        }

                        if (mensaje != null) {
                    %>
                    <div class="alert alert-danger" role="alert">
                        <%= mensaje%>
                    </div>
                    <%
                        }
                    %>


                    <form action="${pageContext.request.contextPath}/RegistroServlet"
                          method="post">

                        <div class="auth-form-row">
                            <div class="auth-field">
                                <label for="nombres">Nombres</label>
                                <input type="text" id="nombres" name="nombres"
                                       maxlength="100" autocomplete="given-name"
                                       placeholder="Tus nombres" required>
                            </div>

                            <div class="auth-field">
                                <label for="apellidos">Apellidos</label>
                                <input type="text" id="apellidos" name="apellidos"
                                       maxlength="100" autocomplete="family-name"
                                       placeholder="Tus apellidos" required>
                            </div>
                        </div>

                        <div class="auth-field">
                            <label for="correo">Correo electrónico</label>
                            <input type="email" id="correo" name="correo"
                                   maxlength="150" autocomplete="email"
                                   placeholder="tucorreo@email.com" required>
                        </div>

                        <div class="auth-field">
                            <label for="telefono">Teléfono</label>
                            <input type="tel" id="telefono" name="telefono"
                                   maxlength="20" autocomplete="tel"
                                   placeholder="+51 900 000 000">
                        </div>

                        <div class="auth-field">
                            <label for="password">Contraseña</label>
                            <input type="password" id="password" name="password"
                                   minlength="8" autocomplete="new-password"
                                   placeholder="Mínimo 8 caracteres" required>
                        </div>

                        <div class="auth-field">
                            <label for="confirmarPassword">Confirmar contraseña</label>
                            <input type="password" id="confirmarPassword"
                                   name="confirmarPassword"
                                   minlength="8" autocomplete="new-password"
                                   placeholder="Repite tu contraseña" required>
                        </div>

                        <button type="submit" class="auth-button">
                            Crear cuenta <i class="fas fa-arrow-right"></i>
                        </button>
                    </form>

                    <p class="auth-switch">
                        ¿Ya tienes una cuenta?
                        <a href="${pageContext.request.contextPath}/usuario/login.jsp">
                            Inicia sesión
                        </a>
                    </p>
                </div>
            </section>
        </main>

        <jsp:include page="/componentes/footer.jsp"/>

        <script src="${pageContext.request.contextPath}/js/app.js"></script>
    </body>
</html>
