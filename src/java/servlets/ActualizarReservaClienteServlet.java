
package servlets;

import api.ReservaApiClient;
import com.google.gson.Gson;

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
    name = "ActualizarReservaClienteServlet",
    urlPatterns = {"/ActualizarReservaClienteServlet"}
)
public class ActualizarReservaClienteServlet extends HttpServlet {

    private static final Gson GSON = new Gson();

    // Codigos de paquetes permitidos
    private static final Set<String> PAQUETES = Set.of(
        "paracas",
        "cusco",
        "amazonico",
        "cordillera",
        "arequipa",
        "trujillo"
    );

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String context = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        // Verificar sesion activa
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

        // Recuperar Bearer Token
        String token =
                (String) sesion.getAttribute("apiToken");

        if (token == null || token.isBlank()) {

            sesion.invalidate();

            response.sendRedirect(
                context + "/usuario/login.jsp?reserva=sesion");
            return;
        }

        // Validar token CSRF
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

        // Obtener identificador de la reserva
        int id;

        try {

            id = Integer.parseInt(
                    valor(request, "id"));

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

            // Validar paquete turistico
            String paquete = valor(request, "paquete");

            if (!PAQUETES.contains(paquete)) {

                volverAlFormulario(
                    response, context, id, "paquete");
                return;
            }

            // Validar fecha de viaje
            LocalDate fecha = LocalDate.parse(
                    valor(request, "fechaViaje"));

            if (fecha.isBefore(LocalDate.now())) {

                volverAlFormulario(
                    response, context, id, "fecha");
                return;
            }

            // Obtener cantidad de viajeros
            int adultos = Integer.parseInt(
                    valor(request, "adultos"));

            int ninos = enteroOpcional(
                    request, "ninos", 0);

            if (adultos < 1 || adultos > 20
                    || ninos < 0 || ninos > 19
                    || adultos + ninos > 20) {

                volverAlFormulario(
                    response, context, id, "viajeros");
                return;
            }

            // Validar alojamiento
            String hotel = valor(request, "hotel");

            if (!Set.of(
                    "Estandar", "Premium", "Lujo")
                    .contains(hotel)) {

                volverAlFormulario(
                    response, context, id, "hotel");
                return;
            }

            // Verificar alimentacion
            boolean comidas =
                    "true".equals(valor(request, "comidas"))
                    || "on".equals(valor(request, "comidas"));

            // Validar tour adicional
            int tour = enteroOpcional(
                    request, "tourAdicional", 0);

            if (tour != 0 && tour != 80 && tour != 120) {

                volverAlFormulario(
                    response, context, id, "tour");
                return;
            }

            // Construir JSON mediante Gson
            Map<String, Object> datos = Map.of(
                "paquete", paquete,
                "fechaViaje", fecha.toString(),
                "adultos", adultos,
                "ninos", ninos,
                "hotel", hotel,
                "comidas", comidas,
                "tourAdicional", tour
            );

            String json = GSON.toJson(datos);

            // Consumir API REST mediante PUT
            HttpResponse<String> respuesta =
                    ReservaApiClient.actualizarReserva(
                            token, id, json);

            int estadoHttp = respuesta.statusCode();

            log("API REST - PUT /api/reservas/"
                    + id + " - HTTP " + estadoHttp);

            // Procesar respuesta de Spring Boot
            switch (estadoHttp) {

                case 200:

                    log("Reserva actualizada correctamente.");

                    response.sendRedirect(
                        context + "/MiCuentaServlet?editar=ok");

                    break;

                case 400:

                    volverAlFormulario(
                        response, context, id, "datos");

                    break;

                case 401:

                    // Token invalido o vencido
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

                case 409:

                    response.sendRedirect(
                        context + "/MiCuentaServlet?editar=estado");

                    break;

                default:

                    volverAlFormulario(
                        response, context, id, "error");

                    break;
            }

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();

            log("Peticion REST interrumpida.", e);

            volverAlFormulario(
                response, context, id, "error");

        } catch (IOException e) {

            log("Error de comunicacion con Spring Boot.", e);

            volverAlFormulario(
                response, context, id, "error");

        } catch (RuntimeException e) {

            log("Error al procesar la actualizacion.", e);

            volverAlFormulario(
                response, context, id, "datos");
        }
    }

    // Recuperar parametros del formulario
    private String valor(
            HttpServletRequest request,
            String nombre) {

        String dato = request.getParameter(nombre);

        return dato == null ? "" : dato.trim();
    }

    // Recuperar valores numericos opcionales
    private int enteroOpcional(
            HttpServletRequest request,
            String nombre,
            int defecto) {

        String dato = valor(request, nombre);

        return dato.isEmpty()
                ? defecto
                : Integer.parseInt(dato);
    }

    // Regresar al formulario de edicion
    private void volverAlFormulario(
            HttpServletResponse response,
            String context,
            int id,
            String error) throws IOException {

        response.sendRedirect(
            context
            + "/EditarReservaClienteServlet?id="
            + id
            + "&error="
            + error
        );
    }
}
