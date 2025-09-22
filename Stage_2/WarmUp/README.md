# 🌱 WarmpUp 2 - Uso de Variables, keywords y estructuras de proyecto.

El objetivo de este calentamiento es que tengas una visión clara y práctica de cómo estructurar pruebas automatizadas con Robot Framework en el contexto de APIs, entendiendo desde lo más básico hasta lo más usado en proyectos reales: 
  - Aprenderás a manejar variables (simples, listas y diccionarios) para reutilizar datos; a diferenciar los tipos de keywords (propias, de librerías externas y personalizadas)
  - Cómo usarlas estratégicamente; a organizar correctamente un proyecto y trabajar con argumentos para hacer tus casos de prueba más dinámicos.
  - Exploraremos las keywords más importantes de la Requests Library.


## Index

1. [Uso de variables nativas](#1-uso-de-variables-nativas) (Tiempo de lectura/practica: 20 minutos)  
2. [Uso de keywords (Palabras Claves)](#2-uso-de-keywords-palabras-claves) (Tiempo de lectura/practica: 15 minutos)  
3. [Estructura Test cases](#3-estructura-test-cases) (Tiempo de lectura/practica: 15 minutos)  
4. [Estructura de un proyecto](#4-estructura-de-un-proyecto) (Tiempo de lectura/practica: 20 minutos) 
5. [Keywords más importantes de la Requests Library](#5-keywords-principales-de-la-requests-library) (Tiempo de lectura/practica: 12 minutos) 
6. [Keywords clave de librerías core](#6-keywords-clave-de-librerías-core-builtin-collections-y-string)(Tiempo de lectura/practica: 15 minutos) 
7. [Header en HTTP](#7-header-en-http) (Tiempo de lectura/practica: 12 minutos) 
8. [Mini desafío](#8-mini-desafío)(Tiempo de lectura/practica: 40 minutos) 
9. [Tips Ninja For Testing](#-tip-ninja-for-testing)

> ⏱ Tiempo Aproximado = 2 horas y 29 minutos
---

## 1. Uso de variables nativas

Imagina que estás armando una caja de herramientas 🧰 para tus pruebas automatizadas. Cada herramienta la guardas con un nombre para poder usarla después, y no andar repitiendo todo de nuevo.  
Eso mismo son las **variables**: valores que guardamos con un nombre para poder reutilizarlos en cualquier parte de nuestros tests.

[Documentación Oficial](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html#variables)


### 🔹 Tipos de Variables

En Robot Framework existen **4 tipos principales** de variables, cada una con su propio símbolo:

- **Escalares (`${}`)** → guardan un solo valor.  
  Ejemplo: `${user}    Juan`
- **Listas (`@{}`)** → guardan varios valores en orden (como una lista de compras).  
  Ejemplo: `@{frutas}    Manzana    Banana    Uva`
- **Diccionarios (`&{}`)** → guardan pares clave=valor (como una agenda de contactos).  
  Ejemplo: `&{credenciales}    user=Juan    pass=1234`
- **Entorno (`%{}`)** → toman valores del sistema operativo (por ejemplo variables de entorno de tu PC).  
  Ejemplo: `%{PATH}`

💡 **Hack para recordarlos:**  
Piensa en los símbolos como emojis escondidos:  
- `$` = **una sola cosa** (dinero, una moneda).  
- `@` = **varias cosas** (como varias notificaciones).  
- `&` = **pares conectados** (clave → valor).  
- `%` = **cosas externas**, como config del sistema.
### 🔹 Dónde Definirlas

- En la sección `*** Variables ***`  
   👉 disponibles en todo el archivo (suite variables).  
   ```robot
      *** Variables ***
      ${NOMBRE}    QA Expert
      @{FRAMEWORK}   Robot Framework     Selenium Web Driver     Playwright
      &{MENTOR}     nombres=Luis Carlos     apellidos=Marín campos     email=luiscarlos@qaxpert.com
   ```
- Dentro de un Test Case o Keyword
    👉 son temporales, viven solo ahí.  

   ```robot
      *** Test Cases ***
      Caso 1
         ${mensaje}    Set Variable    Hola Mundo
         Log    ${mensaje}

   ```
- Cambiando su alcance con keywords:

   Set Test Variable → vive durante el test.

   Set Suite Variable → vive durante toda la suite.

   Set Global Variable → vive durante toda la ejecución.
### 🔹 Ejemplos sencillos

**Escalar**

```robot
*** Variables ***
${saludo}    Hola Tester

*** Test Cases ***
Caso Simple
    Log    ${saludo}    # → Hola Tester

```
**Lista**

```robot
*** Variables ***
@{lenguajes}    Python    Java    Javascript

*** Test Cases ***
Acceder Lista Directamente
    Log    ${lenguajes}         # → ['Python', 'Java', 'Javascript'] (toda la lista)
    Log    ${lenguajes}[0]      # → Python
    Log    ${lenguajes}[1]      # → Java
    Log    ${lenguajes}[2]      # → Javascript

    Log Many    @{lenguajes}    # → Python    Java    Javascript (desempaqueta la lista)

```

**Diccionario**
```robot
*** Variables ***
&{usuario}    nombre=Ana    rol=QA

*** Test Cases ***
Usar Diccionario
    Log    ${usuario}[nombre]    # → Ana
    Log    ${usuario}[rol]       # → QA
```
### 🔹 Variables en un archivo aparte

Cuando automatizamos **APIs**, es común manejar siempre los mismos datos:  
- La **base URL** de la API.  
- Los **endpoints** (ej. `/login`, `/users`).  
- Datos de prueba como **usuarios** o **tokens**.  

En lugar de repetirlos en cada test, los guardamos en un **archivo de recursos (`.resource`)** y luego lo importamos en nuestras suites.  
Así mantienes tu proyecto **ordenado y fácil de mantener**. ✅
Esto te ayuda a **reutilizar** variables entre diferentes suites de prueba y mantener el proyecto ordenado.

#### 1. Crear archivo de variables

En Robot Framework es muy común guardar variables (y también keywords) en archivos con extensión `.resource`.  

Crea un archivo llamado `api_variables.resource`:

```robot
*** Variables ***
${BASE_URL}        https://api.miapp.com
${LOGIN_ENDPOINT}  /auth/login
${USERS_ENDPOINT}  /users

${USER}            admin
${PASSWORD}        12345

&{HEADERS}         Content-Type=application/json
```
### 🔹 Importar el recurso en la suite de pruebas
  - Ejemplo en el Archivo: `api_tests.robot`
```robot
*** Settings ***
Resource    api_variables.resource
Library     RequestsLibrary

*** Test Cases ***
Validar Login Exitoso
    # Aqui el resto de codigo

```

---

![variables-robot-framework](/Assets/Stage_2/WarmUp/variables.png)

---

## 2. Uso de keywords (Palabras Claves)


Los **User Keywords** son como funciones que tú mismo creas para **reutilizar pasos** en tus pruebas.  
Su sintaxis es muy parecida a la de los **Test Cases**.  

[Documentación oficial](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html#variables)

### 🔹 Tipos de Keywords en Robot Framework

En Robot Framework, los **keywords** son los bloques básicos de construcción para escribir pruebas.  
Se dividen en tres grandes tipos:  

---

#### 1️⃣ User Keywords (creadas por el usuario)

- **Definidas en la sección `*** Keywords ***`.**  
- Son como **funciones personalizadas** que combinan otros keywords.  
- Permiten **reutilizar lógica** y hacer el código más limpio.  

📌 Ejemplo:  

```robot
*** Keywords ***
Saludar Usuario
    [Arguments]    ${nombre}
    Log    Hola ${nombre}
```

#### 2️⃣ Keywords del core 
   - Vienen incluidas por defecto en Robot Framework.

   - No requieren importar librerías.

   - Sirven para tareas comunes como logs, validaciones o manejo de strings.

- 📌 Ejemplo:

```robot

*** Test Cases ***
Usando Keywords Nativas
    Log    Esto es un log
    Should Be Equal    5    5
    Catenate    Hola    Mundo
```
#### 3️⃣ Keywords de Librerías Externas (ej. RequestsLibrary, SeleniumLibrary)

   - Se importan en la sección *** Settings ***.

   - Añaden capacidades para automatizar APIs, Web, Mobile, DB, etc.

**Ejemplo con RequestsLibrary (para APIs):**

```robot

*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
Probar API con Requests
    ${response}=    GET    https://api.miapp.com/users
    Should Be Equal As Integers    ${response.status_code}    200
```
- Aqui por ejemplo se usa la keyword `GET` de la libreria `RequestsLibrary`

### 🔹 Sintaxis Keyword

#### 📌 Partes de un Keyword

##### 1. Nombre del Keyword
   - Es el identificador del bloque.  
   - Debe ser **claro y descriptivo**.  
   - Ejemplo: `Validar Respuesta de API`.

##### 2. `[Arguments]`
   - Se usan para recibir datos desde el test case.  
   - Sintaxis: `${variable}`.  
   - Puedes definir valores por defecto con `=`.  

- Ejemplo:  
```robot
  [Arguments]    ${usuario}    ${clave}=1234
``` 
##### 3. `[Documentation]`

   - Es la descripción del keyword.

   - Explica qué hace y en qué contexto usarlo.

   - Facilita el trabajo en equipo y el mantenimiento.

- Ejemplo:
```robot
   [Documentation]    Verifica el código de estado de la respuesta.
```

#### 4. Cuerpo (los pasos)

   - Aquí defines las instrucciones que ejecuta el keyword.

   - Pueden ser keywords nativos (Log, Should Be Equal), o de librerías (GET, POST).

- Ejemplo:
```robot
Log    Usuario: ${usuario}
Should Be Equal    ${clave}    1234
```

##### ✅ Buenas prácticas

- Usa nombres descriptivos en los keywords.

- Siempre agrega `[Documentation]`.

- Define valores por defecto en `[Arguments]` cuando tenga sentido.

- Mantén los keywords cortos y enfocados en una sola acción.

- Reutiliza: si repites pasos, conviértelo en keyword.

#### 🌟 Ejemplo completo

```robot
*** Keywords ***
Validar Estado de Respuesta
    [Arguments]    ${response}    ${codigo}=200
    [Documentation]    Verifica que el código de estado de una respuesta API sea el esperado.
    Log    Código esperado: ${codigo}
    Should Be Equal As Integers    ${response.status_code}    ${codigo}
```

- Nombre: Validar Estado de Respuesta.

- `[Arguments]`: recibe la respuesta y un código esperado con valor por defecto 200.

- `[Documentation]`: describe su propósito.

- Cuerpo: contiene las instrucciones.

--- 

### 🔄 Keywords con Return en Robot Framework

En Robot Framework, los keywords también pueden devolver valores `RETUN`. Esto es clave cuando necesitas usar el resultado en otro paso o test case.


#### 📌 ¿Cuándo un keyword devuelve un valor?

Un keyword devuelve un valor cuando dentro de su cuerpo usas:

- Set Variable (crea un valor en una variable y lo devuelve).

- `RETURN` (la forma más explícita de devolver algo).

Esto es útil cuando el keyword:

- Procesa datos y necesitas el resultado.

- Llama a una API y quieres usar el response.

- Calcula algo que otro test o keyword va a consumir.

##### 📝 Ejemplo simple con RETURN

```robot

*** Keywords ***
Obtener Codigo Estado
    [Arguments]    ${response}
    [Documentation]    Devuelve el código de estado de una respuesta API.
    ${codigo}    Set Variable    ${response.status_code}
    RETURN    ${codigo}
```
##### Uso en un test case:
```robot

*** Test Cases ***
Probar API Login
    ${resp}    GET    https://api.ejemplo.com/login
    ${codigo}    Obtener Codigo Estado    ${resp}
    Should Be Equal As Integers    ${codigo}    200
```

- 👉 Aquí, el keyword Obtener Codigo Estado devuelve el código y luego lo usamos en una validación.
##### ✅ Buenas prácticas con returns

- Usa RETURN solo cuando realmente necesites el valor.

- Nombra bien la variable de salida para que sea entendible.

- No mezcles muchas responsabilidades en un solo keyword. Mejor: un keyword que obtiene el dato, otro que lo valida.

---

![keywords-framework](/Assets/Stage_2/WarmUp/keywords.png)


## 3. Estructura Test cases 

[Documentación oficial](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html#creating-test-cases)

### 📌 ¿Qué es un Test Case?

Un test case es una prueba automatizada:

- Tiene un nombre claro.

- Define los pasos que se van a ejecutar.

- Puede incluir argumentos, documentación, y hasta un return en casos específicos.

### 🔑 Elementos principales de un test case

#### 1. Nombre del Test Case

   - Identifica la prueba.

   - Debe describir qué se está validando.

   - Ejemplo: Validar Login Exitoso.
#### 2. `[Documentation]`

   - Explica el objetivo de la prueba.

   - Útil para otros testers o para cuando revises en el futuro.

- Ejemplo:
```robot
   [Documentation]    Prueba que un usuario válido pueda iniciar sesión en la API.
```
#### 3. `[Tags]` (opcional pero recomendado)

- Etiquetas que clasifican tus pruebas.

- Ejemplo: smoke, regression, api.

- Ejemplo:
```robot
[Tags]    api    smoke
```
#### 4. Pasos (el cuerpo del test)

   - Aquí llamas a keywords nativos, librerías o keywords que creaste.

   - Cada paso es una instrucción.

- Ejemplo:
```robot
${resp}    GET    https://api.ejemplo.com/login
Should Be Equal As Integers    ${resp.status_code}    200
```
#### 5. Variables de salida (cuando necesitas capturar un valor)

   Puedes guardar resultados de keywords en variables.

- Ejemplo:
```robot
${token}    Extraer Token    ${resp}
```
#### 6 .Elementos en un Test Case con argumentos

   - Un argumento en un test case es un valor que puedes pasar desde fuera para que la prueba sea flexible.
   -  En vez de escribir 10 test cases para 10 usuarios, defines un solo test que recibe el usuario como argumento.
- Ejemplo
`[Arguments]`:Aquí defines qué variables recibirá tu test.

Sintaxis:
### 🌟 Ejemplo completo
```robot
*** Test Cases ***
Validar Login Con Credenciales
    [Documentation]    Prueba que distintos usuarios puedan autenticarse en la API.
    [Tags]    api    regression
    [Arguments]    ${user}    ${password}
    ${resp}    POST    https://api.ejemplo.com/login    data={"user": "${user}", "pass": "${password}"}
    Should Be Equal As Integers    ${resp.status_code}    200

```

#### ✅ Buenas prácticas en test cases

- Nombra los test cases como frases: fáciles de leer y entender.
- Agrega documentación: siempre explica qué valida la prueba.
- Usa tags: para organizar y ejecutar subconjuntos de pruebas.
- Mantén los tests cortos: si un test tiene demasiados pasos, probablemente necesites dividirlo en varios.
- Separa lógica de validación: usa keywords para evitar repetir pasos en múltiples tests.
- Usa nombres claros en los argumentos (`${user}, ${token}, ${id}` en lugar de `${arg1}`).
- Evita más de 3 o 4 argumentos, si son demasiados, mejor pásalos en un diccionario/JSON.
- Documenta siempre qué significa cada argumento.

## 4. Estructura de un proyecto

Cuando creas un proyecto en Robot, no todo va en un solo archivo. Lo organizamos en carpetas para que sea ordenado, reutilizable y fácil de mantener. 

[Documentacion oficial aquí](https://docs.robotframework.org/docs/examples/project_structure)

```pgsql
my_project
├── tests
│   ├── login.robot
│   ├── search.robot
│   └── checkout/
│       ├── checkout_basic.robot
│       ├── checkout_premium.robot
│
├── resources
│   ├── common.resource
│   ├── search.resource
│   ├── utils.py
│
├── data
│   ├── users.yaml
│   └── products.py
│
├── .gitignore
├── README.md
├── requirements.txt
```

### 🔑 1. Carpeta raíz (root folder)

Aquí están los archivos de configuración general:

- `requirements.txt` → Lista de dependencias (por ejemplo robotframework, robotframework-requests, etc).

- `README.md` → Explica el proyecto (para humanos, no para la máquina 😅).

- `.gitignore` → Le dice a Git qué archivos ignorar (logs, caches, etc).

>👉 Piensa en esta carpeta como “la mochila” donde llevas todo, pero dentro debes ordenar bien tus cuadernos (tests, recursos, datos).

### 🧪 2. Carpeta tests/

Aquí van tus casos de prueba (test suites).
Un test suite es básicamente un archivo .robot con uno o varios Test Cases.

- Ejemplo: `tests/login.robot`
```robot
*** Settings ***
Resource    ../resources/common.resource

*** Test Cases ***
Validar Login Correcto
    [Documentation]    Verifica que un usuario válido pueda iniciar sesión.
    [Tags]    api    smoke
    [Arguments]    ${user}    ${password}
    POST    https://api.demo.com/login    data={"user":"${user}","pass":"${password}"}
    Should Be Equal As Integers    ${resp.status_code}    200

```
>Crea una carpeta tests/ y dentro, un .robot por cada módulo (login, búsqueda, checkout).
>No mezcles todo en un solo archivo gigante.

### 🛠️ 3. Carpeta resources/

Aquí guardas los keywords reutilizables.
Piensa en ellos como “funciones” que puedes llamar desde varios tests.

- Ejemplo: `resources/common.resource`

```robot
*** Keywords ***
Login API
    [Arguments]    ${user}    ${password}
    ${resp}    POST    https://api.demo.com/login    data={"user":"${user}","pass":"${password}"}
    [Return]    ${resp}
```
>Si un paso se repite en muchos tests → conviértelo en un keyword dentro de resources/.
>Así evitas duplicar código y haces tu proyecto más limpio.

### 📊 4. Carpeta data/

Aquí guardas datos externos que tus pruebas van a usar.
Pueden ser archivos YAML, JSON o Python.

- Ejemplo: data/users.yaml

```yaml
admin:
  user: "admin"
  password: "1234"
guest:
  user: "guest"
  password: "guest123"
```
En tu test puedes cargarlo así:
```robot
*** Settings ***
Variables    ../data/users.yaml
```
>Nunca quemes datos sensibles (usuarios reales, contraseñas, tokens) dentro de los tests. Mejor guárdalos en data/.

### 📚 5. Importación y PythonPath

Robot necesita saber dónde buscar los recursos, librerías y variables.
Tienes varias formas:

   #### a) Usar rutas relativas
   ```robot
   *** Settings ***
   Resource    ../resources/common.resource
   Variables   ../data/users.yaml
   ```

   > El problema es que cuando tienes muchas carpetas, terminas con rutas llenas de ../../.

   #### b) Usar --pythonpath (recomendado ✅)

Si corres los tests desde la raíz, puedes decirle a Robot dónde buscar:

`robot --pythonpath . tests/`

**Esto significa:**

-  → busca desde la raíz.

- Entonces puedes importar más fácil:
```robot
*** Settings ***
Resource    resources/common.resource
Variables   data/users.yaml
```
>Usa siempre --pythonpath ., así tus imports son más cortos y bonitos.

### 🖥️ 6. Ejecutar los tests

Si estás en la carpeta raíz (my_project/):
```bash
robot --pythonpath . tests/login.robot
```

- O para correr todos los tests:
```bash
robot --pythonpath . tests/
```
### ✅ Buenas prácticas para novatos

- Separa: tests en tests/, keywords en resources/, datos en data/.

- Reutiliza keywords → no copies y pegues los mismos pasos en 20 tests.

- Documenta cada test y keyword → tu yo del futuro te lo agradecerá.

- Usa argumentos en tests y keywords para que sean más flexibles.

- Evita rutas absolutas → siempre mejor --pythonpath . o ${CURDIR}.

## 5. Keywords principales de la Requests Library

Todas la documentacion la puede ver [aqui](https://marketsquare.github.io/robotframework-requests/doc/RequestsLibrary.html)

### 🔹 GET (leer información)

```robot 
*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
Obtener Usuarios
    ${resp}=    GET    https://jsonplaceholder.typicode.com/users
    Log    ${resp.status_code}
    Log    ${resp.json()}
```

>👉 Se usa para consultar datos.

### 🔹 POST (crear recurso)
```robot
*** Test Cases ***
Crear Usuario
    ${body}=    Create Dictionary    name=Juan Perez    email=juan@qaxpet.com
    ${resp}=    POST    https://jsonplaceholder.typicode.com/users    json=${body}
    Log    ${resp.status_code}
    Log    ${resp.json()}
```

>👉 Se usa para enviar datos (ej. registrar un usuario).

### 🔹 PUT (actualizar todo un recurso)
```robot
*** Test Cases ***
Actualizar Usuario
    ${body}=    Create Dictionary    id=1    name=Nuevo Nombre    email=nuevo@test.com
    ${resp}=    PUT    https://jsonplaceholder.typicode.com/users/1    json=${body}
    Log    ${resp.status_code}
    Log    ${resp.json()}
```

>👉 Se usa para reemplazar completamente un recurso.

### 🔹 PATCH (actualizar parcialmente)
```robot
*** Test Cases ***
Actualizar Email Usuario
    ${body}=    Create Dictionary    email=parcial@test.com
    ${resp}=    PATCH    https://jsonplaceholder.typicode.com/users/1    json=${body}
    Log    ${resp.status_code}
    Log    ${resp.json()}
```

>👉 Se usa cuando solo quieres modificar un campo.

### 🔹 DELETE (eliminar recurso)
```robot
*** Test Cases ***
Eliminar Usuario
    ${resp}=    DELETE    https://jsonplaceholder.typicode.com/users/1
    Log    ${resp.status_code}
```

>👉 Se usa para borrar un recurso.

### ✅ Buenas prácticas para un aprendiz

- Siempre guardar la respuesta en ${resp} para validarla.
- Revisar el status code (200, 201, 204) según lo esperado.
- Usar ${resp.json()} para inspeccionar el contenido.
- Empezar probando con APIs públicas como jsonplaceholder.typicode.com.

## 6. Keywords clave de librerías core (BuiltIn, Collections y String)

Robot Framework viene con librerías Core, que son esenciales para cualquier tipo de test. Las más usadas son:

1. BuiltIn – Funciones generales para todo tipo de tests.   

   [Documentación Oficial](https://robotframework.org/robotframework/latest/libraries/BuiltIn.html)

2. Collections – Funciones para manejar listas y diccionarios

   [Documentación Oficial](https://robotframework.org/robotframework/latest/libraries/Collections.html)

3. String – Funciones para manipular cadenas de texto

   [Documentación Oficial](https://robotframework.org/robotframework/latest/libraries/String.html)

### 1️⃣ Librería BuiltIn

Es como tu navaja suiza de Robot Framework. Trae keywords que sirven para verificar, imprimir, esperar, y manejar el flujo del test.

[La documentacion oficial aquí](https://robotframework.org/robotframework/latest/libraries/BuiltIn.html)

#### Log

Muy útil para imprimir la respuesta completa de la API y ver qué nos devuelve.

```robot
   ${response}=    GET Request    https://reqres.in/api/users/2
   Log    ${response.json()}   
```

#### Should Be Equal / Should Not Be Equal

Para validar el status code o valores específicos.
```robot
${status}=    Get From Dictionary    ${response}    status_code
Should Be Equal    ${status}    200
```

#### Fail

Para forzar fallos si algo crítico no está presente en la API.
```robot
${user}=    Get From Dictionary    ${response.json()}    data
Run Keyword If    '${user}' == ''    Fail    No se encontró el usuario
```

>💡 Usa Log con variables dinámicas para ver su valor antes de hacer comparaciones.

### 2️⃣ Librería Collections

Se encarga de listas y diccionarios, súper útil si tu test maneja datos de múltiples elementos.

Cuando una API devuelve listas de usuarios, productos o items, Collections nos ayuda a iterar y validar.

[La documentacion oficial aquí](https://robotframework.org/robotframework/latest/libraries/Collections.html)


   #### Get From List

   Para acceder a un elemento específico de la lista.
   ```robot
   ${users}=    Get From Dictionary    ${response.json()}    data
   ${first_user}=    Get From List    ${users}    0
   Log    ${first_user}    # Muestra el primer usuario
   ```

   #### Get From Dictionary

   Para obtener campos dentro del JSON.
   ```robot
   ${name}=    Get From Dictionary    ${first_user}    first_name
   Should Be Equal    ${name}    Janet
   ```

   #### Append To List / Remove From List

Útil si necesitas construir listas de IDs o limpiar datos antes de otro test.

```robot
@{ids}=    Create List
Append To List    ${ids}    ${first_user['id']}
Log    ${ids}
```

>💡 Si la API devuelve 100 usuarios, puedes iterar con un loop y validar todos los emails o nombres sin repetir código.


### 3️⃣ Librería String

Aquí manipulamos cadenas de texto: extraer, reemplazar, verificar patrones.
[La documentacion oficial aquí](https://robotframework.org/robotframework/latest/libraries/String.html)

#### Should Contain / Should Not Contain

Ideal para verificar que un campo específico contenga cierto valor.
```robot
${email}=    Get From Dictionary    ${first_user}    email
Should Contain    ${email}    reqres.in
```

#### Replace String

Útil si quieres formatear un valor antes de compararlo.

```robot${clean_email}=    Replace String    ${email}    .in    .com
Log    ${clean_email}    # Modifica para validación específica
```

#### Convert To Lowercase / Convert To Uppercase

Evita errores por mayúsculas/minúsculas al validar nombres, emails o códigos.
```robot
${email_lower}=    Convert To Lowercase    ${email}
Should Contain    ${email_lower}    reqres.in
```

>💡 Antes de validar campos de la respuesta, normalízalos (lowercase, trim) para que tu test no falle por un detalle estético.

### ✅ Buenas practicas

- Siempre imprime la respuesta completa la primera vez con Log para ver su estructura.
- Usa Collections para JSON complejos, especialmente listas dentro de diccionarios.
- String te salva de comparaciones exactas, útil para campos dinámicos como tokens o emails.
- Combina todo: BuiltIn para validar status y flujo, Collections para datos, String para texto.
- Crea variables para endpoints y parámetros, así tus tests son fáciles de mantener y reusar.

## 7. Header en HTTP 
Un Header (o encabezado) es información adicional que se envía junto con la solicitud o respuesta de una API. No es el contenido principal, sino metadatos que indican cómo interpretar o manejar la solicitud/respuesta.

Piensa en el Header como la carta de presentación de tu petición: dice quién eres, qué esperas, cómo quieres los datos, etc.

### 1️⃣ Tipos de Headers más comunes

#### Authorization

- Para identificar al usuario o aplicación que hace la petición.

- Ejemplo: Token Bearer para autenticación

```makefile
Authorization: Bearer eyJhbGciOiJIUzI1NiIsIn...
```
#### Content-Type

Indica el tipo de datos que estamos enviando en la petición.

Ejemplo: JSON, XML, form-data
```pgsql
Content-Type: application/json
```

#### Accept

- Indica el tipo de datos que esperamos recibir en la respuesta.
```bash
Accept: application/json
```

#### User-Agent

- Indica qué cliente está haciendo la petición (por ejemplo, navegador o script).

#### Custom Headers

- Muchas APIs piden headers específicos, como X-API-KEY o X-Correlation-ID.

### 2️⃣ Cómo usar Headers en pruebas de APIs

- Siempre revisa la documentación de la API: cada servicio puede requerir headers distintos.

- Agrégalos a tu request según el tipo de prueba:

   - GET, POST, PUT, DELETE
   - Autenticación, tipo de contenido, filtros, etc.

- Ejemplo en Robot Framework con Requests Library:

```robot
*** Variables ***
${BASE_URL}     https://reqres.in/api
${HEADERS}      {"Content-Type": "application/json", "Authorization": "Bearer abc123"}

*** Test Cases ***
GET User With Header
    ${response}=    GET Request    ${BASE_URL}/users/2    headers=${HEADERS}
    Log    ${response.status_code}
    Log    ${response.json()}
```

###  ✅ Buenas practicas
- Headers cambian según entorno: Dev, QA, Prod → mantén variables para cada ambiente.
- Autenticación siempre en header, nunca en body, salvo que la API indique lo contrario.
- Valida headers en la respuesta: algunas APIs devuelven información útil como Content-Type o X-RateLimit-Remaining.
- Debugging fácil: imprime headers cuando algo falla; muchas veces el error viene de un header mal escrito.


![Header-http](/Assets/Stage_2/WarmUp/header.png)
-- 

## 8. Mini desafío

### Historia de Usuario:

Como tester, quiero poder crear un post, consultar un post específico y listar todos los posts, para validar que la API responde correctamente.

### Criterios de aceptación

1. Crear un post (POST /posts):
   - Status code: 201
   - Campos devueltos: id, title, body, userId

2. Obtener un post (GET /posts/1):
   - Status code: 200
   - Campos devueltos: id, title, body, userId
3.  Listar posts (GET /posts):
   - Status code: 200
   - La respuesta debe ser una lista de posts

4. Crear un proyecto estructurado con:
   - Test cases documentados, tags y con argumentos (si es necesario)
   - Usar variables para endpoints y payload en archivos `.resource`
   - Usar keywords reutilizables, con documentacion 
  
---

## 💡 **Tip Ninja For Testing:**  

### 1️⃣ Usar `Run Keyword And Ignore Error`

   - Cuando una API puede fallar temporalmente, evita que todo el test se detenga.

   ```robot
   ${result}=    Run Keyword And Ignore Error    GET Request    ${BASE_URL}/posts/9999    headers=${HEADERS}
   Log    Resultado: ${result}
   ````
   > Permite inspeccionar errores sin detener la ejecución completa.

### 2️⃣ Guardar datos de un test para usar en otro

   - Puedes crear un recurso y luego usar su ID en otro test case.
   ```robot
   ${post_id}=    Get From Dictionary    ${response.json()}    id
   Set Suite Variable    ${POST_ID}    ${post_id}
   ``` 
   >Facilita la integración de tests relacionados.

### 3️⃣ Validar respuestas JSON anidadas con loops
   - Cuando la API devuelve listas dentro de diccionarios, puedes iterar y validar varios elementos.
   ```robot
   @{comments}=    Get From Dictionary    ${response.json()}    comments
   FOR    ${comment}    IN    @{comments}
      Should Contain    ${comment['body']}    important
   END
   ```
   >Evita repetir código y permite validar todos los elementos de la respuesta.

### 4️⃣ Probar headers y status sin payload
   - Antes de enviar datos complejos, prueba la API solo con headers para entender la respuesta.
   ```robot
   ${response}=    GET Request    ${BASE_URL}/posts    headers=${HEADERS}
   Log Response    ${response}
   Validate Status Code    ${response}    200
   ```
   >Te ayuda a familiarizarte con la API antes de automatizar casos más complejos.

### 👈 Volver al [Stage 2](../README.md)
