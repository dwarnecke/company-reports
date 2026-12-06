# 07 Review | Aurora Innovation

I reproduced all four outcome values from the original operating drivers and the applied corrections. I fixed one inconsistency in how the model applies the federal research-credit cutoff. The fix changes no cash-flow amount, outcome value, probability or sensitivity.

The full-precision weighted result is **$1.43430861** per share. For the required cent-rounded table and JSON, the weighted sum is `0.25 × $5.74 = $1.4350`, which rounds to **$1.44**. The published weighted value uses the figures printed in the outcome table. [07-review-check.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/07-review-check.ps1)

## Recalculation

The replay rebuilt paid miles, fees, operating costs, taxes, reinvestment and owner cash flow using the original model engine. It verified the **2,159.453811 million** diluted-share denominator, **$744.333 million** of net excess assets and **$916 million** of opening operating capital. Discounting uses the **4.93%** November 30 Treasury yield and **4.62%** December 1 equity risk premium, for **9.55%**. The going-concern cases discount annual cash at period end and reinvest `3.25% ÷ 9.55%` of terminal NOPAT. All 40 annual operating balance sheets reconciled. [Aurora, Q3 2026 Form 10-Q, cover, balance sheet and Notes 4–10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Federal Reserve H.15 via FRED, DGS10, November 30 observation](https://fred.stlouisfed.org/data/DGS10), [Damodaran, NYU Stern, December 1 adjusted-payout premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

- **A** reproduced **$4,286.20 million** of explicit owner-cash PV and **$7,358.76 million** of terminal PV. After excess assets, the value was **$5.737234** per share, the same as Refute and Compare before rounding.
- **B** reproduced **−$3,904.73 million** of explicit owner-cash PV and **$60.21 million** of terminal PV. Its unfloored value was **−$1.426623** per share. Common equity stays at zero.
- **C** reproduced **−$1,044.92 million** of explicit owner-cash PV and **$83.43 million** of terminal PV. Its unfloored value was **−$0.088496** per share. Common equity stays at zero.
- **D** reproduced the **−$15.667 million** P2 recovery residual. The two-year discount factor was **0.83324983**, giving **−$0.006045** per share before the floor.

The replay also reproduced all previously reported sensitivities, including the frozen-ratio results. No numerical schedule required revision. The prior change logs contain before-and-after entries for all affected outcomes. The four probabilities are in Weigh’s 0.05 steps and sum to **1.00** exactly. The JSON parses as a bare array with exactly the three required fields per outcome and matches the table. [05-refute.md](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/05-refute.md), [06-compare.md](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/06-compare.md), [07-review-check.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/07-review-check.ps1)

## Applied findings verified

| Finding | Source and recomputed effect |
|---|---|
| N1 | The filed Embark and Plus illustrations support allowing for the carrier’s and OEM’s shares of the savings. Atlas’s executed contract redacts the fee. The five-cent P10 reduction remains a judgment. Its weighted effect reproduced at **−$0.347622**. [Embark, Form 8-K Exhibit 99.2, pricing discussion](https://www.sec.gov/Archives/edgar/data/1827980/000121390021033662/ea143105ex99-2_northern2.htm), [Plus, Form 425, p. 8](https://www.sec.gov/Archives/edgar/data/2006291/000119312525136008/d927340d425.htm), [Kodiak–Atlas agreement, §16](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) |
| R1 | The statute supports deducting state income tax from the federal tax base. The **24.16%** combined rate and the **+$0.021481** weighted effect reproduced. [26 USC §164(a)(3)](https://uscode.house.gov/us/usc/t26/s164/) |
| R2 | Aurora’s Note 11 says federal research credits begin to expire in **2037**. Extending modeled eligibility through P11 adds **$0.209 million** of tax-benefit PV in B and **$0.290 million** in C. The weighted effect remains **$0.000000** after both equity floors. [Aurora, FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [26 USC §39(a)](https://uscode.house.gov/us/usc/t26/s39/) |
| R3 | The prospectus identifies **5,162,315** issued shares subject to price-based forfeiture. The quarterly derivative table carries the separate earnout liability. Removing those shares from regular common equity reproduced the **+$0.003421** weighted effect. [Aurora, July 2024 prospectus supplement, pp. S-7–S-10](https://www.sec.gov/Archives/edgar/data/1828108/000162828024034159/aurora-finalprospectussupp.htm), [Aurora, Q3 2026 Form 10-Q, Notes 7 and 10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) |
| C7 | Einride and EASE confirm two cab-less electric trucks in daily local freight service in Ohio. The source supports the additional competitive condition in B and C. It supplies no change to modeled Aurora volumes or weights. The effect remains **$0.000000**. [Einride and EASE, October 6 operating announcement](https://www.einride.tech/press/3375657) |

Sources were reopened on **December 1, 2026**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Industrial Platform | 0.25 | $5.74 |
| B | Competitive Scale | 0.35 | $0.00 |
| C | Corridor Carrier | 0.20 | $0.00 |
| D | Capital Impairment | 0.20 | $0.00 |

**Weighted fair value per share** · **$1.44**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute extended research-credit eligibility to P11 only in the post-forecast tax calculation, so Review applied the same cutoff to both explicit and post-forecast years. [Aurora FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Review calculation](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/07-review-check.ps1) | Confirmed, applied. A had already exhausted its credits by P11. | +$0.0000 |

## Change log

No probability or outcome value changed.

## Sensitivities

No outcome requires a revised sensitivity row.

```json
[
  {"name": "Industrial Platform", "probability": 0.25, "fair_value": 5.74},
  {"name": "Competitive Scale", "probability": 0.35, "fair_value": 0.00},
  {"name": "Corridor Carrier", "probability": 0.20, "fair_value": 0.00},
  {"name": "Capital Impairment", "probability": 0.20, "fair_value": 0.00}
]
```