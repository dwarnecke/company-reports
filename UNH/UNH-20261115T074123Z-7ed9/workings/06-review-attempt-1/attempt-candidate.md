# UNH — Review

One small error required correction: the weighted fair value is **$286.30**, not $286.31. Outcome values and probabilities are unchanged.

The unrounded schedules produce $286.306247578, which rounds to $286.31. However, the required final table and JSON contain two-decimal outcome values, and those disclosed inputs produce:

\[
0.17(482.74)+0.44(344.04)+0.22(155.81)+0.10(175.70)+0.065(15.56)+0.005(0)=286.303
\]

Therefore, the reproducible weighted value from the final table and JSON is **$286.30**.

Notation: **F** = sourced fact; **D** = derived amount; **J** = judgment. Monetary schedule amounts are USD millions.

## Recalculation checks

The decimal test, `100 × 1.10 = 110.00`, passed. Period 1 still covers November 15, 2026 through November 15, 2027, comprising the 46 remaining modeled days of 2026 and 319 days of the outcome-specific 2027 path. Cash is discounted at each period end using the unchanged 9.56% equity hurdle.

The TTM baseline touched by R3 reproduces:

| Line | Recomputed amount |
|---|---:|
| Revenue | $449,662 D |
| Common net income | $15,884 D |
| D&A | $4,259 D |
| Capex | $3,369 D |
| Working-capital investment | $(3,832) D |
| Ordinary-loan reinvestment | $2,759 D |
| Other identified reinvestment | $3,951 D |
| Net borrowing | $(4,787) D |
| Owner cash | **$11,868 D** |

## Changed-outcome schedules

Only the O1–O5 schedules changed in Refute, so only those are reprinted. “Exact tail at P10” is the undiscounted continuing value at the end of period 10 after explicitly rolling the stated reinvestment, debt and interest recurrence to stable growth.

| ID | P1 owner cash | P10 owner cash | PV P1–P10 | Exact tail at P10 | PV tail | Equity value | Exact per share | Final per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $18,410.814 | $37,406.698 | $190,094.877 | $609,675.894 | $244,668.910 | $434,963.787 | $482.744377 | **$482.74** |
| O2 | 15,907.998 | 25,761.214 | 140,586.731 | 421,631.080 | 169,204.684 | 309,991.415 | 344.043842 | **344.04** |
| O3 | 11,426.218 | 11,775.594 | 67,984.747 | 179,925.928 | 72,206.038 | 140,390.785 | 155.812654 | **155.81** |
| O4 | 17,206.686 | 14,301.541 | 70,132.868 | 219,223.471 | 87,976.527 | 158,309.396 | 175.699616 | **175.70** |
| O5 | 4,930.447 | 1,845.316 | 3,303.058 | 26,215.573 | 10,520.566 | 14,023.624 | 15.564113 | **15.56** |

O6 was unchanged but was rechecked: its unfloored equity value is $(12,694.687) million, or $(14.089193) per share. The common-equity floor correctly produces **$0.00**.

## Applied-finding verification

### R1 — Terminal-tail correction

The reconstruction again matched the original Gordon schedules before replacing the premature Gordon capitalization with an explicit terminal roll-forward. The reproduced effects are:

- O1 −$8.58
- O2 −$7.46
- O3 −$2.02
- O4 −$2.17
- O5 +$1.21
- Weighted −$5.323920, reported as **−$5.32**

This remains a confirmed calculation error.

### R2 — Terminal moat limitation

The filing confirms that short-duration health-insurance contracts are generally one year and cancellable with at least 30 days’ notice. It also says affiliate segment transactions are recorded at management-estimated fair value and eliminated in consolidation. Those facts support removing contract permanence and affiliate volume as evidence of a protected company-wide terminal benefit. [UnitedHealth Group, 2025 Form 10-K, Note 2, lines 1703–1705](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Note 15, lines 2515–2516](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

The period-10 Optum Insight and Optum Rx EBIT share reproduces at **27.714377% D**, producing the applied **10.236231% J** terminal RONIC. The resulting effect reproduces as:

- O1 −$20.734200
- Weighted −$3.524814, reported as **−$3.52**

### R3 — Loan-funding disclosure

For 2025, the filing reports $4.795 billion of loan originations and $1.980 billion of repayments, or $2.815 billion of net investment, against only $366 million of customer-fund inflow. [UnitedHealth Group, 2025 Form 10-K, cash-flow statement, lines 1501–1512](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

The recorded Q3 filing figures likewise show $2.232 billion of nine-month net loan investment and a $743 million customer-fund outflow. [UnitedHealth Group, Q3 2026 Form 10-Q, pp. 6 and 24; SEC accession 0000731766-26-000266](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/0000731766-26-000266-index.htm).

Removing the “100% deposit-funded” description still has **$0.00 modeled effect**, because the schedules contain no separate deposit-funding term and already include loan investment within aggregate other reinvestment.

The Refute change log contains every affected outcome for R1 and R2 and the disclosure-only R3 correction. Compare applied no findings. No unsupported applied change or additional larger problem was identified.

Primary sources were re-opened November 15, 2026, approximately 03:16–03:23 CST. The reproducible review calculation is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261115T074123Z-7ed9/workings/06-review-final.ps1:1), SHA-256 `4C30A6B33B8CF139A9C4787273A7B2C521CDB03FC191C578BF14018E89B05221`.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | Weighted | 100.0% → 100.0% | **$286.31 → $286.30** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated compounding | 17.0% | **$482.74** |
| O2 | Selective normalization | 44.0% | **$344.04** |
| O3 | Public-program squeeze | 22.0% | **$155.81** |
| O4 | Forced separation | 10.0% | **$175.70** |
| O5 | Trust-led erosion | 6.5% | **$15.56** |
| O6 | Parent restructuring | 0.5% | **$0.00** |

**Weighted fair value: $286.30 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute and Compare reported $286.31 using hidden unrounded schedule values. The required disclosed table/JSON values produce exactly $286.303 and therefore round to $286.30. Corrected the weighted total; no outcome value or probability changed. | Confirmed | Yes | O1–O6 **$0.00**; weighted **−$0.01**, exact displayed-value effect. |

```json
[
  {"name": "Integrated compounding", "probability": 0.17, "fair_value": 482.74},
  {"name": "Selective normalization", "probability": 0.44, "fair_value": 344.04},
  {"name": "Public-program squeeze", "probability": 0.22, "fair_value": 155.81},
  {"name": "Forced separation", "probability": 0.10, "fair_value": 175.70},
  {"name": "Trust-led erosion", "probability": 0.065, "fair_value": 15.56},
  {"name": "Parent restructuring", "probability": 0.005, "fair_value": 0.00}
]
```