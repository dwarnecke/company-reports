# Triumph Financial review, December 16, 2026

| ID | Type | Finding | Disposition | Weighted effect per share |
|---|---|---|---|---:|
| F1 | Assumption | Evidence supports the A adoption path and its operating advantage, while terminal excess returns lack a durable barrier. Triumph and Transfix announcement, NTG selection, Epay FAQs and DAT settled-load study. | Confirmed, applied | -1.09 |
| F2 | Calculation error | The model reused 15 calendar days of 2026 Section 382 cap after assuming that the 2026 cap was consumed. Triumph FY2025 10-K Note 12 and original driver inputs. | Confirmed, applied | -0.00 |
| F3 | Assumption | The acquired-intangible path differed from filed estimates and amortized part of an indefinite-lived asset. Triumph FY2025 10-K Notes 2 and 7 and September 2026 10-Q Note 6. | Confirmed, applied | -0.09 |
| F4 | Assumption | A servicing withdrawal and autonomous fleet concentration could create an uncovered case. Triumph September 2026 10-Q Liquidity, Aurora Q3 letter and Charger announcement. | Rejected | none |
| F5 | Outside discrepancy | Yahoo Finance and Stock Analysis (aggregators) showed a lower trailing revenue number than filed net interest plus noninterest income. | Rejected | none |
| F6 | Outside discrepancy | MarketScreener (aggregated estimates) showed lower rebased two-period sales and common earnings, without enough disclosure to attribute the gaps to a specific forecast driver. | Rejected | none |
| F7 | Outside discrepancy | S&P Global and TipRanks via Stock Analysis (aggregated targets), and DA Davidson via The Fly (second-hand sell-side), give dated one-year targets with unknown common cash-flow methods. | Rejected | none |

The independent lock was made before looking at consensus. During recheck the separately located Note 2 useful life extended the judgement allocation of the already identified F3 tail to FY2037. This was an issuer-note correction. Retest all three stages with ./03-refute-recompute.ps1 -Export, then ./03-refute-schedules.ps1 -Save and ./03-refute-consensus.ps1 -ExportFinal.
