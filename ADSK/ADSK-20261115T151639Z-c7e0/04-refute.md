# Autodesk, Inc. (ADSK) — Refute stage

All amounts are USD millions except per-share values. **S** = sourced fact, **D** = derived amount, **J** = judgment. No market quote, analyst valuation, consensus estimate or reverse DCF was used.

The corrected probability-weighted scenario value is **$188.54 per share**, down from **$191.40**. Two valuation defects were applied:

- Operating-cash interest was omitted, adding **$2.01 per weighted share**.
- O1–O3 terminal reinvestment was insufficient to support modeled returns on new capital of 131%–263%; correcting the fade to a 33.4% historical reference removes **$4.88 per weighted share**.

Outcome definitions and probabilities remain unchanged.

## Findings

### R1 — Operating-cash interest was omitted

The model retained **$1.5 billion J** as operating cash inside invested capital but set non-operating income to zero. Only income on the separately valued excess assets should have been removed.

Autodesk reported **$52 million S** of interest income in H1 FY2027. Cash and marketable securities were **$2,973 million S** at January 31 and **$4,357 million S** at July 31. The observed annualized yield is:

`($52 × 2) / (($2,973 + $4,357) / 2) = 2.8377% D`

Interest attributable to operating cash is therefore:

`$1,500 × 2.8377% = $42.565 million annually D`

It is added to pretax income and taxed at each outcome’s existing tax rate. The exact conditional effects are O1 **+$2.12**, O2 **+$2.12**, O3 **+$2.04**, O4 **+$1.65**, O5 **$0.00**, and weighted value **+$2.01**.

Source: Autodesk, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000061/adsk-20260731.htm), balance sheet p.6 and Note 18 “Segments,” p.26.

### R2 — O1–O3 terminal reinvestment did not support their returns on new capital

The original terminal schedules implied:

| ID | Terminal growth | Terminal NOPAT | Net investment | Reinvestment rate | Implied RONIC |
|---|---:|---:|---:|---:|---:|
| O1 | 3.5% | $5,027.3 | $134.8 | 2.68% | **130.8%** |
| O2 | 3.5% | 4,454.2 | 90.2 | 2.03% | **172.9%** |
| O3 | 3.0% | 3,767.1 | 42.9 | 1.14% | **263.3%** |
| O4 | (1.0%) | 753.7 | (80.8) | (10.73%) | 9.3% |

The explanation—that R&D is expensed and deferred revenue supplies capital—is directionally valid, but it does not establish that incremental revenue can require only 1%–3% of NOPAT as reinvestment indefinitely. The cited switching-cost moat supports returns above the hurdle; it does not quantify returns of 131%–263%. The separate ecosystem-control moat also fails the barrier test discussed in R3.

I reconstructed an accounting-consistent historical reference using normalized NOPAT and the same reinvestment convention:

`capex − D&A + working-capital investment + intangible purchases`

Because terminal margins are stable, revenue growth is the relevant steady-state NOPAT-growth proxy.

| Year | Normalized NOPAT | Net investment | Reinvestment rate | Revenue growth | `growth / reinvestment rate` |
|---|---:|---:|---:|---:|---:|
| FY2024 | $899.6 | $373 | 41.46% | 9.83% | 23.71% |
| FY2025 | 1,099.9 | 380 | 34.55% | 11.53% | **33.39%** |
| FY2026 | 1,257.2 | 382 | 30.38% | 17.53% | 57.71% |

Normalized NOPAT adds back disclosed restructuring before applying each year’s effective tax rate. The **33.39% three-year median D/J** is used as the terminal reference. It is materially above the 9.56% hurdle and therefore continues to recognize switching-cost economics, but it does not assume an efficiency never demonstrated in the filed history.

The correction leaves revenue, margins, D&A, capex, working capital and terminal growth unchanged. Other identified reinvestment fades from its original period-5 ratio to the amount required for 33.39% RONIC in period 10. O4 is unchanged because its 9.3% terminal return is already below `r`.

Source facts: Autodesk, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), consolidated statements pp.64–70, restructuring reconciliation pp.53–54, and cash-flow statement pp.68–70.

### R3 — “Distribution and ecosystem control” is not a moat

The research stage classified Autodesk’s reseller/developer ecosystem as a structural distribution moat. The evidence demonstrates reach, not control:

- Autodesk can increasingly transact directly without substantial revenue disruption.
- Resellers receive incentives and can move to competitive products.
- No exclusive reseller, developer or complement access was established.
- Autodesk describes its ecosystem as supporting scale and extensibility, but not as a channel rivals cannot access.

The item is reclassified to **not a moat — result mistaken for cause/support rivals can obtain**. It enters customer-acquisition cost, product attractiveness and execution risk. The signed valuation effect is **$0.00** because the model assigned no separable numerical return to it, and R2 independently corrects the unsupported terminal reinvestment.

Source: Autodesk, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), Business pp.8–11 and Risk Factors pp.26–27; Autodesk, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000061/adsk-20260731.htm), “Marketing and Sales,” p.29.

### R4 — Switching-cost durability is outcome-dependent, not structural across all outcomes

Embedded data, training, content libraries and connected workflows remain a present barrier. The classification error is durability: O4 expressly assumes that open and agent-native tools erode migration cost, while Autodesk confirms that customers can download files and export to IFC.

The moat is reclassified:

- **Benefit:** retained demand and pricing capacity.
- **Barrier:** installed data, training, custom integrations and workflow disruption.
- **End condition:** effective open-data/context portability or scaled migration to rival workflows.
- **Durability:** **outcome-dependent—holds beyond period 10 in O1–O3, fails in O4**.

The valuation effect is **$0.00** because the schedules already treated the barrier this way: O1–O3 retained excess returns while O4’s terminal return fell below `r`.

Source: Autodesk, [“AEC Data Model APIs: What customers should know about access, value and pricing,” lines 176–192](https://adsknews.autodesk.com/en/views/aec-data-model-api-pricing/), November 12, 2026.

### R5 — Strategic investments’ realizable value remains unresolved

The model adds the **$392 million S** carrying amount to equity value. Autodesk says these privately held securities lack readily determinable fair values, use the measurement alternative and are generally transfer-restricted. Carrying value is therefore sourced, but realizable value is not.

No correction is applied because policy calls for the research-stage excess asset amount and no better primary valuation exists. If recovery were zero, the downside bound is **$1.87 per solvent-outcome share** and **$1.85 weighted**; possible upside cannot be quantified. O5 remains at zero because its equity floor already binds.

Source: Autodesk, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000061/adsk-20260731.htm), Note 5 “Financial Instruments,” pp.11–12.

### R6 — Valuation-date cash remains unresolved

The pro-forma **$1,827 million** post-MaintainX liquidity amount rolls forward the July balance sheet only for disclosed acquisition and borrowing events. Cash generated or spent between August 1 and November 15 was unavailable because Q3 results had not been released. Autodesk scheduled Q3 reporting for November 24, 2026.

The direction and per-share effect cannot be established without the October 31 balance sheet. No correction is applied.

Source: Autodesk, [Q3 FY2027 results-call announcement](https://investors.autodesk.com/index.php/news-releases/news-release-details/autodesk-extends-invitation-join-financial-results-conference-53), November 2, 2026.

### R7 — MaintainX amortization remains unresolved

Period-1 D&A is 35%–53% above the latest-quarter annualized run rate. This is directionally consistent with a full year of MaintainX acquisition amortization, but Autodesk said a preliminary purchase-price allocation was impracticable to disclose. No later PPA existed by the valuation date.

There is no evidence that the modeled D&A is wrong, so it remains an explicitly uncertain judgment. Its per-share effect cannot be computed without acquired intangible values and useful lives.

Source: Autodesk, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000061/adsk-20260731.htm), Note 19 “Subsequent Events,” p.27.

## Corrections and independent recomputation

### Trailing baseline

The filing bridge was reproduced without correction:

| Line | FY2026 | Current YTD | Prior-year YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $7,206 | $3,980 | $3,396 | **$7,790** |
| Net income attributable to common | 1,124 | 983 | 465 | **1,642** |
| D&A and accretion | 195 | 101 | 95 | **201** |
| Capex | 43 | 31 | 17 | **57** |
| Working-capital investment | 501 | 310 | 326 | **485** |
| SBC expense | 788 | 339 | 421 | **706** |
| Operating income | 1,578 | 1,140 | 677 | **2,041** |

Owner-cash bridge:

| Line | Amount |
|---|---:|
| Net income | $1,642 |
| Plus D&A | 201 |
| Less capex | (57) |
| Less working-capital investment | (485) |
| Less intangible purchases | (35) |
| **Operating owner cash before financing** | **1,266** |
| Plus TTM net borrowing | 993 |
| **Mechanical owner cash** | **$2,259** |

The TTM restructuring, SBC, tax and working-capital figures also reproduce. No baseline transcription error was found.

Sources: Autodesk, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), statements pp.64–70; Autodesk, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000061/adsk-20260731.htm), statements pp.4–7.

### Rate and probability checks

The rate is correct:

`5.15% Treasury + 4.41% ERP = 9.56%`

The 5.15% is the November 13, 2026 nominal 10-year par yield; November 14–15 were weekend days. The ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout estimate. [U.S. Treasury, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran/NYU Stern, November 1 ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

Probabilities also add exactly:

`30% + 17% + 41% + 11% + 1% = 100%`

### Period-1 tests

Period 1 is mostly FY2028, so comparison with FY2027 guidance is a timing test rather than a same-period forecast comparison.

| ID | Revenue | Vs. FY27 midpoint | Vs. Q2 run rate | Margin vs. 25%–27% guidance / 29% run rate | Capex vs. $70 guidance / $56 run rate | D&A vs. $200 run rate |
|---|---:|---:|---:|---|---|---|
| O1 | $9,040 | +8.7% | +10.5% | 26.0%; within / −10.3% | $81.4; +16.3% / +45.3% | $271.2; +35.6% |
| O2 | 8,975 | +7.9% | +9.7% | 25.0%; within / −13.8% | 80.8; +15.4% / +44.2% | 305.2; +52.6% |
| O3 | 8,780 | +5.5% | +7.3% | 26.5%; within / −8.6% | 74.6; +6.6% / +33.3% | 272.2; +36.1% |
| O4 | 8,452 | +1.6% | +3.3% | 25.0%; within / −13.8% | 76.1; +8.7% / +35.8% | 270.5; +35.2% |

O1’s revenue variance remains supported by its platform-acceleration mechanism. O2 and O4’s margin variances are explained by acquisition losses/integration and competitive pressure, respectively. The D&A variance remains unresolved under R7 rather than disproved.

Current guidance and Q2 run-rate inputs come from Autodesk’s [Q2 FY2027 results release, Business Outlook and GAAP tables](https://investors.autodesk.com/index.php/news-releases/news-release-details/autodesk-inc-announces-fiscal-2027-second-quarter-results).

### Corrected terminal economics and valuation

| ID | Original net investment | Corrected net investment | Original RONIC | Corrected RONIC | Corrected terminal owner cash | Explicit PV | Terminal PV | Corrected per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $134.8 | **$528.0** | 130.8% | **33.39%** | $4,618.7 | $19,319.2 | $30,586.2 | **$241.07** |
| O2 | 90.2 | **467.3** | 172.9% | **33.39%** | 4,070.0 | 16,851.1 | 26,952.6 | **212.01** |
| O3 | 42.9 | **338.5** | 263.3% | **33.39%** | 3,447.2 | 16,165.6 | 21,088.2 | **180.82** |
| O4 | (80.8) | **(80.8)** | 9.3% | **9.3%** | 635.9 | 8,385.7 | 2,416.7 | **54.86** |
| O5 | — | — | — | — | — | — | — | **0.00** |

Each solvent equity value is explicit PV plus terminal PV plus **$719 million** of separately valued excess assets, divided by **210 million shares**.

The O5 recovery independently reproduces:

`$2,802.75 recoverable assets − $5,804 priority claims = −$3,001.25`

`−$3,001.25 / 210 = −$14.29 per share unfloored`

The common-equity floor therefore remains **$0.00**.

### Other arithmetic and structural tests

- The independently rebuilt original schedules reproduce O1 **$245.438003**, O2 **$216.154539**, O3 **$183.341012**, and O4 **$53.208928** before corrections. Thus there is no general discounting or terminal-value arithmetic error.
- Repeated decimal multiplication reproduces period-1 and period-10 discount factors of **1.0956** and approximately **2.4918**.
- Holding period-5 ratios through terminal reproduces O1 **$238.44**, O2 **$202.63**, O3 **$179.41**, and O4 **$71.31**.
- Every corrected balance sheet has a zero owner-capital roll-forward residual.
- SBC remains expensed in net income and is not added back.
- Excess assets, debt and strategic investments are each counted once.
- No solvent outcome has negative owner cash requiring an additional owner contribution.

The rerunnable calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261115T151639Z-c7e0/workings/04-refute-recompute.ps1).

## Outcome and probability challenge

No outcome or probability defect was established:

- O1 excludes MaintainX from the platform mechanism.
- O2 requires MaintainX/operations to be the dominant incremental engine.
- O3 requires neither platform nor operations to dominate.
- O4 is displacement through lower switching costs and open alternatives, not merely lower growth.
- O5 gives restructuring/default priority over the operating paths, preventing an overlapping default tail.
- Macro, cyber, regulation and international shocks remain conditions within outcomes rather than overlapping outcomes.

The rationales contain supporting and contrary evidence, and no filing published by the valuation date contradicts them. Q3 results were scheduled for November 24, after the November 15 valuation date. Probabilities therefore remain **30% / 17% / 41% / 11% / 1%**.

## Source register

All sources were re-opened and verified on **2026-11-15 at 10:17 CST**.

| Publisher and document | Precise locator |
|---|---|
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 13, 2026 row; nominal 10-year column, 5.15% |
| Aswath Damodaran/NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) | November 1, 2026 trailing-12-month adjusted-payout implied ERP, 4.41% |
| Autodesk, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm) | Business pp.8–11; Risk Factors pp.26–27; statements pp.64–70; restructuring reconciliation pp.53–54 |
| Autodesk, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/769397/000076939726000061/adsk-20260731.htm) | Balance sheet p.6; Note 5 pp.11–12; Note 18 p.26; Note 19 p.27; Marketing and Sales p.29 |
| Autodesk, [Fiscal 2027 Second Quarter Results](https://investors.autodesk.com/index.php/news-releases/news-release-details/autodesk-inc-announces-fiscal-2027-second-quarter-results) | Business Outlook; FY2027 guidance; Q2 GAAP tables |
| Autodesk, [AEC Data Model API pricing explanation](https://adsknews.autodesk.com/en/views/aec-data-model-api-pricing/) | “What customers should know” and data-access Q&A, November 12, 2026 |
| Autodesk, [Q3 results-call announcement](https://investors.autodesk.com/index.php/news-releases/news-release-details/autodesk-extends-invitation-join-financial-results-conference-53) | November 2, 2026 announcement; November 24 reporting date |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model retained $1.5bn of operating cash in invested capital but removed all interest income. H1 interest and average liquid assets imply $42.565m annual operating-cash interest. Add it before tax. | Confirmed | Yes | O1 **+$2.12 exact**; O2 **+$2.12**; O3 **+$2.04**; O4 **+$1.65**; O5 **$0.00**; weighted **+$2.01** |
| R2 | Assumption | Terminal net investment supported RONIC of 130.8%–263.3%, versus a normalized FY2024–FY2026 range of 23.7%–57.7%. Fade reinvestment to the 33.39% historical median while preserving outcome revenue, margins and growth. | Confirmed | Yes | O1 **−$6.49 estimate**; O2 **−$6.26**; O3 **−$4.55**; O4/O5 **$0.00**; weighted **−$4.88** |
| R3 | Assumption | Reseller/developer reach was mislabeled as distribution control. Partners can multi-home or move to competing products, and no exclusive barrier was established. Reclassify as not a moat. | Confirmed | Yes | O1–O5 and weighted **$0.00 exact incremental effect**; no separable model parameter depended on it |
| R4 | Assumption | Switching costs were labeled structural even though O4 assumes their erosion and Autodesk permits downloads and IFC export. Reclassify durability as outcome-dependent: O1–O3 only. | Confirmed | Yes | O1–O5 and weighted **$0.00 exact**; schedules already condition the moat this way |
| R5 | Assumption | The $392m strategic-investment carrying amount is not a readily determinable fair value and is transfer-restricted. Realizable value cannot be established. | Unresolved | No | O1–O4 downside bound **−$1.87** if recovery is zero; O5 $0 due floor; weighted downside bound **−$1.85**; upside unquantifiable |
| R6 | Assumption | August 1–November 15 cash generation is absent from the pro-forma opening balance sheet because Q3 had not been reported. | Unresolved | No | Cannot be computed without the October 31 balance sheet; affects excess assets and potentially O5 recovery |
| R7 | Assumption | Period-1 D&A is 35%–53% above the Q2 run rate, but MaintainX’s PPA and acquired intangible lives were unavailable. | Unresolved | No | O1–O4 and weighted effect cannot be computed; O5 remains $0 |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Platform takeoff | $245.44 | **$241.07** |
| O2 Operations breakout | 216.15 | **212.01** |
| O3 Core compounding | 183.34 | **180.82** |
| O4 Open-stack erosion | 53.21 | **54.86** |
| O5 Funding break | 0.00 | **0.00** |
| **Probability-weighted value** | **$191.40** | **$188.54** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 30% → 30% | $245.44 → $247.56 |
| R1 | O2 | 17% → 17% | $216.15 → $218.27 |
| R1 | O3 | 41% → 41% | $183.34 → $185.38 |
| R1 | O4 | 11% → 11% | $53.21 → $54.86 |
| R1 | Weighted | 100% → 100% | $191.40 → $193.41 |
| R2 | O1 | 30% → 30% | $247.56 → $241.07 |
| R2 | O2 | 17% → 17% | $218.27 → $212.01 |
| R2 | O3 | 41% → 41% | $185.38 → $180.82 |
| R2 | Weighted | 100% → 100% | $193.41 → $188.54 |
| R3 | O1–O5 | Unchanged | No valuation change; moat classification corrected |
| R4 | O1–O5 | Unchanged | No valuation change; durability classification corrected |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform takeoff | 30% | **$241.07** |
| O2 | Operations breakout | 17% | **$212.01** |
| O3 | Core compounding | 41% | **$180.82** |
| O4 | Open-stack erosion | 11% | **$54.86** |
| O5 | Funding break | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$188.54** |