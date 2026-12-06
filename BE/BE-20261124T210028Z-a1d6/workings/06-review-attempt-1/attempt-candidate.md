# Bloom Energy review

Valuation date: November 24, 2026. Units are USD millions except per-share amounts.

## Review conclusion

All outcome valuations, sensitivities, probabilities, source-based corrections, discount timing, terminal calculations, and balance-sheet identities reproduced.

One reporting error required correction: the Compare stage’s printed outcome values produce a weighted value of $40.315, which rounds to **$40.32**, not $40.31. No outcome probability, value, schedule, or sensitivity changed.

## Source and calculation checks

R1 remains supported. Bloom reported 294.757 million basic shares, 15.610 million dilutive stock awards, 13.922 million convertible-note shares, and 324.289 million total diluted shares. Because the model retains the convertible notes as debt, its denominator correctly excludes their shares:

`294.757 + 15.610 = 310.367 million shares`

The full-precision weighted effect of R1 is +$1.714163 per share, reproducing the reported +$1.71. Figures are sourced from Bloom Energy, *Quarterly Report on Form 10-Q for the quarter ended September 30, 2026*, Note 15 p.38 and Note 8 pp.23–25, retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

C1 also remains supported. Sourced figures are $2,486.702 million of unrestricted cash, $2,367.804 million in money-market funds, and $22.129 million of Q3 interest income. Derived amounts are:

- Annualized cash yield: `22.129 × 4 / 2,486.702 = 3.5596%`
- Interest retained on the $450 million operating-cash minimum: $16.018 million
- Interest excluded with $2,036.702 million of excess cash: $72.498 million
- Full-precision weighted effect: +$0.384498 per share, reproducing +$0.38

The figures and the statement that interest is earned primarily on money-market investments appear in Bloom Energy’s Q3 Form 10-Q, pp.3–4, Note 4 p.15, and MD&A p.52, retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm)

Allocating the observed yield proportionally to operating cash and continuing that yield on a fixed $450 million balance remain disclosed judgments. The filing does not identify interest by individual cash account or guarantee the future yield, but it supports retaining some income on cash that remains in the operating business. Nothing in the reopened source disproves the correction.

C2 remains source-supported but value-neutral. NTT DATA announced a 900 MW agreement with initial shipments expected in 2027, while also identifying the deployment quantity and commencement date as forward-looking. No disclosed delivery schedule or economics supports a model change. NTT DATA, *NTT DATA Announces Agreement with Bloom Energy for 900 MW of Onsite Power Generation Across Multiple Data Center Projects*, November 5, 2026, opening announcement and forward-looking statements, retrieved November 24, 2026. [NTT DATA release](https://www.nttdata.com/en-us/news/2026/ntt-data-announces-agreement-with-bloom-energy)

## Recalculation

The known arithmetic check, `1 / 1.10 = 0.9090909091`, passed. Discount factors were rebuilt by repeated division. Every annual owner-cash-flow identity and operating balance sheet matched within $0.000000001 million. Period-11 reinvestment reproduced `(g / R) × NOPAT`, and terminal values remained discounted from the end of period 10.

| ID | PV periods 1–10 | Terminal value | PV terminal | Equity value | Review value/share | Compare value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $9,522.902897 | $37,615.245099 | $15,430.061811 | $26,989.666708 | $86.960491 | $86.96 |
| O2 | $3,962.594797 | $10,581.580727 | $4,340.645508 | $10,339.942305 | $33.315212 | $33.32 |
| O3 | $351.987396 | $(11.209585) | $(4.598258) | $2,384.091139 | $7.681523 | $7.68 |
| O4 | $3,740.848693 | $22,668.114173 | $9,298.634155 | $15,076.184848 | $48.575347 | $48.58 |
| O5 | — | — | — | $(634.991270) unfloored | $0.00 floored | $0.00 |

The four sensitivities for every outcome also reproduced exactly at the displayed precision. Because no outcome or schedule changed, none is reprinted below.

The final probabilities sum to exactly 1.00 and remain in permitted 0.05 increments. The weighted-value check using the table’s printed values is:

`0.25×86.96 + 0.45×33.32 + 0.15×7.68 + 0.05×48.58 + 0.10×0.00 = 40.315 → $40.32`

The hidden-precision outcomes produce $40.312964, explaining the previous $40.31 presentation, but the Review procedure expressly requires recomputation from the values as printed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Onsite Standard | 0.25 | $86.96 |
| O2 | Competitive Supplier | 0.45 | $33.32 |
| O3 | Gas Retreat | 0.15 | $7.68 |
| O4 | Hydrogen Pivot | 0.05 | $48.58 |
| O5 | Contract Restructuring | 0.10 | $0.00 |

**Weighted fair value: $40.32 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The Compare outcome table’s printed probabilities and values total $40.315, but its weighted value was reported as $40.31; decimal recomputation from the printed table gives $40.32. | Confirmed—applied | +$0.01/share |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Onsite Standard", "probability": 0.25, "fair_value": 86.96},
  {"name": "Competitive Supplier", "probability": 0.45, "fair_value": 33.32},
  {"name": "Gas Retreat", "probability": 0.15, "fair_value": 7.68},
  {"name": "Hydrogen Pivot", "probability": 0.05, "fair_value": 48.58},
  {"name": "Contract Restructuring", "probability": 0.10, "fair_value": 0.00}
]
```