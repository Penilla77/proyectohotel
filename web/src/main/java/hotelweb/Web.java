package hotelweb;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.security.SecureRandom;
import java.util.Base64;

public class Web {

    private static final SecureRandom AZAR = new SecureRandom();

    public static void ver(HttpServletRequest req, HttpServletResponse resp, String vista) throws Exception {
        req.getRequestDispatcher("/WEB-INF/vistas/" + vista + ".jsp").forward(req, resp);
    }

    // El aviso se muestra en la siguiente pagina que se abra (por eso se guarda en la sesion)
    public static void aviso(HttpServletRequest req, String texto, String tipo) {
        req.getSession().setAttribute("aviso", new Aviso(texto, tipo));
    }

    public static Usuario usuario(HttpServletRequest req) {
        if (req.getSession(false) == null) {
            return null;
        }
        return (Usuario) req.getSession(false).getAttribute("usuario");
    }

    // Pagina a la que va cada usuario al entrar
    public static String inicio(Usuario u) {
        return u.isCliente() ? "mi-cuenta" : "panel";
    }

    public static String texto(HttpServletRequest req, String nombre) {
        String valor = req.getParameter(nombre);
        return valor == null ? "" : valor.trim();
    }

    // Numero entero del formulario; devuelve el valor por defecto si no es un numero valido
    public static int entero(HttpServletRequest req, String nombre, int porDefecto) {
        String valor = texto(req, nombre);
        if (!soloDigitos(valor) || valor.length() > 9) {
            return porDefecto;
        }
        return Integer.parseInt(valor);
    }

    public static boolean soloDigitos(String valor) {
        if (valor.isEmpty()) {
            return false;
        }
        for (int i = 0; i < valor.length(); i++) {
            if (valor.charAt(i) < '0' || valor.charAt(i) > '9') {
                return false;
            }
        }
        return true;
    }

    // Mensaje que se le muestra a la persona. Los errores de las reglas del hotel (new Exception("...")) se muestran
    // tal cual; los de la base de datos o del servidor no, para no mostrar detalles internos.
    public static String mensaje(Exception e) {
        if (e.getClass() == Exception.class && e.getMessage() != null) {
            return e.getMessage();
        }
        return "No se pudo completar la operación.";
    }

    public static String nuevoToken() {
        byte[] bytes = new byte[32];
        AZAR.nextBytes(bytes);
        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }

    // Objeto JSON a partir de pares nombre, valor. Se usa en data-fill (la pagina lo escapa con c:out).
    public static String objeto(Object... pares) {
        StringBuilder sb = new StringBuilder("{");
        for (int i = 0; i < pares.length; i += 2) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(cadena(String.valueOf(pares[i]))).append(": ");
            sb.append(cadena(pares[i + 1] == null ? "" : String.valueOf(pares[i + 1])));
        }
        return sb.append("}").toString();
    }

    private static String cadena(String texto) {
        StringBuilder sb = new StringBuilder("\"");
        for (char c : texto.toCharArray()) {
            switch (c) {
                case '"' -> sb.append("\\\"");
                case '\\' -> sb.append("\\\\");
                case '\n' -> sb.append("\\n");
                case '\r' -> sb.append("\\r");
                case '\t' -> sb.append("\\t");
                default -> {
                    if (c < 0x20) {
                        sb.append(String.format("\\u%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
                }
            }
        }
        return sb.append('"').toString();
    }
}
