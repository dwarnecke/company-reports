# Reddit, Inc. (NYSE: RDDT) — Compare Stage

## Conclusion

Outside research does not support changing the refute-stage outcomes, probabilities, or values. The probability-weighted scenario value remains **$121.67 per share** as of **November 10, 2026**.

Current consensus is materially above both the probability-weighted model and O3 Profitable Core in periods 1 and 2. However, Reddit has issued no FY2027 or FY2028 guidance, and the consensus source does not disclose the owner-cash bridge, tax treatment, working capital, capex, or scenario dependencies needed to replace the model.

One coverage discrepancy is adopted: the outside-topic table did not explicitly record Reddit’s Shopify, Smartly, HubSpot, CRM, and measurement integrations. They strengthen the evidence that Reddit is addressing lower-funnel advertising and measurement, but they do not establish advertiser retention or company-wide incremental returns. The topic is added without changing O2, O3, or O4.

No outside price target, market quotation, or reverse DCF entered the valuation. Calculations are reproduced in [05-compare-calculations.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261110T211344Z-2c76/workings/05-compare-calculations.ps1).

Amounts are USD millions except per-share figures.

## Comparison basis

The starting point is the refute-stage corrected model:

- common hurdle rate: **9.39%**;
- diluted shares: **206.270303 million**;
- estimated valuation-date excess assets: **$2,650.872 million**;
- debt and financing share: zero;
- probability-weighted value: **$121.6685**, reported as **$121.67**.

Primary adjudication evidence remains Reddit’s [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), particularly the statements of operations on p. 6, Note 10 on pp. 18–19, MD&A on pp. 30–31, and risk factors on pp. 39–40; the [Q3 results release](https://investor.redditinc.com/news-events/news-releases/news-details/2026/Reddit-Reports-Third-Quarter-2026-Results/), sections “Strong Growth and Fundamentals,” “Managed Share Count and Dilution,” and “Financial Outlook”; and the [Q3 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), pp. 4–6. Retrieved 2026-11-10 19:46 CST.

## Outside-source quality and coverage

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | Reddit filings, results, announcements, and regulator records | Primary evidence used to settle factual disagreements and decide whether a model change is warranted |
| 2 | Morningstar Equity Analyst Report | Independent analyst research with a disclosed DCF framework, but the available Reddit report is dated September 2025 and is stale |
| 3 | S&P Global consensus displayed by Simply Wall St | Current data aggregator; useful for near-term comparison, but individual analyst assumptions and quarterly FY2028 estimates are unavailable |
| 4 | Faircurve and Simply Wall St automated valuations | Aggregator or automated models; useful only as method diagnostics |
| 5 | Investor blog/forum valuation | Low-quality outside judgment; assumptions are visible but not independently validated |

Current individual sell-side models were generally inaccessible. This is a coverage gap: consensus levels are available, but the underlying revenue drivers, taxes, reinvestment, share counts, and valuation conventions are not.

## Consensus comparison

Simply Wall St reports S&P Global consensus of:

| Fiscal year | Revenue | Net income/“earnings” |
|---|---:|---:|
| FY2026 | 3,385 | 1,099 |
| FY2027 | 4,358 | 1,424 |
| FY2028 | 5,391 | 1,789 |

These are sourced outside figures from the “Earnings and Revenue Growth Forecasts” table; the page identifies S&P Global Market Intelligence as its consensus source and was updated November 9, 2026. [Simply Wall St, “Reddit Analyst Forecasts,” sections “Earnings and Revenue Growth Forecasts” and “Data Sources”](https://simplywall.st/stocks/us/media/nyse-rddt/reddit/future), retrieved 2026-11-10 19:46 CST.

Because complete quarterly consensus was unavailable, the fiscal-year estimates were day-weighted:

\[
P1=\frac{51\times FY2026+314\times FY2027}{365}
\]

\[
P2=\frac{51\times FY2027+315\times FY2028}{366}
\]

EPS is recomputed on this run’s constant 206.270303 million shares. These are derived diagnostics, not adopted forecasts. Day-weighting does not capture Reddit’s Q4 seasonality.

### Net-income-gap method

The material consensus gap is measured against O3 Profitable Core, the 42% highest-probability outcome.

The basis adjustment is the annualized Q3 2026 other-income run rate:

\[
4\times \$27.463=\$109.852
\]

Reddit says the Q3 increase primarily reflected interest earned on cash and investments. The DCF excludes this income because the related excess assets are valued separately. [Reddit Q3 2026 Form 10-Q, statement of operations p. 6 and “Other Income (Expense), Net,” p. 31](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved 2026-11-10 19:46 CST.

This $109.852 million is an estimated upper-bound basis adjustment because consensus does not disclose the associated tax treatment. Scale is:

\[
(\text{consensus revenue}-\text{O3 revenue})
\times\text{O3 net margin}
\]

Margin is the exact residual. It includes operating-margin differences and any unidentified GAAP-versus-cash-tax difference.

## Outside fair-value diagnostics

### Morningstar

The available Morningstar report assigned Reddit a narrow moat and a **$140 fair value** as of August 1, 2025. It expected a 33% five-year revenue CAGR, 38% non-GAAP operating margin in 2030, and attributed the moat to network effects and accumulated data. That moat classification is broadly consistent with the research stage’s installed-community network and organized-archive classifications. [Morningstar, “Reddit Inc Class A Shares Equity Analyst Report,” pp. 1, 4 and 6](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0001SGFX_20250910_RT.pdf), retrieved 2026-11-10 19:46 CST.

Its operating forecast is now stale. Morningstar forecast FY2026 revenue of $2,719.553 million, while Reddit’s reported nine-month revenue plus the Q4 guidance midpoint gives:

\[
2{,}363.273+1{,}015.000
=\$3{,}378.273
\]

That is **$658.720 million, or 24.22%, above** Morningstar’s old forecast.

Two conventions can nevertheless be diagnosed:

- Using Morningstar’s forecast 2026 diluted count of 202 million instead of the primary-evidence count of 206.270303 raises the weighted value by **$2.5721**. It is not adopted because Reddit reported 206.3 million fully diluted shares at September 30, 2026.
- Requiring terminal RONIC to equal the 9.39% hurdle immediately after P10 reduces the weighted value by **$19.6306**. This is a bound, not a recreation of Morningstar’s valuation: Morningstar uses a second-stage fade before perpetuity, and the Reddit report does not disclose its exact fade duration or WACC. [Morningstar Equity Research Methodology, pp. 3–4, “Determining Fair Value”](https://s205.q4cdn.com/437373358/files/doc_downloads/2025/07/Morningstar-Equity-Research-Methodology-2023-06-14.pdf), retrieved 2026-11-10 19:46 CST.

### Investor forum valuation

An August 2026 investor post reported a **$187 probability-weighted value**, using five DAU/ARPU growth cases, a 40% incremental after-tax margin, five-year terminal multiples, and a 13% discount rate. [Reddit r/ValueInvesting, “RDDT is Undervalued,” model description](https://www.reddit.com/r/ValueInvesting/comments/1vxm3cx/rddt_is_undervalued/), retrieved 2026-11-10 19:46 CST.

Changing only this model’s rate from 9.39% to 13% reduces the weighted value by **$42.4711 to $79.1974**. The outside value cannot be reconstructed because its scenario-specific terminal multiples are not disclosed, and its growth ladder does not satisfy this run’s causal-outcome partition.

### Faircurve and Simply Wall St

Faircurve’s November 7 automated model reports **$96.61 per share**, based on simulated forward EV/EBITDA using Reddit’s own and peer multiples. The method explicitly follows market multiples and partly follows the stock price, so it is not an owner-cash DCF convention that can be substituted into this model. [Faircurve, “Reddit Fair Value,” sections “What price range” and “How the fair value is worked out”](https://faircurve.io/research/RDDT), retrieved 2026-11-10 19:46 CST.

Simply Wall St reports a **$288.07 future-cash-flow value**, but the company-specific discount rate, horizon, terminal assumptions and share count are not public on the page. It remains an unresolved coverage gap, not a model correction. [Simply Wall St, “Reddit Valuation,” section “Future Cash Flow Value”](https://simplywall.st/stocks/us/media/nyse-rddt/reddit/valuation), retrieved 2026-11-10 19:46 CST.

## Outcome and partition review

No outside topic creates an omitted business mechanism:

- Search referral losses remain assigned among O2–O5 according to the resulting direct-user, distribution, or network condition.
- Login restrictions remain a mechanism differentiating O2 from O4 and O5.
- Data-license renewals and enforceable access remain O1’s defining mechanism.
- Advertising integrations improve product capability but do not create contractual advertiser captivity or a distinct outcome.
- Macroeconomic, regulatory, privacy, cyber, cloud-cost, and leadership developments remain cross-cutting conditions.
- A formal distress event continues to override the operating outcomes and enter O6.

The refute-stage partition therefore remains mutually exclusive and collectively exhaustive.

## Limitations

- Consensus is day-weighted rather than seasonally re-based because complete quarterly FY2027–FY2028 consensus was unavailable.
- Consensus “earnings” may use tax-accounting assumptions different from the model’s cash-tax/NOL treatment.
- The $109.852 million basis item is an annualized current run rate, not a consensus disclosure.
- Current individual sell-side DCFs and their assumption sheets were inaccessible.
- Selected advertiser case studies do not disclose company-wide advertiser retention, cohort returns, or incremental margins.
- The Morningstar report is useful for method diagnostics but not current operating estimates.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **Current consensus is above the model.** S&P Global consensus re-based from Simply Wall St gives P1 revenue/net income of $4,222.047m/$1,378.589m versus weighted model $3,943.718m/$985.793m and O3 $4,009.568m/$1,039.752m. P2 consensus is $5,247.057m/$1,738.139m versus weighted $4,474.207m/$963.218m and O3 $4,490.755m/$1,002.786m. Quality: data aggregator. Reddit provides no FY2027–FY2028 guidance, and consensus lacks an owner-cash bridge. | Unresolved | No | O1–O6 and weighted effect not computable without imposing one consensus path across distinct outcomes and inventing capex, working capital, cash-tax and terminal assumptions |
| C2 | Outside discrepancy | **The outside-topic table did not explicitly record Reddit’s Shopify, Smartly, HubSpot, CRM and measurement integrations.** Shopify integration is globally available; Smartly supports Max campaigns; HubSpot was in open beta; other measurement partners were announced. Quality: primary company announcements. Recommend adding them as evidence concerning advertiser measurement and lower-funnel execution, while retaining the disclosure gap on company-wide cohorts. [Shopify](https://redditinc.com/news/building-shopping-momentum-with-shopify-ga-new-retail-research), [Max/Smartly](https://redditinc.com/news/performance-unlocked-reddit-max-campaigns-are-now-available-to-all-advertisers), [lead generation/HubSpot](https://redditinc.com/news/reddit-launches-enhanced-capabilities-for-lead-generation). | Confirmed | Yes, topic coverage only | O1–O6 and weighted value **$0.00 exact** |
| C3 | Outside discrepancy | **Faircurve values RDDT at $96.61 versus $121.67.** Quality: automated aggregator. Its method simulates forward EV/EBITDA using peer and own multiples and follows market-price movements, not owner cash. Recommend rejecting it as a DCF input. | Rejected | No | Per-outcome effects not computable; substituting its headline for the weighted value would be **−$25.06 diagnostic**, not a model effect |
| C4 | Outside discrepancy | **Morningstar’s stale September 2025 report values RDDT at $140 and uses 202 forecast diluted shares.** Quality: independent analyst report. Its network/data moat view is consistent with this run, but its FY2026 revenue forecast is already 24.22% below reported 9M revenue plus Q4 guidance midpoint. Primary evidence supports 206.3 million fully diluted shares. Recommend retaining current operating inputs and share count. | Rejected as a current correction | No | 202m-share diagnostic: O1 +$5.9749, O2 +$3.7535, O3 +$2.1132, O4 +$0.8972, O5 +$0.3495, O6 $0; weighted **+$2.5721**. Immediate P10 terminal RONIC=`r` bound: O1 −$66.0794, O2 −$32.1722, O3 −$12.3050, O4 −$1.1193, O5/O6 $0; weighted **−$19.6306** |
| C5 | Outside discrepancy | **The investor-forum model values RDDT at $187 using a 13% rate, five growth cases, 40% incremental after-tax margin and undisclosed terminal multiples.** Quality: individual investor/blog. Its generic growth ladder is not a causal partition and its terminal values cannot be reproduced. Recommend rejection. | Rejected | No | Changing only `r` to 13%: O1 −$116.4870, O2 −$66.4885, O3 −$31.5089, O4 −$8.3436, O5 −$0.8653, O6 +$0.1878; weighted **−$42.4711 exact diagnostic** |
| C6 | Outside discrepancy | **Simply Wall St displays a $288.07 future-cash-flow value versus $121.67.** Quality: data aggregator/automated valuation. Company-specific discount, horizon, terminal and dilution inputs are unavailable. | Unresolved | No | Per-outcome effects not computable; headline substitution would be **+$166.40 diagnostic**, not a model effect |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-10 | Outside consensus, day-weighted and re-based | 4,222.047 | 1,378.589 | 6.683 |
| P1 ending 2027-11-10 | Probability-weighted model | 3,943.718 | 985.793 | 4.779 |
| P1 ending 2027-11-10 | O3 Profitable Core | 4,009.568 | 1,039.752 | 5.041 |
| P2 ending 2028-11-10 | Outside consensus, day-weighted and re-based | 5,247.057 | 1,738.139 | 8.427 |
| P2 ending 2028-11-10 | Probability-weighted model | 4,474.207 | 963.218 | 4.670 |
| P2 ending 2028-11-10 | O3 Profitable Core | 4,490.755 | 1,002.786 | 4.862 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-10 | +338.837 | +109.852 estimated annualized other income; consensus tax allocation unavailable | +55.099 | +173.885 residual |
| P2 ending 2028-11-10 | +735.354 | +109.852 estimated annualized other income; consensus tax allocation unavailable | +168.882 | +456.619 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Search referrals and AI Overviews | Drives O4; conditions O2, O3 and O5 | Already weighed: management reported accelerating search-referral declines and possible low-double-digit Q4 DAUq contraction. [Q3 shareholder letter, pp. 4–5](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm) | More persistent referral loss moves weight toward O4/O5; successful direct conversion moves it toward O2 |
| Logged-in transition | Drives O2; conditions O3–O5 | Already weighed: app/logged-in users provide more than 80% of monetization, but conversion under access restrictions is unproved | Successful retention and monetization support O2; lost reach or contribution supports O4/O5 |
| Ad pricing, targeting and performance | O2–O4 | Already weighed: Q3 price +34%, impressions +15%, clicks +50%, conversions more than tripled; advertiser contracts remain short | Durable cohort returns support O2/O3 margins; weak repeatability supports O4 |
| Shopify, Smartly, HubSpot, CRM and measurement integrations | O2–O4 | **Missing explicitly; added by C2.** Primary announcements establish available or beta integrations, but only selected campaign results | Supports lower-funnel execution inside O2/O3; no probability change without advertiser-cohort evidence |
| Data-license renewals and access control | Drives O1; conditions O2–O5 | Already weighed: two partners represent substantially all contract value and renewals are approaching | Long-duration recurring contracts and enforceable access support O1; non-renewal remains inside O2–O5 |
| Unauthorized scraping and litigation | O1/O5 | Already weighed; legal claims and technical controls are current but final enforceability is unresolved | Successful enforcement supports O1; ineffective control erodes the data moat and supports O5 |
| Reddit Reviews, onsite search ads and shopping | O2/O3 | Already weighed: recent rollout or limited test, without independent revenue or adoption history | Material direct use and advertising revenue support O2/O3; otherwise no effect |
| Feed redesign, WAU-to-DAU conversion, paid acquisition and translation | O2–O4 | Already weighed; app retention and international growth improved, but paid-user and translated-content economics remain early | Durable direct retention supports O2; continuing external dependence supports O4 |
| Content and moderator health | O2/O3/O5 | Already weighed: content additions remain strong, while contributor concentration and volunteer reliance are erosion channels | Sustained contribution supports the network moat; persistent declines trigger O5 |
| Cloud, hosting and richer-media costs | O2–O5 margins | **Under-argued externally:** Morningstar identified hosting pressure; filings disclose cloud commitments but no unit-cost curve | Higher costs reduce owner-cash margins; insufficient evidence to replace modeled margins |
| DSA, age assurance and privacy | O2/O3/O5 | Already weighed: VLOP duties, UK enforcement and login-related friction are current | Operating cost or reach effects are assigned by the resulting outcome; not a standalone outcome |
| SBC and insider selling | All operating outcomes | Absent from the prior outside-topic table but already incorporated: SBC is expensed and shares are held constant by policy; reported fully diluted shares fell 0.3% sequentially | No model change; sustained net dilution beyond the constant-share convention would require primary share evidence |
| Product leadership transition | All operating outcomes | Already weighed: CPO departed during the feed/login redesign | Execution condition only; classified by the operating result |
| Macroeconomic advertising competition | O2–O5 | Already weighed as cross-cutting | Weaker budgets favor larger platforms and compress Reddit’s growth/margins; not a separate outcome |
| S&P 500 inclusion | None | Company announcement, but absent appropriately because index inclusion changes technical demand rather than owner cash | Rejected; market demand and price do not enter the DCF |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar 2025 DCF, $140 fair value | Share count 206.270303m → 202m | **+$2.5721 weighted** | Not applied; primary evidence supports 206.3m |
| Morningstar three-stage methodology | Terminal RONIC set immediately to `r` after P10 | **−$19.6306 weighted bound** | Exact moat-fade duration, stage-two growth and WACC unavailable |
| Morningstar three-stage methodology | Explicit forecast and moat-life convention | — | Reddit report does not disclose the exact Stage I/II lengths or terminal transition |
| Investor forum five-scenario model, $187 | Discount rate 9.39% → 13% | **−$42.4711 weighted**, producing $79.1974 | Five-year terminal multiples and scenario cash flows unavailable |
| Investor forum five-scenario model | Five-year horizon and growth-scaled terminal multiple | — | Scenario-specific multiples are not disclosed |
| Faircurve, $96.61 | Peer/own forward-EV/EBITDA simulation | — | No compatible DCF horizon, RONIC, moat-life or discount convention; method partly follows market price |
| Simply Wall St, $288.07 future-cash-flow value | DCF convention | — | Company-specific rate, horizon, terminal return, moat life and share count unavailable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Data Tollgate | 8% | **$282.63** |
| O2 | Direct Habit | 28% | **$177.56** |
| O3 | Profitable Core | 42% | **$99.96** |
| O4 | Distribution Trap | 15% | **$42.44** |
| O5 | Platform Erosion | 6% | **$16.53** |
| O6 | Corporate Failure | 1% | **$0.00** |
| **Total** |  | **100%** | **$121.67** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| C2 | O2 | 28% → 28% | $177.56 → $177.56 |
| C2 | O3 | 42% → 42% | $99.96 → $99.96 |
| C2 | O4 | 15% → 15% | $42.44 → $42.44 |