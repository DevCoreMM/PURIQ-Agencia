
package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ReclamoAdminDAO {

    public List<String[]> listarReclamos() throws SQLException {
        List<String[]> reclamos = new ArrayList<>();

        String sql = "SELECT id_reclamo, nombres, apellidos, "
                + "tipo_documento, numero_documento, correo, telefono, "
                + "tipo_solicitud, tipo_bien_servicio, "
                + "monto_reclamado, estado, fecha_registro "
                + "FROM reclamos ORDER BY fecha_registro DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                String[] r = new String[12];

                r[0] = String.valueOf(rs.getInt("id_reclamo"));
                r[1] = rs.getString("nombres");
                r[2] = rs.getString("apellidos");
                r[3] = rs.getString("tipo_documento");
                r[4] = rs.getString("numero_documento");
                r[5] = rs.getString("correo");
                r[6] = rs.getString("telefono");
                r[7] = rs.getString("tipo_solicitud");
                r[8] = rs.getString("tipo_bien_servicio");

                java.math.BigDecimal monto =
                        rs.getBigDecimal("monto_reclamado");
                r[9] = monto != null ? monto.toString() : "No especificado";

                r[10] = rs.getString("estado");
                r[11] = rs.getString("fecha_registro");

                reclamos.add(r);
            }
        }

        return reclamos;
    }

    public void actualizarEstado(int idReclamo, String estado)
            throws SQLException {

        if (!"Pendiente".equals(estado)
                && !"En proceso".equals(estado)
                && !"Resuelto".equals(estado)) {
            throw new IllegalArgumentException("Estado no válido.");
        }

        String sql = "UPDATE reclamos SET estado = ? "
                + "WHERE id_reclamo = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setInt(2, idReclamo);
            ps.executeUpdate();
        }
    }

    public void eliminarReclamo(int idReclamo) throws SQLException {
        String sql = "DELETE FROM reclamos WHERE id_reclamo = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idReclamo);
            ps.executeUpdate();
        }
    }
    
public String[] obtenerReclamo(int idReclamo) throws SQLException {

    String sql = "SELECT id_reclamo, nombres, apellidos, "
            + "tipo_documento, numero_documento, domicilio, correo, "
            + "telefono, tipo_solicitud, tipo_bien_servicio, "
            + "descripcion_bien_servicio, monto_reclamado, "
            + "fecha_incidente, detalle, pedido, estado, fecha_registro "
            + "FROM reclamos WHERE id_reclamo = ?";

    try (Connection conexion = Conexion.conectar();
         PreparedStatement ps = conexion.prepareStatement(sql)) {

        ps.setInt(1, idReclamo);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                String[] r = new String[17];

                r[0] = String.valueOf(rs.getInt("id_reclamo"));
                r[1] = rs.getString("nombres");
                r[2] = rs.getString("apellidos");
                r[3] = rs.getString("tipo_documento");
                r[4] = rs.getString("numero_documento");
                r[5] = rs.getString("domicilio");
                r[6] = rs.getString("correo");
                r[7] = rs.getString("telefono");
                r[8] = rs.getString("tipo_solicitud");
                r[9] = rs.getString("tipo_bien_servicio");
                r[10] = rs.getString("descripcion_bien_servicio");

                java.math.BigDecimal monto =
                        rs.getBigDecimal("monto_reclamado");
                r[11] = monto != null ? monto.toString() : "";

                java.sql.Date fechaIncidente =
                        rs.getDate("fecha_incidente");
                r[12] = fechaIncidente != null
                        ? fechaIncidente.toString() : "";

                r[13] = rs.getString("detalle");
                r[14] = rs.getString("pedido");
                r[15] = rs.getString("estado");
                r[16] = rs.getString("fecha_registro");

                return r;
            }
        }
    }

    return null;
}

}
