# CoreWeave valuation review

**The probability-weighted fair value on December 1, 2026 is $18.78 per Nasdaq Class A share.** The independent rebuild reproduced all four outcome values. I corrected one rounding error in Refute’s explanation of fixed rent. It had no effect on cash flow or per-share value. Compare adopted no valuation changes. [Refute](../05-refute.md) · [Compare](../06-compare.md)

## Recomputed values

I rebuilt the three going-concern outcomes from their operating drivers and checked every annual balance sheet, owner cash flow, discount factor and terminal reinvestment calculation. Cash flows fall on December 1 of each year from 2027 through 2036. I treated the finite tax benefits separately from recurring terminal cash flow and reconciled them to Refute’s equivalent terminal cash flow. All nine prior change-log rows and all twelve going-concern sensitivity results reproduced. [Review workings](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/workings/07-review-reconciliation.ps1>)

The filed inputs reproduced September trailing revenue of **$9.886 billion**, operating loss of **$76 million**, net loss of **$2.527 billion**, D&A of **$5.250 billion**, cash capex of **$27.618 billion**, SBC of **$635 million** and working-capital investment of **−$2.846 billion**. The fourth-quarter revenue guidance midpoint implied **$4.836 billion** after subtracting the first nine months. The exit run-rate midpoint implied **$1.708 billion** for December. Period 1 adds that month to January through November 2027. October and November cash and debt movements remain modeled estimates. [CoreWeave, FY 2025 10-K, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) · [CoreWeave, September 2026 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) · [CoreWeave, Q3 2026 Outlook, p. 3](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf#page=3)

The sourced **4.93%** November 30 Treasury yield and **4.62%** December 1 adjusted-payout equity risk premium sum to **9.55%**. The filed share counts plus the run’s award dilution estimate give **612.110 million** diluted shares. The forecast uses the derived **93.8706%** debt funding share and **$1.362 billion** of excess assets after the operating cash reserve and private-investment haircut. The published and recomputed values are **$93.88** for A and **$0.00** each for B, C and D. The unfloored values of B, C and D are **−$20.03**, **−$83.81** and **−$39.46** per share. [U.S. Treasury, Daily Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026) · [Aswath Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [CoreWeave, September 2026 10-Q, cover, balance sheet and Notes 3, 8, 10 and 13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

## Applied findings checked

I reopened the recorded sources on December 1, 2026. The weighted effects below are derived from the unrounded values.

- **R1, terminal return, −$0.10.** The CMA documents cloud switching costs, while Forge’s portable checkpoints and CoreWeave’s consolidated disclosures leave the fleet-wide benefit unquantified. DigitalOcean’s benchmark measures historical company-wide returns. The evidence supports keeping A’s forecast margins and setting its terminal return on new capital to **9.55%**. [UK CMA, Cloud Services Market Investigation Final Decision, §§6.320–6.323](https://assets.publishing.service.gov.uk/media/688b8891fdde2b8f73469544/final_decision_report.pdf) · [CoreWeave, Forge launch, Registry section](https://www.coreweave.com/news/coreweave-forge-launches-turning-the-ai-loop-production-run-into-a-better-model-and-agent) · [CoreWeave, FY 2025 10-K, Note 4](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) · [DigitalOcean, FY 2025 10-K, balance sheets, statements of operations and Note 9](https://www.sec.gov/Archives/edgar/data/1582961/000158296126000019/docn-20251231.htm)
- **R2, fixed rent, +$0.20.** Core Scientific discloses fixed take-or-pay rent with contractual escalators, and CoreWeave identifies variable lease costs separately. In period 3, A’s rent adjustment is **$341.25 million**, derived from 3.90 GW × $0.50 million per MW-year × 17.5%. Refute’s prose gave $342 million. The schedule uses $341.25 million. B’s adjustment is **$321.275 million**. [Core Scientific, Q3 2026 earnings presentation, slides 10–11](https://www.sec.gov/Archives/edgar/data/1839341/000183934126000028/q3fy26earningsdeckvfinal.htm) · [CoreWeave, September 2026 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **R3, cash taxes, +$2.30.** The IRS guidance supports first-year expensing for qualifying equipment. The filed **$1.330 billion** deferred tax liability on PP&E supports a material book-to-tax basis difference. The **89%** U.S. long-lived asset share is sourced. Its use as a proxy for domestic equipment and the eligibility of that equipment are modeling judgments. [IRS, Notice 2026-11, §§2.02, 2.05 and 3.02](https://www.irs.gov/pub/irs-drop/n-26-11.pdf) · [IRS, Form 8990 instructions, adjusted taxable income](https://www.irs.gov/instructions/i8990) · [CoreWeave, FY 2025 10-K, Notes 5 and 12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) · [CoreWeave, September 2026 10-Q, Notes 12 and 14](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **R4, construction interest, +$0.41.** CoreWeave includes capitalized interest in asset cost and reports interest expense net of it. The filed amounts reproduce the historical ratios of **2.89%** of average construction in progress for FY 2025 and **3.28%** annualized for the first nine months of 2026. The model uses **3.0%** as a forecast judgment and charges the cost once. [CoreWeave, FY 2025 10-K, Notes 1 and 5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) · [CoreWeave, September 2026 10-Q, Notes 5 and 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)
- **R5, restructuring waterfall, $0.00.** Applying the modeled recovery assumptions to the filed balances gave **$40.01644 billion** of proceeds and **$69.00465 billion** of priority claims. The **−$28.98821 billion** event-date deficiency discounts to **−$24.15442 billion** on the valuation date. That is **−$39.46** per share before the common-equity floor. The September collateral pool and recovery haircuts are proxies for the modeled December 2028 event. [Model, D waterfall](../03-model.md) · [CoreWeave, September 2026 10-Q, balance sheet and Note 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Franchise | 0.20 | $93.88 |
| B | Independent Supplier | 0.40 | $0.00 |
| C | Contract Runoff | 0.20 | $0.00 |
| D | Creditor Restructuring | 0.20 | $0.00 |

**Weighted fair value: $18.78 per share.** The probabilities sum to **1.00** in the required increments. Their products with the printed per-share values sum to **$18.776** before rounding. The JSON parses and repeats the four rows exactly.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R2 explanation rounded A’s period-3 fixed-rent adjustment to $342 million, while the schedule’s $341.25 million rounds to $341 million. [Refute, R2](../05-refute.md) · [Review workings](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/workings/07-review-reconciliation.ps1>) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Workflow Franchise", "probability": 0.20, "fair_value": 93.88},
  {"name": "Independent Supplier", "probability": 0.40, "fair_value": 0.00},
  {"name": "Contract Runoff", "probability": 0.20, "fair_value": 0.00},
  {"name": "Creditor Restructuring", "probability": 0.20, "fair_value": 0.00}
]
```