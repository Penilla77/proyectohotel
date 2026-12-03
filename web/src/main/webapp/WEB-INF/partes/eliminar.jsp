<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<dialog class="dialog" id="modalEliminar" aria-labelledby="tituloEliminar">
  <div class="dialog-header">
    <h1 class="dialog-title" id="tituloEliminar">Eliminar registro</h1>
    <button type="button" class="btn-close" data-bs-dismiss="dialog" aria-label="Cerrar"></button>
  </div>
  <div class="dialog-body"><p>¿Seguro que quieres eliminar el registro seleccionado? Esta acción no se puede deshacer.</p></div>
  <div class="dialog-footer">
    <form id="formEliminar" method="post" action="${param.destino}">
      <input type="hidden" name="_csrf" value="${csrf}">
      <input type="hidden" name="accion" value="eliminar">
      <input type="hidden" name="id" value="">
    </form>
    <button type="button" class="btn-outline theme-secondary" data-bs-dismiss="dialog">Cancelar</button>
    <button type="button" class="btn-solid theme-danger" id="confirmarEliminar">Eliminar</button>
  </div>
</dialog>
