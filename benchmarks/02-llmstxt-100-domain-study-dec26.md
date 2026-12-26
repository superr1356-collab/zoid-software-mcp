# 100-Domain `llms.txt` & AI-Crawler Readiness Mini-Study

**Scan Date:** December 26, 2026 (UTC / EST)  
**Sample Size:** Exactly 100 verified reachable live domains (20 per vertical across 5 industry segments, filtered from 135 seeded domains)  
**Dataset CSV:** `02-llmstxt-100-domain-study-dec26.csv`  
**Prepared for JV Partners:** SEOFOMO, Create With  
**Publisher:** Zoid Software (`@ZoidHQ`)

---

## Executive Headline Findings

- **55% (55 / 100) of top domains now serve a valid, non-HTML `/llms.txt` file**, and **27% (27 / 100) also serve `/llms-full.txt`** — confirming rapid mainstream adoption across technical, SaaS, fintech, and Shopify-powered e-commerce sites by late 2026.
- **Massive vertical divide:** **AI & Developer Tools lead at 80% (16 / 20)**, followed by **B2B SaaS & Cloud at 65% (13 / 20)**, **Fintech & Payments at 60% (12 / 20)**, and **E-Commerce & DTC Retail at 55% (11 / 20)** — while **Media, News & Publishing trails at just 15% (3 / 20)**.
- **Media blocks AI crawlers instead of curating for them:** **80% (16 / 20) of Media & Publishing domains explicitly block at least one major AI crawler** in `robots.txt`, compared to **23% (23 / 100)** overall and **0% (0 / 20)** in our E-Commerce & DTC Retail cohort.
- **5 domains publish `/llms.txt` while simultaneously blocking at least one AI crawler** in `robots.txt`, signaling a nuanced "curated access over open scraping" posture.
- **92% (92 / 100) serve an accessible XML sitemap**, and **97% (97 / 100) serve a valid `robots.txt`**.

---

## Adoption & AI-Crawler Blocking by Vertical (n = 20 per Segment)

| Vertical Segment | Domains | Valid `/llms.txt` | Valid `/llms-full.txt` | Blocking >=1 AI Bot | Accessible XML Sitemap |
| --- | ---: | ---: | ---: | ---: | ---: |
| **AI & Developer Tools** | 20 | 16 (80%) | 9 (45%) | 1 (5%) | 20 (100%) |
| **B2B SaaS & Cloud** | 20 | 13 (65%) | 3 (15%) | 5 (25%) | 20 (100%) |
| **Fintech & Payments** | 20 | 12 (60%) | 3 (15%) | 1 (5%) | 17 (85%) |
| **E-Commerce & DTC Retail** | 20 | 11 (55%) | 11 (55%) | 0 (0%) | 17 (85%) |
| **Media, News & Publishing** | 20 | 3 (15%) | 1 (5%) | 16 (80%) | 18 (90%) |
| **Total** | **100** | **55 (55%)** | **27 (27%)** | **23 (23%)** | **92 (92%)** |

---

## `robots.txt` Explicit AI Crawler Block Rates (n = 100 Domains)

| AI Crawler User-Agent | Explicitly Blocked (`Disallow: /`) | Share |
| --- | ---: | ---: |
| `Bytespider` | 20 | 20% |
| `CCBot` (Common Crawl) | 19 | 19% |
| `ClaudeBot` (Anthropic) | 18 | 18% |
| `Applebot-Extended` | 16 | 16% |
| `GPTBot` (OpenAI Training) | 14 | 14% |
| `PerplexityBot` | 14 | 14% |
| `Google-Extended` | 9 | 9% |
| `OAI-SearchBot` (OpenAI Search) | 8 | 8% |

*Key takeaway for SEOs:* Publishers are nearly **2x more likely to block `GPTBot` (14%) than `OAI-SearchBot` (8%)**, reflecting deliberate separation between model-training opt-outs and AI search citation eligibility.

---

## Top 10 Largest Live `/llms.txt` Implementations (by Byte Size)

| Domain | Vertical Segment | `/llms.txt` Size (Bytes) | Extracted Links | Has `/llms-full.txt` |
| --- | --- | ---: | ---: | --- |
| `plaid.com` | Fintech & Payments | 366,810 | 1,481 | No |
| `www.dropbox.com` | B2B SaaS & Cloud | 280,618 | 1,090 | No |
| `www.brex.com` | Fintech & Payments | 260,115 | 1,216 | Yes |
| `docs.anthropic.com` | AI & Developer Tools | 162,593 | 1,358 | Yes |
| `cursor.com` | AI & Developer Tools | 75,786 | 631 | No |
| `stripe.com` | AI & Developer Tools | 69,815 | 307 | No |
| `slack.com` | B2B SaaS & Cloud | 40,672 | 165 | No |
| `render.com` | AI & Developer Tools | 35,940 | 317 | Yes |
| `www.hubspot.com` | B2B SaaS & Cloud | 35,564 | 232 | No |
| `www.paypal.com` | Fintech & Payments | 34,075 | 167 | No |

---

## Methodology & Soft-404 Guardrails

1. **Live Reachability Filter:** 135 public domains across 5 verticals were queried live on **2026-12-26**; 123 returned live reachable responses, and exactly **20 per vertical (100 total)** were retained in alphabetical order per segment.
2. **Strict Non-HTML Soft-404 Guard:** A domain is counted as `has_llms_txt = true` or `has_llms_full_txt = true` **only** when HTTP status is `200`, `Content-Type` is not `text/html` / `application/xhtml`, body length exceeds 20 characters, and the payload does not begin with HTML tags (`<!doctype html>`, `<html>`) or "404 Not Found" boilerplate.
3. **`robots.txt` Rule Parsing:** Parsed real `User-agent` directive blocks from live `GET /robots.txt` responses for all 8 AI crawlers, classifying each bot as `blocked` (`Disallow: /` or `Disallow: /*` without overriding `Allow: /`), `allowed`, or `not_mentioned`.
4. **XML Sitemap Verification:** Checked the first `Sitemap:` URL declared in `robots.txt` (falling back to `/sitemap.xml`) for an HTTP 200 non-HTML payload.

---

## Audit Any Domain for `llms.txt` & AI Search Readiness (Zoid Software)

- **Apify Store** (`zoid-sitemap-seo-auditor` — `llms.txt` checker & technical SEO sitemap auditor): https://apify.com/zoidsoftware
- **RapidAPI Org Hub** (AI Search, `llms.txt` & Technical SEO Auditor API — free tier + monthly plans): https://rapidapi.com/organization/zoidsoftware
- **Zoid Discovery Hub** (OpenAPI specs, MCP manifest, n8n templates): https://zoid-discovery-hub.zoid-software.workers.dev/
- **Agensi** (free Zoid Software skills): https://www.agensi.io/creators/zoidsoftware
