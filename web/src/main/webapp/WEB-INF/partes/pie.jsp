<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<div class="toast-container position-fixed bottom-0 end-0 p-3" id="avisos" aria-live="polite"></div>
<c:if test="${not empty sessionScope.aviso}">
  <div hidden data-aviso data-tipo="<c:out value='${sessionScope.aviso.tipo}'/>"><c:out value="${sessionScope.aviso.texto}"/></div>
  <c:remove var="aviso" scope="session"/>
</c:if>
<script src="${pageContext.request.contextPath}/assets/js/app.js"></script>
