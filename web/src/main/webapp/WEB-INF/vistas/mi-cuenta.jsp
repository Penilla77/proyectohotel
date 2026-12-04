<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Mi cuenta" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="mi-cuenta" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="pt-4 pb-3 mb-4 border-bottom">
          <div class="fg-2 small text-uppercase">Mi cuenta</div>
          <h1 class="h2 mb-0">Mis reservas y gastos</h1>
          <p class="fg-2 mb-0"><c:choose><c:when test="${cliente != null}">Hola, <c:out value="${cliente.nombre} ${cliente.apellido}"/>. Aquí ves lo tuyo; para cambiar algo, habla con recepción.</c:when><c:otherwise>Tu usuario todavía no está ligado a un cliente.</c:otherwise></c:choose></p>
        </div>

        <c:if test="${cliente == null}">
          <div class="alert theme-warning" role="alert">Pide a recepción que ligue tu usuario a tu ficha de cliente para ver tus reservas y gastos.</div>
        </c:if>

        <c:if test="${cliente != null}">
          <section class="resumen resumen-3 mb-4" aria-label="Resumen">
            <div class="resumen-item resumen-warning">
              <div class="resumen-nombre">Reservas</div>
              <div class="resumen-valor">${reservas.size()}</div>
            </div>
            <div class="resumen-item resumen-danger">
              <div class="resumen-nombre">Cuenta abierta</div>
              <div class="resumen-valor"><c:choose><c:when test="${cuenta != null}">${Datos.dinero(cuentaTotal)}</c:when><c:otherwise>—</c:otherwise></c:choose></div>
            </div>
            <div class="resumen-item resumen-primary">
              <div class="resumen-nombre">Total gastado</div>
              <div class="resumen-valor">${Datos.dinero(totalGastado)}</div>
            </div>
          </section>

          <c:if test="${cuenta != null}">
            <div class="card mb-4">
              <div class="card-header d-flex flex-row flex-wrap gap-2 justify-content-between align-items-center">
                <div>
                  <h2 class="h5 mb-0">Mi cuenta abierta</h2>
                  <div class="fg-2 small">Habitación <c:out value="${cuentaHabitacion}"/> · desde ${Datos.fecha(cuenta.fechaApertura)}<c:if test="${cuentaCheckin != null}"> · salida ${Datos.fecha(cuentaCheckin.fechaSalida)}</c:if></div>
                </div>
              </div>
              <div class="table-responsive">
                <table class="table align-middle text-nowrap" id="tablaCuenta">
                  <thead>
                    <tr><th scope="col">Detalle</th><th scope="col" class="num">Cantidad</th><th scope="col" class="num">Precio</th><th scope="col" class="num">Subtotal</th></tr>
                  </thead>
                  <tbody>
                    <c:forEach var="l" items="${cuentaLineas}">
                      <tr><td><c:out value="${l.descripcion}"/></td><td class="num">${l.cantidad}</td><td class="num">${Datos.dinero(l.precio)}</td><td class="num">${Datos.dinero(l.subtotal)}</td></tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
              <div class="card-footer fw-semibold d-flex justify-content-between"><span>Total con IVA (se paga al salir)</span><span>${Datos.dinero(cuentaTotal)}</span></div>
            </div>
          </c:if>

          <div class="card mb-4">
            <div class="card-header d-flex flex-row flex-wrap gap-2 justify-content-between align-items-center">
              <h2 class="h5 mb-0">Mis reservas</h2>
            </div>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap" id="tablaReservas">
                <thead>
                  <tr><th scope="col">Reserva</th><th scope="col">Habitación</th><th scope="col">Entrada</th><th scope="col">Salida</th><th scope="col">Estado</th></tr>
                </thead>
                <tbody>
                  <c:forEach var="r" items="${reservas}">
                    <tr><td>${r.idReserva}</td><td><c:out value="${numerosHabitacion[r.idHabitacion]}"/></td><td>${Datos.fecha(r.fechaEntrada)}</td><td>${Datos.fecha(r.fechaSalida)}</td><td><span class="badge badge-outline theme-${Datos.colorReserva(r.estado)}"><c:out value="${r.estado}"/></span></td></tr>
                  </c:forEach>
                  <c:if test="${empty reservas}"><tr><td colspan="5" class="fg-2">Todavía no tienes reservas.</td></tr></c:if>
                </tbody>
              </table>
            </div>
          </div>

          <div class="card mb-4">
            <div class="card-header d-flex flex-row flex-wrap gap-2 justify-content-between align-items-center">
              <div>
                <h2 class="h5 mb-0">Mis gastos</h2>
                <div class="fg-2 small">Elige una fila para ver su factura.</div>
              </div>
            </div>
            <div class="table-responsive">
              <table class="table table-hover table-seleccionable align-middle text-nowrap" id="tablaFacturas">
                <thead>
                  <tr><th scope="col">Venta</th><th scope="col">Fecha</th><th scope="col">Pago</th><th scope="col" class="num">Total</th></tr>
                </thead>
                <tbody>
                  <c:forEach var="g" items="${gastos}">
                    <tr<c:if test="${g.factura != null}"> data-detalle="<c:out value='${g.factura}'/>" tabindex="0"</c:if>><td>${g.idVenta}</td><td>${Datos.fecha(g.fecha)}</td><td><c:out value="${g.tipoPago}"/></td><td class="num">${Datos.dinero(g.total)}</td></tr>
                  </c:forEach>
                  <c:if test="${empty gastos}"><tr><td colspan="4" class="fg-2">Todavía no tienes compras ni estadías pagadas.</td></tr></c:if>
                </tbody>
              </table>
            </div>
          </div>
          <div class="card mb-4">
            <div class="card-header d-flex flex-row flex-wrap gap-2 justify-content-between align-items-center">
              <h2 class="h5 mb-0">Factura seleccionada</h2>
            </div>
            <div class="card-body">
              <pre class="factura" id="detalleFactura">Elige un gasto de la lista para ver su factura aquí.</pre>
            </div>
          </div>
        </c:if>
      </main>
    </div>
  </div>

  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
