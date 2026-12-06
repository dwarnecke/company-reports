# Review result

The corrected model passes review without further changes. No arithmetic, transcription, formula, outcome-table, change-log, or JSON errors were found.

Compare adopted no findings, so the only altered valuations were Refute finding R1’s excess-assets correction for O1–O4. R3 changed terminal-return reporting but not cash flows or values.

Calculations were rerun with decimal arithmetic in [06-review-audit.ps1](/C:/Users/Dylan/projects/company-reports/META/META-20261115T041733Z-155c/workings/06-review-audit.ps1) (SHA-256 `422954AF67D28DFC2C17AC76C8F885A36C9BE98205C3140E81CBBB7E2F87BBEC`). The known-answer check was `100 / 4 = 25`.

Notation: **F** = sourced fact; **D** = derived amount; **J** = retained judgment. Monetary schedule amounts are USD millions.

## Applied-finding verification

### R1 — Completed financing cash

The primary evidence supports the correction:

- Preferred-stock net proceeds were approximately $14.3 billion after full exercise of the over-allotment **(F, approximate)**. The subsequent filing confirms full exercise and issuance on November 2, 2026. [Meta Platforms, *Series A Mandatory Convertible Preferred Stock Prospectus Supplement*, Use of Proceeds, p. S-31](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm); [Meta Platforms, *$15 Billion Senior Notes Prospectus Supplement*, Recent Developments, p. S-2](https://www.sec.gov/Archives/edgar/data/1326801/000119312526448015/d135326d424b5.htm).
- USD-note proceeds were `26,160 − 11,222 = 14,938` **(D)** from the issuer’s as-adjusted cash table. [Meta Platforms, *$15 Billion Senior Notes Prospectus Supplement*, Capitalization, p. S-9](https://www.sec.gov/Archives/edgar/data/1326801/000119312526448015/d135326d424b5.htm).
- Euro-note proceeds were `21,256 − 11,222 = 10,034` **(D)**, using the same issuer table and its €1 = $1.12 translation. [Meta Platforms, *€9 Billion Senior Notes Prospectus Supplement*, Capitalization, p. S-14](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm).

All three filings were retrieved November 14, 2026 at 23:41 CST.

Thus:

`14,300 + 14,938 + 10,034 = 39,272 D`

`Original excess assets 42,449 + 39,272 = corrected excess assets 81,721 D`

The exact O1–O4 effect is:

`39,272 / 2,642 shares = $14.864496593 per share D`

The $81.721 billion amount remains a receipt-before-use estimate because an actual valuation-date cash balance is unavailable. This known limitation does not invalidate the reproduced R1 correction.

### R3 — Terminal return basis

R3 also reproduces. Terminal returns must compare NOPAT with total net investment, rather than net income with only equity-funded investment:

- `Reinvestment rate = P11 net investment / P11 NOPAT`
- `Implied return = g / reinvestment rate`
- `Incremental RONIC = (P11 NOPAT − P10 NOPAT) / P11 net investment`

The correction changes only reported metrics, not terminal owner cash, terminal value, or per-share value.

## Recomputed changed valuation schedules

The accepted hurdle remains 9.56%. The $28.700 billion forward receipt remains at period 2:

`28,700 / 1.0956² = 23,909.904946 D`

Only the equity-value bridges changed, so unchanged annual operating schedules are not reprinted.

| ID | PV forecast cash | PV terminal | PV forward | Corrected excess assets | Corrected equity value | Exact per share | Earlier corrected value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 611,441.739839 | 1,035,993.935970 | 23,909.904946 | 81,721 | 1,753,066.580754 | $663.537691429 | $663.54 |
| O2 | 422,195.793883 | 619,271.678229 | 23,909.904946 | 81,721 | 1,147,098.377058 | $434.178038251 | $434.18 |
| O3 | 136,599.661191 | 165,700.840439 | 23,909.904946 | 81,721 | 407,931.406575 | $154.402500596 | $154.40 |
| O4 | (26,774.504755) | (32,453.549588) | 23,909.904946 | 81,721 | 46,402.850602 | $17.563531643 | $17.56 |

O5 was also rerun. Discounted pre-event owner cash is negative $67,473.284259 million. With no pre-event common distribution and zero common recovery **(J)**, unfloored common value is negative and the common-equity floor produces $0.00 per share. Its schedule and value therefore remain unchanged.

## Terminal-return check

| ID | P10 NOPAT | P11 NOPAT | P11 net investment | Growth | Reinvestment/NOPAT | `g / reinvestment` | Incremental NOPAT RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 209,294.706904 | 215,573.548111 | 44,520.690761 | 3.00% | 20.65% | 14.53% | 14.10% |
| O2 | 161,257.468555 | 166,923.638423 | 69,043.520212 | 3.00% | 41.36% | 7.25% | 8.21% |
| O3 | 98,742.382405 | 101,210.941965 | 75,887.793696 | 2.50% | 74.98% | 3.33% | 3.25% |
| O4 | 24,747.037644 | 24,994.508020 | 28,984.260007 | 1.00% | 115.96% | 0.86% | 0.85% |

These match Refute’s R3 figures after rounding.

## Change and integrity checks

The R1 change log contains every affected outcome:

| Finding | ID | Probability before → after | Value before → after | Review |
|---|---|---|---|---|
| R1 | O1 | 18% → 18% | $648.67 → $663.54 | Reproduced |
| R1 | O2 | 42% → 42% | $419.31 → $434.18 | Reproduced |
| R1 | O3 | 27% → 27% | $139.54 → $154.40 | Reproduced |
| R1 | O4 | 11% → 11% | $2.70 → $17.56 | Reproduced |
| R1 | O5 | 2% → 2% | $0.00 → $0.00 | Reproduced; no value change |
| R3 | O1–O4 | Unchanged | Unchanged | Reporting-only correction reproduced |

The occasional apparent $14.87 difference between displayed before-and-after values results from separately rounded endpoints; the unrounded R1 effect is $14.864496593.

Probability sum:

`0.18 + 0.42 + 0.27 + 0.11 + 0.02 = 1.000000000000`

Weighted value using unrounded outcome values:

`Σ(pᵢ × Vᵢ) = $345.412224164 → $345.41`

Using the displayed two-decimal values gives $345.412400, which also rounds to $345.41.

The final JSON parses successfully, contains five outcomes, has exactly `name`, `probability`, and `fair_value` in each object, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Platform | 18% | $663.54 |
| O2 | Ad Flywheel | 42% | $434.18 |
| O3 | Compute Treadmill | 27% | $154.40 |
| O4 | Platform Contraction | 11% | $17.56 |
| O5 | Funding Rupture | 2% | $0.00 |

**Weighted fair value: $345.41**

**Ledger:** `ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect`

No rows. No error or larger unsupported problem was found in the Refute or Compare edits.

```json
[
  {"name": "AI Platform", "probability": 0.18, "fair_value": 663.54},
  {"name": "Ad Flywheel", "probability": 0.42, "fair_value": 434.18},
  {"name": "Compute Treadmill", "probability": 0.27, "fair_value": 154.40},
  {"name": "Platform Contraction", "probability": 0.11, "fair_value": 17.56},
  {"name": "Funding Rupture", "probability": 0.02, "fair_value": 0.00}
]
```