# Alza: páginas legales

Páginas públicas que pide Google Play para la app Alza:

- `privacidad.html`: Política de privacidad (URL para Play Console).
- `terminos.html`: Términos y condiciones.
- `eliminar-cuenta.html`: cómo eliminar la cuenta con o sin la app (URL de eliminación de cuenta en Play Console).
- `index.html`: portada con enlaces.

Se publican con GitHub Pages desde la rama `main`.

## Actualizar los textos

Las páginas se generan desde los textos legales de la app, para que digan lo mismo:

1. Copia `lib/features/legal/legal_content.dart` del repositorio de la app a esta carpeta.
2. Ejecuta `python generar.py`.
3. Sube los cambios.

Antes de publicar en Play, completa en la app el dato `[RAZÓN SOCIAL]` (sale resaltado en amarillo en la página).
