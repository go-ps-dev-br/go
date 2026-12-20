#!/bin/bash
set -e
ORG=simples
OLD=atalho-direto
cd ~/workspace/produtos-digitais/go-links
sed -i "s|$OLD.github.io/lucro-por-hora/|$ORG.github.io/lucro-por-hora/|; s|$OLD.github.io/semana-barata/|$ORG.github.io/semana-barata/|; s|$OLD.github.io/nao-caia-no-golpe/|$ORG.github.io/nao-caia-no-golpe/|; s|$OLD.github.io/confianca-para-trabalhar/|$ORG.github.io/confianca-para-trabalhar/|" */index.html index.html
gh repo create "$ORG/go" --public --description "Links curtos oficiais (redirects com UTM)" 2>/dev/null || true
git remote remove simples 2>/dev/null || true
git remote add simples "https://github.com/$ORG/go.git"
git add -A && git commit -m "Links go/ na organizacao simples" && git push simples main
gh api "repos/$ORG/go/pages" -X POST -f 'source[branch]=main' -f 'source[path]=/' >/dev/null 2>&1 || true
for r in lucro-por-hora semana-barata nao-caia-no-golpe confianca-para-trabalhar; do
  gh api "repos/$OLD/$r/transfer" -X POST -f "new_owner=$ORG" --jq .full_name || echo "TRANSFER_FAIL $r"
done
echo MIGRACAO_SIMPLES_OK
