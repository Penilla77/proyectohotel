package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;
import mundo.Checkin;
import mundo.Cliente;
import mundo.Cuenta;
import mundo.Factura;
import mundo.Habitacion;
import mundo.Hotel;
import mundo.OperacionesCheckin;
import mundo.OperacionesCliente;
import mundo.OperacionesCuenta;
import mundo.OperacionesFactura;
import mundo.OperacionesHabitacion;
import mundo.OperacionesProducto;
import mundo.OperacionesReserva;
import mundo.OperacionesVenta;
import mundo.Producto;
import mundo.ProductoVendido;
import mundo.Reserva;
import mundo.Venta;

// Lo que ve un usuario CLIENTE: solo sus reservas, su cuenta abierta y lo que ha gastado. Solo lee, nunca modifica.
// El cliente sale siempre del usuario de la sesion, nunca de un parametro de la peticion.
@WebServlet("/mi-cuenta")
public class MiCuentaServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int idCliente = Web.usuario(req).getIdCliente();
        Cliente cliente = idCliente == 0 ? null : OperacionesCliente.buscar(idCliente);
        req.setAttribute("cliente", cliente);
        if (cliente != null) {
            Map<Integer, String> habitaciones = new HashMap<>();
            for (Habitacion h : OperacionesHabitacion.listar()) {
                habitaciones.put(h.getId(), h.getNumero());
            }
            LinkedList<Reserva> reservas = new LinkedList<>();
            for (Reserva r : OperacionesReserva.listar()) {
                if (r.getIdCliente() == idCliente) {
                    reservas.addFirst(r);
                }
            }
            req.setAttribute("reservas", reservas);
            req.setAttribute("numerosHabitacion", habitaciones);
            cuentaAbierta(req, idCliente, habitaciones);
            gastos(req, idCliente);
        }
        Web.ver(req, resp, "mi-cuenta");
    }

    private void cuentaAbierta(HttpServletRequest req, int idCliente, Map<Integer, String> habitaciones) throws Exception {
        Cuenta cu = OperacionesCuenta.buscarAbiertaDeCliente(idCliente);
        if (cu == null) {
            return;
        }
        LinkedList<ProductoVendido> items = Hotel.lineasCuenta(cu);
        LinkedList<Linea> lineas = new LinkedList<>();
        for (ProductoVendido pv : items) {
            Producto p = OperacionesProducto.buscar(pv.getIdProducto());
            lineas.add(new Linea(p == null ? "(producto eliminado)" : p.getDescripcion(), pv.getCantidad(), pv.getPrecioUnitario()));
        }
        Checkin k = cu.getIdCheckin() == 0 ? null : OperacionesCheckin.buscar(cu.getIdCheckin());
        req.setAttribute("cuenta", cu);
        req.setAttribute("cuentaHabitacion", habitaciones.get(cu.getIdHabitacion()));
        req.setAttribute("cuentaCheckin", k);
        req.setAttribute("cuentaLineas", lineas);
        req.setAttribute("cuentaTotal", Hotel.totalesVenta(items)[0]);
    }

    private void gastos(HttpServletRequest req, int idCliente) throws Exception {
        Map<Long, String> facturas = new HashMap<>();
        for (Factura f : OperacionesFactura.listar()) {
            facturas.put(f.getIdVenta(), f.getDetalle());
        }
        LinkedList<Gasto> gastos = new LinkedList<>();
        BigDecimal total = BigDecimal.ZERO;
        for (Venta v : OperacionesVenta.listar()) {
            if (v.getIdCliente() == idCliente) {
                gastos.addFirst(new Gasto(v.getIdVenta(), v.getFecha(), v.getTipoPago(), v.getTotal(), facturas.get(v.getIdVenta())));
                total = total.add(v.getTotal());
            }
        }
        req.setAttribute("gastos", gastos);
        req.setAttribute("totalGastado", total);
    }
}
