# NIH Research Grants: New Awards and Lab Funding Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/nih-research-grants)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20award-brightgreen)](#pricing)

**Export NIH grant awards from RePORTER with project title and number, organization, city, state, ZIP, department, organization type, principal investigator, institute, activity code, award type, award amount, direct and indirect cost, notice date, project dates, study section and abstract.** Filter by date, keyword, organization, state, institute, activity code, award type or amount. No API key.

NIH issued 69,911 award notices in the last 12 months, including 1,118 SBIR awards to small businesses.

**Try it now →** [apify.com/Turboextract/nih-research-grants](https://apify.com/Turboextract/nih-research-grants)

---

## Why this exists

- NIH RePORTER is built for searching, not for feeds of new awards.
- Exports are capped and need manual setup each time.
- The API returns nested JSON with many codes.
- Lab suppliers and biotech teams need new awards in one sheet.

---

## Who this is for

- **Lab equipment and reagent suppliers** reaching labs that just got funded
- **CROs and core facilities** finding new projects
- **Biotech business development** tracking SBIR companies
- **University research offices** benchmarking funding
- **Analysts and journalists** following NIH spending

---

## What you get

```json
{
  "projectNumber": "3R42AA029025-03S1",
  "title": "Developing a novel drug for neurobehavioral deficits in FASD",
  "organization": "COGTHERA, LLC",
  "orgCity": "Brookeville",
  "orgState": "MD",
  "orgType": "Domestic for-Profits",
  "principalInvestigator": "Masaaki Torii",
  "institute": "NIAAA",
  "activityCode": "R42",
  "awardType": "Supplement",
  "awardAmount": 50000,
  "awardNoticeDate": "2026-11-27",
  "projectStart": "2026-11-25",
  "projectEnd": "2027-08-31",
  "url": "https://reporter.nih.gov/project-details/11640240"
}
```

The sample is shortened. Rows also include the core project number, ZIP, department, UEI, investigator count, institute name, direct and indirect cost, fiscal year, opportunity number, study section, congressional district and abstract.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[NIH RePORTER API] --> C[Newest notices first] --> D[Organization and award fields] --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Notice within days**, like 30.
3. Add **Keywords**, like `CRISPR`, or **States**, like `MA`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~nih-research-grants/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"noticeWithinDays": 30, "awardTypes": ["new"], "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/nih-research-grants").call(run_input={"activityCodes": ["R43", "R44"], "noticeWithinDays": 90})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["organization"], row["awardAmount"], row["title"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `noticeWithinDays` | 14 | Award notices in the last N days |
| `keywords` | – | Words in title, abstract or terms |
| `organizations` | – | Organization names |
| `states` | – | Two letter state |
| `institutes` | – | NCI, NIAID, NHLBI and so on |
| `activityCodes` | – | R01, R21, R43, R44 and so on |
| `awardTypes` | – | new, renewal, supplement, continuation |
| `minAmount` | 0 | Skip smaller awards |
| `includeAbstract` | true | Add the abstract |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per award delivered.** 1,000 awards cost $2.

| Option | 1,000 awards |
|---|---|
| **NIH Research Grants** | **$2** |
| Research funding databases | $1,000s per year |
| Searching RePORTER by hand | hours |

---

## Common use cases

- **Sales prospecting**: labs with fresh funding for equipment and reagents
- **SBIR tracking**: small biotech and medtech companies with NIH money
- **Territory planning**: awards by state and organization
- **Topic monitoring**: new projects on CRISPR, AI or single cell
- **Datasets**: research funding data for analysis or AI

---

## Tips for best results

- Set **Award types** to `new` for projects that are just starting and still buying.
- Use **Activity codes** R43 and R44 to find small companies with SBIR grants.
- Schedule a weekly run with **Notice within days** at 7.

---

## Pairs well with

- [Clinical Trial Monitor](https://apify.com/Turboextract/clinical-trial-monitor): new clinical trials
- [PubMed Articles](https://apify.com/Turboextract/pubmed-articles): biomedical papers
- [FDA 510(k) Clearances](https://apify.com/Turboextract/fda-510k-clearances): new device clearances

---

## FAQ

**Do I need a key?** No. The actor uses the public NIH RePORTER API.

**How fresh is the data?** RePORTER adds award notices daily, usually a few days after the award.

**Are emails included?** No. RePORTER does not publish investigator emails.

**Why do some awards show no amount?** Some sub projects and VA awards have no amount in RePORTER.

**Can I get older awards?** Yes. Set Notice within days up to 730.

---

## SEO keywords

NIH grants database export, NIH RePORTER scraper, new NIH awards list, research funding leads, lab supplier leads, SBIR awards NIH, NIH funded labs list, biomedical research grants data

---

## Support

- Actor page: https://apify.com/Turboextract/nih-research-grants
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
