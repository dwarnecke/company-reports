# AAPL refutation — November 9, 2026

The model’s arithmetic holds, but its first-period operating-expense assumption does not. Rebuilding every outcome independently reproduced the published values, discounting, terminal values, balance sheets and partition tests. The supported correction is upward: period-one R&D plus SG&A was materially higher than management’s current guidance and the historical run rate without a sourced explanation. Correcting that assumption raises the probability-weighted scenario value from **$123.88 to $124.55 per share**.

No outcome or probability changes. No market quote, analyst estimate, price target or reverse DCF entered the analysis.

`S` denotes a sourced fact, `D` a derived calculation and `J` a judgment. Dollar amounts are US$ billions unless stated otherwise. Sources were rechecked through November 9, 2026, 14:35 CST.

## Findings

### R1 — Period-one operating expense was unsupported and too high

Apple guided December-quarter operating expense to **$20.4–$20.8 billion**, or approximately 11%–13% above the prior-year quarter. The model used period-one R&D plus SG&A of:

| Outcome | Modeled P1 operating expense | Increase over FY2026’s $75.539b |
|---|---:|---:|
| O1 | 93.635 | 24.0% |
| O2 | 103.198 | 36.6% |
| O3 | 97.795 | 29.5% |
| O4 | 96.854 | 28.2% |
| O5 | 91.207 | 20.7% |

The assumptions were also 19%–34% above the latest September-quarter annualized run rate of `$19.189b × 4 = $76.756b`. Although the prescribed period-one comparison table did not require a separate operating-expense row, the model did not reconcile these amounts to management’s material current guidance.

The correction uses the $20.6 billion guidance midpoint and extends its 12.084% year-over-year growth rate across the remaining seasonal quarters:

- FY2026 quarterly operating expense: Q1 $18.379b, Q2 $18.896b, Q3 $19.075b and Q4 $19.189b. **[S except Q2, which is D]**
- Guided growth factor: `$20.600 / $18.379 = 1.12084444`. **[D]**
- Corrected November 9, 2026–November 9, 2027 operating expense:

\[
(7/13)(20.600)+1.12084444(18.896+19.075+19.189)
 +(6/13)(20.600)(1.12084444)=85.816.
\]

This is a central estimate, not company full-year guidance. It is nevertheless better anchored than the original 20.7%–36.6% increases. Outcome-specific expense paths resume in period 2.

Sources: [Apple FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), operating expenses pp.25–26 and statements pp.32–36; [FY2026 Q1 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000006/aapl-20251227.htm), statements of operations; [FY2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), statements and nine-month operating expenses; Apple management, [FY2026 Q4 call transcript](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/), outlook around lines 174–177. Retrieved November 9, 2026.

### R2 — Working-capital calibration mixes two definitions

The historical benchmark is broad cash-flow working-capital/timing investment, while the forecast rolls a narrower balance-sheet operating-NWC ratio. That mismatch produces period-one modeled working-capital releases of $3.340b, $2.548b, $0.673b and $1.433b in O1–O4, versus a $0.340b investment in O5.

Apple’s broad historical WC/revenue figures were volatile: `(0.30)%`, `1.72%`, `(0.93)%`, `6.01%` and `3.10%` in FY2022–FY2026. FY2026 alone required $14.858b. The definition mismatch is confirmed, but the history does not establish that a release is wrong: Apple’s receivables, inventory, other assets and supplier liabilities have substantial timing effects.

Replacing the modeled first-period changes with the five-year median of 1.72% of revenue would reduce per-share values by approximately $0.03–$0.05, and the weighted value by **$0.04**, under the policy’s 93.95% debt-funding rule. This sensitivity is not applied.

Source: Apple FY2022–FY2026 Forms 10-K, cash-flow statements; [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), cash flows pp.35–36.

### R3 — Terminal excess returns have only qualitative moat support

The terminal returns on new capital reproduce at 55.17% in O1, 42.29% in O2, 29.02% in O3 and 23.90% in O4, all above the 9.27% hurdle. The model appropriately relied only on Research’s structural “premium preference and trust” moat and did not use installed base, scale, current margins or R&D spending as independent moats.

The weakness is magnitude and duration. The CMA’s primary evidence supports premium-user reluctance to switch over approximately five years, not a quantified 24%–55% return beyond year 10. Research also found independent satisfaction evidence that placed Samsung slightly ahead of Apple, which is contrary evidence against an unassailable preference advantage.

Forcing terminal return on new capital down to `r`, while retaining the operating paths, would change O1 by `−$2.20`, O2 by `−$1.13`, O3 by `−$0.46`, O4 by `−$0.31`, O5 by `$0.00`, and the weighted value by approximately `−$1.11`. This is not applied because the evidence does not establish that the moat disappears or identify a uniquely supportable replacement return.

Sources: UK CMA, [Apple mobile-platform final decision](https://assets.publishing.service.gov.uk/media/68fb86f430c331c88be6f0cb/Final_decision_report.pdf), p.116 ¶¶6.55–6.57; ACSI, [2026 Telecommunications Study](https://theacsi.com/news-and-resources/press-releases/2026/05/19/press-release-telecommunications-cell-phone-and-smartwatch-study-2026/), methodology and brand tables. The CMA finding is primary regulatory evidence; ACSI is outside contrary evidence.

### R4 — Period-one revenue components were back-solved

The model first selected each twelve-month period-one revenue total, fixed the guided December quarter and the following December quarter, and then scaled the intervening March, June and September quarters to make the total add up. Thus the quarterly components do not independently produce the annual forecast.

This is a confirmed construction weakness, but not a demonstrated valuation error. Management supplied no March–September 2027 guidance, and the annual totals remain consistent with the outcome-specific segment drivers. There is no evidence-supported alternative value to apply.

## Applied correction

R1 changes only period-one R&D plus SG&A and the resulting net income and owner cash. Revenue, gross profit, D&A, capex, working capital, other reinvestment, borrowing, terminal assumptions and periods 2–10 remain unchanged.

At the modeled 17% tax rate:

\[
\Delta NI=(\text{modeled P1 OpEx}-85.816420)(1-17\%).
\]

Because expense does not enter modeled net investment, net borrowing is unchanged. The per-share effect is:

\[
\Delta V=\frac{\Delta NI}{1.0927\times14{,}590.553}.
\]

| Outcome | P1 NI before | P1 NI after | P1 owner cash before | P1 owner cash after | Value before | Value after | Corrected zero-borrowing value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 119.963 | 126.453 | 119.819 | 126.309 | 185.24 | **185.65** | 177.57 |
| O2 | 106.509 | 120.935 | 106.570 | 120.996 | 129.62 | **130.53** | 125.09 |
| O3 | 112.102 | 122.044 | 111.990 | 121.932 | 85.06 | **85.69** | 81.51 |
| O4 | 108.026 | 117.187 | 107.465 | 116.626 | 80.21 | **80.78** | 75.40 |
| O5 | 110.264 | 114.738 | 110.212 | 114.687 | 32.60 | **32.88** | 31.78 |
| O6 | — | — | — | — | 0.00 | **0.00** | 0.00 |

## Reverification

### Security and intervening evidence

The security remains **Apple Inc. common stock, Nasdaq Global Select Market, ticker AAPL**. Apple reports one publicly traded common class relevant to the ticker. Valuation date remains **November 9, 2026**, obtained with `Get-Date`.

The [Apple SEC filing listing](https://investor.apple.com/investor-relations/sec-filings/) and [Apple Newsroom archive](https://www.apple.com/newsroom/archive/) were checked through 14:35 CST. No financial filing or operating announcement published after the valuation date altered an outcome. The latest operating filing remains the November 3, 2026 Form 10-K; subsequent ownership or prospectus filings did not change the operating evidence.

### TTM baseline and bridge

There was no FY2027 interim filing at the valuation date. The roll-forward therefore uses the FY2025 base plus the complete FY2026 52-week period less the corresponding FY2025 period:

| Line | FY2025 base | Current FY2026 52 weeks | Prior FY2025 52 weeks | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 416.161 | 478.834 | (416.161) | **478.834** |
| Net income attributable to common | 112.010 | 132.175 | (112.010) | **132.175** |
| D&A | 11.698 | 13.423 | (11.698) | **13.423** |
| Capex | 12.715 | 9.041 | (12.715) | **9.041** |
| WC/timing investment | 25.000 | 14.858 | (25.000) | **14.858** |

The owner-cash bridge independently reproduces:

\[
132.175+13.423-9.041-14.858+(-18.307)=\mathbf{103.392}.
\]

The `−$18.307b` net borrowing consists of term-debt repayment and the net commercial-paper reduction. SBC remains in net income and is not added back. The $2.389b net “other investing” outflow remains unidentified; treating all of it as reinvestment would lower the bridge to $101.003b, but the filing does not establish its composition.

The FY2026 tariff refund affected approximately one point of September-quarter gross margin. The model normalized it out of the run-rate comparison and selected forecast margins independently, so it did not create a reproduced valuation error. FY2024 and FY2025 State Aid tax items lie outside the TTM period.

Source: [Apple FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), MD&A pp.24–29, statements pp.32–36 and debt Note 10 pp.48–49; [Apple FY2026 Q4 results](https://www.apple.com/sg/newsroom/2026/11/apple-reports-fourth-quarter-results/), results and tariff discussion.

### Rate and DCF arithmetic

The common hurdle independently reproduces:

- Treasury nominal ten-year par yield: **4.8600%**, November 6, 2026. **[S]** [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/06/2026 row and 10-Year column.
- Damodaran trailing-twelve-month adjusted-payout implied U.S. ERP: **4.4100%**, November 1, 2026. **[S]** [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 observation.
- `r = 0.0486 + 0.0441 = 0.0927`, or **9.2700%**. **[D]**

Repeated decimal multiplication gives period-one and period-ten discount factors of 1.0927 and approximately 2.4267. Independent reconstruction from the segment drivers produced:

| Outcome | PV of P1–P10 owner cash | Terminal owner cash | Terminal value | PV terminal | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,040.560 | 228.987 | 3,968.574 | 1,635.404 | 2,702.787 | 185.242288 |
| O2 | 830.193 | 157.364 | 2,509.787 | 1,034.254 | 1,891.272 | 129.623031 |
| O3 | 649.780 | 92.737 | 1,369.830 | 564.491 | 1,241.095 | 85.061554 |
| O4 | 626.485 | 91.202 | 1,254.501 | 516.965 | 1,170.274 | 80.207657 |
| O5 | 367.753 | 17.262 | 196.833 | 81.112 | 475.689 | 32.602560 |
| O6 | — | — | — | — | 0 | 0 |

Every ten-year operating balance sheet had a zero asset-side and financing-side balancing difference at the script’s displayed precision. Debt was counted once: opening debt reduced excess assets, future net borrowing entered owner cash, and closing debt was not subtracted again.

The diluted count remains 14,590.553 million, comprising 14,532.182 million cover-page shares on October 23, 2026 plus 58.371 million of FY2026 GAAP incremental dilution. This remains a proxy rather than a complete valuation-date treasury-stock calculation.

Excess assets remain `$136.935b cash and securities − $30.000b operating minimum − $80.111b debt = $26.824b`. The operating-cash minimum is explicitly a judgment. No evidence established a different amount.

### Period-one tests

The modeled full December-quarter revenue ranges from $153.819b to $158.132b, inside management’s 7%–10% growth range from the prior $143.756b quarter. Gross-margin and tax paths also begin within or close to management’s 45%–46% and approximately 17% guidance.

Capex remains much higher than the latest annualized run rate:

| Outcome | P1 capex | Latest-quarter annualized | Difference |
|---|---:|---:|---:|
| O1 | 17.687 | 8.968 | +97% |
| O2 | 14.305 | 8.968 | +60% |
| O3 | 14.188 | 8.968 | +58% |
| O4 | 20.390 | 8.968 | +127% |
| O5 | 12.668 | 8.968 | +41% |

These assumptions exceed Apple’s FY2022–FY2026 capex/revenue range of 1.89%–3.06%, but correspond to the model’s AI, data-center and infrastructure mechanisms. Apple’s manufacturing purchase obligations are not equivalent to capex, which the original model acknowledged. No company capex target exists to prove the modeled paths wrong, so no correction is applied.

D&A of $14.188b–$15.086b is reasonably close to the latest $13.800b annualized run rate. The period-one tax rate equals guidance. The missing September 27–November 8 cash movement remains a timing limitation, not a reproduced double count.

### Partition and probabilities

The ordered rule remains:

1. O6 Solvency failure.
2. O5 Interface loss.
3. O3 Regulated platform.
4. O4 Compute squeeze.
5. O1 Ecosystem renewal.
6. O2 residual Durable incumbency.

The precedence rule eliminates overlap, and O2 captures every residual future. Cross-cutting shocks are assigned by their lasting mechanism under the same order.

Independent schedule testing assigned every representative path to its stated outcome:

| Forecast path | O5 test | O3 test | O4 test | O1 test | Assigned |
|---|---:|---:|---:|---:|---|
| O1 | 0 | 0 | 0 | 1 | O1 |
| O2 | 0 | 0 | 0 | 0 | O2 |
| O3 | 0 | 1 | 0 | 0 | O3 |
| O4 | 0 | 0 | 1 | 0 | O4 |
| O5 | 1 | 0 | 0 | 0 | O5 |
| O6 | — | — | — | — | O6 absorbing event |

The probabilities sum to exactly `1.000000000000`. R1 affects only period 1, so it does not change the consecutive period-8–10 or period-9–10 tests. No sourced finding contradicts an outcome rationale or requires a probability change.

### Fade and terminal checks

Holding period-five operating ratios through periods 6–10 independently reproduced:

| Outcome | Modeled value | P5-ratios-held value | Difference |
|---|---:|---:|---:|
| O1 | 185.24 | 182.67 | (2.58) |
| O2 | 129.62 | 134.43 | +4.81 |
| O3 | 85.06 | 92.70 | +7.64 |
| O4 | 80.21 | 88.19 | +7.98 |
| O5 | 32.60 | 41.26 | +8.66 |

Thus most modeled fades are value-reducing rather than optimistic. O1’s later margin improvement is partly offset by higher expense and reinvestment. The calculation reproduces; only the evidentiary support for terminal return magnitude remains unresolved under R3.

## Source record

| Publisher and document | Precise locator |
|---|---|
| SEC/Apple, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Cover; MD&A pp.24–29; statements pp.32–36; operating expenses pp.25–26; debt pp.48–49; segments pp.51–53 |
| SEC/Apple, [FY2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm) | Statements pp.5–8; nine-month operating expenses and cash flows |
| SEC/Apple, [FY2026 Q1 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000006/aapl-20251227.htm) | Statements of operations and cash flows |
| Apple, [FY2026 Q4 results](https://www.apple.com/sg/newsroom/2026/11/apple-reports-fourth-quarter-results/) | Results paragraph and tariff-refund discussion |
| Apple management, [FY2026 Q4 call transcript](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) | Outlook around lines 174–177; company-participant statements, transcript hosted by StockAnalysis/Quartr |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 6, 2026 row, 10-Year column |
| Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout observation |
| UK CMA, [Apple mobile-platform final decision](https://assets.publishing.service.gov.uk/media/68fb86f430c331c88be6f0cb/Final_decision_report.pdf) | p.116 ¶¶6.55–6.57 |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | P1 R&D plus SG&A of $91.207b–$103.198b ignored Apple’s $20.4b–$20.8b December-quarter guide and implied growth materially above the guided 11%–13% rate. Replace P1 operating expense with the $85.816b evidence-anchored central estimate; retain scenario-specific paths from P2. | **Confirmed** | **Yes** | Estimate: O1 `+$0.41`; O2 `+$0.90`; O3 `+$0.62`; O4 `+$0.57`; O5 `+$0.28`; O6 `$0.00`; weighted `+$0.67` |
| R2 | Assumption | Forecast WC uses point-in-time operating NWC while historical calibration uses broader cash-flow timing investment. The inconsistency is real, but five-year volatility does not establish the correct direction. | **Partly confirmed** | No | Estimate if P1 WC equals the 1.72% historical median: O1 `−$0.05`; O2 `−$0.04`; O3 `−$0.04`; O4 `−$0.04`; O5 `−$0.03`; O6 `$0.00`; weighted `−$0.04` |
| R3 | Assumption | Terminal returns of 23.90%–55.17% rely on premium preference/trust, but the primary durability evidence spans about five years and does not quantify those returns beyond year 10. Evidence does not establish that the moat ends. | **Unresolved** | No | Estimate if terminal return is forced to `r`: O1 `−$2.20`; O2 `−$1.13`; O3 `−$0.46`; O4 `−$0.31`; O5/O6 `$0.00`; weighted `−$1.11` |
| R4 | Assumption | P1 quarterly revenue components were back-solved from selected annual totals rather than independently forecast. Current-quarter guidance is met, but no primary source supplies the later quarters needed for a replacement. | **Confirmed** | No | Cannot be computed from available evidence; the existing annual totals can support multiple quarterly paths |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Ecosystem renewal | $185.242288 | $185.242288 |
| O2 Durable incumbency | $129.623031 | $129.623031 |
| O3 Regulated platform | $85.061554 | $85.061554 |
| O4 Compute squeeze | $80.207657 | $80.207657 |
| O5 Interface loss | $32.602560 | $32.602560 |
| O6 Solvency failure | $0.000000 | $0.000000 |
| Probability-weighted | $123.883794 | $123.883794 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem renewal | 23.0% | **$185.65** |
| O2 | Durable incumbency | 45.0% | **$130.53** |
| O3 | Regulated platform | 16.0% | **$85.69** |
| O4 | Compute squeeze | 9.0% | **$80.78** |
| O5 | Interface loss | 6.5% | **$32.88** |
| O6 | Solvency failure | 0.5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$124.55** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 23.0% → 23.0% | $185.24 → **$185.65** |
| R1 | O2 | 45.0% → 45.0% | $129.62 → **$130.53** |
| R1 | O3 | 16.0% → 16.0% | $85.06 → **$85.69** |
| R1 | O4 | 9.0% → 9.0% | $80.21 → **$80.78** |
| R1 | O5 | 6.5% → 6.5% | $32.60 → **$32.88** |

Probability-weighted scenario value: **$123.88 → $124.55 per share**.