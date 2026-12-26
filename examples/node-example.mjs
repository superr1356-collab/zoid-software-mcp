// Zoid Software: Node.js 18+ examples (built-in fetch, no dependencies).
// Set RAPIDAPI_KEY and APIFY_TOKEN in your environment before running.

const rapidKey = process.env.RAPIDAPI_KEY;
const apifyToken = process.env.APIFY_TOKEN;

async function rapidPost(host, path, body) {
  const res = await fetch(`https://${host}${path}`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "X-RapidAPI-Key": rapidKey,
      "X-RapidAPI-Host": host,
    },
    body: JSON.stringify(body),
  });
  if (!res.ok) throw new Error(`${path} -> HTTP ${res.status}: ${await res.text()}`);
  return res.json();
}

async function apifyRunSync(actor, input) {
  const res = await fetch(`https://api.apify.com/v2/acts/${actor}/run-sync-get-dataset-items`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${apifyToken}`,
    },
    body: JSON.stringify(input),
  });
  if (!res.ok) throw new Error(`${actor} -> HTTP ${res.status}: ${await res.text()}`);
  return res.json();
}

if (rapidKey) {
  const store = await rapidPost(
    "shopify-store-and-product-catalog-analyzer.p.rapidapi.com",
    "/v1/shopify-store",
    { domain: "allbirds.com", maxSampleProducts: 10 },
  );
  console.log("shopify-store:", JSON.stringify(store).slice(0, 400));

  const feed = await rapidPost(
    "substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com",
    "/v1/rss",
    { url: "https://xkcd.com/atom.xml", limit: 2 },
  );
  console.log("rss:", feed.feed?.title, feed.returnedItems);
} else {
  console.log("RAPIDAPI_KEY not set; skipping RapidAPI examples.");
}

if (apifyToken) {
  const items = await apifyRunSync("zoidsoftware~zoid-email-mx-verifier", {
    emails: ["hello@shopify.com", "support@stripe.com", "test@mailinator.com"],
    concurrency: 12,
  });
  console.log("email verifier:", items.map((i) => [i.email, i.status, i.deliverabilityScore]));
} else {
  console.log("APIFY_TOKEN not set; skipping Apify example.");
}
