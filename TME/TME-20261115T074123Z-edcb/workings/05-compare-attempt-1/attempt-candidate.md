# TME — Compare stage

No outside disagreement is supported strongly enough by primary evidence to change the Refute-stage model. Outcomes, probabilities, and the probability-weighted value remain **US$14.17 per ADS**.

The principal outside disagreement is earnings timing: re-based consensus exceeds the highest-probability O2 outcome by RMB1.46 billion in period 1 and RMB2.59 billion in period 2. Most of the first-period gap is explainable by investment income excluded from the DCF because the associated assets are valued separately. The second-period residual margin gap remains unresolved because consensus assumptions are unavailable and TME had not reported Q3 2026 by the valuation date.

Calculations are reproduced in [05-compare-diagnostics.ps1](/C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/05-compare-diagnostics.ps1). Amounts are RMB millions unless stated otherwise. `[F]` denotes a sourced fact, `[D]` a calculation, and `[J]` a judgment.

## Outside-research alignment

| Source | Quality | Date and method | Alignment with this run |
|---|---|---|---|
| TME filings, releases, contracts and SAMR decisions | Primary; highest | Through November 15, 2026 | Determines every adopted fact. No Q3 2026 results were available before the valuation date. |
| Morningstar full equity report | Professional independent research | June 11, 2025; FCFF/WACC; Stage I plus fade to year 15; narrow moat; US$21.50 FVE | Detailed but stale. Uses 9.4% WACC and 3,194m projected ordinary shares, equivalent to 1,597m ADSs. |
| Morningstar 2026 summaries | Professional independent research | May–August 2026; current detailed schedules inaccessible; a public article states US$30 FVE | Topics are usable as leads; the current fair value cannot be bridged because its schedules and current assumptions are unavailable. |
| MarketScreener estimates | Data aggregator | Current FY2026–FY2028 revenue and IFRS net-income estimates; quarterly detail through FY2027 | Used for the consensus diagnostic after rebasing to the run’s half-Q4 periods and ADS count. Analyst identities and detailed assumptions are unavailable. |
| StockAnalysis/S&P Global data | Data aggregator | Updated August 17 and checked November 12, 2026 | Its FY2026 RMB35.36bn revenue and RMB9.03bn net income match the MarketScreener series, but its EPS is explicitly non-GAAP and per ordinary share. It was not used as IFRS ADS EPS. |
| Sell-side rating and target summaries | Sell-side summaries, underlying reports inaccessible | Mostly August 2026 | Coverage gap disclosed. Price targets and ratings were excluded from the DCF. |
| Blogs and practitioner forums | Low | Various | Used only to identify traffic, SVIP and Ximalaya questions already investigated in primary evidence. |

## Findings

### Consensus is above the model, but its path is not primary evidence

MarketScreener’s calendar-year estimates are:

| Fiscal year | Revenue | Net income |
|---|---:|---:|
| 2026 | 35,356 | 9,032 |
| 2027 | 38,173 | 9,728 |
| 2028 | 40,826 | 10,875 |

Its quarterly estimates allow period 1 to be rebased directly as:

```text
P1 revenue =
    0.5 × Q4 2026
  + Q1–Q3 2027
  + 0.5 × Q4 2027
  = 0.5 × 9,319 + 8,582 + 9,782 + 9,980 + 0.5 × 10,174
  = RMB38,090.5m [D]

P1 net income =
    0.5 × 2,262 + 2,063 + 2,476 + 2,501 + 0.5 × 2,618
  = RMB9,480.0m [D]
```

For period 2, FY2028 Q4 is unavailable. It is estimated at the FY2027 Q4/FY share:

```text
FY2028 Q4 revenue =
    40,826 × (10,174 / 38,173)
  = RMB10,881.1m [D/J]

P2 revenue =
    0.5 × 10,174 + 40,826 - 0.5 × 10,881.1
  = RMB40,472.5m [D/J]

FY2028 Q4 net income =
    10,875 × (2,618 / 9,728)
  = RMB2,926.7m [D/J]

P2 net income =
    0.5 × 2,618 + 10,875 - 0.5 × 2,926.7
  = RMB10,720.7m [D/J]
```

EPS is derived from net income using the run’s 1,566.196198 million ADSs, not an aggregator’s mixed IFRS/non-GAAP EPS. TME’s H1 filing reports 3,132,392,396 diluted ordinary shares and two ordinary shares per ADS. [TME H1 2026 interim information, Note 12, F-14](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

No model change follows. Consensus does not disclose segment drivers, reinvestment, financing, or terminal economics, and no new company filing establishes that its operating path is superior to O2.

### Most of the period-1 net-income gap is basis

The DCF excludes earnings on separately valued cash and investments. H1 2026 contained:

```text
Interest income                         475
Investment dividends                   107
Investment fair-value gain              11
Net gains on equity investments          2
Equity-method profit                    30
                                     -----
Six-month pre-tax total                625
Annualized                           1,250
```

The filing reports these amounts in its income statement, Note 9, and equity-method note. [TME H1 2026 interim information, F-2, F-12 and F-16](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

Applying the outcome tax rate and 97.3% common ownership produces an estimated basis difference of RMB1,009.5 million in P1 and RMB1,003.4 million in P2 `[D/J]`. Investment earnings are volatile, so these are diagnostic estimates rather than forecasts.

### Morningstar’s growth forecast is stale

Morningstar’s June 2025 model forecast FY2026 revenue of RMB42,515 million, FY2027 revenue of RMB46,953 million, and FY2029 revenue of RMB57,174 million. It expected five-year revenue and net-income CAGRs of 19% and 26%, respectively. [Morningstar, *Tencent Music Equity Analyst Report*, pp.5 and 14](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0001F6GW_20250610_RT.pdf).

Current primary evidence does not support importing that path:

- H1 2026 revenue was RMB16,828 million `[F]`.
- Q2 revenue grew 5.8%, but Ximalaya contributed RMB407 million; excluding it, revenue grew approximately 1.0% `[D]`.
- Social-entertainment revenue declined 16.4%.
- Ximalaya increased content costs and acquired-intangible amortization.
- TME acknowledged traffic pressure and slowing music-related growth.

[TME Q2 2026 results, financial highlights and review](https://ir.tencentmusic.com/2026-08-11-Tencent-Music-Entertainment-Group-Announces-Second-Quarter-2026-Unaudited-Financial-Results?asPDF=1).

The old report correctly identified Ximalaya, subscription monetization and Tencent distribution as important topics, but its operating path is rejected as a model correction.

### Morningstar’s narrow moat remains unsupported as a terminal assumption

Morningstar attributes a narrow moat to:

- TME’s listening data and recommendation algorithms;
- a two-sided listener/content-producer network;
- Tencent and Weixin integration; and
- approximately ten years of expected excess returns.

Its report says recommendation-driven listening accounts for 40% of streams and describes TME’s data as creating “data lock-in.” [Morningstar report, pp.4–5](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0001F6GW_20250610_RT.pdf).

The product benefits may be real, but the required barrier is not demonstrated:

- TME’s music MAU declined while rival traffic pressure increased.
- Users can multi-home and do not lose owned data, money or training by switching.
- NetEase and Soda Music operate their own recommendation and community systems.
- SAMR ended broad exclusive-music arrangements.
- Major-label licences are generally non-exclusive.
- The Tencent cooperation agreement is contractual but time-boxed through 2028.

The Tencent agreement remains the identified distribution moat during its term; the broader data/network claim remains product merit or a possible outcome mechanism, not a demonstrated structural barrier beyond P10. [TME–Tencent Business Cooperation Agreement, §§2.1, 3.2–3.3 and 4.2](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm); [SAMR 2021 music-copyright order](https://www.samr.gov.cn/xw/zj/art/2023/art_7fe51000dd5c47d993d775b504621805.html).

No terminal return in the model exceeds `r`, so no correction follows.

### Method bridges do not validate either valuation

Morningstar’s full report used:

```text
WACC                                9.4%
Stage II EBI growth                 6.0%
Stage II investment rate           15.0%
Implied Stage II RONIC             40.0%
Perpetuity year                       15
Projected diluted ordinary shares  3,194m
ADS equivalent                     1,597m
```

[Morningstar report, p.15](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0001F6GW_20250610_RT.pdf).

Applying individual conventions to the Refute-stage model gives:

- Changing only the discount rate from 9.56% to 9.4% raises weighted value by **$0.1770/ADS**.
- Changing only the denominator from 1,566.196 million to 1,597 million ADSs lowers it by **$0.2733/ADS**.
- Changing terminal return on new capital from 9%/8%/6%/5% to the run’s 9.56% cost of capital raises it by **$0.1212/ADS**.
- Merely extending the same terminal stream from P10 to P15 changes value by exactly **$0.00**; it only relabels five perpetuity receipts as explicit receipts.
- Morningstar’s actual five-year 6%/40% Stage II path is not independently reproducible within the owner-cash model without replacing growth, margins, reinvestment, leverage and the FCFF-to-equity bridge simultaneously.

These are diagnostics only. Morningstar discounts FCFF at WACC, while this run discounts common-owner cash at the prescribed equity hurdle. Neither its 9.4% rate nor its 40% Stage II RONIC is primary evidence about TME’s operating future.

## Topics review

No new primary evidence requires another outcome or probability. Two topics deserved clearer treatment:

1. **AI discovery and AI copyright risk.** TME is deploying AI agents within QQ Music, Kugou and Weixin, while also disclosing copyright and ownership complexity around AI-generated content. This is product execution and cross-cutting legal risk, not a separate outcome. No disclosed economics support a probability change.

2. **Record-label bargaining power.** Morningstar identifies the possibility that labels capture more streaming profit. TME’s Q2 costs rose with long-form content expansion, but no new label agreement, royalty-rate change or exclusive contract establishes a different margin path. It remains a condition inside O2 and O3.

## Sources

All sources were retrieved November 15, 2026, approximately 2:55–3:03 a.m. CST.

| Publisher and document | Precise locator | Use |
|---|---|---|
| MarketScreener, [TME Financial Calendar](https://www.marketscreener.com/quote/stock/TENCENT-MUSIC-ENTERTAINME-47515600/calendar/) | Annual table, FY2026–FY2028; quarterly table, Q4 2026–Q2 2028 | Revenue and net-income consensus |
| StockAnalysis, [TME Forecast](https://stockanalysis.com/stocks/tme/forecast/) | “Financial Forecast,” FY2026; methodology note | Independent aggregator basis check; identifies EPS as non-GAAP |
| Morningstar, [June 2025 Equity Analyst Report](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0001F6GW_20250610_RT.pdf) | pp.4–5, 14–15 and 19 | Growth, moat, DCF method, WACC, shares and fade assumptions |
| Morningstar, [Best Communication-Services Stocks](https://www.morningstar.com/stocks/best-communication-services-stocks-buy) | Tencent Music section | Public US$30 fair-value summary; detailed current schedules unavailable |
| TME, [H1 2026 interim information](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) | F-2; Notes 9, 12 and 14; F-12–F-16 | Investment-income basis and diluted shares |
| TME, [Q2 2026 results](https://ir.tencentmusic.com/2026-08-11-Tencent-Music-Entertainment-Group-Announces-Second-Quarter-2026-Unaudited-Financial-Results?asPDF=1) | Financial highlights, operating highlights and financial review | Current growth, Ximalaya, competition, AI and cost evidence |
| TME/Tencent, [Business Cooperation Agreement](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm) | §§2.1, 3.2–3.3 and 4.2 | Distribution mechanism and end condition |
| SAMR, [2021 TME music-copyright order](https://www.samr.gov.cn/xw/zj/art/2023/art_7fe51000dd5c47d993d775b504621805.html) | Findings and remedies | End of broad catalogue exclusivity |
| SAMR, [Ximalaya acquisition decision](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html) | §VI | Continuing pricing, licensing, creator and automobile-channel remedies |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | MarketScreener consensus, a data aggregator, is above O2 by RMB1,459.8m NI in P1 and RMB2,591.1m in P2. Assumptions are unavailable, and no pre-valuation primary filing settles the path. | **Unresolved** | No | Cannot compute a DCF effect without inventing segment growth, margins, reinvestment and terminal assumptions. |
| **C2** | Outside discrepancy | Morningstar’s June 2025 model forecast FY2026/FY2027 revenue of RMB42,515m/RMB46,953m. H1 2026 and Q2 organic growth provide contrary current evidence, and the forecast predates observed traffic pressure and integration costs. | **Rejected** | No | Cannot isolate: adopting it would replace the complete operating and reinvestment paths of O1–O3. |
| **C3** | Outside discrepancy | Morningstar classifies data, network effects and Tencent affiliation as a narrow moat supporting ten years of excess returns. Primary evidence demonstrates Tencent’s time-boxed distribution agreement but not data lock-in or a protected cross-platform network. | **Rejected** | No | Cannot compute the moat claim alone because Morningstar combines 6% EBI growth, 15% reinvestment and 40% Stage II RONIC. Terminal-RONIC-only diagnostic: O1 +$0.0775, O2 +$0.1186, O3 +$0.1531, O4 +$0.2418; weighted +$0.1212. |
| **C4** | Outside discrepancy | Morningstar used 9.4% WACC versus the policy’s 9.56% common-equity hurdle. This is an outside FCFF convention, not primary evidence changing `r`. | **Rejected** | No | Exact diagnostic: O1 +$0.2862, O2 +$0.1706, O3 +$0.0898, O4 +$0.0825; weighted **+$0.1770**. |
| **C5** | Outside discrepancy | Morningstar projected 3,194m ordinary shares, or 1,597m ADSs. Current primary evidence supports 1,566.196198m diluted ADS equivalents. | **Rejected** | No | Exact diagnostic: O1 −$0.3525, O2 −$0.2726, O3 −$0.2051, O4 −$0.1825; weighted **−$0.2733**. |
| **C6** | Outside discrepancy | Morningstar’s public 2026 article states a US$30 FVE, but its current detailed forecast, balance sheet, rate, fade and share assumptions are inaccessible. | **Unresolved** | No | Not computable; the current method inputs required for a one-convention-at-a-time bridge are unavailable. |

## Consensus

RMB millions except EPS, which is RMB per ADS on the run’s 1,566.196198 million diluted ADS count.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending Nov. 15, 2027 | Outside consensus | 38,090.5 | 9,480.0 | 6.05 |
| P1, ending Nov. 15, 2027 | Probability-weighted model | 36,419.0 | 7,853.6 | 5.01 |
| P1, ending Nov. 15, 2027 | O2 Premium defense | 36,400.0 | 8,020.2 | 5.12 |
| P2, ending Nov. 15, 2028 | Outside consensus | 40,472.5 `[D/J]` | 10,720.7 `[D/J]` | 6.85 |
| P2, ending Nov. 15, 2028 | Probability-weighted model | 37,298.8 | 7,514.8 | 4.80 |
| P2, ending Nov. 15, 2028 | O2 Premium defense | 37,480.0 | 8,129.6 | 5.19 |

## Gaps

Positive amounts mean outside consensus exceeds O2. Basis, scale and margin sum exactly to the net-income gap.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **1,459.8** | +1,009.5 from annualized after-tax investment/cash income excluded by the DCF | +372.5 from RMB1,690.5m additional revenue at O2’s 22.03% net margin | **+77.8 remainder** |
| P2 | **2,591.1** | +1,003.4 from the same run-rate basis at P2 tax | +649.1 from RMB2,992.5m additional revenue at O2’s 21.69% net margin | **+938.6 remainder** |

The P2 margin remainder is unresolved: the aggregator does not disclose whether it assumes lower content costs, Ximalaya synergies, different investment gains, non-IFRS adjustments, or another basis.

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Soda Music and casual-user traffic loss | O1/O2/O3 | Already weighed: management acknowledged traffic pressure and slower music growth; ByteDance distribution is observable, but outside MAU estimates remain unverified. | Determines whether Tencent distribution rebuilds the funnel, premium users merely offset leakage, or leakage reaches subscriptions. No change. |
| SVIP, subscribers and ARPPU | O1/O2/O3 | Already weighed: historical payer and ARPPU growth despite declining MAU; Q2 confirms continued SVIP contribution but gives no comparable count. | Strong sustained metrics support O1; resilience without renewed traffic supports O2; payer or ARPPU erosion supports O3. |
| Tencent/Weixin distribution | O1/O2/O3 | Already weighed and contractually supported; barrier is time-boxed through 2028. | Successful conversion favors O1; partial offset favors O2; failure or non-renewal favors O3. |
| Ximalaya integration | O1/O2/O3 | Already weighed: RMB407m Q2 revenue, wider content, higher content costs and intangible amortization; backend integration only beginning. | Material synergies favor O1; modest addition O2; sustained cost without engagement benefit O3. |
| Concerts, merchandise and artist IP | O1/O2 | **Under-argued outside table, but modeled.** Q2 primary evidence shows strong offline-performance growth without a disclosed amount or backlog. | Larger repeatable contribution raises marketing/consumption revenue in O1/O2; current evidence does not establish a separate mechanism. |
| Proprietary data and network effect | O1/O2 | **Missing as an explicit disagreement.** Morningstar calls it a moat; primary evidence supports product utility but not an unmatchable barrier. | Could increase O1/O2 probability if TME demonstrates superior retention or conversion attributable to inaccessible data. Not adopted. |
| Exclusive content behind paywalls | O1 | Already rejected as a broad moat: SAMR ended broad exclusivity; major-label deals are generally non-exclusive. | Proprietary or first-release content remains product merit inside O1/O2, not structural foreclosure. |
| AI discovery and agents | O1/O2/O3 | **Absent previously.** Q2 release confirms deployed AI discovery; no standalone economics or barrier disclosed. | Better engagement could aid O1/O2; easy imitation or poor discovery could condition O3. No probability change. |
| AI copyright and content integrity | O2/O3/O4 | **Absent previously.** Company filings identify ownership and infringement complexity, but no material action or loss is disclosed. | Ordinary moderation costs condition O2/O3; only a material operating restriction enters O4. |
| Record-label bargaining power | O2/O3 | **Under-argued.** Morningstar identifies supplier capture as a risk; current filings show higher audio-content costs but no material royalty-rate change. | Sustained royalty/content inflation would reduce O2/O3 margins; no sourced replacement assumption exists. |
| NetEase litigation and SAMR remedies | O4 | Already weighed: live legal mechanisms exist, but timing and remedy remain unknown. | A material injunction, licence restriction or remedy breach triggers O4. |
| Investments in Spotify, Warner and other assets | All | Already separately valued as excess assets; income removed from operating earnings. | Balance-sheet value, not an operating outcome. |
| Buybacks, dividends and September debt | All | Already weighed and rejected as an operating outcome. | Financing allocation only; share count remains constant by policy. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---|---|
| Morningstar June 2025 DCF | Discount rate: run `r` 9.56% → Morningstar WACC 9.4% | O1 +$0.2862; O2 +$0.1706; O3 +$0.0898; O4 +$0.0825; weighted **+$0.1770** | FCFF/WACC and owner-cash/equity-hurdle bases differ; diagnostic not applied. |
| Morningstar June 2025 DCF | Share count: 1,566.196m → 1,597m ADS equivalents | O1 −$0.3525; O2 −$0.2726; O3 −$0.2051; O4 −$0.1825; weighted **−$0.2733** | Older projected count conflicts with current filed diluted count. |
| Morningstar Stage III | Terminal RONIC: 9%/8%/6%/5% → run `r` of 9.56% | O1 +$0.0775; O2 +$0.1186; O3 +$0.1531; O4 +$0.2418; weighted **+$0.1212** | Morningstar’s actual Stage II 40% RONIC path is not reproduced by this change. |
| Morningstar horizon | Terminal begins after P15 instead of P10, with the run’s same terminal cash stream | **$0.0000** all outcomes and weighted | The actual 6% EBI-growth/15% investment Stage II requires replacing several conventions together. |
| Morningstar current public FVE | Public US$30 estimate | — | Current schedules, WACC, balance-sheet adjustments, shares and fade assumptions inaccessible. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem flywheel | 0.24 | **US$18.28** |
| O2 | Premium defense | 0.50 | **US$14.13** |
| O3 | Traffic displacement | 0.22 | **US$10.63** |
| O4 | Operating restriction | 0.04 | **US$9.46** |
| **Weighted** | Scenario value | **1.00** | **US$14.17** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| No outside discrepancy was supported by primary evidence strongly enough to adopt | O1–O4 | **Unchanged** | **Unchanged** |