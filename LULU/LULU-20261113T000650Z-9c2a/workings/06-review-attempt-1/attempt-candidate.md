# LULU final review

The corrected model recomputes without a valuation difference. O1 and O2 match Refute exactly; probabilities total 1.00; weighted fair value is **$119.05 per share [D]**. Compare changed no valuation or probability.

One small error was fixed: Model described period 1 as containing 11/91 of the following Q4; the November 13, 2026–November 12, 2027 interval contains 12/91. This affected only a diagnostic fiscal-year back-solve, not the driver-based DCF schedules or values.

Tags: **[SF]** sourced fact; **[D]** derived calculation; **[J]** judgment. Schedule figures are USD millions except per-share values, percentages, and discount factors.

## Constants and baseline controls

`r = 5.10% + 4.41% = 9.51% [D]`; valuation date November 12, 2026; diluted shares 110.731025 million [D]; excess assets $181.837 million [D/J]; financial debt and `L` are zero. The rate sources remain the [U.S. Treasury Daily Treasury Par Yield Curve Rates, November 12, 2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran Online, November 1, 2026 implied ERP entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The unchanged TTM baseline rechecks as follows:

| Line | FY2025 + current H1 − prior H1 | TTM [D] |
|---|---:|---:|
| Revenue | 11,102.600 + 4,887.234 − 4,895.879 | 11,093.955 |
| Net income attributable to common | 1,579.183 + 524.271 − 685.477 | 1,417.977 |
| D&A | 496.228 + 277.667 − 234.244 | 539.651 |
| Capex | 680.802 + 277.056 − 330.161 | 627.697 |
| Working-capital investment | 25.261 + 129.817 − 377.031 | (221.953) |
| Other reinvestment | 70.351 + 40.626 − 33.330 | 77.647 |
| **Owner cash** | NI + D&A − capex − WC − other | **1,474.237** |

The inputs come from the [SEC FY2025 Form 10-K, accession 0001397187-26-000020, statements pp. 44–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) and [SEC Q2 FY2026 Form 10-Q, accession 0001397187-26-000127, statements pp. 3–7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), rechecked November 12, 2026 at 19:04 CST.

The Q2 balance sheet also confirms R2. Working capital already deducts the $366.649 million current lease liability; deducting it again from the ROU asset understated invested capital:

| Invested-capital control | Amount [D] |
|---|---:|
| Previously calculated August 2 invested capital | 4,034.788 |
| Correct August 2 invested capital | 4,401.437 |
| Understatement | 366.649 |
| Pre-valuation net investment | 110.000 |
| **Opening valuation-date invested capital** | **4,511.437** |

Because debt remains zero, this correction has no DCF effect.

## Recomputed changed schedules

Owner cash equals net income + D&A − capex − working-capital investment − other reinvestment. Net borrowing is zero.

### O1 — Product Renewal

| t / end date | Revenue | Op. margin | Net income | D&A | Capex | ΔWC | Other | Net investment | Owner cash | Ending IC | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-12 | 10,741.5 | 13.50% | 1,015.1 | 558.6 | 698.2 | 53.7 | 53.7 | 247.1 | 768.0 | 4,758.5 | 1.0951 | 701.3 |
| 2 / 2028-11-12 | 11,306.1 | 16.50% | 1,305.9 | 565.3 | 701.0 | 56.5 | 56.5 | 248.7 | 1,057.1 | 5,007.2 | 1.1992 | 881.5 |
| 3 / 2029-11-12 | 12,128.5 | 19.00% | 1,617.7 | 582.2 | 715.6 | 60.6 | 60.6 | 254.7 | 1,363.0 | 5,261.9 | 1.3133 | 1,037.8 |
| 4 / 2030-11-12 | 13,046.4 | 21.00% | 1,926.0 | 600.1 | 743.6 | 65.2 | 65.2 | 274.0 | 1,652.1 | 5,535.9 | 1.4382 | 1,148.7 |
| 5 / 2031-11-12 | 13,904.2 | 22.00% | 2,153.5 | 611.8 | 778.6 | 69.5 | 69.5 | 305.9 | 1,847.6 | 5,841.8 | 1.5750 | 1,173.1 |
| 6 / 2032-11-12 | 14,680.2 | 22.50% | 2,328.6 | 631.2 | 836.8 | 73.4 | 66.1 | 345.0 | 1,983.7 | 6,186.8 | 1.7247 | 1,150.1 |
| 7 / 2033-11-12 | 15,399.4 | 22.50% | 2,442.7 | 646.8 | 908.6 | 69.3 | 61.6 | 392.7 | 2,050.0 | 6,579.5 | 1.8888 | 1,085.4 |
| 8 / 2034-11-12 | 16,060.9 | 22.30% | 2,525.0 | 674.6 | 979.7 | 64.2 | 64.2 | 433.6 | 2,091.4 | 7,013.1 | 2.0684 | 1,011.1 |
| 9 / 2035-11-12 | 16,633.7 | 22.10% | 2,591.6 | 698.6 | 1,031.3 | 66.5 | 66.5 | 465.7 | 2,125.9 | 7,478.8 | 2.2651 | 938.5 |
| 10 / 2036-11-12 | 17,164.5 | 22.00% | 2,662.2 | 720.9 | 1,081.4 | 68.7 | 68.7 | 497.8 | 2,164.4 | 7,976.6 | 2.4805 | 872.6 |

### O2 — Global Rebalance

| t / end date | Revenue | Op. margin | Net income | D&A | Capex | ΔWC | Other | Net investment | Owner cash | Ending IC | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-12 | 10,477.5 | 12.50% | 916.8 | 555.3 | 649.6 | 52.4 | 52.4 | 199.1 | 717.7 | 4,710.5 | 1.0951 | 655.4 |
| 2 / 2028-11-12 | 10,686.2 | 14.00% | 1,047.2 | 555.7 | 651.9 | 53.4 | 53.4 | 203.0 | 844.2 | 4,913.5 | 1.1992 | 704.0 |
| 3 / 2029-11-12 | 10,984.0 | 15.50% | 1,193.5 | 560.2 | 659.0 | 54.9 | 54.9 | 208.7 | 984.8 | 5,122.2 | 1.3133 | 749.8 |
| 4 / 2030-11-12 | 11,329.4 | 16.50% | 1,312.3 | 566.5 | 657.1 | 56.6 | 56.6 | 203.9 | 1,108.4 | 5,326.2 | 1.4382 | 770.7 |
| 5 / 2031-11-12 | 11,716.6 | 17.00% | 1,400.3 | 574.1 | 679.6 | 58.6 | 58.6 | 222.6 | 1,177.6 | 5,548.8 | 1.5750 | 747.7 |
| 6 / 2032-11-12 | 12,118.2 | 17.50% | 1,493.0 | 581.7 | 715.0 | 60.6 | 54.5 | 248.4 | 1,244.5 | 5,797.2 | 1.7247 | 721.6 |
| 7 / 2033-11-12 | 12,510.2 | 17.80% | 1,569.9 | 588.0 | 750.6 | 56.3 | 50.0 | 269.0 | 1,300.9 | 6,066.2 | 1.8888 | 688.8 |
| 8 / 2034-11-12 | 12,889.6 | 17.80% | 1,617.5 | 605.8 | 799.2 | 51.6 | 51.6 | 296.5 | 1,321.1 | 6,362.6 | 2.0684 | 638.7 |
| 9 / 2035-11-12 | 13,254.1 | 17.75% | 1,658.6 | 622.9 | 848.3 | 53.0 | 53.0 | 331.4 | 1,327.2 | 6,694.0 | 2.2651 | 586.0 |
| 10 / 2036-11-12 | 13,613.4 | 17.75% | 1,703.5 | 639.8 | 884.9 | 54.5 | 54.5 | 353.9 | 1,349.6 | 7,047.9 | 2.4805 | 544.1 |

### Terminal and valuation reconciliation

| ID | `g` | Terminal revenue | Margin | Net income | D&A | Capex | ΔWC | Other | Pre-R1 investment | Final investment | Owner cash | RONIC | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.00% | 17,679.4 | 22.00% | 2,742.1 | 742.5 | 1,113.8 | 70.7 | 70.7 | 512.7 | **865.0** | 1,877.1 | **9.51%** | 11,624.2 |
| O2 | 2.75% | 13,987.7 | 17.75% | 1,750.4 | 657.4 | 909.2 | 56.0 | 56.0 | 363.7 | **506.2** | 1,244.2 | **9.51%** | 7,420.2 |

| ID | Refute value | Review recomputation | Difference | Explicit PV | Terminal PV | Excess assets | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 196.929685 | 196.929685 | 0.000000 | 10,000.231 | 11,624.158 | 181.837 | 21,806.226 |
| O2 | 130.123554 | 130.123554 | 0.000000 | 6,806.656 | 7,420.222 | 181.837 | 14,408.715 |

The reproducible calculations, assertions, capital roll-forwards and JSON validation are in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261113T000650Z-9c2a/workings/06-review-recompute.ps1:32).

## Period-1 timing correction

The original diagnostic used 72.7473% of fiscal 2027, corresponding to 11/91 of its Q4. The correct fraction is:

`69% + 31% × 12/91 = 73.087912% [D]`.

| ID | Period-1 revenue, unchanged | Prior implied FY2027 | Correct implied FY2027 | DCF effect |
|---|---:|---:|---:|---:|
| O1 | 10,741.5 | 10,858.8 | 10,808.2 | 0.00 |
| O2 | 10,477.5 | 10,495.9 | 10,447.0 | 0.00 |
| O3 | 9,685.3 | 9,688.3 | 9,643.1 | 0.00 |
| O4 | 8,538.3 | 8,595.0 | 8,554.9 | 0.00 |

This changes only the implied fiscal-year diagnostic because the DCF’s period-1 revenue comes directly from segment growth drivers; the back-solve is not used by the valuation.

## Applied-change audit

- **R1 confirmed.** The FY2025 filing states that exclusive product-technology protection is limited and that rivals can offer similar performance, styling and lower-priced imitations. Q2 then reported global comparable sales down 9%, Americas down 12%, and deterioration in traffic, conversion and average order value. That evidence supports removing unmeasured companywide terminal excess returns, while leaving explicit-period recovery possible. [SEC FY2025 Form 10-K, Item 1A, “Competition”](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC Q2 FY2026 Form 10-Q, MD&A pp. 20–30](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm). Recomputed effects: O1 −$19.702963, O2 −$7.673514, weighted −$7.491176 per share [D].

- **R2 confirmed.** The Q2 balance sheet, p. 3, supports the ROU asset and current and non-current lease liabilities. The $366.649 million double deduction reproduces exactly. Value effect is $0 because debt and `L` remain zero.

- **R3 confirmed.** Recomputing the sensitivity while holding period-5 consolidated growth and all period-5 operating and reinvestment ratios gives O1 $430.94, O2 $149.04, O3 $82.01 and O4 $19.00; weighted sensitivity changes from $132.78 to $182.32. Base values remain unchanged.

- **C7 confirmed.** The company appointed Ben Hallam Chief Brand Officer effective November 9 and Emily Sunderland Chief Strategy Officer effective November 23. The announcement supports updating the vacancy description but not changing execution probabilities or cash flows. [lululemon, “lululemon Appoints Chief Brand Officer and Chief Strategy Officer,” appointment paragraphs](https://corporate.lululemon.com/newsroom/press-releases/2026/11-06-2026-210533141). Value effect is $0.

SEC sources were rechecked November 12, 2026 at 19:04 CST; the appointment release was rechecked during the Compare source audit at 19:16–19:24 CST.

### Prior applied-change check

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 24% → 24% | $216.63 → **$196.93** |
| R1 | O2 | 36% → 36% | $137.80 → **$130.12** |
| R2 | All | Unchanged | Base values unchanged |
| R3 | All | Unchanged | Base values unchanged; weighted sensitivity $132.78 → $182.32 |
| C7 | All | Unchanged | Values unchanged |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 0.24 | $196.93 |
| O2 | Global Rebalance | 0.36 | $130.12 |
| O3 | Managed Contraction | 0.28 | $79.55 |
| O4 | Brand Unwind | 0.12 | $22.23 |

**Weighted fair value: $119.05 per share [D]**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Model’s period-1 timing diagnostic included 11/91 of the following Q4. November 13 through November 12 includes 12/91, changing the fiscal-2027 diagnostic fraction from 72.7473% to 73.0879%. The diagnostic is back-solved from, and does not feed, period-1 schedule revenue. | Confirmed | Yes | O1/O2/O3/O4 and weighted **$0.00 exact**; diagnostic amounts corrected above. |

```json
[
  {"name": "Product Renewal", "probability": 0.24, "fair_value": 196.93},
  {"name": "Global Rebalance", "probability": 0.36, "fair_value": 130.12},
  {"name": "Managed Contraction", "probability": 0.28, "fair_value": 79.55},
  {"name": "Brand Unwind", "probability": 0.12, "fair_value": 22.23}
]
```