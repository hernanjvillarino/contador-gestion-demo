#!/usr/bin/env bash
# Publica la última versión de las muestras en GitHub Pages.
# Pisa los archivos actuales: en el sitio queda sólo la versión nueva.
#
# Uso:  scripts/publicar.sh <carpeta-con-las-muestras> ["mensaje"]
# Ej.:  scripts/publicar.sh /mnt/project-files/muestra-navegable "Muestra con vencimientos nuevos"
set -euo pipefail

SRC="${1:?Indicá la carpeta con los .html de las muestras}"
MSG="${2:-Actualizar muestras}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"

shopt -s nullglob
files=("$SRC"/muestra-*.html)
[ ${#files[@]} -gt 0 ] || { echo "No hay archivos muestra-*.html en $SRC" >&2; exit 1; }

# Control rápido de datos: sólo correos de dominios de ejemplo.
if grep -hoiE '[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}' "${files[@]}" \
   | grep -viE '@([a-z0-9-]+\.)*(demo|ejemplo\.com|example\.(com|org))$' | sort -u | grep .; then
  echo "Hay correos que no parecen ficticios (arriba). Revisalos antes de publicar." >&2
  exit 1
fi

cd "$REPO"
git pull --ff-only
# Saca las muestras anteriores y copia las nuevas.
git rm -q --ignore-unmatch -- 'muestra-*.html'
cp "${files[@]}" .
git add muestra-*.html
if git diff --cached --quiet; then
  echo "No hay cambios: las muestras publicadas ya son las últimas."
  exit 0
fi
git commit -m "$MSG"
git push origin main
echo "Listo. En uno o dos minutos se ve en https://hernanjvillarino.github.io/contador-gestion-demo/"
