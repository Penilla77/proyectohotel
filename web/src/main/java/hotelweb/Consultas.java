package hotelweb;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedList;
import java.util.List;
import javax.swing.table.TableModel;
import mundo.Checkin;
import mundo.ConexionBD;
import mundo.Cuenta;
import mundo.Habitacion;
import mundo.Hotel;
import mundo.OperacionesCheckin;
import mundo.OperacionesCliente;
import mundo.OperacionesCuenta;
import mundo.OperacionesHabitacion;
import mundo.OperacionesProducto;
import mundo.OperacionesReserva;
import mundo.ProductoVendido;
import mundo.Producto;
import mundo.Reportes;
import mundo.Reserva;

// Consultas que arman datos para varias paginas
public class Consultas {

    public static LinkedList<CuentaAbierta> cuentasAbiertas() throws Exception {
        LinkedList<Object[]> filas = ConexionBD.filas("SELECT cu.idCuenta, COALESCE(CONCAT(c.nombre, ' ', c.apellido), '(eliminado)'), "
                + "COALESCE(h.numero, '(eliminada)'), cu.fechaApertura, k.fechaSalida, k.noches, "
                + "(SELECT COALESCE(SUM(cp.cantidad * cp.precioUnitario), 0) FROM cuentaproducto cp WHERE cp.idCuenta = cu.idCuenta) "
                + "FROM cuenta cu LEFT JOIN cliente c ON c.id = cu.idCliente LEFT JOIN habitacion h ON h.id = cu.idHabitacion "
                + "LEFT JOIN checkin k ON k.idCheckin = cu.idCheckin WHERE cu.estado = 'Abierta' ORDER BY cu.idCuenta");
        LinkedList<CuentaAbierta> lista = new LinkedList<>();
        for (Object[] f : filas) {
            int id = ((Number) f[0]).intValue();
            Cuenta cu = OperacionesCuenta.buscar(id);
            LinkedList<ProductoVendido> items = Hotel.lineasCuenta(cu);
            int noches = f[5] == null ? 0 : ((Number) f[5]).intValue();
            lista.add(new CuentaAbierta(id, (String) f[1], (String) f[2], (LocalDateTime) f[3], (LocalDateTime) f[4], noches,
                    (BigDecimal) f[6], lineasJson(items), Hotel.totalesVenta(items)));
        }
        return lista;
    }

    // [{"nombre": ..., "cant": ..., "precio": ..., "iva": ...}, ...] para el detalle de una cuenta
    public static String lineasJson(LinkedList<ProductoVendido> items) throws Exception {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < items.size(); i++) {
            ProductoVendido pv = items.get(i);
            Producto p = OperacionesProducto.buscar(pv.getIdProducto());
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(Web.objeto("id", pv.getIdProducto(), "nombre", p == null ? "(producto eliminado)" : p.getDescripcion(),
                    "cant", pv.getCantidad(), "precio", pv.getPrecioUnitario().toBigInteger(), "iva", p == null ? 0 : p.getIva()));
        }
        return sb.append("]").toString();
    }

    // Salidas de los check-in y llegadas de las reservas vigentes, de la mas cercana a la mas lejana
    public static List<Movimiento> movimientos(int maximo) throws Exception {
        List<Movimiento> lista = new ArrayList<>();
        for (Checkin c : OperacionesCheckin.listar()) {
            lista.add(new Movimiento(c.getFechaSalida(), false, OperacionesCliente.nombreCompleto(c.getIdCliente()),
                    OperacionesHabitacion.numero(c.getIdHabitacion())));
        }
        for (Reserva r : OperacionesReserva.listar()) {
            if (Hotel.vigente(r.getEstado())) {
                lista.add(new Movimiento(r.getFechaEntrada(), true, OperacionesCliente.nombreCompleto(r.getIdCliente()),
                        OperacionesHabitacion.numero(r.getIdHabitacion())));
            }
        }
        lista.sort(Comparator.comparing(Movimiento::getFecha));
        return lista.size() > maximo ? lista.subList(0, maximo) : lista;
    }

    public static List<Reporte> reportes() throws Exception {
        List<Reporte> lista = new ArrayList<>();
        for (int i = 0; i < Reportes.NOMBRES.length; i++) {
            TableModel m = Reportes.tabla(i).getModel();
            List<String> columnas = new ArrayList<>();
            List<Boolean> numericas = new ArrayList<>();
            List<List<String>> filas = new ArrayList<>();
            for (int c = 0; c < m.getColumnCount(); c++) {
                columnas.add(m.getColumnName(c));
                numericas.add(m.getRowCount() > 0);
            }
            for (int f = 0; f < m.getRowCount(); f++) {
                List<String> fila = new ArrayList<>();
                for (int c = 0; c < m.getColumnCount(); c++) {
                    Object v = m.getValueAt(f, c);
                    String texto = v == null ? "" : conPuntos(v.toString());
                    fila.add(texto);
                    if (!texto.matches("\\$ [\\d.]+")) {
                        numericas.set(c, false);
                    }
                }
                filas.add(fila);
            }
            for (int c = 0; c < columnas.size(); c++) {
                if (columnas.get(c).equals("Noches")) {
                    numericas.set(c, true);
                }
            }
            lista.add(new Reporte(i, Reportes.NOMBRES[i], columnas, numericas, filas, conPuntos(Reportes.resumen(i))));
        }
        return lista;
    }

    // "$ 80000" -> "$ 80.000" (igual que en el resto de las paginas)
    private static String conPuntos(String texto) {
        StringBuilder sb = new StringBuilder();
        int inicio = 0;
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("\\$ (\\d+)").matcher(texto);
        while (m.find()) {
            sb.append(texto, inicio, m.start());
            sb.append(Datos.dinero(new BigDecimal(m.group(1))));
            inicio = m.end();
        }
        return sb.append(texto.substring(inicio)).toString();
    }

    public static int contarHabitaciones(String estado) throws Exception {
        int n = 0;
        for (Habitacion h : OperacionesHabitacion.listar()) {
            if (h.getEstado().equals(estado)) {
                n++;
            }
        }
        return n;
    }
}
