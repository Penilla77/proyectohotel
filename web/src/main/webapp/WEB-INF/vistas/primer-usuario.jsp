<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Primer usuario" />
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
      <h1>Crea el primer usuario</h1>
      <p class="ayuda sub">Todavía no hay usuarios. Este será el administrador del sistema.</p>
      <form method="post" action="primer-usuario">
        <input type="hidden" name="_csrf" value="${csrf}">
        <div class="campo">
          <label for="nombre">Nombre</label>
          <div class="caja"><i class="bi bi-person-vcard" aria-hidden="true"></i><input type="text" id="nombre" name="nombre" required minlength="2" maxlength="80" autofocus autocomplete="name"></div>
        </div>
        <div class="campo">
          <label for="usuario">Usuario</label>
          <div class="caja"><i class="bi bi-at" aria-hidden="true"></i><input type="text" id="usuario" name="usuario" required pattern="[A-Za-z0-9._\-]{3,40}" maxlength="40" title="De 3 a 40 letras, números, punto, guion o guion bajo." autocomplete="username"></div>
        </div>
        <div class="campo">
          <label for="clave">Clave</label>
          <div class="caja"><i class="bi bi-lock" aria-hidden="true"></i><input type="password" id="clave" name="clave" required minlength="10" maxlength="128" autocomplete="new-password"><button type="button" class="ver" aria-label="Mostrar clave"><i class="bi bi-eye"></i></button></div>
        </div>
        <div class="campo">
          <label for="repetida">Repite la clave</label>
          <div class="caja"><i class="bi bi-shield-lock" aria-hidden="true"></i><input type="password" id="repetida" name="repetida" required minlength="10" maxlength="128" autocomplete="new-password"></div>
        </div>
        <button class="boton" type="submit">Crear usuario</button>
      </form>
      <hr>
      <ul class="requisitos" data-requisitos aria-live="polite"></ul>
    </div>
  </main>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
