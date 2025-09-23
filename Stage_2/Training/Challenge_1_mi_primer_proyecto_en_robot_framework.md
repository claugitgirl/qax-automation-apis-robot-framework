# Escalando mi proyecto de automatización

En este reto vamos a practicar la creación de test cases, keywords y variables dentro de un proyecto estructurado de automatización. La idea es que aprendas a organizar tu código de pruebas de forma clara, reutilizable y fácil de mantener.

Vamos a enfocarnos en:

    - Definir casos de prueba individuales que puedan ejecutarse de manera aislada.

    - Crear keywords personalizadas para que el código sea más legible y reutilizable.

    - Usar variables centralizadas que nos permitan cambiar datos de prueba sin modificar el caso principal.

    - Ejecutar pruebas desde un archivo de proyecto bien estructurado para simular un entorno real.

>El objetivo es que al finalizar, entiendas cómo dar tus primeros pasos hacia una automatización ordenada y profesional, que no solo funcione, sino que también sea fácil de escalar.

---

## Historia de Usuario: Gestión de Publicaciones y Comentarios

**Como** tester de APIs,  
**Quiero** poder listar usuarios 
**Para** validar que la API funcione correctamente y que los datos sean consistentes.

---

### Criterios de Aceptación

**BaseUrl: https://jsonplaceholder.typicode.com"**

 **Listar usuarios**:
    - GET `/users` debe devolver HTTP 200.
    - La lista no debe estar vacía y cada usuario debe tener `id`, `name`, `username` y `email`.

### Archivo `.robot`

```robotframework
*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
CP02 - Listar usuarios
    [Documentation]    Verifica que un GET a /users devuelva lista no vacía con campos esperados.
    ${response}=    GET    ${BASE_URL}/users    expected_status=200
    ${users}=    Set Variable    ${response.json()}
    # Validar campos mínimos del primer usuario (se asume que la estructura es homogénea)
    Dictionary Should Contain Key    ${users[0]}    id
    Dictionary Should Contain Key    ${users[0]}    name
    Dictionary Should Contain Key    ${users[0]}    username
    Dictionary Should Contain Key    ${users[0]}    email
```

---

### Instrucciones
- Usando el proyecto creado en el `exercise_1` y el mismo ambiente virtual.

1. Crear un nuevo archivo de `.robot` para el test case de usuarios.
2. Crear una Keywords para el metodo `get``
3. Agregar el nuevo endpoint de `users`
4. Ejecutar solo el test de  `users`
5. Subir en el `Delivery` el proyecto completo y con la carpeta de report.
 

### 👈 Volver al [Training](./README.md)