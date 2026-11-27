<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Reservas" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="reservas" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Recepción</div>
            <h1 class="h2 mb-0">Reservas</h1>
            <p class="fg-2 mb-0">Reservas vigentes, confirmadas y finalizadas</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nueva reserva</button></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Reservas</h2>
              <div class="fg-2 small">Elige una fila para ver y editar sus datos.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formReserva">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Entrada</th><th scope="col">Salida</th><th scope="col">Tipo</th><th scope="col">Estado</th></tr>
              </thead>
              <tbody>
                <tr data-fill="{&quot;cliente&quot;: &quot;2&quot;, &quot;habitacion&quot;: &quot;3&quot;, &quot;entrada&quot;: &quot;2026-11-14T14:00&quot;, &quot;salida&quot;: &quot;2026-11-16T12:00&quot;, &quot;tipo&quot;: &quot;AIRBNB&quot;, &quot;estado&quot;: &quot;CONFIRMADA&quot;}" tabindex="0"><td>1</td><td>Carlos Rojas</td><td>103</td><td>14/11/2026 14:00</td><td>16/11/2026 12:00</td><td>AIRBNB</td><td><span class="badge badge-outline theme-success">CONFIRMADA</span></td></tr>
                <tr data-fill="{&quot;cliente&quot;: &quot;3&quot;, &quot;habitacion&quot;: &quot;6&quot;, &quot;entrada&quot;: &quot;2026-11-17T14:00&quot;, &quot;salida&quot;: &quot;2026-11-20T12:00&quot;, &quot;tipo&quot;: &quot;OTRO&quot;, &quot;estado&quot;: &quot;PENDIENTE&quot;}" tabindex="0"><td>2</td><td>Andrea Gómez</td><td>202</td><td>17/11/2026 14:00</td><td>20/11/2026 12:00</td><td>OTRO</td><td><span class="badge badge-outline theme-warning">PENDIENTE</span></td></tr>
                <tr data-fill="{&quot;cliente&quot;: &quot;5&quot;, &quot;habitacion&quot;: &quot;5&quot;, &quot;entrada&quot;: &quot;2026-11-06T14:00&quot;, &quot;salida&quot;: &quot;2026-11-09T12:00&quot;, &quot;tipo&quot;: &quot;OTRO&quot;, &quot;estado&quot;: &quot;FINALIZADA&quot;}" tabindex="0"><td>3</td><td>Sofía Contreras</td><td>201</td><td>06/11/2026 14:00</td><td>09/11/2026 12:00</td><td>OTRO</td><td><span class="badge badge-outline theme-info">FINALIZADA</span></td></tr>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formReserva" data-titulo-nuevo="Nueva reserva" data-titulo-editar="Editar reserva">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nueva reserva</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formReserva" data-bs-validate novalidate>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="cliente">Cliente *</label>
          <select class="form-control" id="cliente" name="cliente" required>
            <option value="">Elige un cliente…</option>
            <option value="1">1 - Laura Martínez</option>
            <option value="2">2 - Carlos Rojas</option>
            <option value="3">3 - Andrea Gómez</option>
            <option value="4">4 - Julián Pabón</option>
            <option value="5">5 - Sofía Contreras</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="habitacion">Habitación *</label>
          <select class="form-control" id="habitacion" name="habitacion" required>
            <option value="">Elige una habitación…</option>
            <option value="1">1 - 101 (Sencilla)</option>
            <option value="2">2 - 102 (Sencilla)</option>
            <option value="3">3 - 103 (Doble)</option>
            <option value="4">4 - 104 (Doble)</option>
            <option value="5">5 - 201 (Doble)</option>
            <option value="6">6 - 202 (Familiar)</option>
            <option value="7">7 - 203 (Suite)</option>
            <option value="8">8 - 301 (Suite)</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="entrada">Entrada *</label>
          <input type="datetime-local" class="form-control" id="entrada" name="entrada" required >
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="salida">Salida *</label>
          <input type="datetime-local" class="form-control" id="salida" name="salida" required >
          <div class="invalid-feedback">La salida debe ser después de la entrada.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="tipo">Tipo de reserva *</label>
          <select class="form-control" id="tipo" name="tipo" required>
            <option value="AIRBNB">AIRBNB</option>
            <option value="OTRO">OTRO</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="estado">Estado *</label>
          <select class="form-control" id="estado" name="estado" required>
            <option value="PENDIENTE">PENDIENTE</option>
            <option value="CONFIRMADA">CONFIRMADA</option>
            <option value="CANCELADA">CANCELADA</option>
            <option value="FINALIZADA">FINALIZADA</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" class="btn-solid theme-primary" data-accion="guardar" data-solo-nuevo>Guardar</button><button type="submit" class="btn-solid theme-primary" data-accion="modificar" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp" />
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
