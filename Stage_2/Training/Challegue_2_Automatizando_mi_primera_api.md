# Challenge 2: Mi prmera Automatizacion de Apis en Request Library.
En este reto, tomarás los casos de prueba que creaste en Postman para la API de **ReqRes** en el primer [reto](Challegue_1_Probando_Postman.md) y los automatizarás usando **Request** en Robot Framework con Python.  
El objetivo es que el aprendiz comprendan cómo convertir pruebas manuales en tests automatizados, validando tanto códigos de estado como contenido de la respuesta.

---
CA-2 — Crear usuario con datos inválidos

Dado que envío POST /Account/v1/User con password que no cumple reglas o userName vacío,

Entonces la API responde con HTTP 400 y un mensaje de validación.

Medible: status_code == 400 y cuerpo contiene info de error.

CA-4 — Generar token con credenciales inválidas

Dado credenciales incorrectas,

Entonces la API responde con HTTP 401/400 y mensaje de autenticación fallida.

Medible: status_code en {400,401} y mensaje claro.


CA-6 — Acceso protegido sin token o con token inválido

Dado petición sin header Authorization o con Bearer <invalid>,

Entonces la API responde con HTTP 401 / 403 y no devuelve datos del usuario.

Medible: status_code en {401,403} y cuerpo con mensaje de acceso denegado.


## Instrucciones

1. Crear una carpeta para nuestro proyecto
2. Crear un ambiente virtual
3. Instalar las dependencias
4. Crear un archivo .robot
5. Escribe los Test Cases, agregando una correcta documentacion
6. Ejecuta y verifica:
    - Corre tus tests.
    - Asegúrate de que todos los tests pasen y los resultados sean consistentes.
    - Si algún test falla, revisa la URL, payload y los criterios de aceptación.
7. Subir archivo .robot y reporte en su carpeta correspondiente en el ./Delivery

### importante no subir .venv, debe estar en el .gitignore

### 👈 Volver al [Training](./README.md)
