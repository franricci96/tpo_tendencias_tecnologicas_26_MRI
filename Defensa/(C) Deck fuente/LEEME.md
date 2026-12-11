# Deck de la defensa: archivos fuente

Estos son los archivos del deck de Claude Slides que usamos para la defensa: 62 diapositivas. El bloque principal tiene 40 (d01 a d29 más ruta, cap1, cap2, sol, est, sinev, grafo, obj, parte2, parte3 y cierre), el respaldo para las preguntas es r01 a r16 y el apéndice a1 a a6.

El bloque principal tiene tres partes: parte 1, pitch (Juan Manuel, y cierra Tobías con la comparación y los umbrales); parte 2, técnica (Franco); parte 3, pitch (Tobías). El orden real está en `deck.json`, no en el número del archivo. Cada diapositiva principal lleva arriba a la derecha el perfil del comité al que le habla (CEO, CFO, CIO, CTO, infraestructura, innovación, dirección académica). Cada diapositiva trae sus notas del orador.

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
