# Reto QA Automation - BackEnd

Automatización de pruebas para la API de Usuarios de ServeRest utilizando Karate DSL, Java 17, Maven y JUnit 5.

El objetivo del proyecto es validar los servicios REST mediante pruebas automatizadas, cubriendo escenarios positivos y negativos del flujo CRUD de usuarios.

---

## Tecnologías utilizadas

- Java 17
- Maven
- Karate DSL
- JUnit 5

---

## Estructura del proyecto

## Estructura del proyecto

```text
src/test
│
├── java
│   └── runners
│       └── TestRunner.java
│
└── resources
    │
    ├── features
    │   │
    │   ├── usuarios-get.feature
    │   ├── usuarios-get-id.feature
    │   ├── usuarios-post.feature
    │   ├── usuarios-put.feature
    │   └── usuarios-delete.feature
    │
    ├── schemas
    │   └── usuario-schema.json
    │
    └── karate-config.js
```

---

## Casos automatizados

## Organización de Features

Los escenarios fueron separados por operación del CRUD para mejorar la mantenibilidad del proyecto:

```text
usuarios-get.feature
    GET /usuarios
    GET usuario inexistente

usuarios-post.feature
    POST creación usuario
    POST email repetido

usuarios-get-id.feature
    GET usuario por ID

usuarios-put.feature
    PUT actualización usuario
    PUT email registrado

usuarios-delete.feature
    DELETE usuario
```

El proyecto utiliza un único runner:

```text
TestRunner.java
```

### Casos positivos

- GET /usuarios  
  Validación de listado de usuarios registrados.

- POST /usuarios  
  Creación de usuario con datos dinámicos.

- GET /usuarios/{_id}  
  Consulta de usuario existente por identificador.

- PUT /usuarios/{_id}  
  Actualización de información de usuario.

- DELETE /usuarios/{_id}  
  Eliminación de usuario existente.


### Casos negativos

- POST /usuarios  
  Validación de error al registrar un usuario con email repetido.

- GET /usuarios/{_id}  
  Validación de búsqueda de usuario inexistente.

- PUT /usuarios/{_id}  
  Validación de error al actualizar con un email ya registrado.

---

## Configuración

La URL base de la API se encuentra centralizada en:

```text
src/test/resources/karate-config.js
```

Ejemplo:

```javascript
baseUrl: 'https://serverest.dev'
```

Esto permite modificar el ambiente de pruebas sin cambiar los escenarios automatizados.

---

## Validación de contratos JSON

Los esquemas de respuesta se encuentran separados en:

```text
src/test/resources/schemas
```

Ejemplo:

```text
usuario-schema.json
```

Esto permite reutilizar validaciones y mantener los escenarios más limpios.

---

## Ejecución de pruebas

Desde la raíz del proyecto ejecutar:

```bash
mvn clean test
```

---

## Reportes

Después de ejecutar las pruebas, Karate genera automáticamente los reportes en:

```text
target/karate-reports/karate-summary.html
```

El reporte contiene:

- Features ejecutados
- Escenarios ejecutados
- Pruebas exitosas
- Pruebas fallidas
- Tiempo de ejecución

---

## Estrategia de automatización

La estrategia utilizada se basa en validar el flujo completo CRUD de usuarios mediante pruebas automatizadas de API.

Se consideran:

- Validación de códigos HTTP.
- Validación de mensajes de respuesta.
- Manejo de datos dinámicos para evitar conflictos.
- Validación de estructura JSON mediante schemas externos.
- Centralización de configuración mediante karate-config.js.

---

## Resultado esperado

Ejecución exitosa:

```text
Tests run: 8
Failures: 0
Errors: 0
Skipped: 0

BUILD SUCCESS
```