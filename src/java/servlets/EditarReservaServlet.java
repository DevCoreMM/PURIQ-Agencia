
package servlets;

import api.ReservaApiClient;
import com.google.gson.Gson;
import modelo.Reserva;

import java.io.IOException;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.util.Map;
import java.util.Set;
import java.util.Objects;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(
    name = "EditarReservaServlet",
    urlPatterns = {"/EditarReservaServlet"}
)
public class EditarReservaServlet extends HttpServlet {

    private static final Gson GSON = new Gson();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String context = request.getContextPath();

        String destino = context + "/admin/reservas.jsp";

        HttpSession sesion = request.getSession(false);

        // =========================================
        // VALIDAR SESION Y ROL ADMIN
        // =========================================

        if (sesion == null
                || sesion.getAttribute("usuarioId") == null) {

            response.sendRedirect(
                context + "/usuario/login.jsp?sesion=1");

            return;
        }

        if (!"ADMIN".equalsIgnoreCase(
                String.valueOf(
                    sesion.getAttribute("usuarioRol")))) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN);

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
                context + "/usuario/login.jsp?sesion=1");

            return;
        }

        // =========================================
        // VALIDAR TOKEN CSRF
        // =========================================

        String csrfSesion =
                (String) sesion.getAttribute("csrfToken");

        String csrfFormulario =
                request.getParameter("csrfToken");

        if (csrfSesion == null
                || csrfSesion.isBlank()
                || !Objects.equals(
                    csrfSesion, csrfFormulario)) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Token CSRF no valido.");

            return;
        }

        try {

            // =========================================
            // RECUPERAR DATOS DEL FORMULARIO
            // =========================================

            int idReserva = Integer.parseInt(
                    valor(request, "idReserva"));

            LocalDate fecha = LocalDate.parse(
                    valor(request, "fechaViaje"));

            int adultos = Integer.parseInt(
                    valor(request, "adultos"));

            int ninos = Integer.parseInt(
                    valor(request, "ninos"));

            String hotel =
                    valor(request, "hotel");

            String comidasTexto =
                    valor(request, "comidas");

            String tourTexto =
                    valor(request, "tourAdicional");

            String tipoTour =
                    valor(request, "tipoTour");

            String estado =
                    valor(request, "estado");

            // Normalizar nombre del alojamiento
            if ("Estándar".equals(hotel)) {
                hotel = "Estandar";
            }

            // =========================================
            // VALIDAR DATOS
            // =========================================

            if (idReserva <= 0
                    || adultos < 1
                    || adultos > 20
                    || ninos < 0
                    || ninos > 19
                    || adultos + ninos > 20
                    || fecha.isBefore(LocalDate.now())
                    || !Set.of(
                        "Estandar", "Premium", "Lujo")
                        .contains(hotel)
                    || !Set.of("0", "1")
                        .contains(comidasTexto)
                    || !Set.of("0", "1")
                        .contains(tourTexto)
                    || !Set.of(
                        "Ninguna",
                        "Paseo adicional",
                        "Actividad de aventura")
                        .contains(tipoTour)) {

                response.sendRedirect(
                    destino + "?error=datos");

                return;
            }

            // Por ahora solo se permite el estado Pendiente
            if (!"Pendiente".equals(estado)) {

                response.sendRedirect(
                    destino + "?error=estado");

                return;
            }

            // =========================================
            // CONSULTAR RESERVA MEDIANTE GET
            // =========================================

            HttpResponse<String> consulta =
                    ReservaApiClient.buscarReserva(
                        token, idReserva);

            int estadoConsulta = consulta.statusCode();

            log("API REST - GET /api/reservas/"
                    + idReserva
                    + " - HTTP "
                    + estadoConsulta);

            if (estadoConsulta == 401) {

                sesion.invalidate();

                response.sendRedirect(
                    context + "/usuario/login.jsp?sesion=1");

                return;
            }

            if (estadoConsulta == 403) {

                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            if (estadoConsulta == 404) {

                response.sendRedirect(
                    destino + "?error=noexiste");

                return;
            }

            if (estadoConsulta != 200) {

                response.sendRedirect(
                    destino + "?error=api");

                return;
            }

            Reserva reserva =
                    ReservaApiClient.convertirReserva(
                        consulta.body());

            // Proteger reservas pagadas o no pendientes
            if (!"Pendiente".equalsIgnoreCase(
                    reserva.getEstado())) {

                response.sendRedirect(
                    destino + "?error=estado");

                return;
            }

            // =========================================
            // RECUPERAR CODIGO DEL PAQUETE
            // =========================================

            String paquete = obtenerCodigoPaquete(
                    reserva.getNombrePaquete());

            if (paquete.isEmpty()) {

                response.sendRedirect(
                    destino + "?error=datos");

                return;
            }

            // =========================================
            // CONVERTIR SERVICIOS ADICIONALES
            // =========================================

            boolean comidas = "1".equals(comidasTexto);

            int tour;

            if ("0".equals(tourTexto)) {

                tour = 0;

            } else {

                tour = obtenerCodigoTour(tipoTour);

                if (tour <= 0) {

                    response.sendRedirect(
                        destino + "?error=datos");

                    return;
                }
            }

            // =========================================
            // CONSTRUIR JSON ADMINISTRATIVO
            // =========================================

            Map<String, Object> datos = Map.of(
                "paquete", paquete,
                "fechaViaje", fecha.toString(),
                "adultos", adultos,
                "ninos", ninos,
                "hotel", hotel,
                "comidas", comidas,
                "tourAdicional", tour,
                "estado", estado
            );

            String json = GSON.toJson(datos);

            // =========================================
            // CONSUMIR API REST MEDIANTE PUT
            // =========================================

            HttpResponse<String> respuesta =
                    ReservaApiClient.actualizarReservaAdmin(
                        token,
                        idReserva,
                        json);

            int estadoHttp = respuesta.statusCode();

            log("API REST - PUT /api/reservas/admin/"
                    + idReserva
                    + " - HTTP "
                    + estadoHttp);

            // =========================================
            // PROCESAR RESPUESTA
            // =========================================

            switch (estadoHttp) {

                case 200:

                    log("Reserva actualizada por administrador.");

                    response.sendRedirect(
                        destino + "?actualizada=1");

                    break;

                case 400:

                    response.sendRedirect(
                        destino + "?error=datos");

                    break;

                case 401:

                    sesion.invalidate();

                    response.sendRedirect(
                        context
                        + "/usuario/login.jsp?sesion=1");

                    break;

                case 403:

                    response.sendError(
                        HttpServletResponse.SC_FORBIDDEN,
                        "Acceso exclusivo para administradores.");

                    break;

                case 404:

                    response.sendRedirect(
                        destino + "?error=noexiste");

                    break;

                case 409:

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

        } catch (RuntimeException e) {

            log("Error al procesar la edicion administrativa.", e);

            response.sendRedirect(
                destino + "?error=datos");
        }
    }

    // =========================================
    // RECUPERAR PARAMETROS
    // =========================================

    private String valor(
            HttpServletRequest request,
            String nombre) {

        String dato = request.getParameter(nombre);

        return dato == null ? "" : dato.trim();
    }

    // =========================================
    // CONVERTIR NOMBRE DEL PAQUETE
    // =========================================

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

    // =========================================
    // CONVERTIR TIPO DE TOUR
    // =========================================

    private int obtenerCodigoTour(String tipoTour) {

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
