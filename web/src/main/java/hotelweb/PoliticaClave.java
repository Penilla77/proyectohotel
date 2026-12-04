package hotelweb;

import java.util.Set;

// Reglas de las claves nuevas. Se aplican al crear un usuario o cambiarle la clave (el login no las revisa).
// Las mismas reglas se muestran en vivo en el formulario (assets/js/app.js, bloque "requisitos"), pero la que manda es esta.
public final class PoliticaClave {

    public static final int MINIMO = 10;
    public static final int MAXIMO = 128;

    // Claves tipicas que cumplirian la composicion pero que cualquiera prueba primero
    private static final Set<String> COMUNES = Set.of(
            "123456", "1234567", "12345678", "123456789", "1234567890", "password", "password1", "password123",
            "qwerty", "qwerty123", "qwertyuiop", "abc123", "admin", "admin123", "administrador", "contrasena",
            "contraseña", "hotel", "hotel123", "hotelcanaveral", "canaveral", "bienvenido", "iloveyou", "letmein",
            "welcome", "welcome1", "12341234", "11111111", "00000000", "asdfghjkl", "zxcvbnm");

    private PoliticaClave() {
    }

    // Devuelve el mensaje del primer requisito que no se cumple, o null si la clave sirve
    public static String error(String clave, String usuario) {
        if (clave.length() < MINIMO || clave.length() > MAXIMO) {
            return "La clave debe tener entre " + MINIMO + " y " + MAXIMO + " caracteres.";
        }
        if (!clave.equals(clave.trim())) {
            return "La clave no puede empezar ni terminar con espacios.";
        }
        if (!clave.matches(".*\\p{Lu}.*") || !clave.matches(".*\\p{Ll}.*") || !clave.matches(".*\\d.*")
                || !clave.matches(".*[^\\p{L}\\d].*")) {
            return "La clave necesita una mayúscula, una minúscula, un número y un símbolo.";
        }
        String minus = clave.toLowerCase();
        String u = usuario == null ? "" : usuario.toLowerCase();
        if (u.length() >= 3 && minus.contains(u)) {
            return "La clave no puede contener el nombre de usuario.";
        }
        if (COMUNES.contains(minus) || COMUNES.contains(minus.replaceAll("[^\\p{L}]+$", ""))) {
            return "Esa clave es de las más usadas. Elige otra.";
        }
        return null;
    }
}
