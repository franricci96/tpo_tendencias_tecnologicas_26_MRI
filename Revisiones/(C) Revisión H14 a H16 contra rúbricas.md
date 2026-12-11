---
type: revision
title: Revisión H14 a H16 contra consignas y rúbricas
fecha: 2026-12-10
repo_commit: aada90f
tags: [tp, revision, h14, h15, h16]
---

# Revisión H14 a H16 contra consignas y rúbricas

Revisión sobre el repo del grupo en el commit `aada90f` (H14 entregado; H15 y H16 como borradores con marcas [CONFIRMAR]). No se editó nada del repo. Base de comparación: `Material/Guias/CLASE_05_H14_GUIA_Y_CONSIGNA.pdf` (trae la rúbrica en la página 2) y las guías de H15 y H16 que pasaste hoy, que tampoco están todavía en `Material/Guias/` (conviene subirlas). Leí CONTEXTO.md y README.md antes de empezar. Sigue la [[(C) Revisión H06 y consistencia entre hitos]].

Tus roles: en H14 sos coordinación y responsable de D-014; en H15, redacción; en H16, verificación, así que la marca [CONFIRMAR] de SP 800-145 es tuya.

## Veredicto corto

**H14** está bien y responde los cinco criterios de la rúbrica. Tiene un solo agujero técnico que conviene conocer para la defensa: con tokens de 15 minutos que solo se revisan en las escrituras, una lectura puede seguir funcionando hasta 20 minutos después de la pérdida, y eso choca con el «acceso denegado en 15 minutos o menos». También falta decir qué regla de H10 aplica a un vínculo en «sesión comprometida».

**H15** elige bien (2D por valor, no por novedad) y el objetivo es específico. El criterio más flojo es «la comparación explica mecanismo»: la tabla dice qué ofrece cada modalidad, pero no cómo funciona, y la guía pone el mecanismo en la teoría a propósito. Además, el modo práctica «sin base de datos» no puede medir el indicador que propone el mismo hito.

**H16** tiene cuentas correctas (las rehice todas) y la recomendación es defendible. Lo más grave es de coherencia: el MVP decide a los 90 días con solo 30 de piloto, cuando D-001 v2 exige un cuatrimestre. Después vienen la inversión de USD 1.800 incompleta, riesgos sin responsable (la rúbrica lo pide explícitamente) y la matriz agrupada.

## H14 · BYOD (entregado)

### Contra la rúbrica

- **Distingue identidad, permiso y dispositivo:** logrado. La frase «propiedad no equivale a permiso» y la aclaración de que el certificado solo habilita exportar y no prueba identidad es exactamente lo que busca la guía.
- **Control proporcional al dato y riesgo:** logrado. La comparación de las tres opciones está, y el argumento de que el MDM protege un dato que no vive en el equipo es bueno. El ejemplo de la guía (administrar solo a los editores) es el mismo patrón que elegimos para quienes exportan.
- **Incidente con continuidad y verificación:** logrado en la forma, con un problema de fondo (punto 1).
- **Límites por plataforma y offline:** logrado. La sección de límites y el usuario con sistema operativo no compatible responden las dos situaciones del desafío.
- **Costo, privacidad y decisión explícitos:** logrado. Rehíce las cuentas: 71 × 4 + 10 × 25 = 534; 2 × 4 + 3 × 25 = 83; 15 × 25 = 375. Están bien.

La fuente está bien citada. SP 800-207 dice que no se otorga confianza implícita a cuentas ni equipos por su ubicación en la red ni por si son de la empresa o personales, y que la autenticación y la autorización se hacen antes de establecer cada sesión. La guía también nombraba NIST SP 800-124 Rev. 2 (gestión de dispositivos móviles); no hace falta, pero sería la fuente natural si en la defensa preguntan por el alcance del MDM.

### Lo que arreglaría en una v2 (y lo que conviene tener preparado para defender)

**1. Las lecturas quedan abiertas más de 15 minutos.** La política dice que cada escritura verifica la sesión en el servidor y que «el token solo acota las lecturas». Si la revocación ocurre en T0 + 5 y el token de acceso dura 15 minutos, una lectura con ese token puede seguir funcionando hasta T0 + 20. Entonces el paso 5 («acceso denegado verificado en 15 minutos o menos») solo se cumple si la prueba es una escritura. Y el caso del desafío es un coordinador, cuyo riesgo principal es justamente leer y exportar listados. Hay dos salidas simples: que toda solicitud, no solo las escrituras, consulte si la sesión sigue activa (es una consulta por pedido al servicio de sesiones), o bajar el token a 5 minutos para que 5 + 5 entre holgado en 15. La primera es más coherente con el resto del diseño.

**2. «Sesión comprometida» no tiene regla en H10.** El motivo nuevo de REQUIERE_REVALIDACIÓN quedó bien definido en CONTEXTO §5, pero las reglas de propuesta de D-010 solo contemplan «cambio en el origen» (regla 2) y el plazo. Con la lista actual, un vínculo en «sesión comprometida» cae en «sin propuesta: estado no previsto». Lo natural es sumarlo a la regla 2 («esperar al docente») y decirlo en la tabla de cambios. Lo mismo con D-003: no se dice si genera un pedido de revalidación con plazo de 5 días hábiles, ni dónde cae en el rango de tres niveles de KPI 1 (H06 v2), que solo define «pendiente» como REQUIERE_REVALIDACIÓN por plazo. En una línea: «se trata como cambio en el origen: genera pedido (D-003), regla 2 (D-010) y no cuenta en ningún nivel del rango hasta reconfirmar».

**3. La detección depende solo de que el usuario avise.** La guía pide detección, y el paso 1 es recepción del aviso. Para el docente hay una señal (el conteo de validaciones en el aviso de las 07:30), pero para el coordinador, que es el caso del ejercicio, no hay ninguna. Una señal mínima y no intrusiva sería avisar al usuario cuando su cuenta opera desde un navegador nuevo, con los datos que ya se registran (usuario, hora, IP, navegador). No suma recolección.

**4. Quién opera la identidad en el ancla.** H14 dice que en el ancla las cuentas son de CGE, pero el costo lo paga la institución «porque las identidades son su responsabilidad (D-004)», y en el incidente revoca el «administrador de identidades». Si las cuentas son de CGE, la revocación técnica en el ancla la ejecuta la startup a pedido de la mesa de ayuda del instituto. No cambia la decisión, pero en la defensa alguien puede preguntar quién aprieta el botón, y conviene tener la respuesta.

**5. Detalles menores.** El 70 % de equipos personales es un supuesto que no se usa en ninguna cuenta; o se usa (por ejemplo, para justificar que solo 2 equipos institucionales se administran) o se saca. Las 15 llaves FIDO2 no tienen explicación de por qué 15 (¿quiénes no tienen celular compatible?). Y los borradores de H13 que estaban en el equipo perdido se pierden con él: el docente los tiene que volver a cargar, lo cual vale una frase.

## H15 · Experiencia inmersiva (borrador)

### Contra la rúbrica

- **Objetivo específico y no mera novedad:** logrado. Partir del error humano más caro («sin evidencia» leído como «no domina») y de las devoluciones docentes es muy buen anclaje.
- **Comparación explica mecanismo y alternativa:** en proceso (punto 1).
- **Secuencia clara sin simular implementación:** logrado. Tres pasos, sin código.
- **Costo y barrera tienen respuesta:** logrado. Rehíce los costos por usuario: 400 / 71 = 5,6; 1.200 / 71 = 16,9; 2.400 / 71 = 33,8; 5.750 / 71 = 81,0. Están bien. La barrera de accesibilidad y la alternativa imprimible con la misma clave de corrección son correctas.
- **Indicador permite verificar utilidad:** en proceso (puntos 2 y 3).

### Lo que arreglaría antes de cerrar

**1. La tabla no explica el mecanismo de cada modalidad.** Hoy la columna dice qué ofrecería cada una («explica los estados», «apuntar la cámara al acta»), pero la rúbrica pide el mecanismo, y la guía lo da en la teoría: la RA con marcador reconoce un patrón; la RA sin marcador estima pose y superficie con cámara y sensores; la RV actualiza la escena según el movimiento y depende de latencia, comodidad y hardware; el gemelo digital exige un vínculo de estado con un activo. Propongo agregar una columna «Cómo funciona y por qué no aporta aquí», por ejemplo:

- **RA con marcador:** reconocería el acta impresa (o un QR en ella) como patrón y superpondría sus vínculos. Pero el número de acta ya es la referencia (H08), así que superponer no agrega información.
- **RA sin marcador:** estimaría la pose del escritorio con cámara y sensores, pero no hay ningún objeto físico cuyo estado importe.
- **RV:** actualiza un entorno simulado con el movimiento de la cabeza. La latencia y el mareo son el costo, y la tarea no tiene una dimensión espacial que lo justifique.
- **Gemelo digital:** no aplica, porque no hay un activo físico con un estado que vincular (coherente con D-013).
- **2D:** interacción por clic y teclado sobre la misma pantalla de la consulta real. No requiere registro espacial.

Con eso, la frase «la RA no tiene un objeto que registrar» pasa de afirmación a consecuencia del mecanismo, que es lo que la rúbrica mira.

**2. «Sin base de datos» choca con el indicador.** La sección C dice que el modo práctica no usa base de datos, pero la sección E mide el porcentaje de aciertos en 10 casos nuevos, compara dos grupos y la coordinación ve aciertos agregados. Algo tiene que registrar las respuestas. La salida más barata y coherente: la prueba de 10 casos se toma en un formulario aparte, o la página guarda solo conteos agregados por grupo, sin identificar a la persona. Hay que decir cuál.

**3. La comparación con 8 personas no permite decidir con la regla de 10 puntos.** Con 4 personas por grupo y 10 casos, 10 puntos son 4 respuestas, y una persona distraída mueve el resultado. El texto ya dice «orientativo», pero después usa ese mismo resultado para decidir. Dos opciones: (a) un diseño dentro de cada persona: 10 casos después del video, luego el 2D, y otros 10 casos distintos; compara a la misma persona antes y después, o (b) dejar la comparación de grupos para la escala del instituto (71) y en el piloto usar solo la meta absoluta (90 % y cero lecturas erróneas). La (a) entra en la misma media hora.

**4. Privacidad con grupos de 4.** «La coordinación ve solo aciertos agregados», pero los 2 coordinadores están dentro de los 8 participantes, y un agregado de 4 personas casi identifica a cada una. Es la misma lógica que H08 v2 aplicó a los ausentes (con menos de 5, no se publica; con menos de 10, no hay tasa). Coherente con eso: en el piloto, cada persona ve su propio resultado y la startup ve el agregado del grupo completo; la coordinación recibe tasas recién a escala del instituto.

**5. Casos y vocabulario.** El banco de D-010 tiene 20 casos, y la prueba pide 10 nuevos: hay que decir quién los arma y que incluyen al menos un caso «sin evidencia en un prerrequisito». Las opciones del paso 2 («pedir que se evalúe», «esperar») convienen con el texto literal de las reglas de H10 («sin propuesta: falta evaluar», «esperar al docente»), porque la devolución del paso 3 cita esas reglas. El caso del ejemplo (K3 insuficiente, K0 sin evidencia con registro pendiente) es muy bueno: la respuesta correcta es la regla 2 («esperar al docente») y no la 3, justamente porque la regla 2 va antes. Vale decirlo en la ficha, porque muestra que la práctica enseña el orden de las reglas.

**6. RA y notas.** «Fotografiaría notas (invariante 5)» es discutible: la RA procesa la imagen, no necesariamente la guarda. Más preciso: «obliga a procesar con la cámara un acta con notas y nombres, cuando el principio de la guía es minimizar la captura».

**7. Otros cambios por registrar.** El modo práctica debería suspenderse en modo esencial, como los informes (D-005). Y el tiempo de capacitación (20 minutos por persona) es costo del comprador que H16 no incluye (ver H16, punto 3).

### Fuente (WebXR)

La abrí hoy. El estado y la fecha están bien: Candidate Recommendation Draft del 4 de diciembre de 2026. Los modos de sesión de la especificación principal son `inline` e `immersive-vr`. `immersive-ar` está definido en el módulo de RA (WebXR AR Module), no en este documento. Sobre el consentimiento, la §3.4 dice que las sesiones inmersivas siempre necesitan consentimiento explícito o implícito, y que algunas funciones de seguimiento (`local-floor`, `bounded-floor`, `unbounded`) lo requieren siempre. Ajustaría la afirmación a: «la API da acceso web a dispositivos de RV (y de RA mediante su módulo); las sesiones inmersivas y ciertas funciones de seguimiento requieren consentimiento del usuario». Igual, la verificación humana la tiene que hacer Tobías, como dice la traza: mi lectura no la reemplaza.

## H16 · Síntesis ejecutiva (borrador)

### Las cuentas

Rehíce todas, y están bien:

- **Costo fijo:** 885 + 65 + 30 + 75 + 25 = 1.080.
- **Margen:** 400 − 65 = 335. Equilibrio: 1.080 / 335 = 3,2, o sea 4 instituciones. Con 2 da −410; con 4, +260.
- **Escenario adverso:** 400 − (15 + 8 × 25) = 185. Equilibrio: 5,8, o sea 6. Con 2 da −710; con 4, −340.
- **TCO del comprador:** 4.800 + 1.000 + 708 + 600 + 1.371 + 750 = 9.229.
  - Los 8,5 minutos por día salen bien de H07 (112,5 − 104).
  - Los 1.371 son 83 × 12 + 375.
  - Los 750 son 3 bloques × 50 minutos × 12 cortes × USD 25, coherente con D-009 v2 (tres bloques).
- **Beneficio:** 2 × 40 × 20 min × 12 = 320 h, más 10 h de avisos (H12: 12,5 → 7,5 h por cuatrimestre). En total, 330 h × 25 = 8.250.
- **ROI:** −10,6 %; −54,0 %; +34,3 %; +61,3 %. Equilibrio del comprador: 6.171 / 5.192 = 1,19, o sea 2 carreras.

La economía es reproducible y tiene escenario adverso: el criterio está cubierto en la forma. Los problemas están en lo que las cuentas dejan afuera.

### Lo que arreglaría antes de cerrar

**1. El MVP de 90 días no alcanza para medir D-001 (el más importante).** D-001 v2 dice que la planilla se abandona solo si los cuatro umbrales se cumplen «en un piloto de un cuatrimestre». El plan pone 30 días de validación, 30 de piloto y 30 para decidir, y el criterio de parada 3 dice «al día 90, si no se cumple algún umbral, no se escala». Con un mes de piloto hay un solo corte (D-009 y D-006 son mensuales), el sugeridor de D-011 recién se evalúa al cierre del cuatrimestre, y el umbral «el prerrequisito cambia la decisión en el 20 % o más de las consultas con brecha» va a tener muy pocas consultas. Hay dos salidas coherentes:

- **(a) Cambiar qué decide el día 90:** no se decide escalar, sino si se sigue hasta el cierre del cuatrimestre. A los 90 días se miden indicadores tempranos (tiempo por consulta, falsos «demostrado», carga docente del mes), y los cuatro umbrales completos se miden al cierre. Es la que recomiendo, porque respeta D-001 sin estirar el plan.
- **(b) Registrar en la tabla de cambios que H16 modifica D-001** (piloto de 60 días), con el motivo. Es más débil, porque el comité pidió exactamente qué condición obligaría a detenerla, y acortar el piloto debilita esa condición.

**2. La inversión de USD 1.800 está incompleta.** Hoy suma la evaluación e integración de H11 (600) y el modo práctica de H15 (1.200). Deja afuera:

- el orquestador, los avisos y el interruptor de H12 (el propio texto dice «todavía no estimado»);
- las 8 horas del borrador local de H13 (USD 200, ya estimadas en la tabla de cambios de H13);
- el desarrollo de MFA, revocación y acceso condicional de H14 («desarrollo de la startup»);
- las reglas de propuesta de H10;
- 1 h por mes de monitoreo del sugeridor (H11), que es un costo recurrente y tampoco está en el variable.

Además, los 600 de H11 solo se gastan si D-011 activa la búsqueda semántica al cierre. Propuesta: una línea con todas las partidas, con horas supuestas para las que no tienen estimación, por ejemplo: «inversión inicial estimada USD 1.800 + 200 (H13) + X (H12, SUPUESTO: N h) + Y (H14)». O bien dar un rango. Una cifra que excluye partidas conocidas es lo primero que un comité ataca, y la guía insiste en no confundir supuesto con resultado.

**3. El TCO del comprador puede estar subestimado.** Tres partidas que ya estimamos no aparecen, y hay que decir si están dentro de los 8,5 minutos por día o no:

- revalidaciones, 4,7 h por mes (H02 v2), unos USD 1.410 por año;
- actas, 1,7 h por mes (H08 v2), unos USD 510 por año;
- capacitación de H15, 8 × 20 min para la carrera piloto, unos USD 67.

Revisando H07, los 112,5 minutos son del flujo de vinculación diaria, así que en principio las revalidaciones y las actas quedan afuera. Con esas partidas, el TCO de una carrera pasa de 9.229 a unos 11.200 (ROI de −11 % a −26 %), y el de dos carreras, de 12.288 a unos 16.260: el ROI baja de +34 % a apenas +1,5 %, y el equilibrio del comprador pasa a estar justo en 2 carreras. Sigue sin ser negativo, pero la recomendación queda mucho más justa y hay que mostrarlo, o explicar por qué no corresponden (por ejemplo, si la planilla también exige revalidar, la diferencia es menor).

**4. Supuestos nuevos sin rótulo.** Hay tres:

- 40 consultas por mes por coordinador y 20 minutos ahorrados por consulta, lo que implica una línea base de 40 minutos con la planilla. No vienen de ningún hito anterior.
- La base lógica a USD 15: aparece en H04 como costo adicional supuesto, así que conviene citarlo.
- El monitoreo de USD 25: es nuevo y entra en los 45 libres del presupuesto.

Rotularlos como SUPUESTO y decir que la línea base se mide en los días 1 a 30 (el plan ya lo hace) cierra el punto.

**5. Escala: 4 instituciones a costo fijo.** El equilibrio de 4 asume que la plataforma de 885 absorbe dos instituciones más pagando solo 65 de variable. Pero los 885 están dimensionados para el ancla (40 concurrentes) más B (240): 42 RPS en 3 réplicas de 18. Dos instituciones más del tamaño del ancla suman 12 RPS: 54 RPS, que es exactamente 3 × 18, sin holgura. Del tamaño de B, ya hacen falta réplicas nuevas. D-004 dice que «cada institución nueva paga su costo marginal», y ese costo incluye cómputo. Hay que aclararlo en una línea: «supuesto: instituciones nuevas del tamaño del ancla; una del tamaño de B suma réplicas a su costo (D-004)».

**6. Riesgos pendientes sin responsable.** La rúbrica dice «adopción, indicador y riesgo tienen responsable». La lista de la sección E no tiene ninguno. Basta con agregarlos:

- catálogo (S-03): sponsor;
- exportación con versión: responsable de TI del instituto;
- *p*: coordinación, medido en el primer corte;
- economía: startup;
- MFA: Gavilan, como responsable de D-014.

**7. RPO, RTO y «cero vínculos perdidos» como si estuvieran logrados.** La tabla B dice «RPO 10 min, RTO 40 min y cero vínculos perdidos (D-007)». CONTEXTO §6 dice que con los datos actuales no se cumplen y son «objetivos a ensayar», y D-007 los deja sujetos al ensayo. En la síntesis ejecutiva tiene que decir «objetivo, a ensayar en el MVP», y conviene sumar ese ensayo a los días 1 a 30. Un comité no debería leer como hecho algo que nunca se probó.

**8. La matriz agrupa unidades.** La consigna pide verificar la matriz I a XIII más PLN, con «aplica o descarta y razón» por unidad. Hoy hay filas compartidas (IV-A y IV-B, V y VIII, VI y VII, IX y PLN), con una sola razón para dos unidades. Partirlas en 14 filas cuesta unas pocas líneas, y deja trazable cada una. Tres detalles al partir:

- en VIII, la razón es la virtualización como modelo lógico, porque el PaaS no da acceso a hosts (H05);
- en VII, separar minería (descartada) de DW (aplica: vista SQL y estrella, H06 y H08), porque hoy la fila dice «descarta» y el DW sí se usa;
- en PLN, decir que aplica condicionado: embeddings de un modelo abierto, sin generar texto (D-011).

**9. La fuente.** SP 800-145 está bien citada (definición de SaaS en la §2, página 2, septiembre de 2011; lo comprobé). Pero la afirmación dice que «respalda que el instituto paga un abono»: la definición habla de usar la aplicación sin administrar la infraestructura y no dice nada de pagos. Mejor: «respalda que el instituto usa CGE sin operar infraestructura; no demuestra precios, demanda ni que el abono sea aceptable». La verificación humana es tuya. Abrí el PDF y comprobá que la cita esté en la §2 antes de sacar el [CONFIRMAR].

**10. La alternativa convencional no tiene costo.** La guía pide comparar con la alternativa convencional, y hoy la planilla aparece solo en texto. El beneficio ya se mide contra la planilla (minutos ahorrados), así que alcanza con una frase: «TCO de la planilla: el tiempo actual de consulta y carga (línea base a medir); CGE se compara por diferencia».

## Coherencia entre hitos (lo que H14 a H16 heredan y cambian)

**Sin problemas:**
- Los tres respetan el ancla y las dos restricciones, y el vocabulario de estados.
- No hay datos que crucen instituciones.
- D-009 con tres bloques está bien usado en H16 (750 por año).
- D-004 con USD 885 está bien en H16 y en CONTEXTO.
- El margen de 8 % frente a la planilla (H07 v2) está bien trasladado a los 8,5 minutos por día.

**A actualizar en CONTEXTO cuando se cierren H15 y H16:**
- Sumar D-015 y D-016 a la tabla de decisiones.
- Sumar WebXR y SP 800-145 a §8. Hoy SP 800-145 figura como «referencia de la clase 02»: pasa a ser la fuente de H16.
- Sumar a §7 los supuestos nuevos: 40 consultas, 20 minutos, abono de 400, monitoreo de 25, costos de H15.
- Agregar «sesión comprometida» en la regla 2 de §5 (punto 2 de H14).
- Agregar a §6 el presupuesto: si el monitoreo de 25 sale de los 45 libres, quedan 20.
- Actualizar el README: la fila «H15–H16: pendiente de guía» ya no corresponde.

## Orden sugerido para hoy

1. **H16, punto 1** (MVP contra D-001): es lo que más fácil se ve en una defensa, porque el comité preguntó justamente cuándo detenerlo.
2. **H16, puntos 2, 3 y 6** (inversión completa, TCO con revalidaciones y riesgos con responsable).
3. **H15, puntos 1 y 2** (columna de mecanismo y registro de respuestas).
4. Las verificaciones humanas de las fuentes (Tobías en WebXR, vos en SP 800-145), para sacar los [CONFIRMAR].
5. **H14:** no se reentrega, pero preparen la respuesta al punto 1 por si preguntan en la presentación.
