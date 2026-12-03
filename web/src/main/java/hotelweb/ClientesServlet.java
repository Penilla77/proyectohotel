package hotelweb;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mundo.Cliente;
import mundo.Hotel;
import mundo.OperacionesCliente;

@WebServlet("/clientes")
public class ClientesServlet extends PaginaServlet {

    @Override
    protected void get(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.setAttribute("clientes", OperacionesCliente.listar());
        Web.ver(req, resp, "clientes");
    }

    @Override
    protected void post(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String accion = Web.texto(req, "accion");
        if (accion.equals("guardar")) {
            guardar(req);
        } else if (accion.equals("modificar")) {
            modificar(req);
        } else if (accion.equals("eliminar")) {
            eliminar(req);
        }
        resp.sendRedirect("clientes");
    }

    private void guardar(HttpServletRequest req) throws Exception {
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        int doc = Integer.parseInt(Web.texto(req, "documento"));
        if (OperacionesCliente.buscarPorDocumento(doc) != null) {
            Web.aviso(req, "Ya existe un cliente con ese documento", "danger");
            return;
        }
        Cliente c = new Cliente(OperacionesCliente.nuevoId(), Web.texto(req, "nombre"), Web.texto(req, "apellido"), doc,
                Web.texto(req, "correo"), Web.texto(req, "telefono"), Web.texto(req, "direccion"), Web.texto(req, "sexo"));
        OperacionesCliente.Guardar(c);
        Web.aviso(req, "Datos guardados correctamente.", "success");
    }

    private void modificar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige un cliente de la tabla", "danger");
            return;
        }
        String error = validar(req);
        if (error != null) {
            Web.aviso(req, error, "danger");
            return;
        }
        int doc = Integer.parseInt(Web.texto(req, "documento"));
        Cliente otro = OperacionesCliente.buscarPorDocumento(doc);
        if (otro != null && otro.getId() != id) {
            Web.aviso(req, "Ya existe otro cliente con ese documento", "danger");
            return;
        }
        if (OperacionesCliente.modificar(id, Web.texto(req, "nombre"), Web.texto(req, "apellido"), doc, Web.texto(req, "correo"),
                Web.texto(req, "telefono"), Web.texto(req, "direccion"), Web.texto(req, "sexo"))) {
            Web.aviso(req, "Se ha modificado correctamente el cliente", "success");
        } else {
            Web.aviso(req, "Cliente no encontrado", "danger");
        }
    }

    private void eliminar(HttpServletRequest req) throws Exception {
        int id = Web.entero(req, "id", -1);
        if (id < 0) {
            Web.aviso(req, "Elige un cliente de la tabla", "danger");
            return;
        }
        if (Hotel.clienteTieneRegistros(id)) {
            Web.aviso(req, "No se puede eliminar: el cliente tiene reservas activas, check-in o ventas", "danger");
            return;
        }
        if (OperacionesCliente.eliminar(id)) {
            Web.aviso(req, "Cliente eliminado correctamente", "success");
        } else {
            Web.aviso(req, "Cliente no encontrado", "danger");
        }
    }

    // Las mismas reglas del formulario de escritorio (FormCliente)
    private String validar(HttpServletRequest req) {
        String nom = Web.texto(req, "nombre");
        String ape = Web.texto(req, "apellido");
        String doc = Web.texto(req, "documento");
        String cor = Web.texto(req, "correo");
        String tel = Web.texto(req, "telefono");
        String dir = Web.texto(req, "direccion");
        String sexo = Web.texto(req, "sexo");

        if (nom.isEmpty() || ape.isEmpty() || doc.isEmpty() || cor.isEmpty() || tel.isEmpty() || dir.isEmpty() || sexo.isEmpty()) {
            return "Todos los campos son obligatorios";
        }
        if (nom.length() > 60 || ape.length() > 60 || cor.length() > 100 || dir.length() > 150) {
            return "Alguno de los textos es demasiado largo";
        }
        if (doc.length() < 5 || doc.length() > 9) {
            return "El documento debe tener entre 5 y 9 números";
        }
        if (!Web.soloDigitos(doc)) {
            return "El documento solo puede tener números";
        }
        if (tel.length() < 7 || tel.length() > 10) {
            return "El teléfono debe tener entre 7 y 10 números";
        }
        if (!Web.soloDigitos(tel)) {
            return "El teléfono solo puede tener números";
        }
        if (!cor.contains("@") || !cor.contains(".")) {
            return "El correo no es válido";
        }
        if (!sexo.equals("Masculino") && !sexo.equals("Femenino") && !sexo.equals("Otro")) {
            return "El sexo no es válido";
        }
        return null;
    }
}
