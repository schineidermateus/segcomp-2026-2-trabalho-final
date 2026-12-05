#!/usr/bin/env bash
# Prepara o lab-kit do professor na pasta ./lab-kit (ignorada pelo git).
# Roda no Linux (Ubuntu) com git e docker. Nao sobe nada ainda, so prepara.
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$RAIZ"

REPO_DISCIPLINA="https://github.com/lprm-ufes/segcomp2026-tf.git"

if [ -d lab-kit ]; then
    echo "lab-kit ja existe em $RAIZ/lab-kit. Nada a fazer."
    exit 0
fi

# pega o kit do git da disciplina (o lab-kit.zip mora la)
tmp="$(mktemp -d)"
echo "Clonando o kit da disciplina em $tmp ..."
git clone --depth 1 "$REPO_DISCIPLINA" "$tmp"

echo "Extraindo lab-kit.zip ..."
unzip -q "$tmp/lab-kit.zip" -d "$RAIZ"
rm -rf "$tmp"

# cria o .env a partir do exemplo (o GROUP_ID vc preenche na mao)
if [ ! -f lab-kit/.env ]; then
    cp lab-kit/.env.example lab-kit/.env
    echo
    echo ">>> EDITE lab-kit/.env e troque GROUP_ID pela matricula do grupo <<<"
fi

echo
echo "Pronto. Agora:"
echo "  1. edite lab-kit/.env (GROUP_ID)"
echo "  2. cd lab-kit && docker compose up -d --build"
echo "  3. volte e rode: scripts/01_check_alvos.sh"
