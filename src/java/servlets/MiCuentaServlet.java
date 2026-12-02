
package servlets;

import api.ReservaApiClient;
import modelo.Reserva;

import java.io.IOException;
import java.net.http.HttpResponse;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "MiCuentaServlet",
            urlPatterns = {"/MiCuentaServlet"})
public class MiCuentaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setHeader("Cache-Control", "no-store");

        String contexto = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        // Verificar que exista una sesion
        if (sesion == null
                || sesion.getAttribute("usuarioId") == null) {

            response.sendRedirect(
                    contexto + "/usuario/login.jsp?sesion=1");
            return;
        }

        // Verificar rol del usuario
        if (!"CLIENTE".equals(
                sesion.getAttribute("usuarioRol"))) {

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
                    contexto + "/usuario/login.jsp?sesion=1");
            return;
        }

        List<Reserva> reservas = new ArrayList<>();

        String errorReservas = null;

        try {

            // Consultar reservas mediante Spring Boot
            HttpResponse<String> respuesta =
                    ReservaApiClient.listarReservas(token);

            int estadoHttp = respuesta.statusCode();

            log("API REST - GET /api/reservas - HTTP "
                    + estadoHttp);

            if (estadoHttp == 200) {

                // Convertir JSON a objetos Java
                reservas = ReservaApiClient.convertirReservas(
                        respuesta.body());

                log("Reservas recuperadas mediante REST: "
                        + reservas.size());

            } else if (estadoHttp == 401) {

                sesion.invalidate();

                response.sendRedirect(
                        contexto + "/usuario/login.jsp?sesion=1");

                return;

            } else if (estadoHttp == 403) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;

            } else {

                errorReservas =
                        "No se pudieron cargar tus reservas.";
            }

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();

            log("Consulta REST interrumpida.", e);

            errorReservas =
                    "La consulta de reservas fue interrumpida.";

        } catch (IOException e) {

            log("Error al consultar reservas mediante REST.", e);

            errorReservas =
                    "No se pudo conectar con el servicio de reservas.";
        }

        // Enviar informacion a la vista JSP
        request.setAttribute("reservas", reservas);
        request.setAttribute("errorReservas", errorReservas);

        // Mostrar la pagina Mi cuenta
        request.getRequestDispatcher("/usuario/mi-cuenta.jsp")
                .forward(request, response);
    }
}
