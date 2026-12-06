# SPCX — Review stage

No errors require correction. The final probability-weighted fair value remains **$28.72 per share**.

The independent review is reproducible in [06-review-audit.ps1](/C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261124T210024Z-2d28/workings/06-review-audit.ps1). It uses `[decimal]` arithmetic and repeated multiplication for discount factors.

## Applied-finding checks

- **R1 held.** SpaceX’s Q3 10-Q, Notes 7–8, reports Bitcoin of $1,573 million, affiliate investments of $653 million, long-term government securities of $283 million and long-term corporate debt securities of $14 million. These sum to the applied **$2,523 million**. Corrected excess assets reproduce at $89,173.7 million and `L` at 30.801061%. [SpaceX Q3 2026 Form 10-Q, p. 16](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), retrieved November 24, 2026.

- **R2 held.** Anthropic’s final prospectus reports up to $120.5 billion of SpaceXAI arrangements, approximately $3.1 billion monthly at full delivery expected in December 2026, with subsequent cancellation rights. Google’s agreement reports $920 million monthly. The applied full-capacity annual run rate reproduces as `(3,100 + 920) × 12 = $48,240 million`. [Anthropic final prospectus, p. 179](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm); [SpaceX Google agreement, service-agreement paragraph](https://www.sec.gov/Archives/edgar/data/1181412/000162828026041150/spacexagreementfwp.htm). Retrieved November 24, 2026.

- **R3 held.** The 21.29% aerospace/defense and 10.38% wireless-telecom benchmarks reproduce in Damodaran’s January 2026 sector data. Following C1, the current Space and Connectivity barriers represent only 28.3464% of O1’s period-ten operating income, reinforcing the decision to set O1’s `R = r`. O2’s protected segments represent 50.3163% and O3’s SI segment 87.8250%, so their previously accepted outcome-specific returns remain internally consistent. [Damodaran, Margin/ROIC by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html); [SpaceX Q3 10-Q, Note 18](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm). Retrieved November 24, 2026.

- **C1 held.** SpaceX’s official transcript states a $100 billion December 2026 annualized revenue objective and Q1 2027 revenue guidance of $33–$37 billion. The applied $140 billion period-one anchor reproduces as the explicitly labeled judgment `(($33B + $37B) / 2) × 4`. [SpaceX Third Quarter 2026 Webcast Transcript, PDF p. 8, extracted lines 291–304](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), retrieved November 24, 2026.

Their precise weighted effects also reproduce:

| Finding | Recomputed weighted effect | Previously reported |
|---|---:|---:|
| R1 | +$0.227263 | +$0.23 |
| R2 | +$1.310748 | +$1.31 |
| R3 | −$1.070744 | −$1.07 |
| C1 | +$8.701280 | +$8.70 |

## Model-integrity checks

For O1–O5, the review independently rebuilt segment revenue and operating income from the final drivers, then recalculated:

- all ten period-end discount factors;
- owner cash flow and its `net income − net investment + borrowing` identity;
- operating balance-sheet balances;
- explicit-period present value;
- period-11 NOPAT and `(g / R) × NOPAT` reinvestment;
- terminal owner cash flow, terminal value and present value;
- excess-assets addition and value per share.

The precise recomputed values are O1 $48.317776, O2 $15.060556, O3 $74.899510, O4 $14.504326 and O5 $4.304778. Each matches the compare-stage value to less than $0.0001. No schedule changed, so none is reprinted.

The remaining final checks pass:

- Probabilities sum to **1.000000000000**, within `1e-9`, and all use 0.05 steps.
- Every outcome has an ID, name, probability and value.
- Prior change logs cover R1 for O1–O5, R2 for O1–O4, R3 for O1, and C1 for O1–O4, with matching before-and-after values.
- Using precise values gives `$28.720180`, rounding to **$28.72**.
- Using the table’s values exactly as printed gives `$28.719000`, also rounding to **$28.72**.
- The final JSON parses, contains six objects with exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 0.20 | $48.32 |
| O2 | Connectivity core | 0.25 | $15.06 |
| O3 | Terrestrial SI | 0.15 | $74.90 |
| O4 | Tesla combination | 0.25 | $14.50 |
| O5 | Moat erosion | 0.10 | $4.30 |
| O6 | Financial restructuring | 0.05 | $0.00 |

**Weighted fair value: $28.72 per share**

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
  {"name": "Integrated flywheel", "probability": 0.20, "fair_value": 48.32},
  {"name": "Connectivity core", "probability": 0.25, "fair_value": 15.06},
  {"name": "Terrestrial SI", "probability": 0.15, "fair_value": 74.90},
  {"name": "Tesla combination", "probability": 0.25, "fair_value": 14.50},
  {"name": "Moat erosion", "probability": 0.10, "fair_value": 4.30},
  {"name": "Financial restructuring", "probability": 0.05, "fair_value": 0.00}
]
```