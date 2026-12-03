package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mundo.OperacionesFactura;

@WebServlet("/facturas")
public class FacturasServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("facturas", OperacionesFactura.listar());
        Web.ver(req, resp, "facturas");
    }
}
