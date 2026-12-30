<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=market-research-api"><img src="images/banner.png" alt="Market Research API by Makerhook" width="100%"></a>
</p>

# Market Research API

[![No API key](https://img.shields.io/badge/Makerhook-No%20API%20key%20needed-111827)](https://makerhook.com?utm_source=github&utm_medium=referral&utm_campaign=market-research-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-research-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Makerhook Market Research API** searches a catalogue of market research reports and returns the public page of each: summary, opening of the key takeaways, table of contents, pages, languages and price.

- **Search Market Research Reports** — Search published and forthcoming reports.
- **Get a Report's Public Page** — Public page of one report: summary, opening of the key takeaways, table of contents, formats.

Use it to find a market study by keyword, to enrich an internal research portal or to give an assistant a sourced list of reports.

| Endpoint | Request | Cost |
|---|---|---|
| [Search Market Research Reports](#search-market-research-reports) | `GET /v1/reports` | Free |
| [Get a Report's Public Page](#get-a-reports-public-page) | `GET /v1/reports/{slug}` | Free |

## Table of contents

- [How it works](#how-it-works)
- [Search Market Research Reports](#search-market-research-reports)
- [Get a Report's Public Page](#get-a-reports-public-page)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why Makerhook?](#why-makerhook)
- [FAQ](#faq)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **No account needed**: every route of this repository is public.
2. **Call `https://api.makerhook.com`** directly, without any key.
3. **Use the result** in your app, or give the same data to your AI assistant with the [MCP server](https://makerhook.com/en/api-mcp?utm_source=github&utm_medium=referral&utm_campaign=market-research-api).

```bash
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Search Market Research Reports

Search published and forthcoming reports. All filters are optional and combined; several values of one filter mean any of them.

`GET https://api.makerhook.com/v1/reports` · **Free** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-research-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `q` | query | string | — | Words to find in titles, companies, sectors and report types, in English or French. All words must match. |
| `sector` | query | string | — | One sector, or up to 10 separated by commas (any of them). Values: slugs from /v1/sectors; a sector includes its sub-sectors. |
| `type` | query | string | — | One type, or up to 10 separated by commas (any of them). Values: codes from /v1/report-types. |
| `company` | query | string | — | One company, or up to 10 separated by commas (any of them). Values: slugs from /v1/companies. |
| `language` | query | string (`en`, `fr`) | — | Only reports available in this language. |
| `sort` | query | string (`relevance`, `newest`, `oldest`, `price_asc`, `price_desc`, `title_asc`) | — | Sort order. By default, relevance when q is given and newest otherwise. |
| `page` | query | integer | — | Page number, from 1. A page past the last one is empty. |
| `per_page` | query | integer | — | Results per page. |
| `lang` | query | string (`en`, `fr`) | — | Language of names, titles and page addresses. |

### Python example

```python
import requests

response = requests.get(
    "https://api.makerhook.com/v1/reports",
    params={
        "q": "cosmetics",
        "per_page": "10",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type SearchMarketResearchReports = {
  data?: {
    slug?: string;
    title?: string;
    subtitle?: string;
    type?: {
      code?: string;
      name?: string;
    };
    sectors?: {
      slug?: string;
      name?: string;
    }[];
    companies?: {
      slug?: string;
      name?: string;
    }[];
    languages?: string[];
    pages?: {
      en?: number;
      fr?: number;
    };
    publication_month?: string;
    forthcoming?: boolean;
    expected_date?: string;
    price?: {
      amount?: number;
      currency?: string;
      tax_included?: boolean;
      is_starting_price?: boolean;
    };
    cover?: {
      url?: string;
      width?: number;
      height?: number;
    };
    url?: string;
  }[];
  pagination?: {
    page?: number;
    per_page?: number;
    total?: number;
    total_pages?: number;
  };
  lang?: string;
};

const params = new URLSearchParams({
  "q": "cosmetics",
  "per_page": "10",
});

const response = await fetch(`https://api.makerhook.com/v1/reports?${params}`);
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SearchMarketResearchReports;
console.log(data);
```

### Output example

Real API response of 28 December 2026, abridged.

```json
{
  "data": [
    {
      "slug": "perfume-cosmetics-french-market",
      "title": "Perfume and cosmetics retailing in France",
      "subtitle": "All retail channels, VAT-inclusive sales to households: 2026-2028 forecasts",
      "type": {
        "code": "marche-france",
        "name": "French market"
      },
      "sectors": [
        {
          "slug": "biens-consommation-mode-beaute",
          "name": "Fashion, beauty and luxury"
        },
        {
          "slug": "distribution-specialisee",
          "name": "Specialist retail and e-commerce"
        }
      ],
      "companies": [],
      "languages": [
        "fr",
        "en"
      ],
      "pages": {
        "en": 90,
        "fr": 91
      },
      "publication_month": "2026-12",
      "forthcoming": false,
      "expected_date": null,
      "price": {
        "amount": 690,
        "currency": "EUR",
        "tax_included": false,
        "is_starting_price": true
      },
      "cover": {
        "url": "https://files.makerhook.com/makerhook-public/MFR-DIS-PARFU-2612-F/en/cover-240-01MAWNCDYKNZSX881PJ5QGSN23.webp",
        "width": 240,
        "height": 339
      },
      "url": "https://makerhook.com/en/reports/perfume-cosmetics-french-market"
    }
  ],
  "pagination": {
    "page": 1,
    "per_page": 1,
    "total": 1,
    "total_pages": 1
  },
  "lang": "en"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data[]` | object[] |  |
| `data[].slug` | string | Stable identifier of the report. |
| `data[].title` | string |  |
| `data[].subtitle` | string |  |
| `data[].type` | object | Report type. |
| `data[].sectors[]` | object[] | Most specific sectors of the report. |
| `data[].companies[]` | object[] | Companies the report is about. |
| `data[].languages` | string[] | Languages in which the report is available. |
| `data[].pages` | object | Number of pages, by language of the report. |
| `data[].publication_month` | string | Publication month, YYYY-MM. Null for a forthcoming report. |
| `data[].forthcoming` | boolean | True while the report is announced but not yet published. |
| `data[].expected_date` | string | Expected publication date (YYYY-MM-DD) of a forthcoming report. |
| `data[].price` | object |  |
| `data[].cover` | object | Cover image, or null. |
| `data[].url` | string | Page of the report on the website, in the requested language. |
| `pagination` | object |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total` | integer |  |
| `pagination.total_pages` | integer | 0 when nothing matches. |
| `lang` | string |  |

## Get a Report's Public Page

Public page of one report: summary, opening of the key takeaways, table of contents, formats. The full text is only available to buyers.

`GET https://api.makerhook.com/v1/reports/{slug}` · **Free** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-research-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `slug` | path | string | ✅ | Slug of the report, as returned by the API or as shown in the address of its page. |
| `lang` | query | string (`en`, `fr`) | — | Language of names, titles and page addresses. |

### Python example

```python
import requests

response = requests.get(
    "https://api.makerhook.com/v1/reports/perfume-cosmetics-french-market",
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type GetAReportSPublicPage = {
  data?: {
    slug?: string;
    title?: string;
    subtitle?: string;
    type?: {
      code?: string;
      name?: string;
    };
    sectors?: {
      slug?: string;
      name?: string;
    }[];
    companies?: {
      slug?: string;
      name?: string;
    }[];
    languages?: string[];
    pages?: {
      en?: number;
      fr?: number;
    };
    publication_month?: string;
    forthcoming?: boolean;
    expected_date?: string;
    price?: {
      amount?: number;
      currency?: string;
      tax_included?: boolean;
      is_starting_price?: boolean;
    };
    cover?: {
      url?: string;
      width?: number;
      height?: number;
    };
    url?: string;
    content_language?: string;
    summary?: string;
    key_points?: string;
    table_of_contents?: {
      level?: number;
      title?: string;
    }[];
    formats?: {
      code?: string;
      name?: string;
    }[];
    data_cutoff_date?: string;
  };
  lang?: string;
};

const response = await fetch("https://api.makerhook.com/v1/reports/perfume-cosmetics-french-market");
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GetAReportSPublicPage;
console.log(data);
```

### Output example

Real API response of 28 December 2026, abridged.

```json
{
  "data": {
    "slug": "perfume-cosmetics-french-market",
    "title": "Perfume and cosmetics retailing in France",
    "subtitle": "All retail channels, VAT-inclusive sales to households: 2026-2028 forecasts",
    "type": {
      "code": "marche-france",
      "name": "French market"
    },
    "sectors": [
      {
        "slug": "biens-consommation-mode-beaute",
        "name": "Fashion, beauty and luxury"
      },
      {
        "slug": "distribution-specialisee",
        "name": "Specialist retail and e-commerce"
      }
    ],
    "companies": [],
    "languages": [
      "fr",
      "en"
    ],
    "pages": {
      "en": 90,
      "fr": 91
    },
    "publication_month": "2026-12",
    "forthcoming": false,
    "expected_date": null,
    "price": {
      "amount": 690,
      "currency": "EUR",
      "tax_included": false,
      "is_starting_price": true
    },
    "cover": {
      "url": "https://files.makerhook.com/makerhook-public/MFR-DIS-PARFU-2612-F/en/cover-240-01MAWNCDYKNZSX881PJ5QGSN23.webp",
      "width": 240,
      "height": 339
    },
    "url": "https://makerhook.com/en/reports/perfume-cosmetics-french-market",
    "content_language": "en",
    "summary": "The French spent €13,599m on perfume and cosmetics in 2025, 16.6% more than in 2019, but the market has been flat for two years. According to FEBEA, pharmacies have become the leading channel; Sephora is by far the largest of the perfumery chains studied and Marionnaud is changing owner. According to our scenario, spending will grow by 0.7% a year until 2028 (author's forecast).",
    "key_points": "The market has stopped growing. The 16.6% rise recorded since 2019 is mainly due to the inflation of 2022 and 2023. Purchasing power will hardly help before 2028. According to our scenario (author's forecast), spending will be about €13.9bn in 2028, in a range from €13.0bn to €15.5bn, with no rise in volumes. The amount depends mainly on prices, which are hard to forecast after the shock of 2023.",
    "table_of_contents": [
      {
        "level": 1,
        "title": "About this study"
      },
      {
        "level": 1,
        "title": "1. Executive summary"
      },
      {
        "level": 1,
        "title": "2. The fundamentals of the sector"
      },
      {
        "level": 1,
        "title": "3. Activity and forecasts to 2028"
      },
      {
        "level": 1,
        "title": "4. The commercial structure of the sector"
      },
      {
        "level": 1,
        "title": "5. The balance of power"
      },
      {
        "level": 1,
        "title": "6. Economic and financial data"
      }
    ],
    "formats": [
      {
        "code": "pdf",
        "name": "PDF"
      },
      {
        "code": "pack",
        "name": "PDF + sources"
      }
    ],
    "data_cutoff_date": null
  },
  "lang": "en"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data` | object |  |
| `data.slug` | string | Stable identifier of the report. |
| `data.title` | string |  |
| `data.subtitle` | string |  |
| `data.type` | object | Report type. |
| `data.sectors[]` | object[] | Most specific sectors of the report. |
| `data.companies[]` | object[] | Companies the report is about. |
| `data.languages` | string[] | Languages in which the report is available. |
| `data.pages` | object | Number of pages, by language of the report. |
| `data.publication_month` | string | Publication month, YYYY-MM. Null for a forthcoming report. |
| `data.forthcoming` | boolean | True while the report is announced but not yet published. |
| `data.expected_date` | string | Expected publication date (YYYY-MM-DD) of a forthcoming report. |
| `data.price` | object |  |
| `data.cover` | object | Cover image, or null. |
| `data.url` | string | Page of the report on the website, in the requested language. |
| `data.content_language` | string | Language of summary, key_points and table_of_contents: the requested one, or the other one if missing. |
| `data.summary` | string | Public summary, in Markdown. |
| `data.key_points` | string | Opening sentences of the key takeaways, as plain text. The rest is only in the purchased report. |
| `data.table_of_contents[]` | object[] |  |
| `data.formats[]` | object[] | File formats on sale. |
| `data.data_cutoff_date` | string | Date up to which data was collected, YYYY-MM-DD. |
| `lang` | string |  |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); none of them needs an API key.

| Language | `search-reports` | `get-report` |
|---|---|---|
| cURL (Bash) | [search_reports.sh](examples/curl/search_reports.sh) | [get_report.sh](examples/curl/get_report.sh) |
| PHP | [search_reports.php](examples/php/search_reports.php) | [get_report.php](examples/php/get_report.php) |
| C# | [SearchReports.cs](examples/csharp/SearchReports.cs) | [GetReport.cs](examples/csharp/GetReport.cs) |
| Go | [search_reports.go](examples/go/search_reports.go) | [get_report.go](examples/go/get_report.go) |
| Java | [SearchReportsExample.java](examples/java/SearchReportsExample.java) | [GetReportExample.java](examples/java/GetReportExample.java) |
| Ruby | [search_reports.rb](examples/ruby/search_reports.rb) | [get_report.rb](examples/ruby/get_report.rb) |
| Node.js | [search_reports.mjs](examples/nodejs/search_reports.mjs) | [get_report.mjs](examples/nodejs/get_report.mjs) |

## Use cases

- **Research portals** — List the reports that match your team's subjects, with their price and page count.
- **Desk research** — Check whether a market is already covered before starting from scratch.
- **AI assistants** — Let an agent find a relevant report and summarise its public page.
- **Purchasing** — Compare the price, length and languages of several studies.

## Why Makerhook?

- **Start without a key** — reports, sectors, report types and companies are public: copy an example and run it.
- **Sourced figures** — reports are based on public sources, cited under every table and chart; Makerhook's own calculations are marked.
- **English and French** — each report exists in both languages, with the same structure and the same figures.
- **Your reports, by API** — the text and tables of the reports bought as “PDF + sources” can be searched and read with your account's key.
- **Same data in your AI assistant** — the hosted MCP server gives Claude, ChatGPT, Cursor and others the same catalogue.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### Do I need an API key?

No. The public catalogue (reports, sectors, report types and companies) is open and needs no key or account. Only the routes under `/v1/account`, which read the reports you bought, need `Authorization: Bearer YOUR_API_KEY`.

### How much does it cost?

Reading the public catalogue is free. The API doesn't use credits. Reports are bought on the site, at the price shown on each report page, excluding VAT. See [Makerhook pricing](https://makerhook.com/en/offers?utm_source=github&utm_medium=referral&utm_campaign=market-research-api).

### Do I get the full text?

No, the public page only: summary, opening of the key takeaways and table of contents. The full text belongs to the reports you bought: see [Research Report Search API](https://github.com/makerhook/research-report-search-api).

### Which filters can I combine?

`q`, `sector`, `type`, `company` and `language`. They are all optional; several values separated by commas mean any of them.

### In which languages are the reports?

English and French. The `lang` or `language` parameter chooses the language of the response when the route has one.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.


## Related repositories

- [Company Profiles API](https://github.com/makerhook/company-profiles-api)
- [Industry Reports API](https://github.com/makerhook/industry-reports-api)
- [Market Report Data API](https://github.com/makerhook/market-report-data-api)
- [Research Report Search API](https://github.com/makerhook/research-report-search-api)
- [All Makerhook repositories](https://github.com/makerhook)

## Support

- 📚 Read the [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=market-research-api).
- ✉️ Write to [contact@makerhook.com](mailto:contact@makerhook.com).
- 🔑 [Get an API key](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=market-research-api) for the routes under your account.

---

<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=market-research-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Makerhook" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=market-research-api">Makerhook</a>. Examples are released under the MIT license.</sub>
</p>
