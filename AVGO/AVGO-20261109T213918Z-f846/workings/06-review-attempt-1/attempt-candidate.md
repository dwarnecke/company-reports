# Broadcom Inc. (NASDAQ: AVGO) — Review

## Conclusion

The final probability-weighted scenario value remains **$255.41 per share** as of the November 9, 2026 valuation date.

Refute and Compare added or changed no outcome, probability, or per-share valuation, so there are no changed schedules to reprint. The full driver model nevertheless reran successfully for all ten outcomes.

One harmless transcription error was fixed: Compare described filing-derived TTM revenue as `$89.102 billion`; the correct amount is **$89.104 billion**. The model already used the correct figures, so the correction has no valuation effect.

Calculations reproduce in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261109T213918Z-f846/workings/06-review-final.ps1>) and its [output](</C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261109T213918Z-f846/workings/06-review-final-output.txt>).

## Applied-finding verification

### R1 — Corrected D&A baseline

The source supports the Refute correction. Broadcom’s cash-flow statement combines intangible and right-of-use asset amortization, while its operating statements separately identify acquisition-intangible amortization. The Q3 filing reports 9M26/9M25 acquisition amortization of `$5.942b/$6.010b`, depreciation of `$0.484b/$0.426b`, and broader intangible-plus-ROU amortization of `$6.047b/$6.116b`. The FY2025 filing reports acquisition amortization of `$8.062b` and depreciation of `$0.574b`. These are sourced facts. [Broadcom Q3 FY2026 Form 10-Q, statements of operations and cash flows and Note 9](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [Broadcom FY2025 Form 10-K, consolidated statements and segment reconciliation](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm). Re-retrieved November 9, 2026 at approximately 17:45 CST.

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 63,887 | 71,089 | 45,872 | **89,104** |
| Common net income | 23,126 | 29,747 | 14,608 | **38,265** |
| Acquisition-intangible amortization | 8,062 | 5,942 | 6,010 | **7,994** |
| Depreciation | 574 | 484 | 426 | **632** |
| Corrected D&A | 8,636 | 6,426 | 6,436 | **8,626** |
| Capex | 623 | 1,013 | 386 | **1,250** |
| Working-capital investment | 4,882 | 9,996 | 3,860 | **11,018** |
| Net borrowing | −2,812 | −6,054 | −3,657 | **−5,209** |

Derived corrected owner cash:

\[
38{,}265+8{,}626-1{,}250-11{,}018-5{,}209
=\mathbf{29{,}414}.
\]

Thus TTM D&A remains corrected from `$8.764b` to `$8.626b`, and owner cash from `$29.552b` to `$29.414b`. The DCF remains unchanged because its forward amortization uses Broadcom’s separately disclosed schedule, including `$6.980b` for FY2027 and `$5.833b` for FY2028. [Broadcom Q3 FY2026 Form 10-Q, Note 4, expected amortization table](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

### R2 — Direct owner-cash-margin model

The characterization correction is supported. For O1–O9, the model calculates target owner cash from the selected owner-cash margin and back-solves net income and EBIT; gross margin and SBC therefore operate as accounting or feasibility checks rather than independent valuation drivers. This is visible in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261109T213918Z-f846/workings/03-model-dcf.ps1:234>).

The filing also confirms that SBC and acquisition amortization are excluded from segment operating measures but included in the consolidated reconciliation. [Broadcom Q3 FY2026 Form 10-Q, Note 9 and Segment Operating Results](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

This finding correctly changed the model’s description without changing its cash-flow schedules or values.

Compare applied no findings, so there were no additional changes to verify.

## Final checks

- The full model reproduced every displayed outcome value from its drivers.
- Probabilities sum to exactly `1.000000000000`.
- The unrounded weighted value is `$255.407774101`.
- Weighting the displayed cent values gives `$255.407200000`.
- Both round to **$255.41**.
- The ordered partition was enumerated over all 32 combinations of restructuring, customer default, early AI, durable AI, and software retention conditions. Every combination receives exactly one outcome and all ten IDs are reached.
- No outcome changed after Model; consequently, no outcome-level before/after change-log entry or changed schedule is missing.
- The JSON block parses into ten objects, has ten unique IDs, uses numeric probabilities and fair values, and exactly matches the final table.

The previously recorded R3 and R4 limitations remain Refute findings; Review found no new evidence or post-model edit requiring them to be duplicated or changed.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 30% | $421.97 |
| O2 | Silicon Platform | 16% | $295.26 |
| O3 | Delayed Integration | 4% | $367.49 |
| O4 | Delayed Silicon | 2% | $248.31 |
| O5 | Transient Platform | 9% | $224.62 |
| O6 | Concentration Fade | 5% | $119.86 |
| O7 | Software Ballast | 15% | $127.64 |
| O8 | Dual Erosion | 11% | $61.66 |
| O9 | Financing Loss | 7% | $138.71 |
| O10 | Corporate Restructuring | 1% | $6.17 |

**Weighted fair value: $255.41 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Compare’s MCH discussion transcribed filing-derived TTM revenue as `$89.102b`. The recorded filing inputs give `63,887 + 71,089 − 45,872 = $89.104b`. Corrected `$89.102b → $89.104b`; the model already used the underlying correct figures. | Confirmed | Yes | O1–O10 **+$0.00 exact**; weighted **+$0.00 exact** |

```json
[
  {
    "id": "O1",
    "name": "Integrated Platform",
    "description": "AI passes the early and durable tests while VMware software retention passes, producing repeated multi-generation wins and a retained real software revenue base.",
    "probability": 0.3,
    "fair_value": 421.97
  },
  {
    "id": "O2",
    "name": "Silicon Platform",
    "description": "AI passes the early and durable tests, but VMware software fails the retention test through migration, regulation, sale, or erosion.",
    "probability": 0.16,
    "fair_value": 295.26
  },
  {
    "id": "O3",
    "name": "Delayed Integration",
    "description": "AI misses the P2 test because deployment is delayed but passes the P10 durability test, while software retention passes.",
    "probability": 0.04,
    "fair_value": 367.49
  },
  {
    "id": "O4",
    "name": "Delayed Silicon",
    "description": "AI misses the P2 test because deployment is delayed but passes the P10 durability test, while software retention fails.",
    "probability": 0.02,
    "fair_value": 248.31
  },
  {
    "id": "O5",
    "name": "Transient Platform",
    "description": "AI passes P2 but loses later generations and fails P10 durability, while software retention passes.",
    "probability": 0.09,
    "fair_value": 224.62
  },
  {
    "id": "O6",
    "name": "Concentration Fade",
    "description": "AI passes P2 but loses later generations and fails P10 durability, while software retention also fails.",
    "probability": 0.05,
    "fair_value": 119.86
  },
  {
    "id": "O7",
    "name": "Software Ballast",
    "description": "AI fails both the P2 and P10 tests, but retained VMware software cash flows keep Broadcom solvent without a qualifying customer default.",
    "probability": 0.15,
    "fair_value": 127.64
  },
  {
    "id": "O8",
    "name": "Dual Erosion",
    "description": "AI and software both fail their tests, but Broadcom absorbs the operating erosion without a qualifying customer default or corporate restructuring.",
    "probability": 0.11,
    "fair_value": 61.66
  },
  {
    "id": "O9",
    "name": "Financing Loss",
    "description": "A material AI customer or SPV defaults and triggers a Broadcom backstop, asset repurchase, or related loss while Broadcom remains solvent.",
    "probability": 0.07,
    "fair_value": 138.71
  },
  {
    "id": "O10",
    "name": "Corporate Restructuring",
    "description": "Broadcom cannot meet or refinance obligations and enters bankruptcy, liquidation, receivership, or a coercive debt restructuring.",
    "probability": 0.01,
    "fair_value": 6.17
  }
]
```