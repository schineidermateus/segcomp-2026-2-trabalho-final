#!/usr/bin/env bash
# Funcoes comuns dos scripts de reproducao.
# Cada script carrega este arquivo, roda o teste e grava a evidencia em
# evidencias/ com data e hora. A evidencia eh o que vale no relatorio.

set -u

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR_EVID="$RAIZ/evidencias"
mkdir -p "$DIR_EVID"

JUICE="http://127.0.0.1:3000"
SECNOTE="http://127.0.0.1:4000"
NETCHECK="http://127.0.0.1:4001"

# carimbo de tempo pra marcar cada evidencia
agora() { date '+%Y-%m-%d %H:%M:%S'; }

# abre o arquivo de evidencia e escreve um cabecalho
inicia_evidencia() {
    ARQ_EVID="$DIR_EVID/$1"
    : > "$ARQ_EVID"
    {
        echo "=============================================================="
        echo "Evidencia: $1"
        echo "Gerado em: $(agora)"
        echo "Host do teste: $(hostname 2>/dev/null || echo desconhecido)"
        echo "=============================================================="
        echo
    } >> "$ARQ_EVID"
}

# ecoa na tela e no arquivo de evidencia ao mesmo tempo
log() {
    echo "$*"
    echo "$*" >> "$ARQ_EVID"
}

# roda um curl, mostrando o comando e a resposta crua (corpo + status).
# uso: req <descricao> <args do curl...>
req() {
    local descricao="$1"; shift
    {
        echo "--------------------------------------------------------------"
        echo "[$(agora)] $descricao"
        echo "COMANDO: curl $*"
        echo "RESPOSTA:"
    } | tee -a "$ARQ_EVID"
    # -i mostra cabecalhos; sem -s pra nao esconder erro de conexao
    curl -i -s "$@" 2>&1 | tee -a "$ARQ_EVID"
    echo | tee -a "$ARQ_EVID"
}

# confere se um alvo responde antes de testar; aborta com dica se nao
exige_alvo() {
    local url="$1" nome="$2"
    if ! curl -s -o /dev/null --max-time 5 "$url"; then
        echo "ERRO: $nome ($url) nao respondeu."
        echo "Suba o ambiente antes: cd lab-kit && docker compose up -d"
        exit 1
    fi
}
