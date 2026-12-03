package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;
import mundo.Cliente;
import mundo.Habitacion;
import mundo.Hotel;
import mundo.OperacionesCliente;
import mundo.OperacionesHabitacion;

@WebServlet("/habitaciones")
public class HabitacionesServlet extends PaginaServlet {

    private static final String[] ESTADOS = {"Disponible", "Reservada", "Ocupada", "Mantenimiento"};
    private static final String[] TIPOS = {"Sencilla", "Doble", "Familiar", "Suite"};

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Map<Integer, String> clientes = new HashMap<>();
        LinkedList<Cliente> lista = OperacionesCliente.listar();
        for (Cliente c : lista) {
            clientes.put(c.getId(), c.getNombre() + " " + c.getApellido());
        }
        req.setAttribute("habitaciones", OperacionesHabitacion.listar());
        req.setAttribute("clientes", clientes);
        Web.ver(req, resp, "habitaciones");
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
        resp.sendRedirect("habitaciones");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        String num = Web.texto(req, "numero");
        String est = Web.texto(req, "estado");
        if (OperacionesHabitacion.buscarPorNumero(num) != null) {
            Web.aviso(req, "Ya existe una habitación con ese número", "danger");
            return;
        }
        if (est.equals("Reservada") || est.equals("Ocupada")) {
            Web.aviso(req, "Reservada y Ocupada se asignan solas desde Reservas y Check-in", "danger");
            return;
        }
        int id = OperacionesHabitacion.nuevoId();
        Habitacion h = new Habitacion(id, num, est, Web.texto(req, "tipo"), new BigDecimal(Web.texto(req, "precio")),
                Web.entero(req, "capacidad", 1), 0);
        OperacionesHabitacion.Guardar(h);
        Hotel.actualizarHabitacion(id);
        Web.aviso(req, "Datos guardados correctamente.", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige una habitación de la tabla", "danger");
            return;
        }
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        String num = Web.texto(req, "numero");
        String est = Web.texto(req, "estado");
        Habitacion otra = OperacionesHabitacion.buscarPorNumero(num);
        if (otra != null && otra.getId() != id) {
            Web.aviso(req, "Ya existe otra habitación con ese número", "danger");
            return;
        }
        Habitacion actual = OperacionesHabitacion.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Habitacion no encontrada", "danger");
            return;
        }
        if ((est.equals("Reservada") || est.equals("Ocupada")) && !est.equals(actual.getEstado())) {
            Web.aviso(req, "Reservada y Ocupada se asignan solas desde Reservas y Check-in", "danger");
            return;
        }
        if (OperacionesHabitacion.modificar(id, num, est, Web.texto(req, "tipo"), new BigDecimal(Web.texto(req, "precio")),
                Web.entero(req, "capacidad", 1))) {
            Hotel.actualizarHabitacion(id);
            Web.aviso(req, "Se ha modificado correctamente la habitacion", "success");
        } else {
            Web.aviso(req, "Habitacion no encontrada", "danger");
        }
    }

    private void eliminar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige una habitación de la tabla", "danger");
            return;
        }
        if (Hotel.habitacionTieneRegistros(id)) {
            Web.aviso(req, "No se puede eliminar: la habitación tiene reservas activas o check-in", "danger");
            return;
        }
        if (OperacionesHabitacion.eliminar(id)) {
            Web.aviso(req, "Habitacion eliminada correctamente", "success");
        } else {
            Web.aviso(req, "Habitacion no encontrada", "danger");
        }
    }

    // Las mismas reglas del formulario de escritorio (FormHabitacion)
    private String validar(HttpServletRequest req) {
        String num = Web.texto(req, "numero");
        String precio = Web.texto(req, "precio");
        if (num.isEmpty() || precio.isEmpty()) {
            return "Todos los campos son obligatorios";
        }
        if (num.length() > 6) {
            return "El número puede tener máximo 6 caracteres";
        }
        if (!Web.soloDigitos(precio) || precio.length() > 9) {
            return "El precio debe ser un número (máximo 9 dígitos)";
        }
        if (Integer.parseInt(precio) <= 0) {
            return "El precio debe ser mayor a 0";
        }
        if (!esUno(Web.texto(req, "estado"), ESTADOS) || !esUno(Web.texto(req, "tipo"), TIPOS)) {
            return "El estado o el tipo no son válidos";
        }
        int capacidad = Web.entero(req, "capacidad", 0);
        if (capacidad < 1 || capacidad > 6) {
            return "La capacidad debe estar entre 1 y 6";
        }
        return null;
    }

    private boolean esUno(String valor, String[] opciones) {
        for (String o : opciones) {
            if (o.equals(valor)) {
                return true;
            }
        }
        return false;
    }
}
