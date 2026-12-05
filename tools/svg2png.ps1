# Exporta un diagrama SVG a PNG (doble resolucion) con Microsoft Edge en modo headless.
# Uso: powershell -ExecutionPolicy Bypass -File tools\svg2png.ps1 Diagramas\H05-diagrama.svg
# El SVG debe declarar width y height en la etiqueta <svg>. Salida: mismo nombre con .png.
param([Parameter(Mandatory = $true)][string]$Svg)

$ErrorActionPreference = 'Stop'
$svgPath = (Resolve-Path $Svg).Path
$text = Get-Content $svgPath -Raw -Encoding UTF8
$w = [regex]::Match($text, '<svg[^>]*\swidth="(\d+)"').Groups[1].Value
$h = [regex]::Match($text, '<svg[^>]*\sheight="(\d+)"').Groups[1].Value
if (-not $w -or -not $h) { throw "El SVG no declara width/height." }

$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw "No se encontro Microsoft Edge." }

$dir = Split-Path $svgPath
$name = [System.IO.Path]::GetFileName($svgPath)
$wrap = Join-Path $env:TEMP "tpo-svg-wrap.html"
$page = "<!DOCTYPE html><html><head><meta charset=`"utf-8`"><style>html,body{margin:0;padding:0;background:#fff}img{display:block}</style></head><body><img src=`"file:///$($svgPath -replace '\\','/')`" width=`"$w`" height=`"$h`"></body></html>"
[System.IO.File]::WriteAllText($wrap, $page, (New-Object System.Text.UTF8Encoding($false)))
$png = [System.IO.Path]::ChangeExtension($svgPath, '.png')
Start-Process -FilePath $edge -Wait -ArgumentList "--headless=new", "--disable-gpu", "--hide-scrollbars", "--force-device-scale-factor=2", "--window-size=$w,$h", "--screenshot=$png", "file:///$($wrap -replace '\\','/')"
"Generado: $png"
