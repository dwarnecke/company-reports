# The Campbell’s Company (NASDAQ: CPB) — Review Stage

Amounts are USD millions except per-share values. **S** = sourced fact, **D** = derived amount, **J** = judgment. Valuation date: **November 15, 2026**.

## Review conclusion

No errors required correction. The refute-stage schedules were independently rebuilt from their drivers using decimal arithmetic. All four reported values, the probability-weighted value, applied-finding effects and final JSON reproduce. Consequently:

- No schedule changed, so no schedule is reprinted.
- Outcomes and probabilities remain unchanged.
- No Review-stage change log is required.
- No Review ledger rows are added.

The existing unapplied limitations R6–R8 remain unchanged; this review did not identify a new unsupported applied assumption.

## Independent valuation reconciliation

Common inputs were `r = 5.15% + 4.41% = 9.56%`, 308 million diluted shares, $177 million excess assets (**J**) and corrected financing share `L = 64.204749910%`. Periods end annually from November 15, 2027 through November 15, 2036. The probable La Regina redemption remains a period-4 cash flow.

| ID | Explicit-period PV | Undiscounted terminal value | Terminal-value PV | Excess assets | Unfloored equity value | Exact per-share value | Earlier reported |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $4,669.995363 | $12,799.464322 | $5,136.550453 | $177 | $9,983.545816 | $32.414109792 | $32.41 |
| O2 | 3,171.250062 | 7,221.145473 | 2,897.916438 | 177 | 6,246.166500 | 20.279761364 | 20.28 |
| O3 | 1,305.805316 | 3,177.849672 | 1,275.302213 | 177 | 2,758.107529 | 8.954894574 | 8.95 |
| O4 | Included in unfloored value | None | None | 177 | **$(651.232119)** | **$0.00 after floor** | $0.00 |

All owner-cash bridges and operating-balance-sheet roll-forwards balanced; the independent script reported zero validation failures (**D**). The reproducible calculation is [06-review-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261115T074123Z-129f/workings/06-review-recompute.ps1).

## Applied-finding verification

| Finding | Primary-evidence recheck | Reproduced effect | Review result |
|---|---|---|---|
| R1 — invested capital and `L` | Campbell reports $7.137 billion debt, $3.852 billion total equity, $304 million redeemable NCI and $394 million cash. With only the previously classified $177 million excess cash deducted, invested capital is `7,137 + 3,852 + 304 − 177 = $11,116 million`; `L = 7,137 / 11,116 = 64.204749910%` (**D**). [FY2026 Form 10-K, balance sheet, pp. 43–44.](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm) | O1 −$0.059999838; O2 −$0.018859651; O3 +$0.011939236; weighted −$0.022729370. | Confirmed; reported rounded effects reproduce. |
| R2 — La Regina redemption | The filing says redemption is probable, gives a $357 million redemption value, and permits the put beginning three years after the first anniversary of the May 4, 2026 closing. [Form 10-K, Notes 3, 5 and 10, pp. 50–54 and 62.](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm) | O1 −$0.087036314; O2 −$0.301199446; O3 −$0.549906215; weighted −$0.289400342. | Confirmed; period-4 payment and subsequent elimination of NCI deductions reproduce. |
| R3 — operating-cash income | FY2026 interest income was $8 million and cash was $132 million and $394 million at the two fiscal year-ends. The derived observed yield is `8 / ((132 + 394) / 2) = 3.041825095%`. [Form 10-K, earnings statement and balance sheet, pp. 42–44.](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm) | O1 +$0.177189588; O2 +$0.167089130; O3 +$0.159101739; O4 +$0.042097850 unfloored but $0 after the equity floor; weighted +$0.163067484. | Confirmed as an estimate. |
| R4 — O4 other reinvestment | FY2026 route purchases were $56 million and route sales $53 million, or $3 million net. The filing separately records restructuring costs through earnings. [Form 10-K, cash-flow statement p. 45 and restructuring disclosures pp. 60–61.](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm) | O4 +$1.273009005 unfloored; $0 after the equity floor; weighted $0.00. | Confirmed. |
| R5 — terminal RONIC diagnostic | This is a formula check: period-10 investment is the denominator for the period-10-to-terminal NOPAT increase. | O1 12.067100160%; O2 10.206114556%; no valuation effect. | Confirmed. |

The filing was re-opened on November 15, 2026 at approximately 03:07 CST. The hurdle-rate sources remain the recorded [Treasury Daily Par Yield Curve Rates, November 13, 2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Damodaran monthly implied U.S. ERP, November 1, 2026 trailing-12-month adjusted-payout observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

## Probability and output checks

- Probability sum: `0.28 + 0.46 + 0.23 + 0.03 = 1.000000000000`.
- Exact weighted value:  
  `0.28($32.414109792) + 0.46($20.279761364) + 0.23($8.954894574) + 0.03($0) = $20.464266721`, rounding to **$20.46**.
- Weighted value using the rounded JSON values is $20.4621, also rounding to **$20.46**.
- The JSON parses successfully, contains exactly four outcome objects and matches the table’s names, probabilities and rounded fair values.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand Renewal | 28% | $32.41 |
| O2 | Portfolio Reset | 46% | $20.28 |
| O3 | Elasticity Trap | 23% | $8.95 |
| O4 | Funding Break | 3% | $0.00 |

**Weighted fair value: $20.46**

**Ledger:** No Review-stage rows. No error needed fixing and no new larger problem was identified.

```json
[
  {"name": "Brand Renewal", "probability": 0.28, "fair_value": 32.41},
  {"name": "Portfolio Reset", "probability": 0.46, "fair_value": 20.28},
  {"name": "Elasticity Trap", "probability": 0.23, "fair_value": 8.95},
  {"name": "Funding Break", "probability": 0.03, "fair_value": 0.00}
]
```