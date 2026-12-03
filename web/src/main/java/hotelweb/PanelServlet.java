package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;
import mundo.Cliente;
import mundo.Hotel;
import mundo.OperacionesCliente;
import mundo.OperacionesHabitacion;
import mundo.OperacionesReserva;
import mundo.OperacionesVenta;
import mundo.Reserva;
import mundo.Venta;

@WebServlet(urlPatterns = {"", "/panel"})
public class PanelServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Map<Integer, String> clientes = new HashMap<>();
        for (Cliente c : OperacionesCliente.listar()) {
            clientes.put(c.getId(), c.getNombre() + " " + c.getApellido());
        }
        int vigentes = 0;
        for (Reserva r : OperacionesReserva.listar()) {
            if (Hotel.vigente(r.getEstado())) {
                vigentes++;
            }
        }
        BigDecimal ventasHoy = BigDecimal.ZERO;
        for (Venta v : OperacionesVenta.listar()) {
            if (v.getFecha().toLocalDate().equals(LocalDate.now())) {
                ventasHoy = ventasHoy.add(v.getTotal());
            }
        }
        req.setAttribute("libres", Consultas.contarHabitaciones("Disponible"));
        req.setAttribute("ocupadas", Consultas.contarHabitaciones("Ocupada"));
        req.setAttribute("reservasVigentes", vigentes);
        req.setAttribute("ventasHoy", ventasHoy);
        req.setAttribute("habitaciones", OperacionesHabitacion.listar());
        req.setAttribute("clientes", clientes);
        req.setAttribute("movimientos", Consultas.movimientos(8));
        req.setAttribute("cuentas", Consultas.cuentasAbiertas());
        Web.ver(req, resp, "index");
    }
}
