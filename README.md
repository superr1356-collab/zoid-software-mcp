# Zoid Software MCP Server & APIs

Zero-browser, pure-HTTP data and monitoring tools from **Zoid Software**, available as MCP tools through Apify MCP and as REST APIs on RapidAPI.

- Discovery Hub: https://zoid-discovery-hub.zoid-software.workers.dev/
- MCP manifest: https://zoid-discovery-hub.zoid-software.workers.dev/.well-known/mcp.json
- llms.txt: https://zoid-discovery-hub.zoid-software.workers.dev/llms.txt
- Apify Store: https://apify.com/zoidsoftware
- RapidAPI org hub: https://rapidapi.com/organization/zoidsoftware

## MCP endpoint

The MCP tools are served by **Apify MCP**. The server needs an Apify API token (a free Apify tier is available):

```text
https://mcp.apify.com?tools=zoidsoftware/zoid-shopify-store-intel,zoidsoftware/zoid-b2b-domain-tech-enricher,zoidsoftware/zoid-url-to-llm-markdown,zoidsoftware/zoid-email-mx-verifier,zoidsoftware/zoid-sitemap-seo-auditor
```

Transport: Streamable HTTP. Auth: `Authorization: Bearer YOUR_APIFY_TOKEN`.

### Tools in the bundle

| Apify Actor | What it does |
|---|---|
| `zoidsoftware/zoid-shopify-store-intel` | Shopify store catalog, app and pixel detection, public contacts, March 1, 2027 ScriptTag risk audit, llms.txt check, competitor change monitoring |
| `zoidsoftware/zoid-b2b-domain-tech-enricher` | B2B domain tech stack, email infrastructure, DNS security, change monitoring |
| `zoidsoftware/zoid-url-to-llm-markdown` | Converts public web pages to clean Markdown for LLMs |
| `zoidsoftware/zoid-email-mx-verifier` | Bulk email syntax, disposable/role flags, live MX/SPF/DMARC checks, deliverability score |
| `zoidsoftware/zoid-sitemap-seo-auditor` | AI-search readiness, llms.txt checks, SEO audit, optional Core Web Vitals |

Tool calls run the underlying Apify Actors, which are pay-per-event. See each Actor's Pricing tab.

## Quickstart: Claude Desktop / Cursor / other MCP clients

Add this to your MCP client configuration (also in [`examples/mcp-client-config.json`](examples/mcp-client-config.json)):

```json
{
  "mcpServers": {
    "zoid-software": {
      "url": "https://mcp.apify.com?tools=zoidsoftware/zoid-shopify-store-intel,zoidsoftware/zoid-b2b-domain-tech-enricher,zoidsoftware/zoid-url-to-llm-markdown,zoidsoftware/zoid-email-mx-verifier,zoidsoftware/zoid-sitemap-seo-auditor",
      "headers": {
        "Authorization": "Bearer YOUR_APIFY_TOKEN"
      }
    }
  }
}
```

- **Cursor:** put it in `.cursor/mcp.json` (project) or `~/.cursor/mcp.json` (global).
- **Claude Desktop:** remote servers that need custom headers may not be configurable directly in every Claude Desktop version. If yours only accepts local stdio servers, use the `mcp-remote` bridge, or connect through Cursor. Check your client's current MCP settings.

Replace `YOUR_APIFY_TOKEN` with your token. Never commit a real token.

## REST APIs on RapidAPI

| API | Endpoints | Link |
|---|---|---|
| Shopify Store and Product Catalog Analyzer | `POST /v1/shopify-store`, `POST /v1/shopify-monitor` | https://rapidapi.com/zoidsoftware-zoidsoftware-default/api/shopify-store-and-product-catalog-analyzer |
| Substack, Newsletter & RSS/Atom Feed Intelligence API | `POST /v1/substack`, `POST /v1/rss` | https://rapidapi.com/zoidsoftware-zoidsoftware-default/api/substack-newsletter-rss-atom-feed-intelligence-api |
| Unified ATS Career-Site Jobs & D1 Monitor API | `POST /v1/jobs`, `POST /v1/jobs-monitor`, `POST /v1/detect` | https://rapidapi.com/zoidsoftware-zoidsoftware-default/api/unified-ats-career-site-jobs-api |
| AI Search, llms.txt & Technical SEO Auditor API | `POST /v1/seo-audit` | https://rapidapi.com/zoidsoftware-zoidsoftware-default/api/ai-search-llms-txt-technical-seo-auditor-api |
| Bulk Email MX, SPF & DMARC Deliverability Verifier API | `POST /v1/verify-email` | https://rapidapi.com/zoidsoftware-zoidsoftware-default/api/bulk-email-mx-spf-dmarc-deliverability-verifier-api |
| Zoid Software all-in-one suite | 6 endpoints | https://rapidapi.com/zoidsoftware-zoidsoftware-default/api/zoid-software |

RapidAPI calls send `X-RapidAPI-Key` and `X-RapidAPI-Host` headers. Each listing has a free tier.

### Example: Shopify store profile

```bash
curl -X POST "https://shopify-store-and-product-catalog-analyzer.p.rapidapi.com/v1/shopify-store" \
  -H "Content-Type: application/json" \
  -H "X-RapidAPI-Key: YOUR_RAPIDAPI_KEY" \
  -H "X-RapidAPI-Host: shopify-store-and-product-catalog-analyzer.p.rapidapi.com" \
  -d '{"domain":"allbirds.com","maxSampleProducts":10}'
```

### Example: parse an Atom feed

```bash
curl -X POST "https://substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com/v1/rss" \
  -H "Content-Type: application/json" \
  -H "X-RapidAPI-Key: YOUR_RAPIDAPI_KEY" \
  -H "X-RapidAPI-Host: substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com" \
  -d '{"url":"https://xkcd.com/atom.xml","limit":2}'
```

## n8n workflow templates

- ATS hiring-surge alert: https://zoid-discovery-hub.zoid-software.workers.dev/templates/ats-hiring-surge-n8n.json
- Shopify ScriptTag 2027 bulk auditor: https://zoid-discovery-hub.zoid-software.workers.dev/templates/shopify-scripttag-2027-n8n.json
- Substack & RSS digest: https://zoid-discovery-hub.zoid-software.workers.dev/templates/substack-rss-digest-n8n.json

## Repository contents

| File | Purpose |
|---|---|
| `mcp.json`, `.well-known/mcp.json` | MCP manifest, mirroring the live Discovery Hub manifest |
| `server.json` | Entry for the official MCP Registry (`io.github.superr1356-collab/zoid-software-data-tools`). |
| `examples/mcp-client-config.json` | Client config for Cursor and other MCP clients |
| `examples/curl-examples.sh` | curl examples for RapidAPI and Apify |
| `examples/node-example.mjs` | Node.js 18+ examples (no dependencies) |
| `examples/python-example.py` | Python examples (standard library only) |
| `LICENSE` | MIT |

## License

MIT © 2026 Zoid Software. See [LICENSE](LICENSE).
