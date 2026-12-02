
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

@WebServlet(name = "DetalleReclamoAdminServlet",
            urlPatterns = {"/DetalleReclamoAdminServlet"})
public class DetalleReclamoAdminServlet extends HttpServlet {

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

        String idParam = request.getParameter("idReclamo");

        try {
            int id = Integer.parseInt(idParam);

            if (id <= 0) {
                response.sendRedirect(
                        request.getContextPath() + "/ReclamosAdminServlet");
                return;
            }

            ReclamoAdminDAO dao = new ReclamoAdminDAO();
            String[] reclamo = dao.obtenerReclamo(id);

            if (reclamo == null) {
                response.sendRedirect(
                        request.getContextPath() + "/ReclamosAdminServlet");
                return;
            }

            request.setAttribute("reclamo", reclamo);
            request.getRequestDispatcher(
                    "/admin/detalle-reclamo.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/ReclamosAdminServlet");
        } catch (SQLException e) {
            throw new ServletException("Error al consultar el reclamo.", e);
        }
    }
}
