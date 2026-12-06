# RDDT — Stage 5: Compare

**Valuation date: November 24, 2026.** Outside research did not establish a correction to Refute’s $127.03 probability-weighted fair value. Revenue consensus is close to the most-likely outcome, while the profit disagreement is largely investment income, tax timing, and prospective margin assumptions that primary evidence cannot settle. All outcomes, probabilities, values, and sensitivities therefore remain unchanged.

Figures are labeled **sourced**, **derived**, or **judgment**. USD figures are millions unless stated otherwise. Calculations are reproducible in `05-compare-consensus-bridges.ps1`, using exact decimal arithmetic.

## Source quality and alignment

Sources were ranked before assessing disagreements:

1. **Primary—highest quality:** Reddit SEC filings for reported figures, definitions, share count and tax disclosures; the company-hosted earnings transcript for management statements.
2. **Professional independent research:** Morningstar’s complete analyst report. Its accessible report is dated September 2025, so it is stale rather than a current forecast.
3. **Sell-side research:** KeyBanc’s view as relayed by The Fly/TipRanks. The original report and valuation workings were unavailable, reducing its evidentiary weight.
4. **Data aggregator:** MarketScreener’s current anonymous analyst consensus. It supplies detailed estimates but not individual analyst models.
5. **Independent/automated research:** Charged Alpha and Fundamentalytics. Both disclose methods, but neither has the standing of a filing or full institutional report.

No post-valuation interval exists: the valuation date and retrieval date are both November 24, 2026.

## Outside views tested

### Consensus

MarketScreener reported the following December-year consensus:

- FY2026 revenue $3,386, net income $1,100.
- Q4 2026 revenue $1,025, EBIT $361.1, pretax income $385.1 and net income $372.6.
- FY2027 revenue $4,346, EBIT $1,439, pretax income $1,568 and net income $1,437.
- FY2028 revenue $5,375, EBIT $1,888, pretax income $2,066 and net income $1,783.  
  **[Sourced]** MarketScreener, *Projected Income Statement: Reddit, Inc.*, annual table and quarterly table, retrieved November 24, 2026. [Annual estimates](https://www.marketscreener.com/quote/stock/REDDIT-INC-167442757/finances/) and [quarterly estimates](https://www.marketscreener.com/quote/stock/REDDIT-INC-167442757/finances/).

The same page publishes EPS using a different share basis and shows 193.094 million “stocks” for forecast years. Those EPS figures were not used. Consensus net income was divided by this run’s fixed 206.3 million fully diluted shares, as required. Reddit reported 206.3 million fully diluted shares at September 30 and 201.860 million weighted-average diluted shares for quarterly EPS; those are different measures. **[Sourced]** Reddit, *Q3 2026 Earnings Call Transcript*, page 8, retrieved November 24, 2026. [Transcript](https://s203.q4cdn.com/380862485/files/content_files/Reddit-Q3-26-Earnings-Call_Transcript.pdf).

Consensus was rebased as follows **[derived]**:

- Period 1, ending November 24, 2027: `37/92 × Q4 2026 + 328/365 × FY2027`.
- Period 2, ending November 24, 2028: `37/365 × FY2027 + 329/366 × FY2028`.

The probability-weighted figures include O7 Financial Failure at zero revenue and net income. The most-likely outcome remains O1 Direct Community.

The revenue comparison is narrow: consensus is $12.83 below O1 in period 1 and $79.10 below it in period 2. The larger disagreement is net income.

The gap decomposition uses:

- **Basis:** consensus after-tax non-operating income, derived from `EBT − EBIT` and the consensus year’s implied net-income/EBT retention rate. The DCF excludes investment income from excess assets.
- **Scale:** consensus-minus-O1 revenue multiplied by O1’s net margin.
- **Margin:** the residual, including operating-cost and tax/NOL differences.

Period 1 consensus net income is $78.46 above O1, but $115.58 is investment-income basis. After scale, the residual margin contribution is negative $33.08. Period 2 consensus is $403.91 above O1; $150.07 is basis, negative $19.87 is scale, and $273.71 is the residual margin/tax difference. **[Derived]**

The residual cannot be decomposed reliably between operating costs and tax:

- Reddit had $1.7 billion of federal NOL carryforwards at December 31, 2025, generally limited to offsetting 80% of taxable income. **[Sourced]** Reddit, *2026 Q3 Form 10-Q*, Risk Factors, “ability to use net operating loss carryforwards,” retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm).
- Reddit says the timing and size of any valuation-allowance release depend partly on future profitability and tax-deductible stock compensation, which itself depends on the share price. A release would create a material GAAP tax benefit but is not the same as owner cash flow. **[Sourced]** Same Form 10-Q, Note 12, paragraphs following the income-tax provision table.
- Consequently, the model’s estimated NOL depletion and 25% normalized rate are imperfect judgments, but anonymous consensus is not primary evidence for replacing them.

### Search-traffic downside

Charged Alpha assigns 35% to a bear case where search-funnel losses spread to core engagement, compared with 20% combined in O4 AI Extraction and O5 Community Fracture. Its probability-weighted value is $113.25 and its five-year owner-cash DCF is $91.97. The DCF uses a 12% discount rate, 3% terminal growth, 206.3 million shares, $3,033.432 million cash, SBC as a cost, and normalized taxes. **[Sourced]** Charged Alpha, *RDDT: A billion-dollar guide meets a shrinking search funnel*, “Three scenarios” and “Three routes,” published November 1, 2026, retrieved November 24, 2026. [Research packet](https://chargedalpha.com/research/rddt-q3-2026?view=reader).

The downside cause is not missing from the outcome set. Management reported that search referrals fell materially, the decline accelerated, and continuation could reduce Q4 DAUq by a low-double-digit percentage. Conversely, logged-in and app DAUq grew sequentially and represent over 80% of monetization. **[Sourced]** Reddit, *Q3 2026 Earnings Call Transcript*, pages 3 and 10. [Transcript](https://s203.q4cdn.com/380862485/files/content_files/Reddit-Q3-26-Earnings-Call_Transcript.pdf).

Those primary facts support both sides already represented by O1/O2 and O4/O5; they do not prove Charged Alpha’s 35% probability superior to the run’s 20%. No probability changed. **[Judgment]**

### Moat disagreement

Morningstar’s September 2025 report assigned Reddit a narrow moat and expected returns above its cost of capital over the following decade, based on community network effects and valuable user data. It valued Reddit at $140, expected 33% five-year revenue CAGR, and forecast diluted shares rising from 200 million in 2025 to 207 million in 2029. **[Sourced]** Morningstar, *Equity Analyst Report—Reddit Inc Class A*, pages 6 and 12, report dated September 10, 2025 and fair value dated August 1, 2025, retrieved November 24, 2026. [Morningstar report](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0001SGFX_20250910_RT.pdf).

This is stale relative to the valuation date and predates the disclosed search-referral deterioration. Current primary evidence supports community value, but also shows that search remains a material acquisition and re-engagement channel. Morningstar’s moat view is compatible with O1 and O3, where the barrier survives, but does not justify an above-`r` terminal return in every outcome. Refute’s outcome-dependent treatment is retained.

### High growth and adjusted EBITDA

KeyBanc’s July 2026 initiation described Reddit as a potentially durable greater-than-30% revenue grower with a path to a 50% EBITDA margin and valuable AI-training data. **[Sourced outside view]** The Fly via TipRanks, *Reddit initiated with an Overweight at KeyBanc*, July 29, 2026, retrieved November 24, 2026. [Summary](https://www.tipranks.com/news/the-fly/reddit-initiated-with-an-overweight-at-keybanc-thefly-news).

Reddit subsequently guided Q4 2026 adjusted EBITDA to $480–$510 million, about a 49% margin at midpoint. However, adjusted EBITDA excludes $136.4 million of Q3 stock compensation and related taxes, as well as D&A; the DCF retains SBC as an expense. **[Sourced]** Reddit, *Q3 2026 Earnings Call Transcript*, pages 8–9, and *Q3 2026 Form 10-Q*, segment reconciliation, page 21. [Transcript](https://s203.q4cdn.com/380862485/files/content_files/Reddit-Q3-26-Earnings-Call_Transcript.pdf), [SEC filing](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm).

Thus, reaching a 50% adjusted EBITDA margin does not establish a 50% owner-cash or GAAP operating margin. Greater-than-30% revenue growth is a stronger version of O1’s existing cause, not a distinct outcome.

### Automated DCF cash-flow base

Fundamentalytics publishes a roughly $62 DCF using $177 million of “free cash flow after stock pay,” five forecast years, an 8.5% discount rate and 2.5% perpetual growth. **[Sourced outside view]** Fundamentalytics, *RDDT Stock: Fair Value, Revenue & Market Cap*, Valuation section, model dated November 11, 2026, retrieved November 24, 2026. [Model page](https://fundamentalytics.com/stocks/rddt/).

Its $177 million starting cash-flow base cannot be reconciled to filings:

- Filed TTM operating cash flow was `690.875 + 937.926 − 424.068 = $1,204.733`.
- TTM capex was `6.706 + 3.453 − 3.542 = $6.617`.
- TTM FCF was therefore $1,198.116.
- TTM SBC was `343.180 + 300.594 − 258.002 = $385.772`.
- FCF less SBC was $812.344, not $177 million. **[Derived from sourced figures]**

The source figures are in Reddit’s 2025 Form 10-K free-cash-flow reconciliation and 2026 Q3 Form 10-Q cash-flow statement and Note 11. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), both retrieved November 24, 2026.

The automated DCF is therefore rejected as evidence against the model. Its lower discount rate would increase this run’s valuation; its much lower result is driven primarily by the unreconciled starting cash flow.

## Convention bridges

Each bridge changes only one convention from the corrected $127.03 base; effects are not additive and are not model changes.

- Charged Alpha’s 12% rate reduces the value by $37.38; a five-year explicit horizon reduces it by $19.44; forcing 3% terminal growth in every outcome reduces it by $5.77; its lower cash balance reduces it by $0.09.
- Fundamentalytics’ 8.5% rate increases the value by $19.93; a five-year horizon reduces it by $19.44; common 2.5% terminal growth reduces it by $8.46. Its $177 million cash-flow base was not substituted because it fails the filing reconciliation.
- Morningstar’s stale 2026 forecast share count of 202 million would increase current value by $2.70 if changed in isolation. Its company-specific discount rate and post-2029 fade are not disclosed in the accessible report, and its 2025 balance sheet and forecast date cannot be aligned to this valuation date.

## Corrections

No outside discrepancy warranted adoption:

- No outcome was added, removed, merged or redefined.
- Probabilities still sum to 1.00.
- No value or sensitivity changed.
- The corrected probability-weighted fair value remains **$127.03 per share**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | MarketScreener consensus, quality rank 4: rebased period-2 net income exceeds O1 by $403.91, but $150.07 is investment-income basis and the remaining tax/margin difference is not established by primary evidence. | Rejected | $0.00 |
| C2 | Outside discrepancy | Charged Alpha, quality rank 5: assigns 35% to search-funnel downside versus 20% for O4+O5, but management’s referral decline and over-80%-of-monetization direct-user evidence support both existing branches. | Rejected | $0.00 |
| C3 | Outside discrepancy | Morningstar, quality rank 2 but stale: its narrow-moat designation does not establish that the barrier survives in O2, O4, O5 or O6 after the subsequently disclosed search dependency. | Rejected | $0.00 |
| C4 | Outside discrepancy | Fundamentalytics, quality rank 5: its $177 million TTM FCF-after-SBC base conflicts with filing-derived $812.344 million. | Rejected | $0.00 |
| C5 | Outside discrepancy | KeyBanc via The Fly/TipRanks, quality rank 3: a 50% adjusted EBITDA path excludes SBC and is not comparable with the DCF’s GAAP/owner-cash margins; greater-than-30% growth is an O1 tail. | Rejected | $0.00 |

## Consensus

USD millions except EPS; all EPS rebased to 206.3 million shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1: year ending Nov. 24, 2027 | Consensus, rebased | 4,317.67 | 1,441.18 | $6.99 |
| 1: year ending Nov. 24, 2027 | Probability-weighted model | 4,010.55 | 1,105.14 | $5.36 |
| 1: year ending Nov. 24, 2027 | Most likely O1 | 4,330.51 | 1,362.72 | $6.61 |
| 2: year ending Nov. 24, 2028 | Consensus, rebased | 5,272.18 | 1,748.42 | $8.48 |
| 2: year ending Nov. 24, 2028 | Probability-weighted model | 4,704.82 | 1,082.97 | $5.25 |
| 2: year ending Nov. 24, 2028 | Most likely O1 | 5,351.28 | 1,344.51 | $6.52 |

## Gaps

Consensus net income minus most-likely O1; components add to the gap.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | +78.46 | +115.58 | −4.04 | −33.08 |
| 2 | +403.91 | +150.07 | −19.87 | +273.71 |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Charged Alpha owner-cash DCF, $91.97 | Discount rate 9.32% → 12.00%; diagnostic value $89.64 | −$37.38 | — |
| Charged Alpha owner-cash DCF | Explicit horizon 10 years → 5 years; diagnostic value $107.59 | −$19.44 | — |
| Charged Alpha owner-cash DCF | Outcome-specific `g` → 3.00% for every outcome; diagnostic value $121.26 | −$5.77 | — |
| Charged Alpha owner-cash DCF | Excess assets $3,051.655 → $3,033.432 | −$0.09 | — |
| Charged Alpha owner-cash DCF | Share count remains 206.3 million | $0.00 | Its calendar-year revenue and owner-margin path cannot be substituted without changing drivers and cash-flow timing simultaneously. |
| Charged Alpha blended $110 anchor | Owner-cash capitalization and EV/sales cross-checks | — | Outside multiples are not derivable from the DCF’s operating drivers. |
| Fundamentalytics DCF, approximately $62 | Discount rate 9.32% → 8.50%; diagnostic value $146.96 | +$19.93 | — |
| Fundamentalytics DCF | Explicit horizon 10 years → 5 years; diagnostic value $107.59 | −$19.44 | — |
| Fundamentalytics DCF | Outcome-specific `g` → 2.50% for every outcome; diagnostic value $118.56 | −$8.46 | — |
| Fundamentalytics DCF | Replace modeled cash flow with stated $177 million base | — | The base conflicts with filing-derived $812.344 million FCF after SBC. |
| Morningstar 2025 DCF, $140 | Shares 206.3 → stale 2026 forecast of 202 million; diagnostic value $129.73 | +$2.70 | Current WACC, current cash, and post-2029 fade were not disclosed in the accessible report. |

## Sensitivities

No outcome changed, so no sensitivity requires restatement.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Community | 0.35 | $172.84 |
| O2 | Hybrid Open Utility | 0.25 | $111.53 |
| O3 | Paid Data Gateway | 0.15 | $179.09 |
| O4 | AI Extraction | 0.15 | $56.99 |
| O5 | Community Fracture | 0.05 | $27.59 |
| O6 | Regulatory Enclosure | 0.04 | $46.44 |
| O7 | Financial Failure | 0.01 | $0.00 |
| **Total / probability-weighted value** |  | **1.00** | **$127.03** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None adopted | — | — | — |