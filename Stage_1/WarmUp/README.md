# Instalación y Configuración Inicial de Robot Framework y Requests Library 🐍✨


## Bienvenida

¡Bienvenido/a a tu primer paso en la automatización de APIs con **Robot Framework**!  
En esta sesión no aprenderemos teoría de APIs (eso ya lo conoces), sino cómo preparar tu entorno para automatizar pruebas de manera eficiente y profesional.


## Index

- [Preparando el Entorno para Python](#iPreparando-el-Entorno-para-Python) (Tiempo de lectura: 5 minutos)  
- Hola Mundo Python (Tiempo de lectura: 5 minutos)
- Varibles y Tipos de Datos en Python (Tiempo de lectura: 10 minutos)


---
##  Preparando el Entorno para Python

Antes de escribir código para pruebas, necesitamos tener Python listo.

### Instalación en Windows:
1. Ir a [https://www.python.org/downloads/](https://www.python.org/downloads/).
2. Descargar la última versión estable.
3. Durante la instalación, **marcar la casilla "Add Python to PATH"**.
4. Verificar instalación:
   ```
      python --version
   ```
### 🚀 Instalación y Configuración de Python en Mac

## 🖥 Instalación en Mac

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

### 💻 IDE Recomendados

- VS Code → Ligero, extensiones para Python y control de versiones.

- PyCharm → Ideal si quieres un IDE especializado en Python.

### 📦 Configuración del Ambiente Virtual y Dependencias
En Python, un ambiente virtual es como tu cocina privada: todo lo que instales ahí no afecta a otras cocinas (proyectos).

1. Crear un ambiente virtual
```
python -m venv venv
```
2. Activarlo
   En Windows:

```
venv\Scripts\activate
```

En Mac/Linux:

```
source venv/bin/activate
```
3. Instalar dependencias por separado

```
pip install robotframework
pip install robotframework-requests
```
4. Instalar dependencias desde requirements.txt

```
pip install -r requirements.txt
```
5. Guardar dependencias actuales en un requirements.txt
```
pip freeze > requirements.txt
```

# Introducción a Python – Conceptos Básicos 🐍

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
