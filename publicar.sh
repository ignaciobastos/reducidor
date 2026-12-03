#!/bin/zsh
# Publica Reducidor: repo público ignaciobastos/reducidor (solo la página),
# instaladores en GitHub Releases y la página en GitHub Pages con
# reducidor.ignaciobastos.com. Todo gratis, sin AWS.
# El DNS (CNAME reducidor -> ignaciobastos.github.io) se pone aparte en Namecheap.
set -e
cd "${0:A:h}"
VERSION=1.4.1

if [ ! -d .git ]; then
  git init -q -b main
  git add README.md publicar.sh web
  git commit -q -m "Página de descarga de Reducidor $VERSION"
fi
gh repo view ignaciobastos/reducidor >/dev/null 2>&1 || \
  gh repo create ignaciobastos/reducidor --public --source . --push \
    --description "Reducidor: fotos y vídeos más ligeros, sin salir de tu ordenador (Mac y Windows)" \
    --homepage https://reducidor.ignaciobastos.com
git push -q origin main

gh release view "v$VERSION" -R ignaciobastos/reducidor >/dev/null 2>&1 || \
  gh release create "v$VERSION" -R ignaciobastos/reducidor --title "Reducidor $VERSION" \
    --notes "Instaladores para Mac (chip Apple) y Windows, y el código. Cómo abrirlo si sale un aviso: https://reducidor.ignaciobastos.com/#aviso" \
    release/Reducidor-Mac.pkg release/Reducidor-Windows.exe release/Reducidor-Codigo.zip \
    web/licencia.txt web/privacidad.txt

# GitHub Pages desde la carpeta /web no se admite (solo / o /docs): se publica con una rama gh-pages.
git subtree split -q --prefix web -b gh-pages
git push -q -f origin gh-pages
gh api -X POST repos/ignaciobastos/reducidor/pages -f "source[branch]=gh-pages" -f "source[path]=/" >/dev/null 2>&1 || true
gh api -X PUT repos/ignaciobastos/reducidor/pages -f cname=reducidor.ignaciobastos.com >/dev/null
echo "Hecho. Falta el CNAME en Namecheap y, cuando GitHub dé el certificado, activar HTTPS obligatorio."
