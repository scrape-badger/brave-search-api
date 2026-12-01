#!/usr/bin/env bash
# Search Brave for recent pages with the ScrapeBadger Brave Search API.
# The same endpoint with `country=gb` and `freshness=week`, so only pages from the past
# week come back, ranked for the UK.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-fresh.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/brave/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=electric car sales' \
  --data-urlencode 'country=gb' \
  --data-urlencode 'freshness=week'
