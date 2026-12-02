
package servlets;

import config.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(name = "RegistroServlet", urlPatterns = {"/RegistroServlet"})
public class RegistroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombres = request.getParameter("nombres");
        String apellidos = request.getParameter("apellidos");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");
        String password = request.getParameter("password");
        String confirmarPassword =
                request.getParameter("confirmarPassword");

        String rutaLogin = request.getContextPath()
                + "/usuario/login.jsp";

        if (nombres == null || apellidos == null
                || correo == null || password == null
                || confirmarPassword == null) {
            response.sendRedirect(request.getContextPath()
                    + "/usuario/registro.jsp?error=datos");
            return;
        }

        nombres = nombres.trim();
        apellidos = apellidos.trim();
        correo = correo.trim().toLowerCase();

        if (nombres.isEmpty() || apellidos.isEmpty()
                || correo.isEmpty() || password.isEmpty()) {
            response.sendRedirect(request.getContextPath()
                    + "/usuario/registro.jsp?error=datos");
            return;
        }

        if (!password.equals(confirmarPassword)) {
            response.sendRedirect(request.getContextPath()
                    + "/usuario/registro.jsp?error=password");
            return;
        }

        if (password.length() < 8) {
            response.sendRedirect(request.getContextPath()
                    + "/usuario/registro.jsp?error=longitud");
            return;
        }

        String sql = "INSERT INTO usuarios "
                + "(nombres, apellidos, correo, telefono, password_hash) "
                + "VALUES (?, ?, ?, ?, ?)";

        String hash = BCrypt.hashpw(password, BCrypt.gensalt(12));

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, nombres);
            ps.setString(2, apellidos);
            ps.setString(3, correo);
            ps.setString(4,
                    telefono == null || telefono.trim().isEmpty()
                    ? null : telefono.trim());
            ps.setString(5, hash);

            ps.executeUpdate();

            response.sendRedirect(rutaLogin + "?registro=1");

        } catch (SQLException e) {
            // MySQL error 1062: correo duplicado.
            if (e.getErrorCode() == 1062) {
                response.sendRedirect(request.getContextPath()
                        + "/usuario/registro.jsp?error=correo");
            } else {
                log("Error al registrar usuario en PURIQ.", e);
                response.sendError(
                        HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                        "No se pudo completar el registro. Inténtalo más tarde.");
            }
        }
    }
}
