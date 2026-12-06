# 05 Refute | Aurora Innovation

**Corrected fair value is $1.4343 per Class A share as of December 1, 2026, up from $1.4094.** The independent rebuild reproduced all four Reinforce values before corrections. The audit then corrected the federal deduction for state income tax, the earliest federal research-credit expiry, and the double count of sponsor earnout shares. Industrial Platform rises to **$5.7372** per share. The other three outcomes remain at the common-equity floor. The probabilities still sum to **1.00**.

## Findings

### Baseline, timing and discount rate

I rebuilt the common trailing baseline as FY2025 plus nine months of 2026 less nine months of 2025. The filing inputs are in USD millions. The trailing results are derived. [Aurora, FY2025 Form 10-K, Item 8, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Aurora, Q3 2026 Form 10-Q, Part I Item 1, statements of operations and cash flows](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm)

| Line, USD millions | FY2025 | Nine months 2026 | Nine months 2025 | Trailing |
|---|---:|---:|---:|---:|
| Revenue | 3 | 6 | 2 | **7** |
| Cost of revenue | 17 | 21 | 11 | 27 |
| R&D | 745 | 609 | 551 | 803 |
| SG&A | 142 | 143 | 103 | 182 |
| EBIT | −901 | −767 | −663 | **−1,005** |
| Net income | −816 | −727 | −610 | −933 |
| D&A | 30 | 18 | 17 | 31 |
| Capex | 31 | 92 | 23 | 100 |
| SBC already in expense | 188 | 160 | 140 | 208 |
| Working-capital investment proxy | −58 | 0 | −40 | −18 |
| Operating cash flow | −581 | −554 | −435 | −700 |

Subtracting the **$13 million** trailing derivative gain and **$59 million** of other income from net income gives the **−$1,005 million** operating loss. The trailing owner-cash proxy is **−$1,056 million**, calculated as `−1,005 + 31 − 100 − (−18)`. Reported operating cash flow less capex is **−$800 million**. The owner-cash proxy keeps SBC in expense and uses the broad cash-flow lines for other operating assets and liabilities to approximate working capital. The filings do not give a clean split between recurring trade working capital and other accruals. [Aurora, FY2025 Form 10-K, Item 8, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Aurora, Q3 2026 Form 10-Q, Part I Items 1–2, cash flows and results](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm)

**Period 1 ends December 1, 2027.** The latest quarter generated **$3 million**. Nine-month revenue of **$6 million** and FY2026 guidance of about **$9 million** imply about **$3 million** for Q4. The model uses **$1.2 million** for December 2026 and builds the next eleven months from revenue-active trucks. A uses 260 trucks in each service, at 160,000 annualized paid miles for TaaS and 185,000 for DaaS. B uses 230 and 140 trucks at 150,000 and 165,000 miles. C uses 200 TaaS trucks at 135,000 miles. Applying the eleven-month factor and each case’s fees gives **$114.94 million, $80.97 million and $51.94 million**, respectively. These are conditional forecasts. A’s average of 520 active trucks across both services is compatible with management’s target of more than 200 in operation by late February and more than 1,000 at year-end 2027, although delivery and billing still have to follow. The $9 million figure used in the earlier P1 growth comparison is FY2026 guidance. The trailing baseline is $7 million. [Aurora, Q3 2026 Form 10-Q, income statement](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora, Q3 2026 shareholder letter, pp. 8 and 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm)

The latest official 10-year yield I could verify was **4.93% on November 30, 2026**. The Federal Reserve’s December 1 H.15 update still ended on November 30. Damodaran’s December 1 U.S. trailing-12-month adjusted-payout premium was **4.62%**. The prescribed decimal sum is **`0.0493 + 0.0462 = 0.0955`**. I used year-end cash flows and repeated decimal multiplication for discounting. The control `121 ÷ (1.10 × 1.10) = 100` passed. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Federal Reserve H.15 via FRED, DGS10, November 30 observation and December 1 update](https://fred.stlouisfed.org/data/DGS10), [Damodaran, NYU Stern, Equity Risk Premiums, December 1 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

### Outcomes, revenue gaps and moats

The outcome boundaries hold. **D** takes precedence when viable operations cannot be funded under the current common-equity plan. **C** requires a viable freight operator with a narrower route network and a redesigned cost base. **A** and **B** both require repeat customer-owned deployments. A additionally requires a lasting integration and validation advantage during the first decade. B allows rivals to qualify for overlapping business and capture much of the benefit. Volvo’s freight offering names both Aurora and Waabi, and Daimler’s Torc program shows a separate factory integration route. Those facts support B as a distinct competitive outcome. Aurora identifies passenger mobility and local delivery as potential uses of its platform, but the filing supplies too little evidence of a separately financed commercial path to add another outcome. The issuer filing and release indexes disclosed no post-valuation-date event available at this review cutoff that changes the outcome set. [Aurora, Q3 2026 Form 10-Q, Part I Item 2, commercialization strategy and liquidity](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Volvo and DSV, May 2026 freight release, Autona section](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/press-releases/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-o.html), [Daimler and Torc, Cascadia release, factory integration and testing](https://torc.ai/daimler-trucks-autonomous-ready-fifth-generation-freightliner-cascadia-torc-texas/), [Aurora, SEC filings index](https://ir.aurora.tech/sec-filings), [Aurora, press releases index](https://ir.aurora.tech/news-events/press-releases)

| ID | P5 rebuilt / Weigh, USD millions | Gap | P10 rebuilt / Weigh, USD millions | Gap |
|---|---:|---:|---:|---:|
| A | 2,415.2 / 3,645.0 | **−33.7%** | 10,229.0 / 11,137.5 | −8.2% |
| B | 900.0 / 1,260.0 | **−28.6%** | 2,118.5 / 3,150.0 | **−32.7%** |
| C | 317.5 / 350.0 | −9.3% | 616.0 / 700.0 | −12.0% |

I retained the **lower model figures for all three gaps above 25%**. A’s P5 comparison is chiefly **2.65 billion versus 4.05 billion paid DaaS miles**. The timing of accepted trucks and billable utilization favors the slower ramp. The October issuer update documented a six-week delay, and Kodiak’s November filing showed a delay even under Atlas’s contractual 100-truck commitment after a platform change. B’s P5 gap also chiefly reflects activation and paid miles. B’s P10 comparison is **3.2 billion miles at $0.645**, plus $54.5 million of TaaS revenue, versus **4.5 billion miles at $0.70** in Weigh. Weigh’s higher B midpoint assumes more paid fleet equivalents while competitors are qualifying for the same customers. Recent evidence shows multiple credible suppliers but little firm volume committed to one highway provider. The national market denominator can accommodate either scale. Paid share and retained fee account for the gap. The evidence favors the lower conditional forecasts without settling the precise bookings or price. [Aurora, Q3 2026 shareholder letter, pp. 3, 8 and 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm), [Kodiak, November 2026 Form 424B3, Atlas customer-dependence risk](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071727/kodiakai424b3290832.htm), [FHWA, 2026 VMT forecasts, Table 1](https://highways.dot.gov/media/287391#page=2), [02-weigh.md](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/02-weigh.md)

The barriers with evidence today protect **time to deploy on particular freight platforms and routes**. Joint engineering and existing safety evidence can accelerate deployment. New configurations and operating domains still require qualification. Dedicated upfitting protects early capacity, and AUMOVIO’s limited exclusivity sits within an agreement with a stated March 2031 term. The FMCSA warning-beacon exemption also applies to other qualifying carriers and expires in October 2031. California’s graduated permitting path provides a route to market shared by qualified entrants. These facts support A’s conditional first-decade advantage and give no basis for a premium terminal `R`. The model therefore uses **`R = r = 9.55%`** for all going concerns. Their margins depend on pricing and costs, including a positive margin in B and C despite competition. [Aurora, Safety Case Framework, vehicle platform and operating-domain claims](https://safetycaseframework.aurora.tech/gsn), [Aurora–Continental strategic agreement, §§11 and 20](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [FMCSA, final disposition, scope and dates](https://www.govinfo.gov/content/pkg/FR-2026-10-09/html/2026-20734.htm), [California DMV, adopted heavy-duty AV rules, permitting criteria](https://www.dmv.ca.gov/portal/news-and-media/new-autonomous-vehicle-regulations-strengthen-oversight-and-enforcement-authorize-trucks-and-transit/)

### Economics and financing

The Reinforce fee adjustment survives the challenge. Embark’s presentation and Plus’s OEM split show ways for the carrier or OEM to retain part of the available savings. They are illustrations with different service scopes. The signed Atlas agreement redacts price, and Aurora’s hardware agreement leaves its per-mile economics undisclosed. That evidence supports keeping a buyer and OEM allowance while leaving Aurora’s direct cost charged separately. It does not establish a further five-cent move in either direction. At P10 the retained fees less direct DaaS cost give **$0.455 per mile in A** and **$0.238 in B**, before fixed service, D&A and overhead. [Embark, June 2021 Form 8-K Exhibit 99.2, pricing discussion](https://www.sec.gov/Archives/edgar/data/1827980/000121390021033662/ea143105ex99-2_northern2.htm), [Plus, July 2025 Form 425, p. 8](https://www.sec.gov/Archives/edgar/data/2006291/000119312525136008/d927340d425.htm), [Kodiak–Atlas agreement, §§12–13 and 16](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [Aurora–Continental strategic agreement, §5 and Appendix I listing](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm)

The rebuilt cost lines show what each extra revenue dollar earns. A converts about **35 cents** of additional revenue into EBIT between P5 and P10, about **25 cents** over P10–P20, and about **13 cents** over the P16–P20 fade. The fade follows higher direct costs relative to the fee and only partial overhead leverage. B’s roughly **51-cent** P5–P10 incremental EBIT is driven in part by an **$85 million R&D reduction** and about **$82 million less D&A**, including legacy amortization runoff. Its P10 EBIT margin is only **0.86%**. C’s **4.11%** P10 EBIT margin requires R&D and SG&A to fall to **$69 million combined** after the strategic reset. These are conditional cost paths. Aurora’s current expenses and public contract terms cannot establish those future cost ratios. The evidence supports retaining the paths and pricing the funding and execution risk through the existing outcomes. [Aurora, Q3 2026 Form 10-Q, income statement and Part I Item 2](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora–Continental strategic agreement, §§1–2 and 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [Embark, FY2022 Form 10-K, subsequent restructuring](https://www.sec.gov/Archives/edgar/data/1827980/000182798023000010/embark-424b3wrapperfor10xk.htm)

The cash bridge starts with **$1,034 million** of unrestricted cash and short-term investments. Allocating two months of the **$250 million** Q4 cash-use guidance gives **$867.3 million** of estimated unrestricted cash on December 1. The model reserves **$100 million** for operations and carries the **$23 million** earnout claim separately, giving a **$744.3 million** net addition to going-concern equity. Actual October–November spending, net issuance and security exercises could differ from the bridge. The **$17 million** restricted cash is excluded from that addition. Opening operating invested capital is **$868 million** at September and **$916 million** after the modeled December bridge. I found no funded borrowing to support positive `L`. The operating lease asset and liability remain in operating capital. [Aurora, Q3 2026 Form 10-Q, balance sheet, Notes 4–8 and Part II Item 5](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Aurora, Q3 2026 shareholder letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm)

Peak owner funding beyond opening excess cash is **$4.224 billion in A, $4.353 billion in B and $529 million in C**. Those are economic contributions under the fixed-share and SBC conventions. The filing supports recent ATM proceeds and the ability to offer additional shares. It supplies no committed funding of that size. A and B assume the capital is available because their causes occur. D captures a failure of the capital plan. D’s judgment recovery bridge is **$867.3 − $780 + $65 + $40 + $15 + $17 − $140 − $100 = −$15.7 million** before discounting at P2. The assets and claims provide a narrow enough cushion that a strategic bid could change recovery, but the filings and the Embark transaction do not establish such a bid for Aurora. [Aurora, Q3 2026 Form 10-Q, liquidity and ATM](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), [Embark, 2023 merger proxy, background of the merger](https://www.sec.gov/Archives/edgar/data/1827980/000110465923072302/tm2318681-1_prem14a.htm)

## Corrections and recalculation

1. **R1 — Deduct state income tax from federal taxable income.** The prior formula applied the 21% federal rate on the same pretax base as the 4% state rate. Section 164(a)(3) allows the corporate deduction. Keeping the 4% state assumption, the combined fully taxed rate is **`4% + 21% × (1 − 4%) = 24.16%`**. The deduction also reduces the base for the modeled federal loss and credit limits. I applied this in the explicit forecast, finite tax tail and terminal NOPAT, including the reinvestment calculation. [Office of the Law Revision Counsel, 26 USC §164(a)(3)](https://uscode.house.gov/us/usc/t26/s164/), [IRS, Instructions for Form 1120, line 17](https://www.irs.gov/instructions/i1120), [Aurora, FY2025 Form 10-K, Note 11, federal statutory rate](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)
2. **R2 — Keep already-haircut federal research credits available in P11.** The model stopped their use after P10, which ends December 1, 2036. The filing says federal research credits **begin** to expire in 2037. I allowed one more modeled year under the existing eligibility haircut and utilization cap. This adds about **$0.209 million** of PV in B and **$0.290 million** in C, with both common values still floored. The credit vintages, statutory ownership limits and realization schedule are unavailable, so I used the first disclosed expiry year as the conservative endpoint. The filed **$386 million** deferred asset for capitalized R&D does not establish a separate realizable cash benefit, given the valuation allowance and lack of a reversal schedule. [Aurora, FY2025 Form 10-K, Note 11, deferred taxes and expiration years](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Office of the Law Revision Counsel, 26 USC §39(a)](https://uscode.house.gov/us/usc/t26/s39/)
3. **R3 — Remove the sponsor earnout shares from the regular-share denominator.** The prospectus identifies **5,162,315 already-issued lock-up shares** subject to price-based forfeiture, and its outstanding-share reconciliation excludes unissued options, units and warrants. The later quarterly filing still shows approximately five million earnout shares and the separate **$23 million** liability. With that contingent claim carried separately, counting the same issued shares as unconditional common equity double counts it. The corrected constant denominator is **`2,164.616126 − 5.162315 = 2,159.453811 million shares`**. It retains the prior mixed-date option and RSU estimates. [Aurora, July 2024 prospectus supplement, pp. S-7–S-10](https://www.sec.gov/Archives/edgar/data/1828108/000162828024034159/aurora-finalprospectussupp.htm), [Aurora, FY2025 Form 10-K, Note 7, earnout terms](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Aurora, Q3 2026 Form 10-Q, cover and Notes 7 and 10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm)

**Rebuilt owner cash flow.** I calculated revenue from paid miles and fees, rebuilt earnings and carried SBC as expense. Owner cash equals normalized net income plus D&A less capex, working-capital and other reinvestment, plus zero net borrowing. C’s first-year owner cash includes the **$85 million** cash resizing expense and excludes the **$500 million** noncash impairment. The latter still reduces the technology asset and book equity. Each of the 40 going-concern annual balance sheets reconciled to within **$0.01**. The annual cash totals below are in USD millions. [05-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/05-refute-audit.ps1)

| Period | A | B | C |
|---:|---:|---:|---:|
| 1 | −1,180.47 | −1,137.59 | −589.23 |
| 2 | −1,230.86 | −1,141.15 | −235.18 |
| 3 | −1,138.15 | −1,027.94 | −162.49 |
| 4 | −907.24 | −819.59 | −114.60 |
| 5 | −524.16 | −593.48 | −87.28 |
| 6 | −9.97 | −343.73 | −61.99 |
| 7 | 477.11 | −57.14 | −34.13 |
| 8 | 948.62 | 60.54 | −8.39 |
| 9 | 1,349.04 | 13.86 | −3.02 |
| 10 | 1,689.02 | 13.31 | 16.54 |
| 11 | 1,724.93 | — | — |
| 12 | 1,943.58 | — | — |
| 13 | 2,246.23 | — | — |
| 14 | 2,539.72 | — | — |
| 15 | 2,803.08 | — | — |
| 16 | 3,028.28 | — | — |
| 17 | 2,984.31 | — | — |
| 18 | 2,920.82 | — | — |
| 19 | 2,845.36 | — | — |
| 20 | 2,759.55 | — | — |

**Terminal and fade checks.** Terminal cash flow deducts **`0.0325 / 0.0955 = 34.0314%` of each terminal year’s NOPAT**. A’s required net investment includes a **$1,374.89 million** economic provision for non-physical growth investment. The supplier arrangement supports lower owned PP&E. The amount assigned to incremental productive capacity is a model allocation, with no contract-level spending schedule to validate it. The frozen-ratio test holds margin, capex, D&A and ending working-capital ratios at A’s P16 and B and C’s P8. Frozen margins are **26.65%, −1.08% and 0.61%**, respectively. B’s frozen margin implies a mechanical **−$6.09 million** terminal net investment and is a sensitivity. The base B forecast includes the remaining amortization runoff. [Aurora–Continental strategic agreement, §§1 and 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [05-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T220644Z-bb60/workings/05-refute-audit.ps1)

| Terminal and equity bridge, USD millions | A, P21 | B, P11 | C, P11 |
|---|---:|---:|---:|
| Terminal revenue | 23,772.87 | 2,187.33 | 636.03 |
| Terminal NOPAT | 4,355.68 | 14.31 | 19.83 |
| Net investment, `(g/R) × NOPAT` | 1,482.30 | 4.87 | 6.75 |
| Terminal owner cash flow | 2,873.38 | 9.44 | 13.08 |
| Terminal value before discounting | 45,609.21 | 149.89 | 207.69 |
| Present value of terminal value | 7,358.76 | 60.21 | 83.43 |
| Present value of explicit owner cash | 4,286.20 | −3,904.73 | −1,044.92 |
| Present value of finite tax benefits | 0.00 | 19.47 | 26.05 |
| Net excess assets | 744.33 | 744.33 | 744.33 |
| **Unfloored equity** | **12,389.29** | **−3,080.73** | **−191.10** |

All external sources were retrieved December 1, 2026. The audit script contains the input arrays, independent rebuild, annual schedules and separate rerun modes for each correction.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The cash-tax and terminal formulas omitted the federal deduction for modeled state income tax. [26 USC §164(a)(3)](https://uscode.house.gov/us/usc/t26/s164/) | Confirmed, applied | **+$0.02148** |
| R2 | Assumption | The model cut off all federal R&D credits before their first reported expiry year even though its usable pool still had a balance in B and C. [Aurora FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) | Partly confirmed, applied through P11 | **+$0.00000** |
| R3 | Calculation error | The issued sponsor earnout shares were counted in the regular-share denominator while the same contingent interest was deducted separately. [Aurora July 2024 prospectus, pp. S-7–S-10](https://www.sec.gov/Archives/edgar/data/1828108/000162828024034159/aurora-finalprospectussupp.htm), [Q3 2026 Form 10-Q, Notes 7 and 10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) | Confirmed, applied | **+$0.00342** |
| R4 | Assumption | Replacing A’s P5 revenue with Weigh’s higher figure would credit a faster paid fleet ramp than the delivery evidence supports. [Aurora Q3 2026 letter, pp. 8 and 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) | Rejected | $0.00000 |
| R5 | Assumption | Replacing B’s P5 and P10 revenue with Weigh’s higher figures would credit more paid share and a higher fee than the fleet and competition evidence supports. [Kodiak November 424B3, Atlas risk](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071727/kodiakai424b3290832.htm), [Volvo–DSV freight release](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/press-releases/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-o.html) | Rejected | $0.00000 |
| R6 | Assumption | Common OEM integration, regulatory access and route validation do not establish a premium terminal return or make A and B the same competitive outcome. [Aurora–Continental, §§11 and 20](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [FMCSA final disposition](https://www.govinfo.gov/content/pkg/FR-2026-10-09/html/2026-20734.htm), [Daimler–Torc factory integration](https://torc.ai/daimler-trucks-autonomous-ready-fifth-generation-freightliner-cascadia-torc-texas/) | Rejected | $0.00000 |
| R7 | Assumption | The proposed further fee or cost adjustment lacks a comparable realized highway rate or a disclosed supplier cost schedule. [Atlas agreement, §16](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [Aurora–Continental, §5](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm) | Rejected | $0.00000 |
| R8 | Assumption | The ATM and reported liquidity do not establish committed debt, eliminate the financing-failure outcome or support adding unverified post-quarter proceeds. [Aurora Q3 2026 Form 10-Q, liquidity and Part II Item 5](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) | Rejected | $0.00000 |

## Workings

Parentheses show unfloored values where common equity is floored. The independent rebuild at the original inputs reproduced the Reinforce column before applying R1–R3.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $5.6376 | $5.7372 |
| B | $0.0000 (−$1.4233) | $0.0000 (−$1.4266) |
| C | $0.0000 (−$0.0884) | $0.0000 (−$0.0885) |
| D | $0.0000 (−$0.00603) | $0.0000 (−$0.00605) |
| **Weighted** | **$1.4094** | **$1.4343** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $7.3306 | $4.5225 | $5.7372 | $6.2925, P16 |
| B | $0.0000 (−$1.4632) | $0.0000 (−$1.3897) | $0.0000 (−$1.4266) | $0.0000 (−$1.4719), P8 |
| C | $0.0000 (−$0.0864) | $0.0000 (−$0.0883) | $0.0000 (−$0.0885) | $0.0000 (−$0.1365), P8 |
| D | $0.0000 (−$0.00616) | $0.0000 (−$0.00594) | $0.0000 (−$0.00605) | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Industrial Platform | 0.25 | $5.7372 |
| B | Competitive Scale | 0.35 | $0.0000 |
| C | Corridor Carrier | 0.20 | $0.0000 |
| D | Capital Impairment | 0.20 | $0.0000 |
| | **Probability-weighted fair value** | **1.00** | **$1.4343** |

## Change log

Values are sequential and rounded to cents. Parentheses give the unfloored value where it changed, including changes below one cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | A | 0.25 → 0.25 | $5.64 → $5.72 |
| R1 | B | 0.35 → 0.35 | $0.00 → $0.00 (−$1.42 → −$1.42) |
| R1 | C | 0.20 → 0.20 | $0.00 → $0.00 (−$0.09 → −$0.09) |
| R2 | B | 0.35 → 0.35 | $0.00 → $0.00 (−$1.42 → −$1.42) |
| R2 | C | 0.20 → 0.20 | $0.00 → $0.00 (−$0.09 → −$0.09) |
| R3 | A | 0.25 → 0.25 | $5.72 → $5.74 |
| R3 | B | 0.35 → 0.35 | $0.00 → $0.00 (−$1.42 → −$1.43) |
| R3 | C | 0.20 → 0.20 | $0.00 → $0.00 (−$0.09 → −$0.09) |
| R3 | D | 0.20 → 0.20 | $0.00 → $0.00 (−$0.01 → −$0.01) |