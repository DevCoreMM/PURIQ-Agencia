package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import modelo.Usuario;

public class UsuarioDAO {

    public List<Usuario> listarUsuarios() throws SQLException {

        List<Usuario> lista = new ArrayList<>();

        String sql = "SELECT id_usuario, nombres, apellidos, correo, "
                + "telefono, fecha_registro, estado, rol "
                + "FROM usuarios ORDER BY id_usuario DESC";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Usuario usuario = new Usuario();

                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setNombres(rs.getString("nombres"));
                usuario.setApellidos(rs.getString("apellidos"));
                usuario.setCorreo(rs.getString("correo"));
                usuario.setTelefono(rs.getString("telefono"));
                usuario.setFechaRegistro(
                        rs.getTimestamp("fecha_registro")
                );
                usuario.setEstado(rs.getBoolean("estado"));
                usuario.setRol(rs.getString("rol"));

                lista.add(usuario);
            }
        }

        return lista;
    }

    public boolean eliminarUsuario(int idUsuario, int idAdmin)
            throws SQLException {

        String sql = "DELETE FROM usuarios "
                + "WHERE id_usuario = ? "
                + "AND id_usuario <> ?";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            ps.setInt(2, idAdmin);

            return ps.executeUpdate() > 0;
        }
    }

    public List<Usuario> buscarUsuarios(String busqueda)
            throws SQLException {

        List<Usuario> lista = new ArrayList<>();

        String sql = "SELECT id_usuario, nombres, apellidos, correo, "
                + "telefono, fecha_registro, estado, rol "
                + "FROM usuarios "
                + "WHERE nombres LIKE ? "
                + "OR apellidos LIKE ? "
                + "OR correo LIKE ? "
                + "OR telefono LIKE ? "
                + "ORDER BY id_usuario DESC";

        try (Connection conexion = Conexion.conectar(); PreparedStatement ps = conexion.prepareStatement(sql)) {

            String filtro = "%" + busqueda.trim() + "%";

            ps.setString(1, filtro);
            ps.setString(2, filtro);
            ps.setString(3, filtro);
            ps.setString(4, filtro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Usuario usuario = new Usuario();

                    usuario.setIdUsuario(rs.getInt("id_usuario"));
                    usuario.setNombres(rs.getString("nombres"));
                    usuario.setApellidos(rs.getString("apellidos"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setTelefono(rs.getString("telefono"));
                    usuario.setFechaRegistro(
                            rs.getTimestamp("fecha_registro"));
                    usuario.setEstado(rs.getBoolean("estado"));
                    usuario.setRol(rs.getString("rol"));

                    lista.add(usuario);
                }
            }
        }

        return lista;
    }

}
