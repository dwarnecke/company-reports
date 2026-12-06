# BRK.B compare

Valuation date: **2026-10-27**. Dollars are millions except per-share amounts. **S** = sourced fact, **D** = derived amount, **J** = judgment. Sources were retrieved **2026-10-27 at 22:10 CDT**.

The corrected probability-weighted value remains **$369.47 per Class B share**. No outside disagreement supports changing an outcome, probability, owner-cash schedule, or value.

One zero-value classification correction is applied: Berkshire’s completed $600m Bending Spoons IPO investment moves $600m from provisional excess cash into a separately identified investment at cost. The additional $330m placement remained subject to closing and is not booked.

## Principal findings

Morningstar’s current **$510** fair value is **$140.53** above this run. Its disclosed conventions explain only portions of that gap:

- Changing `r` from 9.19% to 9.00% adds **$7.16**.
- Mechanically applying a 15% tax rate throughout adds **$20.87**.
- Using Morningstar’s stale April-2025 implied share count subtracts **$8.82**.
- Forcing terminal RONIC to equal `r` at P10 subtracts **$22.63**.

These are one-change diagnostics, not corrections and not additive. Morningstar’s current segment SOTP schedules, investment-portfolio marks, and Stage II fade are unavailable, so the remaining gap cannot be reproduced.

The current period-1 consensus presents no material earnings contradiction. After adding back excess-cash income solely to match consensus operating EPS:

| Period and matching basis | Revenue: model | Revenue: outside | Net income: model | Net income: outside | EPS: model | EPS: outside |
|---|---:|---:|---:|---:|---:|---:|
| P1, 2026-10-27 to 2027-10-27 | $394.016bn | $407.886bn | $47.014bn | $46.813bn | $21.962 | $21.868 |
| P2 published portion through 2028-06-30 | $275.633bn | $282.103bn | $31.397bn | $32.495bn | $14.666 | $15.179 |
| P1, stale Morningstar forecast rebased | n/a | n/a | $47.014bn | $45.108bn | $21.962 | $20.220 |
| P2, stale Morningstar forecast rebased | n/a | n/a | $46.401bn | $50.036bn | $21.676 | $22.127 |

P1 consensus uses `65/92` of Q4 2026, Q1-Q3 2027, and `27/92` of Q4 2027. Public P2 estimates omit Q3 2028 and part of Q4 2028, preventing a complete comparison. Consensus coverage is only one or two analysts.

The model excludes **$8,856.281m** of annualized after-tax excess-cash income because that cash is separately added to value. It is restored only for this earnings comparison.

Sources: [StockAnalysis financial forecast and EPS tables, lines 135-223](https://stockanalysis.com/stocks/brk.b/forecast/); [Backpack quarterly estimates, lines 35-49](https://backpack.exchange/stocks/BRK.B/earnings/estimates); [Morningstar 2025 report, p. 17](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0000063T_20250424_RT.pdf).

The primary filing gives no consolidated earnings guidance. It reports a **19.0% H1 2026 effective tax rate**, supporting the model’s 20%-21% path more strongly than a mechanical 15% assumption. [Berkshire Q2 2026 10-Q, line 1161](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

## Source coverage

- **Primary:** Berkshire filings and 13F, Kraft Heinz prospectus, and Bending Spoons’ issuer announcement. These control factual findings.
- **Independent research:** Morningstar’s current notes and accessible 2025 full report. Its current detailed model is unavailable.
- **Sell-side:** UBS’s October 2026 report is inaccessible except through brief secondary summaries. Its target is excluded.
- **Aggregators:** StockAnalysis/S&P Global and Backpack supply low-coverage consensus estimates.
- **Trade press and forums:** Used only as topic leads. No AI valuation or unverified claim enters the model.

The inaccessible current Morningstar workbook and sell-side models remain coverage gaps.

## Partition recheck

The new allocation topics do not create overlap or omit a future:

1. O1 remains first and absorbs bankruptcy, seizure, default, or court restructuring.
2. Sustained insurance damage goes to O2; regulatory-compact failure to O3; causal rail displacement to O4.
3. Controlled operating deployment goes to O5 below the hurdle and O6 above it, subject to their remaining tests.
4. Public equities—including Alphabet, Delta, Lennar, and Bending Spoons—do not count toward O5/O6 operating deployment. They affect O1 only if a realized capital or liquidity event fires that test.
5. A selective Kraft Heinz sale remains an asset-mix condition in O5/O7 unless it causes an earlier test.
6. O7 remains the residual, including equality and missing-test data.

The priority conditions still exclude every outcome pair, and probabilities sum to **1.0000000000**.

The complete Decimal reproduction is in [compare_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BRK-B-20261028T021547Z-e946/compare_calc.ps1). The known-value test was `100 / 1.10 = 90.909090909091`.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied or not |
|---|---|---|---|---:|---|
| Morningstar, 2026-10-16 (independent research) | Current FVE **$510** and narrow moat versus **$369.47** | **Unresolved as a method bridge; reject as a correction.** An outside value is not evidence for a model input. | Morningstar retains $510 after Bending Spoons. Its current detailed schedules are unpublished. [Oct. 16 note](https://www.morningstar.com/stocks/berkshire-hathaway-abel-pushes-into-new-territory-bending-spoons-investment); [Mar. 6 method note](https://www.morningstar.com/stocks/after-earnings-is-berkshire-hathaway-stock-buy-sell-or-fairly-valued-8). | Outside-minus-run **+$140.53** (D) | No |
| Morningstar current method | 9.00% equity rate versus policy `r=9.19%` | **Reject.** Policy requires the current Treasury yield plus Damodaran ERP. | Morningstar Mar. 6 Fair Value section. | Changing only `r` adds **$7.16** (D) | No; diagnostic |
| Morningstar current method | “At least” 15% CAMT versus modeled 20%-21% | **Reject.** Fifteen percent is a floor, not a published effective-tax forecast; Berkshire reported 19.0% H1. | Morningstar Mar. 6; [Berkshire Q2 10-Q, line 1161](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Mechanical 15% adds **$20.87** (D) | No; diagnostic |
| Morningstar methodology, 2025 report | Stage III RONIC equals cost of capital; run terminal RONIC is 12.31%-17.23% | **Reject as a direct correction.** Morningstar first applies an undisclosed moat-dependent Stage II fade. | Morningstar report pp. 22-23, lines 1982-2012; Berkshire moat discussion p. 7. [Report](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0000063T_20250424_RT.pdf). | Forcing RONIC=`r` at P10 reduces value **$22.63** (D) | No; diagnostic |
| Morningstar 2025 report | Implied FY2026 diluted count **2,193.036m** B-equivalent versus **2,140.710m** | **Reject.** The outside count is a stale forecast; the run uses the latest filing. | Morningstar p. 17 adjusted NI/EPS; Berkshire Q2 cover dated 2026-07-29. | Old count reduces value **$8.82** (D) | No; diagnostic |
| S&P/Backpack aggregators | P1 consensus revenue is 3.40% above model; NI/EPS are 0.43% below model | **Unresolved.** Revenue mix and quarterly adjustment definitions are not disclosed, and Berkshire gives no consolidated forecast. | Time-aligned calculations above. | Model-minus-consensus **+$0.093 EPS**; valuation effect not established | No |
| Backpack aggregator | Published P2 portion has model NI/EPS 3.38% below consensus | **Unresolved.** Two required period components are unavailable. | Backpack lines 43-49. | **-$0.513 EPS** over published portion; valuation effect not established | No |
| Bending Spoons announcement (primary) | June-date cash roll omitted a completed $600m July IPO investment; further $330m remained conditional | **Adopt completed cost-basis reclassification; leave conditional placement unbooked.** | [Bending Spoons announcement, lines 4-13](https://investors.bendingspoons.com/newsroom/berkshire-hathaway-invests-further-in-bending-spoons). | Excess cash **-$0.28** and investment **+$0.28**; net **$0.00** (D) | **Applied to classification** |
| Morningstar portfolio treatment versus Refute F2 | Morningstar updates the investment portfolio; the run’s operating-cash reserve remains unresolved | **Unresolved.** Outside research supplies neither a distributable-cash reserve nor current portfolio schedule. | After reclassification, provisional excess assets remain $322.430bn: $321.830bn cash plus $0.600bn Bending Spoons. [Berkshire Q2 10-Q, lines 2217-2224](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Refute maximum downside bound remains **-$149.11 weighted**, not an estimate | No |
| UBS October 2026 (sell-side; report inaccessible) | Secondary summaries emphasize operating improvement and accretive deployment | **Unresolved coverage gap.** Primary filings confirm current improvement and deployment, not future returns. | [Secondary summary, lines 240-247](https://www.kiplinger.com/investing/stocks/markets-pull-back-for-incoming-inflation-data-stock-market-today); [Q2 10-Q](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Not computable | No |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Cash deployment, acquisitions, and buybacks | O5, O6, O7; O1 on liquidity fracture | **Already weighed.** Berkshire reports $4.8bn H1 repurchases, $9.4bn OxyChem, $6.8bn Taylor, and $359.2bn cash/T-bills. [Q2 10-Q, lines 2217-2224 and 2299-2317](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Realized deployment returns distinguish O5 from O6. Buybacks do not alter the constant-share DCF. |
| Alphabet, Delta, and Lennar public equities | O7; O1 on capital fracture | **Named details were missing; umbrella topic already weighed.** June 13F reports $37.764bn Alphabet, $5.369bn Delta, and $1.213bn Lennar (D). [Berkshire 13F](https://www.sec.gov/Archives/edgar/data/1067983/000119312526352200/0001193125-26-352200.txt), Alphabet lines 313-395, Delta 1112-1126, Lennar 1231-1279. | Excluded from O5/O6 controlled operating deployment. Dividends enter investment income; marks remain asset conditions. |
| Bending Spoons | O7; O1 on capital fracture | **Absent previously.** Berkshire invested $600m at the IPO and announced a conditional $330m placement. [Issuer announcement](https://investors.bendingspoons.com/newsroom/berkshire-hathaway-invests-further-in-bending-spoons). | Completed purchase reclassified at cost with **$0** value effect; conditional amount unbooked. |
| Insurance pricing, GEICO retention, and investment income | O2, O6, O7 | **Already weighed.** Berkshire reports profitable H1 underwriting, negative float cost, and $177.5bn float. [Q2 10-Q, lines 1672-1683 and 1834-1845](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Sustained combined-ratio, float, and capital failure moves O2; temporary normalization remains O6/O7. |
| BNSF improvement, rival merger, and truck substitution | O4, O6, O7 | **Already weighed.** Primary H1 data show higher revenue and efficiency but no multi-year target. [Q2 10-Q, BNSF MD&A](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Only causal three-period displacement fires O4. |
| BHE wildfire, regulatory recovery, and capex | O3, O6, O7 | **Already weighed.** Filed wildfire exposure and investment recovery remain conditional. | Disallowance/nonpositive cash plus the partition threshold fires O3. |
| OxyChem, Taylor Morrison, Lennar, and housing cyclicality | O5, O6, O7 | **Already weighed; Lennar named detail added.** Taylor closed for $6.8bn on 2026-07-24. [Q2 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). | Controlled-business returns drive O5/O6; listed Lennar remains an investment asset. |
| Kraft Heinz possible exit | O5/O7 asset-mix condition; O1 on fracture | **Missing as a named prospective topic, but no completed sale.** Registration covered up to 325.442m shares; June 13F still reports 325.635m. [Kraft Heinz prospectus](https://www.sec.gov/Archives/edgar/data/1637459/000110465926005089/tm263595-1_424b7.htm); [Berkshire 13F, lines 1146-1159](https://www.sec.gov/Archives/edgar/data/1067983/000119312526352200/0001193125-26-352200.txt). | A sale exchanges an investment for cash, less tax and friction; it is not a standalone operating outcome. |
| Abel/Howard Buffett succession | O5, O6, O7 | **Already weighed.** Announced roles establish authority, not future returns. | Enters only through observed operating and deployment results. |
| Cyber, catastrophe, macro, and war | First outcome test caused; otherwise O7 | **Already weighed.** Cross-cutting conditions, not standalone outcomes. | O1 on default/seizure, O2 on sustained float damage, O3/O4 on their tests, otherwise O5-O7. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar current FVE | Outside $510 less run $369.47478345 | **+$140.53** gap; diagnostic only | Current SOTP schedules and portfolio marks |
| Morningstar equity rate | `r` 9.19% → 9.00%; cash flows unchanged | **+$7.16** | n/a |
| Morningstar minimum-tax statement | Every modeled tax rate mechanically set to 15%; EBT unchanged | **+$20.87** | Actual Morningstar effective-tax path |
| Morningstar Stage III | P10 reinvestment = `g × NOPAT / r`; terminal owner cash = `NI − reinvestment` | **−$22.63** | Current Stage II length and fade path |
| Morningstar 2025 denominator | 2,140.710161m → 2,193.035913m B-equivalent shares | **−$8.82** | Current Morningstar diluted count |
| Morningstar explicit horizon | Ten-year run versus Stage I of five to ten years | n/a | Segment-specific horizon and Stage II cash flows |
| Morningstar SOTP | Group owner-cash DCF → separately valued operating components and portfolio | n/a | Current component forecasts and adjustments |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital fracture | 1% | $0.00 |
| O2 | Insurance erosion | 9% | $306.50 |
| O3 | Utility compact break | 7% | $354.53 |
| O4 | Rail displacement | 5% | $352.64 |
| O5 | Deployment drag | 13% | $317.41 |
| O6 | Productive renewal | 24% | $421.62 |
| O7 | Disciplined continuity | 41% | $382.90 |
| **Probability-weighted scenario value** |  | **100%** | **$369.47** |

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Reclassify completed $600m Bending Spoons IPO purchase from provisional excess cash to separately identified investment at cost; leave conditional $330m unbooked | O1-O7 | **Unchanged** | **$369.47 → $369.47 weighted; every outcome unchanged** |
| No outside discrepancy supports a changed outcome, probability, or cash-flow input | O1-O7 | **Unchanged** | **Unchanged** |