# Uso de token y generacion de request body dinamicos

En este ejercicio, vamos a dar un paso más allá en la automatización de pruebas de APIs utilizando Robot Framework y la Requests Library.
El reto se centrará en la **[Book Store API](https://demoqa.com/swagger/)**, donde trabajaremos con autenticación basada en tokens y aprenderemos a generar dinámicamente cuerpos de peticiones (JSON). Esto nos permitirá acercarnos a escenarios mucho más realistas y similares a los que un QA se encontrará en su vida laboral.

Al finalizar este ejercicio, los participantes podrán:

  - Comprender cómo funciona el flujo de autenticación con tokens en APIs modernas.
  - Implementar la obtención y almacenamiento de un token para reutilizarlo en múltiples peticiones.
  - Construir payloads dinámicos para registrar usuarios, añadir libros y realizar validaciones complejas.
  - Automatizar escenarios de negocio más avanzados (login ➝ guardar token ➝ consumir endpoints protegidos ➝ validar respuestas).
  - Aplicar buenas prácticas en la gestión de variables, recursos y keywords reutilizables dentro de un proyecto de Robot Framework.
  - Estar mejor preparados para enfrentar retos reales de automatización de APIs en entornos corporativos.

---

## Historia de Usuario

- Título: Registro y acceso seguro a la Book Store API

  Como usuario/automatizador de pruebas,
  quiero poder registrar un usuario, obtener un token de autenticación y consumir endpoints protegidos con ese token,
  para verificar que la API maneja correctamente el alta de usuarios, la emisión de tokens y el acceso autorizado a información sensible.

- BaseUrl:https://demoqa.com

## Flujo para obtener la información del usuario

- POST `/Account/v1/User` → crear usuario con userName y password.

- POST `/Account/v1/GenerateToken` → obtener token JWT con userName y password.

- GET `/Account/v1/User/{userId}` → obtener información del usuario, usando Authorization: Bearer <token>.

## Coleccion Postman

> Descargar e importar la colección: [Api Testing - Book Store - QAX.postman_collection](/Assets/Stage_2/Training/Exercise_2/Api%20Testing%20-%20Book%20Store%20-%20QAX.postman_collection.json)

## Casos de prueba

- CP-1 — Crear usuario exitosamente

  **Dado** que el usuario desea crear un nuevo usuario
  **Cuando**  el Usuario envia la peticion para la creación del usuario
  **Entonces** la API responde con HTTP 201 y devuelve userId (UUID)

  Esperado: status_code == 201 y respuesta contiene una clave userId.



- CP-2 — Generar token válido

  **Dado** que tengo credenciales correctas de un usuario ya creado,
  **Cuando** que envío POST /Account/v1/GenerateToken ,
  **Entonces** la API responde con HTTP 200 y devuelve un token.

  Esperado: status_code == 200 y token existe

- CP-3 — Obtener info del usuario con token válido

  **Dado** que tengo un token válido y un userId validos
  **Cuando** envío GET /Account/v1/User/{userId} con header Authorization: Bearer <token>,
  **Entonces** la API responde con HTTP 200 y devuelve el JSON del usuario.

  Esperado: status_code == 200 y respuesta contiene userID igual al {userId} consultado.

---

## Solución 

> Usando el mismo proyecto realizado en el `exercise_1`

### CP-1 — Crear usuario exitosamente

### 1. Crear el archivo para el `Test Case``

> Ruta recomendada `tests/bookStore/Account/Test_User.robot`

```robot
  *** Settings ***
  Documentation     Test Case: Crear usuario con POST /Account/v1/User
  ...               Verifica que se cree un usuario con userName único y password válida
  Resource  ../../../resource/keywords/createUser.resource

  *** Test Cases ***
  Crear usuario exitosamente
      [Documentation]    Crear un usuario nuevo usando datos validos.
      Given que el usuario desea crear un nuevo usuario
      When el usuario envia la peticion para la creación del usuario
      Then la API responde el userId

```
### 2. Crear la Keywords `createUser.resource`

> Ruta recomendada `resource/keywords/createUser.resource`


```robot
*** Settings ***
Documentation  Acciones y validaciones en el endpoint User
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Library    String
Resource  ../variables/setupBookStore.resource

*** Variables ***
${ENDPOINT_USER}    ${BASE_URL}${CONTEXT_ACCOUNT}${USER}

*** Keywords ***
que el usuario desea crear un nuevo usuario
    [Documentation]   Crear un JSON dinamico con un username unico y un password valido con el formato correcto
    # Generar userName único
    ${random}=   Generate Random String    5    [LETTERS][NUMBERS]
    ${userName}=  Set Variable    ninja_for_testing_${random}
    ${password}=  Set Variable    Test@1234
    # Preparar el payload
    &{payload}=   Create Dictionary    userName=${userName}    password=${password}
    Set Global Variable    &{payload}
    Set Global Variable    ${userName}

el usuario envia la peticion para la creación del usuario
    [Documentation]  El usuario crea un nuevo post en el endpoint /posts utilizando
            ...  el método POST y un cuerpo JSON por defecto.
    ${response}=   POST    url=${ENDPOINT_USER}    json=${payload}   headers=${HEADERS}
    Set Global Variable    ${response}

la API responde el userId
    [Documentation]   Valida el estado de la respuesta, valia que responda el userId y lo guardamos en una variable global
    Status Should Be    201    ${response}
    Validar el userId

Validar el userId
    [Documentation]    valia que responda el userId y que tenga el formato valido y almacenada en una variable global
    ${userId}    Set Variable    ${response.json()}[userID]
    # Validar que userId tenga formato UUID
    ${pattern}=    Set Variable    ^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$
    Should Match Regexp    ${userId}    ${pattern}   msg=userId no tiene formato UUID válido
    Set Global Variable    ${userId}


```

### 3. Crear las variables `setupBookStore.resource`

> Ruta recomendada `resource/variables/setupBookStore.resource`


```robot
*** settings ***
Documentation  Variables de configuraciones url y endpoint para Book Store

*** Variables ***
${BASE_URL}         https://demoqa.com
${CONTEXT_ACCOUNT}    /Account/v1
${USER}    /user
${GENERATE_TOKEN}    /GenerateToken
${AUTH_TOKEN}   ${EMPTY}
${USER_ID}   ${EMPTY}
${USERNAME}  ${EMPTY}
&{HEADERS}     Content-Type=application/json

```

### 4. Ejecutar

```bash
robot --outputdir output  tests/bookStore
```


### 💡 Tip Ninja For Testing:

- Usa variables dinámicas: Para userName único, genera strings aleatorios para evitar conflictos al crear usuarios repetidos.

- Valida siempre el status code primero: Antes de extraer datos del body, asegura que la petición tuvo éxito (200, 201, etc.).

- Guarda valores importantes: Usa Set Suite Variable o Set Global Variable para reutilizar userID en otros tests.

- Usa expresiones regulares para formatos: Validar UUID u otros patrones evita errores de formato y asegura datos consistentes.
- Log y visibilidad: Usa Log y Log To Console para que tus valores aparezcan en report.html y log.html.

- Divide tests en pasos claros: Dado = preparación, Cuando = acción, Entonces = validación. Facilita lectura y mantenimiento.

- Prepara payloads reutilizables: Crea keywords para “crear usuario”, “login”, etc., así no repites código.

- Inspecciona siempre la respuesta: Si algo falla, imprime ${response.content} antes de validar, ayuda a depurar rápido.
---

### 👈 Volver al [Training](./README.md)
