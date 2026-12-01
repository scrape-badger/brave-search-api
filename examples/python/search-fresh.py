"""Search Brave for recent pages with the ScrapeBadger Brave Search API.

The same endpoint with `country=gb` and `freshness=week`, so only pages from the past
week come back, ranked for the UK.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-fresh.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/brave/search",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "electric car sales",
        "country": "gb",
        "freshness": "week",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
