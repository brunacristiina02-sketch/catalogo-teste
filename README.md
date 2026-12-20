# catalogo-teste

Teste técnico de publicação automática da Züb In Box no GitHub Pages.

- `site/`: página pública de teste, só com dados fictícios.
- `scripts/validar.sh`: verificações feitas antes de cada publicação.
- `.github/workflows/publicar.yml`: valida e publica a cada envio. Se a validação falhar, nada é publicado e o site continua na versão anterior.
