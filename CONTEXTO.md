# CONTEXTO — Competency Graph Engine (CGE)

Qué es el producto y qué decidimos hasta ahora. Leer antes de empezar cualquier hito: el dossier es uno solo y cada hito hereda los anteriores. Si un hito cambia algo de esta página, se actualiza esta página en el mismo commit.

Última actualización: H04 (05/12/2026).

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
| D-002 | H02 | Carga manual de vínculos con referencia al sistema origen (sin copiar notas). Desde H04 se decide **por institución**: manual en el ancla, conector API en B | La carga docente es insostenible o el instituto confirma exportaciones estructuradas (pasar a CSV) |
| D-003 | H03 | Revalidación asíncrona: pedido con plazo (5 días hábiles), estado y responsable; solo el docente revalida | Los docentes no responden la mayoría de los pedidos o la planilla con mail logra el mismo indicador |
| D-004 | H04 | PaaS gestionado en nube pública (CGE ofrecido como SaaS), aislamiento **bridge**: aplicación compartida y una base por institución; un conector por institución | Una segunda base o el crecimiento de B superan los USD 20 de margen; una institución exige retener identificadores; el PaaS no admite base por institución o exportación; la base es cuello de botella |

## 4. Invariantes: lo que ningún hito puede romper

1. **Un docente valida cada vínculo** entre evidencia y capacidad. La automatización puede proponer (conector de B), nunca confirmar.
2. **"Sin evidencia" no significa "no domina"**, y los prerrequisitos no acreditan ni infieren dominio: solo ordenan la lectura.
3. **Nunca confirmar sin persistencia:** un acuse o un HTTP 200 no prueba que la operación terminó. Nunca mostrar resultados parciales como completos.
4. **El tenant sale de la identidad verificada**, nunca de un parámetro del navegador.
5. **CGE guarda referencias, no copias** de calificaciones; la fuente de verdad es el sistema origen.
6. **Todo número es un supuesto o un dato didáctico**, rotulado. Nada de demanda, clientes ni resultados inventados; las 700 organizaciones no son clientes.

## 5. Vocabulario de estados (definido en H02, C2)

- Consulta: `VIGENTE` (evidencia que cumple el criterio, dentro de 30 días) · `INSUFICIENTE` · `SIN_EVIDENCIA` · `REQUIERE_REVALIDACIÓN` (más de 30 días; meta hipotética).
- Pedido de revalidación (H03): `REVALIDACIÓN_PEDIDA` → `VIGENTE` (docente confirma) / `OBSERVADA` (docente corrige) / `REVALIDACIÓN_VENCIDA` (5 días hábiles sin respuesta, se deriva a coordinación).
- Si la consulta no puede completarse: «consulta no completada». Si el origen no resuelve una referencia: «referencia no verificable».
- Estados nuevos: solo si se declaran explícitamente en el hito y se agregan acá.

## 6. Arquitectura vigente (H02 + H04)

- Operación crítica: el coordinador consulta (C2); el docente carga el vínculo (C1). Terminal: PC con navegador.
- Despliegue: proveedor PaaS opera entrada TLS, runtime y bases; la startup opera código, autorización, conectores, cuotas, monitoreo, reconciliación y exportación; la institución, identidades, datos del origen y docentes.
- Carga de diseño (datos didácticos): ancla 40 concurrentes; institución B 240; 0,15 solicitudes/s por usuario; 18 RPS útiles por réplica → combinado 42 RPS, 3 réplicas, USD 930/mes en G.
- Fallas cubiertas: caída de la API de B (último estado validado con fecha, reintento idempotente) y corte de conectividad del ancla (no consulta ni carga; origen sigue como fuente de verdad).
- Salida: exportación por institución en formato abierto, prueba de restauración, plazo contractual, reversión.

## 7. Supuestos abiertos (a comprobar)

- S-03: el instituto puede definir un catálogo de capacidades con criterios y prerrequisitos, y alguien lo mantiene.
- Institución B: identidad federada y API autorizada (hipótesis del ejercicio).
- La base gestionada admite una base por institución dentro del costo; el PaaS incluye backup (verificar contrato).
- Umbral de vigencia de 30 días y plazo de revalidación de 5 días hábiles.

## 8. Fuentes primarias ya usadas

- 1EdTech, CASE Service v1.1 Information Model (Final, 24/01/2025) — H01, H02.
- OMG, BPMN v2.0.2 (enero 2014) — H03.
- Microsoft, Azure Architecture Center: Tenancy models for a multitenant solution — H04.
- NIST SP 800-145 (septiembre 2011) y AWS Shared Responsibility Model — referencias de la clase 02.
