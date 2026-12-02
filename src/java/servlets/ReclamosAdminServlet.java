
package servlets;

import dao.ReclamoAdminDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ReclamosAdminServlet",
            urlPatterns = {"/ReclamosAdminServlet"})
public class ReclamosAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("usuarioId") == null
                || !"ADMIN".equalsIgnoreCase(
                        (String) session.getAttribute("usuarioRol"))) {

            response.sendRedirect(
                    request.getContextPath() + "/usuario/login.jsp");
            return;
        }

        try {
            ReclamoAdminDAO dao = new ReclamoAdminDAO();

            request.setAttribute(
                    "listaReclamos", dao.listarReclamos());

            request.getRequestDispatcher(
                    "/admin/reclamos.jsp").forward(request, response);

        } catch (SQLException e) {
            getServletContext().log(
                    "Error al cargar los reclamos administrativos", e);

            request.setAttribute(
                    "error", "No se pudieron cargar los reclamos.");

            request.getRequestDispatcher(
                    "/admin/reclamos.jsp").forward(request, response);
        }
    }
}
