# Hotel Cañaveral, web (JSP + Bootstrap 6)

Las pantallas del hotel en JSP, conectadas a la base de datos MySQL `hotel`, con inicio de sesión. Usa las mismas clases de `../src/mundo` que la aplicación de escritorio (`Operaciones*`, `Hotel`, `Reportes`), así que las reglas del hotel son las mismas.

## Antes de correrlo

1. Encender **MySQL** en XAMPP (el mismo `hotel` de la aplicación de escritorio: usuario `root`, sin clave, puerto 3306; está en `src/mundo/ConexionBD.java`).
2. La base necesita la tabla `usuario` (con las columnas `rol` e `idCliente`):
   - Si todavía no tienes la base `hotel`: `mysql -uroot --default-character-set=utf8mb4 < sql/hotel.sql` (ya la trae).
   - Si ya la tienes (con datos): `mysql -uroot --default-character-set=utf8mb4 hotel < sql/usuario.sql`. Crea la tabla o le agrega las columnas nuevas, y no toca lo demás. Los usuarios que ya existían quedan como administradores. Se puede correr varias veces.

## Cómo correrlo (NetBeans + Apache Tomcat 11)

1. Descargar Tomcat 11 (https://tomcat.apache.org/download-11.cgi) y extraerlo en una carpeta fija.
2. En NetBeans: **Tools > Servers > Add Server > Apache Tomcat or TomEE**, elegir esa carpeta y poner un usuario y contraseña (con "Create user if it does not exist" marcado). Si NetBeans pide activar Java Web, aceptar.
3. **File > Open Project** y abrir esta carpeta (`web`). La primera vez Maven descarga las librerías (necesita internet).
4. Clic derecho en el proyecto > **Run**. Si pregunta por el servidor, elegir Tomcat.

Queda en http://localhost:8080/hotel/

- Si la ventana de **Run** no muestra ningún servidor, elegirlo en **File > Project Properties > Run > Server**.
- Si dice que el puerto 8080 está en uso, detener el Tomcat de XAMPP (u otro programa que use ese puerto).

## Inicio de sesión y tipos de usuario

- La primera vez que se abre (la tabla `usuario` vacía) pide **crear el primer usuario**: nombre, usuario y clave (mínimo 8 caracteres). Ese primer usuario es **administrador**. Esa pantalla solo funciona mientras no haya usuarios.
- Hay tres tipos de usuario (`hotelweb/Rol.java`). Cada uno solo entra a lo suyo (`hotelweb/FiltroSesion.java`):

| Tipo | Qué puede hacer |
|---|---|
| Administrador | Todo, incluida la pantalla **Usuarios** (crear, editar, cambiar clave, desactivar). |
| Empleado | Todo el hotel (recepción, productos, ventas, reportes), menos la pantalla de usuarios. |
| Cliente | Solo `/mi-cuenta`: ve sus reservas, su cuenta abierta y sus gastos con la factura. No modifica nada. |

- Un usuario **cliente** va ligado a una ficha de la tabla `cliente` (se elige al crearlo) y un cliente solo puede tener un usuario. Lo que ve sale siempre del usuario de la sesión, nunca de un parámetro de la página.
- El tipo y el estado se revisan en cada página: si un administrador desactiva o cambia de tipo a alguien, se nota en su siguiente clic. Un administrador no puede quitarse su propio tipo ni desactivarse, así que siempre queda al menos uno.
- Las claves se guardan con **scrypt** (`hotelweb/Clave.java`, con Bouncy Castle): N=65536, r=8, p=2, sal aleatoria de 16 bytes. En la base queda `scrypt$N$r$p$sal$hash`, nunca la clave.
- Otras protecciones: la sesión cambia al ingresar, cookie `HttpOnly` y `SameSite=Lax`, token CSRF en todos los formularios, bloqueo de 5 minutos después de 5 intentos fallidos, y cabeceras de seguridad.
- Los productos nuevos guardan el `idUsuario` de quien los creó.

## Estructura

```
pom.xml                          proyecto Maven web (genera hotel.war); compila src/mundo junto con hotelweb
src/main/java/hotelweb/          servlets (uno por página), filtros, Rol, Clave (scrypt) y ayudas
src/main/webapp/
  META-INF/context.xml           ruta /hotel y cookies SameSite
  WEB-INF/web.xml                UTF-8, filtros, sesión y páginas de error
  WEB-INF/vistas/                las páginas JSP (solo se abren a través de su servlet)
  WEB-INF/partes/                partes que se repiten (jsp:include)
    head.jsp, barra.jsp, menu.jsp, eliminar.jsp, pie.jsp
  assets/                        estilo.css y app.js
```

## Cómo funciona una página

Cada página es un servlet (`ClientesServlet`, `VentasServlet`...). `GET` trae los datos con las clases `Operaciones*` y abre su JSP; `POST` valida igual que el formulario de escritorio, guarda y vuelve a la página con un aviso. Los include de las páginas son:

```jsp
<jsp:include page="/WEB-INF/partes/menu.jsp">
  <jsp:param name="activo" value="clientes" />
</jsp:include>
```

Para cambiar una opción del menú basta con editar `menu.jsp`.
