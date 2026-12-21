# Refute findings and changes

Valuation date December 16, 2026. See the frozen pre-search futures and independent challenge in `03-refute-futures.md` and `03-refute-internal.md`. `03-refute-audit.ps1` rebuilds the prior and corrected DCFs and writes each corrected schedule and `03-refute-values.csv`. `03-refute-consensus.ps1` separately writes the consensus and gap tables. All values below are USD per Moderna common share.

| ID | Finding | Disposition | Exact-weight effect, rounded to four decimals |
|---|---|---|---:|
| F1 | Period-1 COGS used a calendar splice twice on the variable charges. | Confirmed and applied | -0.0039 |
| F2 | Interest used the old term rate too long and missed leap-year timing on the replacement notes. | Confirmed and applied | +0.0021 |
| F3 | Capex responded directly to the reimbursement price sensitivity independently of volume. | Confirmed and applied | 0.0000 |
| F4 | Recordati holds exclusive commercial rights to PA and Moderna's upside is royalties and milestones. | Confirmed and applied | -0.1913 |
| F5 | Sponsor milestones support later paid non-melanoma launches in B's middle path. | Partly confirmed and applied | -1.1408 |
| F6 | Morningstar's $950m litigation charge conflates cash paid with $876m expensed. | Rejected as an objection to the model | None |
| F7 | Norovirus missed the interim success hurdle, with a further cohort deferred. | Partly confirmed and applied to context | 0.0000 |
| F8 | Morningstar's forecast implies better sustained commercial economics without primary evidence of those economics at paid scale. | Rejected | None |
| F9 | MarketScreener consensus has smaller losses and a steeper FY2028 ramp without an attributable operating bridge. | Rejected as a correction | None |

| Finding | ID | Probability before -> after | Per-share value before -> after |
|---|---|---|---|
| F1 | A | 0.40 -> 0.40 | 19.39 -> 19.39 |
| F1 | B | 0.30 -> 0.30 | 28.53 -> 28.53 |
| F1 | C | 0.15 -> 0.15 | 22.47 -> 22.47 |
| F1 | D | 0.07 -> 0.07 | 18.38 -> 18.38 |
| F1 | E | 0.05 -> 0.05 | 20.50 -> 20.50 |
| F2 | A | 0.40 -> 0.40 | 19.39 -> 19.39 |
| F2 | B | 0.30 -> 0.30 | 28.53 -> 28.53 |
| F2 | C | 0.15 -> 0.15 | 22.47 -> 22.47 |
| F2 | D | 0.07 -> 0.07 | 18.38 -> 18.38 |
| F2 | E | 0.05 -> 0.05 | 20.50 -> 20.50 |
| F4 | E | 0.05 -> 0.05 | 20.50 -> 16.67 |
| F5 | B | 0.30 -> 0.30 | 28.53 -> 24.73 |

The corrected unrounded weighted value is 20.6645652033285. The weighted value based on the prices printed in the final table and verified JSON is 20.6656, which rounds to 20.67.
