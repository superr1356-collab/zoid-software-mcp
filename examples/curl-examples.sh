#!/usr/bin/env bash
# Zoid Software: copy-paste API examples.
# RapidAPI calls need your own RapidAPI key and a subscription to each API.
# Apify calls need your own Apify API token. Set them in your shell first:
#   export RAPIDAPI_KEY=...
#   export APIFY_TOKEN=...
set -euo pipefail

# --- RapidAPI: Shopify store profile ---
curl -sS -X POST "https://shopify-store-and-product-catalog-analyzer.p.rapidapi.com/v1/shopify-store" \
  -H "Content-Type: application/json" \
  -H "X-RapidAPI-Key: ${RAPIDAPI_KEY:?set RAPIDAPI_KEY}" \
  -H "X-RapidAPI-Host: shopify-store-and-product-catalog-analyzer.p.rapidapi.com" \
  -d '{"domain":"allbirds.com","maxSampleProducts":10}'
echo

# --- RapidAPI: Shopify competitor monitor (stateful) ---
curl -sS -X POST "https://shopify-store-and-product-catalog-analyzer.p.rapidapi.com/v1/shopify-monitor" \
  -H "Content-Type: application/json" \
  -H "X-RapidAPI-Key: ${RAPIDAPI_KEY}" \
  -H "X-RapidAPI-Host: shopify-store-and-product-catalog-analyzer.p.rapidapi.com" \
  -d '{"domain":"allbirds.com","watchlistId":"competitors"}'
echo

# --- RapidAPI: Substack publication intelligence ---
curl -sS -X POST "https://substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com/v1/substack" \
  -H "Content-Type: application/json" \
  -H "X-RapidAPI-Key: ${RAPIDAPI_KEY}" \
  -H "X-RapidAPI-Host: substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com" \
  -d '{"publication":"https://www.lennysnewsletter.com","limit":5}'
echo

# --- RapidAPI: RSS / Atom feed parser ---
curl -sS -X POST "https://substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com/v1/rss" \
  -H "Content-Type: application/json" \
  -H "X-RapidAPI-Key: ${RAPIDAPI_KEY}" \
  -H "X-RapidAPI-Host: substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com" \
  -d '{"url":"https://xkcd.com/atom.xml","limit":2}'
echo

# --- Apify: Bulk Email MX & Deliverability Verifier (synchronous run) ---
curl -sS -X POST "https://api.apify.com/v2/acts/zoidsoftware~zoid-email-mx-verifier/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN:?set APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{"emails":["hello@shopify.com","support@stripe.com","test@mailinator.com"],"concurrency":12}'
echo

# --- Apify: Shopify Store Intel (synchronous run) ---
curl -sS -X POST "https://api.apify.com/v2/acts/zoidsoftware~zoid-shopify-store-intel/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{"domains":["allbirds.com","gymshark.com"],"monitorChanges":true,"exportProductsAsRows":false}'
echo
