<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><a class="btn-solid theme-primary" href="checkin.jsp"><i class="bi bi-box-arrow-in-right me-1" aria-hidden="true"></i>Nuevo check-in</a><a class="btn-outline theme-secondary" href="ventas.jsp"><i class="bi bi-cart me-1" aria-hidden="true"></i>Nueva venta</a></div>
        </div>
        <div class="grid gap-4 mb-4">
          <div class="g-col-6 lg:g-col-3">
            <div class="card h-100">
              <div class="card-body">
                <div class="fg-2 small text-uppercase">Habitaciones libres</div>
                <div class="h2 mb-0">4</div>
              </div>
            </div>
          </div>
          <div class="g-col-6 lg:g-col-3">
            <div class="card h-100">
              <div class="card-body">
                <div class="fg-2 small text-uppercase">Habitaciones ocupadas</div>
                <div class="h2 mb-0">1</div>
              </div>
            </div>
          </div>
          <div class="g-col-6 lg:g-col-3">
            <div class="card h-100">
              <div class="card-body">
                <div class="fg-2 small text-uppercase">Reservas vigentes</div>
                <div class="h2 mb-0">2</div>
              </div>
            </div>
          </div>
          <div class="g-col-6 lg:g-col-3">
            <div class="card h-100">
              <div class="card-body">
                <div class="fg-2 small text-uppercase">Ventas de hoy</div>
                <div class="h2 mb-0">$ 45.901</div>
              </div>
            </div>
          </div>
        </div>
        <div class="card mb-4">
          <div class="card-header">
            <h2 class="h5 mb-0">Mapa de habitaciones</h2>
          </div>
          <div class="card-body">
            <div class="grid gap-3">
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">101</div>
                    <div class="fg-2 small mb-2">Sencilla · $ 80.000</div>
                    <span class="badge badge-outline theme-danger">Ocupada</span>
                    <div class="small mt-1">Laura Martínez</div>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">102</div>
                    <div class="fg-2 small mb-2">Sencilla · $ 80.000</div>
                    <span class="badge badge-outline theme-success">Disponible</span>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">103</div>
                    <div class="fg-2 small mb-2">Doble · $ 120.000</div>
                    <span class="badge badge-outline theme-warning">Reservada</span>
                    <div class="small mt-1">Carlos Rojas</div>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">104</div>
                    <div class="fg-2 small mb-2">Doble · $ 120.000</div>
                    <span class="badge badge-outline theme-secondary">Mantenimiento</span>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">201</div>
                    <div class="fg-2 small mb-2">Doble · $ 130.000</div>
                    <span class="badge badge-outline theme-success">Disponible</span>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">202</div>
                    <div class="fg-2 small mb-2">Familiar · $ 180.000</div>
                    <span class="badge badge-outline theme-warning">Reservada</span>
                    <div class="small mt-1">Andrea Gómez</div>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">203</div>
                    <div class="fg-2 small mb-2">Suite · $ 250.000</div>
                    <span class="badge badge-outline theme-success">Disponible</span>
                  </div>
                </div>
              </div>
              <div class="g-col-6 sm:g-col-4 xl:g-col-3">
                <div class="card h-100">
                  <div class="card-body">
                    <div class="h4 mb-1">301</div>
                    <div class="fg-2 small mb-2">Suite · $ 300.000</div>
                    <span class="badge badge-outline theme-success">Disponible</span>
                  </div>
                </div>
              </div>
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
                <table class="table align-middle text-nowrap " id="tMovimientos">
                  <thead>
                    <tr><th scope="col">Fecha</th><th scope="col">Movimiento</th><th scope="col">Cliente</th><th scope="col">Habitación</th></tr>
                  </thead>
                  <tbody>
                    <tr><td>14/11/2026 12:00</td><td><i class="bi bi-box-arrow-right me-1" aria-hidden="true"></i>Sale</td><td>Laura Martínez</td><td>101</td></tr>
                    <tr><td>14/11/2026 14:00</td><td><i class="bi bi-box-arrow-in-right me-1" aria-hidden="true"></i>Llega</td><td>Carlos Rojas</td><td>103</td></tr>
                    <tr><td>17/11/2026 14:00</td><td><i class="bi bi-box-arrow-in-right me-1" aria-hidden="true"></i>Llega</td><td>Andrea Gómez</td><td>202</td></tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
          <div class="g-col-12 lg:g-col-6">
            <div class="card h-100">
              <div class="card-header d-flex flex-row justify-content-between align-items-center">
                <h2 class="h5 mb-0">Cuentas abiertas</h2>
                <a href="cuentas.jsp">Ver todas</a>
              </div>
              <div class="table-responsive">
                <table class="table align-middle text-nowrap " id="tCuentasPanel">
                  <thead>
                    <tr><th scope="col">Cuenta</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Ingreso</th><th scope="col" class="num">Consumos</th></tr>
                  </thead>
                  <tbody>
                    <tr><td>1</td><td>Laura Martínez</td><td>101</td><td>11/11/2026 15:00</td><td class="num">$ 10.000</td></tr>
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
