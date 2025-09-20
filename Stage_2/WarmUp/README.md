# 🌱 WarmpUp 2 - Uso de Variables, keywords y estructuras de proyecto.

El objetivo de este calentamiento es que tengas una visión clara y práctica de cómo estructurar pruebas automatizadas con Robot Framework en el contexto de APIs, entendiendo desde lo más básico hasta lo más usado en proyectos reales: 
  - Aprenderás a manejar variables (simples, listas y diccionarios) para reutilizar datos; a diferenciar los tipos de keywords (propias, de librerías externas y personalizadas)
  - Cómo usarlas estratégicamente; a organizar correctamente un proyecto y trabajar con argumentos para hacer tus casos de prueba más dinámicos.
  - Exploraremos las keywords más importantes de la Requests Library.


## Index

1. [Uso de variables nativas](#1-uso-de-variables-nativas) (Tiempo de lectura/practica: 10 minutos)  
2. [Uso de keywords (Palabras Claves)](#2-uso-de-keywords-palabras-claves) (Tiempo de lectura/practica: 10 minutos)  
3. [Estructura Test cases](#3-estructura-test-cases) (Tiempo de lectura/practica: 10 minutos)  
4. [Estructura de un proyecto](#4-estructura-de-un-proyecto) (Tiempo de lectura/practica: 10 minutos) 
5. [Keywords más importantes de la Requests Library](#5-keywords-más-importantes-de-la-requests-library) (Tiempo de lectura/practica: 10 minutos) 
6. [Keywords clave de librerías core](#6-keywords-clave-de-librerías-core-builtin-collections-y-string)
7. [Header en HTTP](#7-header-en-http) (Tiempo de lectura/practica: 10 minutos) 
8. [Mini desafío](#mini-desafío)(Tiempo de lectura/practica: 35 minutos) 
9. [Tips Ninja For Testing](#-tip-ninja-for-testing)
---

## 1. Uso de variables nativas

Imagina que estás armando una caja de herramientas 🧰 para tus pruebas automatizadas. Cada herramienta la guardas con un nombre para poder usarla después, y no andar repitiendo todo de nuevo.  
Eso mismo son las **variables**: valores que guardamos con un nombre para poder reutilizarlos en cualquier parte de nuestros tests.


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

![variables-robot-framework](Variables-Robot-Framework.png)

---

## 2. Uso de keywords (Palabras Claves)

- tipos
- uso
- caracterisiticas
- implementacion con ejemplos

## 3. Estructura Test cases 

- caracterisiticas
- implementacion con ejemplos

## 4. Estructura de un proyecto

- carpetas
- buenas practicas
- link de documentacion

## 5. Keywords más importantes de la Requests Library

- funcionalidad
- uso
- implmentacion

## 6. Keywords clave de librerías core (BuiltIn, Collections y String)

- funcionalidad
- uso
- implmentacion

## 7. Header en HTTP 

## 8 . Mini desafío

Los mini desafíos están diseñados para que pongas en práctica conceptos clave de automatización y testing de manera rápida y enfocada. No son proyectos largos, sino ejercicios concretos que te ayudarán a reforzar habilidades y a perder el miedo a la práctica.

### 1. Python 🐍
Objetivo: practicar inicialización de variables, tipos de datos y funciones básicas (print, type, len, input).

   #### Instrucciones:

   1. Crea un archivo llamado mi_ficha.py.

   2. Dentro, guarda tu información en variables:

      - Tu nombre (str)

      - Tu edad (int)

      - Si estás estudiando automatizacion en apis (bool)

      - Tu lista de hobbies (list)

   3. Muestra la información en pantalla con print().

   4. Usa type() para imprimir el tipo de cada variable.

   5. Pregunta al usuario con input() cuál es su hobby favorito y agrega ese hobby a tu lista.

   6. Muestra cuántos hobbies hay en total usando len().

   7. Cambiar el valor de edad sumándole 1 (como si hubieras cumplido años) y vuelve a mostrarlo en pantalla.

### 2. Postman 📨

Objetivo: familiarizarse con el flujo de trabajo de importar colecciones y ejecutar requests.

#### Instrucciones:

En la carpeta `warmup/`, busca el archivo stage_1_warmup_qax.json.

1. Abre Postman en tu máquina o en el cliente web

2. Haz clic en Import (arriba a la izquierda).

3. Selecciona Upload Files y carga el archivo warmup_collection.json.

4. Verifica que la colección Api Testing - QAXPERT aparece en tu panel izquierdo.

Ejecuta al menos una petición de la colección para confirmar que la importación fue exitosa.

---

## 💡 **Tip Ninja For Testing:**  

### 1. Uso de variables en Robot Framework  
- 📝 Usa variables para no repetir valores (URLs, tokens, datos de prueba).  
- 🔑 Prefiere `${variables}` para valores simples y `@{listas}` cuando necesites manejar varios datos.  
- 💡 Truco: guarda el `token` de autenticación en una variable y reutilízalo en todos los tests.  

### 2. Tipos de keywords y sus características  
- 📦 Los keywords son como funciones: si un paso lo repites más de 2 veces → conviértelo en keyword.  
- 🎯 Divide keywords en: *acciones* (ej. “Hacer Login”) y *validaciones* (ej. “Verificar Respuesta OK”).  
- 🤖 Usa keywords propios + keywords de librerías → combina lo mejor de ambos mundos.  

### 3. Estructura de un proyecto en Robot Framework  
- 🗂️ Separa en carpetas: `tests/`, `resources/`, `variables/`. Así no tendrás caos.  
- ⚡ Usa un `resource.robot` con todos los keywords comunes → menos repetición.  
- 🛠️ Mantén un archivo de configuración con la URL base, así puedes cambiar de ambiente (dev, qa, prod) fácil.  

### 4. Test cases y argumentos  
- 📋 Nombra tus test cases como una frase clara: *“Crear cuenta con datos válidos”*.  
- ⚡ Usa argumentos en tus keywords para que sean dinámicos → más reusables.  
- 💡 Truco: si un test se parece al otro, usa el mismo keyword pero pásale diferentes argumentos.  

### 5. Ejecuta tus pruebas con la opción `-d` 
   Para generar reportes y logs detallados que te muestran TODO lo que pasó.  

-

### 👈 Volver al [Stage 2](../README.md)
