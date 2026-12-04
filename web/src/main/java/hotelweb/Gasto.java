package hotelweb;

import java.math.BigDecimal;
import java.time.LocalDateTime;

// Una venta del cliente, con la factura tal como se emitio (null si esa venta no tiene factura)
public class Gasto {
    private final long idVenta;
    private final LocalDateTime fecha;
    private final String tipoPago;
    private final BigDecimal total;
    private final String factura;

    public Gasto(long idVenta, LocalDateTime fecha, String tipoPago, BigDecimal total, String factura) {
        this.idVenta = idVenta;
        this.fecha = fecha;
        this.tipoPago = tipoPago;
        this.total = total;
        this.factura = factura;
    }

    public long getIdVenta() {
        return idVenta;
    }

    public LocalDateTime getFecha() {
        return fecha;
    }

    public String getTipoPago() {
        return tipoPago;
    }

    public BigDecimal getTotal() {
        return total;
    }

    public String getFactura() {
        return factura;
    }
}
