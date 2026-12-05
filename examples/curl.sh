#!/usr/bin/env bash
# NIH Research Grants - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~nih-research-grants"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New awards in the last 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "noticeWithinDays": 30,
    "awardTypes": [
      "new"
    ],
    "maxResults": 200
  }'

# 2. SBIR awards in the last 90 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "noticeWithinDays": 90,
    "activityCodes": [
      "R43",
      "R44"
    ],
    "maxResults": 200
  }'

# 3. CRISPR awards in Massachusetts this year (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "noticeWithinDays": 365,
    "keywords": [
      "CRISPR"
    ],
    "states": [
      "MA"
    ],
    "maxResults": 500
  }'
