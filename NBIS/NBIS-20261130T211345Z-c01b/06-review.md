# Nebius Group N.V. | Review | November 30, 2026

**Final fair value is $90.36 per Nasdaq Class A share.** The independent rebuild reproduced every outcome value and all seven change-log entries from Refute and Compare. Review found no errors requiring a fix.

## Recalculation

I rebuilt all 40 annual periods for A–D from the original driver inputs and rebuilt E from its recovery assumptions. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. The 4.93% Treasury par yield and 4.41% implied equity risk premium give an exact 9.34% discount rate. Repeated multiplication gives a year-10 discount divisor of 2.442253. Each operating balance sheet balanced, and the four sensitivity tests reproduced the earlier results. [Review recomputation script](/C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261130T211345Z-c01b/workings/06-review-recompute.ps1), [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, Equity Risk Premiums, November 1 adjusted-payout estimate](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

The filed periods reproduced trailing revenue of $2,189.8 million, operating loss of $503.5 million, net income of $124.5 million, and cash capex of $17,486.7 million. The first-year stub reproduced revenue of $11.303 billion for A, $10.959 billion for B, $10.787 billion for C, and $7.992 billion for D. The E recovery calculation produced $13.512 billion of recoverable assets against $21.411 billion of claims. The resulting per-share values matched Compare. Before the equity floor, C, D and E were worth **−$125.83, −$103.24 and −$22.15**, respectively. [Nebius FY2025 Form 20-F, consolidated statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm), [Nebius September 2026 interim statements, pp. F-2–F-8 and Notes 4, 7 and 12](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm), [Nebius Q3 shareholder letter, Outlook](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)

## Applied findings checked

Public sources were reopened November 30, 2026. Valuation effects below are derived from the independently rebuilt cases.

- **R1 and R2 — Capex and terminal debt service.** R1 restores the constant capex ratio between periods 10 and 11 and adds **$0.05** per share to weighted value. For example, A’s corrected $23.508565 billion of period-10 capex grows 3% to $24.213822 billion in period 11. For R2, I discounted 580 years of explicit terminal cash flows, rolling debt and cash tax forward each year. This reproduced the corrected terminal values and the sensitivity effects. R2’s standalone effect on weighted base value rounds to **$0.00**. [Original model formulas](/C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261130T211345Z-c01b/workings/03-model-dcf.ps1), [Refute terminal reconciliation](/C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261130T211345Z-c01b/workings/04-refute-valuation.ps1:192)
- **R3 — Partner Platform return.** Nebius described the partner-funded rollout as small in 2027, and the Palantir announcement still called for integration before customers could access the service. The evidence supports retaining the operating case and setting its terminal return on new capital to **9.34%**. Recomputed period-11 reinvestment was $4.855355 billion and the weighted effect was **−$0.72** per share. [Nebius Q3 shareholder letter, Capacity](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [Nebius and Palantir, September 8 partnership announcement, integration terms](https://nebius.com/newsroom/palantir-and-nebius-partner-to-deliver-a-complete-sovereign-ai-stack-to-palantir-customers)
- **R4 and R5 — Historical return and opening cash.** Removing the filed $45.7 million one-off expense gives FY2025 normalized EBIT of **−$566.0 million** and an ending-capital return of **−11.21%**, with **$0.00** valuation effect. The filed $58.7 million Q3 SBC add-back supports the two-month **$39.13 million estimate** for the pre-valuation cash bridge. That gives estimated November cash of $1.889518 billion and excess assets of $1.815318 billion. R5 adds **$0.05** per share to weighted value. [Nebius FY2025 Form 20-F, Note 15 reconciliation](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm), [Nebius November 12 earnings release, condensed cash-flow statement, SBC row](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-1.htm)
- **C1 — Deployment probability.** NVIDIA’s release confirms more than 200 MW of contracted **Nebius** capacity in Israel. The 200,000-plus GPU figure covers the participating operators as a group. The Nebius-specific confirmation supports Compare’s judgment to move 0.05 from D to C. The release leaves project revenue, timing and financing unquantified. The probability transfer has a **$0.00** effect because both equity values floor at zero. [NVIDIA, November 30 Israel buildout release, partner deployment details](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Partners-Power-Israels-AI-Infrastructure-Buildout/default.aspx)

The probabilities sum to exactly **1.00** and satisfy the Weigh increments. The displayed values produce **$90.364**, which rounds to **$90.36**. The result using unrounded inputs, $90.363272, rounds to the same cent. The JSON array parsed and matched all five table entries.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Cloud | 0.30 | $253.06 |
| B | Partner Platform | 0.10 | $144.46 |
| C | Commodity Compute | 0.45 | $0.00 |
| D | Buildout Retrenchment | 0.10 | $0.00 |
| E | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value** **$90.36 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Cloud", "probability": 0.30, "fair_value": 253.06},
  {"name": "Partner Platform", "probability": 0.10, "fair_value": 144.46},
  {"name": "Commodity Compute", "probability": 0.45, "fair_value": 0.00},
  {"name": "Buildout Retrenchment", "probability": 0.10, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```