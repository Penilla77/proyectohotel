<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Cuentas y checkout" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="cuentas" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Recepción</div>
            <h1 class="h2 mb-0">Cuentas y checkout</h1>
            <p class="fg-2 mb-0">Cuentas abiertas de los huéspedes y cobro al salir</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"></div>
        </div>
        <div class="card mb-4">
          <div class="card-header">
            <h2 class="h5 mb-0">Cuentas abiertas</h2>
            <div class="fg-2 small">Elige una cuenta para ver su detalle. Los productos se cargan desde <a href="ventas">Ventas</a>.</div>
          </div>
          <div class="table-responsive">
            <table class="table table-hover table-seleccionable align-middle text-nowrap" id="tablaCuentas">
              <thead>
                <tr><th scope="col">Cuenta</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Ingreso</th><th scope="col">Salida prevista</th><th scope="col" class="num">Noches</th><th scope="col" class="num">Consumos</th></tr>
              </thead>
              <tbody>
                <c:forEach var="c" items="${cuentas}">
                  <tr data-cuenta="${c.idCuenta}" data-cliente="<c:out value='${c.cliente}'/>" data-habitacion="<c:out value='${c.habitacion}'/>" data-total="${c.total.toBigInteger()}" data-lineas="<c:out value='${c.lineas}'/>" tabindex="0"><td>${c.idCuenta}</td><td><c:out value="${c.cliente}"/></td><td><c:out value="${c.habitacion}"/></td><td>${Datos.fecha(c.ingreso)}</td><td>${Datos.fecha(c.salida)}</td><td class="num">${c.noches}</td><td class="num">${Datos.dinero(c.consumos)}</td></tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
        <div class="card mb-4">
          <div class="card-header">
            <h2 class="h5 mb-0" id="tituloDetalle">Detalle de la cuenta seleccionada</h2>
          </div>
          <div class="table-responsive">
            <table class="table align-middle" id="tablaDetalle">
              <thead>
                <tr><th scope="col">Producto</th><th scope="col" class="num">Cantidad</th><th scope="col" class="num">Precio</th><th scope="col">IVA</th><th scope="col" class="num">Subtotal</th></tr>
              </thead>
              <tbody></tbody>
            </table>
            <p class="text-center fg-2 py-3 mb-0" id="detalleVacio">Elige una cuenta de la tabla de arriba.</p>
          </div>
          <div class="card-footer d-flex flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <div class="fg-2 small text-uppercase">Total estimado (habitación + consumos, con IVA)</div>
              <div class="h2 mb-0" id="totalEstimado">$ 0</div>
            </div>
            <button type="button" class="btn-solid theme-primary btn-lg" id="btnCheckout" hidden><i class="bi bi-box-arrow-right me-1" aria-hidden="true"></i>Hacer checkout</button>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="dialog" id="modalCheckout" aria-labelledby="tituloCheckout">
    <form method="post" action="cuentas" id="formCheckout">
      <input type="hidden" name="_csrf" value="${csrf}">
      <input type="hidden" name="accion" value="checkout">
      <input type="hidden" name="id" id="checkoutId" value="">
      <div class="dialog-header">
        <h1 class="dialog-title" id="tituloCheckout">Confirmar checkout</h1>
        <button type="button" class="btn-close" data-bs-dismiss="dialog" aria-label="Cerrar"></button>
      </div>
      <div class="dialog-body">
        <p id="checkoutTexto"></p>
        <div class="form-field">
          <label class="form-label" for="pago">Tipo de pago</label>
          <select class="form-control" id="pago" name="pago">
            <option>Efectivo</option>
            <option>Tarjeta</option>
            <option>Transferencia</option>
          </select>
        </div>
      </div>
      <div class="dialog-footer"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="dialog">Cancelar</button> <button type="submit" class="btn-solid theme-primary" id="confirmarCheckout">Cobrar y generar factura</button></div>
    </form>
  </dialog>
  <dialog class="dialog" id="modalFactura" aria-labelledby="tituloFactura"<c:if test="${not empty sessionScope.facturaNueva}"> data-abrir="1"</c:if>>
    <div class="dialog-header">
      <h1 class="dialog-title" id="tituloFactura">Factura generada</h1>
      <button type="button" class="btn-close" data-bs-dismiss="dialog" aria-label="Cerrar"></button>
    </div>
    <div class="dialog-body">
      <pre class="factura" id="textoFactura"><c:out value="${sessionScope.facturaNueva}"/></pre>
      <c:remove var="facturaNueva" scope="session"/>
    </div>
    <div class="dialog-footer"><a class="btn-outline theme-secondary" href="facturas">Ver historial</a> <button type="button" class="btn-solid theme-primary" data-bs-dismiss="dialog">Cerrar</button></div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
