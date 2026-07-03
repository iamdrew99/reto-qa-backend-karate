# Informe breve - Estrategia de automatización

## Estrategia aplicada

La automatización se enfocó en validar la API de Usuarios de ServeRest mediante pruebas de tipo funcional a nivel de servicios REST.

Se cubrieron las operaciones principales del CRUD:

- GET /usuarios
- POST /usuarios
- GET /usuarios/{_id}
- PUT /usuarios/{_id}
- DELETE /usuarios/{_id}

También se agregaron escenarios negativos para validar el comportamiento de la API ante datos inválidos o reglas de negocio, como email repetido y usuario inexistente.

## Validaciones realizadas

Las pruebas validan:

- Códigos de estado HTTP.
- Mensajes de respuesta.
- Campos obligatorios en las respuestas.
- Estructura JSON mediante schema externo.
- Creación de datos dinámicos para evitar conflictos entre ejecuciones.

## Patrones y buenas prácticas utilizadas

Se utilizó una organización por features separados según la operación del CRUD, manteniendo un único runner para ejecutar toda la suite.

También se aplicó centralización de configuración mediante `karate-config.js`, donde se define la URL base de la API.

Los schemas JSON se separaron en la carpeta `schemas` para evitar duplicación y mejorar la mantenibilidad.

## Ejecución y reportes

Las pruebas se ejecutan con:

```bash
mvn clean test