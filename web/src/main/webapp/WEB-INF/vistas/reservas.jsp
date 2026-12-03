<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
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
                <c:forEach var="r" items="${reservas}">
                  <tr data-fill="<c:out value='${Datos.reservaJson(r)}'/>" tabindex="0"><td>${r.idReserva}</td><td><c:out value="${nombresCliente[r.idCliente]}"/></td><td><c:out value="${numerosHabitacion[r.idHabitacion]}"/></td><td>${Datos.fecha(r.fechaEntrada)}</td><td>${Datos.fecha(r.fechaSalida)}</td><td><c:out value="${r.tipoReserva}"/></td><td><span class="badge badge-outline theme-${Datos.colorReserva(r.estado)}"><c:out value="${r.estado}"/></span></td></tr>
                </c:forEach>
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
      <form class="grid gap-4" id="formReserva" method="post" action="reservas" data-bs-validate novalidate>
        <input type="hidden" name="_csrf" value="${csrf}">
        <input type="hidden" name="id" value="">
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="cliente">Cliente *</label>
          <select class="form-control" id="cliente" name="cliente" required>
            <option value="">Elige un cliente…</option>
            <c:forEach var="c" items="${listaClientes}">
              <option value="${c.id}">${c.id} - <c:out value="${c.nombre} ${c.apellido}"/></option>
            </c:forEach>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="habitacion">Habitación *</label>
          <select class="form-control" id="habitacion" name="habitacion" required>
            <option value="">Elige una habitación…</option>
            <c:forEach var="h" items="${listaHabitaciones}">
              <option value="${h.id}">${h.id} - <c:out value="${h.numero}"/> (<c:out value="${h.tipoHabitacion}"/>)</option>
            </c:forEach>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="entrada">Entrada *</label>
          <input type="datetime-local" class="form-control" id="entrada" name="entrada" required>
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="salida">Salida *</label>
          <input type="datetime-local" class="form-control" id="salida" name="salida" required>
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
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" name="accion" value="guardar" class="btn-solid theme-primary" data-solo-nuevo>Guardar</button><button type="submit" name="accion" value="modificar" class="btn-solid theme-primary" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp">
    <jsp:param name="destino" value="reservas" />
  </jsp:include>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
