# Alibaba Group Holding Limited — Refute

## Findings

The primary model survives independent recomputation. All five outcome values and the probability-weighted value reproduce to the cent. I found one applied calculation error, confined to the reported terminal-fade sensitivity; it does not change the primary valuations, outcomes, or probabilities.

1. **R1 — The “year-5 ratios held” sensitivity was calculated incorrectly.** The model replaced only the terminal-year ratios with year-5 ratios, although its stated test was to prevent the years 6–10 fade. Holding year-5 operating-margin, D&A, capex and working-capital ratios throughout periods 6–10 and the terminal year changes the sensitivity’s weighted value from **US$160.12 to US$157.12/ADS**. The primary value remains **US$168.57/ADS**.

2. **R2 — D&A remains an inseparable proxy.** The FY2026 RMB47,118 million input combines RMB37,067 million of depreciation, property/equipment impairment and land-use-right lease cost with RMB10,051 million of intangible amortization. Alibaba does not disclose a pure depreciation-and-amortization split. The model’s 5%–8% forecast ratios therefore cannot be fully verified or corrected without inventing a split. [Alibaba FY2026 Form 20-F, cash-flow statement F-13 and Note 29](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

3. **R3 — RMB457,417 million of investments is not proven to be immediately distributable excess capital.** RMB254,210 million of non-treasury investments and RMB203,207 million of equity-method investments were added at carrying value. Most equity-method investments are not publicly traded, RMB55,550 million of their accumulated earnings was undistributed at March 2026, and some private investments use cost less impairment rather than current fair value. The carrying amounts are sourced assets, but liquidity, disposal taxes, restrictions and realizable values are missing. Excluding the entire disputed amount would reduce every value by **US$27.24/ADS**, but that is a conservative bound, not a supported correction. [Form 20-F, Notes 11 and 14, particularly F-54 and F-59](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).

4. **R4 — The valuation-date operating balance sheet necessarily omits unreported July 1–November 14 activity.** June balances were carried to November except for the August equity placement. Those pre-valuation cash flows should affect the opening balance sheet even though they are not future DCF receipts. The September results were not available by the valuation date and were scheduled for November 19, so their amount and direction cannot be sourced or corrected. [Alibaba, September-quarter reporting schedule, paragraphs 1–3](https://www.alibabagroup.com/en-US/document-2054756418245885952).

5. **R5 — Earlier stages omitted Alibaba’s June 2026 designation under the U.S. Section 1260H Chinese Military Companies list.** The designation is confirmed by the Department of Defense. Alibaba’s Form 6-K states that the present direct restriction concerns U.S. Defense Department procurement, that Alibaba has no relevant military-procurement business, and that the designation does not itself impose broader export controls, sanctions or securities restrictions. I have added it as a regulatory condition within O1/O4, but there is no sourced basis for changing probabilities or values. [Department of Defense/Federal Register notice, Alibaba entry](https://www.federalregister.gov/d/2026-11571); [Alibaba June 9, 2026 Form 6-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000110465926071542/tm2617210d1_ex99-1.htm).

No filing, release or other evidence published after the November 14 valuation date was available at the cutoff. Alibaba had explicitly scheduled its next financial release for November 19.

Unless otherwise indicated, figures below are derived amounts. Probabilities remain disclosed judgments.

## Corrections

### Corrected fade sensitivity

The corrected test retains the original segment-growth paths but holds the year-5 operating-margin, D&A, capex and working-capital ratios through periods 6–10 and the terminal year.

| Outcome | Previously reported | Correct sensitivity | Change |
|---|---:|---:|---:|
| O1 | $261.49 | **$251.19** | **$(10.30)** |
| O2 | 167.93 | **166.34** | **(1.59)** |
| O3 | 120.51 | **118.46** | **(2.05)** |
| O4 | 84.27 | **87.63** | **+3.36** |
| O5 | 63.31 | **64.25** | **+0.94** |
| Probability-weighted | $160.12 | **$157.12** | **$(3.00)** |

A separate, more severe fade test held both year-5 segment growth and year-5 operating ratios through period 10, followed by 3% terminal growth. It produced O1–O5 values of **$357.33, $185.22, $147.16, $86.47 and $66.25**, respectively, and a weighted sensitivity of **$195.64**. This confirms that the modeled post-year-5 growth fade is materially conservative; it is not a replacement valuation.

## Independent recomputation

Calculations are reproduced in [04-refute-baba-audit.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261115T041737Z-cdac/workings/04-refute-baba-audit.ps1). The script begins with the required decimal test, `2 + 3 = 5`, and uses repeated decimal multiplication for discount factors.

### TTM baseline

| Line | FY2026 | June 2026 | June 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,023,670 | 268,953 | 247,652 | **1,044,971** |
| Net income attributable to ordinary shareholders | 105,904 | 10,537 | 43,116 | **73,325** |
| D&A proxy | 47,118 | 12,479 | 7,698 | **51,899** |
| Capex | 126,937 | 67,678 | 38,676 | **155,939** |
| Cash from operations | 76,213 | 22,945 | 20,672 | **78,486** |
| SBC expense | 14,821 | 3,304 | 3,545 | **14,580** |

The partial policy bridge remains:

`73,325 + 51,899 − 155,939 = RMB(30,715)m`

TTM working-capital investment and net borrowing remain unestablishable because the June release does not provide the required prior- and current-quarter components. [June-quarter 2026 Form 6-K, Exhibit 99.1, pp. 11–21](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm).

### Rate, ownership and capital

- Treasury 10-year par yield: **5.15%**, November 13, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Implied U.S. ERP: **4.41%**, November 1, 2026, trailing-12-month adjusted payout. [Aswath Damodaran, ERP homepage, November 1 banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Recomputed hurdle: `0.0515 + 0.0441 = 0.0956`, or **9.56%**.
- Terminal growth: **3.00%**.
- Diluted denominator: `(19,901,959,514 issued + 219,688,069 options/RSUs) / 8 = 2,515.205947875m ADSs`. The October monthly return confirms the issued shares and outstanding awards; convertible shares remain excluded while their debt remains included. [HKEX October 2026 Monthly Return, pp. 2–6](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501539.pdf).
- Excess assets: **RMB781,922m**, subject to R3.
- Opening debt: **RMB266,530m**.
- Opening operating invested capital: **RMB601,999.65m**.
- Recomputed `L = 266,530 / 601,999.65 = 44.2741%`.
- FX: **RMB6.6760/US$**, November 6 observation from the November 9 H.10 release. [Federal Reserve H.10](https://www.federalreserve.gov/releases/h10/Current/default.htm).

The decimal discount factors independently reproduce from 1.0956 in period 1 to **2.4918404750976889742838800059** in period 10.

### Period 1

Latest-quarter annualized anchors were revenue RMB1,075,812m, normalized operating margin 8.81%, capex RMB270,712m and D&A proxy RMB49,916m.

| Outcome | P1 revenue | Versus run rate | Margin | Capex | D&A proxy | Quarterly-component timing difference | P1 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,249,014 | +16.10% | 10.0% | 224,823 | 74,941 | +0.15% | **(3,816)** |
| O2 | 1,186,099 | +10.25% | 9.0% | 154,193 | 65,235 | +0.06% | **14,518** |
| O3 | 1,216,044 | +13.03% | 7.5% | 218,888 | 72,963 | +0.11% | **(31,009)** |
| O4 | 1,135,119 | +5.51% | 5.0% | 181,619 | 68,107 | +0.01% | **(35,750)** |
| O5 | 1,081,165 | +0.50% | 3.0% | 129,740 | 59,464 | +0.06% | **(21,139)** |

The valuation interval contains exactly four quarter-equivalents centered one year after the June base. Independently compounding each segment quarterly changed P1 revenue by only 0.01%–0.15%; the annual-driver shortcut is therefore not a material timing error.

P1 bridges independently reproduced as follows:

| Outcome | NI common | + D&A proxy | − Capex | − WC investment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 90,147 | 74,941 | (224,823) | (18,735) | 74,654 | **(3,816)** |
| O2 | 75,988 | 65,235 | (154,193) | (21,350) | 48,838 | **14,518** |
| O3 | 63,862 | 72,963 | (218,888) | (24,321) | 75,375 | **(31,009)** |
| O4 | 36,993 | 68,107 | (181,619) | (17,027) | 57,795 | **(35,750)** |
| O5 | 18,023 | 59,464 | (129,740) | — | 31,114 | **(21,139)** |

### Terminal and valuation audit

| Outcome | PV periods 1–10 | Terminal OCF | Terminal value at P10 | PV terminal | Excess assets | Recomputed value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,320,179 | 449,485 | 6,851,898 | 2,749,734 | 781,922 | **$288.95** |
| O2 | 789,105 | 218,074 | 3,324,300 | 1,334,074 | 781,922 | **$173.01** |
| O3 | 411,242 | 147,277 | 2,245,082 | 900,974 | 781,922 | **$124.71** |
| O4 | 191,186 | 58,577 | 892,940 | 358,346 | 781,922 | **$79.29** |
| O5 | 75,093 | 27,746 | 422,957 | 169,737 | 781,922 | **$61.15** |

Terminal owner-cash bridges:

| Outcome | NI common | + D&A proxy | − Capex | − WC investment | + Net borrowing | Terminal OCF |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 489,157 | 213,577 | (249,173) | (35,596) | 31,520 | **449,485** |
| O2 | 255,396 | 111,623 | (145,109) | (33,487) | 29,652 | **218,074** |
| O3 | 254,500 | 177,610 | (325,619) | (44,403) | 85,188 | **147,277** |
| O4 | 88,434 | 107,159 | (145,430) | (15,308) | 23,722 | **58,577** |
| O5 | 57,399 | 76,017 | (106,424) | (22,805) | 23,559 | **27,746** |

Every owner-cash bridge, debt roll-forward and invested-capital roll-forward balances within RMB0.000000001m.

### Growth, reinvestment and moats

| Outcome | Terminal reinvestment rate | `g / reinvestment` RONIC | Balance-sheet RONIC | Total ROIC | Commerce + cloud share of P10 gross segment revenue |
|---|---:|---:|---:|---:|---:|
| O1 | 13.86% | **21.64%** | **21.01%** | 32.59% | 92.00% |
| O2 | 24.34% | **12.32%** | **11.97%** | 21.67% | 91.43% |
| O3 | 66.67% | 4.50% | 4.37% | 13.15% | 91.12% |
| O4 | 52.79% | 5.68% | 5.52% | 12.08% | 91.14% |
| O5 | 74.79% | 4.01% | 3.89% | 8.04% | 90.68% |

Only O1 and O2 assume incremental returns above `r`. Their terminal economics principally sit in the two segments to which the earlier analysis assigned moats:

- Taobao/Tmall’s existing two-sided network produces lower traffic-acquisition costs; Alibaba describes the consumer-to-merchant loop and cost benefit explicitly. Its erosion channels remain multihoming, subsidies, social-commerce substitution, regulation and liquidity migration. [Form 20-F, Item 5, “Operating Leverage of Our Business Model,” p. 125](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm).
- Cloud switching costs remain outcome-dependent because Alibaba discloses no churn, retention or net-revenue-retention data. O1/O2 assume that already-integrated workloads remain costly to migrate; O4 represents displacement, repricing or underutilization.

I found no sourced basis to reclassify these moats. O3–O5 assign incremental returns below `r`, so their terminal values do not depend on a moat sustaining excess returns.

The five outcomes remain mutually exclusive under the existing decision order: commerce-network erosion first, then viable-commerce/cloud-overbuild, then utilized but cash-absorbing investment, then high-return AI, with disciplined core as the residual path. Probabilities still sum exactly to 1.00.

All primary sources and the outside-news check were retrieved or re-opened on **2026-11-14 at approximately 23:27 CST**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model claimed to hold P5 operating ratios through the fade but changed only the terminal-year ratios. Recalculation holds P5 margin, D&A, capex and WC ratios in P6–P10 and terminal. | **Confirmed** | **Yes** | Primary O1–O5 and weighted value: **$0.00**. Corrected sensitivity effects: O1 **−$10.30**, O2 **−$1.59**, O3 **−$2.05**, O4 **+$3.36**, O5 **+$0.94**; weighted **−$3.00**. |
| **R2** | Assumption | The reported D&A proxy combines depreciation, PPE impairment, land-use lease cost and amortization. The filing provides no pure recurring D&A split, so forecast reinvestment and owner cash cannot be fully verified. | **Confirmed** | **No** | O1–O5 and weighted: **cannot be computed** because the filing does not disclose the required component split. |
| **R3** | Assumption | RMB457,417m of non-treasury and equity-method investments enters excess assets at carrying value despite missing asset-level liquidity, taxes, remittance restrictions and realizable values. Carrying amounts are sourced, but immediate distributability is not. | **Partly confirmed** | **No** | O1–O5 and weighted: **−$27.24/ADS bound** if the entire disputed amount were excluded; actual effect cannot be established. |
| **R4** | Assumption | June operating balances were carried to November except for the placement; unreported July 1–November 14 operating cash flows therefore do not update the opening balance sheet. September results were unavailable at the valuation date. | **Confirmed** | **No** | O1–O5 and weighted: **cannot be computed**; both amount and direction require the unpublished September statements and subsequent cash-flow detail. |
| **R5** | Outside discrepancy | Research and Weigh omitted Alibaba’s June 2026 Section 1260H designation. DoD confirms the designation; Alibaba states that its current direct effect is DoD procurement and that it has no relevant procurement business. Add as an O1/O4 regulatory condition, not a new outcome. | **Confirmed** | **Yes, narrative condition only** | O1, O4 and weighted: **no numerical effect applied; cannot be computed** from disclosed revenue because no affected revenue amount is reported. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — AI Flywheel | $288.95 | **$288.95** |
| O2 — Disciplined Core | 173.01 | **173.01** |
| O3 — Investment Treadmill | 124.71 | **124.71** |
| O4 — Cloud Overbuild | 79.29 | **79.29** |
| O5 — Commerce Erosion | 61.15 | **61.15** |
| **Probability-weighted** | **$168.57** | **$168.57** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Flywheel | 0.24 | **US$288.95/ADS** |
| O2 | Disciplined Core | 0.31 | **US$173.01/ADS** |
| O3 | Investment Treadmill | 0.25 | **US$124.71/ADS** |
| O4 | Cloud Overbuild | 0.12 | **US$79.29/ADS** |
| O5 | Commerce Erosion | 0.08 | **US$61.15/ADS** |
| **Probability-weighted scenario value** |  | **1.00** | **US$168.57/ADS** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| **R1** | O1–O5 | **Unchanged: 0.24 / 0.31 / 0.25 / 0.12 / 0.08** | **Primary values unchanged: $288.95 / $173.01 / $124.71 / $79.29 / $61.15**; corrected weighted fade sensitivity **$160.12 → $157.12** |
| **R5** | O1, O4 | **0.24 → 0.24; 0.12 → 0.12** | **$288.95 → $288.95; $79.29 → $79.29**; Section 1260H status added as a regulatory condition |