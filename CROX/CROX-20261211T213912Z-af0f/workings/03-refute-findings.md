# December 11, 2026 findings and corrections

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The Q4 normalized EBIT margin of 15.40% is inconsistent with the 20.5% company outlook and lacks a cost bridge supporting the shortfall, per the October 29 release, Fourth Quarter 2026. | Confirmed, applied | +$0.18 |
| F2 | Assumption | The baseline maturity description omits springing 2028 and 2031 liquidity tests in the Seventh Amendment, Exhibit 10.1. | Confirmed, applied | +$0.00 |
| F3 | Calculation error | The proposed cash-flow, balance, horizon-revenue and equity arithmetic error was not reproduced in the independent rebuild. | Rejected | — |
| F4 | Assumption | International and HEYDUDE sell-through evidence does not reduce the adoption, erosion or reorder cases to alternative numbers for the same mechanism, per Q3 10-Q Note 9. | Rejected | — |
| F5 | Assumption | The evidence does not invalidate conditional Classic clog preference or the core-brand return premium in A, B and D, per filed pricing and operating returns. | Rejected | — |
| F6 | Assumption | The Gordon formula does not iterate cumulative debt and interest through the early mature years, as shown by the independent terminal bridge. | Confirmed, applied to disclosure | +$0.00 |
| F7 | Outside discrepancy | Attributed Piper Sandler and Goldman Sachs coverage, secondary AI-assisted reporting, supplies alternative targets and channel observations without a transportable valuation. | Rejected | — |
| F8 | Outside discrepancy | MarketScreener and S&P Global aggregates and FactSet/WSJ, estimate aggregators, show incompatible published EPS or materially different forward earnings and funding assumptions without a filed basis for changing them. | Rejected | — |
| F9 | Outside discrepancy | MCH Analysis, independent third-party research, uses a five-year enterprise DCF and exit multiple, which changes the valuation basis. | Rejected | — |
| F10 | Outside discrepancy | Invest With Attention, blog-level research, cites 5% ROIC with insufficient basis to displace the normalized return test. | Rejected | — |

## Corrected schedule

P1 is the only annual period changed. The correction uses the issuer's Q4 adjusted guidance and preserves SBC, COGS, working capital and capex. Unverified cash generated before the cutoff is excluded from the equity bridge.

| IDs | Revenue | COGS | SG&A | EBIT | Interest | Tax | NI | D&A | Capex | WC investment | Net borrowing | Owner cash flow | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A, B, D | 4320.460 | 1774.869 | 1615.213 | 930.379 | 73.528 | 158.517 | 698.333 | 82.123 | 79.765 | -35.528 | -20.321 | 715.898 | 653.490 |
| C | 4320.460 | 1774.869 | 1615.213 | 930.379 | 73.528 | 158.517 | 698.333 | 82.123 | 79.765 | -35.528 | -270.321 | 465.898 | 425.284 |

Prior results are reproduced with `03-refute-recompute.ps1 -Original`. `03-refute-recheck.ps1` checks the correction analytically at the unrounded per-share level and verifies that later cash flows and terminal values did not change. `03-refute-consensus.ps1` reproduces the final table and validates the JSON. The outside data items use the MarketScreener annual and quarterly projected income statement, supplemented by S&P Global via Simply Wall St and the FactSet series displayed by WSJ.
