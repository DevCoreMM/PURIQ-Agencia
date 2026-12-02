package servlets;

import dao.ReclamoDAO;
import modelo.Reclamo;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ReclamosServlet", urlPatterns = {"/ReclamosServlet"})
public class ReclamosServlet extends HttpServlet {

    private final ReclamoDAO reclamoDAO = new ReclamoDAO();

    private static final Set<String> DOCUMENTOS = new HashSet<>(
            Arrays.asList("DNI", "CE", "Pasaporte", "Otro"));

    private static final Set<String> TIPOS_SOLICITUD = new HashSet<>(
            Arrays.asList("Reclamo", "Queja"));

    private static final Set<String> TIPOS_SERVICIO = new HashSet<>(
            Arrays.asList(
                    "Paquete turístico",
                    "Reserva",
                    "Alojamiento",
                    "Transporte",
                    "Otro"
            ));

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String contexto = request.getContextPath();

        try {
            Reclamo reclamo = new Reclamo();

            String nombres = parametro(request, "nombres");
            String apellidos = parametro(request, "apellidos");
            String tipoDocumento = parametro(request, "tipoDocumento");
            String numeroDocumento = parametro(request, "numeroDocumento");
            String domicilio = parametro(request, "domicilio");
            String correo = parametro(request, "correo");
            String telefono = parametro(request, "telefono");
            String tipoSolicitud = parametro(request, "tipoSolicitud");
            String tipoBienServicio = parametro(request, "tipoBienServicio");
            String descripcion = parametro(request, "descripcionBienServicio");
            String montoTexto = parametro(request, "montoReclamado");
            String fechaTexto = parametro(request, "fechaIncidente");
            String detalle = parametro(request, "detalle");
            String pedido = parametro(request, "pedido");
            String confirmacion = parametro(request, "confirmacion");

            // Validar campos obligatorios y longitudes
            if (!longitudValida(nombres, 1, 100)
                    || !longitudValida(apellidos, 1, 100)
                    || !longitudValida(numeroDocumento, 1, 20)
                    || !longitudValida(domicilio, 1, 200)
                    || !longitudValida(correo, 1, 120)
                    || !longitudValida(telefono, 1, 20)
                    || !longitudValida(descripcion, 1, 250)
                    || !longitudValida(detalle, 10, 3000)
                    || !longitudValida(pedido, 5, 2000)) {

                redirigir(response, contexto, "datos");
                return;
            }

            // Validar opciones permitidas
            if (!DOCUMENTOS.contains(tipoDocumento)
                    || !TIPOS_SOLICITUD.contains(tipoSolicitud)
                    || !TIPOS_SERVICIO.contains(tipoBienServicio)
                    || !"si".equals(confirmacion)) {

                redirigir(response, contexto, "datos");
                return;
            }

            // Validar correo electrónico
            if (!correo.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
                redirigir(response, contexto, "datos");
                return;
            }

            // Validar teléfono
            if (!telefono.matches("^[0-9+()\\-\\s]{6,20}$")) {
                redirigir(response, contexto, "datos");
                return;
            }

            // Validar número de documento
            if (!numeroDocumento.matches("^[A-Za-z0-9\\-]{5,20}$")) {
                redirigir(response, contexto, "datos");
                return;
            }

            // Construir el reclamo
            reclamo.setNombres(nombres);
            reclamo.setApellidos(apellidos);
            reclamo.setTipoDocumento(tipoDocumento);
            reclamo.setNumeroDocumento(numeroDocumento);
            reclamo.setDomicilio(domicilio);
            reclamo.setCorreo(correo);
            reclamo.setTelefono(telefono);
            reclamo.setTipoSolicitud(tipoSolicitud);
            reclamo.setTipoBienServicio(tipoBienServicio);
            reclamo.setDescripcionBienServicio(descripcion);

            // El monto es opcional
            BigDecimal monto = null;

            if (!montoTexto.isEmpty()) {
                monto = new BigDecimal(montoTexto);

                if (monto.signum() < 0
                        || monto.scale() > 2
                        || monto.compareTo(new BigDecimal("99999999.99")) > 0) {
                    redirigir(response, contexto, "datos");
                    return;
                }
            }

            reclamo.setMontoReclamado(monto);

            // La fecha del incidente es opcional
            Date fecha = null;

            if (!fechaTexto.isEmpty()) {
                LocalDate fechaLocal = LocalDate.parse(fechaTexto);

                if (fechaLocal.isAfter(LocalDate.now())) {
                    redirigir(response, contexto, "datos");
                    return;
                }

                fecha = Date.valueOf(fechaLocal);
            }

            reclamo.setFechaIncidente(fecha);
            reclamo.setDetalle(detalle);
            reclamo.setPedido(pedido);

            // Guardar en MySQL
            int idReclamo = reclamoDAO.registrar(reclamo);

            if (idReclamo > 0) {
                response.sendRedirect(
                        contexto + "/pages/gracias-reclamo.jsp?id=" + idReclamo
                );
            } else {
                redirigir(response, contexto, "error");
            }

        } catch (NumberFormatException | java.time.DateTimeException e) {
            redirigir(response, contexto, "datos");

        } catch (SQLException e) {
            getServletContext().log("Error al registrar el reclamo de PURIQ.", e);
            redirigir(response, contexto, "error");
        }
    }

    private String parametro(HttpServletRequest request, String nombre) {
        String valor = request.getParameter(nombre);
        return valor == null ? "" : valor.trim();
    }

    private boolean longitudValida(String valor, int minimo, int maximo) {
        return valor != null
                && valor.length() >= minimo
                && valor.length() <= maximo;
    }

    private void redirigir(HttpServletResponse response,
            String contexto,
            String resultado) throws IOException {

        response.sendRedirect(
                contexto + "/pages/reclamos.jsp?reclamo=" + resultado
        );
    }
}
