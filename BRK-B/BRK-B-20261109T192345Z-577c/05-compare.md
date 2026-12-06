# Berkshire Hathaway Inc. — Compare stage

**Conclusion:** outside research and consensus expose real methodological disagreements, but no primary-source evidence supports changing the corrected probabilities or DCF schedules. The probability-weighted Class B value remains **$358.57 per share** as of **November 9, 2026**.

Three earlier topic disclosures were incomplete and are corrected here:

- BHRG’s ten-year Tokio Marine quota-share agreement.
- BHE’s contracted data-center load and MidAmerican’s customer-funding protections.
- The $1.12 billion commutation of a retroactive-reinsurance contract.

All three were already reflected in the September 30 balance sheet or Q3 operating run rate, so their direct modeled effect is $0.00. They do not alter the partition.

**Security:** Berkshire Hathaway Inc. Class B common stock, NYSE symbol **BRK.B**; BRK-B is the supplied vendor notation.  
**Units:** revenue and net income are USD billions; per-share figures are Class B-equivalent dollars.  
**Starting corrected model:** \(r=9.27\%\), diluted shares **2,124.519594 million**, excess assets **$206.935 billion**, probability-weighted value **$358.57219166**.  
**Source check:** November 9, 2026, 14:58 CST.  
**Calculation file:** [05-compare-consensus-bridges.ps1](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261109T192345Z-577c/workings/05-compare-consensus-bridges.ps1).

## Findings and corrections

### 1. Consensus is sparse and internally inconsistent

The best accessible NYSE BRK.B series is Simply Wall St’s S&P Global Market Intelligence mirror. It contains only two analyst estimates for 2026 and 2028 and three for 2027. Its company analysis was updated November 8, after Berkshire’s Q3 filing, but the provider warns that normalization can delay source updates. It reports FY2026–28 revenue of $390.271 billion, $415.344 billion and $436.931 billion, and earnings of $50.096 billion, $46.262 billion and $44.782 billion. [Simply Wall St, “Berkshire Hathaway Stock Forecast,” Earnings and Revenue Growth Forecasts and Data Sources](https://simplywall.st/stocks/us/diversified-financials/nyse-brk.b/berkshire-hathaway/future).

A MarketScreener table shows a materially different series: FY2026–28 revenue of $403.513 billion, $409.888 billion and $421.634 billion, and net income of $55.243 billion, $47.746 billion and $48.050 billion. The page does not identify which of MarketScreener’s listed providers supplied this specific table, is older than the Q3 filing, and displays Class A-scale raw EPS. I therefore used only its group revenue and net income, then independently derived Class B EPS. [MarketScreener, Berkshire Hathaway financial calendar, “Annual results” table](https://www.marketscreener.com/quote/stock/BERKSHIRE-HATHAWAY-INC-173275989/calendar/).

These differences are not evidence that either model path is wrong. Berkshire provides no consolidated revenue or earnings guidance, and neither aggregator supplies segment volume, pricing, underwriting, reinvestment or investment-gain assumptions. No consensus estimate was adopted.

### 2. The consensus earnings basis is not the DCF basis

The aggregator histories match Berkshire’s reported GAAP earnings, so I infer their forecast “earnings” series is intended to approximate GAAP net income. That remains uncertain because the sources do not disclose treatment of future realized and unrealized equity gains.

The DCF:

- removes income on the separately valued $206.935 billion excess-liquid-asset balance;
- excludes volatile investment gains from normalized earnings; and
- holds the Class B-equivalent count constant.

The quantifiable basis difference is after-tax excess-asset income:

\[
206.935\times4.19\%\times(1-21\%)=\$6.849755\text{bn annually}
\]

Investment-gain treatment is not computable because neither consensus source supplies an assumption. Consequently, the “margin” residual in the gap table includes both genuine operating-margin disagreement and any unquantified investment-gain basis difference.

### 3. Morningstar’s $510 value primarily reflects undisclosed assumptions

Morningstar’s accessible current excerpt gives a **$510 Class B fair value**, a **9% cost of equity**, and a narrow overall moat rating. It identifies BNSF as wide-moat and BHE and many manufacturing/service businesses as narrow-moat. It also describes liquidity as a competitive advantage. [Morningstar, “Berkshire Hathaway-Aktie vor den Quartalszahlen…,” Fair Value, Economic Moat and Financial Strength sections](https://global.morningstar.com/de/aktien/berkshire-hathaway-aktie-vor-den-quartalszahlen-kaufen-verkaufen-oder-ist-sie-fair-bewertet).

Primary evidence supports BNSF’s network and BHE’s regulated franchises, already recognized by research. It does not make cash itself a moat: liquidity is a cushion unless coupled to an exclusive funding mechanism. Berkshire’s negative-cost insurance float, rather than cash alone, supplies the model’s structural funding advantage.

Changing only the required model rate from 9.27% to Morningstar’s 9% raises the weighted value by **$12.73**, to **$371.31**. That explains only part of Morningstar’s $151.43 stated-value gap; the remaining **$138.69** cannot be reconstructed because the accessible excerpt omits the segment forecasts, portfolio treatment, explicit horizon, terminal economics and share count. The 9% rate was not adopted because the model policy requires the newest Treasury yield plus Damodaran ERP.

### 4. PSG’s $510 value uses a fundamentally different SOTP

PSG’s March 6, 2026 report values listed holdings at market, applies ±20% in its bear and bull cases, and DCFs non-listed businesses using 2%, 3% and 4% perpetual growth with 20%/60%/20% weights. Its stated weighted intrinsic value is also **$510**. [PSG Investment Management, “Berkshire Hathaway Company Update Report,” March 6, 2026, Valuation summary, pp. 2–3](https://cms.psg.co.za/media/zuuhiqrl/cur-berkshire-hathaway.pdf).

Holding the corrected explicit schedules and terminal operating ratios fixed while setting every operating outcome’s terminal growth to PSG’s 3% base convention produces **$348.62**, a **$9.95 decrease**. Outcomes already using 3% do not change; low-growth impairment outcomes rise, while higher-growth outcomes fall.

PSG does not publish sufficient holding-level marks, normalized free cash flow, discount rate, share count or scenario cash flows to recreate its full SOTP. After the terminal-growth diagnostic, **$161.38** of its $510 value remains unexplained. Its report also predates Q1–Q3 2026 operations and the completed Taylor Morrison acquisition.

### 5. The outside-topic map omitted a signed reinsurance contract

BHRG entered a quota-share agreement under which NICO assumes part of Tokio Marine subsidiaries’ non-life premiums, losses and expenses on risks attaching over a ten-year term from April 1, 2026. Approximately **$700 million** of premiums had been written through September. The same disclosure says other 2026 property premium volume was constrained by price competition. [Berkshire September 2026 Form 10-Q, MD&A, BHRG Property/Casualty, pp. 35–36](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

This is a **time-boxed contractual lock-in** supporting captive premium volume through the contract term, not demonstrated underwriting profit. It conditions O1 and O8 rather than creating a separate outcome. Because the Q3 annualized insurance run rate already includes it and Berkshire does not separately disclose its underwriting margin, the schedule effect is $0.00 and any incremental value is not computable.

### 6. BHE’s contracted data-center evidence was under-argued

BHE reports approximately **11,000 MW** of contracted data-center load, with more than 2,200 MW in use in 2025 and 4,500–5,700 MW potentially in use by 2030. It also says data centers historically require four to eight years to ramp. [BHE, 2026 Fixed-Income Investor Conference presentation, “Large Customer Driven Load Growth”](https://www.brkenergy.com/assets/pdf/fiic-presentations/2026-fiic-presentation.pdf).

For MidAmerican, the forecast includes only signed large-load contracts that fund incremental transmission and substation investment. Its load-commitment agreement requires binding ramp schedules and a minimum monthly charge over ten years even if actual usage disappoints. MidAmerican forecasts retail-sales growth of 5.2% in 2026 and 3.4% in 2027. [BHE presentation, “MidAmerican Electric Retail Sales”](https://www.brkenergy.com/assets/pdf/fiic-presentations/2026-fiic-presentation.pdf).

The signed MidAmerican terms are a **time-boxed switching/contractual-cost moat**: they provide retained demand and customer-funded infrastructure until contract expiry or default. They support the model’s BHE growth range but do not support terminal excess returns. They also do not mitigate PacifiCorp’s separate wildfire and regulatory risks. No probability or value changes.

### 7. The retroactive-reinsurance commutation was absent from the topic list

Berkshire paid **$1.12 billion** during Q3 to commute a retroactive-reinsurance contract originating in 2016. The corresponding remaining liability and deferred charge were reduced to zero, the earnings effect was immaterial, and Berkshire has no further obligations under that contract. [Berkshire September 2026 Form 10-Q, Note 14, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

The September balance sheet and TTM cash-flow baseline already include the payment. It modestly removes one tail exposure but does not establish a broader change in BHRG’s runoff risk, so O1’s probability remains 6.5%.

## Source ranking and coverage gaps

| Rank | Source and quality | Use and limitation |
|---:|---|---|
| 1 | Berkshire SEC filings and BHE investor presentation — **primary** | Decisive evidence for operating results, contracts, liabilities and data-center load. |
| 2 | Morningstar — **named independent analyst research** | Current fair value, rate and moat framework; detailed valuation report and forecasts inaccessible. |
| 3 | PSG Investment Management — **named practitioner research** | Disclosed SOTP and terminal-growth cases, but dated March 2026 and missing component calculations. |
| 4 | Simply Wall St/S&P GMI and MarketScreener — **data aggregators** | Used for consensus diagnostics only; sparse coverage and materially inconsistent series. |
| 5 | Associated Press analyst and investor comments — **reputable news** | Identified GEICO and noninsurance topics; claims verified against the 10-Q. [AP, November 7, 2026 earnings report](https://apnews.com/article/815275690be3053d772802d97415ff26). |
| 6 | Blogs, forum posts and AI summaries — **low quality** | Used only as leads; no assumption or outcome was adopted from them. |

Detailed current sell-side models from CFRA, UBS and other firms were not publicly accessible. Morningstar’s detailed valuation appendix was also unavailable. This is a coverage gap, not evidence in favor of either valuation.

## Re-basing method

P1 covers November 9, 2026–November 8, 2027:

\[
P1=\frac{53}{365}FY2026+\frac{312}{365}FY2027
\]

P2 covers November 9, 2027–November 8, 2028 and spans leap day:

\[
P2=\frac{53}{365}FY2027+\frac{313}{366}FY2028
\]

All consensus EPS figures below are derived from rebased net income divided by the run’s constant **2,124.519594 million** Class B-equivalent shares. Raw aggregator EPS was not used.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | Simply Wall St’s S&P GMI series, based on only 2–3 analyst estimates, is below O8 revenue in P1 and P2 but has higher P1 and lower P2 net income. No segment drivers or investment-gain convention are disclosed. | Unresolved | No | All outcomes and weighted effect **not computable**: the source supplies no causal operating or reinvestment path. |
| **C2** | Outside discrepancy | MarketScreener’s older series differs materially from both C1 and O8 and displays Class A-scale raw EPS. Its precise data provider and analyst count are not identified. | Unresolved | No | All outcomes and weighted effect **not computable** for the same reason; raw EPS was discarded. |
| **C3** | Outside discrepancy | Morningstar’s named analyst research gives $510 fair value and 9% cost of equity. Primary evidence supports its BNSF/BHE moat topics but not cash alone as a barrier. | Partly confirmed | No | Changing only \(r\): O0 $0.00; O1 **+$5.23**; O2 **+$7.29**; O3 **+$9.20**; O4 **+$17.13**; O5 **+$13.49**; O6 **+$16.90**; O7 **+$11.26**; O8 **+$14.08**; weighted **+$12.73 diagnostic estimate**. Full method not computable. |
| **C4** | Outside discrepancy | PSG’s March 2026 $510 SOTP values listed investments at market and non-listed businesses using 2%–4% terminal growth. It predates material 2026 developments and omits component inputs. | Rejected as a correction | No | Standardizing terminal \(g\) to 3%: O0 $0.00; O1 **+$9.75**; O2 **+$6.66**; O3 $0.00; O4 **−$24.61**; O5 **−$12.22**; O6 **−$29.27**; O7 $0.00; O8 **−$12.79**; weighted **−$9.95 diagnostic estimate**. Full SOTP not computable. |
| **C5** | Outside discrepancy | The earlier topic map omitted BHRG’s ten-year Tokio Marine quota-share contract and approximately $700 million of premiums written through September. It is a time-boxed contractual source of premium volume; profitability is undisclosed. | Confirmed | Yes, topic and moat disclosure only | **$0.00 applied schedule effect** for every outcome and weighted value because Q3 run-rate revenue already contains it; incremental economics not computable. |
| **C6** | Outside discrepancy | The earlier treatment of BHE data-center demand omitted approximately 11 GW of contracted load and MidAmerican’s signed, customer-funded, ten-year minimum-charge protections. | Confirmed | Yes, topic and moat disclosure only | **$0.00 applied effect** for every outcome and weighted value; existing BHE growth is within the disclosed forecast. |
| **C7** | Outside discrepancy | The earlier topic map omitted the $1.12 billion Q3 retroactive-reinsurance commutation. Berkshire reports an immaterial earnings effect and no remaining obligation. | Confirmed | Yes, topic disclosure only | **$0.00 applied effect** for every outcome and weighted value because the September balance sheet and TTM cash flows already include it. |

## Consensus

Revenue and net income are USD billions; EPS is Class B-equivalent.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | S&P GMI mirror | 411.703 | 46.819 | $22.04 |
| P1 | MarketScreener aggregator | 408.962 | 48.835 | $22.99 |
| P1 | Probability-weighted model | 425.595 | 44.924 | $21.15 |
| P1 | O8 Decentralized continuity | 425.940 | 46.187 | $21.74 |
| P2 | S&P GMI mirror | 433.970 | 45.015 | $21.19 |
| P2 | MarketScreener aggregator | 420.096 | 48.025 | $22.61 |
| P2 | Probability-weighted model | 442.306 | 46.039 | $21.67 |
| P2 | O8 Decentralized continuity | 444.734 | 48.304 | $22.74 |

## Gaps

Gap is consensus net income minus O8 net income. The components add exactly before displayed rounding.

| Period | Consensus series | Net income gap | Basis | Scale | Margin |
|---|---|---:|---:|---:|---:|
| P1 | S&P GMI mirror | +0.632 | +6.850 excess-asset income; equity-gain basis NC | −1.544 | −4.674 residual |
| P1 | MarketScreener aggregator | +2.648 | +6.850 excess-asset income; equity-gain basis NC | −1.841 | −2.361 residual |
| P2 | S&P GMI mirror | −3.290 | +6.852 excess-asset income; equity-gain basis NC | −1.169 | −8.973 residual |
| P2 | MarketScreener aggregator | −0.280 | +6.852 excess-asset income; equity-gain basis NC | −2.676 | −4.456 residual |

“Scale” equals the revenue difference multiplied by O8’s net margin: **10.843% in P1** and **10.861% in P2**. “Margin” is the exact remainder and cannot be cleanly separated from the undisclosed investment-gain convention.

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| GEICO pricing, advertising and claims severity | O1; conditions O6/O8 | **Already weighed.** Q3 loss ratio rose to 76.6%; policies grew while average premium declined. | Existing O1/O6/O8 treatment remains. |
| BNSF, BHE and manufacturing strength | O6/O8 | **Already weighed.** Q3 filing reports BNSF earnings +19.3%, BHE +8.3% and manufacturing/service/retailing +11.8%. | Supports existing paths; no additional moat for non-protected MSR businesses. |
| Repurchases and retained liquidity | O5/O7 | **Already weighed.** $14.4bn of 9M repurchases and $352.3bn net insurance/other cash and bills. | No change; post-quarter repurchase activity is undisclosed. |
| Post-Buffett capital allocation | O3/O4/O5/O7 | **Already weighed.** Outside analysts continue to identify acquisition discipline and succession as decisive. | No new observable mechanism or primary evidence. |
| Tokio Marine ten-year quota share | O1/O8 | **Missing; corrected by C5.** Signed contract, about $700m written through September. | Time-boxed premium-volume lock-in; no separate outcome or value change. |
| Contracted BHE data-center load | O2/O6/O8 | **Under-argued; corrected by C6.** Approximately 11 GW contracted, with slow ramp and substantial capital needs. | Supports existing BHE growth; does not negate PacifiCorp retrenchment risk. |
| MidAmerican load-commitment protections | O6/O8 | **Missing; corrected by C6.** Signed customers fund incremental network investment and owe minimum monthly charges for ten years. | Time-boxed contractual moat inside the forecast, ending with contract expiry/default. |
| Retroactive-reinsurance commutation | O1 | **Absent; corrected by C7.** $1.12bn payment, immaterial earnings effect, no remaining obligation. | Removes one tail exposure; insufficient to change O1 probability. |
| PacifiCorp wildfire exposure and Washington exit | O2; O0 if group impairment occurs | **Already weighed.** | No change. |
| UP–NS merger | O6/O8 or a higher impairment path | **Already weighed.** Regulatory merits remain unresolved. | No standalone outcome. |
| Liquidity as a moat | All outcomes | **Already classified as a cushion.** Morningstar and PSG characterize it more favorably. | Treating cash itself as a moat is rejected; negative-cost float remains the protected funding mechanism. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar, $510 | Equity hurdle 9.27% → 9.00% | **+$12.73**, diagnostic value $371.31 | — |
| Morningstar, $510 | Remaining segment forecasts, portfolio treatment, horizon, moat life, terminal economics and share count | — | **$138.69 residual** after the rate change; detailed report inaccessible |
| PSG, $510 | Every operating outcome’s terminal growth → 3%, explicit schedules and terminal ratios held fixed | **−$9.95**, diagnostic value $348.62 | — |
| PSG, $510 | Listed portfolio marked separately, normalized private-business FCF, scenario assumptions, discount rate and share count | — | **$161.38 residual** after the growth change; component inputs not published |

No bridge result was applied to the DCF.

## Change log

Only topic and competitive-classification disclosures changed. Probabilities and values are unchanged.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C5 | O1 | 6.5% → 6.5% | $241.15 → $241.15 |
| C5 | O8 | 27.5% → 27.5% | $387.81 → $387.81 |
| C6 | O2 | 7.5% → 7.5% | $286.85 → $286.85 |
| C6 | O6 | 12.0% → 12.0% | $418.89 → $418.89 |
| C6 | O8 | 27.5% → 27.5% | $387.81 → $387.81 |
| C7 | O1 | 6.5% → 6.5% | $241.15 → $241.15 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O0 | Group fracture | 0.5% | **$0.00** |
| O1 | Insurance contraction | 6.5% | **$241.15** |
| O2 | Utility retrenchment | 7.5% | **$286.85** |
| O3 | Acquisition overreach | 6.0% | **$276.21** |
| O4 | Acquisition expansion | 11.0% | **$395.04** |
| O5 | Share retirement | 11.0% | **$376.90** |
| O6 | Operating modernization | 12.0% | **$418.89** |
| O7 | Liquidity reserve | 18.0% | **$349.91** |
| O8 | Decentralized continuity | 27.5% | **$387.81** |
| **Probability-weighted scenario value** |  | **100.0%** | **$358.57** |