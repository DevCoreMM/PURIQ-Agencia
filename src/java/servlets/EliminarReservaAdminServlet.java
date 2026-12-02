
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
    name = "EliminarReservaAdminServlet",
    urlPatterns = {"/EliminarReservaAdminServlet"}
)
public class EliminarReservaAdminServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String contexto = request.getContextPath();

        String destino =
                contexto + "/admin/reservas.jsp";

        HttpSession sesion = request.getSession(false);

        // =========================================
        // VALIDAR SESION
        // =========================================

        if (sesion == null
                || sesion.getAttribute("usuarioId") == null) {

            response.sendRedirect(
                contexto + "/usuario/login.jsp?sesion=1");

            return;
        }

        // =========================================
        // VALIDAR ROL ADMIN
        // =========================================

        if (!"ADMIN".equalsIgnoreCase(
                String.valueOf(
                    sesion.getAttribute("usuarioRol")))) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Acceso exclusivo para administradores.");

            return;
        }

        // =========================================
        // RECUPERAR BEARER TOKEN
        // =========================================

        String token =
                (String) sesion.getAttribute("apiToken");

        if (token == null || token.isBlank()) {

            sesion.invalidate();

            response.sendRedirect(
                contexto + "/usuario/login.jsp?sesion=1");

            return;
        }

        // =========================================
        // VALIDAR IDENTIFICADOR
        // =========================================

        String idParam =
                request.getParameter("idReserva");

        int idReserva;

        try {

            if (idParam == null
                    || idParam.trim().isEmpty()) {

                throw new NumberFormatException();
            }

            idReserva =
                    Integer.parseInt(idParam.trim());

            if (idReserva <= 0) {

                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                destino + "?error=id");

            return;
        }

        try {

            // =========================================
            // CONSUMIR API REST MEDIANTE DELETE
            // =========================================

            HttpResponse<String> respuesta =
                    ReservaApiClient.eliminarReserva(
                        token, idReserva);

            int estadoHttp = respuesta.statusCode();

            log("API REST - DELETE /api/reservas/"
                    + idReserva
                    + " - HTTP "
                    + estadoHttp);

            // =========================================
            // PROCESAR RESPUESTA DE SPRING BOOT
            // =========================================

            switch (estadoHttp) {

                case 204:

                    log("Reserva eliminada por administrador.");

                    response.sendRedirect(
                        destino + "?eliminado=1");

                    break;

                case 400:

                    response.sendRedirect(
                        destino + "?error=datos");

                    break;

                case 401:

                    // Token invalido o vencido
                    sesion.invalidate();

                    response.sendRedirect(
                        contexto
                        + "/usuario/login.jsp?sesion=1");

                    break;

                case 403:

                    response.sendError(
                        HttpServletResponse.SC_FORBIDDEN,
                        "No tiene permisos para eliminar la reserva.");

                    break;

                case 404:

                    response.sendRedirect(
                        destino + "?error=noexiste");

                    break;

                case 409:

                    // Reserva pagada o no pendiente
                    response.sendRedirect(
                        destino + "?error=estado");

                    break;

                default:

                    response.sendRedirect(
                        destino + "?error=api");

                    break;
            }

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();

            log("Peticion REST interrumpida.", e);

            response.sendRedirect(
                destino + "?error=api");

        } catch (IOException e) {

            log("Error de comunicacion con Spring Boot.", e);

            response.sendRedirect(
                destino + "?error=api");
        }
    }
}
