package hotelweb;

// Los tres tipos de usuario del sistema web
public class Rol {

    public static final String ADMIN = "ADMIN";
    public static final String EMPLEADO = "EMPLEADO";
    public static final String CLIENTE = "CLIENTE";

    public static boolean valido(String rol) {
        return ADMIN.equals(rol) || EMPLEADO.equals(rol) || CLIENTE.equals(rol);
    }

    public static String nombre(String rol) {
        switch (rol) {
            case ADMIN:
                return "Administrador";
            case EMPLEADO:
                return "Empleado";
            default:
                return "Cliente";
        }
    }
}
