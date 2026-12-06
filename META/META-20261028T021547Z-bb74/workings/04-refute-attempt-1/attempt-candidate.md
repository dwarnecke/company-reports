Completed and saved the full refutation in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/META-20261028T021547Z-bb74/refute.md). The independent calculation workbook is [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/META-20261028T021547Z-bb74/refute_calc.ps1), SHA-256 `C39825CEACBC9A7EC6F5596050672904E335053F151C60D2397CB86A9A43346D`.

The corrected probability-weighted scenario value is **$364.50 per share**, versus $356.30 modeled. No probability or outcome changed.

### Findings

| ID | Severity | Label | Affected outcomes | Evidence and explanation | Correction | Disposition | Per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | Baseline | The [2025 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), cash-flow statement p. 92, reports a $2.554bn venture distribution omitted from the TTM calculation. | Other reinvestment $7.824bn → $5.270bn; owner cash −$11.843bn → **−$9.289bn**. | Rejected old baseline | $0 DCF; baseline +$2.554bn | Yes |
| F2 | Material | Calculation error | All | The [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), balance sheet p. 6 and Note 5 pp. 16–18, reports $32.624bn of non-marketable investments. After retaining $4.732bn of data-center interests as operating capital, $27.892bn appeared nowhere in the DCF. | Add $27.892bn at carrying amount as a separately valued asset. | Rejected exclusion; carrying amount is not current fair value | +$10.82 to every unfloored path; **+$8.44 weighted** | Yes |
| F3 | Material | Calculation error | O5 | The Q3 filing p. 22 and [New Mexico order](https://nmcourts.gov/wp-content/uploads/2026/10/Findings-and-Conclusions-21-Oct-26-D101CV202100132.pdf), pp. 17–20, impose 15% interest on the modeled $25bn judgment. | Add `$25bn × 15% × 2 = $7.5bn` to P2 legal cash. | Rejected old cash schedule | O5 **−$2.44**; **−$0.24 weighted** | Yes |
| F4 | Material | Assumption | All | The displayed operating balance sheet omits equity and legal liabilities and rolls PP&E using capex that includes finance-lease principal. | Treat it only as an invested-capital diagnostic. | Rejected balance-sheet completeness | Unquantifiable; $0 direct DCF | Diagnostic correction |
| F5 | Material | Assumption | O2 | P1 direct revenue is $29.35bn versus a $3.787bn TTM baseline. “Direct owner cash” is asserted from a margin rather than allocated D&A, capex, working capital and other reinvestment. | Mark O2’s partition pass unresolved. | Unresolved | Cannot compute without segment economics | No |
| F6 | Material | Assumption | All | Q3 Note 8 reports $11.577bn current and $8.304bn non-current legal accruals. O1–O4 pay only $17.700bn in total and $1.270bn in P1. | Retain timing/overlap reserve pending disaggregation. | Unresolved | O1/O2/O4 −$1.22 to −$1.98; −$0.83 to −$1.35 weighted bound | No |
| F7 | Material | Assumption | O1–O5 | Terminal values require large post-P3 capital-intensity fades. Messaging networks support only a narrow prospective O1 premium. | Retain base fade but disclose joint downside sensitivity. | Weakened | Capping O1 terminal RONIC at `r`: −$9.01 O1; −$3.79 weighted | No |
| F8 | Minor | Calculation error | O1–O5 | Terminal returns were labeled using net income rather than NOPAT. | Recompute and relabel using NOPAT. | Rejected old definition | $0 | Yes |

Primary sources were re-retrieved October 27, 2026, 21:55–22:03 CDT. The 9.19% hurdle and 100% probability total independently reproduced exactly. No market quote, consensus estimate, price target or reverse DCF entered the correction.

### Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Core Flywheel | $601.00 | **$611.82** |
| O2 Agent Interface | $573.91 | **$584.73** |
| O3 Compute Overbuild | $0; −$104.71 unfloored | **$0; −$93.89 unfloored** |
| O4 Attention Migration | $9.63 | **$20.46** |
| O5 Regulatory Fragmentation | $54.51 | **$62.89** |
| O6 Funding Reset | $0; −$73.46 unfloored | **$0; −$62.63 unfloored** |
| Probability-weighted scenario | $356.30 | **$364.50** |

### Sensitivity

The joint unapplied sensitivity holds P3 margin, D&A/revenue, capex/revenue and strategic-reinvestment/revenue through P11, then imposes the legal-accrual timing bound.

| Joint case | Weighted value |
|---|---:|
| P3 ratios held | $64.71 |
| P3 ratios held plus legal timing | **$63.88–$64.20** |

This overlaps the O1 moat-cap effect and floors O2, O4 and O5, so those effects must not be added separately.

### Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core Flywheel | 42% | **$611.82** |
| O2 | Agent Interface | 17% | **$584.73** |
| O3 | Compute Overbuild | 21% | **$0.00** |
| O4 | Attention Migration | 9% | **$20.46** |
| O5 | Regulatory Fragmentation | 10% | **$62.89** |
| O6 | Funding Reset | 1% | **$0.00** |
|  | **Scenario value** | **100%** | **$364.50** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Correct TTM venture distribution | O1–O6 | Unchanged | No DCF change; owner cash −$11.843bn → −$9.289bn |
| Separately value non-data-center investments | O1 | 42% → 42% | $601.00 → **$611.82** |
| Separately value non-data-center investments | O2 | 17% → 17% | $573.91 → **$584.73** |
| Asset correction; floor remains binding | O3 | 21% → 21% | $0 → **$0**; unfloored −$104.71 → −$93.89 |
| Separately value non-data-center investments | O4 | 9% → 9% | $9.63 → **$20.46** |
| Asset correction and P2 judgment interest | O5 | 10% → 10% | $54.51 → $65.33 → **$62.89** |
| Asset correction; floor remains binding | O6 | 1% → 1% | $0 → **$0**; unfloored −$73.46 → −$62.63 |