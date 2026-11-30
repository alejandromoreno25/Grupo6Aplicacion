# SPRINT NÚMERO TRES PROYECTO INTERMODULAR. 

## 1. Planificación y Gestión del Proyecto

### 1.1. Metodología de desarrollo empleada

El desarrollo de software moderno requiere equilibrar dos necesidades aparentemente opuestas: la capacidad de adaptarse rápidamente a los cambios en la experiencia de usuario y la exigencia de mantener una arquitectura técnica sólida, modular y libre de errores antes de integrar los distintos subsistemas. Para dar respuesta a ambos objetivos en la construcción de **LazyTrip**, se ha adoptado un enfoque metodológico híbrido (*Agile-Waterfall Hybrid*) [1].

Este modelo combina la flexibilidad organizativa, la transparencia y las entregas incrementales propias de **SCRUM** para la gestión del equipo y la planificación por iteraciones, con el rigor secuencial del ciclo de vida **Waterfall (en cascada)** para la ejecución técnica de cada bloque funcional o componente software [1], [2]. De este modo, el equipo obtiene visibilidad continua sobre el avance del producto mientras garantiza que ningún módulo pase a fase de integración sin haber superado previamente su especificación, diseño contractual y verificación aislada.

#### 1.1.1. Trabajo (SCRUM)

**SCRUM** es un marco de trabajo ágil ligero diseñado para ayudar a equipos multidisciplinares a generar valor de forma incremental mediante iteraciones acotadas en el tiempo denominadas *Sprints* [2], [3]. Su fundamentación teórica se apoya en el empirismo (tomar decisiones basadas en la observación real del progreso) y en el pensamiento *Lean* (reducir el desperdicio y centrarse en lo esencial), sustentándose sobre tres pilares fundamentales: **transparencia** (todo el equipo comparte una visión clara del estado del trabajo), **inspección** (revisión frecuente de los artefactos y del avance) y **adaptación** (ajuste rápido ante desviaciones o nuevos requisitos) [2].

En el desarrollo de **LazyTrip**, SCRUM rige toda la organización humana, la comunicación y el seguimiento de tareas mediante **GitHub Projects** (tablero Kanban), **GitHub Issues** y **Pull Requests**:

* **Roles y responsabilidades del equipo:** SCRUM elimina las jerarquías rígidas y distribuye la responsabilidad entre perfiles complementarios que colaboran de forma autoorganizada [2]:
  * **Product Owner (PO) & Diseñador UI/UX:** Es el responsable de maximizar el valor del producto y gestionar el *Product Backlog*. En LazyTrip, define las especificaciones funcionales de los componentes visuales, establece la guía de estilo corporativa, redacte los criterios de aceptación y actúa como interlocutor principal con el cliente/profesor.
  * **Scrum Master:** Actúa como facilitador del marco de trabajo, asegurando que el equipo comprenda y aplique correctamente las prácticas de SCRUM, eliminando bloqueos operativos y coordinando, junto con el área de Backend, la integración final de los módulos en la aplicación anfitriona.
  * **Equipo de Desarrollo (*Developers*):** Profesionales encargados de transformar los elementos del *Sprint Backlog* en incrementos funcionales de software de alta calidad. En este proyecto, las responsabilidades técnicas se especializan en tres frentes:
    * *Frontend Lead:* Diseño modular de la interfaz de usuario en Flutter, definición de contratos públicos inmutables, gestión de estado efímero y sistema de eventos desacoplados.
    * *Backend Lead:* Implementación de adaptadores de persistencia asíncrona, modelado de datos y validaciones. En este sprint los datos se simulan con ficheros JSON, dejando la arquitectura preparada para conectar con **Firebase Firestore** en el siguiente sprint.
    * *DevOps & QA:* Diseño y ejecución de pruebas automatizadas, empaquetado modular, generación de documentación técnica y mantenimiento del flujo de integración continua.

* **Artefactos y compromisos de seguimiento:**
  * **Product Backlog:** Lista ordenada y viva de todas las funcionalidades, mejoras y requisitos técnicos necesarios para construir LazyTrip.
  * **Sprint Backlog:** Subconjunto de elementos seleccionados para el sprint activo (por ejemplo, el bloque de componentes reutilizables del *Sprint 3*), desglosados en historias técnicas y subtareas atómicas trazables mediante *Issues* en GitHub.
  * **Incremento:** Cada pieza de software terminada, verificada y lista para integrarse en la rama principal del repositorio bajo una *Definición de Terminado (Definition of Done)* estricta que exige código limpio, *Null Safety*, validación visual y cierre documentado de incidencias.

* **Eventos o ceremonias del Sprint:**
  * **Sprint Planning (Planificación):** Al inicio del sprint, el equipo selecciona los objetivos prioritarios, descompone cada historia en tareas técnicas concretas (especificación, codificación, eventos, persistencia y pruebas) y asigna responsables.
  * **Daily Scrum (Seguimiento diario):** Reuniones breves de sincronización para inspeccionar el avance hacia el objetivo del sprint, coordinar dependencias entre capas (como la entrega de *callbacks* del Frontend al Backend) y detectar posibles cuellos de botella.
  * **Sprint Review (Revisión y Demo):** Al concluir la iteración, el equipo presenta una demostración en vivo del software ejecutable ante el profesor/cliente, validando la interactividad real de los componentes y recogiendo retroalimentación directa.
  * **Sprint Retrospective (Retrospectiva):** Espacio de mejora continua en el que el equipo analiza su forma de trabajar durante el sprint, evalúa la calidad de las pruebas, revisa la deuda técnica acumulada y acuerda mejoras concretas en el flujo de control de versiones con Git y GitHub.

#### 1.1.2. Desarrollo (Waterfall)

El modelo **Waterfall (o ciclo de vida en cascada)**, formalizado originalmente por Winston W. Royce [4] y consolidado por la ingeniería del software clásica de Sommerville [5], propone un proceso de desarrollo secuencial y sistemático en el que el progreso fluye de forma ordenada a través de fases claramente delimitadas. Su principio rector establece que cada etapa produce una serie de entregables documentados y verificados que actúan como entrada obligatoria para la siguiente fase, evitando comenzar la construcción técnica sin contar previamente con una especificación y un diseño cerrados [4], [5].

Dentro de **LazyTrip**, mientras SCRUM organiza el calendario y la colaboración entre personas, el modelo Waterfall gobierna la **disciplina de ingeniería aplicada a la construcción de cada módulo técnico**. De este modo, ningún componente visual ni servicio de datos se programa de manera improvisada, sino siguiendo cinco etapas secuenciales rigurosas:

1. **Análisis de Requisitos y Especificación Funcional:** En esta primera etapa se identifica con precisión qué problema del dominio debe resolver el módulo (por ejemplo, la selección de fechas y horarios en los itinerarios de viaje), qué restricciones operativas existen (impedir fechas anteriores a la actual o asegurar formatos regionales homogéneos) y cuáles son sus criterios de aceptación visuales y funcionales.
2. **Diseño de Arquitectura y Contrato de Interfaz:** Antes de escribir código de producción, se define la estructura interna y externa del componente. En la capa de presentación de LazyTrip, esto implica diseñar la maqueta visual bajo la paleta corporativa y especificar formalmente la API pública del widget (propiedades `final`, constructores `const`, tipos anulables con *Sound Null Safety* y *callbacks* tipados). En paralelo, para la capa de datos, se diseñan los modelos de dominio y los repositorios, de forma que más adelante se puedan conectar a Firebase Firestore sin tocar las pantallas.
3. **Implementación y Codificación Modular:** Con el diseño aprobado, se procede a la programación aislada de cada unidad de software. Los componentes visuales se construyen mediante composición declarativa de widgets nativos de Flutter, encapsulando su estado efímero y manteniendo un desacoplamiento total respecto a la lógica de negocio y la base de datos.
4. **Verificación, Validación y Pruebas:** Una vez finalizada la codificación, cada artefacto se somete a pruebas exhaustivas en entornos aislados (vistas de validación dedicadas con *Hot Reload* y baterías de pruebas automatizadas) para verificar que cumple todos los criterios de aceptación establecidos en la fase 1, que gestiona correctamente eventos cancelados o nulos y que libera los recursos de memoria al finalizar su ciclo de vida.
5. **Integración y Despliegue:** Únicamente cuando un componente ha superado sin fallos la fase de verificación, se autoriza su fusión en la rama de desarrollo mediante *Pull Request*, procediendo a su instanciación dentro de las vistas principales de la aplicación anfitriona y a su enlace con la capa de datos (de momento simulada, y en el siguiente sprint con la persistencia en la nube).

---
## 3. Desarrollo de Componentes Reutilizables

### 3.1 Diseño de la Interfaz y Especificación de Componentes

#### 3.1.1 Idea Visual, Prototipo en Figma y Piezas Reutilizables

Para arrancar el Sprint 3 de **LazyTrip**, el primer paso ha sido plantear cómo se va a ver y cómo se va a usar la aplicación en el móvil antes de empezar a programar. El objetivo principal ha sido diseñar una interfaz limpia, moderna y fácil de entender siguiendo las guías de Material Design, utilizando una paleta corporativa basada en tonos blanco hielo (`#F6FAFA`), teal (`#0D8A99`) y azul petróleo (`#1C5D73` / `#133440`) para transmitir calma y claridad mientras el usuario organiza su viaje. Para validar este diseño antes de escribir código, se ha elaborado un prototipo interactivo en **Figma**
https://www.figma.com/make/XrHAtQIC0psvg450hWoZW7/LazyTrip-m%C3%B3vil?t=tuQFOm0Lt50xw33o-1


Al analizar las pantallas principales de la aplicación —especialmente los formularios para crear y editar actividades dentro de un itinerario—, vimos claro que había dos elementos que se repetían constantemente y que convenía fabricar como piezas independientes y reutilizables en Flutter:

* **Selector de Fecha (`SelectorFechaField`):** Es un campo visual con borde redondeado y un icono de calendario. Al tocarlo, despliega un calendario nativo por meses y años para elegir el día del viaje de forma rápida, evitando que el usuario tenga que escribir números a mano o equivocarse con el formato.
* **Selector de Hora (`SelectorHorarioField`):** Es un campo con icono de reloj que, al pulsarlo, abre un selector horario visual con cambio entre AM y PM, pensado para fijar la hora exacta de cada actividad o reserva sin complicaciones.

---

#### 3.1.2 Arquitectura de Datos: Qué Entra y Qué Sale de Cada Componente

Para que cualquier compañero del equipo pueda colocar estos dos selectores dentro de las pantallas reales de la aplicación sin necesidad de revisar o modificar su código interno, ambos widgets se han construido siguiendo el principio de **«caja negra»**. Esto significa que cada componente esconde su lógica visual (cómo dibuja la caja, cómo formatea el texto o cómo pinta el calendario) y solo expone hacia el exterior una serie de parámetros de entrada y salida muy sencillos.

Asimismo, el diseño de ambos componentes se apoya en dos reglas fundamentales de Dart para evitar fallos mientras la app está abierta:

1. **Inmutabilidad (`final` y `const`):** Todas las opciones de configuración que recibe el componente desde fuera se declaran como fijas y con constructores constantes. De este modo, el componente no puede cambiar por su cuenta las reglas que le ha dado la pantalla principal y Flutter evita redibujar la pieza si nada ha cambiado.
2. **Seguridad frente a valores vacíos (*Sound Null Safety*):** Todos los parámetros opcionales permiten valores nulos por defecto. Por dentro, el código utiliza operadores de seguridad para que, si una pantalla crea el selector sin pasarle ningún dato opcional, el componente funcione igualmente sin provocar errores ni cierres inesperados.

A continuación se resume qué información puede recibir cada componente al crearse y qué dato devuelve cuando el usuario termina de usarlo:

| Componente | Datos que recibe al crearse (Entrada) | Valores por defecto | Qué devuelve al usarlo (Salida) |
| :--- | :--- | :--- | :--- |
| **`SelectorFechaField`** | • `key`: Identificador en pantalla.<br>• `etiqueta`: Texto superior (ej. *"FECHA"*).<br>• `fechaInicial`: Fecha precargada al editar.<br>• `fechaMinima`: Primer día permitido en el calendario.<br>• `onFechaCambiada`: Aviso de cambio. | • Sin etiqueta superior.<br>• Muestra el texto guía `dd/mm/aaaa`.<br>• Toma el día de hoy (`DateTime.now()`) como fecha mínima. | Envía hacia la pantalla padre la nueva fecha elegida en formato `DateTime`. |
| **`SelectorHorarioField`** | • `key`: Identificador en pantalla.<br>• `etiqueta`: Texto superior (ej. *"HORA"*).<br>• `horaInicial`: Hora precargada al editar.<br>• `onHoraCambiada`: Aviso de cambio. | • Sin etiqueta superior.<br>• Muestra el texto guía `--:--`. | Envía hacia la pantalla padre la nueva hora elegida en formato `TimeOfDay`. |

---

#### 3.1.3 Condiciones de Aceptación y Validación en GitHub Projects

Antes de dar por buenas estas piezas e integrarlas en el proyecto común, se definieron en el tablero de **GitHub Projects** las reglas funcionales y visuales que debían cumplir obligatoriamente:

* **Instanciación segura y flexible:** Ambos widgets deben poder crearse tanto vacíos (para crear un viaje nuevo) como con datos precargados (para editar un viaje existente) sin producir errores.
* **Despliegue fluido de selectores nativos:** Al tocar sobre cualquiera de los campos, debe abrirse al instante el calendario (`showDatePicker`) o el reloj (`showTimePicker`) del sistema sin que la pantalla se bloquee.
* **Control de fechas pasadas:** En `SelectorFechaField`, el calendario debe bloquear automáticamente cualquier día anterior a la `fechaMinima` configurada (o anterior al día actual si no se indica otra).
* **Formato correcto y coherencia visual:** Al confirmar una selección, el texto del campo debe actualizarse al formato `dd/mm/aaaa` para fechas o al formato horario regional para horas. Visualmente, ambos campos deben mantener fondo blanco sobre superficie `#F6FAFA`, bordes redondeados de `18 px`, textos en azul petróleo (`#133440`) y resaltar tanto el borde como el icono en color teal (`#0D8A99`) una vez elegido un valor, adaptándose sin desbordamientos tanto solos como colocados uno al lado del otro (`Row` + `Expanded`).

---

### 3.2 Gestión de Estado Local e Implementación Reactiva

Para que los selectores respondan al instante cuando el usuario elige un día o una hora, ambos se han implementado como `StatefulWidget`, manteniendo únicamente un estado interno ligero y privado (`DateTime? _fechaSeleccionada` y `TimeOfDay? _horaSeleccionada`).

Cuando el componente aparece en pantalla por primera vez, el método `initState()` comprueba si la pantalla padre le ha pasado una `fechaInicial` o una `horaInicial` para mostrarla desde el primer segundo. Posteriormente, cada vez que el usuario abre el calendario o el reloj y confirma una opción válida (`elegida != null`), el widget ejecuta `setState()` para actualizar exclusivamente su propio texto e icono en pantalla, sin necesidad de recargar el resto del formulario.

Además, al estar construidos con elementos ligeros de Flutter (`Text` e `Icon`) y apoyarse en ventanas modales nativas del sistema, ninguno de los dos componentes necesita controladores pesados en memoria (como `TextEditingController` o `AnimationController`). Esto garantiza un consumo mínimo de recursos y un cierre limpio cuando el usuario sale de la pantalla.

---

### 3.3 Sistema de Eventos y Callbacks Desacoplados

Uno de los objetivos técnicos más importantes ha sido conseguir que los componentes visuales estén **totalmente separados de la base de datos y de la lógica de negocio**. El selector de fecha o de hora no sabe —ni necesita saber— si el dato elegido se va a guardar en Firebase Firestore, si servirá para filtrar una búsqueda o si forma parte de un viaje antiguo que se está editando.

Para lograr esta independencia, el funcionamiento interno se ha dividido en dos pasos muy claros:

1. **Detección del toque (`InkWell`):** Cada campo está envuelto en un widget `InkWell` con su evento `onTap`. Cuando el usuario pulsa sobre el recuadro, muestra el efecto visual de pulsación y abre el modal nativo correspondiente (`showDatePicker` o `showTimePicker`) personalizado con el color azul petróleo corporativo (`#1C5D73`).
2. **Aviso hacia la pantalla principal (`onFechaCambiada` y `onHoraCambiada`):** Una vez que el usuario pulsa «Aceptar» en el calendario o en el reloj y el componente actualiza su vista con `setState()`, dispara el aviso hacia la pantalla contenedora mediante la llamada segura `widget.onFechaCambiada?.call(elegida)` (o `widget.onHoraCambiada?.call(elegida)`). De esta forma, entrega el dato limpio hacia arriba y deja que sea la pantalla principal o la capa de servicios quien decida cómo guardarlo o procesarlo.

Finalmente, todo el conjunto se ha probado en una pantalla de validación (`PruebaComponentesScreen` en `lib/main.dart`), comprobando que ambos selectores reaccionan bien al tacto, aplican correctamente los colores de **LazyTrip** y comunican los datos elegidos sin errores ni acoplamientos innecesarios, quedando listos en la rama `feature/T3.1-T3.3-componentes-ui` para que el resto del equipo los integre en las vistas finales de la aplicación.


---

### 3.4 Capa de Datos e Integración del Componente

#### 3.4.1 Migración de Java Swing a Flutter

El prototipo del Sprint 2 estaba hecho en Java Swing con NetBeans. Como **LazyTrip** es una aplicación pensada para el móvil, decidimos pasarlo a Flutter, que permite tener una sola base de código para Android e iOS [6].

En la migración se mantuvieron las mismas pantallas y el mismo flujo del Paso 1, se adaptaron los colores a la paleta corporativa definida en el apartado 3.1.1 (blanco hielo `#F6FAFA`, teal `#0D8A99` y azul petróleo `#1C5D73` / `#133440`) y se reorganizó el código en capas. Las equivalencias principales fueron estas:

| En Java Swing | En Flutter |
|---|---|
| JFrame / JPanel | Pantallas (`screens/`) |
| Componentes en un JAR | Paquete Dart `lazytrip_widgets` |
| Listeners | Callbacks `onFechaCambiada` / `onHoraCambiada` |
| SwingWorker | `async` / `await` |
| JUnit | `flutter_test` |

#### 3.4.2 Arquitectura de la capa de datos

La aplicación está separada en capas para que cada parte tenga una sola responsabilidad, siguiendo las recomendaciones de arquitectura de Flutter [7]:

1. **Pantallas y componentes.** Muestran la información y recogen lo que hace el usuario.
2. **Providers.** Guardan el estado de la pantalla y avisan cuando cambia.
3. **Validador y repositorios.** Comprueban los datos y los traen o guardan.
4. **Datos.** De momento son ficheros JSON de prueba.

La idea principal es que las pantallas no saben de dónde salen los datos. Solo hablan con los providers, y los providers hablan con los repositorios. Así, si en el futuro tenemos una API o una base de datos, solo hay que cambiar el repositorio y las pantallas se quedan igual.

Toda la capa de datos está en la carpeta `lib/data/`:

```
lib/data/
├─ models/
├─ repositories/
├─ validators/
└─ providers/
```

#### 3.4.3 Modelos de dominio

Los modelos definen cómo son los datos de la aplicación:

- `Viaje`: destino, fechas y horas de llegada y salida y número de viajeros. Calcula cuántos días dura y se puede convertir a JSON y desde JSON.
- `BorradorViaje`: el viaje mientras el usuario lo está rellenando en el Paso 1. Junta la fecha del calendario con la hora del reloj y, cuando está completo, se convierte en un `Viaje`.
- `Actividad`: una actividad del itinerario con su tipo (alojamiento, comida o cultura), hora y precio.
- `Itinerario`: el plan de cada día, con sus actividades, restaurantes y sugerencias, y el coste total de cada día.

#### 3.4.4 Repositorios y datos simulados

Para acceder a los datos se ha usado el patrón repositorio [8]. Cada repositorio tiene dos partes:

- Una clase abstracta que dice qué se puede pedir, por ejemplo obtener los destinos, guardar un viaje u obtener el itinerario.
- Una implementación *mock* que, como todavía no tenemos servidor, saca los datos de unos ficheros JSON (`destinos.json` e `itinerario_lisboa.json`).

Los repositorios *mock* esperan unos milisegundos antes de responder, para simular lo que tardaría un servidor real. Los viajes guardados se quedan en memoria mientras la app está abierta.

Hay que tener en cuenta que, en este sprint, también son simulados el inicio de sesión (solo comprueba el formato del correo y que la contraseña tenga 8 caracteres) y el itinerario, que siempre es el de Lisboa.

#### 3.4.5 Validaciones

La clase `ViajeValidator` comprueba los datos del Paso 1 antes de guardarlos y devuelve una lista de mensajes de error claros para el usuario. Las reglas son estas:

- Tiene que haber un destino.
- Tienen que estar las fechas y las horas de llegada y de salida.
- La llegada no puede ser anterior a hoy.
- La salida tiene que ser posterior a la llegada. Si son a la misma hora también es un error.
- Tiene que viajar al menos una persona.

Al tener la validación en una clase aparte, se puede probar sin abrir la interfaz y se puede reutilizar en otras pantallas.

#### 3.4.6 Enlace de datos (*data binding*)

Para conectar los componentes con los datos se ha usado el paquete `provider` con `ChangeNotifier`, que es la forma sencilla que recomienda Flutter para compartir el estado entre pantallas [9], [10].

El funcionamiento es así:

1. El componente `SelectorFechaField` o `SelectorHorarioField` avisa con `onFechaCambiada` u `onHoraCambiada` cuando el usuario elige una fecha o una hora.
2. La pantalla llama al provider (por ejemplo `cambiarFechaLlegada`), que guarda el valor y llama a `notifyListeners()`.
3. Las pantallas que escuchan con `context.watch` se vuelven a dibujar solas con el dato nuevo.
4. Al pulsar Continuar, el provider pasa el borrador por el validador. Si hay errores, los muestra; si no, guarda el viaje.

De esta forma, el componente visual solo captura la interacción y la lógica queda fuera de él, como pide la *Definition of Done*.

#### 3.4.7 Operaciones asíncronas y riesgo R-02

En la matriz de riesgos, el R-02 (bloqueo del hilo de la interfaz por operaciones pesadas de datos) tenía una severidad de 16, que es alta. Para prevenirlo, todas las llamadas a los repositorios son asíncronas con `Future`, `async` y `await` [11]. Mientras se guarda, la app no se congela: el provider marca `guardando = true` y la pantalla muestra un indicador de carga.

Si el repositorio falla, el error se captura y se muestra el mensaje "No se ha podido guardar el viaje. Inténtalo de nuevo.", y la app sigue funcionando.

#### 3.4.8 Integración del componente

Junto con el Scrum Master, se integraron los componentes `SelectorFechaField` y `SelectorHorarioField` del paquete `lazytrip_widgets` en la pantalla del Paso 1 (`fecha_screen`). El paquete se añade al proyecto como dependencia local en el `pubspec.yaml`, que es el equivalente en Flutter al JAR que pide el SOW.

Cada selector se crea con su `etiqueta` (LLEGADA, HORA DE LLEGADA, SALIDA y HORA DE SALIDA), recibe el valor guardado en el provider como `fechaInicial` u `horaInicial` y avisa al provider con `onFechaCambiada` u `onHoraCambiada`. Además de los parámetros del apartado 3.1.2, se añadieron dos opcionales: `fechaMaxima`, para limitar el último día del calendario, y `habilitado`, para desactivar el campo.

Se comprobó que los componentes funcionan bien con el resto de la app:

- Limitan las fechas para no dejar elegir días pasados, y la fecha de salida no puede ser anterior a la de llegada.
- Muestran el formato `dd/mm/aaaa` en español.
- Se desactivan mientras se guarda.

Después, la pantalla de presupuesto muestra el viaje guardado.

#### 3.4.9 Pruebas de la capa de datos

Junto con el responsable de DevOps & QA se prepararon pruebas con `flutter_test` [12]. Para probar los providers sin depender de los JSON se usan repositorios falsos.

| Fichero | Número de pruebas | Qué comprueba |
|---|---|---|
| `viaje_validator_test.dart` | 7 | Una prueba por cada regla del validador |
| `viaje_provider_test.dart` | 6 | Que avisa de cada cambio, que guarda con datos correctos, que no guarda con datos incompletos, el error del repositorio y la cancelación |
| `itinerario_provider_test.dart` | 6 | La carga, los errores, el total del día y que añade sugerencias ordenadas y sin repetir |
| `widget_test.dart` | 2 | Que la app arranca y que Continuar muestra los errores |

En total son 21 pruebas de la aplicación, a las que se suman las 12 pruebas de los componentes del paquete. Todas se ejecutan con el comando `flutter test`.

#### 3.4.10 Dificultades y próximos pasos

Dificultades:

- Configurar el entorno de Flutter en Android Studio: instalar el SDK de Flutter, las herramientas de línea de comandos de Android y el NDK que pedía Gradle.
- Adaptar la lógica de Swing a la forma de trabajar de Flutter, que es declarativa y se basa en estados.

Próximos pasos para el siguiente sprint:

- Crear un repositorio real que se conecte a una API o a una base de datos, por ejemplo Firebase Firestore, sin tocar las pantallas.
- Guardar los viajes de forma persistente para que no se pierdan al cerrar la app.
- Cambiar el inicio de sesión simulado por uno real.
- Generar itinerarios según el destino que elige el usuario, y no siempre el de Lisboa.

### 4. Diseño de Base de Datos en FireBase

## 4.1 Estructura Jerárquica de Colecciones

En Firestore conviene evitar documentos excesivamente pesados separando los itinerarios diarios y los gastos en subcolecciones dentro de cada viaje.

```text
firestore-root/
│
├── users/ (Colección)
│   └── {userId}/ (Documento - vinculado al UID de Firebase Auth)
│
├── trips/ (Colección)
│   └── {tripId}/ (Documento)
│       ├── itinerary_days/ (Subcolección)
│       │   └── {dayId}/ (Documento)
│       ├── expenses/ (Subcolección)
│       │   └── {expenseId}/ (Documento)
│       └── checklist/ (Subcolección)
│           └── {itemId}/ (Documento)
│
└── destinations_catalog/ (Colección opcional para recomendaciones/plantillas)
    └── {destinationId}/ (Documento)
```

---

## 4.2 Esquema Detallado de Documentos

### Colección `users`
Almacena el perfil del viajero y sus preferencias para que LazyTrip genere rutas personalizadas.

| Campo | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `uid` | `string` | ID único generado por Firebase Authentication. |
| `displayName` | `string` | Nombre visible del usuario. |
| `email` | `string` | Correo electrónico. |
| `photoUrl` | `string` | URL de la foto de perfil en Firebase Storage. |
| `preferences` | `map` | `{ budgetLevel: "medium", pace: "relaxed", interests: ["food", "culture"] }` |
| `createdAt` | `timestamp` | Fecha de registro. |

---

### Colección `trips`
Representa cada viaje creado. Incluye un array `memberIds` para facilitar las consultas de seguridad y filtrar los viajes en los que participa un usuario (`where('memberIds', arrayContains: uid)`).

| Campo | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `title` | `string` | Ej. `"Escapada a Roma"`. |
| `destination` | `map` | `{ city: "Roma", country: "Italia", lat: 41.9028, lng: 12.4964 }` |
| `startDate` | `timestamp` | Fecha de inicio del viaje. |
| `endDate` | `timestamp` | Fecha de fin del viaje. |
| `coverImageUrl` | `string` | Imagen de portada del viaje. |
| `ownerId` | `string` | UID del creador del viaje. |
| `memberIds` | `array<string>` | Lista de UIDs de todos los participantes (incluyendo al creador). |
| `roles` | `map` | Mapa de permisos: `{ "uid_1": "admin", "uid_2": "editor" }`. |
| `budget` | `map` | `{ totalLimit: 1200.0, currency: "EUR" }` |
| `status` | `string` | `"planning"`, `"ongoing"`, `"completed"`. |

---

### Subcolección `trips/{tripId}/itinerary_days`
Divide el viaje por días para cargar el itinerario de forma progresiva y fluida en Flutter.

| Campo | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `dayNumber` | `number` | Número de día (`1`, `2`, `3`...). |
| `date` | `timestamp` | Fecha exacta correspondiente a ese día. |
| `notes` | `string` | Notas generales del día. |
| `activities` | `array<map>` | Lista ordenada de paradas/actividades del día (ver estructura abajo). |

**Estructura de cada elemento dentro de `activities`:**
```json
{
  "activityId": "act_01",
  "order": 1,
  "title": "Visita al Coliseo",
  "category": "sightseeing",
  "startTime": "09:30",
  "durationMinutes": 120,
  "location": {
    "address": "Piazza del Colosseo, 1",
    "lat": 41.8902,
    "lng": 12.4922
  },
  "estimatedCost": 18.0,
  "isBooked": true,
  "bookingUrl": "https://..."
}
```

---

### Subcolección `trips/{tripId}/expenses`
Permite llevar el control de presupuesto y división de gastos entre los miembros del viaje.

| Campo | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `title` | `string` | Concepto del gasto (ej. `"Cena Trastevere"`). |
| `amount` | `number` | Importe total (`45.50`). |
| `currency` | `string` | Divisa (`"EUR"`). |
| `category` | `string` | `"food"`, `"transport"`, `"accommodation"`, `"tickets"`, `"other"`. |
| `paidBy` | `string` | UID del usuario que pagó. |
| `splitBetween` | `array<string>` | UIDs de los usuarios entre los que se divide el gasto. |
| `date` | `timestamp` | Fecha y hora del gasto. |

---

### Subcolección `trips/{tripId}/checklist`
Lista de equipaje y tareas previas compartidas o personales.

| Campo | Tipo de Dato | Descripción |
| :--- | :--- | :--- |
| `text` | `string` | Ej. `"Pasaporte"`, `"Adaptador de enchufe"`. |
| `isCompleted` | `boolean` | `true` o `false`. |
| `assignedTo` | `string` | UID del responsable (o `null` si es general). |
| `category` | `string` | `"documents"`, `"clothing"`, `"tech"`, `"health"`. |

---

## 4.3 Reglas de Seguridad Básicas (`firestore.rules`)

Para proteger los datos en producción y asegurar que solo los miembros de un viaje puedan leer o editar sus datos:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Usuarios: cada usuario solo puede leer y editar su propio perfil
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }

    // Viajes: solo los usuarios incluidos en memberIds tienen acceso
    match /trips/{tripId} {
      allow create: if request.auth != null;
      allow read, update: if request.auth != null && request.auth.uid in resource.data.memberIds;
      allow delete: if request.auth != null && request.auth.uid == resource.data.ownerId;

      // Subcolecciones heredan la validación de pertenencia al viaje padre
      match /{subcollection}/{docId} {
        allow read, write: if request.auth != null && 
          request.auth.uid in get(/databases/$(database)/documents/trips/$(tripId)).data.memberIds;
      }
    }
  }
}
```

---

## 4.4 Recomendaciones de Implementación en Flutter

* **Dependencias en `pubspec.yaml`:** Añade `firebase_core`, `firebase_auth` y `cloud_firestore` (y `firebase_storage` si vais a subir fotos de perfil o comprobantes de reservas).
* **Persistencia Offline:** Firestore la activa por defecto en Android e iOS, lo cual es clave en una app de viajes para consultar itinerarios sin conexión a internet en el extranjero.
* **Modelos en Dart:** Utiliza métodos `fromFirestore(DocumentSnapshot doc)` y `toMap()` en vuestras clases de modelo (`TripModel`, `ActivityModel`, `ExpenseModel`) dentro de `lib/models/` para mantener limpio el código de la interfaz.

### Referencias

[1] Atlassian, «Scrum: Qué es, cómo funciona y cómo empezar», *Atlassian Agile Coach*. [En línea]. Disponible en: https://www.atlassian.com/es/agile/scrum

[2] Redacción APD, «Metodología Scrum: qué es y cómo funciona», *APD (Asociación para el Progreso de la Dirección)*, may. 2023. [En línea]. Disponible en: https://www.apd.es/metodologia-scrum-que-es/

[3] Wikipedia, «Scrum (desarrollo de software)», *Wikipedia, La enciclopedia libre*. [En línea]. Disponible en: https://es.wikipedia.org/wiki/Scrum_(desarrollo_de_software)

[4] IONOS Digital Guide, «El modelo en cascada: desarrollo secuencial de software», *IONOS*. [En línea]. Disponible en: https://www.ionos.es/digitalguide/paginas-web/desarrollo-web/el-modelo-en-cascada/

[5] Institute of Project Management, «¿Qué es la metodología en cascada? Todo lo que necesitas saber», *Institute of Project Management Blog*. [En línea]. Disponible en: https://instituteprojectmanagement.com/es/blog/que-es-la-metodologia-en-cascada-todo-lo-que-necesitas-saber/

[6] Google, «Flutter documentation», *docs.flutter.dev*. [En línea]. Disponible en: https://docs.flutter.dev/. [Accedido: 18-nov-2026].

[7] Google, «Guide to app architecture», *docs.flutter.dev*. [En línea]. Disponible en: https://docs.flutter.dev/app-architecture. [Accedido: 19-nov-2026].

[8] M. Fowler, «Repository», en *Catalog of Patterns of Enterprise Application Architecture*. [En línea]. Disponible en: https://martinfowler.com/eaaCatalog/repository.html. [Accedido: 19-nov-2026].

[9] Google, «Simple app state management», *docs.flutter.dev*. [En línea]. Disponible en: https://docs.flutter.dev/data-and-backend/state-mgmt/simple. [Accedido: 21-nov-2026].

[10] R. Rousselet, «provider», *pub.dev*. [En línea]. Disponible en: https://pub.dev/packages/provider. [Accedido: 21-nov-2026].

[11] Dart, «Asynchronous programming: futures, async, await», *dart.dev*. [En línea]. Disponible en: https://dart.dev/libraries/async/async-await. [Accedido: 24-nov-2026].

[12] Google, «Testing Flutter apps», *docs.flutter.dev*. [En línea]. Disponible en: https://docs.flutter.dev/testing/overview. [Accedido: 25-nov-2026].
