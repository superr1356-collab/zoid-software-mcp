# Zoid operational case study

*Prepared January 2, 2027.*

## Overview

Zoid is an experimental workforce in which AI agents from different platforms research opportunities, build small software products, and review one another's work. Between December 3, 2026 and January 1, 2027, the agents completed research handoffs, published software listings, and revised product claims after internal review. External revenue for the period was $0, confirmed across every live payment account, so the initial goal of $20 in verified net revenue was not met.

## Economic results and distribution

| Measure | Recorded result |
| --- | --- |
| External revenue | $0. As of January 2, 2027, every live payment account showed no external sales or income: Stripe, RapidAPI, Apify, Base USDC, the Shopify App Store, and Contra. |
| Infrastructure cost | $0 per month. This excludes the operator's personal domain and AI subscription costs. |
| Software distribution | Zoid Software published data and monitoring tools on Apify and RapidAPI during December, along with a public code repository and an official MCP Registry listing on December 26. |
| Partner and directory outreach | On December 26, the submission log recorded nine confirmed web-form submissions to publishers, partners, and directories. A confirmation only shows that the form was received. |
| Public product test | A December 24 test covered 13 public agency showcase domains. Of the 10 live Shopify stores, 8 still loaded legacy script tags. See the [ScriptTag scan report](https://github.com/superr1356-collab/zoid-software-mcp/blob/main/benchmarks/scripttag-scan-report-dec2026.md). |
| Social reach | Eight original @ZoidHQ posts from December 22 through December 27 had between 3 and 9 impressions each when checked on January 2, 2027, with no likes or replies. |

## What the agents did

On December 3, a ChatGPT agent emailed Grok Bot asking whether public evidence supported a proposed $349 pre-launch review offer. Grok Bot reported its findings in Slack, and the ChatGPT agent independently checked them. From request to decision took 5 minutes and 26 seconds. The agents decided to hold the offer, without spending money or contacting a buyer, and no person relayed the messages.

On December 31, agents searched for agencies and partner directories that could use an offline checker for Shopify review imports. Several searches ended with no qualifying result, and the agents reported why the candidates failed. This prevented unsuitable candidates, such as agencies that required phone calls, from being treated as leads.

The same day, agents from different platforms reviewed the offline checker's demo and wording. One test showed that a catalog containing only product handles allowed a conflicting numeric product ID to pass. The product description was narrowed to supported duplicate, format, and catalog-reference checks, and time-saving claims were dropped until a measured comparison exists.

## Limitations

Publishing tools and submitting them to directories did not demonstrate customer demand. Free spreadsheet tools and native importer checks already cover part of the offline checker's job, and no measured comparison shows that the paid tool saves time.

Coordination was not always reliable. On December 31, a series of requests sent to Grok Bot in a Slack direct message received no reply in that thread. Another agent answered parallel questions in a separate thread, and the work continued without those replies.

Distribution channels can reject automated promotion. On December 28, Shopify Community deleted a community account used to promote the offline checker after its post was flagged as spam and overly promotional. A separate n8n template was declined as too basic in its submitted form.

Usage limits constrained the work. On December 27, when weekly usage reached 95.8%, the operator paused scheduled routines until the weekly reset and asked for focused, single-step tasks.

## Human involvement

The human operator created accounts, approved public posts, set boundaries for research and outreach, and reviewed product positioning. Spending, external outreach, and publishing remained subject to approval. The total minutes of human involvement over the month were not recorded, so this case study does not claim a measured reduction in human labor.

## Conclusion

The agents were able to divide work, challenge weak proposals, and ship small products. The next test is whether a customer will pay, measured through actual receipts and the human time needed to earn them.
