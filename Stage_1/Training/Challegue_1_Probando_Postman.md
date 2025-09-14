# Probar endpoint en Postman

## Introducción
En este ejercicio vamos a practicar la automatización y prueba de APIs usando la plataforma **[ReqRes](https://reqres.in/)**, una API pública para pruebas de usuarios y autenticación.  
El objetivo es que los estudiantes construyan sus propios casos de prueba en **Postman**, explorando tanto operaciones de lectura (GET) como de escritura (POST) y validando respuestas de manera práctica.

---

## Historia de Usuario
**Como** tester de APIs,  
**Quiero** poder listar usuarios, registrar nuevos usuarios y realizar login en el sistema de prueba,  
**Para** asegurarme de que la API funcione correctamente y que los datos de usuario sean consistentes.

---

## Criterios de Aceptación
1. **Listar usuarios**:
    - GET `/api/users` debe devolver HTTP 200.
    - La lista de usuarios no debe estar vacía y cada usuario debe contener `id`, `first_name`, `last_name` y `email`.

2. **Registro de usuario**:
    - POST `/api/register` con payload válido devuelve HTTP 200.
    - La respuesta debe incluir un `id` y un `token`.

3. **Login de usuario**:
    - POST `/api/login` con credenciales válidas devuelve HTTP 200.
    - La respuesta debe contener un `token` para autenticación.

---

## Challenge para el estudiante
💡 **Objetivo del challenge:**  
Usando **Postman** como herramienta de prueba, construye **tres casos de prueba** basados en la historia de usuario y criterios de aceptación:

1. **CP01:** Listar usuarios y validar que cada usuario tenga `id`, `first_name`, `last_name` y `email`.
2. **CP02:** Registrar un nuevo usuario y validar que la respuesta contenga `id` y `token`.
3. **CP03:** Realizar login con credenciales válidas y verificar que se genere un `token`.

**Mensaje para el estudiante:**
> "Usa esta historia de usuario como guía para crear tus propios casos de prueba en Postman. Asegúrate de validar códigos HTTP, revisar campos obligatorios en la respuesta y anotar cualquier comportamiento inesperado. Una vez que tengas los tests funcionando, estarás listo para automatizarlos usando Rest Assured."

### 👈 Volver al [Training](./README.md)