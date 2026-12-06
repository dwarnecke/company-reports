# Refute — Bloom Energy Corporation (NYSE: BE)

Valuation date: **November 14, 2026**, read from the shell at 23:37 CST. Monetary schedules are in **USD millions**, except per-share amounts and shares in millions.

The corrected probability-weighted scenario value is **$25.95 per share**, versus the Model stage’s reported **$25.73**. The net change is small, but it masks three material and partly offsetting errors: convertible-note dilution was counted alongside the debt, the NOL limitation was applied to the wrong NOL population, and the terminal Gordon calculation did not reproduce the model’s debt, tax and reinvestment dynamics.

`SF` means sourced fact, `DA` derived amount and `J` judgment.

## Findings and corrections

### R1 — The Model report did not preserve the Weigh outcomes

The authoritative [Weigh-stage outcome table](/C:/Users/Dylan/projects/company-reports/BE/BE-20261115T041723Z-11f6/workings/02-weigh-attempt-1/attempt-candidate.md) defined:

- O1 Power Platform, 28%
- O2 AI Bridge, 42%
- O3 Project Retrenchment, 20%
- O4 Supply Breakdown, 8%
- O5 Capital Restructuring, 2%

The delivered [Model-stage report](/C:/Users/Dylan/projects/company-reports/BE/BE-20261115T041723Z-11f6/workings/03-model-attempt-1/attempt-candidate.md) instead displayed renamed mechanisms and probabilities of 35%, 40%, 15%, 7% and 3%, while saying they were unchanged. Applying those displayed probabilities to the displayed values produces **$28.69**, not the stated **$25.73**. The executable model actually retained the Weigh probabilities and mechanisms and therefore produced $25.73.

This is corrected by restoring the Weigh table. It also removes an overlap introduced by the report: “Technology Displacement” duplicated part of O2, whereas the original O4 is the distinct mechanism of supply, yield, manufacturing or fleet-performance failure.

The stated modeled weighted value does not change at this step because it already used the correct probabilities. The report-implied arithmetic falls by **$2.96**, from $28.69 to $25.73.

### R2 — Several delivered schedule rows do not satisfy their owner-cash bridges

The report’s hand-transcribed schedules disagree with both their own displayed inputs and the executable model:

| Row | Reported owner cash | Recomputed from displayed bridge | Error |
|---|---:|---:|---:|
| O2 P2 | 957.7 | 959.2 | (1.5) |
| O3 P1 | 207.3 | 217.3 | (10.0) |
| O4 P1 | (334.2) | (343.2) | +9.0 |

For example, O2 P2 should equal `969.4 + 118.1 − 360.9 − 65.4 − 32.7 + 330.7 = 959.2`.

The valuation reconciliation used the executable cash flows rather than these erroneous displayed rows, so correcting the presentation has **no per-share effect**. The corrected schedules below incorporate both the executable drivers and the subsequent tax and terminal corrections.

### R3 — Convertible claims were counted as both debt and shares

The Model retained the convertible notes as debt, charged interest/refinancing costs and rolled the debt balance, but also divided equity value by Bloom’s **324.289 million** Q3 diluted weighted-average shares. Bloom’s EPS note says this count includes **13.922 million convertible-note shares under the if-converted method**, in addition to 15.610 million options and awards. The latest cover-page count was 295.657 million shares on October 19, 2026. [Bloom Energy, Q3 2026 Form 10-Q, cover page and Note 15, pp. 1 and 37–38](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), retrieved 2026-11-14 23:31 CST.

Because the notes remain debt in every modeled operating outcome, the debt-consistent diluted count is:

`295.656689 cover shares + 15.610 options and awards = 311.266689 million shares.`

This is a **DA/J estimate** because the option figure is the latest disclosed treasury-stock-method effect rather than a November 14 snapshot.

Sequential per-share correction:

- O1: $53.33 → **$55.56**
- O2: $22.61 → **$23.55**
- O3: $6.53 → **$6.80**
- Weighted: $25.73 → **$26.81**

O4 and O5 remain zero because the equity floor binds.

### R4 — The 80% NOL limitation was applied to all federal NOLs

The Model imposed the post-2017 80%-of-taxable-income limit on its entire $2.0 billion opening federal NOL. The IRS rule applies that limit only to NOLs arising after 2017; earlier NOLs may offset the remaining taxable income without that limit. [IRS, Instructions for Form 172, “How to Figure an NOL Deduction,” 80% limitation](https://www.irs.gov/instructions/i172), retrieved 2026-11-14 23:32 CST.

Bloom disclosed $2.3 billion of federal NOLs at December 31, 2025: $1.7 billion carried expiration dates and $0.6 billion carried forward indefinitely. The expiration-dated balances are pre-2018 NOLs; the indefinite balance is the post-2017 population. [Bloom Energy, 2025 Form 10-K, Note 15—Income Taxes, p. 141](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), retrieved 2026-11-14 23:31 CST.

I retained the Model’s $2.0 billion valuation-date total as a judgment but split it into an estimated **$1.4 billion pre-2018** and **$0.6 billion post-2017**. Pre-2018 NOLs are used first; the 80% limitation then applies to the post-2017 balance. The exact current tax-bucket balances are not disclosed, so the effects are estimates:

- O1: $55.56 → **$55.57**
- O2: $23.55 → **$23.58**
- O3: $6.80 → **$6.86**
- Weighted: $26.81 → **$26.83**

### R5 — The Gordon terminal value did not reproduce the model’s own tail

The Model calculated period-11 owner cash and divided it by `r − g`. That assumes owner cash grows at exactly `g` immediately and perpetually. It does not under the stated model because:

- debt changes by `L × net investment`;
- interest is charged on opening debt;
- the tax rate changes as the separate NOL populations are consumed; and
- period-10 aggregate invested capital and NOPAT do not begin in the stable marginal-RONIC relationship.

I replaced the shortcut with an explicit tail that preserves all stated assumptions:

- `NOPATt = NOPATt−1 × (1 + g)`;
- `net investment = (NOPATt − NOPATt−1) / terminal RONIC`;
- `net borrowing = L × net investment`;
- opening debt incurs the 7.4% refinancing rate;
- the corrected NOL tax rules are applied;
- debt rolls forward each year.

Five hundred annual tail periods were summed with decimal arithmetic; the residual after that is immaterial. This correction reduces the values most where the period-10 debt/NOPAT relationship was furthest from the stable tail:

- O1: $55.57 → **$52.95**
- O2: $23.58 → **$23.21**
- O3: $6.86 → **$6.88**
- Weighted: $26.83 → **$25.95**

O4’s terminal loss becomes less negative, but its common equity remains below zero.

### R6 — Manufacturing improvement is not yet an evidenced process-power moat

Bloom reports reducing cost, increasing system output and extending fuel-cell life relative to its own prior generations. It also protects manufacturing knowledge with patents and trade secrets. Those facts support capability and protected-IP classifications, but they do not establish a unit-cost, yield or cycle-time advantage that named rivals have failed to match. [Bloom Energy, 2025 Form 10-K, Item 1—Research and Development and Intellectual Property, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), retrieved 2026-11-14 23:31 CST.

“Manufacturing processes and copy-exact production” is therefore reclassified from **Process power and learning curve** to **Capability claim/result mistaken for cause**. It belongs in O1/O4 execution probabilities, not as a terminal moat.

There is no valuation change because terminal RONIC was already set at or below `r` in every outcome.

### R7 — The SK arrangement is contractual lock-in, not exclusive distribution control

Bloom’s amended SK ecoplant agreement contains a 500 MW take-or-pay commitment for 2024–2027, quarterly and annual commitments, and damages based on lost profit if SK defaults. It does not establish that competitors cannot access the Korean or broader channel on comparable terms. [Bloom Energy, 2025 Form 10-K, Note 17—SK ecoplant Strategic Investment, p. 144](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), retrieved 2026-11-14 23:31 CST.

The item is reclassified from **Distribution and ecosystem control** to **Switching costs and lock-in—contractual**:

- Benefit: retained demand and premium pricing.
- Barrier: take-or-pay obligations and lost-profit damages.
- End condition: December 31, 2027, breach, renegotiation or regulatory change.
- Durability: time-boxed.

No value or probability changes because the contract expires before the terminal period and its demand was already included in near-term paths.

### R8 — Managed-services obligations were mislabelled in the TTM bridge

The Research bridge treated the **$20.058 million TTM repayment of financing obligations** as negative net borrowing. These obligations exist because managed-services Energy Server assets exist, so the policy classifies them as operating liabilities. Bloom identifies them as managed-services financing obligations linked to Energy Server systems. [Bloom Energy, Q3 2026 Form 10-Q, cash-flow statement and Note 9—Managed Services Financing, pp. 8 and 28–29](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), retrieved 2026-11-14 23:31 CST.

The repayment is reclassified as **$20.058 million of other operating reinvestment**. Mechanical TTM owner cash remains $1,563.034 million, so there is no valuation effect.

### R9 — Modeled borrowing materially exceeds demonstrated lender capacity

At September 30, 2026, Bloom’s $600 million revolver was undrawn but $90 million was used for letters of credit, leaving **$510 million** available. The Model reaches approximately $4.96 billion of debt in O1 and $3.73 billion in O2. [Bloom Energy, Q3 2026 Form 10-Q, Note 8—Revolving Credit Facility](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), retrieved 2026-11-14 23:31 CST.

This confirms that currently committed facilities do not support the modeled debt paths. It does not prove future capital-market access is unavailable: Bloom raised $2.5 billion of 2030 convertible notes in 2025. The policy also requires the fixed leverage share unless outcome-specific lender evidence supports another path. I therefore did not override `L`.

An unapplied sensitivity allowing only the documented $510 million of positive new borrowing through P4 and none thereafter gives:

| Outcome | Corrected main value | Documented-capacity sensitivity | Effect |
|---|---:|---:|---:|
| O1 | $52.95 | $48.28 | $(4.66) |
| O2 | 23.21 | 21.81 | (1.40) |
| O3 | 6.88 | 6.76 | (0.12) |
| O4 | 0.00 | 0.00 | 0.00 |
| O5 | 0.00 | 0.00 | 0.00 |
| Weighted | **25.95** | **24.03** | **(1.92)** |

This sensitivity is not combined with the corrected value.

### R10 — Period 1 was not built from separately timed components

The Model derived a full twelve-month driver schedule and then used an evenly accrued Q4 stub. It did not separately construct the rest of Q4 2026, guided quarters and early 2027 contract deliveries. Bloom recognizes revenue around acceptance and project milestones, making even accrual a weak timing assumption.

The revenue comparisons themselves reproduce:

| Outcome | P1 revenue | Versus $4.5bn FY2026 guidance midpoint | Versus Q3 annualized |
|---|---:|---:|---:|
| O1 | 6,271.0 | +39.4% | +26.9% |
| O2 | 5,674.0 | +26.1% | +14.8% |
| O3 | 3,639.0 | (19.1)% | (26.4)% |
| O4 | 2,623.4 | (41.7)% | (46.9)% |
| O5 | 2,207.5 | (50.9)% | (55.3)% |

Bloom’s sourced guidance is $4.4–$4.6 billion of 2026 revenue; Q3 revenue was $1.235837 billion. [Bloom Energy, “Third Quarter 2026 Financial Results and Raises Full Year 2026 Guidance,” Guidance and financial tables](https://investor.bloomenergy.com/press-releases/press-release-details/2026/Bloom-Energy-Reports-Record-Third-Quarter-2026-Financial-Results-and-Raises-Full-Year-2026-Guidance/default.aspx), retrieved 2026-11-14 23:37 CST.

No 2027 guidance or sufficiently detailed shipment and acceptance calendar is disclosed. A different P1 amount therefore cannot be sourced, and no correction is applied.

### R11 — Historical interest mixes recourse debt and managed-services costs

Bloom reports $25.035 million of total nine-month interest expense, but only $12.238 million relates to debt; the remainder includes managed-services financing. The Model’s 1.35% “existing-debt rate” annualizes total interest against reported debt and therefore mixes an operating funding cost with debt interest. [Bloom Energy, Q3 2026 Form 10-Q, Note 8 and MD&A “Interest Expense”](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), retrieved 2026-11-14 23:31 CST.

The debt-only historical run rate is approximately **0.66%**, while the difference should enter operating economics. Reclassifying equal current amounts would not change pretax income. Bloom does not disclose enough asset-level information to forecast the future managed-services cost separately, so the long-term value effect cannot be established and no numerical correction is applied.

## Reverified constants and baseline

The hurdle rate is correct:

`r = 5.15% Treasury + 4.41% ERP = 9.56%.`

The Treasury observation is the November 13, 2026 nominal 10-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, row 11/13/2026, column 10 Yr](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved 2026-11-14 23:32 CST. The ERP is Damodaran’s November 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. [Aswath Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved 2026-11-14 23:32 CST.

The TTM figures independently reproduce from Bloom’s audited 2025 statements and the September 2026 interim statements. [Bloom 2025 Form 10-K, statements of operations and cash flows, pp. 83 and 88](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm); [Bloom Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 4 and 8](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm). Both retrieved 2026-11-14 23:31 CST.

| Line | FY2025 SF | 9M2026 SF | 9M2025 SF | TTM DA |
|---|---:|---:|---:|---:|
| Revenue | 2,023.994 | 3,052.256 | 1,246.311 | **3,829.939** |
| Net income attributable to common | (88.434) | 517.214 | (89.526) | **518.306** |
| D&A | 50.566 | 40.830 | 37.382 | **54.014** |
| Capex | 56.759 | 231.310 | 33.805 | **254.264** |
| Working-capital investment | 175.093 | 185.367 | 428.774 | **(68.314)** |
| SBC expense | 145.015 | 173.515 | 100.532 | **217.998** |

Correctly classified mechanical owner cash is:

`518.306 + 54.014 − 254.264 − (−68.314) − 346.044 + 1,522.708 = 1,563.034.`

The $346.044 million other-reinvestment amount comprises $287.488 million of other long-term operating investment, $38.498 million of affiliate investment and $20.058 million of managed-services financing-obligation repayment. This is a mechanical, unnormalized amount, not an earnings run rate.

Other reproduced constants:

| Constant | Amount | Status |
|---|---:|---|
| Excess assets | 1,886.702 | Cash 2,486.702 SF less 600.000 operating minimum J |
| September 30 operating invested capital | 2,552.857 | DA |
| September 30 debt | 2,476.449 | SF |
| `L = debt / invested capital` | 97.006961% | DA |
| Valuation-date invested capital | 2,674.239 | DA/J stub roll-forward |
| Valuation-date debt | 2,594.198 | DA/J |
| Corrected diluted shares | 311.266689 | DA/J |

## Corrected annual owner-cash schedules

P1 ends November 14, 2027; P10 ends November 14, 2036. `WC` and `Other` are investments, so negative values are releases. Owner cash equals `NI + D&A − capex − WC − other reinvestment + net borrowing`. These are **DA from the retained J operating drivers**.

### O1 — Power Platform

| P | Revenue | NI | D&A | Capex | WC | Other | Borrowing | Owner cash | End debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,271.00 | 1,050.85 | 112.88 | 376.26 | 437.34 | 255.71 | 927.81 | 1,022.22 | 3,522.00 |
| 2 | 7,644.68 | 1,328.37 | 137.60 | 458.68 | 182.76 | 115.87 | 601.16 | 1,309.82 | 4,123.16 |
| 3 | 9,054.30 | 1,537.86 | 162.98 | 497.99 | 108.97 | 92.71 | 520.62 | 1,521.80 | 4,643.79 |
| 4 | 10,100.96 | 1,791.60 | 181.82 | 505.05 | (51.83) | (25.92) | 238.14 | 1,784.25 | 4,881.92 |
| 5 | 10,971.74 | 1,694.07 | 197.49 | 493.73 | (146.29) | (73.14) | 74.51 | 1,691.77 | 4,956.43 |
| 6 | 11,482.40 | 1,574.10 | 206.68 | 459.30 | (137.73) | (126.28) | (11.05) | 1,574.44 | 4,945.38 |
| 7 | 11,799.40 | 1,359.59 | 212.39 | 412.98 | (185.27) | (94.22) | (76.54) | 1,361.95 | 4,868.84 |
| 8 | 11,915.38 | 1,239.36 | 214.48 | 357.46 | (162.49) | (111.62) | (127.20) | 1,243.28 | 4,741.64 |
| 9 | 12,024.52 | 1,183.25 | 216.44 | 324.66 | (106.60) | (84.18) | (80.09) | 1,185.72 | 4,661.55 |
| 10 | 12,126.82 | 1,149.65 | 218.28 | 303.17 | (109.50) | (86.09) | (107.39) | 1,152.97 | 4,554.16 |

### O2 — AI Bridge

| P | Revenue | NI | D&A | Capex | WC | Other | Borrowing | Owner cash | End debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,674.00 | 894.03 | 102.13 | 329.09 | 371.72 | 58.65 | 637.66 | 874.36 | 3,231.85 |
| 2 | 6,565.22 | 1,091.74 | 118.17 | 361.09 | 88.23 | 41.29 | 361.29 | 1,080.59 | 3,593.15 |
| 3 | 7,251.25 | 999.89 | 130.52 | 362.56 | (91.10) | 2.95 | 139.58 | 995.59 | 3,732.73 |
| 4 | 6,945.60 | 833.96 | 125.02 | 312.55 | (354.24) | (100.02) | (258.74) | 841.94 | 3,473.99 |
| 5 | 6,455.70 | 568.19 | 116.20 | 258.23 | (361.11) | (108.65) | (317.92) | 578.00 | 3,156.07 |
| 6 | 5,807.90 | 385.87 | 104.54 | 203.28 | (284.36) | (109.90) | (286.69) | 394.71 | 2,869.38 |
| 7 | 5,157.70 | 262.17 | 92.84 | 154.73 | (219.97) | (97.09) | (247.53) | 269.81 | 2,621.85 |
| 8 | 4,684.80 | 223.42 | 84.33 | 121.80 | (148.08) | (65.85) | (171.17) | 228.70 | 2,450.68 |
| 9 | 4,590.82 | 221.32 | 82.63 | 110.18 | (54.84) | (32.43) | (57.94) | 223.11 | 2,392.74 |
| 10 | 4,689.42 | 234.10 | 84.41 | 103.17 | (15.07) | (23.60) | (19.31) | 234.70 | 2,373.43 |

### O3 — Project Retrenchment

| P | Revenue | NI | D&A | Capex | WC | Other | Borrowing | Owner cash | End debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,638.95 | 224.20 | 72.78 | 145.56 | (170.33) | (258.33) | (345.23) | 234.85 | 2,248.97 |
| 2 | 3,082.03 | 75.46 | 64.72 | 98.62 | (349.02) | (101.92) | (404.56) | 87.95 | 1,844.40 |
| 3 | 2,729.20 | (18.73) | 60.04 | 68.23 | (269.60) | (70.93) | (322.39) | (8.78) | 1,522.01 |
| 4 | 2,570.68 | (62.64) | 56.56 | 51.41 | (166.58) | (36.80) | (202.28) | (56.40) | 1,319.73 |
| 5 | 2,696.67 | (134.16) | 59.33 | 53.93 | (83.93) | (5.92) | (92.40) | (131.31) | 1,227.33 |
| 6 | 2,930.15 | (101.78) | 64.46 | 58.60 | (38.23) | (1.81) | (44.53) | (100.41) | 1,182.80 |
| 7 | 3,168.35 | (46.02) | 69.70 | 63.37 | (17.75) | 2.40 | (21.03) | (45.37) | 1,161.77 |
| 8 | 3,328.22 | (7.22) | 73.22 | 66.56 | (15.70) | 0.86 | (20.85) | (6.57) | 1,140.92 |
| 9 | 3,551.76 | 13.37 | 78.14 | 71.04 | 4.60 | 2.96 | 0.43 | 13.36 | 1,141.35 |
| 10 | 3,673.44 | 27.07 | 80.82 | 73.47 | (6.81) | (5.79) | (19.35) | 27.66 | 1,122.01 |

### O4 — Supply Breakdown

| P | Revenue | NI | D&A | Capex | WC | Other | Borrowing | Owner cash | End debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,623.40 | (360.34) | 65.58 | 78.70 | (394.60) | (386.12) | (744.63) | (337.36) | 1,849.57 |
| 2 | 1,864.80 | (490.25) | 52.21 | 37.30 | (452.62) | (96.25) | (546.91) | (473.37) | 1,302.65 |
| 3 | 1,314.00 | (459.79) | 39.42 | 15.77 | (307.66) | (61.02) | (380.59) | (448.05) | 922.07 |
| 4 | 1,411.66 | (409.20) | 42.35 | 16.94 | (63.22) | (8.26) | (93.98) | (406.30) | 828.08 |
| 5 | 1,603.91 | (429.28) | 48.12 | 22.45 | (33.40) | 1.59 | (55.75) | (427.56) | 772.34 |
| 6 | 1,808.35 | (400.45) | 54.25 | 28.93 | (11.63) | 3.77 | (32.18) | (399.45) | 740.16 |
| 7 | 2,020.93 | (357.46) | 60.63 | 36.38 | 1.05 | 4.89 | (17.77) | (356.91) | 722.39 |
| 8 | 2,330.20 | (282.95) | 69.91 | 46.60 | 16.18 | 7.71 | 0.57 | (282.96) | 722.96 |
| 9 | 2,475.19 | (213.45) | 74.26 | 54.45 | 4.90 | 0.56 | (13.91) | (213.02) | 709.05 |
| 10 | 2,536.09 | (170.75) | 76.08 | 55.79 | (0.08) | (0.34) | (20.09) | (170.13) | 688.96 |

### O5 — Capital Restructuring

| P | Revenue | NI | D&A | Capex | WC | Other | Borrowing | Owner cash | End debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,207.50 | (496.42) | 66.22 | 55.19 | (516.81) | (423.55) | (922.93) | (467.94) | 1,671.27 |
| 2 | 1,550.77 | (589.02) | 54.28 | 23.26 | (430.90) | (90.12) | (535.52) | (572.50) | 1,135.75 |
| 3 | 1,006.41 | (567.58) | 40.26 | 8.05 | (294.96) | (58.23) | (373.87) | (556.04) | 761.89 |
| 4 | 654.07 | (493.38) | 29.43 | 3.27 | (135.88) | (30.70) | (186.97) | (487.61) | 574.92 |
| 5–10 | — | — | — | — | — | — | — | — | — |

O5 assumes restructuring after P4 and zero recovery for the existing common; post-reorganization operations belong to new capital.

## Valuation reconciliation

| Outcome | PV explicit cash | PV tail/recovery | Excess assets | Unfloored equity | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 | 8,703.57 | 5,890.17 | 1,886.70 | 16,480.44 | **$52.95** |
| O2 | 4,078.92 | 1,258.53 | 1,886.70 | 7,224.16 | **23.21** |
| O3 | 90.43 | 163.31 | 1,886.70 | 2,140.44 | **6.88** |
| O4 | (2,313.42) | (721.46) | 1,886.70 | (1,148.17) | **0.00** |
| O5 | (1,665.30) | — | — | (1,665.30) | **0.00** |

Every annual bridge and every operating-balance-sheet identity passed in the independent script: `invested capital = PP&E + NWC + other operating capital`. The probability sum is exactly 1.0.

Holding period-5 margin and reinvestment ratios through P10 produces $64.75 for O1, $24.76 for O2, $3.04 for O3 and zero for O4/O5. This is not applied: the O1 uplift of $11.81 illustrates the importance of the fade, but no structural moat supports terminal RONIC above `r`, and the retained outcome definitions already require lower mature owner-cash economics.

Reproducible workings:

- [04-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261115T041723Z-11f6/workings/04-refute-audit.ps1)
- [04-refute-report-check.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261115T041723Z-11f6/workings/04-refute-report-check.ps1)

## Corrected outcome mechanisms

| ID | Mechanism | Resolved by |
|---|---|---|
| O1 Power Platform | Named deployments convert into repeat demand; Bloom scales beyond 2 GW without material supply or fleet failure and remains primary rather than temporary power. | FY2028–31 delivery and collections; repeat customers; output above 3 GW; stable service cohorts; commercially evidenced CCS/800V economics. |
| O2 AI Bridge | Current projects deploy, but the scarcity value fades as grids, turbines and engines become available; Bloom remains a profitable constrained-site niche. | FY2028–31 booking and shipment trends as alternative equipment and grid capacity arrive. |
| O3 Project Retrenchment | Permits, customer financing, cancellations or AI-capex restraint prevent much of the announced pipeline from converting, but Bloom rightsizes without default. | 2027–29 permit and order outcomes; deposits, RPO conversion, cancellations and inventory reserves. |
| O4 Supply Breakdown | Demand exists, but supply, yield, manufacturing or fleet-performance failures cause missed deliveries, penalties and losses; outside capital preserves solvency. | 2027–28 output/yield, customer delivery, supplier qualification, warranty and field-replacement data. |
| O5 Capital Restructuring | Persistent operating impairment consumes liquidity and prevents acceptable refinancing of the 2030 notes, materially diluting or extinguishing existing common. | Liquidity, covenants and refinancing by November 2030, or earlier distressed-exchange/going-concern evidence. |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Model report replaced the Weigh outcomes and displayed 35/40/15/7/3 despite executable probabilities of 28/42/20/8/2. Displayed arithmetic was $28.69, not stated $25.73. Restore the Weigh table. | Confirmed | Yes | O1–O5 values $0.00; weighted stated value $0.00 exact. Table-implied correction $(2.96) exact. |
| R2 | Calculation error | Delivered schedule bridges fail by $(1.5)m in O2 P2, $(10.0)m in O3 P1 and +$9.0m in O4 P1. Replace displayed rows with executable/recomputed schedules. | Confirmed | Yes | O1–O5 and weighted $0.00 exact because the valuation reconciliation already used executable cash flows. |
| R3 | Calculation error | 324.289m shares included 13.922m if-converted shares while the notes remained debt. Use 295.656689m cover shares plus 15.610m options/awards = 311.266689m. | Confirmed | Yes | O1 +$2.23; O2 +$0.95; O3 +$0.27; O4/O5 $0.00; weighted +$1.08, estimates. |
| R4 | Calculation error | The 80% limitation was applied to all NOLs; IRS limits only post-2017 NOLs. Estimate $1.4bn pre-2018 and $0.6bn post-2017 within the retained $2.0bn total. | Confirmed | Yes | O1 +$0.01; O2 +$0.02; O3 +$0.06; O4/O5 $0.00; weighted +$0.03, estimates. |
| R5 | Calculation error | Gordon terminal value assumes immediate geometric owner-cash growth inconsistent with debt, interest, NOL and reinvestment rolls. Replace with explicit tail. | Confirmed | Yes | O1 $(2.62); O2 $(0.37); O3 +$0.01; O4/O5 $0.00; weighted $(0.89), model estimates. |
| R6 | Assumption | Own-generation cost/output improvement does not establish process economics rivals have not matched. Reclassify manufacturing process claim outside the moat table. | Confirmed | Yes | O1–O5 and weighted $0.00 exact; no outcome uses terminal RONIC above `r`. |
| R7 | Assumption | SK’s barrier is take-or-pay damages through 2027, not rival-exclusive channel access. Reclassify to contractual switching costs/lock-in. | Confirmed | Yes | O1–O5 and weighted $0.00 exact. |
| R8 | Calculation error | TTM financing-obligation repayment was labelled net borrowing despite being asset-linked operating funding. Reclassify $20.058m to other reinvestment. | Confirmed | Yes | O1–O5 and weighted $0.00 exact; total owner cash is unchanged. |
| R9 | Assumption | O1/O2 debt materially exceeds $510m committed revolver availability. Future market access remains possible and fixed `L` is policy. | Partly confirmed | No | O1 $(4.66); O2 $(1.40); O3 $(0.12); O4/O5 $0.00; weighted $(1.92), unapplied sensitivity estimate. |
| R10 | Assumption | P1 was not assembled from separately timed quarter and contract components. No 2027 guidance or adequate shipment calendar supports a replacement. | Unresolved | No | Cannot compute from disclosed evidence. |
| R11 | Assumption | The 1.35% legacy-debt rate includes managed-services interest that policy assigns to operating margin. Future asset-level cost path is not disclosed. | Partly confirmed | No | Current reclassification is pretax-neutral; longer-term effect cannot be computed. |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| O1 | $53.33 | **$52.95** |
| O2 | 22.61 | **23.21** |
| O3 | 6.53 | **6.88** |
| O4 | 0.00 | **0.00** |
| O5 | 0.00 | **0.00** |
| Probability-weighted | **$25.73** | **$25.95** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1–O5 | Model display `35/40/15/7/3%` → restored `28/42/20/8/2%` | O1 $53.33; O2 $22.61; O3 $6.53; O4/O5 $0.00 → unchanged at this step |
| R2 | O1–O5 | Unchanged | Values unchanged; schedule presentation corrected |
| R3 | O1–O5 | Unchanged | `53.33/22.61/6.53/0/0` → `55.56/23.55/6.80/0/0`; weighted $25.73 → $26.81 |
| R4 | O1–O5 | Unchanged | `55.56/23.55/6.80/0/0` → `55.57/23.58/6.86/0/0`; weighted $26.81 → $26.83 |
| R5 | O1–O5 | Unchanged | `55.57/23.58/6.86/0/0` → `52.95/23.21/6.88/0/0`; weighted $26.83 → $25.95 |
| R6 | O1–O5 | Unchanged | No value change; moat classification corrected |
| R7 | O1–O5 | Unchanged | No value change; moat bucket corrected |
| R8 | O1–O5 | Unchanged | No value change; TTM owner-cash classification corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 28% | **$52.95** |
| O2 | AI Bridge | 42% | **$23.21** |
| O3 | Project Retrenchment | 20% | **$6.88** |
| O4 | Supply Breakdown | 8% | **$0.00** |
| O5 | Capital Restructuring | 2% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$25.95** |