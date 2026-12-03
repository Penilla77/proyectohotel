<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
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
                <c:forEach var="h" items="${habitaciones}">
                  <tr data-fill="<c:out value='${Datos.habitacionJson(h)}'/>" tabindex="0"><td>${h.id}</td><td><c:out value="${h.numero}"/></td><td><span class="badge badge-outline theme-${Datos.colorEstadoHabitacion(h.estado)}"><c:out value="${h.estado}"/></span></td><td><c:out value="${h.tipoHabitacion}"/></td><td class="num">${Datos.dinero(h.precioNoche)}</td><td>${h.capacidad}</td><td><c:out value="${clientes[h.idCliente]}"/></td></tr>
                </c:forEach>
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
      <form class="grid gap-4" id="formHabitacion" method="post" action="habitaciones" data-bs-validate novalidate>
        <input type="hidden" name="_csrf" value="${csrf}">
        <input type="hidden" name="id" value="">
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
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" name="accion" value="guardar" class="btn-solid theme-primary" data-solo-nuevo>Guardar</button><button type="submit" name="accion" value="modificar" class="btn-solid theme-primary" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp">
    <jsp:param name="destino" value="habitaciones" />
  </jsp:include>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
