# Moderna, Inc. (MRNA) — Review

**Final probability-weighted fair value is $5.74 per diluted share as of December 1, 2026.** I corrected the existing term loan’s interest calculation to use the contract’s actual/360 day count. That lowers each going-concern value by one cent as printed. I also corrected the weighted total to use the printed case values. Their weighted sum is **$5.7354**, which rounds to **$5.74**.

I rebuilt all five cases from their drivers, including the opening balances, period-end cash flows, discount factors, terminal investment and recovery waterfall. Before the review fixes, the rebuild reproduced Refute and Compare’s **$5.74204786** full-precision weighted value and all **16** Refute change-log rows. Compare adopted zero outside discrepancies. The five probabilities match Weigh, total exactly **1.00**, and meet its probability steps. The final JSON parsed as a bare five-object array with the required fields and reproduced the printed total. [05-refute.md](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/05-refute.md), [06-compare.md](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/06-compare.md), [07-review-verify.ps1](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/workings/07-review-verify.ps1)

## Applied findings rechecked

- **R1, oncology receipts.** Merck’s filing identifies Merck as principal on third-party sales. Moderna’s CFO separately describes the manufacturing sale to Merck and subsequent collaboration receipts, supporting the preliminary 60% modeling share. Restoring that share reproduced **+$3.41085** per share. [Merck, Q3 2026 Form 10-Q, Note 3, Moderna subsection](https://www.sec.gov/Archives/edgar/data/310158/000031015826000248/R10.htm), [Moderna, November 12 Analyst Day, CFO accounting Q&A](https://stockanalysis.com/stocks/mrna/transcripts/673573-analyst-day-2026/)
- **R2–R3, terminal returns.** The UK agreement runs to December 2032, and the EU framework has zero minimum orders. Moderna’s clinical manufacturing record and the FDA’s product-specific exclusivity rules support a launch head start, with insufficient evidence for protected excess returns through P10. Resetting C and A to **9.55%** reproduced **−$0.02946** and **−$0.22151**, respectively. [UKHSA, Vaccine Prospectus, Contracted Vaccines table](https://assets.publishing.service.gov.uk/media/6a8ecd1a01bbff0bf8f97a04/Vaccine_Prospectus_-_The_National_Immunisation_Programme_and_vaccine_products.pdf#page=22), [European Commission, HERA framework, order terms](https://health.ec.europa.eu/latest-updates/commission-signs-joint-procurement-contract-covid-19-vaccines-ensure-preparedness-and-continued-2025-01-24_en), [Moderna, 2026 Proxy Statement, Manufacturing](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-courtesy-pdf.pdf#page=20), [FDA, Purple Book FAQ, Q2](https://www.accessdata.fda.gov/scripts/purplebooksearch/index.cfm?event=faqs)
- **R4, financing dates.** The amended agreement supports the commitment-fee dates and day count. The term loan and notes mature on **November 24, 2031** and **March 1, 2032**. Those changes reproduced R4’s **−$0.00139**. The same agreement supplies the existing loan’s coupon rule, which is applied separately in V1. [Moderna, Amended Credit and Guaranty Agreement, §§2.8 and 2.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm), [Moderna, November 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm), [Moderna, Q3 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)
- **R5–R6, taxes.** The IRS carryback rules and Moderna’s valuation allowance support removing the immediate benefit on the earlier B terminal loss. The corrected formula reproduced an unfloored change from **−$1.23 to −$1.86** on those earlier inputs and a **$0.00** effect on the corrected base. Growing EBIT before deducting the fixed coupon in the finite NOL schedule reproduced **+$0.05280**. [IRS, Form 1120 Instructions, Line 29a](https://www.irs.gov/instructions/i1120), [Moderna, Q3 2026 Form 10-Q, Notes 11 and 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [03-model-dcf.ps1, original tax runoff](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/workings/03-model-dcf.ps1)
- **R7, accrued investment interest.** The **$45 million** interest receivable belongs with financial assets. Using the September balance as the December proxy gives **$3,142 million** of September invested capital, **113.8128581%** debt share, and **$7,471 million** of opening excess financial assets. The classification reproduced **+$0.02322**. E’s rebuilt P4 residual is **−$779 million**, or **−$1.26 per share** before the equity floor. [Moderna, Q3 2026 Form 10-Q, balance sheet and Note 9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, FY2025 Form 10-K, Item 7, Interest Income](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm)

Sources were reopened December 1, 2026.

## Corrected schedules

**V1.** Refute used actual/360 for commitment fees but divided the existing SOFR term coupon by the length of the forecast year. Section 2.8(d) specifies actual elapsed days over 360 for that coupon. At the retained **8.48%** rate, P1 cash interest on the **$600 million** term principal is **$51.59 million** under the contract, compared with **$50.88 million** in Refute. I applied the same calculation through the November 2031 maturity, with the separately modeled refinancing rates applied from their scheduled start. All 40 corrected annual operating balance sheets reconcile. [Moderna, Amended Credit and Guaranty Agreement, §2.8(d)–(e)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm), [Moderna, Q3 2026 Form 10-Q, Note 11, September term interest rate](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

Each cell below shows **total cash interest and fees / owner cash flow**, in USD millions. The coupon correction affects these cash lines in P1–P5. The NOL balances carry the tax effects forward.

| Period | A | B | C | D |
|---:|---:|---:|---:|---:|
| 1 | 57.91 / −2,407.01 | 57.91 / −2,327.01 | 57.91 / −1,907.11 | 57.91 / −2,050.06 |
| 2 | 70.31 / −2,075.57 | 69.93 / −1,833.70 | 68.87 / −946.71 | 61.14 / −793.00 |
| 3 | 83.27 / −1,838.17 | 78.01 / −1,060.32 | 73.71 / −444.68 | 65.01 / −377.10 |
| 4 | 85.98 / −1,749.22 | 82.37 / −751.22 | 70.16 / −231.72 | 51.59 / −160.73 |
| 5 | 85.58 / −1,362.97 | 82.17 / −279.66 | 70.06 / 19.28 | 51.33 / −273.27 |

| ID | P10 federal / state NOL | PV of P1–P10 owner cash | PV of finite tax shields | Equity before floor |
|---|---:|---:|---:|---:|
| A | 7,696.28 / 3,710.15 | −7,320.82 | 429.35 | 2,772.68 |
| B | 7,650.63 / 3,644.29 | −5,367.51 | 88.82 | 1,546.54 |
| C | 6,103.05 / 2,460.44 | −2,925.75 | 179.05 | 4,530.08 |
| D | 6,598.33 / 2,831.96 | −4,815.86 | 53.12 | 2,322.79 |

**V2.** The prior report showed **$5.74** from full-precision values, while its printed case values weighted to **$5.7451**, or **$5.75** to the cent. After the coupon fix, the full-precision weighted value is **$5.73402618**. Rounding each corrected case to cents and then weighting gives **$5.7354**, the required basis for the final headline and JSON.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Broad Oncology | 25% | $6.47 |
| B | Melanoma Franchise | 45% | $3.61 |
| C | Contracted Vaccines | 20% | $10.57 |
| D | Licensed Vaccines | 7% | $5.42 |
| E | Creditor Restructuring | 3% | $0.00 |

**Weighted fair value — $5.74 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s existing term-loan cash interest used the forecast-year denominator instead of actual/360 under §2.8(d). [Moderna, Amended Credit and Guaranty Agreement](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Confirmed, applied | −$0.00802 |
| V2 | Calculation error | The prior aggregate used full-precision case values and failed the recomputation from the printed cents. [06-compare.md, Outcome table](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T062259Z-b6b9/06-compare.md) | Confirmed, applied | +$0.00137 from corrected full precision to printed weighting |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 25% → 25% | $6.48 → $6.47 |
| V1 | B | 45% → 45% | $3.62 → $3.61 |
| V1 | C | 20% → 20% | $10.58 → $10.57 |
| V1 | D | 7% → 7% | $5.43 → $5.42 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $7.55 | $5.66 | $6.25 | $1.19 |
| B | $3.23 | $3.92 | $3.49 | $4.41 |
| C | $10.64 | $10.50 | $10.50 | $10.37 |
| D | $5.19 | $5.65 | $5.42 | $5.23 |

```json
[
  {"name": "Broad Oncology", "probability": 0.25, "fair_value": 6.47},
  {"name": "Melanoma Franchise", "probability": 0.45, "fair_value": 3.61},
  {"name": "Contracted Vaccines", "probability": 0.20, "fair_value": 10.57},
  {"name": "Licensed Vaccines", "probability": 0.07, "fair_value": 5.42},
  {"name": "Creditor Restructuring", "probability": 0.03, "fair_value": 0.00}
]
```