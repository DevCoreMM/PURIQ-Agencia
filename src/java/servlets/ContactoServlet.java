package servlets;

import dao.ContactoDAO;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ContactoServlet", urlPatterns = {"/ContactoServlet"})
public class ContactoServlet extends HttpServlet {

    private static final Set<String> ASUNTOS = new HashSet<>(
            Arrays.asList("paquetes", "destinos", "reservas", "otros")
    );

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String context = request.getContextPath();
        String destino = context + "/pages/contacto.jsp";

        String nombre = valor(request, "nombre");
        String apellido = valor(request, "apellido");
        String correo = valor(request, "correo");
        String asunto = valor(request, "asunto");
        String mensaje = valor(request, "mensaje");

        if (nombre.length() < 2 || nombre.length() > 60
                || apellido.length() < 2 || apellido.length() > 60
                || correo.length() > 120
                || !correo.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")
                || !ASUNTOS.contains(asunto)
                || mensaje.length() < 10
                || mensaje.length() > 1500) {

            response.sendRedirect(destino + "?contacto=datos");
            return;
        }

        try {
            ContactoDAO dao = new ContactoDAO();

            if (dao.registrar(nombre, apellido, correo, asunto, mensaje)) {
                response.sendRedirect(
                        request.getContextPath() + "/pages/gracias-contacto.jsp"
                );
            } else {
                response.sendRedirect(destino + "?contacto=error");
            }

        } catch (Exception e) {
            getServletContext().log(
                    "Error al registrar un mensaje de contacto en PURIQ.", e
            );
            response.sendRedirect(destino + "?contacto=error");
        }
    }

    private String valor(HttpServletRequest request, String nombre) {
        String dato = request.getParameter(nombre);
        return dato == null ? "" : dato.trim();
    }
}
