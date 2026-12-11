# Defensa del TPO — Plan y guion

Plan de la defensa del proyecto completo, en su última versión (las v2 de H01–H13, más H14–H16). Es la base para armar la presentación.

| Archivo | Para qué |
| --- | --- |
| [PLAN.md](PLAN.md) | Enfoque, reparto, guion con tiempos, frases literales, estrategia de preguntas, ensayo y checklist (esta página) |
| [DIAPOSITIVAS.md](DIAPOSITIVAS.md) | Especificación de cada diapositiva: mensaje, contenido, visual y datos exactos. **Se le pasa entera a Claude Slides** |
| [PREGUNTAS.md](PREGUNTAS.md) | Banco de preguntas y respuestas: las del profesor (H01–H13), las probables de H14–H16, las del comité por rol, las de no técnicos, las personales y las trampa |
| [REPASO.md](REPASO.md) | Resumen simple de cada hito, con foco en las decisiones, para repasar primero |
| [HOJAS.md](HOJAS.md) | Hoja individual: los 15 números y las 10 decisiones que los tres saben de memoria, más la parte de cada uno |

## 1. Formato y encuadre

- **Formato:** presencial. Presentación de 40 min y 20 min de preguntas. Los tres hablan el mismo tiempo, unos 13 min cada uno. Las preguntas pueden ser generales o dirigidas a una persona, sobre cualquier tema.
- **Audiencia:** el profesor y los demás grupos hacen de **comité directivo del instituto**. Cualquiera puede preguntar.
- **Quiénes somos:** una **startup EdTech externa** (el contexto operativo de la clase 01 dice que cada equipo trabaja como una «startup EdTech independiente»). El producto es **Competency Graph Engine (CGE)**, un SaaS que el instituto contrata. No hace falta un nombre de startup.
- **A quién le hablamos:** al comité del **instituto terciario mediano `FU35-0168`**, no a un colegio. Mapa de roles para el pitch:

| Rol en el comité | Equivalente | Qué le preocupa | Bloque que le responde |
| --- | --- | --- | --- |
| Rector o dirección general | CEO | Valor para el instituto, riesgo, reputación | Juanma (valor) y Tobías (pedido) |
| Dirección académica | Comprador (CONTEXTO §2) | Calidad del seguimiento, carga docente | Juanma y Tobías |
| Administración y finanzas | CFO | Costo, retorno, salida | Tobías |
| TI / sistemas | CIO, CTO | Integración, datos, seguridad | Franco |
| Infraestructura | Gerente de infraestructura | Qué hay que instalar, conectividad, caídas | Franco |
| Innovación académica | Sponsor | Adopción, capacitación, responsable del catálogo | Juanma y Tobías |

- **Qué pedimos:** lo que recomienda H16. **No** la adopción institucional, sino **aprobar un MVP de 90 días en una carrera**, que le cuesta al instituto **≈ USD 2.900 hasta el día 90** (≈ USD 2.000 si se frena el día 30), con condiciones de parada explícitas. Es la respuesta directa al desafío de H16: por qué financiarlo, qué harían primero y qué los obligaría a detenerlo.
- **Tono:** técnico, pero entendible para perfiles no técnicos. Cada término técnico se traduce en una frase («una base por institución: los datos de ustedes nunca se mezclan con los de otro»).
- **Hitos:** no se nombran como hitos. El contenido de los 16 está integrado en el pitch, en el orden que mejor se entiende. Cada diapositiva lleva al pie un código de respaldo (R01…R16) para saltar a la diapositiva de respaldo en las preguntas.

## 2. Reglas de contenido (no negociables)

1. **Nada inventado como hecho.** Todo número es un SUPUESTO o un dato del caso y se rotula: un pie chico «SUPUESTO a medir en el MVP» en cada diapositiva con números. No hay clientes, ventas, ahorros medidos ni pruebas ejecutadas: los ensayos son **objetivos a ensayar**.
2. **Las 700 organizaciones no son un mercado.** Son sintéticas. Si alguien pregunta por el tamaño del mercado: no lo estimamos, y nuestra viabilidad depende de llegar a 4 instituciones.
3. **«Sin evidencia» no significa «no domina».** Es la frase que más se repite en el pitch.
4. **La economía se muestra tal como es:** con una carrera, el ROI del primer año es −16,2 %; con dos, +22,2 %. Es el argumento para una prueba chica con salida, no algo que esconder.
5. **Pantallas ilustrativas:** el producto no está construido. Las pantallas se muestran rotuladas «Pantalla ilustrativa · datos sintéticos» y usan solo casos del dossier.
6. **Todo lo decidido entra.** Cada hito aparece al menos una vez en el cuerpo principal; el detalle va a las diapositivas de respaldo.

## 3. Historia conductora

Un caso del dossier (H10), contado en tres tiempos:

- **Apertura (Juanma):** 9 de diciembre. La coordinadora de la carrera tiene que decidir a quién ofrecerle acompañamiento. En su planilla, dos estudiantes tienen en rojo «Diseñar una base de datos»: **E-017 y E-042**. Con la planilla, a los dos les ofrece tutoría. Uno la necesita. El otro aprobó el recuperatorio el día anterior y todavía no está cargado. Y la planilla no le dice si a E-017 le faltan las bases.
- **Medio (Juanma, y Franco explica cómo):** con CGE, E-017 recibe «acompañar la capacidad» (regla 4), con origen y fecha, y sus prerrequisitos aparecen cumplidos. E-042 recibe «sin propuesta: falta el lote del 08/12», porque ese día hubo un recuperatorio de esa capacidad en su comisión. Al día 5, el docente verifica en el origen, encuentra el recuperatorio aprobado y lo vincula: «sin acción». Franco toma la pregunta: **¿cómo sabe CGE que falta el lote del 08/12?**
- **Cierre (Tobías):** la coordinadora acompañó a quien lo necesitaba y no etiquetó a quien ya había aprobado. Hoy no sabemos cuántos minutos le cuesta esa consulta con la planilla. En 30 días lo medimos; en 90, ustedes deciden con datos.

## 4. Reparto: quién presenta qué

Criterio: tres bloques con una pregunta cada uno (qué es y para qué sirve; por qué se puede confiar en los datos; qué ve la dirección, cuánto cuesta y qué pedimos), asignados según el perfil de cada integrante. Las diapositivas del bloque 2 son diagramas que se explican solos, con menos texto por minuto.

| Bloque | Orador | Tiempo | Diapositivas | Hitos que integra |
| --- | --- | --- | --- | --- |
| 1. El problema y el producto | **Juanma** | 0:00–13:00 | D01–D11 | **H01** problema, roles y alcance · **H02** consulta y estados · **H03** journey y decisión registrada · **H10** propuesta con 6 reglas y verificación en el origen · **H11** sugerencias de capacidades con PLN · **H12** flujo fijo sin agentes y textos manipulados · **H15** modo práctica 2D · descartes de IA, IoT y RA/RV como síntesis |
| 2. Los datos y la confiabilidad | **Franco** | 13:00–26:00 | D12–D18 | **H02** referencias y detección por versión · **H03** revalidación solo si algo cambió · **H07** flujo diario y diario de vínculos · **H12** evento transaccional y conciliación · **H04** nube, bridge y base por institución · **H05** modo esencial y RPO/RTO · **H13** borrador local y descarte de IoT · **H14** MFA y pérdida de equipo |
| 3. La dirección, el negocio y el pedido | **Tobías** | 26:00–39:00 | D19–D28 | **H06** BI con rangos · **H08** tasa única vs rango, actas · **H09** bloques docentes · **H01** umbrales y alternativa convencional · **H16** TCO, ROI, viabilidad, MVP, paradas, riesgos y pedido |
| Margen | — | 39:00–40:00 | — | — |

Roles dentro de la startup (opcional; se decide después de ver a los otros grupos): Tobías, negocio y operaciones; Juanma, producto e IA; Franco, datos e integración. Si se usan, se dicen una sola vez en la portada.

## 5. Guion con tiempos

Puntos clave por diapositiva; frases literales solo en la apertura, las transiciones y el pedido. El detalle visual de cada diapositiva está en [DIAPOSITIVAS.md](DIAPOSITIVAS.md).

### Bloque 1 · Juanma (0:00–13:00)

| # | Min | Diapositiva | Puntos clave |
| --- | --- | --- | --- |
| D01 | 0:30 | Portada | Producto, equipo, a quién le hablamos |
| D02 | 1:30 | 9 de diciembre | La historia de E-017 y E-042 con la planilla |
| D03 | 1:30 | El problema | Evidencias dispersas; una nota no dice qué capacidad acredita; sistemas que no se hablan; un error afecta el seguimiento |
| D04 | 1:15 | Qué es CGE y qué no | Consulta qué demostró un estudiante, qué falta y si faltan las bases. No reemplaza sistemas, no copia notas, no emite credenciales, «sin evidencia» no es «no domina» |
| D05 | 1:00 | Quién gana qué | Coordinador, docente, dirección, instituto, sponsor, estudiante |
| D06 | 1:30 | Pantalla: la consulta | Estados con texto y fecha de verificación; prerrequisitos; origen y docente |
| D07 | 1:30 | Pantalla: la propuesta | 6 reglas en orden, sin IA; decide el coordinador y queda el motivo |
| D08 | 1:15 | Pantalla: falta un dato | E-042: verificar, no suponer; día 5 y día 7 |
| D09 | 1:30 | IA donde suma | Sugerir capacidades a actividades sin asociar; cobertura, no acierto de la primera; decide el docente |
| D10 | 0:45 | Tecnología por valor | Lo que descartamos y por qué |
| D11 | 0:45 | Capacitación | Modo práctica 2D, 30 min, con meta medible |

**Apertura (literal):**
> «Buenos días. Les queremos contar un día de una coordinadora académica de este instituto. Es 9 de diciembre y tiene que decidir a quién ofrecerle acompañamiento antes del cierre. Abre su planilla y ve dos estudiantes en rojo en la misma capacidad. A los dos les ofrece tutoría. Uno la necesitaba. El otro había aprobado el recuperatorio el día anterior, y nadie lo había cargado todavía.»

**Transición a Franco (literal):**
> Juanma: «Lo que vieron funciona si los datos son confiables. ¿Cómo sabe CGE que faltaba el lote del 8 de diciembre? Eso se lo cuenta Franco.»

### Bloque 2 · Franco (13:00–26:00)

| # | Min | Diapositiva | Puntos clave |
| --- | --- | --- | --- |
| D12 | 1:45 | Referencias, no copias | El origen sigue siendo la fuente de verdad; el docente elige el registro de una lista y valida |
| D13 | 1:45 | Una nota corregida se ve al día siguiente | Detección por versión: un día en lugar de un mes; revalidar solo lo que cambió: 4,7 h/mes, contra 67 que costaría un plazo fijo para todo |
| D14 | 2:00 | El ciclo de cada noche | 01:00 exporta, 02:00 procesa, 07:30 un aviso por docente, 08:00 vista lista; SQL y no plataforma distribuida |
| D15 | 1:30 | Guardado no es terminado | Evento en la misma transacción, acuse por etapas, conciliación cada 15 min |
| D16 | 1:45 | En la nube, una base por institución | SaaS sobre PaaS; bridge; USD 885 contra 1.220; nada cruza instituciones |
| D17 | 2:00 | Si algo falla | Modo esencial: apoyo provisional, cierre espera; RPO 10 / RTO 40 como objetivos; diario: cero vínculos perdidos |
| D18 | 2:15 | Sin red y con equipos personales | Borrador local atado a la identidad; IoT descartado; MFA para todos, exportar solo desde equipos del instituto, pérdida resuelta en 15 min |

**Transición a Tobías (literal):**
> Franco: «Con datos que se pueden auditar, la dirección puede decidir distinto. Tobías les muestra qué ve la dirección, cuánto cuesta y qué les proponemos.»

### Bloque 3 · Tobías (26:00–39:00)

| # | Min | Diapositiva | Puntos clave |
| --- | --- | --- | --- |
| D19 | 1:45 | Lo que ve la dirección | Rangos, no tasas que engañan; con 90 % de cobertura, la tasa única puede ocultar a quienes más lo necesitan; un acta en papel cerrada no se revalida cada mes |
| D20 | 1:00 | Tiempo docente donde hace falta | Bloques de 50 min; quien está por egresar, primero |
| D21 | 1:30 | Contra lo que hacen hoy | Planilla y mail frente a CGE: CGE cuesta un 8 % más de tiempo docente y a cambio detecta cambios y deja rastro; cuándo alcanza la planilla |
| D22 | 1:00 | Cuándo dejar la planilla | Los cuatro umbrales |
| D23 | 1:45 | Cuánto cuesta y cuánto devuelve | TCO 9.839 por carrera; ROI −16,2 % con una, +22,2 % con dos, +44,1 % con tres |
| D24 | 1:00 | Nuestra viabilidad y su salida | Equilibrio en 4 instituciones (6 en el adverso); salida con exportación abierta |
| D25 | 1:30 | El plan de 90 días | Validar, pilotear, decidir; responsables |
| D26 | 1:30 | Cuándo frenamos y qué nos preocupa | Paradas y riesgos con responsable |
| D27 | 1:30 | El pedido | Qué aprueban hoy, qué hacemos primero, qué nos detiene |
| D28 | 0:30 | Preguntas | Índice de respaldo listo |

**Pedido (literal):**
> «No les pedimos que adopten CGE. Les pedimos 90 días y unos 2.900 dólares para comprobar, en una carrera, si la coordinadora tarda la mitad y nunca da por demostrado lo que no lo está. Lo primero que hacemos es designar con ustedes al responsable del catálogo y confirmar que el sistema exporta con versión. Si el día 30 eso no está, frenamos y les costó unos 2.000. Si al día 90 el tiempo no bajó o los docentes cargan más de un 10 %, frenamos. Si funciona, con dos carreras el instituto recupera la inversión.»

**Cierre de la historia (literal):**
> «El 9 de diciembre, la coordinadora acompañó a quien lo necesitaba y no etiquetó a quien ya había aprobado. Queremos que eso pase todos los días, y queremos medirlo con ustedes.»

## 6. Estrategia de preguntas (20 min)

**Reglas:**
1. **Responde el aludido.** Los demás complementan solo si él los invita («Franco, ¿querés sumar algo?»). Si la pregunta es general, responde quien cubrió el tema (tabla de abajo).
2. **Estructura de cada respuesta, 30 a 60 s:** respuesta en una frase → el número o el ejemplo → la decisión y qué la haría cambiar.
3. **Si no se sabe o no se midió:** «No lo medimos; es un supuesto. Lo medimos en el MVP, en los días 1 a 30». Nunca inventar un dato.
4. **Si la pregunta trae una premisa falsa** («ustedes tienen 700 clientes»), corregirla con calma antes de responder.
5. **Respaldo visual:** decir «tenemos una diapositiva para eso» y saltar al código R01–R16 o A1–A6 desde el índice (D29). Practicar el salto antes.
6. **Aunque haya otro responsable por defecto, todos tienen que poder responder todo:** la defensa es individual. Por eso existe [HOJAS.md](HOJAS.md).

| Tema | Responde por defecto |
| --- | --- |
| Problema, producto, estados, propuestas, IA, PLN, agentes, capacitación, RA/RV | Juanma |
| Integración, flujo de datos, nube, continuidad, seguridad, BYOD, IoT, cortes de red | Franco |
| BI de la dirección, bloques docentes, alternativas, umbrales, economía, MVP, riesgos | Tobías |

## 7. Ensayo y logística

La defensa es presencial.

**La noche anterior:**
1. Juanma genera las diapositivas con Claude Slides a partir de [DIAPOSITIVAS.md](DIAPOSITIVAS.md) y las comparte.
2. Cada uno revisa sus diapositivas contra la especificación: números, rótulos SUPUESTO y «Pantalla ilustrativa».
3. **Ensayo completo cronometrado** (40 min), con transiciones literales. Cada uno controla su bloque: 13 min con tolerancia de 30 s.
4. **Ronda de preguntas cruzadas** (20 min): cada uno le hace al otro preguntas de [PREGUNTAS.md](PREGUNTAS.md), al azar y dirigidas.
5. Ajustes y segundo ensayo, si hay tiempo. Exportar el PDF de respaldo.

**El día de la defensa:**
- Llegar con tiempo. Probar notebook, proyector (16:9) y control remoto. Abrir la presentación y el PDF de respaldo (pendrive y nube).
- Mientras presentan los otros grupos: anotar qué pregunta el profesor y si los grupos se presentan con roles; ajustar con eso.
- Antes de empezar: cada uno repasa su hoja individual.

## 8. Checklist final

- [ ] 28 diapositivas principales, índice de respaldo (D29), R01–R16 y A1–A6.
- [ ] Cada hito aparece al menos una vez en el cuerpo principal.
- [ ] Números iguales a CONTEXTO y H16; cada uno con su rótulo.
- [ ] Pantallas con «Pantalla ilustrativa · datos sintéticos».
- [ ] Ninguna mención de clientes, ventas, mercado ni de las 700 organizaciones como demanda.
- [ ] Comparación contra lo que el instituto hace hoy (D21).
- [ ] El pedido responde: por qué financiar, qué primero, qué los detiene.
- [ ] Ensayo cronometrado: 13 min por persona, 39 en total.
- [ ] Los tres repasaron [HOJAS.md](HOJAS.md) y [PREGUNTAS.md](PREGUNTAS.md).
- [ ] PDF de respaldo exportado; control remoto probado.
