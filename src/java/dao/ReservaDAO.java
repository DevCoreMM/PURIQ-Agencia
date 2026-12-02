package dao;

import config.Conexion;
import modelo.Reserva;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;

public class ReservaDAO {

    public boolean registrar(Reserva reserva) throws SQLException {

        String sql = "INSERT INTO reservas "
                + "(id_usuario, nombre_paquete, fecha_viaje, adultos, ninos, "
                + "hotel, comidas, tour_adicional, tipo_tour, "
                + "precio_unitario, precio_total) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reserva.getIdUsuario());
            ps.setString(2, reserva.getNombrePaquete());
            ps.setDate(3, reserva.getFechaViaje());
            ps.setInt(4, reserva.getAdultos());
            ps.setInt(5, reserva.getNinos());
            ps.setString(6, reserva.getHotel());
            ps.setBoolean(7, reserva.isComidas());
            ps.setBoolean(8, reserva.isTourAdicional());
            ps.setString(9, reserva.getTipoTour());
            ps.setBigDecimal(10, reserva.getPrecioUnitario());
            ps.setBigDecimal(11, reserva.getPrecioTotal());

            return ps.executeUpdate() == 1;
        }
    }

    public List<Reserva> listarPorUsuario(int idUsuario) throws SQLException {
        List<Reserva> reservas = new ArrayList<>();

        String sql = "SELECT id_reserva, id_usuario, nombre_paquete, "
                + "fecha_viaje, adultos, ninos, hotel, comidas, "
                + "tour_adicional, tipo_tour, precio_unitario, "
                + "precio_total, estado, fecha_reserva "
                + "FROM reservas "
                + "WHERE id_usuario = ? "
                + "ORDER BY fecha_reserva DESC";

        try (Connection con = Conexion.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Reserva reserva = new Reserva();

                    reserva.setIdReserva(rs.getInt("id_reserva"));
                    reserva.setIdUsuario(rs.getInt("id_usuario"));
                    reserva.setNombrePaquete(rs.getString("nombre_paquete"));
                    reserva.setFechaViaje(rs.getDate("fecha_viaje"));
                    reserva.setAdultos(rs.getInt("adultos"));
                    reserva.setNinos(rs.getInt("ninos"));
                    reserva.setHotel(rs.getString("hotel"));
                    reserva.setComidas(rs.getBoolean("comidas"));
                    reserva.setTourAdicional(rs.getBoolean("tour_adicional"));
                    reserva.setTipoTour(rs.getString("tipo_tour"));
                    reserva.setPrecioUnitario(rs.getBigDecimal("precio_unitario"));
                    reserva.setPrecioTotal(rs.getBigDecimal("precio_total"));
                    reserva.setEstado(rs.getString("estado"));
                    reserva.setFechaReserva(rs.getTimestamp("fecha_reserva"));

                    reservas.add(reserva);
                }
            }
        }

        return reservas;
    }

    public boolean pagarDemostracion(int idReserva, int idUsuario)
            throws SQLException {

        String sql = "UPDATE reservas "
                + "SET estado = 'Pagada (demo)' "
                + "WHERE id_reserva = ? "
                + "AND id_usuario = ? "
                + "AND estado = 'Pendiente' "
                + "AND precio_total > 0";

        try (Connection con = Conexion.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idReserva);
            ps.setInt(2, idUsuario);

            return ps.executeUpdate() == 1;
        }
    }

    public boolean eliminarPendiente(int idReserva, int idUsuario)
            throws SQLException {

        String sql = "DELETE FROM reservas "
                + "WHERE id_reserva = ? "
                + "AND id_usuario = ? "
                + "AND estado = 'Pendiente'";

        try (Connection con = Conexion.conectar(); PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idReserva);
            ps.setInt(2, idUsuario);

            return ps.executeUpdate() == 1;
        }
    }

}
