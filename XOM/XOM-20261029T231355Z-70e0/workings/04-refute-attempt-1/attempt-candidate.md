Corrected XOM scenario value: **$79.50 per share**, down **$3.04** from the submitted $82.54. Outcomes and probabilities are unchanged.

The complete sourced report, corrected schedules, terminal calculations and controls are saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/XOM-20261029T231355Z-70e0/refute.md). Reproducible calculations are in [model.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/XOM-20261029T231355Z-70e0/model.ps1) and the independent reconstruction in [refute.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/XOM-20261029T231355Z-70e0/refute.ps1).

### Findings

| ID | Severity | Label | Affected outcomes | Evidence and explanation | Correction and disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---:|---|
| F1 | Material | Calculation error | All | The latest available 10-year Treasury yield was 5.05% on 2026-10-28; the October ERP was 4.20%. The model used 9.18%. [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve), [Damodaran data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). | Use `r = 5.05% + 4.20% = 9.25%`. | O1 -$0.86; O2 -$0.71; O3 -$0.45; O4 -$0.22; O5 $0; weighted **-$0.63** | Yes |
| F2 | Material | Assumption | O1, O2 | Energy, Chemical and Specialty volume growth and Chemical/Specialty margin expansion were not tied to either accepted moat. Management’s plan establishes projects and targets, not a demonstrated rival-excluding barrier. [2030 Plan](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation). | Hold those product volumes and Chemical/Specialty margins at P1 levels. Original assumption **rejected**. | O1 -$5.05; O2 -$3.01; weighted **-$2.38**, estimate | Yes |
| F3 | Minor | Calculation error | O1, O2 | Terminal reinvestment and return were calculated from net income rather than NOPAT. Interest data were rederived from the [2025 10-K](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm) and [Q2 2026 10-Q](https://www.sec.gov/Archives/edgar/data/34088/000003408826000093/xom-20260630.htm). | Use NOPAT for terminal reinvestment and both RONIC tests. | O1 -$0.05; O2 -$0.04; weighted **-$0.03** | Yes |
| F4 | Material | Assumption | All | P1’s quarterly slices only allocate chosen annual totals by days; they are not independently forecast. Every P1 revenue and owner-cash figure is over 10% below the normalized Q2 run rate. | **Unresolved.** There is no complete company P1 revenue, income, D&A or tax guide supporting a correction. | Cannot establish. Illustrative P1 substitution: O1 +$4.81; O2 +$4.56; O3 +$4.81; O4 +$5.10; O5 $0 after floor; weighted +$4.66 | No |
| F5 | Minor | Assumption | O1 | The model counted two platforms without naming them. | Identify Gulf Coast CO2 transport/storage and CCS-enabled data-center power; both remain subject to O1’s commercial/materiality test. Outcome-conditional path supported. | $0.00 | Yes |

The TTM bridge independently rederived to revenue **$368.757**, net income **$32.757**, D&A **$29.650**, capex **$29.432**, working-capital investment **$6.737**, and owner cash **$26.238**. Probability summed to exactly 1.0. Segment, owner-cash, invested-capital, balance-sheet-roll and timing identities all had zero decimal residual.

### Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Platform Shift | $103.44 | **$97.48** |
| O2 Core Renewal | $90.62 | **$86.86** |
| O3 Core Erosion | $68.67 | **$68.22** |
| O4 Franchise Impairment | $37.94 | **$37.72** |
| O5 Solvency Break | $0.00 | **$0.00** |
| **Probability-weighted** | **$82.54** | **$79.50** |

Unrounded recomputed weighted value: **$79.499582**. O5’s unfloored value is negative $111.234636 billion, so the common-equity floor binds.

### Sensitivity

This joint sensitivity applies only the two unapplied favorable-persistence assumptions: normalized Q2 owner cash for P1 and P5 ratios held through P10 and terminal. They overlap economically and are not a confidence interval.

| Outcome | Corrected base | Joint sensitivity |
|---|---:|---:|
| O1 | $97.48 | $106.22 |
| O2 | $86.86 | $98.29 |
| O3 | $68.22 | $85.06 |
| O4 | $37.72 | $41.24 |
| O5 | $0.00 | $0.00 |
| **Probability-weighted** | **$79.50** | **$91.00** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1: current 9.25% hurdle | O1 | 18% → 18% | $103.44 → $102.58 |
| F1 | O2 | 49% → 49% | $90.62 → $89.91 |
| F1 | O3 | 24% → 24% | $68.67 → $68.22 |
| F1 | O4 | 8% → 8% | $37.94 → $37.72 |
| F3: NOPAT terminal mechanics | O1 | 18% → 18% | $102.58 → $102.53 |
| F3 | O2 | 49% → 49% | $89.91 → $89.87 |
| F2: moat enforcement | O1 | 18% → 18% | $102.53 → $97.48 |
| F2 | O2 | 49% → 49% | $89.87 → $86.86 |
| **All applied findings** | **Weighted** | **100% → 100%** | **$82.54 → $79.50** |

### Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Shift | 18% | **$97.48** |
| O2 | Core Renewal | 49% | **$86.86** |
| O3 | Core Erosion | 24% | **$68.22** |
| O4 | Franchise Impairment | 8% | **$37.72** |
| O5 | Solvency Break | 1% | **$0.00** |
| **Scenario value** |  | **100%** | **$79.50** |