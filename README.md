# Healthcare Data Breach Risk Analysis

How do healthcare data breaches happen, which kinds affect the most people, and what should organizations fix first?

**Answer:** hacking of network servers is the top risk by a wide margin. See the [one-page recommendation](docs/recommendation.md).

## Key findings

- Hacking grew from 4% of reports in 2010 to 85% in 2026, while theft and loss fell from 72% to under 1%.
- Since 2022, hacked network servers account for 60% of reports, with a median of 12,060 people affected.
- One breach accounts for 17% of all people affected, so the risk score uses the median instead of the average.

## Tools

- **PostgreSQL:** load, clean and summarize 8,203 reports
- **Excel:** pivot tables, charts and risk score

## Files

| File | What it does |
|---|---|
| `sql/01_load_raw.sql` | Loads the two HHS files unchanged |
| `sql/02_clean.sql` | Combines them and cleans types, dates and blanks |
| `sql/03_summary.sql` | Causes, trends, skew and risk score inputs |
| `data/clean/breaches_clean.csv` | Clean data without company names |
| `excel/breach_risk_analysis.xlsx` | Pivot tables, charts and risk score, built with live formulas |
| `docs/recommendation.md` | One-page recommendation and limits |

## Data

Source: [HHS Office for Civil Rights breach portal](https://ocrportal.hhs.gov/ocr/breach/breach_report.jsf), downloaded December 27, 2026. It includes the "Under Investigation" and "Archive" reports. The portal changes over time, so a new download may give different numbers.

To rebuild it, export both tabs as CSV and save them as `data/raw/breaches_current.csv` and `data/raw/breaches_archive.csv`. Create a database called `breach_risk`, then run the SQL files in order from the project folder.

## Cleaning choices

- Reports listing several types or locations are grouped as "Multiple types" or "Multiple locations".
- Blank categories are labeled "Unknown". One missing people count was left blank.
- Three identical reports of 500 people were kept, because they may be separate filings.
- Company names were removed to keep the focus on patterns.

## Limits

This covers only healthcare breaches affecting 500 or more people. A few giant breaches skew the totals, and recent cases may still be under investigation. The full list is in the [recommendation](docs/recommendation.md#limits).
