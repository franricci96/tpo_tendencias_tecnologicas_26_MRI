# Abre el HTML en Word, aplica formato (A4, margenes 2 cm, encabezado, numero de pagina),
# inserta el diagrama, guarda .docx y .pdf e informa paginas totales y pagina donde empieza la traza.
param([string]$Html, [string]$ImgDir, [string]$Docx, [string]$Pdf)

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0
try {
  $doc = $word.Documents.Open($Html, $false, $true)
  $doc.ActiveWindow.View.Type = 3
  $ps = $doc.PageSetup
  $ps.PaperSize = 7
  foreach ($m in 'TopMargin','BottomMargin','LeftMargin','RightMargin') { $ps.$m = $word.CentimetersToPoints(2) }

  $hdr = $doc.Sections(1).Headers(1).Range
  $dot = [string][char]0x00B7; $o = [string][char]0x00F3; $dash = [string][char]0x2014
  $hdr.Text = "UADE $dot Tendencias Tecnol$($o)gicas 3.4.220 $dot Future University 2035 $dash Startup Lab $dot Grupo 01"
  $hdr.Font.Size = 8; $hdr.Font.Name = "Calibri"; $hdr.Font.Color = 8421504
  $doc.Sections(1).Footers(1).PageNumbers.Add(2) | Out-Null

  # Quita el espaciado extra que Word agrega al importar HTML.
  foreach ($t in $doc.Tables) {
    $t.Range.ParagraphFormat.SpaceBefore = 0; $t.Range.ParagraphFormat.SpaceAfter = 0
    $t.TopPadding = 1.5; $t.BottomPadding = 1.5; $t.LeftPadding = 4; $t.RightPadding = 4
    $t.Rows.HeightRule = 0
  }
  foreach ($p in $doc.Paragraphs) {
    if ($p.Range.Font.Name -eq 'Consolas' -and $p.Range.Font.Size -lt 8) { $p.SpaceBefore = 0; $p.SpaceAfter = 0; $p.LineSpacingRule = 0 }
  }

  # Inserta el diagrama (marcador @@IMG:archivo@@) al ancho de la pagina.
  $textWidth = $ps.PageWidth - $ps.LeftMargin - $ps.RightMargin
  $rng = $doc.Content
  while ($rng.Find.Execute("@@IMG:")) {
    $para = $rng.Paragraphs(1).Range
    $name = ($para.Text -replace '.*@@IMG:([^@]+)@@.*', '$1').Trim()
    $para.MoveEnd(1, -1) | Out-Null
    $para.Text = ""
    $pic = $doc.InlineShapes.AddPicture([System.IO.Path]::Combine($ImgDir, $name), $false, $true, $para)
    $ratio = $pic.Height / $pic.Width; $pic.Width = $textWidth; $pic.Height = $textWidth * $ratio
    $pic.Range.ParagraphFormat.Alignment = 1
    $rng = $doc.Content
  }

  $doc.SaveAs2([string]$Docx, 16)
  $doc.ExportAsFixedFormat([string]$Pdf, 17)
  $pages = $doc.ComputeStatistics(2)
  $tracePage = -1
  foreach ($needle in 'Ficha de trazabilidad', 'Evidencia e IA', 'Fuentes e IA', 'trazabilidad') {
    $f = $doc.Content
    if ($f.Find.Execute($needle)) { $tracePage = $f.Information(3); break }
  }
  "Paginas totales: $pages. La traza empieza en la pagina $tracePage (el contenido debe terminar antes; limite: 2 paginas + traza)."
  "Generado: $Docx"
  "Generado: $Pdf"
  $doc.Close([ref]0)
} finally { $word.Quit() }
