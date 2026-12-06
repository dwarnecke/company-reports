# ZTS Refute findings, December 4, 2026

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The previous weighted display used unrounded inputs and cannot be reproduced from the printed outcome table in 02-model.md. | Confirmed, applied | -$0.01 |
| F2 | Calculation error | The original terminal interest formula implicitly compounded opening debt more slowly than its own funding schedule, as reproduced in 03-refute-dcf.ps1. | Confirmed, applied | -$3.65 |
| F3 | Assumption | The old terminal funding implies about 4.65–5.78 times net leverage, beyond the demonstrated financing envelope in Zoetis's September 2026 10-Q, Note 9. | Confirmed, applied | -$4.48 |
| F4 | Assumption | The 2025 10-K, Item 1, and FDA approval records support retaining the scaled manufacturing and qualification barrier in the cases where it remains material. | Rejected | $0.00 |
| F5 | Assumption | FDA labeling, Elanco's November release, Zoetis's December launches and Neogen's November 8-K do not establish a missed cause or require a size change. | Rejected | $0.00 |
| F6 | Assumption | The Treasury daily curve and the NYU December adjusted-payout update establish an as-of valuation rate of 9.70%. | Rejected | $0.00 |
| F7 | Outside discrepancy | Argus, professional research dated November 9, compares noncurrent debt and the 10-Q reconciles the September difference with $750m current debt. | Rejected | $0.00 |
| F8 | Outside discrepancy | Morningstar, professional research dated October 16 and November 6, offers a company-level moat judgment that does not resolve the segment-specific erosion shown in primary records. | Rejected | $0.00 |
| F9 | Outside discrepancy | MCH Analysis, an independent public write-up dated December 2, uses a different cash-flow, discount, exit and share-count basis from the SEC-anchored equity DCF. | Rejected | $0.00 |
| F10 | Outside discrepancy | MarketScreener, a data aggregator, reports softer consensus earnings and a lower net debt path without the issuer reconciliation needed to change the DCF. | Rejected | $0.00 |

Original weights at printed values produce $104.554300. Interest-only weights produce $100.903700. Final weights produce $96.423600. The final JSON ties to the outcome table and includes exactly three fields per row.
