# Caterpillar Inc. — Refute Stage

## Findings

The model’s probability-weighted value falls from **$389.08 to $360.84 per share**. Outcome definitions and probabilities remain unchanged.

The principal correction is an unsupported terminal-return assumption. O1–O4 require incremental returns on new capital of 24.91%–32.23%, but the evidence establishes only that Caterpillar has a substantial dealer network—not that it can sustain returns of that magnitude indefinitely. Requiring terminal incremental NOPAT return on new invested capital to equal the 9.27% hurdle reduces weighted value by **$28.24 per share**, an estimate.

A second calculation error exists in O5: retained P1 cash and opening excess cash cover P2–P3 operating shortfalls, so those shortfalls should not also be charged as fresh common-owner contributions. Correcting the unfloored value from negative $4.01 to $0.00 per share does not change reported O5 value because the equity floor already bound.

Amounts are USD millions except per-share values, percentages and ratios. “Fact” means reported; “derived” means reproduced from reported or stated model inputs; “judgment” identifies an analytical assumption. Calculations are in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CAT/CAT-20261109T192346Z-a60e/workings/04-refute-recompute.ps1:1).

## Evidence reviewed

All internet sources were retrieved on **2026-11-09 by 14:41 CST**.

- [SEC, Caterpillar Third-Quarter 2026 Results, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm), especially pp. 2–10 and supplemental statements pp. 15–25.
- [SEC, Caterpillar 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm), Item 1 pp. 6–7; financial statements pp. 58–63; Notes 14, 18 and 25.
- SEC Caterpillar Forms 10-K for [2024](https://www.sec.gov/Archives/edgar/data/18230/000001823025000008/cat-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/18230/000001823024000009/cat-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/18230/000001823023000011/cat-20221231.htm) and [2021](https://www.sec.gov/Archives/edgar/data/18230/000001823022000050/cat-20211231.htm), Consolidated Results, Cash Flow and segment notes.
- [SEC, Caterpillar September 2026 Form 10-Q filing detail](https://www.sec.gov/Archives/edgar/data/18230/000001823026000057/0000018230-26-000057-index.htm), filed November 4, 2026, and the corresponding statements and notes.
- [SEC, Caterpillar Financial Services September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/764764/000076476426000030/cfsc-20260930.htm), financial position p. 5, match-funding policy p. 16 and liquidity pp. 28–29.
- [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 6, 2026 row, 10-year column.
- [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.”
- [Caterpillar, 2022 Investor Presentation](https://investors.caterpillar.com/files/doc_presentations/2023/06/2022-Caterpillar-Investor-Presentation_.pdf), p. 7.
- [Komatsu, Global Locations](https://www.komatsu.jp/en/aboutus/locations), header and location summary.
- [SEC, Caterpillar EDGAR entity page](https://www.sec.gov/edgar/browse/?CIK=18230), latest-filings listing. No filing published after the November 9 valuation date was found by retrieval time.

## R1 — Terminal return exceeds the supportable moat economics

### What the model assumed

The model’s P10–P11 incremental NOPAT returns were:

| Outcome | P10 NOPAT | P11 NOPAT | Increase | Model P11 net investment | Incremental NOPAT/ investment |
|---|---:|---:|---:|---:|---:|
| O1 | 22,615.202 | 23,293.658 | 678.456 | 2,252.352 | 30.12% |
| O2 | 17,268.838 | 17,700.559 | 431.721 | 1,733.305 | 24.91% |
| O3 | 10,368.128 | 10,575.490 | 207.363 | 643.288 | 32.23% |
| O4 | 13,441.729 | 13,710.563 | 268.835 | 1,041.212 | 25.82% |

These were not arithmetic mistakes. They resulted from the capex, D&A, working-capital and finance-book assumptions.

### Moat challenge

Caterpillar’s dealer system remains a genuine **distribution and ecosystem control** advantage:

- The 2025 10-K reported 41 U.S. and 109 non-U.S. dealers serving 190 countries. Caterpillar’s 2022 presentation reported roughly 2,800 facilities and average dealer tenure of 52 years. These installed facilities, technicians, parts stocks and customer relationships take substantial time and capital to reproduce. **Sourced facts.**
- The benefit is retained parts, service and replacement demand and customer preference where equipment uptime matters. **Judgment supported by the installed network.**
- The structural classification therefore survives: the barrier can continue beyond P10.

The model nevertheless used the classification beyond the evidence:

- Dealer agreements are non-exclusive and generally terminable by either party on 90 days’ notice. Dealers provide pricing input and remain independently owned. **Facts, 2025 10-K, Item 1, pp. 6–7.**
- Komatsu reports 207 sales and service distributors in 152 countries, confirming that capable rivals have broad service systems even if Caterpillar’s geographic footprint may be denser. **Fact, Komatsu Global Locations.**
- Caterpillar does not disclose dealer ROIC, parts or service gross margins, attachment and renewal rates, customer retention, controlled price premiums or incremental capital required to support aftermarket growth.
- The research stage itself identified those missing measures as the evidence needed to quantify the network’s economics.

Thus, the network’s **existence and structural durability are confirmed**, but using it to justify perpetual 25%–32% incremental returns is not. This is a partly confirmed assumption finding, not a moat reclassification.

### Correction

The correction retains each terminal growth rate and all P1–P10 cash flows, but requires terminal incremental return on new capital to equal `r`:

\[
\text{Required P11 investment}
=
\frac{\text{NOPAT}_{11}-\text{NOPAT}_{10}}{r}
\]

Net borrowing remains `L × required investment`, so:

\[
\text{Corrected terminal owner cash}
=
\text{NI}_{11}-(1-L)\times\text{required investment}
\]

This is a labeled judgment: the evidence does not prove terminal return will equal 9.27%; it is the neutral competitive-return assumption when the claimed excess-return magnitude cannot be supported.

| Outcome | Required investment at 9.27% | Model terminal cash | Corrected terminal cash | Value before | Value after | Effect |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 7,318.835 | 21,024.551 | 17,764.920 | $514.94 | $468.31 | **−$46.63** |
| O2 | 4,657.184 | 15,882.950 | 14,001.810 | $391.26 | $366.33 | **−$24.93** |
| O3 | 2,236.921 | 9,686.642 | 8,661.344 | $246.91 | $234.26 | **−$12.65** |
| O4 | 2,900.049 | 12,617.007 | 11,421.084 | $285.90 | $271.15 | **−$14.76** |
| Weighted | — | — | — | $389.08 | $360.84 | **−$28.24** |

All effects are estimates because the terminal competitive-return replacement is a judgment.

The model’s separate P5-ratio sensitivities—$511.48, $392.61, $213.28 and $243.97—were reproduced. They test the fade path, but do not cure the unsupported terminal reinvestment productivity.

## R2 — O5 double-counted owner funding

The O5 operating bridge produces:

| Period | Owner cash |
|---|---:|
| P1 | 5,648.346 |
| P2 | (596.664) |
| P3 | (4,713.939) |

The model assumed no P1 distribution, yet separately discounted the P2–P3 deficits as new common-owner contributions. That treatment omits the retained P1 cash.

Opening excess assets plus the three cash flows equal:

\[
2,269+5,648.346-596.664-4,713.939
=
2,606.744
\]

Therefore the modeled operating shortfalls require no additional common contribution before the stipulated P3 default. The remaining cash does not become a common recovery because O5 expressly assumes a coercive restructuring or insolvency and zero common recovery.

The original method produced negative $1,843.831 million, or **negative $4.013613 per share**, before the equity floor. The consistent mechanism produces zero pre-default receipts, zero owner contribution and zero common recovery.

- Unfloored effect: **+$4.01 per O5 share, exact**.
- Reported O5 value effect after the equity floor: **+$0.00**.
- Weighted effect: **+$0.00**.

## R3 — Weigh-stage owner-cash margins were wrong

The contradiction is in the Weigh stage, not in the detailed cash-flow arithmetic. The independently rebuilt owner-cash margins are:

| Outcome | P1–P4 range | P5–P10 range | Earlier Weigh description |
|---|---:|---:|---|
| O1 | 10.95%–13.35% | 13.80%–14.23% | 7%–10%; then 11%–14% |
| O2 | 11.24%–12.77% | 12.92%–12.96% | 7%–9%; then 9%–11% |
| O3 | 10.52%–11.23% | 9.69%–11.44% | 0%–5% trough; 6%–9% recovery |
| O4 | 8.85%–11.04% | 10.42%–13.22% | 1%–5% trough; 8%–11% recovery |

The detailed bridges include working-capital release, matched Financial Products funding and policy-prescribed industrial net borrowing. Those conventions were not reflected adequately when the preliminary ranges were set.

The ranges are corrected in the outcome descriptions. Values do not change because the DCF already used the detailed bridges.

## R4 — The model misstated where SBC is expensed

The model stated that segment margins include SBC expense. Caterpillar’s 2025 10-K, Note 25, says stock-based compensation is **excluded from segment profit**. That source claim was wrong.

No valuation correction follows because the corporate-cost reconciliation captures the omitted segment-level items:

\[
2,143+1,831+622-2+264=4,858
\]

Q3 consolidated operating profit was $4,214, leaving a $644 reconciliation, or **3.1138% of revenue**, against the model’s opening corporate-cost rate of 3.10%. The schedule therefore effectively carries SBC and other reconciliation items in corporate cost, and SBC is not added back to owner cash.

The documentation is corrected to say: **segment profit excludes SBC; the consolidated corporate-cost/reconciliation forecast includes it.**

## Challenges not applied

### Cat Financial marginal funding

At September 30, Cat Financial had $35,971 of net finance receivables, $2,993 of operating-lease assets and $34,551 of debt. The model’s 88.6742% funded share is the debt-to-portfolio **stock ratio**. **Sourced facts and derived ratio.**

During 9M2026:

- Portfolio increased from $35,742 to $38,964, or $3,222.
- Debt increased from $32,617 to $34,551, or $1,934.
- Debt funded only **60.02%** of that period’s portfolio increase.

Cat Financial’s filing confirms a match-funding policy, but that policy aligns interest-rate profile and duration; it does not promise that 88.6742% of every incremental asset dollar will be debt-funded. The nine-month figure may reflect issuance timing, retained earnings or deliberate pre-funding, so it is insufficient to establish the forward marginal share for each outcome.

This remains an unresolved assumption. No alternative value is applied because the amount lenders would provide over each outcome cannot be established from the filing.

### Partition overlap

The O5 schedule also satisfies the O4 operating test in P2 and the O3 test in P3. This does not create classification overlap because the ordered partition assigns any qualifying default or coercive restructuring to O5 before testing O3 or O4.

Independent tests produced:

| Scheduled outcome | First default | First O3 pass | First O4 pass | O1 P5 | O1 P10 | Assigned outcome |
|---|---:|---:|---:|---:|---:|---|
| O1 | — | — | — | 1 | 1 | O1 |
| O2 | — | — | — | 0 | 0 | O2 residual |
| O3 | — | P4 | — | 0 | 0 | O3 |
| O4 | — | — | P3 | 0 | 0 | O4 |
| O5 | P3 | P3 | P2 | 0 | 0 | O5 by priority |

The five outcomes remain mutually exclusive and jointly exhaustive. No probability rationale was contradicted, so the 32%/37%/16%/14%/1% distribution is unchanged and sums to exactly 1.000000000000.

### Period 1 and post-quarter timing

The period-1 forecasts were reproduced:

| Outcome | Revenue | Versus translated FY26 guidance | Versus Q3 run rate | Operating margin | Capex versus run rate | D&A versus run rate |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 90,064 | +13.89% | +8.87% | 18.09% | +35.55% | +17.16% |
| O2 | 87,035 | +10.06% | +5.21% | 17.61% | +27.77% | +13.22% |
| O3 | 86,531 | +9.42% | +4.60% | 17.59% | +28.83% | +12.56% |
| O4 | 82,114 | +3.84% | −0.74% | 15.27% | −10.94% | +10.15% |
| O5 | 74,345 | −5.99% | −10.13% | 8.11% | −46.49% | +2.75% |

The translated $79,079 guidance amount applies to FY2026, while P1 runs through November 9, 2027. Consequently, it is not a like-for-like forecast error. O1–O3’s capex and D&A differences are consistent with the disclosed capacity program but remain judgments because no signed enterprise-wide P1 totals exist.

The September 30 balance sheet was not rolled through November 9, except for the disclosed Fabick acquisition adjustment. The effect of other October 1–November 9 cash generation, working capital and debt activity cannot be computed without a November 9 balance sheet. This limitation remains unapplied.

## Recomputed constants and baseline

- Security: Caterpillar Inc. $1 par common stock, NYSE: CAT.
- Valuation date: **2026-11-09**.
- `r = 4.86% + 4.41% = 9.27%`. Treasury’s latest published observation was November 6; Damodaran’s ERP observation was November 1. **Sourced facts and derived sum.**
- Diluted shares: **459.394174 million**. **Derived from latest shares outstanding plus the supported dilutive increment.**
- Excess assets: **$2,269**, retaining the earlier $5 billion minimum operating-cash judgment.
- Opening industrial invested capital: `$21,482 equity + $10,650 debt − $2,269 excess assets = $29,863`.
- `L = $10,650 / $29,863 = 35.6628603958%`.

### TTM baseline

The period is October 1, 2025 through September 30, 2026:

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 67,589 | 58,640 | 48,456 | **77,773** |
| Net income attributable to common | 8,884 | 9,429 | 6,482 | **11,831** |
| D&A | 2,262 | 1,826 | 1,664 | **2,424** |
| Ordinary capex | 2,821 | 2,012 | 1,923 | **2,910** |
| Leased-equipment capex | 1,465 | 1,214 | 1,021 | **1,658** |
| Total capex | 4,286 | 3,226 | 2,944 | **4,568** |
| Working-capital investment | 348 | 1,678 | 806 | **1,220** |

Each result is `FY2025 + 9M2026 − 9M2025`. **Derived from the cited 2025 10-K and Q3 2026 statements.**

### Owner-cash bridge

| Component | TTM |
|---|---:|
| Net income attributable to common | 11,831 |
| Plus D&A | 2,424 |
| Less total capex | (4,568) |
| Less working-capital investment | (1,220) |
| Less finance-receivable reinvestment | (1,613) |
| Less acquisitions and other identified investment | (914) |
| **Owner cash before borrowing** | **5,940** |
| Plus net borrowing | 4,022 |
| **Owner cash after borrowing** | **9,962** |

Net borrowing was independently re-added as:

- FY2025: `$11,105 debt proceeds − $8,081 repayments + $1,106 net short-term borrowing = $4,130`.
- 9M2026: `$10,490 − $7,495 − $748 = $2,247`.
- 9M2025: `$8,454 − $6,205 + $106 = $2,355`.
- TTM: `$4,130 + $2,247 − $2,355 = $4,022`.

SBC remains expensed and is not added back.

### Five-year history check

The original filings reproduce the prior reported history:

| Year | Revenue | Operating margin | D&A/revenue | Total capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 50,971 | 13.49% | 4.61% | 4.85% | 1.27% | 0.39% |
| 2022 | 59,427 | 13.30% | 3.73% | 4.37% | 3.03% | 0.32% |
| 2023 | 67,060 | 19.33% | 3.20% | 4.61% | (0.23%) | 0.31% |
| 2024 | 64,809 | 20.17% | 3.32% | 4.96% | 1.33% | 0.34% |
| 2025 | 67,589 | 16.50% | 3.35% | 6.34% | 0.51% | 0.36% |

The TTM one-off checks also held: $603 restructuring expense, $520 IEEPA recovery and $294 pension/OPEB remeasurement gain. No additional adjustment to the DCF was supported.

## Independent arithmetic checks

Each outcome was rebuilt from the stated segment growth, segment margins, corporate cost, interest, tax, D&A, capex, working capital, finance-book growth and borrowing assumptions without calling the model’s schedule or valuation functions.

- All modeled per-share values were reproduced to better than $0.000001.
- Each operating balance sheet rolled with a maximum residual of **$0.000000000**.
- Discounting uses repeated decimal multiplication at 9.27%.
- Terminal value is discounted from P11 through the P10 discount factor.
- The probability sum is exactly 1.000000000000.
- The Treasury and ERP inputs reproduce 9.27%; no rate correction is made.
- The diluted share count, excess-assets amount and opening `L` reproduce exactly.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | O1–O4 require 24.91%–32.23% terminal incremental NOPAT returns. The dealer network is installed and durable, but agreements are non-exclusive and 90-day terminable; rivals have broad networks; Caterpillar discloses no retention, service-margin, pricing-premium or dealer-ROIC evidence supporting those returns. Retain the structural moat classification but cap terminal incremental return at `r`. | Partly confirmed | Yes | **Estimate:** O1 −$46.63; O2 −$24.93; O3 −$12.65; O4 −$14.76; weighted **−$28.24** |
| R2 | Calculation error | O5 retained P1 cash plus opening excess assets covers P2–P3 shortfalls. The model both retained that cash and charged later deficits as new common contributions. Use no pre-default distribution, no contribution and zero common recovery. | Confirmed | Yes | O5 reported **+$0.00**; weighted **+$0.00**; exact unfloored effect **+$4.01** |
| R3 | Assumption | Weigh-stage owner-cash margin bands conflict with the reproduced owner-cash bridges. The detailed model is the correct side of the contradiction; revise the outcome descriptions to the derived P1–P10 ranges. | Confirmed | Yes | O1–O4 **$0.00**; weighted **$0.00** |
| R4 | Outside discrepancy | The model said segment margins include SBC, while Caterpillar Note 25 says segment profit excludes SBC. Q3’s $644 corporate reconciliation equals 3.1138% of revenue versus the modeled 3.10% corporate-cost rate, so the cost is captured there. Correct the documentation. | Confirmed | Yes | All outcomes **$0.00**; weighted **$0.00** |
| R5 | Assumption | O5’s schedule also satisfies O4 and O3 operating tests, but the explicit priority rule assigns any qualifying default path to O5 first. The apparent overlap therefore does not survive the partition rule. | Rejected | No | All outcomes **$0.00**; weighted **$0.00** |
| R6 | Assumption | The 88.6742% Financial Products funded share is a stock ratio; 9M2026 debt funded 60.02% of portfolio growth. The filing does not establish the forward marginal share, while issuance timing prevents treating the nine-month result as permanent. | Unresolved | No | Cannot compute without evidence of the marginal funding lenders would provide in each outcome |
| R7 | Assumption | The September 30 operating balance sheet omits undisclosed October 1–November 9 cash generation and balance changes, except the Fabick adjustment. | Unresolved | No | Cannot compute without a valuation-date balance sheet |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Power Platform | $514.94 | $514.94 |
| O2 Diversified Conversion | $391.26 | $391.26 |
| O3 Capacity Overhang | $246.91 | $246.91 |
| O4 Industrial Retrenchment | $285.90 | $285.90 |
| O5 Financial Distress | $0.00 | $0.00 |
| **Probability-weighted** | **$389.08** | **$389.08** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 32% | **$468.31** |
| O2 | Diversified Conversion | 37% | **$366.33** |
| O3 | Capacity Overhang | 16% | **$234.26** |
| O4 | Industrial Retrenchment | 14% | **$271.15** |
| O5 | Financial Distress | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$360.84** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 32% → 32% | $514.94 → **$468.31** |
| R1 | O2 | 37% → 37% | $391.26 → **$366.33** |
| R1 | O3 | 16% → 16% | $246.91 → **$234.26** |
| R1 | O4 | 14% → 14% | $285.90 → **$271.15** |
| R1 | Weighted | 100% → 100% | $389.08 → **$360.84** |
| R2 | O5 | 1% → 1% | $0.00 → **$0.00** |
| R3 | O1–O4 | Unchanged | Corrected operating-path margins; values unchanged |
| R4 | O1–O5 | Unchanged | Corrected SBC description; values unchanged |