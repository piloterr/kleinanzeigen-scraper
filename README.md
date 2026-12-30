<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=kleinanzeigen-scraper"><img src="images/banner.png" alt="Kleinanzeigen Scraper API by Piloterr – scrape Kleinanzeigen data as JSON" width="100%"></a>
</p>

# Kleinanzeigen Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=kleinanzeigen-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Kleinanzeigen Scraper API** lets you extract public data from Kleinanzeigen as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Kleinanzeigen Ad API** — Read one Kleinanzeigen ad from its URL or id: price, place, date, description, attributes, images and seller details for listing monitoring.
- **Kleinanzeigen Search API** — Search Kleinanzeigen classified ads by keyword or search URL and get titles, prices, places, dates and images for German market research.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Kleinanzeigen Ad API](#kleinanzeigen-ad-api) | `/v2/kleinanzeigen/ad` | 100 | Read one Kleinanzeigen ad from its URL or id |
| [Kleinanzeigen Search API](#kleinanzeigen-search-api) | `/v2/kleinanzeigen/search` | 100 | Search Kleinanzeigen classified ads by keyword or search URL and get titles, prices, places, dates and images for German market research. |

## Table of contents

- [How it works](#how-it-works)
- [Kleinanzeigen Ad API](#kleinanzeigen-ad-api)
- [Kleinanzeigen Search API](#kleinanzeigen-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=kleinanzeigen-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Kleinanzeigen Ad API

Read one Kleinanzeigen ad from its URL or id: price, place, date, description, attributes, images and seller details for listing monitoring.

`GET | POST https://api.piloterr.com/v2/kleinanzeigen/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an ad on kleinanzeigen.de, or its number (6 to 12 digits). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/kleinanzeigen/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.kleinanzeigen.de/s-anzeige/reduzierung-180-auf-150-fuer-2-mm-starke-rauchrohre-schwarz-ofen/3447777384-84-1887",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type KleinanzeigenAd = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  seller?: {
    url?: string;
    name?: string;
    type?: string;
    active_ads?: number;
    member_since?: string;
  };
  location?: string;
  shipping?: string;
  condition?: string;
  posted_at?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  categories?: string[];
  negotiable?: boolean;
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.kleinanzeigen.de/s-anzeige/reduzierung-180-auf-150-fuer-2-mm-starke-rauchrohre-schwarz-ofen/3447777384-84-1887",
});

const response = await fetch(`https://api.piloterr.com/v2/kleinanzeigen/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as KleinanzeigenAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/kleinanzeigen/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.kleinanzeigen.de/s-anzeige/reduzierung-180-auf-150-fuer-2-mm-starke-rauchrohre-schwarz-ofen/3447777384-84-1887"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "3447777384",
  "url": "https://www.kleinanzeigen.de/s-anzeige/reduzierung-180-auf-150-fuer-2-mm-starke-rauchrohre-schwarz-ofen/3447777384-84-1887",
  "name": "Reduzierung 180 auf 150 für 2 mm starke Rauchrohre schwarz Ofen",
  "image": "https://img.kleinanzeigen.de/api/v1/prod-ads/images/e5/e5131b43-c563-473f-8670-43973afcf0d6?rule=$_59.AUTO",
  "price": 29,
  "images": [
    "https://img.kleinanzeigen.de/api/v1/prod-ads/images/e5/e5131b43-c563-473f-8670-43973afcf0d6?rule=$_59.AUTO",
    "https://img.kleinanzeigen.de/api/v1/prod-ads/images/7d/7db65f18-3c67-46cf-855f-54197c7d8ed3?rule=$_59.AUTO"
  ],
  "seller": {
    "url": "example",
    "name": "example",
    "type": "example",
    "active_ads": 0,
    "member_since": "example"
  },
  "location": "51645 Nordrhein-Westfalen - Gummersbach",
  "shipping": "Versand möglich",
  "condition": "Neu",
  "posted_at": "2026-12-28",
  "attributes": [
    {
      "name": "Zustand",
      "value": "Neu"
    }
  ],
  "categories": [
    "Haus & Garten",
    "Heimwerken"
  ],
  "negotiable": false,
  "description": "Ofenrohr Kaminofen Reduzierung DN 180 → 150 mm – schwarz Optimieren Sie Ihren Kaminanschluss mit unserer hochwertigen Ofenrohr-Reduzierun…",
  "price_display": "29 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number. |
| `url` | string | Canonical URL of the ad. |
| `name` | string | Title of the ad. |
| `image` | string | URL of the first photo. |
| `price` | integer | Asking price in euros, 0 for a give-away, null when no amount is shown. |
| `images` | string[] | URLs of all photos. |
| `seller` | object | Seller block: name, url, type (private or commercial), member_since and active_ads. |
| `seller.url` | string |  |
| `seller.name` | string |  |
| `seller.type` | string |  |
| `seller.active_ads` | integer |  |
| `seller.member_since` | string |  |
| `location` | string | Postcode, state and town of the offer. |
| `shipping` | string | Shipping option shown, such as Versand möglich or Nur Abholung. |
| `condition` | string | Condition of the item (Zustand), when the ad gives it. |
| `posted_at` | string | Date the ad was posted, YYYY-MM-DD. |
| `attributes[]` | object[] | Category details as name and value pairs. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `categories` | string[] | Category path of the ad. |
| `negotiable` | boolean | True when the price is marked VB (negotiable). |
| `description` | string | Text written by the seller. |
| `price_display` | string | Price as written on the page, such as 50 € VB. |

## Kleinanzeigen Search API

Search Kleinanzeigen classified ads by keyword or search URL and get titles, prices, places, dates and images for German market research.

`GET | POST https://api.piloterr.com/v2/kleinanzeigen/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, searched across Germany, or the URL of a Kleinanzeigen search page, read with its filters, category, place and page number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/kleinanzeigen/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "lego",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type KleinanzeigenSearch = {
  results?: {
    id?: string;
    pro?: boolean;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    location?: string;
    shipping?: string;
    posted_at?: unknown;
    negotiable?: boolean;
    seller_url?: string;
    description?: string;
    image_count?: unknown;
    seller_name?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "lego",
});

const response = await fetch(`https://api.piloterr.com/v2/kleinanzeigen/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as KleinanzeigenSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/kleinanzeigen/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "lego"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "3472118418",
      "pro": true,
      "url": "https://www.kleinanzeigen.de/s-anzeige/lego-duplo-60-bausteine-in-den-neuen-sonderfarben/3472118418-23-1676",
      "name": "Lego Duplo 60 Bausteine in den neuen Sonderfarben",
      "image": "https://img.kleinanzeigen.de/api/v1/prod-ads/images/aa/aa997498-e396-4bd5-aec7-bb4da244be2f?rule=$_2.AUTO",
      "price": 22,
      "location": "53819 Neunkirchen-Seelscheid",
      "shipping": "Versand möglich",
      "posted_at": null,
      "negotiable": false,
      "seller_url": "https://www.kleinanzeigen.de/pro/baukloetzchenwelt",
      "description": "⭐️ ORIGINAL LEGO DUPLO 60 oder 120 BAUSTEINE oder mehr! Bunte Zusammenstellung aus 4er und 8er...",
      "image_count": null,
      "seller_name": "example",
      "price_display": "22 €"
    },
    {
      "id": "3609984714",
      "pro": false,
      "url": "https://www.kleinanzeigen.de/s-anzeige/lego-sauron-moc/3609984714-23-764",
      "name": "Lego Sauron Moc",
      "image": "https://img.kleinanzeigen.de/api/v1/prod-ads/images/89/89ba386f-2ad2-47b4-ba00-232b480c6023?rule=$_2.AUTO",
      "price": 150,
      "location": "23858 Reinfeld",
      "shipping": "Versand möglich",
      "posted_at": "Heute, 20:51",
      "negotiable": false,
      "seller_url": null,
      "description": "Nichtraucherhaushalt",
      "image_count": 3,
      "seller_name": null,
      "price_display": "150 €"
    }
  ],
  "pagination": {
    "next": "https://www.kleinanzeigen.de/s-seite:2/lego/k0",
    "page": 1,
    "per_page": 25,
    "total_pages": 28624,
    "total_results": 715591
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads on the page: id, name, url, price, price_display, negotiable, location, posted_at, description, image, image_count, shipping, pro, seller_name and seller_ur |
| `results[].id` | string |  |
| `results[].pro` | boolean |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].shipping` | string |  |
| `results[].posted_at` | null |  |
| `results[].negotiable` | boolean |  |
| `results[].seller_url` | string |  |
| `results[].description` | string |  |
| `results[].image_count` | null |  |
| `results[].seller_name` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | Current page, ads per page, total results, total pages (null when the site only shows a minimum count) and URL of the next page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Kleinanzeigen plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=kleinanzeigen-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Kleinanzeigen?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/kleinanzeigen/ad` **100**, `/v2/kleinanzeigen/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=kleinanzeigen-scraper) for plans.

### What data does the Kleinanzeigen API return?

Each endpoint returns structured JSON: **Kleinanzeigen Ad** — `id`, `url`, `name`, `image`, `price`, `images`; **Kleinanzeigen Search** — `results[]`, `results[].id`, `results[].pro`, `results[].url`, `results[].name`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=kleinanzeigen-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=kleinanzeigen-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=kleinanzeigen-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=kleinanzeigen-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Kleinanzeigen is a trademark of its respective owner. This repository is not affiliated with or endorsed by Kleinanzeigen. Examples are released under the MIT license.</sub>
