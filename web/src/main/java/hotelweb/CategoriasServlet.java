package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mundo.Categoria;
import mundo.OperacionesCategoria;

@WebServlet("/categorias")
public class CategoriasServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Categoria hab = OperacionesCategoria.buscarPorDetalle("Habitación");
        req.setAttribute("categorias", OperacionesCategoria.listar());
        req.setAttribute("codHabitacion", hab == null ? -1 : hab.getCodCategoria());
        Web.ver(req, resp, "categorias");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String accion = Web.texto(req, "accion");
        if (accion.equals("guardar")) {
            guardar(req);
        } else if (accion.equals("modificar")) {
            modificar(req);
        } else if (accion.equals("eliminar")) {
            eliminar(req);
        }
        resp.sendRedirect("categorias");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String det = Web.texto(req, "detalle");
        String error = validar(det);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        if (OperacionesCategoria.buscarPorDetalle(det) != null) {
            Web.aviso(req, "Ya existe una categoría con ese detalle", "danger");
            return;
        }
        OperacionesCategoria.Guardar(new Categoria(OperacionesCategoria.nuevoCod(), det));
        Web.aviso(req, "Datos guardados correctamente.", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige una categoría de la tabla", "danger");
            return;
        }
        String det = Web.texto(req, "detalle");
        String error = validar(det);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        if (OperacionesCategoria.esHabitacion(id)) {
            Web.aviso(req, "La categoría Habitación no se puede modificar", "danger");
            return;
        }
        Categoria otra = OperacionesCategoria.buscarPorDetalle(det);
        if (otra != null && otra.getCodCategoria() != id) {
            Web.aviso(req, "Ya existe otra categoría con ese detalle", "danger");
            return;
        }
        if (OperacionesCategoria.modificar(id, det)) {
            Web.aviso(req, "Se ha modificado correctamente la categoría", "success");
        } else {
            Web.aviso(req, "Categoría no encontrada", "danger");
        }
    }

    private void eliminar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige una categoría de la tabla", "danger");
            return;
        }
        if (OperacionesCategoria.esHabitacion(id)) {
            Web.aviso(req, "La categoría Habitación no se puede eliminar", "danger");
            return;
        }
        if (OperacionesCategoria.eliminar(id)) {
            Web.aviso(req, "Categoría eliminada correctamente", "success");
        } else {
            Web.aviso(req, "Categoría no encontrada", "danger");
        }
    }

    private String validar(String detalle) {
        if (detalle.isEmpty()) {
            return "Todos los campos son obligatorios";
        }
        if (detalle.length() > 30) {
            return "El detalle puede tener máximo 30 caracteres";
        }
        return null;
    }
}
