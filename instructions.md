# Instrucciones para usar el repo del TPO

Repo: https://github.com/franricci96/tpo_tendencias_tecnologicas_26_MRI

El repo contiene **solo** la carpeta de hitos del TPO: un archivo por hito (H01 a H16) y este instructivo. Al clonarlo, esa carpeta se abre como una bóveda de Obsidian propia, separada de tus otras notas.

> ⚠️ El repo es **público**: cualquiera con el link puede leer lo que se suba. No pongan datos personales.

---

## 1. Requisitos

1. **Obsidian** instalado: https://obsidian.md
2. **Git** instalado:
   - Windows: https://git-scm.com/download/win (dejá todas las opciones por defecto; incluye el Git Credential Manager, que maneja el login con GitHub).
   - Mac: abrí la Terminal y ejecutá `git --version`; si no está, te ofrece instalarlo.
3. **Cuenta de GitHub** con permiso de escritura en el repo: pasale tu usuario a Fran para que te agregue como colaborador y **aceptá la invitación** que te llega por mail.

## 2. Configurar tu nombre en Git (una sola vez)

En una terminal:

```
git config --global user.name "Tu Nombre"
git config --global user.email "tu-mail-de-github@ejemplo.com"
```

## 3. Clonar el repo

En una terminal, parado en la carpeta donde quieras guardarlo (por ejemplo `Documentos`):

```
git clone https://github.com/franricci96/tpo_tendencias_tecnologicas_26_MRI.git
```

La primera vez se abre una ventana para iniciar sesión en GitHub: autorizala.

## 4. Abrir el repo en Obsidian

1. En Obsidian: **Abrir carpeta como bóveda** (o "Open folder as vault").
2. Elegí la carpeta `tpo_tendencias_tecnologicas_26_MRI` que se creó al clonar.
3. Vas a ver directamente `H01` a `H16` y este `instructions.md`.

## 5. Instalar el plugin Obsidian Git

1. **Ajustes** (Ctrl+,) → **Complementos de la comunidad**.
2. **Desactivar el modo restringido** (permite instalar plugins de la comunidad).
3. **Explorar / Buscar** → buscá **Git** (autor: *Vinzent*) → **Instalar** → **Activar**.

## 6. Configurar la sincronización automática

En **Ajustes → Git**:

- **Automatic**
  - *Auto commit-and-sync interval (minutes)*: `10`
  - *Auto pull interval (minutes)*: `10`
  - *Commit message on auto commit-and-sync*: `{{hostname}}: {{date}} ({{numFiles}} archivos)` (así se ve qué PC hizo cada cambio)
- **Sync**
  - *Pull on startup*: activado
  - *Push on commit-and-sync* y *Pull on commit-and-sync*: activados (vienen así por defecto)

Con esto, cada 10 minutos Obsidian guarda tus cambios, trae los de los demás y sube los tuyos.

## 7. Uso diario

- Todo lo que crees o edites dentro de esta bóveda se comparte con el grupo (salvo la configuración personal de Obsidian, que está excluida en el `.gitignore`).
- Para sincronizar en el momento: **Ctrl+P → "Git: Commit-and-sync"**.
- Antes de ponerte a editar, hacé **Ctrl+P → "Git: Pull"** para tener lo último.
- Coordinen para **no editar el mismo hito al mismo tiempo**. Si igual aparece un conflicto, Obsidian Git lo avisa y el archivo queda con marcas `<<<<<<<` / `>>>>>>>`: dejá la versión correcta, borrá las marcas y volvé a hacer commit-and-sync.
- Para pausar la sincronización automática: **Ctrl+P → "Git: Pause/Resume automatic routines"**.
