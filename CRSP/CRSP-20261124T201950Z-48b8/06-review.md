# Review

No errors were found. The Refute and Compare outcome values, probabilities, change logs, sensitivities, and weighted fair value all reproduce. Review therefore makes no corrections and reprints no annual schedules.

All monetary calculation figures below are derived in USD millions except per-share amounts. Probabilities remain inherited judgments.

## Independent recomputation

[06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/CRSP/CRSP-20261124T201950Z-48b8/workings/06-review-recompute.ps1) independently rebuilt revenue, expenses, taxes, operating balances, debt, reinvestment, owner cash flow, annual discount factors, terminal reinvestment and terminal value from the Refute drivers using `[decimal]` arithmetic and repeated multiplication.

| ID | Earlier per-share value, unrounded | Review recomputation | PV periods 1–10 | PV terminal value | Difference |
|---|---:|---:|---:|---:|---:|
| PF | $76.829296 | $76.829296 | $(288.212113) | $5,923.140539 | $0.000000 |
| CH | $9.104570 | $9.104570 | $(985.844002) | $(82.769403) | $0.000000 |
| SR | $13.600040 | $13.600040 | $(1,549.147402) | $925.505498 | $0.000000 |
| MR | $5.784449 | $5.784449 | $(1,349.603077) | $(47.643168) | $0.000000 |
| TF | $0.000000 | $0.000000 | Recovery model | Not applicable | $0.000000 |

The largest annual balance-sheet imbalance and terminal-investment formula residual were both exactly zero. TF’s independently recomputed unfloored value was negative $1.360097 per share and was correctly floored at zero.

The saved four-way sensitivities also reproduced to the cent for every outcome. Because Review changed no outcome, they are not restated below.

## Applied-finding audit

Each applied Refute finding was reopened and reproduced:

- **R1:** Treasury’s Daily Treasury Par Yield Curve table reports 4.91% for the 10-year maturity on November 24, 2026, versus 4.92% on November 23. Damodaran reports a November 1, 2026 trailing-12-month adjusted-payout implied ERP of 4.41%. The corrected discount rate is therefore a derived 9.32%. Recomputed weighted effect: **+$0.034598**, consistent with the reported +$0.035. Sources: U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/23/2026 and 11/24/2026 rows, 10-year column; Damodaran, *Equity Risk Premiums*, November 1, 2026 update. Retrieved November 24, 2026. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

- **R2:** CRISPR Therapeutics’ filing reports $600 million principal, a 1.7308% coupon after the Swiss withholding adjustment, and March 1, 2031 maturity. The filing separately reports the net carrying value, supporting Refute’s use of principal for contractual interest rather than carrying value. Recomputed weighted effect: **−$0.042748**, consistent with −$0.043. Source: CRISPR Therapeutics AG, Form 10-Q for September 30, 2026, Note 8, “Debt,” paragraphs under “Notes, net.” Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443665/crsp-20260930.htm)

- **R3:** Intellia’s comparable OrbiMed facility bears the greater of 3.00% or one-month SOFR, plus 6.15%; the 9.15% rate used by Refute is the derived contractual floor. The same filing reports an 11.1% effective rate after fees. Recomputed weighted effect: **−$0.057074**, consistent with −$0.057. Source: Intellia Therapeutics, Form 10-Q for September 30, 2026, Note 10, “Debt—OrbiMed Credit Facility.” Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

- **R4:** CRISPR Therapeutics records no hemoglobinopathy agreement revenue and records the CASGEVY cost-sharing effect in collaboration expense; Vertex controls the program and receives 60% of its net profit or loss. Damodaran’s January 2026 biotechnology benchmark reports non-cash working capital equal to 13.36% of sales. Applying that ratio only to controlled revenue, rather than grossed-up CASGEVY economics, reproduces a weighted effect of **+$0.492664**, consistent with +$0.493. Sources: CRISPR Therapeutics Form 10-Q, Note 6, “Hemoglobinopathies collaboration” and “Recognition of Revenue”; Damodaran, *Working Capital Ratios by Sector (US)*, “Drugs (Biotechnology)” row. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443665/crsp-20260930.htm), [working-capital data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/wcdata.html)

- **R5:** The original SR outcome assigned limited CASGEVY plus one successful follow-on, leaving strong CASGEVY plus one isolated follow-on success unassigned. Refute’s wording correction closes that gap without changing probability or value. Source: [02-weigh.md](C:/Users/Dylan/projects/company-reports/CRSP/CRSP-20261124T201950Z-48b8/02-weigh.md:105), SR definition and Outcomes table. Reopened November 24, 2026.

- **R6:** Damodaran’s pharmaceutical row distinguishes the 29.54% unadjusted pretax operating margin from the 27.25% lease-and-R&D-adjusted margin, while its ROIC table reports 16.95% lease-and-R&D-adjusted after-tax ROIC. Refute correctly treated this as a benchmark-definition correction with no numerical effect. Sources: Damodaran, *Margins by Sector*, pharmaceutical row and column headings; *Return on Capital by Sector*, pharmaceutical row and column headings. Retrieved November 24, 2026. [Margins](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/margin.htm), [ROIC](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.htm)

- **R9:** Vertex reported $99.2 million of third-quarter 2026 CASGEVY revenue, producing the cited derived annualized run rate of $396.8 million. The finding appropriately identified a forecasting-process weakness without establishing a replacement forecast, so it had no numerical effect. Source: Vertex Pharmaceuticals, Form 10-Q XBRL product-revenue table, three months ended September 30, 2026, CASGEVY row. Retrieved November 24, 2026. [SEC product-revenue table](https://www.sec.gov/Archives/edgar/data/875320/000087532026000291/R37.htm)

The four numerical corrections together reproduce a derived weighted effect of **+$0.427440**. Compare adopted no discrepancies and made no subsequent changes, as recorded in its findings and change log.

## Final checks

- Probability sum: exactly **1.00**, within the required \(10^{-9}\).
- Probability increments: every probability is in 0.05 steps.
- Each outcome has an ID, name, probability and value.
- PF, CH, SR and MR appear in Refute’s change log with before-and-after values for R1–R4. TF was unchanged. R5, R6 and R9 did not change a probability or value.
- Exact weighted value using unrounded outcome values: **$22.263350** per share.
- Weighted value from the outcome table as printed:  
  \(0.20×76.83 + 0.30×9.10 + 0.20×13.60 + 0.25×5.78 + 0.05×0.00 = 22.2610\), which rounds to **$22.26**.
- The final JSON parses, contains one object per outcome, has exactly `name`, `probability`, and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| PF | Platform franchise | 0.20 | $76.83 |
| CH | CASGEVY harvest | 0.30 | $9.10 |
| SR | Single-asset renewal | 0.20 | $13.60 |
| MR | Managed retrenchment | 0.25 | $5.78 |
| TF | Terminal failure | 0.05 | $0.00 |

**Weighted fair value: $22.26 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Platform franchise", "probability": 0.20, "fair_value": 76.83},
  {"name": "CASGEVY harvest", "probability": 0.30, "fair_value": 9.10},
  {"name": "Single-asset renewal", "probability": 0.20, "fair_value": 13.60},
  {"name": "Managed retrenchment", "probability": 0.25, "fair_value": 5.78},
  {"name": "Terminal failure", "probability": 0.05, "fair_value": 0.00}
]
```