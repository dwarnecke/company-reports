Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield observed 2026-11-13 + `4.41%` Damodaran implied U.S. ERP, trailing-12-month adjusted payout, dated 2026-11-01; valuation date `2026-11-14`; diluted shares `2,515.205947875 million ADSs`; excess assets `RMB781,922 million`; `L = 44.2741% = RMB266,530 million debt / RMB601,999.65 million operating invested capital`; schedules are RMB millions except percentages and USD/ADS values; USD translation uses `RMB6.6760/US$` observed 2026-11-06.

# Alibaba Group Holding Limited (NYSE: BABA) — Model

## Result

The probability-weighted scenario value is **US$168.57 per ADS**. It is a probability-weighted representative-path value, not a statistical expectation and not informed by BABA’s market quote, consensus estimates, analyst targets or a reverse DCF.

No new primary evidence contradicted the Weigh-stage outcomes or probabilities, so O1–O5 and their probabilities are unchanged. All unfloored outcome values are positive; the common-equity floor therefore does not bind.

| Outcome | Probability | USD/ADS | USD/ADS, zero net borrowing | `r−100bp` | `r+100bp` | Year-5 ratios held in terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 AI Flywheel | 24% | **288.95** | 267.93 | 342.03 | 250.24 | 261.49 |
| O2 Disciplined Core | 31% | **173.01** | 156.04 | 199.06 | 153.95 | 167.93 |
| O3 Investment Treadmill | 25% | **124.71** | 79.82 | 142.18 | 111.97 | 120.51 |
| O4 Cloud Overbuild | 12% | **79.29** | 68.29 | 86.36 | 74.11 | 84.27 |
| O5 Commerce Erosion | 8% | **61.15** | 50.05 | 64.49 | 58.69 | 63.31 |
| **Probability weighted** | **100%** | **168.57** | **144.83** | **194.87** | **149.36** | **160.12** |

## Evidence and calculation conventions

- **S** — sourced fact.
- **D** — reproduced calculation from stated inputs.
- **J** — forecast judgment.
- Sources were re-opened on **2026-11-14 at 23:10 CST**.
- The complete decimal calculation, including the `2 + 3 = 5` test, owner-cash identities, operating-balance-sheet checks and sensitivities, is in [03-model-baba-dcf.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261115T041737Z-cdac/workings/03-model-baba-dcf.ps1:1).

Principal sources:

- **S1:** U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 2026 table, **11/13/2026 row, 10 Year column: 5.15%**.
- **S2:** Aswath Damodaran, NYU Stern, [Damodaran Online—Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), homepage ERP update: **“Implied ERP on November 1, 2026,” trailing-12-month adjusted payout, 4.41%**.
- **S3:** Alibaba Group Holding Limited, [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), filed May 20, 2026: MD&A pp. 121–146; financial statements F-12–F-13; tax Note 7/F-41–F-46; debt Notes 21–24/F-64–F-70; segment Note 29/F-75–F-77.
- **S4:** Alibaba Group, [June Quarter 2026 Results](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), August 20, 2026: pp. 3–13 segment results; pp. 18–24 financial statements and non-GAAP reconciliations.
- **S5:** Alibaba Group, [June 2026 Earnings Call](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf), August 20, 2026: pp. 3–6 operating results; pp. 8–10 capex/payback; pp. 11–14 targets and Q&A.
- **S6:** Alibaba Group, [Alibaba to Invest RMB380 Billion in AI and Cloud Infrastructure Over Next Three Years](https://home.alibabagroup.com/en-US/document-1830678592242057216), February 24, 2025, announcement paragraphs 1–4.
- **S7:** Alibaba Group/HKEX, [Completion of HK$80 Billion Placement](https://data.alibabagroup.com/ir_filings/HKEX/09988/cn/202608262026082601206_c/2026082601206_c.pdf), August 26, 2026, pp. 2–3: 710 million shares, HK$79.7 billion net proceeds, 60% compute and 40% hyperscale AI/cloud infrastructure.
- **S8:** Federal Reserve Board, [H.10 Foreign Exchange Rates, November 9, 2026 release](https://www.federalreserve.gov/releases/h10/Current/default.htm), November 6 row: RMB6.6760/US$; [CNY history](https://www.federalreserve.gov/Releases/H10/Hist/dat00_ch.htm) and [HKD history](https://www.federalreserve.gov/Releases/H10/Hist/dat00_hk.htm), August 26 rows: RMB6.7225/US$ and HK$7.8384/US$.
- **S9:** Alibaba Group/HKEX, [October 2026 Monthly Return](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501539.pdf), November 5, 2026, pp. 1–6, issued shares at October 31.
- **S10:** Alibaba Group, [FY2023 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000095017023033752/baba-20230331.htm), financial statements F-12–F-13 and cash-flow notes, used with S3 for FY2022–FY2026 history.
- **S11:** Alibaba Cloud, [Full-Stack AI Roadmap](https://www.alibabacloud.com/en/press-room/alibaba-unveils-roadmap-on-full-stack-ai-strategy), September 22, 2026, data-center and proprietary-chip sections.

## Rate, balance sheet and valuation mechanics

### Hurdle rate

The required calculation is:

`r = 0.0515 + 0.0441 = 0.0956`, or **9.56% [D]**.

No country-risk premium, beta adjustment, debt spread, market quote or other term enters `r`.

The common discount factors, built by repeated decimal multiplication, are:

| Period | End date | `(1+r)^t` |
|---:|---|---:|
| 1 | 2027-11-14 | 1.0956000000 |
| 2 | 2028-11-14 | 1.2003393600 |
| 3 | 2029-11-14 | 1.3150918028 |
| 4 | 2030-11-14 | 1.4408145792 |
| 5 | 2031-11-14 | 1.5785564529 |
| 6 | 2032-11-14 | 1.7294664498 |
| 7 | 2033-11-14 | 1.8948034424 |
| 8 | 2034-11-14 | 2.0759466515 |
| 9 | 2035-11-14 | 2.2744071514 |
| 10 | 2036-11-14 | 2.4918404751 |

### Invested capital and financing

June 30 operating invested capital is:

`RMB1,049,038 common equity + RMB266,530 debt − RMB781,922 separately valued assets = RMB533,646 million [D]`.

The August placement added operating, rather than excess, capital because all proceeds were earmarked for compute and AI/cloud infrastructure. At transaction-date Federal Reserve rates:

`HK$79,700 / 7.8384 × 6.7225 = RMB68,353.65 million [D]`.

Thus opening operating invested capital is `RMB533,646 + RMB68,353.65 = RMB601,999.65 million`, and:

`L = 266,530 / 601,999.65 = 44.2741% [D]`.

No primary evidence showed that lenders would provide a different share in any retained outcome. The same `L` is therefore used throughout. Alibaba was compliant with its borrowing covenants; March 2026 weighted-average short- and long-term bank rates were 1.5% and 2.5%, the revolver priced at SOFR/HIBOR plus 66bp, and senior-note effective rates ranged approximately 2.2%–5.35%. [S3, Notes 21–23]

The modeled all-in interest path is **3.5%, 3.7%, 3.9%, 4.1%, 4.3%, then 4.5% in periods 6–10 [J]**, charged on opening debt. This assumes sustainable refinancing of maturities without preserving today’s exceptionally cheap convertible financing forever.

Each period:

`net borrowing = L × (capex − D&A + working-capital investment + other reinvestment)`.

The terminal year applies the same formula. The zero-borrowing sensitivity holds net borrowing at zero and allows owner funding at `r`, with no share-count change.

### Opening operating balance sheet

| Component | RMBm | Treatment |
|---|---:|---|
| Minimum operating cash | 150,000.00 | Judgment; approximately 1.77 months of TTM accrual operating cost |
| Restricted cash/escrow | 42,585.00 | Operating, not an excess asset |
| Current operating assets | 296,572.00 | June prepayments, receivables and other assets |
| Placement capital | 68,353.65 | Operating cash earmarked for AI/cloud |
| Less current non-debt operating liabilities | (501,643.00) | Tax payable, payables/accruals, merchant deposits and deferred revenue |
| **Opening operating working capital** | **55,867.65** | D |
| Net property and equipment | 312,497.00 | S |
| Other operating capital | 233,635.00 | Balancing amount; held constant |
| **Opening invested capital** | **601,999.65** | D |
| Debt | 266,530.00 | S |
| **Opening operating common equity** | **335,469.65** | D |

Customer advances and deferred revenue are operating liabilities, not debt. No disclosed loan-book warehouse facility, securitization funding or customer-fund asset requires separate funded-asset treatment.

### Excess assets and shares

Excess assets enter every outcome at their research-stage amount:

`RMB324,505 excess unrestricted liquidity + RMB254,210 investments outside that liquidity + RMB203,207 equity-method investees = RMB781,922 million [D]`.

Restricted cash is excluded. Investment income, disposal/revaluation gains and equity-method earnings are removed from forecast income so the assets and their income are not counted twice. Asset-by-asset liquidity, tax leakage and PRC remittance restrictions remain important limitations; policy requires entry at the research-stage amount rather than a haircut.

The constant denominator is:

`(19,901,959,514 issued ordinary shares + 219,688,069 options/RSUs) / 8 = 2,515,205,947.875 ADSs [D]`.

Convertible shares are excluded because the associated debt remains in debt. No buyback accretion is forecast.

## Period 1

Period 1 is only the future interval **2026-11-15 through 2027-11-14**. It consists of `47/92` of the December 2026 quarter, the full March, June and September 2027 quarters, and `45/92` of the December 2027 quarter—exactly four quarter-equivalents.

The September 2026 quarter and July 1–November 14 cash flows had occurred by the valuation date but were not yet published; results were scheduled for November 19. They are not counted as future receipts. June operating balances are carried forward, except for the disclosed August placement. This creates an unavoidable opening-balance limitation but prevents pre-valuation cash flow entering the DCF.

Latest-quarter run-rate anchors are:

- Revenue: `RMB268,953 × 4 = RMB1,075,812 million`.
- Normalized operating margin: `(RMB27,329 adjusted EBITA − RMB2,962 noncash SBC − RMB665 amortization) / RMB268,953 = 8.81%`.
- Capex: `RMB67,678 × 4 = RMB270,712 million`.
- D&A proxy: `(RMB11,814 depreciation/impairment/land-use cost + RMB665 amortization) × 4 = RMB49,916 million`.
- Raw tax rate was `RMB12,798 / RMB22,308 = 57.37%`, but investment gains, impairments and related tax effects make it unsuitable as a normalized run rate. The forecast uses 22%, consistent with FY2024–FY2026 effective rates around 22%–23%. [S3, Note 7; S4, pp. 18–23]

Alibaba gave no numerical consolidated FY2027 revenue, operating-margin, D&A or tax guidance. The capex commitment is at least RMB380 billion over three years; management said RMB190 billion had been invested by June 2026 and expressly warned against annualizing the RMB67.7 billion June-quarter delivery spike. [S5, pp. 8–10; S6]

| Outcome | Line | Period-1 forecast | Company guidance | Latest-quarter annualized run rate | Period-1 target or signed commitment |
|---|---|---:|---|---:|---|
| O1 | Revenue | 1,249,014 | None | 1,075,812 | MaaS ARR above RMB30bn by Dec-2026; no disclosed conversion to group revenue |
| O1 | Operating margin | 10.0% | None | 8.81% normalized | Cloud margin expected to improve; >20% is a long-term target, not P1 guidance |
| O1 | Capex | 224,823 | RMB380bn three-year plan; RMB190bn spent | 270,712 | RMB54.136bn contracted at March 2026, timing undisclosed |
| O1 | D&A | 74,941 | None | 49,916 | None |
| O1 | Tax rate | 22.0% | None | Raw 57.37%; normalized rate unavailable | None |
| O2 | Revenue | 1,186,099 | None | 1,075,812 | Same segment targets; no group-level P1 target |
| O2 | Operating margin | 9.0% | None | 8.81% normalized | Quick-commerce profit target is FY2029, not P1 |
| O2 | Capex | 154,193 | Same plan | 270,712 | Same contracted amount, timing undisclosed |
| O2 | D&A | 65,235 | None | 49,916 | None |
| O2 | Tax rate | 22.0% | None | Raw 57.37% | None |
| O3 | Revenue | 1,216,044 | None | 1,075,812 | MaaS and cloud targets retained as conditions |
| O3 | Operating margin | 7.5% | None | 8.81% normalized | None |
| O3 | Capex | 218,888 | Same plan | 270,712 | Same contracted amount |
| O3 | D&A | 72,963 | None | 49,916 | None |
| O3 | Tax rate | 22.0% | None | Raw 57.37% | None |
| O4 | Revenue | 1,135,119 | None | 1,075,812 | V900 launch/compute milestones do not constitute revenue guidance |
| O4 | Operating margin | 5.0% | None | 8.81% normalized | None |
| O4 | Capex | 181,619 | Same plan | 270,712 | Same contracted amount |
| O4 | D&A | 68,107 | None | 49,916 | None |
| O4 | Tax rate | 22.0% | None | Raw 57.37% | None |
| O5 | Revenue | 1,081,165 | None | 1,075,812 | No consolidated P1 target |
| O5 | Operating margin | 3.0% | None | 8.81% normalized | None |
| O5 | Capex | 129,740 | Same plan | 270,712 | Same contracted amount |
| O5 | D&A | 59,464 | None | 49,916 | None |
| O5 | Tax rate | 22.0% | None | Raw 57.37% | None |

Period-1 variance explanations:

- O1, O2 and O3 revenue is respectively **16.10%, 10.25% and 13.03%** above the run rate. O1 reflects 47% cloud and 60% AI Labs growth; O2 reflects 32% cloud growth and commerce growth; O3 reflects 42% cloud growth with strong but cash-intensive demand. June external-cloud growth was 45%, AI revenue had grown triple digits for twelve quarters, and management expected acceleration, but these remain judgments rather than guidance. [S5, pp. 3 and 12–13]
- O1’s 10% margin is 13.47% above the normalized run-rate margin because higher-margin AI products and cloud scale begin to offset Labs investment. O3, O4 and O5 margins are 14.90%, 43.26% and 65.96% below the run rate because their mechanisms respectively preserve heavy investment, impair utilization economics, or weaken commerce profit.
- Every capex forecast is more than 10% below the annualized June rate. Management specifically said RMB67.7 billion was elevated by delivery timing, CPU procurement and chip prices and should not be multiplied by four. O1/O3 still invest RMB219–225 billion during P1; O2/O4/O5 assume progressively greater discipline or retrenchment. [S5, pp. 8–10]
- D&A is 19%–50% above the latest run rate because the RMB190 billion already deployed and further P1 capex expand the depreciable base. O4’s elevated D&A also represents accelerated consumption of uneconomic capacity.
- No forecast differs from a direct consolidated P1 management target because none was issued.

## Outcome schedules

Abbreviations: `C` commerce, `Cl` AI Cloud and Compute, `Lab` AI Labs and Applications, `Elim` intersegment eliminations, `OM` operating margin, `NIc` net income attributable to common, `ΔWC` working-capital investment, `NetInv = capex − D&A + ΔWC + other reinvestment`, and `OCF` owner cash flow. SBC is expensed inside operating income and is shown only for visibility; it is not added back. Other reinvestment is zero in all rows. Other operating capital remains RMB233,635 million, so `End IC = End WC + End PPE + 233,635`.

### O1 — AI Flywheel

Driver summary: Cloud approaches the management target path, with full-stack AI and installed-workload switching costs supporting pricing and utilization; AI improves commerce economics. Investment is front-loaded, then capex fades to 7% of revenue. Value is **US$288.95/ADS**, or **US$267.93** with net borrowing set to zero.

| P | End | C | Cl | Lab | Other | Elim | Revenue | OM | OI | Interest | Tax | NIc | SBC | D&A | Capex | ΔWC | NetInv | Net borrow | OCF | End WC | End PPE | End IC | End debt | End equity | PV OCF |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 905,793 | 284,810 | 21,363 | 121,894 | (84,846) | 1,249,014 | 10.0% | 124,901 | 9,329 | 25,426 | 90,147 | 17,486 | 74,941 | 224,823 | 18,735 | 168,617 | 74,654 | (3,816) | 74,603 | 462,379 | 770,617 | 341,184 | 429,433 | (3,483) |
| 2 | 2028-11-14 | 996,372 | 412,974 | 32,045 | 126,770 | (99,749) | 1,468,412 | 12.0% | 176,209 | 12,624 | 35,989 | 127,597 | 20,558 | 102,789 | 234,946 | 22,026 | 154,183 | 68,263 | 41,677 | 96,629 | 594,536 | 924,800 | 409,447 | 515,353 | 34,721 |
| 3 | 2029-11-14 | 1,086,046 | 586,423 | 44,863 | 131,841 | (117,624) | 1,731,548 | 14.0% | 242,417 | 15,968 | 49,819 | 176,630 | 22,510 | 138,524 | 242,417 | 25,973 | 129,866 | 57,497 | 104,261 | 122,602 | 698,429 | 1,054,666 | 466,944 | 587,722 | 79,280 |
| 4 | 2030-11-14 | 1,172,929 | 809,264 | 58,322 | 137,115 | (138,517) | 2,039,112 | 16.0% | 326,258 | 19,145 | 67,565 | 239,548 | 26,508 | 163,129 | 244,693 | 26,508 | 108,073 | 47,848 | 179,324 | 149,111 | 779,993 | 1,162,739 | 514,792 | 647,947 | 124,460 |
| 5 | 2031-11-14 | 1,255,034 | 1,052,043 | 72,902 | 142,599 | (160,459) | 2,362,119 | 17.0% | 401,560 | 22,136 | 83,473 | 295,951 | 28,345 | 177,159 | 236,212 | 28,345 | 87,398 | 38,695 | 247,247 | 177,456 | 839,046 | 1,250,137 | 553,487 | 696,650 | 156,629 |
| 6 | 2032-11-14 | 1,330,336 | 1,283,492 | 87,482 | 148,303 | (181,261) | 2,668,352 | 18.0% | 480,303 | 24,907 | 100,187 | 355,209 | 32,020 | 186,785 | 226,810 | 29,352 | 69,377 | 30,716 | 316,548 | 206,808 | 879,071 | 1,319,514 | 584,203 | 735,311 | 183,032 |
| 7 | 2033-11-14 | 1,396,853 | 1,476,016 | 100,605 | 154,235 | (198,951) | 2,928,758 | 18.5% | 541,820 | 26,289 | 113,417 | 402,114 | 35,145 | 190,369 | 219,657 | 29,288 | 58,575 | 25,934 | 369,473 | 236,096 | 908,359 | 1,378,090 | 610,137 | 767,953 | 194,993 |
| 8 | 2034-11-14 | 1,459,712 | 1,623,617 | 110,665 | 159,633 | (213,321) | 3,140,306 | 18.5% | 580,957 | 27,456 | 121,770 | 431,730 | 37,684 | 188,418 | 219,821 | 31,403 | 62,806 | 27,807 | 396,731 | 267,499 | 939,762 | 1,440,896 | 637,944 | 802,952 | 191,109 |
| 9 | 2035-11-14 | 1,518,100 | 1,737,271 | 118,412 | 165,221 | (225,113) | 3,313,890 | 18.5% | 613,070 | 28,707 | 128,560 | 455,803 | 39,767 | 198,833 | 231,972 | 33,139 | 66,278 | 29,344 | 418,869 | 300,638 | 972,901 | 1,507,173 | 667,288 | 839,886 | 184,166 |
| 10 | 2036-11-14 | 1,571,233 | 1,824,134 | 124,332 | 171,003 | (234,762) | 3,455,941 | 18.5% | 639,349 | 30,028 | 134,051 | 475,270 | 41,471 | 207,356 | 241,916 | 34,559 | 69,119 | 30,602 | 436,753 | 335,197 | 1,007,460 | 1,576,292 | 697,889 | 878,403 | 175,273 |

Terminal year: revenue RMB3,559,619; NIc RMB489,157; D&A RMB213,577; capex RMB249,173; ΔWC RMB35,596; net investment RMB71,192; net borrowing RMB31,520.

Owner-cash bridge:

`489,157 + 213,577 − 249,173 − 35,596 − 0 + 31,520 = RMB449,485 million`.

Terminal reinvestment rate is **13.86%**; `g/reinvestment = 21.64%`, while incremental NOPAT divided by balance-sheet investment gives **21.01%**. Both exceed `r`. This is supported only in O1 by the named **Taobao/Tmall marketplace network effect** and **switching costs for integrated cloud workloads** continuing beyond period 10. If open standards, multicloud migration, rival pricing or marketplace multihoming erode those barriers, the excess return is not supportable.

| Valuation component | RMBm / USD |
|---|---:|
| PV of periods 1–10 | 1,320,179 |
| Terminal value at 2036-11-14 | 6,851,898 |
| PV of terminal value | 2,749,734 |
| Excess assets | 781,922 |
| Equity value | 4,851,835 |
| Unfloored / reported USD per ADS | **288.95 / 288.95** |

### O2 — Disciplined Core

Driver summary: subsidy competition rationalizes, traditional commerce remains profitable, quick commerce approaches FY2029 profitability, and cloud grows below the transformative target. Capex fades to 6.5% of revenue. Value is **US$173.01/ADS**, or **US$156.04** without net borrowing.

| P | End | C | Cl | Lab | Other | Elim | Revenue | OM | OI | Interest | Tax | NIc | SBC | D&A | Capex | ΔWC | NetInv | Net borrow | OCF | End WC | End PPE | End IC | End debt | End equity | PV OCF |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 872,855 | 255,747 | 17,358 | 120,711 | (80,572) | 1,186,099 | 9.0% | 106,749 | 9,329 | 21,432 | 75,988 | 16,605 | 65,235 | 154,193 | 21,350 | 110,307 | 48,838 | 14,518 | 77,217 | 401,454 | 712,307 | 315,368 | 396,939 | 13,251 |
| 2 | 2028-11-14 | 925,226 | 327,357 | 21,697 | 123,125 | (88,888) | 1,308,517 | 11.0% | 143,937 | 11,669 | 29,099 | 103,169 | 18,319 | 78,511 | 143,937 | 23,553 | 88,979 | 39,395 | 53,585 | 100,771 | 466,880 | 801,286 | 354,762 | 446,524 | 44,641 |
| 3 | 2029-11-14 | 980,740 | 405,922 | 26,036 | 125,588 | (97,849) | 1,440,437 | 12.5% | 180,055 | 13,836 | 36,568 | 129,651 | 18,726 | 93,628 | 129,639 | 24,487 | 60,498 | 26,785 | 95,937 | 125,258 | 502,891 | 861,784 | 381,547 | 480,237 | 72,951 |
| 4 | 2030-11-14 | 1,034,680 | 487,107 | 29,942 | 128,099 | (106,852) | 1,572,976 | 14.0% | 220,217 | 15,643 | 45,006 | 159,567 | 20,449 | 94,379 | 125,838 | 25,168 | 56,627 | 25,071 | 128,011 | 150,426 | 534,351 | 918,412 | 406,619 | 511,793 | 88,846 |
| 5 | 2031-11-14 | 1,086,414 | 565,044 | 33,535 | 131,302 | (115,533) | 1,700,762 | 15.0% | 255,114 | 17,485 | 52,279 | 185,351 | 20,409 | 93,542 | 119,053 | 25,511 | 51,023 | 22,590 | 156,918 | 175,937 | 559,862 | 969,434 | 429,208 | 540,226 | 99,406 |
| 6 | 2032-11-14 | 1,135,303 | 632,849 | 36,888 | 135,241 | (123,420) | 1,816,862 | 15.5% | 281,614 | 19,314 | 57,706 | 204,593 | 21,802 | 90,843 | 118,096 | 27,253 | 54,506 | 24,132 | 174,220 | 203,190 | 587,115 | 1,023,940 | 453,340 | 570,600 | 100,736 |
| 7 | 2033-11-14 | 1,180,715 | 689,805 | 39,839 | 139,298 | (130,377) | 1,919,281 | 15.7% | 301,327 | 20,400 | 61,804 | 219,123 | 23,031 | 95,964 | 124,753 | 28,789 | 57,578 | 25,492 | 187,037 | 231,979 | 615,904 | 1,081,519 | 478,833 | 602,686 | 98,710 |
| 8 | 2034-11-14 | 1,225,582 | 738,092 | 42,230 | 143,477 | (136,720) | 2,012,661 | 15.8% | 318,000 | 21,547 | 65,220 | 231,233 | 24,152 | 100,633 | 130,823 | 30,190 | 60,380 | 26,733 | 197,586 | 262,169 | 646,094 | 1,141,898 | 505,565 | 636,333 | 95,179 |
| 9 | 2035-11-14 | 1,268,478 | 774,996 | 44,341 | 147,781 | (142,204) | 2,093,392 | 15.8% | 330,756 | 22,750 | 67,761 | 240,244 | 25,121 | 104,670 | 136,071 | 31,401 | 62,802 | 27,805 | 205,248 | 293,570 | 677,495 | 1,204,700 | 533,370 | 671,330 | 90,242 |
| 10 | 2036-11-14 | 1,310,338 | 805,996 | 46,115 | 152,215 | (147,234) | 2,167,430 | 15.8% | 342,454 | 24,002 | 70,059 | 248,393 | 26,009 | 108,371 | 140,883 | 32,511 | 65,023 | 28,788 | 212,158 | 326,082 | 710,007 | 1,269,723 | 562,159 | 707,565 | 85,141 |

Terminal year: revenue RMB2,232,453; NIc RMB255,396; D&A RMB111,623; capex RMB145,109; ΔWC RMB33,487; net investment RMB66,974; net borrowing RMB29,652.

Owner-cash bridge:

`255,396 + 111,623 − 145,109 − 33,487 − 0 + 29,652 = RMB218,074 million`.

Terminal reinvestment rate is **24.34%**; RONIC is **12.32%** from `g/reinvestment` and **11.97%** from balance-sheet investment. The modest excess above `r` is assigned to the structural Taobao/Tmall network effect and installed-cloud switching costs persisting in O2. It disappears if commerce liquidity migrates or cloud workloads become readily portable.

| Valuation component | RMBm / USD |
|---|---:|
| PV of periods 1–10 | 789,105 |
| Terminal value | 3,324,300 |
| PV of terminal value | 1,334,074 |
| Excess assets | 781,922 |
| Equity value | 2,905,101 |
| Unfloored / reported USD per ADS | **173.01 / 173.01** |

### O3 — Investment Treadmill

Driver summary: AI/cloud and quick-commerce demand remain real, but recurring infrastructure, model, fulfillment and subsidy spending absorb the economics. Capacity remains utilized, distinguishing O3 from O4. Capex settles at 11% of revenue. Value is **US$124.71/ADS**, falling to **US$79.82** with no net borrowing.

| P | End | C | Cl | Lab | Other | Elim | Revenue | OM | OI | Interest | Tax | NIc | SBC | D&A | Capex | ΔWC | NetInv | Net borrow | OCF | End WC | End PPE | End IC | End debt | End equity | PV OCF |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 881,089 | 275,122 | 19,360 | 123,078 | (82,606) | 1,216,044 | 7.5% | 91,203 | 9,329 | 18,012 | 63,862 | 17,025 | 72,963 | 218,888 | 24,321 | 170,246 | 75,375 | (31,009) | 80,189 | 458,422 | 772,246 | 341,905 | 430,341 | (28,303) |
| 2 | 2028-11-14 | 942,766 | 385,171 | 27,105 | 128,001 | (94,335) | 1,388,707 | 9.0% | 124,984 | 12,650 | 24,713 | 87,620 | 19,442 | 97,210 | 249,967 | 27,774 | 180,532 | 79,929 | (12,983) | 107,963 | 611,180 | 952,778 | 421,834 | 530,944 | (10,816) |
| 3 | 2029-11-14 | 999,332 | 519,981 | 36,591 | 133,121 | (107,437) | 1,581,587 | 10.0% | 158,159 | 16,452 | 31,176 | 110,532 | 20,561 | 126,527 | 253,054 | 28,469 | 154,996 | 68,623 | 24,159 | 136,431 | 737,707 | 1,107,773 | 490,457 | 617,316 | 18,371 |
| 4 | 2030-11-14 | 1,059,291 | 675,975 | 47,569 | 138,446 | (122,211) | 1,799,070 | 11.0% | 197,898 | 20,109 | 39,114 | 138,675 | 23,388 | 143,926 | 251,870 | 28,785 | 136,729 | 60,536 | 62,482 | 165,216 | 845,651 | 1,244,503 | 550,992 | 693,510 | 43,366 |
| 5 | 2031-11-14 | 1,112,256 | 844,969 | 59,461 | 143,984 | (137,438) | 2,023,231 | 12.0% | 242,788 | 23,693 | 48,201 | 170,894 | 24,279 | 151,742 | 252,904 | 30,348 | 131,510 | 58,225 | 97,609 | 195,565 | 946,813 | 1,376,013 | 609,217 | 766,795 | 61,834 |
| 6 | 2032-11-14 | 1,167,869 | 1,013,963 | 71,353 | 149,743 | (152,848) | 2,250,079 | 12.5% | 281,260 | 27,415 | 55,846 | 197,999 | 27,001 | 157,506 | 258,759 | 33,751 | 135,005 | 59,772 | 122,767 | 229,316 | 1,048,066 | 1,511,017 | 668,989 | 842,028 | 70,985 |
| 7 | 2033-11-14 | 1,220,423 | 1,166,057 | 82,056 | 155,733 | (166,927) | 2,457,341 | 12.5% | 307,168 | 30,105 | 60,954 | 216,109 | 29,488 | 159,727 | 270,308 | 36,860 | 147,440 | 65,278 | 133,947 | 266,176 | 1,158,647 | 1,658,458 | 734,267 | 924,190 | 70,692 |
| 8 | 2034-11-14 | 1,269,240 | 1,282,663 | 90,261 | 161,183 | (178,318) | 2,625,029 | 12.5% | 328,129 | 33,042 | 64,919 | 230,168 | 31,500 | 157,502 | 288,753 | 39,375 | 170,627 | 75,544 | 135,084 | 305,552 | 1,289,898 | 1,829,085 | 809,811 | 1,019,274 | 65,071 |
| 9 | 2035-11-14 | 1,313,663 | 1,372,449 | 96,580 | 166,019 | (187,565) | 2,761,146 | 12.5% | 345,143 | 36,441 | 67,914 | 240,787 | 33,134 | 165,669 | 303,726 | 41,417 | 179,474 | 79,461 | 140,774 | 346,969 | 1,427,955 | 2,008,559 | 889,272 | 1,119,287 | 61,895 |
| 10 | 2036-11-14 | 1,355,700 | 1,441,072 | 101,409 | 170,999 | (195,228) | 2,873,952 | 12.5% | 359,244 | 40,017 | 70,230 | 248,997 | 34,487 | 172,437 | 316,135 | 43,109 | 186,807 | 82,707 | 144,897 | 390,078 | 1,571,653 | 2,195,366 | 971,979 | 1,223,387 | 58,149 |

Terminal year: revenue RMB2,960,171; NIc RMB254,500; D&A RMB177,610; capex RMB325,619; ΔWC RMB44,403; net investment RMB192,411; net borrowing RMB85,188.

Owner-cash bridge:

`254,500 + 177,610 − 325,619 − 44,403 − 0 + 85,188 = RMB147,277 million`.

Terminal reinvestment rate is **66.67%**; RONIC is only **4.50%** by `g/reinvestment` and **4.37%** from the balance sheet, both well below `r`. No moat is used to justify excess returns.

| Valuation component | RMBm / USD |
|---|---:|
| PV of periods 1–10 | 411,242 |
| Terminal value | 2,245,082 |
| PV of terminal value | 900,974 |
| Excess assets | 781,922 |
| Equity value | 2,094,138 |
| Unfloored / reported USD per ADS | **124.71 / 124.71** |

### O4 — Cloud Overbuild

Driver summary: Commerce remains viable, but cloud utilization, pricing or technology economics deteriorate. Cloud revenue contracts in periods 3–4, margins trough at 2%, and D&A reaches 10% as capacity is consumed. No asset-disposal recovery is assumed. Value is **US$79.29/ADS**, or **US$68.29** without net borrowing.

| P | End | C | Cl | Lab | Other | Elim | Revenue | OM | OI | Interest | Tax | NIc | SBC | D&A | Capex | ΔWC | NetInv | Net borrow | OCF | End WC | End PPE | End IC | End debt | End equity | PV OCF |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 856,386 | 222,810 | 14,687 | 118,344 | (77,109) | 1,135,119 | 5.0% | 56,756 | 9,329 | 10,434 | 36,993 | 15,892 | 68,107 | 181,619 | 17,027 | 130,539 | 57,795 | (35,750) | 72,894 | 426,009 | 732,538 | 324,325 | 408,213 | (32,631) |
| 2 | 2028-11-14 | 890,641 | 233,951 | 14,687 | 118,344 | (79,996) | 1,177,627 | 4.0% | 47,105 | 12,000 | 7,723 | 27,382 | 16,487 | 94,210 | 153,092 | 11,776 | 70,658 | 31,283 | (11,993) | 84,671 | 484,890 | 803,196 | 355,608 | 447,588 | (9,991) |
| 3 | 2029-11-14 | 926,267 | 210,556 | 13,218 | 115,977 | (80,530) | 1,185,488 | 2.0% | 23,710 | 13,869 | 2,165 | 7,676 | 15,411 | 118,549 | 94,839 | 0 | (23,710) | (10,497) | 20,888 | 84,671 | 461,180 | 779,486 | 345,111 | 434,376 | 15,884 |
| 4 | 2030-11-14 | 963,318 | 200,028 | 11,897 | 113,658 | (81,986) | 1,206,914 | 3.0% | 36,207 | 14,150 | 4,853 | 17,205 | 15,690 | 120,691 | 60,346 | (6,035) | (66,380) | (29,389) | 54,196 | 78,636 | 400,835 | 713,106 | 315,721 | 397,385 | 37,615 |
| 5 | 2031-11-14 | 1,001,850 | 200,028 | 11,302 | 113,658 | (84,399) | 1,242,439 | 5.0% | 62,122 | 13,576 | 10,680 | 37,866 | 14,909 | 111,819 | 74,546 | 0 | (37,273) | (16,502) | 58,637 | 78,636 | 363,562 | 675,833 | 299,219 | 376,614 | 37,146 |
| 6 | 2032-11-14 | 1,041,924 | 210,029 | 11,302 | 114,794 | (87,657) | 1,290,393 | 7.0% | 90,328 | 13,465 | 16,910 | 59,953 | 15,485 | 103,231 | 90,328 | 6,452 | (6,452) | (2,857) | 63,548 | 85,088 | 350,658 | 669,381 | 296,362 | 373,018 | 36,744 |
| 7 | 2033-11-14 | 1,078,392 | 224,731 | 11,867 | 117,090 | (91,093) | 1,340,987 | 8.0% | 107,279 | 13,336 | 20,667 | 73,275 | 16,092 | 93,869 | 107,279 | 13,410 | 26,820 | 11,874 | 58,330 | 98,498 | 364,068 | 696,200 | 308,237 | 387,964 | 30,784 |
| 8 | 2034-11-14 | 1,116,135 | 238,215 | 12,460 | 120,017 | (94,576) | 1,392,252 | 8.5% | 118,341 | 13,871 | 22,984 | 81,487 | 16,707 | 97,458 | 125,303 | 13,923 | 41,768 | 18,492 | 58,212 | 112,420 | 391,913 | 737,968 | 326,729 | 411,239 | 28,041 |
| 9 | 2035-11-14 | 1,151,852 | 250,126 | 12,959 | 123,618 | (97,866) | 1,440,688 | 8.5% | 122,458 | 14,703 | 23,706 | 84,049 | 17,288 | 100,848 | 136,865 | 14,407 | 50,424 | 22,325 | 55,950 | 126,827 | 427,930 | 788,392 | 349,054 | 439,339 | 24,600 |
| 10 | 2036-11-14 | 1,186,407 | 260,131 | 13,347 | 127,326 | (100,961) | 1,486,251 | 8.5% | 126,331 | 15,707 | 24,337 | 86,287 | 17,835 | 104,038 | 141,194 | 14,863 | 52,019 | 23,031 | 57,299 | 141,690 | 465,086 | 840,411 | 372,084 | 468,326 | 22,995 |

Terminal year: revenue RMB1,530,838; NIc RMB88,434; D&A RMB107,159; capex RMB145,430; ΔWC RMB15,308; net investment RMB53,579; net borrowing RMB23,722.

Owner-cash bridge:

`88,434 + 107,159 − 145,430 − 15,308 − 0 + 23,722 = RMB58,577 million`.

Terminal reinvestment rate is **52.79%**; RONIC is **5.68%** by `g/reinvestment` and **5.52%** from the balance sheet, below `r`.

A discrete cloud impairment cannot be sourced because Alibaba does not disclose cloud asset carrying value, segment capex or utilization. Fabricating an additional noncash charge would also double-count capex already paid. The representative path therefore expresses the economic loss through low revenue, low margins, elevated D&A and no recovery value. A future accounting impairment would reduce reported NI and asset carrying value but would be normalized out of owner cash unless accompanied by an additional cash loss.

| Valuation component | RMBm / USD |
|---|---:|
| PV of periods 1–10 | 191,186 |
| Terminal value | 892,940 |
| PV of terminal value | 358,346 |
| Excess assets | 781,922 |
| Equity value | 1,331,454 |
| Unfloored / reported USD per ADS | **79.29 / 79.29** |

### O5 — Commerce Erosion

Driver summary: Commerce revenue contracts through period 5 as marketplace liquidity migrates toward competitors and substitutes. Cloud continues growing but cannot restore the original profit engine. Value is **US$61.15/ADS**, or **US$50.05** with no net borrowing.

| P | End | C | Cl | Lab | Other | Elim | Revenue | OM | OI | Interest | Tax | NIc | SBC | D&A | Capex | ΔWC | NetInv | Net borrow | OCF | End WC | End PPE | End IC | End debt | End equity | PV OCF |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 782,276 | 242,185 | 15,355 | 114,794 | (73,444) | 1,081,165 | 3.0% | 32,435 | 9,329 | 5,083 | 18,023 | 15,136 | 59,464 | 129,740 | 0 | 70,276 | 31,114 | (21,139) | 55,868 | 382,773 | 672,275 | 297,644 | 374,631 | (19,294) |
| 2 | 2028-11-14 | 735,339 | 295,466 | 17,197 | 111,350 | (73,745) | 1,085,607 | 2.0% | 21,712 | 11,013 | 2,354 | 8,345 | 15,198 | 65,136 | 108,561 | (10,856) | 32,568 | 14,419 | (9,803) | 45,012 | 426,197 | 704,844 | 312,063 | 392,780 | (8,167) |
| 3 | 2029-11-14 | 698,572 | 354,559 | 18,917 | 109,123 | (75,133) | 1,106,038 | 2.0% | 22,121 | 12,170 | 2,189 | 7,761 | 14,378 | 66,362 | 88,483 | (5,530) | 16,591 | 7,345 | (1,484) | 39,481 | 448,318 | 721,434 | 319,409 | 402,026 | (1,128) |
| 4 | 2030-11-14 | 677,615 | 414,834 | 20,430 | 108,032 | (77,661) | 1,143,250 | 3.0% | 34,297 | 13,096 | 4,664 | 16,537 | 14,862 | 68,595 | 68,595 | 0 | 0 | 0 | 16,537 | 39,481 | 448,318 | 721,434 | 319,409 | 402,026 | 11,478 |
| 5 | 2031-11-14 | 670,839 | 477,059 | 21,861 | 108,032 | (81,279) | 1,196,511 | 4.0% | 47,860 | 13,735 | 7,508 | 26,618 | 14,358 | 65,808 | 59,826 | 5,983 | 0 | 0 | 26,618 | 45,464 | 442,335 | 721,434 | 319,409 | 402,026 | 16,862 |
| 6 | 2032-11-14 | 670,839 | 534,306 | 23,172 | 109,112 | (85,073) | 1,252,356 | 5.0% | 62,618 | 14,373 | 10,614 | 37,631 | 15,028 | 62,618 | 62,618 | 12,524 | 12,524 | 5,545 | 30,652 | 57,988 | 442,335 | 733,958 | 324,953 | 409,004 | 17,723 |
| 7 | 2033-11-14 | 677,547 | 587,737 | 24,331 | 111,294 | (89,111) | 1,311,798 | 5.5% | 72,149 | 14,623 | 12,656 | 44,870 | 15,742 | 65,590 | 72,149 | 15,742 | 22,301 | 9,873 | 32,443 | 73,729 | 448,894 | 756,258 | 334,827 | 421,432 | 17,122 |
| 8 | 2034-11-14 | 691,098 | 634,756 | 25,304 | 113,520 | (93,167) | 1,371,511 | 6.0% | 82,291 | 15,067 | 14,789 | 52,434 | 16,458 | 68,576 | 82,291 | 20,573 | 34,288 | 15,181 | 33,327 | 94,302 | 462,609 | 790,546 | 350,007 | 440,539 | 16,054 |
| 9 | 2035-11-14 | 708,376 | 672,841 | 26,316 | 116,358 | (96,933) | 1,426,957 | 6.0% | 85,617 | 15,750 | 15,371 | 54,496 | 17,123 | 71,348 | 92,752 | 21,404 | 42,809 | 18,953 | 30,641 | 115,706 | 484,014 | 833,355 | 368,960 | 464,394 | 13,472 |
| 10 | 2036-11-14 | 729,627 | 699,754 | 27,106 | 119,849 | (100,269) | 1,476,067 | 6.0% | 88,564 | 16,603 | 15,831 | 56,129 | 17,713 | 73,803 | 103,325 | 22,141 | 51,662 | 22,873 | 27,340 | 137,847 | 513,535 | 885,017 | 391,833 | 493,184 | 10,972 |

Terminal year: revenue RMB1,520,349; NIc RMB57,399; D&A RMB76,017; capex RMB106,424; ΔWC RMB22,805; net investment RMB53,212; net borrowing RMB23,559.

Owner-cash bridge:

`57,399 + 76,017 − 106,424 − 22,805 − 0 + 23,559 = RMB27,746 million`.

Terminal reinvestment rate is **74.79%**; RONIC is **4.01%** by `g/reinvestment` and **3.89%** from the balance sheet. The structural marketplace moat is assumed to have eroded in O5, so no terminal excess return is assigned.

| Valuation component | RMBm / USD |
|---|---:|
| PV of periods 1–10 | 75,093 |
| Terminal value | 422,957 |
| PV of terminal value | 169,737 |
| Excess assets | 781,922 |
| Equity value | 1,026,752 |
| Unfloored / reported USD per ADS | **61.15 / 61.15** |

## Assumption register and justifications

### Historical calibration

| FY | Net-income-attributable margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|
| 2022 | 7.26% | 5.63% | 6.25% | 2.13% | 2.81% |
| 2023 | 8.35% | 5.40% | 3.95% | (1.55)% | 3.55% |
| 2024 | 8.47% | 4.73% | 3.50% | 1.46% | 1.97% |
| 2025 | 12.99% | 4.26% | 8.63% | 2.41% | 1.56% |
| 2026 | 10.35% | 4.60% | 12.40% | 2.20% | 1.45% |

These are derived from S3 and S10. TTM capex was 14.92% of revenue. The forecasts therefore do not treat the June-quarter investment spike as the permanent base, but O1/O3 retain materially higher reinvestment than pre-AI history.

### Segment-revenue growth assumptions

Each sequence is P1 through P10, in percent. These are **J** informed by the primary evidence described below.

| Outcome | Segment | Annual growth path |
|---|---|---|
| O1 | Commerce | 10, 10, 9, 8, 7, 6, 5, 4.5, 4, 3.5 |
| O1 | Cloud | 47, 45, 42, 38, 30, 22, 15, 10, 7, 5 |
| O1 | AI Labs | 60, 50, 40, 30, 25, 20, 15, 10, 7, 5 |
| O1 | Other | 3, 4, 4, 4, 4, 4, 4, 3.5, 3.5, 3.5 |
| O2 | Commerce | 6, 6, 6, 5.5, 5, 4.5, 4, 3.8, 3.5, 3.3 |
| O2 | Cloud | 32, 28, 24, 20, 16, 12, 9, 7, 5, 4 |
| O2 | AI Labs | 30, 25, 20, 15, 12, 10, 8, 6, 5, 4 |
| O2 | Other | 2, 2, 2, 2, 2.5, 3, 3, 3, 3, 3 |
| O3 | Commerce | 7, 7, 6, 6, 5, 5, 4.5, 4, 3.5, 3.2 |
| O3 | Cloud | 42, 40, 35, 30, 25, 20, 15, 10, 7, 5 |
| O3 | AI Labs | 45, 40, 35, 30, 25, 20, 15, 10, 7, 5 |
| O3 | Other | 4, 4, 4, 4, 4, 4, 4, 3.5, 3, 3 |
| O4 | Commerce | 4, 4, 4, 4, 4, 4, 3.5, 3.5, 3.2, 3 |
| O4 | Cloud | 15, 5, (10), (5), 0, 5, 7, 6, 5, 4 |
| O4 | AI Labs | 10, 0, (10), (10), (5), 0, 5, 5, 4, 3 |
| O4 | Other | 0, 0, (2), (2), 0, 1, 2, 2.5, 3, 3 |
| O5 | Commerce | (5), (6), (5), (3), (1), 0, 1, 2, 2.5, 3 |
| O5 | Cloud | 25, 22, 20, 17, 15, 12, 10, 8, 6, 4 |
| O5 | AI Labs | 15, 12, 10, 8, 7, 6, 5, 4, 4, 3 |
| O5 | Other | (3), (3), (2), (1), 0, 1, 2, 2, 2.5, 3 |

Evidence and uncertainty:

- June AI Cloud and Compute revenue grew 45%; adjusted-EBITA margin was 11.6%; AI-related annualized revenue was RMB49.5 billion and 35% of external cloud revenue. Management targeted US$100 billion of external-cloud revenue by calendar 2030 and greater than 20% margin. O1 follows a path broadly consistent with that target; O2 deliberately misses it; O3 reaches strong demand without cash conversion; O4 reverses as capacity economics fail. [S4, segment tables; S5, pp. 3, 12–13]
- The target requires roughly 4.8× the current implied external-cloud run rate and approximately 41.7% annual growth over 4.5 years, while Alibaba discloses no utilization, bookings, retention, cloud capex or cloud free cash flow. That is the principal uncertainty across O1/O3/O4.
- O5’s commerce contraction is a causal assumption about marketplace-liquidity erosion, not a generic lower-growth band. Current stable e-commerce adjusted EBITA and installed network effects are contrary evidence.

### Margin and reinvestment paths

All sequences are P1–P10 percentages of revenue.

| Outcome | Line | Annual path |
|---|---|---|
| O1 | Operating margin | 10, 12, 14, 16, 17, 18, 18.5, 18.5, 18.5, 18.5 |
| O1 | D&A | 6, 7, 8, 8, 7.5, 7, 6.5, 6, 6, 6 |
| O1 | Capex | 18, 16, 14, 12, 10, 8.5, 7.5, 7, 7, 7 |
| O1 | WC investment | 1.5, 1.5, 1.5, 1.3, 1.2, 1.1, 1, 1, 1, 1 |
| O2 | Operating margin | 9, 11, 12.5, 14, 15, 15.5, 15.7, 15.8, 15.8, 15.8 |
| O2 | D&A | 5.5, 6, 6.5, 6, 5.5, 5, 5, 5, 5, 5 |
| O2 | Capex | 13, 11, 9, 8, 7, 6.5, 6.5, 6.5, 6.5, 6.5 |
| O2 | WC investment | 1.8, 1.8, 1.7, 1.6, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5 |
| O3 | Operating margin | 7.5, 9, 10, 11, 12, 12.5, 12.5, 12.5, 12.5, 12.5 |
| O3 | D&A | 6, 7, 8, 8, 7.5, 7, 6.5, 6, 6, 6 |
| O3 | Capex | 18, 18, 16, 14, 12.5, 11.5, 11, 11, 11, 11 |
| O3 | WC investment | 2, 2, 1.8, 1.6, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5 |
| O4 | Operating margin | 5, 4, 2, 3, 5, 7, 8, 8.5, 8.5, 8.5 |
| O4 | D&A | 6, 8, 10, 10, 9, 8, 7, 7, 7, 7 |
| O4 | Capex | 16, 13, 8, 5, 6, 7, 8, 9, 9.5, 9.5 |
| O4 | WC investment | 1.5, 1, 0, (0.5), 0, 0.5, 1, 1, 1, 1 |
| O5 | Operating margin | 3, 2, 2, 3, 4, 5, 5.5, 6, 6, 6 |
| O5 | D&A | 5.5, 6, 6, 6, 5.5, 5, 5, 5, 5, 5 |
| O5 | Capex | 12, 10, 8, 6, 5, 5, 5.5, 6, 6.5, 7 |
| O5 | WC investment | 0, (1), (0.5), 0, 0.5, 1, 1.2, 1.5, 1.5, 1.5 |

Other registered assumptions:

| Assumption | Value and period | Applies to | Evidence and uncertainty |
|---|---|---|---|
| Elimination rate | 6.361% of gross segment revenue | All | June annualized eliminations RMB73,080 / gross segment revenue RMB1,148,892 [S4/D]; held constant because no driver disclosure |
| SBC | 1.4% P1–2, 1.3% P3–4, 1.2% P5–10; expensed | All | FY2026 1.45% and June-quarter expense; future awards uncertain [S3/S4] |
| Tax | 22% of positive operating pretax income | All periods/outcomes | FY2024–FY2026 effective rates approximately 22%–23%; statutory PRC rate 25% with preferential rates and R&D deductions [S3, Note 7] |
| NCI and mezzanine attribution | Zero | All | Latest-quarter difference between group and common attribution was small and directionally unstable; no segment forecast basis. This is a judgment and a limitation |
| Other reinvestment | Zero | All | No separately disclosed owner-funded asset outside capex and working capital; acquisitions are not forecast. This could understate reinvestment if new non-capex requirements emerge |
| Terminal growth | 3.0% nominal | All | Judgment below the hurdle. P10 revenue growth is 4.29%, 3.54%, 4.09%, 3.16% and 3.44% for O1–O5, all within 1.29 percentage points of `g` |
| Shares | 2,515.205947875m ADS | All | S9 plus S3 employee awards; constant, no buyback accretion |
| FX | RMB6.6760/US$ | Per-ADS translation | Latest Federal Reserve H.10 observation before valuation date [S8]; no forecast FX gain/loss |
| Terminal ratios sensitivity | Hold P5 margin, D&A, capex and WC ratios in terminal | All | Tests the value effect if the years 6–10 fade does not occur |

The terminal-year borrowing required by policy raises owner cash relative to the Weigh-stage mature bridges, which had shown zero mature borrowing. This is not a probability or outcome change: the zero-borrowing values disclose the effect separately.

## Terminal economics

| Outcome | P10 revenue growth | Terminal OM | Terminal net investment | Reinvestment rate | `g / reinvestment` RONIC | Balance-sheet RONIC | Terminal total ROIC | Compared with `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 4.29% | 18.5% | 71,192 | 13.86% | 21.64% | 21.01% | 32.59% | Above; moat-dependent |
| O2 | 3.54% | 15.8% | 66,974 | 24.34% | 12.32% | 11.97% | 21.67% | Modestly above; moat-dependent |
| O3 | 4.09% | 12.5% | 192,411 | 66.67% | 4.50% | 4.37% | 13.15% | Incremental return below `r` |
| O4 | 3.16% | 8.5% | 53,579 | 52.79% | 5.68% | 5.52% | 12.08% | Incremental return below `r` |
| O5 | 3.44% | 6.0% | 53,212 | 74.79% | 4.01% | 3.89% | 8.04% | Below `r` |

The balance-sheet RONIC measure is `(terminal NOPAT − P10 NOPAT) / terminal net investment`. Total ROIC is terminal NOPAT divided by P10 ending invested capital. O3 and O4 can show total ROIC above `r` while destroying value on new capital; the incremental return, not the legacy return, governs terminal growth economics.

## Limitations

- September-quarter results existed economically but were unavailable as of the valuation date. June balances plus the placement are therefore the best supportable opening balance.
- Alibaba does not disclose cloud segment capex, invested capital, utilization, retention, bookings or free cash flow. Cloud return paths are judgments bounded by disclosed group capex and segment revenue/profit.
- The excess-asset amount uses carrying values and the research-stage operating-cash judgment. Asset-specific liquidity, taxes, remittance restrictions and disposal values are unavailable.
- The model holds other operating capital constant. If growth requires material non-capex investment beyond forecast working capital, owner cash and terminal returns are overstated.
- NCI attribution is set to zero because no reliable forecast driver is disclosed.
- The RMB380 billion plan, US$100 billion cloud target, >20% cloud margin and server-payback claims are management statements, not realized returns.
- No separately valued acquisition, T-Head financing transaction, minority issuance, Apple arrangement or asset recovery is included because executable economics were not disclosed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Flywheel | 0.24 | **US$288.95/ADS** |
| O2 | Disciplined Core | 0.31 | **US$173.01/ADS** |
| O3 | Investment Treadmill | 0.25 | **US$124.71/ADS** |
| O4 | Cloud Overbuild | 0.12 | **US$79.29/ADS** |
| O5 | Commerce Erosion | 0.08 | **US$61.15/ADS** |
| **Probability-weighted scenario value** |  | **1.00** | **US$168.57/ADS** |