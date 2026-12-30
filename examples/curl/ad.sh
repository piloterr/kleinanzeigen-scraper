#!/usr/bin/env bash
# Kleinanzeigen Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/kleinanzeigen/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.kleinanzeigen.de/s-anzeige/reduzierung-180-auf-150-fuer-2-mm-starke-rauchrohre-schwarz-ofen/3447777384-84-1887
