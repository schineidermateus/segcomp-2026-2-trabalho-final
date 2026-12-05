#!/usr/bin/env bash
# Confere que os 3 alvos estao de pe antes de testar. So checagem, sem ataque.
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

inicia_evidencia "00_check_alvos.txt"

log "[Juice Shop] esperado HTTP 200:"
curl -s -o /dev/null -w "  %{http_code}\n" "$JUICE" | tee -a "$ARQ_EVID"

log "[SecNote] esperado texto com os endpoints:"
curl -s "$SECNOTE/" | tee -a "$ARQ_EVID"; echo | tee -a "$ARQ_EVID"

log "[NetCheck] esperado texto com o endpoint:"
curl -s "$NETCHECK/" | tee -a "$ARQ_EVID"; echo | tee -a "$ARQ_EVID"

echo
echo "Checagem salva em $ARQ_EVID"
