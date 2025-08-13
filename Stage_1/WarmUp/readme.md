# Instalación y Configuración Inicial de Robot Framework y Requests Library 🐍✨

## Index

- [Bienvenida](#bienvenida) (Tiempo de lectura: 3 minutos)  
- [Instalando Python](#instalando-python) (Tiempo de lectura: 5 minutos)  
- [Instalando Robot Framework](#instalando-robot-framework) (Tiempo de lectura: 4 minutos)  
- [Instalando Requests Library](#instalando-requests-library) (Tiempo de lectura: 4 minutos)  
- [Verificando la instalación](#verificando-la-instalación) (Tiempo de lectura: 3 minutos)  
- [Primer test de ejemplo](#primer-test-de-ejemplo) (Tiempo de lectura: 10 minutos)  
- [Tips de ninja](#tips-de-ninja) (Tiempo de lectura: 5 minutos)  

---

## Bienvenida

¡Bienvenido/a a tu primer paso en la automatización de APIs con **Robot Framework**!  
En esta sesión no aprenderemos teoría de APIs (eso ya lo conoces), sino cómo preparar tu entorno para automatizar pruebas de manera eficiente y profesional.

---

## Instalando Python

Robot Framework y Requests Library funcionan sobre **Python**, así que lo primero es asegurarnos de tenerlo instalado.

1. Descarga Python desde su [sitio oficial](https://www.python.org/downloads/).  
2. Asegúrate de marcar la opción **Add Python to PATH** al instalar.  
3. Verifica la instalación ejecutando en tu terminal:

```bash
python --version
pip --version
```

Si ambos comandos devuelven versiones, ¡perfecto! Python está listo.

## Instalando Robot Framework
Robot Framework es nuestro motor de automatización. Para instalarlo:

```bash
pip install robotframework
Para verificar que se instaló correctamente:
```


```bash
robot --version
```
### 💡 Tip de Ninja: 
   - Usa un entorno virtual (venv) para evitar conflictos con otras librerías de Python.

### Instalando Requests Library
Requests Library nos permite interactuar con APIs desde Robot Framework.

```bash
pip install robotframework-requests
```
Para verificar:

```bash
pip show robotframework-requests
```
Verificando la instalación

Crea un archivo de prueba llamado test_robot_setup.robot con el siguiente contenido mínimo:

```python
   *** Settings ***
   Library    RequestsLibrary

   *** Test Cases ***
   Check API Setup
      Create Session    google    https://www.google.com
      ${response}=    Get Request    google    /
      Should Be Equal As Integers    ${response.status_code}    200
```
Ejecuta el test:

```bash
robot test_robot_setup.robot
```
Si el test pasa, ¡tu entorno está listo para automatizar APIs!


Empieza con APIs simples y ve aumentando la complejidad gradualmente.

Mentor de QA Coaching
[Luis Carlos Marín Campos]
[+57 315 2938051]

markdown
Copiar
Editar
