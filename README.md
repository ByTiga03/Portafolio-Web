# Portafolio de Fernando Arias

Aplicación web de portafolio construida con Jakarta EE 11, JSP/JSTL y Maven. Se empaqueta como WAR para Apache Tomcat 11 y usa JDBC con MySQL Connector/J para conectarse a TiDB Cloud.

## Requisitos

- JDK 17 o superior
- Maven 3.9 o superior
- Apache Tomcat 11
- Una base de datos TiDB Cloud compatible con MySQL

## Configuración

La conexión a la base de datos se configura fuera del repositorio mediante variables de entorno o propiedades del sistema:

| Variable / propiedad | Uso |
| --- | --- |
| `DB_URL` | URL JDBC completa de TiDB Cloud |
| `DB_HOST` | Host TiDB, si no se define `DB_URL` |
| `DB_PORT` | Puerto, por defecto `4000` |
| `DB_NAME` | Nombre de la base de datos |
| `DB_USER` | Usuario TiDB |
| `DB_PASS` | Contraseña TiDB |

Para TiDB Cloud, usa el endpoint TLS proporcionado por el clúster. La URL construida por defecto activa `sslMode=VERIFY_IDENTITY`. No guardes contraseñas, tokens ni URLs con credenciales en archivos versionados.

Ejemplo de configuración local en PowerShell (rellena los valores desde tu consola segura):

```powershell
$env:DB_URL = "jdbc:mysql://<host>:4000/<base>?sslMode=VERIFY_IDENTITY&useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC"
$env:DB_USER = "<usuario>"
$env:DB_PASS = "<contraseña>"
```

Inicializa la base de datos seleccionada con [database/schema.sql](database/schema.sql) y carga los datos iniciales mediante [database/data.sql](database/data.sql).

## Compilar y desplegar

Desde la raíz del proyecto:

```bash
mvn clean package
```

El WAR resultante es `target/portafolio-academico.war`. Cópialo a `TOMCAT_HOME/webapps/` y ejecuta Tomcat 11. La vista pública está disponible en `/portafolio`.

Para ejecutar con Docker:

```bash
docker build -t portafolio-bytiga .
docker run --rm -p 8080:8080 \
  -e DB_URL="<URL JDBC TiDB>" \
  -e DB_USER="<usuario>" \
  -e DB_PASS="<contraseña>" \
  portafolio-bytiga
```

## Estructura

- `src/main/java/com/bytiga/portafolio`: configuración JDBC, modelos y servlet.
- `src/main/webapp/WEB-INF/jsp`: vistas JSP internas.
- `src/main/webapp/css`: estilos web.
- `src/main/resources`: scripts y recursos del classpath.
- `database`: esquema y datos iniciales para TiDB Cloud.

## Perfil

El perfil inicial del portafolio usa el nombre **Fernando Arias** y el handle **ByTiga**. Actualiza la biografía, correo, proyectos y enlaces desde los datos de la tabla `perfil` y el contenido asociado, sin introducir credenciales de acceso de ejemplo.
