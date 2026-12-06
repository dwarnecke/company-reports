# CoreWeave, Inc. — Review stage

No error requires fixing. The independent recomputation reproduces every applied refute-stage correction, the final outcome values and all four sensitivities. Compare made no changes, so there is no additional outcome to recompute and no correction to reverse.

No schedules are reprinted because no schedule changed.

## Recomputed results

The standalone decimal calculation in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261125T035123Z-60d6/workings/06-review-final-check.ps1) uses repeated multiplication for every discount factor and independently rebuilds revenue timing, interest, taxes, owner cash flow, borrowing, the operating balance sheet, terminal reinvestment and terminal value.

| Outcome | Earlier value | Recomputed value | Unfloored value | Result |
|---|---:|---:|---:|---|
| O1 | $268.41 | $268.4129 | $268.4129 | Reproduced |
| O2 | $78.03 | $78.0277 | $78.0277 | Reproduced |
| O3 | $0.00 | $0.00 | $(51.4381) | Reproduced after floor |
| O4 | $0.00 | $0.00 | $(81.6301) | Reproduced after floor |
| O5 | $0.00 | $0.00 | $(2.6913) | Reproduced after recovery floor |

Every operating balance sheet balances within $0.00000001 million, every owner-cash-flow identity holds within the same tolerance, and each terminal net-investment figure exactly reproduces `(g / R) × period-11 NOPAT`.

## Applied findings rechecked

### R1 — terminal tax benefits

The source states that CoreWeave recorded tax expense despite pretax losses because its ability to realize certain tax benefits was limited and it maintained a valuation allowance on its U.S. deferred-tax assets. [CoreWeave, Form 10-Q for September 30, 2026, Note 12 p. 43, filed November 12, retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm).

Removing terminal tax benefits from O3 and O4 makes their unfloored values more negative but leaves both floored at zero. The reproduced weighted effect is **$0.0000 per share**, matching R1.

### R2 — excess assets in invested capital

The filing reports:

- Cash: $4.122 billion.
- Marketable securities: $62 million.
- Debt carrying amount: $46.873 billion.
- Finance-lease liabilities: $649 million.
- Book equity: $4.025 billion.

[CoreWeave, Form 10-Q, balance sheet p. 6, Note 8 pp. 25–26 and Note 10 pp. 29–30](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm).

Retaining the model’s $1 billion minimum-cash judgment reproduces:

- Excess assets: $3.184 billion.
- Published invested capital: $51.547 billion.
- Operating invested capital: $48.363 billion.
- Published debt share: 92.191592%.
- Corrected debt share: 98.261067%.
- Opening other operating capital: $3.939 billion.

The independently reproduced weighted effect is **+$1.8710 per share**, matching the reported +$1.87.

### R3 — reinvestment fade

The filing states that CoreWeave anticipates significant infrastructure and go-to-market investment for the foreseeable future and may require significant debt or equity financing. [CoreWeave, Form 10-Q, Liquidity and Capital Resources, p. 52](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm).

The original period-10 disinvestment could not be reconciled with positive growth and positive terminal reinvestment. Reapplying the corrected fade from period 7 to the period-10 target reproduces a weighted effect of **$(11.4959) per share**, matching the reported $(11.50).

The correction sequence independently reproduces:

| Stage | Weighted value |
|---|---:|
| Original model | $81.0979 |
| R1 tax correction | $81.0979 |
| R2 capital-structure correction | $82.9689 |
| R3 reinvestment correction | $71.4730 |

Compare adopted no finding, changed no probability or outcome value, and therefore introduced no additional change requiring source verification.

## Final-table checks

- Probability sum: **1.0000000000**.
- Probabilities remain in 0.05 increments.
- Every outcome has an ID, name, probability and value.
- All R1–R3 outcome changes appear in the refute change log with before-and-after values.
- Weighted value from the table’s printed values:

  `0.15 × $268.41 + 0.40 × $78.03 + 0.20 × $0.00 + 0.15 × $0.00 + 0.10 × $0.00 = $71.4735`, which rounds to **$71.47**.

- Weighted value from unrounded recomputed values: **$71.4730**, also $71.47.
- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and numerically matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.15 | $268.41 |
| O2 | Contracted utility | 0.40 | $78.03 |
| O3 | Capacity glut | 0.20 | $0.00 |
| O4 | Delivery stall | 0.15 | $0.00 |
| O5 | Capital restructuring | 0.10 | $0.00 |

**Weighted fair value: $71.47 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Durable platform","probability":0.15,"fair_value":268.41},
  {"name":"Contracted utility","probability":0.40,"fair_value":78.03},
  {"name":"Capacity glut","probability":0.20,"fair_value":0.00},
  {"name":"Delivery stall","probability":0.15,"fair_value":0.00},
  {"name":"Capital restructuring","probability":0.10,"fair_value":0.00}
]
```