<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Productos" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="productos" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Productos</div>
            <h1 class="h2 mb-0">Productos</h1>
            <p class="fg-2 mb-0">Inventario, precios e IVA</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"><button type="button" class="btn-solid theme-primary" data-nuevo><i class="bi bi-plus-lg me-1" aria-hidden="true"></i>Nuevo producto</button></div>
        </div>
        <div class="card mb-4">
          <div class="card-header d-flex flex-row flex-wrap gap-3 justify-content-between align-items-center">
            <div>
              <h2 class="h5 mb-0">Productos</h2>
              <div class="fg-2 small">Elige una fila para ver y editar sus datos.</div>
            </div>
            <input type="search" class="form-control w-auto" placeholder="Buscar…" data-filtro="#tabla" aria-label="Buscar en la tabla">
          </div>
          <div class="table-responsive tabla-scroll">
            <table class="table align-middle text-nowrap table-hover table-seleccionable " id="tabla" data-form="#formProducto">
              <thead>
                <tr><th scope="col">Id</th><th scope="col">Código</th><th scope="col">Descripción</th><th scope="col">Categoría</th><th scope="col" class="num">Compra</th><th scope="col" class="num">Venta</th><th scope="col">IVA</th><th scope="col" class="num">Existencia</th><th scope="col">Vencimiento</th></tr>
              </thead>
              <tbody>
                <c:forEach var="p" items="${productos}">
                  <tr data-fill="<c:out value='${Datos.productoJson(p)}'/>" tabindex="0"><td>${p.idProducto}</td><td><c:out value="${p.codigo}"/></td><td><c:out value="${p.descripcion}"/><c:if test="${p.codcategoria == codHabitacion}"> <i class="bi bi-lock bloqueado ms-1" aria-hidden="true"></i><span class="visually-hidden">(protegido)</span></c:if></td><td><c:out value="${nombresCategoria[p.codcategoria]}"/></td><td class="num">${Datos.dinero(p.precioCompra)}</td><td class="num">${Datos.dinero(p.precioVenta)}</td><td>${Datos.iva(p.iva)}</td><td class="num">${p.existencia}</td><td>${p.vencimiento}</td></tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  </div>

  <dialog class="drawer drawer-end panel-form" tabindex="-1" id="panelForm" aria-labelledby="tituloPanelForm" data-form="#formProducto" data-titulo-nuevo="Nuevo producto" data-titulo-editar="Editar producto">
    <div class="drawer-header">
      <h2 class="drawer-title" id="tituloPanelForm">Nuevo producto</h2>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" aria-label="Cerrar"></button>
    </div>
    <div class="drawer-body">
      <form class="grid gap-4" id="formProducto" method="post" action="productos" data-bs-validate novalidate>
        <input type="hidden" name="_csrf" value="${csrf}">
        <input type="hidden" name="id" value="">
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="codigo">Código *</label>
          <input type="text" class="form-control" id="codigo" name="codigo" required maxlength="10" autocomplete="off">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="descripcion">Descripción *</label>
          <input type="text" class="form-control" id="descripcion" name="descripcion" required maxlength="40">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="categoria">Categoría *</label>
          <select class="form-control" id="categoria" name="categoria" required>
            <option value="">Elige…</option>
            <c:forEach var="c" items="${categorias}">
              <option value="${c.codCategoria}"><c:out value="${c.detalle}"/></option>
            </c:forEach>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="iva">IVA *</label>
          <select class="form-control" id="iva" name="iva" required>
            <option value="0">Exento</option>
            <option value="5">5%</option>
            <option value="19">19%</option>
          </select>
          <div class="invalid-feedback">Elige una opción.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="compra">Precio de compra *</label>
          <input type="number" class="form-control" id="compra" name="compra" required min="0" max="999999999" step="1">
          <div class="invalid-feedback">Escribe un precio mayor a 0.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="venta">Precio de venta *</label>
          <input type="number" class="form-control" id="venta" name="venta" required min="0" max="999999999" step="1">
          <div class="invalid-feedback">Escribe un precio mayor a 0 (no menor al de compra).</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="existencia">Existencia *</label>
          <input type="number" class="form-control" id="existencia" name="existencia" required min="0" max="999999" step="1">
          <div class="invalid-feedback">Escribe la cantidad en inventario.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="vencimiento">Vencimiento *</label>
          <input type="date" class="form-control" id="vencimiento" name="vencimiento" required>
          <div class="invalid-feedback">Elige una fecha futura.</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" name="accion" value="guardar" class="btn-solid theme-primary" data-solo-nuevo>Guardar</button><button type="submit" name="accion" value="modificar" class="btn-solid theme-primary" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp">
    <jsp:param name="destino" value="productos" />
  </jsp:include>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
