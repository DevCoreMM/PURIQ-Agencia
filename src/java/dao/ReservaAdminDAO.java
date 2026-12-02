package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ReservaAdminDAO {

    public List<String[]> listarReservas() throws SQLException {

        List<String[]> lista = new ArrayList<>();

        String sql = "SELECT r.id_reserva, r.id_usuario, "
                + "u.nombres, u.apellidos, u.correo, "
                + "r.nombre_paquete, r.fecha_viaje, "
                + "r.adultos, r.ninos, r.hotel, "
                + "r.comidas, r.tour_adicional, "
                + "r.tipo_tour, r.precio_total, "
                + "r.estado, r.fecha_reserva "
                + "FROM reservas r "
                + "INNER JOIN usuarios u "
                + "ON r.id_usuario = u.id_usuario "
                + "ORDER BY r.id_reserva DESC";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] reserva = new String[16];

                reserva[0] = String.valueOf(rs.getInt("id_reserva"));
                reserva[1] = String.valueOf(rs.getInt("id_usuario"));
                reserva[2] = rs.getString("nombres");
                reserva[3] = rs.getString("apellidos");
                reserva[4] = rs.getString("correo");
                reserva[5] = rs.getString("nombre_paquete");
                reserva[6] = String.valueOf(rs.getDate("fecha_viaje"));
                reserva[7] = String.valueOf(rs.getInt("adultos"));
                reserva[8] = String.valueOf(rs.getInt("ninos"));
                reserva[9] = rs.getString("hotel");
                reserva[10] = rs.getBoolean("comidas") ? "Sí" : "No";
                reserva[11] = rs.getBoolean("tour_adicional") ? "Sí" : "No";
                reserva[12] = rs.getString("tipo_tour");
                reserva[13] = rs.getBigDecimal("precio_total").toString();
                reserva[14] = rs.getString("estado");
                reserva[15] = String.valueOf(rs.getTimestamp("fecha_reserva"));

                lista.add(reserva);
            }
        }

        return lista;
    }

    public boolean actualizarReserva(
            int idReserva,
            java.sql.Date fechaViaje,
            int adultos,
            int ninos,
            String hotel,
            boolean comidas,
            boolean tourAdicional,
            String tipoTour,
            String estado) throws SQLException {

        String sql = "SELECT nombre_paquete FROM reservas "
                + "WHERE id_reserva = ?";

        try (Connection conexion = Conexion.conectar()) {

            String nombrePaquete;

            // Obtener el paquete original sin modificarlo.
            try (PreparedStatement ps = conexion.prepareStatement(sql)) {
                ps.setInt(1, idReserva);

                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        return false;
                    }

                    nombrePaquete = rs.getString("nombre_paquete");
                }
            }

            // Precio base según el paquete reservado.
            java.math.BigDecimal precioBase;

            switch (nombrePaquete) {
                case "Paracas y Huacachina":
                    precioBase = new java.math.BigDecimal("899.00");
                    break;

                case "Cusco":
                case "Amazonía - Iquitos":
                case "Cordillera Blanca":
                case "Arequipa y Colca":
                case "Trujillo Cultural":
                    precioBase = new java.math.BigDecimal("1999.00");
                    break;

                default:
                    throw new SQLException(
                            "No se reconoce el paquete: " + nombrePaquete);
            }

            // Suplemento de hotel.
            java.math.BigDecimal suplementoHotel;

            switch (hotel) {
                case "Estandar":
                case "Estándar":
                    suplementoHotel = java.math.BigDecimal.ZERO;
                    break;

                case "Premium":
                    suplementoHotel = new java.math.BigDecimal("100.00");
                    break;

                case "Lujo":
                    suplementoHotel = new java.math.BigDecimal("200.00");
                    break;

                default:
                    throw new SQLException("Tipo de hotel no válido.");
            }

            // Suplemento de comidas.
            java.math.BigDecimal suplementoComidas = comidas
                    ? new java.math.BigDecimal("50.00")
                    : java.math.BigDecimal.ZERO;

            // Validar el tipo de tour y su suplemento.
            java.math.BigDecimal suplementoTour;

            switch (tipoTour) {
                case "Ninguna":
                    suplementoTour = java.math.BigDecimal.ZERO;
                    tourAdicional = false;
                    break;

                case "Paseo adicional":
                    suplementoTour = new java.math.BigDecimal("80.00");
                    tourAdicional = true;
                    break;

                case "Actividad de aventura":
                    suplementoTour = new java.math.BigDecimal("120.00");
                    tourAdicional = true;
                    break;

                default:
                    throw new SQLException("Tipo de tour no válido.");
            }

            // Calcular los precios.
            java.math.BigDecimal precioUnitario = precioBase
                    .add(suplementoHotel)
                    .add(suplementoComidas)
                    .add(suplementoTour);

            java.math.BigDecimal precioTotal = precioUnitario.multiply(
                    java.math.BigDecimal.valueOf((long) adultos + ninos));

            // Guardar los cambios y actualizar ambos precios.
            String actualizar = "UPDATE reservas SET "
                    + "fecha_viaje = ?, adultos = ?, ninos = ?, "
                    + "hotel = ?, comidas = ?, tour_adicional = ?, "
                    + "tipo_tour = ?, estado = ?, "
                    + "precio_unitario = ?, precio_total = ? "
                    + "WHERE id_reserva = ?";

            try (PreparedStatement ps = conexion.prepareStatement(actualizar)) {
                ps.setDate(1, fechaViaje);
                ps.setInt(2, adultos);
                ps.setInt(3, ninos);
                ps.setString(4, hotel);
                ps.setBoolean(5, comidas);
                ps.setBoolean(6, tourAdicional);
                ps.setString(7, tipoTour);
                ps.setString(8, estado);
                ps.setBigDecimal(9, precioUnitario);
                ps.setBigDecimal(10, precioTotal);
                ps.setInt(11, idReserva);

                return ps.executeUpdate() > 0;
            }
        }
    }

    public boolean eliminarReserva(int idReserva) throws SQLException {

        String sql = "DELETE FROM reservas WHERE id_reserva = ?";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idReserva);

            return ps.executeUpdate() > 0;
        }
    }

    public String[] obtenerReserva(int idReserva) throws SQLException {

        String sql = "SELECT id_reserva, fecha_viaje, adultos, ninos, "
                + "hotel, comidas, tour_adicional, tipo_tour, estado "
                + "FROM reservas WHERE id_reserva = ?";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idReserva);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new String[]{
                        String.valueOf(rs.getInt("id_reserva")),
                        String.valueOf(rs.getDate("fecha_viaje")),
                        String.valueOf(rs.getInt("adultos")),
                        String.valueOf(rs.getInt("ninos")),
                        rs.getString("hotel"),
                        String.valueOf(rs.getBoolean("comidas")),
                        String.valueOf(rs.getBoolean("tour_adicional")),
                        rs.getString("tipo_tour"),
                        rs.getString("estado")
                    };
                }
            }
        }

        return null;
    }
}
