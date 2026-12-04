<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Panel" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="index" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Inicio</div>
            <h1 class="h2 mb-0">Panel</h1>
            <p class="fg-2 mb-0">Resumen del hotel en este momento</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><a class="btn-solid theme-primary" href="checkin"><i class="bi bi-box-arrow-in-right me-1" aria-hidden="true"></i>Nuevo check-in</a><a class="btn-outline theme-secondary" href="ventas"><i class="bi bi-cart me-1" aria-hidden="true"></i>Nueva venta</a></div>
        </div>
        <section class="resumen mb-4" aria-label="Resumen">
          <div class="resumen-item resumen-success">
            <div class="resumen-nombre">Habitaciones libres</div>
            <div class="resumen-valor">${libres}</div>
          </div>
          <div class="resumen-item resumen-danger">
            <div class="resumen-nombre">Habitaciones ocupadas</div>
            <div class="resumen-valor">${ocupadas}</div>
          </div>
          <div class="resumen-item resumen-warning">
            <div class="resumen-nombre">Reservas vigentes</div>
            <div class="resumen-valor">${reservasVigentes}</div>
          </div>
          <div class="resumen-item resumen-primary">
            <div class="resumen-nombre">Ventas de hoy</div>
            <div class="resumen-valor">${Datos.dinero(ventasHoy)}</div>
          </div>
        </section>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row justify-content-between align-items-center flex-wrap gap-2">
            <h2 class="h5 mb-0">Mapa de habitaciones</h2>
            <ul class="leyenda list-unstyled mb-0" aria-label="Colores por estado">
              <li class="leyenda-success"><i class="bi bi-check-circle" aria-hidden="true"></i>Disponible</li>
              <li class="leyenda-danger"><i class="bi bi-person-fill" aria-hidden="true"></i>Ocupada</li>
              <li class="leyenda-warning"><i class="bi bi-bookmark-star" aria-hidden="true"></i>Reservada</li>
              <li class="leyenda-secondary"><i class="bi bi-tools" aria-hidden="true"></i>Mantenimiento</li>
            </ul>
          </div>
          <div class="card-body">
            <div class="mapa">
              <c:forEach var="h" items="${habitaciones}">
                <div class="hab hab-${Datos.colorEstadoHabitacion(h.estado)}">
                  <div class="hab-cabecera">
                    <span class="hab-numero"><c:out value="${h.numero}"/></span>
                    <i class="bi ${Datos.iconoEstadoHabitacion(h.estado)}" aria-hidden="true"></i>
                  </div>
                  <div class="hab-estado"><c:out value="${h.estado}"/></div>
                  <div class="hab-detalle"><c:out value="${h.tipoHabitacion}"/> · ${Datos.dinero(h.precioNoche)}</div>
                  <c:if test="${h.idCliente != 0}"><div class="hab-cliente"><i class="bi bi-person me-1" aria-hidden="true"></i><c:out value="${clientes[h.idCliente]}"/></div></c:if>
                </div>
              </c:forEach>
            </div>
          </div>
        </div>
        <div class="grid gap-4 mb-4">
          <div class="g-col-12 lg:g-col-6">
            <div class="card h-100">
              <div class="card-header">
                <h2 class="h5 mb-0">Próximos movimientos</h2>
              </div>
              <div class="table-responsive">
                <table class="table align-middle text-nowrap" id="tMovimientos">
                  <thead>
                    <tr><th scope="col">Fecha</th><th scope="col">Movimiento</th><th scope="col">Cliente</th><th scope="col">Habitación</th></tr>
                  </thead>
                  <tbody>
                    <c:forEach var="m" items="${movimientos}">
                      <tr><td>${Datos.fecha(m.fecha)}</td><td><i class="bi ${m.llega ? 'bi-box-arrow-in-right' : 'bi-box-arrow-right'} me-1" aria-hidden="true"></i>${m.llega ? 'Llega' : 'Sale'}</td><td><c:out value="${m.cliente}"/></td><td><c:out value="${m.habitacion}"/></td></tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
          <div class="g-col-12 lg:g-col-6">
            <div class="card h-100">
              <div class="card-header d-flex flex-row justify-content-between align-items-center">
                <h2 class="h5 mb-0">Cuentas abiertas</h2>
                <a href="cuentas">Ver todas</a>
              </div>
              <div class="table-responsive">
                <table class="table align-middle text-nowrap" id="tCuentasPanel">
                  <thead>
                    <tr><th scope="col">Cuenta</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Ingreso</th><th scope="col" class="num">Consumos</th></tr>
                  </thead>
                  <tbody>
                    <c:forEach var="c" items="${cuentas}">
                      <tr><td>${c.idCuenta}</td><td><c:out value="${c.cliente}"/></td><td><c:out value="${c.habitacion}"/></td><td>${Datos.fecha(c.ingreso)}</td><td class="num">${Datos.dinero(c.consumos)}</td></tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  </div>

  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
