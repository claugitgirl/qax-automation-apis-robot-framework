#Challenge_1
## Que es?
En este reto vamos a practicar la automatización y prueba de APIs, una API pública para pruebas de usuarios y autenticación.
Historia de Usuario
Como tester de APIs,
Quiero poder registrar un usuario y hacer login. Para asegurarme de que la API funcione correctamente y que los datos de usuario sean consistentes.

Base_url: https://practice.expandtesting.com/notes/api

Criterios de Aceptación

Registro de usuario

El usuario debe poder crear una cuenta exitosamente.
El sistema debe confirmar que la cuenta fue creada.
Debe mostrarse un mensaje claro indicando éxito en el registro.
El nombre y correo ingresados deben reflejarse correctamente en la cuenta creada.
El sistema debe asignar un identificador único al nuevo usuario.
Luego del registro, el usuario queda listo para iniciar sesión.

Login de usuario

El usuario registrado debe poder iniciar sesión exitosamente.
El sistema debe confirmar que el inicio de sesión fue exitoso.
El usuario debe ver su información básica (nombre y correo).
El sistema debe entregar un token o permiso de acceso para continuar usando la aplicación.