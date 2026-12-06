# Moderna, Inc. — Review

## Conclusion

The independent recomputation reproduced every corrected outcome, terminal value, sensitivity and applied refute effect. No DCF driver, outcome, probability or modeled value requires correction.

One presentation error was fixed: the Compare stage displayed six-decimal outcome values whose weighted sum rounds to $44.89, while stating $44.90. This review follows the explicit final-table rule by printing each outcome to cents, matching the JSON. Those printed values weight to $44.896, or **$44.90**.

The unrounded underlying weighted calculation remains $44.894978638. No outcome schedule changed, so none is reprinted.

## Applied-finding audit

The source was reopened on November 24, 2026: [Moderna, Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

- **R1—share count:** The cover reports 404,620,975 shares outstanding on October 30, 2026. Note 15 reports 24 million incremental equity-award shares and five million convertible-note shares in Q3 diluted EPS. The corrected count of 428.620975 million is derived as `404.620975 + 24`; the five million convertible shares remain excluded because the notes are already treated as financing debt. Reproduced weighted effect: **+$0.144073088 per share**, versus the refute stage’s rounded +$0.1441.

- **R2—debt share:** The balance sheet reports $591 million long-term debt, $2.958 billion convertible notes and $6.837 billion equity. Thus debt is $3.549 billion and `L = 3,549 / (3,549 + 6,837) = 34.17099942%`. Reproduced weighted effect: **−$0.029100347 per share**, versus the refute stage’s rounded −$0.0291.

The combined reproduced effect is **+$0.114972741 per share**. Compare applied no additional findings.

## Independent recomputation

USD millions except per-share values. Cash flows were discounted at period end by repeated division at 9.32%.

| ID | P1–P10 PV | Terminal value at P10 | Terminal PV | Excess assets | Equity value | Recomputed per share | Earlier per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $4,251.565 | $46,456.246 | $19,056.708 | $7,226 | $30,534.273 | $71.238402354 | $71.238402 |
| O2 | $552.231 | $11,450.897 | $4,697.246 | $7,226 | $12,475.477 | $29.106081953 | $29.106082 |
| O3 | $(135.346) | $18,516.555 | $7,595.633 | $7,226 | $14,686.287 | $34.264040668 | $34.264041 |
| O4 | $(1,557.838) | $1,052.869 | $431.895 | $7,226 | $6,100.057 | $14.231820156 | $14.231820 |
| O5 | — | — | — | — | $0 | $0.000000000 | $0.000000 |

All operating balance sheets balanced within $0.000001 million. Period-11 investment reproduced `(g/R) × NOPAT`, and all four previously reported sensitivities for O1–O4 matched within $0.0000005 per share.

## Final integrity checks

- Probabilities sum to **1.0000000000**, within 1e-9.
- Every probability is in 0.05 steps.
- Every outcome has a name, probability and value.
- R1 and R2 appear in the refute change log; Compare made no applied changes.
- Unrounded weighted value: **$44.894978638**.
- Weighted value from the final printed cent values:  
  `0.45×71.24 + 0.25×29.11 + 0.10×34.26 + 0.15×14.23 + 0.05×0.00 = 44.896`, which rounds to **$44.90**.
- The final JSON parses, contains exactly five objects and exactly the fields `name`, `probability`, and `fair_value`, and matches the final table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Oncology transition | 0.45 | $71.24 |
| O2 | Respiratory equilibrium | 0.25 | $29.11 |
| O3 | Rare-disease foothold | 0.10 | $34.26 |
| O4 | Managed contraction | 0.15 | $14.23 |
| O5 | Balance-sheet restructuring | 0.05 | $0.00 |

**Weighted fair value: $44.90 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The Compare table’s six-decimal values sum to $44.894979, or $44.89 to cents, while its text stated $44.90; the final table and JSON now use the required cent-rounded outcome values, which weight to $44.896. | Confirmed, applied | +$0.01 at required displayed precision; no underlying DCF effect |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Oncology transition","probability":0.45,"fair_value":71.24},
  {"name":"Respiratory equilibrium","probability":0.25,"fair_value":29.11},
  {"name":"Rare-disease foothold","probability":0.10,"fair_value":34.26},
  {"name":"Managed contraction","probability":0.15,"fair_value":14.23},
  {"name":"Balance-sheet restructuring","probability":0.05,"fair_value":0.00}
]
```