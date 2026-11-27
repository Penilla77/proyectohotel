<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
                <tr data-fill="{&quot;codigo&quot;: &quot;P001&quot;, &quot;descripcion&quot;: &quot;Agua 600 ml&quot;, &quot;categoria&quot;: &quot;1&quot;, &quot;compra&quot;: 1200, &quot;venta&quot;: 2500, &quot;iva&quot;: &quot;0&quot;, &quot;existencia&quot;: 74, &quot;vencimiento&quot;: &quot;2027-09-08&quot;}" tabindex="0"><td>1</td><td>P001</td><td>Agua 600 ml</td><td>Bebidas</td><td class="num">$ 1.200</td><td class="num">$ 2.500</td><td>Exento</td><td class="num">74</td><td>2027-09-08</td></tr>
                <tr data-fill="{&quot;codigo&quot;: &quot;P002&quot;, &quot;descripcion&quot;: &quot;Gaseosa 400 ml&quot;, &quot;categoria&quot;: &quot;1&quot;, &quot;compra&quot;: 1800, &quot;venta&quot;: 3500, &quot;iva&quot;: &quot;19&quot;, &quot;existencia&quot;: 59, &quot;vencimiento&quot;: &quot;2027-05-11&quot;}" tabindex="0"><td>2</td><td>P002</td><td>Gaseosa 400 ml</td><td>Bebidas</td><td class="num">$ 1.800</td><td class="num">$ 3.500</td><td>19%</td><td class="num">59</td><td>2027-05-11</td></tr>
                <tr data-fill="{&quot;codigo&quot;: &quot;P003&quot;, &quot;descripcion&quot;: &quot;Papas fritas&quot;, &quot;categoria&quot;: &quot;2&quot;, &quot;compra&quot;: 1500, &quot;venta&quot;: 3000, &quot;iva&quot;: &quot;19&quot;, &quot;existencia&quot;: 43, &quot;vencimiento&quot;: &quot;2027-03-12&quot;}" tabindex="0"><td>3</td><td>P003</td><td>Papas fritas</td><td>Snacks</td><td class="num">$ 1.500</td><td class="num">$ 3.000</td><td>19%</td><td class="num">43</td><td>2027-03-12</td></tr>
                <tr data-fill="{&quot;codigo&quot;: &quot;P004&quot;, &quot;descripcion&quot;: &quot;Chocolatina&quot;, &quot;categoria&quot;: &quot;2&quot;, &quot;compra&quot;: 1000, &quot;venta&quot;: 2200, &quot;iva&quot;: &quot;19&quot;, &quot;existencia&quot;: 48, &quot;vencimiento&quot;: &quot;2027-05-31&quot;}" tabindex="0"><td>4</td><td>P004</td><td>Chocolatina</td><td>Snacks</td><td class="num">$ 1.000</td><td class="num">$ 2.200</td><td>19%</td><td class="num">48</td><td>2027-05-31</td></tr>
                <tr data-fill="{&quot;codigo&quot;: &quot;P005&quot;, &quot;descripcion&quot;: &quot;Jabón de baño&quot;, &quot;categoria&quot;: &quot;3&quot;, &quot;compra&quot;: 900, &quot;venta&quot;: 2000, &quot;iva&quot;: &quot;19&quot;, &quot;existencia&quot;: 30, &quot;vencimiento&quot;: &quot;2028-10-12&quot;}" tabindex="0"><td>5</td><td>P005</td><td>Jabón de baño</td><td>Aseo</td><td class="num">$ 900</td><td class="num">$ 2.000</td><td>19%</td><td class="num">30</td><td>2028-10-12</td></tr>
                <tr data-fill="{&quot;codigo&quot;: &quot;P006&quot;, &quot;descripcion&quot;: &quot;Cerveza nacional&quot;, &quot;categoria&quot;: &quot;4&quot;, &quot;compra&quot;: 2200, &quot;venta&quot;: 5000, &quot;iva&quot;: &quot;5&quot;, &quot;existencia&quot;: 34, &quot;vencimiento&quot;: &quot;2027-07-10&quot;}" tabindex="0"><td>6</td><td>P006</td><td>Cerveza nacional</td><td>Licores</td><td class="num">$ 2.200</td><td class="num">$ 5.000</td><td>5%</td><td class="num">34</td><td>2027-07-10</td></tr>
                <tr data-protegido="1" data-motivo="Producto de alojamiento: el checkout lo usa para cobrar las noches. No se elimina ni se mueve de categoría." tabindex="0"><td>7</td><td>HAB</td><td>Habitación (noches) <i class="bi bi-lock bloqueado ms-1" aria-hidden="true"></i><span class="visually-hidden">(protegido)</span></td><td>Habitación</td><td class="num">-</td><td class="num">-</td><td>19%</td><td class="num">-</td><td>-</td></tr>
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
      <form class="grid gap-4" id="formProducto" data-bs-validate novalidate>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="codigo">Código *</label>
          <input type="text" class="form-control" id="codigo" name="codigo" required maxlength="20" autocomplete="off">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="descripcion">Descripción *</label>
          <input type="text" class="form-control" id="descripcion" name="descripcion" required maxlength="100">
          <div class="invalid-feedback">Este campo es obligatorio.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="categoria">Categoría *</label>
          <select class="form-control" id="categoria" name="categoria" required>
            <option value="">Elige…</option>
            <option value="1">Bebidas</option>
            <option value="2">Snacks</option>
            <option value="3">Aseo</option>
            <option value="4">Licores</option>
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
          <input type="number" class="form-control" id="compra" name="compra" required min="1" step="1">
          <div class="invalid-feedback">Escribe un precio mayor a 0.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="venta">Precio de venta *</label>
          <input type="number" class="form-control" id="venta" name="venta" required min="1" step="1">
          <div class="invalid-feedback">Escribe un precio mayor a 0 (no menor al de compra).</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="existencia">Existencia *</label>
          <input type="number" class="form-control" id="existencia" name="existencia" required min="0" step="1">
          <div class="invalid-feedback">Escribe la cantidad en inventario.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="vencimiento">Vencimiento *</label>
          <input type="date" class="form-control" id="vencimiento" name="vencimiento" required >
          <div class="invalid-feedback">Elige una fecha futura.</div>
        </div>
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" class="btn-solid theme-primary" data-accion="guardar" data-solo-nuevo>Guardar</button><button type="submit" class="btn-solid theme-primary" data-accion="modificar" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp" />
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
