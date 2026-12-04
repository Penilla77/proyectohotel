package hotelweb;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// Todo lo que no sea login, primer usuario o assets pide haber iniciado sesion, y cada rol solo entra a lo suyo:
// ADMIN a todo, EMPLEADO a todo menos /usuarios, CLIENTE solo a /mi-cuenta
public class FiltroSesion implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String ruta = req.getServletPath();
        boolean publica = ruta.equals("/login") || ruta.equals("/primer-usuario") || ruta.startsWith("/assets/");
        if (publica) {
            chain.doFilter(request, response);
            return;
        }

        Usuario enSesion = Web.usuario(req);
        if (enSesion == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Se vuelve a leer de la base: si lo desactivaron o le cambiaron el rol, se nota en la siguiente pagina
        Usuario u;
        try {
            u = OperacionesUsuario.buscarActivo(enSesion.getIdUsuario());
        } catch (Exception e) {
            throw new ServletException(e);
        }
        if (u == null) {
            req.getSession().invalidate();
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getSession().setAttribute("usuario", u.sinClave());

        if (u.isCliente()) {
            if (!ruta.equals("/mi-cuenta") && !ruta.equals("/salir")) {
                resp.sendRedirect(req.getContextPath() + "/mi-cuenta");
                return;
            }
        } else if (ruta.equals("/mi-cuenta")) {
            resp.sendRedirect(req.getContextPath() + "/panel");
            return;
        } else if (ruta.equals("/usuarios") && !u.isAdmin()) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        chain.doFilter(request, response);
    }
}
