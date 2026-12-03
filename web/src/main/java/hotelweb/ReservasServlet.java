package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.Map;
import mundo.Cliente;
import mundo.Habitacion;
import mundo.Hotel;
import mundo.OperacionesCliente;
import mundo.OperacionesHabitacion;
import mundo.OperacionesReserva;
import mundo.Reserva;

@WebServlet("/reservas")
public class ReservasServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Map<Integer, String> clientes = new HashMap<>();
        for (Cliente c : OperacionesCliente.listar()) {
            clientes.put(c.getId(), c.getNombre() + " " + c.getApellido());
        }
        Map<Integer, String> habitaciones = new HashMap<>();
        for (Habitacion h : OperacionesHabitacion.listar()) {
            habitaciones.put(h.getId(), h.getNumero());
        }
        req.setAttribute("reservas", OperacionesReserva.listar());
        req.setAttribute("listaClientes", OperacionesCliente.listar());
        req.setAttribute("listaHabitaciones", OperacionesHabitacion.listar());
        req.setAttribute("nombresCliente", clientes);
        req.setAttribute("numerosHabitacion", habitaciones);
        Web.ver(req, resp, "reservas");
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
        resp.sendRedirect("reservas");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        int idCli = Web.entero(req, "cliente", -1);
        int idHab = Web.entero(req, "habitacion", -1);
        LocalDateTime ent = LocalDateTime.parse(Web.texto(req, "entrada"));
        LocalDateTime sal = LocalDateTime.parse(Web.texto(req, "salida"));
        String estado = Web.texto(req, "estado");
        if (ent.toLocalDate().isBefore(LocalDate.now())) {
            Web.aviso(req, "La entrada no puede ser anterior a hoy", "danger");
            return;
        }
        if (Hotel.vigente(estado) && !Hotel.habitacionLibre(idHab, ent, sal, 0, 0)) {
            Web.aviso(req, "La habitación ya está reservada u ocupada en esas fechas", "danger");
            return;
        }
        Reserva r = new Reserva(OperacionesReserva.nuevoId(), idCli, idHab, ent, sal, LocalDateTime.now(), Web.texto(req, "tipo"), estado);
        OperacionesReserva.Guardar(r);
        Hotel.actualizarHabitacion(idHab);
        Web.aviso(req, "Datos guardados correctamente.", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige una reserva de la tabla", "danger");
            return;
        }
        Reserva actual = OperacionesReserva.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Reserva no encontrada", "danger");
            return;
        }
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        int idCli = Web.entero(req, "cliente", -1);
        int idHab = Web.entero(req, "habitacion", -1);
        LocalDateTime ent = LocalDateTime.parse(Web.texto(req, "entrada"));
        LocalDateTime sal = LocalDateTime.parse(Web.texto(req, "salida"));
        String estado = Web.texto(req, "estado");
        if (Hotel.vigente(estado) && !Hotel.habitacionLibre(idHab, ent, sal, id, 0)) {
            Web.aviso(req, "La habitación ya está reservada u ocupada en esas fechas", "danger");
            return;
        }
        int habAnterior = actual.getIdHabitacion();
        if (OperacionesReserva.modificar(id, idCli, idHab, ent, sal, actual.getCreatedAt(), Web.texto(req, "tipo"), estado)) {
            Hotel.actualizarHabitacion(habAnterior);
            Hotel.actualizarHabitacion(idHab);
            Web.aviso(req, "Se ha modificado correctamente la reserva", "success");
        } else {
            Web.aviso(req, "Reserva no encontrada", "danger");
        }
    }

    private void eliminar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige una reserva de la tabla", "danger");
            return;
        }
        Reserva actual = OperacionesReserva.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Reserva no encontrada", "danger");
            return;
        }
        int idHab = actual.getIdHabitacion();
        if (OperacionesReserva.eliminar(id)) {
            Hotel.actualizarHabitacion(idHab);
            Web.aviso(req, "Reserva eliminada correctamente", "success");
        } else {
            Web.aviso(req, "Reserva no encontrada", "danger");
        }
    }

    // Las mismas reglas del formulario de escritorio (FormReserva)
    private String validar(HttpServletRequest req) throws Exception {
        int idCli = Web.entero(req, "cliente", -1);
        int idHab = Web.entero(req, "habitacion", -1);
        String tipo = Web.texto(req, "tipo");
        String estado = Web.texto(req, "estado");
        if (OperacionesCliente.buscar(idCli) == null || OperacionesHabitacion.buscar(idHab) == null) {
            return "Elige un cliente y una habitación";
        }
        if (!tipo.equals("AIRBNB") && !tipo.equals("OTRO")) {
            return "El tipo de reserva no es válido";
        }
        if (!estado.equals("PENDIENTE") && !estado.equals("CONFIRMADA") && !estado.equals("CANCELADA") && !estado.equals("FINALIZADA")) {
            return "El estado no es válido";
        }
        LocalDateTime ent;
        LocalDateTime sal;
        try {
            ent = LocalDateTime.parse(Web.texto(req, "entrada"));
            sal = LocalDateTime.parse(Web.texto(req, "salida"));
        } catch (DateTimeParseException e) {
            return "Las fechas no son válidas";
        }
        if (!sal.isAfter(ent)) {
            return "La salida debe ser después de la entrada";
        }
        if (OperacionesHabitacion.buscar(idHab).getEstado().equals("Mantenimiento")) {
            return "La habitación está en mantenimiento";
        }
        return null;
    }
}
