# Refute — CoreWeave, Inc. (Nasdaq: CRWV)

## Findings

The corrected probability-weighted fair value is **$71.47 per Class A-equivalent share [D/J]**, down **$9.63** from the model-stage value of $81.10. Outcome definitions and probabilities remain unchanged. Three issues were reproduced and corrected:

- Terminal losses in O3 and O4 generated tax benefits despite CoreWeave’s valuation allowance.
- The debt share included assets classified elsewhere as excess assets.
- The explicit forecasts allowed asset liquidation during continuing growth immediately before the terminal formula required positive reinvestment.

### Evidence and conventions

- **S** — sourced.
- **D** — derived from sourced or stated inputs.
- **J** — judgment.

Primary sources, all retrieved November 24, 2026:

- **F1:** U.S. SEC, CoreWeave, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), filed November 12, 2026. Locations: financial statements pp. 6–12; Revenue Note 2 pp. 16–17; PPE Note 5 p. 23; Debt Note 10 pp. 30–39; Income Taxes Note 12 p. 43; MD&A pp. 46–54; Risk Factors pp. 58–100.
- **F2:** U.S. SEC, CoreWeave, Inc., [Form 10-K for the year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), financial statements pp. 84–89 and accompanying notes.
- **M1:** CoreWeave, [“CoreWeave Reports Strong Third Quarter 2026 Results”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), November 10, 2026, Financial Highlights and Business Outlook.
- **R1:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row and 10-year column.
- **R2:** Aswath Damodaran, [ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), line “Implied ERP on November 1, 2026.”
- **R3:** Aswath Damodaran, [Return on Capital by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), January 2026 data, “Computer Services” row.
- **P1:** SEC [CoreWeave EDGAR entity page](https://www.sec.gov/edgar/browse/?CIK=1769628&owner=exclu) and CoreWeave [investor-relations news page](https://investors.coreweave.com/news/default.aspx).
- **C1:** Independent decimal-arithmetic audit: [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261125T035123Z-60d6/workings/04-refute-recompute.ps1).

The shell reported **November 24, 2026, 22:44 CST** as the valuation date. CoreWeave reports in U.S. dollars, so no translation was necessary.

### R1 — Terminal tax benefits in loss outcomes

The model computed period-11 net income as `pretax income × (1 − 25%)` in every outcome. Because O3 and O4 had negative terminal pretax income, that formula manufactured a tax benefit.

CoreWeave instead recorded tax expense while incurring 2026 pretax losses and maintained a valuation allowance because it could not realize certain tax benefits. The filing also warns that NOL utilization may be limited. F1, Note 12 p. 43 and Risk Factors p. 100.

The correction sets tax to zero when terminal pretax income is negative:

- O3 unfloored value: **$(48.95) → $(54.38)** per share before the other corrections.
- O4 unfloored value: **$(69.58) → $(75.82)**.
- Both remain floored at zero, so the weighted-value effect is **$0.00**.

### R2 — Excess assets remained in invested capital

The model added $3.184 billion of excess assets separately to equity value, but its invested capital and operating-balance-sheet plug still included those assets.

The filed September balance sheet supplies these inputs:

- Debt carrying amount plus finance leases: **$47.522 billion [S/D]**.
- Book equity: **$4.025 billion [S]**.
- Cash and securities: **$4.184 billion [S]**.
- Model minimum operating cash: **$1.000 billion [J]**.
- Excess assets: **$3.184 billion [D/J]**.

Therefore:

- Published invested capital: `47.522 + 4.025 = $51.547bn`.
- Operating invested capital: `51.547 − 3.184 = $48.363bn`.
- Published `L`: `47.522 / 51.547 = 92.1916%`.
- Corrected `L`: `47.522 / 48.363 = 98.2611%`.

Opening operating NWC remains:

`$4.280bn AR + $0.937bn prepaids + $1.000bn operating cash − $2.928bn AP − $5.641bn accruals − $10.002bn deferred revenue = $(12.354)bn`.

Consequently, other operating capital is **$3.939 billion**, not $7.123 billion:

`$48.363bn − $56.778bn PPE − $(12.354)bn NWC = $3.939bn`.

Using the corrected capital structure raises the weighted value by **$1.87 per share**:

- O1: $288.21 → $292.76.
- O2: $94.66 → $97.64.
- O3 and O4 remain floored at zero.

This correction is conditional on retaining the model’s $1 billion minimum-cash judgment. If a later stage changes the excess-asset amount, it must recompute operating invested capital and `L` together.

### R3 — Explicit reinvestment did not support continuing growth

The original schedules allowed substantial disinvestment in period 10 even though every outcome had positive period-10 revenue growth. The following year, terminal net investment abruptly became positive under `(g/R) × NOPAT`.

| ID | P10 growth | Original P10 net investment | P11 net investment | Discontinuity |
|---|---:|---:|---:|---|
| O1 | 5.0% | $(8,709.741)m | $5,327.889m | $14,037.630m |
| O2 | 4.0% | $(8,773.583)m | $3,425.538m | $12,199.121m |
| O3 | 3.0% | $923.770m | $360.801m | $(562.969)m |
| O4 | 4.0% | $(1,007.351)m | $1,235.504m | $2,242.855m |

Temporary underinvestment can be supported during utilization of overbuilt capacity. The model, however, described period-10 capex and ratios as sustainable while requiring the opposite economic relationship in period 11. F1 also says CoreWeave expects significant infrastructure investment for the foreseeable future. F1, MD&A pp. 51–54.

The correction uses the model’s own period-10 growth and terminal `R`:

`P10 target net investment = (P10 growth / R) × P10 NOPAT`.

| ID | P7 net investment retained | Corrected P10 net investment | Original P10 capex | Corrected P10 capex |
|---|---:|---:|---:|---:|
| O1 | $(8,888.215)m | $7,353.884m | $22,000.000m | $38,063.625m |
| O2 | $(10,118.000)m | $3,782.513m | $18,000.000m | $30,556.096m |
| O3 | $(3,942.811)m | $298.800m | $9,000.000m | $8,375.031m |
| O4 | $(4,033.566)m | $1,364.255m | $17,000.000m | $19,371.606m |

Net investment is interpolated linearly from the unchanged period-7 amount to that period-10 target, with capex as the balancing line. The endpoints are derived; the linear transition is a judgment. Revenue, margins, D&A, working capital and other reinvestment assumptions are unchanged.

This lowers the weighted value by **$11.50 per share** after the capital-structure correction:

- O1: $292.76 → $268.41.
- O2: $97.64 → $78.03.
- O3 and O4 remain floored at zero.

### R4 — Baseline, discount rate and period 1 hold

The independent TTM reconstruction reproduced the research baseline:

| Line | Calculation | TTM result |
|---|---|---:|
| Revenue | $5,131m + $8,314m − $3,559m | $9,886m |
| Operating income | $(46)m + $14m − $44m | $(76)m |
| Net income | $(1,167)m − $2,075m + $715m | $(2,527)m |
| D&A | $2,454m + $4,429m − $1,633m | $5,250m |
| Cash capex | $10,309m + $23,558m − $6,249m | $27,618m |
| Working-capital investment | $(894)m − $1,918m − $34m | $(2,846)m |
| SBC | $630m + $478m − $473m | $635m |

All figures are derived from F1 and F2.

The discount rate also holds:

`r = 4.91% Treasury + 4.41% ERP = 9.32%`.

Treasury’s November 24 row reports 4.91% in the 10-year column; Damodaran reports a November 1 trailing-12-month adjusted-payout ERP of 4.41%. R1 and R2.

Period 1 correctly bridges the remaining 37 days of 2026 and 328 days of the next outcome year. The guidance midpoint produces Q4 revenue of:

`$13.150bn − $8.314bn = $4.836bn`, or a $19.344 billion annualized rate.

| ID | Next-year activity assumption | Recomputed P1 revenue |
|---|---:|---:|
| O1 | $25.000bn | $24.427bn |
| O2 | $23.500bn | $23.079bn |
| O3 | $22.000bn | $21.731bn |
| O4 | $17.000bn | $17.238bn |

The revenue guidance, $37–$39 billion FY2026 capex guidance, $1.05–$1.15 billion Q4 interest guidance and $20–$21 billion exit ARR guidance are management forecasts, not realized results. M1, Business Outlook.

### R5 — Outcomes and probabilities hold

The five outcomes have distinct causes:

- O1 requires durable workflow and customer captivity.
- O2 converts contracts without durable differentiation.
- O3 requires industry capacity and rebidding to erode scarcity.
- O4 requires delivery failure despite demand.
- O5 is the separate default/restructuring corporate state required by policy.

O1 and O2 must remain separate because the moat resolves differently. O3 and O4 are not merely numerical tails: one is a demand/competitive-capacity mechanism and the other an execution mechanism. O5 may follow either operational problem, but restructuring remains a separate recovery outcome.

The evidence supports retaining the uncertainty:

- Committed contracts produced 98% of revenue, and $132.3 billion of RPO included 36% expected within 24 months. F1, Note 2 pp. 16–17.
- Two customers produced 33% and 26% of nine-month revenue. F1, Note 2 p. 16.
- CoreWeave says customers may face relatively low switching costs after commitments expire and may build internally or use competitors. F1, Risk Factors pp. 65–77.
- The company expects continuing substantial investment and says future financing may require debt or equity. F1, MD&A pp. 51–54.

Probabilities total exactly 1.00. None lacks a rationale contradicted by the primary evidence, so no probability changes are applied.

### R6 — Moat and `R` treatment holds

Only O1 uses `R > r`. CoreWeave operates as one reportable segment, so a company-wide barrier would be large enough to carry terminal NOPAT.

There is no established structural moat today:

- The contract book provides time-boxed captivity.
- Power, construction experience and financing access are outcome-dependent.
- Forge and integrated workflows exist, but separate software revenue, retention and returns remain undisclosed.
- The filing expressly warns of low post-contract switching costs and customer insourcing.

O1, however, is expressly the conditional outcome in which those mechanisms develop into structural captivity by period 10. Failure to demonstrate renewals and software economics rejects O1 rather than changing O2–O5.

The 15% `R` remains a judgment. Damodaran’s 64-company Computer Services group reports 26.35% lease-and-R&D-adjusted after-tax ROIC, but it is a broad historical balance-sheet return rather than a direct estimate of incremental neocloud returns. R3, “Computer Services” row. The benchmark is weak but does not prove 15% wrong. O2–O4 correctly use `R = r`.

### R7 — Other economic objections do not justify changes

- SBC remains an operating expense and is not added back to owner cash flow.
- The constant 614.125724 million-share denominator retains convertible debt while excluding the shares underlying those notes, avoiding double counting.
- The corrected schedules’ maximum owner-cash-flow identity error and balance-sheet error are both zero.
- Period-11 net investment equals `(g/R) × NOPAT` exactly in every going-concern outcome.
- O5 independently produces negative $1.653 billion equity, or **$(2.69)** per share, before the zero floor: `$91.481bn assets − $5.678bn PPE haircut − $87.456bn liabilities`.
- The $3.184 billion excess-asset amount remains uncertain. CoreWeave says its cash and securities are held for working-capital purposes, but does not quantify a minimum balance. The announced approximately $9 billion of expected customer prepayments also does not establish how much had arrived by November 24. F1, Item 3 p. 54; M1. The evidence is insufficient to replace the disclosed $1 billion judgment with another figure.
- SEC and issuer records contain no material company filing or release after the November 24 valuation date through retrieval. The latest non-insider financial filing was the November 12 10-Q and the latest issuer results release was November 10. P1.

## Corrections

### Corrected owner cash flow

USD millions; owner cash flow includes net borrowing at corrected `L = 98.2611%`. Negative amounts are owner funding requirements.

| Period | O1 Durable platform | O2 Contracted utility | O3 Capacity glut | O4 Delivery stall |
|---:|---:|---:|---:|---:|
| 1 | (1,720.02) | (1,828.26) | (2,786.46) | (4,374.52) |
| 2 | 902.22 | (353.36) | (3,285.85) | (6,030.96) |
| 3 | 3,145.35 | 820.57 | (4,303.99) | (6,766.83) |
| 4 | 4,903.85 | 2,001.93 | (5,314.48) | (6,634.14) |
| 5 | 7,647.92 | 2,649.52 | (5,781.00) | (6,085.32) |
| 6 | 10,305.93 | 2,920.68 | (4,349.26) | (5,343.56) |
| 7 | 12,379.85 | 3,570.64 | (3,202.89) | (4,617.76) |
| 8 | 14,271.45 | 4,138.35 | (2,450.18) | (3,803.35) |
| 9 | 15,568.88 | 4,567.64 | (2,017.12) | (3,114.30) |
| 10 | 16,412.35 | 4,640.19 | (1,678.77) | (2,948.81) |

### Corrected terminal and valuation reconciliation

USD millions except per-share figures.

| ID | Explicit-period PV | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value | Terminal PV | Equity including $3,184m excess assets | Unfloored/share | Floored/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 43,304.000 | 22,833.808 | 5,327.889 | 16,791.599 | 288,515.443 | 118,351.246 | 164,839.246 | $268.41 | $268.41 |
| O2 | 11,363.890 | 9,121.720 | 3,425.538 | 4,734.645 | 81,351.287 | 33,370.921 | 47,918.811 | $78.03 | $78.03 |
| O3 | (23,075.319) | 960.762 | 360.801 | (1,659.726) | (28,517.624) | (11,698.148) | (31,589.467) | $(51.44) | $0.00 |
| O4 | (32,846.154) | 3,289.970 | 1,235.504 | (2,904.130) | (49,899.146) | (20,469.012) | (50,131.166) | $(81.63) | $0.00 |
| O5 | — | — | — | — | — | — | (1,652.800) recovery | $(2.69) | $0.00 |

The corrected weighted calculation is:

`15% × $268.41 + 40% × $78.03 + 20% × $0 + 15% × $0 + 10% × $0 = $71.47 per share [D/J]`.

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model recognized terminal tax benefits on O3 and O4 losses despite CoreWeave’s valuation allowance and inability to realize certain benefits; F1, Note 12 p. 43. | Confirmed — applied | +$0.00 |
| R2 | Calculation error | The $3.184bn separately valued excess assets remained inside invested capital, understating `L` at 92.1916% instead of 98.2611%; F1, balance sheet p. 6 and C1. | Confirmed — applied | +$1.87 |
| R3 | Assumption | Period-10 asset liquidation was inconsistent with continuing growth and the model’s positive terminal reinvestment, although the exact transition path is a judgment; model schedules, F1 MD&A pp. 51–54 and C1. | Partly confirmed — applied | $(11.50) |
| R4 | Calculation error | Independent checks reproduced the TTM baseline, 9.32% discount rate, probability total, period-1 timing and published $81.10 model value; F1, F2, M1, R1, R2 and C1. | Rejected | None |
| R5 | Assumption | The five outcomes remain cause-distinct, with moat resolution separating O1/O2 and the corporate restructuring state separating O5; F1, Note 2 and Risk Factors pp. 65–77. | Rejected | None |
| R6 | Assumption | O1’s conditional whole-company moat permits `R = 15%`, while the broad 26.35% Computer Services benchmark is weak but does not disprove it; F1 Risk Factors and R3. | Rejected | None |
| R7 | Assumption | Evidence does not quantify a replacement for the model’s $1bn minimum cash or establish valuation-date receipt of announced prepayments; F1 Item 3 p. 54 and M1. | Rejected | None |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Durable platform | $288.21 | $268.41 |
| O2 Contracted utility | $94.66 | $78.03 |
| O3 Capacity glut | $0.00 | $0.00 |
| O4 Delivery stall | $0.00 | $0.00 |
| O5 Capital restructuring | $0.00 | $0.00 |
| Probability-weighted | $81.10 | **$71.47** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $335.67 | $221.34 | $193.40 | $182.81 |
| O2 | $96.08 | $65.18 | $27.38 | $74.77 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.15 | $268.41 |
| O2 | Contracted utility | 0.40 | $78.03 |
| O3 | Capacity glut | 0.20 | $0.00 |
| O4 | Delivery stall | 0.15 | $0.00 |
| O5 | Capital restructuring | 0.10 | $0.00 |
| **Total / weighted value** |  | **1.00** | **$71.47** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O3 | 0.20 → 0.20 | $0.00 → $0.00; unfloored $(48.95) → $(54.38) |
| R1 | O4 | 0.15 → 0.15 | $0.00 → $0.00; unfloored $(69.58) → $(75.82) |
| R2 | O1 | 0.15 → 0.15 | $288.21 → $292.76 |
| R2 | O2 | 0.40 → 0.40 | $94.66 → $97.64 |
| R2 | O3 | 0.20 → 0.20 | $0.00 → $0.00; unfloored $(54.38) → $(53.95) |
| R2 | O4 | 0.15 → 0.15 | $0.00 → $0.00; unfloored $(75.82) → $(75.21) |
| R3 | O1 | 0.15 → 0.15 | $292.76 → $268.41 |
| R3 | O2 | 0.40 → 0.40 | $97.64 → $78.03 |
| R3 | O3 | 0.20 → 0.20 | $0.00 → $0.00; unfloored $(53.95) → $(51.44) |
| R3 | O4 | 0.15 → 0.15 | $0.00 → $0.00; unfloored $(75.21) → $(81.63) |