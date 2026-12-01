#!/usr/bin/env bash
# List countries and languages with the ScrapeBadger Brave Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/locales.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/locales

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/brave/locales" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
