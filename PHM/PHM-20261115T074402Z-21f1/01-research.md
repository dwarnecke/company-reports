# PulteGroup, Inc. (NYSE: PHM) — research stage

## Research conclusion

PulteGroup is a capital-intensive, cyclical homebuilder whose cash generation depends principally on home closings, net selling prices after incentives, land and construction costs, inventory turns, and mortgage capture. It is not a recurring-revenue business: home and title transactions generally end at closing, mortgage loans are normally sold within 30 days, and backlog remains cancellable.

The evidence supports narrow competitive barriers from controlled, entitled sites; sunk investment in certain large amenitized communities; and access to unsecured capital relative to small local builders. Those first two barriers expire as communities sell out, while large public competitors can broadly match the funding advantage. The filings do not demonstrate a company-wide brand, purchasing, data, or process moat sufficient by itself to support persistent excess terminal returns.

Reported TTM owner cash before normalization is $1.206 billion. It includes cyclical inventory investment and unusual items and is therefore a starting point, not normalized earning power.

**Correction:** an initial calculation missed the 2026 insurance-reserve release disclosed only in the reserve roll-forward. The correct TTM reserve benefit is **$47.146 million**, not $33.632 million.

## Evidence conventions and sources

- **Fact** means reported directly by a company, regulator, exchange, or government source.
- **Derived** means reproduced in PowerShell from stated inputs.
- **Judgment** means an analytical classification or assumption.
- Monetary amounts are USD millions unless stated otherwise.
- All linked sources were retrieved on **2026-11-15 at approximately 02:00 CST**.

I reviewed PulteGroup’s five latest fiscal-year financial statements—[2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241622000007/phm-20211231.htm), [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241623000007/phm-20221231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241624000010/phm-20231231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241625000007/phm-20241231.htm), and [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)—principally the financial statements, Notes 1–11, segment tables, and MD&A. I also reviewed the [Q3 2025 Form 10-Q](https://www.sec.gov/Archives/edgar/data/822416/000082241625000061/), the latest [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm) pp. 1, 3–23 and 24–41, the [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm) pp. 25–42 and 61–69, and the [Q3 2026 filed earnings release](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm).

The calculation file is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/PHM/PHM-20261115T074402Z-21f1/workings/01-research-baseline.ps1). Its decimal test, `10 / 4 = 2.5`, passed.

## Valuation date and security

- **Valuation date — Fact:** **2026-11-15**, obtained from `Get-Date` in America/Chicago.
- **Security — Fact:** PulteGroup, Inc., a Michigan corporation; **Common Shares, $0.01 par value**, trading as **PHM on the New York Stock Exchange**. The latest filing cover identifies this class and reported 184,086,754 shares outstanding on October 15, 2026. There is no dual-class voting structure. [Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)
- Any later per-share valuation should therefore be attached to this common class.

## Baseline inputs

### TTM bridge

**Fact** for the three filing columns; **Derived** for TTM. Formula: fiscal 2025 plus nine months ended September 30, 2026, minus the corresponding 2025 nine months. Sources are the 2025 Form 10-K pp. 42 and 44 and Q3 2026 Form 10-Q pp. 4 and 7.

| Line | FY 2025 | YTD 2026 | YTD 2025 | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 17,311.953 | 11,365.375 | 12,701.205 | **15,976.123** |
| Net income attributable to common | 2,218.730 | 1,294.726 | 1,717.115 | **1,796.341** |
| Depreciation and amortization | 112.507 | 76.626 | 75.549 | **113.584** |
| Capital expenditures | 122.716 | 78.221 | 91.401 | **109.536** |
| Working-capital investment | 731.072 | 852.490 | 856.483 | **727.079** |
| Share-based compensation expense | 54.823 | 44.718 | 43.221 | **56.320** |

Working-capital investment is the negative of the aggregate filing cash-flow effects for inventory, mortgage loans available for sale, other assets, and accounts payable/accrued/other liabilities:

| Period | Inventory | Mortgage loans AFS | Other assets | Payables and other liabilities | Derived cash investment |
|---|---:|---:|---:|---:|---:|
| FY 2025 | (213.372) | 15.917 | (293.904) | (239.713) | **731.072** |
| YTD 2026 | (1,149.355) | 179.718 | (127.060) | 244.207 | **852.490** |
| YTD 2025 | (635.860) | 143.516 | (203.007) | (161.132) | **856.483** |
| TTM |  |  |  |  | **731.072 + 852.490 − 856.483 = 727.079** |

This definition captures the operating balance-sheet investment required by both homebuilding and the short-duration mortgage operation. Inventory alone consumed $1.149 billion in the first nine months of 2026. [Q3 2026 Form 10-Q, pp. 7 and 35–36](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

### Five-year history

**Facts:** filing amounts. **Derived:** ratios. The 2021 and 2022 revenue figures use the later comparative presentation in the 2023 Form 10-K, avoiding a mix with the prior presentation.

| Fiscal year | Revenue | Net margin | Home-sale gross margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 13,736.995 | 14.17% | 26.81% | 0.53% | 0.51% | 8.51% | 0.27% |
| 2022 | 16,002.979 | 16.36% | 30.10% | 0.70% | 0.44% | 13.97% | 0.27% |
| 2023 | 16,061.578 | 16.20% | 29.29% | 0.57% | 0.50% | 4.24% | 0.30% |
| 2024 | 17,946.950 | 17.18% | 28.91% | 0.66% | 0.50% | 9.34% | 0.30% |
| 2025 | 17,311.953 | 12.82% | 26.29% | 0.71% | 0.65% | 4.22% | 0.32% |

The history shows that capital expenditure is not the principal reinvestment requirement. Land and house inventory—reflected in working capital—moves by much larger amounts and is volatile across the cycle.

### Owner-cash starting point

**Derived, unnormalized:**

- Net income: $1,796.341 million
- plus D&A: $113.584 million
- less capex: $109.536 million
- less working-capital investment: $727.079 million
- less other identified reinvestment: $12.708 million
- plus net borrowing: $145.770 million
- equals **TTM owner cash of $1,206.372 million**.

SBC is already expensed in net income and is **not** added back.

Other reinvestment is investments in unconsolidated entities less capital distributions:

- FY 2025: $15.744 − $63.743 = **negative $47.999 million**
- YTD 2026: $45.773 − $21.564 = **$24.209 million**
- YTD 2025: $9.171 − $45.669 = **negative $36.498 million**
- TTM: −$47.999 + $24.209 − (−$36.498) = **$12.708 million**.

Net borrowing uses reported debt proceeds less repayments, including Financial Services debt but excluding the separately reported debt-issuance costs:

- FY 2025: **negative $19.076 million**
- YTD 2026: $794.784 − $612.691 − $149.093 = **$33.000 million**
- YTD 2025: −$9.163 − $122.683 = **negative $131.846 million**
- TTM: −$19.076 + $33.000 − (−$131.846) = **$145.770 million**.

The result is not normalized: it includes insurance releases, impairments, the asset-sale gain, and a cyclical inventory build.

### One-offs and normalization candidates

Land charges recur cyclically and should not automatically be removed in full. Insurance releases are estimate changes that have recurred repeatedly. Sources are Pulte’s segment, land-charge, insurance and other-income footnotes in the 2021–2025 10-Ks and Q3 2026 10-Q Notes 1, 2, 3 and 8.

| Period | Item and amount | Income-statement location | Classification |
|---|---|---|---|
| 2021 | Land charges $12.302m | Cost of revenue/other income components | Cyclical |
| 2021 | Insurance-reserve release $81.1m benefit | SG&A | Estimate change |
| 2021 | Debt-retirement loss $61.469m | Debt-retirement/other expense | Non-recurring |
| 2022 | Land charges $66.656m | Cost of revenue/other income components | Cyclical |
| 2022 | Insurance-reserve release $65.0m benefit | SG&A | Estimate change |
| 2022 | West property-sale gain $49.1m | Segment profit | Non-recurring |
| 2023 | Land charges $43.115m | Cost of revenue/other income components | Cyclical |
| 2023 | Insurance-reserve release $130.8m benefit | SG&A | Estimate change |
| 2023 | Debt-retirement gain $0.663m | Other income | Non-recurring |
| 2024 | Land charges $34.572m | Cost of revenue/other income components | Cyclical |
| 2024 | Insurance-reserve release $333.9m benefit | SG&A | Estimate change |
| 2024 | Florida property-sale gain $17.5m | Florida segment/other income | Non-recurring |
| 2024 | West property-sale gain $10.7m | West segment profit | Non-recurring |
| 2024 | Sale of minority JV interest, gain $39.5m | Equity income/Other homebuilding | Non-recurring |
| 2024 | Debt-retirement loss $0.222m | Other expense | Non-recurring |
| 2025 | Land charges $126.914m: $77.357m impairment, $1.115m held-for-sale NRV and $48.442m abandoned-option costs | Home cost and other expense | Cyclical/unusual |
| 2025 | Insurance-reserve release $42.298m benefit | SG&A | Estimate change |
| 2025 | Goodwill impairment $28.553m | Other expense | Non-recurring |
| 2025 | Property/equipment impairment $49.629m | Other expense | Non-recurring |
| 2025 | Intangible impairment $10.8m | Included in intangible amortization | Non-recurring |
| TTM | Land charges **$122.133m** = 126.914 + 65.030 − 69.811 | Cost/other expense | Derived cyclical amount |
| TTM | Insurance-reserve benefit **$47.146m** = 42.298 + 13.514 − 8.666 | SG&A | Derived estimate change |
| TTM | Q4 2025 asset impairments **$88.982m** | Other expense and D&A | Derived non-recurring amount |
| TTM | Debt-retirement loss **$2.637m** | Other expense | Non-recurring |
| TTM | Manufacturing-asset divestiture gain **$21.4m** | Miscellaneous income | Non-recurring |

The $10.8 million intangible impairment is included in D&A. A later normalization must not both add it to earnings and add it back again through D&A. [2025 Form 10-K, Note 1 and other-income table, pp. 25 and 46](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)

### Balance sheet, excess assets and debt

At September 30, 2026:

- **Fact:** unrestricted cash was $1,369.902 million; restricted cash was $38.125 million and is excluded from excess assets.
- **Judgment:** retain **$1.0 billion** as minimum operating cash. Pulte has $14.091 billion of inventory, 16,381 homes in production, a seasonal fourth-quarter closing pattern, and a short-duration mortgage funding requirement. The retained amount is also near the lower end of recent year-end cash levels.
- **Derived:** excess cash is therefore **$369.902 million**.
- Investments in unconsolidated land entities of $141.741 million are operating assets, not excess assets. Mortgage loans available for sale are matched to Financial Services debt and are also operating assets. [Q3 2026 Form 10-Q, pp. 3, 9 and 36](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

| Debt item | Principal/carrying amount | Maturity and terms |
|---|---:|---|
| Senior notes | $400.0m | 4.25%, March 2031 |
| Senior notes | $300.0m | 7.875%, June 2032 |
| Senior notes | $400.0m | 6.375%, May 2033 |
| Senior notes | $300.0m | 6.0%, February 2035 |
| Senior notes | $400.0m | 4.9%, March 2036 |
| Net discounts, premiums and issuance costs | $(16.496)m | Reduces carrying value |
| Other notes payable | $25.392m | Up to four years; secured by particular land; generally non- or limited-recourse; rates up to 9% |
| Homebuilding notes payable, carrying value | **$1,808.896m** | No senior-note maturity before 2031 |
| Financial Services debt | **$383.245m** | Mortgage-loan repurchase facility; 5.61%; due August 10, 2027; secured by loans |
| Total consolidated debt, carrying value | **$2,192.141m** | Derived |
| Less excess cash only | $(369.902)m | Derived |
| Debt less excess cash | **$1,822.239m** | Derived; not a conventional total-cash net-debt figure |

The $1.75 billion revolver had no borrowings, $368.3 million of letters of credit and $1.4 billion remaining availability. Unconsolidated JVs had $64.6 million of debt; this is not added to consolidated debt, though Pulte retains investment and limited-guarantee exposure. [Q3 2026 Form 10-Q, Note 4, pp. 16–17](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

### Shares

- **Fact:** 184.086754 million common shares outstanding on October 15, 2026.
- **Fact:** the Q3 weighted-average calculation included a 1.205 million-share dilutive increment.
- **Derived judgment:** **185.291754 million diluted shares** at the valuation date = cover-page shares plus the latest quarter’s dilutive increment.
- This is preferable to the 187.838 million Q3 weighted-average diluted count because repurchases reduced actual period-end shares. Actual dilution will vary with vesting and share price. [Q3 2026 Form 10-Q, pp. 1 and 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

### Current company guidance

This is company guidance, not an analytical forecast. The SEC-filed earnings release gives actual results; the forward guidance appears in the company’s Q3 presentation available through its [events and presentations page, Q3 2026 presentation, slide 2](https://www.pultegroupinc.com/investor-relations/events-and-presentations/default.aspx?LanguageId=1).

| Measure | Company guidance as of October 22, 2026 |
|---|---:|
| FY 2026 closings | 27,000–27,500 |
| FY average selling price | $550,000–$560,000 |
| FY home-sale gross margin | 24.5%–25.0% |
| FY SG&A/home-sale revenue | 10.3%–10.5% |
| Community-count growth | 3%–5% |
| Land investment | Approximately $5.3bn |
| Operating cash flow | Approximately $1.0bn |
| Q4 closings | 7,000–7,500 |
| Q4 average selling price | $550,000–$560,000 |
| Q4 gross margin | 24.0%–24.5% |

## Company investigation

### Business model

**Homebuilding.** Approximately 98% of 2025 consolidated revenue came from homebuilding. Pulte acquires or options land, secures entitlements, develops lots, constructs homes through subcontractors, and recognizes revenue when title and possession transfer at closing. It operated in 48 markets across 26 states by September 2026. Brands include Centex, Pulte Homes, Del Webb, DiVosta and John Wieland. In 2025, 38% of closings were first-time, 40% move-up and 22% active-adult buyers. [2025 Form 10-K, Business, pp. 3–6](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)

Pricing is community- and plan-specific and includes lot premiums, upgrades, closing-cost support and mortgage-rate buydowns. Pulte uses both built-to-order and speculative production. Customer contracts require deposits but commonly contain financing or existing-home-sale contingencies; deposits can be refundable, and all backlog remains subject to cancellation or final negotiation.

At September 30, 2026, the company had:

- 7,972 sold homes in production;
- 4,931 unsold homes under construction;
- 1,696 unsold completed homes;
- 1,782 models;
- 10,298 backlog units worth $6.444 billion;
- 224,275 controlled lots: 101,760 owned and 122,515 optioned.

The remaining land-option purchase price was $9.4 billion. Optioning reduces the capital at risk but does not eliminate it: deposits and pre-acquisition spending are written off when Pulte walks away. [Q3 2026 Form 10-Q, pp. 26–27](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

**Financial Services.** Pulte Mortgage, title and insurance-agency operations are captive complements to homebuilding. Mortgage revenue comes from origination fees, discount points, interest while loans are held, and gains on loan sales. Loans and servicing rights are generally sold within 30 days. Title revenue is earned at closing; insurance-agency revenue includes estimated renewal commissions recognized when the initial policy is issued.

The nine-month 2026 mortgage capture rate was 84.9%, average FICO was 750, and 97% of funded originations were government or other agency loans. This creates dependence on FHA, VA, USDA, Fannie Mae, Freddie Mac and Ginnie Mae rules rather than a proprietary funding network. [Q3 2026 Form 10-Q, pp. 32–33](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

The main owner-cash drivers are:

1. closings and average net selling price;
2. incentives, including mortgage-rate buydowns;
3. lot basis, build cost and construction cycle time;
4. sales pace per active community;
5. speculative inventory and cancellations;
6. SG&A absorption;
7. land and house inventory investment;
8. mortgage capture and gain-on-sale margins;
9. insurance-reserve estimates and tax credits; and
10. buybacks, dividends and borrowing.

### Industry structure and competitors

The industry is fragmented. Pulte itself estimates approximately 4% national share, while new homes historically represent less than 20% of total new and existing home transactions. Existing homes, rentals and apartments are therefore material substitutes. [2025 Form 10-K, Competition, pp. 5–6](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)

The Census Bureau reported 678,000 new single-family homes sold in 2025 and a September 2026 annualized sales rate of 676,000 with 8.4 months’ supply. [Census Bureau, 2025 housing characteristics](https://www.census.gov/construction/chars/highlights.html) and [September 2026 New Residential Sales](https://www.census.gov/construction/nrs/pdf/newressales.pdf)

The following “shares” are **derived scale indicators**, not period-matched market shares, because the builders have different fiscal year-ends and product mixes:

| Builder | Fiscal-2025 deliveries | Deliveries / 678,000 | ASP | Home gross margin | Competitive position |
|---|---:|---:|---:|---:|---|
| D.R. Horton | 84,863 | 12.52% | $370.4k | 21.5% | Largest volume builder; lower price point |
| Lennar | 82,583 | 12.18% | — | 17.7% | High-volume, incentive-led, increasingly land-light |
| PulteGroup | 29,572 | 4.36% | $566.2k | 26.3% | Mid-market through active adult; higher mix and margin |
| NVR | 21,915 | 3.23% | $460.6k | 21.2% | Land-option-heavy and comparatively capital-light |
| Toll Brothers | 11,292 | 1.67% | $960.2k | 25.6% GAAP | Luxury and affluent buyer exposure |

Peer facts come from [D.R. Horton 2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm), [Lennar 2025 Form 10-K, Homebuilding Operations](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [NVR 2025 Form 10-K, Homebuilding Operations](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm), and [Toll Brothers 2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/794170/000079417025000112/tol-20251031.htm).

Local land ownership, entitlements, working capital, subcontractor relationships and customer acquisition create community-level barriers. They do not prevent local entry nationally: Pulte has numerous national, regional and local competitors in each market. Price competition is visible in incentives. Pulte’s Q3 2026 incentives were 10.4% of closing revenue versus 8.9% a year earlier; gross margin fell to 24.8% from 26.2%. [Pulte Q3 2026 presentation and filed earnings release](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm)

### Customers, suppliers and bargaining power

**Customers.** No individual customer concentration was disclosed; customers are principally individual homebuyers. This disperses account concentration but does not create captivity. Buyers can choose existing housing, rent, select another builder, or cancel under financing and other contingencies. Q3 2026’s cancellation rate was 16%.

More than 60% of current business is move-up or active-adult, which management calls more profitable, but Pulte does not disclose margin or return by buyer class. The claim is therefore a company judgment rather than independently quantified fact.

**Channels.** The sales force is mostly commissioned employees, but a majority of closings also involve third-party real-estate agents. No individual broker or digital channel is identified as indispensable.

**Suppliers.** Substantially all physical construction is performed by independent subcontractors under agreed-scope, agreed-price contracts. Materials generally have numerous sources, but Pulte specifically identifies labor scarcity, tariffs, commodity volatility and supply consolidation as bargaining risks. Costs are generally negotiated before or near the sales contract date, which narrows but does not eliminate cost risk. [2025 Form 10-K, Construction, pp. 5–6](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)

No single supplier concentration is disclosed. The missing information is spend by vendor, trade and market; this prevents quantifying dependence on any particular subcontractor or material producer.

**Financial partners.** Ninety-seven percent agency mortgage production creates collective reliance on government-sponsored or government-backed programs, while the $625 million mortgage repurchase line depends on third-party lenders. No single loan purchaser is disclosed as dominant.

### Unit economics and returns

**Derived homebuilding unit economics:**

| Period | Home revenue per closing | Gross profit per closing | SG&A per closing | Homebuilding PBT per closing |
|---|---:|---:|---:|---:|
| FY 2025 | $566.195k | $148.860k | $53.224k | $93.105k |
| Q3 2026 | $561.232k | $139.205k | $57.766k | $84.300k |

Lower gross profit and higher SG&A per closing explain the fall in pretax contribution. The comparison is affected by seasonality and land/other income but shows the direction of operating leverage.

FY 2025 homebuilding pretax income of $2.753 billion divided by average 2024–2025 inventory of $12.796 billion equals a **21.52% derived pretax return on average inventory**. This is not true ROIC because it omits option deposits, corporate assets, taxes and funding.

The compensation plan reported an adjusted 2023–2025 ROIC of 29.2%, but that metric excludes specified compensation, accounting, restructuring, debt-retirement and legacy mortgage items. It is useful evidence of management’s incentive framework, not an unadjusted return measure. [2026 proxy, pp. 41–42](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm)

**Derived Financial Services economics:**

| Period | Principal per originated loan | Segment revenue per loan | Segment PBT per loan |
|---|---:|---:|---:|
| FY 2025 | $433.631k | $20.481k | $8.327k |
| YTD 2026 | $428.878k | $21.118k | $7.316k |

These are segment amounts per mortgage origination, not pure mortgage-unit economics, because title and insurance revenue is included.

### Management and capital allocation

Ryan Marshall has been CEO since September 2016 and president since February 2016. Matthew Koart has been COO since May 2023. James Ossowski became CFO in February 2025 after serving in senior finance positions since 2017. The executive group’s average company tenure was approximately 17 years at the 2025 year-end. [2025 Form 10-K, Executive Officers, pp. 8–9](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm)

Incentives combine:

- annual adjusted pretax income and operating margin;
- a pretax-profit participation plan modified for performance against homebuilding peers; and
- three-year relative TSR, ROE and operating-margin awards.

For 2025, adjusted pretax income of $3.114 billion and an 18.1% compensation-plan operating margin produced an 84%-of-target annual payout. The CEO ownership requirement is six times salary; other named executives must own three times salary. [2026 proxy, pp. 33–42](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm)

Capital allocation facts:

- 2024: $1.2 billion repurchased for 10.1 million shares; $171.4 million of dividends declared.
- 2025: $1.2 billion repurchased for 10.6 million shares; $183.0 million of dividends declared.
- First nine months 2026: $1.032 billion repurchased for 8.4 million shares; $148.1 million of dividends declared.
- Shares outstanding fell from 266.464 million in December 2020 to 184.881 million at September 2026, a **30.62% derived reduction**.
- $1.5 billion of repurchase authority remained at September 30, 2026.
- The dividend was raised from $0.22 to $0.26 quarterly in 2026.
- In February 2026 Pulte issued $800 million of long-dated notes and used the proceeds to retire 2026 and 2027 maturities.

**Judgment:** management has returned substantial cash and reduced the share count while maintaining low homebuilding leverage. Whether repurchases created value cannot be determined until the later valuation stage; the transaction prices are not used as valuation inputs. The counterweight is continued heavy land investment and 2025 impairments related partly to manufacturing assets subsequently divested.

### Governance and ownership

- One common voting class; no controlling shareholder.
- The March 2026 proxy listed Vanguard at 12.94%, BlackRock at 11.14%, Franklin Resources at 6.73%, and State Street at 5.24%. The proxy warns that the Vanguard and BlackRock figures came from 2024 Schedule 13G amendments, so they are stale for exact current ownership. [2026 proxy, pp. 68–69](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm)
- Directors and executives as a group held less than 1%; CEO Marshall beneficially held approximately 656,721 shares in the proxy table.
- The CEO was the only non-independent director among the 11 nominees.
- The only disclosed related-party employment was Quinten Payne, the non-executive chairman’s son-in-law, whose 2025 compensation was below $250,000 and described as comparable with similar positions. No other interested transactions were reported since January 1, 2025. [2026 proxy, pp. 61–62](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm)
- Ernst & Young has audited Pulte since 1973. It issued unqualified opinions on the 2025 financial statements and internal control. The latest 10-Q reported effective disclosure controls and no material internal-control change. The unusually long auditor tenure is a governance consideration, but there is no sourced reporting deficiency or restatement. [2025 Form 10-K, pp. 68–71](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) and [2026 proxy, pp. 63–65](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm)

### Litigation and regulation

**Construction defects and insurance.** Pulte reported no material change in legal proceedings during Q3 2026. It nevertheless manages numerous ordinary-course claims, most commonly involving siding, windows, roofing and foundations. Recorded self-insurance reserves were $259.810 million at September 30, 2026, 71% of which related to incurred-but-not-reported claims. The 2025 10-K estimated a reasonably possible ultimate-liability range of $175 million–$325 million. Claims can take more than ten years to report and resolve. [Q3 2026 Form 10-Q, Note 8, pp. 20–21 and Legal Proceedings p. 41](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

The repeated reserve releases—especially $333.9 million in 2024—make normalized SG&A an important unresolved issue.

**Homebuilding regulation.** Land use, zoning, environmental permits, building codes, impact fees, growth restrictions and local moratoria govern the ability and cost to develop each community. The EPA and Army were still considering alternatives to the definition of “waters of the United States”; the September 2026 supplemental proposal had not become a final rule. The outcome can change federal permitting requirements for developers. [EPA, “Updated Definition of Waters of the United States,” September 2026 supplemental proposal](https://www.epa.gov/wotus/updated-definition-waters-united-states)

**Mortgage regulation.** Pulte Mortgage depends on consumer-lending rules and continued FHA, VA, USDA, Fannie Mae, Freddie Mac and Ginnie Mae eligibility. It retains representation-and-warranty exposure for loans sold with underwriting or documentation defects.

**Taxes.** Pulte recognized $23.001 million of total federal tax credits in 2025, but does not isolate how much was Section 45L. Public Law 119-21 ended the 45L new-energy-efficient-home credit for homes acquired after June 30, 2026. The future earnings effect therefore cannot be established from current disclosure. [IRS, Form 8908 instructions and termination date](https://www.irs.gov/instructions/i8908)

The company had $29.1 million of gross unrecognized tax benefits in September 2026 and remained subject to state examinations; major tax years 2021–2025 were generally open at the 2025 year-end.

**Technology.** The filing specifically identifies implementation risk from a new enterprise-resource-planning system. No material control failure has been reported, but cost, schedule and conversion execution remain open.

### Outside views and contrary leads

These sources are used only to identify issues; they do not set assumptions or probabilities.

- Trade reporting described mortgage buydowns and other incentives as widespread responses to affordability pressure. Pulte’s primary evidence confirms the issue: incentives reached 10.4% in Q3 2026 and gross margin declined. [Associated Press, “Looking for a new home? Builders offering valuable incentives,” February 14, 2025](https://apnews.com/article/70ae4e5c64e81cbcf0f381ae47dd507c) and [Builder Magazine, “Incentives Remain Important in Challenging Market for PulteGroup,” July 23, 2025](https://www.builderonline.com/money/incentives-remain-important-in-challenging-market-for-pultegroup/)
- Recent BBB, ConsumerAffairs and Reddit reviews disproportionately complain about workmanship, field supervision and warranty resolution. These are self-selected anecdotes and do not establish claim frequency. The filing independently confirms only that construction-defect claims exist and often concern siding, windows, roofs and foundations. [BBB Pulte customer reviews](https://www.bbb.org/us/ga/atlanta/profile/home-builders/pulte-group-0443-7076/customer-reviews) and [ConsumerAffairs Pulte reviews](https://www.consumeraffairs.com/housing/pulte-homes.html)
- Employee sentiment appears more favorable: Glassdoor displayed 4.1/5 across 996 reviews, while Indeed’s construction-manager page displayed 3.6/5. These ratings do not prove a process or talent moat and are subject to self-selection. [Glassdoor PulteGroup reviews](https://www.glassdoor.com/Reviews/PulteGroup-Reviews-E506.htm) and [Indeed construction-manager reviews](https://www.indeed.com/cmp/Pultegroup%2C-Inc/reviews?jt=Construction+Manager)
- The Q3 call transcript reported build cost of $75 per square foot, down 5% year over year. That is evidence of recent cost progress, but no peer comparison demonstrates an unmatchable cost advantage. [Fortune, PulteGroup Q3 2026 call transcript](https://fortune.com/company/pultegroup/earnings/q3-2026/)

## Required closing tables

### Baseline

**Fact** for reported periods; **Derived** for TTM.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 17,311.953 | 11,365.375 | 12,701.205 | **15,976.123** |
| Net income attributable to common | 2,218.730 | 1,294.726 | 1,717.115 | **1,796.341** |
| D&A | 112.507 | 76.626 | 75.549 | **113.584** |
| Capex | 122.716 | 78.221 | 91.401 | **109.536** |
| Working-capital investment | 731.072 | 852.490 | 856.483 | **727.079** |

### Segments

The filing’s segment-profit measure is **income before income taxes**, not operating income. Other homebuilding/unallocated is shown separately as required. All figures are filing facts from [2025 Form 10-K, Note 3, pp. 53–56](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm).

| Segment | Revenue, FY 2025 | Revenue, FY 2024 | Income before tax, FY 2025 | Income before tax, FY 2024 |
|---|---:|---:|---:|---:|
| Northeast | 1,242.515 | 1,068.199 | 293.867 | 229.996 |
| Southeast | 2,959.063 | 2,880.882 | 560.480 | 631.527 |
| Florida | 4,264.540 | 4,706.048 | 821.646 | 1,121.311 |
| Midwest | 2,727.733 | 2,590.309 | 539.061 | 490.185 |
| Texas | 1,675.539 | 2,140.699 | 162.179 | 345.594 |
| West | 3,876.804 | 3,933.430 | 378.997 | 552.839 |
| Other homebuilding/unallocated | 177.092 | 194.389 | (2.939) | 424.472 |
| Financial Services | 388.667 | 432.994 | 158.030 | 209.955 |

The $427.4 million year-over-year decline in Other homebuilding primarily reflects the much smaller insurance release and absence of 2024’s JV-interest gain, along with 2025 impairments.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Controlled, entitled, well-located community sites | Whole company | Cornered resource | Access to exact locations, earlier delivery and potential local pricing/absorption benefit | Legal ownership, current option contracts, entitlements and sunk site work; rivals cannot use the same parcel | Each parcel builds out or is sold; option expires or is abandoned; approvals change; adjacent supply or demand erosion removes scarcity | **Time-boxed** |
| Installed large-scale amenitized active-adult communities | Whole company | Efficient scale and entry deterrence | Prospective higher margins and local demand from spreading amenity cost over a large community | Large site control, entitlement work and sunk recreational/community infrastructure that a small entrant cannot economically duplicate at low volume | Community buildout, local rival entry, substitution, amenity obsolescence or weaker active-adult demand | **Time-boxed**; benefit not separately quantified |
| Unsecured capital access relative to small/local builders | Whole company | Structural funding advantage | More reliable through-cycle land and construction funding and ability to refinance without project-level collateral | Public scale, established unsecured-note market, committed revolver and low leverage that small builders generally cannot immediately reproduce | Credit downgrade, capital-market closure, excessive leverage, covenant failure or consolidation that gives local rivals equal funding | **Structural versus small/local entrants only**; not an advantage over leading public peers |

Evidence against durability includes $126.9 million of 2025 land charges, another $65.0 million in nine-month 2026 land charges, reduced controlled lots, higher incentives, and the fact that D.R. Horton, Lennar, NVR and Toll Brothers possess comparable financing access.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Pulte, Centex, Del Webb, DiVosta and John Wieland brands | Brand preference or price premium is not quantified; Del Webb’s installed-community economics are considered separately | Demand, pricing and outcome probability |
| 875,000-plus historical deliveries | Result/head start, not a present barrier | Reputation lead only |
| Approximately 4% national share | Result mistaken for cause; low share also demonstrates fragmentation | Scale and peer comparison |
| 2021–2025 margins and reported returns | Results, not mechanisms | Starting profitability and normalization |
| National procurement and standardized plans | Capability claim; $75/square-foot cost and recent reductions lack a matched peer comparison | Gross-margin assumptions and execution risk |
| 55% of September 2026 lots optioned | Cushion and capital-risk tool; the site-specific contract barrier is already captured above | Working capital, impairments and downside risk |
| Backlog of 10,298 homes | Result mistaken for cause; orders remain cancellable | Near-term volume and cancellation risk |
| 84.9% mortgage capture | Result, not captivity; buyers can use cash or competing lenders | Financial Services volume and home-sale conversion |
| FHA/VA/USDA and GSE approvals | Necessary regulatory standing, but other qualified lenders and major builders can obtain it | Regulatory and funding risk |
| Captive mortgage, title and insurance bundle | Large peers can provide similar support; home ownership produces little repeat revenue | Conversion, incentives and segment economics |
| Customer service, design, quality and energy efficiency | Product merit unless a protected premium or preference is demonstrated | Pricing, demand and warranty risk |
| Demographic growth, housing shortage and affordability need | Market opportunity attracts competitors | Outcome probability |
| New ERP, data-driven procurement, management tenure and culture | Capability claims without evidence of an outcome rivals cannot match | Execution and operating-cost risk |
| Geographic and buyer diversification | Cushion, not a barrier | Volatility and risk |
| Cash balance and low leverage | Cushion; funding mechanism is separately classified | Funding and downside resilience |
| Third-party brokers, subcontractors and material suppliers | Support rivals can obtain | Costs, channel dependence and execution risk |
| 2026 community growth plan and future Del Webb openings | Contingent/unproven | Outcome probability and capital requirements |
| Repeated insurance-reserve releases | Accounting-estimate result, not competitive advantage | Earnings normalization and risk |
| Repurchases and dividends | Capital-allocation actions, not operating barriers | Per-share value and management assessment |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is the sustainable gross margin after incentives and land-cost resets? | Gross margin declined from 28.9% in 2024 to 26.3% in 2025 and 24.7% in nine-month 2026; Q3 incentives were 10.4%, and FY guidance is 24.5%–25.0%. [2025 10-K pp. 24–31](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm); [Q3 2026 release](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm) | Cohort margins by land vintage, incentive dollars, lot cost, build cost and geography |
| Do Del Webb and active-adult buyers actually earn superior returns? | Management calls move-up and active-adult buyers more profitable; active-adult was 22% of 2025 closings, but no brand/buyer margin or ROIC is disclosed | Margin, absorption, option revenue and invested capital by brand and buyer class |
| Is the present land pipeline value-accretive at current absorption rates? | 224,275 controlled lots, $9.4bn remaining option purchase price, $14.091bn inventory and substantial impairment/write-off history | Community-level underwriting, land vintages, expected absorption, deposits at risk and realized ROIC |
| Can community-count growth produce closings rather than just more fixed cost? | Q3 average communities rose 7%, while Q3 orders fell 6% and closings fell 9% | Orders and closings per community, sales pace, opening delays and SG&A per community |
| What is normalized insurance cost? | Releases were $81.1m, $65.0m, $130.8m, $333.9m and $42.3m in 2021–2025; September 2026 reserves were $259.8m and claims may take more than ten years | Actuarial triangles, claim frequency/severity by closing vintage, reinsurance recovery and reserve sensitivity |
| How much earnings benefit disappears with the end of Section 45L? | Total 2025 federal tax credits were $23.0m, but the filing does not isolate 45L; the statutory credit ended for homes acquired after June 30, 2026 | Company disclosure of 45L dollars by year and the effective-tax-rate bridge after expiry |
| Are buybacks producing value after accounting for the housing cycle and land needs? | Shares fell 30.6% from December 2020 to September 2026, while more than $1bn annually has recently been repurchased | Later-stage intrinsic values at each repurchase date, compared with foregone land investment and liquidity |
| Are customer-review complaints localized or indicative of a broader cost? | Review sites contain workmanship and warranty complaints; filings confirm defect categories and $259.8m of reserves but do not establish review prevalence | Warranty claims, remediation cost and satisfaction scores by division and closing cohort |
| Will the ERP conversion reduce costs without disrupting controls? | ERP implementation is a named filing risk; controls were effective at September 2026 | Milestones, spending, implementation scope, productivity measures and post-conversion control testing |
| Can Texas and West recover profitability without further land charges? | 2025 revenue and pretax income fell sharply in both regions; Q3 2026 orders remained weak in West and Texas | Community-level pricing, impairments, incentive rates, land basis and order pace in those markets |