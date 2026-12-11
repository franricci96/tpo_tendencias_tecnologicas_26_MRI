# Defensa — Especificación de diapositivas

Para Claude Slides. Cada diapositiva trae: orador y tiempo, **mensaje** (lo que el comité tiene que recordar; va como título), contenido en pantalla, visual y datos exactos. El estilo visual lo define Juanma; acá solo van el contenido y las buenas prácticas.

## Instrucciones generales para generar la presentación

- **Audiencia:** comité directivo de un instituto terciario (rector, dirección académica, finanzas, TI, infraestructura, innovación). Es un pitch de una startup EdTech externa, no una clase. Tono técnico pero entendible para no técnicos.
- **Una idea por diapositiva.** El título es una frase con el mensaje («Una nota corregida se detecta al día siguiente»), no un tema («Detección de cambios»).
- **Poco texto:** máximo unas 6 líneas o 3 a 5 viñetas cortas. El resto lo dice el orador. Las diapositivas de Franco llevan todavía menos texto: el diagrama tiene que explicarse solo.
- **Para proyector:** contraste alto, letra grande (cuerpo ≥ 24 pt, números clave mucho más grandes), nada de texto chico sobre fondos con imagen.
- **Estados con texto, no solo con color** (también es un requisito del producto): cada estado lleva su nombre escrito.
- **Rótulos obligatorios:**
  - Diapositivas con números: pie chico «SUPUESTO a medir en el MVP» (o «Dato del caso», si se indica).
  - Pantallas del producto: «Pantalla ilustrativa · datos sintéticos».
- **Pie de navegación:** cada diapositiva principal lleva en una esquina el código de su respaldo (por ejemplo, «R10»). No se nombran los hitos («H10») en el cuerpo principal.
- **Nunca:** clientes, ventas, testimonios, logos de instituciones reales, «700 clientes» o un mercado. Las 700 organizaciones del curso son sintéticas.
- **Números:** usar exactamente los de este archivo, con coma decimal y punto de miles (USD 9.839; −16,2 %).
- **Orden:** D01–D28 cuerpo principal (39 min), D29 índice de respaldo, R01–R16 respaldo por tema, A1–A6 apéndice académico.

**Casos y nombres sintéticos que se repiten** (no inventar otros):
- Estudiantes: **E-017** y **E-042**. Consulta del **09/12/2026**.
- Capacidades: **K3** «Diseñar una base de datos», que requiere **K2** «Modelar entidades» y **K1** «Programar estructuras básicas». **K0** «Aplicar lógica proposicional» (materia Matemática Discreta).
- Actividades: «Laboratorio 4: tablas de verdad y leyes de De Morgan» y «TP integrador 2C».
- Roles: «la coordinadora de la carrera», «el docente de la comisión», sin nombres propios.

---

## Bloque 1 · Juanma · 0:00–13:00

### D01 · Portada · 0:30
- **Mensaje:** Competency Graph Engine: decisiones de seguimiento con información verificada.
- **En pantalla:** nombre del producto; bajada «Qué capacidades demostró cada estudiante, qué falta y si faltan las bases»; «Propuesta al comité directivo · Instituto `FU35-0168`»; los tres nombres (Juan Manuel Gavilan, Franco Ricci, Tobías Vodopivec). Roles en la startup solo si el equipo decide usarlos (producto e IA; datos e integración; negocio y operaciones).
- **Visual:** limpio; un grafo simple de capacidades conectadas como motivo gráfico.

### D02 · 9 de diciembre · 1:30
- **Mensaje:** Con la planilla, la coordinadora no puede distinguir a quién acompañar.
- **En pantalla:** una planilla simplificada (filas E-017 y E-042; columna «Diseñar una base de datos» en rojo para los dos). Dos notas al costado: «E-017: ¿le faltan las bases?» y «E-042: aprobó el recuperatorio ayer; no está cargado».
- **Visual:** la planilla a la izquierda; a la derecha, dos tarjetas de estudiante con un signo de pregunta. Rótulo «Caso sintético · proceso actual supuesto, a validar».
- **Orador:** abre con la frase literal del PLAN.

### D03 · El problema · 1:30
- **Mensaje:** Las evidencias están dispersas y una nota no dice qué capacidad acredita.
- **En pantalla (3 viñetas):**
  - Las evaluaciones viven en sistemas distintos que no se hablan (LMS, sistema de gestión, actas en papel).
  - Una nota no dice qué capacidad domina el estudiante, ni si le faltan los prerrequisitos.
  - Con criticidad alta, un estado erróneo cambia una decisión sobre un estudiante.
- **Visual:** tres islas de datos (LMS, sistema de gestión, acta en papel) y la coordinadora en el medio, revisando a mano.
- **Pie:** «Hipótesis a validar en el MVP; los sistemas son un SUPUESTO. Problema elegido frente a orientar próximos pasos, que queda para después». Respaldo R01.

### D04 · Qué es CGE y qué no · 1:15
- **Mensaje:** CGE ordena la evidencia que ya existe, sin reemplazar ningún sistema.
- **En pantalla, dos columnas:**
  - **Hace:** muestra, por capacidad del perfil, si tiene evidencia que cumple, insuficiente o sin evidencia, con origen y fecha; y si los prerrequisitos tienen evidencia. Propone qué hacer y deja registrada la decisión.
  - **No hace:** no reemplaza los sistemas del instituto; no copia notas (guarda referencias); no emite credenciales; no decide por nadie. **«Sin evidencia» no significa «no domina».**
- **Visual:** dos columnas «Sí / No» con íconos neutros.
- **Respaldo:** R01, R02.

### D05 · Quién gana qué · 1:00
- **Mensaje:** Cada actor gana algo concreto, y a los docentes no se los carga de más.
- **En pantalla (tabla o diagrama de actores):**

| Actor | Qué gana |
| --- | --- |
| Coordinador académico (usuario) | Saber qué demostró cada estudiante y qué falta, sin revisar registros a mano |
| Docente (usuario secundario) | Vincula su evidencia eligiendo de una lista, sin cargar dos veces |
| Dirección académica (compra) | Seguimiento trazable: qué se decidió, con qué datos y por qué |
| Instituto (paga) | Una prueba acotada, con salida, antes de comprometerse |
| Innovación académica (sponsor) | Un cambio medible, con responsable del catálogo |
| Estudiantes (beneficiarios) | Acompañamiento a tiempo y sin intervenciones de más |

- **Pie:** «Tope de carga docente: ≤ +10 % frente a la planilla, catálogo incluido · SUPUESTO a medir en el MVP».

### D06 · Pantalla: la consulta · 1:30
- **Mensaje:** La coordinadora ve el estado de cada capacidad, verificado contra el origen y con fecha.
- **Visual: pantalla ilustrativa** de la consulta de **E-017**, perfil de la carrera, consulta del 09/12/2026:

| Capacidad | Estado (texto + color) | Verificado | Detalle |
| --- | --- | --- | --- |
| K3 Diseñar una base de datos | INSUFICIENTE | 09/12 | Vínculo del 25/11, no cumple el criterio · docente de la comisión · referencia del origen |
| K2 Modelar entidades (prerrequisito) | VIGENTE | 09/12 | Cumple, 20/11 |
| K1 Programar estructuras básicas (prerrequisito) | REQUIERE_REVALIDACIÓN · plazo | 09/12 | Cumple, 15/10 (55 días); sigue contando como demostrada |

- **Leyenda al pie de la pantalla:** los cuatro estados con una línea cada uno: VIGENTE (cumple y no cambió en el origen), INSUFICIENTE (tiene resultado y no cumple), SIN_EVIDENCIA (no hay resultado: no significa que no domine), REQUIERE_REVALIDACIÓN (cambió en el origen, venció el plazo o la sesión que lo validó fue comprometida).
- **Rótulo:** «Pantalla ilustrativa · datos sintéticos». Respaldo R02, R03.

### D07 · Pantalla: la propuesta explicada · 1:30
- **Mensaje:** CGE propone con reglas que cualquiera puede leer; decide la coordinadora.
- **Visual:** a la izquierda, la escalera de 6 reglas en orden (se aplica la primera que se cumple):
  1. ¿Falta un dato? → «Sin propuesta: falta X»
  2. ¿Registro sin vincular o cambio en el origen? → «Esperar al docente»
  3. ¿Insuficiente aquí y en un prerrequisito? → «Acompañar primero el prerrequisito»
  4. ¿Insuficiente en la capacidad? → «Acompañar la capacidad»
  5. ¿Sin evidencia? → «Sin propuesta: falta evaluar»
  6. ¿Cumple? → «Sin acción»

  A la derecha, **pantalla ilustrativa** del panel de E-017: «Propuesta: Acompañar la capacidad (regla 4). Datos: K3 insuficiente 25/11; K2 y K1 cumplen; lotes conciliados». Botones «Aceptar» y «Rechazar con motivo».
- **Texto chico:** «Sin IA: mismas entradas, misma salida. El estudiante no ve la propuesta y nada se ejecuta solo».
- **Respaldo:** R10.

### D08 · Pantalla: cuando falta un dato · 1:15
- **Mensaje:** Si falta un dato, CGE verifica en lugar de suponer, y la intervención nunca espera más de 7 días hábiles.
- **Visual: pantalla ilustrativa** de **E-042**: «Sin propuesta: falta el lote del 08/12. Ese día hubo un recuperatorio de K3 en su comisión». Debajo, una línea de tiempo:
  - **Día 0:** sin propuesta; se reclama el lote.
  - **Día 5:** «Verificar en el origen antes de acompañar»: el docente busca solo a los afectados (unos 5 min por estudiante).
  - **Día 7:** si nadie verificó, «Acompañar (provisional)», revisable al conciliar.
  - Resultado del caso: el docente encuentra el recuperatorio aprobado → «Sin acción».
- **Rótulo:** «Pantalla ilustrativa · datos sintéticos · plazos SUPUESTOS». Respaldo R10.

### D09 · IA donde suma valor · 1:30
- **Mensaje:** Usamos IA para una tarea acotada, y solo si le gana a una regla simple.
- **En pantalla:**
  - **Tarea:** cuando llega una actividad sin capacidad asociada, sugerirle al docente todas las capacidades que superan un umbral (hasta 5), o ninguna.
  - **Cómo:** búsqueda por significado con un modelo abierto ya entrenado. No se entrena nada, no genera texto, no sale de la institución.
  - **Se mide por cobertura:** si una actividad evalúa 3 capacidades y acierta 1, la cobertura es 33 %, aunque la primera acierte.
  - **Se adopta solo si:** cobertura ≥ 80 % y 15 puntos más que la regla, precisión ≥ 60 %, abstención ≤ 30 %.
- **Visual: pantalla ilustrativa del docente, rotulada «si se adopta la búsqueda»:** «Laboratorio 4: tablas de verdad y leyes de De Morgan» → sugerencia «K0 Aplicar lógica proposicional» (la regla por palabras del primer cuatrimestre no sugeriría nada), con su criterio al lado, nada preseleccionado; debajo, «Lista completa de la materia (8 capacidades): marcá las que evalúa». Barra al costado: tiempo por actividad 3 min → 1,5 min con la lista de la materia.
- **Pie:** «Decide el docente · metas SUPUESTAS». Respaldo R11.

### D10 · Tecnología por valor, no por moda · 0:45
- **Mensaje:** Cada tecnología tuvo que justificar su lugar; varias no lo lograron.
- **En pantalla (tabla compacta):**

| Tecnología | Decisión | Por qué |
| --- | --- | --- |
| Agentes de IA y modelo generativo | Descartados | Los pasos son siempre los mismos; un generativo puede nombrar capacidades que no existen |
| Big data distribuido y minería | Descartados | El volumen entra en SQL; la minería aprendería quién queda registrado, no quién aprende |
| IoT (lectores en laboratorios) | Descartado | Presencia no es dominio |
| Realidad aumentada o virtual | Descartadas | No hay objeto ni espacio que registrar |

- **Respaldo:** R07, R08, R12, R13, R14, R15.

### D11 · Capacitación antes de usarlo · 0:45
- **Mensaje:** 30 minutos de práctica para no leer «sin evidencia» como «no domina».
- **En pantalla:** modo práctica dentro de la misma aplicación, con casos sintéticos, más un video breve con subtítulos. Meta: ≥ 90 % de aciertos y **cero** lecturas de «sin evidencia» como «no domina». Si la práctica no mejora 10 puntos sobre el video, queda solo el video. Alternativa: guía imprimible.
- **Visual: pantalla ilustrativa** del modo práctica: un caso, opciones de propuesta y la devolución «Regla 2: esperar al docente».
- **Pie:** «Modo práctica USD 1.200 y video 400, los paga la startup · SUPUESTO». Respaldo R15.
- **Orador:** cierra con la transición literal a Franco.

---

## Bloque 2 · Franco · 13:00–26:00

### D12 · Referencias, no copias · 1:45
- **Mensaje:** CGE no copia notas: guarda una referencia al sistema del instituto, que sigue siendo la fuente de verdad.
- **Visual (diagrama simple):** Sistema origen del instituto → exportación diaria (IDs, versión y datos de la actividad; sin notas ni nombres) → lista de registros evaluados → el docente **elige** de la lista y valida el vínculo → CGE guarda la referencia (ID, versión, resultado, fecha, docente).
- **Texto chico:** «Un docente valida cada vínculo. La automatización puede proponer, nunca confirmar».
- **Respaldo:** R02.

### D13 · Una nota corregida se detecta al día siguiente · 1:45
- **Mensaje:** Si una nota cambia en el origen, CGE lo marca en un día, no en un mes, y el docente revisa solo eso.
- **Visual:** dos líneas de tiempo.
  - **Con un plazo fijo de 30 días (alternativa descartada):** 10/03 se vincula, 11/03 se corrige la nota, sigue «vigente» hasta el 09/04.
  - **Con detección por versión:** 11/03 se corrige, 12/03 a la mañana queda «cambió en el origen» y se le pide al docente que revalide.
- **Número grande:** revalidaciones **4,7 h/mes** entre todos los docentes (solo lo que cambió, 2 %, y lo que no tiene versión, 5 %). Comparación chica: un plazo fijo para todo costaría 67 h/mes; la planilla de hoy no tiene ningún control.
- **Pie:** «SUPUESTO: 4.000 evidencias por mes en la carrera piloto, 1 min por revalidación». Respaldo R02, R03.

### D14 · El ciclo de cada noche · 2:00
- **Mensaje:** Cada noche, un flujo fijo deja la información lista a las 8 de la mañana.
- **Visual (línea horizontal con horas):** 01:00 el instituto exporta (CSV + manifiesto) → 02:00 validación y deduplicado → curados o cuarentena (actividad sin capacidad) → regla o sugeridor → **07:30 un aviso por docente** (solo IDs y cantidades) → **08:00 vista lista** para el coordinador.
- **Recuadro:** «Si un lote falta o no cuadra: no se publica, se avisa "falta el lote del DD/MM" y se reclama».
- **Comparación chica:** SQL con lote nocturno USD 30/mes contra plataforma distribuida USD 320/mes; la frescura la limita el origen, no la plataforma.
- **Respaldo:** R07, R12.

### D15 · Guardado no es terminado · 1:30
- **Mensaje:** Que algo se guarde no prueba que el proceso terminó; CGE lo controla solo.
- **Visual:** la pantalla del docente con el acuse por etapas: «Asociación guardada · registros liberados: 0 de 6 (en proceso)» → «6 de 6». Debajo, tres pasos: evento guardado en la misma transacción → conciliación cada 15 min → reproceso una sola vez por ID (repetirlo agrega 0).
- **Pie:** «Metas: 0 asociaciones sin liberar después de 30 min; 0 duplicados». Respaldo R12.

### D16 · En la nube, una base por institución · 1:45
- **Mensaje:** El instituto usa CGE como servicio, sin operar infraestructura, y sus datos nunca se mezclan con los de otra institución.
- **Visual:** diagrama de capas: el instituto (navegador) → la startup (aplicación compartida, autorización) → proveedor cloud (una instancia de base compartida con **una base lógica por institución**, cada una con su credencial, backup y exportación).
- **Números (costo de la startup, incluido en el abono):** USD 885/mes en servicio gestionado contra USD 1.220 en máquinas propias; operación de 30 a 12 h/mes.
- **Texto chico:** «Descartado: una sola base con todas las instituciones. Un error expondría datos de otra».
- **Pie:** «Costos didácticos del curso». Respaldo R04.

### D17 · Si algo falla · 2:00
- **Mensaje:** Ante una falla, la consulta sigue; lo que abre apoyo se registra provisional y lo que cierra espera.
- **Visual:** semáforo de dos columnas:
  - **Sigue (modo esencial):** consulta y registro de decisión, con «sin verificar desde DD/MM HH:MM».
  - **Espera:** carga docente, informes, decisiones que cierran o restringen.
  - Regla: «Acompañar» = provisional y reversible. «Sin acción» o cerrar = espera la recuperación.
- **Recuadro de recuperación:** objetivos **RPO 10 min** (como mucho se pierden 10 minutos de datos de la base) **· RTO 40 min** (servicio de vuelta en 40 minutos: 6 + 19 + 15) y **cero vínculos perdidos** con un diario fuera de la base. Rótulo: «Objetivos a ensayar en el MVP, no resultados».
- **Respaldo:** R05, R07.

### D18 · Sin red y con equipos personales · 2:15
- **Mensaje:** Un corte de red no hace perder trabajo, y un equipo perdido se neutraliza en 15 minutos. (Poco texto: dos íconos grandes y tres números; el detalle va en R13 y R14.)
- **Visual, dos mitades:**
  - **Corte de red:** banner ilustrativo «Sesión de: Docente A · 8 borradores sin registrar». El borrador queda en el navegador, cifrado y atado al docente; se reenvía sin duplicar al volver la red; la pantalla se bloquea a los 5 min. Nota: «IoT descartado: ninguna decisión cambia con un dato físico».
  - **Equipos personales:** MFA para todos; exportar listados solo desde equipos del instituto; ante una pérdida, acceso denegado verificado en **≤ 15 min**. Costo: **USD 83/mes + 375** contra MDM para todos **USD 534/mes**.
- **Pie:** «SUPUESTOS a ensayar en el MVP». Respaldo R13, R14.
- **Orador:** cierra con la transición literal a Tobías.

---

## Bloque 3 · Tobías · 26:00–39:00

### D19 · Lo que ve la dirección · 1:45
- **Mensaje:** La dirección ve rangos, no tasas que esconden a quienes más lo necesitan.
- **Visual:** dos barras para la misma comisión (30 elegibles, 27 con resultado, 13 insuficientes, 3 sin resultado):
  - **Tasa única:** 48,1 % de insuficientes → «sin alerta».
  - **Rango:** 43,3 % a 53,3 % → el umbral del 50 % cae adentro → **alerta: completar el registro antes de decidir**.
- **Texto chico:** «Cobertura verificada y pendiente por separado. Una coincidencia en prerrequisitos abre una revisión con docentes; no es una causa. El tablero orienta; decide la dirección».
- **Línea extra:** «Un acta en papel cerrada no se revalida cada mes: 1,7 h/mes de trabajo docente».
- **Pie:** «Datos sintéticos». Respaldo R06, R08.

### D20 · Tiempo docente donde hace falta · 1:00
- **Mensaje:** Para completar registros, la dirección autoriza bloques de 50 minutos con una regla simple, y quien está por egresar va primero.
- **En pantalla:** regla: un bloque si un docente tiene **7 o más** casos por encima de su base de 10 (en el caso, A y B). Ningún caso de un estudiante por egresar o en acreditación queda pendiente. Con criticidad alta, si dos opciones cuestan casi lo mismo (menos de 5 % de diferencia), gana la que deja menos pendientes: por eso también C (6 casos). Caso: 86 casos, **3 bloques, 0 pendientes**.
- **Visual:** barras por docente (A 20, B 20, C 16, D, E y F 10 cada uno) con la línea de base en 10.
- **Pie:** «SUPUESTOS: 5 min por caso; pesos fijados por la dirección». Respaldo R09.

### D21 · Contra lo que hacen hoy · 1:30
- **Mensaje:** La planilla es barata y alcanza en casos simples; no ve cambios ni deja rastro.
- **Visual (tabla comparativa):**

| | **Planilla y mail (hoy, supuesto)** | **CGE** |
| --- | --- | --- |
| Minutos docentes por día (carrera piloto, sin catálogo) | 104 | 112,5 (+8 %) |
| Detecta una nota corregida en el origen | Solo si alguien lo recuerda | Al día siguiente |
| Muestra si faltan los prerrequisitos | No | Sí, como orden de lectura |
| Deja rastro de con qué datos se decidió | No | Propuesta, regla y motivo |
| Control de falsos «demostrado» | No | Meta 0, auditoría mensual |
| Costo | Casi nulo | Ver D23 |

- **Texto chico:** «CGE cuesta más tiempo docente que la planilla, no menos; a cambio controla cambios y deja rastro. La planilla alcanza con pocas capacidades sin prerrequisitos y pocas consultas. También descartamos adoptar CGE en todo el instituto sin probarlo».
- **Pie:** «SUPUESTOS a medir en el MVP». Respaldo R01, R07.

### D22 · Cuándo dejar la planilla · 1:00
- **Mensaje:** Solo dejamos la planilla si se cumplen los cuatro umbrales.
- **Visual:** cuatro tarjetas grandes:
  1. **Tiempo del coordinador** ≤ 50 % del de la planilla.
  2. **Falsos «demostrado»:** 0.
  3. **El prerrequisito cambia la decisión** en ≥ 20 % de las consultas con brecha.
  4. **Carga docente** ≤ +10 % frente a la planilla, catálogo incluido.
- **Pie:** «Se miden al cierre del cuatrimestre del piloto». Respaldo R01.

### D23 · Cuánto cuesta y cuánto devuelve · 1:45
- **Mensaje:** Con una carrera el instituto pierde; con dos, recupera la inversión. Por eso pedimos una prueba, no la adopción.
- **Visual:** gráfico de barras del ROI del primer año por cantidad de carreras: **1 carrera −16,2 %**, **2 carreras +22,2 %**, **3 carreras +44,1 %**; una barra aparte, «1 carrera con solo 10 min ahorrados: −56,8 %». Línea en 0 y marca «equilibrio: 2 carreras».
- **Al costado:** TCO de una carrera **USD 9.839** (fijos del instituto 6.171 + por carrera 3.668). Beneficio **USD 8.250** en tiempo liberado (320 h de coordinación + 10 h de avisos), **no caja**. Lo que no tiene precio: **cero falsos «demostrado»**.
- **Pie:** «SUPUESTOS: 40 consultas/mes por coordinador, 40 min por consulta hoy; se miden en los días 1–30». Respaldo R16.

### D24 · Nuestra viabilidad y su salida · 1:00
- **Mensaje:** Les mostramos nuestros números para que sepan qué riesgo corren con nosotros, y cómo salir.
- **En pantalla:** costo fijo de la startup USD 1.080/mes; abono hipotético USD 400 por institución; margen 335 por institución (lo que queda después de su costo variable); **equilibrio en 4 instituciones (6 si el soporte de cada sistema distinto pide 8 h por mes)**. La startup invierte USD 4.400 en desarrollo. **Salida del instituto:** exportación de sus datos en formato abierto, prueba de restauración, plazo contractual y vuelta a la planilla.
- **Visual:** dos barras (base y adverso) con la línea de equilibrio; a la derecha, la «puerta de salida» con 4 ítems.
- **Pie:** «SUPUESTOS; nada es venta». Respaldo R16.

### D25 · El plan de 90 días · 1:30
- **Mensaje:** 90 días para validar, pilotear y decidir con datos.
- **Visual (línea de tiempo en tres tramos, con responsable):**
  - **Días 1–30 · Validar** (sponsor + TI del instituto; la startup en los ensayos): responsable del catálogo con horas, catálogo de la carrera cargado, exportación con versión confirmada, línea base con la planilla, MFA al 100 %, capacitación, ensayos de restauración, corte de red y pérdida de equipo.
  - **Días 31–80 · Pilotear** (coordinación + startup): 2 coordinadores y 6 docentes; la planilla sigue en paralelo.
  - **Días 81–90 · Decidir** (dirección académica): seguir hasta el cierre del cuatrimestre, cambiar o detener.
  - **Cierre del cuatrimestre:** los cuatro umbrales deciden si se escala a una segunda carrera.
- **Pie:** «Costo para el instituto hasta el día 90: ≈ USD 2.900 · SUPUESTO». Respaldo R16.

### D26 · Cuándo frenamos y qué nos preocupa · 1:30
- **Mensaje:** Sabemos de antemano qué nos obliga a frenar, y quién se ocupa de cada riesgo.
- **Izquierda, paradas:**
  1. **Día 30:** sin responsable del catálogo o sin exportación con versión → se detiene o se reformula.
  2. **Un falso «demostrado» causado por CGE** → se suspende hasta corregir; **un segundo** → se detiene.
  3. **Día 90:** el tiempo por consulta no bajó o la carga docente supera +10 % → se detiene.
- **Derecha, riesgos con responsable:** quién mantiene el catálogo (sponsor); si el origen exporta con versión (TI del instituto); cuántos casos revisados terminan en evidencia (coordinación); la economía y el soporte real (startup); aceptación de MFA (startup); objetivos de recuperación sin ensayar (startup).
- **Respaldo:** R16.

### D27 · El pedido · 1:30
- **Mensaje:** Les pedimos 90 días y unos USD 2.900 para comprobarlo en una carrera.
- **En pantalla, tres respuestas grandes:**
  - **Por qué financiarlo:** decisiones con información verificada, sin cargar de más a los docentes (tope +10 %), con una prueba acotada y medible.
  - **Qué hacemos primero:** designar con ustedes al responsable del catálogo y confirmar la exportación con versión.
  - **Qué nos detiene:** sin catálogo o sin exportación el día 30; un falso «demostrado» repetido; sin mejora el día 90.
- **Abajo:** «Hoy: aprobar el MVP · designar sponsor, responsable del catálogo y referente de TI».
- **Orador:** dice el pedido literal y el cierre de la historia (vuelve la imagen de D02, ahora con E-017 «acompañar» y E-042 «sin acción»).

### D28 · Preguntas · 0:30
- **En pantalla:** «Gracias. ¿Preguntas?» y los tres nombres. Sin más texto.

---

## D29 · Índice de respaldo

Una diapositiva con enlaces (o códigos para saltar) a R01–R16 y A1–A6, con el título corto de cada una. Se muestra solo si hace falta.

## Diapositivas de respaldo (R01–R16)

Cada una responde la pregunta probable de su tema. Mismo estilo que el cuerpo principal, con más detalle permitido.

### R01 · Cuándo vale la pena dejar la planilla
- Cuatro umbrales (D22) y las palancas para no cargar al docente: asociar una vez por actividad, no por estudiante; elegir, no tipear; catálogo acotado a una carrera y a prerrequisitos directos; un responsable del catálogo con horas pagas; sugerencias solo si mejoran.
- Ejemplo: actividad de 30 estudiantes: planilla 15 min; CGE 18 min (+20 %), o 16 min con sugerencias (+7 %). El sobrecosto es por actividad y se diluye en actividades grandes. En el día completo: +8 % (D21).
- Objeción adversa: si una matriz mejorada resolviera el 90 % de las consultas o nadie mantuviera el catálogo, se reformula.

### R02 · Por qué no alcanza un plazo de 30 días
- Línea de tiempo de D13. Los 30 días quedan solo como respaldo para lo que no tiene versión (por ejemplo, una planilla de cátedra); un acta en papel cerrada no vence por plazo.
- Tabla de carga docente: registrar ~30 s en los tres casos; mantener correcto: planilla sin control, revalidar todo 67 h/mes, CGE 4,7 h/mes; avisos: un aviso diario agrupado. Umbral: si las revalidaciones superan 1 h por docente por mes, se revisa.

### R03 · Cómo medimos que se decide mejor
- Indicador principal: estados auditados que coincidían con el origen a la fecha mostrada: **0 falsos «demostrado» y ≥ 98 % de coincidencia**, mejor que la planilla con la misma auditoría. Una «sin evidencia» real cuenta como correcta.
- La coordinación audita 10 decisiones por mes (unos 100 estados), sin trabajo docente.
- Decisiones informadas ≥ 90 %; carga de revalidación ≤ 1 h por docente por mes.
- Por qué cambiamos el indicador anterior («todo vigente»): castigaba una decisión correcta, como acompañar K3 y pedir que se evalúe K0 porque K0 no tiene evidencia.

### R04 · Nube: costo y aislamiento
- Tabla: servicio gestionado USD 885 contra máquinas propias 1.220. Una base dedicada por institución excedía el presupuesto en USD 120; la base lógica en instancia compartida conserva credencial, backup, restauración y exportación por institución. Se comparte solo el cómputo, con cuotas por base.
- Regla: cada institución nueva paga su costo marginal; una instancia dedicada se cobra como opción.
- Una caída nunca vence, degrada ni confirma una evidencia: plazos congelados y «sin verificar desde».

### R05 · Modo esencial: decidir o esperar
- Tabla: reversible y amplía el apoyo → provisional; cierra o restringe → espera, salvo verificación manual en el origen.
- Ejemplo: modo esencial el 09/12 de 10:00 a 14:00; E-017 decide «acompañar» provisional; E-042 quiere cerrar el seguimiento → espera.
- Control: si más del 10 % de las provisionales cambia al recuperar, la regla se restringe. Tercer dominio de reserva descartado: USD 40/mes por encima del presupuesto.

### R06 · 80 % de cobertura con la mitad pendiente
- Ficha para la dirección: cobertura verificada 40 %, rango 40 % a 80 %; 20 pendientes por plazo (12 de 31 a 60 días, 8 de más de 60); estimación 78 % rotulada.
- Recomendación: revalidar una muestra de 10 de las 20, las más viejas primero (unos 10 min docentes). Si se confirman 9 o más, se decide con la estimación; si no, se revalidan todas. La dirección decide y registra su motivo.

### R07 · Recuperación sin perder vínculos
- Orden: 1) restaurar el backup; 2) reaplicar el diario (vínculos, revalidaciones, asociaciones, decisiones); 3) reprocesar los CSV con la misma clave; 4) reconciliar versiones; 5) publicar indicadores solo si cuadran contra la foto del corte.
- Carga docente: 112,5 min por día, +8 % frente a la planilla (104), dentro del tope de 10 %.
- SQL frente a distribuido: USD 30 contra 320/mes, misma frescura.

### R08 · Por qué no una tasa única
- Ejemplo de D19 completo y tabla presencial / digital: presencial 36 % a 76 %, digital 64,3 % a 74,3 %: los rangos se superponen, no se puede decir que una modalidad funcione mejor.
- Qué recibe la dirección: rango y cobertura por modalidad y comisión; si el umbral cae dentro; perfil de los ausentes en cantidades (con menos de 5, solo a la coordinación); qué haría con el mínimo y con el máximo; costo de completar (3 casos × 5 min).
- Actas: revalidar cada acta a los 30 días costaba 26,7 h/mes; acta cerrada sin revalidación periódica, 1,7 h/mes.

### R09 · Bloques docentes y estudiantes por egresar
- UM = unidades de costo que fija la dirección (45 por bloque, 9 por caso sin resolver, 3 por lugar ocioso).
- Tabla de escenarios: 0 bloques 234 UM (26 pendientes); 2 bloques 144 UM (6); 3 bloques 147 UM (0).
- Si los 6 pendientes están por egresar, 2 bloques no son óptimos: no son factibles. Restricción dura: ningún caso formal pendiente. Desempate: si dos opciones difieren menos del 5 %, gana la que deja menos pendientes.

### R10 · Las 6 reglas y el plazo vencido
- Datos mínimos confirmados antes de «acompañar»: insuficiente validado; lotes conciliados hasta la última instancia evaluativa de esa capacidad en la comisión; sin evidencia más nueva; catálogo con versión; fuera del modo esencial (o confirmado antes).
- Un lote faltante solo frena las capacidades que puede afectar (calendario de instancias evaluativas por comisión).
- Día 5 verificar en el origen; día 7 acompañar provisional. Metas: ≤ 5 % de acompañamientos revertidos; ≤ 5 días hábiles, nunca más de 7.
- Por qué no IA: el Reglamento europeo de IA (considerando 12) excluye los sistemas basados en reglas definidas por personas; si fuera IA, evaluar resultados de aprendizaje sería de alto riesgo. No rige en Argentina: se usa como contraste.

### R11 · Calidad de las sugerencias
- Prueba con 3 capacidades correctas y 1 acertada: cobertura 33 %, precisión 33 %, aunque la primera acierte.
- Tres controles contra omisiones: lista completa de la materia obligatoria; aviso si un parcial del calendario no incluye una capacidad esperada; capacidades sin actividad asociada informadas al corte.
- Costo con la revisión docente: manual 7,5 h; regla + lista 4,25 h; búsqueda 5,7 h el primer cuatrimestre y 3,7 después. Conclusión: el tiempo solo no justifica la búsqueda; la justifica una cobertura mayor.

### R12 · Flujo fijo y textos manipulados
- Comparación: manual / flujo fijo (elegido) / un agente / varios agentes.
- Textos manipulados: se compara solo el texto limpio; ante señales (nombres de más de 2 capacidades, repeticiones, frases con forma de instrucción), el sugeridor se abstiene y marca «texto a revisar». Ningún componente con IA puede escribir: solo confirma el servicio de catálogo y vínculos, después de persistir.
- Tiempo humano para 150 actividades por cuatrimestre: 12,5 h → 7,5 h (desaparecen los 2 min de coordinación por actividad).

### R13 · Borradores en una PC compartida
- Sin red nadie inicia sesión. Mientras haya borradores, la pantalla muestra «Sesión de: Docente A» y se bloquea a los 5 min.
- Borrador cifrado con una clave que vive solo en la sesión de A, con permiso firmado por 12 h. El servidor lo acepta solo del mismo usuario autenticado. Si entra otro usuario, se borran con aviso a A (pierde como mucho 5 min de recarga).
- IoT: lectores, gateway, instalación y credenciales: USD 1.010 + 30/mes; ninguna decisión cambia con ese dato.

### R14 · Pérdida de una notebook con la sesión abierta
- Pasos: T0 aviso a la mesa de ayuda; +5 min se revocan todas las sesiones; +10 min se reemplaza el segundo factor; mismo día sigue desde otro equipo; **≤ 15 min acceso denegado verificado**.
- Decisiones del coordinador desde la última actividad legítima: provisionales hasta reconfirmarlas. Si es un docente: sus vínculos pasan a «requiere revalidación: sesión comprometida» y salen de los indicadores.
- Costos: portal con MFA USD 83/mes + 375 (15 llaves físicas) contra MDM para todos USD 534/mes.

### R15 · Capacitación: por qué no RA ni RV
- Tabla de modalidades: video USD 400 (5,9 por usuario); 2D 1.200 (17,6); RA 2.400 (35,3); RV 5.750 (84,6), para 68 usuarios.
- RA: no hay objeto físico cuyo estado importe y obligaría a pasar por la cámara actas con notas y nombres. RV: la tarea no tiene dimensión espacial y excluye a quien no tiene visor o se marea. Gemelo digital: no hay activo físico.
- Medición: dos tandas de 10 casos nuevos; solo conteos anónimos.

### R16 · Economía completa y MVP
- Proveedor: fijo 1.080 = 885 + 65 + 30 + 75 + 25; variable 65 por institución; abono 400; margen 335 (185 en el adverso); equilibrio 4 (6).
- Comprador: fijos 6.171 (abono 4.800 + identidad 1.371); por carrera 3.668 (catálogo 1.000, carga docente extra 708, mantenimiento 600, bloques 750, actas 510, capacitación 100); TCO 9.839; beneficio 8.250; equilibrio 1,35 → 2 carreras.
- Costo hasta el día 90: abono 1.200 + identidad 249 + llaves 375 + catálogo 1.000 + capacitación 100 ≈ USD 2.900 (≈ 2.000 si se frena el día 30).

## Apéndice académico (A1–A6)

Se muestra solo si el profesor lo pide.

### A1 · Matriz curricular I–XIII y PLN
Tabla de 15 filas tal como figura en H16, sección E: I TIC (aplica), II NTIT (aplica), III NTIC y procesos (aplica), IV-A BI (aplica), IV-B Analítica (aplica: optimización), V Cloud (aplica), VI Big Data (descarta lo distribuido), VII Minería y DW (DW aplica, minería descartada), VIII Virtualización (aplica como modelo lógico), IX IA (aplica sin generativos), PLN (aplica condicionado), X IoT (descarta), XI BYOD (aplica), XII RA/RV (descarta), XIII Transformación (aplica). Cada fila con su razón.

### A2 · Fuentes primarias
Las 15 fuentes de CONTEXTO §8, una línea cada una: entidad, título, versión o fecha. Ejemplos: 1EdTech CASE v1.1; OMG BPMN 2.0.2; NIST SP 800-34, 800-207, 800-145 y NISTIR 8259A; Microsoft (multitenancy, star schema); Apache Beam; NIST/SEMATECH; Google OR-Tools; Reglamento (UE) 2024/1689; scikit-learn; OWASP LLM06:2025; W3C WebXR.

### A3 · Uso de IA y verificación humana
Cómo trabajamos: la IA propuso alternativas, cálculos y redacción; el equipo decidió y descartó; en cada entrega una persona abrió la fuente y comprobó lo citado; desde H07, un segundo agente revisó contra la rúbrica. Herramientas: Claude y, al inicio, ChatGPT. Ejemplos de propuestas adoptadas y decisiones humanas (de las trazas de cada hito).

### A4 · Tablero de decisiones D-001 a D-016
Una fila por decisión: qué se decidió y qué la haría cambiar (resumen de CONTEXTO §3).

### A5 · Vocabulario de estados
VIGENTE, INSUFICIENTE, SIN_EVIDENCIA, REQUIERE_REVALIDACIÓN (plazo, cambió en el origen, sesión comprometida); pedido de revalidación; propuestas; «consulta no completada», «referencia no verificable».

### A6 · Supuestos abiertos
Los de CONTEXTO §7 agrupados: datos del instituto (exportación con versión, elegibles, calendario, actas), tiempos docentes, costos y abono, metas.
