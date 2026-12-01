// Search Brave Images with the ScrapeBadger Brave Search API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/images.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/brave/images

const params = new URLSearchParams({
  query: 'golden retriever',
  country: 'us',
  count: '20',
});

const response = await fetch(`https://scrapebadger.com/v1/brave/images?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
