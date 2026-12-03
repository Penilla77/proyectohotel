package hotelweb;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// Base de las paginas: get() y post() pueden lanzar Exception como las clases Operaciones
public abstract class PaginaServlet extends HttpServlet {

    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }

    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            get(req, resp);
        } catch (Exception e) {
            log("Error en " + req.getRequestURI(), e);
            if (resp.isCommitted()) {
                return;
            }
            req.setAttribute("mensaje", Web.mensaje(e));
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            req.getRequestDispatcher("/WEB-INF/vistas/error.jsp").forward(req, resp);
        }
    }

    // Si algo falla al guardar, se avisa y se vuelve a la misma pagina
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            post(req, resp);
        } catch (Exception e) {
            log("Error en " + req.getRequestURI(), e);
            if (resp.isCommitted()) {
                return;
            }
            Web.aviso(req, Web.mensaje(e), "danger");
            resp.sendRedirect(req.getServletPath().substring(1));
        }
    }
}
