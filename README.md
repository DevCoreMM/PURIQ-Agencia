# Agencia — Sistema web de la Agencia de Viajes PURIQ

Aplicación **Java Web** de la Agencia de Viajes PURIQ (proyecto final del curso Desarrollo Web Integrado, UTP). En ella se consultan destinos y paquetes turísticos, se reserva y se simula el pago, y se envían consultas y reclamos. La agencia dispone de un panel para administrar usuarios, reservas, mensajes y reclamos.

La gestión de reservas se realiza a través del servicio RESTful **api-puriq** (Spring Boot), publicado en un repositorio aparte. Los demás módulos acceden a MySQL mediante el patrón DAO y JDBC.

## Tecnologías

| Capa | Tecnologías |
|---|---|
| Front-end | HTML5, CSS3, JavaScript, Bootstrap 5.3 |
| Back-end | Java 25, JSP, Servlets, patrón MVC, DAO, JDBC |
| Integración | Java HttpClient, Gson 2.14.0, Bearer Token |
| Seguridad | jBCrypt 0.4, filtro CSRF, sesiones con `changeSessionId()` |
| Base de datos | MySQL 8.0 (`puriq_db`), MySQL Connector/J 26.7 |
| Servidor e IDE | Apache Tomcat 9, Apache NetBeans |

## Estructura

```
database/       puriq_db.sql (estructura), puriq_datos_prueba.sql (datos de prueba)
src/java/
├── config/     Conexion, PruebaConexion
├── modelo/     Usuario, Reserva, Reclamo
├── dao/        UsuarioDAO, ReservaDAO, ReservaAdminDAO, ContactoDAO,
│               ContactoAdminDAO, ReclamoDAO, ReclamoAdminDAO, AdminDAO
├── servlets/   19 Servlets (login, registro, reservas, pagos, contacto,
│               reclamos y módulos administrativos)
├── api/        ReservaApiClient, PruebaApiClient
└── filtros/    CsrfFilter
web/
├── componentes/  header.jsp, footer.jsp (reutilizables)
├── pages/        destinos, paquetes, experiencias, nosotros, contacto, reclamos
├── paquetes/     páginas de cada paquete
├── reservas/     reserva.jsp, confirmacion.jsp
├── usuario/      login.jsp, registro.jsp, mi-cuenta.jsp
├── admin/        panel, usuarios, reservas, editar-reserva, contacto, reclamos
└── WEB-INF/views/editar-reserva.jsp (edición de reservas del cliente)
```

## Funcionalidades

| Perfil | Funcionalidades |
|---|---|
| Visitante | Consultar destinos y paquetes, registrarse, enviar mensajes de contacto, registrar reclamos |
| Cliente | Iniciar sesión, reservar, consultar, modificar y eliminar reservas pendientes, pago de demostración |
| Administrador | Panel con indicadores, gestión de usuarios, edición y eliminación de reservas pendientes, mensajes y reclamos |

### Operaciones que usan el servicio RESTful

| Servlet | Endpoint |
|---|---|
| `LoginServlet` | `POST /api/auth/token` |
| `LogoutServlet` | `POST /api/auth/logout` |
| `ReservaServlet` | `POST /api/reservas` |
| `MiCuentaServlet` | `GET /api/reservas` |
| `EditarReservaClienteServlet` | `GET /api/reservas/{id}` |
| `ActualizarReservaClienteServlet` | `PUT /api/reservas/{id}` |
| `EliminarReservaServlet` | `DELETE /api/reservas/{id}` |
| `EditarReservaServlet` (admin) | `PUT /api/reservas/admin/{id}` |
| `EliminarReservaAdminServlet` (admin) | `DELETE /api/reservas/{id}` |

## Ejecución local

**Requisitos:** JDK 25, Apache NetBeans, Apache Tomcat 9, MySQL 8.0 y el servicio **api-puriq** en ejecución.

1. **Base de datos.** En MySQL Workbench, ejecute `database/puriq_db.sql` y luego `database/puriq_datos_prueba.sql`, que crea estos usuarios:
   - `admin@puriq.com` / `Admin123*` (ADMIN)
   - `cliente@puriq.com` / `Cliente123*` (CLIENTE)
2. **Credenciales.** En `src/java/config/Conexion.java`, escriba el usuario y la contraseña de su MySQL (`USUARIO` y `CLAVE`).
3. **Librerías.** En NetBeans: clic derecho en el proyecto → **Properties → Libraries**. Verifique que estas tres librerías estén y que ninguna aparezca en rojo:
   - `lib/jbcrypt-0.4.jar`
   - `lib/mysql-connector-j-26.7.0.jar`
   - `gson-2.14.0.jar`

   > Nota: Gson se referencia desde una carpeta local del equipo de desarrollo. Para ejecutar el proyecto en otro equipo, descargue `gson-2.14.0.jar`, cópielo en `lib/` y agréguelo con **Add JAR/Folder**.
4. **Servidor.** En **Properties → Run**, seleccione Apache Tomcat 9.
5. **Iniciar la API.** Arranque primero **api-puriq** (puerto 8081). Si la API no responde, el inicio de sesión devuelve HTTP 503.
6. **Ejecutar.** **Clean and Build** y luego **Run**. La aplicación abre en `http://localhost:8080/Agencia/`.

## Seguridad

- Contraseñas cifradas con **BCrypt**. Consultas con `PreparedStatement`, para prevenir la inyección SQL.
- Renovación del identificador de sesión al iniciar sesión y control de acceso por rol (`usuarioRol`).
- `CsrfFilter` valida el token CSRF en 7 rutas: `ReservaServlet`, `ActualizarReservaClienteServlet`, `EliminarReservaServlet`, `PagoDemoServlet`, `EditarReservaServlet`, `EliminarReservaAdminServlet` y `LogoutServlet`. Si el token no es válido, responde 403.
- El Bearer Token de la API se guarda en la sesión del usuario y se revoca al cerrar sesión.

> ⚠️ No suba contraseñas reales al repositorio: deje `CLAVE` en `Conexion.java` con un valor de ejemplo.
