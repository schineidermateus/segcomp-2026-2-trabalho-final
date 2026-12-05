#!/usr/bin/env bash
# NET-02: endpoint interno GET /api/status exposto sem autenticacao.
# Devolve tag interna do grupo e nota de config que deveriam ser de operador.
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
exige_alvo "$NETCHECK/" "NetCheck"
inicia_evidencia "netcheck_02_status_exposto.txt"

log "# a raiz so anuncia /api/ping; /api/status nao eh documentado nem protegido"
req "raiz da API (nao cita /api/status)" -X GET "$NETCHECK/"

log ""
log "# acesso direto ao endpoint interno, sem credencial nenhuma"
req "GET /api/status sem auth" -X GET "$NETCHECK/api/status"

echo
echo ">>> Esperado: 200 com internal_group_tag e config_note. Evidencia em $ARQ_EVID"
