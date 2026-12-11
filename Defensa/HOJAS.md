# Defensa — Hojas individuales

Imprimir la **parte común** y la **parte propia**. La defensa es individual: los tres tienen que saber de memoria la parte común.

## Parte común (los tres)

### En una frase
CGE le muestra al coordinador qué capacidades demostró un estudiante, cuáles no tienen evidencia y si les faltan los prerrequisitos, verificado contra los sistemas del instituto, sin reemplazarlos. **Sin evidencia no significa que no domine.**

### Los 15 números

| # | Número | Qué es |
| --- | --- | --- |
| 1 | **≈ USD 2.900** (≈ 2.000 si se frena el día 30) | Lo que le cuesta al instituto el MVP hasta el día 90 |
| 2 | **90 días:** 1–30 validar · 31–80 pilotear · 81–90 decidir | Plan del MVP; al cierre del cuatrimestre, los umbrales deciden si se escala |
| 3 | **≤ 50 % · 0 · ≥ 20 % · ≤ +10 %** | Los cuatro umbrales para dejar la planilla: tiempo del coordinador, falsos «demostrado», el prerrequisito cambia la decisión, carga docente |
| 4 | **TCO USD 9.839 · beneficio 8.250 · ROI −16,2 %** | Una carrera, primer año; el beneficio es tiempo liberado, no caja |
| 5 | **+22,2 % con 2 carreras · +44,1 % con 3 · equilibrio en 2** | Por qué la prueba vale la pena |
| 6 | **Startup: fijo 1.080 · abono 400 · equilibrio 4 instituciones (6 adverso)** | Nuestro riesgo; el instituto conserva la salida |
| 7 | **USD 885/mes** contra 1.220 | Nube gestionada con una base por institución, contra máquinas propias |
| 8 | **112,5 min/día** contra 104 de la planilla: CGE +8 % | Carga docente de la carrera piloto, sin catálogo; tope +10 % con catálogo |
| 9 | **4,7 h/mes** contra 67 | Revalidar solo lo que cambió, contra lo que costaría un plazo fijo para todo (alternativa descartada) |
| 10 | **1 día** contra hasta 30 | Cuánto tarda en verse una nota corregida en el origen |
| 11 | **RPO 10 min · RTO 40 min (6 + 19 + 15) · 0 vínculos perdidos** | Objetivos de recuperación, a ensayar |
| 12 | **0 falsos «demostrado» · ≥ 98 % · 10 decisiones/mes** | Confiabilidad y auditoría de la coordinación |
| 13 | **6 reglas · día 5 verificar · día 7 provisional** | La propuesta al coordinador y el tope de espera |
| 14 | **MFA 100 % · ≤ 15 min · USD 83/mes + 375** contra 534 | Seguridad con equipos personales; pérdida neutralizada; contra MDM para todos |
| 15 | **30 min · ≥ 90 % · 0 lecturas erróneas** | Capacitación previa al piloto y su meta |

### Las 10 decisiones

1. **Problema:** el coordinador no ve qué capacidades demostró un estudiante ni si le faltan prerrequisitos. Orientar próximos pasos queda para después.
2. **Referencias, no copias:** el origen es la fuente de verdad; un docente valida cada vínculo y la automatización nunca confirma.
3. **Detección diaria por versión:** el docente revalida solo lo que cambió o lo que el coordinador necesita para decidir.
4. **SaaS sobre PaaS con una base lógica por institución:** nada cruza instituciones.
5. **Modo esencial:** la consulta sigue; lo que amplía el apoyo es provisional y lo que cierra espera.
6. **Rangos, no tasas únicas:** un faltante no es cero, y una coincidencia en prerrequisitos no es una causa.
7. **Reglas sin IA para proponer:** decide el coordinador y queda el motivo; si falta un dato, se verifica en el origen.
8. **IA solo donde suma:** sugerir capacidades a actividades, sin entrenar ni generar, solo si le gana a la regla; flujo fijo, sin agentes.
9. **Tecnología por valor:** sin IoT, sin RA ni RV, sin MDM en equipos personales, sin big data distribuido.
10. **MVP de 90 días en una carrera** con paradas, no adopción institucional.

### Cómo responder
Respuesta en una frase → número o ejemplo → decisión y qué la haría cambiar. Si no se midió: «Es un supuesto; lo medimos en el MVP». Responde el aludido; los demás complementan solo si él los invita.

---

## Juanma · El problema y el producto (D01–D11, 0:00–13:00)

**Abrís** con la historia del 9 de diciembre (frase literal en el PLAN). **Cerrás** con: «¿Cómo sabe CGE que faltaba el lote del 8 de diciembre? Eso se lo cuenta Franco».

**Tus números:**
- E-017: K3 insuficiente (25/11), K2 y K1 cumplen → regla 4, «acompañar la capacidad».
- E-042: falta el lote del 08/12, con recuperatorio de K3 en su comisión → día 5 verificar, aprobado → «sin acción».
- Sugerencias: hasta 5 sobre el umbral; cobertura ≥ 80 % y +15 puntos sobre la regla; precisión ≥ 60 %; abstención ≤ 30 %.
- Asociación de actividades: 3 min por actividad → 1,5 con la lista de la materia → 1,29 con la búsqueda; para 150 actividades, 7,5 h → 4,25 h → 3,7 h desde el segundo cuatrimestre.
- Capacitación: 2D USD 1.200 (17,6 por usuario) contra RV 5.750 (84,6).

**Tus preguntas más probables:** P03 (indicador), P10 (plazo vencido), P11 (tres capacidades), por qué reglas y no IA, por qué no agentes, por qué no RA/RV, por qué no ChatGPT.

---

## Franco · Los datos y la confiabilidad (D12–D18, 13:00–26:00)

**Abrís** con: «CGE no copia notas: guarda una referencia, y el sistema del instituto sigue siendo la fuente de verdad». **Cerrás** con: «Con datos que se pueden auditar, la dirección puede decidir distinto. Tobías les muestra qué ve la dirección, cuánto cuesta y qué les proponemos».

**Tus números:**
- Ciclo: 01:00 exporta · 02:00 procesa · 07:30 un aviso por docente · 08:00 vista lista.
- SQL USD 30/mes contra distribuido 320; el peor día se procesa en 30 s.
- Conciliación cada 15 min; meta 0 asociaciones sin liberar después de 30 min y 0 duplicados.
- Nube: 885 contra 1.220; operación de 30 a 12 h/mes; tercer dominio descartado (+USD 40/mes).
- Corte de 20 min: unos 8 borradores (25 en el pico); bloqueo a los 5 min; permiso de 12 h.
- Pérdida de equipo: +5 revocar · +10 segundo factor · ≤ 15 acceso denegado verificado.

**Tus preguntas más probables:** P02 (30 días), P04 (segunda base), P05 (modo degradado), P07 (restaurar), P12 (evento perdido), P13 (PC compartida), por qué no MDM, pérdida de equipo, integración sin API, dónde quedan los datos.

---

## Tobías · La dirección, el negocio y el pedido (D19–D28, 26:00–39:00)

**Abrís** con: «La dirección ve rangos, no tasas que esconden a quienes más lo necesitan». **Cerrás** con el pedido literal y el cierre de la historia (PLAN).

**Tus números:**
- Comisión de 30: tasa única 48,1 % sin alerta; rango 43,3 % a 53,3 % con alerta de registro.
- 80 % de cobertura con la mitad pendiente: verificada 40 %, rango 40 % a 80 %; muestra de 10.
- Bloques: regla de 7 casos (A y B); el desempate por criticidad suma C: 3 bloques, 147 UM, 0 pendientes (2 bloques: 144 UM, 6 pendientes).
- Comprador: fijos 6.171 + por carrera 3.668 = 9.839; beneficio 8.250 (330 h × 25).
- Proveedor: margen 335 (185 adverso); inversión de la startup 4.400 (+600 si se activa la búsqueda).
- Costo hasta el día 90: 1.200 + 249 + 375 + 1.000 + 100 ≈ 2.900.

**Tus preguntas más probables:** P01 (umbrales), P06 (80 % de cobertura), P08 (tasa única), P09 (por egresar), ROI negativo, qué primero, qué los detiene, 90 días contra cuatrimestre, si la startup no llega a 4, tiempo liberado no es caja.
