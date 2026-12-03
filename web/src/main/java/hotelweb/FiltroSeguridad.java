package hotelweb;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

// Cabeceras de seguridad y token CSRF: todo POST debe traer el campo oculto _csrf de la sesion
public class FiltroSeguridad implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        resp.setHeader("X-Frame-Options", "DENY");
        resp.setHeader("X-Content-Type-Options", "nosniff");
        resp.setHeader("Referrer-Policy", "same-origin");

        if (req.getServletPath().startsWith("/assets/")) {
            chain.doFilter(request, response);
            return;
        }

        resp.setHeader("Cache-Control", "no-store");
        HttpSession sesion = req.getSession(true);
        String token = (String) sesion.getAttribute("csrf");
        if (token == null) {
            token = Web.nuevoToken();
            sesion.setAttribute("csrf", token);
        }
        req.setAttribute("csrf", token);

        if (req.getMethod().equals("POST")) {
            String enviado = req.getParameter("_csrf");
            boolean valido = enviado != null
                    && MessageDigest.isEqual(token.getBytes(StandardCharsets.UTF_8), enviado.getBytes(StandardCharsets.UTF_8));
            if (!valido) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Formulario no válido. Vuelve a cargar la página.");
                return;
            }
        }
        chain.doFilter(request, response);
    }
}
