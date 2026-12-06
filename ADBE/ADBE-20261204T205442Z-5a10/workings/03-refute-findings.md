# Adobe refutation findings

Valuation and retrieval date December 4, 2026. The independent review is in 03-refute-independent.md. Only B and D changed in the DCF. Applying the accepted creative yield in the one FY2028 day in P1 reduces each going concern's P1 revenue by $0.166919 million and the weighted value by $0.0000657835 per share before rounding. The corrected weighted value is $342.74 per share.

| ID | Type | Finding | Disposition | Weighted effect |
|---|---|---|---|---:|
| F1 | Calculation error | The sole FY2028 day in P1 used the old price in B and D. | Confirmed and applied | -0.000066 |
| F2 | Assumption | The Dec 1 strategy and Dec 2 Salesforce filing do not demonstrate an omitted operating mechanism. | Rejected | None |
| F3 | Assumption | Affinity file limitations and Adobe's deployed integrations do not establish that the scoped switching costs have vanished. | Rejected | None |
| F4 | Assumption | Higher hosting costs can constrain margins but do not establish a different long-run path than the scenario budgets. | Rejected | None |
| F5 | Assumption | Changes to funding and December shares are not established by the current Adobe filings. | Rejected | None |
| F6 | Outside discrepancy | Morningstar and RBC's freemium risk is already tested in the operating paths. | Rejected | None |
| F7 | Outside discrepancy | December targets and CMBI's June P/E valuation use bases that differ from owner cash flow. | Rejected | None |
| F8 | Outside discrepancy | MarketScreener's net income gap does not identify a new operating assumption. | Rejected | None |
| F9 | Outside discrepancy | The aggregator cash flow, Altamira's quoted debt and Q3 diluted shares are on different bases. | Rejected | None |
| F10 | Outside discrepancy | Altamira and Moschovakis leave required inputs unavailable for a common-basis comparison. | Rejected | None |

MarketScreener consensus source, estimates in its projected annual and quarterly income statements, retrieved December 4, 2026. https://www.marketscreener.com/quote/stock/ADOBE-INC-4844/finances/

Estimates are dated to December 4, 2027 and 2028. The last three added days extrapolate the FY28 Q1 daily rate because FY29 Q1 is unavailable. Derive EPS from GAAP-like net income and the run's 389.7m share proxy. Weighted operating figures represent the 99% A-E probability contribution because F has no interim operating forecast. The signed known book-cash tax basis is -$35m each year. The part due to forecast investment earnings cannot be isolated.

The corrected schedules, sensitivity results, consensus and gap tables are in the 03-refute CSVs. 03-refute-recompute.ps1 reconstructs both prior and corrected results. 03-refute-recheck.ps1 validates the final outcome table and JSON.
