<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<a class="saltar visually-hidden-focusable" href="#contenido">Saltar al contenido</a>

<header class="navbar sticky-top md:flex-nowrap p-0 shadow" data-bs-theme="dark">
  <a class="navbar-brand md:col-3 lg:col-2 me-0 px-3 fs-md fg-white" href="${sessionScope.usuario.cliente ? 'mi-cuenta' : 'panel'}"><jsp:include page="/WEB-INF/partes/marca.jsp" /></a>
  <form class="d-flex align-items-center gap-3 ms-auto px-3" method="post" action="salir">
    <span class="fg-white small"><i class="bi bi-person-circle me-1" aria-hidden="true"></i><c:out value="${sessionScope.usuario.nombre}"/> <span class="opacity-75">· <c:out value="${sessionScope.usuario.nombreRol}"/></span></span>
    <input type="hidden" name="_csrf" value="${csrf}">
    <button class="btn-outline theme-secondary btn-sm" type="submit"><i class="bi bi-box-arrow-right me-1" aria-hidden="true"></i>Salir</button>
  </form>
  <ul class="navbar-nav flex-row md:d-none">
    <li class="nav-item text-nowrap">
      <button class="nav-link px-3 fg-white" type="button" data-bs-toggle="drawer" data-bs-target="#sidebarMenu" aria-controls="sidebarMenu" aria-expanded="false" aria-label="Abrir menú">
        <i class="bi bi-list fs-4" aria-hidden="true"></i>
      </button>
    </li>
  </ul>
</header>
