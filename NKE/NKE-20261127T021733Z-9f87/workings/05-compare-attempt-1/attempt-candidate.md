# NIKE, Inc. — Compare

No comparison-stage correction is warranted. Primary evidence supports the operating risks identified by outside analysts, but those risks are already represented by O2 and O3. Neither consensus nor an outside valuation establishes a calculation error, missing outcome, or probability flaw. The probability-weighted fair value remains **$34.56 per share**.

All monetary figures are USD millions except per-share amounts. `[S]` means sourced, `[D]` derived, and `[J]` judgment. All sources were retrieved November 26, 2026. Calculations use `[decimal]` arithmetic and repeated division in `05-compare-rebase.ps1`; the known check reproduced `$100 / 1.10² = $82.644628`.

## Source quality and alignment

| Rank | Source class | Use and limitation |
|---|---|---|
| 1 | Nike and competitor filings, filed exhibits and official presentations | Primary evidence used to settle facts, guidance, competition, shares, liquidity and operating trends. |
| 2 | Named Morningstar equity research | Authored, method-aware outside research, but the October 19 report predates Nike’s November 17 Investor Day and does not disclose its complete Nike cash-flow schedule. |
| 3 | Sell-side research reported by Benzinga, Investing.com or other publishers | Useful evidence of analyst reasoning, but the original reports and full models were unavailable. |
| 4 | Consensus aggregators such as Tenet/Intrinio/FMP and StockAnalysis/S&P Global | Useful for the distribution of forecasts; accounting bases, analyst panels and implied share counts are inconsistent across series. |
| 5 | Rules-based reports, quantitative services, blogs and AI summaries | Used only where methods and dates were explicit. Opaque outputs were not treated as evidence against the model. |

The model and consensus were aligned to the November 26, 2026 valuation date, the run’s fixed 1,484.2 million diluted shares, and the model’s November-ending periods. Outside WACC-based FCFF models were not treated as directly equivalent to the run’s owner-cash-flow valuation at the required equity return.

## Consensus comparison

The selected consensus snapshot is dated November 24, 2026. It reports:

- FY2027 revenue of $42.8 billion and adjusted EPS of $1.28.
- FY2028 revenue of $42.3 billion and adjusted EPS of $1.32.
- FY2029 revenue of $43.7 billion and adjusted EPS of $1.76.

The respective revenue/EPS analyst counts are 30/29, 28/31 and 24/20. The FY2029 EPS range is especially wide at $1.26–$2.86. The aggregator also warns that net income and EPS imply different share counts because they come from different analyst panels. [Tenet Investing, “Nike Earnings Forecast,” full consensus table lines 355–401](https://tenetinvesting.com/stock/NKE/analyst).

Therefore:

- Revenue was rebased directly.
- EPS was rebased by calendar days.
- Net income was derived as rebased EPS multiplied by the run’s 1,484.2 million shares, rather than using the aggregator’s inconsistent net-income series.
- Period 1 uses 186/365 of FY2027 and 179/365 of FY2028.
- Period 2 uses 187/366 of FY2028 and 179/366 of FY2029.
- This assumes revenue and earnings accrue evenly within each fiscal year. Nike’s seasonal quarterly pattern makes that a limitation.

Consensus FY2028 EPS rising from $1.28 to $1.32 conflicts with Nike’s later primary guidance that FY2028 adjusted EPS should decline modestly. Nike also expects FY2028 revenue and operating margin to decline, with fiscal 2029 as the intended inflection. [NIKE, Investor Day transcript, lines 473–494](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript). The consensus snapshot may contain estimates that were not fully refreshed after Investor Day; it cannot override the primary guidance.

The probability-weighted model includes zero operating revenue and net income for the 5% O4 recovery state. Outside consensus is implicitly a going-concern forecast, which explains part of its larger gap from the probability-weighted figures. The earnings-gap decomposition consequently compares consensus with O1, the most likely individual outcome.

## Earnings-gap decomposition

Consensus minus O1 normalized net income is +$157.1 million in period 1 and +$133.0 million in period 2.

The basis estimate is the principal identifiable convention difference. The model excludes income earned on excess assets before adding those assets to equity value. Consensus EPS normally includes portfolio income. Nike reported $71 million of Q1 FY2027 investment-portfolio interest income on $8,368 million of cash and investments. Applying that quarterly yield to the run’s $6,378.27 million excess assets and taxing it at O1’s 21% rate produces approximately $171.0 million after tax per year. This is a derived diagnostic, not a disclosed consensus assumption. [NIKE, Q1 FY2027 Form 10-Q, Note 3, lines 343–370](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

Both O1 normalized income and management’s adjusted EPS framework exclude Pace restructuring charges from earnings; the model deducts those cash costs separately as reinvestment. Nike’s FY2027 adjusted EPS guidance of $1.15–$1.35 excludes approximately $0.15 per share of Pace restructuring expense. [NIKE, November 17, 2026 Form 8-K Exhibit 99.1, fiscal 2027 outlook](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000207/q2fy27exhibit991investorday.htm).

Other analyst adjustments are not disclosed and are not separately computable. They remain in the margin residual.

## Outside operating views

### Morningstar

Morningstar’s October 19 research assigns Nike a narrow moat and a $52.50 fair value. It forecasts an 8% FY2027 revenue decline, 5.9% operating margin, $1.16 EPS, approximately 3% sales CAGR over ten years and recovery to nearly a 14% operating margin. Its stated WACC is 9%. [Morningstar, “Nike Stock: We Cut Fair Value Estimate by 44% as Competition Intensifies,” Key Metrics and forecast sections](https://www.morningstar.com/stocks/nike-stock-we-slash-fair-value-estimate-by-44-competition-intensifies).

The near-term forecast is consistent with Nike’s subsequently reaffirmed high-single-digit revenue decline and approximately 6% adjusted margin. The long-term path lies between O1’s stronger recovery and O2’s mature-business path, rather than identifying a new cause or outcome.

Morningstar defines a narrow moat as an advantage likely to support excess returns for at least ten years and uses a separate moat-fade stage before returns reach WACC. [Morningstar, “Economic Moat Ratings: How Competitive Advantages Stack Up,” methodology section](https://www.morningstar.com/en-gb/business/insights/blog/equity-economic-moat-ratings). Nike’s filing confirms valuable trademarks, design and research capabilities, athlete relationships and global scale, but also identifies rapid preference changes and intense competition as significant risks. [NIKE, FY2026 Form 10-K, Business pp. 4–5, lines 264–288](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

Current results do not establish that these barriers will protect excess returns in every future. Q1 footwear units fell 5%, footwear ASP reduced revenue another percentage point, Direct fell 9% currency-neutral, and Greater China fell 26% currency-neutral. [NIKE, Q1 FY2027 Form 10-Q, MD&A lines 853–883 and 930–942](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm). Accordingly, the run continues to recognize an excess terminal return only in O1, where renewal of those barriers is the outcome’s cause.

### Post-Investor-Day sell-side views

BofA characterized Nike’s FY2031 targets as optimistic because they require both improved product relevance and substantial savings; it highlighted another eighteen months of deteriorating fundamentals and intense competition in China. JPMorgan calculated approximately $47.8 billion of FY2031 revenue from management’s framework. [Benzinga, “Nike Analysts Remain Bearish Despite ‘Full Stride Ahead’ Plan,” lines 49–65](https://www.benzinga.com/analyst-stock-ratings/price-target/26/11/63397995/nike-analysts-remain-bearish-despite-full-stride-ahead-plan-cite-sales-decline-in-fy28).

The primary evidence supports the risks, but the model already contains them:

- Nike expects Greater China to remain roughly flat from FY2027 to FY2031 and FY2028 revenue and margins to decline again.
- The 12%–14% FY2031 margin framework needs roughly 400 basis points each from Pace and improved marketplace economics, partly offset by as much as 300 basis points of input-cost pressure.
- O1 approximates management’s successful framework; O2 assumes cost progress without broad consumer renewal; O3 assumes sustained competitive loss.

[NIKE, Investor Day transcript, lines 480–508](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

Competitor evidence remains material. On reported 17.8% constant-currency Q3 growth, 24.8% DTC growth and strong expansion across footwear, apparel and regions. [On Holding, Q3 2026 Form 6-K Exhibit 99.1, lines 4–18 and 24–42](https://www.sec.gov/Archives/edgar/data/1858985/000185898526000025/a26q3-ex991xpressrelease.htm). This supports O3’s mechanism but is not new evidence: challenger fragmentation was already in the weigh-stage possibilities table and in O3’s 20% probability.

### Outside valuation methods

The required rate remains 9.26%: the November 25 nominal ten-year Treasury par yield was 4.85%, and Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 25 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premium update, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

Outside discount rates therefore do not justify changing the model:

- Morningstar uses a 9% WACC.
- RBC’s June 10 DCF reportedly used 8.5% WACC and 2.5% terminal growth. Its report preceded Nike’s FY2026 filing, Q1 FY2027 results and Investor Day. [Investing.com, “RBC downgrades Nike on slower-than-expected turnaround pace,” June 10, 2026](https://au.finance.yahoo.com/news/rbc-downgrades-nike-slower-expected-080017009.html).
- The Equity Note used an 8.3% WACC, 2.5% perpetuity growth, a five-year forecast and a terminal value averaged with an unsourced 15.7× exit multiple. Its financials stop at May 31, 2026, and it states that period matching and share-count provenance were not recorded. [The Equity Note, “Nike Valuation: WACC, Intrinsic Value and Cost of Capital Review,” valuation and “What drives this valuation” sections](https://theequitynote.com/reports/NKE).
- Trefis used a 9.10% WACC and 2.5% effective terminal growth in an FCFF model updated October 16. It did not disclose enough of the forecast to reconstruct owner cash flow. [Trefis, “Nike Valuation,” model assumptions](https://www.trefis.com/data/valuation/NKE?from=interactiveAnalysis).
- Stock Rover reports $29.75 from a forecasted cash-flow model but discloses neither rate, horizon, terminal growth nor forecast cash flows. [Stock Rover, November 22, 2026 report, fair value lines 85–96 and methodology lines 1030–1041](https://www.stockrover.com/html_reports/NKE/).

The bridge below changes only disclosed conventions under the run’s existing cash flows. Applying a WACC to the run’s owner cash flow is a mechanical diagnostic, not a reconstruction of an FCFF valuation. In O2 and O3, `R` moves with the substituted rate because run policy sets `R = r` when no terminal moat exists.

## Factual alignment

The Equity Note uses 1,482.9 million diluted shares and $4.1 billion of “net debt.” The latest filing instead reports 1,484.2 million diluted weighted-average shares, $7,893 million of debt, and $8,368 million of cash and short-term investments. [NIKE, Q1 FY2027 Form 10-Q, income statement lines 98–116 and balance sheet lines 148–186](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

The run’s $6,378.27 million excess-assets figure is not simple net cash: it removes the October dividend and a 3% minimum operating-cash judgment. The outside $4.1 billion net-debt figure therefore uses a different cash-flow and balance-sheet convention as well as an earlier reporting date.

No outside source identified a missed transaction, liability, dilution event or post-valuation filing. Refute findings R1–R8 remain rejected.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Tier 4 consensus shows FY2028 adjusted EPS rising from $1.28 to $1.32, whereas Nike’s November 17 primary guidance says FY2028 EPS should decline modestly; after date and share rebasing, the remaining gap is an unresolved future judgment already represented across O1–O3. [Tenet consensus; Nike Investor Day] | Rejected | $0.00 |
| C2 | Outside discrepancy | Tier 2 Morningstar assigns a current narrow moat and forecasts 3% decade sales growth and nearly 14% margin, but Nike’s filings and competitor results do not prove that excess returns are protected in every outcome; the view maps to O1/O2 rather than adding an outcome. [Morningstar October 19; Nike 10-K and Q1 10-Q; On Q3 6-K] | Rejected | $0.00 |
| C3 | Outside discrepancy | Tier 3 BofA/JPMorgan criticism says the FY2031 framework is back-loaded and depends on product renewal, China stabilization and savings; Nike’s primary framework confirms those dependencies, and O2/O3 already carry failure risk, so no probability rationale is missing. [Benzinga November 18; Nike Investor Day] | Rejected | $0.00 |
| C4 | Outside discrepancy | Tiers 2–5 outside DCFs use 8.3%–9.1% WACCs, 2.5% terminal growth or opaque exit multiples, while the required primary-source rate is 4.85% Treasury plus 4.41% ERP = 9.26%; outside valuation outputs cannot change that convention. [Morningstar; RBC; Equity Note; Trefis; Treasury; Damodaran] | Rejected | $0.00 |
| C5 | Outside discrepancy | Tier 5 Equity Note uses 1,482.9 million shares and $4.1 billion net debt from an older snapshot with unrecorded provenance; the latest filing supports 1,484.2 million diluted shares, $7,893 million debt and $8,368 million liquid assets. [Equity Note; Nike Q1 10-Q] | Rejected | $0.00 |
| C6 | Outside discrepancy | Tier 5 Stock Rover’s $29.75 fair value states only that it uses forecasted discounted cash flow and omits the rate, horizon, cash flows and terminal assumptions; it supplies no testable primary-source contradiction. [Stock Rover November 22 report] | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 26, 2027 | Probability-weighted model, including O4 at zero `[D]` | $38,810.4 | $1,391.3 | $0.9374 |
| P1 ending Nov. 26, 2027 | Most likely outcome O1 `[D]` | $41,983.8 | $1,771.8 | $1.1938 |
| P1 ending Nov. 26, 2027 | Consensus rebased from FY2027/FY2028 `[D]` | $42,554.8 | $1,928.9 | $1.2996 |
| P2 ending Nov. 26, 2028 | Probability-weighted model, including O4 at zero `[D]` | $37,090.9 | $1,562.7 | $1.0529 |
| P2 ending Nov. 26, 2028 | Most likely outcome O1 `[D]` | $41,138.3 | $2,145.5 | $1.4456 |
| P2 ending Nov. 26, 2028 | Consensus rebased from FY2028/FY2029 `[D]` | $42,984.7 | $2,278.5 | $1.5352 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1: consensus minus O1 | **+$157.1** | **+$171.0** `[D/J]`: estimated after-tax income on excess assets that the model removes; other analyst adjustments not computable | **+$24.1** `[D]`: $571.0 higher revenue at O1’s 4.220% net margin | **-$38.0** `[D residual]` |
| P2: consensus minus O1 | **+$133.0** | **+$171.0** `[D/J]`: same static excess-asset-income estimate; actual future portfolio balance not computable | **+$96.3** `[D]`: $1,846.4 higher revenue at O1’s 5.215% net margin | **-$134.3** `[D residual]` |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar, $52.50 fair value | Substitute 9.00% cited WACC for 9.26%, holding run cash flows and `g`; diagnostic value becomes $36.07 | **+$1.52** | Nike-specific FCFF schedule, RONIC, narrow-moat fade length and reinvestment path |
| Morningstar, $52.50 fair value | Substitute its 3% decade sales CAGR and nearly 14% year-10 margin | — | No segment, annual cost, reinvestment, tax or debt schedules with which to change one convention |
| RBC, $50 DCF | Substitute 8.50% WACC for 9.26%; diagnostic value becomes $39.44 | **+$4.89** | Full FCFF forecast and share/debt basis |
| RBC, $50 DCF | Then substitute 2.50% terminal growth for 3.80%; diagnostic value becomes $35.55 | **-$3.90** | Any terminal return-on-new-capital or moat assumption |
| Equity Note, $50.34 DCF | Substitute 8.30% WACC for 9.26%; diagnostic value becomes $40.99 | **+$6.43** | Its analyst-anchored five-year annual cash flows |
| Equity Note, $50.34 DCF | Then substitute 2.50% terminal growth for 3.80%; diagnostic value becomes $36.68 | **-$4.31** | The separate effect of its five-year rather than ten-year horizon |
| Equity Note, $50.34 DCF | Then substitute 1,482.9 million shares for 1,484.2 million; diagnostic value becomes $36.72 | **+$0.03** | Its $4.1 billion net-debt convention and FCFF-to-equity bridge |
| Equity Note, $50.34 DCF | Add its 50% blend with an unsourced 15.7× exit multiple | — | Exit-multiple source and the enterprise metric to which the multiple was applied |
| Trefis, $41.43 DCF | Substitute 9.10% WACC for 9.26%; diagnostic value becomes $35.47 | **+$0.92** | Full FCFF forecast |
| Trefis, $41.43 DCF | Then substitute 2.50% terminal growth for 3.80%; diagnostic value becomes $32.54 | **-$2.93** | Return on new capital, reinvestment and debt/share bridge |
| Stock Rover, $29.75 fair value | No disclosed convention can be substituted | — | Discount rate, horizon, terminal growth, forecast cash flows and share basis |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | Not applicable | Not applicable | Not applicable | No outcome changed in this stage |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Performance renewal | 0.40 | **$52.23** |
| O2 | Managed maturity | 0.35 | **$30.83** |
| O3 | Brand erosion | 0.20 | **$14.38** |
| O4 | Forced reset | 0.05 | **$0.00** |
| **Probability-weighted conclusion** | **Fair value per share** | **1.00** | **$34.56** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No adopted discrepancies | — | No change | No change |