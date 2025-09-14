# WarmpUp 1 - Configuración local e introducción a Python/Robot Framework


## Objetivo

El objetivo de este entrenamiento es introducir a los participantes en la automatización de pruebas con un enfoque práctico y progresivo. Iniciaremos con la instalación de Python y Robot Framework, asegurando un entorno de trabajo correcto. Luego, revisaremos los conceptos básicos de Python, esenciales para comprender la lógica de programación aplicada al testing. También exploraremos el API Testing en Postman, entendiendo cómo funcionan los endpoints y cómo validar sus respuestas. Finalmente, se abordará la introducción a Robot Framework y la Requests Library, para estructurar pruebas de APIs reutilizables y escalables, fortaleciendo así el perfil profesional en QA.


## Index

- [Preparando el Entorno para Python](#iPreparando-el-Entorno-para-Python) (Tiempo de lectura/practica: 10 minutos)  
- [Instalación de IDE](#ide-recomendados)  (Tiempo de practica: 10 minutos)  
- [Configuracion de ambiente virutal en Python](#configuración-del-ambiente-virtual-y-dependencias) (Tiempo de practica: 15 minutos)  
- [Introducción a Python](#introducción-a-python--conceptos-básicos-) (Tiempo de lectura/practica: 15 minutos)  
- Varibles y Tipos de Datos en Python (Tiempo de lectura: 10 minutos)

---
## Preparando el Entorno para Python

Antes de escribir código para pruebas, necesitamos tener Python listo.

### 🪟 Instalación en Windows:

1. Ir a [https://www.python.org/downloads/](https://www.python.org/downloads/).
2. Descargar la última versión estable.
3. Durante la instalación, **marcar la casilla "Add Python to PATH"**.
4. Verificar instalación:
   ```
      python --version
   ```
### 🍎 Instalación en Mac

1. **Abrir Terminal.**

2. **Instalar Homebrew** (si no lo tienes):

```
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   brew install python
```
3. Verificar instalación:
   ```
      python --version
   ```

### IDE Recomendados

Debes elegir una de las siguientes opciones según tu sistema operativo. En el enlace encontrarás el instalador correspondiente; simplemente descárgalo y sigue los pasos que se indican para completar la instalación.

- [VS Code](https://code.visualstudio.com/Download) → Ligero, extensiones para Python y control de versiones.

- [PyCharm Community Edition](https://www.jetbrains.com/pycharm/download/other.html) → Ideal si quieres un IDE especializado en Python.

### Configuración del Ambiente Virtual y Dependencias
Un ambiente virtual en Python (virtual environment o venv) es un espacio aislado donde puedes instalar y manejar librerías sin que afecten a otras aplicaciones o proyectos en tu computador.

Por defecto, cuando instalas Python, todas las librerías se agregan de manera global al sistema. Esto puede causar conflictos entre proyectos, ya que cada uno puede necesitar versiones diferentes de las mismas dependencias.

Con un ambiente virtual, cada proyecto tiene su propio “mini-Python”, con sus propias librerías y configuraciones. Así, puedes trabajar en varios proyectos al mismo tiempo sin preocuparte de incompatibilidades.

En Python, un ambiente virtual es como tu cocina privada: todo lo que instales ahí no afecta a otras cocinas (proyectos).

1. Crear un ambiente virtual

Para crear un ambiente virtual en Python es importante ubicarse primero en la carpeta donde estará tu proyecto. Esto se hace desde la terminal o línea de comandos, navegando con cd hasta la ruta que elegiste para guardar tu código.
Por ejemplo:

```
cd ruta/del/proyecto

```

```
python -m venv venv
```

2. Activarlo

🪟 En Windows:

```
venv\Scripts\activate
```

🍎 En Mac/Linux:

```
source venv/bin/activate
```

3. Instalar dependencias por separado

Una vez activado tu ambiente virtual, es momento de instalar las librerías necesarias para trabajar con Robot Framework y automatización de APIs. En este caso, lo hacemos con dos comandos diferentes, porque cada uno instala una dependencia específica.

Usando Pip, y que es ¿pip?: pip es el administrador de paquetes de Python.
Su nombre viene de “Pip Installs Packages” y es la herramienta que nos permite instalar, actualizar y desinstalar librerías o frameworks que no vienen incluidos en Python por defecto.

```
pip install robotframework
pip install robotframework-requests
```
- pip install robotframework 👉 Descarga e instala Robot Framework, la herramienta principal que usaremos para crear y ejecutar pruebas automatizadas.

- pip install robotframework-requests 👉 Agrega la librería Requests, que permite a Robot Framework interactuar con APIs (enviar peticiones, validar respuestas, manejar autenticación, etc.).

4. Instalar dependencias desde requirements.txt

Otra forma muy práctica de instalar todas las librerías necesarias para tu proyecto es usando un archivo llamado requirements.txt.

👉 Para que esto funcione, primero debes crear el archivo requirements.txt en la raíz de tu proyecto (es decir, en la misma carpeta donde estará tu código principal). Dentro de este archivo se listan, línea por línea, las librerías que quieres instalar.

Ejemplo de un requirements.txt:

```
robotframework==7.3.2
robotframework-requests==0.9.7
```
Luego, desde la terminal (y con tu ambiente virtual activo), instalas todo de una sola vez con:

```
pip install -r requirements.txt
```
### ¿Por qué es útil?

Permite compartir fácilmente las dependencias de un proyecto con otras personas (solo necesitan ejecutar ese comando).

Facilita la organización de librerías, especialmente cuando un proyecto crece y requiere muchas dependencias.

Es ideal para proyectos en equipo o cuando subes tu código a GitHub.

5. Guardar dependencias actuales en un requirements.txt
```
pip freeze > requirements.txt

```
👉 Lo que hace es listar todas las librerías y versiones que tienes instaladas en tu ambiente virtual y guardarlas dentro de un archivo llamado requirements.txt.

### ¿Por qué es útil?

Te permite documentar exactamente qué dependencias usa tu proyecto.

Facilita compartir el proyecto con otras personas: solo deben ejecutar pip install -r requirements.txt para tener el mismo entorno.

Es clave cuando subes un proyecto a GitHub o trabajas en equipo, ya que garantiza que todos los automatizadores tengan las mismas versiones de librerías.

## Introducción a Python – Conceptos Básicos 🐍

Python es un lenguaje de programación de alto nivel, interpretado, fácil de leer y ampliamente utilizado en **automatización, análisis de datos y desarrollo web**.  
En este módulo revisaremos los conceptos fundamentales que todo tester que quiera automatizar debe conocer.

---

## 1. Tipos de datos principales
Python tiene varios tipos de datos que permiten almacenar información de distintas formas:

| Tipo de dato | Ejemplo | Descripción |
|--------------|---------|-------------|
| `int`        | 10      | Enteros |
| `float`      | 3.14    | Números decimales |
| `str`        | "Hola"  | Cadenas de texto |
| `bool`       | True    | Booleanos (`True` o `False`) |
| `list`       | [1,2,3]| Listas ordenadas y mutables |
| `tuple`      | (1,2,3)| Tuplas ordenadas e inmutables |
| `dict`       | {"nombre":"Ana", "edad":25} | Diccionarios con pares clave-valor |

---

## 2. Inicialización de variables
En Python, no es necesario declarar el tipo de variable:
```python
edad = 25          # int
nombre = "Juan"    # str
precio = 19.99     # float
activo = True      # bool
```

### 👈 Volver al [Stage 1](../README.md)
