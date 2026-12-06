# SNDK — Review stage

## Conclusion

No error was found in the corrected model. All outcome values, sensitivities, probabilities, finding effects, and the $145.11 weighted fair value were reproduced. Compare made no changes, so no additional outcome required recomputation.

The independent PowerShell calculation is [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/06-review-recompute.ps1). It uses `[decimal]` arithmetic, passes the `1.1 + 2.2 = 3.3` test, and constructs discount factors by repeated division.

Figures below are derived unless identified as sourced. Probabilities remain judgments inherited from the corrected outcome set. Sources were retrieved November 24, 2026.

## Recalculation

The review independently applied each outcome’s recorded segment growth, margins, taxes, D&A, capex, working capital, other reinvestment, terminal reinvestment, and excess assets.

| ID | Earlier value | Recomputed value | Rounded value | Result |
|---|---:|---:|---:|---|
| W1 | $273.68 | $273.6845 | $273.68 | Reproduced |
| W2 | $105.83 | $105.8305 | $105.83 | Reproduced |
| W3 | $252.85 | $252.8531 | $252.85 | Reproduced |
| W4 | $25.18 | $25.1755 | $25.18 | Reproduced |
| W5 | $0.00 | $0.0000 | $0.00 | Reproduced; unfloored value $(2.5067) |

No schedule is reprinted because none changed.

### Applied-finding audit

- **R1 — omitted time deposit:** Sandisk reported a sourced $70 million purchase of short-term investments in the cash-flow statement and identified it as a time deposit with an original maturity exceeding 90 days, included in Other current assets. The source therefore supports treating it as an excess financial asset under the model’s conventions. ([Sandisk Corporation, FY2027 Q1 Form 10-Q, cash-flow statement p. 8 and Note 6 p. 17](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), lines 350 and 742–770.) The derived effect is `70 / 1,208 = $0.057947` per going-concern share and `0.95 × $0.057947 = $0.055050` on weighted value. W5’s unfloored recovery improves but remains below zero.

- **R2 — W3 terminal moat:** Sandisk described the August 2026 HBF release as the first technical specification, developed with SK hynix, openly available, and intended to foster an early-stage ecosystem through open collaboration. It also identified integration, technical, performance, and economic questions still requiring development. ([Sandisk, “Sandisk and SK hynix Advance Global Standardization of High Bandwidth Flash,” paragraphs at lines 25–50](https://investor.sandisk.com/news-releases/news-release-details/sandisk-and-sk-hynix-advance-global-standardization-high).) OCP independently records Sandisk and SK hynix as co-contributors to specification version 0.7.0. ([Open Compute Project, Storage contributions, HBF entry at lines 119–131](https://www.opencompute.org/contribution-family/storage/).) These sources support removing an above-discount-rate terminal return, not removing the HBF operating outcome. Replacing `R = 15%` with `R = r = 9.33%` reproduces W3’s change from $275.0600 to $252.8531 and its $(2.2207) weighted effect.

- **R3 — Nanya sensitivity discounting:** The original model calculated Nanya’s present value once at the base discount rate and then reused global excess assets when running rate sensitivities; the relevant calculation is at lines 39–47 and the sensitivity calls at lines 308–309 of [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/03-model-dcf.ps1:39). The filing reports a sourced $2.289 billion fair value and a three-year statutory lock-up. ([Sandisk FY2027 Q1 Form 10-Q, Note 6 p. 17](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), lines 747 and 768–769.) Re-discounting reproduces after-tax values of $1,582.6464 million at 8.33%, $1,539.6148 million at 9.33%, and $1,498.1292 million at 10.33%. The corresponding sensitivity corrections are +$0.035622 and −$0.034342 per share, with no base-value effect.

## Integrity checks

- Probabilities total `1.0000000000`, within `1e-9`, and every probability is in a 0.05 step.
- Every outcome has an ID, name, probability, and value.
- The refute-stage change log covers R1 for W1–W5, R2 for W3, and R3’s sensitivity changes for W1–W4.
- Printed-value weighting is:

  `0.25×273.68 + 0.45×105.83 + 0.10×252.85 + 0.15×25.18 + 0.05×0.00 = 145.1055`, or **$145.11**.

- Weighting the unrounded schedules gives $145.106481, also $145.11.
- The final JSON parses, contains five objects with exactly `name`, `probability`, and `fair_value`, and matches the outcome table.
- No change rests on the resulting valuation.
- Review scope was limited to validating the corrected model from its recorded drivers and sources; it did not reopen unchanged forecasting judgments.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Contracted Platform | 0.25 | $273.68 |
| W2 | Cycle Normalizes | 0.45 | $105.83 |
| W3 | HBF Platform | 0.10 | $252.85 |
| W4 | Moat Erosion | 0.15 | $25.18 |
| W5 | Financial Distress | 0.05 | $0.00 |

## Weighted fair value

**$145.11 per share**

## Findings

No rows—no corrected-model errors were found.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

No rows—no outcome probability or value was changed.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

No rows—no outcome was fixed during review.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Contracted Platform","probability":0.25,"fair_value":273.68},
  {"name":"Cycle Normalizes","probability":0.45,"fair_value":105.83},
  {"name":"HBF Platform","probability":0.10,"fair_value":252.85},
  {"name":"Moat Erosion","probability":0.15,"fair_value":25.18},
  {"name":"Financial Distress","probability":0.05,"fair_value":0.00}
]
```