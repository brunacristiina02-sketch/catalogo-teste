#!/usr/bin/env bash
# Valida o site antes de publicar. Se qualquer verificação falhar, a publicação
# é cancelada e o GitHub Pages continua servindo a versão anterior.
set -euo pipefail
cd "$(dirname "$0")/../site"

falha(){ echo "VALIDAÇÃO FALHOU: $1" >&2; exit 1; }

[ -f index.html ] || falha "index.html ausente"
grep -q 'ZUB-TESTE-OK' index.html || falha "marcador da página ausente"
[ -f status.json ] || falha "status.json ausente"
python3 -c 'import json,sys; d=json.load(open("status.json")); assert isinstance(d.get("versao"),int) and d["versao"]>0' \
  || falha "status.json inválido"

# Nenhum campo interno pode aparecer no site público.
if grep -rIiE '"(custo|margem|estoque|minimo|forn|fornecedor|clientes?|pedidos?|pagamentos?)"\s*:' . ; then
  falha "campo interno encontrado"
fi
# Nenhuma credencial pode aparecer no site público.
if grep -rIE '(gh[pousr]_[A-Za-z0-9]{20,}|github_pat_|-----BEGIN [A-Z ]*PRIVATE KEY|Bearer [A-Za-z0-9._-]{20,})' . ; then
  falha "possível credencial encontrada"
fi
echo "Validação OK"
