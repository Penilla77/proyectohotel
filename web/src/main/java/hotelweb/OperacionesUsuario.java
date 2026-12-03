package hotelweb;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import mundo.ConexionBD;

public class OperacionesUsuario {

    public static int contar() throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement("SELECT COUNT(*) FROM usuario");
            ResultSet rs = ps.executeQuery();
            rs.next();
            int total = rs.getInt(1);
            rs.close();
            ps.close();
            return total;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    public static Usuario buscar(String usuario) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement(
                    "SELECT idUsuario, usuario, nombre, claveHash FROM usuario WHERE usuario = ? AND activo = 1");
            ps.setString(1, usuario);
            ResultSet rs = ps.executeQuery();
            Usuario u = null;
            if (rs.next()) {
                u = new Usuario(rs.getLong(1), rs.getString(2), rs.getString(3), rs.getString(4));
            }
            rs.close();
            ps.close();
            return u;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    // Solo crea el usuario si la tabla esta vacia (el primer usuario). Devuelve false si ya habia usuarios.
    public static boolean crearPrimero(String usuario, String nombre, String claveHash) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement(
                    "INSERT INTO usuario (usuario, nombre, claveHash) "
                    + "SELECT ?, ?, ? FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM usuario)");
            ps.setString(1, usuario);
            ps.setString(2, nombre);
            ps.setString(3, claveHash);
            int filas = ps.executeUpdate();
            ps.close();
            return filas == 1;
        } finally {
            ConexionBD.cerrar(con);
        }
    }
}
