**Constants —** `r = 9.5600% = 5.15%` nominal 10-year Treasury par yield (November 13, 2026) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout (November 1, 2026), added without intermediate rounding; valuation date November 15, 2026; diluted shares 14.114063709 billion; excess assets $62.378 billion; `L = $38.844bn debt and finance leases / $153.621bn operating invested capital = 25.2856%`; schedules are USD billions except per-share amounts and stated operating drivers. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, ERP update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

# SPCX forward DCF

The complete decimal calculation is reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261115T074405Z-f408/workings/03-model-dcf.ps1:1). Its arithmetic control returns `1.10² = 1.21`.

“Fact” denotes a filing or other primary-source figure, “derived” denotes reproduced arithmetic, and “judgment” denotes a forecast input. No market quote, consensus estimate, analyst target, or reverse DCF enters the model.

## Material model findings

The six outcome mechanisms and probabilities remain unchanged. Exact modeling does, however, expose a financing inconsistency in the weigh-stage shorthand:

- The policy requires net borrowing to equal `L × net investment`. Consequently, positive terminal investment normally produces positive borrowing, not discretionary debt repayment.
- O1’s weigh-stage bridge assumed net debt repayment of 2% of revenue. Applying the required `L` instead produces terminal borrowing of approximately 2.3% of revenue and an 18.3% modeled owner-cash margin, rather than the shorthand 13%.
- Terminal capex was raised from the weigh-stage shorthand in O2, O3 and O5 to prevent terminal growth from depending on unexplained returns on new capital: O2 ends at 26.0% of revenue, O3 at 17.0%, and O5 at 22.2%.
- The resulting modeled terminal owner-cash margins are 18.3% for O1, 10.2% for O2, 15.6% for O3, and 0.5% for O5. These are calculation refinements, not changes in outcome probability.

A second check corrected the preliminary invested-capital classification: restricted cash is excluded from excess assets but supports operating letters of credit, so it belongs in operating capital. This produces operating invested capital of $153.621 billion and `L = 25.2856%`.

## Common assumptions

### Hurdle and terminal growth

The terminal growth rate is **4.04% derived**, calculated as `(1.02 real growth × 1.02 inflation) − 1`. The latest Federal Reserve projections give 2.0% longer-run real GDP growth and 2.0% inflation. [Federal Reserve, *September 2026 Summary of Economic Projections*, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).

Period 10 growth is 4.17% in O1, 3.99% in O2, 4.68% in O3, 4.49% for the O4 pro forma, and 5.88% in O5—each within approximately two percentage points of `g`.

### Opening operating balance sheet and financing

The September 30, 2026 operating balance sheet is derived as follows:

| Line | Amount | Classification |
|---|---:|---|
| Total assets | $254.045 | Fact |
| Less excess assets | (62.378) | Research-stage judgment/derived |
| Operating assets, including restricted cash | **191.667** | Derived |
| Total liabilities | $77.277 | Fact |
| Less debt and finance leases | (38.844) | Fact |
| Less accrued interest | (0.387) | Fact |
| Operating liabilities | **38.046** | Derived |
| Operating invested capital | **153.621** | Derived |
| Debt and finance leases | 38.844 | Fact |
| `L` | **25.2856%** | Derived |

The detailed opening roll-forward is $30.000 operating cash, $(18.533) net working capital, $96.877 productive assets, $48.423 goodwill, and $(3.146) other net operating assets. [SpaceX Q3 2026 Form 10-Q, balance sheet p. 4; Notes 7, 9 and 11, pp. 16–22](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Every operating outcome uses `L`. The proposed Apollo financing supports lender availability but is not yet an executed lease and does not disclose its fixed rate, while the major cloud contract can be terminated on 90 days’ notice. That evidence is insufficient to replace `L` with an outcome-specific lender share. [SpaceX October 24, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm); [SpaceX/SEC, Google Cloud Service Agreement, pricing and termination provisions](https://www.sec.gov/Archives/edgar/data/1181412/000162828026041150/spacexagreementfwp.htm).

Interest is 6.3% of opening debt each period, matching the weighted fixed rate on the company’s equipment financings and approximately the effective cost of its unsecured notes. Existing debt is sustainably refinanced. Net new borrowing is:

`25.2856% × (capex − D&A + working-capital investment + other reinvestment)`.

The zero-borrowing sensitivity holds existing principal constant and refinances it, but sets every new-borrowing flow to zero.

### Tax, SBC and normalization

The model charges 21% on positive pretax income and no benefit on losses. This is the federal statutory rate; the filing says U.S. deferred tax assets remain substantially valuation-allowanced, and it does not disclose enough current NOL information to model the timing of cash-tax shelter. [SpaceX Q3 2026 Form 10-Q, Note 15, pp. 27–28](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Operating margins include SBC. SBC is never added back. Forecast SBC declines from 12% of revenue in period 1 to 3% in O1/O3, 4% in O2, and 5% in O5 as the acquisition-award charge runs off; these are judgments embedded in the operating margins, not separate cash-flow adjustments.

Forecast earnings exclude investment and digital-asset gains and losses, debt-extinguishment expense, restructuring, the tax valuation-allowance release, and the Q3 tariff refund. O5’s judgmental $30 billion goodwill and $20 billion productive-asset impairments in period 2 reduce invested capital but are excluded from normalized owner cash because they are noncash write-downs.

### Timing and post-balance-sheet cash

Each period ends on November 15: P1 is November 15, 2027, through P10 on November 15, 2036. Cash is received or spent at period-end for discounting.

The September 30–November 15 stub is not separately reported. The model assumes unreported operating cash generation financed the unreported stub spending, leaving the research-stage $62.378 billion excess-asset amount unchanged at the valuation date. This is a material judgment and limitation. Period 1 begins on November 15, so it does not count the preceding stub as a future cash flow.

Interest income on excess cash and investments is excluded from operating income. Excess assets are instead added once to equity value.

## Period 1 construction

### Revenue and capex components

The period begins with approximately half of Q4 2026 remaining, followed by Q1–Q3 2027 and approximately half of Q4 2027.

| ID | Line | Nov. 15–Dec. 31, 2026 | Q1 2027 | Q2 2027 | Q3 2027 | Oct. 1–Nov. 15, 2027 | P1 total |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Revenue | 12.50 | 35.00 | 42.00 | 45.00 | 25.50 | **160.00** |
| O1 | Capex | 18.75 | 30.00 | 30.00 | 21.00 | 10.25 | **110.00** |
| O2 | Revenue | 12.50 | 35.00 | 38.00 | 42.00 | 22.50 | **150.00** |
| O2 | Capex | 18.75 | 30.00 | 30.00 | 21.00 | 10.25 | **110.00** |
| O3 | Revenue | 12.50 | 34.00 | 30.00 | 30.00 | 18.50 | **125.00** |
| O3 | Capex | 18.75 | 20.00 | 15.00 | 8.00 | 3.25 | **65.00** |
| O4 | Revenue | 12.50 | 35.00 | 38.00 | 42.00 | 22.50 | **150.00** |
| O4 | Capex | 18.75 | 30.00 | 30.00 | 21.00 | 10.25 | **110.00** |
| O5 | Revenue | 12.50 | 33.00 | 24.00 | 23.00 | 12.50 | **105.00** |
| O5 | Capex | 18.75 | 15.00 | 10.00 | 7.00 | 4.25 | **55.00** |
| O6 | Revenue | 12.50 | 33.00 | 24.00 | 22.00 | 13.50 | **105.00** |
| O6 | Capex | 18.75 | 30.00 | 25.00 | 18.00 | 8.25 | **100.00** |

The $12.50 billion initial revenue stub is anchored to management’s $100 billion December annualized-revenue goal. Q1 inputs remain inside the $33–$37 billion guidance range. The $18.75 billion capex stub is half the $37.5 billion Q4 guidance midpoint. Subsequent quarters are judgments reflecting each outcome’s mechanism. [SpaceX, *Third Quarter 2026 Webcast Transcript*, pp. 6–9](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf).

### Required comparison table

Q3 annualized amounts are derived from the latest filings: revenue `4 × $14.575bn = $58.300bn`; D&A `4 × ($8.934bn nine-month − $5.290bn first-half) = $14.576bn`; capex `4 × ($48.069bn nine-month − $28.476bn first-half) = $78.372bn`. The normalized Q3 operating margin is approximately 18.1% after removing the tariff benefit and minor acquisition/restructuring costs but retaining SBC. [Q3 2026 Form 10-Q, statements and segment tables](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm); [Q2 2026 Form 10-Q, segment table](https://www.sec.gov/Archives/edgar/data/1181412/000162828026052535/spcx-20260630.htm).

| ID | Line | Outcome P1 | Company guidance | Latest-quarter annualized/run rate | Management target or signed contract |
|---|---|---:|---|---|---|
| O1 | Revenue | $160.0 | Q1 $33–$37; December run rate $100 | $58.3 | Google fixed fee $11.04 annualized but 90-day terminable; 2.5–3 GW end-2026 compute target |
| O1 | EBIT margin | 18.4% | Only qualitative Q4 gross-margin guidance | 19.2% reported; 18.1% normalized | No operating-margin target |
| O1 | Capex | $110.0 | Q4 $35–$40 | $78.4 | Apollo approximately $40 financing commitment; 13 GW aspiration |
| O1 | D&A | $30.0 | None | $14.6 | Existing $23.745 construction-in-progress |
| O1 | Tax | $5.7; 21% of pretax | None | Q3 $0.390 benefit; not normalized as recurring | 21% statutory rate |
| O2 | Revenue | $150.0 | Q1 $33–$37; December run rate $100 | $58.3 | Google contract and 2.5–3 GW target |
| O2 | EBIT margin | 15.9% | Qualitative gross-margin guidance | 18.1% normalized | None |
| O2 | Capex | $110.0 | Q4 $35–$40 | $78.4 | Apollo commitment; terrestrial build |
| O2 | D&A | $30.0 | None | $14.6 | Compute assets entering service |
| O2 | Tax | $4.5; 21% | None | Q3 benefit not recurring | 21% statutory rate |
| O3 | Revenue | $125.0 | Q1 $33–$37 | $58.3 | Major cloud contract remains terminable |
| O3 | EBIT margin | 11.6% | Qualitative gross-margin guidance | 18.1% normalized | None |
| O3 | Capex | $65.0 | Q4 $35–$40 | $78.4 | Build curtailed after committed spending |
| O3 | D&A | $25.0 | None | $14.6 | Existing compute still depreciates |
| O3 | Tax | $2.5; 21% | None | Q3 benefit not recurring | 21% statutory rate |
| O4 | Revenue | $150.0 | Q1 $33–$37 | $58.3 | Combination not assumed to close until P2 |
| O4 | EBIT margin | 15.9% | Qualitative gross-margin guidance | 18.1% normalized | No transaction terms |
| O4 | Capex | $110.0 | Q4 $35–$40 | $78.4 | Same legacy SPCX path as O2 |
| O4 | D&A | $30.0 | None | $14.6 | Same as O2 |
| O4 | Tax | $4.5; 21% | None | Q3 benefit not recurring | 21% statutory rate |
| O5 | Revenue | $105.0 | Q1 low end $33 | $58.3 | Customer termination/repricing begins after Q1 |
| O5 | EBIT margin | (7.4%) | Qualitative gross-margin guidance | 18.1% normalized | None |
| O5 | Capex | $55.0 | Q4 $35–$40 | $78.4 | Later deployment canceled |
| O5 | D&A | $25.0 | None | $14.6 | Committed assets enter service despite weak utilization |
| O5 | Tax | $0 | None | Q3 benefit not recurring | Loss carries no modeled benefit |
| O6 | Revenue | $105.0 | Q1 low end $33 | $58.3 | Contracts fail after irreversible spending |
| O6 | EBIT margin | (8.7%) | Qualitative gross-margin guidance | 18.1% normalized | None |
| O6 | Capex | $100.0 | Q4 $35–$40 | $78.4 | Spending precedes lender withdrawal |
| O6 | D&A | $25.0 | None | $14.6 | Existing assets enter service |
| O6 | Tax | $0 | None | Q3 benefit not recurring | Loss carries no modeled benefit |

All P1 revenue figures are more than 10% above Q3’s annualized rate because Q3 preceded management’s $100 billion December run-rate goal and the guided $33–$37 billion Q1. The O1/O2/O4 capex increase reflects continued compute construction and the Apollo commitment. O3/O5 capex falls because their mechanisms require curtailment; O6 remains high because its contract failure occurs only after capital has been irreversibly committed.

D&A is materially above the Q3 annualized amount in every path because $23.745 billion of construction-in-progress and additional guided capex enter service. O2’s margin is below the Q3 normalized rate because depreciation and acquisition SBC rise faster than revenue. O3–O6 margins reflect their respective customer-loss and underutilization mechanisms. No P1 Q1-revenue input is more than 2% above management’s guidance midpoint.

## Segment-driver assumptions

Segment revenue in the annual schedules is reconciled to these driver paths. Space revenue equals customer launches times revenue per launch plus launch/development revenue. Connectivity consists of consumer service lines times ARPU plus enterprise, government, mobile, aviation and hardware revenue. SI consists of external compute GW times annual revenue per watt, orbital compute where applicable, and software/data/advertising revenue.

| ID | Driver | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | Customer launches | 50 | 55 | 62 | 70 | 78 | 86 | 94 | 100 | 105 | 110 |
| O1 | Revenue/customer launch, $m | 85 | 88 | 92 | 96 | 100 | 105 | 110 | 115 | 120 | 125 |
| O1 | Average consumer lines, m | 16 | 20 | 25 | 31 | 38 | 46 | 53 | 58 | 62 | 65 |
| O1 | Monthly consumer ARPU, $ | 68 | 66 | 64 | 62 | 61 | 60 | 60 | 60 | 60 | 60 |
| O1 | External compute, GW | 2.2 | 3.0 | 4.0 | 5.0 | 6.0 | 6.8 | 7.3 | 7.6 | 7.8 | 8.0 |
| O1 | Annual compute revenue, $/W | 45 | 40 | 34 | 30 | 27 | 25 | 24 | 23 | 22.5 | 22 |
| O1 | Orbital-compute revenue | 0 | 0 | 0 | 3 | 8 | 15 | 25 | 35 | 43 | 50 |
| O2 | Customer launches | 50 | 54 | 58 | 62 | 66 | 70 | 73 | 75 | 77 | 80 |
| O2 | Revenue/customer launch, $m | 85 | 88 | 90 | 92 | 95 | 97 | 100 | 102 | 105 | 108 |
| O2 | Average consumer lines, m | 16 | 20 | 24 | 28 | 31 | 34 | 36 | 38 | 39 | 40 |
| O2 | Monthly consumer ARPU, $ | 68 | 65 | 62 | 60 | 58 | 57 | 56 | 55 | 55 | 55 |
| O2 | External compute, GW | 2.2 | 3.2 | 4.4 | 5.5 | 6.5 | 7.2 | 7.6 | 7.8 | 7.9 | 8.0 |
| O2 | Annual compute revenue, $/W | 45 | 38 | 31 | 26 | 23 | 21.5 | 20.5 | 20 | 20 | 20 |
| O3 | Customer launches | 50 | 52 | 55 | 58 | 61 | 64 | 67 | 70 | 73 | 76 |
| O3 | Revenue/customer launch, $m | 85 | 86 | 88 | 90 | 92 | 94 | 96 | 98 | 100 | 102 |
| O3 | Average consumer lines, m | 16 | 20 | 24 | 28 | 32 | 35 | 38 | 41 | 43 | 45 |
| O3 | Monthly consumer ARPU, $ | 68 | 65 | 62 | 60 | 58 | 57 | 56 | 55 | 55 | 55 |
| O3 | External compute, GW | 2.2 | 1.8 | 1.4 | 1.1 | 1.0 | 1.0 | 1.1 | 1.2 | 1.4 | 1.5 |
| O3 | Annual compute revenue, $/W | 35 | 30 | 25 | 22 | 20 | 19 | 18 | 18 | 18 | 18 |
| O5 | Customer launches | 50 | 48 | 46 | 45 | 45 | 46 | 48 | 50 | 52 | 54 |
| O5 | Revenue/customer launch, $m | 85 | 84 | 82 | 82 | 83 | 84 | 85 | 86 | 88 | 90 |
| O5 | Average consumer lines, m | 16 | 19 | 21 | 23 | 25 | 26 | 27 | 28 | 29 | 30 |
| O5 | Monthly consumer ARPU, $ | 68 | 64 | 60 | 57 | 55 | 53 | 52 | 51 | 50 | 50 |
| O5 | External compute, GW | 2.0 | 1.5 | 1.0 | 0.7 | 0.6 | 0.6 | 0.65 | 0.7 | 0.75 | 0.8 |
| O5 | Annual compute revenue, $/W | 30 | 25 | 20 | 18 | 17 | 17 | 17 | 17 | 18 | 18 |

The remaining revenue reconciliations are:

| ID | Residual driver | P1 | P10 |
|---|---|---:|---:|
| O1 | Space development revenue | 1.750 | 6.250 |
| O1 | Connectivity enterprise/mobile/hardware | 16.944 | 153.200 |
| O1 | SI software/data/advertising after compute | 25.000 | 4.000 |
| O2 | Space development revenue | 1.750 | 3.360 |
| O2 | Connectivity enterprise/mobile/hardware | 14.944 | 73.600 |
| O2 | SI software/data/advertising | 17.000 | 28.000 |
| O3 | Space development revenue | 1.750 | 4.248 |
| O3 | Connectivity enterprise/mobile/hardware | 14.944 | 70.300 |
| O3 | SI software/data/advertising | 14.000 | 11.000 |
| O5 | Space development revenue | 1.750 | 3.140 |
| O5 | Connectivity enterprise/mobile/hardware | 14.944 | 37.000 |
| O5 | SI software/data/advertising | 11.000 | 12.600 |

The compute utilization, maintenance-capex and realized revenue-per-watt data needed to verify management’s claimed sub-one-year payback are not disclosed. These compute drivers are therefore judgments held below management’s “slightly over $50 per watt” claim and are a major model uncertainty.

## O1 — Integrated flywheel

Starship reuse, V3/mobile deployment and orbital compute support $450 billion of P10 revenue. The representative path retains large early owner funding and reaches positive owner cash in P4.

Owner cash is `NI + D&A − capex − ΔWC − other reinvestment + net borrowing`.

| P / End | Space | Conn. | SI | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Net borrow | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 6.0 | 30.0 | 124.0 | 160.0 | 29.4 | 2.4 | 5.7 | 21.3 | 30.0 | 110.0 | 5.0 | 5.0 | 22.8 | **(46.0)** | 243.6 | 61.6 |
| 2 / 2028-11-15 | 7.0 | 40.0 | 153.0 | 200.0 | 46.7 | 3.9 | 9.0 | 33.8 | 45.0 | 125.0 | 4.0 | 6.0 | 22.8 | **(33.4)** | 333.6 | 84.4 |
| 3 / 2029-11-15 | 9.0 | 55.0 | 176.0 | 240.0 | 66.4 | 5.3 | 12.8 | 48.3 | 55.0 | 120.0 | 4.0 | 7.0 | 19.2 | **(8.5)** | 409.6 | 103.6 |
| 4 / 2030-11-15 | 11.0 | 75.0 | 194.0 | 280.0 | 86.7 | 6.5 | 16.8 | 63.3 | 62.0 | 115.0 | 4.0 | 7.0 | 16.2 | **15.5** | 473.6 | 119.8 |
| 5 / 2031-11-15 | 13.0 | 100.0 | 207.0 | 320.0 | 106.3 | 7.5 | 20.7 | 78.0 | 68.0 | 110.0 | 4.0 | 8.0 | 13.7 | **37.7** | 527.6 | 133.4 |
| 6 / 2032-11-15 | 15.0 | 125.0 | 215.0 | 355.0 | 121.6 | 8.4 | 23.8 | 89.4 | 72.0 | 105.0 | 4.0 | 8.0 | 11.4 | **55.8** | 572.6 | 144.8 |
| 7 / 2033-11-15 | 17.0 | 150.0 | 223.0 | 390.0 | 136.5 | 9.1 | 26.8 | 100.6 | 74.0 | 100.0 | 4.0 | 8.0 | 9.6 | **72.3** | 610.6 | 154.4 |
| 8 / 2034-11-15 | 18.0 | 170.0 | 227.0 | 415.0 | 145.2 | 9.7 | 28.4 | 107.0 | 74.0 | 98.0 | 4.0 | 9.0 | 9.4 | **79.4** | 647.6 | 163.8 |
| 9 / 2035-11-15 | 19.0 | 185.0 | 228.0 | 432.0 | 148.2 | 10.3 | 29.0 | 109.0 | 73.0 | 98.0 | 4.0 | 9.0 | 9.6 | **80.6** | 685.6 | 173.4 |
| 10 / 2036-11-15 | 20.0 | 200.0 | 230.0 | 450.0 | 153.6 | 10.9 | 30.0 | 112.7 | 72.0 | 99.0 | 4.5 | 9.0 | 10.2 | **82.5** | 726.1 | 183.6 |

P10 operating capital comprises $30.000 operating cash, $22.967 NWC, $551.877 productive assets, $48.423 goodwill and $72.854 other net operating assets.

## O2 — Terrestrial platform

SI remains terrestrial and reaches $188 billion of P10 revenue. Returns compress as external compute pricing falls, and terminal capex remains high enough to replace GPUs and fund 4.04% growth.

| P / End | Space | Conn. | SI | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Net borrow | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 6.0 | 28.0 | 116.0 | 150.0 | 23.9 | 2.4 | 4.5 | 17.0 | 30.0 | 110.0 | 4.0 | 4.0 | 22.3 | **(48.8)** | 241.6 | 61.1 |
| 2 / 2028-11-15 | 7.0 | 36.0 | 137.0 | 180.0 | 34.6 | 3.8 | 6.5 | 24.3 | 44.0 | 120.0 | 3.0 | 4.0 | 21.0 | **(37.7)** | 324.6 | 82.1 |
| 3 / 2029-11-15 | 8.0 | 47.0 | 155.0 | 210.0 | 45.6 | 5.2 | 8.5 | 32.0 | 54.0 | 110.0 | 3.0 | 4.0 | 15.9 | **(15.1)** | 387.6 | 98.0 |
| 4 / 2030-11-15 | 9.0 | 58.0 | 168.0 | 235.0 | 53.7 | 6.2 | 10.0 | 37.6 | 60.0 | 95.0 | 3.0 | 4.0 | 10.6 | **6.2** | 429.6 | 108.6 |
| 5 / 2031-11-15 | 10.0 | 68.0 | 177.0 | 255.0 | 60.8 | 6.8 | 11.3 | 42.6 | 64.0 | 85.0 | 3.0 | 3.5 | 7.0 | **22.0** | 457.1 | 115.6 |
| 6 / 2032-11-15 | 10.5 | 77.0 | 180.5 | 268.0 | 64.4 | 7.3 | 12.0 | 45.1 | 65.0 | 80.0 | 3.0 | 3.5 | 5.4 | **29.1** | 478.6 | 121.0 |
| 7 / 2033-11-15 | 11.0 | 85.0 | 182.0 | 278.0 | 67.0 | 7.6 | 12.5 | 46.9 | 64.0 | 75.0 | 3.0 | 3.0 | 4.3 | **34.2** | 495.6 | 125.3 |
| 8 / 2034-11-15 | 11.2 | 90.0 | 181.8 | 283.0 | 66.2 | 7.9 | 12.3 | 46.1 | 62.0 | 72.0 | 3.0 | 3.0 | 4.0 | **34.1** | 511.6 | 129.4 |
| 9 / 2035-11-15 | 11.5 | 95.0 | 182.0 | 288.5 | 67.2 | 8.2 | 12.4 | 46.6 | 61.0 | 72.0 | 3.0 | 3.0 | 4.3 | **33.9** | 528.6 | 133.7 |
| 10 / 2036-11-15 | 12.0 | 100.0 | 188.0 | 300.0 | 70.0 | 8.4 | 12.9 | 48.7 | 60.0 | 78.0 | 3.0 | 3.0 | 6.1 | **30.7** | 552.6 | 139.7 |

P10 capital comprises $30.000 operating cash, $12.467 NWC, $429.877 productive assets, $48.423 goodwill and $31.854 other net operating assets.

## O3 — Connectivity refuge

Major compute revenue contracts fail to renew, but the build is curtailed quickly enough that Connectivity funds debt reduction and recovery. O3 is worth slightly more than O2 despite lower terminal revenue because it avoids much of O2’s early capital consumption.

| P / End | Space | Conn. | SI | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Net borrow | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 6.0 | 28.0 | 91.0 | 125.0 | 14.6 | 2.4 | 2.5 | 9.6 | 25.0 | 65.0 | 3.0 | 3.0 | 11.6 | **(24.8)** | 199.6 | 50.5 |
| 2 / 2028-11-15 | 6.5 | 35.0 | 68.5 | 110.0 | 10.3 | 3.2 | 1.5 | 5.6 | 32.0 | 45.0 | (2.0) | 2.0 | 3.3 | **(4.1)** | 212.6 | 53.8 |
| 3 / 2029-11-15 | 7.0 | 43.0 | 50.0 | 100.0 | 14.1 | 3.4 | 2.2 | 8.4 | 32.0 | 28.0 | (2.0) | 1.0 | (1.3) | **12.2** | 207.6 | 52.5 |
| 4 / 2030-11-15 | 7.5 | 52.0 | 37.5 | 97.0 | 20.2 | 3.3 | 3.5 | 13.3 | 28.0 | 20.0 | (1.0) | 1.0 | (2.0) | **19.3** | 199.6 | 50.5 |
| 5 / 2031-11-15 | 8.0 | 62.0 | 30.0 | 100.0 | 25.8 | 3.2 | 4.8 | 17.9 | 24.0 | 15.0 | 0 | 0.5 | (2.1) | **24.2** | 191.1 | 48.3 |
| 6 / 2032-11-15 | 8.8 | 72.0 | 28.0 | 108.8 | 30.3 | 3.0 | 5.7 | 21.5 | 22.0 | 14.0 | 1.0 | 0.5 | (1.6) | **26.4** | 184.6 | 46.7 |
| 7 / 2033-11-15 | 9.5 | 80.0 | 30.0 | 119.5 | 33.5 | 2.9 | 6.4 | 24.1 | 20.0 | 15.0 | 1.0 | 0.6 | (0.9) | **26.7** | 181.2 | 45.8 |
| 8 / 2034-11-15 | 10.2 | 87.0 | 34.0 | 131.2 | 36.0 | 2.9 | 7.0 | 26.2 | 19.0 | 16.0 | 1.0 | 0.7 | (0.3) | **27.2** | 179.9 | 45.5 |
| 9 / 2035-11-15 | 11.3 | 94.0 | 38.0 | 143.3 | 38.6 | 2.9 | 7.5 | 28.2 | 19.0 | 17.0 | 1.3 | 0.7 | 0 | **28.2** | 179.9 | 45.5 |
| 10 / 2036-11-15 | 12.0 | 100.0 | 38.0 | 150.0 | 40.2 | 2.9 | 7.8 | 29.5 | 19.5 | 25.5 | 1.5 | 0.8 | 2.1 | **23.4** | 188.1 | 47.6 |

P10 capital comprises $30.000 operating cash, $(14.733) NWC, $116.877 productive assets, $48.423 goodwill and $7.554 other net operating assets.

## O4 — Tesla combination

No definitive exchange ratio, post-combination share count, financing plan or fairness materials exist. A market-cap ratio would violate the no-market-quote policy. The representative central assumption is therefore:

- Tesla is exchanged at its independently assessed intrinsic value.
- No value is transferred between pre-deal shareholder groups.
- No transaction synergy is assumed.
- Value attributable to current SPCX holders is consequently the O2 legacy-SPCX DCF.
- Tesla’s value is exactly offset by the shares issued to Tesla holders.

The current-holder income, owner-cash and operating-balance-sheet schedule is therefore the O2 schedule above. The pro-forma operating path is:

| P / End | Legacy SPCX revenue | Tesla revenue | Combined revenue | Legacy owner cash | Tesla owner cash | Combined owner cash |
|---|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 150.0 | 0 | 150.0 | (48.8) | 0 | (48.8) |
| 2 / 2028-11-15 | 180.0 | 120.0 | 300.0 | (37.7) | 4.8 | (32.9) |
| 3 / 2029-11-15 | 210.0 | 130.0 | 340.0 | (15.1) | 5.9 | (9.2) |
| 4 / 2030-11-15 | 235.0 | 140.0 | 375.0 | 6.2 | 7.0 | 13.2 |
| 5 / 2031-11-15 | 255.0 | 150.0 | 405.0 | 22.0 | 8.3 | 30.3 |
| 6 / 2032-11-15 | 268.0 | 160.0 | 428.0 | 29.1 | 9.6 | 38.7 |
| 7 / 2033-11-15 | 278.0 | 170.0 | 448.0 | 34.2 | 11.1 | 45.3 |
| 8 / 2034-11-15 | 283.0 | 180.0 | 463.0 | 34.1 | 12.6 | 46.7 |
| 9 / 2035-11-15 | 288.5 | 190.0 | 478.5 | 33.9 | 14.3 | 48.2 |
| 10 / 2036-11-15 | 300.0 | 200.0 | 500.0 | 30.7 | 16.0 | 46.7 |

This value is neutral only under the stated fair-intrinsic-value exchange judgment. Actual SPCX-holder value cannot be established until transaction terms disclose the exchange ratio.

## O5 — Capital impairment

Compute contracts terminate or reprice, SI assets remain underutilized, and $50 billion of judgmental noncash impairments is recognized in P2. Existing shareholders continue funding the business, so it avoids restructuring.

| P / End | Space | Conn. | SI | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Net borrow | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 6.0 | 28.0 | 71.0 | 105.0 | (7.8) | 2.4 | 0 | (10.2) | 25.0 | 55.0 | 2.0 | 3.0 | 8.8 | **(36.3)** | 188.6 | 47.7 |
| 2 / 2028-11-15 | 6.0 | 34.0 | 50.0 | 90.0 | (11.1) | 3.0 | 0 | (14.1) | 35.0 | 30.0 | (3.0) | 2.0 | (1.5) | **(9.6)** | 132.6 | 46.2 |
| 3 / 2029-11-15 | 5.5 | 37.0 | 32.5 | 75.0 | (4.4) | 2.9 | 0 | (7.3) | 34.0 | 20.0 | (2.0) | 1.0 | (3.8) | **3.9** | 117.6 | 42.4 |
| 4 / 2030-11-15 | 5.5 | 40.0 | 24.5 | 70.0 | 1.0 | 2.7 | 0 | (1.7) | 30.0 | 14.0 | (1.0) | 0.5 | (4.2) | **10.6** | 101.1 | 38.2 |
| 5 / 2031-11-15 | 5.7 | 43.0 | 22.3 | 71.0 | 3.3 | 2.4 | 0.2 | 0.7 | 26.0 | 14.0 | 0 | 0.4 | (2.9) | **9.4** | 89.5 | 35.3 |
| 6 / 2032-11-15 | 6.0 | 46.0 | 22.0 | 74.0 | 4.6 | 2.2 | 0.5 | 1.9 | 23.0 | 14.5 | 0 | 0.4 | (2.0) | **7.9** | 81.4 | 33.2 |
| 7 / 2033-11-15 | 6.4 | 49.0 | 22.6 | 78.0 | 5.3 | 2.1 | 0.7 | 2.5 | 21.0 | 15.0 | 0 | 0.4 | (1.4) | **6.7** | 75.8 | 31.8 |
| 8 / 2034-11-15 | 6.9 | 51.0 | 23.1 | 81.0 | 5.8 | 2.0 | 0.8 | 3.0 | 19.0 | 16.0 | 0 | 0.4 | (0.7) | **4.9** | 73.2 | 31.2 |
| 9 / 2035-11-15 | 7.4 | 53.0 | 24.6 | 85.0 | 5.5 | 2.0 | 0.7 | 2.8 | 18.0 | 17.0 | 0 | 0.4 | (0.2) | **3.2** | 72.6 | 31.0 |
| 10 / 2036-11-15 | 8.0 | 55.0 | 27.0 | 90.0 | 4.8 | 2.0 | 0.6 | 2.2 | 18.0 | 20.0 | 0 | 0.5 | 0.6 | **0.4** | 75.1 | 31.6 |

P10 capital comprises $30.000 operating cash, $(22.533) NWC, $43.377 productive assets, $18.423 goodwill and $5.804 other net operating assets. Impairments cause debt/invested capital to rise above the initial `L`, although new investment continues to receive only the policy financing share.

## O6 — Financing reorganization

The restructuring mechanism replaces a going-concern schedule. Capital is committed before customers terminate; lenders then stop providing adequate refinancing. Owners fund the pre-event shortfalls, and restructuring occurs after P2.

| P / End | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Net borrow | Owner cash/funding | Operating IC before event | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 105.0 | (9.2) | 2.4 | 0 | (11.6) | 25.0 | 100.0 | 2.0 | 3.0 | 20.2 | **(71.4)** | 233.6 | 59.1 |
| 2 / 2028-11-15 | 80.0 | (12.2) | 3.7 | 0 | (15.9) | 34.0 | 40.0 | (3.0) | 1.0 | 1.0 | **(18.9)** | 237.6 | 60.1 |
| P3–P10 | — | — | — | — | — | — | — | — | — | — | **No common receipt** | Restructured | Restructured |

PV of owner funding is $(80.916) billion. Adding $62.378 billion of excess assets and a zero common recovery produces an unfloored value of $(18.538) billion; the equity floor therefore binds at **$0**.

Zero recovery is a judgment, not a sourced fact. It reflects impaired specialized compute assets, $48.423 billion of goodwill, remaining contractual commitments, secured and lease claims, administrative costs and unsecured debt ranking ahead of common. A disclosed restructuring plan or asset-sale appraisal would be required to establish a nonzero recovery.

## Terminal economics

Terminal value uses P10 operating ratios applied to P11 revenue:

`TV at P10 = P11 owner cash / (9.56% − 4.04%)`.

| ID | P10 revenue growth | P11 revenue | P11 NI | D&A | Capex | ΔWC | Other | Net investment | Net borrowing | P11 owner cash | Reinvestment rate | `g / reinvestment` | Balance-sheet ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.17% | 468.180 | 117.108 | 74.909 | 103.000 | 4.682 | 9.364 | 42.136 | 10.654 | 85.627 | 33.38% | **12.10%** | **16.90%** |
| O2 | 3.99% | 312.120 | 50.612 | 62.424 | 81.151 | 3.121 | 3.121 | 24.970 | 6.314 | 31.957 | 43.37% | **9.31%** | **10.19%** |
| O3 | 4.68% | 156.060 | 30.706 | 20.288 | 26.530 | 1.561 | 0.780 | 8.583 | 2.170 | 24.294 | 25.95% | **15.57%** | **17.19%** |
| O5 | 5.88% | 93.636 | 2.371 | 18.727 | 20.808 | 0 | 0.468 | 2.549 | 0.645 | 0.467 | 64.61% | **6.25%** | **5.17%** |

Historical 2025 consolidated operating income was negative, so its historical after-tax operating return was negative. The acquisition, common-control accounting and rapid SI asset build make a longer comparable ROIC history unavailable.

O1’s 12.10% return on new capital exceeds `r`. It is accepted only in O1 because that outcome preserves the research-stage structural launch-infrastructure/efficient-scale position, internal-launch cost advantage, Starlink constellation and ground-network barrier, spectrum standing, and X network effect beyond P10. Orbital compute and Terafab have no independent structural-moat credit: if they cannot exploit those existing barriers, O1’s terminal return is overstated.

O3’s 15.57% incremental return is carried principally by Connectivity. It relies on the same structural constellation, internal deployment-cost and distribution barriers. O2’s marginal return is below `r`; its 10.19% average balance-sheet return includes legacy Connectivity and Space assets, while new terrestrial SI capital earns below the hurdle. O5 earns below `r` on both measures.

Holding P5 operating and reinvestment ratios through the terminal year instead of completing the modeled fade produces:

| ID | Base per-share value | P5-ratios-held sensitivity |
|---|---:|---:|
| O1 | $58.13 | $42.22 |
| O2 | $21.54 | $18.80 |
| O3 | $22.33 | $30.10 |
| O4 | $21.54 | $18.80 |
| O5 | $3.75 | $10.36 |
| O6 | $0.00 | $0.00 |

## Valuation

| ID | PV of P1–P10 owner cash | PV of terminal | Excess assets | Unfloored equity value | Per-share value | Per share with net borrowing zero |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $135.548 | $622.514 | $62.378 | $820.440 | **$58.13** | $50.86 |
| O2 | 9.365 | 232.328 | 62.378 | 304.070 | **21.54** | 16.89 |
| O3 | 76.120 | 176.616 | 62.378 | 315.114 | **22.33** | 21.00 |
| O4 | Same current-holder attributable cash as O2 | Same as O2 | 62.378 | 304.070 | **21.54** | 16.89 |
| O5 | (12.817) | 3.393 | 62.378 | 52.955 | **3.75** | 3.45 |
| O6 | (80.916) | 0 recovery | 62.378 | **(18.538)** | **$0.00 after floor** | $0.00 |

Rate sensitivity:

| ID | `r = 8.56%` | `r = 9.56%` | `r = 10.56%` |
|---|---:|---:|---:|
| O1 | $74.05 | $58.13 | $47.22 |
| O2 | 27.50 | 21.54 | 17.46 |
| O3 | 26.98 | 22.33 | 19.10 |
| O4 | 27.50 | 21.54 | 17.46 |
| O5 | 3.90 | 3.75 | 3.63 |
| O6 | 0.00 | 0.00 | 0.00 |
| Probability-weighted | **$31.42** | **$25.05** | **$20.67** |

The probability-weighted value with net borrowing set to zero is approximately **$21.50 per share**.

Terminal value is especially important in O1 and O2. Their values should therefore be read together with the rate, pre-fade and terminal-return sensitivities, rather than as point estimates with false precision.

## Assumption register

| ID | Definition and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---:|---|---|
| A1 | Equity hurdle | 9.5600% | All | Treasury 5.15% fact + ERP 4.41% fact; exact decimal sum |
| A2 | Terminal growth | 4.04% | O1–O5 | Derived from Fed 2% real growth and 2% inflation; judgment that company ultimately tracks nominal economy |
| A3 | Shares | 14.114063709bn | All | Research-stage diluted proxy; held constant, no buyback accretion |
| A4 | Excess assets | $62.378bn | All | Research-stage derived amount; income removed; post-balance-sheet stub assumed net neutral |
| A5 | Operating invested capital | $153.621bn | All | Derived from Q3 balance sheet; includes restricted cash |
| A6 | Financing share `L` | 25.2856% | All until O6 event | $38.844bn / $153.621bn; Apollo terms insufficient to replace it |
| A7 | Debt interest | 6.3% opening debt | All | Filing’s equipment-financing rate and note economics; Apollo final rate unknown |
| A8 | Income tax | 21% positive pretax; zero loss benefit | O1–O5 | Statutory rate fact; NOL timing unavailable |
| A9 | P1 Q1 revenue | $33–$35bn | All | Kept inside company’s $33–$37bn guidance |
| A10 | Compute pricing | P1 $30–$45/W; P10 $17–$22/W | O1–O5 | Judgment below management’s slightly-over-$50 claim; utilization and maintenance economics undisclosed |
| A11 | External compute capacity | P10 8 GW O1/O2; 1.5 GW O3; 0.8 GW O5 | Respective outcomes | Outcome-specific judgments; nameplate is not utilization |
| A12 | Consumer ARPU | $68 P1, fading to $50–$60 | O1–O5 | Q3 $69 fact; international mix and competition support fade |
| A13 | SBC | 12% P1, fading to 3%–5% | O1–O5 | Judgment based on Q3 award charge and 2.8-year remaining acquisition-award period; embedded in expenses |
| A14 | O2 terminal capex | 26% revenue | O2/O4 legacy | Judgment reflecting GPU replacement and growth; prevents unexplained above-hurdle marginal return |
| A15 | O3 terminal capex | 17% revenue | O3 | Judgment supporting V3 replacement and terminal Connectivity growth |
| A16 | O5 impairments | $30bn goodwill + $20bn productive assets in P2 | O5 | Judgment; filing supplies asset balances, not future impairment amounts |
| A17 | O4 exchange | Fair intrinsic-value exchange; no synergy | O4 | Judgment necessitated by absent terms; no market quote used |
| A18 | O6 recovery | $0 common recovery | O6 | Judgment based on claim priority and impaired asset mechanism; unresolved until restructuring disclosures |
| A19 | Owner shortfalls | Funded at `r`, no share-count change | All | Required policy treatment; negative owner cash remains a negative valuation flow |
| A20 | Discount timing | End of each November 15 period | All | Required period-end convention |

Electronic sources were retrieved November 15, 2026, approximately 02:20–03:35 CST. Primary financial evidence is [SpaceX Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), consolidated statements pp. 4–9; Notes 7, 9, 11 and 15–20, pp. 16–37; MD&A pp. 38–54; [SpaceX Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026052535/spcx-20260630.htm), segment and cash-flow tables; and [SpaceX Q3 webcast transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), pp. 6–12.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 15% | **$58.13** |
| O2 | Terrestrial platform | 38% | **$21.54** |
| O3 | Connectivity refuge | 29% | **$22.33** |
| O4 | Tesla combination | 6% | **$21.54** |
| O5 | Capital impairment | 10% | **$3.75** |
| O6 | Financing reorganization | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$25.05** |