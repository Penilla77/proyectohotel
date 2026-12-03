package hotelweb;

import java.math.BigDecimal;
import java.time.LocalDateTime;

// Una cuenta abierta lista para mostrar: datos, lineas (habitacion + consumos) y totales
public class CuentaAbierta {
    private final int idCuenta;
    private final String cliente;
    private final String habitacion;
    private final LocalDateTime ingreso;
    private final LocalDateTime salida;
    private final int noches;
    private final BigDecimal consumos;
    private final String lineas;
    private final BigDecimal total;
    private final BigDecimal exento;
    private final BigDecimal iva5;
    private final BigDecimal iva19;

    public CuentaAbierta(int idCuenta, String cliente, String habitacion, LocalDateTime ingreso, LocalDateTime salida, int noches,
            BigDecimal consumos, String lineas, BigDecimal[] totales) {
        this.idCuenta = idCuenta;
        this.cliente = cliente;
        this.habitacion = habitacion;
        this.ingreso = ingreso;
        this.salida = salida;
        this.noches = noches;
        this.consumos = consumos;
        this.lineas = lineas;
        this.total = totales[0];
        this.iva5 = totales[1];
        this.iva19 = totales[2];
        this.exento = totales[3];
    }

    public int getIdCuenta() {
        return idCuenta;
    }

    public String getCliente() {
        return cliente;
    }

    public String getHabitacion() {
        return habitacion;
    }

    public LocalDateTime getIngreso() {
        return ingreso;
    }

    public LocalDateTime getSalida() {
        return salida;
    }

    public int getNoches() {
        return noches;
    }

    public BigDecimal getConsumos() {
        return consumos;
    }

    public String getLineas() {
        return lineas;
    }

    public BigDecimal getTotal() {
        return total;
    }

    public BigDecimal getExento() {
        return exento;
    }

    public BigDecimal getIva5() {
        return iva5;
    }

    public BigDecimal getIva19() {
        return iva19;
    }
}
