# JPMorgan Chase & Co. — Review stage

No errors require fixing, and no larger unsupported problem remains open. Every Refute-stage valuation, sequential adjustment, probability and final table entry independently reproduces. Compare made no applied changes.

Evidence was re-opened and calculations rerun on November 15, 2026, through 03:12 CST. Calculations are reproduced in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/JPM/JPM-20261115T074402Z-1e6b/workings/06-review-final.ps1>).

## Recomputed outcomes

All figures are USD millions except per-share values. The recomputation independently rebuilt the participating-award allocation, period-1 components, financing classification, annual cash flows, discount factors, period-11 terminal value and per-share value.

| ID | Explicit PV | Terminal PV | Recomputed per share | Earlier value | Result |
|---|---:|---:|---:|---:|---|
| O1 | 385,510.033 | 578,242.318 | $362.311619 | $362.31 | Reproduced |
| O2 | 352,984.802 | 451,938.645 | $302.601718 | $302.60 | Reproduced |
| O3 | 266,005.739 | 341,090.859 | $228.230988 | $228.23 | Reproduced |
| O4 | 271,547.990 | 262,874.312 | $200.909922 | $200.91 | Reproduced |
| O5 | 199,668.559 | 298,432.093 | $187.255215 | $187.26 | Reproduced |
| O6 | 208,052.321 | 353,184.512 | $210.990536 | $210.99 | Reproduced |
| O7 | 0 | 0 | $0.000000 | $0.00 | Reproduced |

No schedule changed, so none is reprinted.

## Applied-finding verification

### R1 — participating securities

The filed two-class EPS method allocates income between common shares and dividend-participating awards and excludes participating awards from incremental diluted shares. The underlying bridge remains:

`($55,681m + $51,837m − $42,991m) / ($55,949m + $52,065m − $43,204m) = 99.56333899%`.

[JPMorgan Chase, 2025 Form 10-K, Note 23, p. 286](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q26 Form 10-Q, Note 18, p. 174](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Sourced inputs; allocation derived.**

R1’s sequential effects reproduce:

| ID | Recomputed R1 effect |
|---|---:|
| O1 | −$2.005496 |
| O2 | −$1.636406 |
| O3 | −$1.319384 |
| O4 | −$0.997683 |
| O5 | −$1.009732 |
| O6 | −$1.071208 |

### R2 — period-1 timing

The filing confirms 4Q26 guidance of approximately $28bn total NII, $25.5bn NII excluding Markets and $27.5bn adjusted expense. The corrected schedules continue to use 46/365 of the guided component and 319/365 of the outcome run rate. [JPMorgan Chase, 3Q26 Form 10-Q, Outlook, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Sourced guidance; timing derived.**

R2’s sequential effects reproduce:

| ID | Recomputed R2 effect |
|---|---:|
| O1 | −$1.013483 |
| O2 | +$0.055490 |
| O3 | +$1.604982 |
| O4 | +$1.066635 |
| O5 | +$4.685988 |
| O6 | +$0.599939 |

### R3 — structured-note funding

The filing confirms $154,004m of structured notes classified as long-term debt and $14,995m as short-term borrowings. It attributes changes in these balances to Markets issuance driven by client demand and separately presents their embedded market risks. [JPMorgan Chase, 3Q26 Form 10-Q, Liquidity Risk Management pp. 57–58 and Note 3 p. 116](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Sourced facts.**

The corrected amounts reproduce:

- Structured notes reclassified: `$154,004m + $14,995m = $168,999m`.
- Valuation debt: `$531,499m − $168,999m = $362,500m`.
- Invested capital: `$362,500m + $372,368m = $734,868m`.
- `L = $362,500m / $734,868m = 49.32858690%`.

R3’s sequential effects reproduce:

| ID | Recomputed R3 effect |
|---|---:|
| O1 | +$7.887650 |
| O2 | +$8.403553 |
| O3 | +$12.545364 |
| O4 | +$7.877374 |
| O5 | +$11.944205 |
| O6 | +$8.261260 |

### R4, R5 and R7

- R4’s NOPAT/total-investment terminal-return correction reproduces and does not change cash flows.
- R5’s corrected pre-fade sensitivity remains separate from base values.
- R7 remains supported: management identifies competitive pressure from yield-seeking flows, fintechs and personal agents while citing branches, primary relationships and trust as defenses. That evidence makes the distribution advantage outcome-dependent rather than unconditional. [JPMorgan Chase, 3Q26 earnings transcript, pp. 2–3](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf).

All three retain zero base-value effect.

## Integrity checks

- Probability sum: **1.000000000000**.
- Exact-value weighting: **$291.038316** per share.
- Weighting the displayed cent values: **$291.037050** per share.
- Both round to **$291.04**.
- Every outcome has an ID, unique name, probability and value.
- O1–O6 appear in the Refute change log for R1–R3; R4, R5 and R7 correctly record zero base-value changes.
- Compare adopted no discrepancies, so it required no additional outcome change-log rows.
- The final JSON parses as seven objects.
- Each JSON object contains exactly `name`, `probability` and `fair_value`.
- JSON probabilities total exactly **1.000000000000**.
- JSON values and names match the final outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Compounding | 23.0% | $362.31 |
| O2 | Franchise Durability | 50.0% | $302.60 |
| O3 | Capital Constraint | 10.0% | $228.23 |
| O4 | Distribution Erosion | 7.5% | $200.91 |
| O5 | Controls Constraint | 2.0% | $187.26 |
| O6 | Credit Impairment | 7.0% | $210.99 |
| O7 | Resolution Event | 0.5% | $0.00 |

**Weighted fair value: $291.04 per share.**

## Ledger

No Review-stage errors were fixed and no larger problems were left unresolved, so the ledger has no rows.

```json
[
  {"name":"Scale Compounding","probability":0.23,"fair_value":362.31},
  {"name":"Franchise Durability","probability":0.50,"fair_value":302.60},
  {"name":"Capital Constraint","probability":0.10,"fair_value":228.23},
  {"name":"Distribution Erosion","probability":0.075,"fair_value":200.91},
  {"name":"Controls Constraint","probability":0.02,"fair_value":187.26},
  {"name":"Credit Impairment","probability":0.07,"fair_value":210.99},
  {"name":"Resolution Event","probability":0.005,"fair_value":0.00}
]
```