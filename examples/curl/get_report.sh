#!/usr/bin/env bash
# Get a Report's Public Page – cURL example
# Usage: bash get_report.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.makerhook.com/v1/reports/perfume-cosmetics-french-market"
