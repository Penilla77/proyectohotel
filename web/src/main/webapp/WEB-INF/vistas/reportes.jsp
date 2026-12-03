<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="hotelweb.Datos" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Reportes" />
  </jsp:include>
</head>
<body>
  <jsp:include page="/WEB-INF/partes/barra.jsp" />

  <div class="container-fluid">
    <div class="row">
      <jsp:include page="/WEB-INF/partes/menu.jsp">
        <jsp:param name="activo" value="reportes" />
      </jsp:include>

      <main class="md:col-9 sm:ms-auto lg:col-10 md:px-4" id="contenido" tabindex="-1">
        <div class="d-flex justify-content-between flex-wrap md:flex-nowrap align-items-center pt-4 pb-3 mb-4 border-bottom">
          <div>
            <div class="fg-2 small text-uppercase">Análisis</div>
            <h1 class="h2 mb-0">Reportes</h1>
            <p class="fg-2 mb-0">Consultas del estado del hotel, las ventas y las facturas</p>
          </div>
          <div class="btn-toolbar mb-2 md:mb-0 gap-2"></div>
        </div>
        <div class="card mb-4">
          <div class="card-body">
            <div class="d-flex flex-wrap gap-3 align-items-end">
              <div class="form-field">
                <label class="form-label" for="selReporte">Reporte</label>
                <select class="form-control" id="selReporte">
                  <c:forEach var="r" items="${reportes}">
                    <option value="${r.numero}"<c:if test="${r.numero == repInicial}"> selected</c:if>><c:out value="${r.nombre}"/></option>
                  </c:forEach>
                </select>
              </div>
              <button type="button" class="btn-solid theme-primary" id="btnActualizar"><i class="bi bi-arrow-clockwise me-1" aria-hidden="true"></i>Actualizar</button>
            </div>
          </div>
        </div>
        <div class="card mb-4" aria-live="polite">
          <h2 class="visually-hidden">Resultado del reporte</h2>
          <c:forEach var="r" items="${reportes}">
            <div class="reporte" data-rep="${r.numero}"<c:if test="${r.numero != repInicial}"> hidden</c:if>>
              <div class="table-responsive">
                <table class="table align-middle text-nowrap" id="t${r.numero}">
                  <thead>
                    <tr><c:forEach var="columna" items="${r.columnas}" varStatus="k"><th scope="col"<c:if test="${r.numericas[k.index]}"> class="num"</c:if>><c:out value="${columna}"/></th></c:forEach></tr>
                  </thead>
                  <tbody>
                    <c:forEach var="fila" items="${r.filas}">
                      <tr><c:forEach var="celda" items="${fila}" varStatus="k"><td<c:if test="${r.numericas[k.index]}"> class="num"</c:if>><c:choose><c:when test="${r.numero == 0 && r.columnas[k.index] == 'Estado'}"><span class="badge badge-outline theme-${Datos.colorEstadoHabitacion(celda)}"><c:out value="${celda}"/></span></c:when><c:otherwise><c:out value="${celda}"/></c:otherwise></c:choose></td></c:forEach></tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
              <div class="card-footer fw-semibold"><c:out value="${r.resumen}"/></div>
            </div>
          </c:forEach>
        </div>
      </main>
    </div>
  </div>

  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
