# Rocket Lab · Review

The independent rebuild matched all seven published values to four decimal places and reproduced all 24 going-concern sensitivities. All five applied Refute effects and all 18 before-and-after entries reconciled. Compare applied no valuation changes. No fixes were required.

I rebuilt the six going concerns from their operating drivers, checked the period-1 timing, reconciled the annual operating balances, and recomputed terminal reinvestment and discounting. The distressed recovery also reproduced the $0.00 common equity floor. The discount rate remains 9.34%, from the November 30 Treasury yield of 4.93% and the November 1 adjusted-payout equity risk premium of 4.41%. [U.S. Treasury, daily par yield curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Review recomputation and JSON validation](/C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261130T211000Z-6432/workings/06-review-recompute.ps1)

I reopened the sources for the five applied findings on November 30, 2026.

- **R1:** Iridium’s September award roll-forward gives 4.282 million outstanding awards, replacing the July registration estimate of 4.396164 million. [Iridium September Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm) · [Rocket Lab registration fee exhibit, footnote 2](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001452/R2.htm)
- **R2:** The approximately $3 billion prior fleet cost and 17.5-year useful life imply $171.429 million of annual fleet spend, above the $151.951 million total capex allowance implied by the former 10.75% return benchmark. The revised 9.34% return reproduced. [Iridium 2019 Annual Report, constellation cost](https://filecache.investorroom.com/mr5ir_iridium/587/iridium%202019%20annual%20report.pdf#page=54) · [Iridium FY2025 Form 10-K, Note 2 and consolidated cash flows](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000009/irdm-20251231.htm)
- **R3:** Under the June 30 closing assumption, the separately modeled December stub belongs entirely before closing, followed by six of the eleven forecast 2027 months. [Rocket Lab Q3 earnings release, Q4 guidance](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000073/rklb-11092026ex991.htm) · [Iridium September Form 10-Q, Note 15, expected timing](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm)
- **R4:** The disclosed management forecast supports a replacement spending step-up in 2031. The timing adjustment reproduced with each case’s five-year spending total preserved. [Rocket Lab definitive Form 424B3, Iridium Extended Period Management Forecast, pp. 80–81](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001639/g085904_424b3.htm)
- **R5:** Rocket Lab reported $0.630 million of quarterly customer-financing interest on $40.950 million of receivables. The annualized opening income of $2.520 million and its valuation effect reproduced. [Rocket Lab September Form 10-Q, Note 3, Customer Financing](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm)

Probabilities sum to exactly 1.00 and follow Weigh’s permitted increments. The printed rows produce a weighted value of $4.3971 before rounding, and the full-precision calculation gives $4.399025174. Both round to $4.40. The JSON parses as a bare seven-object array with the required fields and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.30 | $5.20 |
| B | Network Anchor | 0.35 | $3.05 |
| C | Network Buffer | 0.10 | $1.28 |
| D | Independent Scale | 0.10 | $7.28 |
| E | Specialist Incumbent | 0.10 | $6.90 |
| F | Supplier Retreat | 0.04 | $5.59 |
| G | Distressed Restructuring | 0.01 | $0.00 |

**Weighted fair value** · **$4.40 per RKLB share** as of November 30, 2026.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Platform", "probability": 0.30, "fair_value": 5.20},
  {"name": "Network Anchor", "probability": 0.35, "fair_value": 3.05},
  {"name": "Network Buffer", "probability": 0.10, "fair_value": 1.28},
  {"name": "Independent Scale", "probability": 0.10, "fair_value": 7.28},
  {"name": "Specialist Incumbent", "probability": 0.10, "fair_value": 6.90},
  {"name": "Supplier Retreat", "probability": 0.04, "fair_value": 5.59},
  {"name": "Distressed Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```