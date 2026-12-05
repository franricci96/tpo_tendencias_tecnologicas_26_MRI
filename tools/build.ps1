# Genera el Word y el PDF de un hito a partir de su .md.
# Uso (desde la carpeta del repo):  powershell -ExecutionPolicy Bypass -File tools\build.ps1 H05
# Requiere: Windows, Microsoft Word y Python 3.
# Salida: Entregas\H05.docx y Entregas\G01-H05.pdf
# Si el .md tiene un bloque ```mermaid, necesita Diagramas\H05-diagrama.png (ver tools\svg2png.ps1).
param([Parameter(Mandatory = $true)][string]$Hito)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$md = Join-Path $root "$Hito.md"
if (-not (Test-Path $md)) { throw "No existe $md" }

$py = (Get-Command python -ErrorAction SilentlyContinue)
if (-not $py) { $py = (Get-Command py -ErrorAction SilentlyContinue) }
if (-not $py) { throw "No se encontro Python 3 (python o py)." }

$tmp = Join-Path $env:TEMP "tpo-build-$Hito"
if (Test-Path $tmp) { Get-ChildItem $tmp | Remove-Item -Force }
New-Item -ItemType Directory -Force -Path $tmp | Out-Null

$html = Join-Path $tmp "$Hito.html"
& $py.Source -I (Join-Path $PSScriptRoot 'md2html.py') $md $html | Out-Null

if ((Get-Content $md -Raw -Encoding UTF8) -match '```mermaid') {
  $png = Join-Path $root "Diagramas\$Hito-diagrama.png"
  if (-not (Test-Path $png)) { throw "El .md tiene un diagrama Mermaid pero falta $png" }
  Copy-Item $png (Join-Path $tmp "$Hito-diagrama.png") -Force
}

$out = Join-Path $root 'Entregas'
New-Item -ItemType Directory -Force -Path $out | Out-Null
& (Join-Path $PSScriptRoot 'word_export.ps1') -Html $html -ImgDir $tmp `
  -Docx (Join-Path $out "$Hito.docx") -Pdf (Join-Path $out "G01-$Hito.pdf")
