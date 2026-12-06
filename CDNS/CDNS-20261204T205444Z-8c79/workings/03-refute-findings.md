# Cadence refutation findings

Valuation date and retrieval date 2026-12-04. USD billions except per-share figures. Final weighted value from the displayed outcomes 162.346000, rounded to 162.35. Displayed stages 162.595800, 162.385500, 162.346000. All six outcome probabilities total 1.00. No probability or operating-path redefinition.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | September operating prepaids still included 80.663m of marketable bonds classified as excess assets in the DCF. Cadence Q3 Form 10-Q, Notes 12 and 13. | Confirmed | -$0.21 |
| F2 | Assumption | The opening and P1 capex bridges missed the midpoint implied by the Q4 capex outlook. Cadence Q3 CFO Commentary, p. 3 and 10-Q cash flows. | Partly confirmed | -$0.04 |
| F3 | Calculation error | P1 revenue in Model's introductory table should display A 7.273 and D 6.896. Independently rebuilt rows. | Confirmed | $0.00 |
| F4 | Assumption | No current conditional case fails the 25% research size rule. A is the furthest at P10. Research Size and independently rebuilt forecast. | Rejected | $0.00 |
| F5 | Assumption | Multiple qualified competitors and time-limited China remedies do not remove the validation and workflow barriers on the retained installed projects. TSMC EDA Alliance and SAMR July 14, 2025 Sections V-VI. | Rejected | $0.00 |
| F6 | Assumption | Chip sales contractions in 2019 and 2023 did not translate into annual Cadence sales declines, so a copied semiconductor shock to consolidated EDA is unsupported. SIA industry history and Cadence FY2022/FY2025 10-Ks. | Rejected | $0.00 |
| F7 | Assumption | Early separately priced agent contracts do not establish broad independent control-layer renewals. Cadence CEO at UBS December 1, Pricing discussion. | Rejected | $0.00 |
| F8 | Outside discrepancy | The tape's 45% and above margin is an adjusted management expectation and does not establish a substitute GAAP owner-income input. UBS conference, direct management remarks in Stock Analysis transcript, with CFO reconciliation. | Rejected | $0.00 |
| F9 | Outside discrepancy | MarketScreener, financial-data aggregator, has higher rebased net income but no bridge for forecast basis items. Projected Income Statement. | Rejected | $0.00 |
| F10 | Outside discrepancy | MarketScreener share count and Nexqual debt display, aggregators, are not substitutes for SEC basic shares and funded principal. Q3 Form 10-Q cover, income statement and Note 5. | Rejected | $0.00 |
| F11 | Outside discrepancy | October broker targets and the quoted Morningstar estimate are on other dates and the underlying aligned models are unavailable. S&P Global via Stock Analysis and Morningstar figure as republished by Altamira. | Rejected | $0.00 |
| F12 | Outside discrepancy | Altamira, rules-based calculator, and the independent February blog DCF use different cash-flow or margin conventions and discount rates. Both published methods. | Rejected | $0.00 |
| F13 | Outside discrepancy | Nasdaq Research relays Bloomberg's cumulative AI-enabled sales projection, whose incremental separately paid attach cannot be verified in Cadence disclosures. Nasdaq Inside the Index pp. 1-2 and October CFO comments. | Rejected | $0.00 |

Original and corrected driver reruns are in 03-refute-valuation.ps1. Final check, consensus, schedules, and JSON validation are in 03-refute-recheck.ps1 and its output files. The F3 display corrections leave the ledger values unchanged.
