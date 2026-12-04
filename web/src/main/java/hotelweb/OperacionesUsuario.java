package hotelweb;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.LinkedList;
import mundo.ConexionBD;

public class OperacionesUsuario {

    private static final String COLUMNAS = "u.idUsuario, u.usuario, u.nombre, u.claveHash, u.rol, u.idCliente, u.activo, u.createdAt, "
            + "CONCAT(c.nombre, ' ', c.apellido)";
    private static final String DESDE = " FROM usuario u LEFT JOIN cliente c ON c.id = u.idCliente";

    private static Usuario crear(ResultSet rs) throws Exception {
        Timestamp creado = rs.getTimestamp(8);
        return new Usuario(rs.getLong(1), rs.getString(2), rs.getString(3), rs.getString(4), rs.getString(5), rs.getInt(6),
                rs.getInt(7) == 1, creado == null ? null : creado.toLocalDateTime(), rs.getString(9));
    }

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

    // Usuario activo con ese nombre de usuario (para el login)
    public static Usuario buscar(String usuario) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement(
                    "SELECT " + COLUMNAS + DESDE + " WHERE u.usuario = ? AND u.activo = 1");
            ps.setString(1, usuario);
            ResultSet rs = ps.executeQuery();
            Usuario u = rs.next() ? crear(rs) : null;
            rs.close();
            ps.close();
            return u;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    // Usuario activo con ese id; null si no existe o lo desactivaron (se revisa en cada pagina)
    public static Usuario buscarActivo(long idUsuario) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement(
                    "SELECT " + COLUMNAS + DESDE + " WHERE u.idUsuario = ? AND u.activo = 1");
            ps.setLong(1, idUsuario);
            ResultSet rs = ps.executeQuery();
            Usuario u = rs.next() ? crear(rs) : null;
            rs.close();
            ps.close();
            return u;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    public static Usuario buscarPorId(long idUsuario) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement("SELECT " + COLUMNAS + DESDE + " WHERE u.idUsuario = ?");
            ps.setLong(1, idUsuario);
            ResultSet rs = ps.executeQuery();
            Usuario u = rs.next() ? crear(rs) : null;
            rs.close();
            ps.close();
            return u;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    public static LinkedList<Usuario> listar() throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement("SELECT " + COLUMNAS + DESDE + " ORDER BY u.idUsuario");
            ResultSet rs = ps.executeQuery();
            LinkedList<Usuario> lista = new LinkedList<>();
            while (rs.next()) {
                lista.add(crear(rs));
            }
            rs.close();
            ps.close();
            return lista;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    // true si ya hay otro usuario (distinto de exceptoId) con ese nombre de usuario
    public static boolean existe(String usuario, long exceptoId) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement("SELECT COUNT(*) FROM usuario WHERE usuario = ? AND idUsuario <> ?");
            ps.setString(1, usuario);
            ps.setLong(2, exceptoId);
            ResultSet rs = ps.executeQuery();
            rs.next();
            boolean hay = rs.getInt(1) > 0;
            rs.close();
            ps.close();
            return hay;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    // true si ese cliente ya tiene otro usuario
    public static boolean clienteVinculado(int idCliente, long exceptoId) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement("SELECT COUNT(*) FROM usuario WHERE idCliente = ? AND idUsuario <> ?");
            ps.setInt(1, idCliente);
            ps.setLong(2, exceptoId);
            ResultSet rs = ps.executeQuery();
            rs.next();
            boolean hay = rs.getInt(1) > 0;
            rs.close();
            ps.close();
            return hay;
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    // Solo crea el usuario si la tabla esta vacia (el primer usuario, que es ADMIN). Devuelve false si ya habia usuarios.
    public static boolean crearPrimero(String usuario, String nombre, String claveHash) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement(
                    "INSERT INTO usuario (usuario, nombre, claveHash, rol) "
                    + "SELECT ?, ?, ?, 'ADMIN' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM usuario)");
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

    // idCliente 0 = sin cliente
    public static void guardar(String usuario, String nombre, String claveHash, String rol, int idCliente, boolean activo) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            PreparedStatement ps = con.getConexion().prepareStatement(
                    "INSERT INTO usuario (usuario, nombre, claveHash, rol, idCliente, activo) VALUES (?, ?, ?, ?, ?, ?)");
            ps.setString(1, usuario);
            ps.setString(2, nombre);
            ps.setString(3, claveHash);
            ps.setString(4, rol);
            if (idCliente == 0) {
                ps.setNull(5, java.sql.Types.INTEGER);
            } else {
                ps.setInt(5, idCliente);
            }
            ps.setInt(6, activo ? 1 : 0);
            ps.executeUpdate();
            ps.close();
        } finally {
            ConexionBD.cerrar(con);
        }
    }

    // claveHash null = dejar la clave como esta
    public static boolean modificar(long idUsuario, String usuario, String nombre, String claveHash, String rol, int idCliente, boolean activo) throws Exception {
        ConexionBD con = null;
        try {
            con = ConexionBD.abrir();
            String sql = "UPDATE usuario SET usuario = ?, nombre = ?, rol = ?, idCliente = ?, activo = ?"
                    + (claveHash == null ? "" : ", claveHash = ?") + " WHERE idUsuario = ?";
            PreparedStatement ps = con.getConexion().prepareStatement(sql);
            int i = 1;
            ps.setString(i++, usuario);
            ps.setString(i++, nombre);
            ps.setString(i++, rol);
            if (idCliente == 0) {
                ps.setNull(i++, java.sql.Types.INTEGER);
            } else {
                ps.setInt(i++, idCliente);
            }
            ps.setInt(i++, activo ? 1 : 0);
            if (claveHash != null) {
                ps.setString(i++, claveHash);
            }
            ps.setLong(i, idUsuario);
            int filas = ps.executeUpdate();
            ps.close();
            return filas == 1;
        } finally {
            ConexionBD.cerrar(con);
        }
    }
}
