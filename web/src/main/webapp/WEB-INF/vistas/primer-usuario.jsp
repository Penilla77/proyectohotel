<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Primer usuario" />
  </jsp:include>
</head>
<body>
  <main class="acceso mx-auto px-3 py-5" id="contenido">
    <h1 class="h3 mb-1"><i class="bi bi-building me-2" aria-hidden="true"></i>Hotel</h1>
    <p class="fg-2">Todavía no hay usuarios. Crea el primero para entrar al sistema.</p>
    <div class="card">
      <div class="card-body">
        <form class="grid gap-3" method="post" action="primer-usuario" data-bs-validate novalidate>
          <input type="hidden" name="_csrf" value="${csrf}">
          <div class="form-field g-col-12">
            <label class="form-label" for="nombre">Nombre</label>
            <input type="text" class="form-control" id="nombre" name="nombre" required minlength="2" maxlength="80" autocomplete="name" autofocus>
            <div class="invalid-feedback">Escribe tu nombre.</div>
          </div>
          <div class="form-field g-col-12">
            <label class="form-label" for="usuario">Usuario</label>
            <input type="text" class="form-control" id="usuario" name="usuario" required pattern="[A-Za-z0-9._\-]{3,40}" maxlength="40" autocomplete="username">
            <div class="form-text">De 3 a 40 letras, números, punto, guion o guion bajo.</div>
            <div class="invalid-feedback">Usa de 3 a 40 letras, números, punto, guion o guion bajo.</div>
          </div>
          <div class="form-field g-col-12">
            <label class="form-label" for="clave">Clave</label>
            <input type="password" class="form-control" id="clave" name="clave" required minlength="8" maxlength="128" autocomplete="new-password">
            <div class="form-text">Mínimo 8 caracteres.</div>
            <div class="invalid-feedback">La clave debe tener al menos 8 caracteres.</div>
          </div>
          <div class="form-field g-col-12">
            <label class="form-label" for="repetida">Repite la clave</label>
            <input type="password" class="form-control" id="repetida" name="repetida" required minlength="8" maxlength="128" autocomplete="new-password">
            <div class="invalid-feedback">Repite la clave.</div>
          </div>
          <div class="g-col-12">
            <button type="submit" class="btn-solid theme-primary w-100">Crear usuario</button>
          </div>
        </form>
      </div>
    </div>
  </main>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
