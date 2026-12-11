# Defensa — Repaso de los 16 hitos

Resumen de cada hito para repasar antes de la defensa, en lenguaje simple y con foco en **qué decidimos y por qué**. Vale la última versión de cada hito: las v2 de H01–H13 (con la devolución docente) y H14–H16. Si algo de acá no coincide con CONTEXTO.md o con el hito, manda el hito.

## El hilo en un párrafo

El instituto `FU35-0168` es un terciario mediano con sistemas que no se hablan entre sí y donde un error sobre un estudiante tiene consecuencias (criticidad alta). Elegimos un problema: **el coordinador no sabe qué capacidades demostró un estudiante ni si le faltan las bases**. CGE lo resuelve sin reemplazar ningún sistema: guarda **referencias** a las evaluaciones del origen, un **docente valida** cada vínculo y CGE **detecta cuando algo cambia**. Encima de eso se construyó todo lo demás: la nube (H04), qué pasa si algo falla (H05), qué ve la dirección (H06–H09), cómo se propone una decisión (H10), dónde usar IA y dónde no (H11–H12), qué tecnologías no sumaban (H13–H15) y, al final, la recomendación: **un MVP de 90 días en una carrera** (H16).

**Tres ideas que atraviesan todo:**
- **Sin evidencia no significa que no domine.** Puede no estar evaluado o no estar cargado.
- **Nunca confirmar sin guardar.** Un «listo» en pantalla solo aparece cuando el dato está persistido.
- **Todo número es un supuesto** rotulado, salvo los datos del caso. No hay clientes ni resultados medidos.

---

## H01 · Ficha de oportunidad — ¿qué problema atacamos?

**En simple:** elegimos el problema y fijamos cómo sabríamos si vale la pena.

**Decisión D-001: CONTINUAR INVESTIGANDO el problema A** (el coordinador no ve qué demostró un estudiante ni sus prerrequisitos). Se posterga el problema B (orientar próximos pasos), porque depende de tener primero un registro confiable.

**Por qué:** el prerrequisito es justo lo que una planilla no muestra sin una estructura extra.

**Alternativa convencional:** una matriz en planilla compartida. Alcanza con pocas capacidades sin dependencias y pocas consultas.

**Los cuatro umbrales para dejar la planilla** (se miden en un piloto de un cuatrimestre; tienen que cumplirse los cuatro):
1. Tiempo del coordinador ≤ 50 % del de la planilla.
2. 0 capacidades dadas por demostradas sin evidencia válida.
3. El prerrequisito cambia la decisión en ≥ 20 % de las consultas con brecha.
4. Carga docente ≤ +10 % sobre la planilla, catálogo incluido.

**Cómo no cargar al docente:** asociar una vez por actividad (no por estudiante), elegir de una lista en vez de tipear, catálogo acotado, un responsable del catálogo con horas pagas y sugerencias solo si mejoran. Ejemplo: actividad de 30 estudiantes, planilla 15 min, CGE 18 min (+20 %) o 16 min con sugerencias (+7 %).

**Riesgo principal:** que nadie mantenga el catálogo de capacidades (S-03).

---

## H02 · Mapa de integración — ¿de dónde salen los datos?

**En simple:** cómo llega la evidencia a CGE sin copiar notas y sin cargar al docente.

**Decisión D-002: carga manual con referencia al origen y detección diaria de cambios por versión.** El docente **elige** el registro de una lista que llega del origen y valida el vínculo. CGE guarda ID y versión, **no la nota**.

**Por qué:** el origen sigue siendo la fuente de verdad. Si una nota se corrige el 11/03, el 12/03 a la mañana CGE la marca «cambió en el origen» y deja de contar como demostrada. **El error dura un día, no un mes.**

**Descartamos:** copiar el CSV de notas completo (copiaría calificaciones) y el correo (un estado enviado queda viejo).

**Números:** revalidar solo lo que cambió (2 %) y lo que no tiene versión (5 %) = **4,7 h/mes** entre todos los docentes, contra **67 h/mes** si se revalidara todo cada 30 días.

**Qué cambió con la devolución:** los 30 días ya no detectan cambios; quedan solo de respaldo para lo que no tiene versión (por ejemplo, una planilla de cátedra). Se justifican porque el seguimiento se decide por corte mensual. Un acta en papel cerrada no vence.

---

## H03 · Experiencia y transformación — ¿cómo decide el coordinador?

**En simple:** el recorrido del coordinador y qué pasa cuando el docente no responde.

**Decisión D-003: revalidación asíncrona con plazo, estado y responsable.** Pedido al docente con **5 días hábiles**, solo si el registro cambió en el origen o si la decisión depende de esa capacidad. Los pedidos llegan agrupados en **un aviso diario**. Solo el docente revalida.

**Por qué:** solo el docente puede verificar contra el origen. Pedir no es lo mismo que validar: una capacidad vuelve a VIGENTE solo cuando el docente confirma.

**Excepción:** si el docente no responde en 5 días, el pedido queda «revalidación vencida» y se deriva a la coordinación de la carrera.

**El indicador que cambiamos:** antes medíamos «decisiones con todo vigente», y eso castigaba una decisión correcta, como acompañar K3 y pedir que se evalúe K0 **porque** K0 no tiene evidencia. Ahora medimos **confiabilidad**: estados que coincidían con el origen a la fecha mostrada. Meta: **0 falsos «demostrado» y ≥ 98 %**. Lo audita la coordinación con **10 decisiones por mes**, sin trabajo docente.

**Descartamos:** publicar en la web o en una comunidad virtual (datos de estudiantes).

---

## H04 · Decisión cloud — ¿dónde y cómo corre?

**En simple:** dónde se aloja CGE y cómo se separan los datos de cada institución.

**Decisión D-004: SaaS sobre PaaS (servicio gestionado en nube pública), modelo bridge: aplicación compartida y una base lógica por institución** dentro de una instancia compartida, cada una con su credencial, backup, restauración y exportación. Autoescalado: mínimo 2 réplicas.

**Por qué:** cuesta **USD 885/mes** contra **1.220** con máquinas propias, y la operación baja de 30 a 12 h/mes.

**Descartamos:**
- **Pool** (una sola base con columna de institución): un error de consulta expondría datos de otra institución.
- **Una instancia dedicada por institución:** excede el presupuesto en USD 120.
- **Máquinas propias (VM):** excede en USD 270.

**Pregunta del profesor:** si una segunda base supera el presupuesto, cambiamos **dónde corre la base, no cómo se separan los datos**.

**Regla:** cada institución nueva paga su costo marginal en el abono. Una caída nunca vence, degrada ni confirma una evidencia: los plazos se congelan y se muestra «sin verificar desde».

---

## H05 · Capacidad y continuidad — ¿qué pasa si algo falla?

**En simple:** si se cae una parte del servicio en el momento de más uso.

**Decisión D-005: degradar a un modo esencial** en vez de pagar un tercer dominio de reserva. En modo esencial siguen la consulta y el registro de decisiones; se suspenden la carga docente, los informes y la detección de cambios. Todo se marca «sin verificar desde DD/MM HH:MM».

**Regla para decidir durante la falla (v2):**
- Lo que **amplía el apoyo** y es reversible (acompañar) → se registra **provisional**.
- Lo que **cierra o restringe** (dar por terminado un seguimiento) → **espera** la recuperación, salvo verificación manual en el origen.

**Por qué:** el error caro es cerrar sobre una evidencia que quizá cambió; ofrecer apoyo de más es barato.

**Descartamos:** la reserva (tercer dominio), USD 190/mes, USD 40 por encima del presupuesto.

**Números:** objetivos **RPO 10 min** y **RTO 40 min (6 + 19 + 15)**. Con los datos actuales no se cumplen (25 y 43 min): son **objetivos a ensayar**. Si más del 10 % de las decisiones provisionales cambia al recuperar, la regla se restringe.

---

## H06 · Ficha BI — ¿qué ve la dirección?

**En simple:** el tablero mensual de la dirección para decidir dónde reforzar el acompañamiento.

**Decisión D-006: indicadores = estudiantes distintos ÷ elegibles al corte** (nunca filas ni activos). Con la carga incompleta no se publican tasas ni alertas: solo conteos «preliminar».

**Tres indicadores:**
1. **Cobertura demostrada**, en dos partes: verificada y pendiente de revalidación, como **rango**.
2. **Faltas coincidentes en prerrequisitos:** es una coincidencia, **no una causa**; abre una revisión con docentes.
3. **Compuerta de calidad:** si no están todas las fuentes, se bloquea.

**Por qué:** un dato faltante no es cero. En el caso de prueba, 37,5 % (distintos ÷ elegibles) contra 83,3 % (filas ÷ activos): contar filas infla.

**Pregunta del profesor:** con 80 % de cobertura y la mitad pendiente, la dirección ve **verificada 40 %, rango 40 % a 80 %**, y se revalida primero una muestra de 10. **El BI orienta; decide la dirección** y registra su motivo.

---

## H07 · Plataforma y flujo de datos — ¿cómo llegan los datos cada día?

**En simple:** el proceso nocturno que trae la lista de evaluaciones del instituto.

**Decisión D-007: SQL con un lote nocturno idempotente** (repetirlo no duplica). El instituto exporta un CSV con manifiesto a la 01:00; a las 02:00 se valida, se deduplica y lo que no tiene capacidad asociada va a cuarentena; a las 08:00 la vista está lista.

**Por qué:** el volumen es chico (el peor día se procesa en 30 s) y la frescura la limita el origen, no la plataforma.

**Descartamos:** la plataforma distribuida (cola + consumidores): USD 320/mes contra **30**, sin mejorar la frescura.

**Qué cambió con la devolución:** un **diario de solo agregado**, fuera de la base y en otra región, guarda cada vínculo, revalidación y decisión antes de confirmar. Tras restaurar un backup se reaplica: **cero vínculos perdidos** sin pedirle nada a nadie (objetivo a ensayar).

**Números:** carga docente **112,5 min/día** en la carrera piloto, contra **104** con la planilla: **+8 %** sin contar el catálogo (el tope de 10 % lo incluye y se mide en el piloto). A cambio, CGE controla los cambios en el origen; la planilla no.

---

## H08 · EDA, DW y señal accionable — ¿falta aprendizaje o falta registro?

**En simple:** la comisión presencial parece peor, pero quizá solo tiene menos registros cargados.

**Decisión D-008: una vista SQL por modalidad, sin minería; con muchos ausentes no se recorta ni se refuerza: primero se completa el registro.**

**Por qué:** presencial va de **36 % a 76 %** y digital de **64,3 % a 74,3 %**. Los rangos se superponen: no se puede decir que una sea mejor.

**Dos alertas:** **aprendizaje** (más de 50 % insuficientes) y **registro** (los faltantes podrían cruzar el 50 %).

**Descartamos:** minería y un clasificador de riesgo: aprenderían quién queda registrado, no quién aprende.

**Pregunta del profesor:** con 90 % de cobertura, la tasa única igual es riesgosa. Comisión de 30: tasa única **48,1 %** sin alerta; rango **43,3 % a 53,3 %** con alerta. **Se eliminó la tasa única:** siempre rango y cobertura.

**Actas en papel:** revalidarlas cada 30 días costaba 26,7 h/mes; un acta cerrada no se revalida salvo rectificación: **1,7 h/mes**.

---

## H09 · Analítica para cambiar una decisión — ¿cuánto tiempo docente autorizar?

**En simple:** para completar registros faltantes, la dirección autoriza bloques de tiempo docente.

**Decisión D-009: bloques de 50 min (10 casos) con una regla simple:** un bloque si el docente tiene **7 o más casos** por encima de su base de 10. Es un problema de optimización: costo = 45 por bloque + 9 por caso sin resolver + 3 por lugar ocioso (unidades que fija la dirección).

**Caso:** 86 casos. Dos bloques: 144 UM con 6 pendientes. Tres bloques: 147 UM con **0 pendientes**.

**Qué cambió con la devolución:**
- Casos **formales** (por egresar o en acreditación) primero, y **ninguno puede quedar pendiente** (restricción dura).
- Si dos opciones difieren menos del 5 %, gana la que deja menos pendientes.
- **Hoy: tres bloques**, mientras no se mida cuántos casos revisados terminan en evidencia (*p*).

**Pregunta del profesor:** si los 6 pendientes están por egresar, dos bloques **dejan de ser factibles**: hay que dar el tercero.

**Descartamos:** pronóstico y minería de procesos (no hacían falta o no había datos).

---

## H10 · Una decisión explicable — ¿qué le propone CGE al coordinador?

**En simple:** para cada estudiante y capacidad, CGE sugiere qué hacer, y el coordinador decide.

**Decisión D-010: 6 reglas fijas en orden, sin IA.** Se aplica la primera que se cumple:
1. Falta un dato → sin propuesta.
2. Registro sin vincular o cambio en el origen → esperar al docente.
3. Insuficiente aquí y en un prerrequisito → acompañar primero el prerrequisito.
4. Insuficiente → acompañar la capacidad.
5. Sin evidencia → falta evaluar.
6. Cumple → sin acción.

El coordinador decide y registra la propuesta, la regla y el motivo si la rechaza. El estudiante no la ve.

**Por qué no IA:** con criticidad alta hace falta la misma salida para las mismas entradas y poder explicarla. El Reglamento europeo de IA excluye los sistemas basados en reglas de personas (no rige en Argentina; se usó como contraste).

**Descartamos:** la planilla (cada coordinador decide a su manera) y una estimación bayesiana (infiere sin evidencia).

**Qué cambió con la devolución:** «acompañar» solo sale con **datos mínimos confirmados**. Un lote faltante solo frena las capacidades que puede afectar. **Día 5:** el docente verifica en el origen. **Día 7:** «acompañar» provisional. Nunca más de 7 días hábiles.

**El caso de la presentación:** E-017 → regla 4. E-042 → falta el lote del 08/12 (hubo recuperatorio de K3), se verifica y estaba aprobado → sin acción.

---

## H11 · Una capacidad inteligente — ¿dónde sí usamos IA?

**En simple:** cuando llega una actividad que no tiene capacidad asociada, sugerirle al docente cuáles evalúa.

**Decisión D-011: primer cuatrimestre con una regla por palabras; al cierre se evalúa una búsqueda por significado** (embeddings de un modelo abierto ya entrenado, sin entrenar nada y sin generar texto). Se activa **solo si le gana a la regla**. Decide siempre el docente.

**Cómo sugiere (v2):** todas las capacidades que superan un umbral, hasta 5, o ninguna. **La lista completa de la materia es obligatoria** antes de confirmar.

**Descartamos:** un clasificador entrenado (no hay ejemplos suficientes) y un modelo generativo (puede inventar capacidades).

**Qué cambió con la devolución:** se mide por **cobertura** (correctas sugeridas ÷ correctas), no por el acierto de la primera. Con 3 correctas y 1 sugerida: **33 %**. Criterio: **cobertura ≥ 80 % y 15 puntos más que la regla, precisión ≥ 60 %, abstención ≤ 30 %**.

**Números:** 150 actividades por cuatrimestre: manual 7,5 h, regla con lista 4,25 h, búsqueda 5,7 h el primero y 3,7 h después. **El tiempo solo no justifica la IA; la justifica una cobertura mayor.**

---

## H12 · Arquitectura de coordinación — ¿quién orquesta el proceso?

**En simple:** quién dispara cada paso del ciclo diario y quién puede frenarlo.

**Decisión D-012: un flujo fijo con un orquestador, sin agentes.** Solo el servicio de catálogo y vínculos confirma, y recién después de guardar. Un aviso diario por docente a las 07:30, con plantilla fija y solo IDs y cantidades.

**Por qué:** los pasos son siempre los mismos, así que un agente no tiene nada que decidir y agrega riesgo (permisos de escritura, pasos distintos cada noche).

**Descartamos:** seguir manual, un agente con herramientas y varios agentes.

**Qué cambió con la devolución:**
- **Guardado no es terminado:** el evento de reproceso se guarda **en la misma transacción** que la asociación; el docente ve «registros liberados 0 de 6»; una **conciliación cada 15 min** detecta lo perdido y reprocesa una sola vez por ID.
- **Textos manipulados:** ante señales sospechosas, el sugeridor se abstiene y marca «texto a revisar».

**Números:** tiempo humano para 150 actividades: **12,5 h → 7,5 h** por cuatrimestre.

---

## H13 · Arquitectura IoT — ¿conectamos sensores?

**En simple:** si sensores en los laboratorios mejorarían CGE.

**Decisión D-013: no se incorpora IoT.** Ninguna decisión cambia con un dato físico: **presencia no es dominio**, y quién rindió ya lo registran el origen y el acta (supuesto a verificar).

**Descartamos:** lectores de asistencia, de uso de equipos y fotos del acta (copiarían notas). Costarían USD 1.010 más 30/mes.

**Lo que sí se sumó:** un **borrador local** para cortes breves de red. El docente sigue cargando en el navegador y se reenvía al volver, sin duplicar. Un corte de 20 min deja unos **8** borradores (25 en el pico).

**Qué cambió con la devolución:**
- Coherencia: el pico pasó a 48 eventos en un cambio de turno (antes superaba al total del día).
- **PC compartida:** el borrador queda atado al docente con un permiso firmado, cifrado con una clave de su sesión. La pantalla se bloquea a los 5 min y, si entra otro usuario, se borra con aviso.

---

## H14 · BYOD — ¿equipos personales?

**En simple:** el 70 % usa su propio equipo; ¿cómo protegemos sin administrarlo?

**Decisión D-014: acceso por identidad y rol, no por dueño del equipo.** MFA para todos, autorización en el servidor, tokens de 15 min y sesión que se cierra a los 30 min sin uso. **Exportar listados solo desde equipos del instituto.** Sin MDM en equipos personales.

**Por qué:** el dato no vive en el equipo; CGE es una aplicación web.

**Descartamos:** MDM para todos (**USD 534/mes**, intrusivo y deja afuera sistemas no compatibles) y el control de aplicación (no hay aplicación instalada).

**Costo elegido:** **USD 83/mes + 375** iniciales (15 llaves físicas para quien no tiene celular compatible).

**Pérdida de una notebook:** en 5 min se revocan las sesiones, en 10 se reemplaza el segundo factor y en **≤ 15 min** se verifica el acceso denegado. Si es un docente, sus vínculos recientes pasan a «sesión comprometida» y se revalidan.

---

## H15 · Experiencia inmersiva — ¿RA o RV?

**En simple:** cómo capacitar para leer bien los estados.

**Decisión D-015: modo práctica 2D dentro de la misma aplicación más un video breve con subtítulos.** **Se descartan RA y RV.**

**Por qué:** la tarea es leer una pantalla. La RA sirve para objetos físicos, y el único candidato, el acta, tiene notas y nombres. La RV sirve para espacios, y acá no hay ninguno. Además, el instituto no garantiza cámara ni visor. El gemelo digital no aplica.

**Números:** costo por usuario: video **5,9**, 2D **17,6**, RA 35,3, RV 84,6 USD. **30 min** por persona.

**Cómo se mide:** dos tandas de 10 casos nuevos. Meta: **≥ 90 % y cero lecturas de «sin evidencia» como «no domina»**. Si la práctica no mejora 10 puntos sobre el video, queda solo el video. Alternativa: guía imprimible.

---

## H16 · Síntesis ejecutiva — ¿qué le recomendamos al comité?

**En simple:** juntar todo y decir si conviene, cuánto cuesta y qué hacer primero.

**Decisión D-016: financiar un MVP de 90 días en una carrera, no la adopción institucional.**
- **Días 1–30, validar:** responsable del catálogo, exportación con versión, línea base con la planilla, MFA, capacitación y ensayos.
- **Días 31–80, pilotear:** con la planilla en paralelo.
- **Días 81–90, decidir:** seguir hasta el cierre del cuatrimestre, cambiar o detener.
- **Al cierre:** los cuatro umbrales de H01 deciden si se escala.

**Paradas:**
- Al día 30, sin responsable del catálogo o sin exportación con versión.
- Un falso «demostrado» de CGE suspende; un segundo detiene.
- Al día 90, sin mejora o con más del 10 % de carga docente.

**Economía del instituto:** TCO **USD 9.839** por carrera y beneficio **8.250** en tiempo liberado (no caja). ROI **−16,2 %** con una carrera, **+22,2 %** con dos y **+44,1 %** con tres. **Equilibrio: 2 carreras.** El MVP cuesta **≈ USD 2.900** hasta el día 90.

**Economía de la startup:** fijo **USD 1.080/mes**, abono 400, margen 335. **Equilibrio: 4 instituciones** (6 en el adverso). Si no llegamos, el instituto conserva la salida (exportación abierta, restauración, reversión).

**Por qué una carrera y no todo:** con una carrera se pierde, con dos se gana, y no tiene sentido ir a dos sin saber si funciona en una.

---

## Tabla final: las 16 decisiones

| Hito | Decisión | Lo que descartamos |
| --- | --- | --- |
| H01 | Investigar el problema A; dejar la planilla solo con los 4 umbrales | Problema B por ahora |
| H02 | Referencia al origen + detección diaria por versión | Copiar notas, correo |
| H03 | Revalidación solo si cambió, con plazo y responsable; indicador de confiabilidad | Publicación web; indicador «todo vigente» |
| H04 | SaaS sobre PaaS, bridge, base lógica por institución | Pool, instancia dedicada, VM propias |
| H05 | Modo esencial: apoyo provisional, cierre espera | Tercer dominio de reserva |
| H06 | Distintos ÷ elegibles; rangos; coincidencia, no causa | Filas ÷ activos |
| H07 | SQL + lote nocturno + diario de vínculos | Plataforma distribuida |
| H08 | Vista SQL por modalidad; siempre rango; completar antes de decidir | Minería, clasificador, tasa única |
| H09 | Bloques con regla de 7, formales primero; hoy tres bloques | No autorizar bloques; dejar formales pendientes |
| H10 | 6 reglas sin IA; verificar en el origen; tope de 7 días | Planilla, estimación bayesiana |
| H11 | Regla primero; búsqueda por significado solo si gana; lista completa obligatoria | Clasificador entrenado, generativo |
| H12 | Flujo fijo con orquestador; evento en la misma transacción | Agentes |
| H13 | Sin IoT; borrador local atado a la identidad | Lectores, cámaras |
| H14 | MFA para todos; exportar solo desde equipos del instituto | MDM para todos |
| H15 | Modo práctica 2D + video | RA, RV, gemelo digital |
| H16 | MVP de 90 días en una carrera, con paradas | Adopción institucional; seguir sin probar |
