# Alphabet Inc. — Compare Stage

**Valuation date:** November 12, 2026  
**Security:** Alphabet Inc. Class A common stock, Nasdaq Global Select Market, ticker GOOGL  
**Units:** USD millions except per-share figures.  
**Labels:** `SF` sourced fact; `DA` derived amount; `J` judgment.

## Conclusion

A primary-source error was found and corrected: the model and refute stages omitted Alphabet’s November 5, 2026 closing of €6.0 billion of senior notes, even though it occurred before the valuation date. Including the associated debt, operating cash and future interest lowers the probability-weighted value from **$167.26 to $166.97 per share**, a **$0.29** estimated reduction.

No outside forecast or fair value supplied primary evidence sufficient to change an outcome or probability. Probabilities remain O1 25%, O2 35%, O3 17%, O4 15% and O5 8%.

The calculations are reproducible in [05-compare-consensus-bridges.ps1](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261113T000700Z-e10b/workings/05-compare-consensus-bridges.ps1), SHA-256 `3FDA18CD1FE2BC0AE7B523FF6D1494981E97AF8D0770530BD0512F5A3A4C42E7`.

## Outside-research quality and coverage

| Rank | Sources reviewed | Quality and use |
|---:|---|---|
| 1 | Alphabet filings, prospectus, earnings materials; ECB and Bank of Finland; regulators and partners | Primary evidence. Used to settle facts and make the only correction. |
| 2 | Morningstar Equity Research | Professional equity research. Used to identify Cloud/TPU growth, Search monetization and capex as outside disagreements; forecasts and fair value were not imported. |
| 3 | QDD Research and StockAnalysis/S&P Global feeds | Aggregators. Used only for the requested consensus diagnostic. |
| 4 | YX Insights | Practitioner blog with a disclosed DCF. Its conventions were bridged diagnostically. |
| 5 | Pierce Research | AI-generated public summary that explicitly warns its outputs can be inaccurate. Used only for convention diagnostics. |

No full current sell-side report was publicly accessible. Public price targets and ratings were excluded. Trefis exposed model labels but locked its detailed P&L and driver schedule, preventing a reproducible bridge.

## Applied correction: November euro notes

Alphabet’s November 5 Form 8-K states that it closed **€6.0 billion** of senior notes with maturities from 2028 through 2045. Its prospectus estimates **€5.97 billion** of net proceeds for general corporate purposes, potentially including debt repayment. [Alphabet, Form 8-K, November 5, 2026, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm); [Alphabet, prospectus supplement, cover and “Use of Proceeds,” pp. S-5 and S-14](https://www.sec.gov/Archives/edgar/data/1652044/000119312526447343/d125079d424b2.htm).

At the ECB’s November 12 reference rate of **$1.1081 per euro**:

- Principal: `€6,000 × 1.1081 = $6,648.600` [DA]
- Net proceeds/estimated initial carrying amount: `€5,970 × 1.1081 = $6,615.357` [DA]
- Discount and issuance-cost difference: `$33.243` [DA]

[European Central Bank, “Euro foreign exchange reference rates,” November 12, 2026, USD row](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html).

Consistent with the model’s treatment of the post-balance-sheet Waymo loan, the net proceeds are classified as operating cash and invested capital rather than a separately valued excess asset [J]. This changes the opening operating balances to:

| Line | Refute-stage filed amount | Waymo loan | Euro-note proceeds | Compare-stage opening amount |
|---|---:|---:|---:|---:|
| Invested capital | 463,620.530 | 5,000.000 | 6,615.357 | **475,235.887** |
| Debt | 126,118.000 | 5,000.000 | 6,615.357 | **137,733.357** |

The common financing share `L` remains the policy’s latest-balance-sheet ratio, **27.202851%**. The new debt is charged the existing sustainable refinancing-rate path of 5.0%–5.6%.

As a cross-check, the initial three-month EURIBOR of 2.765% makes the floating tranche’s initial coupon 3.265%; the principal-weighted initial coupon across all tranches is **4.2925%** [DA]. The model path is therefore conservative relative to the initial contractual coupon but allows for refinancing after the shorter maturities. [Bank of Finland, “Euribor rates,” November 3, 2026, three-month column](https://www.suomenpankki.fi/en/statistics/interest-rates-and-exchange-rates/euribor-rates/); [Alphabet prospectus, “Interest Rates” and “Floating Rate Notes,” pp. S-5 and S-16](https://www.sec.gov/Archives/edgar/data/1652044/000119312526447343/d125079d424b2.htm).

The principal limitation is that no filing establishes how much of the proceeds was spent or used to repay other debt during the seven days before valuation. The operating-cash classification and per-share effect are therefore estimates, while omission of the completed financing was a factual error.

## Consensus comparison

QDD’s November 11 aggregation supplies a complete 2026–2028 sales and EPS series. EPS was multiplied by this run’s constant 12,478.751 million diluted shares. [QDD Research, “Alphabet Inc. GOOGL,” estimates table](https://www.qddresearch.com/us/googl/).

| Fiscal year | Revenue, outside source [SF] | EPS, outside source [SF] | Net income on run shares [DA] |
|---|---:|---:|---:|
| 2026 | 499,608 | 19.60 | 244,583.520 |
| 2027 | 638,658 | 14.94 | 186,432.540 |
| 2028 | 786,074 | 18.12 | 226,114.968 |

The rolling periods were derived as follows:

- Period 1: 49/92 of inferred Q4 2026 plus 316/365 of 2027.
- Period 2: 49/365 of 2027 plus 317/366 of 2028.
- Inferred Q4 2026 subtracts Alphabet’s filed nine-month revenue of $357,269 and common net income of $200,855. [Alphabet Q3 2026 Form 10-Q, statements of income](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

The consensus earnings basis is not reliably defined. StockAnalysis’s S&P Global feed reports nearly identical 2026 revenue of $499.7 billion but explicitly labels its **$13.09 EPS as non-GAAP adjusted**, versus QDD’s $19.60 without an equivalent definition. [StockAnalysis, “Alphabet Stock Forecast,” financial forecast and data-source notes](https://stockanalysis.com/stocks/googl/forecast/). Consequently, revenue is the more interpretable comparison; consensus net income and the basis-versus-margin split are low-confidence diagnostics.

The outside consensus exceeds O2 revenue by $51.7 billion in period 1 and $118.5 billion in period 2. Primary evidence supports strong Cloud demand and backlog, but it does not establish the outside growth path or its owner-cash conversion. No model change was made.

## Outside fair values

### Morningstar

Morningstar raised its fair value to **$450** on November 5 after Q3, forecasting approximately 20% five-year revenue growth and emphasizing external TPU sales and Cloud backlog. It retained a wide-moat assessment. [Morningstar, “Our Take on Alphabet Earnings: Search Revenue Miss Overshadowed Surging Cloud Growth,” Fair Value Estimate section](https://www.morningstar.com/stocks/alphabet-shares-are-down-10-since-earnings-is-stock-buy).

The public note does not disclose its discount rate, explicit horizon, terminal RONIC, share count or complete cash-flow bridge. Its $450 cannot therefore be reconciled one convention at a time. Its causal topics were already represented in O1/O3 and contradicted in O4/O5.

### YX Insights

YX’s practitioner DCF uses:

- June 2026 trailing CFO less capex of $53.3 billion as starting FCF;
- 15% FCF growth for years 1–5;
- a fade to 2.5% by year 10;
- 10.2% WACC;
- 2.5% perpetual growth;
- 12.230 billion shares;
- a $124 perpetual-growth value.

[YX Insights, “Alphabet DCF: A Worked Discounted Cash Flow,” forecast, WACC, terminal-value and per-share sections](https://www.yxinsights.com/p/alphabet-dcf).

This is not the policy’s owner-cash bridge and predates Q3. The disclosed conventions were nevertheless recomputed individually. None was applied.

### Pierce Research

Pierce’s AI-generated summary reports **$246.39**, a five-year DCF, 8.8% WACC and 3.5% terminal growth. It supplies no complete segment, reinvestment or share-count schedule and warns that AI outputs require verification. [Pierce Research, “Alphabet Inc. DCF Valuation and Intrinsic Value,” Fair Value and DCF Parameters sections](https://pierce.finance/research/stocks/googl/valuation).

Its convention bridge is diagnostic only. A five-year terminalization using this run’s period-5 owner cash reduces value because the model still carries unusually heavy reinvestment in that year; this illustrates why horizon comparisons without aligned terminal economics can mislead.

## Outcome review

The outside material did not reveal an omitted operating outcome:

- Search retention/AI monetization success and failure remain represented across O1–O5.
- Cloud/TPU success versus low-return infrastructure remains the second outcome axis.
- Legal remedies, Apple’s agent interface and AI infrastructure commitments remain cross-cutting conditions.
- Default still lacks primary support as a separate outcome.
- The euro financing changes opening debt and interest, not the causal outcome set.

Two company announcements published after Q3 but before valuation provide additional operational evidence without measurable economics:

- Cloud Pathways became generally available, and Google reports more than 130 million TPU chip-hours processed over the preceding 90 days. This supports demonstrated utilization but gives no revenue, margin or incremental-capital return. [Google Cloud, “Cloud Pathways … now GA,” November 9, 2026, announcement and usage paragraph](https://cloud.google.com/blog/topics/ai-infrastructure/cloud-pathways-a-distributed-ml-runtime-is-ga).
- Gemini Factory offers partners engineering assistance, incentives and go-to-market support. No contracts, revenue or retention measures were disclosed. [Google Cloud, “Inside the Gemini factory,” November 10, 2026, program-benefits section](https://cloud.google.com/blog/topics/partners/inside-the-gemini-factory-accelerating-partner-solutions).

Neither changes a probability.

All web sources were retrieved or rechecked at **2026-11-12 19:24 CST**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | The model omitted Alphabet’s completed November 5 €6.0bn note offering. The 8-K confirms closing; the prospectus estimates €5.97bn net proceeds. Add $6,615.357m of estimated carrying debt and operating cash at the November 12 ECB rate, then charge the sustainable refinancing path. Primary-source quality. | Confirmed | Yes | O1 **−$0.3021**; O2 **−$0.2898**; O3 **−$0.2885**; O4 **−$0.2793**; O5 **−$0.2702**; weighted **−$0.2895**, estimate. |
| **C2** | Outside discrepancy | QDD’s aggregator consensus produces rolling revenue of $628.7bn and $766.6bn, materially above O2’s $577.0bn and $648.1bn. Primary evidence supports Cloud demand but does not establish consensus growth or cash conversion. | Unresolved | No | Cannot compute a per-share effect for O1–O5 or weighted value without inventing capex, margins and reinvestment accompanying the extra revenue. |
| **C3** | Outside discrepancy | Consensus earnings bases conflict: QDD shows 2026 EPS of $19.60 without a clear basis; StockAnalysis/S&P shows $13.09 and labels it non-GAAP. The 2026 security gains make the distinction material. Aggregator quality. | Unresolved | No | Cannot compute for any outcome or weighted value because the adjustment, investment-income and share-count definitions are not disclosed consistently. |
| **C4** | Outside discrepancy | YX’s blog DCF uses CFO less capex, 10.2% WACC, 2.5% growth and 12.230bn shares, unlike the policy owner-cash bridge. Reject importing the $124 value; retain convention diagnostics only. Blog quality. | Rejected | No | Rate: O1 **−$33.40**, O2 **−$15.50**, O3 **−$12.18**, O4 **−$7.40**, O5 **−$1.88**, weighted **−$17.10**. Common 2.5% `g`: O1 **−$28.74**, O2 **−$6.95**, O3 **−$5.50**, O4 **$0.00**, O5 **+$1.06**, weighted **−$10.47**. Share count: O1 **+$6.12**, O2 **+$3.21**, O3 **+$2.55**, O4 **+$1.76**, O5 **+$0.56**, weighted **+$3.40**. Separate diagnostics, not additive. |
| **C5** | Outside discrepancy | Pierce’s AI summary reports $246.39 using a five-year horizon, 8.8% WACC and 3.5% growth but provides no reproducible driver schedule. AI-summary quality. | Rejected | No | Rate: O1 **+$43.68**, O2 **+$19.93**, O3 **+$15.68**, O4 **+$9.39**, O5 **+$2.41**, weighted **+$22.16**. Common 3.5% `g`: O1 **$0.00**, O2 **+$8.10**, O3 **+$6.42**, O4 **+$8.13**, O5 **+$3.71**, weighted **+$5.44**. Five-year horizon: O1 **−$73.15**, O2 **−$39.65**, O3 **−$42.13**, O4 **−$30.11**, O5 **−$23.84**, weighted **−$45.75**. Separate diagnostics, not additive. |
| **C6** | Outside discrepancy | Morningstar’s November 5 professional research raised fair value to $450 and assumes 20% five-year revenue growth, but its public note omits the rate, horizon, RONIC, share count and cash-flow schedule needed for alignment. | Unresolved | No | Cannot compute for O1–O5 or weighted value from the public information. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending Nov. 12, 2027 | Outside consensus, rebased [DA] | 628,731.340 | 184,694.800 | 14.8007 |
| P1, ending Nov. 12, 2027 | Probability-weighted model [DA] | 572,144.000 | 116,469.712 | 9.3334 |
| P1, ending Nov. 12, 2027 | O2 Managed Migration [DA] | 577,000.000 | 123,267.986 | 9.8782 |
| P2, ending Nov. 12, 2028 | Outside consensus, rebased [DA] | 766,572.234 | 220,870.676 | 17.6997 |
| P2, ending Nov. 12, 2028 | Probability-weighted model [DA] | 636,672.400 | 133,678.433 | 10.7125 |
| P2, ending Nov. 12, 2028 | O2 Managed Migration [DA] | 648,050.000 | 142,493.070 | 11.4189 |

## Gaps

| Period | Net income gap, consensus less O2 | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | 61,426.814 | Not computable: share-count difference is removed, but consensus does not define investment-income and adjusted/GAAP treatment. | **11,051.678**, using O2’s 21.364% net margin | Not separately computable. Combined unobservable basis-plus-margin residual is **50,375.136**; gap = scale + combined residual. |
| P2 | 78,377.605 | Not computable for the same reason. | **26,060.639**, using O2’s 21.988% net margin | Not separately computable. Combined unobservable basis-plus-margin residual is **52,316.966**; gap = scale + combined residual. |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| November €6bn debt issuance | All outcomes | **Absent previously.** SEC 8-K and prospectus confirm completion and proceeds. | Applied to opening debt, invested capital and interest through C1; no probability effect. |
| Search AI engagement versus lower AI Mode monetization | O1/O2/O3/O5 | Already weighed from the Q3 call; Morningstar again identifies Search monetization as decisive. | A faster verified monetization convergence would favor O1 over O2/O3/O5; no new primary finding. |
| Cloud backlog, external TPU sales and margins | O1/O3/O4/O5 | Already weighed from the 10-Q, Anthropic prospectus and Oracle announcement. Morningstar’s higher fair value relies heavily on this topic. | Higher verified owner-cash conversion favors O1/O3; low-margin hardware and capacity returns favor O4/O5. |
| Capex, depreciation and infrastructure commitments | All outcomes | Already weighed; O3 period-1 capex remains under-supported as recorded in R4. | A quantified higher 2027 target would reduce near-term owner cash, particularly O3. |
| Search and ad-tech remedies | O3/O5; conditions O1/O2/O4 | Already weighed using DOJ, European Commission and CMA primary records. | Stronger implemented data access or distribution relief would shift weight toward O3/O5. |
| Apple/Gemini agreement and agent interface | O1/O3/O5 | Already weighed as both Gemini validation and potential Search-interface displacement. | Disclosed economics or Search-ad integration would determine direction. |
| Cloud Pathways GA and 130m TPU chip-hours | O1/O3 | **Absent/new.** Company-reported usage, but no revenue, margin or return data. | Would favor O1/O3 only if later evidence establishes profitable incremental utilization. |
| Gemini Factory partner program | O1/O3 | **Absent/new.** Incentives and GTM support disclosed; contracts and economics absent. | Would favor O1/O3 if it produces measured customer acquisition, retention or margins. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect on weighted value | Not recomputable |
|---|---|---:|---|
| Morningstar, $450 fair value | Public note discloses 20% five-year revenue growth but no alignable valuation convention | — | Discount rate, horizon, terminal RONIC, moat life and share count |
| YX Insights, $124 perpetual-growth value | `r`: 9.51% → 10.2% | **−$17.10** | — |
| YX Insights | Outcome-specific `g` → 2.5% for all outcomes | **−$10.47** | Terminal RONIC not disclosed |
| YX Insights | Shares: 12,478.751m → 12,230m | **+$3.40** | — |
| YX Insights | Explicit horizon: 10 years → 10 years | **$0.00** | — |
| YX Insights | CFO-less-capex starting FCF | — | Cannot reconcile to policy owner cash without its net-income, working-capital, SBC and financing assumptions |
| Pierce, $246.39 AI-summary value | `r`: 9.51% → 8.8% | **+$22.16** | — |
| Pierce | Outcome-specific `g` → 3.5% for all outcomes | **+$5.44** | Terminal RONIC and moat life not disclosed |
| Pierce | Explicit horizon: 10 years → 5 years, terminalizing period-5 owner cash | **−$45.75** | Published period-5 operating and reinvestment schedule absent |
| Pierce | Share count | — | Not disclosed |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.25 | **$300.95** |
| O2 | Managed Migration | 0.35 | **$158.00** |
| O3 | Cloud Offset | 0.17 | **$125.14** |
| O4 | Search Subsidy | 0.15 | **$86.42** |
| O5 | Dual Erosion | 0.08 | **$27.51** |
| **Weighted** | **Scenario value** | **1.00** | **$166.97** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| C1 | O1 | 0.25 → 0.25 | $301.25 → **$300.95** |
| C1 | O2 | 0.35 → 0.35 | $158.29 → **$158.00** |
| C1 | O3 | 0.17 → 0.17 | $125.43 → **$125.14** |
| C1 | O4 | 0.15 → 0.15 | $86.70 → **$86.42** |
| C1 | O5 | 0.08 → 0.08 | $27.78 → **$27.51** |
| C1 | Weighted | 1.00 → 1.00 | $167.26 → **$166.97** |