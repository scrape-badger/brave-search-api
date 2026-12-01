// Search Brave for recent pages with the ScrapeBadger Brave Search API.
//
// The same endpoint with `country=gb` and `freshness=week`, so only pages from the past
// week come back, ranked for the UK.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-fresh.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/search

const params = new URLSearchParams({
  query: 'electric car sales',
  country: 'gb',
  freshness: 'week',
});

const response = await fetch(`https://scrapebadger.com/v1/brave/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
