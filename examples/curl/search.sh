#!/usr/bin/env bash
# Search Brave with the ScrapeBadger Brave Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/brave/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=tesla model y' \
  --data-urlencode 'country=us'
