# NVDA review

## Conclusion

The final probability-weighted fair value is **$142.71 per share**.

One source-support error required correction. Refute finding R2 deducted $1.4 billion from excess financial assets because NVIDIA intended to indefinitely reinvest that amount of cumulative undistributed subsidiary earnings. The filing does not establish that $1.4 billion of cash or securities is unavailable to shareholders; it instead says the associated unrecognized deferred-tax liability cannot practicably be determined. I therefore reversed the unsupported dollar-for-dollar deduction.

This raises each going-concern value by **$0.057885 per share** and weighted fair value by **$0.057306**, or **$0.06** rounded. Outcomes and probabilities are unchanged.

Calculations use decimal arithmetic and repeated multiplication for discount factors in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261124T201942Z-d181/workings/06-review-final.ps1). “S” means sourced, “D” derived, and “J” judgment. Monetary schedule figures are USD millions except per-share values.

## Applied-finding review

### R1 — Working-capital correction holds

The reopened current balance sheets give:

- October 25, 2026 NWC = $81.033B A/R + $39.724B inventory + $3.506B prepaids − $21.074B A/P − $33.287B accrued liabilities = **$69.902B D**.
- October 26, 2025 NWC = $33.391B + $19.784B + $2.709B − $8.624B − $16.452B = **$30.808B D**.
- TTM investment = **$39.094B D**.

The figures appear in NVIDIA’s October 2026 supplemental balance sheet and its October 2025 Form 10-Q balance sheet. The correction still has no valuation effect because the forecast began from the correct $69.902 billion opening balance. [NVIDIA, “Supplemental Financial Information for the Quarter Ended October 25, 2026,” balance-sheet lines 63–91](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm); [NVIDIA Form 10-Q for October 26, 2025, balance-sheet lines 204–230](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000230/nvda-20251026.htm). Retrieved November 24, 2026.

### R2 — $1.4 billion excess-asset deduction fails

The Form 10-K says NVIDIA intended to indefinitely reinvest approximately $1.4 billion of cumulative undistributed subsidiary earnings. It does **not** identify $1.4 billion of trapped cash or investments. It also says the corresponding unrecognized deferred-tax liability was not practicable to determine. [NVIDIA Form 10-K for January 25, 2026, Note 13, lines 2724–2725](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm). Retrieved November 24, 2026.

Accordingly:

- The $1.4 billion cannot be deducted dollar-for-dollar from financial assets.
- A smaller tax-leakage adjustment might exist, but the filing supplies no amount from which to calculate it.
- Corrected safe excess assets are **$35.041B D**, not $33.641B.
- Risky investments remain **$117.887B D**.
- Total excess financial assets return to **$152.928B D**.
- Effect per going-concern outcome = $1.4B ÷ 24.186B shares = **+$0.057885 D**.
- Weighted effect = $0.057885 × 0.99 = **+$0.057306 D**.

### R3 — Convertible-security classification holds

The October exhibit identifies **$3.471 billion** as debt securities convertible into publicly held equity securities. That supports separating the instrument from ordinary debt securities before applying outcome recoveries. The particular recovery percentages remain model judgments. [NVIDIA, “Supplemental Financial Information,” cash-equivalents and marketable-securities table, lines 182–206](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm). Retrieved November 24, 2026.

The weighted effect reproduces at **−$0.019374 per share D**, or −$0.02 rounded.

### R4 — O4 balance-sheet correction holds

NVIDIA disclosed that its guarantees activate in phases, that the first SB Energy exposure was not expected until fiscal 2029, and that no guarantee payments had been made by October 25. [NVIDIA, “CFO Commentary on Third Quarter Fiscal 2027 Results,” Guarantees, lines 101–124](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm). Retrieved November 24, 2026.

O4’s $60 billion and $30 billion modeled losses are scenario judgments, not acquired operating assets. Excluding them from long-lived assets reduces period-10 invested capital by **$90 billion D**. Value remains unchanged because the losses were already deducted from owner cash flow and terminal reinvestment is calculated from period-11 NOPAT.

### R5 — Margin-benchmark correction holds

Damodaran explicitly labels the semiconductor sector’s 34.66% figure an **after-tax operating margin**, confirming that it was not comparable to the model’s pre-tax margins. [Damodaran, “Margin/ROIC by Sector,” heading and semiconductor row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html). Retrieved November 24, 2026.

The replacement pre-tax observations also reproduce:

- NVIDIA FY2026 operating margin: **60.4% S**. [NVIDIA Form 10-K, Item 7 percentage table, lines 1225–1239](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm).
- AMD Data Center margin: $2.882B ÷ $8.546B = **33.72% D**.
- AMD consolidated margin: $2.832B ÷ $13.377B = **21.17% D**. [AMD Form 10-Q for September 26, 2026, income statement lines 125–145 and segment table lines 506–534](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

Retrieved November 24, 2026. No valuation change is required.

### C1 — O1 guidance correction holds

NVIDIA’s prepared remarks state that FY2028 revenue was expected to grow approximately 75% from a higher FY2027 base. The same source gives $130 billion of Q4 revenue guidance for the 14-week quarter. [NVIDIA/Bloomberg, “Final Transcript: NVIDIA Corp,” page 2, lines 107–112, and page 6, lines 286–295](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf). Retrieved November 24, 2026.

The arithmetic reproduces:

- FY2027 base = $293.681B nine-month actual + $130.000B Q4 guide = **$423.681B D**.
- FY2028 revenue = $423.681B × 1.75 = **$741.44175B D**.
- O1 period 1 = $130B × 10/14 + $741.44175B × 42/52 = **$691.713941B D**.
- O1 effect, excluding the separate V1 excess-asset correction = **+$48.162827 per share D**.
- Weighted C1 effect = $48.162827 × 0.35 = **+$16.856990 D**.

The nine-month revenue is reported in the supplemental income statement. [NVIDIA, “Supplemental Financial Information,” income statement lines 14–35](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm). Retrieved November 24, 2026.

## Recomputed outcomes

Every going concern was recalculated from its driver arrays. Owner cash flow, opening-debt interest, borrowing, repeated discount factors, terminal reinvestment and terminal value were rebuilt independently.

The largest owner-cash-flow identity error and balance-sheet error were both **zero**. In each outcome:

\[
\text{Period-11 net investment}=(g/R)\times\text{Period-11 NOPAT}
\]

The operating schedules did not change in this review, so only the corrected valuation schedules are reprinted.

| ID | P1 owner CF | P10 owner CF | P11 NOPAT | P11 net investment | Terminal value | PV periods 1–10 | PV terminal | Recovered assets | Equity value | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $280,797 | $519,253 | $576,170 | $98,227 | $8,475,984 | $2,660,196 | $3,476,913 | **$152,928** | $6,290,038 | **$260.069368** |
| O2 | 214,449 | 193,608 | 218,618 | 51,011 | 3,007,926 | 1,342,513 | 1,233,874 | **147,034** | 2,723,421 | **112.603193** |
| O3 | 186,761 | 67,239 | 76,098 | 28,578 | 887,776 | 701,397 | 364,172 | **123,456** | 1,189,025 | **49.161719** |
| O4 | 80,052 | 85,339 | 95,151 | 35,732 | 998,958 | 294,561 | 409,780 | **82,196** | 786,537 | **32.520352** |
| O5 | 168,849 | 147,463 | 167,479 | 39,079 | 2,299,551 | 889,094 | 943,293 | **123,456** | 1,955,843 | **80.866759** |

O6 was separately reconstructed:

- Recovery assets: **$150.956B D**.
- Operating, debt, commitment and restructuring claims: **$249.122B D**.
- Unfloored equity: **−$98.166B D**, or **−$4.058807 per share**.
- Floored common-equity value: **$0.00**.

## Comparison with the prior table

| ID | Earlier value | Review value | Difference |
|---|---:|---:|---:|
| O1 | $260.011483 | **$260.069368** | +$0.057885 |
| O2 | 112.545308 | **112.603193** | +0.057885 |
| O3 | 49.103834 | **49.161719** | +0.057885 |
| O4 | 32.462467 | **32.520352** | +0.057885 |
| O5 | 80.808874 | **80.866759** | +0.057885 |
| O6 | 0.000000 | **0.000000** | 0.000000 |

## Final integrity checks

- Probability sum: **1.000000000000 D**.
- O1–O4 use 0.05 probability steps; O5 and O6 are below 0.10 and use permitted finer steps.
- Every outcome has an ID, name, probability and value.
- All five values changed by V1 appear in the change log.
- Weighted value from the displayed cents:

\[
0.35(260.07)+0.30(112.60)+0.15(49.16)+0.10(32.52)+0.09(80.87)+0.01(0)=142.7088
\]

This rounds to **$142.71**. The unrounded driver calculation is **$142.709538**.

- The final JSON parsed successfully, contains six rows and exactly the fields `name`, `probability`, and `fair_value`, and matches the displayed outcome table.

## Required ending tables

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 0.35 | **$260.07** |
| O2 | Workload bifurcation | 0.30 | **$112.60** |
| O3 | Open-stack displacement | 0.15 | **$49.16** |
| O4 | Capital-cycle reset | 0.10 | **$32.52** |
| O5 | Regulatory fragmentation | 0.09 | **$80.87** |
| O6 | Commitment restructuring | 0.01 | **$0.00** |

### Weighted fair value

**$142.71 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Assumption | R2 treated $1.4B of indefinitely reinvested cumulative subsidiary earnings as $1.4B of unavailable cash, although Note 13 identifies neither cash nor the related tax liability amount. [NVIDIA FY2026 Form 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | **Confirmed — R2 deduction reverted** | **+$0.06** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 0.35 → 0.35 | $260.01 → **$260.07** |
| V1 | O2 | 0.30 → 0.30 | $112.55 → **$112.60** |
| V1 | O3 | 0.15 → 0.15 | $49.10 → **$49.16** |
| V1 | O4 | 0.10 → 0.10 | $32.46 → **$32.52** |
| V1 | O5 | 0.09 → 0.09 | $80.81 → **$80.87** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | **$312.09** | **$223.20** | **$252.21** | **$331.95** |
| O2 | **131.55** | **99.06** | **108.52** | **185.25** |
| O3 | **54.05** | **45.34** | **47.00** | **105.41** |
| O4 | **37.05** | **28.91** | **32.52** | **10.76** |
| O5 | **95.14** | **70.71** | **77.71** | **113.56** |

```json
[
  {"name": "Platform standard", "probability": 0.35, "fair_value": 260.07},
  {"name": "Workload bifurcation", "probability": 0.30, "fair_value": 112.60},
  {"name": "Open-stack displacement", "probability": 0.15, "fair_value": 49.16},
  {"name": "Capital-cycle reset", "probability": 0.10, "fair_value": 32.52},
  {"name": "Regulatory fragmentation", "probability": 0.09, "fair_value": 80.87},
  {"name": "Commitment restructuring", "probability": 0.01, "fair_value": 0.00}
]
```