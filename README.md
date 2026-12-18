<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Kleinanzeigen Scraper API by Piloterr – scrape Kleinanzeigen data as JSON" width="100%"></a>
</p>

# Kleinanzeigen Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Kleinanzeigen Scraper API** lets you extract public data from Kleinanzeigen as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Kleinanzeigen Ad API** — Read one Kleinanzeigen ad, including its price, location, date, description, images, and seller.
- **Kleinanzeigen Search API** — List Kleinanzeigen classifieds for a keyword or a search URL, with price, location, and the date the card shows.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Kleinanzeigen Ad API](#kleinanzeigen-ad-api) | `/v2/kleinanzeigen/ad` | 100 | Read one Kleinanzeigen ad, including its price, location, date, description, images, and seller. |
| [Kleinanzeigen Search API](#kleinanzeigen-search-api) | `/v2/kleinanzeigen/search` | 100 | List Kleinanzeigen classifieds for a keyword or a search URL, with price, location, and the date the card shows. |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Kleinanzeigen Ad API

Read one Kleinanzeigen ad, including its price, location, date, description, images, and seller.

`GET | POST https://api.piloterr.com/v2/kleinanzeigen/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Ad URL or numeric ad id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/kleinanzeigen/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.kleinanzeigen.de/s-anzeige/luftpumpe-minipumpe-fahrrad/3597539896-217-15395",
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
  "query": "https://www.kleinanzeigen.de/s-anzeige/luftpumpe-minipumpe-fahrrad/3597539896-217-15395",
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

{"query": "https://www.kleinanzeigen.de/s-anzeige/luftpumpe-minipumpe-fahrrad/3597539896-217-15395"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "3597539896",
  "url": "https://www.kleinanzeigen.de/s-anzeige/luftpumpe-minipumpe-fahrrad/3597539896-217-15395",
  "name": "Luftpumpe Minipumpe Fahrrad",
  "image": "https://img.kleinanzeigen.de/api/v1/prod-ads/images/a1/a1f49c27-9e42-42fe-a15b-6e6a554ea8ad?rule=$_59.AUTO",
  "price": 10,
  "images": [
    "https://img.kleinanzeigen.de/api/v1/prod-ads/images/a1/a1f49c27-9e42-42fe-a15b-6e6a554ea8ad?rule=$_59.AUTO",
    "https://img.kleinanzeigen.de/api/v1/prod-ads/images/c3/c397497f-fa2f-4a8e-ac2b-0cde9cbc8d9e?rule=$_59.AUTO"
  ],
  "seller": {
    "url": "example",
    "name": "example",
    "type": "example",
    "active_ads": 0,
    "member_since": "example"
  },
  "location": "04552 Sachsen - Borna",
  "shipping": "Nur Abholung",
  "condition": "Sehr Gut",
  "posted_at": "2026-12-12",
  "attributes": [
    {
      "name": "Art",
      "value": "Zubehör"
    },
    {
      "name": "Typ",
      "value": "Andere Fahrräder"
    }
  ],
  "categories": [
    "Auto, Rad & Boot",
    "Fahrräder & Zubehör"
  ],
  "negotiable": false,
  "description": "Fahrrad-Minipumpe\nVerstand möglich\nBin auch bei YouTube\nIch digitalisiere Hi8 Digital8 MiniDV Video8\nAuf jeden Windows PC Abspielbar. KEI…",
  "price_display": "10 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `seller` | object |  |
| `seller.url` | string |  |
| `seller.name` | string |  |
| `seller.type` | string |  |
| `seller.active_ads` | integer |  |
| `seller.member_since` | string |  |
| `location` | string |  |
| `shipping` | string |  |
| `condition` | string |  |
| `posted_at` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `categories` | string[] |  |
| `negotiable` | boolean |  |
| `description` | string |  |
| `price_display` | string |  |

## Kleinanzeigen Search API

List Kleinanzeigen classifieds for a keyword or a search URL, with price, location, and the date the card shows.

`GET | POST https://api.piloterr.com/v2/kleinanzeigen/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Kleinanzeigen search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/kleinanzeigen/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "fahrrad",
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
    posted_at?: string;
    negotiable?: boolean;
    description?: string;
    image_count?: number;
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
  "query": "fahrrad",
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

{"query": "fahrrad"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "3585121450",
      "pro": false,
      "url": "https://www.kleinanzeigen.de/s-anzeige/scool-faxe-24-zoll/3585121450-217-155",
      "name": "Scool Faxe 24 Zoll",
      "image": "https://img.kleinanzeigen.de/api/v1/prod-ads/images/f5/f51dd52f-1b5f-427d-8c16-d4445fe27002?rule=$_2.AUTO",
      "price": 200,
      "location": "18190 Sanitz",
      "posted_at": "Heute, 20:32",
      "negotiable": false,
      "description": "Das Fahrrad ist 2,5 Jahre alt und kostete 599€. Hat natürlich normale Gebrauchsspuren, wurde ja...",
      "image_count": 6,
      "price_display": "200 €"
    }
  ],
  "pagination": {
    "next": "https://www.kleinanzeigen.de/s-seite:2/fahrrad/k0",
    "page": 1,
    "per_page": 25,
    "total_pages": 29110,
    "total_results": 727728
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].pro` | boolean |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].negotiable` | boolean |  |
| `results[].description` | string |  |
| `results[].image_count` | integer |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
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
- **One API key, hundreds of sources** — Kleinanzeigen plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Kleinanzeigen?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/kleinanzeigen/ad` **100**, `/v2/kleinanzeigen/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Kleinanzeigen is a trademark of its respective owner. This repository is not affiliated with or endorsed by Kleinanzeigen. Examples are released under the MIT license.</sub>
