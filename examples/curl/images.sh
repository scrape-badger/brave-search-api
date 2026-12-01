#!/usr/bin/env bash
# Search Brave Images with the ScrapeBadger Brave Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/images.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/brave/images" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=golden retriever' \
  --data-urlencode 'country=us' \
  --data-urlencode 'count=20'
