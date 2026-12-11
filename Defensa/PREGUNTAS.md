# Defensa — Banco de preguntas y respuestas

Cada respuesta está pensada para decirse en 30 a 60 segundos: **respuesta en una frase → número o ejemplo → decisión y qué la haría cambiar**. «Responde» indica quién toma la pregunta por defecto si es general; si va dirigida, responde el aludido. «Respaldo» es la diapositiva a la que se salta.

Reglas que valen para todas:
- Si no se midió: «Es un supuesto; lo medimos en el MVP, en los días 1 a 30». Nunca inventar un dato.
- «Sin evidencia» no significa «no domina». Ningún prerrequisito acredita ni infiere dominio: solo ordena la lectura.
- Nada de clientes, ventas ni mercado: las 700 organizaciones del curso son sintéticas.

## 1. Preguntas del profesor en las devoluciones (H01–H13)

H01 a H03 no traían una pregunta explícita; se usan los puntos clave de la devolución, formulados como pregunta.

### P01 · ¿Qué mejora justificaría abandonar la planilla, y cómo evitan que mantener el catálogo aumente la carga docente? (H01)
**Responde:** Tobías · **Respaldo:** R01
Dejamos la planilla solo si en un cuatrimestre de piloto se cumplen cuatro umbrales a la vez: el coordinador tarda la mitad o menos, cero capacidades dadas por demostradas sin evidencia válida, el prerrequisito cambia la decisión en al menos el 20 % de las consultas con brecha y la carga docente no supera en más de un 10 % a la de la planilla, catálogo incluido. Para no cargar al docente: asocia una vez por actividad y no por estudiante, elige el registro de una lista en lugar de tipear, el catálogo es acotado y lo mantiene un responsable con horas pagas, y las sugerencias se suman solo si mejoran. Con todo eso estimamos un 8 % más que la planilla sin contar el catálogo; con el catálogo se mide en el piloto. Límite honesto: en actividades chicas sin sugerencias el tope se supera (+20 %), porque el costo es por actividad.

### P02 · Una evaluación puede cambiar al día siguiente: ¿por qué 30 días de vigencia, y cómo detectan cambios en el origen sin sumar carga al docente? (H02)
**Responde:** Franco · **Respaldo:** R02
Los 30 días ya no detectan cambios. El origen exporta cada día los IDs de lo nuevo o modificado, con su versión y sin notas, y CGE compara versiones: si una nota se corrige el 11/03, el 12/03 a la mañana el vínculo queda «cambió en el origen» y deja de contar como demostrado. El error dura un día, no un mes. El docente interviene solo cuando algo cambió: unas 4,7 h por mes entre todos, contra 67 h que costaría revalidar todo cada 30 días. Los 30 días quedan solo para lo que no tiene versión, como una planilla de cátedra, y se justifican porque el seguimiento se decide por corte mensual y la revalidación de 5 días hábiles entra en ese ciclo; si más del 5 % de esas referencias cambia antes, el plazo baja a 15 días. Un acta en papel cerrada no vence por plazo.

### P03 · ¿Por qué el indicador original castigaba una decisión correcta, y cómo demuestran que CGE mejora las decisiones sin sumar trabajo docente? (H03)
**Responde:** Juanma · **Respaldo:** R03
El indicador original medía el porcentaje de decisiones con todo vigente, y eso castigaba justamente la decisión correcta: acompañar una capacidad y pedir que se evalúe su prerrequisito porque no tiene evidencia. Además empujaba a pedir revalidaciones para mejorar el número. Lo cambiamos por confiabilidad: estados auditados que coincidían con el origen a la fecha mostrada, con meta de cero falsos «demostrado» y 98 % de coincidencia. Lo mide la coordinación auditando 10 decisiones por mes, sin trabajo docente, y se aplica la misma auditoría a la planilla para comparar.

### P04 · Si una segunda base supera el presupuesto, ¿qué cambiarían sin comprometer el aislamiento? (H04)
**Responde:** Franco · **Respaldo:** R04
Cambiamos dónde corre la base, no cómo se separan los datos. Pasamos de una instancia dedicada por institución a una instancia gestionada compartida con una base lógica por institución, cada una con su credencial, backup, restauración y exportación. Se comparte solo el cómputo, con cuotas y límites por base. Sumamos autoescalado: 2 réplicas fuera del pico. Quedamos en USD 885 por mes. Lo que no haríamos es una sola base con una columna de institución: un error de consulta expondría datos de otra institución.

### P05 · En modo degradado, con evidencias pendientes de carga, ¿cómo determinan si se puede decidir o hay que esperar? (H05)
**Responde:** Franco · **Respaldo:** R05
No decide el estado de la evidencia, sino el tipo de decisión. Las que amplían el apoyo y son reversibles, como acompañar, se registran como provisionales y se revisan solas al recuperar. Las que cierran o restringen, como dar por terminado un seguimiento o informar que no demostró una capacidad, esperan la recuperación, salvo que el coordinador verifique cada referencia en el origen. El error caro es cerrar sobre una evidencia que quizá cambió; ofrecer apoyo de más es barato. Si más del 10 % de las provisionales cambia al recuperar, la regla se restringe.

### P06 · Con 80 % de cobertura y la mitad pendiente de revalidación, ¿qué información le presentan a la dirección antes de intervenir? (H06)
**Responde:** Tobías · **Respaldo:** R06
Una ficha: cobertura verificada 40 % y rango de 40 % a 80 %, para que se vea que el 80 % no está confirmado; motivo y antigüedad de las pendientes; la tasa histórica de corrección al revalidar, que da una estimación de 78 % rotulada como estimación; y que el umbral del 50 % cae dentro del rango. Recomendamos revalidar primero una muestra de 10 de las 20 pendientes, las más viejas primero, unos 10 minutos docentes. Si se confirman 9 o más, se decide con la estimación. Decide la dirección y registra su motivo.

### P07 · Al restaurar un backup y reprocesar los CSV, ¿cómo recuperan los vínculos validados sin perder información ni alterar los indicadores? (H07)
**Responde:** Franco · **Respaldo:** R07
El CSV no trae los vínculos: nacen en CGE. Por eso cada vínculo, revalidación, asociación y decisión se escribe antes del acuse en un diario de solo agregado, fuera de la base y en otra región. Para recuperar: restauramos el backup, reaplicamos el diario de forma idempotente, reprocesamos los CSV con la misma clave, reconciliamos versiones y recién ahí publicamos indicadores, comparándolos con la foto del último corte. Si algo difiere, se republica con nota, nunca en silencio. Objetivo: cero vínculos perdidos y RTO de 40 minutos, a ensayar.

### P08 · Si el 10 % sin resultado son los estudiantes con más dificultades, ¿por qué es riesgoso publicar una tasa única y qué debería recibir la dirección? (H08)
**Responde:** Tobías · **Respaldo:** R08
Porque la tasa única supone que los ausentes se comportan como el resto. En una comisión de 30, con 27 resultados y 13 insuficientes, la tasa única da 48,1 % y no hay alerta; el rango va de 43,3 % a 53,3 %, el umbral cae adentro y salta la alerta de registro. La tasa única daría por sana una comisión que quizá no lo está, justo para quienes más lo necesitan. La dirección recibe siempre el rango y la cobertura, si el umbral cae adentro, un perfil de los ausentes en cantidades, qué haría en cada extremo y cuánto cuesta completar el registro.

### P09 · Si los seis pendientes están por egresar, ¿siguen siendo óptimos los dos bloques? ¿Qué restricción o variable cambiarían? (H09)
**Responde:** Tobías · **Respaldo:** R09
No: dejan de ser óptimos porque se vuelven no factibles. Agregamos una variable, la prioridad «formal» para quien está por egresar o en acreditación, y una restricción dura: ningún caso formal queda pendiente. Dentro de su base, cada docente atiende primero los formales; si no entran, se autoriza su bloque aunque la regla de 7 no lo pida. Si C tiene 10 casos formales o menos, los resuelve dentro de su base y dos bloques siguen siendo válidos. Con criticidad alta, pagar 3 unidades más, un 2 %, para no comprometer un egreso es la decisión correcta. Hoy recomendamos tres bloques y cero pendientes.

### P10 · Si vence el plazo de cinco días sin conciliar un lote que podría contener un recuperatorio aprobado, ¿cómo evitan recomendar un acompañamiento innecesario sin retrasar indefinidamente una intervención necesaria? (H10)
**Responde:** Juanma · **Respaldo:** R10
Buscamos la evidencia faltante en lugar de suponerla. Primero, el lote solo frena las capacidades que puede afectar: si ese día no hubo una instancia evaluativa de esa capacidad en la comisión del estudiante, la propuesta sale sin esperar. Si la hubo, al día 5 el docente verifica en el origen solo a los afectados, unos 5 minutos por estudiante: si aprobó, lo vincula y no hay acompañamiento. Al día 7, si nadie verificó, sale «acompañar» como provisional, que es reversible, y se recalcula al conciliar. La intervención nunca espera más de 7 días hábiles.

### P11 · Si una actividad evalúa tres capacidades y el modelo sugiere bien solo una en primera posición, ¿cómo miden la calidad y evitan que las otras dos queden sin evidencia? (H11)
**Responde:** Juanma · **Respaldo:** R11
Medimos por conjunto, no por la primera. La cobertura es correctas sugeridas sobre correctas: 1 de 3, 33 %, así que la sugerencia no es buena aunque la primera acierte. Para no perder las otras dos: el docente marca sí o no en la lista completa de la materia antes de confirmar, unos 30 segundos, aunque el modelo se abstenga; si es un parcial del calendario y falta una capacidad esperada, se le avisa; y al corte, toda capacidad sin actividad asociada se informa al responsable del catálogo. La búsqueda se adopta solo con cobertura de 80 % o más.

### P12 · Si el docente recibe la confirmación de la asociación pero el orquestador nunca recibe el evento para reprocesar los seis registros, ¿cómo lo detectan y recuperan sin duplicar? (H12)
**Responde:** Franco · **Respaldo:** R12
El evento de reproceso se guarda en la misma transacción que la asociación: si hay asociación, hay evento, aunque el aviso se pierda. El docente ve un acuse por etapas, «registros liberados 0 de 6», no «listo». Cada 15 minutos una conciliación busca algo que no puede pasar: registros en cuarentena de una actividad ya asociada. Si los encuentra, reprocesa. El reproceso corre una sola vez por ID de evento y solo mueve lo que sigue en cuarentena, así que repetirlo agrega cero. Si falla dos veces, avisa a la startup.

### P13 · En un corte de 20 minutos, un docente carga diez vínculos en una PC compartida y otro docente usa ese navegador antes de que vuelva la red: ¿cómo evitan que se atribuyan al segundo o se expongan los datos del primero? (H13)
**Responde:** Franco · **Respaldo:** R13
Sin red nadie puede iniciar sesión, porque autenticarse exige al servidor con MFA. Mientras haya borradores, la pantalla muestra de quién es la sesión y se bloquea a los 5 minutos sin uso. Cada borrador está cifrado con una clave que vive solo en la sesión del primer docente y lleva un permiso firmado a su nombre. Al volver la red, el servidor acepta el borrador solo si el permiso es del mismo usuario autenticado. Si entra otro usuario, los borradores se borran y el primero recibe un aviso: pierde como mucho 5 minutos de recarga, nunca un dato atribuido a otro.

## 2. Preguntas probables sobre H14–H16

Estos hitos no tienen devolución. Las preguntas salen de la consigna, de la rúbrica y de los puntos que el equipo identificó como débiles.

### Acceso desde equipos personales (H14)

**¿Por qué no administran los equipos personales si el 70 % los usa?** (Franco · R14)
Porque el dato no vive en el equipo: CGE es una aplicación web y lo único que queda en el navegador es el borrador de un corte breve, sin notas. Administrar los 71 equipos, unos 50 de ellos personales, costaría USD 534 por mes, es intrusivo y deja afuera sistemas no compatibles. Protegemos la operación: MFA para todos, autorización en el servidor y exportación solo desde equipos del instituto. USD 83 por mes más 375 iniciales.

**Un coordinador pierde la notebook con la sesión abierta, ¿qué pasa?** (Franco · R14)
Avisa a la mesa de ayuda; en 5 minutos se revocan todas sus sesiones, en 10 se reemplaza el segundo factor y en 15 o menos se verifica que un intento con esa sesión dé acceso denegado. Sus decisiones desde la última actividad legítima quedan provisionales hasta que las reconfirma. Límite honesto: revocar no borra lo que ya se vio en pantalla; por eso la pantalla muestra solo IDs, estados y fechas.

**¿Y si el que lo pierde es un docente?** (Franco · R14)
Es lo más sensible, porque valida evidencia. Los vínculos que validó desde la última actividad legítima pasan a «requiere revalidación: sesión comprometida», salen de los indicadores y se le pide que los reconfirme.

**¿Qué pasa con quien no tiene un celular para MFA?** (Franco)
Recibe una llave física o códigos de respaldo. Estimamos 15 llaves, a USD 25 cada una (supuesto: 1 de cada 5 usuarios).

**¿Cómo evitan que alguien valide en masa con una sesión robada?** (Franco)
Cada solicitud verifica en el servidor que la sesión siga activa; el docente se reautentica al acumular 20 validaciones o si su MFA tiene más de 8 horas, y el aviso diario le muestra cuántos vínculos validó el día anterior.

### Experiencia inmersiva (H15)

**¿Por qué no usan realidad aumentada o virtual, si es tendencia?** (Juanma · R15)
Elegimos por valor. La tarea es leer estados en una pantalla; practicarla en pantalla es lo más fiel. La RA sirve para registrar un objeto físico, y acá el único candidato es el acta en papel, que tiene notas y nombres: pasarla por una cámara va contra minimizar datos. La RV sirve para espacios, y esta tarea no tiene dimensión espacial; además, el instituto no garantiza cámara ni visor.

**¿Cómo saben que la capacitación sirve?** (Juanma)
Dos tandas de 10 casos nuevos, una después del video y otra después de la práctica. Meta: 90 % de aciertos y cero lecturas de «sin evidencia» como «no domina». Si la práctica no mejora al menos 10 puntos sobre el video, queda solo el video, que es más barato. Además, la auditoría mensual cuenta decisiones con un estado mal leído.

**¿Qué pasa con quien no tiene equipo o conexión?** (Juanma)
Guía imprimible con los mismos casos y la misma evaluación; la clave de la evaluación la guarda la startup.

### Síntesis, economía y MVP (H16)

**¿Por qué financiaríamos algo que con una carrera da ROI negativo?** (Tobías · R16)
Porque no les pedimos financiar una carrera para siempre: les pedimos una prueba de 90 días para saber si vale la pena. Con una carrera el primer año da −16,2 %; con dos, +22,2 %; el equilibrio está en 2 carreras. El MVP cuesta unos USD 2.900 hasta el día 90, y si el día 30 no hay catálogo o exportación, unos 2.000. Lo que no tiene precio es cero falsos «demostrado».

**¿Qué hacen primero?** (Tobías)
Designar con ustedes al responsable del catálogo con horas asignadas y confirmar que el sistema exporta IDs con versión. Después, medir la línea base con la planilla, MFA, capacitación y los ensayos de restauración, corte y pérdida. Todo en los días 1 a 30.

**¿Qué los obligaría a detenerlo?** (Tobías)
Día 30 sin responsable del catálogo o sin exportación con versión; un falso «demostrado» causado por CGE suspende, y un segundo detiene; día 90 sin mejora en el tiempo por consulta o con más de 10 % de carga docente.

**Los umbrales piden un cuatrimestre: ¿por qué deciden a los 90 días?** (Tobías)
A los 90 días se decide si seguir hasta el cierre del cuatrimestre, con indicadores tempranos. Los cuatro umbrales se miden al cierre, y recién ahí se decide escalar.

**¿Qué pasa si la startup no llega a 4 instituciones?** (Tobías · R16)
Es nuestro riesgo y lo mostramos: con 2 instituciones perdemos USD 410 por mes. El instituto conserva la salida: exportación de sus datos en formato abierto, prueba de restauración, plazo contractual y vuelta a la planilla.

**¿De dónde salen los USD 400 de abono y las 40 consultas por mes?** (Tobías)
Son supuestos, rotulados como tales. Las consultas y los 40 minutos por consulta con la planilla se miden en los días 1 a 30; el abono es una hipótesis comercial que no validamos.

**¿Por qué el tiempo liberado no es ahorro?** (Tobías)
Porque las horas del coordinador se pagan igual; se liberan para otra tarea. Por eso hablamos de USD 8.250 en tiempo liberado, no de caja.

**¿Escala a una institución más grande?** (Franco)
Sí, con costo propio. El supuesto es sumar instituciones del tamaño del ancla; una del tamaño de la institución B suma réplicas que paga ella, y si exige una instancia dedicada, la paga como opción.

**¿Esto es transformación o solo digitalizar la planilla?** (Tobías)
Transformación: cambia quién hace qué y con qué control. El docente valida una vez y revalida solo lo que cambió; el coordinador decide con una propuesta explicada y deja el motivo; la dirección ve rangos en lugar de tasas engañosas.

**¿Cuál es el riesgo principal?** (Tobías)
Que nadie mantenga el catálogo de capacidades. Por eso es lo primero que pedimos y la primera condición de parada.

## 3. Preguntas del comité por rol

### Rector o dirección general
- **¿Qué gana el instituto?** Decisiones de seguimiento trazables y verificadas, con un control explícito: cero capacidades dadas por demostradas sin evidencia. (Juanma)
- **¿Reemplaza nuestros sistemas?** No. Se apoya en ellos: el origen sigue siendo la fuente de verdad y CGE guarda referencias. (Juanma)
- **¿Qué riesgo reputacional corremos?** El de dar por demostrado algo que no lo está; por eso es un umbral en cero, con auditoría mensual y parada. (Tobías)

### Dirección académica
- **¿Cuánto carga a los docentes?** Estimamos un 8 % más que la planilla, sin contar el catálogo; el tope es 10 % con el catálogo incluido, se mide en el piloto y es condición de parada. (Tobías)
- **¿Qué pasa si los docentes no lo usan?** Lo vemos temprano: avisos sin respuesta, actividades que se acumulan sin asociar y registros sin vincular. Si el tiempo por consulta no baja o la carga supera el 10 %, se frena al día 90. (Tobías)
- **¿Quién mantiene el catálogo?** Un responsable designado con horas que paga el instituto, no cada docente. Es lo primero del plan. (Tobías)

### Administración y finanzas
- **¿Cuánto cuesta y cuándo lo recupero?** TCO de USD 9.839 el primer año por carrera; se recupera con 2 carreras. El MVP cuesta ≈ USD 2.900 hasta el día 90. (Tobías)
- **¿Hay costos que no están en los 2.900?** Sí: las horas docentes del piloto (carga extra, bloques autorizados y actas), que paga el instituto y están en el TCO de 9.839. (Tobías)
- **¿Qué pasa si no funciona?** Se frena en el día 30 o en el 90, con un costo acotado, y se vuelve a la planilla con los datos exportados. (Tobías)

### TI / sistemas
- **¿Cómo se integra con nuestros sistemas, si no tienen API?** Con una exportación diaria en CSV con manifiesto, solo IDs y versión, que entrega el responsable de datos del instituto. Sin API ni notas. (Franco)
- **¿Dónde quedan los datos de los estudiantes?** En una base lógica del instituto, con su credencial y backup, en un servicio gestionado. Solo IDs internos, estados y fechas; nunca notas ni nombres. En los tableros de la dirección, además, seudonimizados. (Franco)
- **¿Quedamos atados al proveedor?** No: exportación en formato abierto, prueba de restauración y reversión, por contrato. (Franco)
- **¿Por qué no lo desarrollamos nosotros?** No lo analizamos en el proyecto. Lo que sí sabemos: el desarrollo lo invierte la startup (USD 4.400) y el instituto prueba con salida antes de comprometerse. (Tobías; respuesta honesta, sin inventar comparaciones)

### Infraestructura
- **¿Qué hay que instalar?** Nada: un navegador actualizado. Solo los 2 equipos desde los que se exporta tienen un certificado. (Franco)
- **Tenemos conectividad mixta: ¿qué pasa en un corte?** La consulta muestra «consulta no completada», nunca un resultado parcial; el docente guarda borradores que se reenvían sin duplicar. Unos 8 vínculos en un corte de 20 minutos. (Franco)
- **¿Y si se cae el servicio?** Modo esencial: sigue la consulta y el registro de decisiones; RPO de 10 y RTO de 40 minutos como objetivos a ensayar. (Franco)

### Innovación académica (sponsor)
- **¿Cómo gestiono la adopción?** Capacitación de 30 minutos con meta medible, un piloto con la planilla en paralelo e indicadores tempranos al día 90. (Juanma)
- **¿Qué tengo que conseguir yo?** El responsable del catálogo y el compromiso de TI con la exportación. (Tobías)

### Privacidad o legal
- **¿Una IA decide sobre los estudiantes?** No. La propuesta sale de 6 reglas escritas por personas, el coordinador decide y el estudiante no ve la propuesta. La única IA sugiere capacidades a actividades, nunca a estudiantes, y decide el docente. (Juanma)
- **¿Qué datos se guardan del acceso?** Usuario, hora, IP, navegador y acción, durante 90 días. Nada del equipo personal. (Franco)

## 4. Preguntas de compañeros o perfiles no técnicos

- **¿Esto reemplaza al coordinador?** No. Le ordena la información y le propone algo; decide él y queda registrado por qué. (Juanma)
- **¿Y si el docente no carga nada?** El estudiante aparece «sin evidencia», que no significa que no sepa. Si los faltantes pueden cambiar la decisión, salta una alerta de registro y la dirección puede autorizar tiempo para completar. (Tobías)
- **¿El estudiante ve algo?** No ve las propuestas. CGE es una herramienta interna de seguimiento. (Juanma)
- **¿Por qué no usan ChatGPT?** Un modelo generativo puede inventar capacidades que no existen. Usamos reglas para proponer y, para sugerir capacidades, una búsqueda que solo devuelve capacidades del catálogo. (Juanma)
- **¿Qué es una capacidad y qué es un prerrequisito?** Una capacidad es algo que el estudiante tiene que demostrar, como «Diseñar una base de datos». Un prerrequisito es otra que conviene tener antes, como «Modelar entidades». (Juanma)
- **¿Qué pasa si se corta internet?** Ver infraestructura: no se muestran resultados parciales y los borradores no se pierden. (Franco)
- **¿Cuánto tarda alguien en aprender a usarlo?** 30 minutos de capacitación, con una prueba al final. (Juanma)
- **¿Por qué una startup chica y no una empresa grande?** No comparamos proveedores. Lo que ofrecemos es una prueba barata en la que el instituto conserva la salida. (Tobías)

## 5. Preguntas personales («vos, ¿por qué decidieron X?»)

Respuestas de 30 segundos. Cualquiera puede recibir cualquiera; la lista indica quién la explicó en la presentación.

### Para Juanma
- **¿Por qué reglas y no un modelo para proponer?** Porque con criticidad alta necesitamos la misma salida para las mismas entradas y poder explicarla. Un modelo infiere sin evidencia y su error típico, dar por cumplido lo que no lo está, es el más caro.
- **¿Por qué no un agente que coordine todo?** Los pasos son siempre los mismos; un agente no tiene nada que decidir y agrega riesgo: permisos de escritura y pasos distintos cada noche.
- **¿Por qué la búsqueda por significado y no un clasificador?** Un clasificador necesita muchos ejemplos por capacidad y en un piloto no los hay. La búsqueda usa un modelo ya entrenado y no entrena nada.
- **¿Por qué dicen que el tiempo docente no justifica la IA?** Porque la lista de la materia ya baja de 7,5 a 4,25 horas; la búsqueda ahorra poco más. Se justifica solo si sube la cobertura.
- **¿Por qué 2D y no un video solo?** El video explica, pero no hace practicar la decisión. Si la práctica no mejora 10 puntos, nos quedamos con el video.

### Para Franco
- **¿Por qué SQL y no big data?** El volumen es chico: el peor día se procesa en 30 segundos. La frescura la limita la exportación diaria del origen, no la plataforma. SQL cuesta USD 30 por mes y lo distribuido, 320.
- **¿Por qué referencias y no copiar las notas?** Porque la fuente de verdad es el origen. Copiar notas duplica datos sensibles y queda desactualizado.
- **¿Por qué una base por institución y no una sola?** Con criticidad alta, un error de consulta en una base compartida expondría datos de otra institución, y restaurar solo una sería difícil.
- **¿Por qué no reservar un tercer dominio para no degradar?** Cuesta USD 40 por mes por encima del presupuesto, y el modo esencial cabe en el dominio que queda.
- **¿Por qué no IoT, si los laboratorios son presenciales?** Presencia no es dominio. Lo único útil, quién rindió, lo registran el origen y el acta (supuesto a verificar con el instituto).

### Para Tobías
- **¿Por qué rangos y no una tasa?** Porque un faltante no es cero: la tasa única supone que los ausentes son como el resto y puede esconder a quienes más lo necesitan.
- **¿Por qué tres bloques si dos eran más baratos?** La diferencia era 2 % y dejaba 6 casos pendientes; con criticidad alta y sin medir cuánto recupera cada caso, preferimos cero pendientes.
- **¿Por qué recomiendan una carrera si da pérdida?** Porque es una prueba. El equilibrio está en dos carreras, y no tiene sentido ir a dos sin saber si funciona en una.
- **¿Por qué muestran que la startup pierde con dos instituciones?** Porque el comité tiene que saber qué riesgo corre con nosotros, y por eso existe la salida.
- **¿Qué medirían primero?** La línea base: cuánto tarda hoy una consulta con la planilla. Sin eso, cualquier ahorro es un supuesto.

## 6. Preguntas trampa

| Pregunta | Respuesta |
| --- | --- |
| «¿Cuántos clientes tienen?» | Ninguno: es una propuesta. Por eso pedimos un piloto con condiciones de parada. |
| «Con 700 organizaciones, el mercado es enorme» | Esas organizaciones son sintéticas del curso; no son un mercado. Nuestra viabilidad depende de llegar a 4 instituciones. |
| «¿Lo probaron? ¿Funciona?» | No hay nada ejecutado. Cada objetivo (RPO, RTO, cero pérdida, 15 min) es un ensayo del plan de los días 1 a 30. |
| «¿Entonces el estudiante sin evidencia no sabe?» | No: sin evidencia no significa que no domine. Puede no estar evaluado o no estar cargado. |
| «Si un prerrequisito no tiene evidencia, ¿esa es la causa?» | No. Es una coincidencia que ordena la lectura y abre una revisión con docentes; no es una causa. |
| «¿Ahorran USD 8.250?» | No son caja: es tiempo de coordinación liberado. |
| «¿La IA decide?» | No. Decide el coordinador o el docente, siempre. |
| «¿Por qué no usar la IA más nueva?» | Elegimos cada tecnología por el valor que agrega a una decisión concreta. Varias tendencias no lo agregaban y las descartamos con la razón a la vista. |
