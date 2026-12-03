package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.Map;
import mundo.Checkin;
import mundo.Cliente;
import mundo.Habitacion;
import mundo.Hotel;
import mundo.OperacionesCheckin;
import mundo.OperacionesCliente;
import mundo.OperacionesCuenta;
import mundo.OperacionesHabitacion;
import mundo.OperacionesReserva;
import mundo.Reserva;

@WebServlet("/checkin")
public class CheckinServlet extends PaginaServlet {

    private static final String[] TRANSPORTES = {"Bus", "Carro particular", "Avión", "Moto", "Otro"};
    private static final String[] MOTIVOS = {"Turismo", "Trabajo", "Salud", "Familiar", "Otro"};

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
        LinkedList<Reserva> vigentes = new LinkedList<>();
        for (Reserva r : OperacionesReserva.listar()) {
            if (Hotel.vigente(r.getEstado())) {
                vigentes.add(r);
            }
        }
        req.setAttribute("checkins", OperacionesCheckin.listar());
        req.setAttribute("reservasVigentes", vigentes);
        req.setAttribute("listaClientes", OperacionesCliente.listar());
        req.setAttribute("listaHabitaciones", OperacionesHabitacion.listar());
        req.setAttribute("nombresCliente", clientes);
        req.setAttribute("numerosHabitacion", habitaciones);
        Web.ver(req, resp, "checkin");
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
        resp.sendRedirect("checkin");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        int idCli = Web.entero(req, "cliente", -1);
        int idHab = Web.entero(req, "habitacion", -1);
        int acomp = Web.entero(req, "acompanantes", 0);
        LocalDateTime ing = LocalDateTime.parse(Web.texto(req, "ingreso"));
        LocalDateTime sal = LocalDateTime.parse(Web.texto(req, "salida"));

        int idRes = -1;
        if (!Web.texto(req, "reserva").isEmpty()) {
            idRes = Web.entero(req, "reserva", -1);
            Reserva r = OperacionesReserva.buscar(idRes);
            if (r == null || !Hotel.vigente(r.getEstado())) {
                Web.aviso(req, "La reserva elegida ya no está vigente", "danger");
                return;
            }
        }
        String ocupada = problemaDeHabitacion(idHab, acomp, ing, sal, idRes, 0);
        if (ocupada != null) {
            Web.aviso(req, ocupada, "danger");
            return;
        }
        if (OperacionesCuenta.tieneAbierta(idCli)) {
            Web.aviso(req, "El cliente ya tiene un check-in con cuenta abierta", "danger");
            return;
        }
        Checkin c = new Checkin(OperacionesCheckin.nuevoId(), ing, sal, Hotel.noches(ing, sal), idHab, idCli,
                Web.texto(req, "transporte"), Web.texto(req, "motivo"), Web.texto(req, "procedencia"), acomp);
        OperacionesCheckin.Guardar(c);
        Hotel.abrirCuenta(c);
        if (idRes != -1) {
            Reserva r = OperacionesReserva.buscar(idRes);
            OperacionesReserva.modificar(r.getIdReserva(), r.getIdCliente(), r.getIdHabitacion(), r.getFechaEntrada(),
                    r.getFechaSalida(), r.getCreatedAt(), r.getTipoReserva(), "FINALIZADA");
            Hotel.actualizarHabitacion(r.getIdHabitacion());
        }
        Hotel.actualizarHabitacion(idHab);
        Web.aviso(req, "Datos guardados correctamente.", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige un check-in de la tabla", "danger");
            return;
        }
        Checkin actual = OperacionesCheckin.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Checkin no encontrado", "danger");
            return;
        }
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        int idCli = Web.entero(req, "cliente", -1);
        int idHab = Web.entero(req, "habitacion", -1);
        int acomp = Web.entero(req, "acompanantes", 0);
        LocalDateTime ing = LocalDateTime.parse(Web.texto(req, "ingreso"));
        LocalDateTime sal = LocalDateTime.parse(Web.texto(req, "salida"));

        String ocupada = problemaDeHabitacion(idHab, acomp, ing, sal, 0, id);
        if (ocupada != null) {
            Web.aviso(req, ocupada, "danger");
            return;
        }
        if (idCli != actual.getIdCliente() && OperacionesCuenta.tieneAbierta(idCli)) {
            Web.aviso(req, "El cliente ya tiene un check-in con cuenta abierta", "danger");
            return;
        }
        int habAnterior = actual.getIdHabitacion();
        if (OperacionesCheckin.modificar(id, ing, sal, Hotel.noches(ing, sal), idHab, idCli, Web.texto(req, "transporte"),
                Web.texto(req, "motivo"), Web.texto(req, "procedencia"), acomp)) {
            OperacionesCuenta.actualizarDeCheckin(id, idCli, idHab);
            Hotel.actualizarHabitacion(habAnterior);
            Hotel.actualizarHabitacion(idHab);
            Web.aviso(req, "Se ha modificado correctamente el checkin", "success");
        } else {
            Web.aviso(req, "Checkin no encontrado", "danger");
        }
    }

    private void eliminar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige un check-in de la tabla", "danger");
            return;
        }
        Checkin actual = OperacionesCheckin.buscar(id);
        if (actual == null) {
            Web.aviso(req, "Checkin no encontrado", "danger");
            return;
        }
        if (Hotel.cuentaTieneConsumos(id)) {
            Web.aviso(req, "No se puede eliminar: la cuenta del check-in tiene consumos. Haz el checkout en Cuentas", "danger");
            return;
        }
        int idHab = actual.getIdHabitacion();
        OperacionesCuenta.eliminarDeCheckin(id);
        if (OperacionesCheckin.eliminar(id)) {
            Hotel.actualizarHabitacion(idHab);
            Web.aviso(req, "Checkin eliminado correctamente", "success");
        } else {
            Web.aviso(req, "Checkin no encontrado", "danger");
        }
    }

    // Mantenimiento, capacidad y cruces con otras reservas o check-in
    private String problemaDeHabitacion(int idHab, int acomp, LocalDateTime ing, LocalDateTime sal, int ignorarReserva, int ignorarCheckin) throws Exception {
        Habitacion h = OperacionesHabitacion.buscar(idHab);
        if (h.getEstado().equals("Mantenimiento")) {
            return "La habitación está en mantenimiento";
        }
        if (acomp + 1 > h.getCapacidad()) {
            return "La habitación solo tiene capacidad para " + h.getCapacidad() + " persona(s)";
        }
        if (!Hotel.habitacionLibre(idHab, ing, sal, ignorarReserva, ignorarCheckin)) {
            return "La habitación ya está reservada u ocupada en esas fechas";
        }
        return null;
    }

    // Las mismas reglas del formulario de escritorio (FormCheckin)
    private String validar(HttpServletRequest req) throws Exception {
        if (OperacionesCliente.buscar(Web.entero(req, "cliente", -1)) == null
                || OperacionesHabitacion.buscar(Web.entero(req, "habitacion", -1)) == null) {
            return "Elige un cliente y una habitación";
        }
        String proc = Web.texto(req, "procedencia");
        String acomp = Web.texto(req, "acompanantes");
        if (proc.isEmpty() || acomp.isEmpty()) {
            return "Todos los campos son obligatorios";
        }
        if (proc.length() > 80) {
            return "La procedencia puede tener máximo 80 caracteres";
        }
        if (acomp.length() > 2 || !Web.soloDigitos(acomp)) {
            return "Los acompañantes deben ser un número (máximo 2 dígitos)";
        }
        if (!esUno(Web.texto(req, "transporte"), TRANSPORTES) || !esUno(Web.texto(req, "motivo"), MOTIVOS)) {
            return "El transporte o el motivo no son válidos";
        }
        try {
            LocalDateTime ing = LocalDateTime.parse(Web.texto(req, "ingreso"));
            LocalDateTime sal = LocalDateTime.parse(Web.texto(req, "salida"));
            if (!sal.isAfter(ing)) {
                return "La salida debe ser después del ingreso";
            }
        } catch (DateTimeParseException e) {
            return "Las fechas no son válidas";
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
