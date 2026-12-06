# 06 Review — Microsoft Corporation

The review found no error requiring a fix. All four values changed by Refute’s R2 note-issuance correction reproduce exactly; Compare adopted no changes.

## Recalculation

Microsoft’s 4 November 2026 issuance had $25.000 billion face value. The prospectus capitalization table increases debt from $35.481 billion to $60.358 billion, or $24.877 billion, and states that it reflects issuance but not application of proceeds. [Microsoft, Form 8-K, Item 8.01, lines 100–110](https://www.sec.gov/Archives/edgar/data/789019/000119312526447173/d178557d8k.htm); [Microsoft, prospectus supplement, “Use of Proceeds” and “Capitalization,” lines 584–658](https://www.sec.gov/Archives/edgar/data/789019/000119312526442618/d150456d424b2.htm) (retrieved 26 November 2026).

The review therefore reproduces Refute’s valuation-date correction:

| Line | Before R2 | R2 addition | Corrected |
|---|---:|---:|---:|
| Financing debt | $106.454bn | $24.877bn | $131.331bn |
| Excess assets | $82.7881bn | $24.8770bn | $107.6651bn |

Using $24.877 billion as the cash proxy remains the expressly identified judgment: no recorded source shows that the proceeds had been applied before the valuation date. It is not an unsupported hidden adjustment.

The independent reconstruction did not call the prior projection function. It rebuilt revenue, margins, interest on opening debt, reinvestment, borrowing, owner cash flow, repeated-multiplication discount factors, period-11 reinvestment, terminal value and equity value from the stated drivers.

| ID | Value before R2 | Refute value | Review recomputation | Difference |
|---|---:|---:|---:|---:|
| O1 | $455.380240 | $456.916329 | $456.916329 | $0.000000 |
| O2 | $288.889394 | $290.501919 | $290.501919 | $0.000000 |
| O3 | $175.536232 | $177.213886 | $177.213886 | $0.000000 |
| O4 | $234.737182 | $236.349707 | $236.349707 | $0.000000 |

| ID | PV P1–P10 owner cash flow | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $1,073.391 | $380.942 | $74.072 | $310.178 | $5,385.034 | $2,221.143 |
| O2 | $735.953 | $264.978 | $66.245 | $200.255 | $3,198.954 | $1,319.459 |
| O3 | $557.863 | $141.753 | $33.751 | $107.187 | $1,585.601 | $654.006 |
| O4 | $658.419 | $205.676 | $56.093 | $150.826 | $2,409.353 | $993.776 |

R2’s exact weighted effect reproduces at **+$1.591720051 per share**, matching Refute’s reported +$1.59.

The reproducible audit is in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/06-review-final.ps1), with results in [06-review-output.txt](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/06-review-output.txt).

## Applied-finding checks

- **R1:** Microsoft’s exhibit explicitly says prior amounts were recast and supplies FY2024–FY2026 revenue, costs and operating income for both new segments. Its zero-value application holds. [Microsoft, Exhibit 99.1, Note 18, lines 2635–2712](https://www.sec.gov/Archives/edgar/data/789019/000119312526436149/msft-ex99_1.htm).
- **R2:** The $24.877 billion debt increase reproduces directly from the prospectus capitalization table. Its four outcome effects and weighted effect reproduce.
- **R3:** The CMA documents implemented egress and interoperability measures, limited uptake and remaining switching barriers. Adding the evidence without changing O4’s value or probability remains supported. [UK CMA, *Update on Cloud Actions*, paragraphs 3–9 and Annex 1, pages 3–17](https://assets.publishing.service.gov.uk/media/6ad1cb60e5db84746b4796d1/Update_on_cloud_actions_-_covering_March_to_October_2026.pdf).
- **Compare:** All C findings were rejected, so it made no outcome, probability or value change to recheck.

## Final checks

- Probabilities total **1.000000000**, within `1e-9`.
- Every probability is in a 0.05 step.
- All four outcomes have an ID, name, probability and value.
- Refute’s R2 change log contains all four changed outcomes with correct before-and-after values.
- Exact weighted value is **$331.951646356**.
- Weighting the displayed two-decimal outcome values gives **$331.9520**, which rounds to **$331.95**.
- The final JSON parses, contains exactly three permitted fields per outcome and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Stack Compounds | 0.40 | $456.92 |
| O2 | Compute Utility | 0.30 | $290.50 |
| O3 | Agent Displacement | 0.15 | $177.21 |
| O4 | Regulated Access | 0.15 | $236.35 |

**Weighted fair value: $331.95 per share.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Stack Compounds", "probability": 0.40, "fair_value": 456.92},
  {"name": "Compute Utility", "probability": 0.30, "fair_value": 290.50},
  {"name": "Agent Displacement", "probability": 0.15, "fair_value": 177.21},
  {"name": "Regulated Access", "probability": 0.15, "fair_value": 236.35}
]
```