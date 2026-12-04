package hotelweb;

import java.math.BigDecimal;

// Una linea de la cuenta que ve el cliente (habitacion o consumo)
public class Linea {
    private final String descripcion;
    private final long cantidad;
    private final BigDecimal precio;

    public Linea(String descripcion, long cantidad, BigDecimal precio) {
        this.descripcion = descripcion;
        this.cantidad = cantidad;
        this.precio = precio;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public long getCantidad() {
        return cantidad;
    }

    public BigDecimal getPrecio() {
        return precio;
    }

    public BigDecimal getSubtotal() {
        return precio.multiply(BigDecimal.valueOf(cantidad));
    }
}
