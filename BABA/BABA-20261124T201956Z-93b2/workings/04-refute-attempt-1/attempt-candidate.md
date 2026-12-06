# Alibaba Group Holding Limited — Refute

Valuation date: **24 November 2026**

## Conclusion

The corrected probability-weighted value is **US$115.74 per ADS**, down from **US$116.42**. Probabilities and outcome definitions remain unchanged.

Four findings were applied:

- A 23 November equity-award grant was omitted from diluted shares.
- O3’s period-1 capex assumption contradicted the latest run rate and its own cloud-growth premise.
- Discount-rate sensitivities incorrectly moved peer-benchmarked `R` as well as `r`.
- Alibaba’s historical ROIC was calculated on a denominator inconsistent with the cited peers.

`[S]` denotes a sourced figure, `[D]` a derivation, and `[J]` a judgment. The independent calculation is reproducible in [04-refute-dcf-audit.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261124T201956Z-93b2/workings/04-refute-dcf-audit.ps1:1).

## Findings

### Baseline and one-offs

The trailing baseline independently reconciles to:

| Line | Recomputed TTM |
|---|---:|
| Revenue | RMB1,068,695m `[D]` |
| Operating income | RMB54,074m `[D]` |
| Net income | RMB113,997m `[D]` |
| D&A-like proxy | RMB51,993m `[D]` |
| Capex | RMB174,041m `[D]` |
| Working-capital investment proxy | RMB48,685m `[D]` |
| SBC | RMB14,682m `[D]` |
| Product-development expense | RMB79,598m `[D]` |
| Interest and investment income | RMB132,353m `[D]` |
| Goodwill impairment | RMB13,973m `[D]` |
| Book debt at 30 September 2026 | RMB267,209m `[D]` |

The arithmetic is FY2026 minus the six months ended September 2025 plus the six months ended September 2026. The annual figures come from Alibaba’s FY2026 consolidated statements, and the interim comparatives and current period come from the September 2026 release. The large investment-income and goodwill-impairment figures confirm that reported net income is not a clean operating baseline; the model appropriately forecast from operating income and excluded investment income attributable to separately added assets. SBC remains an operating expense and is never added back. [Alibaba FY2026 Form 20-F, consolidated income statements F-5, cash flows F-12, and SBC table in Item 5](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm); [Alibaba September 2026 results, six-month income statements, non-GAAP reconciliations and capital-expenditure section](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm). Retrieved 24 November 2026.

### Discount rate and probabilities

The newest available Treasury observation at the valuation date was the **4.92%** nominal ten-year par yield on 23 November 2026. Damodaran’s 1 November 2026 trailing-twelve-month adjusted-payout implied ERP was **4.41%**. Their unrounded decimal sum is therefore:

`r = 0.0492 + 0.0441 = 0.0933`, or **9.33% `[D]`**.

The five probabilities sum exactly to **1.00 `[D]`**. The Federal Reserve’s newest H.10 RMB observation was **RMB6.6770/US$ on 20 November 2026 `[S]`**, matching the model.

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026 table, 23 November row and ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); [Federal Reserve H.10, China yuan row, 20 November column](https://www.federalreserve.gov/releases/h10/current/). Retrieved 24 November 2026.

Because the valuation date and retrieval date are the same, there is no post-valuation interval to search. The latest pre-date Alibaba filing found was the 23 November award grant discussed below.

### Diluted shares

The model used:

- 19,901,959,514 issued ordinary shares;
- 27,424,000 outstanding option shares; and
- 192,264,069 outstanding RSU shares.

That produced **2,515.205948m ADS-equivalent shares `[D]`** after dividing by eight.

On 23 November, Alibaba granted an additional **3,947,118 RSUs `[S]`**, to be satisfied by newly issued shares. Applying the model’s existing maximum-disclosed-overhang convention adds 493,389.75 ADS equivalents:

`(19,901,959,514 + 27,424,000 + 192,264,069 + 3,947,118) / 8`

= **2,515.699338m ADS-equivalent shares `[D]`**.

The grant remains subject to acceptance and vesting, but the model already includes outstanding unvested RSUs on the same full-overhang basis. Excluding only this grant would be inconsistent. [Alibaba, October 2026 Monthly Return, pp. 2–6](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501539.pdf); [Alibaba 23 November 2026 Form 6-K, Exhibit 99.1, “Grant of Awards,” pp. 1–2](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130757/tm2630460d1_ex99-1.htm). Retrieved 24 November 2026.

The correction reduces weighted value by **US$0.022832 per ADS `[D]`**.

### Period 1

The annualized September-half revenue launch point is RMB1,080,944m. Period-1 revenue implied by the segment forecasts is:

| ID | Period-1 revenue | Growth from annualized H1 base |
|---|---:|---:|
| O1 | RMB1,234,680m | 14.22% `[D]` |
| O2 | RMB1,185,859m | 9.71% `[D]` |
| O3 | RMB1,119,296m | 3.55% `[D]` |
| O4 | RMB1,153,716m | 6.73% `[D]` |

Alibaba gave no numeric consolidated forward-revenue guidance. These revenue paths do not contradict the latest run rate: six-month consolidated revenue grew 9%, while external cloud revenue grew 56%. Their differences belong to the outcomes.

O3’s capex did not pass the same test. The model assigned a **12%** period-1 capex ratio even though:

- September-quarter capex was RMB50,477m on RMB271,519m revenue, or **18.59% `[D]`**;
- six-month capex was RMB118,155m on RMB540,472m revenue, or **21.86% `[D]`**; and
- O3 still assumes 30% first-year cloud growth and says cloud remains viable.

Commerce displacement provides no cause for an immediate collapse in infrastructure investment while cloud grows that quickly. Period-1 O3 capex is therefore corrected to **20% `[J]`**, within the latest quarterly and half-year range. Periods 2–10 remain exactly as modeled. [Alibaba September 2026 results, “Capital Expenditures,” September-quarter summary and “Capital Expenditure and Capital Commitment”](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm). Retrieved 24 November 2026.

This reduces O3 from US$44.97 after the share correction to **US$40.62**, reducing weighted value by **US$0.653236 per ADS `[D]`**.

### Owner cash flow, balance sheets and terminal values

I independently rebuilt every annual period from the segment-growth and ratio inputs. The calculation uses:

`owner cash flow = net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`

Interest is charged on opening debt, net borrowing equals `L × net investment`, and SBC is included in operating margin without an addback. All forty annual operating balance sheets balance with an exact zero residual. Discount factors were built by repeated decimal multiplication; the control calculation `0.9 × 0.9 = 0.81` passed.

The corrected schedules summarize as follows:

| ID | P1 owner CF | P10 owner CF | PV periods 1–10 | P11 NOPAT | `g/R` | P11 net investment | P11 owner CF | PV terminal | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (119,442) | 385,290 | 784,954 | 487,056 | 26.67% | 129,882 | 361,643 | 2,780,737 | 4,057,126 |
| O2 | (85,270) | 183,438 | 397,610 | 254,544 | 30.77% | 78,321 | 175,495 | 1,349,410 | 2,238,454 |
| O3 | (111,717) | 28,392 | (96,299) | 75,900 | 42.87% | 32,540 | 37,344 | 287,142 | 682,279 |
| O4 | (108,281) | 35,899 | (239,300) | 96,901 | 36.36% | 35,237 | 54,966 | 422,645 | 674,779 |

Amounts are RMB millions and derived. Each equity value includes RMB491,434.8m of modeled excess assets. Each terminal investment equals exactly `(4% / R) × P11 NOPAT`. No going-concern equity value required the zero floor.

### Rate sensitivities

The model changed `R` by the same 100 basis points as `r`. That changes two inputs, although the requested sensitivity says to value again at `r ± 100 bp`.

For O1, O2 and O4, `R` is a separately benchmarked operating return—15%, 13% and 11%—and should remain fixed while only the discount rate changes. O3 has no terminal moat, so the policy explicitly requires `R = r`; its `R` therefore changes with `r`.

Correcting this formula makes the rate sensitivities wider but does not alter any base value. The original formula is visible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261124T201956Z-93b2/workings/03-model-dcf.ps1:355).

### Historical ROIC

The model calculated Alibaba FY2026 ROIC using gross debt plus common equity, but calculated Microsoft and Amazon ROIC after deducting cash and short-term investments. Those results were not comparable.

Using the same denominator convention:

- FY2026 NOPAT = `50,150 × (1 − 30,045 / 129,387)` = RMB38,504.7m `[D]`;
- FY2025 invested capital = `196,852 + 1,009,858 − 374,313` = RMB832,397m `[D]`;
- FY2026 invested capital = `214,142 + 1,060,886 − 286,840` = RMB988,188m `[D]`;
- average invested capital = RMB910,292.5m `[D]`; and
- corrected historical ROIC = **4.230% `[D]`**, versus the modeled 3.103%.

The cash and short-term-investment balances are in Alibaba’s VIE/consolidation tables; operating income, tax and capital balances are in the audited statements. [Alibaba FY2026 Form 20-F, consolidated statements and VIE financial-information tables](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm). Retrieved 24 November 2026.

This benchmark correction does not change value. `R` is a prospective return on new capital conditional on each outcome’s moat, not a formula based on historical Alibaba ROIC. The corrected historical result remains well below `r`, reinforcing rather than contradicting the model’s caution.

### Outcomes and probabilities

The outcome partition survives review:

- O1 requires a new integrated AI strategic moat.
- O2 assumes existing commerce and cloud barriers persist independently, without that new moat.
- O3 is caused by failure of commerce customer captivity.
- O4 assumes commerce captivity survives but cloud/AI economics fail.
- O5 requires a binding action that damages the shareholder claim.

Thus O1 is not merely a high version of O2, and O3/O4 are separated by which moat fails. A simultaneous commerce-and-cloud failure remains a lower tail of O3. Default or liquidation still lacks balance-sheet support. No probability rationale contradicts the sourced evidence, and probabilities remain unchanged.

### Moats, margins and `R`

The terminal moat gate also survives:

- O1’s 15% `R` is conditional on the outcome-specific integrated AI barrier actually emerging.
- O2’s 13% `R` rests on both marketplace captivity and cloud scale surviving.
- O3 has no qualifying consolidated moat and correctly uses `R = r`.
- O4’s 11% `R` rests only on the surviving commerce barrier, which remains large enough to affect consolidated economics.

The period-10 margins—21%, 15%, 6% and 7%—are judgments, but the cited benchmarks do not disprove them. Microsoft produced a 46.8% consolidated FY2026 margin; Amazon produced a 13.9% September-quarter 2026 consolidated margin; and JD Retail produced a 5.8% margin. O1 is below the integrated-software benchmark, O2 is near the commerce/cloud benchmark, and O3/O4 are near the large-scale retail benchmark. [Microsoft 2026 Annual Report, total revenue and operating income](https://www.microsoft.com/investor/reports/ar26/); [Amazon Q3 2026 Form 10-Q, segment and consolidated results, p. 24](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm); [JD.com Q3 2026 results, JD Retail operating margin](https://ir.jd.com/news-releases/news-release-details/jdcom-announces-third-quarter-2026-results). Retrieved 24 November 2026.

The evidence does not establish that these margins will occur; that uncertainty is already represented by the outcomes.

## Corrections and retained limitations

1. **Diluted shares:** corrected from 2,515.205948m to **2,515.699338m ADS equivalents**.

2. **O3 period-1 capex:** corrected from 12% to **20%**. Every later O3 input is unchanged.

3. **Rate sensitivities:** O1, O2 and O4 hold `R` fixed; O3 continues to set `R = r`.

4. **Historical ROIC:** corrected from 3.103% to **4.230%**; no valuation effect.

5. **O5 recovery retained at zero:** Alibaba’s parent-only balance sheet had only RMB351m cash and RMB4,456m due from subsidiaries against RMB297,670m liabilities, while RMB1,353,652m of assets represented interests in subsidiaries and VIEs. If the defining fracture removes those interests, standalone recovery is zero. A less severe ring-fencing event could leave substantial value, but no primary evidence establishes a recovery percentage. The challenge to zero is therefore rejected; zero remains a conservative outcome judgment, not a sourced fact. [Alibaba FY2026 Form 20-F, Note 30, parent-only condensed balance sheets F-78 and cash flows F-79](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

6. **Restricted-assets reserve retained:** RMB344,580m is legally restricted net assets, not a specifically identified cash account. Alibaba separately described RMB487,929m of September liquid investments as unrestricted for withdrawal and use. Adding the reserve back is nevertheless unsupported because “withdrawal and use” does not establish dividend capacity to the Cayman parent, and no September distribution-ready figure exists. The full deduction remains a conservative proxy and a material limitation. [Alibaba FY2026 Form 20-F, Note 26, F-72](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm); [Alibaba September 2026 results, liquidity section](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm).

7. **Policy limitations retained:** constant shares ignore future awards and equity raises; owners fund forecast shortfalls without modeled issuance; strategic investments are added at carrying value; and no precise post-September cash movement is available. These are model policies or unresolved measurement limits, not reproduced errors.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The valuation-date share count omitted the 23 November grant of 3,947,118 new-share-settled RSUs; Alibaba Form 6-K, Exhibit 99.1, pp. 1–2 | Confirmed — applied | **−$0.023/ADS** |
| R2 | Calculation error | The `r ±100 bp` sensitivities also moved peer-benchmarked `R` for moat outcomes, changing two inputs; model script lines 355–358 | Confirmed — applied | $0.000 |
| R3 | Calculation error | Alibaba ROIC used gross debt plus equity while the cited peer ROICs deducted cash and investments; FY2026 Form 20-F statements and consolidation tables | Confirmed — applied | $0.000 |
| R4 | Assumption | O3 cut period-1 capex to 12% despite 18.6% quarterly and 21.9% half-year run rates and 30% assumed cloud growth; September 2026 results, capex sections | Confirmed — applied | **−$0.653/ADS** |
| R5 | Assumption | The objection that O5 must have positive recovery is not established because parent liabilities exceed standalone assets once impaired subsidiary/VIE interests are removed; FY2026 Form 20-F Note 30 | Rejected | $0.000 |
| R6 | Assumption | The objection that all RMB344.58bn of restricted net assets should be added back is unsupported because unrestricted use does not establish parent dividend capacity; FY2026 Form 20-F Note 26 and September results | Rejected | $0.000 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated AI | $241.58 | **$241.53** |
| O2 Durable Engines | $133.29 | **$133.26** |
| O3 Commerce Displacement | $44.98 | **$40.62** |
| O4 AI Capital Trap | $40.18 | **$40.17** |
| O5 Claim Fracture | $0.00 | **$0.00** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $303.28 | $199.66 | $224.94 | $118.02 |
| O2 | $163.30 | $112.87 | $122.67 | $85.41 |
| O3 | $44.72 | $37.48 | $35.08 | $30.92 |
| O4 | $48.79 | $34.53 | $33.66 | $6.18 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated AI | 0.20 | $241.53 |
| O2 | Durable Engines | 0.40 | $133.26 |
| O3 | Commerce Displacement | 0.15 | $40.62 |
| O4 | AI Capital Trap | 0.20 | $40.17 |
| O5 | Claim Fracture | 0.05 | $0.00 |
|  | **Probability-weighted conclusion** | **1.00** | **$115.74** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.20 → 0.20 | $241.58 → $241.53 |
| R1 | O2 | 0.40 → 0.40 | $133.29 → $133.26 |
| R1 | O3 | 0.15 → 0.15 | $44.98 → $44.97 |
| R1 | O4 | 0.20 → 0.20 | $40.18 → $40.17 |
| R4 | O3 | 0.15 → 0.15 | $44.97 → $40.62 |