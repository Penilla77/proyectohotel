<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Error" />
  </jsp:include>
</head>
<body class="pagina-acceso">
  <main class="doble" id="contenido">
    <div class="lado">
      <jsp:include page="/WEB-INF/partes/marca.jsp" />
      <p class="lema">Tu estadía, a un clic</p>
      <jsp:include page="/WEB-INF/partes/glifo.jsp"><jsp:param name="clase" value="fondo-marca" /></jsp:include>
    </div>
    <div class="formulario">
      <h1>Algo salió mal</h1>
      <div class="alerta" role="alert">
        <c:choose>
          <c:when test="${not empty mensaje}"><c:out value="${mensaje}"/></c:when>
          <c:when test="${pageContext.errorData.statusCode == 403}">No tienes permiso para abrir esta página, o el formulario caducó. Vuelve a cargarla e inténtalo de nuevo.</c:when>
          <c:when test="${pageContext.errorData.statusCode == 404}">La página que buscas no existe.</c:when>
          <c:otherwise>No se pudo completar la operación.</c:otherwise>
        </c:choose>
      </div>
      <a class="boton enlace" href="${pageContext.request.contextPath}/panel">Volver al inicio</a>
    </div>
  </main>
</body>
</html>
