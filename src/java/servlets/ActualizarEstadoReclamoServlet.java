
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

@WebServlet(name = "ActualizarEstadoReclamoServlet",
            urlPatterns = {"/ActualizarEstadoReclamoServlet"})
public class ActualizarEstadoReclamoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String contexto = request.getContextPath();
        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("usuarioId") == null
                || !"ADMIN".equalsIgnoreCase(
                        (String) session.getAttribute("usuarioRol"))) {

            response.sendRedirect(contexto + "/usuario/login.jsp");
            return;
        }

        String idParam = request.getParameter("idReclamo");
        String estado = request.getParameter("estado");

        int idReclamo;

        try {
            idReclamo = Integer.parseInt(idParam);

            if (idReclamo <= 0) {
                response.sendRedirect(contexto + "/ReclamosAdminServlet");
                return;
            }

        } catch (NumberFormatException | NullPointerException e) {
            response.sendRedirect(contexto + "/ReclamosAdminServlet");
            return;
        }

        if (!"Pendiente".equals(estado)
                && !"En proceso".equals(estado)
                && !"Resuelto".equals(estado)) {

            response.sendRedirect(
                    contexto + "/DetalleReclamoAdminServlet?idReclamo="
                    + idReclamo + "&error=estado");
            return;
        }

        try {
            ReclamoAdminDAO dao = new ReclamoAdminDAO();
            dao.actualizarEstado(idReclamo, estado);

            response.sendRedirect(
                    contexto + "/DetalleReclamoAdminServlet?idReclamo="
                    + idReclamo + "&actualizado=1");

        } catch (SQLException e) {
            getServletContext().log(
                    "Error al actualizar el estado del reclamo", e);

            response.sendRedirect(
                    contexto + "/DetalleReclamoAdminServlet?idReclamo="
                    + idReclamo + "&error=actualizacion");
        }
    }
}
