# Reducidor

Programa de Ignacio Bastos para reducir fotos y vídeos en el ordenador (Mac y Windows). Versión 1.4.1.

- **Página:** https://reducidor.ignaciobastos.com (GitHub Pages, rama `gh-pages`, sale de `web/`).
- **Instaladores:** GitHub Releases de `ignaciobastos/reducidor` (repo público, solo la página; el código va en el zip de la release).
- **Publicar:** `./publicar.sh`. La carpeta `release/` (instaladores) no se sube al repo.
- **Sin firmar:** Mac y Windows avisan al abrirlo; la página explica cómo seguir. Decisión de Ignacio (2026-12-03): no se paga la firma de Apple ni de Microsoft; se queda así, con el aviso.
- **Para una versión nueva:** cambiar la versión en `web/index.html` y en `publicar.sh`, copiar los instaladores a `release/` con los mismos nombres y lanzar `./publicar.sh`. Los enlaces usan `releases/latest`, así que no cambian.
- Pendiente: el instalador de Mac es solo para chip Apple; restos internos del nombre antiguo «FotoLigera».
