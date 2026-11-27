<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Reportes" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="reportes" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Análisis</div>
            <h1 class="h2 mb-0">Reportes</h1>
            <p class="fg-2 mb-0">Consultas del estado del hotel, las ventas y las facturas</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"></div>
        </div>
        <div class="card mb-4">
          <div class="card-body">
            <div class="d-flex flex-wrap gap-3 align-items-end">
              <div class="form-field">
                <label class="form-label" for="selReporte">Reporte</label>
                <select class="form-control" id="selReporte">
                  <option value="0">Estado de las habitaciones</option>
                  <option value="1">Reservas activas</option>
                  <option value="2">Huéspedes actuales</option>
                  <option value="3">Ventas de hoy</option>
                  <option value="4">Todas las ventas</option>
                  <option value="5">Resumen por cliente</option>
                  <option value="6">Cuentas abiertas</option>
                  <option value="7">Historial de facturas</option>
                </select>
              </div>
              <button type="button" class="btn-solid theme-primary" id="btnActualizar"><i class="bi bi-arrow-clockwise me-1" aria-hidden="true"></i>Actualizar</button>
            </div>
          </div>
        </div>
        <div class="card mb-4" aria-live="polite">
          <h2 class="visually-hidden">Resultado del reporte</h2>
          <div class="reporte" data-rep="0">
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t0">
                <thead>
                  <tr><th scope="col">Número</th><th scope="col">Tipo</th><th scope="col">Estado</th><th scope="col" class="num">Precio por noche</th><th scope="col">Capacidad</th><th scope="col">Cliente</th></tr>
                </thead>
                <tbody>
                  <tr><td>101</td><td>Sencilla</td><td><span class="badge badge-outline theme-danger">Ocupada</span></td><td class="num">$ 80.000</td><td>1</td><td>Laura Martínez</td></tr>
                  <tr><td>102</td><td>Sencilla</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td class="num">$ 80.000</td><td>1</td><td>-</td></tr>
                  <tr><td>103</td><td>Doble</td><td><span class="badge badge-outline theme-warning">Reservada</span></td><td class="num">$ 120.000</td><td>2</td><td>Carlos Rojas</td></tr>
                  <tr><td>104</td><td>Doble</td><td><span class="badge badge-outline theme-secondary">Mantenimiento</span></td><td class="num">$ 120.000</td><td>2</td><td>-</td></tr>
                  <tr><td>201</td><td>Doble</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td class="num">$ 130.000</td><td>3</td><td>-</td></tr>
                  <tr><td>202</td><td>Familiar</td><td><span class="badge badge-outline theme-warning">Reservada</span></td><td class="num">$ 180.000</td><td>4</td><td>Andrea Gómez</td></tr>
                  <tr><td>203</td><td>Suite</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td class="num">$ 250.000</td><td>2</td><td>-</td></tr>
                  <tr><td>301</td><td>Suite</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td class="num">$ 300.000</td><td>4</td><td>-</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Total: 8   |   Disponibles: 4   |   Reservadas: 2   |   Ocupadas: 1   |   En mantenimiento: 1</div>
          </div>
          <div class="reporte" data-rep="1" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t1">
                <thead>
                  <tr><th scope="col">Id</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Entrada</th><th scope="col">Salida</th><th scope="col" class="num">Noches</th></tr>
                </thead>
                <tbody>
                  <tr><td>1</td><td>Carlos Rojas</td><td>103</td><td>14/11/2026 14:00</td><td>16/11/2026 12:00</td><td class="num">2</td></tr>
                  <tr><td>2</td><td>Andrea Gómez</td><td>202</td><td>17/11/2026 14:00</td><td>20/11/2026 12:00</td><td class="num">3</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Reservas activas: 2</div>
          </div>
          <div class="reporte" data-rep="2" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t2">
                <thead>
                  <tr><th scope="col">Id</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Ingreso</th><th scope="col">Salida</th><th scope="col" class="num">Noches</th><th scope="col" class="num">Acompañantes</th></tr>
                </thead>
                <tbody>
                  <tr><td>1</td><td>Laura Martínez</td><td>101</td><td>11/11/2026 15:00</td><td>14/11/2026 12:00</td><td class="num">3</td><td class="num">0</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Check-in activos: 1   |   Personas alojadas: 1</div>
          </div>
          <div class="reporte" data-rep="3" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t3">
                <thead>
                  <tr><th scope="col">Id</th><th scope="col">Fecha</th><th scope="col">Cliente</th><th scope="col">Tipo de pago</th><th scope="col" class="num">Total</th></tr>
                </thead>
                <tbody>
                  <tr><td>1</td><td>12/11/2026 09:00</td><td>Laura Martínez</td><td>Efectivo</td><td class="num">$ 9.165</td></tr>
                  <tr><td>3</td><td>12/11/2026 11:00</td><td>Laura Martínez</td><td>Transferencia</td><td class="num">$ 36.736</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Ventas: 2   |   Total vendido: $ 45.901   |   IVA: $ 3.001</div>
          </div>
          <div class="reporte" data-rep="4" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t4">
                <thead>
                  <tr><th scope="col">Id</th><th scope="col">Fecha</th><th scope="col">Cliente</th><th scope="col">Tipo de pago</th><th scope="col" class="num">Total</th></tr>
                </thead>
                <tbody>
                  <tr><td>1</td><td>12/11/2026 09:00</td><td>Laura Martínez</td><td>Efectivo</td><td class="num">$ 9.165</td></tr>
                  <tr><td>2</td><td>11/11/2026 18:00</td><td>Carlos Rojas</td><td>Tarjeta</td><td class="num">$ 17.140</td></tr>
                  <tr><td>3</td><td>12/11/2026 11:00</td><td>Laura Martínez</td><td>Transferencia</td><td class="num">$ 36.736</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Ventas: 3   |   Total vendido: $ 63.041   |   IVA: $ 4.141</div>
          </div>
          <div class="reporte" data-rep="5" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t5">
                <thead>
                  <tr><th scope="col">Cliente</th><th scope="col" class="num">Reservas activas</th><th scope="col" class="num">Check-in</th><th scope="col" class="num">Total comprado</th><th scope="col">Correo</th></tr>
                </thead>
                <tbody>
                  <tr><td>Laura Martínez</td><td class="num">0</td><td class="num">1</td><td class="num">$ 45.901</td><td>laura.martinez@correo.com</td></tr>
                  <tr><td>Carlos Rojas</td><td class="num">1</td><td class="num">0</td><td class="num">$ 17.140</td><td>carlos.rojas@correo.com</td></tr>
                  <tr><td>Andrea Gómez</td><td class="num">1</td><td class="num">0</td><td class="num">$ 0</td><td>andrea.gomez@correo.com</td></tr>
                  <tr><td>Julián Pabón</td><td class="num">0</td><td class="num">0</td><td class="num">$ 0</td><td>julian.pabon@correo.com</td></tr>
                  <tr><td>Sofía Contreras</td><td class="num">0</td><td class="num">0</td><td class="num">$ 0</td><td>sofia.contreras@correo.com</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Clientes: 5</div>
          </div>
          <div class="reporte" data-rep="6" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t6">
                <thead>
                  <tr><th scope="col">Cuenta</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Ingreso</th><th scope="col">Salida prevista</th><th scope="col" class="num">Noches</th><th scope="col" class="num">Consumos</th></tr>
                </thead>
                <tbody>
                  <tr><td>1</td><td>Laura Martínez</td><td>101</td><td>11/11/2026 15:00</td><td>14/11/2026 12:00</td><td class="num">3</td><td class="num">$ 10.000</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Cuentas abiertas: 1</div>
          </div>
          <div class="reporte" data-rep="7" hidden>
            <div class="table-responsive">
              <table class="table align-middle text-nowrap " id="t7">
                <thead>
                  <tr><th scope="col">Factura</th><th scope="col">Fecha</th><th scope="col">Cliente</th><th scope="col">Venta</th><th scope="col" class="num">Total</th></tr>
                </thead>
                <tbody>
                  <tr><td>2</td><td>12/11/2026 11:00</td><td>Laura Martínez</td><td>3</td><td class="num">$ 36.736</td></tr>
                  <tr><td>1</td><td>12/11/2026 09:00</td><td>Laura Martínez</td><td>1</td><td class="num">$ 9.165</td></tr>
                </tbody>
              </table>
            </div>
            <div class="card-footer fw-semibold">Facturas: 2   |   Total facturado: $ 45.901</div>
          </div>
        </div>
      </main>
    </div>
  </div>

  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
