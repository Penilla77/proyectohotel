<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Historial de facturas" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="facturas" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Ventas</div>
            <h1 class="h2 mb-0">Historial de facturas</h1>
            <p class="fg-2 mb-0">Consulta cualquier factura generada, en cualquier momento</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Facturas emitidas</h2>
              <div class="fg-2 small">Cada factura se guarda tal como se emitió: no cambia aunque después cambien los precios o se borre la venta.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tablaFacturas" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table table-hover table-seleccionable align-middle text-nowrap " id="tablaFacturas">
              <thead>
                <tr><th scope="col">Factura</th><th scope="col">Fecha</th><th scope="col">Cliente</th><th scope="col">Venta</th><th scope="col" class="num">Total</th></tr>
              </thead>
              <tbody>
                <tr data-detalle="FACTURA No. 2
Fecha:   12/11/2026 11:00
Cliente: Laura Martínez
Pago:    Transferencia

Detalle                   Cant.       Precio       Subtotal
Cerveza nacional              6      $ 5.000       $ 30.000
Chocolatina                   2      $ 2.200        $ 4.400

Exento                                                  $ 0
IVA 5%                                              $ 1.500
IVA 19%                                               $ 836
TOTAL                                              $ 36.736
" tabindex="0"><td>2</td><td>12/11/2026 11:00</td><td>Laura Martínez</td><td>3</td><td class="num">$ 36.736</td></tr>
                <tr data-detalle="FACTURA No. 1
Fecha:   12/11/2026 09:00
Cliente: Laura Martínez
Pago:    Efectivo

Detalle                   Cant.       Precio       Subtotal
Agua 600 ml                   2      $ 2.500        $ 5.000
Gaseosa 400 ml                1      $ 3.500        $ 3.500

Exento                                              $ 5.000
IVA 5%                                                  $ 0
IVA 19%                                               $ 665
TOTAL                                               $ 9.165
" tabindex="0"><td>1</td><td>12/11/2026 09:00</td><td>Laura Martínez</td><td>1</td><td class="num">$ 9.165</td></tr>
              </tbody>
            </table>
          </div>
        </div>
        <div class="card mb-4">
          <div class="card-header">
            <h2 class="h5 mb-0">Factura seleccionada</h2>
          </div>
          <div class="card-body">
            <pre class="factura" id="detalleFactura">Elige una factura de la lista para verla aquí.</pre>
          </div>
        </div>
      </main>
    </div>
  </div>

  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
