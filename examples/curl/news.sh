#!/usr/bin/env bash
# Search Brave News with the ScrapeBadger Brave Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/news.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/news

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/brave/news" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=artificial intelligence' \
  --data-urlencode 'country=us' \
  --data-urlencode 'count=20'
