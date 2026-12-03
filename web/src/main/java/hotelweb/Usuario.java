package hotelweb;

public class Usuario {
    private final long idUsuario;
    private final String usuario;
    private final String nombre;
    private final String claveHash;

    public Usuario(long idUsuario, String usuario, String nombre, String claveHash) {
        this.idUsuario = idUsuario;
        this.usuario = usuario;
        this.nombre = nombre;
        this.claveHash = claveHash;
    }

    public long getIdUsuario() {
        return idUsuario;
    }

    public String getUsuario() {
        return usuario;
    }

    public String getNombre() {
        return nombre;
    }

    public String getClaveHash() {
        return claveHash;
    }

    // Lo que se guarda en la sesion: sin la clave
    public Usuario sinClave() {
        return new Usuario(idUsuario, usuario, nombre, null);
    }
}
