<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Ventas" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="ventas" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Ventas</div>
            <h1 class="h2 mb-0" id="tituloVentas">Ventas</h1>
            <p class="fg-2 mb-0">Venta de productos. Si el cliente tiene cuenta abierta, se carga y se edita aquí.</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"></div>
        </div>
        <div class="card mb-4">
          <div class="card-header">
            <h2 class="h5 mb-0">Datos de la venta</h2>
          </div>
          <div class="card-body">
            <form class="grid gap-4" id="formVenta" method="post" action="ventas" data-bs-validate novalidate>
              <input type="hidden" name="_csrf" value="${csrf}">
              <input type="hidden" name="accion" value="guardar">
              <div class="alert theme-success g-col-12" id="bannerCuenta" role="status" hidden>
                <p class="mb-0"><i class="bi bi-journal-text me-2" aria-hidden="true"></i><strong id="textoCuenta"></strong> Los productos se cargan a la cuenta y se cobran en el checkout.</p>
              </div>
              <div class="form-field g-col-12 sm:g-col-6">
                <label class="form-label" for="cliente">Cliente *</label>
                <select class="form-control" id="cliente" name="cliente" required>
                  <option value="">Elige un cliente…</option>
                  <c:forEach var="c" items="${listaClientes}">
                    <option value="${c.id}"<c:if test="${not empty cuentaDe[c.id]}"> data-cuenta="${cuentaDe[c.id].idCuenta}" data-habitacion="<c:out value='${habitacionDe[c.id]}'/>" data-consumos="<c:out value='${consumosDe[c.id]}'/>"</c:if>>${c.id} - <c:out value="${c.nombre} ${c.apellido}"/></option>
                  </c:forEach>
                </select>
                <div class="invalid-feedback">Elige un cliente.</div>
              </div>
              <div class="form-field g-col-12 sm:g-col-3">
                <label class="form-label" for="pago">Tipo de pago</label>
                <select class="form-control" id="pago" name="pago">
                  <option>Efectivo</option>
                  <option>Tarjeta</option>
                  <option>Transferencia</option>
                </select>
              </div>
              <div class="form-field g-col-12 sm:g-col-3">
                <label class="form-label" for="fecha">Fecha *</label>
                <input class="form-control" type="datetime-local" id="fecha" name="fecha" value="${ahora}" required>
                <div class="invalid-feedback">La fecha no puede ser futura.</div>
              </div>
              <div class="form-field g-col-12 sm:g-col-6">
                <label class="form-label" for="producto">Producto</label>
                <select class="form-control" id="producto" name="producto">
                  <option value="">Elige un producto…</option>
                  <c:forEach var="p" items="${productos}">
                    <option value="${p.idProducto}" data-nombre="<c:out value='${p.descripcion}'/>" data-precio="${p.precioVenta.toBigInteger()}" data-iva="${p.iva}" data-existencia="${p.existencia}">${p.idProducto} - <c:out value="${p.descripcion}"/> - ${Datos.dinero(p.precioVenta)}</option>
                  </c:forEach>
                </select>
              </div>
              <div class="form-field g-col-6 sm:g-col-3">
                <label class="form-label" for="cantidad">Cantidad</label>
                <input class="form-control" type="number" id="cantidad" min="1" max="9999" step="1" inputmode="numeric">
                <div class="invalid-feedback">Escribe una cantidad mayor a 0.</div>
              </div>
              <div class="g-col-6 sm:g-col-3 d-flex align-items-end"><button type="button" class="btn-outline theme-secondary w-100" id="btnAgregar"><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Agregar</button></div>
              <div class="g-col-12 table-responsive">
                <table class="table align-middle" id="carrito">
                  <caption class="visually-hidden">Resumen de la venta</caption>
                  <thead>
                    <tr><th scope="col">Producto</th><th scope="col" class="num">Cantidad</th><th scope="col" class="num">Precio</th><th scope="col">IVA</th><th scope="col" class="num">Subtotal</th><th scope="col"><span class="visually-hidden">Quitar</span></th></tr>
                  </thead>
                  <tbody></tbody>
                </table>
                <p class="text-center fg-2 py-3 mb-0" id="vacioResumen">Aún no hay productos en el resumen.</p>
              </div>
              <div class="g-col-6 sm:g-col-3">
                <div class="fg-2 small text-uppercase">Exento</div>
                <div class="h4 mb-0" id="tExento">$ 0</div>
              </div>
              <div class="g-col-6 sm:g-col-3">
                <div class="fg-2 small text-uppercase">IVA 5%</div>
                <div class="h4 mb-0" id="tIva5">$ 0</div>
              </div>
              <div class="g-col-6 sm:g-col-3">
                <div class="fg-2 small text-uppercase">IVA 19%</div>
                <div class="h4 mb-0" id="tIva19">$ 0</div>
              </div>
              <div class="g-col-6 sm:g-col-3">
                <div class="fg-2 small text-uppercase">Total</div>
                <div class="h3 mb-0" id="tTotal">$ 0</div>
              </div>
              <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-end"><button type="reset" class="btn-outline theme-secondary">Limpiar</button> <button type="submit" class="btn-solid theme-primary" id="btnGuardarVenta"><i class="bi bi-receipt me-1" aria-hidden="true"></i>Guardar venta</button> </div>
            </form>
          </div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Ventas registradas</h2>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tablaVentas" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap " id="tablaVentas">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Fecha</th><th scope="col">Cliente</th><th scope="col">Tipo de pago</th><th scope="col" class="num">Exento</th><th scope="col" class="num">IVA 5%</th><th scope="col" class="num">IVA 19%</th><th scope="col" class="num">Total</th></tr>
              </thead>
              <tbody>
                <c:forEach var="v" items="${ventas}">
                  <tr><td>${v.idVenta}</td><td>${Datos.fecha(v.fecha)}</td><td><c:out value="${nombresCliente[v.idCliente]}"/></td><td><c:out value="${v.tipoPago}"/></td><td class="num">${Datos.dinero(v.exento)}</td><td class="num">${Datos.dinero(v.iva5)}</td><td class="num">${Datos.dinero(v.iva19)}</td><td class="num">${Datos.dinero(v.total)}</td></tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
