#!/usr/bin/env bash
# Envoie une notification ntfy quand le portfolio a reçu de nouvelles visites.
# Seuls des totaux par site d'origine sont lus et envoyés, rien sur les personnes.
set -euo pipefail

STATS_URL="${STATS_URL:-https://clemstudio07.goatcounter.com}"
NTFY_URL="${NTFY_URL:-https://ntfy.sh}"

if [[ -z "${GOATCOUNTER_TOKEN:-}" || -z "${NTFY_TOPIC:-}" ]]; then
  echo "Secrets GOATCOUNTER_TOKEN et NTFY_TOPIC absents : alertes inactives."
  exit 0
fi

# Heures complètes écoulées depuis le dernier passage réussi (SINCE) jusqu'à celui-ci (NOW).
# GoatCounter compte par heure et inclut l'heure de fin.
hour() { echo $(( $(date -u -d "$1" +%s) / 3600 * 3600 )); }
iso() { date -u -d "@$1" +%Y-%m-%dT%H:%M:%SZ; }
now=$(hour "$NOW")
start=$(( now - 3600 ))
if [[ -n "${SINCE:-}" ]]; then start=$(hour "$SINCE"); fi
if (( start < now - 7 * 86400 )); then start=$(( now - 7 * 86400 )); fi
end=$(( now - 3600 ))
if (( start > end )); then echo "Heure en cours pas encore terminée."; exit 0; fi

# --retry-all-errors : GoatCounter répond parfois 404 au premier appel d'un jeton, puis fonctionne.
stats=$(curl -fsS --retry 3 --retry-all-errors --max-time 30 -G "$STATS_URL/api/v0/stats/toprefs" \
  -H "Authorization: Bearer $GOATCOUNTER_TOKEN" -H 'Content-Type: application/json' \
  --data-urlencode "start=$(iso "$start")" --data-urlencode "end=$(iso "$end")" --data-urlencode 'limit=100')

total=$(jq '[.stats[].count] | add // 0' <<<"$stats")
if (( total == 0 )); then echo "Aucune nouvelle visite."; exit 0; fi

jq --arg topic "$NTFY_TOPIC" --arg click "$STATS_URL" --argjson total "$total" '{
  topic: $topic,
  title: (if $total == 1 then "1 nouvelle visite sur ton portfolio" else "\($total) nouvelles visites sur ton portfolio" end),
  message: ([.stats[] | select(.count > 0) | "\(if .name == "" then "Origine inconnue" else .name end) : \(.count)"] | join("\n")),
  click: $click
}' <<<"$stats" | curl -fsS --retry 3 --max-time 30 -o /dev/null -H 'Content-Type: application/json' --data-binary @- "$NTFY_URL"
echo "Notification envoyée."
