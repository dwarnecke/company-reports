# Review

No errors requiring correction were found. Refute’s applied changes reproduce from the recorded drivers and primary sources; Compare adopted no changes. All outcome values, probabilities, change-log transitions, balance sheets, and the final JSON are consistent. Consequently, no schedules are reprinted and no Review ledger rows are added.

## Recalculation

Constants retained: `r = 9.56%`; diluted shares `1,665.087251 million`; excess assets `$7.024 billion`; opening invested capital `$68.444 billion`; `L = $7.079bn / $68.444bn = 10.342762%`. Schedules below are USD millions except per-share values.

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Equity value | Exact per-share value | Earlier-stage value |
|---|---:|---:|---:|---:|---:|---:|
| O1 Open platform | 225,073.280 | 315,954.083 | 7,024 | 548,051.362 | $329.142729 | $329.14 |
| O2 Co-designed supplier | 127,170.743 | 141,285.920 | 7,024 | 275,480.662 | $165.445181 | $165.45 |
| O3 Subsidized scale | 69,909.286 | 56,128.793 | 7,024 | 133,062.079 | $79.912977 | $79.91 |
| O4 Platform displacement | 17,786.504 | 19,590.995 | 7,024 | 44,401.500 | $26.666170 | $26.67 |
| O5 Funding rupture | Event/recovery valuation | — | Included in recovery | — | $4.048826 unfloored and floored | $4.05 |

Every O1–O4 operating balance sheet reconciled within `$0.000001 million`. O5’s positive recovery means the common-equity floor does not bind.

Period 1 correctly uses `41/91` of Q4 2026 and `324/364` of FY2027. AMD’s 52/53-week year ends on the last Saturday of December, supporting December 26, 2026 and December 25, 2027 as the relevant year-ends. This is a derived timing calculation from [AMD FY2025 Form 10-K, Business and Note 2](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm), reopened November 15, 2026, 03:23 CST.

## Applied-change verification

| Finding | Reproduced signed per-share effects: O1; O2; O3; O4; O5 | Weighted effect |
|---|---|---:|
| R1 | −$0.89339635; −$0.54786026; −$0.54621597; −$0.08647960; +$3.91967834 | −$0.52498033 |
| R2 | −$0.02401195; −$0.00921610; −$0.01000490; +$0.01054022; $0 | −$0.01202412 |
| R3 | +$2.24831150; +$0.94293382; +$0.48805908; +$0.04334144; $0 | +$1.16639235 |
| R4 | +$0.17042876; +$0.16210603; +$0.16207736; +$0.15101250; +$0.12914758 | +$0.16305132 |
| R5 | Central values unchanged | $0 |
| R10 | Central values unchanged | $0 |

The underlying evidence remains supportive:

- R1: AMD reported `$7.404 billion` cash and `$8.372 billion` short-term investments, totaling `$15.776 billion`. The `$9 billion` minimum operating balance remains a labeled judgment; `$6.776 billion` is therefore derived excess before R4. [AMD Q3 2026 Form 10-Q, balance sheet p. 5](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), reopened November 15, 2026, 03:23 CST.
- R2: Note 9 reports `$7.125 billion` principal less `$46 million` unamortized discount and issuance costs, producing `$7.079 billion` carrying debt. [AMD Q3 2026 Form 10-Q, Note 9, pp. 17–18](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), reopened November 15, 2026, 03:23 CST.
- R4: Note 8 reports `$1.348 billion` of long-term marketable investments, including `$1.1 billion` subject to sale restrictions through October 2028. The derived unrestricted amount remains `$248 million`, producing `$7.024 billion` final excess assets. [AMD Q3 2026 Form 10-Q, Note 8, pp. 15–16](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), reopened November 15, 2026, 03:23 CST.
- R5: True pre-fade revenue growth is 13.1108% for O1, 10.8434% for O2 and 17.4825% for O3, each above `r`; their finite Gordon sensitivities are therefore invalid. O4’s period-10 growth hold reproduces `$27.820689`.
- R10: The partial normalization reproduces exactly as `7.725 − 0.896×84% + 1.097×84% − 0.918 + 0.143×84% + 0.033×84% − 0.360×84% = $6.82128 billion`, reported as `$6.821 billion`. Relevant one-offs remain supported by the [Q3 Form 10-Q](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) and the Q1–Q3 reconciliation appendices: [Q1 slides 21–23](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000072/amdq126earningsslidesfin.htm), [Q2 slides 21–23](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000121/amdq22026earningsslidesf.htm), and [Q3 reconciliation](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/q32026991.htm), reopened November 15, 2026, 03:23 CST. This remains an upper bound because the TTM licensing gain and item-level taxes are undisclosed.

The previously recorded unresolved limitations—operating-cash interest allocation, undisclosed acquisition economics, and unsupported O5 loss-severity assumptions—remain prior-stage findings, not new Review findings.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open platform | 30% | $329.14 |
| O2 | Co-designed supplier | 43% | $165.45 |
| O3 | Subsidized scale | 17% | $79.91 |
| O4 | Platform displacement | 8% | $26.67 |
| O5 | Funding rupture | 2% | $4.05 |

Weighted fair value: **$185.68**. Exact-schedule calculation is `$185.683723005`; calculation from the displayed rounded outcome values is `$185.684800000`. Both round to `$185.68`, and probabilities total exactly `1.000000000000`.

## Ledger

No Review findings; no rows added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Open platform", "probability": 0.30, "fair_value": 329.14},
  {"name": "Co-designed supplier", "probability": 0.43, "fair_value": 165.45},
  {"name": "Subsidized scale", "probability": 0.17, "fair_value": 79.91},
  {"name": "Platform displacement", "probability": 0.08, "fair_value": 26.67},
  {"name": "Funding rupture", "probability": 0.02, "fair_value": 4.05}
]
```