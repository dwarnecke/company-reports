# Fiserv, Inc. (FISV) — Review

The final weighted fair value is **$80.67 per Nasdaq common share** as of November 30, 2026. The five printed outcome values produce **$80.6730** before rounding. Compare’s **$80.68** came from weighting the unrounded values, which produce **$80.675566955**. The review uses the printed values as required.

## Recalculation and source checks

I reran all five outcomes from the Model drivers with the Refute corrections applied in sequence. The four operating cases reproduced **$93.643622, $111.944558, $65.192645 and $51.937852** per share. Financing Restructuring reproduced **−$13.016129** before the floor and **$0.00** after it. The recalculation verified the November opening balances, all 40 annual operating balance sheets, year-end cash-flow timing, period-11 reinvestment at \(g/R\) times NOPAT, discounting, and all four sensitivities for each outcome. The discount rate is **9.34%**, from the November 30 Treasury yield of **4.93%** and the November 1 adjusted-payout equity premium of **4.41%**. [Review calculation](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261130T210910Z-51db/workings/06-review-check.ps1) · [U.S. Treasury, November 30 Daily Treasury Par Yield Curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, November 1 U.S. implied equity premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1.** The credit agreement supports removing the blanket **$763 million** operating-lease deduction from the capacity estimate. Section 1.04(c) addresses qualifying operating leases, and §6.05 sets the base covenant at 3.75×. Using those terms as a capacity proxy reproduces D’s period-3 and period-4 net borrowing of **$131.0 million and $199.2 million** and the **+$0.039221617** full-precision weighted effect. [Fiserv August 2025 Credit Agreement, §§1.04(c) and 6.05](https://www.sec.gov/Archives/edgar/data/798354/000119312525179106/d12309dex41.htm) · [Fiserv FY2025 Form 10-K, Note 11, Lease Liabilities](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm)
- **R2.** Allocating one-twelfth of period-1 interest to December uses the November opening debt consistently. The correction lowers December tax by **$0.001645 million** in each operating outcome and adds **$0.000002678** to full-precision weighted value. The audit script linked here is the correct destination for the two placeholder references in Refute. [Fiserv November 3 earnings call, CFO tax outlook](https://stockanalysis.com/stocks/fisv/transcripts/726147-q3-2026/) · [Original Model calculation](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261130T210910Z-51db/workings/03-model-dcf.ps1) · [Refute audit calculation](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261130T210910Z-51db/workings/04-refute-audit.ps1)
- **R3.** The 10-Q reports the **$99 million** swap liability separately from the adjustment to hedged note principal. Including the September mark in the recovery estimate raises claims to **$27,446 million** and reproduces the zero common recovery. [Fiserv September 2026 Form 10-Q, Notes 7, 8 and 10](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm)
- **C5.** Fiserv confirms U.S. availability of the Clover e-commerce tools, and DoorDash documents the Clover integration alongside other providers. The evidence supports the added B and C tests for adoption and who retains the economics. It supplies no fee or retention data that warrant a model input change. [Fiserv November 10 Clover launch, availability paragraph](https://investors.fiserv.com/news-releases/news-release-details/clover-helps-small-businesses-get-discovered-and-sell-anywhere) · [DoorDash DashOS, technology integrations](https://about.doordash.com/en-us/news/dashos) · [DoorDash Merchant Support, Clover integration](https://help.doordash.com/en-us/merchants/article/integrate-doordash-with-your-clover-pos)

Sources were reopened November 30, 2026. The probabilities total **1.00** in valid 0.05 increments. The recorded before-and-after entries for R1–R3 and C5 match the recalculation. The final JSON parses with the requested fields and reproduces **$80.67** from the same printed inputs. [Review calculation and validation](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261130T210910Z-51db/workings/06-review-check.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Franchise Repair | 0.40 | $93.64 |
| B | Workflow Adoption | 0.20 | $111.94 |
| C | Merchant Commoditization | 0.20 | $65.19 |
| D | Core Displacement | 0.15 | $51.94 |
| E | Financing Restructuring | 0.05 | $0.00 |

**Weighted fair value** **$80.67 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s displayed aggregate used unrounded values, while its printed outcome rows weight to $80.6730. [Compare outcome table](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261130T210910Z-51db/05-compare.md:102) | Confirmed, applied | −$0.01 |
| V2 | Calculation error | Two Refute references used a placeholder path for the audit calculation. [Refute audit calculation](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261130T210910Z-51db/workings/04-refute-audit.ps1) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Franchise Repair", "probability": 0.40, "fair_value": 93.64},
  {"name": "Workflow Adoption", "probability": 0.20, "fair_value": 111.94},
  {"name": "Merchant Commoditization", "probability": 0.20, "fair_value": 65.19},
  {"name": "Core Displacement", "probability": 0.15, "fair_value": 51.94},
  {"name": "Financing Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```