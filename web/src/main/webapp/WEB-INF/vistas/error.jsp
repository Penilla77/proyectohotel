<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Error" />
  </jsp:include>
</head>
<body>
  <main class="acceso mx-auto px-3 py-5" id="contenido">
    <h1 class="h3 mb-3">Algo salió mal</h1>
    <div class="alert theme-danger" role="alert">
      <c:choose>
        <c:when test="${not empty mensaje}"><c:out value="${mensaje}"/></c:when>
        <c:when test="${pageContext.errorData.statusCode == 403}">Formulario no válido. Vuelve a cargar la página e inténtalo de nuevo.</c:when>
        <c:when test="${pageContext.errorData.statusCode == 404}">La página que buscas no existe.</c:when>
        <c:otherwise>No se pudo completar la operación.</c:otherwise>
      </c:choose>
    </div>
    <a class="btn-solid theme-primary" href="${pageContext.request.contextPath}/panel">Volver al panel</a>
  </main>
</body>
</html>
