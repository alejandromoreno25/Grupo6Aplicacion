
# SPRINT NÚMERO CUATRO - PROYECTO INTERMODULAR (LAZYTRIP)
**Análisis de Requisitos y Diseño de la Solución**

---

## Datos Identificativos y Metadatos del Proyecto
* **Nombre del Proyecto Software:** LazyTrip
* **Ciclo Formativo y Grupo:** 2.º DAM
* **Convocatoria / Año Académico:** 2026 / 2027
* **Periodo de Ejecución del Sprint 4:** 02/12/2026 al 18/12/2026
* **Fecha de Defensa:** 21/12/2026
* **Repositorio Central de Código:** `https://github.com/alejandromoreno25/Grupo6Aplicacion`
* **Tablero Ágil (Sprint Board):** `https://github.com/users/alejandromoreno25/projects/3/views/9`


---

## 1. Análisis de Requisitos
En este Sprint 4 damos el salto desde la planificación operativa y prototipado hacia la ingeniería formal de **LazyTrip**, fijando con precisión qué debe hacer el sistema y bajo qué restricciones antes de implementar la lógica definitiva y la persistencia en producción.

### 1.1. Identificación de Usuarios y Perfiles
A continuación se mapean todos los actores humanos y sistemas externos que interactuarán con **LazyTrip**, definiendo su nivel de acceso y objetivos dentro del dominio de planificación de viajes:

LazyTrip trabaja con tres perfiles: dos humanos y uno de sistema. El viajero registrado agrupa a las *user personas* del Sprint 2 

| ID Perfil | Nombre del Perfil / Actor | Tipo | Descripción y Objetivos Principales | Nivel de Privilegios / Alcance |
|---|---|---|---|---|
| USR-01 | Usuario Invitado | Humano | Abre la app sin iniciar sesión para ver si le sirve. Explora destinos sugeridos, prueba el Paso 1 (destino, fechas y viajeros) y puede registrarse. | Solo lectura del contenido público. No puede guardar viajes ni ver itinerarios hasta registrarse. |
| USR-02 | Usuario Registrado / Viajero | Humano | Usuario principal. Crea viajes con destino, fechas, viajeros y presupuesto por persona; consulta alojamientos dentro de su presupuesto y el itinerario día a día; añade actividades, sube fotos y gestiona sus viajes. | Lectura y escritura solo sobre sus propios datos, perfil, viajes, itinerarios y fotos. Puede borrar su cuenta y sus datos. |
| SYS-01 | Servicio Externo / API | Sistema | Servicios externos que usa la app: Firebase (registro, inicio de sesión, viajes y fotos), APIs de alojamientos y lugares (precios, restaurantes y actividades en tiempo real) y Google Maps (ubicaciones y rutas). | Acceso autenticado. Cada viajero solo accede a sus datos en Firebase. Claves de API en .env, fuera del repositorio. Las APIs externas no reciben datos personales. |

User personas

| User Persona | Qué necesita sobre todo | Requisitos que más le afectan |
|---|---|---|
|  viajera joven / estudiante | Gastar lo mínimo y organizarlo todo desde el móvil | RF-07, RF-08, RF-15 |
|  viajero familiar / trabajador | Planificar rápido un viaje para varias personas | RF-05, RF-09, RF-17 |
|  viajera sénior / con movilidad reducida | Alojamientos accesibles y una app fácil de usar | RF-08, RNF-03 |

## 1.2. Requisitos funcionales

| ID | Módulo / Área | Descripción del Requisito Funcional | Perfil(es) | Criterio de Verificación |
|---|---|---|---|---|
| RF-01 | Acceso | Registrarse con nombre, correo y contraseña. | USR-01 | Se crea la cuenta en Firebase. Si el correo ya existe, muestra un error. |
| RF-02 | Acceso | Iniciar y cerrar sesión, manteniéndola abierta entre usos. | USR-02 | Con datos correctos entra; al reabrir la app sigue dentro. |
| RF-03 | Acceso | Recuperar la contraseña por correo. | USR-02 | Llega el enlace y se puede entrar con la nueva contraseña. |
| RF-04 | Exploración | Ver destinos sugeridos sin cuenta. | USR-01, USR-02 | Se ven sin iniciar sesión y al tocar uno se rellena el Paso 1. |
| RF-05 | Paso 1 | Crear un viaje con destino, fechas y horas de llegada y salida y número de viajeros. | USR-01, USR-02 | Los datos elegidos aparecen en los campos. |
| RF-06 | Paso 1 | Validar el Paso 1 al pulsar «Continuar». | USR-01, USR-02 | Con errores los muestra y no avanza; sin errores pasa al Paso 2. |
| RF-07 | Paso 2 | Indicar el presupuesto máximo por persona y el estilo de viaje. | USR-02 | Se guardan en el viaje. |
| RF-08 | Alojamientos | Ver alojamientos de la API que entran en el presupuesto, con filtro de accesibles. | USR-02 | Ninguno supera el presupuesto; con el filtro, todos son accesibles. |
| RF-09 | Itinerario | Generar un itinerario día a día con actividades, horas, precios y total por día. | USR-02 | Hay un día por cada día del viaje y el total cuadra. |
| RF-10 | Itinerario | Ver restaurantes cercanos y abrir su ubicación en Google Maps. | USR-02 | El botón abre el mapa en el restaurante. |
| RF-11 | Itinerario | Añadir una sugerencia a un día. | USR-02 | Aparece en el día y el botón cambia a «Añadido». |
| RF-12 | Itinerario | Cambiar o quitar una actividad. | USR-02 | Desaparece del día y el total se recalcula. |
| RF-13 | Mis viajes | Ver la lista de viajes guardados. | USR-02 | Solo salen los viajes del usuario. |
| RF-14 | Mis viajes | Editar o borrar un viaje (con confirmación). | USR-02 | Los cambios se guardan; el borrado quita el viaje de la lista. |
| RF-15 | Resumen | Ver el coste total del viaje frente al presupuesto. | USR-02 | Indica cuánto sobra o falta. |
| RF-16 | Diario | Subir fotos a cada día del viaje. | USR-02 | La foto aparece en el día elegido. |
| RF-17 | Exportación | Descargar el itinerario en PDF. | USR-02 | Se genera un PDF que se puede abrir y compartir. |

## 1.3. Requisitos no funcionales

Además de qué hace la app, hay que fijar cómo de bien lo hace. Hemos tomado como base las categorías del SOW y las hemos pasado a una app móvil.

| ID | Categoría | Descripción del Requisito No Funcional | Métrica / Umbral Objetivo | Método de Comprobación |
|---|---|---|---|---|
| RNF-01 | Rendimiento | Las pantallas cargan rápido y la app nunca se queda congelada mientras lee o guarda datos (riesgo R-02 del Sprint 3). | Carga del itinerario ≤ 2 s con conexión 4G. Las llamadas a las APIs externas tienen un tiempo máximo de espera de 5 s. Todas las operaciones de datos son asíncronas. | Flutter DevTools en pestaña Performance y pruebas en un móvil real. |
| RNF-02 | Seguridad | Toda la comunicación viaja cifrada y las contraseñas nunca se guardan en texto plano, ni en la base de datos ni en el móvil. | HTTPS / TLS 1.2 o superior. Contraseñas gestionadas por Firebase Authentication, que las guarda con *hash* Pendiente: comprobar y subir `firestore.rules`; las reglas de seguridad de Firestore por usuario no constan en el repositorio. | Revisión de las reglas de Firestore con el emulador de Firebase y revisión del código (no hay contraseñas guardadas en local). |
| RNF-03 | Usabilidad y Accesibilidad | La interfaz es clara, funciona con lectores de pantalla y la puede usar una persona mayor o con poca visión. | WCAG 2.1 nivel AA [2]: contraste ≥ 4,5:1 en textos, botones de al menos 48 × 48 dp, etiquetas para TalkBack/VoiceOver y textos que se pueden ampliar hasta el 200 % sin cortarse. | Accessibility Scanner de Android, pruebas con TalkBack y *tests* de Flutter con `Semantics`. |
| RNF-04 | Compatibilidad | La app funciona igual en los móviles más habituales. | Android 8.0 (API 26) o superior e iOS 15 o superior. Pantallas de 360 a 430 dp de ancho, sin desbordamientos. | Matriz de pruebas en emuladores de varios tamaños y en al menos un móvil real. |
| RNF-05 | Mantenibilidad | El código está organizado por capas, documentado y revisado por otro compañero antes de entrar en `develop`. | 100 % de cambios mediante *Pull Request* aprobado. `flutter analyze` sin avisos. Cobertura de pruebas ≥ 70 % en la capa de datos. | Historial de GitHub, `flutter analyze` y `flutter test --coverage`. |
| RNF-06 | Fiabilidad | Si algo falla, sin conexión, una API externa que no responde o devuelve un error, error del servidor, la app muestra un mensaje claro y no se cierra. | 0 cierres inesperados en las pruebas. Cada error muestra un mensaje en español y una opción de «Reintentar». | Pruebas con el modo avión activado y con repositorios falsos que simulan una API caída o lenta. |
| RNF-07 | Localización | Toda la app está en español y usa los formatos de España. | Fechas `dd/mm/aaaa`, horas en formato de 24 h y precios en euros con coma decimal. | Revisión visual de todas las pantallas y pruebas de las funciones de formato. |
| RNF-08 | Privacidad | Solo se piden los datos necesarios y el usuario puede borrar su cuenta y todos sus datos. | Datos personales: solo nombre y correo. Borrado completo de cuenta, viajes y fotos en un máximo de 30 días desde que se pide [3. | Revisión del formulario de registro y prueba de borrado de cuenta. |


## 1.4. Reglas de negocio

Algunas ya están programadas en el `ViajeValidator` y el `ItinerarioProvider` del Sprint 3.

| ID | Nombre de la Regla | Descripción Exacta de la Restricción / Política | Requisitos Asociados |
|---|---|---|---|
| RN-01 | Unicidad de cuenta | No pueden existir dos cuentas con el mismo correo electrónico. | RF-01 |
| RN-02 | Contraseña segura | La contraseña debe tener al menos 8 caracteres e incluir como mínimo una letra y un número. | RF-01, RF-03 |
| RN-03 | Llegada no pasada | La fecha de llegada no puede ser anterior al día de hoy. Ya implementada en `ViajeValidator` y en el `SelectorFechaField` (`fechaMinima`). | RF-05, RF-06, RF-14 |
| RN-04 | Salida posterior a la llegada | La fecha y hora de salida deben ser posteriores a la fecha y hora de llegada. Si coinciden, también es un error. Ya implementada en `ViajeValidator`. | RF-05, RF-06, RF-14 |
| RN-05 | Número de viajeros | Un viaje tiene entre 1 y 6 viajeros, que es lo que permite el selector del Paso 1. | RF-05, RF-06 |
| RN-06 | Presupuesto válido | El presupuesto máximo por persona debe ser mayor que 0 €. | RF-07 |
| RN-07 | Ajuste al presupuesto | La suma del alojamiento y las actividades, por persona, no puede superar el presupuesto máximo. Si no hay ninguna combinación posible, se avisa al usuario y se le propone subir el presupuesto o acortar el viaje. | RF-08, RF-09, RF-15 |
| RN-08 | Coste del día | El coste estimado de un día es la suma de los precios de sus actividades. El coste total del viaje es la suma de todos los días. | RF-09, RF-12, RF-15 |
| RN-09 | Colocación de sugerencias | Una sugerencia añadida se coloca 2 horas después de la última actividad del día (a las 10:00 si el día está vacío) y nunca más tarde de las 22:00. No se puede añadir dos veces la misma sugerencia al mismo día. Ya implementada en `ItinerarioProvider`. | RF-11 |
| RN-10 | Propiedad de los datos | Cada viajero solo puede ver, editar o borrar sus propios viajes, itinerarios y fotos. | RF-13, RF-14, RF-16 |
| RN-11 | Borrado de viajes | Para eliminar un viaje, el usuario tiene que confirmarlo. Al borrarlo se eliminan también su itinerario y sus fotos. | RF-14, RF-16 |
| RN-12 | Fotos del diario | Cada día admite como máximo 20 fotos en formato JPG o PNG y de hasta 10 MB cada una. | RF-16 |
| RN-13 | Guardar requiere cuenta | Un invitado puede rellenar el Paso 1, pero para guardar el viaje tiene que registrarse o iniciar sesión. Al hacerlo, el borrador no se pierde. | RF-01, RF-04, RF-05 |

## 1.5. Casos de uso o historias de usuario

Para modelar la interacción funcional de **LazyTrip**, se ha elaborado el Diagrama de Casos de Uso UML (versionado en `/docs/diagrams/`) junto con el catálogo detallado de Historias de Usuario (HU). Todas las historias han sido definidas siguiendo los criterios **INVEST** (*Independiente, Negociable, Valiosa, Estimable, Pequeña y Comprobable*) y especifican sus criterios de aceptación mediante el lenguaje estructurado **Gherkin** (*Dado / Cuando / Entonces*).

### Diagrama de Casos de Uso UML

![Diagrama de Casos de Uso - LazyTrip](../docs/diagrams/casos_de_uso_lazytrip.png)
*El diagrama de casos de uso se encuentra en `docs/diagrams/casos_de_uso_lazytrip.png`.*

---

### Catálogo de Historias de Usuario

#### HU-01 — Registrarme
* **Descripción:** Como invitado, quiero crear una cuenta, para guardar mis viajes.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que estoy en el registro, **cuando** pongo nombre, un correo nuevo y una contraseña válida, **entonces** se crea la cuenta y entro en la app.
  * **Escenario 2 (Error / Borde):** **Dado** que el correo ya está registrado, **cuando** intento usarlo, **entonces** veo «Ya existe una cuenta con este correo» y no se crea.
* **Requisitos vinculados:** `RF-01`, `RN-01`, `RN-02`.

#### HU-02 — Iniciar sesión
* **Descripción:** Como viajero, quiero iniciar sesión y que la app me recuerde, para no escribir la contraseña cada vez.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que tengo cuenta, **cuando** pongo mis datos correctos, **entonces** entro y al reabrir la app sigo dentro.
  * **Escenario 2 (Error / Borde):** **Dado** que me equivoco de contraseña, **cuando** pulso «Entrar», **entonces** veo «Correo o contraseña incorrectos».
* **Requisitos vinculados:** `RF-02`, `RF-03`.

#### HU-03 — Crear un viaje
* **Descripción:** Como viajero, quiero indicar destino, fechas y viajeros, para que la app prepare mi viaje.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que estoy en el Paso 1, **cuando** relleno todo bien y pulso «Continuar», **entonces** paso al Paso 2.
  * **Escenario 2 (Error / Borde):** **Dado** que la salida es anterior a la llegada, **cuando** pulso «Continuar», **entonces** veo el error y no avanzo, sin perder los datos.
* **Requisitos vinculados:** `RF-04`, `RF-05`, `RF-06`, `RN-03`, `RN-04`, `RN-05`, `RN-13`.

#### HU-04 — Indicar mi presupuesto
* **Descripción:** Como viajera con poco dinero, quiero poner un máximo por persona, para que todo se ajuste a lo que puedo pagar.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que estoy en el Paso 2, **cuando** pongo 300 € y un estilo, **entonces** se guardan en el viaje.
  * **Escenario 2 (Error / Borde):** **Dado** que dejo el presupuesto en 0 €, **cuando** pulso «Continuar», **entonces** veo un error y no avanzo.
* **Requisitos vinculados:** `RF-07`, `RN-06`.

#### HU-05 — Ver alojamientos dentro de mi presupuesto
* **Descripción:** Como viajera con movilidad reducida, quiero ver alojamientos accesibles que pueda pagar, para no perder tiempo con los que no me sirven.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que mi presupuesto es 400 €, **cuando** activo «Accesible», **entonces** solo veo alojamientos accesibles de 400 € o menos.
  * **Escenario 2 (Error / Borde):** **Dado** que no hay ninguno en mi presupuesto, **cuando** abro «Alojamientos», **entonces** veo un aviso para cambiar el presupuesto o las fechas.
* **Requisitos vinculados:** `RF-08`, `RN-07`.

#### HU-06 — Consultar mi itinerario
* **Descripción:** Como viajero con poco tiempo, quiero un plan para cada día con horas y precios, para no tener que organizarlo yo.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que tengo un viaje de 3 días, **cuando** toco «DÍA 2», **entonces** veo sus actividades, el total del día y restaurantes cercanos.
  * **Escenario 2 (Error / Borde):** **Dado** que la API no responde, **cuando** abro el itinerario, **entonces** veo un error con «Reintentar» y la app no se cierra.
* **Requisitos vinculados:** `RF-09`, `RF-10`, `RF-17`, `RN-08`.

#### HU-07 — Añadir una actividad
* **Descripción:** Como viajero, quiero añadir sugerencias a un día, para adaptar el plan a mis gustos.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que la última actividad es a las 16:00, **cuando** añado una sugerencia, **entonces** se coloca a las 18:00.
  * **Escenario 2 (Error / Borde):** **Dado** que ya la he añadido, **cuando** lo intento otra vez, **entonces** no se duplica.
* **Requisitos vinculados:** `RF-11`, `RF-12`, `RN-09`.

#### HU-08 — Gestionar mis viajes
* **Descripción:** Como viajero, quiero ver, editar y borrar mis viajes, para tenerlos al día.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que tengo dos viajes, **cuando** borro uno y confirmo, **entonces** desaparece de la lista.
  * **Escenario 2 (Error / Borde):** **Dado** que voy a borrar un viaje, **cuando** pulso «Cancelar», **entonces** no se borra.
* **Requisitos vinculados:** `RF-13`, `RF-14`, `RF-15`, `RN-10`, `RN-11`.

#### HU-09 — Guardar fotos del viaje
* **Descripción:** Como viajero, quiero subir fotos a cada día, para tener mis recuerdos ordenados.
* **Criterios de Aceptación:**
  * **Escenario 1 (Camino feliz):** **Dado** que estoy en el día 2, **cuando** subo una foto, **entonces** aparece en ese día.
  * **Escenario 2 (Error / Borde):** **Dado** que el día ya tiene 20 fotos, **cuando** subo otra, **entonces** veo que he llegado al máximo.
* **Requisitos vinculados:** `RF-16`, `RN-12`.

## 1.6. Priorización de requisitos

| ID Requisito / HU | Prioridad MoSCoW | Valor de Negocio (1-5) | Esfuerzo / Complejidad (1-5) | Sprint Objetivo | Justificación |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **RF-01 / HU-01** | Must | 5 | 2 | Sprint 5 | Habilitador indispensable para crear cuentas en Firebase y conservar borradores del Paso 1. |
| **RF-02 / HU-02** | Must | 5 | 2 | Sprint 5 | Necesario para autenticar al viajero y mantener la sesión iniciada de forma segura. |
| **RF-03 / HU-03** | Should | 3 | 2 | Sprint 6 | Mejora la experiencia de soporte permitiendo restablecer contraseñas olvidadas por correo. |
| **RF-04 / HU-04** | Could | 3 | 2 | Sprint 6 | Permite explorar destinos sugeridos como invitado antes de registrarse. |
| **RF-05, RF-06 / HU-05** | Must | 5 | 3 | Sprint 5 | Paso 1 del flujo principal: configurar destino, fechas/horas de llegada y salida y viajeros (1-6). |
| **RF-07 / HU-06** | Must | 5 | 2 | Sprint 5 | Paso 2 del flujo principal: fijar presupuesto máximo por persona (> 0 €) y estilo de viaje. |
| **RF-08 / HU-07** | Must | 5 | 3 | Sprint 5 | Consulta de alojamientos reales filtrados por presupuesto y accesibilidad desde API externa. |
| **RF-09 / HU-08** | Must | 5 | 4 | Sprint 6 | Núcleo de LazyTrip: generación del itinerario organizado por días en formato 24h y costes. |
| **RF-10 / HU-09** | Should | 4 | 3 | Sprint 6 | Búsqueda de restaurantes cercanos mediante API externa y apertura directa en Google Maps. |
| **RF-11 / HU-10** | Should | 4 | 3 | Sprint 6 | Inserción automática de actividades sugeridas respetando márgenes horarios y límite de las 22:00. |
| **RF-12 / HU-11** | Must | 4 | 2 | Sprint 6 | Edición o borrado de actividades del día con recálculo automático del subtotal diario y total. |
| **RF-13 / HU-12** | Must | 4 | 2 | Sprint 6 | Consulta del listado privado de viajes guardados ordenados por fecha en Firestore. |
| **RF-14 / HU-13** | Must | 4 | 2 | Sprint 6 | Edición o eliminación segura (con diálogo de confirmación) de viajes y sus datos asociados. |
| **RF-15 / HU-14** | Should | 4 | 2 | Sprint 7 | Comparativa visual entre gasto acumulado y presupuesto máximo para controlar el dinero disponible. |
| **RF-16, RF-17 / HU-15** | Could | 3 | 4 | Sprint 7 | Diario fotográfico por día (máx. 20 fotos JPG/PNG ≤ 10 MB) y exportación del plan a PDF *offline*. |

---

## 1.7. Matriz de trazabilidad de requisitos

La siguiente matriz vincula cada requisito funcional y no funcional con las historias de usuario redactadas, las reglas de negocio aplicables, los componentes/colecciones de Firebase y los casos de prueba previstos:

| ID Req. | Tipo | ID HU | Reglas de Negocio | Componente / Módulo | Colección Firestore / Servicio | Caso de Prueba Previsto |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **RF-01** | Funcional | HU-01 | RN-01, RN-02, RN-13 | `AuthModule` | Firebase Auth / `usuarios` | **CP-01:** Registro válido con conservación de borrador y rechazo de correo duplicado. |
| **RF-02** | Funcional | HU-02 | — | `AuthModule` | Firebase Auth (Persistencia sesión) | **CP-02:** Login válido, persistencia al cerrar app y aviso ante credenciales inválidas. |
| **RF-03** | Funcional | HU-03 | RN-02 | `AuthModule` | Firebase Auth (`sendPasswordResetEmail`) | **CP-03:** Envío de enlace de recuperación y control de formato inválido/sin red. |
| **RF-04** | Funcional | HU-04 | — | `ExploreModule` | Catálogo estático / `destinos_sugeridos` | **CP-04:** Selección de destino sugerido sin sesión y reintento ante fallo de red. |
| **RF-05, RF-06** | Funcional | HU-05 | RN-03, RN-04, RN-05, RN-13 | `TripWizardModule` / `ViajeValidator` | Borrador local / `viajes` | **CP-05:** Validación de destino, fechas futuras, salida > llegada y viajeros (1-6). |
| **RF-07** | Funcional | HU-06 | RN-06 | `TripWizardModule` | `viajes` (`presupuesto`, `estilo`) | **CP-06:** Guardado de presupuesto > 0 € y bloqueo ante importes ≤ 0 €. |
| **RF-08** | Funcional | HU-07 | RN-07 | `AccommodationService` | API Externa Alojamientos (`SYS-01`) | **CP-07:** Filtrado por presupuesto y accesibilidad, y control de *timeout* (> 5 s). |
| **RF-09** | Funcional | HU-08 | RN-07, RN-08 | `ItineraryGenerator` | `viajes/{id}/dias` | **CP-08:** Generación diaria en formato 24h, cálculo de subtotales y alerta de exceso. |
| **RF-10** | Funcional | HU-09 | — | `PlacesService` | API Lugares (`SYS-01`) / Google Maps | **CP-09:** Listado de restaurantes cercanos, apertura en Maps y manejo de *timeout* (5 s). |
| **RF-11** | Funcional | HU-10 | RN-08, RN-09 | `ItineraryEditor` | `viajes/{id}/dias/actividades` | **CP-10:** Inserción automática (+2 h) y bloqueo si supera las 22:00 o está duplicada. |
| **RF-12** | Funcional | HU-11 | RN-08 | `ItineraryEditor` | `viajes/{id}/dias/actividades` | **CP-11:** Edición/borrado de actividad y recálculo a 0,00 € si el día queda vacío. |
| **RF-13** | Funcional | HU-12 | RN-10 | `MyTripsModule` | `viajes` (query por `usuario_id`) | **CP-12:** Listado exclusivo de viajes del usuario y estado vacío sin viajes. |
| **RF-14** | Funcional | HU-13 | RN-10, RN-11 | `MyTripsModule` | `viajes` + Firebase Storage | **CP-13:** Borrado en cascada tras confirmación y conservación al cancelar diálogo. |
| **RF-15** | Funcional | HU-14 | RN-07, RN-08 | `BudgetSummaryModule` | `viajes` (`coste_total` vs `presupuesto`) | **CP-14:** Cálculo exacto de saldo sobrante o déficit respecto al presupuesto. |
| **RF-16, RF-17** | Funcional | HU-15 | RN-10, RN-12 | `DiaryExportModule` | Firebase Storage / Generador PDF | **CP-15:** Subida JPG/PNG (≤ 10 MB, máx. 20/día) y generación de PDF descargable. |
| **RNF-01** | No Funcional | HU-07, HU-09 | — | `ExternalApiClient` | Peticiones HTTPS con *timeout* 5 s | **CP-RNF-01:** Verificación de tiempo de respuesta y fallback ante latencia > 5 s. |
| **RNF-02** | No Funcional | HU-02, HU-12 | — | `FirebaseSecurityRules` | Reglas Firestore (`request.auth.uid`) | **CP-RNF-02:** Bloqueo de lectura/escritura sobre viajes pertenecientes a otro `uid`. |
| **RNF-03** | No Funcional | HU-07 | — | `AccessibilityFilter` | Interfaz accesible + filtro alojamientos | **CP-RNF-03:** Auditoría de accesibilidad WCAG 2.1 AA y funcionamiento del filtro. |
| **RNF-06** | No Funcional | HU-02 a HU-04, HU-07, HU-09, HU-15 | — | `ErrorHandler` | Mensajes localizados en español | **CP-RNF-06:** Comprobación de errores controlados sin cierres inesperados (*crashes*). |
| **RNF-07** | No Funcional | HU-06, HU-08, HU-11, HU-14 | — | `CurrencyFormatter` | Precisión decimal en euros (`0,00 €`) | **CP-RNF-07:** Validación de cálculos aritméticos de subtotales y presupuestos. |

---

## 2. Diseño de la Solución

## 2.1. Visión general de la arquitectura

La figura siguiente resume la organización del sistema por capas. Las pantallas recogen la interacción con el usuario. El Provider mantiene el estado compartido de la sesión y del viaje. La lógica de negocio aplica las reglas del itinerario y del presupuesto. Los repositorios y modelos separan el acceso a datos del resto de la aplicación. Firebase (Auth, Firestore y Storage) y las APIs externas forman la arquitectura objetivo. En el estado actual, parte de los datos procede de un mock JSON local, por lo que esa parte no debe presentarse como persistencia definitiva.

![UML de arquitectura y componentes de LazyTrip](../docs/diagrams/arquitectura-componentes-sprint4.png)

*Figura 1. Arquitectura y componentes de LazyTrip. Se distingue la arquitectura objetivo (Firebase y APIs) del estado actual (mock JSON).*

* **Capa de presentación (Cliente):** Aplicación multiplataforma (Android / Web SPA) que implementa la interfaz de usuario, el asistente de creación de viajes en dos pasos, el motor local de validación de reglas de negocio (`ViajeValidator`), el cálculo dinámico de presupuestos y la generación local de documentos **PDF** para consulta *offline*.
* **Capa de servicios backend (Firebase BaaS):**
  * **Firebase Authentication:** Gestiona el registro, inicio de sesión persistente y restablecimiento de contraseñas por correo electrónico (`USR-01` → `USR-02`).
  * **Cloud Firestore:** Base de datos documental NoSQL en la nube que almacena los perfiles de usuario, viajes, itinerarios diarios y actividades, protegiendo la privacidad mediante **Firestore Security Rules** vinculadas al `uid` autenticado.
  * **Firebase Cloud Storage:** Almacenamiento de objetos en la nube destinado a las fotografías JPG/PNG (≤ 10 MB) subidas al diario de cada día del viaje.
* **Capa de integraciones externas (`SYS-01`):** Conexión directa mediante HTTPS desde el cliente hacia servicios de terceros con límite de espera (*timeout*) de 5 segundos: API de alojamientos (con filtrado de accesibilidad), API de lugares/restaurantes cercanos y lanzamiento de rutas en **Google Maps**.
* **Entorno de ejecución y despliegue:** El código fuente y la documentación técnica se gestionan en GitHub mediante flujo GitFlow (`develop` / `main`), integrando las reglas de seguridad de Firestore y configuración de entorno mediante variables seguras sin exponer claves privadas en el repositorio.


### 2.2. Arquitectura Software
---
#### 2.2.1. Patrón arquitectónico utilizado

1. **Adecuación al tamaño del equipo (5 personas) y plazos del proyecto:** Al desacoplar las vistas de la lógica de estado y del acceso a Firebase, los 5 integrantes pueden trabajar de forma concurrente en los distintos módulos funcionales (Acceso, Asistente Paso 1-2, Itinerario Diario y Diario/Exportación PDF) sin colisiones de código y con facilidad para probar validaciones de negocio de forma aislada.
2. **Separación de responsabilidades:**
   * **View (Interfaz de Usuario):** Renderiza las pantallas (exploración, pasos de configuración, pestañas por día del itinerario, resumen económico) y captura eventos del usuario sin contener lógica de negocio.
   * **ViewModel / State Management:** Gestiona el estado reactivo de la pantalla (borradores de viaje del invitado, recálculo en tiempo real de subtotales diarios al añadir o borrar actividades, estados de carga y mensajes de error en español).
   * **Domain / Validators (`ViajeValidator`):** Encapsula las reglas de negocio puras de LazyTrip (coherencia de fechas y horas, límite de 1 a 6 viajeros, restricción horaria hasta las 22:00, límite de 20 fotos por día y 10 MB por imagen) con total independencia de la base de datos.
   * **Data / Repositories & External Services:** Abstrae las operaciones CRUD contra **Cloud Firestore**, la subida de archivos a **Firebase Storage**, la autenticación en **Firebase Auth** y las peticiones HTTP a las APIs externas de alojamientos y restaurantes.

#### 2.2.2. Componentes y Módulos
Correspondencia entre los módulos lógicos y la estructura de carpetas del repositorio:

| Capa | Componente / Módulo | Ruta en Repositorio | Responsabilidad Principal | Dependencias Internas |
| :--- | :--- | :--- | :--- | :--- |
| **Presentación** | Screens & Widgets | `lib/screens/`, `lazytrip_widgets/` | Renderizado declarativo de vistas, captura de eventos de usuario y visualización de estados. | Providers |
| **Estado / Control** | Providers / Controllers | `lib/data/providers/` | Gestión del estado de pantalla, coordinación de flujos asíncronos y notificación reactiva a la UI. | Validators, Repositories |
| **Negocio** | Validators & Services | `lib/data/validators/` | Aplicación de reglas de negocio (`RN-XX`), saneamiento y validación previa a persistencia. | Models |
| **Datos** | Repositories & Models | `lib/data/repositories/`, `lib/data/models/` | Abstracción del acceso a datos, mapeo de entidades y comunicación con la base de datos/API. | SGBD / SDK Cliente |

#### 2.2.3. Comunicación entre Componentes
* **Protocolos y formatos:** `Pendiente: especificar protocolo HTTPS/REST o SDK sobre TLS, intercambio en JSON UTF-8, manejo de Futures/Streams]`.
* **Convenciones de rutas / operaciones y códigos de estado:** `Pendiente: detallar endpoints /api/v1/... y verbos GET, POST, PUT/PATCH, DELETE con códigos 200, 201, 204, 400, 401, 403, 404, 409, 500, o contratos de métodos del repositorio]`.
* **Flujos petición-respuesta (Diagramas de Secuencia UML):**
  1. *Flujo crítico 1 (Autenticación / Inicio de sesión):*
     `Pendiente: diagrama de secuencia de autenticación.`
  2. *Flujo crítico 2 (Operación transaccional principal - Creación/Guardado de Viaje):*
     `Pendiente: diagrama de secuencia de creación de viaje.`

### 2.3 Base De Datos
---
#### 2.3.1 Diseñar el Modelo Conceptual De La Base De Datos

En nuestro proyecto utilizamos **Cloud Firestore**, que es una base de datos NoSQL orientada a documentos. Su funcionamiento se basa en dos conceptos principales:

- **Colecciones:** Son contenedores que agrupan elementos del mismo tipo, como si fueran carpetas en las que dentro tienen documentos con los datos.
- **Documentos:** Son cada uno de los registros concretos dentro de una colección. Los documentos funcionan en un formato clave-valor muy parecido a un archivo JSON. Además, son flexibles: un documento puede tener campos que otro documento de la misma colección no tiene, permitiendo añadir información específica según las necesidades de cada registro.

La idea principal detrás de NoSQL es modelar los datos pensando en cómo los va a leer la aplicación. En lugar de dividirlo todo en muchas tablas para evitar repetir datos, en Firestore agrupamos la información de forma que, cuando el usuario abre una pantalla, la app pueda traer todo lo que necesita en el menor número de lecturas posible, logrando así una aplicación mucho más rápida y eficiente.

Para el almacenamiento de datos de **LazyTrip** hemos elegido Cloud Firestore, la base de datos NoSQL orientada a documentos de Firebase. Para comenzar, organizamos la información en colecciones, documentos y subcolecciones pensando siempre en cómo la aplicación va a leer y mostrar esos datos en pantalla.

Además, al estar desarrollada la app en **Flutter**, usar Firebase nos permite conectar Android, iOS y escritorio a la misma base de datos en tiempo real usando un único código base.

![NoSQL](../assets/DiseñoNoSQL.png)

---
#### 2.3.2 Definir el Modelo Lógico Documental

Siguiendo los patrones de lectura y escritura de la aplicación:

- El acceso principal es por clave-valor; aunque recuperamos usuarios por su `uid`, la aplicación necesita realizar consultas filtradas por campos como todos los viajes de un usuario.
- Los datos son jerárquicos: un viaje es una entidad jerárquica que contiene un alojamiento obligatorio, se divide en varios días y cada día contiene múltiples actividades. Además, cuando el usuario abre la pantalla de un viaje, la aplicación necesita leer toda esa información agrupada por entidad de forma rápida.
- Las relaciones entre entidades son estrictamente jerárquicas y lineales.

**Diseño de colecciones y documentos**

- **Colección `usuarios`**
  - Guardaremos los datos básicos de cada persona en una colección raíz llamada `usuarios`, usando como identificador de cada documento el propio `uid` que genera Firebase Authentication.
  - Usaremos el campo `nombre_usuario` para mostrarlo en la interfaz, el campo `email` para identificar la cuenta, el campo `rol` para controlar los permisos dentro de la app (`usuario` o `administrador`) y `creado_en` de tipo `Timestamp` para llevar el registro de cuándo se dio de alta.
  - En lugar de guardar contraseñas nosotros mismos (lo cual sería un riesgo de seguridad), dejaremos que **Firebase Authentication** gestione el inicio de sesión y el cifrado de credenciales de forma segura.

- **Colección `viajes`**
  - Los viajes irán en otra colección raíz llamada `viajes` para que sea mucho más sencillo hacer consultas globales, filtrar viajes por usuario o incluso compartir viajes entre varios usuarios en el futuro.
  - Usaremos el campo `usuarioId` para vincular cada viaje con su dueño en la colección `usuarios`.
  - Para guardar el destino usaremos `destino_nombre` y un campo `destino_ubicacion` de tipo `GeoPoint` que guarda la latitud y longitud juntas. Esto está diseñado así para evitar confusiones con ciudades que tienen el mismo nombre en distintos países (como Córdoba en España frente a Córdoba en Argentina): la app consultará la API de Google Maps y guardará las coordenadas exactas en Firestore. Así no tendremos que llamar a la API cada vez que el usuario abra su viaje.
  - En lugar de tener fecha y hora en campos separados como en SQL, usaremos `fecha_llegada` y `fecha_salida` de tipo `Timestamp`, ya que en Firestore este tipo de dato ya almacena tanto el día como la hora exacta.
  - También guardaremos `num_viajeros`, `presupuesto_persona` y `estilo_viaje` para personalizar las recomendaciones del itinerario.

- **Objeto `alojamiento`**
  - Será un campo obligatorio de tipo Mapa (objeto) llamado `alojamiento` dentro del propio documento de cada viaje, ya que todo viaje cuenta siempre con un alojamiento asignado en formato clave-valor.
  - Dentro de ese objeto guardaremos `bookingHotel_id` para identificarlo en la API de Booking.com, `nombreHotel`, `precioTotal` y `url_booking`. De este modo, cuando la app descargue la información de un viaje, ya se trae los datos del hotel en una única lectura, ahorrando peticiones a Firebase y haciendo que la pantalla cargue al instante.

- **Subcolección `dias`**
  - Como un viaje se divide en varios días, crearemos una subcolección llamada `dias` dentro de cada documento de `viajes`.
  - Cada documento representará un día concreto del itinerario con el campo `numero_dia` para poder ordenarlos fácilmente en pantalla, y `fecha_concreta` de tipo `Timestamp` para mostrar el día del calendario correspondiente.

- **Subcolección `actividades`**
  - Dentro de cada día crearemos otra subcolección llamada `actividades`. Esto nos permite tener tantos planes como quiera el usuario sin que el documento principal del viaje se vuelva demasiado pesado.
  - Guardaremos el campo `googlePlace_id` (el identificador único que nos devuelve la API de Google Places), `nombreLugar` para mostrarlo en la tarjeta de la app y `costeMedio` para poder calcular el gasto total del viaje.
  - De nuevo, para la localización usaremos el tipo nativo `GeoPoint` en el campo `ubicacion` con las coordenadas exactas que nos dé Google Maps, lo que nos permitirá pintar las paradas en el mapa sin repetir llamadas a la API.
  - Por último, usaremos el campo `numRutaItinerario` (número) para guardar el orden en el que el usuario debe visitar cada sitio ese día.
---
#### 2.3.3 Modelo Físico

**1. Configuración y ubicación del entorno**

La base de datos se ha creado en **modo producción** y en la ubicación multi-región **`eur3` (Europa)**. Esta decisión se toma por tres motivos principales: primero, para que los datos viajen más rápido y haya menos latencia para los usuarios; segundo, porque tener los servidores en Europa permite cumplir con el **Reglamento General de Protección de Datos (RGPD)**; y tercero, porque al delegar el inicio de sesión en **Firebase Authentication** no es necesario guardar contraseñas en nuestra base de datos, aumentando la seguridad del sistema.

**2. Equivalente al esquema y reglas de seguridad**

Como Firestore es una base de datos NoSQL sin esquema rígido, no se utiliza un archivo SQL tradicional para crear tablas vacías, sino que las colecciones se crean automáticamente cuando la aplicación guarda el primer dato.

Para sustituir ese control de estructura y permisos que en SQL darían las sentencias de creación y restricciones, se ha configurado y publicado un archivo de **reglas de seguridad** en el servidor. Este archivo actúa como un filtro obligatorio antes de cualquier lectura o escritura y resuelve tres cosas clave:

- **Control de los tres tipos de usuario:**
  - **Administrador:** Tiene un campo de rol marcado como `administrador` en su perfil, lo que le da permiso total para leer y modificar datos cuando sea necesario para tareas de gestión o soporte.
  - **Usuario registrado:** Solo puede ver, crear, editar y borrar su propio perfil y los viajes que le pertenecen, impidiendo que un usuario acceda a la información de otro.
  - **Usuario invitado:** No guarda absolutamente nada en la base de datos. Al no tener sesión iniciada, las reglas de seguridad le bloquean por completo cualquier acceso a Firestore. Su única función es generar y descargar el itinerario en PDF, que se ejecuta directamente en la memoria del dispositivo en la app. Se ha hecho así para no llenar la base de datos con registros temporales que no se van a reutilizar, ahorrar costes y reducir riesgos de seguridad.

**3. Organización física de los datos**

- **Raíz y contenedores:** La base de datos se organiza en dos colecciones principales en la raíz: `usuarios` (para los perfiles de registrados y administradores) y `viajes` (para los itinerarios guardados). Dentro de cada documento de viaje cuelgan dos niveles de subcolecciones: los `dias` del itinerario y, dentro de cada día, sus `actividades`.
- **Claves e identificadores:** Cada documento de usuario utiliza como clave principal el identificador único que genera Firebase Authentication al registrarse. Por su parte, los viajes utilizan un identificador automático creado por Firestore y guardan en su interior la referencia al identificador del usuario propietario para poder relacionarlos. El reparto de carga y la escalabilidad horizontal los gestiona Firestore de forma automática dentro de la región europea.
---
#### 2.3.4 Diccionario de datos

En una base de datos NoSQL como **Cloud Firestore**, no existe un archivo que obligue a todas las tablas a tener siempre las mismas columnas. Por eso, el diccionario de datos funciona como el manual de referencia oficial para todo el equipo.

**1. Colección raíz: `usuarios`**

- **Ruta:** `/usuarios/{userId}`
- **Clave principal:** `userId` (coincide con el `uid` que genera Firebase Authentication).
- **Responsable del dato (Data Owner):** El propio usuario registrado (para sus datos personales) y el Administrador (para la gestión del campo `rol`).
- **Nota de negocio:** Los usuarios invitados no generan ningún documento en esta colección; solo se registran aquí los usuarios registrados y los administradores.

| Campo | Tipo físico | Obligatorio | Definición de negocio / Origen / Reglas de uso |
| :--- | :--- | :--- | :--- |
| `userId` (ID doc) | `String` | Sí | Identificador único del usuario generado por Firebase Auth. Se usa como clave de enlace con sus viajes. |
| `nombre` | `String` | Sí | Nombre o alias que introduce el usuario en el formulario de registro para personalizar la app. |
| `email` | `String` | Sí | Correo electrónico usado para iniciar sesión en Firebase Auth (copiado para mostrarlo en el perfil). |
| `rol` | `String` | Sí | Nivel de permisos del usuario. Valores permitidos: `"user"` (por defecto al registrarse) o `"admin"`. Define el acceso en las reglas de seguridad. |
| `fecha_registro` | `Timestamp` | Sí | Fecha y hora exacta en la que se creó la cuenta, generada por el servidor (`serverTimestamp()`). |

**2. Colección raíz: `viajes`**

- **Ruta:** `/viajes/{viajeId}`
- **Clave principal:** `viajeId` (ID automático generado por Firestore).
- **Clave de referencia / ordenación:** `usuarioId` (referencia al dueño) y `fecha_llegada` (usadas en el índice compuesto).
- **Responsable del dato (Data Owner):** El usuario registrado propietario del viaje (`usuarioId`).

| Campo | Tipo físico | Obligatorio | Definición de negocio / Origen / Reglas de uso |
| :--- | :--- | :--- | :--- |
| `viajeId` (ID doc) | `String` | Sí | Identificador único automático del itinerario en Firestore. |
| `usuarioId` | `String` | Sí | Clave de referencia hacia `/usuarios/{userId}`. Validado por las reglas de seguridad para que coincida con quien crea el viaje. |
| `destino` | `String` | Sí | Ciudad o lugar principal del viaje elegido por el usuario (ej. `"Roma"`). |
| `fecha_llegada` | `Timestamp` | Sí | Fecha de inicio del viaje. Se usa en el índice compuesto para ordenar la pantalla "Mis viajes" del más reciente al más antiguo. |
| `fecha_salida` | `Timestamp` | Sí | Fecha de finalización del viaje. Debe ser posterior o igual a `fecha_llegada`. |
| `alojamiento` | `Map` | Sí | Subdocumento embebido (1:1 obligatorio) con los datos del hotel principal (ver subsección siguiente). |

**Subdocumento: `alojamiento` (dentro de `viajes`)**

Se guarda directamente dentro del documento del viaje en lugar de crear una colección `alojamientos` aparte. Así, cuando el usuario abre un viaje, la app descarga el viaje y su hotel en una sola lectura (ahorrando costes y tiempo de carga). Además, las reglas de seguridad (`firestore.rules`) obligan a que existan estas 4 claves:

| Campo | Tipo físico | Obligatorio | Definición de negocio / Origen / Reglas de uso |
| :--- | :--- | :--- | :--- |
| `idHotel` | `String` | Sí | Identificador único del alojamiento devuelto por la API externa o catálogo de hoteles. |
| `nombreHotel` | `String` | Sí | Nombre comercial del hotel que se muestra al usuario en el itinerario y en el PDF. |
| `precio` | `Number` | Sí | Precio total o por noche estimado del alojamiento (en euros). |
| `url` | `String` | Sí | Enlace externo a la página de reserva o información del hotel. |

**3. Subcolección: `dias`**

- **Ruta:** `/viajes/{viajeId}/dias/{diaId}`
- **Clave principal:** `diaId` (ID automático generado por Firestore).
- **Motivo estructural:** Se separa como subcolección en lugar de meter un array gigante dentro de `viajes` para poder editar o consultar un día suelto sin reescribir todo el viaje y evitar el límite de 1 MB por documento.
- **Responsable del dato (Data Owner):** El propietario del documento padre `viajes/{viajeId}`.

| Campo | Tipo físico | Obligatorio | Definición de negocio / Origen / Reglas de uso |
| :--- | :--- | :--- | :--- |
| `diaId` (ID doc) | `String` | Sí | Identificador único automático del día dentro del viaje. |
| `numero` | `Number` | Sí | Número secuencial del día (`1`, `2`, `3`...) usado para ordenar el itinerario cronológicamente. |
| `titulo` | `String` | No | Resumen o temática opcional del día (ej. `"Centro histórico"`). |

**4. Subcolección: `actividades`**

- **Ruta:** `/viajes/{viajeId}/dias/{diaId}/actividades/{actividadId}`
- **Clave principal:** `actividadId` (ID automático generado por Firestore).
- **Motivo estructural:** Permite añadir, reordenar o borrar una actividad concreta de un día sin tocar el resto del itinerario.
- **Responsable del dato (Data Owner):** El propietario del documento raíz `viajes/{viajeId}`.

| Campo | Tipo físico | Obligatorio | Definición de negocio / Origen / Reglas de uso |
| :--- | :--- | :--- | :--- |
| `actividadId` (ID doc) | `String` | Sí | Identificador único automático de la actividad. |
| `nombre` | `String` | Sí | Nombre o descripción breve de la visita o plan (ej. `"Visita al Coliseo"`). |
| `hora` | `String` | Sí | Hora prevista en formato `HH:mm` (ej. `"09:30"`) para mostrar en la agenda y en el PDF. |
| `orden` | `Number` | Sí | Posición numérica (`1`, `2`, `3`...) dentro del día para mantener el orden exacto de la ruta. |

**5. Resumen de convenciones, esquema evolutivo y redundancia**

- **Convenciones de nombres:** Se emplea `camelCase` para identificadores y referencias (`usuarioId`, `idHotel`, `nombreHotel`) y `snake_case` para fechas (`fecha_llegada`, `fecha_salida`, `fecha_registro`), respetando la estructura exacta definida en las reglas de seguridad.
- **Redundancia intencional:** El único dato duplicado de forma consciente es el `email` (que ya vive en Firebase Authentication y se replica en `/usuarios/{userId}`) para poder mostrarlo en la interfaz y en vistas de administración sin tener que consultar servicios externos.
- **Evolución del esquema (versionado):** Si en futuras versiones de **LazyTrip** se añaden nuevos campos opcionales (por ejemplo, presupuesto en `viajes` o notas en `actividades`), no será necesario migrar los documentos antiguos; la aplicación en Flutter gestionará su ausencia asignando valores por defecto de forma segura.
### 2.4. Diseño de Seguridad

#### 2.4.1. Autenticación y Autorización
* **Mecanismo de autenticación:** `Pendiente: describir gestión de tokens JWT / sesiones seguras con expiración o Firebase Auth]`.
* **Almacenamiento de credenciales:** `Pendiente: especificar algoritmo de hashing adaptativo con salt —bcrypt / Argon2id— o delegación en proveedor seguro]`.
* **Control de acceso basado en roles (Matriz RBAC):**

| Recurso / Entidad | USR-01 (Invitado) | USR-02 (Viajero Registrado) | USR-03 (Administrador) |
| :--- | :---: | :---: | :---: |
| Catálogo público de destinos | `READ` | `READ` | `CRUD` |
| Perfil de usuario (`users`) | `CREATE` (Registro) | `READ / UPDATE` (Propio) | `CRUD` |
| Viajes (`trips`) | Sin acceso | `CRUD` (Propio) / `READ-UPDATE` (Miembro) | `CRUD` |
| Itinerarios y Gastos | Sin acceso | `CRUD` (Si pertenece al viaje) | `CRUD` |

#### 2.4.2. Protección de Datos
* **Cumplimiento normativo (RGPD / LOPDGDD):** `Pendiente: explicar minimización de datos personales recogidos, derecho de supresión/borrado de cuenta y consentimiento explícito en el registro]`.
* **Cifrado y gestión de secretos:** Todo el tráfico viaja cifrado bajo `HTTPS/TLS`. Queda estrictamente prohibido subir claves API, certificados o ficheros `.env` al repositorio (se incluye únicamente `.env.example` con variables vacías).
* **Copias de seguridad:** `Pendiente: describir estrategia de respaldo automático / exportación periódica de la base de datos]`.

#### 2.4.3. Gestión de Errores y Validaciones
* **Validación en doble capa:** Validación inmediata en cliente mediante los `Validators` de Flutter (UX) y validación estricta obligatoria en servidor/reglas de seguridad antes de persistir datos.
* **Mitigación de vulnerabilidades comunes (OWASP):** `Pendiente: describir uso de consultas parametrizadas/ORM contra SQL Injection, saneamiento de entradas contra XSS, rate limiting y control de acceso en servidor]`.
* **Formato homogéneo de errores:** Todas las excepciones controladas devuelven una estructura JSON estandarizada sin exponer *stack traces* ni detalles internos del servidor:
  ```json
  {
    "error": {
      "code": "VALIDATION_ERROR",
      "message": "La fecha de salida debe ser posterior a la fecha de llegada.",
      "timestamp": "2026-12-16T09:00:00Z"
    }
  }
  ```

### 2.5. Diseño de Integraciones y APIs Externas
*Pendiente: completar la tabla de integraciones externas..*

| Servicio / API Externa | Propósito en el Proyecto | Protocolo y Autenticación | Límites / Cuotas | Gestión de Fallos y Fallback |
| :--- | :--- | :--- | :--- | :--- |
| `Pendiente: ejemplo: API Geocodificación / Mapas]` | `Pendiente: obtener coordenadas y direcciones de destinos]` | `REST HTTPS / API Key en cabecera (.env)` | `Pendiente: ejemplo: 1.000 req/día]` | `Timeout de 5s, reintento controlado y entrada manual sin bloquear la app.` |

---

## 3. Gestión Operativa y Verificación de Calidad (DoD)

Pendiente: estrategia de pruebas (tipos de prueba, casos previstos y evidencia de ejecución). Los casos previstos en la matriz de trazabilidad no sustituyen esa estrategia.
Checklist de verificación de la **Definition of Done (DoD)** del Sprint 4 antes del cierre y del etiquetado `v0.4.0` (pendiente de crear y comprobar). La lista se deja sin marcar, pendiente de verificación con evidencia:

* [ ] **Trazabilidad completa:** Cada requisito funcional (`RF-XX`) tiene al menos una Historia de Usuario asociada y reflejo en la Matriz de Trazabilidad.
* [ ] **Coherencia arquitectónica:** Todos los diagramas (Casos de Uso, Arquitectura C4, Secuencia, E/R y Modelo Lógico) son legibles, coherentes entre sí y están versionados en `/docs/`.
* [ ] **Modelo físico ejecutable:** El script DDL SQL (`/database/schema.sql`) se ejecuta sin errores en el SGBD elegido y coincide al 100% con el Diccionario de Datos.
* [ ] **Seguridad verificada por diseño:** Están definidas la matriz RBAC, las reglas de validación, `.env.example` y el formato estándar de errores.
* [ ] **Validación en equipo:** Todo el contenido ha sido revisado mediante Pull Request aprobado hacia `develop`, reflejado en el Sprint Board y etiquetado como `v0.4.0`.

---

## Referencias
* `[1]` Real Decreto 405/2023 — Módulo 0492 (Proyecto Intermodular de Desarrollo de Aplicaciones Multiplataforma).
* `[2]` `Pendiente: añadir referencias bibliográficas o documentación oficial utilizada en el Sprint 4]`.
