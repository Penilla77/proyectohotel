package hotelweb;

import java.time.LocalDateTime;

// Llegada (reserva vigente) o salida (check-in) que se muestra en el panel
public class Movimiento {
    private final LocalDateTime fecha;
    private final boolean llega;
    private final String cliente;
    private final String habitacion;

    public Movimiento(LocalDateTime fecha, boolean llega, String cliente, String habitacion) {
        this.fecha = fecha;
        this.llega = llega;
        this.cliente = cliente;
        this.habitacion = habitacion;
    }

    public LocalDateTime getFecha() {
        return fecha;
    }

    public boolean isLlega() {
        return llega;
    }

    public String getCliente() {
        return cliente;
    }

    public String getHabitacion() {
        return habitacion;
    }
}
