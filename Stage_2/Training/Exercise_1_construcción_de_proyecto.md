# Exercise 01: Realizar proyecto completo para las automatizaciones en Apis

En este ejercicio, vamos a construir un proyecto estructurado para APIs partiendo de un archivo de `.robot`
El objetivo es que el aprendiz comprendan cómo organizar las carpetas las variables y las keywords usados en los test cases 

Al finalizar este ejercicio, el ninja podra:
- Entender cómo se estructura un proyecto de automatización 
- Comprende el uso correcto de las keyword y variables
- Definir flujos automatizados ordenados y escalables
- Practicar en la contrucción desde cero de un proyecto real y estruturado.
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

### Archivo Robot

```robot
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
    # Validar campos mínimos del primer usuario (se asume que la estructura es homogénea)
    Dictionary Should Contain Key    ${users[0]}    id
    Dictionary Should Contain Key    ${users[0]}    name
    Dictionary Should Contain Key    ${users[0]}    username
    Dictionary Should Contain Key    ${users[0]}    email

CP03 - Listar comentarios de un post
    [Documentation]    Verifica que un GET a /comments?postId=1 devuelva comentarios con campos esperados.
    ${response}=    GET    ${BASE_URL}/comments    params=postId=1    expected_status=200
    ${comments}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${comments[0]}    id
    Dictionary Should Contain Key    ${comments[0]}    name
    Dictionary Should Contain Key    ${comments[0]}    email
    Dictionary Should Contain Key    ${comments[0]}    body

```
### 🛠️ Paso a paso: Crear un proyecto con Robot Framework + Requests Library

#### 1️⃣ Crear la carpeta raíz del proyecto

```bash
mkdir api_testing_robot_qax
cd api_testing_robot_qax
```

#### 2️⃣ Crear subcarpetas principales

```bash 
mkdir tests resource data
```
- Crear carpetas en el `resource`:
```bash
cd resource
mkdir variables keywords
```
**📂 Estructura inicial:**

```kotli
  api_testing_robot_qax/
  ├── tests/
  ├── resource/
  │   ├── keywords
  │   └── variables
  ├── data/
```

#### 3️⃣ Crear archivos clave

```bash
  touch tests/test_post_api.robot
  touch resource/keywords/doPost.resource
  touch resource/variables/setup.resoruce
  touch data/post.json
  touch requirements.txt
  touch README.md
```
📂 Ahora queda:

```kotli
api_testing_robot_qax/
├── tests/
│   └── test_post.robot
├── resources/
│   ├──keywords/doPost.resource
│   └──variables/setup.resource
├── data/
│   └── post.json
├── requirements.txt
└── README.md

```
#### 5️⃣ Definir dependencias en `requirements.txt``

- Escribir la dependencias con sus versiones

```txt
robotframework==7.3.2
robotframework-requests==0.9.7
```
##### Crear y activar el ambiente virtual
```bash
python -m venv venv
venv\Scripts\activate
```

- realizar la instalación:

```bash
pip install -r requirements.txt
```

#### 6️⃣ Definir variables globales `resources/variables/setup`

```robot
*** settings ***
Documentation  Variables de configuraciones url y endpoint del ambiente de pruebas


*** Variables ***
${BASE_URL}      https://jsonplaceholder.typicode.com
${ENPOINT_POST}  posts

```

#### 7️⃣ Crear keywords reutilizables `resources/doPost.resource``

```robot 
*** Settings ***
Documentation  Acciones para realizar una petición tipo POST
Library    RequestsLibrary
Resource  ../variables/setup.resource

*** Keywords ***
Crear Sesion Autenticada
    Create Session    json_api    ${BASE_URL}    headers={"Authorization": "${TOKEN}"}

Validar Respuesta Exitosa
    [Arguments]    ${response}
    Should Be Equal As Integers    ${response.status_code}    200
```
#### 8️⃣ Escribir un test de ejemplo `tests/test_api.robot``

```robot 

*** Settings ***
Resource    ../resources/api_keywords.resource

*** Test Cases ***
Probar Obtener Usuario
    [Documentation]    GET a /users/1 usando token
    Crear Sesion Autenticada
    ${resp}=    GET On Session    json_api    /users/1
    Validar Respuesta Exitosa    ${resp}
    Log    ${resp.json()}

```
#### 9️⃣ Ejecutar las pruebas

```bash
robot -d output tests/
```
- 📂 Se generará:

```

output/
├── log.html
├── output.xml
└── report.html

```
> Abrir con un navegador el archivo `log.html``

### ✅ Con esto tienes:

- Un ambiente virtual aislado.

- La estructura recomendada de carpetas.

- Variables, keywords y test case listo para escalar.

### 💡 **Tips Ninja For Testing:**  

- Responsabilidad Única (SRP): Cada keyword debe hacer una sola acción.

- Nombres Descriptivos en Keywords:
  Usa verbos + acción + objeto (Get User By Id, Validate Response Status Code Is 200).
-Piensa en el futuro lector del código

  Hazlo autoexplicativo para otro QA, dev, o para ti mismo en 6 meses.

- Nombra bien tus Test Cases

  Refleja claramente el escenario de negocio (Test Crear Usuario Con Datos Correctos).

- Documenta el “por qué”

  Explica propósito y contexto con `[Documentation]``

- Evita lógica duplicada

  Si repites pasos → conviértelos en keywords reutilizables.

### 👈 Volver al [Training](./README.md)
