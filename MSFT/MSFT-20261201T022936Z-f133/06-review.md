# Microsoft Corporation — Review

**Final probability-weighted fair value is $373.49 per Nasdaq common share as of November 30, 2026.** The review reproduced all five outcome values and found one citation error. No outcome, probability, valuation schedule, or sensitivity required correction.

The [independent PowerShell recomputation](<C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261201T022936Z-f133/workings/06-review-recompute.ps1>) used the original forecast drivers and rebuilt the annual cash flows, operating balances, discount factors, terminal values, and distressed recovery. The September baseline reconciled to **$346.445 billion** in trailing revenue and **$106.454 billion** in financing debt. The November bridge reproduced **$137.331 billion** of opening financing debt and the December guidance midpoints of **$96.550 billion** revenue and **$45.200 billion** EBIT. P1 ends November 30, 2027. All 40 annual operating balance sheets balanced, and P11 reinvestment equaled `(g / R) × NOPAT` in each going-concern outcome. [Microsoft, FY2026 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) · [Microsoft, September 2026 Form 10-Q, balance sheets and Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) · [Microsoft, FY2027 Q1 call, December-quarter outlook](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)

The recomputation used a **9.34%** discount rate, derived from the **4.93%** November 30 Treasury yield and the **4.41%** November 1 adjusted-payout equity premium. The diluted-share proxy remains **7.446194552 billion**, based on the filed common count plus recent incremental award dilution. Sources were reopened on November 30, 2026, Chicago time. [U.S. Treasury, November 2026 daily par yield curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Damodaran, implied equity risk premiums, previous-month adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Microsoft, September 2026 Form 10-Q, cover and Note 2](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm)

**Refute’s applied corrections reproduced.** The four corrected Contract Reset cells agree with the operating balances rebuilt from the drivers, with zero valuation effect. The prospectus supports 30/360 for fixed notes and actual/360 for floating notes. Both produce 26 days for the November stub. The day-count correction raises modeled stub interest from **$0.677949 billion** to **$0.679309 billion**, reducing weighted value by **$0.000145 per share** before cent rounding. The recomputed sensitivities match Compare. The financing citation in earlier stages pointed to the wrong items of the November 4 Form 8-K. The terms are in **Item 8.01**. [Model, Contract Reset published schedule](<C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261201T022936Z-f133/03-model.md:122>) · [Microsoft, October 29 prospectus supplement, Description of Notes](https://www.sec.gov/Archives/edgar/data/789019/000119312526442618/d150456d424b2.htm) · [Microsoft, November 4 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/789019/000119312526447173/d178557d8k.htm)

**Compare’s four adopted findings hold.** The Anthropic prospectus confirms the **$47.2 billion** minimum through June 2033 and Microsoft’s allocation of **12,048,192 Class N shares at $83**. The closing release confirms the placement. Carrying the purchase at transaction cost offsets the cash outflow in A–D. Applying E’s existing recovery factor moves its unfloored value from **−$8.08 to −$8.06**, with zero common recovery. Microsoft’s incident report and credit rules support the outage condition without quantifying credits or renewal losses. Nscale’s canceled statement of work and Nebius’s revised delivery timing support the existing supply condition without establishing incremental company-wide cash flows. [Anthropic, final prospectus, The Offering and Infrastructure Service Arrangements](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November 20 closing announcement](https://www.anthropic.com/news/ipo-close) · [Microsoft, post-incident report, pp. 2 and 5](https://www.365fanatic.com/wp-content/uploads/2026/11/postincidentreport-mo1550821.pdf) · [Microsoft Partner Center, service outage credits](https://learn.microsoft.com/en-us/partner-center/billing/request-credit) · [Nscale, November 12 amended F-1, Microsoft statements of work](https://www.sec.gov/Archives/edgar/data/2110365/000119312526458722/ck0002110365-20261112.htm) · [Nebius, Q3 shareholder letter, Form 6-K Exhibit 99.2, Capacity](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)

The probabilities sum to **1.00 exactly** and satisfy the prescribed increments. The earlier change logs reconcile to the affected outcome rows. The printed probabilities and per-share values give **$373.4892** before rounding, while the full-precision rebuild gives **$373.487694**. Both round to **$373.49**. The final JSON parses as a five-object array with exactly the three required fields and matches the printed table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Capture | 0.40 | $485.00 |
| B | Competitive Compute | 0.35 | $330.80 |
| C | Contract Reset | 0.15 | $287.04 |
| D | Workflow Unbundling | 0.09 | $229.48 |
| E | Distressed Restructuring | 0.01 | $0.00 |

**Weighted fair value is $373.49 per share.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The November financing citation in Research, Weigh and Compare copied the wrong filing item numbers, which are corrected to [Microsoft’s November 4 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/789019/000119312526447173/d178557d8k.htm). | Confirmed, applied | +$0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Platform Capture", "probability": 0.40, "fair_value": 485.00},
  {"name": "Competitive Compute", "probability": 0.35, "fair_value": 330.80},
  {"name": "Contract Reset", "probability": 0.15, "fair_value": 287.04},
  {"name": "Workflow Unbundling", "probability": 0.09, "fair_value": 229.48},
  {"name": "Distressed Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```