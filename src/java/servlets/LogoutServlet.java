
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

@WebServlet(name = "LogoutServlet", urlPatterns = {"/LogoutServlet"})
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        log("Ingreso a LogoutServlet.");

        HttpSession sesion = request.getSession(false);

        if (sesion != null) {

            String token = (String) sesion.getAttribute("apiToken");

            try {

                if (token != null && !token.isBlank()) {

                    HttpResponse<String> respuesta =
                            ReservaApiClient.cerrarSesion(token);

                    int estadoHttp = respuesta.statusCode();

                    log("API REST - POST /api/auth/logout - HTTP "
                            + estadoHttp);

                    if (estadoHttp == 204) {

                        log("Token REST revocado correctamente.");

                    } else if (estadoHttp == 401) {

                        log("Token REST vencido o invalido.");

                    } else {

                        log("Error al revocar token. HTTP "
                                + estadoHttp);
                    }

                } else {

                    log("No se encontro el token en la sesion.");
                }

            } catch (InterruptedException e) {

                Thread.currentThread().interrupt();
                log("Peticion REST interrumpida.", e);

            } catch (IOException e) {

                log("Error de comunicacion con Spring Boot.", e);

            } finally {

                sesion.invalidate();

                log("Sesion PURIQ cerrada correctamente.");
            }
        }

        response.sendRedirect(
                request.getContextPath() + "/index.jsp");
    }
}
