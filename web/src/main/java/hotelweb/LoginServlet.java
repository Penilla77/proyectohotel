package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@WebServlet("/login")
public class LoginServlet extends PaginaServlet {

    private static final int MAXIMO_FALLOS = 5;
    private static final long BLOQUEO_MS = 5 * 60 * 1000L;
    private static final int LARGO_MAXIMO_CLAVE = 128;

    // usuario + IP -> {fallos, hora del ultimo fallo}
    private static final Map<String, long[]> FALLOS = new ConcurrentHashMap<>();

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        if (Web.usuario(req) != null) {
            resp.sendRedirect(Web.inicio(Web.usuario(req)));
            return;
        }
        if (OperacionesUsuario.contar() == 0) {
            resp.sendRedirect("primer-usuario");
            return;
        }
        Web.ver(req, resp, "login");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String usuario = Web.texto(req, "usuario");
        String clave = req.getParameter("clave") == null ? "" : req.getParameter("clave");
        String llave = usuario.toLowerCase() + "|" + req.getRemoteAddr();

        if (bloqueado(llave)) {
            Web.aviso(req, "Demasiados intentos. Espera unos minutos e inténtalo de nuevo.", "danger");
            resp.sendRedirect("login");
            return;
        }

        boolean entra = false;
        Usuario u = null;
        if (!usuario.isEmpty() && !clave.isEmpty() && clave.length() <= LARGO_MAXIMO_CLAVE) {
            u = OperacionesUsuario.buscar(usuario);
            if (u == null) {
                Clave.gastarTiempo(clave);
            } else {
                entra = Clave.coincide(clave, u.getClaveHash());
            }
        }

        if (!entra) {
            anotarFallo(llave);
            Web.aviso(req, "Usuario o clave incorrectos.", "danger");
            resp.sendRedirect("login");
            return;
        }

        FALLOS.remove(llave);
        req.changeSessionId();
        HttpSession sesion = req.getSession();
        sesion.setAttribute("usuario", u.sinClave());
        sesion.setAttribute("csrf", Web.nuevoToken());
        resp.sendRedirect(Web.inicio(u));
    }

    private static boolean bloqueado(String llave) {
        long[] f = FALLOS.get(llave);
        if (f == null) {
            return false;
        }
        if (System.currentTimeMillis() - f[1] > BLOQUEO_MS) {
            FALLOS.remove(llave);
            return false;
        }
        return f[0] >= MAXIMO_FALLOS;
    }

    private static void anotarFallo(String llave) {
        FALLOS.merge(llave, new long[]{1, System.currentTimeMillis()},
                (viejo, nuevo) -> new long[]{viejo[0] + 1, nuevo[1]});
    }
}
