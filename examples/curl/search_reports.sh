#!/usr/bin/env bash
# Search Market Research Reports – cURL example
# Usage: bash search_reports.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/reports" \
  --data-urlencode q=cosmetics \
  --data-urlencode per_page=10
