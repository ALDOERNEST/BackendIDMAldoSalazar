PROYECTO: AUTOMATIZACIÓN API - CRUD DE USUARIOS CON KARATE

DESCRIPCIÓN
Este proyecto contiene pruebas automatizadas para validar el ciclo completo CRUD (Create, Read, Update, Delete) del recurso "usuarios" utilizando Karate Framework.

El servicio probado es:
https://serverest.dev

El objetivo es demostrar:
- Automatización de APIs REST
- Uso de Karate con Scenario Outline (data-driven)
- Ejecución por tags
- Buenas prácticas en testing de APIs


------------------------------------------------------------
FUNCIONALIDADES IMPLEMENTADAS
------------------------------------------------------------

1. CREAR USUARIO (POST)
   - Endpoint: /usuarios
   - Se crean usuarios con datos dinámicos usando Examples
   - Se valida status 201

2. LISTAR USUARIOS (GET)
   - Endpoint: /usuarios
   - Se valida que el endpoint responde correctamente

3. OBTENER USUARIO POR ID (GET)
   - Endpoint: /usuarios/{id}
   - Uso de path parameters
   - Se valida status 200

4. ACTUALIZAR USUARIO (PUT)
   - Endpoint: /usuarios/{id}
   - Se envía request body dinámico
   - Se valida actualización exitosa

5. ELIMINAR USUARIO (DELETE)
   - Endpoint: /usuarios/{id}
   - Se validan casos:
     - Eliminación exitosa (200)
     - Error por usuario inválido (400)


------------------------------------------------------------
TECNOLOGÍAS UTILIZADAS
------------------------------------------------------------

- Java
- Karate Framework
- JUnit 5
- Gradle
- IntelliJ IDEA


------------------------------------------------------------
ESTRUCTURA DEL PROYECTO
------------------------------------------------------------

src/test/java/
    karateRunner.java

src/test/resources/
    CRUDUsers.feature


------------------------------------------------------------
EJECUCIÓN DE PRUEBAS
------------------------------------------------------------

El proyecto utiliza un runner para ejecutar pruebas por TAG.

Actualmente configurado para ejecutar:

@EliminarUsuario

Código del runner:

Karate.run("classpath:CRUDUsers.feature").tags("@EliminarUsuario");

------------------------------------------------------------
COMO EJECUTAR
------------------------------------------------------------

1. Abrir el proyecto en IntelliJ IDEA
2. Ejecutar la clase karateRunner
3. O por consola:

   ./gradlew test

------------------------------------------------------------
TAGS DISPONIBLES
------------------------------------------------------------

@Crearunnuevousuario   → Crear usuarios
@ListarUsuarios        → Listar usuarios
@ObtenerUsuarioPorId   → Obtener usuario por ID
@ActualizarUsuario     → Actualizar usuario
@EliminarUsuario       → Eliminar usuario

------------------------------------------------------------
NOTAS IMPORTANTES
------------------------------------------------------------

- El API no permite correos electrónicos duplicados.
- Los IDs deben ser válidos para operaciones GET, PUT y DELETE.
- Algunos usuarios no pueden eliminarse si tienen dependencias (ej: carrito).
- Los tests DELETE pueden retornar 400 dependiendo del contexto del usuario.

------------------------------------------------------------
BUENAS PRÁCTICAS APLICADAS
------------------------------------------------------------

- Uso de Scenario Outline para pruebas data-driven
- Separación de escenarios por funcionalidad
- Uso correcto de:
  - path para path params
  - request para body JSON
- Control de ejecución mediante tags

------------------------------------------------------------
AUTOR
------------------------------------------------------------

Aldo Ernesto Salazar Lavado
QA Architect
Especialista en Automatización de Pruebas
