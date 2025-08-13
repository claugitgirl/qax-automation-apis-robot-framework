
## ☕ Actividad: “Las primeras probaditas”

**Objetivo:** Entender la diferencia entre **QA**, **QC** y **Testing** usando la creación de un desayuno como analogía del desarrollo de software.

---
## ☕ Entregable 1: La Taza de Café Perfecta

**Objetivo:**  
Simular el ciclo **QA → QC → Testing** con un producto sencillo.

---

### 📋 Instrucciones
- **Cliente solicita:** *Café oscuro, sin leche, con 2 cucharadas de azúcar, servido caliente en taza de 250 ml.*  
- **Acciones:**  
  1. Revisar y documentar requisitos.  
  2. Definir proceso estándar y casos de prueba.  
  3. Construir el producto.  
  4. Verificar (QC) y corregir antes de probar.  
  5. Probar (Testing), reportar defectos y repetir si es necesario.  

###  🎯 Paralelismo con el desarrollo de software

- **Cliente/PO:** Pide el producto → “Quiero una taza de café oscuro con dos cucharadas de azúcar”.
- **Refinamiento / Planificación:** Aquí aclaramos dudas sobre el requisito antes de iniciar el sprint.
- **Desarrollo:** Construcción del café siguiendo el proceso definido.
- **QA:** Define procesos y estrategias para asegurar que el café cumpla los estándares antes de hacerlo.
- **QC:** Revisión del producto terminado para ver si cumple los estándares y corregir defectos.
- **Testing:** Validación del producto con casos de prueba y reporte de errores.
---

### ✅ Entregable final
Documento con:
- Requisitos iniciales.  
- Proceso definido.  
- Casos de prueba.  
- Defectos y correcciones.  

---
####  Con el primero le ayudo a empezar.
### 1️⃣ QA — *Prevención, orientado a procesos*  
**Meta:** Antes de empezar, asegurar que **todos** tengan claro el objetivo y cómo lograrlo.  
**En Scrum sería:** la ceremonia de refinamiento o, como muy tarde, la planificación.

**Acciones:**
- Preguntar y clarificar los requisitos:
  - ¿Oscuro significa sin leche?
  - ¿Las dos cucharadas son pequeñas o grandes?
  - ¿Debe servirse caliente? ¿A qué temperatura?
  - ¿Qué tamaño de taza?
- Definir el **proceso estándar** para preparar el café:
  1. Calentar agua a 90-95°C.
  2. Preparar café oscuro con X gramos/cucharadas.
  3. Añadir exactamente dos cucharadas de azúcar.
  4. Servir en taza limpia de 250 ml.

**Nota:** Aquí también se puede definir la estrategia de pruebas y casos de prueba esperados.

---

### 🔹 Accionables

#### **Fase QA (Prevención / Proceso)**
1. Recolectar requisitos del cliente:
   - Café oscuro.
   - Sin leche.
   - 2 cucharadas de azúcar.
   - Servido caliente.
   - Taza de 250 ml.
2. Validar requisitos:
   - Confirmar si la medida de “cucharada” es estándar.
   - Confirmar temperatura deseada.
3. Definir proceso de elaboración:
   - Lista de pasos para preparar el café.
   - Controles de calidad internos antes de entregar.
4. Diseñar casos de prueba:
   - Comprobar color, sabor, temperatura, cantidad y dulzor.


#### **Fase Testing (Validación / Producto final)**
7. Probar el café tal como lo recibiría el cliente:
   - Validar que cumple con los requisitos iniciales.
   - Registrar cualquier defecto.
8. Reportar defectos y reenviar a construcción si es necesario.
9. Re-test para validar correcciones.
10. Realizar pruebas de regresión (asegurar que cambios no dañen otros aspectos).

---


### 3️⃣ Construcción — *Desarrollo del producto*  
**Meta:** Ejecutar el proceso definido en QA para construir el producto (el café).  
En este punto **no se está probando**, solo **produciendo** el entregable.

**En paralelo al software:** Es como el equipo de desarrollo codificando la funcionalidad.

---

#### **Fase QC (Corrección / Producto)**
5. Revisar la primera versión del café antes de entregar:
   - Medir temperatura.
   - Revisar cantidad de azúcar.
   - Confirmar que no haya leche.
6. Si falla algo, corregir antes de pasar a testing.

### 3️⃣ QC — *Control de calidad, orientado al producto*  
**Meta:** Verificar que el producto **terminado** cumple los estándares antes de entregarlo.  
Aquí **sí se pueden corregir defectos** encontrados antes de darlo al cliente.

**Ejemplo:**  
- Verificar visualmente que es café oscuro (sin leche).  
- Revisar que la taza sea de 250 ml.  
- Medir temperatura.  
- Si hay un defecto (ej. le falta azúcar), **se corrige antes de entregar**.

**En software:** Revisiones de código, pruebas internas, verificación contra la especificación.

---

### 4️⃣ Testing — *Validación y reporte de defectos*  
**Meta:** Validar el producto final **como si fueras el usuario** y registrar defectos para corrección.  
Si el producto falla, **se devuelve a construcción** con un reporte de bug.

**Ejemplo:**  
1. Probar que el café está caliente y tiene el dulzor esperado.  
2. Confirmar que no hay leche.  
3. Medir que la taza es del tamaño acordado.

Si hay fallos:
- Se devuelve para corrección.
- Al recibir la nueva taza, se prueba el defecto corregido **y se hace regresión** (porque un cambio puede dañar otra cosa, ej. poner más azúcar y quemar el café).

**En software:** Ejecución de casos de prueba funcionales y de regresión, gestión de bugs, revalidación de fixes.

### 📦 Entregables

- **Documento de requisitos** con todas las preguntas aclaradas.
- **Mapa de proceso** o diagrama de flujo de la preparación del café.
- **Casos de prueba escritos** (mínimo 5).
- **Registro de defectos** encontrados y cómo fueron corregidos.



