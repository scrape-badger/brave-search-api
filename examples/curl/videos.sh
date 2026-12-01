#!/usr/bin/env bash
# Search Brave Videos with the ScrapeBadger Brave Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/videos.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/videos

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/brave/videos" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=espresso tutorial' \
  --data-urlencode 'country=us' \
  --data-urlencode 'count=20'
