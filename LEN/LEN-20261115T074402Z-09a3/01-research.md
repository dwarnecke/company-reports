# Lennar Corporation (NYSE: LEN) — Research stage

## Scope, valuation date, and security

**Valuation date:** November 15, 2026, America/Chicago, read from the shell at `2026-11-15 02:00:36 -06:00`.

**Security:** Lennar Corporation Class A common stock, $0.10 par value, traded on the New York Stock Exchange under **LEN**. Lennar’s Class B common stock trades as LEN.B and has ten votes per share versus one vote for Class A. The economic denominator used below includes both classes; a later per-share valuation for LEN should be tied to the Class A economic interest while recognizing its lower voting power. At August 31, 2026, Lennar had 207,876,222 Class A and 30,024,017 Class B shares outstanding, or **237,900,239 total economic shares**. No material incremental dilution beyond this count is supported by the latest filing; basic and diluted weighted-average shares were nearly identical. [Lennar, Q3 2026 Form 10-Q, cover and EPS table](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

Labels used throughout:

- **[F]** sourced fact.
- **[D]** amount derived from cited filing inputs using the PowerShell calculation.
- **[J]** analytical judgment or inference.

The calculation is reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261115T074402Z-09a3/workings/01-research-baseline.ps1). It begins with a decimal-arithmetic self-test and prints every major result.

## Principal findings

1. **The current earnings decline is economically substantial, not just an accounting artifact.** Revenue fell only modestly from FY2024 to FY2025, but home-sale gross margin declined from 22.27% to 17.68%, and TTM net income attributable to Lennar declined to $1.308 billion. Incentives rose to $62,700 per home, or 13.8% of home revenue, in FY2025. Q3 2026 gross margin was lower again at 15.8%. [F] [Lennar FY2025 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm); [Q3 2026 results, “Homebuilding Operating Results”](https://investors.lennar.com/press-releases/2026/09-16-2026-213038087).

2. **“Land-light” has changed the form, but not eliminated the cash demands or risks, of controlling land.** At August 31, 2026, Lennar owned only 11,808 homesites but controlled another 476,153. Deposits and pre-acquisition costs had risen to $7.327 billion, including $2.7 billion associated with three significant land banks and $1.3 billion with Millrose alone. [F] The operating model reduces outright land ownership and transfers some financing risk, but option deposits, maintenance payments, takedown terms, counterparty dependence, and site-specific demand risk remain. [J] [Q3 2026 Form 10-Q, Note 2 and Item 2](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

3. **The evidence supports a narrow cost advantage over small or local builders, not a demonstrated broad advantage over large national builders.** Lennar’s scale, standardized product, purchasing program, and steady subcontractor workload can lower unit cost relative to smaller competitors. However, D.R. Horton has comparable national scale, NVR uses a similarly asset-light lot-control model, and D.R. Horton, PulteGroup, and NVR all reported higher recent homebuilding gross margins. [J] That comparison weighs against treating Lennar’s size or land-light model as an unqualified terminal moat.

4. **Reported TTM owner cash flow was $760.666 million, or $3.20 per economic share, but it is not normalized earning power.** [D] It includes $497.548 million of net borrowing, a cyclically large $1.149 billion working-capital investment, and $90.001 million of net JV capital distributions. SBC is not added back. The figure is a bridge from reported results, not a forecast.

5. **Governance is controlled.** Stuart Miller beneficially owned approximately 70.2% of Class B shares and 41.9% of combined voting power as of February 11, 2026. [F] This supports continuity and long-horizon decision-making but limits outside shareholders’ influence over directors and major transactions. [J] [Lennar 2026 proxy, “Security Ownership”](https://www.sec.gov/Archives/edgar/data/920760/000119312526073504/d940888ddef14a.htm).

## Baseline operating history

All amounts are USD millions unless stated otherwise.

| Fiscal year | Revenue | Net income attributable | Net margin | Home-sale gross margin | Capex / revenue | D&A / revenue | Working-capital investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 27,130.676 | 4,430.111 | 16.33% | 26.80% | 0.24% | 0.32% | 6.09% | 0.50% |
| 2022 | 33,671.010 | 4,614.125 | 13.70% | 27.50% | 0.17% | 0.26% | 6.89% | 0.55% |
| 2023 | 34,233.366 | 3,938.511 | 11.50% | 23.29% | 0.29% | 0.32% | **(1.67%) release** | 0.47% |
| 2024 | 35,441.452 | 3,932.533 | 11.10% | 22.27% | 0.48% | 0.33% | 5.64% | 0.50% |
| 2025 | 34,186.934 | 2,078.179 | 6.08% | 17.68% | 0.55% | 0.39% | 6.98% | 0.48% |

[F/D] Sources: Lennar’s [FY2021](https://www.sec.gov/Archives/edgar/data/920760/000162828022001450/len-20211130.htm), [FY2022](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm), [FY2024](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm), and [FY2025](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) Forms 10-K, Consolidated Statements of Operations and Cash Flows and Item 7.

Working-capital investment is derived as the negative of the signed operating cash-flow changes in receivables, inventories excluding separately listed valuation adjustments, deposits and pre-acquisition costs, other assets, loans held for sale, and accounts payable and other liabilities. Land inventory and option deposits are therefore treated as operating reinvestment rather than conventional capex.

The five-year pattern shows a full housing-rate cycle: high 2021–2022 margins, a 2023 inventory release, and renewed working-capital absorption accompanied by falling margins in 2024–2025. SBC was consistently about 0.5% of revenue; it is already included in net income and is not added back to owner cash flow.

## TTM owner-cash bridge

The TTM period is the twelve months ended August 31, 2026: FY2025 plus the nine months ended August 31, 2026, less the nine months ended August 31, 2025.

| Owner-cash line | TTM amount |
|---|---:|
| Net income attributable to Lennar | 1,308.268 |
| Add: D&A | 139.594 |
| Less: capex | (126.034) |
| Less: working-capital investment | (1,148.711) |
| Less: other identified reinvestment | **90.001** |
| Add: net borrowing | 497.548 |
| **Reported, unnormalized owner cash flow** | **760.666** |
| Per total economic share | **$3.20** |

The positive $90.001 million presentation above arises because “other identified reinvestment” was negative: JV capital distributions exceeded contributions by $90.001 million. [D]

Net borrowing includes homebuilding notes, term and revolving borrowings, repayments, and Financial Services warehouse debt. Other reinvestment is cash JV contributions less capital distributions. The bridge follows the required definition; it does not use CFO less SBC less capex.

## Current operating conditions and guidance

For Q4 2026, management guided to:

- 19,500–20,500 new orders;
- 22,000–23,000 deliveries;
- average selling price of $370,000–$380,000;
- home-sale gross margin of 15.5%–16.0%;
- homebuilding SG&A of 8.7%–9.0%; and
- Financial Services operating earnings of $90–$95 million.

Full-year delivery guidance was 80,000–81,000 homes, reduced from the earlier 82,000–83,000 range. [F] In Q3, Lennar delivered 20,840 homes, received 20,879 orders, operated 1,713 active communities, and reported an order pace of 4.1 homes per community per month. Construction cost per square foot declined 6% year over year, and cycle time improved to 116 days from 126 days. These operational improvements did not prevent gross margin from declining to 15.8%, because pricing and incentives remained adverse. [F/J] [Lennar Q3 2026 results, “Guidance” and “Homebuilding Operating Results”](https://investors.lennar.com/press-releases/2026/09-16-2026-213038087).

## Business model and operating drivers

### Homebuilding

Lennar builds and sells attached and detached homes through East, Central, South Central, and West reportable segments. Revenue is generally recognized when title and possession transfer at closing. Buyers sign individual contracts and provide deposits, but may cancel for financing, timing, or rights granted by applicable law and contract. The FY2025 cancellation rate was 14%. [F]

“Everything’s Included” standardizes features and limits buyer customization. This supports purchasing scale and shorter, more repeatable construction processes, but it does not lock in repeat demand: a home purchase is infrequent, and buyers can select another builder, an existing home, or a rental.

The principal owner-cash drivers are:

- deliveries, order pace, cancellation rate, and active communities;
- selling price and incentive level;
- construction, land, financing, and option-maintenance costs;
- construction cycle time and subcontractor availability;
- homebuilding SG&A;
- inventory, land deposits, and pre-acquisition spending; and
- impairments or forfeiture of optioned sites.

### Financial Services

Financial Services originates mortgages and provides title, closing, and insurance services, principally to Lennar homebuyers. In FY2025 it originated about 55,900 mortgages totaling $20.0 billion and captured 84% of Lennar buyers where its mortgage services were offered; it completed approximately 86,300 title and closing transactions. [F]

Most mortgages are sold shortly after origination, servicing-released and generally nonrecourse, although Lennar retains customary representations and warranties. Short-duration warehouse facilities finance loans before sale. The segment’s economics depend on Lennar deliveries, capture rate, mortgage-sale spreads, hedging, title volume, and compliance or repurchase costs.

The high capture rate supports cross-selling but is not a strong switching-cost moat: the transaction ends at closing, buyers may choose outside lenders, and competing national builders operate similar captive finance businesses.

### Multifamily

Multifamily develops rental communities, generally through unconsolidated ventures, and earns development, construction, management, promote, and land-sale income. In December 2025, Lennar sold a majority interest in Quarterra to TPG, retained a minority interest, and disclosed a $1 billion TPG capital commitment. [F] The segment is small relative to homebuilding and its earnings are particularly dependent on asset sales, JV marks, and promote timing.

### Lennar Other

Lennar Other includes technology and strategic investments through LEN X and interests in Rialto investment-management vehicles. Results include equity-method income, realized gains and losses, and market-value changes. These earnings have been volatile and should be separated from recurring homebuilding economics when the later stages normalize earnings.

## Unit economics and capital intensity

FY2025 homebuilding delivered 82,583 homes and generated $32.097 billion of home-sale revenue. [F/D]

| FY2025 measure | Per delivered home |
|---|---:|
| Home-sale revenue | $388,666 |
| Home-sale cost | $319,964 |
| Gross profit | $68,702 |
| Homebuilding SG&A | $32,432 |
| Homebuilding pretax earnings | $36,512 |

The last line includes land, JV, and other homebuilding items and therefore is not a pure home-sale contribution margin. Home-sale gross profit was reduced by average sales incentives of $62,700 per home, equal to 13.8% of home revenue, versus $48,800/10.3% in FY2024 and $42,900/8.8% in FY2023. [F]

Lennar disclosed a **19.7% return on inventory in FY2025**, down materially with margin compression. [F] The metric does not capture all land-bank deposits and maintenance obligations in the same way as owned inventory, so the return on all capital committed to a homesite may be lower than an inventory-only measure. [J]

At August 31, 2026:

- owned homesites: 11,808;
- controlled homesites: 476,153;
- total: 487,961;
- controlled rather than owned: approximately 98%;
- deliveries sourced through land banks in Q3: 86%; and
- deposits and pre-acquisition costs: $7.327 billion.

[F] This permits rapid site control without buying all the land upfront, but it also makes deposit deployment, maintenance fees, and land-bank execution major owner-cash variables.

## Industry structure and competitors

U.S. homebuilding remains fragmented across national, regional, and local builders. Competition is local because land availability, entitlement, buyer preferences, labor, and pricing differ by market. Builders also compete against existing homes and rental housing.

The Census Bureau reported a September 2026 seasonally adjusted annual sales rate of 676,000 new single-family homes, 8.4 months of supply, a $400,400 median price, and a $472,800 average price. [F] [U.S. Census Bureau, New Residential Sales, September 2026](https://www.census.gov/construction/nrs/current/).

For scale context, fiscal-year deliveries divided by the Census Bureau’s 679,000 calendar-2025 new homes sold produce approximate—not definition-matched—shares of 12.16% for Lennar, 12.50% for D.R. Horton, 4.36% for PulteGroup, and 3.23% for NVR. [D] [Census 2025 annual release, Table 3](https://www.census.gov/construction/nrs/pdf/newressales_202512.pdf).

| Builder | Latest cited deliveries | Average selling price | Home gross margin | Relevant economics |
|---|---:|---:|---:|---|
| Lennar FY2025 | 82,583 | $388,666 derived | 17.7% | 98% of homesites controlled rather than owned at Aug. 2026 |
| D.R. Horton FY2025 | 84,863 | $370,400 | 21.5% | 147,000 owned and 444,900 option-controlled lots |
| PulteGroup FY2025 | 29,572 | $566,000 | 26.3% | Higher-price mix; $2.753 billion pretax income |
| NVR FY2025 | 21,915 | Not used | 21.2% | 169,250 lots controlled under LPAs; only $39.3 million of land under development |

[F] Sources: [D.R. Horton FY2025 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm); [PulteGroup FY2025 Form 10-K, Business and Item 7](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm); [NVR FY2025 Form 10-K, Business and Item 7](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm).

Entry is possible in individual local markets, but land entitlement, capital, trade relationships, and local market knowledge constrain rapid scale. These barriers support established builders collectively; they do not by themselves prove that Lennar can earn a premium return versus other national builders. NVR’s lot-purchase model and D.R. Horton’s large optioned-land portfolio also demonstrate that Lennar’s land-light concept is not unique.

## Customers and suppliers

**Customers.** Homebuyers are numerous individual purchasers. Lennar does not identify a material single-customer concentration. Absence of concentration is inferred from the transaction model rather than supported by an explicit “no customer exceeds 10%” disclosure. [J] Buyers have substantial bargaining power when affordability deteriorates because homes are discretionary, high-value purchases with many new, existing, and rental substitutes. Rising incentives show Lennar has recently borne part of that pressure.

**Suppliers and trades.** Lennar subcontracts virtually all home construction. Subcontractor terms generally permit adjustment of prices and schedules, but Lennar remains primarily responsible to buyers for construction quality and warranty obligations. [F] Scale supports purchasing and trade scheduling, while local trade shortages, wage pressure, and workmanship variation remain risks.

**Land-bank concentration.** Three significant land banks accounted for $2.7 billion of deposits and pre-acquisition costs at August 31, 2026; Millrose accounted for $1.3 billion. [F] Lennar says alternative land-bank arrangements can be established, but substitutability in the long run does not remove the short-run exposure of existing deposits and contracted communities. [J]

**Financing channels.** Financial Services depends on warehouse lenders and secondary mortgage buyers. Facilities are generally short-term and must be renewed, although associated loans are usually sold quickly.

## Millrose and the land-bank transition

In February 2025, Lennar transferred approximately $5.6 billion of land and $1.0 billion of cash to Millrose, including approximately $584 million of Lennar option deposits, and distributed about 80% of Millrose’s stock to Lennar shareholders. Millrose supplies homesites to Lennar under option arrangements with monthly payments. [F]

Lennar exchanged its remaining Millrose interest for 8,049,594 Lennar Class A shares in November 2025 and recorded a $156.076 million loss. Stuart Miller has significant but less-than-majority Millrose voting power; Lennar reported that no Lennar employee or director serves as a Millrose director or employee. [F]

The filing expressly warns that Millrose’s inability or unwillingness to perform could cause operational difficulties or losses. This is a material counterparty and governance question, not merely a financing presentation issue.

## Balance sheet, debt, and excess assets

### Cash and investment assets at August 31, 2026

| Item | Amount | Treatment |
|---|---:|---|
| Unrestricted cash | 1,426.451 | [F] Reported across segments |
| Minimum operating cash | (1,000.000) | [J] 3.1% of TTM revenue; allows for seasonality, closings, margin calls, and working-capital needs |
| **Estimated excess cash** | **426.451** | [D/J] Latest reported-date estimate |
| Restricted cash | 72.439 | [F] Excluded |
| Public/other equity securities | 131.350 | [F] $58.693 million quoted; $72.657 million without readily available market values |
| Available-for-sale securities | 38.804 | [F] Non-cash investment asset |
| Lennar Other unconsolidated investments | 363.379 | [F] Includes about $131.3 million Rialto and $232.1 million technology/equity-method interests |
| **Total Lennar Other investment assets** | **533.533** | [D] Candidate for separate valuation, not assumed realizable at book value |

The $1.0 billion minimum cash balance is a judgment, not management guidance. Investment assets may be non-core but are not equivalent to cash: liquidity, taxes, strategic restrictions, and realizable values are not fully disclosed. Multifamily and Homebuilding JV interests are operating assets and are not classified as excess. Financial Services held-to-maturity securities are also operating and substantially debt-funded.

### Debt

Reported debt at August 31, 2026 was **$5.882 billion**:

- Homebuilding debt: $4.297 billion;
- Financial Services debt: $1.584 billion.

Major Homebuilding obligations included:

| Instrument | Principal/carrying amount | Maturity |
|---|---:|---|
| Revolving borrowings | 650.000 | Facility subsequently extended; see below |
| Term loan, net | 1,705.202 | May 2028, with option to May 2029 |
| 5.00% senior notes | 350.302 | 2027 |
| 4.75% senior notes | 699.279 | 2027 |
| 5.20% senior notes | 695.104 | 2030 |
| Mortgages and other debt | 197.364 | Various |

Fixed-rate contractual principal maturities disclosed at August 31 were approximately $22.1 million in the remainder of FY2026, $1.191 billion in FY2027, $12.3 million in 2028, $11.5 million in 2029, $701.5 million in 2030, and $9.3 million in 2031. Variable-rate borrowings included $650 million then shown in the FY2026 column and $1.710 billion in 2028. [F] Financial Services debt consisted principally of $1.449 billion of residential warehouse borrowings, plus $20.6 million of LMF debt and $114.9 million of CMBS-related debt.

Two post-quarter events materially change the financing snapshot:

- On October 15, 2026, Lennar issued $300 million of 5.70% notes due 2029 and $300 million of 5.95% notes due 2032. [Lennar October 15, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526422909/d11207d8k.htm).
- On October 26, 2026, Lennar increased its term loan by $40 million to $1.75 billion and amended its revolver to $3.795 billion of commitments, with $3.545 billion extending to November 2031 and an accordion to $4.545 billion. [Lennar October 26, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm).

Adding the $640 million of October principal to the August debt produces **$6.522 billion pro forma debt before uses or repayments**. [D] Gross proceeds also add cash until used, so the new debt and cash must not both be treated as net value adjustments. The November 15 cash balance and final use of proceeds are not yet publicly established.

## Non-recurring and volatile items

Amounts are pre-tax unless stated. Valuation adjustments are shown even where cyclic impairments may recur; their inclusion here identifies items for later normalization rather than asserting that they will never recur.

| Period | Item and income-statement/cash-flow location | Amount | Treatment note |
|---|---|---:|---|
| FY2021 | Public technology investment mark, Lennar Other | +510.802 | Market-value gain |
| FY2021 | SunStreet solar sale gain | +158.069 | Asset-sale gain |
| FY2021 | Other realized investment gains | +11.705 | Non-operating/volatile |
| FY2021 | Valuation adjustments and write-offs, cash-flow reconciliation | (25.696) | Aggregate |
| FY2022 | Public technology investment mark | (655.094) | Principal component of $672.212 million aggregate Lennar Other investment loss |
| FY2022 | Valuation adjustments and write-offs | (110.693) | Includes $33.6 million community impairments, $18.1 million backlog impairments, and $47.9 million deposit write-offs; components overlap aggregate |
| FY2022 | Financial Services litigation accrual | (35.500) | Legal charge |
| FY2023 | Public technology investment mark | (50.162) | Market-value loss |
| FY2023 | Non-public technology write-off | (65.000) | Investment write-off |
| FY2023 | JV impairment | (36.800) | Included within/overlapping the $125.338 million aggregate valuation/write-offs |
| FY2023 | Debt-retirement gain | +9.611 | Financing gain |
| FY2024 | Public technology investment mark | +25.180 | Market-value gain |
| FY2024 | Technology investment sale gain | +46.500 | Realized gain |
| FY2024 | Multifamily LMV I sale gain | +179.000 | Asset-sale gain |
| FY2024 | Multifamily non-core asset write-down | (90.000) | Included within broader valuation adjustments |
| FY2024 | Valuation adjustments and write-offs | (143.265) | Aggregate; subcomponents must not be added again |
| FY2024 | Debt-retirement gain | +0.825 | Financing gain |
| FY2025 | Technology/public investment marks | +130.166 | Market-value gain |
| FY2025 | Millrose share-exchange loss | (156.076) | Transaction loss |
| FY2025 | Non-public technology write-off | (33.000) | Investment write-off |
| FY2025 | Gains on sales of investments/unconsolidated interests | +35.900 | Realized gain |
| FY2025 | Gains on other asset and loan sales | +77.737 | Asset-sale gains |
| FY2025 | Valuation adjustments and write-offs | (246.220) | Aggregate, including $185.204 million home inventory, $4.891 million land, $23.082 million deposits, $2.113 million FS loans, and $23.216 million Multifamily JV adjustments |
| TTM Aug. 2026 | Valuation adjustments and write-offs | **(323.249)** | [D] FY2025 + 9M26 − 9M25 |
| TTM Aug. 2026 | Public/technology marks | **+61.137** | [D] Net gain |
| TTM Aug. 2026 | Aggregate technology/other investment result | **+48.570** | [D] Net gain after other components |
| TTM Aug. 2026 | Millrose exchange loss | **(156.076)** | Remains in TTM because it occurred in Q4 FY2025 |
| TTM Aug. 2026 | Financial Services litigation-accrual reversal | **+39.200** | Court-judgment-related benefit |
| TTM Aug. 2026 | Gains on investment/asset sales | **+48.058** | [D] |

Sources: the Statements of Cash Flows, Lennar Other, investments, inventory, and segment notes in the five annual filings and latest 10-Q. The filings do not isolate a tax effect for every item, so after-tax normalization cannot yet be established item by item.

## Management, incentives, and capital allocation

Stuart Miller is Executive Chairman and CEO. Jonathan Jaffe retired on December 31, 2025 after 42 years with Lennar, and the company did not plan a direct replacement. Diane Bessette is CFO. [F]

The CEO’s annual cash incentive is based on pretax income after a 7.3% charge on tangible capital, at 0.20% of that result and capped at $7 million; the FY2025 payout was $2.766 million. Long-term performance equity uses four equally weighted measures: relative gross profit percentage, return on tangible capital, total shareholder return, and debt/EBITDA over three years. [F] The structure includes both operating return and balance-sheet discipline, although retirement eligibility can accelerate service-based vesting.

From FY2021 through FY2025, Lennar used cash as follows:

| Use/source | Cumulative amount |
|---|---:|
| Share repurchases | 7,717.065 |
| Dividends | 2,248.156 |
| Capex | 582.317 |
| JV contributions less distributions | 363.022 |
| Net debt borrowing | **(1,609.279)**, i.e. net repayment |
| FY2025 Rausch acquisition | 254.492 |

[D] During the first nine months of FY2026, Lennar spent another $992.697 million on repurchases and $365.938 million on dividends. [F]

The historical record combines substantial shareholder distributions and net debt repayment with a large shift from owned land to contractual land control. However, falling gross margin and return on inventory show that the recent operating return on committed capital deteriorated despite the balance-sheet transition.

## Governance, ownership, and audit

Class B’s ten votes per share give Stuart Miller effective control without majority economic ownership. As of February 11, 2026, he beneficially owned approximately 2.395 million Class A and 21.852 million Class B shares, representing 70.2% of Class B and 41.9% of combined voting power. Vanguard owned approximately 27.369 million Class A shares, BlackRock 16.936 million Class A, and GAMCO 1.724 million Class B. [F]

Millrose is the most important related governance exposure. Miller’s voting interest is significant but below a majority, and Lennar does not supply directors or employees to Millrose. Nevertheless, Lennar depends on Millrose for a meaningful portion of its homesites and deposits.

Deloitte issued unqualified opinions on the FY2025 financial statements and internal control over financial reporting. Its critical audit matter addressed management’s determination of whether Lennar is the primary beneficiary of certain land-bank arrangements, including Millrose. [F] No restatement or material weakness was disclosed. [Lennar FY2025 Form 10-K, “Reports of Independent Registered Public Accounting Firm”](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm).

## Litigation and regulation

Lennar reports ordinary-course construction defect, warranty, contract, employment, environmental, and other claims. It states that these proceedings are not expected to have a material adverse effect on overall financial position, although an individual matter can materially affect a reporting period. [F]

The warranty reserve was $345.525 million at August 31, 2026, down from $422.885 million at the prior fiscal year end. Nine-month additions were $135.752 million and payments were $186.004 million, with a $4.814 million favorable estimate adjustment. [F] Because Lennar subcontracts virtually all construction but remains responsible to buyers, reserve adequacy and defect frequency are more informative than subcontracting alone.

Homebuilding is subject to zoning, entitlement, building, environmental, energy-efficiency, infrastructure, and permitting rules. Delays can raise interest, option, and construction costs or make a site uneconomic. Mortgage and title operations require federal and state lending, fair-lending, consumer-protection, FHA/VA, privacy, and title licenses. Wage, worker-classification, and joint-employer rules can affect subcontractor economics.

The filings do not quantify a specific pending rule change expected to have a material economic effect. The 2025 federal tax legislation was not material to FY2025, and management was still evaluating future effects. New expense-disaggregation accounting requirements beginning in FY2028 affect disclosure, not the underlying economics.

## Outside evidence and contrary leads

These sources are not used to set assumptions, outcomes, or probabilities.

- [HousingWire, “Lennar’s land-bank exposure”](https://www.housingwire.com/articles/lennar-land-bank-exposure/) raised questions about land-bank fees and Millrose purchase obligations. The article’s full economics could not be independently established, but the primary filings confirm $7.327 billion of deposits/pre-acquisition costs, $2.7 billion tied to three significant banks, and continuing maintenance payments. **Disposition:** topic confirmed; the undisclosed fee burden remains unresolved.

- [Associated Press, February 2025](https://apnews.com/article/70ae4e5c64e81cbcf0f381ae47dd507c) reported analyst concern that order growth achieved through incentives could pressure margins. Primary filings subsequently confirmed both rising incentives and declining gross margins. Analyst ratings, estimates, and targets were not used.

- Customer posts include both severe warranty complaints and acceptable experiences: [Reddit construction/warranty complaint](https://www.reddit.com/r/Homebuilding/comments/1qqbpnr/be_very_careful_when_buying_lennar_homes/) and [mixed first-time buyer discussion](https://www.reddit.com/r/FirstTimeHomeBuyer/comments/1j8vbro/what_is_your_experience_with_lennar/). These anecdotes are unrepresentative and unverified. They identify local subcontractor quality and warranty responsiveness as questions; the primary evidence is Lennar’s warranty reserve and its admission that it remains responsible for subcontracted construction.

- [Indeed construction-manager reviews](https://www.indeed.com/cmp/Lennar-e9dbb56c/reviews?fcountry=US&fjobtitle=Construction+Manager) include claims of turnover and uneven local management. These are selection-biased and not verifiable as company-wide facts. They enter only as a lead for examining cycle time, defect rates, and employee turnover.

## Source register

All URLs were accessed or rechecked on **November 15, 2026 at 02:00 CST**.

| Publisher and title | Precise locator |
|---|---|
| SEC/Lennar, [Form 10-Q for quarter ended August 31, 2026](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Cover; financial statements pp. 3–6; Notes 2–10 pp. 8–29; MD&A pp. 31–46; Part II pp. 48–49 |
| SEC/Lennar, [Form 10-K for year ended November 30, 2025](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) | Items 1 and 1A pp. 1–20; MD&A pp. 27–46; statements pp. 49–54; Notes pp. 55–88; segment table in Note 18 |
| SEC/Lennar, [Form 10-K for year ended November 30, 2024](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm) | Consolidated statements, cash flows, MD&A, inventory and investment notes |
| SEC/Lennar, [Form 10-K for year ended November 30, 2023](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm) | Consolidated statements, cash flows, MD&A, inventory and investment notes |
| SEC/Lennar, [Form 10-K for year ended November 30, 2022](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm) | Consolidated statements pp. 49–53; cash flows; MD&A; inventory, litigation, and investment notes |
| SEC/Lennar, [Form 10-K for year ended November 30, 2021](https://www.sec.gov/Archives/edgar/data/920760/000162828022001450/len-20211130.htm) | Consolidated statements, cash flows, MD&A, and investment notes |
| SEC/Lennar, [2026 definitive proxy](https://www.sec.gov/Archives/edgar/data/920760/000119312526073504/d940888ddef14a.htm) | Security Ownership; Corporate Governance; Executive Compensation; Related-Party Transactions |
| Lennar, [Q3 2026 operating results and guidance](https://investors.lennar.com/press-releases/2026/09-16-2026-213038087) | “Homebuilding Operating Results,” “Financial Services,” and “Guidance” |
| SEC/Lennar, [October 15, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/920760/000119312526422909/d11207d8k.htm) | Item 8.01, senior-note issuance |
| SEC/Lennar, [October 26, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm) | Item 1.01, revolver and term-loan amendments |
| U.S. Census Bureau, [New Residential Sales, September 2026](https://www.census.gov/construction/nrs/current/) | Sales rate, inventory/supply, median and average price tables |
| U.S. Census Bureau, [New Residential Sales, December 2025](https://www.census.gov/construction/nrs/pdf/newressales_202512.pdf) | Table 3, annual homes sold |
| SEC/D.R. Horton, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm) | Items 1 and 7; closings, ASP, gross margin, and lot-position tables |
| SEC/PulteGroup, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) | Business and Item 7; closings, ASP, gross margin, and pretax income |
| SEC/NVR, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm) | Business and Item 7; settlements, gross margin, LPAs, deposits, and developed land |
| Associated Press, [Lennar incentives and margin discussion](https://apnews.com/article/70ae4e5c64e81cbcf0f381ae47dd507c) | Analyst and industry discussion; used only as a lead |
| HousingWire, [Lennar land-bank exposure](https://www.housingwire.com/articles/lennar-land-bank-exposure/) | Land-bank fee and obligation discussion; used only as a lead |
| Reddit and Indeed discussions linked above | Customer and employee anecdotes; unverified and selection-biased |

## Required closing tables

### Baseline

| Line | Latest fiscal year FY2025 | Current YTD 9M FY2026 | Prior-year YTD 9M FY2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 34,186.934 | 22,605.467 | 24,819.325 | **31,973.076** |
| Net income attributable to Lennar/common | 2,078.179 | 818.031 | 1,587.942 | **1,308.268** |
| Depreciation and amortization | 134.310 | 104.610 | 99.326 | **139.594** |
| Capex | 188.629 | 40.829 | 103.424 | **126.034** |
| Working-capital investment | 2,386.910 | 2,282.956 | 3,521.155 | **1,148.711** |
| Share-based compensation, memorandum only | 163.494 | 117.907 | 138.363 | **143.038** |
| Net borrowing | 1,711.492 | 10.286 | 1,224.230 | **497.548** |
| Other identified reinvestment: JV contributions less distributions | (27.823) | (94.761) | (32.583) | **(90.001)** |
| Reported/unnormalized owner cash flow | — | — | — | **760.666** |
| Owner cash per 237.900 million economic shares | — | — | — | **$3.20** |

[F/D] Source: Lennar FY2025 Form 10-K and Q3 2026 Form 10-Q, Consolidated Statements of Operations and Cash Flows. Every TTM figure equals FY2025 + 9M FY2026 − 9M FY2025 and was rechecked by script.

### Segments

| Segment | Revenue, FY2025 | Revenue, FY2024 | Operating income, FY2025 | Operating income, FY2024 |
|---|---:|---:|---:|---:|
| East | 6,970.209 | 8,254.602 | 703.831 | 1,599.920 |
| Central | 7,756.137 | 7,875.356 | 668.055 | 1,082.838 |
| South Central | 5,604.429 | 4,787.125 | 493.114 | 753.722 |
| West | 11,909.080 | 12,955.853 | 1,116.257 | 1,857.870 |
| Homebuilding Other/reconciliation | 26.825 | 33.490 | 33.995 | 47.902 |
| Financial Services | 1,198.197 | 1,109.263 | 612.466 | 577.184 |
| Multifamily | 680.627 | 411.537 | (75.455) | 42.635 |
| Lennar Other | 41.430 | 14.226 | (19.099) | (47.967) |
| Corporate/unallocated | — | — | (719.301) | (729.196) |
| **Total** | **34,186.934** | **35,441.452** | **2,813.863** | **5,184.908** |

“Operating income” above is the filing’s segment measure, **earnings before income taxes**. Corporate/unallocated is principally corporate G&A and charitable expense. [F] Source: FY2025 Form 10-K, Note 18 segment table.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| National purchasing, standardized product, and even-flow trade scheduling | Whole company/homebuilding segments | Cost advantage | Lower material, trade, cycle-time, and overhead cost per home than smaller/local builders; Q3 2026 cost/sq. ft. fell 6% and cycle time improved to 116 days | Current delivery volume, national purchasing arrangements, standardized specifications, and reliable subcontractor workload that a small builder cannot offer | Volume falls below scale; suppliers/trades reprice; local execution deteriorates; technology or purchasing aggregators let smaller rivals match terms | **Structural, but narrow:** likely beyond year 10 versus small/local builders if volume is maintained; not demonstrated versus D.R. Horton, Pulte, or NVR |
| Exclusive contractual control of specific entitled or strategically located homesites | Whole company/homebuilding segments | Cornered resource | Access to particular scarce locations without paying the full land price upfront | Issued options, purchase agreements, entitlements, and deposits covering 476,153 controlled sites; another builder cannot use the same parcel while Lennar’s contract remains effective | Each contract ends at exercise, sale, expiry, forfeiture, renegotiation, impairment, or depletion; demand can also shift away from the site | **Time-boxed**, parcel by parcel; portfolio replenishment is not assumed to be a permanent moat |

Evidence against durability: D.R. Horton has comparable purchasing scale; NVR and D.R. Horton use extensive lot-control agreements; national peers recently reported higher gross margins; rising incentives and land-bank deposits can absorb the benefit. The principal erosion channels are rival scale, imitation, supplier/trade repricing, counterparty failure, site-specific demand changes, deposit forfeiture, and execution failure.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Lennar’s size, delivery count, market share, backlog, or installed base | Result mistaken for cause | Evidence of present scale; only the procurement and scheduling mechanism enters the moat analysis |
| “Everything’s Included” and product quality | Product merit without a measured protected price premium | Price, incentives, construction cost, cancellation rate, and outcome execution |
| Lennar brand and customer trust | No sourced price premium or durable preference; customer anecdotes are mixed | Demand, incentive requirements, warranty costs, and execution risk |
| LEN X, technology investments, consumer insights, and the “Lennar Machine” | Capability claim without evidence of proprietary data or results rivals cannot match | Operating-efficiency assumptions only after measurable evidence |
| Financial Services’ 84% mortgage capture | Captive cross-sell tied to a one-time home closing; buyers may choose another lender and rivals have captive finance arms | Segment earnings and attachment-rate assumptions |
| Millrose, HOPP’R, and third-party land banks | Support rivals can obtain; NVR and D.R. Horton demonstrate alternative lot-control structures | Funding, counterparty, deposit, fee, and working-capital risk |
| 98% controlled land / “land-light” label | Result/capital structure, not a barrier by itself | Working capital, impairment risk, funding, and return on committed capital |
| U.S. housing shortage, affordability gap, or demographic demand | Market opportunity attracts competitors | Industry demand and later outcome assumptions |
| Homebuilding, mortgage, title, multifamily, and investment diversification | Cushion; reduces dependence but blocks no competitor | Funding resilience and risk |
| Mortgage, title, contractor, and local building licenses | Regulatory requirements competitors can obtain | Compliance cost and operating risk |
| Patents, trademarks, and trade names | No material economic exclusivity or protected product economics established | Nowhere unless a later filing identifies protected cash flow |
| Management experience, culture, talent, R&D, and capex | Capability claim absent a demonstrated hard-to-copy result | Execution assessment and incentive evaluation |
| Liquidity, investment-grade access, revolver capacity | Cushion/funding; no evidence of a financing cost rivals cannot match | Liquidity and refinancing risk |
| More than one million homes built / long operating history | Head start or result; completed buyers are not contractually locked into repeat purchases | Reputation and execution evidence, not terminal return |
| Falling construction cost and shorter cycle time | Product/process result not yet shown to be unavailable to national rivals | Current margins and potential operating efficiency |
| Rausch acquisition and other local market expansion | Acquired capability/market access, not demonstrated exclusivity | Reinvestment return and integration risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Where do margins and cash conversion stabilize after FY2026? | FY2025 home-sale gross margin fell to 17.68%; Q3 2026 was 15.8%; Q4 guide was 15.5%–16.0%. Incentives remained about 12% in Q3. [FY2025 10-K; Q3 release] | FY2026 10-K and subsequent quarters showing price, incentive, construction-cost, SG&A, and impairment trends |
| What is the all-in economic cost of land-light control? | $7.327 billion of deposits/pre-acquisition costs, monthly maintenance payments, and rising operating cash investment; detailed per-lot fees and escalation terms are not disclosed. [Q3 2026 10-Q, Note 2] | Cohort-level disclosure of deposits, maintenance fees, takedown prices/escalators, forfeitures, and return per controlled versus owned homesite |
| How concentrated and replaceable are Millrose and the three largest land banks? | Three banks represent $2.7 billion of deposits; Millrose alone $1.3 billion. Lennar says providers are replaceable but warns Millrose failure could cause losses. [Q3 2026 10-Q] | Counterparty-level sites, maturities, fee terms, defaults, and transferred/forfeited deposit history |
| Does Lennar retain a measurable cost advantage over other national builders? | Q3 cost/sq. ft. fell 6% and cycle improved, but Lennar’s recent gross margin trails D.R. Horton, Pulte, and NVR. | Comparable cost/sq. ft., cycle time, land-bank fees, warranty cost, and margin by matched market/product |
| Are high incentives producing profitable incremental orders or postponing demand adjustment? | FY2025 incentives reached $62,700/home and 13.8% of revenue; gross margin and return on inventory declined. | Order-cohort disclosure covering net price, incentive, cancellation, mortgage buydown cost, closing rate, and contribution margin |
| Are warranty and construction-quality costs adequately reserved? | Reserve was $345.525 million; Lennar remains responsible for subcontracted work. External reviews are mixed and unrepresentative. | Defect claims and payments per delivery, reserve loss development, severity by market, and independent quality data |
| What are actual cash and net debt after the October financings and Q4 closings? | August debt was $5.882 billion; October added $640 million principal, but proceeds and subsequent working-capital movements are unknown. | FY2026 balance sheet, cash-flow statement, and debt footnote |
| What value is realizable from LEN X, Rialto, Quarterra, and other non-core investments? | Lennar Other investment book values total $533.533 million, but much is unquoted or equity-method. | Third-party sales, distributions, audited NAVs, quoted values, taxes, and restrictions |
| Will local regulation or labor/material constraints materially change land availability or cost? | Permitting, zoning, energy, environmental, and trade availability are material risks, but no single pending rule was quantified. | Final enacted local rules, entitlement timelines, fee schedules, and market-level labor/material data |