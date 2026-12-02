package servlets;

import java.security.SecureRandom;
import java.util.Base64;
import api.ReservaApiClient;
import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private static final SecureRandom RANDOM
            = new SecureRandom();

    private String generarCsrfToken() {

        byte[] bytes = new byte[32];

        RANDOM.nextBytes(bytes);

        return Base64.getUrlEncoder()
                .withoutPadding()
                .encodeToString(bytes);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String contexto = request.getContextPath();

        if (correo == null || password == null
                || correo.trim().isEmpty() || password.isEmpty()) {

            response.sendRedirect(
                    contexto + "/usuario/login.jsp?error=1");
            return;
        }

        correo = correo.trim().toLowerCase();

        String sql = "SELECT id_usuario, nombres, apellidos, correo, "
                + "telefono, password_hash, rol "
                + "FROM usuarios WHERE correo = ? AND estado = TRUE";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, correo);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String hashGuardado = rs.getString("password_hash");

                    if (hashGuardado != null
                            && BCrypt.checkpw(password, hashGuardado)) {

                        String rol = rs.getString("rol");

                        if (rol == null) {
                            rol = "CLIENTE";
                        }

                        rol = rol.trim().toUpperCase();

                        if (!rol.equals("ADMIN")
                                && !rol.equals("CLIENTE")) {

                            response.sendRedirect(
                                    contexto
                                    + "/usuario/login.jsp?error=1");
                            return;
                        }

                        // NUEVO: Solicitar token a Spring Boot
                        String token;

                        try {

                            token = ReservaApiClient.obtenerToken(
                                    correo, password);

                        } catch (InterruptedException e) {

                            Thread.currentThread().interrupt();

                            log("Solicitud de token interrumpida.", e);

                            response.sendError(
                                    HttpServletResponse.SC_SERVICE_UNAVAILABLE,
                                    "Servicio REST temporalmente no disponible.");

                            return;

                        } catch (IOException e) {

                            log("Error al conectar con la API REST.", e);

                            response.sendError(
                                    HttpServletResponse.SC_SERVICE_UNAVAILABLE,
                                    "No se pudo conectar con el servicio REST.");

                            return;
                        }

                        // Crear la sesion del usuario
                        HttpSession sesion = request.getSession(true);
                        request.changeSessionId();

                        sesion.setAttribute("usuarioId",
                                rs.getInt("id_usuario"));

                        sesion.setAttribute("usuarioNombres",
                                rs.getString("nombres"));

                        sesion.setAttribute("usuarioApellidos",
                                rs.getString("apellidos"));

                        sesion.setAttribute("usuarioCorreo",
                                rs.getString("correo"));

                        sesion.setAttribute("usuarioTelefono",
                                rs.getString("telefono"));

                        sesion.setAttribute("usuarioRol", rol);

                        // Guardar token REST en la sesion
                        sesion.setAttribute("apiToken", token);

// Generar y guardar token CSRF
                        sesion.setAttribute("csrfToken", generarCsrfToken());

// Mensajes de comprobacion
                        log("Token REST obtenido correctamente.");
                        log("Token CSRF generado correctamente.");

// Redireccion segun el rol
                        if ("ADMIN".equals(rol)) {

                            response.sendRedirect(
                                    contexto + "/admin/panel.jsp");

                        } else {

                            response.sendRedirect(
                                    contexto + "/MiCuentaServlet");
                        }

                        return;
                    }
                }
            }

            response.sendRedirect(
                    contexto + "/usuario/login.jsp?error=1");

        } catch (SQLException e) {

            log("Error al iniciar sesion en PURIQ.", e);

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No se pudo iniciar sesion. Intentalo mas tarde.");
        }
    }
}
