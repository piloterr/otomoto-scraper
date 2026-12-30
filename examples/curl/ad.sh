#!/usr/bin/env bash
# Otomoto Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/otomoto/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.otomoto.pl/osobowe/oferta/porsche-911-ID6IgoUP.html
