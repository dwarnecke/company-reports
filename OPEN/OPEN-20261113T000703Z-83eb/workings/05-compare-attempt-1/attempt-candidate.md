# Opendoor Technologies — Compare stage

## Conclusion

No outside discrepancy warrants changing the refute-stage model, outcomes, or probabilities.

The corrected probability-weighted scenario value remains **$0.129462560 per share**, conventionally **$0.13**. The largest outside disagreement is operational rather than arithmetical:

- Current S&P consensus implies **$6.338 billion** of period-1 revenue, versus **$3.839 billion** in the probability-weighted model and **$4.120 billion** in O4, the highest-probability outcome. [D]
- The only complete public earnings series is a lagged S&P extract. Rebased to the model dates, it implies losses of **$456.9 million** in period 1 and **$421.7 million** in period 2. O4 models losses of **$669.6 million** and **$660.4 million**. [D]
- Primary evidence supports the possibility of higher volume—purchases and inventory expanded sharply—but does not support fixing a particular 2027 resale volume or margin. Q4 contribution profit is expected to fall sequentially, adjusted EBITDA is guided to a $70–$85 million loss, and $572 million of unrecognized ordinary and market-condition SBC remained at September 30. [S]
- The accessible outside fair values use contribution-profit multiples, stale automated DCFs, incomplete cash-flow definitions, or discount conventions inconsistent with the required equity hurdle. Their diagnostic convention changes are shown below, but none supplies primary evidence for a model correction.

Outside ratings, price targets, the market quote, and reverse-DCF reasoning did not enter this conclusion.

## Basis and constants

Valuation date: **November 12, 2026**. Security: **Opendoor Technologies Inc. common stock**, Nasdaq **OPEN**.

Unless stated otherwise, monetary figures are USD millions and per-share figures are USD.

The comparison starts from the refute-stage result:

- Common equity hurdle: **9.51%**.
- Diluted share count: **961.834753 million**.
- Excess assets: **$358 million**.
- Corporate-debt share of invested capital: **74.892704%**.
- Corrected weighted value: **$0.129462560 per share**.
- Highest-probability outcome: **O4 Inventory treadmill, 35%**.

The diluted count remains the best-supported count: 930.238919 million common shares outstanding at October 29 plus ordinary RSUs, options, ESPP shares and the corrected October director grant. Market-condition RSUs, warrants and convertible shares remain contingent; the notes are already counted as debt. [S/D]

Labels:

- **[S]** sourced fact.
- **[D]** derived amount.
- **[J]** judgment.

Calculations, including decimal checks, date rebasing, gap attribution and valuation bridges, are reproducible in [05-compare-calculations.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261113T000703Z-83eb/workings/05-compare-calculations.ps1).

## Outside coverage and quality

| Source | Source class and quality | Date alignment | Use and limitation |
|---|---|---|---|
| Aardvark Labs Q3 recap | Detailed independent practitioner research; highest-quality accessible outside report | Published November 6, after Q3 results and before valuation date | Supplies a documented FY2027 operating case and a contribution-profit multiple valuation. It is not an owner-cash DCF and uses adjusted earnings and future modeled shares. |
| S&P Global via StockAnalysis | Sell-side consensus aggregator; medium quality because underlying reports are inaccessible | Updated November 12 | Current FY2026 and FY2027 revenue are visible. FY2027 GAAP net income and FY2028 data are paywalled; visible EPS is explicitly non-GAAP. |
| S&P Global via Simply Wall St | Consensus aggregator; medium-low quality for this comparison | Page analysis updated November 3, before Q3 results; financial-data status still showed June 2026 | Only accessible public series containing annual revenue and “earnings” through 2028. It is used with a prominent staleness and definition limitation. |
| ThinkValue | Automated DCF/data aggregator; low quality | Fundamentals updated August 4, before Q3 | Publishes a ten-year FCFF schedule and $0.90 value, but several key input fields are hidden and the model predates Q3. |
| ValueInvesting.io | Automated valuation aggregator; low quality | Valuation dated September 29 | Reports a negative $26.57 DCF value and itself warns that the result may be invalid. Useful only for discount-rate, horizon and share-count diagnostics. |
| HousingWire, Real Estate News, forums | Trade press and practitioner/social leads | Current through Q3 results | Identified inventory clearance, missed profitability and dilution as topics. These were verified against filings and were already reflected in the run. |

Full current reports from BTIG, Goldman Sachs, UBS, KBW and other covering brokers were not publicly accessible. No public Morningstar analyst valuation for OPEN was identified. This is a coverage gap: the underlying analyst assumptions, GAAP-to-adjusted bridges, debt treatment and share counts cannot be inspected.

## Primary-evidence settlement

### Revenue and inventory

Opendoor bought **4,865 homes** and sold **2,728** in Q3. Inventory reached **7,596 homes** and a carrying value of **$2.568 billion**; $53 million of Q3 inventory valuation adjustments were recognized. Listed inventory older than 120 days rose from 9% to 18% sequentially. [S]

This supports the outside view that the seller funnel can create materially higher future revenue. It also supports the model’s contrary mechanism: acquisitions can outrun resale clearance and tie up capital without producing owner cash.

Management’s Q4 revenue floor—at least 40% growth from Q4 2025—implies approximately **$1.030 billion**, only modestly above Q3’s $1.022 billion. Management simultaneously expects contribution profit dollars to fall sequentially and adjusted EBITDA to be negative $70–$85 million. [S/D] There is no company revenue or margin guidance for 2027.

Therefore, the consensus revenue path is plausible within O1 or O2 but is not a sourced baseline that can replace the outcome distribution.

### Earnings basis and SBC

The current S&P page makes its visible EPS series explicitly non-GAAP. The lagged Simply Wall St table labels its series “earnings,” but does not publish the underlying analyst adjustment bridge. Treating it as consolidated net income is therefore a diagnostic convention, not an established fact.

The company’s primary filings show why the distinction matters:

- Q3 GAAP net loss was **$218 million**, including **$108 million** of SBC. [S]
- At September 30, **$466 million** of market-condition SBC remained to be recognized over approximately 2.2 years, and **$106 million** of ordinary RSU cost remained over approximately 2.4 years. [S]
- Management’s adjusted net income excludes SBC and other GAAP costs. [S]

The model keeps SBC expense in net income, as required. No outside source supplies a complete GAAP bridge that contradicts the model’s treatment.

### Shares and debt

Outside modeled share counts range from Aardvark’s **950 million** future base-case shares to ValueInvesting.io’s historical **964.74 million**. Neither supersedes the date-aligned **961.834753 million** count derived from the latest filing and subsequent director award. [S/D]

Automated valuation sites also mix corporate debt with inventory-backed debt. At September 30, Opendoor had:

- $698 million carrying value of convertible notes;
- $2.364 billion of asset-backed debt associated with $2.568 billion of inventory;
- $910 million cash and $98 million restricted cash. [S]

The run treats asset-backed funding as an operating liability against inventory and counts the corporate notes once. No outside source demonstrated a factual error in that convention.

## Consensus comparison methodology

Period 1 covers November 13, 2026 through November 12, 2027. Period 2 covers November 13, 2027 through November 12, 2028.

The complete public S&P series was rebased by calendar-day fractions:

- Period 1: `49/365 × FY2026 + 316/365 × FY2027`.
- Period 2: `49/365 × FY2027 + 317/366 × FY2028`.

This assumes revenue and earnings accrue uniformly within each fiscal year. That is a material limitation for a seasonal housing company, but quarterly GAAP consensus on a consistent post-Q3 basis was inaccessible.

The current S&P revenue-only series uses FY2026 revenue of $3.68 billion and FY2027 revenue of $6.75 billion, producing period-1 revenue of **$6.338 billion**. [S/D] Its period-2 revenue and GAAP net income are inaccessible.

The older complete extract uses:

| Fiscal year | Revenue | S&P “earnings” proxy |
|---|---:|---:|
| 2026 | $3,813 | $(579) |
| 2027 | $7,272 | $(438) |
| 2028 | $9,182 | $(419) |

EPS in the final table is recomputed on the run’s 961.834753 million shares rather than using vendor EPS.

## Interpretation of the consensus gap

The current period-1 revenue consensus exceeds the probability-weighted model by **$2.499 billion** and O4 by **$2.218 billion**. [D] It effectively assumes that the Q3 acquisition expansion converts rapidly into resales.

The complete, but older, consensus also assumes substantially better margins:

| Period | Consensus margin | Weighted-model margin | O4 margin |
|---|---:|---:|---:|
| 1 | (6.71)% | (13.45)% | (16.25)% |
| 2 | (4.72)% | (10.75)% | (15.02)% |

These are derived from each series’ displayed revenue and net income.

The net-income gap is split against O4 as instructed:

- **Basis:** zero quantifiable difference. This does not establish that the bases are identical; the public consensus source does not disclose analyst adjustments.
- **Scale:** revenue difference multiplied by O4’s net margin.
- **Margin:** the residual required to reconcile the gap.

Because O4 has a negative margin, applying its margin to consensus’s higher revenue produces more—not less—loss. Consequently, the consensus’s more favorable net income is entirely a margin assumption and must more than offset its larger revenue base.

## Outside valuation methods

### Aardvark Labs

Aardvark models FY2027 revenue of **$5.25 billion**, contribution margin of **4.5%**, contribution profit of **$236 million**, adjusted EBITDA of **$26 million**, and adjusted net loss of approximately **$121 million**. Its base value is **$1.49 per share**, while its 25%/60%/15% multiple-weighted value is approximately $1.50. [S-outside]

Its value is FY2027 contribution profit multiplied by 4×, 6× or 8× and divided by modeled future shares. It is not a present-value model of policy-defined owner cash. It does not explicitly bridge SBC, inventory investment, corporate refinancing, terminal reinvestment or the cost of shareholder-funded shortfalls. Its operating observations are useful, but its valuation convention is not adopted.

### ThinkValue

ThinkValue reports a **$0.90** per-share ten-year FCFF value. Its schedule declines revenue to $649.3 million by period 10 while increasing EBIT to $97.4 million and terminal FCFF to $46 million. [S-outside]

From its displayed terminal inputs:

- Terminal revenue growth: `681.3 / 649.3 − 1 = 4.9284%`.
- Reinvestment rate: `35.7 / 81.8 = 43.6430%`.
- Implied return on new capital: `4.9284% / 43.6430% = 11.2925%`. [D]

Changing only the run’s terminal return on new capital to 11.2925% raises the weighted value by merely **$0.0021 per share**. The full $0.90 difference therefore comes from operating cash flows, balance-sheet inputs or other hidden conventions, not that terminal convention alone.

The primary-evidence moat analysis does not support a permanent return on new capital above the 9.51% hurdle, so the convention is not adopted.

### ValueInvesting.io

ValueInvesting.io reports a negative **$26.57** five-year growth DCF using an 8.60% WACC and 964.74 million shares. It explicitly warns that its DCF result may be invalid. [S-outside]

Individual diagnostic changes to the run produce positive—not deeply negative—effects:

- Substitute 8.60% for the 9.51% equity hurdle: **+$0.0330**.
- Terminalize the same modeled path after period 5: **+$0.1303**, an estimate.
- Substitute 964.74 million shares: **−$0.0004**.

The outside negative result must therefore arise from its undisclosed cash-flow and debt treatment. It cannot be reconciled from published inputs and is rejected.

## Source register

Sources were retrieved or reverified on **November 12, 2026, between 19:05 and 19:26 CST**.

Primary sources:

- **P1 — SEC, Opendoor Technologies Inc., Form 10-Q for quarter ended September 30, 2026.** Cover; financial statements pp.5–7; inventory Note 2 pp.13–14; convertible notes Note 5 pp.18–21; equity and SBC Notes 9–10 pp.24–25; EPS table pp.26–27; MD&A pp.32–51. [Filing](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- **P2 — Opendoor, “Opendoor Reports Third Quarter 2026 Financial Results,” November 5, 2026.** Selected Highlights and Q4 2026 Outlook. [Release](https://opendoor.gcs-web.com/node/12081/pdf).
- **P3 — Opendoor, “3Q26 Investor Presentation.”** Management objectives and operating metrics, pp.3–4. [Presentation](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b).
- **P4 — SEC, Opendoor Form 8-K/A, November 2, 2026.** Item 5.02 correction of Michael Alfred’s director RSU award to 57,834 shares. [Filing](https://www.sec.gov/Archives/edgar/data/1801169/000114036126041579/ef20084672_8-ka.htm).
- **P5 — National Association of Realtors, “Existing-Home Sales Decreased 5.5% in October.”** National Snapshot. [Release](https://www.nar.realtor/newsroom/existing-home-sales-decreased-5-5-percent-october-nar-report).

Outside sources:

- **O1 — StockAnalysis, “Opendoor Stock Forecast.”** Financial Forecast table, data-source note and November 12 update. [Page](https://stockanalysis.com/stocks/open/forecast/).
- **O2 — Simply Wall St, “Opendoor Technologies Future Growth.”** “Earnings and Revenue Growth Forecasts” and “Company Analysis and Financial Data Status.” [Page](https://simplywall.st/stocks/us/real-estate-management-and-development/nasdaq-open/opendoor-technologies/future).
- **O3 — Aardvark Labs Capital Research, “Opendoor Finds Sellers Faster Than It Can Clear Homes,” November 6, 2026.** “Model Update & Valuation Framework” and “12-month equity value on FY2027 contribution profit.” [Report](https://research.aardvarklabs.co/research/open/earnings/2026-q3/open-2026-q3-recap).
- **O4 — ThinkValue, “Opendoor Technologies Inc. Valuation.”** Ten-year valuation schedule, valuation bridge and fundamentals-update note. [Page](https://www.thinkvalue.co/stocks/OPEN).
- **O5 — ValueInvesting.io, “OPEN Intrinsic Value.”** Valuation summary, invalid-model warning and key valuation metrics. [Page](https://valueinvesting.io/OPEN/valuation/intrinsic-value).
- **O6 — HousingWire, “Opendoor’s Q3 2026 loss widens as mortgage rates rise.”** Inventory, rates and capital-light strategy. [Article](https://www.housingwire.com/articles/opendoor-q3-2026-losses/).
- **O7 — Real Estate News, “Opendoor ‘behind schedule’ on profitability goal as losses mount,” November 6, 2026.** Profitability timing. [Article](https://www.realestatenews.com/2026/11/06/opendoor-behind-schedule-on-profitability-goal-as-losses-mount).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | Current S&P consensus via StockAnalysis, an aggregator of inaccessible sell-side reports, implies **$6.338B period-1 revenue**, versus $3.839B weighted and $4.120B in O4. Primary evidence confirms rapid acquisition growth but supplies no 2027 resale or revenue commitment; Q4 contribution profit is expected to decline. Recommend retaining the discrepancy as an O1/O2 versus O4 resolution test. (O1; P1–P3.) | **Unresolved** | **No** | O1–O5 and weighted value: **not computable** from revenue alone because segment mix, margin, inventory investment and borrowing are unspecified. |
| **C2** | Outside discrepancy | The lagged S&P “earnings” proxy implies period-1 and period-2 losses of $456.9M and $421.7M, versus O4 losses of $669.6M and $660.4M. The public source does not disclose GAAP adjustments. Primary evidence supports retaining $572M of unrecognized SBC in the forecast. Recommend no change absent a GAAP analyst bridge. (O2; P1.) | **Unresolved** | **No** | O1–O5 and weighted value: **not computable** because the outside margin, SBC, interest and tax assumptions are undisclosed. |
| **C3** | Outside discrepancy | Aardvark Labs, detailed practitioner research, values a FY2027 case at $1.49 and approximately $1.50 weighted using $5.25B revenue, 4.5% contribution margin and contribution-profit multiples. Its valuation uses adjusted earnings and a 12-month multiple rather than policy owner cash. Primary evidence supports its clearance concerns but not adopting its multiple. (O3; P1–P3.) | **Rejected** | **No** | O1–O5 and weighted value: full effect **not computable** from the reported multiple method. Its 950M-share convention alone would add an estimated O1 **+$0.0060**, O2 **+$0.0035**, O3/O4 **$0**, O5 **+$0.0003**, weighted **+$0.0016**. |
| **C4** | Outside discrepancy | ThinkValue, a low-quality automated DCF last updated before Q3, reports $0.90 per share and implies an 11.2925% terminal return on new capital. The primary-evidence moat analysis does not support that permanent excess return, and material cash/debt inputs are hidden. Recommend rejecting the valuation while retaining the terminal-return diagnostic. (O4; P1.) | **Rejected** | **No** | Terminal-RONIC convention only, **estimate**: O1 **+$0.0043**, O2 **+$0.0072**, O3/O4/O5 **$0**, weighted **+$0.0021**. Full outside-value effect is not computable. |
| **C5** | Outside discrepancy | ValueInvesting.io, a low-quality automated model, reports $(26.57) per share using a five-year DCF and warns that its result may be invalid. Its published rate, horizon and share count do not reproduce the negative result, so undisclosed cash-flow or debt treatment drives it. Recommend rejection. (O5.) | **Rejected** | **No** | Full O1–O5 and weighted effects: **not computable**. Separate weighted diagnostics are rate **+$0.0330**, five-year horizon **+$0.1303 estimate**, and shares **−$0.0004**; these are not combined. |
| **C6** | Outside discrepancy | Outside share counts of 950M and 964.74M differ from 961.834753M. The former is Aardvark’s future modeled count; the latter predates the latest filing-derived count. Latest primary evidence supports retaining 961.834753M. (O3, O5; P1, P4.) | **Rejected** | **No** | At 950M: O1 **+$0.0060**, O2 **+$0.0035**, O3/O4 **$0**, O5 **+$0.0003**, weighted **+$0.0016**. At 964.74M: O1 **−$0.0015**, O2 **−$0.0008**, O3/O4 **$0**, O5 **−$0.0001**, weighted **−$0.0004**. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-12 | Current S&P consensus, revenue only | **$6,337.9** | Not accessible | Not comparable; visible EPS is non-GAAP |
| P1, ending 2027-11-12 | Complete public S&P extract, lagged | **$6,807.6** | **$(456.9)** | **$(0.475)** |
| P1, ending 2027-11-12 | Probability-weighted model | **$3,839.3** | **$(516.4)** | **$(0.537)** |
| P1, ending 2027-11-12 | O4 Inventory treadmill | **$4,120.0** | **$(669.6)** | **$(0.696)** |
| P2, ending 2028-11-12 | Current S&P consensus | Not accessible | Not accessible | Not accessible |
| P2, ending 2028-11-12 | Complete public S&P extract, lagged | **$8,929.0** | **$(421.7)** | **$(0.438)** |
| P2, ending 2028-11-12 | Probability-weighted model | **$3,828.9** | **$(411.8)** | **$(0.428)** |
| P2, ending 2028-11-12 | O4 Inventory treadmill | **$4,396.5** | **$(660.4)** | **$(0.687)** |

## Gaps

The gap is consensus net income minus O4 net income. “Basis” is zero quantifiable difference, not a claim that no undisclosed adjustment exists.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1, ending 2027-11-12 | **+$212.7** | **$0.0 quantifiable; analyst adjustment bridge unavailable** | **$(436.8)** | **+$649.6** |
| P2, ending 2028-11-12 | **+$238.7** | **$0.0 quantifiable; analyst adjustment bridge unavailable** | **$(680.9)** | **+$919.6** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 revenue acceleration | O1, O2 versus O4 | **Under-argued timing externally.** Consensus implies much faster resale conversion; primary evidence confirms acquisition growth but supplies no 2027 revenue guidance. | Higher home-sales volume would raise revenue, inventory and warehouse funding together; effect on value is indeterminate without realized margin and clearance speed. |
| Seller funnel outruns resale capacity | O2 versus O4 | **Already weighed; sharpened by Aardvark.** Q3 purchases exceeded sales by 2,137 homes, inventory rose to $2.568B and aged listings doubled sequentially. | Sustained purchase-to-sale gaps with weak contribution per sale push toward O4; stable inventory and recovering margins support O2. |
| Spring-cohort clearance and Q4 margin decline | O2 versus O4 | **Already weighed.** Management expects remaining spring homes to affect results through Q1 and Q4 contribution profit to decline. | Determines whether Q2’s profitable-market-maker economics were repeatable or temporary. |
| 1P/2P/3P and Cash Now, More Later | O1 or O3 | **Already weighed.** Products are live, but product-level revenue, owner cash and capital requirements remain undisclosed. | Verified service contribution with less inventory supports O1; constraint-led inventory runoff with a smaller service company supports O3. |
| Mortgage, title and escrow attach | O1 | **Already weighed.** Mortgage is growing from a small base; title attachment is material within eligible Opendoor transactions. | Material disclosed contribution without inventory investment strengthens O1; adoption without profit changes nothing. |
| SBC, dilution and convertible settlement | O1–O5 | **Missing as a dedicated prior outside-topic row, but modeled.** $572M unrecognized SBC and substantial contingent securities remain; 2030 note settlement form is unresolved. | SBC expense is already in net income. Cash settlement would reduce cash or require refinancing; share settlement would dilute, but the policy holds shares constant until the event is observable. |
| Adjusted profit versus owner cash | All outcomes | **Already present in the model but often blurred outside.** Adjusted net income excludes SBC and does not capture equity-funded inventory investment. | Adopting adjusted profit as owner cash would materially overstate value and violate policy; rejected. |
| ROAD Act implementation | O1–O5, especially O3/O5 | **Already weighed.** Statute contains renovated-for-sale exceptions; implementation remains unresolved. | Broad eligibility supports continuing 1P paths; restrictive rules favor O3 or, with funding stress, O5. |
| Mortgage rates and October housing deterioration | O2, O4, O5 | **Already weighed in refute.** October existing-home sales fell 5.5% month over month with high mortgage rates and 5.1 months of supply. | Prolonged weak clearance lowers margins and borrowing-base quality; one monthly observation does not justify a probability change. |
| Realtor.com, Zillow and Redfin distribution | O1/O2 | **Already weighed.** Relationships are useful but non-exclusive; Rocket’s Redfin ownership creates a competing integrated ecosystem. | Protected distribution would support O1, but no such protection is evidenced. |
| AI underwriting and proprietary data | O1/O2 versus O4 | **Already weighed.** Operating costs improved, but realized Q3 margins and inventory adjustments worsened; no licensing customer exists. | Sustained lower forecast error and better owner cash support O1/O2; cost savings without resale economics remain consistent with O4. |
| Proprietary-data licensing | None | **Absent from primary evidence.** Forum and promotional theses lack a contract, customer or revenue disclosure. | Rejected until observable commercial evidence exists. |

## Bridge

Each effect starts independently from the corrected **$0.129462560** weighted value. Effects are not cumulative and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Aardvark FY2027 contribution-profit multiple | Shares: 961.834753M → 950M | **+$0.0016** | Contribution-profit exit multiples, one-year valuation date, adjusted-loss basis and outside outcome weights cannot be translated into the owner-cash DCF one convention at a time. |
| ThinkValue ten-year FCFF | Explicit horizon: ten years → ten years | **$0.0000** | No horizon difference. |
| ThinkValue ten-year FCFF | Terminal return on new capital: run schedule → implied 11.2925% | **+$0.0021 estimate** | Published discount path, cash, debt and share inputs are hidden. No moat supports permanent excess return. |
| ValueInvesting.io five-year DCF | Discount rate: 9.51% equity hurdle → 8.60% WACC | **+$0.0330** | Its use of WACC for common owner cash is inconsistent with this run’s required equity hurdle. |
| ValueInvesting.io five-year DCF | Explicit horizon: ten years → five years, terminalizing period-5 run ratios | **+$0.1303 estimate** | The site’s exact exit-growth or terminal cash-flow formula is not published. |
| ValueInvesting.io five-year DCF | Shares: 961.834753M → 964.74M | **−$0.0004** | — |
| ValueInvesting.io five-year DCF | Terminal return on new capital and moat life | — | Neither is stated. Its negative value cannot be reconciled without the hidden operating cash flows and debt treatment. |

## Change log

No outside discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None | — | O1–O5 unchanged | All outcome values and weighted value unchanged |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | **15%** | **$0.482438** |
| O2 | Profitable market-maker | **20%** | **$0.277035** |
| O3 | Orderly pivot | **22%** | **$0.000000**; unfloored **$(0.296680)** |
| O4 | Inventory treadmill | **35%** | **$0.000000**; unfloored **$(6.199613)** |
| O5 | Restructured runoff | **8%** | **$0.021124** |
|  | **Probability-weighted scenario value** | **100%** | **$0.129463** |