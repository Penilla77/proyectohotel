package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/reportes")
public class ReportesServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("reportes", Consultas.reportes());
        req.setAttribute("repInicial", Web.entero(req, "rep", 0));
        Web.ver(req, resp, "reportes");
    }
}
