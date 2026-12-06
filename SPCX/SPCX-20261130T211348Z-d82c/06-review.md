# SPCX · Review

The final weighted fair value is **$19.67 per current diluted Class A share** as of November 30, 2026. The review found no errors requiring correction.

I rebuilt the 60 annual revenue forecasts from their drivers, checked 300 operating balance sheets across the base and sensitivity runs, and recalculated owner cash flow, terminal reinvestment, discounting and equity attribution. All seven values and all four sensitivity sets matched Refute and Compare. G's unfloored recovery remained **–$0.71 per share**, yielding zero for common equity. The discount rate recomputed to **9.34%** from the November 30 Treasury yield of **4.93%** and the November 1 implied equity premium of **4.41%**. [Review script](/C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261130T211348Z-d82c/workings/06-review-check.ps1) · [U.S. Treasury, daily par yields, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Damodaran, November 1 trailing-12-month implied ERP, adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The source checks supported the applied findings:

- **R1–R3.** SpaceX announced newly issued donation shares, and the prior sale of the same 800 MHz licenses supports the $3.6 billion Grain estimate. The 8 million donation shares and the Grain closing consideration remain estimates. Apollo's filing confirms quarterly advance rent on commenced tranches. The modeled quarterly balances reproduce the corrected interest. [SpaceX, November 25 donation announcement](https://ir.spacex.com/updates/releases-details/2026/SpaceX-to-Invest-in-the-Next-Generation-of-Americans-2026-r_LYQ5cH94/) · [T-Mobile, September Form 10-Q, pp. 54–55](https://investor.t-mobile.com/static-files/3b4ce610-da3f-4960-a9dc-f5dcf1d8d4c7#page=54) · [SpaceX, October 26 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm)
- **R4–R5 and R8.** Tesla's filing confirms the **$231 million** of restricted investments and the **$260 million auto and $526 million energy** tariff refunds used in normalization. SpaceX's filing confirms that the **$856 million** EchoStar prepayment transfers from other assets to intangibles at closing. The recalculated effects match the change log, including the zero valuation effect of the reclassification. [Tesla, September Form 10-Q, Notes 3 and 10](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) · [SpaceX, September Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)
- **R6–R7.** The Cursor disclosure establishes sales, and the Starmind authorization and Suncatcher prototype establish regulatory and technical progress. They leave durable software switching costs and protected orbital returns unverified. The revised **10.64%** and **10.50%** returns on new capital reproduce with the established Connectivity contribution carrying the premium. [SpaceX, September Form 10-Q, Note 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) · [FCC, Starmind authorization](https://eu-assets.contentstack.com/v3/assets/blt23eb5bbc4124baa6/bltf4cdf2af47159e12/6b071c5f5506bb38bca5b0ec/FCC_report_and_order_on_SpaceX_Starmind_AI_constellation_11-25-2026.pdf) · [Google Research, October 30 prototype result](https://blog.google/innovation-and-ai/models-and-research/google-research/project-suncatcher-satellite-response/) · [Helios Towers, Q3 update, p. 6](https://www.heliostowers.com/media/xzakdwok/helios-towers-rns-q3-2026.pdf#page=6)
- **C9–C10.** The Cochise application and issuer letter substantiate the approval and grid-prepayment conditions. The Terafab record substantiates a proposed fab. These conditions have no separate modeled cash-flow effect. [Cochise County, SU26-22 application](https://www.cochise.az.gov/DocumentCenter/View/28998/SU26-22-191-Data-Center-and-BESS-PDF#page=1) · [SpaceX, November 24 letter, pp. 1 and 3](https://content.spacex.com/cms-assets/assets/SpaceX%20Letter%20to%20Commission%20SU26-22%20-Final%20%28letter%20only%29.pdf#page=3) · [Texas Comptroller, Terafab J0041 recommendation, p. 1](https://assets.comptroller.texas.gov/open-data/jeti/J0041/J0041-terafab-iola-rec.pdf#page=1)

All probabilities follow Weigh's increments and sum to **1.00**. The prior change logs reconcile. The displayed values weight to **$19.6656**, which rounds to the same cent as the unrounded model. The final JSON parses and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Connectivity Cash Engine | 0.35 | $17.25 |
| B | Terrestrial Compute Platform | 0.30 | $30.81 |
| C | Software Workflow Platform | 0.05 | $24.88 |
| D | Orbital Compute Network | 0.03 | $35.62 |
| E | Connectivity Advantage Erodes | 0.15 | $2.57 |
| F | Tesla Combination | 0.10 | $16.87 |
| G | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value $19.67 per share**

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
  {"name": "Connectivity Cash Engine", "probability": 0.35, "fair_value": 17.25},
  {"name": "Terrestrial Compute Platform", "probability": 0.30, "fair_value": 30.81},
  {"name": "Software Workflow Platform", "probability": 0.05, "fair_value": 24.88},
  {"name": "Orbital Compute Network", "probability": 0.03, "fair_value": 35.62},
  {"name": "Connectivity Advantage Erodes", "probability": 0.15, "fair_value": 2.57},
  {"name": "Tesla Combination", "probability": 0.10, "fair_value": 16.87},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```