
package servlets;

import dao.ContactoAdminDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "DetalleContactoAdminServlet",
            urlPatterns = {"/DetalleContactoAdminServlet"})
public class DetalleContactoAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String contexto = request.getContextPath();
        HttpSession session = request.getSession(false);

        // Verificar que sea administrador
        if (session == null
                || session.getAttribute("usuarioId") == null
                || !"ADMIN".equalsIgnoreCase(
                        String.valueOf(session.getAttribute("usuarioRol")))) {

            response.sendRedirect(contexto + "/usuario/login.jsp");
            return;
        }

        // Validar el identificador recibido
        int idContacto;

        try {
            idContacto = Integer.parseInt(
                    request.getParameter("idContacto"));

            if (idContacto <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(contexto + "/ContactoAdminServlet");
            return;
        }

        try {
            ContactoAdminDAO dao = new ContactoAdminDAO();
            String[] contacto = dao.obtenerContacto(idContacto);

            if (contacto == null) {
                request.setAttribute("error",
                        "El contacto solicitado no existe.");
                request.getRequestDispatcher("/admin/detalle-contacto.jsp")
                       .forward(request, response);
                return;
            }

            request.setAttribute("contacto", contacto);

            request.getRequestDispatcher("/admin/detalle-contacto.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            getServletContext().log(
                    "Error al consultar el detalle del contacto.", e);

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "No se pudo consultar el mensaje de contacto.");
        }
    }
}
