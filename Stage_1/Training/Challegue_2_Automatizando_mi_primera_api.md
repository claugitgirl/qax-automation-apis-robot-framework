# Challenge 2: Automatizando mi primera Api.

## Introducción
En este challenge, tomarás los casos de prueba que creaste en Postman para la API de **ReqRes** y los automatizarás usando **Request** en Robot Framework con Python.  
El objetivo es que los estudiantes comprendan cómo convertir pruebas manuales en tests automatizados, validando tanto códigos de estado como contenido de la respuesta.

---

## Instrucciones

1. **Configura tu proyecto Request Library**
2. **Crea un archivo de tests**
   - por ejemplo `ReqResApiTests.robot`.
  
3. **Mapea los casos de prueba**
    - **CP01:** Listar usuarios (`GET /api/users`)
        - Verifica código HTTP 200.
        - Valida que cada usuario tenga `id`, `first_name`, `last_name` y `email`.
    - **CP02:** Registrar usuario (`POST /api/register`)
        - Envía un payload válido con email y password.
        - Verifica código HTTP 200.
        - Confirma que la respuesta contenga `id` y `token`.
    - **CP03:** Login de usuario (`POST /api/login`)
        - Envía credenciales válidas.
        - Verifica código HTTP 200.
        - Confirma que la respuesta contenga un `token`.

4. **Agrega validaciones**
    - Usa `statusCode()` para verificar el HTTP status.

5. **Ejecuta y verifica**
    - Corre tus tests.
    - Asegúrate de que todos los tests pasen y los resultados sean consistentes.
    - Si algún test falla, revisa la URL, payload y los criterios de aceptación.


---

💡 **Tip:** Antes de automatizar, siempre valida primero en Postman que los endpoints funcionen correctamente. Esto te ayuda a detectar errores de payload o URLs antes de escribir código.

### 👈 Volver al [Training](./README.md)