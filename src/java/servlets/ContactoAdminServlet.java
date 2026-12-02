
package servlets;

import dao.ContactoAdminDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ContactoAdminServlet",
            urlPatterns = {"/ContactoAdminServlet"})
public class ContactoAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String contexto = request.getContextPath();

        if (session == null
                || session.getAttribute("usuarioId") == null
                || !"ADMIN".equalsIgnoreCase(
                        String.valueOf(session.getAttribute("usuarioRol")))) {

            response.sendRedirect(contexto + "/usuario/login.jsp");
            return;
        }

        List<String[]> contactos;
        String error = null;

        try {
            ContactoAdminDAO dao = new ContactoAdminDAO();
            contactos = dao.listarContactos();

        } catch (SQLException e) {
            contactos = new ArrayList<>();
            error = "No se pudieron cargar los contactos desde MySQL.";
            getServletContext().log(
                    "Error al listar contactos de PURIQ", e);
        }

        request.setAttribute("listaContactos", contactos);

        if (error != null) {
            request.setAttribute("error", error);
        }

        request.getRequestDispatcher("/admin/contacto.jsp")
               .forward(request, response);
    }
}
