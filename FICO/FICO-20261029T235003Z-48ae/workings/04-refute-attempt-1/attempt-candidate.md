# FICO — Refute

Valuation date: **2026-10-29**. Security: **Fair Isaac Corporation common stock, $0.01 par value, NYSE: FICO**.

The corrected probability-weighted scenario value is **$425.50 per share**, down **$61.04** from $486.53. Four findings are applied; outcome definitions and probabilities do not change.

Notation: **F** = sourced fact, **D** = derived amount, **J** = judgment. USD amounts are millions unless stated otherwise. Sources were retrieved **2026-10-29 20:43 CDT**. Calculations are reproducible in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/refute_calc.ps1); the saved report is [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/refute.md).

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O4 | The model uses `reinvestment / NI` and `ΔNI / ΔIC`; see [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/model.md:280). The required return test is operating NOPAT on operating capital. | Using after-interest NI understated reinvestment. On NOPAT, O3’s purported 9.18% return was 12.57% and O4’s purported 7% was 12.95%. | Set terminal reinvestment to `(g / target RONIC) × NOPAT` and fade the resulting other reinvestment through P6–P10. | Formula error reproduced. | Exact: O1 **−$17.25**; O2 **−$18.29**; O3 **−$29.89**; O4 **−$16.23**; weighted **−$18.67**. | **Yes** |
| F2 | Material | Assumption | O1, O2 | FICO’s $10 Classic/10T bundle demonstrates a premium ([FICO](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred)). But Fannie reports VantageScore in 37% of September DU applications ([Fannie Mae](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models)); Rocket defaults eligible loans to VantageScore ([Rocket](https://www.rocketcompanies.com/press-release/rocket-mortgage-becomes-first-home-lender-to-use-vantagescore-as-its-preferred-scoring-model-on-all-eligible-loans/)); UWM pulls both models ([UWM](https://www.uwm.com/press-release-october-6-2026)); and Experian offers VantageScore at $0.99 ([Experian](https://www.experianplc.com/newsroom/press-releases/2026/experian-announces--0-99-pricing-for-vantagescore-4-0-to-acceler)). | Brand/trust has a current benefit, but it has not stopped rival adoption or price competition. Research’s “potentially structural” moat became unconditional in Model without evidence it persists beyond P10. | Reclassify the moat as **outcome-dependent** and cap O1/O2 terminal RONIC at `r = 9.18%`. | Current benefit supported; structural durability **rejected**. | Estimate after F1: O1 **−$163.84**; O2 **−$75.19**; weighted **−$65.56**. | **Yes** |
| F3 | Material | Calculation error | O1–O4 | The model fixes annual interest at $316.5103 and assumes zero net borrowing, but grows the entire after-interest owner cash flow perpetually. | With constant nominal debt, after-tax interest is a level claim. Operating owner cash grows; interest does not. The existing formula understated terminal equity cash. | Use `TV10 = (OCF10+H)(1+g)/(r−g) − H/r`, where `H` is after-tax interest. | Formula error reproduced under the model’s financing assumptions. | Exact after F1–F2: O1 **+$33.42**; O2 **+$26.33**; O3 **+$26.33**; O4 **+$10.59**; weighted **+$23.29**. | **Yes** |
| F4 | Material | Calculation error | O5 | Model calls P1 generated owner cash a “separately received” common receipt. FICO has paid no cash dividend since May 2017 ([FY2025 10-K](https://www.sec.gov/Archives/edgar/data/814547/000081454725000030/fico-20250930.htm), Note 13). | Cash retained before a P2 restructuring remains in the estate. No actual common distribution was modeled, and common recovery was already zero. | Set O5 to zero. | Formula/mechanism error reproduced. | O5 **−$2.00**; weighted **−$0.10**. | **Yes** |
| F5 | Material | Assumption | O1–O4 | FY2025 corporate expense plus SBC was 16.99% of revenue; 9M26 was 15.67%. The October 8-K quantifies a 15% position reduction and $27m charge but no savings ([8-K](https://www.sec.gov/Archives/edgar/data/814547/000119312526415732/d127042d8k.htm), Item 2.05). | Model fades these costs to 9.0%–10.5% by P10. Some improvement is supported, but its magnitude and permanence are not. | Retain the base but test no improvement after P1. | **Unresolved**. | Sensitivity: O1 **−$51.33**; O2 **−$32.32**; O3 **−$28.44**; O4 **−$22.62**; weighted **−$33.19**. | No |
| F6 | Minor | Assumption | O1–O4 | Q3 cover shares of 21.597635m plus 0.033m dilution support 21.630635m. The ASR’s initial 1.055103m shares were approximately 80% of expected shares, but final settlement depends on VWAP and was not filed by the valuation date ([Q3 10-Q](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm), cover and Notes 7 and 10). | Confirmed shares may exceed the valuation-date count if additional ASR shares were delivered. | Retain confirmed shares; sensitize approximately 0.263776m additional shares. | Unresolved. | Estimate: O1 **+$8.45**; O2 **+$6.88**; O3 **+$3.70**; O4 **+$2.02**; weighted **+$5.25**. | No |
| F7 | Minor | Assumption | O1–O4 | Model supplies only an invested-capital scalar beginning at $1,281m, including an unexplained $15.076m pre-valuation addition. | It adds correctly but is not a balance sheet. Assets, liabilities and equity cannot be tested to balance; the original `ΔNI/ΔIC` check was tautological. | Roll operating accounts separately in the next rebuild. | Unresolved control weakness. | Cannot compute; corrected DCF does not use opening IC. | No |
| F8 | Minor | Assumption | O1–O4 | P1 applies annual growth to an estimated FY2026 segment base rather than showing the requested quarterly components. | Totals reconcile closely to guidance and run rate, but precise timing and June-to-valuation cash cannot be established before FY2026 actuals. | Retain with the limitation stated. | Unresolved. | Not computable. | No |

## Corrections and checks

### TTM baseline and hurdle

I re-read the FY2021–FY2025 annual reports and FY2026 Q2/Q3 filings. The TTM baseline reproduces exactly:

| Line | FY2025 (F) | 9M FY2026 (F) | 9M FY2025 (F) | TTM (D) |
|---|---:|---:|---:|---:|
| Revenue | 1,990.869 | 1,877.824 | 1,475.118 | **2,393.575** |
| Net income | 651.946 | 660.003 | 496.932 | **815.017** |
| D&A | 14.952 | 12.123 | 10.931 | **16.144** |
| Capex | 39.407 | 27.846 | 26.582 | **40.671** |
| Working-capital investment | 18.547 | 66.268 | 64.961 | **19.854** |

Working capital is the signed sum of A/R, prepaid/other assets, A/P, accrued compensation, other liabilities and deferred revenue.

```text
Owner cash = 815.017 + 16.144 − 40.671 − 19.854
           = 770.636

Owner-cash margin = 770.636 / 2,393.575
                  = 32.196%
```

Sources: [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/814547/000081454725000030/fico-20250930.htm), statements pp. 54–57; [Q3 FY2026 10-Q](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm), statements pp. 1–4. SBC remains expensed.

The hurdle is unchanged:

```text
10-year Treasury, 2026-10-29       4.98%
Damodaran adjusted-payout ERP      4.20%
r                                  9.18%
```

Sources: [U.S. Treasury, 2026-10-29 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran, 2026-10-01 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Probability recheck:

```text
0.29 + 0.24 + 0.18 + 0.24 + 0.05 = 1.000000000000
```

### Corrected owner-cash schedules

P1–P5 are unchanged. F1 changes P6–P10 reinvestment and owner cash; F3 changes terminal value only.

| ID | Owner cash P1–P10, USDm |
|---|---|
| O1 | 823.182; 945.438; 1,042.687; 1,140.799; 1,238.883; 1,221.794; 1,185.189; 1,127.233; 1,051.968; **955.854** |
| O2 | 788.718; 870.365; 929.226; 982.249; 1,031.936; 997.794; 958.924; 914.276; 865.795; **806.361** |
| O3 | 656.888; 621.403; 575.178; 544.046; 536.168; 494.294; 457.995; 418.148; 389.448; **354.717** |
| O4 | 615.681; 531.706; 425.323; 339.619; 294.235; 245.297; 219.764; 196.848; 179.370; **168.876** |
| O5 | No common receipt; recovery **0** |

| ID | Other reinvestment P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|
| O1 | 112.682 | 238.608 | 375.558 | 523.475 | **673.975** |
| O2 | 79.459 | 164.868 | 256.359 | 355.676 | **457.613** |
| O3 | 44.521 | 90.455 | 136.584 | 189.090 | **241.182** |
| O4 | 19.106 | 37.471 | 55.302 | 73.843 | **94.149** |

### Corrected terminal economics

| ID | P10 revenue | NOPAT | NI | D&A | Capex | WC | Other | Total reinvestment | Reinvest./NOPAT | Implied RONIC | P10 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4,378.164 | 1,928.505 | 1,691.123 | 30.647 | 65.672 | 26.269 | 673.975 | 735.269 | 38.1264% | **9.1800%** | 955.854 |
| O2 | 3,504.185 | 1,550.416 | 1,313.033 | 24.529 | 52.563 | 21.025 | 457.613 | 506.672 | 32.6797% | **9.1800%** | 806.361 |
| O3 | 3,082.976 | 879.527 | 642.144 | 30.830 | 55.494 | 21.581 | 241.182 | 287.427 | 32.6797% | **9.1800%** | 354.717 |
| O4 | 2,081.050 | 517.056 | 279.673 | 14.567 | 20.810 | 10.405 | 94.149 | 110.798 | 21.4286% | **7.0000%** | 168.876 |

Terminal after-tax interest is:

```text
H = 316.5103 × (1 − 0.25)
  = 237.382725
```

The corrected terminal formula is:

```text
TV10 = (OCF10 + 237.382725) × (1+g)/(r−g)
       − 237.382725/r
```

This holds debt and interest constant, consistent with zero net borrowing and sustainable refinancing.

### Period 1 and partition

FY2026 guidance was $2.53bn revenue and $850m GAAP NI ([Q3 earnings release](https://www.sec.gov/Archives/edgar/data/814547/000081454726000031/exhibit991erq32026.htm), “Outlook”). Q3 annualized revenue was $2,696.752m.

| ID | P1 revenue | vs guidance | vs Q3 run rate | Owner-cash margin | Capex | D&A | Tax | Result |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 2,741.1 | +8.3% | +1.6% | 30.0% | 43.9 | 17.8 | 24.5% | Held |
| O2 | 2,639.1 | +4.3% | −2.1% | 29.9% | 42.2 | 17.2 | 24.5% | Held |
| O3 | 2,515.3 | −0.6% | −6.7% | 26.1% | 40.2 | 16.3 | 24.5% | Held |
| O4 | 2,362.1 | −6.6% | −12.4% | 26.1% | 37.8 | 15.4 | 24.5% | Held; displacement explains the run-rate gap |

The $27m workforce cash cost remains in P1 because the 8-K says substantially all of it will result in future cash expenditures. Payments between October 1 and October 29 are undisclosed.

| ID | Capital break | Retained-score P6–P10 | Platform P6–P10 | Assignment |
|---|---:|---:|---:|---|
| O1 | 0 | 5/5, including P10 | 5/5, including P10 | O1 |
| O2 | 0 | 5/5, including P10 | 0/5 | O2 |
| O3 | 0 | 0/5 | 5/5, including P10 | O3 |
| O4 | 0 | 0/5 | 0/5 | O4 |
| O5 | 1 | Overridden | Overridden | O5 |

No pair overlaps. The capital-first test and two binary operating tests remain jointly exhaustive, so probabilities are unchanged.

Debt is counted once through interest and is not subtracted again. Face debt of $5.610bn, constant annual interest of $316.5103m, $98.444m excess cash, the $150m minimum operating balance and 21.630635m confirmed diluted shares remain unchanged.

## Source register

- U.S. SEC, Fair Isaac Corporation, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/814547/000081454725000030/fico-20250930.htm), filed 2025-11-07, accession 0000814547-25-000030; Items 1/1A, statements pp. 54–57, Notes 7, 9, 13 and 15.
- U.S. SEC, Fair Isaac Corporation, [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/814547/000162828024045719/fico-20240930.htm), filed 2024-11-06, accession 0001628280-24-045719; Items 1/1A, statements pp. 54–57 and notes.
- U.S. SEC, Fair Isaac Corporation, [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/814547/000081454723000022/fico-20230930.htm), filed 2023-11-08, accession 0000814547-23-000022; Items 1/1A, statements and segment note.
- U.S. SEC, Fair Isaac Corporation, [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/814547/000081454722000016/fico-20220930.htm), filed 2022-11-09, accession 0000814547-22-000016; Items 1/1A, MD&A and statements.
- U.S. SEC, Fair Isaac Corporation, [FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/814547/000081454721000019/fico-20210930.htm), filed 2021-11-10, accession 0000814547-21-000019; Items 1/1A, MD&A and statements.
- U.S. SEC, Fair Isaac Corporation, [Form 10-Q for 2026-06-30](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm), filed 2026-07-29, accession 0000814547-26-000030; cover, statements pp. 1–4, Notes 6–7 and 10–11, MD&A pp. 19–30.
- U.S. SEC/Fair Isaac, [Q3 FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/814547/000081454726000031/exhibit991erq32026.htm), 2026-07-29; “Outlook” and financial tables.
- U.S. SEC, Fair Isaac Corporation, [Form 8-K](https://www.sec.gov/Archives/edgar/data/814547/000119312526415732/d127042d8k.htm), filed 2026-10-06; Item 2.05.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 2026-10-29 row.
- Aswath Damodaran/NYU Stern, [Implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), 2026-10-01 adjusted-payout ERP.
- Fannie Mae, [Credit Score Models and Reports Initiative](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models), “VantageScore 4.0 Lender Expansion.”
- Rocket Mortgage, [VantageScore preferred-model announcement](https://www.rocketcompanies.com/press-release/rocket-mortgage-becomes-first-home-lender-to-use-vantagescore-as-its-preferred-scoring-model-on-all-eligible-loans/), 2026-09-28.
- United Wholesale Mortgage, [Best-score default announcement](https://www.uwm.com/press-release-october-6-2026), 2026-10-06.
- Experian, [$0.99 VantageScore announcement](https://www.experianplc.com/newsroom/press-releases/2026/experian-announces--0-99-pricing-for-vantagescore-4-0-to-acceler), 2026-03-09.
- Fair Isaac Corporation, [$10 Preferred Program announcement](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred), 2026-10-23.

All were retrieved 2026-10-29 20:43 CDT.

## Workings

The original values were independently reproduced from segment bases, growth, margins, corporate/SBC ratios, interest, tax and reinvestment. The Decimal test `100 × 1.10 × 1.10 = 121.00` passed, and discount factors were built by repeated multiplication.

| Outcome | Modeled value | Recomputed corrected value |
|---|---:|---:|
| O1 | $832.01 | **$684.34** |
| O2 | $624.84 | **$557.69** |
| O3 | $303.53 | **$299.96** |
| O4 | $168.97 | **$163.33** |
| O5 | $2.00 | **$0.00** |
| Probability-weighted | $486.53 | **$425.50** |

| ID | PV P1–P10 | PV terminal | Excess asset | Equity value | Per share | `r−100 bp` | `r+100 bp` |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 6,744.605 | 7,959.733 | 98.444 | 14,802.782 | **684.34** | 825.68 | 585.94 |
| O2 | 5,811.257 | 6,153.472 | 98.444 | 12,063.173 | **557.69** | 661.48 | 483.37 |
| O3 | 3,364.041 | 3,025.850 | 98.444 | 6,488.335 | **299.96** | 353.22 | 262.20 |
| O4 | 2,278.138 | 1,156.457 | 98.444 | 3,533.039 | **163.33** | 182.36 | 148.89 |
| O5 | 0 | 0 | 0 separately | 0 | **0.00** | 0 | 0 |

## Sensitivity

This joint sensitivity changes only findings not applied:

1. Corporate and SBC ratios remain at P1 levels through P10.
2. Diluted shares fall by approximately 0.263776m, as implied by the ASR’s 80% initial-delivery statement.

All applied corrections remain in place.

| Joint sensitivity | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| Per-share value | 640.83 | 531.85 | 274.87 | 142.45 | 0.00 | **397.15** |
| Change from corrected base | −43.51 | −25.84 | −25.09 | −20.88 | 0.00 | **−28.35** |

The expense-only weighted effect is −$33.19 and the ASR-only effect is +$5.25, but they are not additive: lower operating profit changes NOPAT-based reinvestment, while the share-count effect applies to the changed equity value.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual-engine renewal | 29% | **$684.34** |
| O2 | Score-funded plateau | 24% | **$557.69** |
| O3 | Software-led pivot | 18% | **$299.96** |
| O4 | Franchise contraction | 24% | **$163.33** |
| O5 | Capital restructuring | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$425.50** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| F1 — NOPAT terminal-reinvestment denominator | O1 | 29% → 29% | $832.01 → $814.76 |
| F1 — NOPAT terminal-reinvestment denominator | O2 | 24% → 24% | $624.84 → $606.55 |
| F1 — NOPAT terminal-reinvestment denominator | O3 | 18% → 18% | $303.53 → $273.63 |
| F1 — NOPAT terminal-reinvestment denominator | O4 | 24% → 24% | $168.97 → $152.74 |
| F1 — weighted | All | 100% → 100% | $486.53 → $467.87 |
| F2 — structural score moat rejected; terminal RONIC capped at `r` | O1 | 29% → 29% | $814.76 → $650.93 |
| F2 — structural score moat rejected; terminal RONIC capped at `r` | O2 | 24% → 24% | $606.55 → $531.36 |
| F2 — weighted | All | 100% → 100% | $467.87 → $402.31 |
| F3 — fixed-interest terminal stream | O1 | 29% → 29% | $650.93 → $684.34 |
| F3 — fixed-interest terminal stream | O2 | 24% → 24% | $531.36 → $557.69 |
| F3 — fixed-interest terminal stream | O3 | 18% → 18% | $273.63 → $299.96 |
| F3 — fixed-interest terminal stream | O4 | 24% → 24% | $152.74 → $163.33 |
| F3 — weighted | All | 100% → 100% | $402.31 → $425.60 |
| F4 — no pre-restructuring common receipt | O5 | 5% → 5% | $2.00 → $0.00 |
| F4 — weighted | All | 100% → 100% | $425.60 → **$425.50** |