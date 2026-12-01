// Search Brave Videos with the ScrapeBadger Brave Search API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/videos.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/videos

const params = new URLSearchParams({
  query: 'espresso tutorial',
  country: 'us',
  count: '20',
});

const response = await fetch(`https://scrapebadger.com/v1/brave/videos?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
