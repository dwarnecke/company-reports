# 06 Review · Tesla, Inc. (TSLA)

The review reproduced all seven outcome values and found no corrections to apply. The probabilities sum to **1.00** and meet Weigh’s increment rules. The printed outcome values and the validated JSON both produce a weighted sum of **$41.4397**, which rounds to **$41.44 per share**.

I rebuilt the outcomes from the forecast drivers and opening balances, then recalculated owner cash flow, discounting, terminal reinvestment and per-share value. The recalculation reproduced Refute’s sequential adjustments, all four sensitivities for each going concern, and every numerical before-and-after entry. For M, $108.773 billion of explicit-period present value, $296.107 billion of terminal present value and $111.458 billion of excess assets, less the $7.051 billion EchoStar seller claim, give $509.287 billion of combined equity. The 29.2872% legacy Tesla allocation yields $42.091814 per TSLA share. [Review script](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261130T211006Z-0771/workings/06-review-check.ps1), [Review ledger](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261130T211006Z-0771/workings/06-review-ledger.txt)

## Applied findings checked

Sources were reopened November 30, 2026.

- **R1–R3.** SpaceX’s filing supports the $8.500 billion closing cash component, $0.828 billion of 2027 interim payments and 261.8 million seller shares. The $0.385 billion opening cash adjustment uses EchoStar’s November 30 coupon schedule as the timing assumption. The GPU filing supports advance quarterly principal payments and first-half 2027 commencement. Six equal monthly tranches reproduce the modeled $6.333 billion first-period repayment. The October 15 cover confirms 13.581063709 billion SpaceX shares outstanding, and the prospectus identifies Tesla’s 18,990,195-share holding. All three weighted effects reproduced. [SpaceX Q3 Form 10-Q, cover and Spectrum Transaction](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), [EchoStar FY2025 Form 10-K, Seller Notes](https://www.sec.gov/Archives/edgar/data/1415404/000110465926021817/tmb-20251231x10k.htm), [SpaceX October 26 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm), [SpaceX UK prospectus, Transactions with Tesla](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040874/spacexukfwp.htm)
- **R4 and C1.** The FCC order confirms the conditional Starmind authorization. Texas records confirm the SpaceX-led TeraFab first-phase plan and the construction window in the signed Anderson-Shiro agreement. These records support the documented operating conditions. Project cash flows and incremental affiliate funding remain assumptions within M. [FCC Space Bureau, DA 26-1273, grant and conditions 10–11](https://eu-assets.contentstack.com/v3/assets/blt23eb5bbc4124baa6/bltf4cdf2af47159e12/6b071c5f5506bb38bca5b0ec/FCC_report_and_order_on_SpaceX_Starmind_AI_constellation_11-25-2026.pdf), [Texas Governor, August 6 Grimes County announcement](https://gov.texas.gov/news/post/governor-abbott-announces-spacex-expansion-in-grimes-county), [Texas Comptroller, JETI J0035, Exhibit A](https://assets.comptroller.texas.gov/open-data/jeti/J0035/J0035-terafabai-anderson-shiro-agmt.pdf)
- **C2 and C3.** Tesla discussed customer purchases and fleet participation while describing Tesla ownership as the predominant Cybercab model. That supports the customer-owned branch within A and its owned-fleet middle case. RDW confirms recognition in ten other EU countries and an ongoing EU-wide procedure for supervised FSD. The two Compare findings reproduce with zero numerical effect. [Tesla Q3 Q&A, Cybercab ownership exchange](https://ir.tesla.com/webcast-2026-10-21), [Verbatim Q&A transcript](https://stockanalysis.com/stocks/tsla/transcripts/712902-q3-2026/), [RDW November 16 update, EU approval](https://www.rdw.nl/en/news/2026/tesla-driver-assistance-system-receives-update)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| M | SpaceX Combination | 0.30 | $42.09 |
| A | Autonomy Network | 0.20 | $46.08 |
| R | Industrial Robotics | 0.08 | $40.74 |
| E | Integrated Storage | 0.15 | $57.94 |
| C | Scaled Manufacturer | 0.15 | $42.69 |
| P | Competitive Erosion | 0.10 | $12.43 |
| D | Financial Distress | 0.02 | $0.00 |

**Weighted fair value per TSLA share · $41.44**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "SpaceX Combination", "probability": 0.30, "fair_value": 42.09},
  {"name": "Autonomy Network", "probability": 0.20, "fair_value": 46.08},
  {"name": "Industrial Robotics", "probability": 0.08, "fair_value": 40.74},
  {"name": "Integrated Storage", "probability": 0.15, "fair_value": 57.94},
  {"name": "Scaled Manufacturer", "probability": 0.15, "fair_value": 42.69},
  {"name": "Competitive Erosion", "probability": 0.10, "fair_value": 12.43},
  {"name": "Financial Distress", "probability": 0.02, "fair_value": 0.00}
]
```