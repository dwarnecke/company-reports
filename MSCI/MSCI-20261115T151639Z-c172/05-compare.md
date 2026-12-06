# MSCI Inc. — Compare stage

No outside discrepancy met the primary-evidence threshold for changing an outcome, probability, or valuation. The corrected probability-weighted scenario value remains **$346.50 per share**.

The principal outside disagreement is higher normalized consensus earnings. For period 1, almost all of the $98.2 million gap versus O2 is explained by consensus’s non-GAAP basis and modestly higher revenue. Period 2 contains a $103.5 million unexplained margin/other-assumption residual, but consensus provides no segment, interest, tax, reinvestment, or financing detail with which to support a model correction.

Calculations are reproduced in [05-compare-outside.ps1](/C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261115T151639Z-c172/workings/05-compare-outside.ps1). Monetary amounts are USD millions except per-share figures.

## Comparison basis

The outside work was aligned to:

- Valuation date: **November 15, 2026**
- Equity hurdle: **9.56%**, comprising the November 13 Treasury 10-year par yield of 5.15% plus Damodaran’s November 1 implied ERP of 4.41%. These remain the newest observations preceding the valuation date. [U.S. Treasury, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premium panel](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Diluted shares: **71.7 million**, held constant
- Explicit horizon: **10 annual periods**
- Cash-flow basis: policy owner cash, including net borrowing and without adding back SBC
- Corrected starting probability-weighted value: **$346.497806 per share**
- Highest-probability outcome: **O2 Index Compounding, 50%**

## Source quality and coverage

| Rank | Source class | Sources used and assessment |
|---:|---|---|
| 1 | Primary filings and company documents | MSCI’s Q3 2026 10-Q, filed earnings release, earnings-call statements, partner announcements and SEC filings. These determine whether a discrepancy is adopted. |
| 2 | Professional research | Morningstar’s April company report and October analyst-note headline were available, but its detailed valuation assumptions were locked. No complete current sell-side report was accessible. |
| 3 | Indirect sell-side/trade press | MoneyWeek reported UBS forecasts, but the underlying UBS model was inaccessible. Useful as a lead, not evidence for adoption. |
| 4 | Data aggregators | QDD Research provided fiscal 2026–28 normalized EPS and revenue consensus; Market Matters provided a separate Morningstar FY2027 snapshot; BeStock and Equity Rank supplied outside fair values. Observation definitions and methods are incomplete. |
| 5 | Blog/model sites | Fundamentalytics disclosed enough of its DCF convention for a limited diagnostic bridge. MarketFairValue was dated September 16 and therefore preceded Q3 results. |
| 6 | Forums and AI-supported summaries | Reddit and GAII surfaced FCF and AI-monetization questions. Their factual claims were checked against filings and management statements. |

The principal coverage gap is the absence of a directly accessible current sell-side model with GAAP net income, segment schedules, cash-flow assumptions and valuation conventions.

Sources were retrieved or reopened on **November 15, 2026, 10:22–10:32 CST**.

## Consensus alignment

### Inputs and method

QDD’s accessible consensus table reports the following fiscal-year revenue and normalized/basic EPS:

| Fiscal year | Revenue | Normalized EPS |
|---|---:|---:|
| 2026 | 3,526 | $19.68 |
| 2027 | 3,842 | $22.39 |
| 2028 | 4,172 | $25.75 |

These are sourced outside estimates, not primary facts. QDD does not state a snapshot timestamp or publish corresponding GAAP net income. [QDD Research, “Estimates and valuation,” lines 92–111](https://www.qddresearch.com/us/msci/).

They were rebased onto the model’s exact dates using calendar-day interpolation:

```text
Period 1 revenue = (3,526 × 46 + 3,842 × 319) / 365
                 = 3,802.175

Period 1 EPS     = (19.68 × 46 + 22.39 × 319) / 365
                 = $22.048

Period 2 revenue = (3,842 × 46 + 4,172 × 320) / 366
                 = 4,130.525

Period 2 EPS     = (22.39 × 46 + 25.75 × 320) / 366
                 = $25.328
```

Consensus net income is a **derived amount**: rebased normalized EPS multiplied by the model’s constant 71.7 million shares. Linear interpolation is a **judgment** that ignores intra-year seasonality.

A separate Morningstar consensus snapshot showed FY2027 revenue of $3,874.36 million, profit of $1,576.95 million and EPS of $22.12, implying 71.291 million shares. The difference from QDD demonstrates vendor and basis variation; it was not substituted into the comparison. [Market Matters, FY2027 estimates and November 11 rating](https://marketmatters.com.au/company/msci-us/).

### Net-income gap decomposition

Consensus is normalized, while the model is GAAP. MSCI’s Q3 reconciliation added $21.0 million of acquired-intangible amortization and $1.0 million of acquisition costs, less a $4.0 million tax effect. Applying the implied adjustment tax rate to acquired amortization alone and annualizing gives an estimated basis difference of:

```text
Adjustment tax rate = 4.0 / (21.0 + 1.0) = 18.1818%

Annual after-tax acquired amortization
  = 21.0 × (1 − 18.1818%) × 4
  = 68.727
```

This is a **derived diagnostic**, not a forecast of future adjustments. [MSCI Q3 earnings release, Table 10](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm).

Scale equals the revenue difference multiplied by O2’s GAAP net margin. “Margin” is the residual and therefore also includes unidentified differences in interest, taxes or non-GAAP adjustments.

- Period 1 O2 margin: `1,482.678 / 3,737.932 = 39.665%`
- Period 2 O2 margin: `1,568.801 / 3,942.151 = 39.796%`

Period 1’s residual is only $4.0 million. Period 2’s $103.5 million residual cannot be traced because the consensus source supplies no component assumptions.

## Material outside disagreements

### Consensus expects a stronger second period

Period 1 consensus revenue is 1.7% above O2 and normalized net income is 6.6% above O2 GAAP net income. After the estimated acquired-amortization adjustment and revenue scale, almost no unexplained gap remains.

Period 2 consensus revenue is 4.8% above O2 and normalized net income is 15.8% above O2 GAAP net income. Primary evidence establishes current momentum—12.4% Q3 revenue growth, 12.1% run-rate growth, 11.7% Index organic subscription run-rate growth and 95% retention—but MSCI has not guided 2027 or 2028 revenue or earnings. [MSCI Q3 release, operating highlights](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm).

The discrepancy remains unresolved rather than adopted.

### UBS’s reported long-run earnings path is above every modeled operating outcome

MoneyWeek reported UBS expectations of a 62.5% adjusted EBITDA margin in 2026, 63.2% in 2027 and net income reaching $2.4 billion in 2030. Near-term margin expectations are consistent with Q3’s filed 62.2% adjusted EBITDA margin. However, the $2.4 billion 2030 figure is above modeled November 2030 net income of $1.745 billion in O2 and $2.026 billion in O1. [MoneyWeek, paragraphs under “MSCI is a profit engine”](https://moneyweek.com/investments/stocks-and-shares/msci-the-backbone-of-finance).

The original UBS driver schedule is inaccessible, and no primary source supports $2.4 billion of 2030 net income. The long-run discrepancy is unresolved.

### Management’s margin policy supports O2, not a new margin-expansion outcome

Morningstar’s October note was titled “Strong Sales and Retention Trends; Margin Expansion To Be More Limited.” More importantly, management told analysts that AI savings would be reinvested, that it did not intend to let margins fall, and that incidental annual expansion might be only 20–50 basis points. [Morningstar company report page](https://www.morningstar.com/company-reports/1467076-mscis-crown-jewel-is-its-wide-moat-index-business); [MSCI Q3 call, operating-leverage Q&A, lines 379–389](https://www.fool.com/earnings/call-transcripts/2026/10/20/msci-msci-q3-2026-earnings-call-transcript/).

This evidence was already incorporated in Weigh: a pure margin-expansion outcome was rejected, and O2’s consolidated adjusted EBITDA margin remains approximately 62.2% across the early forecast. O1’s margin improvement is conditional on a distinct integrated-platform mechanism, not merely cost cutting. No correction is warranted.

### Outside fair values use incompatible conventions

- Morningstar’s fair value was reported as **$610**, with a wide moat and medium uncertainty, but the valuation assumptions were inaccessible. [BeStock’s Morningstar data display, lines 60–85](https://www.bestock.tv/stocks/msci/valuation/).
- Fundamentalytics reported approximately **$600**, based on TTM conventional FCF after subtracting SBC, five years of recent growth, a five-year fade to 2.5%, an 8.5% discount rate and net cash. This conflicts with the policy owner-cash bridge and prescribed 9.56% hurdle. [Fundamentalytics, MSCI valuation methodology](https://fundamentalytics.com/stocks/msci/valuation/).
- Equity Rank reported **$416.99** on November 11 from eight weighted valuation methods. Its per-method schedules were unavailable. [Equity Rank, lines 5–64](https://www.equity-rank.com/stocks/MSCI).
- MarketFairValue’s September 16 composite was **$334.31**, including a $362.95 DCF, but it predates Q3 results and mixes DCF, PEG and DDM outputs. [MarketFairValue, lines 31–175](https://marketfairvalue.com/stocks/msci-fair-value/).

None is primary evidence, and none changes an operating assumption.

### The Q3 FCF concern was partly right, but its proposed causation was incomplete

A Reddit discussion correctly identified the Q3 FCF decline, higher interest and higher capex, but suggested debt-funded repurchases themselves reduced FCF. Repurchases are financing cash flows and do not enter MSCI’s FCF definition.

Primary evidence shows:

- Q3 FCF fell from $423.2 million to $385.4 million.
- Capex rose from $26.2 million to $50.7 million.
- Interest expense rose from $53.6 million to $74.8 million.
- Management attributed the operating-cash decline primarily to higher cash interest and said cash interest payments were more than $50 million higher due to prior financing.  
  [MSCI Q3 release, Tables 2 and 12](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm); [Q3 call FCF Q&A, lines 332–340](https://www.fool.com/earnings/call-transcripts/2026/10/20/msci-msci-q3-2026-earnings-call-transcript/); [Reddit discussion](https://www.reddit.com/r/ValueInvesting/comments/1xb2zkf/msci_q3_2026_earnings_and_revenue_beat_but_fcf/).

The model already includes higher capex and an interest-rate/refinancing path. No new change follows.

## Limitations

- Consensus is normalized/basic EPS, not GAAP net income.
- QDD provides no dated estimate snapshot, analyst count, segment forecasts or underlying share count.
- The consensus rebase assumes earnings and revenue accrue evenly through each fiscal year.
- The $68.727 million basis adjustment annualizes one quarter and is only a diagnostic.
- Direct current sell-side models and Morningstar’s detailed valuation schedule were inaccessible.
- The September 30 balance-sheet roll to November 15 remains unresolved from Refute; outside research supplied no missing operating cash or financing data.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | QDD, a data aggregator, implies period-1 revenue/net income of $3,802.175m/$1,580.875m and period-2 revenue/net income of $4,130.525m/$1,815.996m after date and share rebasing. Period 1 is substantially explained by non-GAAP basis and scale; period 2 retains a $103.503m residual. No primary 2027–28 guidance or segment schedule supports adoption. | Unresolved | No | O1–O5 and weighted: not computable; consensus lacks owner-cash, segment, reinvestment, interest, tax and terminal assumptions |
| **C2** | Outside discrepancy | MoneyWeek’s indirect report of UBS research expects $2.4bn net income by 2030, versus $2.026bn in O1 and $1.745bn in O2 around November 2030. Q3 primary evidence supports near-term momentum but not that 2030 level; the underlying UBS report is inaccessible. | Partly confirmed | No | O1–O5 and weighted: not computable without UBS’s revenue, margin, financing and reinvestment schedules |
| **C3** | Outside discrepancy | Fundamentalytics, a blog/model site, estimates approximately $600 using an 8.5% discount rate, ten years, 2.5% terminal growth and a conventional FCF-after-SBC basis. The cash-flow convention conflicts with policy and 8.5% is not the prescribed current hurdle. | Rejected | No | Discount-rate diagnostic only: O1 +$109.86; O2 +$71.04; O3 +$29.88; O4 +$12.34; O5 +$1.07; weighted +$68.49, estimate |
| **C4** | Outside discrepancy | Morningstar professional research, displayed through BeStock, reports $610 fair value, wide moat and medium uncertainty. Detailed growth, reinvestment, discount, terminal-return and share assumptions are inaccessible. | Unresolved | No | O1–O5 and weighted: not computable from the accessible source |
| **C5** | Outside discrepancy | A Reddit forum post correctly identified lower Q3 FCF, higher interest and higher capex, but incorrectly treated repurchases as an FCF deduction. MSCI defines FCF as CFO less capex; repurchases are financing flows. The model already reflects interest and capex. | Partly confirmed | No | O1–O5 and weighted $0.00; factual/cash-flow-classification correction |
| **C6** | Outside discrepancy | Morningstar’s “limited margin expansion” thesis and analyst Q&A are supported by management’s intent to reinvest AI savings. This was already weighed: O2 has nearly flat consolidated margins, while O1 requires a separate platform-monetization mechanism. | Rejected | No | O1–O5 and weighted $0.00; no omitted assumption |
| **C7** | Outside discrepancy | Equity Rank, an automated multi-model aggregator, reports $416.99 from eight methods. Per-method cash flows, weights, share count and discount conventions are inaccessible, and the blend includes non-DCF methods. | Unresolved | No | O1–O5 and weighted: not computable |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 15, 2027 | Consensus, normalized and rebased | 3,802.175 | 1,580.875 | $22.048 |
| P1 ending Nov. 15, 2027 | Probability-weighted model, GAAP | 3,738.302 | 1,476.273 | $20.590 |
| P1 ending Nov. 15, 2027 | O2 Index Compounding, GAAP | 3,737.932 | 1,482.678 | $20.679 |
| P2 ending Nov. 15, 2028 | Consensus, normalized and rebased | 4,130.525 | 1,815.996 | $25.328 |
| P2 ending Nov. 15, 2028 | Probability-weighted model, GAAP | 3,944.826 | 1,550.995 | $21.632 |
| P2 ending Nov. 15, 2028 | O2 Index Compounding, GAAP | 3,942.151 | 1,568.801 | $21.880 |

## Gaps

Positive amounts mean consensus normalized net income exceeds O2 GAAP net income.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending Nov. 15, 2027 | 98.197 | 68.727 estimated after-tax acquired amortization | 25.483 | 3.987 residual |
| P2 ending Nov. 15, 2028 | 247.195 | 68.727 estimated after-tax acquired amortization | 74.965 | 103.503 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| AI distribution and Analytics workflows | O1; adverse adoption conditions O3 | Already weighed. Connectors exist, but management says adoption is early and clients currently prefer MSCI-controlled applications. | Faster paid adoption would increase O1 Analytics growth and probability; commoditization would increase O3. |
| AI efficiency and margin | O1/O2 | Already weighed. Run-the-business savings are intended for reinvestment; management does not target substantial margin expansion. | Retaining rather than reinvesting savings would raise margins, but primary evidence does not support that path. |
| New-product monetization | O1 | Already weighed. New products’ contribution to Q3 new sales rose more than 50%, but absolute revenue remains undisclosed. | Quantified recurring revenue would raise O1 probability and early-period segment growth. |
| Large strategic contracts and sales lumpiness | O1/O2 | Already weighed. Sovereign-wealth, bank and hedge-fund wins are real; management cautions that timing is lumpy. | Persistent multi-quarter wins would favor O1; isolated wins remain conditions in O2. |
| Index trading ecosystem and custom indexes | O1/O2; erosion maps to O4 | Already weighed. Custom Index run rate grew more than 26%; market-maker penetration remains prospective. | Material market-maker and trading-data revenue would favor O1; ecosystem substitution would favor O4. |
| Asset-manager pressure versus newer clients | O1/O2 | Already weighed. Asset-manager organic subscription growth was about 6%, versus over 12% for asset owners and roughly 18% for hedge funds. | Durable non-asset-manager growth above mature-client pressure favors O1; offsetting growth without transformation remains O2. |
| Sustainability cancellations and First Street | O1/O2/O3 | Already weighed. Q4 sales were expected flat to slightly positive; climate demand is better than sustainability demand. | Successful First Street monetization favors O1/O2; continuing cancellations favor O3. |
| UBS, Vantager and CUSIP private-market infrastructure | O1; failure conditions O3 | Already weighed. Distribution and product relationships are concrete, but financial commitments are undisclosed. | Disclosed recurring revenue and successful platform standardization would favor O1. |
| SGX and A5X Index distribution | O1/O2 | A5X was missing in Weigh but added in Refute. Products, fees and volumes remain undisclosed. [A5X/MSCI announcement](https://www.msci.com/downloads/documents/press-releases/media-room/a5x-and-msci-strategic-collaboration.pdf). | Contracted launch economics would add Index growth; current evidence supports no numerical change. |
| BlackRock fee amendment and term | O2/O4 | Already weighed. The license runs through March 2035 with changed economics. | Retention supports O2; early loss or broader anchor rebenchmarking would support O4. |
| FCF, debt-funded repurchases and refinancing | All outcomes; O5 if financing fails | Already weighed. Q3 FCF timing concern is real, but repurchases are not FCF deductions; interest and leverage are modeled. | Persistent lender withdrawal or covenant stress would raise O5; no such primary evidence exists. |
| EU/UK ESG-rating and benchmark regulation | O1/O2/O3 | Already weighed. Authorization may enhance trust but also raises compliance costs and exposes ratings to scrutiny. | Stronger regulatory standing favors O1/O2; price controls, revocation or costly rules favor O3. |
| Leadership and accounting succession | All outcomes | Already weighed. No reporting failure, auditor dispute or material-control issue has emerged. | Evidence of control weakness would reduce operating-outcome values and could raise O5. |
| Index eligibility and market-classification disputes | O2/O4 | Newly checked but not a separate whole-company mechanism. Turkey, Indonesia and non-operating-company decisions are ordinary index-governance activity; no revenue effect is disclosed. | Only broad customer loss or successful substitution would move this into O4. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Fundamentalytics approximately $600 DCF | Discount rate 9.56% → 8.50%; same corrected outcome cash flows, terminal cash and growth | O1 +$109.86; O2 +$71.04; O3 +$29.88; O4 +$12.34; O5 +$1.07; **weighted +$68.49** | — |
| Fundamentalytics approximately $600 DCF | Explicit horizon 10 years → 10 years | **$0.00** | — |
| Fundamentalytics approximately $600 DCF | Terminal return on new capital | — | Source states 2.5% terminal growth but not terminal reinvestment or return on new capital. |
| Fundamentalytics approximately $600 DCF | Moat life | — | Not stated. |
| Fundamentalytics approximately $600 DCF | Share count | — | Not stated. |
| Fundamentalytics approximately $600 DCF | Cash-flow basis | — | Its conventional FCF-after-SBC and net-cash approach cannot be mapped one-for-one to policy owner cash with net borrowing. |
| Morningstar $610 | Discount, horizon, terminal return, moat life and share count | — | Detailed valuation schedule is inaccessible. |
| Equity Rank $416.99 | Multi-method blend | — | Per-method schedules and weights are inaccessible; several methods are not DCFs. |
| MarketFairValue September 16 composite $334.31 | None; excluded from bridge | — | Predates Q3, applies a 15% valuation cushion and mixes DCF, PEG and DDM conventions. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 24% | **$487.49** |
| O2 | Index Compounding | 50% | **$358.44** |
| O3 | Workflow Squeeze | 20% | **$214.73** |
| O4 | Benchmark Break | 5% | **$135.60** |
| O5 | Capital Distress | 1% | **$55.11** |
|  | **Probability-weighted scenario value** | **100%** | **$346.50** |

The probability total is exactly 1.000000000, and the weighted value uses unrounded outcome values.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None adopted | — | No change | No change |