<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Habitaciones" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="habitaciones" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Recepción</div>
            <h1 class="h2 mb-0">Habitaciones</h1>
            <p class="fg-2 mb-0">Inventario de habitaciones, precios y estado</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nueva habitación</button></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Habitaciones</h2>
              <div class="fg-2 small">Elige una fila para ver y editar sus datos.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formHabitacion">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Número</th><th scope="col">Estado</th><th scope="col">Tipo</th><th scope="col" class="num">Precio por noche</th><th scope="col">Capacidad</th><th scope="col">Cliente</th></tr>
              </thead>
              <tbody>
                <tr data-fill="{&quot;numero&quot;: &quot;101&quot;, &quot;estado&quot;: &quot;Ocupada&quot;, &quot;tipo&quot;: &quot;Sencilla&quot;, &quot;precio&quot;: 80000, &quot;capacidad&quot;: &quot;1&quot;}" tabindex="0"><td>1</td><td>101</td><td><span class="badge badge-outline theme-danger">Ocupada</span></td><td>Sencilla</td><td class="num">$ 80.000</td><td>1</td><td>Laura Martínez</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;102&quot;, &quot;estado&quot;: &quot;Disponible&quot;, &quot;tipo&quot;: &quot;Sencilla&quot;, &quot;precio&quot;: 80000, &quot;capacidad&quot;: &quot;1&quot;}" tabindex="0"><td>2</td><td>102</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td>Sencilla</td><td class="num">$ 80.000</td><td>1</td><td>-</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;103&quot;, &quot;estado&quot;: &quot;Reservada&quot;, &quot;tipo&quot;: &quot;Doble&quot;, &quot;precio&quot;: 120000, &quot;capacidad&quot;: &quot;2&quot;}" tabindex="0"><td>3</td><td>103</td><td><span class="badge badge-outline theme-warning">Reservada</span></td><td>Doble</td><td class="num">$ 120.000</td><td>2</td><td>Carlos Rojas</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;104&quot;, &quot;estado&quot;: &quot;Mantenimiento&quot;, &quot;tipo&quot;: &quot;Doble&quot;, &quot;precio&quot;: 120000, &quot;capacidad&quot;: &quot;2&quot;}" tabindex="0"><td>4</td><td>104</td><td><span class="badge badge-outline theme-secondary">Mantenimiento</span></td><td>Doble</td><td class="num">$ 120.000</td><td>2</td><td>-</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;201&quot;, &quot;estado&quot;: &quot;Disponible&quot;, &quot;tipo&quot;: &quot;Doble&quot;, &quot;precio&quot;: 130000, &quot;capacidad&quot;: &quot;3&quot;}" tabindex="0"><td>5</td><td>201</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td>Doble</td><td class="num">$ 130.000</td><td>3</td><td>-</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;202&quot;, &quot;estado&quot;: &quot;Reservada&quot;, &quot;tipo&quot;: &quot;Familiar&quot;, &quot;precio&quot;: 180000, &quot;capacidad&quot;: &quot;4&quot;}" tabindex="0"><td>6</td><td>202</td><td><span class="badge badge-outline theme-warning">Reservada</span></td><td>Familiar</td><td class="num">$ 180.000</td><td>4</td><td>Andrea Gómez</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;203&quot;, &quot;estado&quot;: &quot;Disponible&quot;, &quot;tipo&quot;: &quot;Suite&quot;, &quot;precio&quot;: 250000, &quot;capacidad&quot;: &quot;2&quot;}" tabindex="0"><td>7</td><td>203</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td>Suite</td><td class="num">$ 250.000</td><td>2</td><td>-</td></tr>
                <tr data-fill="{&quot;numero&quot;: &quot;301&quot;, &quot;estado&quot;: &quot;Disponible&quot;, &quot;tipo&quot;: &quot;Suite&quot;, &quot;precio&quot;: 300000, &quot;capacidad&quot;: &quot;4&quot;}" tabindex="0"><td>8</td><td>301</td><td><span class="badge badge-outline theme-success">Disponible</span></td><td>Suite</td><td class="num">$ 300.000</td><td>4</td><td>-</td></tr>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formHabitacion" data-titulo-nuevo="Nueva habitación" data-titulo-editar="Editar habitación">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nueva habitación</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formHabitacion" data-bs-validate novalidate>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="numero">Número *</label>
          <input type="text" class="form-control" id="numero" name="numero" required maxlength="6" autocomplete="off">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="estado">Estado *</label>
          <select class="form-control" id="estado" name="estado" required>
            <option value="Disponible">Disponible</option>
            <option value="Reservada">Reservada</option>
            <option value="Ocupada">Ocupada</option>
            <option value="Mantenimiento">Mantenimiento</option>
          </select>
          <div class="form-text">Reservada y Ocupada se asignan solas desde Reservas y Check-in.</div>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="tipo">Tipo de habitación *</label>
          <select class="form-control" id="tipo" name="tipo" required>
            <option value="Sencilla">Sencilla</option>
            <option value="Doble">Doble</option>
            <option value="Familiar">Familiar</option>
            <option value="Suite">Suite</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="precio">Precio por noche *</label>
          <input type="number" class="form-control" id="precio" name="precio" required min="1" max="999999999" step="1" inputmode="numeric">
          <div class="invalid-feedback">Escribe un precio mayor a 0.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="capacidad">Capacidad *</label>
          <select class="form-control" id="capacidad" name="capacidad" required>
            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
            <option value="4">4</option>
            <option value="5">5</option>
            <option value="6">6</option>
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
