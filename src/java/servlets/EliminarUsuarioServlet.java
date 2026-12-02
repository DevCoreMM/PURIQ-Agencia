package servlets;

import dao.UsuarioDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "EliminarUsuarioServlet",
            urlPatterns = {"/EliminarUsuarioServlet"})
public class EliminarUsuarioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("usuarioId") == null
                || !"ADMIN".equalsIgnoreCase(
                        String.valueOf(sesion.getAttribute("usuarioRol")))) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String idTexto = request.getParameter("idUsuario");

        try {
            int idUsuario = Integer.parseInt(idTexto);
            int idAdmin = Integer.parseInt(
                    sesion.getAttribute("usuarioId").toString());

            if (idUsuario <= 0) {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios.jsp?error=id");
                return;
            }

            if (idUsuario == idAdmin) {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios.jsp?error=propio");
                return;
            }

            UsuarioDAO dao = new UsuarioDAO();
            boolean eliminado = dao.eliminarUsuario(idUsuario, idAdmin);

            if (eliminado) {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios.jsp?eliminado=1");
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/usuarios.jsp?error=noexiste");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath()
                + "/admin/usuarios.jsp?error=id");

        } catch (SQLException e) {
            getServletContext().log(
                "Error al eliminar usuario en PURIQ", e);

            response.sendRedirect(
                request.getContextPath()
                + "/admin/usuarios.jsp?error=relacion");
        }
    }
}
