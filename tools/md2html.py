"""Convierte un H0X.md en HTML apto para importar en Word.

Soporta: titulos, parrafos, negrita/cursiva/codigo, tablas con barras, listas,
bloques ```text (traza, en monoespaciado), ```mermaid (se reemplaza por la imagen
Diagramas/H0X-diagrama.png al exportar a Word) y otros bloques (preformateado).
Uso: python -I md2html.py <entrada.md> <salida.html>
"""
import html, re, sys, pathlib

def inline(s):
    s = html.escape(s, quote=False)
    s = re.sub(r"`([^`]+)`", r'<span class="code">\1</span>', s)
    s = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", s)
    s = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"<i>\1</i>", s)
    s = s.replace("&lt;br&gt;", "<br>")
    return s

def cells(line):
    line = line.strip()
    if line.startswith("|"): line = line[1:]
    if line.endswith("|"): line = line[:-1]
    return [c.strip() for c in line.split("|")]

def convert(md, stem):
    lines = md.replace("\r\n", "\n").split("\n")
    out, i = [], 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith("```"):
            lang = ln[3:].strip()
            i += 1
            block = []
            while i < len(lines) and not lines[i].startswith("```"):
                block.append(lines[i]); i += 1
            i += 1
            if lang == "mermaid":
                out.append(f'<p class="figure">@@IMG:{stem}-diagrama.png@@</p>')
            elif lang == "text":
                out.append('<div class="trace">' + "".join(f'<p class="trace">{inline(b)}</p>' for b in block) + "</div>")
            else:
                out.append('<pre class="diagram">' + html.escape("\n".join(block)) + "</pre>")
            continue
        m = re.match(r"^(#{1,6})\s+(.*)", ln)
        if m:
            n = len(m.group(1)); out.append(f"<h{n}>{inline(m.group(2))}</h{n}>"); i += 1; continue
        if ln.startswith("|") and i + 1 < len(lines) and re.match(r"^\|\s*:?-+", lines[i+1]):
            head = cells(ln); i += 2; rows = []
            while i < len(lines) and lines[i].startswith("|"):
                rows.append(cells(lines[i])); i += 1
            t = ['<table><tr>' + "".join(f"<th>{inline(c)}</th>" for c in head) + "</tr>"]
            for r in rows:
                t.append("<tr>" + "".join(f"<td>{inline(c)}</td>" for c in r) + "</tr>")
            out.append("".join(t) + "</table>"); continue
        if re.match(r"^\s*(-|\d+\.)\s+", ln):
            ordered = bool(re.match(r"^\s*\d+\.", ln)); tag = "ol" if ordered else "ul"; items = []
            while i < len(lines) and re.match(r"^\s*(-|\d+\.)\s+", lines[i]):
                items.append(re.sub(r"^\s*(-|\d+\.)\s+", "", lines[i])); i += 1
            out.append(f"<{tag}>" + "".join(f"<li>{inline(x)}</li>" for x in items) + f"</{tag}>"); continue
        if not ln.strip():
            i += 1; continue
        para = [ln]; i += 1
        while i < len(lines) and lines[i].strip() and not re.match(r"^(#|\||```|\s*(-|\d+\.)\s)", lines[i]):
            para.append(lines[i]); i += 1
        out.append("<p>" + "<br>".join(inline(p) for p in para) + "</p>")
    return "\n".join(out)

CSS = """
body { font-family: Calibri, Arial, sans-serif; font-size: 11pt; }
h1 { font-size: 15pt; color: #1F3864; margin: 0 0 6pt 0; }
h2 { font-size: 12.5pt; color: #1F3864; margin: 10pt 0 4pt 0; page-break-after: avoid; }
p { margin: 0 0 6pt 0; }
table { border-collapse: collapse; width: 100%; margin: 2pt 0 8pt 0; }
th, td { border: 1px solid #A6A6A6; padding: 2pt 4pt; font-size: 10pt; vertical-align: top; text-align: left; }
th { background: #D9E2F3; }
ul, ol { margin-top: 0; margin-bottom: 6pt; }
.code { font-family: Consolas, monospace; font-size: 10pt; }
pre.diagram { font-family: Consolas, monospace; font-size: 7.5pt; margin: 2pt 0 8pt 0; }
div.trace { border: 1px solid #A6A6A6; padding: 4pt; margin: 2pt 0 6pt 0; }
p.trace { font-family: Consolas, monospace; font-size: 9pt; margin: 0 0 2pt 0; }
"""

if __name__ == "__main__":
    src, dst = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
    body = convert(src.read_text(encoding="utf-8"), dst.stem)
    dst.write_text(f'<!DOCTYPE html><html lang="es"><head><meta charset="utf-8"><style>{CSS}</style></head><body>{body}</body></html>', encoding="utf-8")
    print("ok", dst)
