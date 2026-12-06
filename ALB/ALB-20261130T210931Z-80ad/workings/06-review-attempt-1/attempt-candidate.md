# 06 Review — Albemarle Corporation (NYSE ALB)

Two timing fixes reduce the November 30, 2026 probability-weighted fair value to **$95.76 per common share**, from **$95.77**. The probabilities remain as set in Weigh.

## Recompute and source checks

The independent rebuild reproduced the Refute and Compare values for A–F before the fixes. It reproduced G’s **−$1.0284 per share** before the common equity floor and **$0.00** after it. The rebuilt operating balance sheets reconcile in every year. Opening invested capital is **$11,297.324 million**, estimated excess assets are **$1,639.461 million**, and the diluted denominator is **136.065489242 million** shares. The **9.34%** discount rate is the sum of Treasury’s **4.93%** November 30 ten-year par yield and Damodaran’s **4.41%** November 1 adjusted-payout premium. [06-review-dcf.ps1](/C:/Users/Dylan/projects/company-reports/ALB/ALB-20261130T210931Z-80ad/workings/06-review-dcf.ps1), [Albemarle, Q3 2026 Form 10-Q, cover, balance sheet and Notes 6, 9, 13 and 15](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm), [U.S. Treasury, November 30 daily par yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I reopened the recorded sources on November 30, 2026 and reproduced the applied findings against the incoming model.

| Finding | Source check | Reproduced effect per share |
|---|---|---:|
| R1 | The engineering report uses calendar years. Blending the reported 2029 and 2030 production figures gives **45.5 kt** for the year ending November 2030. [SRK for Albemarle, Atacama Technical Report Summary, Table 19-9](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex963salardeatacama2025t.htm) | +$0.13764 |
| R2 | Albemarle’s conditional TED investment estimate is **$3.1 billion**. The revised construction and ramp schedule sums to that amount. [Albemarle, TED Project, estimated investment](https://www.albemarle.com/cl/en/dle) | −$0.48087 |
| R3 | The conventional extraction authorization runs through September 2041, sales end in 2043 in the engineering schedule, and the 2044 cash flow consists of working-capital release and closure spending. [SRK for Albemarle, §§1.10 and 12.2 and Table 19-9](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex963salardeatacama2025t.htm), [Corfo, May 2024 agreement, contract term](https://www.corfo.gob.cl/sites/cpp/nacional/15_05_2024_corfo_albemarle/) | +$1.66780 |
| R4 | The filing supports the fixed coupons and maturities and the five annual installments on the **$300 million** interest-free loan. [Albemarle, Q3 2026 Form 10-Q, Note 6 and MD&A Long-Term Debt](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm), [Albemarle, FY2025 Form 10-K, Item 7, debt maturity table](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm) | +$0.93866 |
| C6 | The issuer classifies Antofalla as wholly owned exploration and lists resources without reserves or project NPV. The A and B change-log entries correctly carry the option with zero middle-case project cash flow. [Albemarle, FY2025 Form 10-K, Item 2](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm), [Albemarle, May 2026 Financial Modeling Deep Dive, slide 20](https://s201.q4cdn.com/960975307/files/doc_downloads/2026/Albemarle-Modeling-Deep-Dive_vWeb.pdf#page=20) | $0.00000 |

## Corrected schedules

**V1** aligns the Chile cash proxy removed from the group terminal value with the November 2036 period end. The proxy now uses one-twelfth of the calendar 2035 cash estimate and eleven-twelfths of calendar 2036 after the existing scenario adjustments. The discounted finite site flows retain their original dates. [SRK for Albemarle, Atacama Technical Report Summary, Table 19-9, 2035 and 2036 columns](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex963salardeatacama2025t.htm)

**V2** uses December interest before the December 31 loan installment to separate that month from the January–November tax calculation. Total period-1 interest and the separately estimated December cash tax are the same. The dated split slightly reduces January–November cash tax and raises period-1 owner cash flow. [Albemarle, Q3 2026 Form 10-Q, MD&A Long-Term Debt, interest-free loan terms](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm)

All amounts below are derived and in USD millions. [06-review-dcf.ps1](/C:/Users/Dylan/projects/company-reports/ALB/ALB-20261130T210931Z-80ad/workings/06-review-dcf.ps1)

| ID | P10 Chile cash proxy before → after | PV of Chile continuation removed before → after | December interest before → after | P1 cash tax before → after | P1 owner cash before → after |
|---|---:|---:|---:|---:|---:|
| A | 58.386 → 58.563 | 358.249 → 359.338 | 5.491 → 5.193 | 202.149 → 202.080 | 945.451 → 945.520 |
| B | 105.123 → 105.301 | 645.023 → 646.112 | 5.491 → 5.193 | 210.503 → 210.432 | 904.765 → 904.837 |
| C | −111.336 → −111.041 | −662.443 → −660.689 | 5.529 → 5.217 | 193.703 → 193.634 | 953.442 → 953.511 |
| D | −7.140 → −6.946 | −42.483 → −41.327 | 5.529 → 5.217 | 202.053 → 201.981 | 945.092 → 945.164 |
| E | 31.037 → 31.199 | 176.602 → 177.525 | 5.516 → 5.209 | 202.085 → 202.014 | 945.212 → 945.283 |
| F | 58.386 → 58.563 | 358.249 → 359.338 | 5.504 → 5.201 | 202.117 → 202.047 | 945.332 → 945.401 |

The seven probabilities sum to **1.00** and meet Weigh’s increments. The printed per-share values give a weighted sum of **$95.7569**. The JSON parsed as a bare seven-item array, and each name, probability and value matched the table. [06-review-dcf.ps1](/C:/Users/Dylan/projects/company-reports/ALB/ALB-20261130T210931Z-80ad/workings/06-review-dcf.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Incumbent | 0.55 | $106.01 |
| B | Chilean Extraction | 0.15 | $91.97 |
| C | Atacama Curtailment | 0.10 | $90.35 |
| D | Cost Convergence | 0.10 | $75.70 |
| E | Sodium Substitution | 0.05 | $84.84 |
| F | Flame Retardant Shift | 0.03 | $93.63 |
| G | Creditor Restructuring | 0.02 | $0.00 |

**Weighted fair value: $95.76 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s terminal schedule used calendar 2036 cash for the Chile proxy at the November 2036 period end. [SRK for Albemarle, Table 19-9](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex963salardeatacama2025t.htm) | Confirmed, applied | −$0.00832 |
| V2 | Calculation error | Refute’s period-1 tax schedule allocated average annual interest to December despite the first interest-free loan installment falling on December 31. [Albemarle, Q3 2026 Form 10-Q, MD&A Long-Term Debt](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm) | Confirmed, applied | +$0.00046 |

## Change log

Identical displayed values denote changes smaller than the precision of the cent-rounded table.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 0.55 → 0.55 | $106.02 → $106.01 |
| V1 | B | 0.15 → 0.15 | $91.98 → $91.97 |
| V1 | C | 0.10 → 0.10 | $90.36 → $90.35 |
| V1 | D | 0.10 → 0.10 | $75.71 → $75.70 |
| V1 | E | 0.05 → 0.05 | $84.85 → $84.84 |
| V1 | F | 0.03 → 0.03 | $93.63 → $93.63 |
| V2 | A | 0.55 → 0.55 | $106.01 → $106.01 |
| V2 | B | 0.15 → 0.15 | $91.97 → $91.97 |
| V2 | C | 0.10 → 0.10 | $90.35 → $90.35 |
| V2 | D | 0.10 → 0.10 | $75.70 → $75.70 |
| V2 | E | 0.05 → 0.05 | $84.84 → $84.84 |
| V2 | F | 0.03 → 0.03 | $93.63 → $93.63 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $119.59 | $95.38 | $102.97 | $104.39 |
| B | $104.47 | $82.22 | $88.07 | $81.85 |
| C | $102.24 | $81.14 | $88.02 | $86.65 |
| D | $83.60 | $69.38 | $73.87 | $73.96 |
| E | $94.00 | $77.56 | $83.24 | $87.24 |
| F | $105.01 | $84.68 | $90.94 | $92.31 |

```json
[
  {"name": "Integrated Incumbent", "probability": 0.55, "fair_value": 106.01},
  {"name": "Chilean Extraction", "probability": 0.15, "fair_value": 91.97},
  {"name": "Atacama Curtailment", "probability": 0.10, "fair_value": 90.35},
  {"name": "Cost Convergence", "probability": 0.10, "fair_value": 75.70},
  {"name": "Sodium Substitution", "probability": 0.05, "fair_value": 84.84},
  {"name": "Flame Retardant Shift", "probability": 0.03, "fair_value": 93.63},
  {"name": "Creditor Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```