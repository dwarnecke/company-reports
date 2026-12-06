# 05 Compare — Microsoft Corporation

**Valuation date and evidence cutoff:** 26 November 2026.  
**Units:** USD billions except per-share amounts and percentages.  
**Notation:** S = sourced; D = derived; J = judgment.

## Conclusion

No outside discrepancy justifies changing the refute-stage outcomes, probabilities or values. The probability-weighted value remains **$331.95 per share**.

Outside values range from Pierce Research’s $411.72 to VertexUno’s $656.76, with Morningstar at $600 and Phillip Capital at $515. These differences principally reflect future growth, discount rates, cash-flow definitions and terminal-moat conventions. None supplies primary evidence that disproves the corrected model.

Current consensus is materially above the model in periods 1 and 2, but the divergence lies beyond Microsoft’s published quarterly guidance. It is therefore retained as uncertainty within the existing outcomes rather than imported into their forecasts.

## Evidence hierarchy

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | Microsoft SEC filings and investor-relations materials | Primary evidence controlling share count, accounting basis, capex, guidance and current operating performance. |
| 2 | Phillip Capital | Identified sell-side analyst report with a DCF-based target, although its model parameters are not disclosed. |
| 3 | Morningstar | Independent fundamental equity research with a published methodology, but the current Microsoft model’s WACC and detailed schedules are unavailable. |
| 4 | Pershing Square | Detailed institutional-investor thesis; sophisticated but advocacy from a Microsoft holder, not independent research. |
| 5 | S&P Global Market Intelligence via StockAnalysis | Established consensus aggregator; only FY2027 is fully visible without subscription. |
| 6 | VertexUno | Transparent independent report with disclosed workings, but several house conventions conflict with this run’s policy. |
| 7 | Kaplio | Data aggregator used because it publishes FY2027–FY2029 revenue and adjusted EPS; constituent estimates and adjustment definitions are unavailable. |
| 8 | Pierce Research | Automated “Pierce Agent” DCF summary; lowest quality and stale because its model predates Microsoft’s Q1 FY2027 results. |

All sources were retrieved on 26 November 2026.

## Facts controlling the comparison

Microsoft reported 7.446 billion diluted weighted-average shares in Q1 FY2027, including the dilutive effect of stock awards. This remains the comparison share count. Adjusted net income and EPS exclude gains and losses on OpenAI investments. [Microsoft, Q1 FY2027 Form 10-Q, income statement and Note 2, page 3 and lines 561–588; non-GAAP definition, lines 1847–1852](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (S).

The corrected model uses `r = 9.26%`, comprising the official 25 November 2026 ten-year Treasury yield of 4.85% and Damodaran’s 1 November 2026 adjusted-payout implied U.S. equity premium of 4.41%. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 25 November 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, *Equity Risk Premiums*, 1 November 2026 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) (S).

The comparison starts from the refute-stage values:

| ID | Outcome | Probability | Value/share |
|---|---|---:|---:|
| O1 | Stack Compounds | 0.40 | $456.92 |
| O2 | Compute Utility | 0.30 | $290.50 |
| O3 | Agent Displacement | 0.15 | $177.21 |
| O4 | Regulated Access | 0.15 | $236.35 |
|  | **Probability-weighted** | **1.00** | **$331.95** |

## Consensus comparison

### Source and rebase

Kaplio’s consensus dated 25 November 2026 is:

| Fiscal year ending June | Revenue | Adjusted EPS |
|---|---:|---:|
| FY2027 | $396bn | $20.08 |
| FY2028 | $478bn | $24.10 |
| FY2029 | $586bn | $29.59 |

[Kaplio, *Microsoft Corporation Analyst Estimates & Price Targets*, Revenue and EPS Estimates table, lines 19–27](https://kaplio.com/ticker/MSFT/estimates) (S; low-quality aggregator).

As a cross-source check, S&P Global Market Intelligence data displayed by StockAnalysis on 24 November gives FY2027 revenue of $395.96 billion and adjusted EPS of $20.03, and FY2028 revenue of $478.00 billion and adjusted EPS of $24.23. It also identifies EPS as non-GAAP adjusted. [StockAnalysis, *Microsoft Stock Forecast*, Financial Forecast and data-source sections, lines 165–217 and 257–258](https://stockanalysis.com/stocks/msft/forecast/) (S; aggregator of S&P Global data).

The run’s periods were rebased as follows:

- Period 1, ending 26 November 2027: `7/12 × FY2027 + 5/12 × FY2028`.
- Period 2, ending 26 November 2028: `7/12 × FY2028 + 5/12 × FY2029`.
- Adjusted net income equals rebased adjusted EPS multiplied by the run’s constant 7.446 billion diluted shares.

These are straight-line calendar allocations, not quarterly analyst estimates. Seasonality and quarterly share-count variation are therefore limitations.

### Net-income gap

The consensus-minus-O1 net-income gap is decomposed into:

1. **Basis:** consensus adjusted EPS normally includes non-OpenAI other income and expense, while the model excludes investment income and charges interest on its forecast debt. Microsoft guided Q2 FY2027 other income and expense, excluding OpenAI, to approximately negative $0.3 billion. This was annualized to negative $1.2 billion as a transparent J proxy. [Microsoft, FY2027 Q1 earnings call, CFO outlook, lines 289–298](https://www.microsoft.com/en-us/Investor/events/FY-2027/earnings-fy-2027-q1) (S for the quarterly guide; J for annualization).

2. **Scale:** consensus-minus-O1 revenue multiplied by O1’s forecast net margin.

3. **Margin:** the residual required to make the bridge add exactly.

The negative margin residual means that after allowing for consensus’s higher revenue and less-negative non-operating basis, its implied operating profitability is modestly below O1. Because consensus does not disclose its detailed non-operating assumptions, the basis decomposition is an informed approximation rather than a reported consensus schedule.

## Outside fair values and discrepancies

### Morningstar — $600

Morningstar retained a **$600 fair value**, a wide-moat rating and high uncertainty on 4 November 2026. It projects revenue and EPS to compound at 17% over five years and forecasts cash capex of $189.7 billion in FY2027 and $226.3 billion in FY2028. [Morningstar, Eric Compton, *Microsoft Shares Are Down 2% Since Earnings. Is the Stock a Buy?*, “Key Morningstar Metrics” and “Fair Value Estimate” sections](https://www.morningstar.com/stocks/microsoft-shares-are-down-2-since-earnings-is-stock-buy) (S; independent analyst research).

Morningstar’s methodology values FCFF at WACC, generally forecasts five to ten explicit years, then fades return on new invested capital toward WACC over one to 10–15 or more years depending on moat strength. At perpetuity, new investment earns WACC. [Morningstar, *Equity Research Methodology*, pages 3–6, “Stage I,” “Stage II,” “Stage III” and “Discount Rates”](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf) (S).

The discrepancy is rejected because the current company-specific WACC, forecast statements, Stage II duration and RONIC path are not disclosed. Primary evidence supports rapid current growth but does not establish 17% five-year growth.

Morningstar’s capex forecasts exceed the model’s $168.303 billion probability-weighted period-1 infrastructure additions, which range from $154.830 billion to $173.075 billion by outcome. However:

- Morningstar forecasts fiscal-year **cash** capex.
- The model’s period ends in November and combines cash additions with finance-lease additions.
- Microsoft guided Q2 capex above $50 billion, calendar-2026 capex near $170 billion and fiscal-H2 spending to accelerate, but did not give FY2027 or FY2028 totals aligned with the model periods. [Microsoft, FY2027 Q1 earnings call, capex discussion, lines 295–298](https://www.microsoft.com/en-us/Investor/events/FY-2027/earnings-fy-2027-q1) (S).
- Microsoft had $364.6 billion of uncommenced leases at 30 September, but these commence over FY2027–FY2034 and may be operating or finance leases. [Microsoft, Q1 FY2027 Form 10-Q, Note 12, lines 1288–1364](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (S).

The direction of the concern is valid, but the evidence does not establish a replacement annual schedule. No model change is made.

### Phillip Capital — $515

Phillip Capital maintained a **US$515 DCF-based target** on 2 November 2026. It emphasized Azure’s 49%–50% guided Q2 growth, the $45.2 billion Q1 capex, D&A reaching 12.7% of revenue and $364 billion of future lease commitments. [Phillip Capital/POEMS, Alif Fahmi, *Microsoft Corp—Higher Growth From Rising Token Spending*, lines 141–174](https://www.poems.com.sg/stock-research/msft/) (S; sell-side research).

These operating facts are already incorporated in the model or its uncertainty. The report does not disclose its discount rate, horizon, terminal growth, share count or forecast cash-flow schedule, so its target cannot be bridged numerically. It supplies no primary evidence of an omitted model fact.

### Pershing Square — capex produces more growth

Pershing Square argues that hyperscaler capex may produce substantially more revenue than consensus assumes. Its illustration assigns one gigawatt of capacity a $40–$50 billion cost, $15–$20 billion of revenue, a 50% incremental operating margin and a 15%–25% pretax return. It consequently sees five to ten percentage points of possible annual revenue-growth upside through 2029. [Pershing Square, *Q3 2026 Letter to Shareholders*, pages 14–15](https://www.pershingsquareinc.com/wp-content/uploads/2026/11/Q3-26-PS-Inc-Letter-to-Shareholders.pdf) (S for Pershing’s estimates; investor judgment).

This is not a missing outcome. It is an upside tail of O1’s existing cause: integrated Azure, Foundry, Copilot and enterprise distribution turn infrastructure spending into high-margin revenue. O1 already assumes a 52.9% incremental operating margin and an 18% terminal return on new capital. A faster version must remain within O1 under the weigh-stage rule against creating separate numerical bull cases.

Microsoft’s demand and adoption disclosures support the possibility, but no primary source establishes Pershing’s per-gigawatt revenue or return. The thesis does not justify changing O1’s middle case or 0.40 probability.

### VertexUno — $656.76

VertexUno values Microsoft at **$656.76** using a 5% fixed owner rate, ten explicit years, 1% terminal growth, terminal returns of 8%–22% by case and probabilities of 25%/50%/25%. It uses 7.446 billion diluted shares. [VertexUno, *Microsoft: Company Research*, 12 November 2026, pages 1, 12 and 19](https://www.vertexuno.com/research-pdf/msft-report.pdf) (S; transparent but lower-tier independent research).

Its methodology differs materially:

- It begins with operating profit after a 19% tax, before interest.
- It sets maintenance investment equal to D&A.
- It uses a fixed 5% discount rate rather than a current Treasury-plus-ERP rate.
- Its published valuation does not expense SBC, although its own sensitivity lowers value to $593.46 when SBC is charged.
- It uses house-default probabilities rather than evidence-weighted outcome probabilities.
- It states that recast segment history was unavailable, while the refute stage established that Microsoft had published FY2024–FY2026 recast segment results.

[VertexUno report, valuation and limitations, pages 12, 19 and 24](https://www.vertexuno.com/research-pdf/msft-report.pdf) (S).

Primary evidence does not support replacing the required discount-rate or SBC conventions. The discrepancy is rejected.

### Pierce Research — $411.72

Pierce’s automated model produced a **$411.72** base value using an 8.5% WACC, 3.5% terminal growth and a five-year DCF. Its model was run on 16 October 2026, before Microsoft reported Q1 FY2027 on 28 October. [Pierce Research, *Microsoft DCF Valuation and Intrinsic Value*, lines 9–75](https://pierce.finance/research/stocks/msft/valuation) (S; automated AI summary).

Its three disclosed conventions can be bridged, but the report does not disclose the underlying cash-flow schedule, share count, net debt or terminal reinvestment formula. Its lower rate is not evidence against the policy-required 9.26% rate. The discrepancy is rejected.

## Bridge interpretation

All bridge effects are diagnostics and are not applied. They were calculated sequentially from $331.95 using decimal arithmetic and repeated-multiplication discount factors in [05-compare-consensus.ps1](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/05-compare-consensus.ps1), with full results in [05-compare-output.txt](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/05-compare-output.txt).

For Morningstar, setting `R=r` immediately at period 11 is deliberately an early-fade proxy. Morningstar’s actual wide-moat method retains excess returns for an additional 10–15 or more years before reaching WACC, so the precise company bridge is not computable.

For Pierce, applying all three disclosed conventions sequentially produces $352.75. The remaining difference from Pierce’s $411.72 comes from undisclosed cash flows, balance-sheet treatment and reinvestment assumptions.

For VertexUno, the 5% rate raises the value sharply, while its 1% terminal growth reverses much of that effect. The cumulative reading after those two changes is $674.29. Its cash-flow basis, probabilities, treatment of SBC and maintenance-investment convention cannot be changed independently without replacing the model.

## Limitations

- Kaplio does not identify the analysts or adjustments underlying its consensus. It is used only because FY2029 is visible; S&P Global provides the higher-quality FY2027/FY2028 comparison.
- The basis bridge annualizes one quarter of Microsoft guidance. It is a J proxy because detailed consensus non-operating assumptions are unavailable.
- Morningstar’s current company-specific WACC and forecast schedules are not public.
- Phillip Capital labels $515 as a DCF-based target but publishes no model parameters.
- Outside capex forecasts differ in dates and whether they include cash purchases, lease additions or both.
- Twelve-month analyst price targets are excluded because they are neither intrinsic values nor inputs to the DCF.
- The valuation and evidence cutoff are the same date, so there is no post-valuation event period to review.
- No outside source resolves the central uncertainty: whether current AI infrastructure spending earns durable returns through higher Azure, Foundry and Copilot revenue or becomes competitively priced compute.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Kaplio consensus, a low-quality aggregator cross-checked against S&P Global data, rebases to period-1/2 revenue of $430.167bn/$523.000bn and adjusted EPS of $21.755/$26.388, above O1; guidance does not extend far enough to settle the FY2028–FY2029 path. | Rejected | $0.00 |
| C2 | Outside discrepancy | Morningstar and Pershing forecast materially greater near-term capex than the model’s $168.303bn weighted P1 total, but their fiscal dates and cash/lease bases differ and Microsoft has not issued aligned annual guidance. | Rejected | $0.00 |
| C3 | Outside discrepancy | Morningstar, high-quality independent research, values MSFT at $600 using 17% five-year revenue/EPS growth and a wide-moat FCFF/WACC method, but its company-specific WACC, cash flows and fade inputs are undisclosed. | Rejected | $0.00 |
| C4 | Outside discrepancy | Phillip Capital, sell-side research, gives a US$515 DCF-based target, but discloses no rate, horizon, terminal growth, share count or cash-flow schedule and identifies no omitted primary fact. | Rejected | $0.00 |
| C5 | Outside discrepancy | Pershing Square, an institutional holder, argues for five to ten points of revenue-growth upside from 15%–25% pretax infrastructure returns; this is an unsupported upside tail of O1 rather than a separate cause. | Rejected | $0.00 |
| C6 | Outside discrepancy | VertexUno, transparent lower-tier research, values MSFT at $656.76 using a 5% rate and without expensing SBC; these conventions conflict with policy and primary evidence does not support replacing them. | Rejected | $0.00 |
| C7 | Outside discrepancy | Pierce Research, an automated AI summary predating Q1 results, values MSFT at $411.72 using an 8.5% WACC, 3.5% growth and five explicit years; its disclosed conventions do not establish an error in the required model. | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 — ending 26 Nov 2027 | Consensus adjusted, rebased | $430.167 | $161.988 | $21.755 |
| P1 — ending 26 Nov 2027 | Probability-weighted model | $404.950 | $145.405 | $19.528 |
| P1 — ending 26 Nov 2027 | Most likely O1 | $412.000 | $151.636 | $20.365 |
| P2 — ending 26 Nov 2028 | Consensus adjusted, rebased | $523.000 | $196.481 | $26.388 |
| P2 — ending 26 Nov 2028 | Probability-weighted model | $450.372 | $158.350 | $21.266 |
| P2 — ending 26 Nov 2028 | Most likely O1 | $474.136 | $174.547 | $23.442 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 — consensus less O1 | +$10.351 | +$4.293 | +$6.686 | $(0.628) |
| P2 — consensus less O1 | +$21.934 | +$5.423 | +$17.989 | $(1.478) |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Pierce — stated value $411.72 | `r` 9.26% → 8.50% | +$51.77 | — |
| Pierce | Then terminal `g` → 3.50% in every outcome | +$6.50 | — |
| Pierce | Then explicit horizon 10 → 5 years | $(37.47) | Disclosed-convention endpoint $352.75; underlying cash flows, share count, debt and terminal reinvestment needed for the remaining bridge. |
| Morningstar — stated value $600 | Proxy: terminal `R` immediately → `r` at P11 | $(26.72) | Actual 10–15+ year wide-moat fade, company WACC, FCFF schedule and hidden assets/liabilities. |
| Morningstar | Five-year 17% revenue/EPS CAGR and FY2027–FY2028 cash-capex path | N/C | Annual revenue, margin, D&A, working-capital and reinvestment schedules are not disclosed. |
| Phillip Capital — stated target $515 | DCF convention | N/C | Discount rate, horizon, terminal growth, share count and cash-flow schedule are all undisclosed. |
| VertexUno — stated value $656.76 | `r` 9.26% → fixed 5.00% owner rate | +$901.24 | — |
| VertexUno | Then terminal `g` → 1.00% | $(558.91) | Cumulative endpoint $674.29; outcome weights, NOPAT cash basis, SBC and maintenance-capex conventions cannot be isolated exactly. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None | — | — | — | No outcome changed, so no sensitivity was restated. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Stack Compounds | 0.40 | $456.92 |
| O2 | Compute Utility | 0.30 | $290.50 |
| O3 | Agent Displacement | 0.15 | $177.21 |
| O4 | Regulated Access | 0.15 | $236.35 |
| **Total / probability-weighted** |  | **1.00** | **$331.95** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| None | — | — | No outside discrepancy was adopted; values are unchanged. |