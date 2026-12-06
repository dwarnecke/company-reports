# 06 Review — Klarna Group plc

The review corrected one rounding error in Selective Credit’s cash-flow bridge. Its P1–P10 present value is **$1,393.60 million** to two decimals. The valuation already used the full-precision amount of $1,393.6049124963 million, so the correction has a $0.00 per-share effect. [Refute, Corrections table](<C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261130T210900Z-4767/04-refute.md:45>), [06-review-final-audit.ps1](<C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261130T210900Z-4767/workings/06-review-final-audit.ps1>)

## Recalculation and source checks

I rebuilt A–D from their drivers, including the December 2026 stub, the November-ending cash-flow periods, the working-capital and debt rolls, and P11 reinvestment under `g / R × NOPAT`. The rate reproduces exactly as `0.0493 + 0.0441 = 0.0934`. The recomputed per-share values are **$25.607192, $11.644107, $13.056529 and $3.627140** for A–D, matching both Refute and Compare to the cent. E’s common recovery remains zero under both PriceRunner branches. The audit also matched all four sensitivities for A–D and verified the before and after entries in both change logs. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026), [Aswath Damodaran, Equity Risk Premiums, November 1 adjusted-payout entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Klarna, Q3 2026 earnings release, pp. 9–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), [06-review-final-audit.ps1](<C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261130T210900Z-4767/workings/06-review-final-audit.ps1>)

- **R1.** Klarna’s filing confirms that it recognized the $16 million proposed FTC settlement in September. P1 payment remains the model’s timing assumption. The cash-flow treatment reproduces the **−$0.028988** weighted effect without recording the expense twice. [Klarna, Q3 2026 interim statements, Note 10, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm)
- **R2.** The March 24 correspondence confirms that the OnePay discussion answers SEC Comment 6. The citation correction has zero valuation effect. [Klarna, March 24, 2025 SEC correspondence, Comment 6](https://www.sec.gov/Archives/edgar/data/2003292/000162828025014476/filename1.htm)
- **C6.** Klarna’s releases confirm the rollout of Search & Compare in nine additional European markets and the Canadian one-time virtual card. They support the operating evidence added to A–C. The releases give no incremental earnings or capital figures, consistent with the zero effect recorded in Compare. [Klarna, November 25 Search & Compare release, opening paragraphs](https://www.streetinsider.com/Business%2BWire/Search%2BLess%2C%2BSave%2BMore%3A%2BKlarna%2BExpands%2BPrice%2BComparison%2BTool%2BAcross%2BEurope%2Bto%2BHelp%2BShoppers%2BShop%2BSmarter/27400649.html), [Klarna, November 25 Canadian virtual-card release, opening and issuer paragraphs](https://www.stockwatch.com/News/Item/U-b20261125813586-U%21KLAR-20261125/U/KLAR)

Sources were reopened November 30, 2026. All five probabilities are in 0.05 increments and sum to exactly 1. The printed per-share values produce **$14.144**, which rounds to **$14.14**, as does the full-precision result of $14.141781. The final JSON parsed and matched all five table rows.

### Corrected bridge row

Amounts are in USD millions except the margin.

| ID | P10 EBIT margin | P11 NOPAT | P11 investment / borrowing | P11 owner cash flow | P10 terminal value | PV P1–10 / PV terminal |
|---|---:|---:|---:|---:|---:|---:|
| C | 12.52% | 760.87 | 163.88 / 41.09 | 534.39 | 8,171.09 | **1,393.60** / 3,345.72 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Network | 0.30 | $25.61 |
| B | Checkout Services | 0.10 | $11.64 |
| C | Selective Credit | 0.35 | $13.06 |
| D | Payment Utility | 0.20 | $3.63 |
| E | Forced Restructuring | 0.05 | $0.00 |

**Weighted fair value** $14.14 per NYSE ordinary share as of November 30, 2026.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s corrected terminal bridge displayed C’s P1–P10 present value as $1,393.61 million, which rounds directly from full precision to $1,393.60 million. [Refute, Corrections table](<C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261130T210900Z-4767/04-refute.md:49>) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| C | $15.89 | $10.99 | $11.99 | $15.59 |

```json
[
  {"name": "Integrated Network", "probability": 0.30, "fair_value": 25.61},
  {"name": "Checkout Services", "probability": 0.10, "fair_value": 11.64},
  {"name": "Selective Credit", "probability": 0.35, "fair_value": 13.06},
  {"name": "Payment Utility", "probability": 0.20, "fair_value": 3.63},
  {"name": "Forced Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```