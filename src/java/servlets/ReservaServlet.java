package servlets;

import api.ReservaApiClient;

import java.io.IOException;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ReservaServlet", urlPatterns = {"/ReservaServlet"})
public class ReservaServlet extends HttpServlet {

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
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String context = request.getContextPath();

        HttpSession sesion = request.getSession(false);

        // Verificar la sesion del usuario
        if (sesion == null
                || sesion.getAttribute("usuarioId") == null) {

            response.sendRedirect(
                    context + "/usuario/login.jsp?reserva=sesion");
            return;
        }

        // Recuperar el token de Spring Boot
        String token = (String) sesion.getAttribute("apiToken");

        if (token == null || token.isBlank()) {

            sesion.invalidate();

            response.sendRedirect(
                    context + "/usuario/login.jsp?reserva=sesion");
            return;
        }

        // Obtener el codigo del paquete
        String codigo = valor(request, "paquete");

        if (!PAQUETES.contains(codigo)) {

            response.sendRedirect(
                    context + "/pages/paquetes.jsp?reserva=paquete");
            return;
        }

        try {

            // Validar fecha de viaje
            LocalDate fecha = LocalDate.parse(
                    valor(request, "fechaViaje"));

            if (fecha.isBefore(LocalDate.now())) {

                volverAlPaquete(
                        response, context, codigo, "fecha");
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

                volverAlPaquete(
                        response, context, codigo, "viajeros");
                return;
            }

            // Validar alojamiento
            String hotel = valor(request, "hotel");

            if (!Set.of("Estandar", "Premium", "Lujo")
                    .contains(hotel)) {

                volverAlPaquete(
                        response, context, codigo, "hotel");
                return;
            }

            // Verificar si incluye comidas
            boolean comidas
                    = "true".equals(valor(request, "comidas"))
                    || "on".equals(valor(request, "comidas"));

            // Obtener tour adicional
            int tour = enteroOpcional(
                    request, "tourAdicional", 0);

            if (tour != 0 && tour != 80 && tour != 120) {

                volverAlPaquete(
                        response, context, codigo, "tour");
                return;
            }

            // Construir JSON para Spring Boot
            String json = "{"
                    + "\"paquete\":\"" + codigo + "\","
                    + "\"fechaViaje\":\"" + fecha + "\","
                    + "\"adultos\":" + adultos + ","
                    + "\"ninos\":" + ninos + ","
                    + "\"hotel\":\"" + hotel + "\","
                    + "\"comidas\":" + comidas + ","
                    + "\"tourAdicional\":" + tour
                    + "}";

            // Consumir el Web Service RESTful
            HttpResponse<String> respuesta
                    = ReservaApiClient.registrarReserva(
                            token, json);

            int estadoHttp = respuesta.statusCode();

            // Registrar resultado en la consola
            log("API REST - POST /api/reservas - HTTP "
                    + estadoHttp);

            // Procesar respuesta de Spring Boot
            switch (estadoHttp) {

                case 201:

                    log("Reserva registrada mediante Spring Boot.");

                    response.sendRedirect(
                            context + "/MiCuentaServlet?reserva=ok");

                    break;

                case 401:

                    // Token invalido o vencido
                    sesion.invalidate();

                    response.sendRedirect(
                            context
                            + "/usuario/login.jsp?reserva=sesion");

                    break;

                case 400:

                    volverAlPaquete(
                            response, context, codigo, "error");

                    break;

                case 403:

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN,
                            "No tiene permisos para realizar la reserva.");

                    break;

                default:

                    volverAlPaquete(
                            response, context, codigo, "error");

                    break;
            }

        } catch (InterruptedException e) {

            Thread.currentThread().interrupt();

            log("Peticion REST interrumpida.", e);

            volverAlPaquete(
                    response, context, codigo, "error");

        } catch (IOException e) {

            log("Error de comunicacion con Spring Boot.", e);

            volverAlPaquete(
                    response, context, codigo, "error");

        } catch (RuntimeException e) {

            log("Error al procesar la reserva.", e);

            volverAlPaquete(
                    response, context, codigo, "error");
        }
    }

    private String valor(HttpServletRequest request,
            String nombre) {

        String dato = request.getParameter(nombre);

        return dato == null ? "" : dato.trim();
    }

    private int enteroOpcional(HttpServletRequest request,
            String nombre, int defecto) {

        String dato = valor(request, nombre);

        return dato.isEmpty()
                ? defecto
                : Integer.parseInt(dato);
    }

    private void volverAlPaquete(HttpServletResponse response,
            String context, String codigo,
            String error) throws IOException {

        response.sendRedirect(context + "/paquetes/"
                + paginaPaquete(codigo)
                + "?reserva=" + error);
    }

    private String paginaPaquete(String codigo) {

        switch (codigo) {

            case "cusco":
                return "paquetecusco.jsp";

            case "paracas":
                return "paqueteparacas.jsp";

            case "amazonico":
                return "paqueteamazonico.jsp";

            case "cordillera":
                return "paquetecordillera.jsp";

            case "arequipa":
                return "paquetearequipa.jsp";

            case "trujillo":
                return "paquetetrujillo.jsp";

            default:
                return "paqueteparacas.jsp";
        }
    }
}
