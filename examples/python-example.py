"""Zoid Software: Python examples (standard library only).

Set RAPIDAPI_KEY and APIFY_TOKEN in your environment before running.
"""
import json
import os
import urllib.error
import urllib.request


def post_json(url, body, headers):
    data = json.dumps(body).encode("utf-8")
    req = urllib.request.Request(url, data=data, method="POST")
    req.add_header("Content-Type", "application/json")
    for k, v in headers.items():
        req.add_header(k, v)
    try:
        with urllib.request.urlopen(req, timeout=120) as resp:
            return json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as err:
        raise SystemExit(f"{url} -> HTTP {err.code}: {err.read().decode('utf-8', 'replace')}")


def rapid_post(host, path, body, key):
    return post_json(
        f"https://{host}{path}",
        body,
        {"X-RapidAPI-Key": key, "X-RapidAPI-Host": host},
    )


def apify_run_sync(actor, run_input, token):
    return post_json(
        f"https://api.apify.com/v2/acts/{actor}/run-sync-get-dataset-items",
        run_input,
        {"Authorization": f"Bearer {token}"},
    )


def main():
    rapid_key = os.environ.get("RAPIDAPI_KEY")
    apify_token = os.environ.get("APIFY_TOKEN")

    if rapid_key:
        store = rapid_post(
            "shopify-store-and-product-catalog-analyzer.p.rapidapi.com",
            "/v1/shopify-store",
            {"domain": "allbirds.com", "maxSampleProducts": 10},
            rapid_key,
        )
        print("shopify-store:", json.dumps(store)[:400])

        sub = rapid_post(
            "substack-newsletter-rss-atom-feed-intelligence-api.p.rapidapi.com",
            "/v1/substack",
            {"publication": "https://www.lennysnewsletter.com", "limit": 5},
            rapid_key,
        )
        print("substack:", sub.get("publication", {}).get("name"), len(sub.get("posts", [])))
    else:
        print("RAPIDAPI_KEY not set; skipping RapidAPI examples.")

    if apify_token:
        items = apify_run_sync(
            "zoidsoftware~zoid-email-mx-verifier",
            {"emails": ["hello@shopify.com", "support@stripe.com", "test@mailinator.com"], "concurrency": 12},
            apify_token,
        )
        for item in items:
            print(item.get("email"), item.get("status"), item.get("deliverabilityScore"))
    else:
        print("APIFY_TOKEN not set; skipping Apify example.")


if __name__ == "__main__":
    main()
