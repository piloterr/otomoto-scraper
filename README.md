<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=otomoto-scraper"><img src="images/banner.png" alt="Otomoto Scraper API by Piloterr – scrape Otomoto data as JSON" width="100%"></a>
</p>

# Otomoto Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=otomoto-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Otomoto Scraper API** lets you extract public data from Otomoto as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Otomoto Ad API** — Read one Otomoto used-car ad from its URL: price, make, model, year, mileage, fuel, equipment text, photos and seller name as JSON.
- **Otomoto Search API** — Search Otomoto used cars in Poland by keyword or listing URL and get price, year, mileage, fuel, location and ad links as JSON.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Otomoto Ad API](#otomoto-ad-api) | `/v2/otomoto/ad` | 200 | Read one Otomoto used-car ad from its URL |
| [Otomoto Search API](#otomoto-search-api) | `/v2/otomoto/search` | 200 | Search Otomoto used cars in Poland by keyword or listing URL and get price, year, mileage, fuel, location and ad links as JSON. |

## Table of contents

- [How it works](#how-it-works)
- [Otomoto Ad API](#otomoto-ad-api)
- [Otomoto Search API](#otomoto-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=otomoto-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Otomoto Ad API

Read one Otomoto used-car ad from its URL: price, make, model, year, mileage, fuel, equipment text, photos and seller name as JSON.

`GET | POST https://api.piloterr.com/v2/otomoto/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an otomoto.pl ad, with /oferta/ in its path. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/otomoto/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.otomoto.pl/osobowe/oferta/porsche-911-ID6IgoUP.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OtomotoAd = {
  id?: string;
  url?: string;
  fuel?: string;
  make?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: number;
  image?: string;
  model?: string;
  price?: number;
  images?: string[];
  currency?: string;
  location?: string;
  power_hp?: number;
  body_type?: string;
  engine_cc?: number;
  mileage_km?: number;
  description?: string;
  seller_name?: string;
  transmission?: string;
  power_display?: string;
  price_display?: string;
  mileage_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.otomoto.pl/osobowe/oferta/porsche-911-ID6IgoUP.html",
});

const response = await fetch(`https://api.piloterr.com/v2/otomoto/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OtomotoAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/otomoto/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.otomoto.pl/osobowe/oferta/porsche-911-ID6IgoUP.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "6150864803",
  "url": "https://www.otomoto.pl/osobowe/oferta/porsche-911-ID6IgoUP.html",
  "fuel": "Benzyna",
  "make": "Porsche",
  "name": "Porsche 911 Turbo S",
  "year": 2022,
  "color": "Szary",
  "doors": 2,
  "image": "https://ireland.apollo.olxcdn.com/v1/files/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJmbiI6Ind5NG9kem51amltOTItT1RPTU9UT1BMIiwidyI6W3siZm4iO…",
  "model": "911",
  "price": 1029000,
  "images": [
    "https://ireland.apollo.olxcdn.com/v1/files/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJmbiI6Ind5NG9kem51amltOTItT1RPTU9UT1BMIiwidyI6W3siZm4iO…",
    "https://ireland.apollo.olxcdn.com/v1/files/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJmbiI6InppY3ZmajMxbTZnbDEtT1RPTU9UT1BMIiwidyI6W3siZm4iO…"
  ],
  "currency": "PLN",
  "location": "Baranowo (Wielkopolskie)",
  "power_hp": 650,
  "body_type": "Coupe",
  "engine_cc": 3745,
  "mileage_km": 14900,
  "description": "Porsche 911 Turbo S Najważniejsze informacje Dokumenty sprzedaży - faktura VAT - marża Salon Polska Gwarancja fabryczna do 01.06.2027 z m…",
  "seller_name": "example",
  "transmission": "Automatyczna",
  "power_display": "650 KM",
  "price_display": "1 029 000 zł",
  "mileage_display": "14 900 km"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad identifier. |
| `url` | string | URL of the ad. |
| `fuel` | string | Fuel type, in Polish. |
| `make` | string | Car make. |
| `name` | string | Title of the ad. |
| `year` | integer | Production year, or null. |
| `color` | string | Colour, in Polish, or null. |
| `doors` | integer | Number of doors, or null. |
| `image` | string | URL of the first photo, or null. |
| `model` | string | Car model. |
| `price` | integer | Asking price. |
| `images` | string[] | URLs of the photos. |
| `currency` | string | Currency code, usually PLN. |
| `location` | string | City and region of the seller, or null. |
| `power_hp` | integer | Engine power in horsepower, or null. |
| `body_type` | string | Body type, or null. |
| `engine_cc` | integer | Engine capacity in cubic centimetres, or null. |
| `mileage_km` | integer | Mileage in kilometres, or null. |
| `description` | string | Text written by the seller, or null. |
| `seller_name` | string | Seller name shown on the ad, or null. |
| `transmission` | string | Gearbox, in Polish. |
| `power_display` | string | Engine power as shown, or null. |
| `price_display` | string | Price formatted in zloty, or null for another currency. |
| `mileage_display` | string | Mileage as shown, or null. |

## Otomoto Search API

Search Otomoto used cars in Poland by keyword or listing URL and get price, year, mileage, fuel, location and ad links as JSON.

`GET | POST https://api.piloterr.com/v2/otomoto/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or an otomoto.pl listing URL (put page in the URL for other pages). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/otomoto/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.otomoto.pl/osobowe",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OtomotoSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    make?: string;
    name?: string;
    year?: number;
    image?: string;
    model?: string;
    price?: number;
    currency?: string;
    location?: string;
    power_hp?: number;
    mileage_km?: number;
    transmission?: string;
    power_display?: string;
    price_display?: string;
    mileage_display?: string;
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
  "query": "https://www.otomoto.pl/osobowe",
});

const response = await fetch(`https://api.piloterr.com/v2/otomoto/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OtomotoSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/otomoto/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.otomoto.pl/osobowe"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "6152508423",
      "url": "https://www.otomoto.pl/osobowe/oferta/chrysler-pacifica-ID6IniuP.html",
      "fuel": "Benzyna",
      "make": "Chrysler",
      "name": "Chrysler Pacifica",
      "year": 2019,
      "image": "https://ireland.apollo.olxcdn.com/v1/files/2izf3icwl0j92-OTOMOTOPL/image;s=640x480",
      "model": "Pacifica",
      "price": 78900,
      "currency": "PLN",
      "location": "Radom (Mazowieckie)",
      "power_hp": 291,
      "mileage_km": 180000,
      "transmission": "Automatyczna",
      "power_display": "291 KM",
      "price_display": "78 900 zł",
      "mileage_display": "180000 km"
    },
    {
      "id": "6152508681",
      "url": "https://www.otomoto.pl/osobowe/oferta/dacia-jogger-ID6IniyZ.html",
      "fuel": "Benzyna+LPG",
      "make": "Dacia",
      "name": "Dacia Jogger",
      "year": 2026,
      "image": "https://ireland.apollo.olxcdn.com/v1/files/sqpr8niedn1d2-OTOMOTOPL/image;s=640x480",
      "model": "Jogger",
      "price": 73900,
      "currency": "PLN",
      "location": "Opole (Opolskie)",
      "power_hp": 110,
      "mileage_km": 10,
      "transmission": "Manualna",
      "power_display": "110 KM",
      "price_display": "73 900 zł",
      "mileage_display": "10 km"
    }
  ],
  "pagination": {
    "next": "https://www.otomoto.pl/osobowe?page=2",
    "page": 1,
    "per_page": 32,
    "total_pages": 6671,
    "total_results": 213463
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Car ads: id, name, url, price, price_display, currency, location, make, model, year, mileage_km, mileage_display, fuel, transmission, power_hp, power_display an |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].make` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].model` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].power_hp` | integer |  |
| `results[].mileage_km` | integer |  |
| `results[].transmission` | string |  |
| `results[].power_display` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next. |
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
- **One API key, hundreds of sources** — Otomoto plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=otomoto-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Otomoto?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/otomoto/ad` **200**, `/v2/otomoto/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=otomoto-scraper) for plans.

### What data does the Otomoto API return?

Each endpoint returns structured JSON: **Otomoto Ad** — `id`, `url`, `fuel`, `make`, `name`, `year`; **Otomoto Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].make`, `results[].name`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=otomoto-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=otomoto-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=otomoto-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=otomoto-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Otomoto is a trademark of its respective owner. This repository is not affiliated with or endorsed by Otomoto. Examples are released under the MIT license.</sub>
