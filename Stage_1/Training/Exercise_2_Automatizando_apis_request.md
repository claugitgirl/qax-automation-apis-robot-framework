## rimer test automatizado con Request Library Python

En este ejercicio, vamos a sentar las bases para automatizar pruebas de APIs usando **Robot Framework** y la **Requests Library**.  
El objetivo es que los participantes comprendan cómo definir criterios de aceptación claros y transformar esos criterios en **tests automatizados concretos**, listos para ejecutarse en Robot Framework.

Al finalizar este ejercicio, los participantes podrán:
- Entender cómo se estructura una historia de usuario para pruebas de APIs.
- Identificar criterios de aceptación que sean medibles y verificables.
- Definir y automatizar casos de prueba claros para escenarios básicos de GET y POST.
- Prepararse para crear suites de pruebas escalables y mantenibles en Robot Framework.

---

## Historia de Usuario: Gestión de Publicaciones y Comentarios

**Como** tester de APIs,  
**Quiero** poder crear publicaciones (posts), listar usuarios y obtener comentarios asociados a un usuario  
**Para** validar que la API funcione correctamente y que los datos sean consistentes.

---

## Criterios de Aceptación
1. **Crear un post**:
    - POST `/posts` debe devolver HTTP 201.
    - La respuesta debe contener `id` asignado y reflejar los datos enviados (`title`, `body`, `userId`).

2. **Listar usuarios**:
    - GET `/users` debe devolver HTTP 200.
    - La lista no debe estar vacía y cada usuario debe tener `id`, `name`, `username` y `email`.

3. **Listar comentarios de un usuario**:
    - GET `/comments?postId={id}` debe devolver HTTP 200.
    - Cada comentario debe contener `id`, `name`, `email` y `body`.

---

## Casos de Prueba (Robot Framework)

### CP01: Crear un nuevo post
- **Acción:** Realizar POST `/posts` con payload JSON:
- 
```robotframework
*** Settings ***
Library           RequestsLibrary

*** Variables ***
${BASE_URL}       https://jsonplaceholder.typicode.com
${PAYLOAD}        {"title": "Mi primer post", "body": "Contenido de prueba", "userId": 1}

*** Test Cases ***
Crear Nuevo Post
    Create Session    jsonplaceholder    ${BASE_URL}
    ${response}=      Post Request      jsonplaceholder    /posts    ${PAYLOAD}
    Should Be Equal As Integers    ${response.status_code}    201
    Log    ${response.json()}

```
### CP02: Listar usuarios

```robotframework
*** Test Cases ***
Listar Usuarios
    Create Session    jsonplaceholder    ${BASE_URL}
    ${response}=      Get Request      jsonplaceholder    /users
    Should Be Equal As Integers    ${response.status_code}    200
    ${usuarios}=      Evaluate    ${response.json()}    json
    Length Should Be Greater Than    ${usuarios}    0
```
### CP03: Listar comentarios de un post

```robotframework
*** Test Cases ***
Listar Comentarios de un Post
    Create Session    jsonplaceholder    ${BASE_URL}
    ${response}=      Get Request      jsonplaceholder    /comments?postId=1
    Should Be Equal As Integers    ${response.status_code}    200
    ${comentarios}=   Evaluate    ${response.json()}    json
    Length Should Be Greater Than    ${comentarios}    0

```


### 💡 Tip:

- Primero valida estos casos en Postman para confirmar que los endpoints funcionan.

- Luego automatiza cada caso con Robot Framework + Requests Library, siguiendo los ejemplos anteriores.

- Mantén los tests independientes y usa variables y sesiones para mejorar la mantenibilidad.


### 👈 Volver al [Training](./README.md)