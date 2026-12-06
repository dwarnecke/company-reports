# NBIS valuation comparison

**Probability-weighted fair value is $90.36 per Nasdaq Class A share as of November 30, 2026.** NVIDIA’s disclosure of more than 200 MW of contracted Nebius capacity in Israel moves five percentage points from Buildout Retrenchment to Commodity Compute. Both outcomes have zero equity value after the floor, so the probability change has a **+$0.00 per-share** effect. All five outcome values carry forward from Refute.

The comparison uses the run’s **9.34% cost of equity**, **326.197152 million diluted shares**, **$1.815318 billion of excess assets**, and ten annual periods ending each November 30. Dollar figures are in U.S. dollars. Public sources cited below were retrieved November 30, 2026. Filing figures and published outside estimates are identified as such. Calendar conversions, earnings gaps, and bridge effects are derived. The probability transfer is a judgment. [Refute valuation script](04-refute-valuation.ps1), [Compare diagnostics script](05-compare-diagnostics.ps1)

## Evidence and decisions

1. **Primary sources govern the company facts.** At September 30, Nebius reported $14.1908 billion of carrying debt, $7.4256 billion of cash and equivalents, and $1.2155 billion of restricted cash. The filed 292.902405 million ordinary shares outstanding comprise 259.597352 million Class A and 33.305053 million Class B shares. The run adds 21.065936 million NVIDIA warrant shares, 5.493478 million unvested RSUs, and 6.735333 million options on a gross basis. The resulting denominator serves a different purpose from the earnings-weighted diluted share count and from outside forecasts of future issuance. The trailing figures rechecked from the filed periods are $2.1898 billion revenue, a $503.5 million operating loss, and $124.5 million reported net income. That income includes the $780.6 million noncash ClickHouse remeasurement. The carrying value of Nebius’s ClickHouse interest was $1.5177 billion. [Nebius FY2025 Form 20-F, Consolidated Statements of Operations](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm), [Nebius September 2026 interim financial statements, balance sheet, statements of operations and cash flows, and Notes 5, 12, 14 and 15](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm)
2. **Professional research provides the strongest outside challenge.** Morningstar Equity Research’s November 13 note maintains a $150 fair value and a no-moat rating. Its published framework uses firm cash flow, WACC, a five- to ten-year explicit forecast, a typical one-year fade for no-moat businesses, and a continuing return on new capital equal to WACC. Its public NBIS note supplies neither the name-specific WACC nor the exact forecast length or denominator. KGI’s November 16 brokerage note identifies delivery, funding and the five-year accounting life as central to interpreting the Q4 2027 pretax breakeven target. Its $110–$165 range is a Q4 2026 trading range. The financial statements and CEO letter support the distinction between improved adjusted EBITDA and cash earnings after depreciation, financing and reinvestment. [Morningstar Equity Research, *Customers Prefund the Build of a Bill That Comes Due Later*, Key Morningstar Metrics and Big Picture](https://www.morningstar.com/stocks/nebius-earnings-customers-prefund-build-bill-that-comes-due-later), [Morningstar Equity Research Methodology, pp. 3–6](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), [KGI Singapore Research, *Technical Analysis: 16 November 2026*, Earnings, NBIS](https://www.kgieworld.sg/research/technical-analysis-16-november-2026/), [Nebius Q3 CEO letter, Financial Update and Capital Requirements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)
3. **Independent published models expose more of their assumptions.** Sonde’s November 17 unlevered DCF uses September balances, a Q4 2026 stub, calendar forecasts through 2040, mid-period discounting, 10.5% WACC, 3% terminal growth, 12% return on new capital, and 317.4 million base-case shares. It publishes $131.02 for its base case and $225.50 at its own weights. Beating the Bull’s November 16 report publishes $121.17 for its base case and $119.45 at its weights. Its base applies 6.5× to FY2028 adjusted EBITDA, deducts projected end-2027 net debt, includes an estimate of private stakes, uses 350 million future shares, and discounts one year at 12%. These are different cash-flow, timing, and claims conventions from the run’s. [Sonde, *NBIS*, §§2–3, base-case bridge, and Sources and Method](https://sondemarkets.com/research/nbis/), [Beating the Bull, *Nebius Group N.V. Equity Research Report*, November 16, Valuation, pp. 5–6](https://beatingthebull.com/reports/NBIS_Nebius_Group_Report_16_November_2026.pdf#page=5)
4. **Aggregators, news, and community models have narrower uses.** MarketScreener publishes annual and quarterly sales and net income for the correct Nasdaq security in USD. Its November 30 snapshot does not identify each forecast’s contributor, submission date, or earnings adjustments. Stock Analysis identifies its S&P Global forecast data and labels EPS as adjusted, so its reported EPS is a separate series. Press coverage supplied leads on NVIDIA support and Nasdaq-100 membership. Simply Wall St’s November 23 AI-assisted article reports a community valuation of $259.97 at 8.71%, with incomplete model definitions. A.L. Capital Advisory’s November 28 headline figure uses analyst targets entirely after its negative-EPS gate disables its earnings-based DCF. [MarketScreener, *Nebius Group Financials*, Projected Income Statement](https://www.marketscreener.com/quote/stock/NEBIUS-GROUP-8037501/finances/), [Stock Analysis, *NBIS Stock Forecast*, Financial Forecast and Data Sources](https://stockanalysis.com/stocks/nbis/forecast/), [Simply Wall St, *Is Nebius Group Cheap On Lower 2026 Guidance And AI Cloud Risks?*, Most Popular Narrative and disclosure](https://simplywall.st/stocks/us/software/nasdaq-nbis/nebius-group/news/is-nebius-group-nbis-cheap-on-lower-2026-guidance-and-ai-clo/amp), [A.L. Capital Advisory, *Nebius Group Stock Analysis*, DCF Assumptions and applicability gate](https://alcapitaladvisory.com/research/equities/nbis.html)

### What changed

**C1 — Israeli deployment.** The November 12 CEO letter already showed Israel in the rollout and reported more than 4 GW of contracted power globally. NVIDIA’s November 30 release adds supplier confirmation of **more than 200 MW of contracted Nebius capacity in Israel** and a deployment of tens of thousands of Blackwell and Rubin GPUs. The release’s 200,000-plus GPU figure covers all participating operators. The Nebius-specific confirmation strengthens the case that its overall buildout can continue through delays at individual sites. The same release describes rival deployments on NVIDIA’s platform, including SDS AI’s plan for 30,240 Rubin GPUs in 2027. The evidence supports moving **0.05 from D to C**, the continued-buildout outcome with competitive returns. Project phasing, signed customer offtake, ownership and financing are undisclosed, and the capacity may already sit within the reported global pipeline. The correction therefore assigns no incremental MW, revenue, debt, or terminal return. Commissioning and customer acceptance against the existing pipeline would settle how much the site contributes. [Nebius Q3 CEO letter, Capacity Ramp and Contracted Power](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [NVIDIA, *NVIDIA and Partners Power Israel’s AI Infrastructure Buildout*, November 30, partner deployment details](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Partners-Power-Israels-AI-Infrastructure-Buildout/default.aspx)

### What the comparisons tested

- **Funding and cash conversion.** Morningstar’s description of prepayments as financing is economically useful. The model already credits advance receipts in working capital and charges their unwind when service is delivered. The interim filing reports $9.4092 billion of deferred revenue and describes refund and financing terms. Management’s $17–$20 billion 2027 prepayment expectation and its estimate that prepayments plus asset-backed financing can cover 75%–85% of 2027 capex are relevant to near-term funding. Their timing and realization remain conditions within A–E. NVIDIA’s published sector support can depend on financing, deployment and acceptance. An unconditional Nebius backstop has no primary support. [Nebius September 2026 interim statements, Note 4, Revenue and Deferred Revenue](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm), [Nebius Q3 CEO letter, Capital Requirements and Outlook](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [NVIDIA FY2027 Q3 CFO Commentary, Neocloud Agreements](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm), [Axios, November 24, NVIDIA’s financing role](https://www.axios.com/2026/11/24/nvidia-orbit-stocks-ai-bank)
- **Pricing, refresh and the moat.** Morningstar’s commodity thesis belongs in C. Sonde’s $17.5 million steady revenue per active MW, five-year GPU refresh and 56% steady adjusted EBITDA margin are forecast assumptions. The filed five-year accounting life and recent deal prices establish current conditions. Renewals and economics after hardware refresh are the tests for A’s conditional advantage. B retains the possibility of recurring partner revenue, with `R = 9.34%` after Refute because initial enablement fees and announced integrations have yet to demonstrate durable retention. Nebius classified $325.1 million of Q3 partnership revenue as nonrecurring. [Morningstar, November 13 NBIS note, Big Picture](https://www.morningstar.com/stocks/nebius-earnings-customers-prefund-build-bill-that-comes-due-later), [Sonde, §§2–3, capacity and refresh assumptions](https://sondemarkets.com/research/nbis/), [Nebius Q3 operating and financial review, Revenues](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d1.htm), [Nebius Q3 CEO letter, Capacity and Financial Update](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)
- **Claims and dilution.** Sonde adds the September cash line including restricted cash and uses a mix of debt at principal and converted shares. The run’s valuation-date bridge excludes restricted cash from excess assets and carries modeled opening financing debt. Beating the Bull’s projected 350 million shares represent a future funding assumption. Its $2.5 billion private-stakes estimate also has a different basis from the carrying amounts disclosed for Nebius’s actual holdings. Neither treatment establishes a correction to opening claims or today’s denominator. Potential issuance and its terms remain financing risks inside the outcomes. [Sonde, §3, base-case equity bridge](https://sondemarkets.com/research/nbis/), [Beating the Bull, Valuation, pp. 5–6](https://beatingthebull.com/reports/NBIS_Nebius_Group_Report_16_November_2026.pdf#page=5), [Nebius interim financial statements, cash-flow reconciliation and Notes 5, 12 and 14–15](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm)
- **Index membership.** Nasdaq announced Nebius’s June 2026 addition to the Nasdaq-100 and publishes its December reconstitution rules. Investor’s Business Daily raised the possibility of removal on November 30. The index rules and press analysis establish a possible change in passive demand. The comparison found no corresponding change in committed financing or operating cash flows. Its potential funding consequence sits within the financing conditions for D and E. [Nasdaq, June 2026 Quarterly Changes](https://www.nasdaq.com/press-release/nasdaq-100-indexr-june-2026-quarterly-changes-2026-06-12), [Nasdaq, Nasdaq-100 Index Methodology, selection and reconstitution](https://indexes.nasdaq.com/docs/NDX%20Extended%20Presentation.pdf#page=18), [Investor’s Business Daily, November 30, Nasdaq-100 reconstitution analysis](https://www.investors.com/news/coreweave-nebius-nasdaq-100-reconstitution-nvidia-anthropic-gm-strategy/)

## Consensus and bridge calculations

**Consensus rebasing.** Period 1 is December 2026 through November 2027. Period 2 is December 2027 through November 2028. The quarterly calculation uses one-third of the opening Q4, all three intervening quarters, and two-thirds of the closing Q4. MarketScreener’s published quarterly sales from Q4 2026 through Q3 2028 are, in billions, `1.178, 1.765, 2.541, 3.448, 4.469, 5.276, 6.210, 7.380`. Its net income series is `−0.3262, −0.3081, −0.2866, −0.1666, −0.1361, −0.0305, 0.1210, 0.4248`. The derived Q4 2028 residual is **$7.350 billion sales and $0.2494 billion net income**, using the FY2028 totals less the three published quarters. These are synthesized stubs. The annual check uses FY2026–FY2028 revenue of `3.163, 12.332, 26.216` and net income of `−0.0104, −1.1800, 0.7647`. It backs out the filed first nine months of 2026, $1.9621 billion of sales and $0.3933 billion of consolidated income, before taking one-third of the Q4 residual, then uses monthly fractions of the later fiscal years. EPS divides every income figure by the run’s constant share count. Weighted model lines sum A–D at their stated weights. E contributes zero to these operating comparisons because its model contains creditor recoveries only. [MarketScreener, Projected Income Statement, annual and quarterly tables](https://www.marketscreener.com/quote/stock/NEBIUS-GROUP-8037501/finances/), [Nebius September 2026 interim statements, Consolidated Statements of Operations](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm)

**Earnings gaps.** The gap is rebased consensus income less Commodity Compute income. Scale applies the outcome’s net margin to the revenue gap. A larger revenue forecast therefore makes the scale contribution negative in both periods. The share denominator contributes $0 to the dollar income gap. The historical ClickHouse gain was recorded before both forecast periods and is removed with the nine-month actual in the annual stub calculation. MarketScreener supplies no constituent-level reconciliation for recurring income, investment income, financing, noncontrolling interests or SBC adjustments. That prevents separate estimates of net basis and margin, so the table reports their joint residual. Both rebases show a larger loss in period 1 and a profit in period 2 at higher revenue than C. The November filing gives FY2027 guidance of $12–$13 billion revenue and targets Q4 pretax breakeven. It supplies no FY2028 revenue or earnings guidance that would support importing the consensus acceleration. Faster deployment with retained pricing remains in A, partner-led growth in B, and commodity economics in C. [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/NEBIUS-GROUP-8037501/finances/), [Nebius Q3 CEO letter, Outlook](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm)

**Valuation bridges.** Each starts at $90.363272 and uses the corrected run’s operating forecasts and weights. The firm-cash-flow conversion removes interest and net borrowing from periods 1–10, recalculates operating cash taxes before interest, values terminal NOPAT less reinvestment, and deducts opening financing debt once. It initially holds the discount rate at 9.34% to isolate the basis change. The horizon extension moves four years of already-steady cash flows from the perpetuity into the explicit forecast. The Sonde mid-period step advances annual cash flows by half a year and keeps the terminal date fixed. The exit-multiple bridge values model period-2 EBITDA before modeled SBC using the published base multiple, deducts model period-1 closing debt, and retains the run’s opening excess assets. These are diagnostic substitutions. The actual outside operating paths, case weights, and analyst estimates stay outside the DCF. [Compare diagnostics script](05-compare-diagnostics.ps1), [Sonde Methodology v1.4, Practice and Cash Flow Timing](https://sondemarkets.com/methodology/), [Morningstar Equity Research Methodology, valuation pp. 3–6](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), [Beating the Bull, Valuation, pp. 5–6](https://beatingthebull.com/reports/NBIS_Nebius_Group_Report_16_November_2026.pdf#page=5)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | outside discrepancy | NVIDIA’s November 30 release, a primary supplier source, confirms more than 200 MW of contracted Nebius capacity in Israel and supports shifting 0.05 from D to C. | Confirmed | +$0.00 |
| C2 | outside discrepancy | Morningstar’s professional research treats advance funding as economically debt-like, while the filed deferred-revenue mechanics are already reflected in operating working capital and its unwind. | Rejected | — |
| C3 | outside discrepancy | Morningstar’s professional no-moat rating and Sonde’s independent long-run margin assumptions supply no renewal or refresh evidence that would replace the run’s outcome-specific pricing and moat assumptions. | Rejected | — |
| C4 | outside discrepancy | Sonde’s independent DCF includes $1.2155 billion of restricted cash in its September equity bridge, while Nebius separately identifies that amount as restricted. | Rejected | — |
| C5 | outside discrepancy | Sonde’s independent 317.4 million converted-share convention and Beating the Bull’s independent 350 million future-share forecast use different claims and dates from the filed inputs to the run’s current diluted denominator. | Rejected | — |
| C6 | outside discrepancy | The MarketScreener aggregate implies substantially faster period-2 growth and better earnings than C, while the primary FY2027 outlook and contract disclosures do not establish that FY2028 trajectory. | Rejected | — |
| C7 | outside discrepancy | Axios’s financial-news account raises a potential NVIDIA financing backstop, while NVIDIA’s primary CFO commentary describes conditional sector commitments and establishes no unconditional Nebius facility. | Rejected | — |
| C8 | outside discrepancy | Investor’s Business Daily’s financial-news analysis raises possible Nasdaq-100 deletion, while Nasdaq’s primary index rules establish a selection process and supply no evidence of a change in Nebius funding terms. | Rejected | — |
| C9 | outside discrepancy | The Simply Wall St AI-assisted community summary supplies a lower discount rate and an upside path without primary evidence for a change to the run’s rate or operating assumptions. | Rejected | — |

## Consensus

Revenue and net income are in USD billions. EPS is per diluted share.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1, ends Nov. 30, 2027 | MarketScreener, quarterly rebase | 11.126 | −0.961 | −$2.95 |
| 1 | MarketScreener, annual rebase | 11.705 | −1.216 | −$3.73 |
| 1 | Refute probability-weighted model | 10.000 | −0.532 | −$1.63 |
| 1 | Compare probability-weighted model | 10.140 | −0.444 | −$1.36 |
| 1 | C — Commodity Compute, most likely | 10.787 | −0.501 | −$1.54 |
| 2, ends Nov. 30, 2028 | MarketScreener, quarterly rebase | 25.256 | 0.636 | $1.95 |
| 2 | MarketScreener, annual rebase | 25.059 | 0.603 | $1.85 |
| 2 | Refute probability-weighted model | 18.031 | −0.132 | −$0.40 |
| 2 | Compare probability-weighted model | 18.449 | −0.058 | −$0.18 |
| 2 | C — Commodity Compute, most likely | 19.136 | −0.458 | −$1.40 |

## Gaps

Amounts are in USD billions. Totals use unrounded inputs.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1, quarterly rebase | −0.459590 | Not computable | −0.015748 | Not computable separately. Basis plus margin −0.443842. |
| 1, annual rebase | −0.715056 | Not computable | −0.042632 | Not computable separately. Basis plus margin −0.672425. |
| 2, quarterly rebase | +1.094299 | Not computable | −0.146499 | Not computable separately. Basis plus margin +1.240799. |
| 2, annual rebase | +1.060741 | Not computable | −0.141791 | Not computable separately. Basis plus margin +1.202532. |

## Bridge

Each per-share effect is incremental to the preceding step for that method.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar, $150 | Convert owner cash flow to firm cash flow and deduct opening financing debt | −$58.87 | NBIS-specific WACC and capital weights |
| Morningstar | Set terminal return on new capital to the retained 9.34% discount rate in every outcome | −$12.37 | Exact Stage I length, timing and inputs of its no-moat fade, and share count |
| Sonde, $131.02 base, $225.50 weighted | Convert to firm cash flow and deduct opening financing debt | −$58.87 | Exact November 17 opening balance and Q4 stub |
| Sonde | Set firm discount rate to 10.50% | −$22.38 | — |
| Sonde | Set terminal return on new capital to 12% | −$3.14 | — |
| Sonde | Set terminal growth to 3% in every outcome | $0.00 | — |
| Sonde | Extend through November 2040 on the model’s steady path | $0.00 | Sonde’s calendar-year build and GPU replacement path |
| Sonde | Set base-case denominator to 317.4 million shares | +$0.17 | Convertible debt offsets by outcome and linked dilution |
| Sonde | Include the filed September restricted cash balance in excess assets | +$1.15 | Exact restricted and unrestricted cash at Sonde’s valuation date |
| Sonde | Move annual cash flows to mid-period, retaining the terminal date | −$1.60 | Exact publication-date stub and terminal timing |
| Beating the Bull, $121.17 base, $119.45 weighted | Apply 6.5× model period-2 adjusted EBITDA at the year-one exit, using run debt and excess assets | −$25.82 | Exact fiscal year-end net debt and outside private-stake adjustments |
| Beating the Bull | Discount the one-year exit at 12% | −$1.41 | — |
| Beating the Bull | Use 350 million base-case future shares | −$4.29 | Funding terms and dilution by outside case |
| Simply Wall St community, $259.97 | Apply the disclosed 8.71% as a rate-only diagnostic to fixed owner cash flows | +$17.24 | Whether the published rate is equity or firm level, cash-flow definitions, horizon, reinvestment and shares |
| A.L. Capital Advisory, target blend | No eligible DCF result after its negative-EPS gate | — | The displayed figure is entirely a consensus target |

## Sensitivities

Values per share after the equity floor. The final column freezes the pre-fade period-6 ratios.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| C | $0.00 | $0.00 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Cloud | 0.30 | $253.06 |
| B | Partner Platform | 0.10 | $144.46 |
| C | Commodity Compute | 0.45 | $0.00 |
| D | Buildout Retrenchment | 0.10 | $0.00 |
| E | Financial Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$90.36** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| C1 | C | 0.40 → 0.45 | $0.00 → $0.00 |
| C1 | D | 0.15 → 0.10 | $0.00 → $0.00 |