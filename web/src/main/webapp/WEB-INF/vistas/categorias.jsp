<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Categorías" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="categorias" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Productos</div>
            <h1 class="h2 mb-0">Categorías</h1>
            <p class="fg-2 mb-0">Clasificación de los productos</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nueva categoría</button></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Categorías</h2>
              <div class="fg-2 small">Elige una fila para ver y editar sus datos.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formCategoria">
              <thead>
                <tr><th scope="col">Código</th><th scope="col">Detalle</th></tr>
              </thead>
              <tbody>
                <c:forEach var="c" items="${categorias}">
                  <c:choose>
                    <c:when test="${c.codCategoria == codHabitacion}">
                      <tr data-fill="<c:out value='${Datos.categoriaJson(c)}'/>" data-protegido="1" data-motivo="La categoría Habitación se usa para cobrar el alojamiento y no se puede modificar ni eliminar." tabindex="0"><td>${c.codCategoria}</td><td><c:out value="${c.detalle}"/> <i class="bi bi-lock bloqueado ms-1" aria-hidden="true"></i><span class="visually-hidden">(protegida)</span></td></tr>
                    </c:when>
                    <c:otherwise>
                      <tr data-fill="<c:out value='${Datos.categoriaJson(c)}'/>" tabindex="0"><td>${c.codCategoria}</td><td><c:out value="${c.detalle}"/></td></tr>
                    </c:otherwise>
                  </c:choose>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formCategoria" data-titulo-nuevo="Nueva categoría" data-titulo-editar="Editar categoría">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nueva categoría</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formCategoria" method="post" action="categorias" data-bs-validate novalidate>
        <input type="hidden" name="_csrf" value="${csrf}">
        <input type="hidden" name="id" value="">
        <div class="form-field g-col-12 sm:g-col-12">
          <label class="form-label" for="detalle">Detalle *</label>
          <input type="text" class="form-control" id="detalle" name="detalle" required maxlength="30" autocomplete="off">
          <div class="invalid-feedback">Escribe el nombre de la categoría (máximo 30 caracteres).</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" name="accion" value="guardar" class="btn-solid theme-primary" data-solo-nuevo>Guardar</button><button type="submit" name="accion" value="modificar" class="btn-solid theme-primary" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp">
    <jsp:param name="destino" value="categorias" />
  </jsp:include>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
