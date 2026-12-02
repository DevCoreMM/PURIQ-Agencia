package dao;

import config.Conexion;
import modelo.Reclamo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;

public class ReclamoDAO {

    public int registrar(Reclamo reclamo) throws SQLException {

        String sql = "INSERT INTO reclamos ("
                + "nombres, apellidos, tipo_documento, numero_documento, "
                + "domicilio, correo, telefono, tipo_solicitud, "
                + "tipo_bien_servicio, descripcion_bien_servicio, "
                + "monto_reclamado, fecha_incidente, detalle, pedido"
                + ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(
                     sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, reclamo.getNombres());
            ps.setString(2, reclamo.getApellidos());
            ps.setString(3, reclamo.getTipoDocumento());
            ps.setString(4, reclamo.getNumeroDocumento());
            ps.setString(5, reclamo.getDomicilio());
            ps.setString(6, reclamo.getCorreo());
            ps.setString(7, reclamo.getTelefono());
            ps.setString(8, reclamo.getTipoSolicitud());
            ps.setString(9, reclamo.getTipoBienServicio());
            ps.setString(10, reclamo.getDescripcionBienServicio());

            if (reclamo.getMontoReclamado() != null) {
                ps.setBigDecimal(11, reclamo.getMontoReclamado());
            } else {
                ps.setNull(11, Types.DECIMAL);
            }

            if (reclamo.getFechaIncidente() != null) {
                ps.setDate(12, reclamo.getFechaIncidente());
            } else {
                ps.setNull(12, Types.DATE);
            }

            ps.setString(13, reclamo.getDetalle());
            ps.setString(14, reclamo.getPedido());

            int filas = ps.executeUpdate();

            if (filas > 0) {
                try (ResultSet resultado = ps.getGeneratedKeys()) {
                    if (resultado.next()) {
                        return resultado.getInt(1);
                    }
                }
            }
        }

        return -1;
    }
}