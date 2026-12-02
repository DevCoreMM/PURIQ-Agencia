
package servlets;

import dao.ReservaDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(
    name = "PagoDemoServlet",
    urlPatterns = {"/PagoDemoServlet"}
)
public class PagoDemoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String context = request.getContextPath();
        HttpSession sesion = request.getSession(false);

        // Verificar la sesion del usuario
        if (sesion == null
                || !(sesion.getAttribute("usuarioId") instanceof Number)) {

            response.sendRedirect(
                    context + "/usuario/login.jsp?sesion=1");
            return;
        }

        int idUsuario = ((Number) sesion
                .getAttribute("usuarioId")).intValue();

        try {

            int idReserva = Integer.parseInt(
                    request.getParameter("idReserva"));

            // Validar identificador de reserva
            if (idReserva <= 0) {

                response.sendRedirect(
                        context + "/MiCuentaServlet?error=reserva");
                return;
            }

            ReservaDAO dao = new ReservaDAO();

            // Registrar pago de demostracion
            if (dao.pagarDemostracion(idReserva, idUsuario)) {

                log("Pago de demostracion registrado correctamente.");

                response.sendRedirect(
                        context + "/MiCuentaServlet?mensaje=pago_demo");

            } else {

                response.sendRedirect(
                        context + "/MiCuentaServlet?error=pago");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    context + "/MiCuentaServlet?error=reserva");

        } catch (SQLException e) {

            getServletContext().log(
                    "Error en el pago de demostracion.", e);

            response.sendRedirect(
                    context + "/MiCuentaServlet?error=servidor");
        }
    }
}
