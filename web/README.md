# Hotel web (JSP + Bootstrap 6)

Las pantallas del hotel en JSP. Todavía **no se conectan a la base de datos**: los datos que se ven son de ejemplo.

## Cómo correrlo (NetBeans + Apache Tomcat 11)

1. Descargar Tomcat 11 (https://tomcat.apache.org/download-11.cgi) y extraerlo en una carpeta fija.
2. En NetBeans: **Tools > Servers > Add Server > Apache Tomcat or TomEE**, elegir esa carpeta y poner un usuario y contraseña (con "Create user if it does not exist" marcado). Si NetBeans pide activar Java Web, aceptar.
3. **File > Open Project** y abrir esta carpeta (`web`).
4. Clic derecho en el proyecto > **Run**. Si pregunta por el servidor, elegir Tomcat.

Queda en http://localhost:8080/hotel/

- Si la ventana de **Run** no muestra ningún servidor, elegirlo en **File > Project Properties > Run > Server**.
- Si dice que el puerto 8080 está en uso, detener el Tomcat de XAMPP (u otro programa que use ese puerto).

Necesita internet porque Bootstrap se carga desde un CDN.

## Estructura

```
pom.xml                      proyecto Maven web (genera hotel.war)
src/main/webapp/
  index.jsp, clientes.jsp…   una página por pantalla
  META-INF/context.xml       ruta /hotel en Tomcat
  WEB-INF/web.xml            codificación UTF-8 y página de inicio
  WEB-INF/partes/            partes que se repiten
    head.jsp                 título, estilos y Bootstrap
    barra.jsp                barra superior
    menu.jsp                 menú lateral (marca la página actual)
    eliminar.jsp             confirmación para eliminar
    pie.jsp                  avisos y app.js
  assets/                    estilo.css y app.js
```

## Los include

Cada página arma su contenido con `jsp:include`. Por ejemplo, en `clientes.jsp`:

```jsp
<jsp:include page="/WEB-INF/partes/menu.jsp">
  <jsp:param name="activo" value="clientes" />
</jsp:include>
```

Para cambiar una opción del menú basta con editar `menu.jsp`.
