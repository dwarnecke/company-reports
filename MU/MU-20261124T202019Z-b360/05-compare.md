# Micron Technology, Inc. (MU) — Compare stage

The outside review produces **no correction** to the refute-stage valuation. The probability-weighted value remains **$809.16 per share**. Consensus is materially above the modal outcome for periods 1 and 2, while BNP Paribas and Morningstar emphasize an eventual supply-driven downturn. Neither side supplies new primary evidence that invalidates the existing outcome set or its probabilities: the optimistic estimates fit the upper tail of A/B, and the downturn views fit C.

Unless indicated otherwise, monetary amounts are USD millions. **[S]** denotes sourced, **[D]** derived and **[J]** judgment. All sources were retrieved November 24, 2026.

Calculations are in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261124T202019Z-b360/workings/05-compare-consensus-bridge.ps1:1). It uses `[decimal]` arithmetic and verifies that $100 discounted twice at 10% equals $82.64462809917355371900826446.

## Source quality and alignment

The sources rank as follows:

1. **Primary filings and company technical disclosures:** Micron’s 10-K, earnings release and NVIDIA’s published Rubin specifications. These control reported facts, share count and balance-sheet amounts.
2. **Direct institutional research:** Morningstar’s complete analyst report, including its forecast and DCF summary. This is the best outside valuation source, but remains an analyst judgment.
3. **Sell-side model consensus:** S&P Global/Visible Alpha, constructed from full sell-side models. It measures consensus rather than proving a future result.
4. **Sell-side summaries:** the November 24 BNP Paribas note was unavailable directly; only a contemporaneous secondary summary was accessible.
5. **Data aggregators and automated models:** StockAnalysis’s S&P feed and SweetValueLab’s FMP consensus and automated DCF.
6. **Blogs, forums and AI summaries:** considered only as leads and not used to settle any finding.

The S&P target panel contains 49 analysts, with targets ranging from $361 to $3,000 and an average of $1,530. Targets without their underlying cash-flow methods are not comparable fair values and do not enter the DCF. [StockAnalysis, *Micron Technology Stock Forecast*, “Stock Price Forecast” and “Financial Forecast” sections](https://stockanalysis.com/stocks/mu/forecast/).

## Outside operating views

### Consensus

The latest freely visible S&P feed reports FY2027 revenue of **$275.31 billion** and adjusted EPS of **$176.18**, and FY2028 revenue of **$316.40 billion** and adjusted EPS of **$204.99** [S]. The provider expressly says its EPS forecasts are non-GAAP adjusted. [StockAnalysis, *Micron Technology Stock Forecast*, annual financial-forecast table and non-GAAP note](https://stockanalysis.com/stocks/mu/forecast/).

A direct S&P/Visible Alpha table compiled October 8 had FY2027/FY2028 revenue of $277.375/$326.897 billion and net income of $196.010/$228.575 billion. This supports the existence of a high near-term consensus, while the difference from the November feed demonstrates estimate and panel drift. [S&P Global Market Intelligence, *Behind the Earnings Call: Micron Technology Inc. Q4 2026*, “Financial performance and consensus,” table compiled Oct. 8, 2026](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/behind-the-earnings-call-micron-technology-inc-q4-2026).

The free S&P table did not disclose FY2029. For the 85 days of FY2029 needed in period 2, I used FMP’s six-analyst FY2029 consensus of **$344.8 billion revenue and $184.98 EPS** [S]. This is the weakest part of the consensus rebase because the panel is small and its adjusted/GAAP basis is not disclosed. [SweetValueLab, *Micron Technology, Inc.—Stock Analysis*, “Growth and forecasts,” FY2029E row](https://sweetvaluelab.com/stocks/mu).

Micron defines its fiscal year as ending on the Thursday closest to August 31. Accordingly, the rebase uses September 2, 2027, August 31, 2028 and August 30, 2029 rather than the aggregator’s approximate August 31 dates. [Micron, *FY2026 Form 10-K*, p. 5, fiscal-period definition](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The weights are [D]:

- Period 1: 282/365 of FY2027 plus 83/365 of FY2028.
- Period 2: 281/366 of FY2028 plus 85/366 of FY2029.

Annual estimates are time-prorated because no consistent eight-quarter panel covers both valuation periods. This ignores seasonality [J].

Consensus adjusted net income is EPS multiplied by the run’s fixed 1,150 million shares. It is therefore a re-based adjusted-net-income proxy, not the provider’s reported net-income estimate.

### Consensus gaps

The gap is defined as outside adjusted consensus minus outcome B.

The identifiable basis proxy is [D/J]:

- Annualized FQ1 GAAP/non-GAAP adjustment: `4 × $362 million = $1.448 billion`. The guided adjustment consists principally of SBC and its tax effect.
- Income on starting excess assets omitted from the owner-cash-flow model: the FY2026 interest yield is `1,084 / 73,453 = 1.476%`; applying it to $48,706 of excess assets after B’s tax rate gives $611 million in period 1 and $604 million in period 2.

Micron’s FQ1 guidance shows GAAP EPS of $37.84 and adjusted EPS of $38.15 on approximately 1.15 billion shares, with $362 million of listed adjustments. [Micron, *FY2026 earnings release*, pp. 9–10, GAAP-to-non-GAAP outlook](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

The exact consensus SBC, investment-income and other non-GAAP assumptions are not published. Consequently, the residual labeled “margin” also contains any unquantified basis difference; pure margin is not computable.

Scale applies B’s 61.94% period-1 and 50.25% period-2 net margins to the revenue differences. The three displayed components add exactly to each gap.

The consensus does not establish an error. Micron has guided only FQ1 FY2027—$61.5 billion revenue ±$1.5 billion and approximately 1.15 billion diluted shares—not the succeeding quarters needed to prove the consensus path. [Micron, *FY2026 earnings release*, pp. 2 and 9–10](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm). S&P’s FY2027 revenue range itself spans $212.4 billion to $314.0 billion, encompassing materially different operating outcomes.

### Downturn view

A same-day summary of BNP Paribas’s note says the analyst expects DRAM/NAND supply and demand to approach parity in mid-2027, calendar-2028 earnings 45% below consensus and EPS bottoming around $86 in 2029. Its $775 target is ignored; the operating thesis is the relevant outside view. [Investing.com, *BNP Paribas cuts Micron rating on risks to 2028 hyperscaler capacity plans*, Nov. 24, 2026](https://ca.investing.com/news/stock-market-news/bnp-paribas-cuts-micron-rating-on-risks-to-2028-hyperscaler-capacity-plans-4978687).

This is a timing tail of outcome C, not a distinct cause. Capacity additions by Micron and competitors were already incorporated into C. The note’s claim of lower HBM content in a future NVIDIA configuration could not be verified in a primary source. NVIDIA currently describes Rubin as containing up to 288GB of HBM4 per GPU, with 2.8 times Blackwell’s bandwidth, and calls high-capacity HBM critical to its target workloads. [NVIDIA, *Inside NVIDIA Rubin GPU Architecture*, “Co-designing a memory subsystem”](https://developer.nvidia.com/blog/inside-nvidia-rubin-gpu-architecture-powering-the-era-of-agentic-ai/).

The evidence supports retaining C but does not establish that its existing 25% probability is understated.

## Outside fair values

### Morningstar

Morningstar’s October 1 report assigns **$700 per share**, no economic moat and very high uncertainty. It forecasts an exceptionally strong FY2027–FY2028 followed by a steep downturn beginning in FY2029. That path combines the near-term upper tail of A/B with the eventual cause of C; it is not a missing outcome. [Morningstar, *Equity Analyst Report: Micron Technology Inc.*, report dated Oct. 1, 2026, pp. 1 and 14](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/206117.pdf?_t=1790827221).

Its valuation summary uses [S]:

- 9.6% WACC and 9.7% cost of equity;
- a ten-year forecast with perpetuity in year 11;
- 5% Stage II EBI growth and a 20% investment rate;
- 1,129 million projected shares;
- $10.307 billion cash and $14.577 billion debt.

The report’s balance-sheet inputs predate Micron’s current balance sheet. Micron reported $73.453 billion of cash and marketable investments and $5.179 billion of debt, while current guidance uses about 1,150 million diluted shares. [Micron, *FY2026 earnings release*, pp. 2 and 6](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

Morningstar’s displayed DCF also does not arithmetically reach its stated fair value:

`616,905 + 18,878 + 258,828 + 10,307 − 14,577 = 890,341`

`890,341 / 1,129 = $788.61`, not $700 [D].

An unshown adjustment or asynchronous revision may explain the $88.61 difference, but the report does not identify it. A complete bridge to $700 is therefore impossible.

### SweetValueLab

SweetValueLab’s automated five-year perpetuity-growth DCF reports **$1,152.63** using a **12.80% WACC** and 1.15 billion shares. Its general methodology follows analyst revenue consensus for three years, fades revenue toward 3%, uses a mid-cycle cost structure for cyclical companies, and defines cash flow from conventional operating cash flow less capex. [SweetValueLab, *Micron Technology, Inc.—Stock Analysis*, “Valuation”](https://sweetvaluelab.com/stocks/mu); [SweetValueLab, *The valuation models, one by one*, “Discounted cash flow”](https://sweetvaluelab.com/manual/valuation-models).

Changing only the run’s rate from 9.32% to 12.80% lowers the weighted value to $549.01. The automated value instead rises above $1,100 because its forecast, five-year terminal timing and cash-flow basis differ. A full bridge is not computable because its Micron-specific annual cash-flow schedule and terminal-growth input are not exposed. Its operating-cash-flow definition also retains SBC’s cash-flow-statement addback, contrary to this run’s required owner-cash-flow convention.

## Corrections

No outside discrepancy is adopted:

- Outcomes and probabilities remain unchanged.
- No outcome value changes.
- No sensitivity requires restatement.
- The corrected weighted value remains **$809.16 per share**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Current S&P consensus—high-quality sell-side model aggregation—implies materially higher period-1 and period-2 revenue and adjusted income than B; StockAnalysis/S&P financial-forecast table. | Rejected; consensus is a future judgment and primary guidance covers only FQ1 FY2027. | — |
| C2 | Outside discrepancy | BNP Paribas expects supply-demand parity by mid-2027 and much lower 2028–2029 earnings; secondary summary of a sell-side note, medium-low quality because the note was unavailable. | Rejected; it is a timing tail of C and no new primary evidence establishes the timing. | — |
| C3 | Outside discrepancy | Morningstar’s direct institutional report—high outside quality—assumes no moat, a strong FY2027–FY2028 and steep FY2029 downturn. | Rejected; the path is already represented across A/B and C, and the report does not disprove the outcome-dependent moat branch. | — |
| C4 | Outside discrepancy | Morningstar uses stale cash, debt and projected-share inputs, and its displayed DCF arithmetic implies $788.61 rather than the stated $700; report p. 14 versus Micron’s FY2026 release. | Rejected; current primary figures support the run, and the missing $88.61 adjustment prevents a complete bridge. | — |
| C5 | Outside discrepancy | SweetValueLab’s low-quality automated DCF gives $1,152.63 using consensus revenue, a five-year horizon and conventional CFO-minus-capex cash flow. | Rejected; the method incorporates outside forecasts and an SBC addback inconsistent with this run’s required owner cash flow. | — |

## Consensus

Revenue and net income are USD billions; EPS is dollars per run share.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| Period 1 | Probability-weighted model | $242.500 | $140.332 | $122.03 |
| Period 1 | Most likely B | $255.000 | $157.941 | $137.34 |
| Period 1 | Outside consensus, adjusted and re-based | $284.654 | $210.141 | $182.73 |
| Period 2 | Probability-weighted model | $245.802 | $108.795 | $94.60 |
| Period 2 | Most likely B | $279.090 | $140.240 | $121.95 |
| Period 2 | Outside consensus, adjusted and re-based | $322.996 | $230.394 | $200.34 |

## Gaps

USD billions; gap is outside adjusted consensus minus B.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| Period 1 | +$52.200 | +$2.059 identifiable proxy; remaining basis not computable | +$18.367 | +$31.774 residual; pure margin not computable |
| Period 2 | +$90.155 | +$2.052 identifiable proxy; remaining basis not computable | +$22.062 | +$66.041 residual; pure margin not computable |

## Bridge

Effects are sequential within each named outside method where stated.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar $700 DCF | Discount rate 9.32% → 9.60% | −$32.02, to $777.14 | — |
| Morningstar $700 DCF | Shares 1,150m → 1,129m | +$14.46, to $791.60 | — |
| Morningstar $700 DCF | Ten periods and perpetuity in period 11 | $0.00 | — |
| Morningstar $700 DCF | Mechanically replace $48.706bn excess assets with reported Morningstar net debt of $4.270bn | −$45.98, to $745.61 | Exact effect is not comparable because Morningstar values FCFF while the run values owner cash flow with financing inside it. |
| Morningstar $700 DCF | Morningstar forecast path, Stage II investment and single-case treatment | Not computable | Annual FCFF, Stage III growth/investment and an $88.61-per-share reconciliation adjustment are absent. |
| SweetValueLab $1,152.63 DCF | Discount rate 9.32% → 12.80% | −$260.15, to $549.01 | — |
| SweetValueLab $1,152.63 DCF | Shares remain 1,150m | $0.00 | — |
| SweetValueLab $1,152.63 DCF | Ten-year outcome schedules → five-year consensus-led forecast | Not computable | Micron-specific annual cash flows, terminal growth and fade schedule are not exposed. |
| SweetValueLab $1,152.63 DCF | Owner cash flow without SBC addback → conventional CFO less capex | Not computable | Projected SBC and working-capital schedules are not exposed. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None—no outcome changed | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Architectural memory | 0.25 | $1,468.82 |
| B | Contracted oligopoly | 0.40 | $857.90 |
| C | Commodity reset | 0.25 | $276.82 |
| D | Execution displacement | 0.08 | $369.87 |
| E | Restructuring | 0.02 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$809.16** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None adopted | — | — | — |