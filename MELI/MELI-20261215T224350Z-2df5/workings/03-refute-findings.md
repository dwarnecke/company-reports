# Findings and dispositions

All sources retrieved 2026-12-15. Independent challenge recorded in 03-refute-own-challenge.md. Annual and terminal rebuilds, the consensus bridge and the printed-value check are in the corresponding numbered scripts and their outputs.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The FY2026 closing stub in 02-model-dcf.ps1 used FY2027 take rates to monetize projected December 2026 Commerce and Payments volume. | Confirmed, applied | -$0.03 |
| F2 | Calculation error | The fade sensitivity in 02-model-dcf.ps1 omitted net-credit and operating-liquidity working-capital ratios, which the Q3 10-Q Item 2 places within Fintech working capital. | Confirmed, applied | +$0.00 |
| F3 | Calculation error | The previous weighted headline in 02-model.md differs by $0.01 from the result using the printed row values as required in this part. | Confirmed, applied | +$0.01 |
| F4 | Calculation error | The Credit Retrenchment prose in 02-model.md miscopies P3 and P4 growth from the annual drivers. | Confirmed, applied | +$0.00 |
| F5 | Assumption | A combined marketplace and credit stress path warrants separate probability mass, tested against 01-research.md, the September 10-Q and Sea Q3 results. | Rejected | — |
| F6 | Assumption | Rival fast shipping has already eliminated the regional fulfillment return advantage, tested against MELI Q3 exhibit 99.1, Amazon Brasil logistics coverage and Sea Q3 slides. | Rejected | — |
| F7 | Assumption | Funding evidence requires adding all available assets to equity or treating the entire IFC facility as incremental cash, tested against 10-Q Note 10 and IFC's press release. | Rejected | — |
| F8 | Outside discrepancy | BTG Pactual's sell-side credit review treats arrears as deteriorating and cautions about margin recovery, tested against the filed delinquency schedule and cohort performance. | Rejected as DCF change | — |
| F9 | Outside discrepancy | Petrini Valores' sell-side company-adjusted cash flow and Aephel's independent credit coverage measure use different bases from owner cash flow and the filed EBIT coverage proxy. | Rejected | — |
| F10 | Outside discrepancy | MRInvest's independent web report uses a lower mature margin and a materially lower FCFF-based value, with its own WACC, timing and capitalization. | Rejected | — |
| F11 | Outside discrepancy | MarketScreener's aggregated consensus has higher P1 and P2 net income than Marketplace Lead after the date bridge. | Rejected as DCF change | — |

F1 changed outcome values A 3302.92 to 3302.88, B 5301.53 to 5301.45, C 613.76 to 613.86 and D 2207.38 to 2207.37. The probabilities are .50, .25, .15, .08 and .02. E is 0.00. Weighted printed fair value is 3245.47.
