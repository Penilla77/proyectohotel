<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Clientes" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="clientes" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Recepción</div>
            <h1 class="h2 mb-0">Clientes</h1>
            <p class="fg-2 mb-0">Registra, busca y modifica a los huéspedes</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nuevo cliente</button></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Clientes registrados</h2>
              <div class="fg-2 small">Elige una fila para ver y editar sus datos.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formCliente">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Nombre</th><th scope="col">Apellido</th><th scope="col">Documento</th><th scope="col">Correo</th><th scope="col">Teléfono</th><th scope="col">Dirección</th><th scope="col">Sexo</th></tr>
              </thead>
              <tbody>
                <c:forEach var="c" items="${clientes}">
                  <tr data-fill="<c:out value='${Datos.clienteJson(c)}'/>" tabindex="0"><td>${c.id}</td><td><c:out value="${c.nombre}"/></td><td><c:out value="${c.apellido}"/></td><td>${c.documento}</td><td><c:out value="${c.correo}"/></td><td><c:out value="${c.telefono}"/></td><td><c:out value="${c.direccion}"/></td><td><c:out value="${c.sexo}"/></td></tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formCliente" data-titulo-nuevo="Nuevo cliente" data-titulo-editar="Editar cliente">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nuevo cliente</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formCliente" method="post" action="clientes" data-bs-validate novalidate>
        <input type="hidden" name="_csrf" value="${csrf}">
        <input type="hidden" name="id" value="">
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="nombre">Nombre *</label>
          <input type="text" class="form-control" id="nombre" name="nombre" required maxlength="40" autocomplete="off">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="apellido">Apellido *</label>
          <input type="text" class="form-control" id="apellido" name="apellido" required maxlength="40" autocomplete="off">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="documento">Documento *</label>
          <input type="text" class="form-control" id="documento" name="documento" required inputmode="numeric" pattern="[0-9]{5,9}" maxlength="9">
          <div class="invalid-feedback">Solo números, entre 5 y 9 dígitos.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="correo">Correo *</label>
          <input type="email" class="form-control" id="correo" name="correo" required maxlength="100">
          <div class="invalid-feedback">Escribe un correo válido.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="telefono">Teléfono *</label>
          <input type="tel" class="form-control" id="telefono" name="telefono" required pattern="[0-9]{7,10}" maxlength="10">
          <div class="invalid-feedback">Solo números, entre 7 y 10 dígitos.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="sexo">Sexo *</label>
          <select class="form-control" id="sexo" name="sexo" required>
            <option value="">Elige…</option>
            <option value="Masculino">Masculino</option>
            <option value="Femenino">Femenino</option>
            <option value="Otro">Otro</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-12">
          <label class="form-label" for="direccion">Dirección *</label>
          <input type="text" class="form-control" id="direccion" name="direccion" required maxlength="80">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" name="accion" value="guardar" class="btn-solid theme-primary" data-solo-nuevo>Guardar</button><button type="submit" name="accion" value="modificar" class="btn-solid theme-primary" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp">
    <jsp:param name="destino" value="clientes" />
  </jsp:include>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
