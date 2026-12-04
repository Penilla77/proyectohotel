<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Usuarios" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="usuarios" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Administración</div>
            <h1 class="h2 mb-0">Usuarios</h1>
            <p class="fg-2 mb-0">Quién puede entrar al sistema y qué puede hacer</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nuevo usuario</button></div>
        </div>
        <div class="grid gap-3 mb-4">
          <div class="g-col-12 md:g-col-4"><div class="rol-nota rol-nota-admin"><strong>Administrador</strong> Hace todo, incluido crear y cambiar usuarios.</div></div>
          <div class="g-col-12 md:g-col-4"><div class="rol-nota rol-nota-empleado"><strong>Empleado</strong> Atiende el hotel: todo menos la pantalla de usuarios.</div></div>
          <div class="g-col-12 md:g-col-4"><div class="rol-nota rol-nota-cliente"><strong>Cliente</strong> Solo ve sus propias reservas y gastos. No puede modificar nada.</div></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Usuarios del sistema</h2>
              <div class="fg-2 small">Elige una fila para editarla. Un usuario desactivado ya no puede entrar.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formUsuario">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Usuario</th><th scope="col">Nombre</th><th scope="col">Tipo</th><th scope="col">Cliente</th><th scope="col">Estado</th><th scope="col">Creado</th></tr>
              </thead>
              <tbody>
                <c:forEach var="u" items="${usuarios}">
                  <tr data-fill="<c:out value='${Datos.usuarioJson(u)}'/>" tabindex="0"><td>${u.idUsuario}</td><td><c:out value="${u.usuario}"/></td><td><c:out value="${u.nombre}"/></td><td><span class="badge badge-outline theme-${u.rol == 'ADMIN' ? 'primary' : (u.rol == 'EMPLEADO' ? 'info' : 'secondary')}"><c:out value="${u.nombreRol}"/></span></td><td><c:out value="${u.nombreCliente}"/></td><td><span class="badge badge-outline theme-${u.activo ? 'success' : 'secondary'}">${u.activo ? 'Activo' : 'Desactivado'}</span></td><td>${Datos.fecha(u.creado)}</td></tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formUsuario" data-titulo-nuevo="Nuevo usuario" data-titulo-editar="Editar usuario">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nuevo usuario</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formUsuario" method="post" action="usuarios" data-bs-validate novalidate>
        <input type="hidden" name="_csrf" value="${csrf}">
        <input type="hidden" name="id" value="">
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="nombre">Nombre *</label>
          <input type="text" class="form-control" id="nombre" name="nombre" required minlength="2" maxlength="80" autocomplete="off">
          <div class="invalid-feedback">Escribe el nombre (mínimo 2 caracteres).</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="usuario">Usuario *</label>
          <input type="text" class="form-control" id="usuario" name="usuario" required pattern="[A-Za-z0-9._\-]{3,40}" maxlength="40" autocomplete="off">
          <div class="invalid-feedback">De 3 a 40 letras, números, punto, guion o guion bajo.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="rol">Tipo de usuario *</label>
          <select class="form-control" id="rol" name="rol" required>
            <option value="">Elige…</option>
            <option value="ADMIN">Administrador</option>
            <option value="EMPLEADO">Empleado</option>
            <option value="CLIENTE">Cliente</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="activo">Estado</label>
          <select class="form-control" id="activo" name="activo">
            <option value="1">Activo</option>
            <option value="0">Desactivado</option>
          </select>
        </div>
        <div class="form-field g-col-12" id="campoCliente" hidden>
          <label class="form-label" for="cliente">Cliente *</label>
          <select class="form-control" id="cliente" name="cliente">
            <option value="">Elige…</option>
            <c:forEach var="c" items="${clientes}">
              <option value="${c.id}"><c:out value="${c.nombre} ${c.apellido}"/> · ${c.documento}</option>
            </c:forEach>
          </select>
          <div class="form-text">Es el cliente cuyas reservas y gastos va a ver. Un cliente solo puede tener un usuario.</div>
          <div class="invalid-feedback">Elige el cliente.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="clave">Clave</label>
          <input type="password" class="form-control" id="clave" name="clave" minlength="10" maxlength="128" autocomplete="new-password">
          <div class="form-text" id="ayudaClave">Obligatoria en un usuario nuevo; al editar, déjala vacía para no cambiarla.</div>
          <ul class="requisitos" data-requisitos aria-live="polite"></ul>
          <div class="invalid-feedback">La clave no cumple los requisitos.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="repetida">Repite la clave</label>
          <input type="password" class="form-control" id="repetida" name="repetida" minlength="10" maxlength="128" autocomplete="new-password">
          <div class="invalid-feedback">Repite la clave.</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" name="accion" value="guardar" class="btn-solid theme-primary" data-solo-nuevo>Guardar</button><button type="submit" name="accion" value="modificar" class="btn-solid theme-primary" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
