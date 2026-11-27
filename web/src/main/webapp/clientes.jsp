<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
                <tr data-fill="{&quot;nombre&quot;: &quot;Laura&quot;, &quot;apellido&quot;: &quot;Martínez&quot;, &quot;documento&quot;: &quot;52345678&quot;, &quot;correo&quot;: &quot;laura.martinez@correo.com&quot;, &quot;telefono&quot;: &quot;3001234567&quot;, &quot;direccion&quot;: &quot;Calle 10 #5-20, Cúcuta&quot;, &quot;sexo&quot;: &quot;Femenino&quot;}" tabindex="0"><td>1</td><td>Laura</td><td>Martínez</td><td>52345678</td><td>laura.martinez@correo.com</td><td>3001234567</td><td>Calle 10 #5-20, Cúcuta</td><td>Femenino</td></tr>
                <tr data-fill="{&quot;nombre&quot;: &quot;Carlos&quot;, &quot;apellido&quot;: &quot;Rojas&quot;, &quot;documento&quot;: &quot;88123456&quot;, &quot;correo&quot;: &quot;carlos.rojas@correo.com&quot;, &quot;telefono&quot;: &quot;3109876543&quot;, &quot;direccion&quot;: &quot;Av. 4 #12-30, Cúcuta&quot;, &quot;sexo&quot;: &quot;Masculino&quot;}" tabindex="0"><td>2</td><td>Carlos</td><td>Rojas</td><td>88123456</td><td>carlos.rojas@correo.com</td><td>3109876543</td><td>Av. 4 #12-30, Cúcuta</td><td>Masculino</td></tr>
                <tr data-fill="{&quot;nombre&quot;: &quot;Andrea&quot;, &quot;apellido&quot;: &quot;Gómez&quot;, &quot;documento&quot;: &quot;60234891&quot;, &quot;correo&quot;: &quot;andrea.gomez@correo.com&quot;, &quot;telefono&quot;: &quot;3157654321&quot;, &quot;direccion&quot;: &quot;Carrera 7 #8-15, Pamplona&quot;, &quot;sexo&quot;: &quot;Femenino&quot;}" tabindex="0"><td>3</td><td>Andrea</td><td>Gómez</td><td>60234891</td><td>andrea.gomez@correo.com</td><td>3157654321</td><td>Carrera 7 #8-15, Pamplona</td><td>Femenino</td></tr>
                <tr data-fill="{&quot;nombre&quot;: &quot;Julián&quot;, &quot;apellido&quot;: &quot;Pabón&quot;, &quot;documento&quot;: &quot;13456789&quot;, &quot;correo&quot;: &quot;julian.pabon@correo.com&quot;, &quot;telefono&quot;: &quot;3201112233&quot;, &quot;direccion&quot;: &quot;Calle 3 #2-10, Ocaña&quot;, &quot;sexo&quot;: &quot;Masculino&quot;}" tabindex="0"><td>4</td><td>Julián</td><td>Pabón</td><td>13456789</td><td>julian.pabon@correo.com</td><td>3201112233</td><td>Calle 3 #2-10, Ocaña</td><td>Masculino</td></tr>
                <tr data-fill="{&quot;nombre&quot;: &quot;Sofía&quot;, &quot;apellido&quot;: &quot;Contreras&quot;, &quot;documento&quot;: &quot;37890123&quot;, &quot;correo&quot;: &quot;sofia.contreras@correo.com&quot;, &quot;telefono&quot;: &quot;3014445566&quot;, &quot;direccion&quot;: &quot;Av. 0 #20-45, Cúcuta&quot;, &quot;sexo&quot;: &quot;Femenino&quot;}" tabindex="0"><td>5</td><td>Sofía</td><td>Contreras</td><td>37890123</td><td>sofia.contreras@correo.com</td><td>3014445566</td><td>Av. 0 #20-45, Cúcuta</td><td>Femenino</td></tr>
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
      <form class="grid gap-4" id="formCliente" data-bs-validate novalidate>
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
          <input type="text" class="form-control" id="documento" name="documento" required inputmode="numeric" pattern="[0-9]{5,10}" maxlength="10">
          <div class="invalid-feedback">Solo números, entre 5 y 10 dígitos.</div>
        </div>
        <div class="form-field g-col-12 sm:g-col-6">
          <label class="form-label" for="correo">Correo *</label>
          <input type="email" class="form-control" id="correo" name="correo" required >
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
        <div class="g-col-12 d-flex flex-wrap gap-2 justify-content-between pt-2"><button type="button" class="btn-outline theme-danger" data-eliminar data-solo-edicion hidden><i class="bi bi-trash me-1" aria-hidden="true"></i>Eliminar</button><span class="d-flex gap-2 ms-auto"><button type="button" class="btn-outline theme-secondary" data-bs-dismiss="drawer">Cancelar</button><button type="submit" class="btn-solid theme-primary" data-accion="guardar" data-solo-nuevo>Guardar</button><button type="submit" class="btn-solid theme-primary" data-accion="modificar" data-solo-edicion hidden>Guardar cambios</button></span></div>
      </form>
    </div>
  </dialog>
  <jsp:include page="/WEB-INF/partes/eliminar.jsp" />
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
