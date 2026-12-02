
package filtros;

import java.io.IOException;
import java.security.MessageDigest;
import java.nio.charset.StandardCharsets;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter(urlPatterns = {

    // Operaciones existentes
    "/ReservaServlet",
    "/LogoutServlet",
    "/PagoDemoServlet",
    "/EliminarReservaServlet",

    // Edicion de reservas del cliente
    "/ActualizarReservaClienteServlet",

    // Operaciones administrativas
    "/EditarReservaServlet",
    "/EliminarReservaAdminServlet"

})
public class CsrfFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig)
            throws ServletException {
    }

    @Override
    public void doFilter(
            ServletRequest request,
            ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req =
                (HttpServletRequest) request;

        HttpServletResponse res =
                (HttpServletResponse) response;

        // Proteger operaciones que modifican datos
        String metodo = req.getMethod();

        if ("POST".equalsIgnoreCase(metodo)
                || "PUT".equalsIgnoreCase(metodo)
                || "DELETE".equalsIgnoreCase(metodo)
                || "PATCH".equalsIgnoreCase(metodo)) {

            req.setCharacterEncoding("UTF-8");

            HttpSession sesion =
                    req.getSession(false);

            String tokenSesion = sesion == null
                    ? null
                    : (String) sesion.getAttribute("csrfToken");

            String tokenFormulario =
                    req.getParameter("csrfToken");

            // Validar token CSRF
            if (tokenSesion == null
                    || tokenSesion.isBlank()
                    || tokenFormulario == null
                    || tokenFormulario.isBlank()
                    || !MessageDigest.isEqual(
                        tokenSesion.getBytes(
                            StandardCharsets.UTF_8),
                        tokenFormulario.getBytes(
                            StandardCharsets.UTF_8))) {

                req.getServletContext().log(
                    "CSRF: Peticion rechazada - "
                    + metodo + " "
                    + req.getServletPath());

                res.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Token CSRF invalido.");

                return;
            }

            // Registrar validacion correcta
            req.getServletContext().log(
                "CSRF: Peticion autorizada - "
                + metodo + " "
                + req.getServletPath());
        }

        // Permitir continuar la peticion
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
