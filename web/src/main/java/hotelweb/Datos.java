package hotelweb;

import java.math.BigDecimal;
import java.text.NumberFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import mundo.Categoria;
import mundo.Checkin;
import mundo.Cliente;
import mundo.Habitacion;
import mundo.Producto;
import mundo.Reserva;
import mundo.Tablas;

// Datos para mostrar en las paginas. Los metodos terminados en "Json" arman el data-fill de cada fila:
// el panel lateral se llena con ese JSON al elegirla.
public class Datos {

    public static String dinero(BigDecimal valor) {
        return "$ " + NumberFormat.getIntegerInstance(Locale.of("es", "CO")).format(valor);
    }

    public static String fecha(LocalDateTime fecha) {
        return Tablas.fecha(fecha);
    }

    // Formato de los campos datetime-local
    public static String fechaCampo(LocalDateTime fecha) {
        return fecha.format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
    }

    public static String colorReserva(String estado) {
        switch (estado) {
            case "CONFIRMADA":
                return "success";
            case "PENDIENTE":
                return "warning";
            case "CANCELADA":
                return "danger";
            default:
                return "info";
        }
    }

    public static String iva(int iva) {
        return iva == 0 ? "Exento" : iva + "%";
    }

    public static String iconoEstadoHabitacion(String estado) {
        switch (estado) {
            case "Disponible":
                return "bi-check-circle";
            case "Ocupada":
                return "bi-person-fill";
            case "Reservada":
                return "bi-bookmark-star";
            default:
                return "bi-tools";
        }
    }

    public static String colorEstadoHabitacion(String estado) {
        switch (estado) {
            case "Disponible":
                return "success";
            case "Ocupada":
                return "danger";
            case "Reservada":
                return "warning";
            default:
                return "secondary";
        }
    }

    public static String usuarioJson(Usuario u) {
        return Web.objeto("id", u.getIdUsuario(), "nombre", u.getNombre(), "usuario", u.getUsuario(), "rol", u.getRol(),
                "cliente", u.getIdCliente() == 0 ? "" : u.getIdCliente(), "activo", u.isActivo() ? "1" : "0");
    }

    public static String clienteJson(Cliente c) {
        return Web.objeto("id", c.getId(), "nombre", c.getNombre(), "apellido", c.getApellido(),
                "documento", c.getDocumento(), "correo", c.getCorreo(), "telefono", c.getTelefono(),
                "direccion", c.getDireccion(), "sexo", c.getSexo());
    }

    public static String habitacionJson(Habitacion h) {
        return Web.objeto("id", h.getId(), "numero", h.getNumero(), "estado", h.getEstado(), "tipo", h.getTipoHabitacion(),
                "precio", h.getPrecioNoche().toBigInteger(), "capacidad", h.getCapacidad());
    }

    public static String categoriaJson(Categoria c) {
        return Web.objeto("id", c.getCodCategoria(), "detalle", c.getDetalle());
    }

    public static String productoJson(Producto p) {
        return Web.objeto("id", p.getIdProducto(), "codigo", p.getCodigo(), "descripcion", p.getDescripcion(),
                "categoria", p.getCodcategoria(), "compra", p.getPrecioCompra().toBigInteger(), "venta", p.getPrecioVenta().toBigInteger(),
                "iva", p.getIva(), "existencia", p.getExistencia(), "vencimiento", p.getVencimiento());
    }

    public static String reservaJson(Reserva r) {
        return Web.objeto("id", r.getIdReserva(), "cliente", r.getIdCliente(), "habitacion", r.getIdHabitacion(),
                "entrada", fechaCampo(r.getFechaEntrada()), "salida", fechaCampo(r.getFechaSalida()),
                "tipo", r.getTipoReserva(), "estado", r.getEstado());
    }

    public static String checkinJson(Checkin c) {
        return Web.objeto("id", c.getIdCheckin(), "cliente", c.getIdCliente(), "habitacion", c.getIdHabitacion(),
                "ingreso", fechaCampo(c.getFechaIngreso()), "salida", fechaCampo(c.getFechaSalida()),
                "transporte", c.getTransporte(), "motivo", c.getMotivoViaje(), "procedencia", c.getProcedencia(),
                "acompanantes", c.getAcompañantes());
    }
}
