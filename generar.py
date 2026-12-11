"""Genera las páginas públicas de Alza a partir de los textos legales de la app.

Uso: python generar.py [ruta/a/legal_content.dart]
Por defecto lee legal_content.dart de esta carpeta (copia de
lib/features/legal/legal_content.dart del repositorio de la app). Así la web
dice exactamente lo mismo que la app. Escribe index.html, privacidad.html,
terminos.html y eliminar-cuenta.html.
"""

import html
import re
import sys
from pathlib import Path

HERE = Path(__file__).parent
SOURCE = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "legal_content.dart"
BRAND = "Alza"


def constant(text, name):
    match = re.search(rf"const {name} = '([^']*)';", text)
    if not match:
        raise SystemExit(f"No encontré la constante {name} en {SOURCE}")
    return match.group(1)


def dart_strings(block):
    """Cadenas entre comillas simples de un bloque Dart, con \\' resuelto."""
    return [m.replace("\\'", "'") for m in re.findall(r"'((?:\\'|[^'])*)'", block)]


def sections(text, list_name):
    start = text.index(f"const {list_name} = [")
    end = text.index("\n];", start)
    body = text[start:end]
    # Cada sección va desde su "LegalSection(" hasta la siguiente; el título es
    # la primera cadena y el resto son párrafos. (Los textos pueden llevar
    # corchetes, como «[RAZÓN SOCIAL]», así que no se corta en "]".)
    starts = [m.start() for m in re.finditer(r"LegalSection\(", body)] + [len(body)]
    result = []
    for a, b in zip(starts, starts[1:]):
        strings = dart_strings(body[a:b])
        result.append((fill(strings[0]), strings[1:]))
    return result


source = SOURCE.read_text(encoding="utf-8")
EMAIL = constant(source, "legalContactEmail")
VERSION = constant(source, "legalPolicyVersion")
EFFECTIVE = constant(source, "legalEffectiveDate")


def fill(value):
    return (value.replace("${Brand.name}", BRAND)
                 .replace("$legalContactEmail", EMAIL)
                 .replace("$legalPolicyVersion", VERSION))


def slug(value):
    value = value.lower()
    for a, b in zip("áéíóúñü", "aeiounu"):
        value = value.replace(a, b)
    return re.sub(r"[^a-z0-9]+", "-", value).strip("-")


def paragraph(value):
    escaped = html.escape(fill(value), quote=False)
    escaped = escaped.replace(EMAIL, f'<a href="mailto:{EMAIL}">{EMAIL}</a>')
    # Un dato que falta completar se marca para que nadie lo publique así.
    escaped = re.sub(r"\[([A-ZÁÉÍÓÚÑ \-]+)\]", r'<mark title="Falta completar">[\1]</mark>', escaped)
    return f"<p>{escaped}</p>"


STYLE = """
:root { --navy:#0B1F3A; --ink:#0B1F3A; --muted:#4A5A72; --line:#E5E9F0; --soft:#F5F7FA; --bg:#FFFFFF; --lime:#B6F23A; --focus:#22D3EE; }
@media (prefers-color-scheme: dark) { :root { --ink:#EEF2F7; --muted:#A9B5C6; --line:#22324B; --soft:#13243D; --bg:#0B1F3A; } }
* { box-sizing: border-box; }
html { -webkit-text-size-adjust: 100%; }
body { margin: 0; background: var(--bg); color: var(--ink); font: 17px/1.6 Inter, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
a { color: inherit; text-underline-offset: 3px; }
a:focus-visible, button:focus-visible { outline: 3px solid var(--focus); outline-offset: 2px; border-radius: 4px; }
header { border-bottom: 1px solid var(--line); }
.bar { max-width: 760px; margin: 0 auto; padding: 16px; display: flex; align-items: center; gap: 12px; }
.bar img { width: 36px; height: 36px; }
.bar strong { font-size: 20px; letter-spacing: -0.02em; }
.bar nav { margin-left: auto; display: flex; gap: 16px; font-size: 15px; }
.bar nav a { text-decoration: none; color: var(--muted); }
.bar nav a[aria-current="page"] { color: var(--ink); font-weight: 600; }
main { max-width: 760px; margin: 0 auto; padding: 32px 16px 64px; }
h1 { font-size: clamp(28px, 5vw, 36px); line-height: 1.2; letter-spacing: -0.02em; margin: 0 0 8px; }
.meta { color: var(--muted); font-size: 15px; margin: 0 0 32px; }
h2 { font-size: 21px; line-height: 1.3; letter-spacing: -0.01em; margin: 40px 0 8px; scroll-margin-top: 16px; }
p { margin: 0 0 14px; max-width: 68ch; }
mark { background: #FFE58A; color: #0B1F3A; padding: 0 4px; border-radius: 4px; }
.toc { background: var(--soft); border-radius: 16px; padding: 16px 20px; margin: 0 0 8px; }
.toc p { margin: 0 0 6px; font-weight: 600; }
.toc ol { margin: 0; padding-left: 20px; columns: 2 260px; column-gap: 32px; }
.toc li { margin: 2px 0; font-size: 15px; break-inside: avoid; }
.steps { padding-left: 22px; } .steps li { margin: 6px 0; max-width: 64ch; }
.cta { display: inline-block; background: var(--lime); color: #0B1F3A; font-weight: 600; text-decoration: none; padding: 14px 22px; border-radius: 12px; margin: 8px 0 16px; }
.links { display: grid; gap: 12px; margin-top: 24px; }
.links a { display: block; border: 1px solid var(--line); border-radius: 16px; padding: 16px 20px; text-decoration: none; }
.links a span { display: block; color: var(--muted); font-size: 15px; }
footer { border-top: 1px solid var(--line); color: var(--muted); font-size: 14px; }
footer div { max-width: 760px; margin: 0 auto; padding: 20px 16px; }
"""


def page(filename, title, description, body):
    nav = [("privacidad.html", "Privacidad"), ("terminos.html", "Términos"), ("eliminar-cuenta.html", "Eliminar cuenta")]
    links = "".join(
        f'<a href="{href}"{" aria-current=\"page\"" if href == filename else ""}>{label}</a>' for href, label in nav)
    document = f"""<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(title)}</title>
<meta name="description" content="{html.escape(description)}">
<link rel="icon" href="icono.svg" type="image/svg+xml">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>{STYLE}</style>
</head>
<body>
<header><div class="bar"><a href="index.html"><img src="icono.svg" alt=""></a><strong>{BRAND}</strong><nav aria-label="Páginas">{links}</nav></div></header>
<main>
{body}
</main>
<footer><div>{BRAND} · Cochabamba, Bolivia · <a href="mailto:{EMAIL}">{EMAIL}</a></div></footer>
</body>
</html>
"""
    (HERE / filename).write_text(document, encoding="utf-8")


# Política de privacidad
privacy = sections(source, "privacySections")
toc = "".join(f'<li><a href="#{slug(t)}">{html.escape(t)}</a></li>' for t, _ in privacy)
blocks = "".join(f'<h2 id="{slug(t)}">{html.escape(t)}</h2>' + "".join(paragraph(p) for p in ps) for t, ps in privacy)
page("privacidad.html", f"Política de privacidad de {BRAND}",
     f"Qué datos recoge {BRAND}, para qué los usa, con quién los comparte y cómo eliminarlos.",
     f"""<h1>Política de privacidad</h1>
<p class="meta">Vigente desde el {EFFECTIVE} · Versión {VERSION}</p>
<nav class="toc" aria-label="Contenido"><p>Contenido</p><ol>{toc}</ol></nav>
{blocks}""")

# Términos y condiciones
terms = sections(source, "termsSections")
terms_toc = "".join(f'<li><a href="#{slug(t)}">{html.escape(t)}</a></li>' for t, _ in terms)
terms_blocks = "".join(f'<h2 id="{slug(t)}">{html.escape(t)}</h2>' + "".join(paragraph(p) for p in ps) for t, ps in terms)
page("terminos.html", f"Términos y condiciones de {BRAND}",
     f"Las reglas para usar {BRAND} como estudiante o profesor.",
     f"""<h1>Términos y condiciones</h1>
<p class="meta">Vigentes desde el {EFFECTIVE} · Versión {VERSION}</p>
<nav class="toc" aria-label="Contenido"><p>Contenido</p><ol>{terms_toc}</ol></nav>
{terms_blocks}""")

# Eliminar cuenta (Google Play exige una página web para pedirlo)
delete_section = next(ps for t, ps in privacy if t == "Eliminar tu cuenta")
retention = next(ps for t, ps in privacy if t.startswith("Cuánto tiempo"))
mail = (f"mailto:{EMAIL}?subject=Eliminar%20mi%20cuenta%20de%20{BRAND}"
        "&body=Quiero%20eliminar%20mi%20cuenta%20de%20Alza%20y%20sus%20datos.%0A%0ACorreo%20de%20la%20cuenta%3A%20")
page("eliminar-cuenta.html", f"Eliminar tu cuenta de {BRAND}",
     f"Cómo eliminar tu cuenta de {BRAND} y qué datos se borran.",
     f"""<h1>Eliminar tu cuenta de {BRAND}</h1>
<p class="meta">Para estudiantes y profesores de la app {BRAND}.</p>
<h2>Desde la app</h2>
<ol class="steps"><li>Abre {BRAND} e inicia sesión.</li><li>Entra a <strong>Perfil</strong> y luego a <strong>Ajustes</strong>.</li><li>Toca <strong>Eliminar cuenta</strong> y confírmalo.</li></ol>
<h2>Sin la app</h2>
<p>Si ya no tienes la app o no puedes entrar, escríbenos desde el correo con el que creaste la cuenta y la eliminamos por ti.</p>
<a class="cta" href="{mail}">Pedir que eliminen mi cuenta</a>
<p>O escribe a <a href="mailto:{EMAIL}">{EMAIL}</a> con el asunto «Eliminar mi cuenta».</p>
<h2>Qué se borra y qué se conserva</h2>
{"".join(paragraph(p) for p in delete_section)}
<h2>Plazos</h2>
{"".join(paragraph(p) for p in retention)}
<p>Detalle completo en la <a href="privacidad.html">Política de privacidad</a>.</p>""")

# Portada
page("index.html", BRAND, f"Páginas legales y de soporte de {BRAND}, la app para encontrar profesores en Cochabamba.",
     f"""<h1>{BRAND}</h1>
<p class="meta">Encuentra profesores, academias e institutos en Cochabamba, Bolivia.</p>
<div class="links">
<a href="privacidad.html"><strong>Política de privacidad</strong><span>Qué datos recogemos, para qué y cómo protegerlos.</span></a>
<a href="terminos.html"><strong>Términos y condiciones</strong><span>Las reglas para usar Alza como estudiante o profesor.</span></a>
<a href="eliminar-cuenta.html"><strong>Eliminar tu cuenta</strong><span>Cómo borrar tu cuenta y tus datos, con o sin la app.</span></a>
</div>""")

missing = sorted(set(re.findall(r"\[[A-ZÁÉÍÓÚÑ \-]+\]", source)))
print("Listo: index.html, privacidad.html, terminos.html, eliminar-cuenta.html")
if missing:
    print("Falta completar en los textos:", ", ".join(missing))
