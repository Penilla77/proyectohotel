package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mundo.OperacionesCliente;

// Administracion de usuarios (solo ADMIN, lo exige FiltroSesion)
@WebServlet("/usuarios")
public class UsuariosServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("usuarios", OperacionesUsuario.listar());
        req.setAttribute("clientes", OperacionesCliente.listar());
        Web.ver(req, resp, "usuarios");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String accion = Web.texto(req, "accion");
        if (accion.equals("guardar")) {
            guardar(req);
        } else if (accion.equals("modificar")) {
            modificar(req);
        }
        resp.sendRedirect("usuarios");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String error = validar(req, 0, true);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        String rol = Web.texto(req, "rol");
        OperacionesUsuario.guardar(Web.texto(req, "usuario"), Web.texto(req, "nombre"), Clave.cifrar(req.getParameter("clave")),
                rol, idCliente(req, rol), activo(req));
        Web.aviso(req, "Usuario creado", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        long id = Web.entero(req, "id", 0);
        Usuario actual = OperacionesUsuario.buscarPorId(id);
        if (actual == null) {
            Web.aviso(req, "Usuario no encontrado", "danger");
            return;
        }
        String error = validar(req, id, false);
        if (error == null && id == Web.usuario(req).getIdUsuario()
                && (!Web.texto(req, "rol").equals(actual.getRol()) || !activo(req))) {
            error = "No puedes cambiar tu propio rol ni desactivarte.";
        }
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        String rol = Web.texto(req, "rol");
        String clave = req.getParameter("clave");
        String hash = clave == null || clave.isEmpty() ? null : Clave.cifrar(clave);
        if (OperacionesUsuario.modificar(id, Web.texto(req, "usuario"), Web.texto(req, "nombre"), hash, rol, idCliente(req, rol), activo(req))) {
            Web.aviso(req, "Usuario actualizado", "success");
        } else {
            Web.aviso(req, "Usuario no encontrado", "danger");
        }
    }

    private static boolean activo(HttpServletRequest req) {
        return !Web.texto(req, "activo").equals("0");
    }

    // Solo los usuarios CLIENTE llevan cliente
    private static int idCliente(HttpServletRequest req, String rol) {
        return rol.equals(Rol.CLIENTE) ? Web.entero(req, "cliente", 0) : 0;
    }

    // id = 0 para un usuario nuevo. En un usuario nuevo la clave es obligatoria; al modificar, vacia = no cambiarla.
    private String validar(HttpServletRequest req, long id, boolean nuevo) throws Exception {
        String usuario = Web.texto(req, "usuario");
        String nombre = Web.texto(req, "nombre");
        String rol = Web.texto(req, "rol");
        String clave = req.getParameter("clave") == null ? "" : req.getParameter("clave");
        String repetida = req.getParameter("repetida") == null ? "" : req.getParameter("repetida");

        if (!usuario.matches("[A-Za-z0-9._-]{3,40}")) {
            return "El usuario debe tener entre 3 y 40 letras, números, punto, guion o guion bajo.";
        }
        if (nombre.length() < 2 || nombre.length() > 80) {
            return "El nombre debe tener entre 2 y 80 caracteres.";
        }
        if (!Rol.valido(rol)) {
            return "Elige el tipo de usuario.";
        }
        if (nuevo || !clave.isEmpty()) {
            String problema = PoliticaClave.error(clave, usuario);
            if (problema != null) {
                return problema;
            }
            if (!clave.equals(repetida)) {
                return "Las dos claves no son iguales.";
            }
        }
        if (OperacionesUsuario.existe(usuario, id)) {
            return "Ya existe un usuario con ese nombre de usuario.";
        }
        if (rol.equals(Rol.CLIENTE)) {
            int idCliente = Web.entero(req, "cliente", 0);
            if (idCliente == 0 || OperacionesCliente.buscar(idCliente) == null) {
                return "Elige el cliente de este usuario.";
            }
            if (OperacionesUsuario.clienteVinculado(idCliente, id)) {
                return "Ese cliente ya tiene un usuario.";
            }
        }
        return null;
    }
}
