# March 1, 2027 Shopify ScriptTag Cutoff — 50-Store Live Benchmark Specimen

**Scan Date:** December 26, 2026 (UTC / EST)  
**Sample Size:** 50 verified live Shopify DTC storefronts (filtered from 75 seeded public brands; 62 confirmed Shopify, top 50 ranked by ScriptTag exposure)  
**Dataset CSV:** `01-shopify-scripttag-benchmark-dec26.csv`  
**Prepared for JV Partners:** Ecom Recon, Liquid Weekly, Shopifreaks  
**Publisher:** Zoid Software (`@ZoidHQ`)

---

## Executive Headline Findings

- **82% (41 / 50) of live Shopify DTC brands still inject legacy `asyncLoad()` ScriptTag URLs** on their storefront homepage — totaling **248 injected ScriptTag URLs** (average **4.96** per store, up to **12** on a single store: Liquid Death and True Classic).
- **42% (21 / 50) score High Risk (55–100)** ahead of Shopify's March 1, 2027 ScriptTag deprecation cutoff, **40% (20 / 50) score Medium Risk (25–54)**, and only **18% (9 / 50) score Low Risk (0–24)**.
- **6% (3 / 50) still contain explicit legacy checkout references** (`Shopify.checkout` / `checkout.liquid` / `additional_scripts`) in live storefront HTML: **Princess Polly**, **Kylie Cosmetics**, and **Rhode**.
- **78% (39 / 50) have already enabled Shopify Web Pixels Manager**, showing a widespread hybrid migration state where modern Web Pixels run alongside uncleaned legacy `asyncLoad()` ScriptTags.
- **88% (44 / 50) already serve a live non-HTML `/llms.txt` file** (largely powered by Shopify's native Shop skill / WebMCP agent instructions), and **82% (41 / 50) expose `/products.json`** publicly.

---

## Risk-Tier Breakdown (n = 50 Verified Live Shopify Stores)

| ScriptTag Risk Level | Score Range | Stores | Share |
| --- | --- | ---: | ---: |
| **High Risk** | 55–100 | 21 | 42.0% |
| **Medium Risk** | 25–54 | 20 | 40.0% |
| **Low Risk** | 0–24 | 9 | 18.0% |
| **Total** | **0–100** | **50** | **100.0%** |

### Vertical Distribution

| Store Category | Stores |
| --- | ---: |
| Apparel & Footwear | 11 |
| Food & Beverage | 10 |
| Beauty & Personal Care | 9 |
| Home & Kitchen | 8 |
| Accessories & Gear | 6 |
| Outdoor & Lifestyle | 3 |
| Tech & Accessories | 3 |

---

## Top 10 Highest-Exposure Storefronts (Live Dec 26, 2026)

| Brand | Domain | Category | `asyncLoad()` Scripts | Legacy Checkout Ref | Web Pixels Mgr | Apps | Pixels | Risk Score | Level |
| --- | --- | --- | ---: | --- | --- | ---: | ---: | ---: | --- |
| Liquid Death | `liquiddeath.com` | Food & Beverage | 12 | No | Yes | 8 | 0 | 85 | high |
| HexClad | `hexclad.com` | Home & Kitchen | 11 | No | No | 5 | 1 | 85 | high |
| MUDWTR | `mudwtr.com` | Food & Beverage | 11 | No | Yes | 8 | 2 | 85 | high |
| Alo Yoga | `www.aloyoga.com` | Apparel & Footwear | 10 | No | Yes | 4 | 3 | 85 | high |
| Béis Travel | `beistravel.com` | Accessories & Gear | 10 | No | Yes | 11 | 1 | 85 | high |
| Magic Spoon | `magicspoon.com` | Food & Beverage | 10 | No | Yes | 9 | 1 | 85 | high |
| Princess Polly | `us.princesspolly.com` | Apparel & Footwear | 9 | Yes | Yes | 7 | 7 | 85 | high |
| Kylie Cosmetics | `kyliecosmetics.com` | Beauty & Personal Care | 6 | Yes | Yes | 12 | 1 | 85 | high |
| Rhode | `www.rhodeskin.com` | Beauty & Personal Care | 6 | Yes | Yes | 8 | 3 | 85 | high |
| True Classic | `www.trueclassictees.com` | Apparel & Footwear | 12 | No | Yes | 7 | 1 | 80 | high |

---

## Most Frequent `asyncLoad()` ScriptTag Injection Hosts

| Injected Script Host | Stores (n = 50) |
| --- | ---: |
| `cdn.shopify.com` | 23 |
| `cdn.attn.tv` (Attentive) | 11 |
| `crossborder-integration.global-e.com` (Global-e) | 9 |
| `dr4qe3ddw9y32.cloudfront.net` | 8 |
| `static.rechargecdn.com` (Recharge) | 8 |
| `backinstock.useamp.com` (Back in Stock) | 7 |
| `services.nofraud.com` (NoFraud) | 7 |
| `cdn-loyalty.yotpo.com` (Yotpo Loyalty) | 6 |
| `static.klaviyo.com` (Klaviyo) | 6 |
| `beacon.riskified.com` (Riskified) | 5 |
| `config.gorgias.chat` (Gorgias) | 5 |
| `shopify-extension.getredo.com` (Redo) | 5 |

---

## Top Detected Shopify Apps & Marketing Pixels

| Top Detected Apps | Stores | Top Detected Pixels | Stores |
| --- | ---: | --- | ---: |
| Shop Pay | 47 | Google Ads | 20 |
| Klaviyo | 29 | Google Tag Manager | 17 |
| Yotpo | 22 | GA4 / gtag | 11 |
| Elevar | 15 | Microsoft Clarity | 7 |
| OneTrust | 14 | Microsoft UET | 4 |
| Attentive | 11 | Snap Pixel | 3 |
| Global-e | 11 | TikTok Pixel | 3 |
| Gorgias | 11 | Criteo | 1 |
| Bazaarvoice / Okendo / Rebuy / Recharge | 10 each | FullStory / Meta Pixel | 1 each |

*(Note: Direct HTML pixel counts reflect tags visible in initial server-rendered HTML; many stores fire Meta, TikTok, and Pinterest pixels inside Shopify Web Pixels Manager sandboxes or GTM containers rather than raw homepage markup.)*

---

## Methodology & Deterministic Scoring

1. **Live Verification:** Every storefront was fetched over live HTTPS on **2026-12-26** with redirect following and verified as Shopify via response headers (`x-shopid`, `x-shopify-stage`, `powered-by`) or live HTML markers (`cdn.shopify.com`, `Shopify.shop`, `Shopify.theme`). Non-Shopify or unreachable domains were excluded.
2. **ScriptTag Extraction:** Parsed `function asyncLoad() { var urls = [...] }` directly from each store's live HTML to count injected ScriptTag URLs and extract unique hostnames.
3. **Deterministic Risk Score (0–100):**
   - `asyncLoad()` script count: `0` = 0 pts, `1–2` = 25 pts, `3–5` = 45 pts, `6–9` = 65 pts, `10+` = 80 pts
   - Explicit legacy checkout reference (`Shopify.checkout`, `checkout.liquid`, `additional_scripts`): `+15 pts`
   - Legacy third-party conversion/marketing vendor inside `asyncLoad()` hosts: `+5 pts`
   - Capped at 100. Tiers: **Low** (0–24), **Medium** (25–54), **High** (55–100).
4. **Catalog & AI-Readiness Checks:** Live `GET /products.json?limit=50` for public catalog pricing and `GET /llms.txt` with a strict non-HTML soft-404 guard.

---

## Run This Audit on Any Shopify Store (Zoid Software)

- **Apify Store** (`zoid-shopify-store-intel` — 85+ apps, 14 pixels, ScriptTag risk audit): https://apify.com/zoidsoftware
- **RapidAPI Org Hub** (Shopify Store & Product Catalog Scraper — free tier + monthly plans): https://rapidapi.com/organization/zoidsoftware
- **Agensi** (free $0-install Shopify 2027 ScriptTag Auditor skill): https://www.agensi.io/creators/zoidsoftware
- **Zoid Discovery Hub** (OpenAPI specs, MCP manifest, n8n templates): https://zoid-discovery-hub.zoid-software.workers.dev/
