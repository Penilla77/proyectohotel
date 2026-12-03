package hotelweb;

public class Aviso {
    private final String texto;
    private final String tipo;

    public Aviso(String texto, String tipo) {
        this.texto = texto;
        this.tipo = tipo;
    }

    public String getTexto() {
        return texto;
    }

    public String getTipo() {
        return tipo;
    }
}
