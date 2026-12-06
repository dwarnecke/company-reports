# Moderna, Inc. (NASDAQ: MRNA) — Refute stage

**Valuation date:** November 24, 2026  
**Currency:** U.S. dollars; monetary schedules are in USD millions and shares are in millions.  
**Evidence convention:** **S** = sourced, **D** = derived from sourced inputs, **J** = judgment. All linked sources were retrieved November 24, 2026.

## Conclusion

The $44.78 modeled probability-weighted value reproduces exactly before corrections. Two calculation errors were confirmed:

1. The 430 million denominator was a quarterly weighted-average diluted EPS count, not a point-in-time count, and it included five million weighted convertible-note shares while the valuation simultaneously treated the entire note as debt.
2. The debt share `L` used $3.600 billion face debt instead of the $3.549 billion balance-sheet carrying amount required by the model instruction.

Correcting both raises the probability-weighted value by **$0.115 per share**, from **$44.780 to $44.895**. The outcomes and probabilities remain unchanged. No outcome overlap, missing alternative, unsupported moat gate, terminal formula error, discounting error, or balance-sheet addition error was established.

There is no post-valuation interval to investigate because the valuation and retrieval dates are both November 24, 2026.

## Findings and evidence

### R1 — Diluted share denominator

The model used 430.000 million shares **D**, comprising 401 million weighted-average basic shares, 24 million incremental equity-award shares and five million weighted convertible-note shares. The filing explicitly describes these as weighted-average amounts used for quarterly EPS, not shares outstanding at the valuation date. It reports 404,620,975 actual shares outstanding on October 30, 2026 **S**. [Moderna, Q3 2026 Form 10-Q, cover page, lines 45–59; Note 15, “Net Earnings (Loss) per Share,” lines 1191–1214](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The notes were issued September 1, explaining why only five million of their approximately 14 million underlying shares entered the quarterly weighted average. More importantly, the filing says the conversion conditions were not met and accounts for the notes entirely as a liability. The DCF likewise charges interest, refinances the notes and retains the debt claim. Including the five million weighted note shares therefore counts part of the same financing as both debt and equity. [Moderna, Q3 2026 Form 10-Q, Note 11, lines 1054–1077](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The corrected point-in-time estimate is:

`404.620975 actual common shares + 24.000 Q3 incremental equity-award shares = 428.620975 million diluted shares` **D/J**.

The 24 million award increment is the latest official dilutive estimate but remains a quarterly treasury-stock-method result; Moderna does not disclose a valuation-date award calculation. The three million awards identified as anti-dilutive remain excluded. This correction increases weighted value by **$0.144 per share**.

### R2 — Debt share `L`

The instruction defines `L` using debt at the latest balance sheet. Moderna reported $591 million of long-term debt, $2.958 billion of convertible notes and $6.837 billion of equity **S**. The model instead used the instruments’ $3.600 billion face value. [Moderna, Q3 2026 Form 10-Q, condensed balance sheet, lines 193–216; Note 11, lines 1040–1072](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Corrected:

`L = $3,549 / ($3,549 + $6,837) = 34.17099942%` **D**,

versus modeled `34.49267031%`. Face value remains appropriate for contractual principal, interest and recovery claims, but not for this point-in-time balance-sheet ratio. Lower forecast borrowing reduces weighted value by **$0.029 per share** after applying the corrected denominator.

### Outcomes and probabilities

The outcome set survives challenge:

- O1 requires broad oncology validation and scalable individualized manufacturing.
- O2 requires a self-supporting respiratory franchise without a durable platform moat.
- O3 requires PA plus a follow-on program to validate repeatable systemic liver delivery.
- O4 requires portfolio failure followed by successful retrenchment.
- O5 requires cumulative commercial and clinical failure through the 2031–32 debt wall.

These are distinct causes, not merely optimistic and pessimistic versions of one cause. Current primary evidence also supports retaining a separate rare-disease path: PA enrollment was complete, while the MMA pivotal decision remained contingent on the PA readout. [Moderna, “Third Quarter 2026 Financial Results,” Exhibit 99.1, “Oncology Therapeutics” and “Rare Disease Therapeutics,” lines 62–77](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

The probabilities already reflected contrary evidence: positive Phase 3 melanoma results but immature commercial economics, approved respiratory products but continuing COVID concentration, and substantial liquidity but ongoing cash consumption. No primary evidence contradicts the rationales sufficiently to change a probability. They still sum directly to 1.00.

### Moats and `R`

O1’s above-`r` return remains appropriately outcome-gated. Moderna already has an automated patient-specific workflow, dedicated Marlborough manufacturing, accumulated quality systems and a Merck collaboration. The same filing warns about turnaround, individualized manufacturing cost and scaling risk. The barrier therefore exists today but becomes durable only if O1’s commercial and cross-tumor assumptions occur. [Moderna, 2025 Form 10-K, “Intismeran autogene,” lines 509–514; “Manufacturing,” lines 613–640; risk factors, lines 1311–1315 and 1524](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

Oncology is large enough to carry O1’s terminal return: it supplies $7.5 billion, or approximately 58%, of period-10 revenue **D**. O1’s `R=15%` remains below the January 2026 pharmaceutical sector’s 16.95% lease-and-R&D-adjusted after-tax return. [Damodaran, “Return on Capital by Sector,” January 2026, pharmaceutical and biotechnology rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

O3 also remains properly outcome-gated. The existing platform patents and delivery/manufacturing knowledge are real, but a platform moat requires PA and a follow-on candidate to demonstrate repeatability. Rare-disease patent families are expected to expire between 2036 and 2042, while competing delivery platforms remain possible. [Moderna, 2025 Form 10-K, “Rare diseases,” lines 838–842](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). O3’s `R=12.5%` is therefore retained only inside the outcome that assumes follow-on validation. O2 and O4 correctly use `R=r`.

### Economics

#### Historical baseline

The TTM baseline was independently rebuilt as FY2025 plus nine months 2026 minus nine months 2025. It reproduced every research-stage figure:

| TTM ended September 30, 2026 | Recomputed |
|---|---:|
| Revenue | $2,525 **D** |
| Operating income | $(2,930) **D** |
| Net income | $(2,789) **D** |
| D&A | $257 **D** |
| Capex | $185 **D** |
| Working-capital investment | $(268) **D** |
| SBC | $464 **D** |
| Other reinvestment | $74 **D** |

Filed inputs come from [Moderna, 2025 Form 10-K, consolidated operations and cash flows, lines 2811–2820 and 2954–2988](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) and [Moderna, Q3 2026 Form 10-Q, statements of operations and cash flows, lines 227–250 and 403–436](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

#### Discount rate and period 1

The discount rate is correct:

`r = 4.91% Treasury + 4.41% ERP = 9.32%` **D**.

The 4.91% nominal ten-year par yield is the November 24, 2026 Treasury observation. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” header lines 567–568 and November 24 row 793](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The newest monthly trailing-12-month adjusted-payout ERP was 4.41% on November 1, 2026. [Damodaran, “Equity Risk Premiums,” line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Period 1 was not disproved. Management’s 2026 guidance was 15%–25% revenue growth, approximately $2.7 billion R&D, $1.0 billion SG&A and $0.2 billion capex, but formal 2027 guidance remained pending. The model’s first period contains only about 37 days of 2026 and 328 days of unguided 2027. [Moderna, Q3 2026 Exhibit 99.1, “2026 Financial Framework,” lines 38–53](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm); [Moderna, “Outlines Next Phase of Growth at Analyst Day,” “Financial Updates,” lines 60–71](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12).

#### Owner cash flow, terminal value and balance sheets

The independent calculation used:

`owner cash flow = net income + D&A − capex − working-capital investment − other reinvestment + L × net investment`.

SBC remains expensed and is never added back. Interest income on excess investments remains excluded.

Each period’s discount factor was built by repeated decimal division. A known check—discounting $121 twice at 10%—returned exactly $100.00000000. All 40 forecast balance sheets balanced to less than $0.000001; because owner capital is the balancing residual, this verifies arithmetic rather than proving that the forecast ratios are economically correct.

Terminal reinvestment was independently checked as `(g/R) × period-11 NOPAT`:

| ID | `R` | NOPAT reinvestment share | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 15.0000% | 23.3333% | $3,437.033 | $801.974 | $2,703.754 | $46,456.246 |
| O2 | 9.3200% | 37.5536% | $1,171.692 | $440.013 | $666.442 | $11,450.897 |
| O3 | 12.5000% | 28.0000% | $1,596.952 | $447.147 | $1,077.663 | $18,516.555 |
| O4 | 9.3200% | 37.5536% | $425.014 | $159.608 | $61.277 | $1,052.869 |

Corrected value bridges are:

| ID | P1 owner cash flow | P10 owner cash flow | PV P1–P10 | PV terminal | Excess assets | Corrected equity value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $(1,333.536) | $3,057.886 | $4,251.565 | $19,056.708 | $7,226 | $30,534.273 |
| O2 | $(1,250.650) | $1,090.550 | $552.231 | $4,697.246 | $7,226 | $12,475.477 |
| O3 | $(1,376.719) | $1,561.183 | $(135.346) | $7,595.633 | $7,226 | $14,686.287 |
| O4 | $(1,003.000) | $166.229 | $(1,557.838) | $431.895 | $7,226 | $6,100.057 |

The calculations and input arrays are reproducible in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261125T035123Z-e8f9/workings/04-refute-recompute.ps1:1).

## Remaining limitations that do not support corrections

- **Rare-disease revenue:** Recordati owns exclusive worldwide development and commercialization rights to mRNA-3927 after approval; Moderna receives milestones and tiered royalties. O3’s “rare/other” category is therefore an economic-revenue judgment, not gross PA sales. The contract does not disclose royalty rates or sales milestones, and the model does not separately identify PA versus follow-on revenue. This is material uncertainty but does not prove the category’s middle case wrong. [Moderna, Q3 2026 Form 10-Q, Note 5, lines 635–639](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

- **Tax losses:** The $6.030 billion opening pool includes a $1.930 billion book-loss proxy for 2026 tax losses. The last filed federal NOL was $4.1 billion at December 2025, with most deferred tax assets under a valuation allowance. Exact September tax-basis NOLs were unavailable, so no better evidenced replacement exists. [Moderna, 2025 Form 10-K, Note 14, lines 4083–4133](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

- **Excess assets:** Filed cash and investments were $7.976 billion. The $950 million settlement payment had already occurred in July and therefore is already reflected in that balance. Management forecast $8.1–$8.3 billion at year-end, but the intervening collections and operating expenditure were not filed; retaining September assets is not disproved. [Moderna, Q3 2026 Exhibit 99.1, “Cash Position” and “Financial Framework,” lines 36–53](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

- **Litigation:** The possible additional Arbutus payment of up to $1.3 billion was not considered probable and was unaccrued. It already conditions O4/O5 in the weigh stage; the evidence supplies no defensible likelihood for inserting it into every outcome’s middle case. [Moderna, Q3 2026 Form 10-Q, Note 12, lines 1091–1097](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

- **Operating ratios:** Working capital, operating assets, lease liabilities and minimum cash remain forecast judgments. Balancing the schedules does not independently validate these ratios.

- **O5 recovery:** Its $1.5 billion IP recovery is unsupported by an observable transaction. Nevertheless, modeled assets fall $2.3 billion short of claims before discounting, so the two applied corrections do not change the zero common-equity recovery.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The 430m quarterly EPS denominator mixed weighted-average basic, award and convertible shares; using 404.620975m current shares plus the latest 24m award increment and excluding note shares while the notes remain debt gives 428.620975m ([Q3 10-Q cover and Note 15, lines 45–59 and 1191–1214](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)). | Confirmed; applied | **+$0.14** |
| R2 | Calculation error | `L` used $3.600bn face debt instead of the latest balance-sheet carrying debt of $3.549bn; corrected `L=34.17099942%` ([Q3 10-Q balance sheet and Note 11, lines 193–216 and 1040–1072](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)). | Confirmed; applied | **−$0.03** |
| R3 | Assumption | The outcomes are not overlapping tails: oncology scale, respiratory self-sufficiency, repeatable rare-disease delivery, retrenchment and restructuring require distinct causes supported by separate clinical and financing evidence ([Q3 release, lines 57–77](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm)). | Rejected | $0.00 |
| R4 | Assumption | O1/O3’s above-`r` returns remain gated to outcomes where existing personalized-manufacturing or delivery know-how becomes durable, while O2/O4 remain at `r` ([2025 10-K, lines 509–514, 613–640 and 838–842](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm)). | Rejected | $0.00 |
| R5 | Assumption | Recordati’s PA economics are milestones and royalties, but this does not prove O3’s explicitly partnered “rare/other” economic-revenue category wrong because it also assumes follow-on validation and undisclosed mix ([Q3 10-Q Note 5, lines 635–639](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)). | Rejected | $0.00 |
| R6 | Assumption | Period-1 forecasts cannot be contradicted by the 2026 guide because the period is predominantly unguided 2027 and formal 2027 guidance remained pending ([Analyst Day release, lines 60–71](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12)). | Rejected | $0.00 |
| R7 | Assumption | The possible $1.3bn Arbutus appeal payment is not probable and supplies no sourced likelihood for changing an outcome middle case ([Q3 10-Q Note 12, lines 1091–1097](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)). | Rejected | $0.00 |
| R8 | Assumption | Exact September tax-basis NOLs are unavailable; the disclosed $6.030bn pool is an acknowledged proxy rather than a reproducible copying error ([2025 10-K Note 14, lines 4083–4133](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm)). | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Oncology transition | $71.05 | **$71.24** |
| O2 — Respiratory equilibrium | $29.04 | **$29.11** |
| O3 — Rare-disease foothold | $34.18 | **$34.26** |
| O4 — Managed contraction | $14.19 | **$14.23** |
| O5 — Balance-sheet restructuring | $0.00 | **$0.00** |
| **Probability-weighted** | **$44.78** | **$44.89** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $85.90 | $60.84 | $66.60 | $59.04 |
| O2 | $32.25 | $26.72 | $26.64 | $25.99 |
| O3 | $39.81 | $30.30 | $31.73 | $26.26 |
| O4 | $14.25 | $14.17 | $13.35 | $12.08 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Oncology transition | 0.45 | $71.238 |
| O2 | Respiratory equilibrium | 0.25 | $29.106 |
| O3 | Rare-disease foothold | 0.10 | $34.264 |
| O4 | Managed contraction | 0.15 | $14.232 |
| O5 | Balance-sheet restructuring | 0.05 | $0.000 |
| **Probability-weighted** |  | **1.00** | **$44.895** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 0.45 → 0.45 | $71.05 → $71.28 |
| R1 | O2 | 0.25 → 0.25 | $29.04 → $29.13 |
| R1 | O3 | 0.10 → 0.10 | $34.18 → $34.29 |
| R1 | O4 | 0.15 → 0.15 | $14.19 → $14.24 |
| R2 | O1 | 0.45 → 0.45 | $71.28 → $71.24 |
| R2 | O2 | 0.25 → 0.25 | $29.13 → $29.11 |
| R2 | O3 | 0.10 → 0.10 | $34.29 → $34.26 |
| R2 | O4 | 0.15 → 0.15 | $14.24 → $14.23 |