# Nicolet Bankshares refutation

**The corrected probability-weighted fair value on December 4, 2026 is $128.36 per NYSE NIC common share, up from $127.44.** Three corrections changed the going-concern values. The largest removes finite acquisition accounting from perpetual earnings. The evidence supported keeping all four outcomes and their probabilities.

## Findings

I rebuilt the September balance sheet, forecast cash flows, terminal values and resolution waterfall from the filings and stated drivers before opening outside estimates. The independent PowerShell calculation reproduced all four original values to the cent. It also reproduced D’s unfloored value of −$10.31 per share. The discount factors use repeated decimal multiplication, with a check that $100 discounted two years at 10% is $82.64. [Independent recomputation](<C:/Users/Dylan/projects/company-reports/NIC/NIC-20261204T205447Z-1d36/workings/03-refute-recompute.ps1>)

**F1. Debit interchange.** The prior model applied the arithmetic midpoint of $0.40 and $0.23 to the 338-day FY2027 portion of period 1. Under the model’s July 1 compliance assumption, December 4 is the 157th covered day. The calculation now applies the $0.17 reduction for 157 of 338 days. Nicolet was already above the statutory $10 billion threshold at September 30. The rule tests prior calendar year-end assets, so the model still assumes that Nicolet finishes 2026 above the threshold. [Federal Reserve, Regulation II §235.5(a)(1) and (3)](https://www.federalreserve.gov/frrs/regulations/section-2355-exemptions.htm), [Nicolet Q3 10-Q, consolidated balance sheet](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)

**F2. Period 1 timing.** The prior forecast used December 4 balances in the average for interest earned and paid during the FY2027 portion of period 1. It also used full-year run rates for capital spending, premises depreciation and the off-balance-sheet provision, and entered $69.00 million of Q4 earnings in the opening bridge. The modeled quarter’s components produce $67.68 million. I used December 31 starting exposures for the FY2027 interest calculation, prorated the Q4 components and rolled the December 4 balance sheet from the same Q4 earnings estimate. The estimate uses $177.17 million in revenue, $87.74 million in expenses, a $3.33 million provision and a 21.4% effective tax rate. The $0.36 dividend payable December 15 was already allocated to December 1 holders. The December 4 cash and equity figures remain estimates because Nicolet had yet to file the quarter. [Nicolet Q3 10-Q, consolidated statements and MD&A](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), [Nicolet October 20 earnings release, core reconciliation and dividend announcement](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm)

**F3. Terminal acquisition accounting.** Period 10 contains $2.09 million, $17.18 million and $2.09 million of acquired deposit and customer intangible amortization in A, B and C, respectively. B also contains $1.00 million of purchased-loan accretion. The prior terminal calculation perpetuated those lines. Nicolet’s September filing schedules the runoff of $121.23 million in finite-lived intangibles, and the filed deal presentation models acquisition marks and amortization over finite lives. I removed those flows from the terminal starting margin. The explicit periods still charge deal consideration and integration costs and record the marks and amortization while they run. The terminal forecast continues to pay for people, systems, physical assets and regulatory capital through its operating costs and reinvestment. The tax basis of B’s hypothetical future transactions is undetermined, so the rebuild assigns them no separate terminal tax shield. [Nicolet Q3 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), [Nicolet–MidWestOne filed merger presentation, slide 16](https://www.sec.gov/Archives/edgar/data/1174850/000117485025000056/exhibit992nicmofgmergerp.htm)

**F4–F5. Constants and outcomes.** The latest official Treasury row I could verify was December 3 at 5.08%. Damodaran’s December 1 trailing-12-month adjusted-payout premium was 4.62%. The exact sum is `0.0970`. The diluted share proxy is 21,397,385, calculated as 20,789,055 basic shares on October 29 plus the 608,330-share third-quarter difference between diluted and basic weighted-average shares. Nicolet did not disclose an exact December 4 diluted count. I found no later issuer disclosure by the December 4 cutoff confirming a debt redemption or another event that would change the outcomes. A and B depend on distinct paths for future deals. C requires persistent erosion of operating deposit relationships and D requires losses and withdrawals severe enough to force a resolution. Nicolet’s 29% uninsured deposit share and 11.3% holding-company CET1 support treating D as a tail. The FDIC’s First Republic review documents the mechanism, but public data do not calibrate NIC’s 5% probability. The 5% remains a judgment. An outright sale of Nicolet lacked a disclosed proposal, and the latest wealth fees of $12.56 million were 7.2% of quarterly net revenue, insufficient evidence for a separate wealth-led outcome. [Treasury December 3 par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve), [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Nicolet Q3 10-Q, cover, Notes 3 and 8, and MD&A capital and deposits](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), [FDIC, First Republic supervision review, pp. 7, 10–12 and 19–20](https://archive.fdic.gov/view/fdic/14605/fdic_14605_DS1.pdf)

**F6–F7. Moat, margin and financing.** Moving linked payroll, payments and account controls imposes switching costs on existing business customers. At September 30, $2.82 billion, about 22% of deposits, was noninterest-bearing. The third-quarter cost of interest-bearing core deposits was 2.19% versus 4.15% for brokered deposits. Reciprocal balances are included in core deposits, and the Denver sale shows that deposits can migrate. The advantage is therefore conditional on retention. I kept the 12.50% return on new capital in A and B, where the deposit funding benefit supports the primary banking business, and 9.70% in C, where it erodes. HBT’s reported 13.24%–14.60% ROE is a benchmark for plausibility. Incremental returns on capital are unobserved. Independently of the moat test, P5-to-P10 incremental net income per added revenue dollar is about 33¢ in A, 32¢ in B and 14¢ in C. B requires purchase spending to deliver that growth, and its two acquisition years require $540.78 million and $654.34 million of owner funding under the constant-share convention. [Nicolet Q3 10-Q, MD&A Tables 2 and 10 and Note 2](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), [HBT 2025 10-K, MD&A performance ratios](https://www.sec.gov/Archives/edgar/data/775215/000077521526000025/hbt-20251231.htm)

The filed $92.75 million subordinated note balance, 6.12% quarter-end cost and 2031 contractual maturity reproduce. Nicolet stated its intent to redeem at the next available date. The public record did not confirm completion or replacement terms, so I retained the model’s refinancing convention. Opening `L` is 3.9858358%, and excess assets are $0 given the bank’s liquidity use and the $43 million of parent cash. The rebuild nets deposits against the assets they fund, keeps SBC in expense, charges interest on opening financing debt and reconciles net investment, new debt and equity in every forecast year. D’s resolution waterfall still leaves a $291.34 million deficit before the common equity floor. [Nicolet Q3 10-Q, balance sheet, Note 8 and MD&A liquidity and capital tables](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)

**F8. Run rate, cycle and fade.** A and B’s $707.63 million period-1 revenue is 1.4% above annualized Q3 net revenue of $697.72 million. Their $265.58 million net income is between the annualized Q3 GAAP and company-defined core rates of $254.91 million and $271.16 million. Nicolet reported that conversion was complete and issued no numerical FY2027 guidance in the release. C’s earlier deposit repricing and funding pressure bring its period-1 net income to $239.63 million. A and B’s period-3 cycle takes net revenue down 6.9% from period 2 and reduces pretax margin from 44.7% to 32.8%. C also bears its structural funding loss. Corrected P5/P10 revenue against the research sizes is $788.52m/$947.44m against $800m/$950m in A, $951.63m/$1,358.21m against $950m/$1,350m in B, and $573.89m/$651.65m against $560m/$620m in C. The largest gap is 5.1%. The fade test holds margin, capex, D&A and working-capital ratios at period 5 after that year. Terminal reinvestment independently reproduces at `g / R × NOPAT`, or 24.00% of NOPAT for A and B and 30.93% for C. [Nicolet October 20 earnings release, operating highlights and GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm), [Research outcome sizes](<C:/Users/Dylan/projects/company-reports/NIC/NIC-20261204T205447Z-1d36/workings/01-research-outcomes.md>)

## Corrections and revised schedules

The December 4 bridge now carries estimated cash of $603.60 million and estimated equity of $2,266.09 million after the dividend adjustment. Period 1 uses 27/92 of the modeled fourth quarter and 338/365 of FY2027. Dollar amounts in the schedules are USD millions.

| Corrected period 1 | A and B | C |
|---|---:|---:|
| Net interest income | 577.14 | 549.14 |
| Noninterest income | 130.49 | 127.77 |
| Noninterest expense, including SBC | 351.83 | 352.48 |
| Provision | 18.15 | 19.81 |
| Tax | 72.05 | 64.99 |
| Net income | 265.58 | 239.63 |
| D&A | 37.37 | 37.19 |
| Capex | 18.97 | 18.73 |
| Working-capital investment | 5.55 | 2.67 |
| Other reinvestment | 22.78 | 22.65 |
| Net borrowing | 0.40 | 0.27 |
| Owner cash flow | 256.04 | 233.04 |
| Ending assets and ending liabilities plus equity | 15,772.94 | 15,424.00 |

Each outcome column below shows net revenue / net income / owner cash flow. The detailed annual asset and liability rolls are in the [recomputed schedules](<C:/Users/Dylan/projects/company-reports/NIC/NIC-20261204T205447Z-1d36/workings/03-refute-recompute.txt>).

| Period | A | B | C |
|---|---:|---:|---:|
| 1 | 707.63 / 265.58 / 256.04 | 707.63 / 265.58 / 256.04 | 676.91 / 239.63 / 233.04 |
| 2 | 725.57 / 253.59 / 202.35 | 725.57 / 253.59 / 202.35 | 637.78 / 182.23 / 191.89 |
| 3 | 675.57 / 174.18 / 170.65 | 675.57 / 174.18 / 170.65 | 525.09 / 73.82 / 110.84 |
| 4 | 730.89 / 257.22 / 225.36 | 805.48 / 249.74 / −540.78 | 543.41 / 124.24 / 117.99 |
| 5 | 788.52 / 304.91 / 249.36 | 951.63 / 351.20 / 298.30 | 573.89 / 153.79 / 136.78 |
| 6 | 824.98 / 313.86 / 259.12 | 990.55 / 360.10 / 312.54 | 591.87 / 154.60 / 130.46 |
| 7 | 856.89 / 324.53 / 263.94 | 1,120.23 / 361.30 / −654.34 | 604.39 / 155.46 / 119.91 |
| 8 | 887.23 / 335.04 / 278.82 | 1,268.07 / 436.98 / 382.98 | 617.85 / 157.55 / 122.02 |
| 9 | 917.70 / 346.17 / 292.33 | 1,313.11 / 460.03 / 410.31 | 633.40 / 161.08 / 123.57 |
| 10 | 947.44 / 356.78 / 303.00 | 1,358.21 / 480.91 / 408.68 | 651.65 / 164.91 / 120.43 |

| Corrected terminal schedule | A | B | C |
|---|---:|---:|---:|
| Recurring pretax margin | 48.62% | 46.74% | 32.85% |
| P11 net revenue | 975.86 | 1,397.92 | 671.20 |
| P11 NOPAT | 374.48 | 517.08 | 176.32 |
| P11 net income | 369.21 | 508.42 | 171.58 |
| P11 net investment | 89.87 | 124.10 | 54.53 |
| P11 net borrowing | 3.58 | 4.95 | 2.17 |
| P11 owner cash flow | 282.92 | 389.26 | 119.23 |
| Terminal value at end of P10 | 4,222.66 | 5,809.91 | 1,779.50 |
| PV of terminal value | 1,673.09 | 2,301.99 | 705.07 |
| PV of explicit cash flows | 1,510.19 | 705.13 | 920.61 |

## Outside views and consensus basis

All sources were retrieved December 4, 2026. I ranked the sources by the transparency of their underlying evidence and by what each could establish.

1. **Primary filings.** Nicolet’s reported Q3 figures are $142.23 million of net interest income, $32.20 million of noninterest income and $63.73 million of GAAP net income. The derived bank net revenue is $174.43 million. Trailing net revenue and net income independently bridge to $591.02 million and $176.15 million. The issuer’s Q3 core earnings adjustment is $4.06 million after tax. It establishes a historical difference in basis. Public analyst forecasts do not disclose the corresponding forward adjustments. [Nicolet Q3 10-Q, income statement and MD&A GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), [Nicolet 2025 annual report, Item 8](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000087/arsfilingcombined2025.pdf)
2. **Original transaction and credit research.** KBW’s December 2025 proxy analysis valued the combined company at $116.34–$168.14 per share. It used a projected merger share base, a March 2026 through December 2030 dividend-capacity forecast, a 9% tangible common equity requirement, a terminal multiple of 11–15 times 2031 earnings and discount rates of 10–14%. The exact diluted denominator for that range is unavailable. Those methods and dates account for why the range cannot be translated into this run’s December 2026 owner cash flows over ten years at 9.70%. KBRA’s October 5 BBB+ senior holding-company rating and Stable outlook document funding strengths and explicitly identify capital, funding and credit downside. The rating gives no equity forecast or default probability on the modeled horizon. [Joint proxy, KBW analysis, pp. 69–70](https://www.sec.gov/Archives/edgar/data/1412665/000110465925122900/tm2533807-1_defm14a.htm), [KBRA October 5 ratings release, rationale and rating sensitivities](https://www.kbra.com/publications/jqLrrBQr/kbra-upgrades-ratings-for-nicolet-bankshares-inc?format=web)
3. **Sell-side views reported by aggregators.** Stock Analysis shows October post-earnings targets of $190–$200 and a one-year mean target of $195.20. The individual reports’ cash flows, share counts and discount rates were unavailable. Those forward price targets have a different horizon and undisclosed valuation bases. I found no new primary evidence of a causal outcome that the four scenarios omitted. [Stock Analysis, Stock Price Forecast, Latest Forecasts and Data Sources](https://stockanalysis.com/stocks/nic/forecast/), [Stephens research directory](https://www.stephens.com/institutional-equities-and-research/research/reports?company=nicolet-bankshares)
4. **Consensus aggregators.** I used Tenet’s December 3 net-revenue and Street EPS snapshot. Its historical revenue basis matches the issuer’s net interest plus noninterest income definition. Its forecast net income divided by forecast EPS implies only 15.37–15.42 million shares, below even the latest filed basic share count. The pairing cannot establish a forward GAAP numerator or a common diluted denominator. I show Street EPS on the run dates and the income it implies **if** calculated over the model’s 21.397385 million shares. I separately rebased MarketScreener’s disclosed net-income series and divided by the model share count. Its Q3 “Net sales” of $142.2 million matches the filed net interest component, which leaves comparable consensus revenue from that source unavailable. [Tenet, December-quarter and annual consensus tables](https://tenetinvesting.com/stock/NIC/analyst), [MarketScreener, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/NICOLET-BANKSHARES-INC-26704241/finances/), [Nicolet Q3 10-Q, cover and income statement](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)
5. **Retail summaries.** SweetValueLab’s $232.6 million Q3 revenue equals gross interest income rounded. On the filed net-revenue definition, Q3 revenue is $174.43 million and the GAAP net margin is 36.5%, versus 27.4% when gross interest income is the denominator. The summary’s trailing net income of $176.1 million rounds to the filed bridge. [SweetValueLab, company overview](https://sweetvaluelab.com/stocks/nic), [Nicolet Q3 10-Q, income statement](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)

For Tenet, P1 uses 27/92 of December 2026 quarter revenue and EPS of $176.7 million and $3.27, plus 338/365 of FY2027’s $718.3 million and $13.71. P2 uses 27/365 of FY2027 plus 339/366 of FY2028’s $743.1 million and $14.49. MarketScreener supplies Q4 net income of $69.42 million and $74.29 million for 2026 and 2027 and annual net income of $287.3 million and $292.8 million for 2027 and 2028. I used the disclosed quarter for each December stub and prorated the remaining 2028 year. No discounting applies to these operating diagnostics. [Consensus calculation](<C:/Users/Dylan/projects/company-reports/NIC/NIC-20261204T205447Z-1d36/workings/03-refute-consensus.ps1>)

Tenet’s scale component uses the revenue difference times A’s net margin. The remaining $23.08 million in P1 and $49.75 million in P2 could include both basis and margin effects. Nicolet’s filed reconciliation identifies historical adjustments, but the public estimates do not provide forward amounts or credit provisions on a comparable basis. A quarterly consensus panel also cannot establish the probability of the through-cycle downturn in A or of the distinct erosion and resolution paths. The source comparison yielded no further valuation corrections.

## Findings table

Applied effects use unrounded values at each sequential correction.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Period 1 used 169 covered days instead of 157 under the July 1 compliance timing in Regulation II §235.5. | Confirmed, applied | +$0.0091 |
| F2 | Calculation error | The period-1 bridge mixed opening dates, omitted Q4 proration for several flows and used earnings inconsistent with its own Q4 components, tested against Nicolet’s Q3 10-Q and October release. | Confirmed, applied | −$0.0257 |
| F3 | Assumption | The perpetual margin carried finite acquisition amortization and accretion despite Nicolet’s Note 7 and the filed acquisition schedules. | Confirmed, applied | +$0.9347 |
| F4 | Assumption | The cited Treasury and Damodaran rates and Nicolet’s filed share inputs reproduce the discount rate and diluted share proxy. | Rejected | — |
| F5 | Assumption | The issuer disclosures and FDIC resolution evidence support distinct outcome mechanisms and provide no basis for a probability change. | Rejected | — |
| F6 | Assumption | Nicolet’s deposit economics and HBT’s filed returns support retaining the customer-captivity moat and return benchmark where the funding benefit persists. | Rejected | — |
| F7 | Assumption | Nicolet’s Q3 debt, liquidity and capital disclosures provide no supported replacement for the operating funding, refinancing or excess-assets assumptions. | Rejected | — |
| F8 | Assumption | The issuer run rate, research size comparison and independent rebuild do not support another revenue, fade or reinvestment correction. | Rejected | — |
| F9 | Outside discrepancy | KBW’s filed adviser range uses a different date, capital retention basis, share base, horizon and terminal method. | Rejected | — |
| F10 | Outside discrepancy | Stock Analysis, an aggregator, reports higher one-year sell-side targets with no public inputs to convert them to dated owner cash flows. | Rejected | — |
| F11 | Outside discrepancy | Tenet and MarketScreener, estimate aggregators, show higher rebased earnings with differing share, adjustment and revenue definitions and no primary forecast bridge that supports changing the model. | Rejected | — |
| F12 | Outside discrepancy | SweetValueLab, a retail summary, uses gross interest income as revenue, while Nicolet’s filings support net revenue for this comparison. | Rejected | — |

## Workings

The first recomputation uses the original drivers and conventions. The corrected column is the independent rerun after F1–F3.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $148.43 | $148.43 before corrections → $148.77 |
| B | $137.80 | $137.80 before corrections → $140.54 |
| C | $75.67 | $75.67 before corrections → $75.98 |
| D | $0.00 | $0.00, unfloored −$10.31 |

## Consensus

Revenue and income are USD millions. NC means not computable on the stated basis. D is a recovery waterfall with no period-1 or period-2 income statement. The 95% contribution rows use the original probabilities. The conditional rows express the weighted operating forecast given a going concern.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Tenet, rebased Street EPS and implied income | 717.02 | 292.19 | 13.66 |
| 1 | MarketScreener, rebased income and derived EPS | NC | 285.87 | 13.36 |
| 1 | Model A, most likely | 707.63 | 265.58 | 12.41 |
| 1 | Model weighted, A–C contribution | 667.64 | 248.41 | 11.61 |
| 1 | Model weighted, conditional on going concern | 702.78 | 261.49 | 12.22 |
| 1 | Model weighted, all four outcomes | NC | NC | NC |
| 2 | Tenet, rebased Street EPS and implied income | 741.42 | 308.88 | 14.44 |
| 2 | MarketScreener, rebased income and derived EPS | NC | 293.00 | 13.69 |
| 2 | Model A, most likely | 725.57 | 253.59 | 11.85 |
| 2 | Model weighted, A–C contribution | 676.13 | 230.21 | 10.76 |
| 2 | Model weighted, conditional on going concern | 711.71 | 242.32 | 11.32 |
| 2 | Model weighted, all four outcomes | NC | NC | NC |

## Gaps

Consensus less A, USD millions. MarketScreener lacks comparable total net revenue for the scale calculation. Both sources lack the forward accounting reconciliation needed to isolate basis and margin.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1, Tenet EPS-implied | +26.61 | NC | +3.53 | NC, basis plus margin is +23.08 |
| 2, Tenet EPS-implied | +55.28 | NC | +5.54 | NC, basis plus margin is +49.75 |
| 1, MarketScreener income | +20.29 | NC | NC | NC |
| 2, MarketScreener income | +39.41 | NC | NC | NC |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $174.67 | $129.57 | $147.93 | $151.82 |
| B | $173.22 | $116.91 | $139.90 | $148.26 |
| C | $85.02 | $68.69 | $75.43 | $78.80 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Regional Compounder | 0.55 | $148.77 |
| B | Repeat Acquirer | 0.25 | $140.54 |
| C | Franchise Erosion | 0.15 | $75.98 |
| D | Forced Resolution | 0.05 | $0.00 |

**Weighted fair value $128.36 per share.** Probabilities sum to 1.00 in 0.05 increments. The printed entries give $128.3555 before rounding. Weighting the unrounded model outputs gives $128.3538. The published figure follows the required printed-table convention. The final check reran all outcomes, parsed the JSON and verified its fields and values against the table. [Final validation](<C:/Users/Dylan/projects/company-reports/NIC/NIC-20261204T205447Z-1d36/workings/03-refute-final-check.ps1>)

## Change log

F1 increased B’s unrounded value by $0.00959. Both values print as $137.80.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| F1 | A | 0.55 → 0.55 | $148.43 → $148.44 |
| F1 | B | 0.25 → 0.25 | $137.80 → $137.80 |
| F1 | C | 0.15 → 0.15 | $75.67 → $75.68 |
| F2 | A | 0.55 → 0.55 | $148.44 → $148.41 |
| F2 | B | 0.25 → 0.25 | $137.80 → $137.78 |
| F2 | C | 0.15 → 0.15 | $75.68 → $75.65 |
| F3 | A | 0.55 → 0.55 | $148.41 → $148.77 |
| F3 | B | 0.25 → 0.25 | $137.78 → $140.54 |
| F3 | C | 0.15 → 0.15 | $75.65 → $75.98 |

```json
[
  {"name": "Regional Compounder", "probability": 0.55, "fair_value": 148.77},
  {"name": "Repeat Acquirer", "probability": 0.25, "fair_value": 140.54},
  {"name": "Franchise Erosion", "probability": 0.15, "fair_value": 75.98},
  {"name": "Forced Resolution", "probability": 0.05, "fair_value": 0.00}
]
```