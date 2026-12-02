
package servlets;

import api.ReservaApiClient;
import java.io.IOException;
import java.net.http.HttpResponse;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(
    name = "EliminarReservaServlet",
    urlPatterns = {"/EliminarReservaServlet"}
)
public class EliminarReservaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String context = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        // Verificar sesion
        if (sesion == null
                || !(sesion.getAttribute("usuarioId") instanceof Number)) {

            response.sendRedirect(
                    context + "/usuario/login.jsp?sesion=1");
            return;
        }

        // Verificar rol
        if (!"CLIENTE".equals(sesion.getAttribute("usuarioRol"))) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // Recuperar token REST
        String token =
                (String) sesion.getAttribute("apiToken");

        if (token == null || token.isBlank()) {

            sesion.invalidate();

            response.sendRedirect(
                    context + "/usuario/login.jsp?sesion=1");
            return;
        }

        try {

            int idReserva = Integer.parseInt(
                    request.getParameter("idReserva"));

            // Validar identificador
            if (idReserva <= 0) {

                response.sendRedirect(
                        context + "/MiCuentaServlet?error=reserva");
                return;
            }

            // Eliminar reserva mediante Spring Boot
            HttpResponse<String> respuesta =
                    ReservaApiClient.eliminarReserva(
                            token, idReserva);

            int estadoHttp = respuesta.statusCode();

            log("API REST - DELETE /api/reservas/"
                    + idReserva + " - HTTP " + estadoHttp);

            if (estadoHttp == 204) {

                log("Reserva eliminada mediante Spring Boot.");

                response.sendRedirect(
                        context + "/MiCuentaServlet?mensaje=eliminada");

            } else if (estadoHttp == 401) {

                sesion.invalidate();

                response.sendRedirect(
                        context + "/usuario/login.jsp?sesion=1");

            } else if (estadoHttp == 403
                    || estadoHttp == 404
                    || estadoHttp == 409
                    || estadoHttp == 400) {

                response.sendRedirect(
                        context + "/MiCuentaServlet?error=eliminar");

            } else {

                response.sendRedirect(
                        context + "/MiCuentaServlet?error=servidor");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    context + "/MiCuentaServlet?error=reserva");

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();

            log("Solicitud REST interrumpida.", e);

            response.sendRedirect(
                    context + "/MiCuentaServlet?error=servidor");

        } catch (IOException e) {

            log("Error al eliminar reserva mediante REST.", e);

            response.sendRedirect(
                    context + "/MiCuentaServlet?error=servidor");
        }
    }
}
