# Deck de la defensa: archivos fuente

Estos son los archivos del deck de Claude Slides que usamos para la defensa: 51 diapositivas. Del bloque principal son d01 a d29, del respaldo para las preguntas r01 a r16 y del apéndice a1 a a6. Cada diapositiva trae sus notas del orador.

- `deck.json`: orden de las diapositivas, secciones por bloque y fuentes (Sora, Manrope, JetBrains Mono).
- `deck.css`: paleta y estilos compartidos.
- `slides/*.html`: una diapositiva por archivo.

## Cómo abrirlo con Claude

Pedile a tu Claude algo como: "Creá un deck de Claude Slides a partir de los archivos de `Defensa/(C) Deck fuente/` del repo. Publicá `deck.json`, `deck.css` y `slides/` dentro de `project/`, sin cambiarlos". Después se edita igual que cualquier deck.

## Código de colores

- Celeste: lo bueno, lo que aporta CGE, lo que cumple (VIGENTE).
- Frambuesa: lo malo, riesgo, no cumple, condición de parada (INSUFICIENTE).
- Ámbar: en espera, provisional, a verificar (REQUIERE_REVALIDACIÓN).
- Gris: sin dato, descartado, la alternativa de hoy (SIN_EVIDENCIA).
- Azul noche y azul medio: estructura neutra, reglas, umbrales y restricciones.

## Iconografía

Cada concepto lleva un ícono en una ficha de color, con el mismo código de colores. El texto largo está en las notas del orador de cada diapositiva. Los íconos son los de Claude Slides (`<x-icon>`) más algunos dibujados en SVG (acta en papel, eslabón cortado, visor de RV). Los íconos no se dibujan dentro de tablas: van en filas armadas con `<div>`.
