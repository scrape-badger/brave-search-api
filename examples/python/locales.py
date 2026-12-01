"""List countries and languages with the ScrapeBadger Brave Search API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/locales.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/locales
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/brave/locales",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
