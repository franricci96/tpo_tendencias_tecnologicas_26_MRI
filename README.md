# TPO Tendencias Tecnológicas — Grupo 01

Dossier único del producto **Competency Graph Engine (CGE)**, Future University 2035 — Startup Lab (UADE 3.4.220).
Cualquiera de los tres tiene que poder hacer un hito completo con lo que está en este repo, sin depender de otra persona ni de una sesión de IA.

- **Qué es el producto y qué decidimos:** [CONTEXTO.md](CONTEXTO.md). Leerlo antes de empezar un hito.
- **Cómo instalar Git y Obsidian:** [instructions.md](instructions.md).
- **Defensa del TPO:** [Defensa/PLAN.md](Defensa/PLAN.md), con el guion, la especificación de diapositivas, el banco de preguntas, el repaso de los 16 hitos y las hojas individuales.

## Qué hay en el repo

```
README.md        cómo trabajamos (esta página)
CONTEXTO.md      producto, decisiones vigentes, invariantes y vocabulario
H01.md … H16.md  un hito por archivo: es la FUENTE de cada entrega
Defensa/         plan, diapositivas, preguntas y hojas para la defensa
Diagramas/       H0X-diagrama.svg (fuente editable) y .png (para el Word)
Entregas/        H0X.docx (para revisar) y G01-H0X.pdf (lo que se sube)
Material/        guías, rúbricas y dataset de la cátedra
tools/           scripts para generar el Word y el PDF
```

## Estado de los hitos

| Hito | Tema | Entrega | Estado |
| --- | --- | --- | --- |
| H01 | Ficha de Oportunidad (D-001) | 05/12 09:00 | Entregado; v2 en el repo con la devolución docente |
| H02 | Mapa de integración (D-002) | 05/12 09:00 | Entregado; v2 en el repo con la devolución docente |
| H03 | Experiencia y transformación (D-003) | 05/12 09:00 | Entregado; v2 en el repo con la devolución docente |
| H04 | Decisión Cloud (D-004) | Clase 02 (05/12) | Entregado; v2 en el repo con la devolución docente |
| H05 | Capacidad y continuidad (D-005) | Clase 02 | Entregado; v2 en el repo con la devolución docente |
| H06 | Ficha BI (D-006) | Clase 02 | Entregado; v2 en el repo con la devolución docente |
| H07 | Plataforma y flujo de datos (D-007) | Clase 03 | Entregado; v2 en el repo con la devolución docente |
| H08 | EDA, DW y señal accionable (D-008) | Clase 03 | Entregado; v2 en el repo con la devolución docente |
| H09 | Analítica para cambiar una decisión (D-009) | Clase 03 | Entregado; v2 en el repo con la devolución docente |
| H10 | Una decisión explicable (D-010) | A confirmar (clase 04) | Entregado; v2 en el repo con la devolución docente |
| H11 | Una capacidad inteligente (D-011) | A confirmar (clase 04) | Entregado; v2 en el repo con la devolución docente |
| H12 | Arquitectura de coordinación (D-012) | A confirmar (clase 04) | Entregado; v2 en el repo con la devolución docente |
| H13 | Arquitectura IoT: decidir si conectar (D-013) | A confirmar (clase 05) | Entregado; v2 en el repo con la devolución docente |
| H14 | BYOD: acceso proporcional y seguro (D-014) | A confirmar (clase 05) | Entregado |
| H15 | Experiencia inmersiva: elegir por valor (D-015) | A confirmar (clase 05) | Entregado |
| H16 | Síntesis ejecutiva y adopción (D-016) | A confirmar (clase 05) | Entregado |

**v2:** versión del `.md` que responde la devolución docente. Queda solo en el repo, no se reentrega: el Word y el PDF de `Entregas/` siguen siendo los que se entregaron. CONTEXTO.md ya refleja las decisiones de las v2.

Actualizar esta tabla en cada entrega.

## Roles rotativos

Coordinación: integra el hito, es responsable de la decisión D-0XX y **sube la entrega**. Redacción: escribe la versión final. Verificación: abre las fuentes, completa la verificación humana, revisa contra la rúbrica y es **respaldo para subir** si el coordinador no puede.

| Hitos | Coordinación (sube) | Redacción | Verificación (respaldo) |
| --- | --- | --- | --- |
| H01, H04, H07, H10, H13, H16 | Tobías Vodopivec | Franco Ricci | Juan Manuel Gavilan |
| H02, H05, H08, H11, H14 | Juan Manuel Gavilan | Tobías Vodopivec | Franco Ricci |
| H03, H06, H09, H12, H15 | Franco Ricci | Juan Manuel Gavilan | Tobías Vodopivec |

Si alguien no puede en un hito, lo avisa antes y se intercambia el rol con otro integrante; la traza registra quién lo hizo realmente.

## Ciclo de cada hito

1. **Leer** la guía y la rúbrica (`Material/Guias/`), la teoría de la clase y [CONTEXTO.md](CONTEXTO.md).
2. **Brainstorming:** abrir alternativas en cada punto de decisión de la guía antes de redactar.
3. **Borrador** en `H0X.md`, respetando el formato de la guía (secciones, extensión, traza de 8 líneas).
4. **Control:** campo por campo contra la guía y la rúbrica, y consistencia con los hitos anteriores (invariantes, estados, decisiones).
5. **Revisión cruzada:** la hace quien verifica, no quien redactó.
6. **Generar Word y PDF**, revisar el Word, actualizar CONTEXTO.md y la tabla de estado, commit y push.

**Plazo interno:** el `H0X.md` listo en el repo al menos **2 horas antes** del cierre, para que cualquiera pueda subir.

## Checklist antes de entregar

- [ ] Mismo ancla (`FU35-0168`) y mismas dos restricciones.
- [ ] Ningún invariante de CONTEXTO.md roto; estados con el vocabulario vigente.
- [ ] Respeta el aislamiento entre instituciones y cómo carga cada una (manual en el ancla, conector en B).
- [ ] Todo número heredado de otro hito sigue valiendo en el modelo nuevo.
- [ ] Cada dato, supuesto e hipótesis rotulado; ningún número inventado (demanda, clientes, mediciones).
- [ ] Al menos una fuente primaria con entidad, título, versión/fecha y URL, y qué NO demuestra.
- [ ] Verificación humana real: quién abrió la fuente y qué comprobó.
- [ ] Uso de IA declarado (herramienta, propósito, sugerencia, adopción o rechazo).
- [ ] Hasta 2 páginas más la traza (el script lo informa).
- [ ] Roles y responsable de la decisión completos.
- [ ] PDF subido con el nombre `G01-H0X.pdf`.

## Generar el Word y el PDF

Requiere Windows, Microsoft Word y Python 3. Desde la carpeta del repo:

```powershell
powershell -ExecutionPolicy Bypass -File tools\build.ps1 H05
```

Genera `Entregas\H05.docx` y `Entregas\G01-H05.pdf` (A4, márgenes de 2 cm, Calibri 11) e informa las páginas totales y dónde empieza la traza. Si el hito tiene un diagrama, el `.md` lleva el bloque Mermaid y además hace falta `Diagramas\H05-diagrama.png`; para exportarlo desde el SVG:

```powershell
powershell -ExecutionPolicy Bypass -File tools\svg2png.ps1 Diagramas\H05-diagrama.svg
```

**Plan B (Mac o sin Word):** copiar el contenido del `.md` desde la vista de lectura de Obsidian a un documento de Word o Google Docs, insertar el PNG del diagrama, ajustar A4 y exportar a PDF con el nombre `G01-H0X.pdf`.

## Reglas

- **El `.md` es la fuente.** Toda corrección va al `.md` y después se regenera el Word. Si alguien corrige directo en el Word, pasa el cambio al `.md` antes de cerrar.
- **Un hito a la vez por persona.** Hacer *Git: Pull* antes de editar; si dos personas tienen que tocar el mismo hito, coordinarlo por el chat del grupo.
- **Nada de datos reales** de personas o instituciones.
- **Diagramas:** Mermaid en el `.md` (Obsidian y GitHub lo dibujan) y el SVG/PNG en `Diagramas/` para el Word.

## Prompt base para trabajar con IA

Copiar al inicio de cualquier conversación con una IA, junto con CONTEXTO.md, la guía del hito y los hitos anteriores:

> Sos colaborador del Grupo 01 en el TPO de Tendencias Tecnológicas (UADE). Trabajamos el hito H0X del producto Competency Graph Engine. Usá solo la guía del hito, CONTEXTO.md y los hitos anteriores como fuente. Respetá los invariantes y el vocabulario de estados de CONTEXTO.md; si algo del hito obliga a cambiarlos, decilo explícitamente en vez de cambiarlo en silencio. Rotulá todo como DATO DEL CSV, SUPUESTO OPERATIVO o HIPÓTESIS POR VALIDAR. No inventes entrevistas, métricas, precios, APIs ni fuentes; si falta un dato, proponé un supuesto y cómo se comprobaría. Respetá el formato y la extensión de la guía (2 páginas + traza de 8 líneas). Empezá con un brainstorming de alternativas por cada punto de decisión, antes de redactar.
