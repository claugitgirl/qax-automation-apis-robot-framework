# Uso de token y generacion de request body dinamicos

En este ejercicio, vamos a dar un paso más allá en la automatización de pruebas de APIs utilizando Robot Framework y la Requests Library.
El reto se centrará en la **[Book Store API](https://demoqa.com/swagger/)**, donde trabajaremos con autenticación basada en tokens y aprenderemos a generar dinámicamente cuerpos de peticiones (JSON). Esto nos permitirá acercarnos a escenarios mucho más realistas y similares a los que un QA se encontrará en su vida laboral.

Al finalizar este ejercicio, los participantes podrán:

  - Comprender cómo funciona el flujo de autenticación con tokens en APIs modernas.
  - Implementar la obtención y almacenamiento de un token para reutilizarlo en múltiples peticiones.
  - Construir payloads dinámicos para registrar usuarios, añadir libros y realizar validaciones complejas.
  - Automatizar escenarios de negocio más avanzados (login ➝ guardar token ➝ consumir endpoints protegidos ➝ validar respuestas).
  - Aplicar buenas prácticas en la gestión de variables, recursos y keywords reutilizables dentro de un proyecto de Robot Framework.
  - Estar mejor preparados para enfrentar retos reales de automatización de APIs en entornos corporativos.

---

## Historia de Usuario

- Título: Registro y acceso seguro a la Book Store API

  Como usuario/automatizador de pruebas,
  quiero poder registrar un usuario, obtener un token de autenticación y consumir endpoints protegidos con ese token,
  para verificar que la API maneja correctamente el alta de usuarios, la emisión de tokens y el acceso autorizado a información sensible.

- BaseUrl:https://demoqa.com

## Flujo principal

- POST `/Account/v1/User` → crear usuario con userName y password.

- POST `/Account/v1/GenerateToken` → obtener token JWT con userName y password.

- GET `/Account/v1/User/{userId}` → obtener información del usuario, usando Authorization: Bearer <token>.

## Coleccion Postman

> Descargar e importar la colección: [Api Testing - Book Store - QAX.postman_collection](/Assets/Stage_2/Training/Exercise_2/Api%20Testing%20-%20Book%20Store%20-%20QAX.postman_collection.json)

## Casos de prueba

- CP-1 — Crear usuario exitosamente

  **Dado** que tengo con un userName único y una password válida
  **Cuando**  envío POST /Account/v1/User,
  **Entonces** la API responde con HTTP 201 y devuelve userId (UUID)

  Esperado: status_code == 201 y respuesta contiene una clave userId.



- CP-2 — Generar token válido

  **Dado** que tengo credenciales correctas de un usuario ya creado,
  **Cuando** que envío POST /Account/v1/GenerateToken ,
  **Entonces** la API responde con HTTP 200 y devuelve un token.

  Esperado: status_code == 200 y token existe

- CP-3 — Obtener info del usuario con token válido

  **Dado** que tengo un token válido y un userId validos
  **Cuando** envío GET /Account/v1/User/{userId} con header Authorization: Bearer <token>,
  **Entonces** la API responde con HTTP 200 y devuelve el JSON del usuario.

  Esperado: status_code == 200 y respuesta contiene userID igual al {userId} consultado.


---

### 💡 Tip para tester:


---

### 👈 Volver al [Training](./README.md)
