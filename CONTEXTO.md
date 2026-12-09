# CONTEXTO — Competency Graph Engine (CGE)

Qué es el producto y qué decidimos hasta ahora. Leer antes de empezar cualquier hito: el dossier es uno solo y cada hito hereda los anteriores. Si un hito cambia algo de esta página, se actualiza esta página en el mismo commit.

Última actualización: H11 (09/12/2026).

## 1. Producto en una línea

CGE permite que un **coordinador académico** consulte qué capacidades demostró un estudiante frente a un perfil formativo, cuáles no tienen evidencia y si sus **prerrequisitos** la tienen, sin reemplazar los sistemas de la institución. Lo que lo diferencia de una matriz en planilla es la relación de prerrequisito.

## 2. Ancla y restricciones (no cambian)

- **Organización ancla:** `FU35-0168` · Instituto terciario · mediana · `conectividad_mixta` · `sistemas_heterogeneos` · madurez media · criticidad alta · restricción presupuestaria media · necesidad `credenciales_competencias`.
- **Restricción 1:** `sistemas_heterogeneos` — no hay API, formato ni identificadores comunes confirmados.
- **Restricción 2:** criticidad alta — un estado erróneo afecta el seguimiento; trazabilidad antes que automatización.
- **Problema elegido (H01, A):** el coordinador no ve qué capacidades demostró un estudiante ni si le faltan prerrequisitos. Problema B (orientación de próximos pasos) postergado.
- **Actores:** usuario = coordinador académico; usuario secundario = docente evaluador; comprador = dirección académica; pagador = el instituto; sponsor = responsable de innovación académica.

## 3. Decisiones vigentes

| ID | Hito | Decisión | Revisar si |
| --- | --- | --- | --- |
| D-001 | H01 | CONTINUAR INVESTIGANDO el problema A | Los procedimientos actuales resuelven las consultas (H-P01) o los docentes no sostienen el catálogo (H-A01) |
| D-002 | H02 | Carga manual de vínculos con referencia al sistema origen (sin copiar notas). Desde H04 se decide **por institución**: manual en el ancla, conector API en B. Desde H07, en el ancla el docente elige el registro de una lista que llega por CSV diario; sigue creando y validando el vínculo. Desde H08, en lo presencial se acepta el número de acta como referencia | La carga docente es insostenible o el instituto confirma exportaciones estructuradas (pasar a CSV) |
| D-003 | H03 | Revalidación asíncrona: pedido con plazo (5 días hábiles), estado y responsable; solo el docente revalida | Los docentes no responden la mayoría de los pedidos o la planilla con mail logra el mismo indicador |
| D-004 | H04 | PaaS gestionado en nube pública (CGE ofrecido como SaaS), aislamiento **bridge**: aplicación compartida y una base por institución; un conector por institución | Una segunda base o el crecimiento de B superan los USD 20 de margen; una institución exige retener identificadores; el PaaS no admite base por institución o exportación; la base es cuello de botella |
| D-005 | H05 | Ante la pérdida de un dominio en el pico, **degradar** a la operación esencial (consulta y registro de decisión) en lugar de reservar un tercer dominio; mejorar puntos recuperables (≤ 10 min) y restauración automatizada, con backup independiente en otra región | La dirección no acepta suspender la carga docente en el pico (pasa a reserva, USD 40/mes más) o el ensayo/contrato no alcanzan RPO 10 min y RTO 40 min |
| D-006 | H06 | Indicadores = estudiantes distintos ÷ elegibles al corte (nunca filas ni activos). Con cobertura completa se publican tasas y alertas con revisión humana; con cobertura incompleta, solo conteos «preliminar» y se bloquean tasas y alertas de esa carrera y del total institucional. «Demostrada» = evidencia que cumple (VIGENTE o REQUIERE_REVALIDACIÓN por plazo); la vigencia se informa aparte. Si el registro cambió en el origen (H07), no cuenta como demostrada ni como brecha hasta revalidar. Desde H08, KPI 1 y 2 se publican como rango y la alerta se divide en dos (ver D-008) | La institución no puede entregar elegibles por corte (solo conteos y KPI 3) o dos cortes seguidos quedan incompletos (revisar D-002/D-004) |
| D-007 | H07 | SQL con lote nocturno idempotente para la lista de registros evaluados del ancla (IDs y fechas, sin notas). Se descarta la plataforma distribuida: cuesta más y no mejora la frescura, que limita el origen | El lote tarda más de 60 min dos veces seguidas (evaluar distribución); se necesita frescura menor a 4 h y hay exportación horaria (mismo SQL, cada hora); la cola de registros sin vínculo crece dos semanas seguidas (revisar D-002) |
| D-008 | H08 | Provisional. Vista SQL de cobertura por modalidad, sin minería ni otro DW. Con muchos ausentes no se recorta ni se refuerza una modalidad: primero se completa el registro | Después de revisar, los insuficientes superan el 50 % de los elegibles, o el máximo de una modalidad queda por debajo del mínimo de la otra (diferencia a investigar, no causa) |
| D-009 | H09 | Provisional. Al corte, la dirección autoriza bloques de tiempo docente (50 min = 10 casos) para completar registros: uno por docente como máximo, si tiene 7 o más ausentes sin revisar por encima de su base de 10. Lo que queda sigue ausente y va primero en el corte siguiente | Un caso lleva 10 min o más, los docentes no usan el tiempo en dos cortes seguidos, o la dirección cambia los pesos (9 UM por caso sin resolver, 3 por lugar ocioso) |
| D-010 | H10 | Provisional. En cada consulta, CGE propone al coordinador qué hacer con un estudiante en una capacidad con 6 reglas fijas en orden (sin IA); el coordinador decide y registra la propuesta, la regla y el motivo si la rechaza | Una regla con 10 propuestas o más tiene más del 20 % rechazadas por el mismo motivo, o la tabla de 20 casos sintéticos no coincide; el catálogo tiene varios niveles y hace falta la cadena completa (consulta recursiva) |
| D-011 | H11 | Provisional. Para actividades en cuarentena (sin capacidad asociada): el primer cuatrimestre se integra una regla por palabras y cada asociación confirmada a mano queda como ejemplo; al cierre se evalúa con ese banco una búsqueda por significado (embeddings de un modelo abierto ya entrenado, sin entrenar nada, sin modelo generativo) y solo se activa si cumple el criterio de adopción. Sugiere hasta 3 capacidades o se abstiene; decide el docente | Aparece un error crítico, el acierto de la primera sugerencia baja de 70 % dos cortes seguidos, cambia la versión del modelo o del catálogo, o el modelo exige más recursos que el lote |

## 4. Invariantes: lo que ningún hito puede romper

1. **Un docente valida cada vínculo** entre evidencia y capacidad. La automatización puede proponer (conector de B), nunca confirmar.
2. **"Sin evidencia" no significa "no domina"**, y los prerrequisitos no acreditan ni infieren dominio: solo ordenan la lectura.
3. **Nunca confirmar sin persistencia:** un acuse o un HTTP 200 no prueba que la operación terminó. Nunca mostrar resultados parciales como completos.
4. **El tenant sale de la identidad verificada**, nunca de un parámetro del navegador.
5. **CGE guarda referencias, no copias** de calificaciones; la fuente de verdad es el sistema origen.
6. **Nada cruza instituciones:** ni datos, ni indicadores, ni agregados (bridge, D-004). Cada mecanismo respeta cómo carga cada institución: manual en el ancla, conector en B (D-002).
7. **Todo número es un supuesto o un dato didáctico**, rotulado. Nada de demanda, clientes ni resultados inventados; las 700 organizaciones no son clientes.

## 5. Vocabulario de estados (definido en H02, C2)

- Consulta: `VIGENTE` (evidencia que cumple el criterio, dentro de 30 días) · `INSUFICIENTE` · `SIN_EVIDENCIA` · `REQUIERE_REVALIDACIÓN`, con motivo: plazo (más de 30 días; meta hipotética) o «cambió en el origen el DD/MM» (H07).
- Pedido de revalidación (H03): `REVALIDACIÓN_PEDIDA` → `VIGENTE` (docente confirma) / `OBSERVADA` (docente corrige) / `REVALIDACIÓN_VENCIDA` (5 días hábiles sin respuesta, se deriva a coordinación).
- Si la consulta no puede completarse: «consulta no completada». Si el origen no resuelve una referencia: «referencia no verificable».
- Propuestas al coordinador (H10): no son estados ni cambian el estado de la capacidad. Regla 1 «sin propuesta: falta X» (consulta no completada, lote sin conciliar, catálogo sin versión —se valida sin ciclos al versionarse— o referencia no verificable) · 2 «esperar al docente» (registro sin vincular o cambio en el origen, en la capacidad o en un prerrequisito directo; CGE avisa al docente) · 3 «acompañar primero el prerrequisito» (insuficiente aquí y en un prerrequisito directo) · 4 «acompañar la capacidad» (insuficiente, aunque tenga más de 30 días) · 5 «sin propuesta: falta evaluar» (SIN_EVIDENCIA o declaración; lo cubre la alerta de registro) · 6 «sin acción» (evidencia que cumple) · otro caso: «sin propuesta: estado no previsto». Insuficiente = tiene resultado y ninguno cumple (H08). Espera máxima por el lote y la regla 2: 5 días hábiles en total (SUPUESTO); vencida, o con REVALIDACIÓN_VENCIDA, siguen las reglas siguientes con aviso. La referencia la corrige el docente; los cambios de reglas los aprueba la dirección académica. El estudiante no ve las propuestas; en modo esencial el lote suspendido no activa la regla 1 y la espera se congela.
- Estados nuevos: solo si se declaran explícitamente en el hito y se agregan acá.

## 6. Arquitectura vigente (H02 + H04)

- Operación crítica: el coordinador consulta (C2); el docente carga el vínculo (C1). Terminal: PC con navegador.
- Despliegue: proveedor PaaS opera entrada TLS, runtime y bases; la startup opera código, autorización, conectores, cuotas, monitoreo, reconciliación y exportación; la institución, identidades, datos del origen y docentes.
- Carga de diseño (datos didácticos): ancla 40 concurrentes; institución B 240; 0,15 solicitudes/s por usuario; 18 RPS útiles por réplica → combinado 42 RPS, 3 réplicas, USD 930/mes en G.
- Fallas cubiertas: caída de la API de B (último estado validado con fecha, reintento idempotente) y corte de conectividad del ancla (no consulta ni carga; origen sigue como fuente de verdad).
- Salida: exportación por institución en formato abierto, prueba de restauración, plazo contractual, reversión.
- Continuidad (H05): dos dominios de falla de la capa de aplicación (modelo lógico; sin acceso a hosts). Modo esencial: sigue la consulta y el registro de decisión; se suspenden la importación de B, la carga manual C1 («carga suspendida temporalmente»), exportaciones e informes; se congelan los plazos de revalidación. Dependencia común: servicio de base gestionada y región → backup independiente en otra región. Con los datos actuales el RPO (25 vs 10 min) y el RTO (43 vs 40 min) no se cumplen: son objetivos a ensayar. Las 3 réplicas se reparten 2 + 1: en el peor caso queda 1 (18 RPS de 42). Tras restaurar, la ventana perdida no se da por registrada: lo de B se reimporta por ID externo y a quienes operaron en esa ventana se les pide volver a cargar vínculos, revalidaciones y decisiones. Requisito: los registros de acceso se guardan fuera de la base.
- BI (H06): decisión táctica de la dirección (en qué capacidades reforzar acompañamiento al corte mensual). Copia analítica por institución, nunca la base operativa; publicación suspendida en modo esencial. Modelo: FactVínculo (estudiante–capacidad–vínculo, última versión, deduplicado por institución + ID; solo vínculos validados) y FactElegibilidad (estudiante–perfil–corte); dimensiones Institución, Fecha (evidencia/recepción), Perfil, Capacidad + prerrequisitos, Estudiante seudonimizado. KPI 1 cobertura demostrada (evidencia que cumple, sin importar la vigencia), KPI 2 brecha en prerrequisitos, KPI 3 compuerta de calidad (fuentes cerradas ÷ esperadas: en el ancla, cierre de carga declarado por cada docente todos los lotes del período conciliados y cuarentena en 0; en B, manifiesto). Tasas por carrera dentro de cada institución. Un dato faltante no es cero.
- Flujo de datos del ancla (H07): CSV diario con manifiesto (exporta 01:00, entrega 02:00) → archivos originales cifrados fuera de la base, 30 días → validación y deduplicado por `org_id` + sistema + ID de registro + versión → curado o cuarentena (actividad sin capacidad asociada; la completa un docente). Un CSV por sistema, solo con lo nuevo o modificado de la carrera piloto; vale la última versión. Vista a las 08:00 con registros de 8 a 32 h. En toda capacidad no `VIGENTE` con un registro sin vincular, la consulta agrega «hay registro en el origen del DD/MM, vínculo pendiente»: es una señal, no un estado, y no dice que el estudiante aprobó. Lote incompleto o tardío: no se publica hasta conciliar; los siguientes se publican con el aviso «falta el lote del DD/MM» y los KPI quedan bloqueados. Los KPI cuentan vínculos validados, nunca filas del CSV. En modo esencial el lote se suspende. Desde H11 el CSV suma título, descripción, materia y comisión de la actividad (sin datos de estudiantes; al validar se eliminan nombres de personas), para sugerir capacidades a las actividades en cuarentena (D-011). La evaluación y la integración las paga la startup como desarrollo del producto, fuera del presupuesto de infraestructura.
- Señal por modalidad (H08): una fila por estudiante–capacidad–corte, desde FactElegibilidad. La modalidad sale de la asignación a comisiones, no del registro; quien no tiene comisión se informa aparte. Cumple = al menos un vínculo validado cumple; insuficiente = tiene resultado y ninguno cumple; ausente = sin resultado validado. Rango de KPI 1: cumple ÷ elegibles (mínimo) a cumple + ausentes ÷ elegibles (máximo); tasa única solo con cobertura de resultados ≥ 90 % en cada modalidad. Rango de KPI 2: insuficiente en la capacidad y en un prerrequisito directo (mínimo) a la fórmula de H06 (máximo). Alertas, por carrera y por modalidad: **aprendizaje** (insuficientes > 50 % de los elegibles; se revisa aunque falten registros) y **registro** (insuficientes ≤ 50 %, pero sumando ausentes > 50 %; el docente carga el vínculo o declara «no evaluado» en 5 días hábiles; si ya se revisó, el motivo pasa a «falta evaluar»). «No evaluado» es una declaración, no un estado de consulta. Con menos de 10 elegibles no hay tasa ni alerta. KPI 3 sigue bloqueando.
- Tiempo docente (H09): KPI 3 en 100 % → contar por docente los ausentes todavía no revisados → restar la base → regla de 7 → autorizar → 5 días hábiles → recalcular el rango. Revisado = vínculo cargado, o declaración «no evaluado» o «sin acta»; con una declaración el estudiante sigue ausente, pero no vuelve a pedir tiempo. La dirección ve también la cantidad de ausentes por comisión (cambio a D-006), nunca estudiantes, y no la usa para evaluar docentes. Las horas las paga el instituto, fuera del presupuesto de infraestructura.
- Presupuesto acumulado (didáctico, USD/mes): 1.100 = 950 (H04) + 150 (H05). Usado: 930 + 65 + 30 (lote, H07). Quedan **75** para el backup.

## 7. Supuestos abiertos (a comprobar)

- S-03: el instituto puede definir un catálogo de capacidades con criterios y prerrequisitos, y alguien lo mantiene.
- Institución B: identidad federada y API autorizada (hipótesis del ejercicio).
- La base gestionada admite una base por institución dentro del costo; el PaaS incluye backup (verificar contrato).
- Umbral de vigencia de 30 días y plazo de revalidación de 5 días hábiles.
- El proveedor ofrece puntos recuperables cada ≤ 10 min y restauración en otra región dentro de los USD 75 de presupuesto restante (eran 85 antes del H07); la restauración automatizada baja a ≤ 19 min (H05).
- La institución entrega la lista de elegibles por perfil y corte (CSV con manifiesto) y el catálogo de prerrequisitos se mantiene versionado (H06).
- El origen del ancla puede exportar un CSV diario con manifiesto y los docentes mantienen la asociación actividad–capacidad en el catálogo. El origen informa la versión y usa IDs conciliables. Volumen: techo del instituto 2.000 registros/día y 6.000 en el pico; carrera piloto 200 y 600; 500 B; 200 registros/s; 30 s de docente por vínculo (H07).
- La institución entrega la asignación estudiante–capacidad–corte → comisión y existen actas consultables de lo presencial. Umbrales de 50 %, 90 % y 10 elegibles; 5 min por caso revisado (H08).
- Seis docentes con base de 10 casos en 5 días hábiles, un docente por comisión, y pesos de 45, 9 y 3 UM. Se miden en el primer corte: minutos y casos resueltos, con y sin bloque (H09).
- El origen exporta títulos y descripciones con texto suficiente; perfil de 60 capacidades; 150 actividades por cuatrimestre en el piloto; 3 min por asociación a mano y 1 min con sugerencias; el catálogo asigna capacidades a cada materia; metas de adopción: acierto de la primera ≥ 70 % (sobre todas las actividades, abstenerse no acierta), 15 puntos sobre la regla y abstención ≤ 30 % en cada modalidad (H11).

## 8. Fuentes primarias ya usadas

- 1EdTech, CASE Service v1.1 Information Model (Final, 24/01/2025) — H01, H02.
- OMG, BPMN v2.0.2 (enero 2014) — H03.
- Microsoft, Azure Architecture Center: Tenancy models for a multitenant solution — H04.
- NIST SP 800-34 Rev. 1, Contingency Planning Guide for Federal Information Systems (mayo 2010), §3.2.1 RTO y RPO — H05.
- Microsoft, Understand star schema and the importance for Power BI (ms.date 30/12/2024) — H06.
- Apache Beam Programming Guide, §3.2.5 Size and boundedness (consultada 07/12/2026) — H07.
- NIST/SEMATECH, e-Handbook of Statistical Methods, §7.1.6 What are outliers in the data? (consultada 07/12/2026) — H08.
- Google, Get Started with OR-Tools for Python, What is an optimization problem? (consultada 07/12/2026) — H09.
- Unión Europea, Reglamento (UE) 2024/1689 de inteligencia artificial, considerando 12 y anexo III, punto 3 (13/06/2024; consultado 09/12/2026) — H10. Contraste: no rige en Argentina.
- scikit-learn developers, User Guide 1.9.1, §3.4 Metrics and scoring, «Top-k accuracy score» (consultada 09/12/2026) — H11.
- NIST SP 800-145 (septiembre 2011) y AWS Shared Responsibility Model — referencias de la clase 02.
