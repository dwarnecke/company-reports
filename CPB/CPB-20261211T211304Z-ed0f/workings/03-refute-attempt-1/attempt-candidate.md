# CPB refutation | December 11, 2026

**Corrected probability-weighted fair value is $25.10 per share, down from $26.00.** The independent rebuild reproduced the original values. Three assumptions changed the result: the terminal return premium in A and B, borrowing against the purchase of La Regina’s already-consolidated minority interest, and the debt that C could support under the existing coverage covenant. The operating paths and probabilities are unchanged.

## Findings

### Internal challenge

I rebuilt the forecasts from the stated driver vectors and filed opening figures, without reading the prior model’s schedule or valuation outputs into the calculation. I checked the annual balance sheets, cash-flow totals, discount factors, terminal reinvestment and P5/P10 revenue. I reproduced all four original values before applying changes. The Treasury series still showed **4.93% for December 10** as the latest published 10-year rate I could verify. The December 1 adjusted-payout ERP was **4.62%**, giving `r = 0.0955`. I found no later company filing or release through the same-day review cutoff. [U.S. Treasury daily par yield curve, December 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?data=yield&page=0) · [Damodaran Online, December 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Campbell SEC filing history](https://www.sec.gov/edgar/browse/?CIK=16732&owner=exclude)

**Starting figures and timing.** I reconciled the FY26 recast to $6,041 million of Meals sales and $3,703 million of Snacks sales, FY27 Q1 actual sales to $2,643 million, funded debt to $7,080 million, and actual shares to 298,971,614. The latest quarter supports approximately 1 million award shares and 6 million La Regina if-converted shares. The resulting **305.971614 million** is an estimate using rounded quarterly dilution. The $3 million excess-cash estimate still depends on the assumed $100 million minimum parent cash and the absence of an intervening balance sheet after the November dividend payment. [Campbell December 9 Form 8-K, recast segment exhibit](https://www.sec.gov/Archives/edgar/data/16732/000001673226000044/exhibit991segmentrecastfro.htm) · [FY27 Q1 Form 10-Q, cover, balance sheet, Notes 3–4 and 9](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm)

| ID | Implied FY27 sales / adjusted EBIT | Rebuilt P1 sales / EBIT after cash program costs | P5 sales / gap to research | P10 sales / gap to research |
|---|---:|---:|---:|---:|
| A | 9,450 / 1,083 | 9,524 / 1,114 | 10,346 / −2.40% | 11,665 / −2.79% |
| B | 9,535 / 1,102 | 9,682 / 1,150 | 11,299 / −1.75% | 13,971 / −0.21% |
| C | 9,350 / 1,044 | 9,248 / 976 | 8,608 / −3.28% | 8,516 / −0.97% |

USD millions. P1 uses the remaining FY27 sales and costs after December 11 and the opening portion of FY28, with filed seasonality. The latest quarter’s company-adjusted EBIT was $279 million on $2,643 million of sales. FY27 guidance implied about $9,354–$9,549 million in sales and $1,039–$1,098 million in adjusted EBIT. B exceeds the EBIT ceiling by about $4 million and C is about $4 million below the sales floor. Those differences follow the stated conditional paths. None of the six size comparisons breaches 25%. [Campbell FY27 Q1 earnings release, FY27 outlook and adjusted earnings reconciliation](https://www.sec.gov/Archives/edgar/data/16732/000001673226000040/exhibit991-q12027.htm) · [Campbell December 9 recast, quarterly sales and costs](https://www.sec.gov/Archives/edgar/data/16732/000001673226000044/exhibit991segmentrecastfro.htm)

**F1 — The terminal return premium was unsupported.** Rao’s sauce has evidence of consumer preference today. Campbell reported 11.7% dollar consumption growth and a 180 basis point dollar share gain in the latest quarter, while Carbone already sells at a similar premium shelf price. Campbell also reported **17.7% FY26 growth outside sauce**, which supports testing B as a distinct opportunity. The materials do not establish comparable retention, net pricing after trade, or sustained incremental returns across the broader meal portfolio after P10. The cited **15.95%** benchmark measures after-tax return on existing capital across 78 food processors. Campbell’s FY26 adjusted return was about **8.4%**. I removed the 11% terminal return in A and B and retained their operating margins. [Campbell Q1 FY27 presentation, Rao’s slide](https://investor.thecampbellscompany.com/static-files/d565e3b2-e64e-4ed0-83ba-7f6005e51d6c#page=10) · [Campbell FY26 prepared remarks, Rao’s portfolio](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027#page=6) · [Walmart marinara listings, Rao’s and Carbone prices](https://www.walmart.com/browse/pasta-sauces/marinara-sauce/976759_976794_2223973_1001374_3008633_6224467) · [Damodaran, Fundamental Growth in EBIT, Food Processing row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/fundgrEB.html) · [FY26 Form 10-K, balance sheet and earnings](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm)

**F2 — The minority payment was included in the wrong borrowing base.** Campbell already consolidates La Regina’s productive assets and operating liabilities. The assumed $357 million P4 payment acquires the outside equity claim. It adds no productive assets to the consolidated balance sheet. The original application of `L` to this payment generated **$221.87 million** of borrowing in each going concern. I retain the payment as a cash outflow to common owners and apply `L` to productive net investment. No dedicated financing for the minority purchase was established. The transaction timing, payment amount and constant share-count convention are unchanged. [Campbell FY27 Q1 Form 10-Q, Note 4, consolidation and redeemable noncontrolling interest](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm)

**F3 — C’s assumed funding did not support its operating forecast.** The revolver requires a **3.25×** adjusted EBITDA-to-interest ratio. The agreement permits specified restructuring and noncash compensation addbacks. Even crediting the full modeled cash program expense and SBC in an annual proxy, C’s original ratio falls to **3.02× in P4** and **2.31× in P10**. The model had continued to increase debt. I now limit closing debt in C to the amount its next period’s operations can support at 3.25×, using forecast rates and the hybrid coupon. The facility matures in 2031. I use the same threshold thereafter as a refinancing-capacity judgment. Actual quarterly covenant calculations and future waiver terms are unavailable. C requires $134 million and $610 million of owner support in P3 and P4 under the run’s cash-flow convention. Earlier distributions could be retained to help meet those needs. A funding failure without a workable cure remains D. [Campbell Five-Year Credit Agreement, definitions and §5.08](https://www.sec.gov/Archives/edgar/data/16732/000119312524097732/d806817dex10.htm) · [FY27 Q1 Form 10-Q, revolving credit and maturity extension](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm)

**Outcomes and remaining economics.** A still turns on execution within established categories, while B requires profitable repeat in additional prepared-meal categories. C keeps a viable operating business after sustained placement and pricing erosion. D requires a distinct loss of financing and changes the common claim. The new company evidence supports keeping B in the set, but it does not measure the probability of profitable repeat. No event-probability rationale was disproved. The model already expenses SBC and includes route and working-capital investment. The reconstructed terminal formula uses NOPAT and return on **new** capital. With the corrections, `g/R` is **23.56%** in all three going concerns. P10 growth is 2.30%, 3.79% and 0.56% in A, B and C, respectively, against `g` of 2.25%. The P5 ratio-hold tests were rerun. The terminal treatment remains a one-year cash-flow calculation capitalized at `r − g`; it does not impose an exact perpetual debt-growth identity. [Campbell FY26 prepared remarks, Rao’s non-sauce performance](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027#page=6) · [Campbell FY27 Q1 Form 10-Q, segment results and debt](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm)

### Outside views

I completed the internal challenge before consulting outside estimates. I ranked the sources by what they could establish.

1. **Primary filings, credit agreement and issuer disclosures** control the financial facts, covenant and transaction terms. Management’s call provides its operating targets. The December 9 call’s **$100 million working-capital reduction target** is for FY27 and does not disclose a comparable December-to-December starting and ending balance. FY27 Q1 used $98 million across the four operating working-capital cash-flow lines, reflecting seasonal buildup. The target is relevant to A and B, but there is no supported $100 million adjustment to P1. [FY27 Q1 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm) · [December 9 earnings call, Todd Cunfer’s working-capital answer](https://www.fool.com/earnings/call-transcripts/2026/12/09/campbells-cpb-q1-2027-earnings-call-transcript/?source=iedfolrf0000001)
2. **Analyst-authored research** is most useful for testing operating judgments. Morningstar’s September 3 report highlights persistent competition, negative organic growth and FY26 adjusted operating margin around 12%, about five points below the pre-pandemic comparison. The report predates Q1 and its full valuation inputs are gated. December 10 targets attributed to Barclays, Wells Fargo and UBS run from $19 to $21 on a 12-month horizon. Their disclosed summaries lack comparable owner cash flows, dilution and discount rates. The underlying concern about snack execution is already captured in A and C. [Morningstar, September 3 Campbell company report](https://www.morningstar.com/company-reports/1498367-amid-intense-competition-campbells-ups-the-ante-on-efficiency-efforts-to-juice-brand-spending) · [TipRanks, December 10 named analyst actions and forecast horizon](https://www.tipranks.com/stocks/cpb/forecast)
3. **S&P Global data via Simply Wall St and Stock Analysis** is useful for dated forecast diagnostics and sourced historical comparisons. Their $297 million of trailing earnings reconciles exactly to **$398m FY26 basic common earnings + $93m Q1 FY27 − $194m Q1 FY26**. Research’s $308 million is parent-attributable income, using $403m, $99m and $194m. Stock Analysis’s 298.97 million shares are filed basic shares. Its $7.42 billion of standardized debt is above the $7.080 billion filed funded-debt measure. The $303 million of operating lease liabilities explain most of that difference if included, and the remaining vendor mapping is unpublished. The DCF keeps those leases in operations. [Simply Wall St, December 10 forecast and historical earnings](https://simplywall.st/stocks/us/food-beverage-tobacco/nasdaq-cpb/campbells/future) · [Stock Analysis, financial position and share statistics](https://stockanalysis.com/stocks/cpb/statistics/) · [Campbell FY26 10-K and FY27 Q1 10-Q, EPS and lease disclosures](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm) · [Campbell FY26 earnings statement, basic common earnings](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm)
4. **News, automated summaries and consumer valuation sites** offered leads on guidance and investor sentiment. I used the call and filings to check actionable claims. Opaque valuation outputs did not supply comparable horizon, cash-flow basis and rate inputs. [Kiplinger, December 9 analyst reaction](https://www.kiplinger.com/investing/stocks/stocks-stabilize-after-hawkish-fed-raises-interest-rates-stock-market-today) · [Lician, automated December 9 call summary and methodology note](https://lician.com/earnings/cpb/call/2026-12-09)

**Consensus rebasing.** The December 10 S&P series reports FY27–FY29 sales of approximately **$9,500m, $9,500m and $9,600m**, and earnings of **$504.2m, $563.7m and $585.4m**. I removed the elapsed part of each fiscal year and added the beginning of the next, using the FY26 recast sales seasonality and FY26 adjusted earnings seasonality for unobserved quarters. For P1 the primary anchor removes filed Q1 basic common earnings of $93 million, consistent with the vendor’s historical series. Removing issuer-adjusted Q1 common earnings of $138 million instead changes the diagnostic by $45 million. Forecast adjustment policies are undisclosed. Both EPS diagnostics divide the calendarized earnings by 305.971614 million shares. The result is approximate because the annual sales are rounded and the needed forecast quarters are not all disclosed. The probability-weighted model operating comparison conditions on the **95%** probability with going-concern schedules. Unconditional P1/P2 operating income is unavailable because D has a recovery schedule with no separate pre-filing income forecast. [Simply Wall St, December 10 S&P earnings and revenue series](https://simplywall.st/stocks/us/food-beverage-tobacco/nasdaq-cpb/campbells/future) · [Campbell December 9 segment recast](https://www.sec.gov/Archives/edgar/data/16732/000001673226000044/exhibit991segmentrecastfro.htm) · [FY27 Q1 results, earnings reconciliation](https://www.sec.gov/Archives/edgar/data/16732/000001673226000040/exhibit991-q12027.htm) · [FY26 Q2 results, adjusted earnings](https://www.thecampbellscompany.com/newsroom/press-releases/campbells-reports-second-quarter-fiscal-2026-results/) · [FY26 full-year results, adjusted common earnings](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm)

## Corrections and recheck

The corrections were applied in order **F1 → F2 → F3**. There were no reproduced arithmetic errors in the original four values. The revised schedules below start at the first changed period for each case. Sales, operating costs, EBIT and D&A remain as previously printed. Net investment includes the P4 buyout cash, while financing applies only to productive investment and, in C, is subject to the coverage ceiling. Amounts are USD millions.

| ID / P | Capex | Interest | Common NI | Net investment | Net borrowing | Owner cash | PV | Invested capital | Closing debt | Equity excluding redeemable minority |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A4 | 408 | 378 | 746 | 384 | 17 | 379 | 263 | 11,318 | 7,034 | 4,284 |
| A5 | 429 | 382 | 805 | 53 | 33 | 785 | 498 | 11,371 | 7,067 | 4,304 |
| A6 | 486 | 388 | 838 | 104 | 65 | 798 | 462 | 11,475 | 7,132 | 4,344 |
| A7 | 539 | 392 | 870 | 151 | 94 | 813 | 429 | 11,626 | 7,226 | 4,401 |
| A8 | 593 | 397 | 900 | 199 | 124 | 825 | 398 | 11,825 | 7,349 | 4,476 |
| A9 | 635 | 403 | 929 | 252 | 156 | 834 | 367 | 12,077 | 7,506 | 4,571 |
| A10 | 686 | 412 | 957 | 299 | 186 | 844 | 339 | 12,376 | 7,692 | 4,684 |
| B4 | 549 | 379 | 824 | 496 | 87 | 415 | 288 | 11,676 | 7,256 | 4,419 |
| B5 | 582 | 387 | 941 | 158 | 98 | 881 | 559 | 11,834 | 7,354 | 4,479 |
| B6 | 638 | 397 | 1,030 | 198 | 123 | 955 | 552 | 12,032 | 7,478 | 4,554 |
| B7 | 698 | 403 | 1,114 | 243 | 151 | 1,022 | 540 | 12,275 | 7,629 | 4,646 |
| B8 | 760 | 411 | 1,185 | 289 | 180 | 1,075 | 518 | 12,564 | 7,809 | 4,756 |
| B9 | 817 | 420 | 1,253 | 339 | 211 | 1,125 | 495 | 12,903 | 8,019 | 4,884 |
| B10 | 877 | 432 | 1,315 | 387 | 240 | 1,169 | 469 | 13,290 | 8,259 | 5,030 |
| C3 | 317 | 396 | 338 | −73 | −545 | −134 | −102 | 11,162 | 6,438 | 4,415 |
| C4 | 315 | 381 | 300 | 295 | −616 | −610 | −424 | 11,099 | 5,822 | 5,278 |
| C5 | 314 | 357 | 281 | −47 | −298 | 30 | 19 | 11,052 | 5,523 | 5,529 |
| C6 | 343 | 342 | 271 | −4 | −199 | 76 | 44 | 11,047 | 5,324 | 5,723 |
| C7 | 369 | 333 | 267 | 33 | −114 | 120 | 64 | 11,080 | 5,210 | 5,870 |
| C8 | 391 | 326 | 266 | 65 | −77 | 123 | 59 | 11,146 | 5,133 | 6,013 |
| C9 | 401 | 321 | 265 | 97 | −36 | 132 | 58 | 11,242 | 5,097 | 6,146 |
| C10 | 416 | 319 | 266 | 119 | 74 | 221 | 89 | 11,362 | 5,171 | 6,191 |

C3 still carries $309 million of redeemable minority. The minority balance is zero in the other rows shown. Line rounding explains apparent differences of $1 million. The independent script checked every balance and the terminal investment identity before rounding. [Independent recomputation](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261211T211304Z-ed0f/workings/03-refute-valuation.ps1) · [A revised schedule](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261211T211304Z-ed0f/workings/03-refute-A-schedule.csv) · [B revised schedule](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261211T211304Z-ed0f/workings/03-refute-B-schedule.csv) · [C revised schedule](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261211T211304Z-ed0f/workings/03-refute-C-schedule.csv)

| Revised terminal item, USD millions | A | B | C |
|---|---:|---:|---:|
| P11 NOPAT | 1,296.68 | 1,677.65 | 518.33 |
| P11 common net income | 978.30 | 1,342.34 | 274.18 |
| Net investment, `g / R × NOPAT` | 305.50 | 395.26 | 122.12 |
| Net borrowing, `L × net investment` | 189.87 | 245.65 | 75.90 |
| P11 owner cash | 862.67 | 1,192.73 | 227.95 |
| PV of P1–P10 cash | 4,324.61 | 5,001.80 | 617.52 |
| PV of terminal value | 4,746.75 | 6,562.88 | 1,254.30 |
| Excess assets | 3.00 | 3.00 | 3.00 |
| Unfloored and floored value per share | **$29.66** | **$37.81** | **$6.13** |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The 11% terminal return in A and B lacks evidence of a protected portfolio-wide incremental return beyond P10. [Campbell Rao’s disclosures](https://investor.thecampbellscompany.com/static-files/d565e3b2-e64e-4ed0-83ba-7f6005e51d6c#page=10) · [Damodaran industry benchmark](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/fundgrEB.html) | Confirmed, applied | **−$0.32** |
| F2 | Assumption | Borrowing against the $357m minority redemption treats a transfer of an existing consolidated equity claim as productive reinvestment. [Campbell Q1 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm) | Confirmed, applied | **−$0.23** |
| F3 | Assumption | C’s original borrowing path drops below the disclosed 3.25× interest-coverage test on the annual proxy even with modeled addbacks. [Campbell Credit Agreement, definitions and §5.08](https://www.sec.gov/Archives/edgar/data/16732/000119312524097732/d806817dex10.htm) | Confirmed, applied | **−$0.35** |
| F4 | Assumption | B could be merged into A if expansion only meant more sauce sales, but reported non-sauce growth supports a separate prepared-meal mechanism. [Campbell FY26 prepared remarks, Rao’s portfolio](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027#page=6) | Rejected | — |
| F5 | Outside discrepancy | Simply Wall St/S&P, a dated data aggregator, reports $297m of trailing earnings on the basic-common numerator, which reconciles to the primary filings alongside $308m of parent-attributable earnings. [Simply Wall St](https://simplywall.st/stocks/us/food-beverage-tobacco/nasdaq-cpb/campbells/future) · [Campbell FY27 Q1 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm) | Rejected | — |
| F6 | Outside discrepancy | Stock Analysis, a standardized-data aggregator, reports $7.42bn of debt and 298.97m basic shares, while filed funded borrowings and the run’s diluted convention establish the applicable model inputs. [Stock Analysis](https://stockanalysis.com/stocks/cpb/statistics/) · [Campbell Q1 balance sheet and Notes 9, 11–12](https://www.sec.gov/Archives/edgar/data/16732/000001673226000042/cpb-20261101.htm) | Rejected | — |
| F7 | Outside discrepancy | The CFO’s $100m working-capital target in a third-party transcript of primary issuer commentary lacks a dated balance bridge to the run’s P1. [Campbell December 9 call transcript, CFO Q&A](https://www.fool.com/earnings/call-transcripts/2026/12/09/campbells-cpb-q1-2027-earnings-call-transcript/?source=iedfolrf0000001) | Rejected | — |
| F8 | Outside discrepancy | Simply Wall St/S&P calendarized earnings differ from A, but the panels’ forecast addbacks and quarter allocation are insufficiently disclosed to support a DCF change. [Simply Wall St, December 10 forecasts](https://simplywall.st/stocks/us/food-beverage-tobacco/nasdaq-cpb/campbells/future) | Rejected | — |
| F9 | Outside discrepancy | December 10 sell-side targets relayed by TipRanks, a ratings aggregator, are 12-month targets whose published summaries omit the inputs needed to compare them with the owner-cash DCF. [TipRanks named December 10 actions](https://www.tipranks.com/stocks/cpb/forecast) | Rejected | — |

## Workings

These values compare the published model with the independent rebuild **before** corrections. The subsequent figures are in the final outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Core Stabilization | $30.31 | $30.31 |
| B — Premium Meal Expansion | $38.57 | $38.57 |
| C — Shelf Economics Erode | $8.07 | $8.07 |
| D — Forced Restructuring | $0.00, unfloored −$6.86 | $0.00, unfloored −$6.86 |

## Consensus

Revenue and net income are USD millions. EPS uses the run’s fixed diluted count. The probability-weighted model rows are conditional on the 95% covered by operating forecasts. [Calendar rebasing calculations](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261211T211304Z-ed0f/workings/03-refute-consensus.ps1)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | S&P consensus, rebased with filed basic-common Q1 anchor | 9,494.44 | 617.59 | $2.02 |
| P1 | S&P consensus, adjusted-common Q1 anchor diagnostic | 9,494.44 | 572.59 | $1.87 |
| P1 | Probability-weighted model, conditional on A–C | 9,499.07 | 548.80 | $1.79 |
| P1 | Most likely, A | 9,524.13 | 567.68 | $1.86 |
| P2 | S&P consensus, rebased | 9,594.85 | 576.63 | $1.88 |
| P2 | Probability-weighted model, conditional on A–C | 9,577.96 | 583.60 | $1.91 |
| P2 | Most likely, A | 9,625.61 | 620.39 | $2.03 |

## Gaps

Consensus less A, USD millions. Scale is the revenue difference multiplied by A’s modeled net margin. The issuer’s $45 million difference between actual Q1 basic-common and adjusted-common earnings is observable. The forecast panels do not disclose their item-by-item adjustment basis, so allocating the remaining amount entirely to operating margin would overstate what the comparison establishes.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +49.91 on the basic-common anchor, or +4.91 on the adjusted anchor | The anchor choice shifts the gap by $45.00. Forecast basis beyond that is not computable. | −1.77 | Not computable separately. Basis plus margin is +51.68 on the basic anchor, or +6.68 on the adjusted anchor. |
| P2 | −43.76 | Not computable. Forecast cash-program treatment, acquisition adjustments and the quarterly earnings profile are undisclosed. | −1.98 | Not computable separately. Basis plus margin is −41.77 before display rounding. |

## Sensitivities

The no-new-borrowing column sets discretionary borrowing to zero and retains the coverage-driven repayments in C. The pre-fade column holds the P5 EBIT margin, capex, D&A and working-capital ratios. With no qualifying moat premium in any going concern, `R` follows the tested `r` in the rate sensitivities.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $34.23 | $26.12 | $25.84 | $31.09 |
| B | $44.05 | $33.00 | $32.40 | $36.97 |
| C | $7.17 | $5.33 | $4.75 | $8.97 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Stabilization | 0.55 | $29.66 |
| B | Premium Meal Expansion | 0.20 | $37.81 |
| C | Shelf Economics Erode | 0.20 | $6.13 |
| D | Forced Restructuring | 0.05 | $0.00 |

**Weighted fair value: $25.10 per share.** The printed values sum to **25.1010** before rounding, and the probabilities sum to **1.00**. The JSON below was checked against the four printed rows.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.55 → 0.55 | $30.31 → $29.91 |
| F1 | B | 0.20 → 0.20 | $38.57 → $38.06 |
| F2 | A | 0.55 → 0.55 | $29.91 → $29.66 |
| F2 | B | 0.20 → 0.20 | $38.06 → $37.81 |
| F2 | C | 0.20 → 0.20 | $8.07 → $7.85 |
| F3 | C | 0.20 → 0.20 | $7.85 → $6.13 |

```json
[
  {"name": "Core Stabilization", "probability": 0.55, "fair_value": 29.66},
  {"name": "Premium Meal Expansion", "probability": 0.20, "fair_value": 37.81},
  {"name": "Shelf Economics Erode", "probability": 0.20, "fair_value": 6.13},
  {"name": "Forced Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```