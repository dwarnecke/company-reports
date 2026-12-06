# 06 Review | Opendoor Technologies Inc. (NASDAQ: OPEN)

**Final probability-weighted fair value is $0.47 per common share as of November 30, 2026.** The independent recomputation reproduced Refute’s three corrections, all five outcome values, all eight change-log entries and all four sensitivities for each going-concern outcome. Compare adopted no changes. Review found no errors requiring a correction. [Review calculation](/C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/06-review-dcf.ps1)

## Recalculation

I rebuilt A, B and C from the annual driver inputs and checked D and E from their recovery waterfalls. The trailing filing bridge reproduced $3,361 million of revenue, −$640 million of operating income, −$1,649 million of net income and $16 million of cash capex. The valuation-date cash bridge reproduced $672.662 million of estimated opening cash and $266.462 million of excess assets. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. The sourced November 30 Treasury yield of 4.93% and November 1 implied equity risk premium of 4.41% sum to the 9.34% discount rate. Sources were retrieved November 30, 2026. [Opendoor FY2025 Form 10-K, pp. 77 and 80–81](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) · [Opendoor September 2026 Form 10-Q, pp. 3–4 and 8–9](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) · [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1, terminal interest.** Rolling forward terminal debt and charging interest on each year’s opening balance reproduced the correction. In B, the $78.853 million first terminal draw raises the next opening debt to $790.853 million from $712 million. The corrected interest path reduces B’s period-10 terminal value by $507.341 million and the weighted value by **$0.032532 per share**. The $712 million face amount is filed. Terminal borrowing follows the model’s financing assumption. [Opendoor September 2026 Form 10-Q, Note 5, Convertible Senior Notes](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) · [Review calculation](/C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/06-review-dcf.ps1)
- **R2, capitalized software compensation.** The filings show $4 million in FY2025, $6 million in the first nine months of 2026 and $3 million in the prior-year period. That gives $7 million trailing on $16 million of cash capex. Applying Refute’s derived 43.75% allowance to forecast cash capex and rolling it through investment and financing reduces weighted value by a further **$0.018310 per share**. The allowance uses the trailing funding mix as a forecast assumption. [Opendoor FY2025 Form 10-K, cash-flow supplemental disclosures](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) · [Opendoor September 2026 Form 10-Q, cash-flow supplemental disclosures](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm)
- **R3, finite federal loss shield.** Applying the §172 carryforward and 80% limitation to the remaining eligible modeled losses reproduced present values of $11.107 million for A and $25.192 million for C. Use depends on future taxable income and continued eligibility under the modeled ownership assumptions. Both outcomes still floor at zero, so the weighted effect is **$0.000000 per share**. [26 U.S.C. §172(a) and (b)(1)(A)](https://www.govinfo.gov/content/pkg/USCODE-2024-title26/html/USCODE-2024-title26-subtitleA-chap1-subchapB-partVI-sec172.htm) · [Opendoor FY2025 Form 10-K, Note 14 and Item 1A, ownership-change limitations](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm)

The recomputed unfloored values for A through E were respectively **−$0.122094, $3.078750, −$0.699139, −$0.153394 and $0.199421**. Probabilities sum exactly to 1.00 and each is in a 0.05 step. The full-precision weighted value is $0.47178361. The printed table yields $0.4720 before rounding, also **$0.47** to the cent. The JSON parsed as a five-object array and matched all printed names, probabilities and per-share values. [Review calculation](/C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/06-review-dcf.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Disciplined Resale | 0.40 | $0.00 |
| B | Underwriting Advantage | 0.15 | $3.08 |
| C | Fee Pivot | 0.20 | $0.00 |
| D | Financial Restructuring | 0.20 | $0.00 |
| E | Solvent Runoff | 0.05 | $0.20 |

**Weighted fair value per share is $0.47.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Disciplined Resale", "probability": 0.40, "fair_value": 0.00},
  {"name": "Underwriting Advantage", "probability": 0.15, "fair_value": 3.08},
  {"name": "Fee Pivot", "probability": 0.20, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.20, "fair_value": 0.00},
  {"name": "Solvent Runoff", "probability": 0.05, "fair_value": 0.20}
]
```