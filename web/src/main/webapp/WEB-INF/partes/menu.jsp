<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<div class="sidebar border border-end md:col-3 lg:col-2 p-0 bg-1" data-bs-theme="dark">
  <dialog class="md:drawer drawer-end bg-1" tabindex="-1" id="sidebarMenu" aria-labelledby="sidebarMenuLabel">
    <div class="drawer-header">
      <h5 class="drawer-title" id="sidebarMenuLabel">Hotel</h5>
      <button type="button" class="btn-close" data-bs-dismiss="drawer" data-bs-target="#sidebarMenu" aria-label="Cerrar"></button>
    </div>
    <nav class="drawer-body md:d-flex flex-column p-0 lg:pt-3 overflow-y-auto" aria-label="Menú principal">
      <h6 class="sidebar-heading px-3 mt-2 mb-1 fg-2 text-uppercase"><span>Inicio</span></h6>
      <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'index' ? 'active' : ''}" ${param.activo == 'index' ? 'aria-current="page"' : ''} href="index.jsp"><i class="bi bi-house" aria-hidden="true"></i>Panel</a></li>
      </ul>
      <h6 class="sidebar-heading px-3 mt-4 mb-1 fg-2 text-uppercase"><span>Recepción</span></h6>
      <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'clientes' ? 'active' : ''}" ${param.activo == 'clientes' ? 'aria-current="page"' : ''} href="clientes.jsp"><i class="bi bi-people" aria-hidden="true"></i>Clientes</a></li>
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'habitaciones' ? 'active' : ''}" ${param.activo == 'habitaciones' ? 'aria-current="page"' : ''} href="habitaciones.jsp"><i class="bi bi-door-closed" aria-hidden="true"></i>Habitaciones</a></li>
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'reservas' ? 'active' : ''}" ${param.activo == 'reservas' ? 'aria-current="page"' : ''} href="reservas.jsp"><i class="bi bi-calendar-event" aria-hidden="true"></i>Reservas</a></li>
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'checkin' ? 'active' : ''}" ${param.activo == 'checkin' ? 'aria-current="page"' : ''} href="checkin.jsp"><i class="bi bi-box-arrow-in-right" aria-hidden="true"></i>Check-in</a></li>
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'cuentas' ? 'active' : ''}" ${param.activo == 'cuentas' ? 'aria-current="page"' : ''} href="cuentas.jsp"><i class="bi bi-cash-stack" aria-hidden="true"></i>Cuentas y checkout</a></li>
      </ul>
      <h6 class="sidebar-heading px-3 mt-4 mb-1 fg-2 text-uppercase"><span>Productos</span></h6>
      <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'categorias' ? 'active' : ''}" ${param.activo == 'categorias' ? 'aria-current="page"' : ''} href="categorias.jsp"><i class="bi bi-tags" aria-hidden="true"></i>Categorías</a></li>
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'productos' ? 'active' : ''}" ${param.activo == 'productos' ? 'aria-current="page"' : ''} href="productos.jsp"><i class="bi bi-box-seam" aria-hidden="true"></i>Productos</a></li>
      </ul>
      <h6 class="sidebar-heading px-3 mt-4 mb-1 fg-2 text-uppercase"><span>Ventas</span></h6>
      <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'ventas' ? 'active' : ''}" ${param.activo == 'ventas' ? 'aria-current="page"' : ''} href="ventas.jsp"><i class="bi bi-cart" aria-hidden="true"></i>Ventas</a></li>
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'facturas' ? 'active' : ''}" ${param.activo == 'facturas' ? 'aria-current="page"' : ''} href="facturas.jsp"><i class="bi bi-receipt" aria-hidden="true"></i>Historial de facturas</a></li>
      </ul>
      <h6 class="sidebar-heading px-3 mt-4 mb-1 fg-2 text-uppercase"><span>Análisis</span></h6>
      <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link d-flex align-items-center gap-2 ${param.activo == 'reportes' ? 'active' : ''}" ${param.activo == 'reportes' ? 'aria-current="page"' : ''} href="reportes.jsp"><i class="bi bi-bar-chart" aria-hidden="true"></i>Reportes</a></li>
      </ul>
    </nav>
  </dialog>
</div>
