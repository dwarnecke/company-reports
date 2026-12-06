# LULU Stage 04 — Refute

Valuation date: **2026-11-09**  
Security: **lululemon athletica inc. common stock, Nasdaq Global Select Market, ticker LULU**  
Sources were rechecked through **2026-11-09 14:36 CST**. Figures are USD millions except per-share amounts. “Fact” denotes a filed or published amount, “derived” denotes reproduced arithmetic, and “judgment” denotes an estimate.

## Findings

### R1 — Fiscal-2025 segment revenue was transcribed incorrectly

**Confirmed calculation error; applied.**

The model allocated the seasonally large Q4 base using:

- Americas: $7,846.100
- China Mainland: $1,754.537
- Rest of World: $1,501.963

The audited figures are:

- Americas: **$7,847.044**
- China Mainland: **$1,754.799**
- Rest of World: **$1,500.757**

Both sets total $11,102.600, so consolidated revenue was right, but the regional mix used to seed P1 and later segment growth was wrong. The research stage had the correct numbers; the model transcription was the incorrect side. [SEC, lululemon fiscal-2025 Form 10-K, Note 24 “Segmented Information,” 2025 table, pp. 73–75](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

Exact per-share effects are small:

- O1: **+$0.0044**
- O2: **+$0.0014**
- O3: **+$0.0023**
- O4: **$0**
- Weighted: **+$0.0025**

They do not change any value rounded to cents, but the source error is corrected.

### R2 — The valuation-date operating balances and excess cash used inconsistent dates

**Confirmed assumption defect; applied as an estimate.**

The model rolled PP&E from August 2 to November 9 and deducted the known $118.8 million post-quarter repurchase, but left NWC, net lease liabilities and operating cash at August 2. P1 nevertheless began on November 9. This omitted the pre-valuation operating cash flow while allowing the resulting balance-sheet assets to enter P1 reinvestment from the wrong opening date.

A working-capital-only correction would be wrong because it would add operating assets without deducting the cash used to create them. I therefore rolled both the operating balances and cash together.

Prior-year seasonal balance movement, using the model’s NWC definition:

\[
\begin{aligned}
NWC_{Q2\,2025}
&=139.258+1{,}722.570+187.879\\
&\quad-373.333-423.933-148.895-252.334-34.186\\
&=\mathbf{817.026}
\end{aligned}
\]

\[
\begin{aligned}
NWC_{Q3\,2025}
&=250.304+1{,}997.844+209.348\\
&\quad-352.160-621.155-186.378-253.798-48.494\\
&=\mathbf{995.511}
\end{aligned}
\]

Thus the seasonal proxy is a **$178.485 million NWC investment**. Net lease assets less liabilities moved from negative $157.709 million to negative $162.409 million, a **negative $4.700 million other-reinvestment movement**. [SEC, fiscal-Q2 2025 Form 10-Q, balance sheet, p. 3](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000039/lulu-20250803.htm); [SEC, fiscal-Q3 2025 Form 10-Q, balance sheet, p. 3](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm).

The estimated August 2–November 9 owner-cash bridge is:

\[
\begin{aligned}
Estimated\ NI
&=0.955\ Q3\ EPS\ midpoint \times110.731025\ shares\times99/91\\
&=\mathbf{115.045}\\
D\&A&=569.328\times99/365=\mathbf{154.420}\\
Capex&=(690.000-277.056)\times99/182=\mathbf{224.623}\\
Owner\ cash&=115.045+154.420-224.623-178.485-(-4.700)\\
&=\mathbf{-128.943}
\end{aligned}
\]

The $0.93–$0.98 Q3 EPS range and approximately 30% tax rate are company guidance. The $277.056 million H1 capex and $277.667 million H1 D&A are filed facts; the $690 million capex midpoint is management’s updated $680–$700 million call guidance. [lululemon, “Second Quarter Fiscal 2026 Results,” 2026 Outlook](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733); [SEC, fiscal-Q2 2026 Form 10-Q, cash-flow statement, p. 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [lululemon Q2 webcast, CFO prepared remarks](https://event.choruscall.com/mediaframe/webcast.html?webcastid=2KMzwoVZ).

Corrected opening estimates are therefore:

- Operating NWC: $708.275 + $178.485 = **$886.760**
- Net lease asset/(liability): negative $194.050 − $4.700 = **negative $198.750**
- Estimated excess assets:

\[
681.837-128.943=\mathbf{552.894}
\]

The higher opening operating balances reduce P1 reinvestment, but the cash used to create them is deducted from excess assets. Net valuation effect:

- O1/O2/O3: **+$0.2718 each**
- O4: **$0 reported**, although unfloored value improves $0.272
- Weighted: **+$0.2664**

This remains an estimate because fiscal-Q3 2026 had ended but was not filed by the valuation date. Additional repurchases after August 28, FX, tax-payment timing and actual quarter-end working capital remain unknown.

### R3 — The long-run tax-rate fade is weak and outcome-defining

**Partly confirmed; not applied.**

The model fades tax rates to 28% in O1 and O3 and 27% in O2, attributing the reductions mainly to international mix. Primary evidence supports neither those exact rates nor a one-directional decline:

- Fiscal 2023: 28.8%
- Fiscal 2024: 29.6%
- Fiscal 2025: 29.5%
- Fiscal-Q2 2026: 29.6%
- Fiscal-Q3 and full-year 2026 guidance: approximately 30%

The filing also says the expired Canadian APA and negotiations involving Canada, the IRS and China could change profit allocation and the effective rate. China produced nondeductible items in fiscal 2025, while Canadian provincial taxes and tax on unremitted earnings increased the consolidated rate. [SEC, fiscal-2025 Form 10-K, Risk Factors “tax laws and transfer pricing,” and Note 20, pp. 14–15 and 69–71](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [lululemon Q2 2026 results, tax rate and 2026 Outlook](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733).

A constant 29.5% sensitivity lowers the corrected values to:

- O1: **$177.16**, effect **−$4.04**
- O2: **$125.39**, effect **−$4.98**
- O3: **$58.95**, effect **−$0.69**
- O4: **$0**
- Weighted: **$121.14**, effect **−$3.48**

It also lowers O2’s P10 owner-cash margin from **8.1909% to 7.7763%**, causing the representative schedule to fail O2’s 8% partition test. That makes the assumption especially important, but it is not sufficient evidence that 29.5% is the correct ten-year rate. Applying the sensitivity would require rebuilding a representative O2 path that still satisfies O2 rather than silently relabeling it.

### R4 — The Weigh description of O3 capex conflicts with terminal continuity

**Confirmed; narrative correction applied, no valuation change.**

The Weigh stage said O3 capex would remain below D&A, while the model has capex below D&A initially but above it from the later periods, reaching 6.2% of revenue against 4.4% D&A in P10.

The Weigh wording is the wrong side of this contradiction. Perpetual 3% revenue growth cannot coexist with capex indefinitely below D&A unless the operating asset base eventually becomes negative. The corrected O3 description is:

> O3 cuts capex below D&A during contraction and harvesting, but surviving operations must return to maintenance and growth reinvestment before the terminal period.

The model already implemented that correction, so the valuation effect is **$0**.

### R5 — Late capex is a model plug with material sensitivity, but not a reproduced error

**Partly confirmed; not applied.**

The model raises capex/revenue to 9.2% in O1 and 8.8% in O2, above the fiscal-2021–2025 range of 6.1%–7.9% and above the Weigh stage’s approximate 5%–7% path. The stated purpose is to prevent unsupported perpetual returns above the 9.27% hurdle.

That purpose is mathematically valid: independent terminal returns are below the hurdle:

| Outcome | `g / reinvestment rate` | Balance-sheet return on new capital |
|---|---:|---:|
| O1 | 8.99% | 8.73% |
| O2 | 8.23% | 7.99% |
| O3 | 7.33% | 7.12% |

Capping late capex at 7% without changing 3% terminal growth increases values by:

- O1: **+$23.90**
- O2: **+$18.22**
- O3/O4: **$0**
- Weighted: **+$14.82**

But that isolated change raises terminal returns to 16.05%/15.58% in O1 and 13.89%/13.48% in O2. With no structural moat, that alternative violates the policy. A valid alternative would also need lower growth, lower margins, or another sourced reinvestment mechanism. The capex level is uncertain, but the evidence does not show the present schedule is wrong.

The required pre-fade test, holding P5 ratios through P10 and terminal, independently reproduces:

- O1: **$214.53**
- O2: **$149.01**
- O3: **$85.44**

These are sensitivities, not corrected values.

### R6 — The full $89.1 million foreign-tax deduction is conservative but not tied directly to cash

**Partly confirmed; not applied.**

The model deducts the entire $89.1 million unrecognized deferred tax liability from excess cash. The filing says that amount relates to $1.6 billion of Canadian net investment designated indefinitely reinvested. It does not say that $89.1 million is currently payable, restricted, or attached specifically to the $935.1 million of foreign cash. It also states that repatriations would be structured tax-efficiently where paid-up capital permits. [SEC, fiscal-2025 Form 10-K, Note 20, pp. 69–71](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

Restoring the entire amount would be an upper bound, not a supported correction:

- O1/O2/O3: **up to +$0.805 each**
- O4: still $0 after the equity floor
- Weighted: **up to +$0.789**

The deduction remains because the distributable location of August 2026 cash and the tax-efficient repatriable amount are not disclosed.

### R7 — Zero common recovery in O4 lacks a liquidation appraisal

**Unresolved; not applied.**

At August 2, LULU had no funded debt, $1.390 billion cash, $593.7 million available committed revolver capacity and covenant compliance. The O4 model assumes that after two negative owner-cash periods, the operating estate passes to lease, vendor or other creditors with zero common recovery. [SEC, fiscal-Q2 2026 Form 10-Q, balance sheet, Notes 4 and 5, and Liquidity and Capital Resources, pp. 3, 11 and 31–32](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

Zero is permissible as a labeled distress judgment, but it is not supported by a liquidation appraisal, claim-priority schedule, lease rejection analysis or distressed-sale evidence. A signed effect cannot be computed from available evidence. The reported O4 value remains $0; its independently reproduced unfloored value was negative $10.05 before corrections and negative $9.77 after R1–R2.

## Corrections and independent checks

### New information through the valuation date

No filing or announcement after the valuation date was available because the research and valuation dates are both November 9, 2026. The company’s results center still listed fiscal-Q2 2026 as its latest financial report, and the latest press releases were dated November 6. [lululemon Results Center, 2026 quarterly results](https://corporate.lululemon.com/investors/financial-information/results-center); [lululemon press-release index, 2026 entries](https://corporate.lululemon.com/newsroom/press-releases).

The November 6 Ventscape announcement reports 250 testing hours, 2,500 kilometres and a **patent-pending** construction. It remains product merit and contingent IP, not protected IP presently in force. [lululemon, “Introduces the Ventscape Run Vest,” product testing and patent-pending construction](https://corporate.lululemon.com/newsroom/press-releases/2026/11-06-2026-140023967).

### Trailing-twelve-month baseline

The required FY + current YTD − prior YTD arithmetic independently reproduces every baseline amount:

| Line | FY2025 | H1 FY2026 | H1 FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $11,102.600 | $4,887.234 | $4,895.879 | **$11,093.955** |
| Net income attributable to common/economic-equivalent shares | 1,579.183 | 524.271 | 685.477 | **1,417.977** |
| D&A | 496.228 | 277.667 | 234.244 | **539.651** |
| Capex | 680.802 | 277.056 | 330.161 | **627.697** |
| Working-capital investment | 25.261 | 129.817 | 377.031 | **negative 221.953** |

Sources: [SEC fiscal-2025 Form 10-K, audited Statements of Operations and Cash Flows, pp. 45–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC fiscal-Q2 2026 Form 10-Q, Statements of Operations and Cash Flows, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

Reported owner cash:

\[
1{,}417.977+539.651-627.697-(-221.953)=\mathbf{1{,}551.884}
\]

Removing the disclosed $97.110 million after-tax tariff-refund benefit gives **$1,454.774 million**. SBC remains expensed in net income and is not added back. The favorable $221.953 million working-capital release remains non-recurring and is not extrapolated.

### Hurdle rate

The model’s rate is correct:

\[
r=0.0486+0.0441=\mathbf{0.0927}
\]

- Treasury nominal 10-year par yield: **4.86%**, November 6, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran trailing-12-month adjusted-payout implied ERP: **4.41%**, November 1, 2026. [Damodaran, “Equity Risk Premiums,” November 1 current-month entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

No intermediate rounding was used.

### P1 tests

| Outcome | Revenue | Operating margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|
| O1 | $10,601.9 | 14.75% | $689.1 | $540.7 | 30% |
| O2 | 10,544.5 | 13.98% | 738.1 | 548.3 | 30% |
| O3 | 10,006.6 | 10.92% | 450.3 | 520.3 | 30% |
| O4 | 9,433.9 | negative 10.64% | 283.0 | 518.9 | 0% |

Reference points:

- Revenue guidance midpoint: $10,425 million.
- Latest-quarter annualized revenue: $9,662.5 million.
- Normalized Q2 operating margin: 13.2%.
- Current capex midpoint: $690 million.
- Annualized Q2 capex: $598.7 million.
- Annualized Q2 D&A: $569.3 million.

O1 revenue is 1.7% above guidance and 9.7% above the run rate. Its margin and capex exceed the run-rate comparison because the outcome assumes product recovery and continued investment.

O2 revenue is 1.1% above guidance and 9.1% above the run rate. Capex is 7.0% above guidance and 23.3% above the run rate, consistent with the international store-led mechanism.

O3 revenue is 4.0% below guidance; capex is 34.7% below guidance and 24.8% below the run rate. Those departures follow the retrenchment mechanism.

O4 revenue is 9.5% below guidance; capex is 59.0% below guidance and 52.7% below the run rate. The differences follow project cancellation and distress. The P1 path recognizes no tax benefit on losses.

These differences were already disclosed and remain consistent with their outcome mechanisms.

### Independent DCF and terminal recomputation

The independent script re-entered the drivers rather than importing the modeled schedules. It checks decimal arithmetic, probability, segment-revenue identities, the owner-cash bridge, operating-asset rolls and the source side of each operating balance sheet. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/LULU/LULU-20261109T192343Z-e9c5/workings/04-refute-recompute.ps1:1).

Original-model reproduction:

| Outcome | PV of P1–P10 owner cash | Terminal value at P10 | PV of terminal value | Independently reproduced per share |
|---|---:|---:|---:|---:|
| O1 | $8,833.286 | $25,526.979 | $10,519.376 | **$180.9294** |
| O2 | 6,345.767 | 17,903.010 | 7,377.626 | **130.0921** |
| O3 | 4,149.922 | 4,226.020 | 1,741.494 | **59.3623** |
| O4 | negative 1,794.179 | 0 | 0 | **$0**, negative $10.0454 unfloored |

Corrected R1–R2 components:

| Outcome | Corrected P1 owner cash | PV of P1–P10 owner cash | PV of terminal value | Excess assets | Corrected equity |
|---|---:|---:|---:|---:|---:|
| O1 | $1,151.812 | $8,992.526 | $10,519.668 | $552.894 | $20,065.088 |
| O2 | 1,002.908 | 6,504.908 | 7,377.686 | 552.894 | 14,435.487 |
| O3 | 1,122.584 | 4,309.092 | 1,741.616 | 552.894 | 6,603.602 |
| O4 | negative 363.074 | negative 1,635.086 | 0 | 552.894 | $0 after floor |

Terminal-year recomputation:

| Outcome | Revenue | Net income | D&A | Capex | ΔNWC | Other reinvestment | Net investment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $16,021.4 | $2,401.9 | $688.9 | $1,474.0 | $23.3 | negative $7.0 | $801.4 | $1,600.5 |
| O2 | 14,588.3 | 1,766.8 | 656.5 | 1,283.8 | 25.5 | negative 8.5 | 644.3 | 1,122.5 |
| O3 | 9,647.4 | 448.5 | 424.5 | 598.1 | 11.2 | negative 1.4 | 183.5 | 265.0 |

All debt, net-borrowing and interest amounts remain zero. With zero debt, NOPAT equals modeled net income because excess-cash income is removed and no funded-debt interest is charged.

### Partition and probability checks

The probabilities independently sum to exactly **1.00**.

- O1 passes the product-renewal tests at P5 and P10; P10 owner-cash margin is 10.14%.
- O2 passes the international gateway at P5 and the final test at P10; P10 owner-cash margin is 8.19%.
- O3 fails both O1 and O2 and remains the solvent residual.
- O4 triggers distress at P2.

The outcomes remain mutually exclusive because O4 is tested first, O1 second, O2 only after O1 fails, and O3 absorbs every solvent residual. Cross-cutting shocks enter according to their observable operating result. No probability rationale was found to contradict primary evidence strongly enough to change the subjective probabilities.

### Competitive-advantage check

No new structural moat was found:

- Brand/trust remains **outcome-dependent**, with imitation, markdowns, traffic loss and changing preferences as erosion channels.
- Ventscape is patent-pending and therefore contingent IP, not protected IP.
- Store count, international growth, scale, current margins and liquidity remain results, opportunities or cushions rather than barriers.
- The filing explicitly says LULU holds limited exclusive rights in underlying fabrics and processes and that competitors can offer products with similar performance and styling. [SEC, fiscal-2025 Form 10-K, Competition and Intellectual Property risk factors, pp. 9 and 18–20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

Because every modeled terminal return is below `r`, no terminal-value correction follows from this check.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Fiscal-2025 segment revenue was transcribed as $7,846.100/$1,754.537/$1,501.963 instead of the filed $7,847.044/$1,754.799/$1,500.757. Correct the Q4 allocation base. | Confirmed | Yes | O1 +$0.0044; O2 +$0.0014; O3 +$0.0023; O4 $0; weighted +$0.0025. Exact. |
| R2 | Assumption | August 2 NWC, lease and cash balances were combined with November 9 PP&E and repurchase adjustments. Roll operating balances and estimated post-balance owner cash together to the valuation date. | Confirmed | Yes | O1/O2/O3 +$0.2718 each; O4 $0 reported (+$0.272 unfloored); weighted +$0.2664. Estimate. |
| R3 | Assumption | Tax fades to 27%–28% despite FY2025 29.5%, Q2 2026 29.6%, approximately 30% guidance and unresolved APA exposure. A 29.5% test also makes O2 fail its final cash-margin condition. Retain pending evidence of the long-run rate. | Partly confirmed | No | O1 −$4.04; O2 −$4.98; O3 −$0.69; O4 $0; weighted −$3.48. Estimate under a constant 29.5% rate. |
| R4 | Assumption | Weigh said O3 capex remains below D&A, but perpetual growth would deplete the asset base. Correct the description to below-D&A harvesting followed by renewed maintenance/growth reinvestment. | Confirmed | Yes | O1/O2/O3/O4 and weighted: $0; model already contained the necessary late reinvestment. |
| R5 | Assumption | O1/O2 late capex exceeds history and operates as the reinvestment mechanism preventing unsupported terminal returns. A 7% cap is material but creates terminal returns above `r`; do not apply without changing growth or margins. | Partly confirmed | No | O1 +$23.90; O2 +$18.22; O3/O4 $0; weighted +$14.82. Isolated estimate, not combined with another value. |
| R6 | Assumption | The full $89.1 million unrecognized tax on indefinitely reinvested Canadian net investment was treated as a current cash constraint, although the filing does not tie it to current cash or require repatriation. Retain conservatively because the distributable amount is unknown. | Partly confirmed | No | O1/O2/O3 up to +$0.805; O4 $0; weighted up to +$0.789. Upper bound. |
| R7 | Assumption | O4 assigns zero recovery without a liquidation appraisal or priority schedule despite no funded debt at the latest balance date. Keep as a labeled distress judgment pending evidence. | Unresolved | No | Cannot be computed: liquidation proceeds, lease rejection claims, vendor claims, taxes and administrative costs are missing. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Product Renewal | $180.93 | **$181.21** |
| O2 International Pivot | 130.09 | **130.37** |
| O3 Managed Retreat | 59.36 | **59.64** |
| O4 Financial Restructuring | 0.00 | **0.00** |
| Probability-weighted scenario value | 124.35 | **124.62** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 30.0% | **$181.21** |
| O2 | International Pivot | 42.0% | **$130.37** |
| O3 | Managed Retreat | 26.0% | **$59.64** |
| O4 | Financial Restructuring | 2.0% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$124.62** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 30.0% → 30.0% | $180.9294 → $180.9338 |
| R1 | O2 | 42.0% → 42.0% | $130.0921 → $130.0935 |
| R1 | O3 | 26.0% → 26.0% | $59.3623 → $59.3646 |
| R1 | O4 | 2.0% → 2.0% | $0.00 → $0.00 |
| R1 | Weighted | 100.0% → 100.0% | $124.3517 → $124.3542 |
| R2 | O1 | 30.0% → 30.0% | $180.9338 → $181.2057 |
| R2 | O2 | 42.0% → 42.0% | $130.0935 → $130.3653 |
| R2 | O3 | 26.0% → 26.0% | $59.3646 → $59.6364 |
| R2 | O4 | 2.0% → 2.0% | $0.00 → $0.00 |
| R2 | Weighted | 100.0% → 100.0% | $124.3542 → $124.6206 |
| R4 | O3 | 26.0% → 26.0% | $59.6364 → $59.6364; operating-path description corrected only |