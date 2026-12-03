<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Ingresar" />
  </jsp:include>
</head>
<body>
  <main class="acceso mx-auto px-3 py-5" id="contenido">
    <h1 class="h3 mb-1"><i class="bi bi-building me-2" aria-hidden="true"></i>Hotel</h1>
    <p class="fg-2">Ingresa con tu usuario y clave</p>
    <div class="card">
      <div class="card-body">
        <form class="grid gap-3" method="post" action="login" data-bs-validate novalidate>
          <input type="hidden" name="_csrf" value="${csrf}">
          <div class="form-field g-col-12">
            <label class="form-label" for="usuario">Usuario</label>
            <input type="text" class="form-control" id="usuario" name="usuario" required maxlength="40" autocomplete="username" autofocus>
            <div class="invalid-feedback">Escribe tu usuario.</div>
          </div>
          <div class="form-field g-col-12">
            <label class="form-label" for="clave">Clave</label>
            <input type="password" class="form-control" id="clave" name="clave" required maxlength="128" autocomplete="current-password">
            <div class="invalid-feedback">Escribe tu clave.</div>
          </div>
          <div class="g-col-12">
            <button type="submit" class="btn-solid theme-primary w-100"><i class="bi bi-box-arrow-in-right me-1" aria-hidden="true"></i>Ingresar</button>
          </div>
        </form>
      </div>
    </div>
  </main>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
