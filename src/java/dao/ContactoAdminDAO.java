
package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ContactoAdminDAO {

    public List<String[]> listarContactos() throws SQLException {
        List<String[]> contactos = new ArrayList<>();

        String sql = "SELECT id_contacto, nombre, apellido, correo, "
                   + "asunto, fecha_envio "
                   + "FROM contactos ORDER BY fecha_envio DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                String[] contacto = new String[6];

                contacto[0] = String.valueOf(rs.getInt("id_contacto"));
                contacto[1] = rs.getString("nombre");
                contacto[2] = rs.getString("apellido");
                contacto[3] = rs.getString("correo");
                contacto[4] = rs.getString("asunto");
                contacto[5] = rs.getTimestamp("fecha_envio").toString();

                contactos.add(contacto);
            }
        }

        return contactos;
    }

    public String[] obtenerContacto(int idContacto) throws SQLException {
        String sql = "SELECT id_contacto, nombre, apellido, correo, "
                   + "asunto, mensaje, fecha_envio "
                   + "FROM contactos WHERE id_contacto = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idContacto);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new String[]{
                        String.valueOf(rs.getInt("id_contacto")),
                        rs.getString("nombre"),
                        rs.getString("apellido"),
                        rs.getString("correo"),
                        rs.getString("asunto"),
                        rs.getString("mensaje"),
                        rs.getTimestamp("fecha_envio").toString()
                    };
                }
            }
        }

        return null;
    }
}
