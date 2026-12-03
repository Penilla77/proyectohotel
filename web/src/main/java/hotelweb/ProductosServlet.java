package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.Map;
import mundo.Categoria;
import mundo.Hotel;
import mundo.OperacionesCategoria;
import mundo.OperacionesProducto;
import mundo.Producto;

@WebServlet("/productos")
public class ProductosServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Map<Integer, String> nombres = new HashMap<>();
        for (Categoria c : OperacionesCategoria.listar()) {
            nombres.put(c.getCodCategoria(), c.getDetalle());
        }
        Categoria hab = OperacionesCategoria.buscarPorDetalle("Habitación");
        req.setAttribute("codHabitacion", hab == null ? -1 : hab.getCodCategoria());
        req.setAttribute("productos", OperacionesProducto.listar());
        req.setAttribute("categorias", OperacionesCategoria.listar());
        req.setAttribute("nombresCategoria", nombres);
        Web.ver(req, resp, "productos");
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
        resp.sendRedirect("productos");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String error = validar(req, false);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        String cod = Web.texto(req, "codigo");
        int idCat = Web.entero(req, "categoria", -1);
        if (OperacionesProducto.buscarPorCodigo(cod) != null) {
            Web.aviso(req, "Ya existe un producto con ese código", "danger");
            return;
        }
        if (OperacionesCategoria.esHabitacion(idCat)) {
            Web.aviso(req, "La categoría Habitación solo tiene el producto de alojamiento", "danger");
            return;
        }
        Producto p = new Producto(OperacionesProducto.nuevoId(), cod, Web.texto(req, "descripcion"),
                new BigDecimal(Web.texto(req, "venta")), new BigDecimal(Web.texto(req, "compra")), Web.entero(req, "iva", 0),
                Web.entero(req, "existencia", 0), Web.usuario(req).getIdUsuario(), idCat, LocalDate.parse(Web.texto(req, "vencimiento")));
        OperacionesProducto.Guardar(p);
        Web.aviso(req, "Datos guardados correctamente.", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        long id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige un producto de la tabla", "danger");
            return;
        }
        Producto actual = OperacionesProducto.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Producto no encontrado", "danger");
            return;
        }
        String error = validar(req, Hotel.esHabitacion(actual));
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        String cod = Web.texto(req, "codigo");
        int idCat = Web.entero(req, "categoria", -1);
        Producto otro = OperacionesProducto.buscarPorCodigo(cod);
        if (otro != null && otro.getIdProducto() != id) {
            Web.aviso(req, "Ya existe otro producto con ese código", "danger");
            return;
        }
        if (Hotel.esHabitacion(actual) != OperacionesCategoria.esHabitacion(idCat)) {
            Web.aviso(req, "El producto de alojamiento no cambia de categoría, y ningún otro puede pasar a Habitación", "danger");
            return;
        }
        if (OperacionesProducto.modificar(id, cod, Web.texto(req, "descripcion"), new BigDecimal(Web.texto(req, "venta")),
                new BigDecimal(Web.texto(req, "compra")), Web.entero(req, "iva", 0), Web.entero(req, "existencia", 0), idCat,
                LocalDate.parse(Web.texto(req, "vencimiento")))) {
            Web.aviso(req, "Se ha modificado correctamente el producto", "success");
        } else {
            Web.aviso(req, "Producto no encontrado", "danger");
        }
    }

    private void eliminar(HttpServletRequest req) throws Exception {
        long id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige un producto de la tabla", "danger");
            return;
        }
        Producto actual = OperacionesProducto.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Producto no encontrado", "danger");
            return;
        }
        if (Hotel.esHabitacion(actual)) {
            Web.aviso(req, "El producto de alojamiento no se puede eliminar", "danger");
            return;
        }
        if (Hotel.productoTieneVentas(id)) {
            Web.aviso(req, "No se puede eliminar: el producto tiene ventas registradas", "danger");
            return;
        }
        if (OperacionesProducto.eliminar(id)) {
            Web.aviso(req, "Producto eliminado correctamente", "success");
        } else {
            Web.aviso(req, "Producto no encontrado", "danger");
        }
    }

    // Las mismas reglas del formulario de escritorio (FormProducto). El producto de alojamiento puede tener precios en 0.
    private String validar(HttpServletRequest req, boolean alojamiento) throws Exception {
        String cod = Web.texto(req, "codigo");
        String desc = Web.texto(req, "descripcion");
        String compra = Web.texto(req, "compra");
        String venta = Web.texto(req, "venta");
        String exist = Web.texto(req, "existencia");
        String venc = Web.texto(req, "vencimiento");

        if (cod.isEmpty() || desc.isEmpty() || compra.isEmpty() || venta.isEmpty() || exist.isEmpty() || venc.isEmpty()) {
            return "Todos los campos son obligatorios";
        }
        if (OperacionesCategoria.buscar(Web.entero(req, "categoria", -1)) == null) {
            return "Elige una categoría";
        }
        if (cod.length() > 10) {
            return "El código puede tener máximo 10 caracteres";
        }
        if (desc.length() > 40) {
            return "La descripción puede tener máximo 40 caracteres";
        }
        if (compra.length() > 9) {
            return "El precio de compra puede tener máximo 9 dígitos";
        }
        if (!Web.soloDigitos(compra)) {
            return "El precio de compra debe ser un número";
        }
        if (venta.length() > 9) {
            return "El precio de venta puede tener máximo 9 dígitos";
        }
        if (!Web.soloDigitos(venta)) {
            return "El precio de venta debe ser un número";
        }
        if (exist.length() > 6) {
            return "La existencia puede tener máximo 6 dígitos";
        }
        if (!Web.soloDigitos(exist)) {
            return "La existencia debe ser un número";
        }
        if ((Integer.parseInt(compra) <= 0 || Integer.parseInt(venta) <= 0) && !alojamiento) {
            return "Los precios deben ser mayores a 0";
        }
        if (Integer.parseInt(venta) < Integer.parseInt(compra)) {
            return "El precio de venta no puede ser menor al de compra";
        }
        int iva = Web.entero(req, "iva", -1);
        if (iva != 0 && iva != 5 && iva != 19) {
            return "El IVA debe ser Exento, 5% o 19%";
        }
        try {
            if (LocalDate.parse(venc).isBefore(LocalDate.now())) {
                return "La fecha de vencimiento ya pasó";
            }
        } catch (DateTimeParseException e) {
            return "La fecha de vencimiento no es válida";
        }
        return null;
    }
}
