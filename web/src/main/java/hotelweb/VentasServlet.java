package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;
import mundo.Cliente;
import mundo.Cuenta;
import mundo.Hotel;
import mundo.OperacionesCliente;
import mundo.OperacionesCuenta;
import mundo.OperacionesHabitacion;
import mundo.OperacionesProducto;
import mundo.OperacionesVenta;
import mundo.Producto;
import mundo.ProductoVendido;
import mundo.Venta;

@WebServlet("/ventas")
public class VentasServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Map<Integer, String> nombres = new HashMap<>();
        Map<Integer, Cuenta> cuentas = new HashMap<>();
        Map<Integer, String> habitaciones = new HashMap<>();
        Map<Integer, String> consumos = new HashMap<>();
        LinkedList<Cliente> clientes = OperacionesCliente.listar();
        for (Cliente c : clientes) {
            nombres.put(c.getId(), c.getNombre() + " " + c.getApellido());
            Cuenta cu = OperacionesCuenta.buscarAbiertaDeCliente(c.getId());
            if (cu != null) {
                cuentas.put(c.getId(), cu);
                habitaciones.put(c.getId(), OperacionesHabitacion.numero(cu.getIdHabitacion()));
                consumos.put(c.getId(), Consultas.lineasJson(Hotel.consumosDeCuenta(cu.getIdCuenta())));
            }
        }
        LinkedList<Producto> productos = new LinkedList<>();
        for (Producto p : OperacionesProducto.listar()) {
            if (!Hotel.esHabitacion(p)) {
                productos.add(p);
            }
        }
        req.setAttribute("listaClientes", clientes);
        req.setAttribute("nombresCliente", nombres);
        req.setAttribute("cuentaDe", cuentas);
        req.setAttribute("habitacionDe", habitaciones);
        req.setAttribute("consumosDe", consumos);
        req.setAttribute("productos", productos);
        req.setAttribute("ventas", OperacionesVenta.listar());
        req.setAttribute("ahora", Datos.fechaCampo(LocalDateTime.now()));
        Web.ver(req, resp, "ventas");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        if (Web.texto(req, "accion").equals("guardar")) {
            guardar(req);
        }
        resp.sendRedirect("ventas");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        int idCli = Web.entero(req, "cliente", -1);
        String pago = Web.texto(req, "pago");
        if (OperacionesCliente.buscar(idCli) == null) {
            Web.aviso(req, "Elige un cliente", "danger");
            return;
        }
        if (!pago.equals("Efectivo") && !pago.equals("Tarjeta") && !pago.equals("Transferencia")) {
            Web.aviso(req, "El tipo de pago no es válido", "danger");
            return;
        }
        LocalDateTime fecha;
        try {
            fecha = LocalDateTime.parse(Web.texto(req, "fecha"));
        } catch (DateTimeParseException e) {
            Web.aviso(req, "La fecha no es válida", "danger");
            return;
        }
        if (fecha.isAfter(LocalDateTime.now().plusMinutes(1))) {
            Web.aviso(req, "La fecha de la venta no puede ser futura", "danger");
            return;
        }

        // El precio sale de la base de datos, no del formulario
        LinkedList<ProductoVendido> carrito = new LinkedList<>();
        String[] enviados = req.getParameterValues("item");
        if (enviados != null) {
            for (String item : enviados) {
                String error = agregar(carrito, item);
                if (error != null) {
                    Web.aviso(req, error, "danger");
                    return;
                }
            }
        }

        Cuenta cu = OperacionesCuenta.buscarAbiertaDeCliente(idCli);
        if (cu != null) {
            // Lo que ya estaba cargado a la cuenta conserva su precio
            for (ProductoVendido cargado : Hotel.consumosDeCuenta(cu.getIdCuenta())) {
                for (ProductoVendido pv : carrito) {
                    if (pv.getIdProducto() == cargado.getIdProducto()) {
                        pv.setPrecioUnitario(cargado.getPrecioUnitario());
                    }
                }
            }
            Hotel.reemplazarConsumos(cu.getIdCuenta(), carrito);
            Web.aviso(req, "Se actualizó la cuenta " + cu.getIdCuenta() + ". Se cobra en el checkout", "success");
            return;
        }
        if (carrito.isEmpty()) {
            Web.aviso(req, "Agrega al menos un producto a la venta", "danger");
            return;
        }
        for (ProductoVendido pv : carrito) {
            Producto p = OperacionesProducto.buscar(pv.getIdProducto());
            if (p.getVencimiento().isBefore(LocalDate.now())) {
                Web.aviso(req, "El producto " + p.getDescripcion() + " está vencido, no se puede vender", "danger");
                return;
            }
        }
        String falta = Hotel.sinExistencia(carrito);
        if (falta != null) {
            Web.aviso(req, "No hay existencia suficiente de " + falta, "danger");
            return;
        }
        BigDecimal[] r = Hotel.totalesVenta(carrito);
        long id = OperacionesVenta.nuevoId();
        OperacionesVenta.Guardar(new Venta(id, fecha, r[0], r[1], r[2], r[3], pago, idCli));
        Hotel.guardarProductos(id, carrito);
        Hotel.generarFactura(id);
        Web.aviso(req, "Venta guardada y factura generada.", "success");
    }

    // item = "idProducto:cantidad". Las mismas reglas del formulario de escritorio (FormVenta).
    private String agregar(LinkedList<ProductoVendido> carrito, String item) throws Exception {
        String[] partes = item.split(":");
        if (partes.length != 2 || !Web.soloDigitos(partes[0]) || partes[0].length() > 9 || !Web.soloDigitos(partes[1])) {
            return "Un producto del resumen no es válido";
        }
        if (partes[1].length() > 4) {
            return "La cantidad puede tener máximo 4 dígitos";
        }
        long idProd = Long.parseLong(partes[0]);
        int cant = Integer.parseInt(partes[1]);
        if (cant <= 0) {
            return "La cantidad debe ser mayor a 0";
        }
        Producto p = OperacionesProducto.buscar(idProd);
        if (p == null) {
            return "Producto no encontrado";
        }
        if (Hotel.esHabitacion(p)) {
            return "La habitación se cobra sola en el checkout";
        }
        for (ProductoVendido pv : carrito) {
            if (pv.getIdProducto() == idProd) {
                pv.setCantidad(pv.getCantidad() + cant);
                return null;
            }
        }
        carrito.add(new ProductoVendido(0, idProd, 0, cant, p.getPrecioVenta()));
        return null;
    }
}
