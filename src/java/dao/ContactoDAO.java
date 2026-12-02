
package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class ContactoDAO {

    public boolean registrar(String nombre, String apellido,
                             String correo, String asunto,
                             String mensaje) throws SQLException {

        String sql = "INSERT INTO contactos "
                + "(nombre, apellido, correo, asunto, mensaje) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nombre);
            ps.setString(2, apellido);
            ps.setString(3, correo);
            ps.setString(4, asunto);
            ps.setString(5, mensaje);

            return ps.executeUpdate() == 1;
        }
    }
}
