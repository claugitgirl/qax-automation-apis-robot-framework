# Exercise 01: Primer test de API – Historia de usuario y casos de pruebas

En este ejercicio, vamos a sentar las bases para automatizar pruebas de APIs partiendo de una **historia de usuario real**.  
El objetivo es que los participantes comprendan cómo definir criterios de aceptación claros y transformar esos criterios en **casos de prueba concretos**, listos para ejecutarse manualmente o automatizarse posteriormente con Rest Assured.

Al finalizar este ejercicio, los participantes podrán:
- Entender cómo se estructura una historia de usuario para pruebas de APIs.
- Identificar criterios de aceptación que sean medibles y verificables.
- Definir casos de prueba claros que cubran escenarios básicos de GET y POST.
- Prepararse para la automatización de pruebas de APIs de forma ordenada y escalable.
---

## Gestión de Publicaciones y Comentarios

### Historia de Usuario
**Como** tester de APIs,  
**Quiero** poder crear publicaciones (posts), listar usuarios y obtener comentarios asociados a un usuario  
**Para** validar que la API funcione correctamente y que los datos sean consistentes.

Base_url: https://jsonplaceholder.typicode.com/

### Criterios de Aceptación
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

### Solucion

Realizamos las pruebas manuales en postman

#### CP01: Crear un nuevo post
- **Acción:** Realizar POST `/posts` con payload JSON:
```json
{
  "title": "Mi primer post",
  "body": "Contenido de prueba",
  "userId": 1
}
```
**Esperado:** Código HTTP 201. Respuesta incluye `id` asignado y datos correctos (`title`, `body`, `userId`).

#### CP02: Listar usuarios

**Acción:** Realizar `GET /users`.

**Esperado:** Código HTTP 200. Lista no vacía. Cada usuario tiene campos `id`, `name`, `username`, `email`.

### CP03: Listar comentarios de un post

**Acción:** Realizar `GET /comments?postId=1`.

**Esperado:** Código HTTP 200. Cada comentario tiene campos `id`, `name`, `email` y `body`.

### Casos de prueba de Apis en Gherkin

```gherkin
Feature: Gestión de publicaciones y comentarios en la API JSONPlaceholder
  Como tester de APIs
  Quiero validar los endpoints de posts, users y comments
  Para asegurarme de que funcionan correctamente

  Scenario: CP01 - Crear un nuevo post
    Given la API está disponible en "https://jsonplaceholder.typicode.com"
    When realizo una petición POST a "/posts" con el body:
      """
      {
        "title": "Mi primer post",
        "body": "Contenido de prueba",
        "userId": 1
      }
      """
    Then el código de respuesta debe ser 201
    And la respuesta debe contener un campo "id"
    And los campos "title", "body" y "userId" deben coincidir con lo enviado

  Scenario: CP02 - Listar usuarios
    Given la API está disponible en "https://jsonplaceholder.typicode.com"
    When realizo una petición GET a "/users"
    Then el código de respuesta debe ser 200
    And la lista de usuarios no debe estar vacía
    And cada usuario debe contener los campos "id", "name", "username" y "email"

  Scenario: CP03 - Listar comentarios de un post
    Given la API está disponible en "https://jsonplaceholder.typicode.com"
    When realizo una petición GET a "/comments?postId=1"
    Then el código de respuesta debe ser 200
    And cada comentario debe contener los campos "id", "name", "email" y "body"

```

💡 **Tips para Tester:**  
- Lee la historia de usuario con atención antes de abrir Postman.  
- Identifica el **objetivo del negocio** (qué se quiere lograr con la API).  
- Esto te ayudará a diseñar pruebas que tengan sentido y no solo requests sueltos.  

### 👈 Volver al [Training](./README.md)
