package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

// Pagina para crear el primer usuario. Solo funciona mientras la tabla usuario este vacia.
@WebServlet("/primer-usuario")
public class PrimerUsuarioServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        if (OperacionesUsuario.contar() > 0) {
            resp.sendRedirect("login");
            return;
        }
        Web.ver(req, resp, "primer-usuario");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        if (OperacionesUsuario.contar() > 0) {
            resp.sendRedirect("login");
            return;
        }
        String usuario = Web.texto(req, "usuario");
        String nombre = Web.texto(req, "nombre");
        String clave = req.getParameter("clave") == null ? "" : req.getParameter("clave");
        String repetida = req.getParameter("repetida") == null ? "" : req.getParameter("repetida");

        String error = null;
        if (!usuario.matches("[A-Za-z0-9._-]{3,40}")) {
            error = "El usuario debe tener entre 3 y 40 letras, números, punto, guion o guion bajo.";
        } else if (nombre.length() < 2 || nombre.length() > 80) {
            error = "El nombre debe tener entre 2 y 80 caracteres.";
        } else if (clave.length() < 8 || clave.length() > 128) {
            error = "La clave debe tener entre 8 y 128 caracteres.";
        } else if (!clave.equals(repetida)) {
            error = "Las dos claves no son iguales.";
        }
        if (error != null) {
            Web.aviso(req, error, "danger");
            resp.sendRedirect("primer-usuario");
            return;
        }

        if (OperacionesUsuario.crearPrimero(usuario, nombre, Clave.cifrar(clave))) {
            Web.aviso(req, "Usuario creado. Ya puedes ingresar.", "success");
        }
        resp.sendRedirect("login");
    }
}
