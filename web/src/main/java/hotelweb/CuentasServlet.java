package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mundo.Factura;
import mundo.Hotel;

@WebServlet("/cuentas")
public class CuentasServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("cuentas", Consultas.cuentasAbiertas());
        Web.ver(req, resp, "cuentas");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        if (Web.texto(req, "accion").equals("checkout")) {
            checkout(req);
        }
        resp.sendRedirect("cuentas");
    }

    private void checkout(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        String pago = Web.texto(req, "pago");
        if (id < 0) {
            Web.aviso(req, "Elige una cuenta de la tabla", "danger");
            return;
        }
        if (!pago.equals("Efectivo") && !pago.equals("Tarjeta") && !pago.equals("Transferencia")) {
            Web.aviso(req, "El tipo de pago no es válido", "danger");
            return;
        }
        Factura factura = Hotel.checkout(id, pago);
        req.getSession().setAttribute("facturaNueva", factura.getDetalle());
        Web.aviso(req, "Checkout hecho: la cuenta se cerró y la factura quedó en el historial.", "success");
    }
}
