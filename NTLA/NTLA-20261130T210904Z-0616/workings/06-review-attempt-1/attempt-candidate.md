# Intellia Therapeutics · Review

**Final probability-weighted fair value is $15.65 per Nasdaq common share as of November 30, 2026.** The review corrected the first partial month of rent in the Tech Square fifth-floor schedule. That raises unrounded weighted value by $0.000012762 per share. All 12 outcome probabilities and all displayed per-share values carry through from Compare.

## Recalculation

I rebuilt the 12 outcomes from their operating, financing and recovery drivers using decimal arithmetic. The rebuild reproduced Refute and Compare’s values for every outcome, their applied change-log entries and all four of Compare’s sensitivities. It also reproduced the five sequential Refute effects and Compare’s lease effect to the reported precision.

The filed-history rebuild gives trailing revenue of $52.887m, operating loss of $434.327m, net loss of $426.136m, D&A of $8.587m, capex of $2.902m, working-capital investment of $33.871m and SBC of $62.689m. The opening bridge gives $118.816m of September operating invested capital, $507.001167m of estimated November excess assets and a debt share of \(75/118.816\). The discount rate is 9.34%, from the November 30 Treasury yield of 4.93% and the November 1 adjusted-payout premium of 4.41%. The share-count estimate is 146.913840m. All public sources were retrieved November 30, 2026. [Intellia FY 2025 Form 10-K, F-3 to F-6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [Intellia Q3 2026 Form 10-Q, pp. 3–6 and Notes 8–12](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [U.S. Treasury, Daily Treasury Par Yield Curve, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran, NYU Stern, Implied ERP, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

The forecast reconciliation covered closing assets, debt and equity in each year through November 2036, owner cash flow with SBC retained as an expense, recurring P11 investment at \(g/R\) times NOPAT, and annual interest on opening terminal debt. The source recheck supports running off the untreated backlog for one-time therapies, applying the signed 25% Regeneron commercial profit or loss share, limiting the federal interest deduction with a carryforward, and including the $1.95m January 2027 Brookline payment. The post-P10 backlog runoff rate and tax inputs remain forecast estimates. [Intellia Q3 2026 Form 10-Q, Note 9 and clinical program descriptions](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia November 12 HAE presentation, treatment profile](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm), [Regeneron Q3 2026 Form 10-Q, MD&A, Intellia collaboration](https://www.sec.gov/Archives/edgar/data/872589/000087258926000034/regn-20260930.htm), [IRS Form 8990 instructions, Part I](https://www.irs.gov/instructions/i8990), [IRS §163(j) FAQs, gross receipts exception](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense)

Compare’s two qualitative additions carry through. An earlier neuropathy filing has an FDA precedent and remains contingent on an interim analysis, supportive data and regulatory acceptance. The sponsor’s stated MAGNITUDE-2 clinical endpoint remains at 18 months. Alnylam confirms expanded cardiac trial enrollment to approximately 2,250 and a conditional 2030 launch target. Both prospects fit within existing outcomes and carry zero separate valuation effect. [FDA, HELIOS-A review, Study Endpoints](https://www.fda.gov/media/186134/download?attachment=#page=5), [Intellia, November 4 MAGNITUDE-2 enrollment release, trial design](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-completes-enrollment-phase-3-magnitude-2), [Intellia November 17 conference transcript, neuropathy Q&A](https://equibles.com/stocks/ntla/documents/aa87ce90-0b65-400e-83c8-4617f96f79bb), [Alnylam October 29 Form 8-K exhibit, Key Pipeline Developments](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000074/alny2026q3earningsrelease.htm)

### Revised fifth-floor cash rent

Compare used a full May 2028 installment despite its modeled May 2 first payable day. The signed lease requires proration for fractional calendar months. I applied **30/31** to May’s monthly weight and rescaled the payments to the filed **$33.9m** commitment. P2 cash rent falls by $0.006917m. The later payments absorb that amount, annual lease expense stays $2.825m through expiry, and the net lease balance returns to zero. A–H each gain $0.000015015 per share before display rounding. I, J and K gain the same amount before the zero floor. [Intellia original Tech Square lease, §3(a)](https://www.sec.gov/Archives/edgar/data/1652130/000095017025029007/ntla-ex10_31.htm), [Intellia filed third amendment, §§2, 4 and 8](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_2.htm), [Intellia Q3 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

| Period | Compare cash rent, USDm | Reviewed cash rent, USDm |
|---|---:|---:|
| P1 | 0.00000 | 0.00000 |
| P2 | 1.60930 | 1.60239 |
| P3 | 2.81673 | 2.81734 |
| P4 | 2.90124 | 2.90186 |
| P5 | 2.98827 | 2.98891 |
| P6 | 3.07792 | 3.07858 |
| P7 | 3.17026 | 3.17094 |
| P8 | 3.26537 | 3.26607 |
| P9 | 3.36333 | 3.36405 |
| P10 | 3.46423 | 3.46497 |
| P11 | 3.56815 | 3.56892 |
| P12 | 3.67520 | 3.67599 |
| **Total before rounding** | **33.90000** | **33.90000** |

The probabilities sum to **1.00** exactly and meet Weigh’s increment rules. Multiplying the printed per-share values by the printed probabilities gives **$15.6481**, which rounds to **$15.65**. The unrounded model gives **$15.647199302**, which rounds to the same cent. The JSON parsed as a 12-object array and its three fields match the final table. [Independent review and JSON validation script](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261130T210904Z-0616/workings/06-review-dcf.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected HAE Cardiac | 0.10 | $52.72 |
| B | Exposed HAE Cardiac | 0.15 | $38.40 |
| C | Protected HAE Neuropathy | 0.05 | $14.18 |
| D | Exposed HAE Neuropathy | 0.10 | $9.21 |
| E | Protected HAE Franchise | 0.15 | $6.58 |
| F | Exposed HAE Franchise | 0.25 | $3.18 |
| G | Protected Cardiac Franchise | 0.01 | $32.29 |
| H | Exposed Cardiac Franchise | 0.04 | $22.03 |
| I | Protected Neuropathy Franchise | 0.01 | $0.00 |
| J | Exposed Neuropathy Franchise | 0.04 | $0.00 |
| K | Funded Pipeline Pivot | 0.05 | $0.00 |
| L | Creditor Resolution | 0.05 | $0.00 |

**Weighted fair value per share is $15.65.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s fifth-floor rent schedule counted a full first month from May 2, contrary to the fractional-month rule in the [Tech Square lease, §3(a)](https://www.sec.gov/Archives/edgar/data/1652130/000095017025029007/ntla-ex10_31.htm). | Confirmed and applied | +$0.000012762 |

## Change log

Each row records an unrounded change to floored value. The before and after figures round to the same cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 0.10 → 0.10 | $52.72 → $52.72 |
| V1 | B | 0.15 → 0.15 | $38.40 → $38.40 |
| V1 | C | 0.05 → 0.05 | $14.18 → $14.18 |
| V1 | D | 0.10 → 0.10 | $9.21 → $9.21 |
| V1 | E | 0.15 → 0.15 | $6.58 → $6.58 |
| V1 | F | 0.25 → 0.25 | $3.18 → $3.18 |
| V1 | G | 0.01 → 0.01 | $32.29 → $32.29 |
| V1 | H | 0.04 → 0.04 | $22.03 → $22.03 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $60.67 | $46.13 | $51.56 | $51.45 |
| B | $44.18 | $33.60 | $37.55 | $38.20 |
| C | $15.78 | $12.81 | $13.94 | $14.89 |
| D | $10.22 | $8.35 | $9.06 | $10.36 |
| E | $7.17 | $6.06 | $6.51 | $7.38 |
| F | $3.41 | $2.98 | $3.16 | $4.30 |
| G | $38.13 | $27.50 | $31.44 | $28.55 |
| H | $26.21 | $18.60 | $21.41 | $19.38 |
| I | $0.00 | $0.00 | $0.00 | $0.00 |
| J | $0.00 | $0.00 | $0.00 | $0.00 |
| K | $0.00 | $0.02 | $0.00 | $0.00 |

```json
[
  {"name": "Protected HAE Cardiac", "probability": 0.10, "fair_value": 52.72},
  {"name": "Exposed HAE Cardiac", "probability": 0.15, "fair_value": 38.40},
  {"name": "Protected HAE Neuropathy", "probability": 0.05, "fair_value": 14.18},
  {"name": "Exposed HAE Neuropathy", "probability": 0.10, "fair_value": 9.21},
  {"name": "Protected HAE Franchise", "probability": 0.15, "fair_value": 6.58},
  {"name": "Exposed HAE Franchise", "probability": 0.25, "fair_value": 3.18},
  {"name": "Protected Cardiac Franchise", "probability": 0.01, "fair_value": 32.29},
  {"name": "Exposed Cardiac Franchise", "probability": 0.04, "fair_value": 22.03},
  {"name": "Protected Neuropathy Franchise", "probability": 0.01, "fair_value": 0.00},
  {"name": "Exposed Neuropathy Franchise", "probability": 0.04, "fair_value": 0.00},
  {"name": "Funded Pipeline Pivot", "probability": 0.05, "fair_value": 0.00},
  {"name": "Creditor Resolution", "probability": 0.05, "fair_value": 0.00}
]
```