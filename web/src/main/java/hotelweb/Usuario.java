package hotelweb;

import java.time.LocalDateTime;

public class Usuario {
    private final long idUsuario;
    private final String usuario;
    private final String nombre;
    private final String claveHash;
    private final String rol;
    private final int idCliente;
    private final boolean activo;
    private final LocalDateTime creado;
    private final String cliente;

    public Usuario(long idUsuario, String usuario, String nombre, String claveHash, String rol, int idCliente,
            boolean activo, LocalDateTime creado, String cliente) {
        this.idUsuario = idUsuario;
        this.usuario = usuario;
        this.nombre = nombre;
        this.claveHash = claveHash;
        this.rol = rol;
        this.idCliente = idCliente;
        this.activo = activo;
        this.creado = creado;
        this.cliente = cliente;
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

    public String getRol() {
        return rol;
    }

    // 0 si no es un usuario cliente
    public int getIdCliente() {
        return idCliente;
    }

    public boolean isActivo() {
        return activo;
    }

    public LocalDateTime getCreado() {
        return creado;
    }

    // Nombre del cliente al que esta ligado (solo para mostrar en la lista de usuarios)
    public String getNombreCliente() {
        return cliente;
    }

    public String getNombreRol() {
        return Rol.nombre(rol);
    }

    public boolean isAdmin() {
        return Rol.ADMIN.equals(rol);
    }

    public boolean isCliente() {
        return Rol.CLIENTE.equals(rol);
    }

    // Lo que se guarda en la sesion: sin la clave
    public Usuario sinClave() {
        return new Usuario(idUsuario, usuario, nombre, null, rol, idCliente, activo, creado, cliente);
    }
}
