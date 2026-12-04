<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es" data-bs-theme="light">
<head>
  <jsp:include page="/WEB-INF/partes/head.jsp">
    <jsp:param name="titulo" value="Ingresar" />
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
      <h1>Ingresa a tu cuenta</h1>
      <p class="ayuda sub">Usa el usuario y la clave que te dieron en recepción.</p>
      <form method="post" action="login">
        <input type="hidden" name="_csrf" value="${csrf}">
        <div class="campo">
          <label for="usuario">Usuario</label>
          <div class="caja"><i class="bi bi-person" aria-hidden="true"></i><input type="text" id="usuario" name="usuario" required maxlength="40" autofocus autocomplete="username"></div>
        </div>
        <div class="campo">
          <label for="clave">Clave</label>
          <div class="caja"><i class="bi bi-lock" aria-hidden="true"></i><input type="password" id="clave" name="clave" required maxlength="128" autocomplete="current-password"><button type="button" class="ver" aria-label="Mostrar clave"><i class="bi bi-eye"></i></button></div>
        </div>
        <button class="boton" type="submit">Ingresar</button>
      </form>
      <hr>
      <p class="ayuda">¿No tienes usuario? Pídelo en recepción.</p>
    </div>
  </main>
  <jsp:include page="/WEB-INF/partes/pie.jsp" />
</body>
</html>
