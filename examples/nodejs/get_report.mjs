// Get a Report's Public Page – Node.js example (Node 18+, ES module)
// Usage: node get_report.mjs

const response = await fetch("https://api.makerhook.com/v1/reports/perfume-cosmetics-french-market");
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
