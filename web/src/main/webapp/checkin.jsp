<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Check-in" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="checkin" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Recepción</div>
            <h1 class="h2 mb-0">Check-in</h1>
            <p class="fg-2 mb-0">Ingreso de huéspedes; abre su cuenta automáticamente</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nuevo check-in</button></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Huéspedes alojados</h2>
              <div class="fg-2 small">Cada check-in abre una cuenta. Si tiene consumos, se cierra desde <a href="cuentas.jsp">Cuentas y checkout</a>.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formCheckin">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Cliente</th><th scope="col">Habitación</th><th scope="col">Ingreso</th><th scope="col">Salida</th><th scope="col">Noches</th><th scope="col">Transporte</th><th scope="col">Motivo</th><th scope="col">Procedencia</th><th scope="col">Acompañantes</th></tr>
              </thead>
              <tbody>
                <tr data-fill="{&quot;cliente&quot;: &quot;1&quot;, &quot;habitacion&quot;: &quot;1&quot;, &quot;ingreso&quot;: &quot;2026-11-11T15:00&quot;, &quot;salida&quot;: &quot;2026-11-14T12:00&quot;, &quot;transporte&quot;: &quot;Bus&quot;, &quot;motivo&quot;: &quot;Turismo&quot;, &quot;procedencia&quot;: &quot;Bogotá&quot;, &quot;acompanantes&quot;: &quot;0&quot;}" tabindex="0"><td>1</td><td>Laura Martínez</td><td>101</td><td>11/11/2026 15:00</td><td>14/11/2026 12:00</td><td>3</td><td>Bus</td><td>Turismo</td><td>Bogotá</td><td>0</td></tr>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formCheckin" data-titulo-nuevo="Nuevo check-in" data-titulo-editar="Editar check-in">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nuevo check-in</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formCheckin" data-bs-validate novalidate>
        <div class="form-field g-col-12">
          <label class="form-label" for="reserva">Reserva (opcional)</label>
          <select class="form-control" id="reserva" name="reserva">
            <option value="">Sin reserva</option>
            <option value="1" data-cliente="2" data-habitacion="3" data-ingreso="2026-11-14T14:00" data-salida="2026-11-16T12:00">1 - Carlos Rojas · hab. 103</option>
            <option value="2" data-cliente="3" data-habitacion="6" data-ingreso="2026-11-17T14:00" data-salida="2026-11-20T12:00">2 - Andrea Gómez · hab. 202</option>
          </select>
          <div class="form-text">Al elegir una reserva se llenan el cliente, la habitación y las fechas. Al guardar, la reserva queda FINALIZADA.</div>
        </div>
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
          <div class="form-text">Cada cliente puede tener una sola cuenta abierta.</div>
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
          <label class="form-label" for="ingreso">Ingreso *</label>
          <input type="datetime-local" class="form-control" id="ingreso" name="ingreso" required >
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="salida">Salida *</label>
          <input type="datetime-local" class="form-control" id="salida" name="salida" required >
          <div class="invalid-feedback">La salida debe ser después del ingreso.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="noches">Noches</label>
          <input type="number" class="form-control" id="noches" name="noches" readonly>
          <div class="form-text">Se calcula con las fechas.</div>
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="acompanantes">Acompañantes *</label>
          <input type="number" class="form-control" id="acompanantes" name="acompanantes" required min="0" max="99" value="0">
          <div class="invalid-feedback">Escribe un número entre 0 y 99.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="transporte">Transporte *</label>
          <select class="form-control" id="transporte" name="transporte" required>
            <option value="Bus">Bus</option>
            <option value="Carro particular">Carro particular</option>
            <option value="Avión">Avión</option>
            <option value="Moto">Moto</option>
            <option value="Otro">Otro</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="motivo">Motivo del viaje *</label>
          <select class="form-control" id="motivo" name="motivo" required>
            <option value="Turismo">Turismo</option>
            <option value="Trabajo">Trabajo</option>
            <option value="Salud">Salud</option>
            <option value="Familiar">Familiar</option>
            <option value="Otro">Otro</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-12">
          <label class="form-label" for="procedencia">Procedencia *</label>
          <input type="text" class="form-control" id="procedencia" name="procedencia" required maxlength="60">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" class="btn-solid theme-primary" data-accion="guardar" data-solo-nuevo>Guardar</button><button type="submit" class="btn-solid theme-primary" data-accion="modificar" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp" />
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
