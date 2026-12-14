#!/usr/bin/env bash
# Kleinanzeigen Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/kleinanzeigen/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.kleinanzeigen.de/s-anzeige/luftpumpe-minipumpe-fahrrad/3597539896-217-15395
