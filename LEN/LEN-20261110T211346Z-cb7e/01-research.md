# Lennar Corporation (NYSE: LEN) — Research stage

## Research conclusion

Lennar is a large, cyclical U.S. homebuilder with profitable captive mortgage/title operations, but the current evidence does not support a broad, company-wide moat against the other national builders. Its defensible advantages are narrower: purchasing and construction scale relative to small builders, contractual control of specific homesites, and funding access unavailable to private/local competitors. None is clearly structural against D.R. Horton, PulteGroup, NVR, or KB Home.

The operating baseline has weakened materially:

- TTM revenue is $31.973 billion and attributable net income is $1.308 billion.
- Homebuilding gross margin fell from 27.5% in FY2022 to 17.7% in FY2025 and 15.5% in 9M FY2026.
- TTM homebuilding operating earnings per delivery declined to about $25,627 from $36,512 in FY2025.
- The stated asset-light transition did not eliminate reinvestment: real-estate deposits reached $7.327 billion, and TTM working-capital investment was $1.149 billion.
- Unnormalized TTM owner cash flow was $670.7 million after $497.5 million of net conventional borrowing. SBC remains an expense and was not added back.
- Cash returns to shareholders have continued while operating cash flow weakened and debt rose. This does not establish that the repurchases destroyed value, but it makes funding and capital-allocation discipline a decisive future question.

No valuation outcomes, probabilities, market quote, analyst estimates, ratings, or price targets were used.

## Valuation date and security

**Valuation date:** November 10, 2026, from PowerShell `Get-Date` at **2026-11-10 15:29:25 -06:00**, America/Chicago.

**Security:** Lennar Corporation, a Delaware corporation. The ticker **LEN** identifies its **Class A common stock, $0.10 par value, listed on the New York Stock Exchange**. Lennar also has NYSE-listed Class B stock under **LEN.B**. Class A carries one vote per share and Class B ten votes; both classes enter the reported common EPS denominator. The later per-share valuation should therefore use all economic common shares but be reported for the LEN Class A security. [SEC, Lennar Q3 FY2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

**Shares for valuation:** 237.900 million, comprising 207.876 million Class A and 30.024 million Class B shares outstanding on August 31, 2026—the latest point count disclosed. The three-month basic and diluted weighted-average count was identical at 237.756 million; nine-month basic and diluted were identical at 240.990 million. Nonvested restricted shares are participating securities, and the filing shows no incremental option/award dilution. Using the latest point count is therefore the best-supported valuation-date estimate, subject to repurchases or issuances after August 31. This is a sourced count plus a judgment about its use. [Q3 FY2026 10-Q, cover and Note 8, EPS](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

## Evidence and calculation conventions

- **Sourced fact (F):** reported directly by a filing or government release.
- **Derived amount (D):** arithmetic from cited filing inputs.
- **Judgment (J):** explicitly labeled analytical choice.
- Dollar amounts are millions unless stated otherwise.
- TTM equals FY2025 plus 9M FY2026 minus 9M FY2025.
- Positive working capital means investment/use of cash.
- Owner cash flow follows the required bridge: attributable net income + D&A − capex − working-capital investment − other identified reinvestment + net borrowing. SBC is not added back.
- Conventional net borrowing excludes land-option and consolidated-inventory liabilities because the related inventory/deposit investment is already captured in working capital; adding both would double count the financing.
- All calculations are reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261110T211346Z-cb7e/workings/01-research-baseline.ps1). The script first verified decimal arithmetic with `1.2 + 3.4 = 4.6`.

## Baseline financial inputs

### TTM bridge

| Line | FY2025 | 9M FY2026 | 9M FY2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $34,186.934 | $22,605.467 | $24,819.325 | **$31,973.076** |
| Net income attributable to Lennar | 2,078.179 | 818.031 | 1,587.942 | **1,308.268** |
| D&A | 134.310 | 104.610 | 99.326 | **139.594** |
| Capital expenditures | 188.629 | 40.829 | 103.424 | **126.034** |
| Working-capital investment | 2,386.910 | 2,282.956 | 3,521.155 | **1,148.711** |
| SBC expense, memorandum only | 163.494 | 117.907 | 138.363 | **143.038** |
| Net conventional borrowing | 1,711.492 | 10.286 | 1,224.230 | **497.548** |

All inputs are sourced facts; TTM amounts are derived. Revenue, net income and cash-flow inputs come from the FY2025 statements and the latest interim statements. [FY2025 Form 10-K, consolidated statements, pp. 47–53](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 Form 10-Q, pp. 3–7](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

The TTM working-capital investment reconciles as follows:

| Cash-flow-statement component | TTM cash inflow/(outflow) | TTM investment |
|---|---:|---:|
| Receivables | $410.222 | $(410.222) |
| Inventories | (574.739) | 574.739 |
| Land-option deposits and pre-acquisition costs | (1,096.213) | 1,096.213 |
| Other assets | (79.648) | 79.648 |
| Loans held for sale | 275.606 | (275.606) |
| Accounts payable and other liabilities | (83.939) | 83.939 |
| **Total** | **$(1,148.711)** | **$1,148.711** |

The $1.096 billion TTM use for land-option deposits is the clearest evidence that the land-light model remains reinvestment-intensive. Q3’s filing says the 9M FY2026 deposit increase included option-maintenance fees paid to land banks. [Q3 FY2026 10-Q, cash-flow statement and MD&A “Operating Cash Flow Activities,” pp. 6 and 41](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Owner-cash bridge

| Component | TTM amount |
|---|---:|
| Net income attributable to Lennar | $1,308.268 |
| Plus D&A | 139.594 |
| Less capex | (126.034) |
| Less working-capital investment | (1,148.711) |
| Other separately identified reinvestment | — |
| Plus net conventional borrowing | 497.548 |
| **Unnormalized owner cash flow** | **$670.665** |

This is a derived, deliberately unnormalized amount. The “other reinvestment” line is zero because land purchases, deposits, loans held for sale and other operating-asset changes are already in working capital. The Rausch acquisition is an acquisition/capital-allocation item rather than recurring organic reinvestment. One-offs remain embedded in net income and are listed below.

### Five-year history

| FY | Revenue | Attributable net income | Net margin | Home gross margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $27,130.676 | $4,430.111 | 16.33% | 26.8% | 0.32% | 0.24% | 6.09% | 0.50% |
| 2022 | 33,671.010 | 4,614.125 | 13.70% | 27.5% | 0.26% | 0.17% | 6.89% | 0.55% |
| 2023 | 34,233.366 | 3,938.511 | 11.50% | 23.3% | 0.32% | 0.29% | (1.67)% | 0.47% |
| 2024 | 35,441.452 | 3,932.533 | 11.10% | 22.3% | 0.33% | 0.48% | 5.64% | 0.50% |
| 2025 | 34,186.934 | 2,078.179 | 6.08% | 17.7% | 0.39% | 0.55% | 6.98% | 0.48% |

Reported amounts are facts; ratios are derived. Sources: [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [FY2023 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm), [FY2022 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm), and [FY2021 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828022001450/len-20211130.htm), consolidated statements and cash-flow statements.

The history spans a strong 2021–22 housing market and the subsequent affordability/incentive contraction. Revenue remained near $34 billion, but home gross margin and net margin contracted sharply. Capex is small relative to revenue because land and home inventory investment is working capital, not property/equipment capex.

### Segment history

| Segment | FY2021 revenue / operating earnings | FY2022 | FY2023 | FY2024 | FY2025 |
|---|---:|---:|---:|---:|---:|
| Homebuilding | $25,545 / $5,032 | $31,951 / $6,777 | $32,661 / $5,528 | $33,906 / $5,342 | $32,267 / $3,015 |
| Financial Services | 899 / 490 | 810 / 382 | 977 / 507 | 1,109 / 574 | 1,198 / 610 |
| Multifamily | 665 / 22 | 866 / 70 | 573 / (51) | 412 / 43 | 681 / (75) |
| Lennar Other | 21 / 733 | 44 / (736) | 22 / (211) | 14 / (47) | 41 / (19) |

These are sourced facts, rounded from filing tables. Lennar Other’s revenue margin is not economically meaningful because investment gains and losses enter earnings without corresponding segment revenue. [FY2025 10-K, segment Note 2](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [FY2023 10-K, segment Note 2](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm)

For 9M FY2026, Lennar delivered 58,222 homes at approximately $372,000 each versus 59,549 at $393,000 in the prior period. Home gross margin was 15.5% versus 18.0%, and Homebuilding operating earnings were $1.364 billion versus $2.297 billion. Regional gross margins were 19.5% East, 15.0% Central, 17.2% South Central, and 12.4% West. These are facts from the current filing. [Q3 FY2026 10-Q, MD&A Homebuilding results](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Current company guidance

For Q4 FY2026, management guided to:

- 19,500–20,500 new orders;
- 22,000–23,000 deliveries;
- $370,000–$380,000 average selling price;
- 15.5%–16.0% home gross margin;
- 8.7%–9.0% Homebuilding SG&A/revenue;
- $90–$95 million Financial Services operating earnings; and
- 80,000–81,000 full-year deliveries, reduced from the prior 82,000–83,000 range.

These are management-provided facts, not forecast assumptions adopted here. [Lennar, “Third Quarter 2026 Results,” guidance table](https://www.sec.gov/Archives/edgar/data/920760/000162828026062287/ex991-2026831x8kq3.htm)

## Non-recurring and unusual items

Amounts below are pre-tax unless stated otherwise.

### Items inside TTM earnings

| Item | FY2025 | 9M FY2026 | 9M FY2025 | TTM amount in earnings | Treatment for later work |
|---|---:|---:|---:|---:|---|
| Technology-investment mark-to-market gain/(loss) | $130.166 | $(61.749) | $7.280 | **$61.137 gain** | Clearly volatile; normalize separately |
| Millrose exchange loss | (156.076) | — | — | **$(156.076)** | One-time; FY2025 filing says loss was not tax-deductible |
| Technology-investment write-off | (33.000) | — | — | **$(33.000)** | Q4 FY2025 one-time write-off |
| Financial Services litigation accrual reversal | — | 39.200 | — | **$39.200 benefit** | One-time; item-specific tax effect not disclosed |
| Home, land, deposit and pre-acquisition valuation losses | (213.177) | (219.716) | (136.177) | **$(296.716)** | Cyclical, not automatically wholly excluded |

Reported period figures are facts and TTM amounts are derived. Homebuilding valuation losses recur across the cycle and reflect real economic capital loss, so calling all of them “non-recurring” would overstate normalized profit. The later model should separate an ordinary-cycle allowance from truly exceptional losses rather than add back the entire $296.7 million. [FY2025 10-K, Notes 3, 4 and Lennar Other investment discussion](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 10-Q, Notes 3, 4 and MD&A](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Historical unusual items

| FY | Identified items |
|---|---|
| 2021 | $510.802 technology-investment mark-to-market gain; $158.069 solar-business sale gain; $25.696 valuation adjustments/write-offs, including $11.849 of community impairment. |
| 2022 | $655.094 technology-investment mark-to-market loss; $51.7 home impairment; $47.9 deposit write-offs; $35.5 Financial Services litigation accrual. |
| 2023 | $50.162 technology-investment mark-to-market loss; $65.0 nonpublic technology-investment write-off; $36.8 Homebuilding JV impairment; $84.296 home, land and deposit valuation losses. |
| 2024 | $179 million Multifamily sale gain and $90 million investment write-down; $46.5 technology-investment sale gain; $25.2 mark-to-market gain; $53.255 home, land and deposit valuation losses. |
| 2025 | $130.166 technology mark-to-market gain; $156.076 Millrose exchange loss; $33.0 technology write-off; $213.177 home, land and deposit valuation losses; $10.717 Financial Services loan valuation loss; $10.716 Multifamily investment impairment. |

Sources: the annual filings’ segment MD&A, cash-flow reconciliation, inventory notes and investment notes: [FY2025](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm), [FY2022](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm), and [FY2021](https://www.sec.gov/Archives/edgar/data/920760/000162828022001450/len-20211130.htm).

## Balance sheet and excess assets

### Cash

At August 31, 2026, unrestricted cash was:

| Segment | Cash |
|---|---:|
| Homebuilding | $1,150.115 |
| Financial Services | 225.506 |
| Multifamily | 23.527 |
| Lennar Other | 27.303 |
| **Total unrestricted** | **$1,426.451** |
| Restricted cash, excluded | **$72.439** |

**Minimum operating cash: $1.200 billion (J).** This equals about 3.8% of TTM revenue, is below each recent fiscal-year-end unrestricted balance, and leaves only a modest buffer for the seasonal construction and mortgage-funding cycle. Fiscal-year-end unrestricted cash was approximately $2.922 billion in 2021, $4.779 billion in 2022, $6.474 billion in 2023, $4.910 billion in 2024 and $3.756 billion in 2025.

**Derived excess cash: $226.451 million.** This is fragile: $575.4 million of Homebuilding cash at quarter-end was temporarily held in escrow for roughly two days. Excluding that transitory amount would put immediately available unrestricted cash below the $1.2 billion operating minimum. [Q3 FY2026 10-Q, balance sheet, segment Note 2 and cash discussion](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Debt

| Obligation at August 31, 2026 | Carrying amount |
|---|---:|
| Homebuilding revolver | $650.000 |
| Delayed-draw term loan, due 2028 with extension provision | 1,705.202 |
| 5.00% senior notes due 2027 | 350.302 |
| 4.75% senior notes due 2027 | 699.279 |
| 5.20% senior notes due 2030 | 695.104 |
| Mortgages and other debt | 197.364 |
| **Homebuilding debt** | **$4,297.251** |
| Financial Services residential warehouse facilities | 1,448.949 |
| Commercial warehouse debt | 20.600 |
| CMBS debt | 114.899 |
| **Financial Services debt** | **$1,584.448** |
| **Total carrying debt** | **$5,881.699** |

Homebuilding contractual principal maturities total approximately $4.308 billion: $672.1 million in the rest of FY2026, $1.191 billion in 2027, $1.722 billion in 2028, $11.5 million in 2029, $701.5 million in 2030 and $9.3 million in 2031. Financial Services warehouse debt is largely matched to loans held for sale but carries rollover and secondary-market liquidity risk. [Q3 FY2026 10-Q, Notes 9–10 and market-risk maturity table](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

Unconsolidated debt is not included above. Homebuilding unconsolidated ventures had $1.142 billion of debt and approximately $299 million of completion guarantees; Multifamily ventures had $2.182 billion, generally nonrecourse to Lennar. These claims must not be counted as both Lennar debt and reductions to separately valued investments.

### Separately valued asset candidates

These are not automatically “excess” at carrying value:

| Asset candidate | Carrying amount | Classification |
|---|---:|---|
| Homebuilding unconsolidated investments | $1,470.473 | Includes $617.3 million FivePoint interest; partly strategic/operating |
| Multifamily assets | 732.015 | Includes $488.775 million unconsolidated investments |
| Lennar Other total assets | 696.200 | Includes $363.379 million unconsolidated investments and technology securities |
| Financial Services CMBS less directly matched debt | 9.508 | $124.407 million securities less $114.899 million debt |
| Goodwill | 3,632.058 | Not an excess asset |
| Restricted cash | 72.439 | Excluded |

Later valuation should value these assets and their associated liabilities once, separately from operating owner cash flow where appropriate. [Q3 FY2026 10-Q, segment balance sheet and investment notes](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

## Company investigation

### Business model

**Homebuilding.** Lennar constructs and sells attached and detached homes, purchases and develops land, and occasionally sells land. Revenue is recognized at closing when title and control transfer. Deposits are generally required, but contracts can be cancelled subject to forfeiture provisions. The few dominant owner-cash drivers are deliveries, average selling price net of incentives, construction and land cost per home, cycle time, community count/absorption, impairment losses, land-option deposits and the amount of inventory carried before closing. Homebuilding generated 94% of FY2025 revenue. [FY2025 10-K, Item 1 and Homebuilding MD&A](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm)

Lennar’s “even-flow” operating model attempts to keep starts and sales aligned. In Q3 FY2026 it reported 20,840 deliveries, 20,879 orders, 1,713 communities, 4.1 sales and starts per community per month, 116-day cycle time, and construction cost of approximately $80 per square foot, down 6% year over year. [Q3 FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/920760/000162828026062287/ex991-2026831x8kq3.htm)

**Financial Services.** The segment provides mortgage origination, title, closing and property/casualty insurance primarily to Lennar buyers. It sells substantially all residential loans quickly into the secondary market, mostly servicing-released and nonrecourse, while retaining limited representation-and-warranty exposure. FY2025 mortgage capture was 84%; 9M FY2026 was 83%. One hundred percent of residential originations serve Lennar buyers, making the business profitable but captive to Homebuilding volumes. [FY2025 10-K, Item 1 and Financial Services MD&A](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 10-Q, Financial Services section](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

**Multifamily and Lennar Other.** Multifamily invests in and develops apartment properties, usually through unconsolidated ventures, with earnings dependent on property sales and valuations. Lennar Other holds technology, FivePoint and other strategic investments; its results are volatile and should not be capitalized as recurring homebuilding earnings.

### Land model and Millrose

Lennar controlled 523,079 homesites at August 31, 2026, with 98% controlled through options or similar arrangements and only 2% owned. The benefit is lower direct land ownership and greater abandonment flexibility, but the exposure has shifted into deposits, option-maintenance fees and partner dependence. Non-refundable deposits and pre-acquisition costs were approximately $7.236 billion, with another $157.6 million included in consolidated inventory and $423.4 million of letters of credit. [Q3 FY2026 10-Q, inventory and option-contract notes](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

In the 2025 spin-off, Lennar contributed approximately $5.6 billion of land, about 87,000 homesites and $1.0 billion of cash to Millrose, including roughly $584 million of option deposits. Lennar later exchanged substantially all its remaining Millrose shares, recognizing a $156.1 million loss. Millrose now states that Lennar is no longer a related party under accounting rules, but the companies remain economically important contractual counterparties. [Lennar FY2025 10-K, Millrose transaction Note](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Millrose FY2025 10-K, Notes 3 and 5](https://www.sec.gov/Archives/edgar/data/2017206/000201720626000002/ck0002017206-20251231.htm)

Millrose’s latest filing supplies significant post-Lennar-quarter evidence:

- Lennar generated 69% of Millrose’s Q3 FY2026 revenue and 71% of its nine-month revenue.
- During Millrose’s Q3, it acquired 1,233 completed Lennar homes for approximately $333 million, financed with $213 million of asset-level borrowing and cash.
- It contracted to acquire another 620 Lennar homes for approximately $150.3 million.
- A securities class-action complaint was filed against Millrose and certain officers on October 9, 2026 concerning statements about Millrose’s business activities and objectives; Millrose says the claims lack merit.

These are facts from Millrose, not findings that Lennar improperly recognized revenue. The timing, Lennar accounting, prices and incentive treatment remain unresolved. [Millrose Q3 FY2026 10-Q, Notes 3 and 7, MD&A “Residential Rental Properties,” Note 17, and Part II Item 1](https://www.sec.gov/Archives/edgar/data/2017206/000119312526447297/ck0002017206-20260930.htm)

### Unit economics and capital intensity

| Metric | FY2025 | TTM |
|---|---:|---:|
| Deliveries | 82,583 | 81,256 |
| Home-sales revenue per delivery | $388,666 | $374,820 |
| Gross profit per delivery | 68,702 | 59,768 |
| Homebuilding operating earnings per delivery | 36,512 | 25,627 |

FY2025 is calculated from $32.097 billion home-sales revenue, $5.674 billion gross profit, $3.015 billion Homebuilding operating earnings and 82,583 deliveries. TTM uses the same FY-plus-current-minus-prior bridge.

A Homebuilding operating-capital proxy—owned inventory plus deposits plus consolidated inventory net of its matching liability—was $16.525 billion at November 2025 and $19.020 billion at August 2026. TTM Homebuilding operating earnings divided by average proxy capital was **11.72% pre-tax**, with approximately **$218,723 of average capital per TTM delivery**. This is a derived analytical proxy, not company-reported ROIC; it excludes receivables, goodwill and some operating liabilities. [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 10-Q](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

Q3 incentives averaged approximately $51,000 per home, or 12.0% of gross price, compared with $64,100/14.3% a year earlier. For nine months, incentives were approximately $55,400/13.0% versus $61,500/13.5%. Incentives support volume and construction scale but reduce the observable evidence of brand pricing power. [Q3 FY2026 10-Q, Homebuilding MD&A](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Industry and competitors

The U.S. market remains fragmented and cyclical. September 2026 new-home sales were running at a 676,000 seasonally adjusted annual rate; inventory was 476,000 homes, or 8.4 months’ supply, with a $400,400 median price. Single-family starts, permits and completions were running at 859,000, 845,000 and 840,000 respectively. [U.S. Census Bureau and HUD, “Monthly New Residential Sales, September 2026”](https://www.census.gov/construction/nrs/current/) [U.S. Census Bureau and HUD, “Monthly New Residential Construction, September 2026”](https://www.census.gov/construction/nrc/current/index.html)

The latest revised Census annual total is approximately 678,000 new homes sold in 2025. The following comparisons mix builder fiscal years and Census calendar-year sales and are therefore rough market-position indicators, not precise market shares:

| Builder | FY2025 closings | Rough share of 678,000 | ASP | Home gross margin |
|---|---:|---:|---:|---:|
| D.R. Horton | 84,863 | 12.52% | $370,400 | 21.5% |
| Lennar | 82,583 | 12.18% | $391,000 | 17.7% |
| PulteGroup | 29,572 | 4.36% | $566,000 | — |
| NVR | 21,915 | 3.23% | $460,600 | 21.2% |
| KB Home | 12,902 | 1.90% | $481,400 | 18.6% |
| **Rough top-five total** |  | **34.19%** |  |  |

Primary sources: [D.R. Horton FY2025 10-K](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm), [PulteGroup FY2025 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [NVR FY2025 10-K](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm), and [KB Home FY2025 10-K](https://www.sec.gov/Archives/edgar/data/795266/000079526626000017/kbh-20251130.htm).

Lennar’s lower FY2025 gross margin than D.R. Horton, NVR and KB Home is evidence against a cost or brand moat over the other leading public builders. The main entry constraints—entitled land, trade labor, local approvals and capital—are material locally but have not prevented multiple scaled national competitors or many regional builders. Resale homes and rentals are direct substitutes.

### Customers and suppliers

- End customers are fragmented households; Lennar discloses no material homebuyer concentration.
- Home purchases are large but generally one-time, so there is little repeat-purchase lock-in.
- Mortgage/title capture is high, but buyers can use other lenders. The 83%–84% capture rate is an operating result rather than proof of switching costs.
- Lennar subcontracts virtually all construction. Subcontract terms cover price, timing and code compliance, but Lennar remains responsible to the buyer. Trade availability and input prices therefore influence cost and cycle time.
- Millrose is now the most notable counterparty dependency. Lennar says substitutes are available, but replacing large pipelines could delay starts or require more owned land.
- Land-option deposits lower the loss per abandoned parcel relative to outright ownership but transfer bargaining power and recurring fees to land banks.

Sources: [FY2025 10-K, Items 1 and 1A](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) and [Q3 FY2026 10-Q, option-contract and risk disclosures](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

### Management and capital allocation

Stuart Miller is Executive Chairman, Chief Executive Officer and President; Diane Bessette is CFO, and Katherine Lee Martin is Chief Legal Officer. Stuart Miller certified the latest 10-Q. [FY2025 10-K, executive-officer section](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 10-Q, controls and exhibits](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

Miller’s FY2025 compensation was approximately $29.5 million: $1.0 million salary, $25.7 million stock awards and $2.8 million cash incentive. Annual cash incentive is linked to pretax income after a 7.3% capital charge and capped at $7 million; long-term awards use relative gross margin, return on capital, TSR and debt/EBITDA measures. The most recent three-year award showed 34.1st-percentile relative gross margin, 64.8th-percentile return on capital, zero TSR component and a favorable debt/EBITDA result, producing a 92.8% aggregate payout. [Lennar 2026 proxy, “Executive Compensation,” summary compensation and performance tables](https://www.sec.gov/Archives/edgar/data/920760/000119312526073504/d940888ddef14a.htm)

FY2021–25 cash allocation totaled approximately:

| Use | Five-year amount |
|---|---:|
| Common-share repurchases | $7.716 billion |
| Dividends | 2.249 billion |
| **Total capital returned** | **$9.965 billion** |

Point-in-time common shares fell 20.4%, from 298.880 million near the end of 2021 to 237.900 million at August 2026. In FY2025, however, operating cash flow was only $217 million while repurchases and dividends totaled about $2.329 billion, supported in part by new term and senior debt. In 9M FY2026, operating cash use was $822 million, repurchases were $993 million, dividends $366 million, and Lennar drew $650 million on its revolver. These are sourced cash flows; whether the repurchases were value-accretive depends on later valuation, not on the cash-flow mismatch alone. [FY2025 10-K, cash-flow statement and liquidity MD&A](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 10-Q, cash-flow statement and MD&A pp. 41–42](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

Lennar acquired Rausch Coleman’s operating business for approximately $254.5 million net of cash in February 2025; Millrose acquired the related land. The transaction extended Lennar into Arkansas, Oklahoma, Alabama, Kansas/Missouri and additional existing markets.

### Governance and ownership

Class A has one vote per share and Class B ten. Stuart Miller beneficially owned approximately 21.852 million Class B shares, about 70.2% of that class and 41.9% of total voting power at the proxy date. Officers and directors as a group controlled about 70.3% of Class B. This entrenches influence and is a governance risk, not a business moat. [2026 proxy, “Security Ownership of Certain Beneficial Owners and Management”](https://www.sec.gov/Archives/edgar/data/920760/000119312526073504/d940888ddef14a.htm)

Other disclosed holders included Vanguard with 27.369 million Class A shares, BlackRock with 16.936 million Class A, Berkshire Hathaway with 26.034 million Class A, and GAMCO with 1.724 million Class B, each at the differing dates stated in the proxy.

Lennar owned approximately 40% of FivePoint indirectly; Miller serves as FivePoint’s nonemployee chairman, and Lennar sometimes acquires property from FivePoint. Lennar’s FivePoint carrying amount was approximately $617.3 million at August 2026. The proxy also describes an aircraft sublease involving Jeffrey Miller, although no use or payments occurred in FY2025. These are related-party relationships requiring monitoring, not evidence of impropriety.

Deloitte has audited Lennar since 1994. Its FY2025 opinion was unqualified, internal control was effective, and the sole critical audit matter was the Millrose variable-interest-entity/deconsolidation assessment. The latest 10-Q reports effective disclosure controls and no material control change. [FY2025 10-K, auditor report](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) [Q3 FY2026 10-Q, Item 4](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Litigation and regulation

Lennar faces ordinary-course construction-defect, warranty, land-use, zoning, environmental, contract and employment claims. It says ultimate resolution should not materially affect its business or financial position. The FY2025 warranty reserve ended at $400.6 million after $250.6 million of additions and $266.0 million of payments, down from $446.2 million. The reserve is more reliable than anecdotal reviews but does not disclose defects per delivered home. [FY2025 10-K, Note 10 and Item 3](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm)

Material regulatory exposures include:

- zoning, density, permitting, water, waste-disposal, environmental and building-code rules;
- tariffs on lumber, steel, aluminum, appliances and solar components;
- labor availability and immigration-policy effects;
- mortgage-origination, fair-lending, disclosure and servicing requirements, including Consumer Financial Protection Bureau rules;
- dependence on the Fannie Mae, Freddie Mac and Ginnie Mae secondary markets; and
- RESPA/TILA and federal/state mortgage licensing requirements.

These regulations affect cost, buildable land, cycle time and mortgage liquidity, but generally apply to rivals as well and therefore are risks rather than regulatory moats. [FY2025 10-K, Item 1A “Regulatory Risks” and Financial Services regulation](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm)

### Outside views and contrary evidence

Outside material was used only to identify questions, not to choose assumptions:

- Trustpilot displayed a 1.3 score from 243 reviews, dominated by complaints about build quality and warranty responsiveness, but the platform explicitly permits anyone to review and warns that reviews may not be representative. These are self-selected leads, not a verified company-wide defect rate. [Trustpilot, “Lennar Reviews”](https://www.trustpilot.com/review/lennar.com)
- Trade press characterizes Lennar’s strategy as protecting volume with incentives to preserve production scale. The primary filings verify the volume, incentive and margin data; the strategic interpretation is judgment. [Builder, “Lennar Chooses Volume Over Margin in Tougher Housing Market”](https://www.builderonline.com/builder-100/strategy/lennar-chooses-volume-over-margin-in-tougher-housing-market/)
- Hunterbrook alleged that Millrose purchases helped Lennar meet delivery guidance and questioned the pricing and rental economics. Millrose’s filing verifies the 1,233-home, $333 million purchase and additional 620-home commitment, but it does not establish Hunterbrook’s assertions about Lennar’s recognition timing, effective customer incentives or control. Those assertions remain unverified judgments. Hunterbrook also discloses that its affiliated investment firm was short Lennar and Millrose. [Hunterbrook, “Lennar’s Big New Customer Is Its Own Spinoff, Millrose”](https://newsletter.hntrbrk.com/p/exclusive-lennars-big-new-customer)
- Forum discussions suggest production scale may preserve subcontractor relationships and lower cost, but these are opinions. The filing’s $80-per-square-foot construction cost and 6% year-over-year reduction are the primary evidence actually used.

## Source register

All sources were retrieved November 10, 2026, approximately 15:00–15:35 CST.

| ID | Publisher and source | Precise locator |
|---|---|---|
| S1 | SEC, [Lennar Q3 FY2026 Form 10-Q, period ended Aug. 31, 2026, accession 0001628280-26-064557](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Cover; pp. 3–7 statements; Notes 2–10; MD&A pp. 31–47; Part II |
| S2 | SEC, [Lennar FY2025 Form 10-K, accession 0001628280-26-003870](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) | Cover; Items 1, 1A and 3; MD&A; statements and Notes 2–10 |
| S3 | SEC, [Lennar FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm) | Statements, cash flows, segment, inventory and investment notes |
| S4 | SEC, [Lennar FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm) | Statements, cash flows, valuation and litigation disclosures |
| S5 | SEC, [Lennar FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828022001450/len-20211130.htm) | Statements, cash flows, investments and disposition notes |
| S6 | SEC/Lennar, [Q3 FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/920760/000162828026062287/ex991-2026831x8kq3.htm) | Operating metrics and Q4/full-year guidance tables |
| S7 | SEC/Lennar, [2026 definitive proxy](https://www.sec.gov/Archives/edgar/data/920760/000119312526073504/d940888ddef14a.htm) | Beneficial ownership; related parties; executive compensation and incentive tables |
| S8 | SEC, [Millrose Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2017206/000119312526447297/ck0002017206-20260930.htm) | Notes 3, 7 and 17; MD&A pp. 27–45; Part II Item 1 |
| S9 | Census/HUD, [Monthly New Residential Sales, September 2026](https://www.census.gov/construction/nrs/current/) | Sales, inventory, months’ supply and price tables |
| S10 | Census/HUD, [Monthly New Residential Construction, September 2026](https://www.census.gov/construction/nrc/current/index.html) | Single-family permits, starts and completions |
| S11 | SEC, [D.R. Horton FY2025 10-K](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm) | FY2025 operating highlights and Homebuilding MD&A |
| S12 | SEC, [PulteGroup FY2025 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) | Item 1 and home-closing tables |
| S13 | SEC, [NVR FY2025 10-K](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm) | Item 1 and Homebuilding MD&A |
| S14 | SEC, [KB Home FY2025 10-K](https://www.sec.gov/Archives/edgar/data/795266/000079526626000017/kbh-20251130.htm) | Homebuilding operating-statistics and margin tables |

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue — F inputs, D TTM | $34,186.934 | $22,605.467 | $24,819.325 | **$31,973.076** |
| Net income attributable to common — F/D | 2,078.179 | 818.031 | 1,587.942 | **1,308.268** |
| D&A — F/D | 134.310 | 104.610 | 99.326 | **139.594** |
| Capex — F/D | 188.629 | 40.829 | 103.424 | **126.034** |
| Working-capital investment — D from filing lines | 2,386.910 | 2,282.956 | 3,521.155 | **1,148.711** |
| SBC expense, not added back — F/D | 163.494 | 117.907 | 138.363 | **143.038** |
| Net conventional borrowing — D | 1,711.492 | 10.286 | 1,224.230 | **497.548** |
| Unnormalized owner cash flow — D | — | — | — | **$670.665** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Production and purchasing scale relative to small/local builders | Cost advantage | Lower material/trade cost and shorter cycle at sustained volume; supports lower selling prices | Existing national purchasing volume, trade-partner cadence and installed operating processes; evidenced by $80/sq. ft. cost and 6% annual reduction | Volume loss, subcontractor/input bargaining power, execution failure, or imitation; not evidenced against top national peers | Outcome-dependent |
| Exclusive control of specific optioned/entitled homesites | Cornered resource | Access to scarce local parcels without buying all land upfront | Executed option contracts and project entitlements; 523,079 sites controlled and 98% optioned/otherwise controlled | Each contract’s takedown, expiry, abandonment, foreclosure, deposit loss, entitlement change or land-bank failure | Time-boxed |
| Capital-market and committed funding access relative to private/local builders | Structural funding advantage | Greater availability of construction, mortgage and downturn liquidity | Existing unsecured facilities, senior-note market access, warehouse facilities and scale required by lenders | Downgrade, covenant/facility loss, secondary-market disruption, excessive leverage or comparable access becoming broadly available | Outcome-dependent |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 82,583 deliveries and roughly 12% national share | Result mistaken for cause | Scale/cost evidence only after identifying the procurement and funding mechanisms |
| 83%–84% mortgage capture | Result mistaken for cause; buyers can choose other lenders | Financial Services volume and margin |
| Lennar brand | No measured premium or preference; high incentives and below-peer margin contradict pricing power | Sales pace, incentive need and outcome probability |
| Home design, speed and “Everything’s Included” | Product merit rivals can imitate | Volume, ASP and sales pace |
| Housing shortage, affordability gap and population growth | Market opportunity attracts entrants | Industry demand |
| Asset-light/Millrose structure | Cushion/support rivals can obtain; shifts rather than eliminates reinvestment | Working capital, funding, counterparty and deposit-loss risk |
| Cash and business diversification | Cushion or diversification | Liquidity and risk, not growth or terminal returns |
| Mortgage, title and insurance licenses | Regulatory requirements competitors can obtain | Compliance cost and operating risk |
| Technology investments and Lennar Machine | Capability claim without comparative evidence rivals lack | Possible operating improvement; no moat credit |
| Management experience and culture | Capability claim | Execution and capital-allocation assessment |
| Backlog and recurring land-option pipeline | Result/contract inventory, not customer lock-in | Near-term deliveries and cancellation exposure |
| One-time home sale/customer relationship | No repeat-demand switching cost | Demand and reputation |
| Millrose partnership | Support available to other builders and creates concentration | Funding, working capital and transaction-quality risk |
| Dual-class voting control | Governance mechanism, not a customer or cost advantage | Governance discount/risk |
| Large cash returns to shareholders | Capital-allocation result | Share count, debt and liquidity |
| Customer reviews, positive or negative | Unverified and self-selected outside evidence | Warranty/quality investigation only |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Were the 1,233 Millrose purchases included in Lennar’s Q3 deliveries and revenue, and on what economics? | Millrose says it bought 1,233 completed Lennar homes for about $333 million during its Q3; Lennar’s quarter ended Aug. 31 and reported 20,840 deliveries. S6/S8. | Closing-level dates, Lennar’s revenue-recognition treatment, transaction price before/after incentives, margin contribution, and board/conflicts review. |
| What is the effect of the additional 620-home, $150.3 million Millrose commitment? | Millrose disclosed the commitment after Lennar’s latest filing. S8. | Lennar’s Q4 filing showing timing, deliveries, gross margin, cash receipt and any continuing commitments. |
| Can Lennar sustain volume without keeping gross margin near 15%–16%? | 9M margin was 15.5%; FY2022 was 27.5%; incentives remain about 13% of gross price. S1/S6. | Several quarters of orders, incentives, ASP, construction cost, impairment and gross margin by region. |
| Does land-light improve owner cash returns after option fees and deposits? | Deposits reached $7.327 billion; TTM deposit investment was $1.096 billion and TTM total WC investment $1.149 billion. S1/S2. | Cash option fees, deposit recovery/loss, takedown pricing and capital employed per delivery over a full cycle, including Millrose. |
| Is the cost advantage real against national peers or only local builders? | Lennar reported falling construction cost, but FY2025 gross margin trailed D.R. Horton, NVR and KB Home. S1/S6/S11–S14. | Matched-market land, construction, incentive and SG&A cost per square foot/home across national peers. |
| Are warranty and build-quality problems changing economically? | Anecdotal reviews are negative but unrepresentative; the FY2025 reserve was $400.6 million after $266.0 million of payments. S2. | Claims per delivery/cohort, severity, reserve development, litigation counts and independent quality surveys. |
| Will buybacks remain funded by owner cash rather than incremental leverage? | FY2025 and 9M FY2026 distributions exceeded operating cash generation; $650 million was drawn on the revolver. S1/S2. | Future owner-cash bridges, debt balances, repurchase prices, liquidity and management’s capital-return thresholds. |
| How much of West-region weakness is cyclical versus land-basis loss? | 9M West gross margin was 12.4%; current-period impairments and deposit losses increased. S1. | Community-level impairment roll-forward, land vintage, incentives, cancellation and margin recovery data. |
| How dependent is Lennar on Millrose in a stress case? | Lennar controls substantial land through options; Lennar represented 69% of Millrose Q3 revenue, while Millrose has expanded into completed-home purchases. S1/S8. | Contract termination provisions, replacement-land-bank capacity, deposit recovery, financing covenants and a quantified transition plan. |

The research-stage finding is that Lennar’s principal strength is scaled execution and funding, not protected demand or superior economics versus the largest public peers. Its most important unresolved issue is whether the land-light/Millrose system ultimately improves owner cash returns or merely replaces owned land with large deposits, fees, counterparty dependence and less transparent transaction economics.