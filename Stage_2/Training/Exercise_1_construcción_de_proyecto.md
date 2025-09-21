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
#### 5️⃣ Definir las dependencias, data y readme

-  Escribir la dependencias con sus versiones en `requirements.txt`

```txt
robotframework==7.3.2
robotframework-requests==0.9.7
robotframework-jsonlibrary ==0.5
```

- Escribir el `data/post.json`para el body 

```json
{
  "title": "QAX: Apis con Robot Framework",
  "body": "Automatizando como un Ninja For Testing",
  "userId": 420
}

```

- Escribir el `README.md`

```markdown
  # 🚀 Proyecto Base de Automatización con Robot Framework

  Este proyecto contiene una estructura mínima para iniciar pruebas automatizadas de APIs utilizando **Robot Framework** y **RequestsLibrary**.

  ---

  ## 🔧 Configuración del entorno

    ### 1. Crear y activar entorno virtual

  🪟 En **Windows**:

  ```bash
  python -m venv venv
  venv\Scripts\activate
  ```

  🍎 En Mac/Linux:

  ```bash
  python3 -m venv venv
  source venv/bin/activate
  ```

  ###  2. Instalar dependencias

  ```bash
  pip install -r requirements.txt
  ```

  ### ▶️ Ejecutar pruebas
  Ejecutar todas las pruebas y guardar resultados en la carpeta output:

  ```bash
  robot -d output tests/
  ```
```

###  2. Instalar dependencias

```bash
pip install -r requirements.txt
```

### ▶️ Ejecutar pruebas
Ejecutar todas las pruebas y guardar resultados en la carpeta output:

```bash
robot -d output tests/
```

```


#### 6️⃣ Definir variables globales `resource/variables/setup`

```robot
*** settings ***
Documentation  Variables de configuraciones url y endpoint del ambiente de pruebas

*** Variables ***
${BASE_URL}         https://jsonplaceholder.typicode.com
${POST}    /posts
&{HEADERS}     Content-Type=application/json

```

#### 7️⃣ Crear el archivo keyword para realizar el Post `resource/doPost.resource``

```robot 
*** Settings ***
Documentation  Acciones para realizar una petición tipo POST
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Resource  ../variables/setup.resource

*** Variables ***
${ENDPOINT_POST}    ${BASE_URL}${POST}
${DATA_PATH}       ${EXECDIR}${/}data
${payload_filename}  post.json

*** Keywords ***
El usuario crea un nuevo post
    [Documentation]  El usuario crea un nuevo post en el endpoint /posts utilizando
            ...  el método POST y un cuerpo JSON por defecto.
    ${payload_path}=    Set Variable    ${DATA_PATH}${/}${payload_filename}
    ${payload}=    Load JSON From File    ${payload_path}
    ${response}=   POST    url=${ENDPOINT_POST}    json=${payload}   headers=${HEADERS}
    Set Global Variable    ${response}
    Set Global Variable    ${payload}

El código de respuesta debe ser 201
    [Documentation]   Valida el estado de la respuesta
    Status Should Be    201    ${response}

La respuesta debe contener un campo "id"
    [Documentation]  Valida que la respuesta contenga la llave id
    Dictionary Should Contain Key    ${response.json()}    id

Los campos "title", "body" y "userId" deben coincidir con lo enviado
    [Documentation]  Valida que los valores del response corresponde el payload incial
    Should Be Equal    ${response.json()}[title]    ${payload}[title]
    Should Be Equal    ${response.json()}[body]     ${payload}[body]
    Should Be Equal As Integers    ${response.json()}[userId]     ${payload}[userId]
```

#### 8️⃣ Crear el Test Case utilizando la Keyword `tests/test_post_api.robot``

```robot 
*** Settings ***
Documentation  Pruebas para el endpoint /posts de la API JSONPlaceholder
Resource    ../resource/keywords/doPost.resource

*** Test Cases ***
Validar creación exitosa de un nuevo post
    [Documentation]  Este caso de prueba verifica que, al crear un nuevo post,
                ...  se recibe una respuesta con código 201, que contiene un campo "id" generado
                ...  y que los campos "title", "body" y "userId" coinciden con la información enviada.
    When El usuario crea un nuevo post
    Then El código de respuesta debe ser 201
        And La respuesta debe contener un campo "id"
        And Los campos "title", "body" y "userId" deben coincidir con lo enviado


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
