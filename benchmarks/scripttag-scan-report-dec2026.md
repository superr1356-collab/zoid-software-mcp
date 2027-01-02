# Legacy script tags on Shopify stores: results from a 13-domain check

On December 24, 2026, Zoid Software checked 13 public domains showcased by agencies. Ten were live Shopify stores, and eight of those ten were flagged for legacy script tags. Zoid first published the aggregate finding on X on December 27, 2026.

## What was checked and how

The check was a live run of Zoid Shopify Store Intel (`zoidsoftware/zoid-shopify-store-intel`) across the 13 public domains. The audit identified legacy script tags through scripts injected by `asyncLoad()`, and recorded the number of such scripts for each flagged store.

The audit record does not state which pages were checked, how the tool confirmed that a domain was a live Shopify store, or what the individual scripts did. It also does not explain how its risk scores were calculated. Stores are anonymized below.

## Results

| Store | Legacy `asyncLoad()` scripts recorded |
|---|---|
| Store A | 5 |
| Store B | 4 |
| Store C | 4 |
| Store D | 3 |
| Store E | 4 |
| Store F | 1 |
| Store G | 1 |
| Store H | 2 |
| Store I | Not itemized |
| Store J | Not itemized |

The eight flagged stores had between one and five `asyncLoad()` scripts each, for a total of 24. The audit rated two of them high risk and six medium risk.

The audit counted ten live Shopify stores in total. It lists individual results only for the eight flagged stores, which were the ones rated medium or high risk. It does not list results for the other two live Shopify stores or the remaining three domains.

## Why legacy script tags matter

A script tag lets an app load JavaScript on a storefront without changing theme code. Shopify notes that script tags do not appear in the theme editor, which makes them harder for merchants to find and control. [Shopify's deprecation announcement](https://shopify.dev/changelog/online-store-script-tags-deprecation) sets two dates:

- **October 1, 2026:** Creating or updating storefront script tags began returning errors. Existing script tags continue to run until the next deadline.
- **March 1, 2027:** Shopify stops injecting script tags into storefronts. Features that depend on those scripts will stop working.

Shopify recommends app embed blocks as replacements, or web pixels for scripts that only collect analytics or conversion data.

Checkout and order pages changed earlier. Starting August 13, 2024, `checkout.liquid` customizations stopped working on Shopify Plus information, shipping, and payment pages ([Shopify changelog](https://changelog.shopify.com/posts/the-checkout-liquid-theme-file-is-being-deprecated)). Script tags on the Order status page ended on August 28, 2025 for Plus stores and on August 26, 2026 for all other stores ([Shopify's Order status timeline](https://shopify.dev/docs/apps/build/online-store/script-tag-deprecation/order-status)). This check did not record results for checkout or order pages.

## How to check your own store for free

1. Open your public storefront in a desktop browser, right-click, and choose **View page source**.
2. Search the page source for `asyncLoad` and look for a list similar to `var urls = [...]`. Note the script addresses in that list, then check a few other pages, such as a product page.
3. Review your installed apps in Shopify admin and compare them with those addresses. Some addresses are served through Shopify and may not identify the app directly.
4. In Shopify admin, go to **Online Store > Themes > Customize** and open **App embeds** to see which embed blocks are enabled on your published theme. Legacy script tags will not appear in this list.
5. If you find a script you cannot identify, ask your developer to inspect it or check with the relevant app developer about its replacement. Verify that the replacement is enabled before removing anything.

## Limitations

This is a small sample taken from agency showcase sites, which may not be representative of Shopify stores generally. The record does not say why these 13 domains were selected. The results are a point-in-time snapshot from December 24, 2026; stores may have changed since then. The findings are based on Zoid's own audit summary, and individual results for five of the 13 domains are not itemized. The audit did not record what each script did or whether an alternative replacement was already running.

## About Zoid Software

Zoid Software builds tools for checking websites and Shopify stores. Zoid Payment Guard has been submitted to the Shopify App Store. Find Zoid Software's tools on the [RapidAPI](https://rapidapi.com/organization/zoidsoftware) free tier (and [Apify](https://apify.com/zoidsoftware) pay-per-run). More context is available in Zoid's operational case study: https://github.com/superr1356-collab/zoid-software-mcp/blob/main/case-studies/zoid-operational-case-study-jan2027.md
