# Primer test automatizado con Request Library Python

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

### Criterios de Aceptación

**BaseUrl: https://jsonplaceholder.typicode.com"**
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

### Casos de Prueba en Gherkin

```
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

### Casos de prueba automatizados en Request Library

```robotframework
*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
CP01 - Crear un nuevo post
    [Documentation]    Verifica que un POST a /posts cree un recurso y devuelva 201 con datos correctos.
    ${payload}=    Create Dictionary    title=Mi primer post    body=Contenido de prueba    userId=1
    ${response}=    POST    ${BASE_URL}/posts    json=${payload}    expected_status=201
    # Validaciones sobre el body
    Dictionary Should Contain Key    ${response.json()}    id
    Should Be Equal    ${response.json()}[title]    Mi primer post
    Should Be Equal    ${response.json()}[body]     Contenido de prueba
    Should Be Equal As Integers    ${response.json()}[userId]    1

CP02 - Listar usuarios
    [Documentation]    Verifica que un GET a /users devuelva lista no vacía con campos esperados.
    ${response}=    GET    ${BASE_URL}/users    expected_status=200
    ${users}=    Set Variable    ${response.json()}
    Length Should Be Greater Than    ${users}    0
    # Validar campos mínimos del primer usuario (se asume que la estructura es homogénea)
    Dictionary Should Contain Key    ${users[0]}    id
    Dictionary Should Contain Key    ${users[0]}    name
    Dictionary Should Contain Key    ${users[0]}    username
    Dictionary Should Contain Key    ${users[0]}    email

CP03 - Listar comentarios de un post
    [Documentation]    Verifica que un GET a /comments?postId=1 devuelva comentarios con campos esperados.
    ${response}=    GET    ${BASE_URL}/comments    params=postId=1    expected_status=200
    ${comments}=    Set Variable    ${response.json()}
    Length Should Be Greater Than    ${comments}    0
    Dictionary Should Contain Key    ${comments[0]}    id
    Dictionary Should Contain Key    ${comments[0]}    name
    Dictionary Should Contain Key    ${comments[0]}    email
    Dictionary Should Contain Key    ${comments[0]}    body
```


### 💡 Tip para tester:

#### 1. Reutilización de código con Keywords
- Las **keywords** permiten encapsular acciones comunes en nuestras pruebas.
- Facilitan la **reutilización del código**, evitando repetir los mismos pasos en múltiples casos de prueba.
- Mejoran la **mantenibilidad**: si un paso cambia, solo necesitas actualizar la keyword en un lugar.

#### 2. Leguaje Gherkin para casos de prueba
- Gherkin permite **traducir casos técnicos a lenguaje de negocio**, facilitando la comprensión por stakeholders no técnicos.
- Cada caso de prueba se estructura como:
  - **Given**: contexto inicial
  - **When**: acción realizada
  - **Then**: resultado esperado
- Esto hace que los tests sean más **legibles y comunicables**.

#### 3. Uso de variables
- Las variables permiten parametrizar datos en nuestras pruebas.
- Facilitan la **creación de escenarios más complejos** sin duplicar pasos.
- Combinadas con keywords, permiten **flexibilidad y escalabilidad** en la automatización.



### 👈 Volver al [Training](./README.md)