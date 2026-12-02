
package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO {

    private int contar(String sql) throws SQLException {
        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        }

        return 0;
    }

    public int contarUsuarios() throws SQLException {
        return contar("SELECT COUNT(*) FROM usuarios");
    }

    public int contarUsuariosActivos() throws SQLException {
        return contar(
            "SELECT COUNT(*) FROM usuarios WHERE estado = TRUE"
        );
    }

    public int contarReservas() throws SQLException {
        return contar("SELECT COUNT(*) FROM reservas");
    }

    public int contarContactos() throws SQLException {
        return contar("SELECT COUNT(*) FROM contactos");
    }

    public int contarReclamos() throws SQLException {
        return contar("SELECT COUNT(*) FROM reclamos");
    }
}
