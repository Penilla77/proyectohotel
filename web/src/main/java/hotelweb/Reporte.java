package hotelweb;

import java.util.List;

// Un reporte listo para dibujar como tabla
public class Reporte {
    private final int numero;
    private final String nombre;
    private final List<String> columnas;
    private final List<Boolean> numericas;
    private final List<List<String>> filas;
    private final String resumen;

    public Reporte(int numero, String nombre, List<String> columnas, List<Boolean> numericas, List<List<String>> filas, String resumen) {
        this.numero = numero;
        this.nombre = nombre;
        this.columnas = columnas;
        this.numericas = numericas;
        this.filas = filas;
        this.resumen = resumen;
    }

    public int getNumero() {
        return numero;
    }

    public String getNombre() {
        return nombre;
    }

    public List<String> getColumnas() {
        return columnas;
    }

    public List<Boolean> getNumericas() {
        return numericas;
    }

    public List<List<String>> getFilas() {
        return filas;
    }

    public String getResumen() {
        return resumen;
    }
}
