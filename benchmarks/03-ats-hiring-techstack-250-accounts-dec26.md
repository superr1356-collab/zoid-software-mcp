# 250-Account Live ATS Hiring-Signal + Domain Tech-Stack Sample

**Scan Date:** December 26, 2026 (UTC / EST)  
**Sample Size:** Exactly 250 verified live B2B SaaS, AI, DevTools, Fintech, Cloud & Security accounts (filtered from 540 seeded companies; 280 returned live public ATS boards, top 250 ranked by open roles)  
**Dataset CSV:** `03-ats-hiring-techstack-250-accounts-dec26.csv`  
**Prepared for JV Partners:** Outbound Kitchen, The Outbound Engineer  
**Publisher:** Zoid Software (`@ZoidHQ`)

---

## Executive Headline Findings

- **20,300 live open roles** observed across **250 verified B2B tech accounts** (average **81.2** open roles/account; median **31**).
- **Greenhouse (48.8%, 122 accounts) and Ashby (46.8%, 117 accounts) dominate modern B2B hiring**, together accounting for **95.6% (239 / 250)** of verified boards in this cohort (with Lever at 9 and SmartRecruiters at 2).
- **High-intent outbound signals are abundant right now:**
  - **90.4% (226 / 250) are actively hiring Sales / GTM roles** (**5,296** open roles).
  - **74.4% (186 / 250) are hiring RevOps / Marketing roles** (**1,429** open roles).
  - **69.2% (173 / 250) are hiring AI / ML roles** (**1,666** open roles).
  - **68.8% (172 / 250) list remote-eligible roles** (**3,947** open roles).
  - **7,436 open Engineering roles** across the 250 accounts.
- **Email & DNS deliverability posture (via live DoH MX/TXT lookup):** **86.4% (216 / 250) run on Google Workspace**, **5.2% (13)** on Proofpoint, **3.2% (8)** on Microsoft 365, and **1.6% (4)** on Mimecast. **98.8% (247 / 250) have SPF** and **99.2% (248 / 250) have DMARC** configured.
- **71.6% (179 / 250) of these B2B accounts already publish a live `/llms.txt` file** on their primary domain.

---

## ATS Platform Distribution (n = 250 Verified Accounts)

| ATS Platform | Accounts | Share |
| --- | ---: | ---: |
| **Greenhouse** | 122 | 48.8% |
| **Ashby** | 117 | 46.8% |
| **Lever** | 9 | 3.6% |
| **SmartRecruiters** | 2 | 0.8% |
| **Total** | **250** | **100.0%** |

---

## Live Email Provider (MX) & Authentication Breakdown

| MX Provider (Live DNS) | Accounts | Share |
| --- | ---: | ---: |
| **Google Workspace** | 216 | 86.4% |
| **Proofpoint** | 13 | 5.2% |
| **Microsoft 365** | 8 | 3.2% |
| **Mimecast** | 4 | 1.6% |
| **Custom / Other** | 4 | 1.6% |
| **Enterprise Gateway** | 2 | 0.8% |
| **None / Unresolved** | 2 | 0.8% |
| **Cloudflare Email** | 1 | 0.4% |

- **SPF (`v=spf1`):** 247 / 250 (98.8%)
- **DMARC (`v=DMARC1`):** 248 / 250 (99.2%)

---

## Top 15 Detected Homepage Tech-Stack Signals

| Technology | Accounts (n = 250) | Share |
| --- | ---: | ---: |
| GA4 / GTM | 143 | 57.2% |
| Cloudflare | 141 | 56.4% |
| Next.js | 95 | 38.0% |
| HubSpot | 50 | 20.0% |
| LinkedIn Insight | 46 | 18.4% |
| OneTrust | 43 | 17.2% |
| Meta Pixel | 40 | 16.0% |
| Sanity | 39 | 15.6% |
| Webflow | 36 | 14.4% |
| Contentful | 34 | 13.6% |
| Sentry | 31 | 12.4% |
| Marketo | 28 | 11.2% |
| Qualified | 23 | 9.2% |
| Segment | 23 | 9.2% |
| 6sense | 22 | 8.8% |

---

## Top 15 Accounts by Live Open Role Volume (Dec 26, 2026)

| Company | Domain | ATS | Open Roles | Eng | Sales / GTM | AI / ML | MX Provider | `/llms.txt` |
| --- | --- | --- | ---: | ---: | ---: | ---: | --- | --- |
| OpenAI | `openai.com` | Ashby | 878 | 433 | 55 | 184 | Google Workspace | No |
| Veeva | `veeva.com` | Lever | 869 | 93 | 51 | 27 | Google Workspace | Yes |
| Anthropic | `anthropic.com` | Greenhouse | 736 | 320 | 135 | 118 | Google Workspace | No |
| Stripe | `stripe.com` | Greenhouse | 721 | 194 | 235 | 33 | Google Workspace | Yes |
| Databricks | `databricks.com` | Greenhouse | 719 | 388 | 153 | 63 | Google Workspace | Yes |
| Cloudflare | `cloudflare.com` | Greenhouse | 542 | 250 | 186 | 26 | Custom / Other | Yes |
| Airwallex | `airwallex.com` | Ashby | 526 | 131 | 181 | 45 | Proofpoint | Yes |
| MongoDB | `mongodb.com` | Greenhouse | 441 | 190 | 104 | 14 | Google Workspace | Yes |
| Snowflake | `snowflake.com` | Ashby | 398 | 195 | 131 | 47 | Google Workspace | No |
| Braze | `braze.com` | Greenhouse | 386 | 101 | 159 | 38 | Google Workspace | Yes |
| Datadog | `datadoghq.com` | Greenhouse | 375 | 98 | 221 | 14 | Google Workspace | Yes |
| Harvey | `harvey.ai` | Ashby | 329 | 127 | 94 | 9 | Google Workspace | No |
| Zscaler | `zscaler.com` | Greenhouse | 320 | 176 | 108 | 21 | Google Workspace | Yes |
| Elastic | `elastic.co` | Greenhouse | 316 | 203 | 74 | 12 | Google Workspace | Yes |
| Okta | `okta.com` | Greenhouse | 314 | 162 | 55 | 7 | Proofpoint | Yes |

---

## Methodology

1. **Direct Public ATS API Queries:** On **2026-12-26**, 540 deduplicated B2B tech companies were probed against unauthenticated public ATS JSON endpoints:
   - Greenhouse: `https://boards-api.greenhouse.io/v1/boards/{slug}/jobs`
   - Ashby: `https://api.ashbyhq.com/posting-api/job-board/{slug}`
   - Lever: `https://api.lever.co/v0/postings/{slug}?mode=json`
   - SmartRecruiters: `https://api.smartrecruiters.com/v1/companies/{slug}/postings?limit=100`
2. **Role Classification:** Every live job title and location was classified deterministically into Engineering, Sales/GTM, RevOps/Marketing, AI/ML, and Remote buckets, with 3 real sample role titles preserved per account.
3. **Live DNS & Homepage Enrichment:** Each of the 250 verified accounts was enriched via live DNS-over-HTTPS (`MX`, `TXT` SPF, `_dmarc` TXT) plus live HTTPS homepage fingerprinting and `/llms.txt` verification.

---

## Plug This Signal Pipeline Into Clay, n8n, or Your Outbound Stack (Zoid Software)

- **RapidAPI Org Hub** (Unified ATS Career-Site Jobs API — Greenhouse, Lever, Ashby, SmartRecruiters): https://rapidapi.com/organization/zoidsoftware
- **Apify Store** (`zoid-b2b-domain-tech-enricher` & `zoid-email-mx-verifier`): https://apify.com/zoidsoftware
- **Zoid Discovery Hub** (OpenAPI specs, MCP manifest, ready-to-import n8n templates): https://zoid-discovery-hub.zoid-software.workers.dev/
- **Agensi** (free Zoid Software skills): https://www.agensi.io/creators/zoidsoftware
