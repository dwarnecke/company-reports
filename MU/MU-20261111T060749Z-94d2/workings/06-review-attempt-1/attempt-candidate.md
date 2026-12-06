# Micron Technology, Inc. (NASDAQ: MU) — Review stage

## Conclusion

One small calculation error was fixed. The probability-weighted value increases from **$814.57 to $814.62 per share**.

The Refute stage correctly retained Micron’s fixed-rate notes through P10, but its terminal calculation immediately refinanced the 2041 and 2051 notes at the scenario rate. Those notes remain outstanding for approximately another 5 and 15 annual periods. I added the finite after-tax interest savings through maturity and then retained the scenario refinancing rate.

No P1–P10 operating schedule, outcome, probability, partition condition, stable terminal cash flow, diluted share count, or excess-asset amount changed.

The completed audit is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261111T060749Z-94d2/workings/06-review-final.ps1:1). It exits without error and validates the final JSON.

## Baseline, timing and arithmetic checks

| Check | Recomputed result | Status |
|---|---:|---|
| FY2026 owner cash after customer deposits | **$51.089bn** | Matches Refute |
| TTM owner cash | **$9.080bn** | Matches Refute |
| Excess assets | **$53.633bn** | Matches Refute |
| P1 ending date | **2027-11-10** | Correct |
| P10 ending date | **2036-11-10** | Correct |
| P1 accumulation factor at 9.39% | **1.0939** | Correct |
| P10 accumulation factor | **2.4534444163** | Correct |
| Probability total | **1.0000000000** | Correct |
| Maximum owner-cash identity residual | **$0** | Correct |
| Maximum explicit-PV recomputation residual | **$0** | Correct |
| Maximum stable-terminal-PV residual | **$0** | Correct |

The owner-cash identity tested for every period was:

> `NI + D&A − capex − working-capital investment − other reinvestment + net borrowing = owner cash`

## Review of applied findings

- **R1 and R2 — customer deposits:** Micron reported $12.75 billion of deposit proceeds in financing activities and $12.895 billion of noncurrent customer contract liabilities. Note 16 says the deposits secure capacity, are repaid when purchase commitments are met, and are already operating liabilities in the schedules. The $51.089 billion historical bridge and $53.633 billion excess assets both reproduce. [Micron 2026 Form 10-K, financing activities and Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- **R3 — FQ4 gross margin:** The results table reports **86.8% GAAP** and 87.0% non-GAAP gross margin. The factual correction holds. [Micron FY2026 results, Quarterly Financial Results](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/).
- **R4 — current RPO:** Prepared remarks report approximately **$150 billion RPO**, 26 SCAs and take-or-pay volumes. The correction holds. [Micron FQ4 prepared remarks, pp. 5–6](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).
- **R5 and R6 — P1 expenses and O3 margin:** The business outlook supports $2.31 billion quarterly GAAP operating expense and 85.95% GAAP gross margin; management describes FQ1 as FY2027’s gross-margin floor. The applied schedule changes reproduce: R5 weighted **−$0.64** and R6 weighted **+$2.10**. [Micron FY2026 results, Business Outlook](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/).
- **R7 — terminal segment margins:** Independently rebuilding terminal cash flow from each P10 segment schedule exactly reproduces R7’s effects: O1 **+$15.84**, O2 **+$10.12**, O3 **+$5.09**, O4 **+$3.07**, weighted **+$8.19**.
- **R8 — fixed-rate debt:** Note 9 supports the carrying amounts, effective rates and maturity dates. R8’s P1–P10 effects reproduce, but the terminal continuation omitted the 2041 and 2051 notes. This Review corrects that omission. [Micron 2026 Form 10-K, Note 9 debt table](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- **R9 — partition coverage:** The 10-K expressly identifies aggressive pricing, subsidized entry, worldwide capacity expansion and DRAM/NAND oversupply. The broadened O4 test remains supported. [Micron 2026 Form 10-K, Item 1 “Competitive Conditions”](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Compare adopted no discrepancies, so it introduced no value or probability edits to recheck.

Sources were re-opened **2026-11-11 at approximately 01:35 CST**.

## Changed post-P10 schedule

The stable terminal cash flow assumes sustainable refinancing at each outcome’s long-run rate. The following finite adjustment preserves the disclosed fixed rates until maturity:

> `After-tax annual saving = carrying amount × (scenario refinancing rate − effective fixed rate) × (1 − tax rate)`

> `PV = Σ after-tax annual saving / (1 + 9.39%)^t`

The 2041 notes have a $497 million carrying amount and 3.41% effective rate; the 2051 notes have a $486 million carrying amount and 3.52% effective rate. Principal repayment is offset by sustainable refinancing, so there is no additional net principal flow.

USD millions except per-share effects:

| Outcome | P11–P15 annual saving | P16–P25 annual saving | Valuation-date PV | Per-share effect |
|---|---:|---:|---:|---:|
| O1 | 20.314 | 9.823 | 48.009 | **+$0.04175** |
| O2 | 20.314 | 9.823 | 48.009 | **+$0.04175** |
| O3 | 20.314 | 9.823 | 48.009 | **+$0.04175** |
| O4 | 27.804 | 13.530 | 65.850 | **+$0.05726** |
| O5 | — | — | — | **$0.00** |

O5 has no terminal value.

## Recomputed valuations

USD millions except per-share values:

| Outcome | Refute value | Explicit-period PV | Stable terminal PV | Fixed-note tail PV | Reviewed value |
|---|---:|---:|---:|---:|---:|
| O1 | $1,887.97 | 965,102 | 1,128,524 | 48 | **$1,888.01** |
| O2 | $952.39 | 581,924 | 435,788 | 48 | **$952.43** |
| O3 | $446.42 | 246,837 | 189,014 | 48 | **$446.47** |
| O4 | $152.96 | 66,205 | 32,158 | 66 | **$153.01** |
| O5 | $51.30 | (18,547) | — | — | **$51.30** |

The exact probability-weighted value is **$814.615545**, which rounds to **$814.62**. Using the displayed cent-rounded outcome values gives $814.6166, also **$814.62**.

## Partition and completeness check

The final ordered rule remains:

1. O5 Solvency Failure.
2. O1 Platform Lock-in.
3. O4 Competitive Erosion.
4. O2 Contracted Scarcity.
5. O3 Managed Reversion as the residual solvent future.

The order makes every pair exclusive, and the O3 residual makes the set exhaustive. The Review correction concerns only financing cost after P10 and does not alter any assignment test or probability.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 18% → 18% | $1,887.97 → **$1,888.01** |
| V1 | O2 | 30% → 30% | $952.39 → **$952.43** |
| V1 | O3 | 38% → 38% | $446.42 → **$446.47** |
| V1 | O4 | 12% → 12% | $152.96 → **$153.01** |
| V1 | Weighted | n/a | $814.57 → **$814.62** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Lock-in | **18%** | **$1,888.01** |
| O2 | Contracted Scarcity | **30%** | **$952.43** |
| O3 | Managed Reversion | **38%** | **$446.47** |
| O4 | Competitive Erosion | **12%** | **$153.01** |
| O5 | Solvency Failure | **2%** | **$51.30** |

**Weighted fair value: $814.62 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s R8 retained fixed-rate notes through P10 but terminal value immediately refinanced the $497m 2041 notes at 3.41% and $486m 2051 notes at 3.52%. Note 9 shows November 2041 and November 2051 maturities. Added the finite after-tax interest savings through P15 and P25, respectively; steady-state terminal cash flow remains unchanged | Confirmed | Yes | Exact: O1 **+$0.04175**; O2 **+$0.04175**; O3 **+$0.04175**; O4 **+$0.05726**; O5 **$0.00**; weighted **+$0.04277**. Rounded totals: **$814.57 → $814.62** |

```json
[
  {
    "id": "O1",
    "name": "Platform Lock-in",
    "description": "Successive platform qualifications and custom memory renewals preserve product-specific lock-in and strong owner cash after rival capacity arrives.",
    "probability": 0.18,
    "fair_value": 1888.01
  },
  {
    "id": "O2",
    "name": "Contracted Scarcity",
    "description": "Binding supply agreements and slow capacity ramps sustain scarcity economics through P4 before margins moderate without durable platform dominance.",
    "probability": 0.30,
    "fair_value": 952.43
  },
  {
    "id": "O3",
    "name": "Managed Reversion",
    "description": "Strong near-term results give way to a conventional capacity and pricing downturn, followed by recovery without permanent competitive impairment.",
    "probability": 0.38,
    "fair_value": 446.47
  },
  {
    "id": "O4",
    "name": "Competitive Erosion",
    "description": "Rival supply, substitution, qualification losses, regulation, or contract erosion causes persistent weak owner-cash economics despite continued solvency.",
    "probability": 0.12,
    "fair_value": 153.01
  },
  {
    "id": "O5",
    "name": "Solvency Failure",
    "description": "A severe operating or geopolitical shock and contract failure close ordinary financing and transfer value or control to creditors.",
    "probability": 0.02,
    "fair_value": 51.30
  }
]
```