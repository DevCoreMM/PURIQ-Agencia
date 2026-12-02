
package servlets;

import api.ReservaApiClient;
import modelo.Reserva;

import java.io.IOException;
import java.net.http.HttpResponse;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(
    name = "EditarReservaClienteServlet",
    urlPatterns = {"/EditarReservaClienteServlet"}
)
public class EditarReservaClienteServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String context = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        // Verificar sesion
        if (sesion == null
                || sesion.getAttribute("usuarioId") == null) {

            response.sendRedirect(
                context + "/usuario/login.jsp?reserva=sesion");
            return;
        }

        // Verificar rol del usuario
        if (!"CLIENTE".equals(
                sesion.getAttribute("usuarioRol"))) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Acceso exclusivo para clientes.");
            return;
        }

        // Recuperar token de la API
        String token =
                (String) sesion.getAttribute("apiToken");

        if (token == null || token.isBlank()) {

            sesion.invalidate();

            response.sendRedirect(
                context + "/usuario/login.jsp?reserva=sesion");
            return;
        }

        // Obtener identificador de la reserva
        int id;

        try {

            id = Integer.parseInt(
                    request.getParameter("id"));

            if (id <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Identificador de reserva no valido.");
            return;
        }

        try {

            // Consultar reserva mediante la API REST
            HttpResponse<String> respuesta =
                    ReservaApiClient.buscarReserva(token, id);

            int estadoHttp = respuesta.statusCode();

            log("API REST - GET /api/reservas/"
                    + id + " - HTTP " + estadoHttp);

            switch (estadoHttp) {

                case 200:

                    // Convertir JSON en objeto Reserva
                    Reserva reserva =
                        ReservaApiClient.convertirReserva(
                            respuesta.body());

                    // Verificacion adicional del propietario
                    int idUsuario = Integer.parseInt(
                        sesion.getAttribute("usuarioId")
                            .toString());

                    if (reserva.getIdUsuario() != idUsuario) {

                        response.sendError(
                            HttpServletResponse.SC_NOT_FOUND,
                            "Reserva no encontrada.");
                        return;
                    }

                    // Solo editar reservas pendientes
                    if (!"Pendiente".equalsIgnoreCase(
                            reserva.getEstado())) {

                        response.sendRedirect(
                            context
                            + "/MiCuentaServlet?editar=estado");
                        return;
                    }

                    // Convertir nombre de paquete a codigo
                    String codigoPaquete = obtenerCodigoPaquete(
                            reserva.getNombrePaquete());

                    // Convertir tipo de tour a valor numerico
                    int codigoTour = obtenerCodigoTour(
                            reserva.getTipoTour(),
                            reserva.isTourAdicional());

                    if (codigoPaquete.isEmpty()
                            || codigoTour < 0) {

                        response.sendRedirect(
                            context
                            + "/MiCuentaServlet?editar=datos");
                        return;
                    }

                    // Enviar informacion al formulario JSP
                    request.setAttribute("reserva", reserva);

                    request.setAttribute(
                        "codigoPaquete", codigoPaquete);

                    request.setAttribute(
                        "codigoTour", codigoTour);

                    response.setHeader(
                        "Cache-Control", "no-store");

                    request.getRequestDispatcher(
                        "/WEB-INF/views/editar-reserva.jsp")
                        .forward(request, response);

                    break;

                case 401:

                    sesion.invalidate();

                    response.sendRedirect(
                        context
                        + "/usuario/login.jsp?reserva=sesion");

                    break;

                case 403:

                    response.sendError(
                        HttpServletResponse.SC_FORBIDDEN,
                        "No tiene permisos para editar la reserva.");

                    break;

                case 404:

                    response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Reserva no encontrada.");

                    break;

                default:

                    response.sendRedirect(
                        context
                        + "/MiCuentaServlet?editar=error");

                    break;
            }

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();

            log("Peticion REST interrumpida.", e);

            response.sendRedirect(
                context + "/MiCuentaServlet?editar=error");

        } catch (IOException e) {

            log("Error de comunicacion con la API REST.", e);

            response.sendRedirect(
                context + "/MiCuentaServlet?editar=error");
        }
    }

    // Convertir nombre del paquete en codigo
    private String obtenerCodigoPaquete(String nombre) {

        if (nombre == null) {
            return "";
        }

        switch (nombre) {

            case "Paracas y Huacachina":
                return "paracas";

            case "Cusco":
                return "cusco";

            case "Amazonía - Iquitos":
                return "amazonico";

            case "Cordillera Blanca":
                return "cordillera";

            case "Arequipa y Colca":
                return "arequipa";

            case "Trujillo Cultural":
                return "trujillo";

            default:
                return "";
        }
    }

    // Convertir tipo de tour en valor para la API
    private int obtenerCodigoTour(
            String tipoTour, boolean tourAdicional) {

        if (tipoTour == null || tipoTour.isBlank()) {
            return tourAdicional ? -1 : 0;
        }

        switch (tipoTour) {

            case "Ninguna":
                return 0;

            case "Paseo adicional":
                return 80;

            case "Actividad de aventura":
                return 120;

            default:
                return -1;
        }
    }
}
