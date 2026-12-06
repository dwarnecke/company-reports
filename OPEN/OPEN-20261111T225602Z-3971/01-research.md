# Opendoor Technologies Inc. (NASDAQ: OPEN) — Research

## Scope, valuation date, and security

**Valuation date — sourced fact:** November 11, 2026, obtained from PowerShell `Get-Date` at 17:10:32 Central Time.

**Security — sourced fact:** OPEN identifies **Opendoor Technologies Inc. common stock, par value $0.0001 per share**, listed on the **Nasdaq Stock Market**. Opendoor has one class of common stock, with one vote per share. Its Series K, A, and Z warrants trade separately as OPENW, OPENL, and OPENZ and are not the security being valued. There were 930,238,919 common shares outstanding on October 29, 2026. [Opendoor, Q3 2026 Form 10-Q, cover page, lines 18–65](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

All monetary figures below are USD millions unless stated otherwise. “Sourced fact” identifies a reported amount; “derived” identifies arithmetic from disclosed inputs; “judgment” identifies an analytical convention rather than a company disclosure. No market quote, analyst estimate, rating, target price, or reverse DCF was used.

The filing review spans fiscal 2021–2025 through comparative financial statements in the 2022, 2023, and 2025 Forms 10-K, plus the latest Q3 2026 Form 10-Q and 2026 proxy.

## Baseline financial inputs

### Trailing twelve months

The TTM period is October 1, 2025 through September 30, 2026. Every line uses:

\[
\text{TTM}=\text{FY 2025}+9M 2026-9M 2025
\]

The revenue and net-income inputs come from the consolidated operations and segment tables; D&A, capex, and working-capital components come from the cash-flow statements. [2025 Form 10-K, consolidated statements, lines 2,577–2,596 and 2,800–2,836](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 2026 Form 10-Q, statements and cash flows, lines 255–277 and 503–536; segment table, lines 1,587–1,624](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

| Line | FY 2025 | 9M 2026 | 9M 2025 | TTM | Status |
|---|---:|---:|---:|---:|---|
| Revenue | 4,371 | 2,625 | 3,635 | **3,361** | Derived |
| Net income attributable to common | (1,300) | (553) | (204) | **(1,649)** | Derived |
| D&A | 44 | 24 | 33 | **35** | Derived |
| Capital expenditures | 12 | 13 | 9 | **16** | Derived |
| Working-capital investment | (1,155) | 1,697 | (1,045) | **1,587** | Derived |

Working-capital investment is the negative of the cash-flow contribution from escrow receivable, real-estate inventory, other current assets, accounts payable/accruals, interest payable, and lease liabilities. Mortgage loans originated for sale are kept outside this operating working-capital bridge.

The disclosed component checks were:

- FY 2025 cash contribution: `2 + 1,172 - 9 - 7 - 2 - 1 = 1,155`; therefore investment was **(1,155)**.
- 9M 2026 cash contribution: `-10 - 1,703 + 38 - 26 + 5 - 1 = -1,697`; therefore investment was **1,697**.
- 9M 2025 cash contribution: `-3 + 1,054 - 15 + 4 + 6 - 1 = 1,045`; therefore investment was **(1,045)**.
- TTM recheck: `-1,155 + 1,697 - (-1,045) = 1,587`. Of this amount, approximately **1,585** was inventory investment and **2** the net of the other accounts.

### Raw owner-cash-flow bridge

This is a baseline—not normalized earnings—because the TTM loss contains material financing and compensation items discussed below.

| Owner-cash-flow component | TTM |
|---|---:|
| Net income attributable to common | (1,649) |
| Plus D&A | 35 |
| Less capex | (16) |
| Less working-capital investment | (1,587) |
| Less other identified reinvestment | (15) |
| Plus net borrowing | 358 |
| **Raw, unnormalized owner cash flow** | **(2,874)** |

**Derived:** Net borrowing was `FY 2025 (1,906) + 9M 2026 1,755 - 9M 2025 (509) = 358`. Other reinvestment was the $10 million Doma transaction plus $5 million private-company SAFE investment, net of comparative-period amounts.

SBC is already included in net income and is **not added back**. Debt is included through net borrowing here and must not be counted a second time in a later owner-cash-flow model. If the $73 million investment balance is separately valued, its associated reinvestment must likewise be counted only once.

### Five-year history

| FY | Revenue | Gross margin | Net margin | D&A / revenue | Capex / revenue | Capex / D&A | WC investment / revenue | SBC / revenue | Homes sold | Revenue / home | Gross profit / home | Contribution / home | Contribution margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 8,021 | 9.10% | (8.25%) | 0.59% | 0.41% | 70.21% | 71.36% | 6.68% | 21,725 | $369.2k | $33.6k | $24.2k | 6.5% |
| 2022 | 15,567 | 4.28% | (8.69%) | 0.53% | 0.24% | 44.58% | (6.14%) | 1.10% | 39,183 | $397.3k | $17.0k | $13.4k | 3.4% |
| 2023 | 6,946 | 7.01% | (3.96%) | 0.94% | 0.53% | 56.92% | (36.81%) | 1.81% | 18,708 | $371.3k | $26.0k | **$(13.8)k** | (3.7%) |
| 2024 | 5,153 | 8.40% | (7.61%) | 0.93% | 0.49% | 52.08% | 8.33% | 2.21% | 13,593 | $379.1k | $31.9k | $17.8k | 4.7% |
| 2025 | 4,371 | 8.01% | (29.74%) | 1.01% | 0.27% | 27.27% | (26.42%) | 3.64% | 11,791 | $370.7k | $29.7k | $12.7k | 3.4% |

**Sources and status:** Revenue, gross profit, net loss, D&A, capex, SBC, and working-capital accounts are sourced facts; ratios and per-home figures are derived. Contribution profit was $525 million, $525 million, $(258) million, $242 million, and $150 million in 2021–2025. [2025 Form 10-K, contribution reconciliation, lines 1,738–1,754; cash flow statement, lines 2,800–2,836](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [2023 Form 10-K, inventory and comparative statements, including lines 2,997–3,007](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm); [2022 Form 10-K, results table, lines 1,654–1,701](https://www.sec.gov/Archives/edgar/data/1801169/000180116923000024/open-20221231.htm).

The record shows unusually high operating cyclicality. Revenue peaked at $15.6 billion in 2022 and fell 72% by 2025. Contribution margin ranged from 6.5% to negative 3.7%, while working capital swung between a $5.7 billion investment in 2021 and a $2.6 billion release in 2023. These are sourced trends and derived ratios, not forecasts.

### Current company guidance

For Q4 2026, management guided to at least 40% year-over-year revenue growth, a sequential decline in contribution-profit dollars, adjusted EBITDA loss of $70–$85 million, and approximately $90 million of SBC. Management continued to target adjusted-net-income breakeven on a twelve-month-forward basis by year-end 2026. These are **company guidance and targets**, not adopted assumptions. [Opendoor, “Third Quarter 2026 Financial Results,” Outlook and selected highlights](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results).

## One-offs and normalization record

Inventory valuation adjustments are shown because they are large and timing-sensitive, but they are a recurring manifestation of Opendoor’s core inventory risk and should not automatically be normalized away.

| Period | Item inside reported results | Amount | Reported location or treatment |
|---|---|---:|---|
| 2021 | Inventory valuation adjustment | 56 | Cost of revenue; recurring core risk |
| 2021 | Long-lived-asset impairment | 4 | G&A / technology and development |
| 2021 | Derivative and warrant fair-value gain | 12 | Non-operating income |
| 2021 | Equity-security fair-value gain | 35 | Other income |
| 2021 | SBC | 536 | Operating expenses; included approximately $290 million of market-condition awards; not added back in owner cash flow |
| 2022 | Inventory valuation adjustment | 737 | Cost of revenue; recurring core risk |
| 2022 | Goodwill impairment | 60 | Separate operating line |
| 2022 | Restructuring | 17 | Separate operating line |
| 2022 | FTC contingency and related expense | 46 | G&A; final cash redress was $62 million |
| 2022 | Debt-extinguishment loss | 25 | Non-operating |
| 2022 | Long-lived-asset impairment | 3 | Operating expenses |
| 2022 | Equity-security fair-value loss | 35 | Other income/expense |
| 2022 | SBC | 171 | Included a $57 million reversal following Eric Wu’s resignation |
| 2023 | Inventory valuation adjustment | 65 | Cost of revenue; recurring core risk |
| 2023 | Restructuring | 14 | Operating expenses |
| 2023 | Long-lived-asset impairment | 10 | Operating expenses |
| 2023 | Net debt-extinguishment gain | 216 | Principally $225 million convert repurchase gain, partly offset by facility losses |
| 2023 | Equity-security fair-value loss | 1 | Other income/expense |
| 2024 | Inventory valuation adjustment | 57 | Cost of revenue; recurring core risk |
| 2024 | Restructuring | 17 | Operating expenses |
| 2024 | Long-lived-asset impairment | 7 | Operating expenses |
| 2024 | Debt-extinguishment loss | 2 | Non-operating |
| 2024 | Mainstay deconsolidation gain | 14 | Other income |
| 2024 | Equity-security fair-value loss | 7 | Other income/expense |
| 2024 | Legal contingency and related expense | 5 | Operating expenses |
| 2025 | Inventory valuation adjustment | 57 | Cost of revenue; recurring core risk |
| 2025 | Restructuring | 10 | Operating expenses |
| 2025 | Long-lived-asset impairment | 4 | Operating expenses |
| 2025 | Net debt-extinguishment loss | 924 | $933 million loss, partly offset by a $10 million gain and other facility effects |
| 2025 | Equity-security fair-value loss | 3 | Other income/expense |
| 2025 | CEO cash make-whole provision | 5 | Operating expense |
| TTM | Inventory valuation adjustment | **85** | Derived: `57 + 76 - 48`; recurring core risk |
| TTM | Restructuring | **3** | Derived: `10 + 3 - 10` |
| TTM | Long-lived-asset impairment | **4** | Derived: `4 + 5 - 5` |
| TTM | Debt-extinguishment loss | **934** | Derived: `924 + 1 - (-9)` |
| TTM | Equity-security fair-value adjustment | **0** | Derived: `3 + 0 - 3` |
| TTM | CEO cash make-whole provision | **14** | Derived: `5 + 9 - 0` |
| TTM | SBC | **452** | Derived: `159 + 347 - 54`; includes $301 million of 9M 2026 market-condition SBC |

The latest comparative amounts appear in the 2025 non-GAAP reconciliation and Q3 2026 comparative reconciliation. [2025 Form 10-K, lines 1,811–1,856](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 2026 Form 10-Q, lines 1,928–1,967 and 2,087–2,164](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm). The 2021–2023 inventory adjustments were $56 million, $737 million, and $65 million. [2023 Form 10-K, Note 2, lines 2,997–3,007](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm).

## Balance sheet, debt, excess assets, and shares

### Latest balance sheet

At September 30, 2026, Opendoor reported:

| Item | Amount | Status |
|---|---:|---|
| Unrestricted cash | 910 | Sourced |
| Restricted cash | 98 | Sourced; excluded from excess assets |
| Real-estate inventory | 2,568 | Sourced |
| Total assets | 3,740 | Sourced |
| Asset-backed debt, carrying value | 2,364 | Sourced |
| Convertible debt, carrying value | 698 | Sourced |
| Total debt carrying value | **3,062** | Derived |
| Total liabilities | 3,148 | Sourced |
| Shareholders’ equity | 592 | Sourced |

The consolidated financing VIEs held $2.666 billion of assets and $2.412 billion of liabilities. Their creditors generally lack recourse to the parent solely by being VIE creditors, subject to limited guarantees and covenant linkages. [Q3 2026 Form 10-Q, Note 4, lines 850–871](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

### Debt principal and maturities

Asset-backed facility principal was **$2.367 billion**, versus its $2.364 billion balance-sheet carrying value after issuance costs. Convertible principal was **$712 million**, producing total principal of **$3.079 billion**.

| Facility | Principal outstanding | Rate at 2026-09-30 | Withdrawal/revolver end | Final maturity |
|---|---:|---:|---|---|
| Revolver 2018-3 | 433 | 6.59% | 2028-12-11 | 2028-12-11 |
| Revolver 2019-1 | 172 | 6.70% | 2028-02-18 | 2028-02-18 |
| Revolver 2019-2 | 432 | 6.56% | **2026-12-02** | 2027-10-01 |
| Revolver 2019-3 | 255 | 6.66% | 2028-04-05 | 2029-04-04 |
| Senior term 2021-S1 | 100 | 6.43% | 2027-02-24 | 2027-08-24 |
| Senior term 2021-S3 | 625 | 3.75% | 2027-01-31 | 2027-07-31 |
| Mezzanine 2020-M1 | 200 | 12.50% | 2028-02-25 | 2029-02-25 |
| Mezzanine 2022-M1 | 150 | 12.50% | 2027-01-31 | 2027-11-01 |
| 2030-A convertible | 62 | 7.00% coupon | Holder put 2028-05-15 | 2030-05-15 |
| 2030-B convertible | 650 | 0.00% coupon | Conditional conversion/redemption | 2030-08-15 |

[Q3 2026 Form 10-Q, Note 5, facility table, lines 886–919; convertible-note terms, lines 1,039–1,119](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

The headline asset-backed “capacity” was $7.45 billion, but only $1.647 billion was committed: $572 million revolver, $725 million senior term, and $350 million mezzanine. Borrowing beyond committed amounts is lender-discretionary, so the approximately $5.1 billion headline difference is not dependable liquidity. Borrowing bases also decline as homes age or collateral performance deteriorates, creating potential cash-contribution or repayment requirements. [Q3 2026 Form 10-Q, lines 975–1,038](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

At September 30, $305 million of net assets was restricted by minimum-net-asset covenants. The company reported compliance with all financial covenants and no default. This is management’s reported status, not an independent covenant calculation.

### Excess assets

**Judgment:** A minimum operating cash balance of **$500 million** is retained. This is above historical bare-minimum cash needs but appropriate for a loss-making business holding $2.568 billion of homes, facing several facility withdrawal dates in 2026–2027, and having $305 million of net assets restricted by covenants.

Historical unrestricted year-end cash was approximately $999 million in 2023, $671 million in 2024, $962 million in 2025, and $910 million at September 2026.

| Potential excess asset | Amount | Treatment |
|---|---:|---|
| Unrestricted cash | 910 | Sourced |
| Less operating-cash minimum | (500) | Judgment |
| **Excess cash** | **410** | Derived |
| Equity-method investments | 18 | Sourced carrying value |
| Nonmarketable equity securities | 55 | Sourced carrying value |
| **Total potential excess assets** | **483** | Derived |

The $73 million investment amount includes a $48 million retained Mainstay interest and a $5 million SAFE, among other investments. It is a carrying value, not independently verified market value, and could be illiquid. [Q3 2026 Form 10-Q, cash and investments, lines 776–830](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm). Restricted cash and the $305 million restricted-net-asset balance are not excess assets.

### Diluted share convention

| Component | Millions of shares |
|---|---:|
| Cover-page shares outstanding, 2026-10-29 | 930.238919 |
| Ordinary RSUs outstanding | 27.591 |
| Options | 2.823 |
| ESPP shares | 1.124 |
| **Base diluted count** | **961.776919** |

**Judgment:** This conservative base adds gross ordinary awards without using a market quote or treasury-stock-method assumption.

Separately disclosed contingent or alternative-settlement instruments were:

- 107.602 million market-condition RSUs, whose conditions were not satisfied at quarter-end;
- 99.587 million warrants;
- 159.522 million shares underlying the 2030-A and 2030-B notes, assuming full share settlement.

These 366.711 million instruments are reported separately, not silently included. The convertible shares are excluded from the base because the associated debt remains in the debt balance and the 2030-B notes can be settled in cash, stock, or a combination at Opendoor’s election. Adding both debt and full conversion dilution would double count the claim. The company also bought $53 million of capped calls covering approximately 138 million shares, initially struck around $4.71 and capped near $6.98; their eventual protection depends on share price and settlement. [Q3 2026 Form 10-Q, lines 1,098–1,119 and anti-dilutive table, lines 1,537–1,556](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

## Company investigation

### Business model

Opendoor reports one operating segment: residential real-estate products and services. [2025 Form 10-K, Note 18, lines 4,269–4,270](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

Its principal product is the **Cash Offer**:

1. A homeowner requests an offer.
2. Opendoor estimates resale value, applies a spread and expected repair/condition adjustment, and generally charges a 5% service fee.
3. Opendoor buys the home as principal.
4. It repairs, holds, markets, and resells the home.

Because Opendoor is principal, reported revenue is the gross resale price, while acquisition and renovation cost is cost of revenue. Broker commissions, transfer/title costs, property tax, insurance, utilities, HOA dues, maintenance, marketing, and operations are recorded below gross profit or in the contribution reconciliation. [2025 Form 10-K, Business and revenue recognition, lines 304–371 and 3,094–3,099; contribution definition, lines 1,721–1,768](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

**Cash Now, More Later**, formerly Cash Plus, gives the seller a substantial upfront payment and remits residual proceeds after resale, costs, and Opendoor’s fee. It uses less upfront capital but the filing does not disclose separate volumes, margins, or capital per home. Management said this product had more purchases in Q3 2026 than all company products combined in Q3 2025; this is a company claim, not audited product-level economics. [Q3 2026 results, selected highlights and shareholder discussion](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results).

Title and escrow are vertically integrated in applicable markets; in 2025 company title operations served more than 80% of Opendoor transactions where offered. Mortgage originations increased more than 400% sequentially in Q3 2026, but mortgage volume and profitability remain immaterial or undisclosed.

The principal owner-cash-flow drivers are:

- signed acquisitions and the conversion of signed contracts into purchases;
- purchase discount, service fee, and renovation cost;
- home-price movement between purchase and resale;
- inventory turn time and aged-inventory concessions;
- direct selling and holding cost per home;
- debt advance rates, interest rates, and lender commitments;
- corporate technology, marketing, and administrative cost;
- dilution and cash cost from compensation;
- the working capital required to expand or contract inventory.

### Current operating position and unit economics

Q3 2026 operating facts were:

| Metric | Q3 2026 |
|---|---:|
| Revenue | 1,022 |
| Gross profit / margin | 38 / 3.7% |
| Net loss | (218) |
| Contribution profit / margin | 34 / 3.3% |
| Adjusted EBITDA | (31) |
| Homes sold | 2,728 |
| Homes purchased | 4,865 |
| Quarter-end homes / inventory | 7,596 / 2,568 |
| Homes under acquisition contract | 1,780 |
| Listed inventory older than 120 days | 18% |

[Opendoor Q3 2026 results, lines 15–22 and financial tables](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results).

Derived unit economics:

- Revenue per home sold: **$374,600**.
- Gross profit per home sold: **$13,900**.
- Contribution profit per home sold: **$12,500**.
- Quarter-end inventory per home: **$338,100**.
- Asset-backed debt carrying value / inventory: **92.06%**.
- Contribution profit / average Q2–Q3 inventory: **1.54% for the quarter**, or **6.16% simple annualized**, before financing and corporate fixed costs.

This annualized figure is not ROIC. Contribution profit excludes property-financing interest. Q3 property-financing interest was $34 million, exactly equal to the reported $34 million contribution profit, so contribution profit less that quarter’s property-financing interest was approximately **zero before other interest and fixed corporate expense**. The measures are not perfectly cohort-matched, but the comparison exposes the capital cost omitted from the headline contribution margin.

Quarterly purchases accelerated from 2,474 in Q1 to 4,378 in Q2 and 4,865 in Q3, while inventory grew from $1.139 billion to $1.845 billion and then $2.568 billion. Contribution margin moved from 4.4% to 5.8% to 3.3%, and aged inventory moved from 10% to 9% to 18%. Growth therefore required substantial working capital while recent unit margin weakened.

### Industry and competitors

Opendoor describes residential real estate as fragmented: nearly 90% of home transactions use agents and digital direct buyers remain below 1% of the market. These are company estimates. Opendoor estimated its signed-acquisition volume at 0.56% of its addressable U.S. market in Q3 2026, versus 0.13% a year earlier. This is not an audited national transaction share. [2025 Form 10-K, Business, lines 260–263](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 2026 results, lines 15–21](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results).

Competitor groups are:

- **Traditional agents and brokerages:** asset-light substitutes that market to the same sellers and buyers without taking home-price and inventory risk.
- **Offerpad:** the closest listed principal-purchase competitor.
- **Local investors, homebuilders, and institutional landlords:** compete selectively for inventory.
- **Zillow, Redfin, Realtor.com, and MLS-based channels:** generate leads and buyer exposure but also let sellers compare Opendoor with traditional alternatives.
- **Fintech/mortgage/title providers:** compete with ancillary products.

Offerpad reported Q3 2026 revenue of $78.1 million, gross profit of $6.5 million, gross margin of 8.3%, 210 homes sold, and 324 total real-estate transactions. Its contribution profit after interest was about $4.2 million, or 5.3% of revenue and $12,900 per transaction. Offerpad is much smaller, and the comparison is imperfect because 35% of its transactions were fee-based and its contribution definition includes interest, unlike Opendoor’s. [Offerpad, Q3 2026 Form 10-Q, MD&A and non-GAAP reconciliation, lines 1,369–1,404](https://www.sec.gov/Archives/edgar/data/1825024/000119312526443850/opad-20260930.htm).

No primary source provides a consistently defined national share for every competitor. A precise rival-share table therefore cannot be established without mixing incompatible definitions.

Entry barriers are limited at small scale: brokers and local investors can bid on homes using common MLS and public-record data. At national scale, substantial capital, lender relationships, local operations, consumer acquisition, valuation systems, and regulatory licensing are required. However, the company itself acknowledges that competitors can access similar MLS information, and a fragmented market with Opendoor below 1% signed-acquisition share does not support an efficient-scale barrier.

### Customers, suppliers, and bargaining power

**Customers:** No individual customer represented 10% or more of revenue in 2023–2025. Sellers and homebuyers are fragmented. A seller generally can use a traditional agent, another direct buyer, or retain the property, producing significant price sensitivity and little contractual lock-in. Buyers can see the home through MLS channels and owe no recurring relationship after closing. [2025 Form 10-K, revenue concentration, lines 3,094–3,099](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

**Operating suppliers:** Opendoor reported approximately 450 trade partners for repair and field work. It also depends on title underwriters, brokers, MLS data, technology vendors, homebuilders, and portals. No material exclusive supplier or contractor concentration is disclosed. This suggests individual contractor bargaining power is limited, but the exact regional concentration is unknown.

**Distribution partners:** Zillow and Redfin relationships generate demand but are nonexclusive. Zillow received warrants covering up to six million shares, with only 300,000 vested as of year-end 2025; the arrangement expires in July 2027. Because the portals and MLS are available to competitors, they are channels rather than controlled distribution.

**Capital suppliers:** Lenders have material bargaining power. Much of headline capacity is uncommitted; advance rates and borrowing bases decline as inventory ages or underperforms; and the two mezzanine facilities charge 12.5%. The 2019-2 revolver’s withdrawal period ended December 2, 2026, followed by several 2027 withdrawal dates and maturities.

### Management, incentives, and capital allocation

Kaz Nejatian became CEO in September 2025 after senior operating/product roles at Shopify. Christy Schwartz became CFO in January 2026 after serving in Opendoor finance and controllership roles. Lucas Matheson became president in December 2025, and Giang LeGrice became COO in November 2025. **Judgment:** this team’s public-company operating record at Opendoor is too short to establish cycle-tested execution. [2026 proxy, executive biographies and leadership transitions, lines 1,278–1,319](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm).

Capital allocation history:

- Opendoor scaled inventory aggressively in 2021–2022 with debt, followed by a $737 million inventory valuation adjustment and $60 million goodwill impairment in 2022.
- It contracted inventory and asset-backed debt in 2023–2025.
- In 2025 it issued approximately 180.6 million shares for about $1.184 billion in a registered direct offering, plus $198 million through its ATM and $41 million through PIPE transactions. Most registered-direct proceeds were used to repurchase roughly $264 million principal of 2030 notes for about $1.2 billion, generating a $933 million accounting loss.
- In August 2026 it issued $650 million of 2030-B convertible debt, spent $53 million on capped calls, repaid $135 million of 2026 notes, and repurchased 45,272,209 shares at $3.49 for $158 million plus $3 million of costs. [Q3 2026 Form 10-Q, lines 644, 1,098–1,119 and 1,359–1,361](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- It has paid no dividend.

The CEO’s 2025 package included 81.8 million performance RSUs tied to sustained stock-price thresholds, additional time-based awards, and a $15 million cash make-whole arrangement. Reported 2025 grant-date compensation was approximately $741 million, but that is not realized cash compensation and most shares remain contingent. Nine-month 2026 market-condition SBC was $301 million. The structure aligns a large part of compensation with share-price outcomes, but it also creates potentially material dilution and a reported expense disconnected from vesting.

### Governance, ownership, and audit

- Opendoor has one common class and no dual-class voting control.
- The seven-member board is staggered into three classes. Five of seven directors were deemed independent; Kaz Nejatian and former CEO Eric Wu were not. Keith Rabois was independent chair and Eric Feder lead independent director. [2026 proxy, board composition and independence, lines 744–752 and 1,011–1,028](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm).
- Morgan Stanley entities reported 10.16% beneficial ownership in the proxy. Current directors and executive officers as a group held approximately 8.5 million shares, less than 1%, before contingent awards. [2026 proxy, beneficial ownership table, lines 2,949–2,979](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm).
- Related parties include CEO Kaz Nejatian’s brother Kia Nejatian, employed in homebuilder partnerships, and Eric Wu’s $5 million 2025 PIPE participation. Opendoor also retains a $48 million investment in Mainstay and recorded $8 million of 9M 2026 revenue from Mainstay National Title. [2026 proxy, related-party transactions, lines 3,046–3,061](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm); [Q3 2026 Form 10-Q, Note 14, lines 1,572–1,584](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- Deloitte has audited Opendoor since 2015 and issued unqualified opinions on the 2025 financial statements and internal control. Real-estate inventory valuation was the critical audit matter. No material weakness was reported. [2025 Form 10-K, auditor report, lines 2,452–2,495](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

### Litigation and regulation

**FTC order:** In 2022, the FTC alleged that Opendoor deceptively claimed sellers would make more money than through a traditional sale and understated transaction costs. The final order required $62 million of consumer redress and prohibited unsupported savings claims. Opendoor recorded approximately $46 million of legal contingency and related expense in 2022. The FTC’s case page remained marked pending and was updated in 2024 concerning nearly $62 million of refunds. [FTC, “Opendoor Labs, Inc.” case record and final order](https://www.ftc.gov/legal-library/browse/cases-proceedings/1923191-opendoor-labs-inc); [FTC, final-order announcement](https://www.ftc.gov/news-events/news/press-releases/2022/10/ftc-approves-final-order-against-opendoor-labs-preventing-company-misleading-consumers-about-cost). The order is evidence of past disclosure and trust failure; it is not evidence of a current violation.

**Current proceedings:** The Q3 2026 filing describes ordinary-course legal matters and states that management does not believe a reasonably possible resolution would materially affect the company. No case-specific exposure amount was disclosed. This is management’s assessment, not independent proof. [Q3 2026 Form 10-Q, Legal Matters, lines 1,653–1,659](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

**ROAD Act:** Restrictions scheduled to take effect January 7, 2027 could apply to “large institutional investors,” with Treasury’s proposal using a 350-home threshold. Potential penalties are the greater of $1 million or three times the purchase price. The proposed renovated-for-resale exception and its applicability to Opendoor remained unresolved. If Opendoor is covered, the rule could constrain purchases, sales, financing, or GSE access; the exact exposure cannot be established until the final rule and company interpretation are available. [U.S. Treasury, proposed rule, Federal Register public-inspection PDF, pp. 1–3, 65, 73, 80](https://public-inspection.federalregister.gov/2026-21675.pdf); [Q3 2026 Form 10-Q, regulatory discussion, lines 2,566–2,574](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

**Licensing:** At February 2026, the company reported brokerage licenses in 44 states and D.C., title-agent licenses in 28 states, escrow licenses in six, additional title-insurance licensing in five, and Colorado mortgage licensing. These licenses enable operations but are generally obtainable by qualified rivals. [2025 Form 10-K, Government Regulation, lines 480–488](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

### Outside views and contrary evidence

Outside material was used only to identify issues for filing verification:

- Trade reporting highlights Opendoor’s attempt to court agents through RealScout and offer cash, Cash Now, More Later, and traditional listing choices. The primary filing confirms agent partnerships and multiple product paths, but does not disclose channel-specific profitability. [HousingWire, “Opendoor’s grand reopening...”](https://www.housingwire.com/articles/opendoors-grand-reopening-courting-agents-with-a-new-realscout-integration/).
- Trade reporting has questioned resale velocity and losses. Primary evidence confirms 18% of listed inventory was older than 120 days at Q3 2026, a $53 million current-period quarterly inventory adjustment, and a 3.3% contribution margin. [HousingWire, Opendoor resale-velocity coverage](https://www.housingwire.com/articles/opendoor-resale-velocity-loss/); [Q3 2026 Form 10-Q, lines 1,928–1,947](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- BBB complaints and Reddit accounts repeatedly mention convenience and speed on the positive side, and final-offer reductions, repairs, and communication on the negative side. These are self-selected, unaudited anecdotes. The mechanism is verified: Opendoor can revise offers after assessment, and the FTC order documents historical misleading cost claims. [BBB complaints](https://www.bbb.org/us/az/tempe/profile/real-estate-services/opendoor-1126-1000060421/complaints); [illustrative positive Reddit account](https://www.reddit.com/r/RealEstate/comments/1f7n975/my_opendoor_experience_tldr_1010_would_do_it_again/); [illustrative 2026 Reddit discussion](https://www.reddit.com/r/RealEstate/comments/1rl03ck/selling_to_opendoor_2026/).
- Glassdoor reviews raise workforce instability and layoff concerns. Reviews are self-selected, but repeated restructuring in 2022–2026 and senior leadership turnover are verified in filings. [Glassdoor, Opendoor reviews](https://www.glassdoor.com/Reviews/Opendoor-Reviews-E1021515.htm).

No outside rating, target price, consensus estimate, or market quote influenced any conclusion.

## Competitive-advantage assessment

Only two items meet enough of the requested benefit–barrier–end-condition test to remain in the moat table, and both are **outcome-dependent**, not structural.

1. **Proprietary data and evidence base.** Opendoor has accumulated transaction, inspection, offer, repair, and resale outcomes over roughly a decade, including millions of offers and hundreds of thousands of completed transactions. The existing proprietary condition and outcome records are a present barrier that a new entrant cannot purchase instantly. The prospective benefit is lower pricing error and faster underwriting. However, the $737 million 2022 inventory adjustment and recent margin volatility show that durable economic benefit has not yet been proven.

2. **Process power and learning curve.** The company has installed valuation, acquisition, renovation, listing, and resale workflows supported by approximately 450 trade partners. TTM marketing expense per acquired home fell from $6,500 to $2,800 and operations expense from $6,300 to $4,000. The demonstrated benefit is lower acquisition and operating cost per home. The barrier is the installed workflow and accumulated operating routines, but nonexclusive contractors and replicable software make imitation possible.

There is no evidence sufficient to classify any moat as structural beyond year ten.

## Source and reproducibility record

All cited online sources were retrieved or reverified on **2026-11-11 between 16:56 and 17:10 Central Time**. Precise filing locators are supplied with each material claim above.

The PowerShell calculation file is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261111T225602Z-3971/workings/01-research-baseline.ps1). It states inputs at the top, performs a `2 + 3 = 5` arithmetic test, and prints all TTM, historical-ratio, owner-cash-flow, unit-economic, share-count, and excess-asset results. SHA-256: `1BFAC06CF510F716B98F498D2DC273F3CA6B7143CB00A8B10841E6A3CB8B43FE`.

## Required ending tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 4,371 | 2,625 | 3,635 | **3,361** |
| Net income attributable to common | (1,300) | (553) | (204) | **(1,649)** |
| D&A | 44 | 24 | 33 | **35** |
| Capital expenditures | 12 | 13 | 9 | **16** |
| Working-capital investment | (1,155) | 1,697 | (1,045) | **1,587** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Proprietary transaction, condition, and resale data | Proprietary data and evidence base | Prospectively lower pricing error, faster underwriting, and better repair/resale decisions | Existing proprietary history of offers, inspections, repairs, purchases, and resale outcomes cannot be recreated immediately from public MLS data | Ends if rivals achieve data parity, public/AI tools make the data substitutable, regulation limits use, or repeated inventory losses show no economic benefit | **Outcome-dependent** |
| Integrated acquisition-to-resale operating workflow | Process power and learning curve | Demonstrated lower marketing and operations cost per acquired home; prospectively faster turns and lower execution variance | Installed software, local workflows, accumulated routines, and coordinated trade-partner network | Ends if savings reverse at scale, execution quality or resale velocity deteriorates, vendors diffuse the routines, or rivals imitate the process | **Outcome-dependent** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Cash certainty, convenience, and transaction speed | Product merit; rivals can offer or imitate it | Customer conversion and outcome probability |
| Cash Now, More Later | Contingent or unproven; no separate audited economics | Outcome probability and capital-efficiency assumptions |
| Large housing market and unmet seller demand | Market opportunity; attracts competitors | Revenue opportunity, not terminal return |
| National footprint and years in market | Head start; does not itself block entry | Execution probability |
| Size, transaction count, signed-acquisition growth, or “largest iBuyer” status | Result mistaken for cause | Scale assumptions only after identifying the mechanism |
| 0.56% signed-acquisition share | Result mistaken for cause; company-defined and below 1% | Market penetration evidence |
| Reported NPS and seller consideration | Brand evidence is insufficient: no demonstrated price premium or repeat demand, with contrary FTC history | Customer-acquisition efficiency and trust risk |
| Repeat or captive demand | One-time, infrequent home transaction creates no recurring lock-in | Nowhere as a moat; affects customer-acquisition cost |
| Network effects | No evidence that each additional seller, buyer, or agent increases product value to other users in a way rivals cannot join | Nowhere |
| MLS and public-record access | Support rivals can obtain | Input availability and substitution risk |
| Zillow, Redfin, RealScout, agent, and homebuilder partnerships | Nonexclusive distribution that rivals can access | Channel concentration and acquisition efficiency |
| Brokerage, title, escrow, and mortgage licences | Regulatory standing but generally obtainable by qualified rivals | Operating requirement and regulatory risk |
| Fannie Mae Title Acceptance participation through Doma | Useful product capability but not shown to exclude rivals | Title economics and regulatory risk |
| Approximately 450 trade partners | Scale result; partners are not disclosed as exclusive | Operating capacity and supplier risk |
| Cash balance and investment assets | Cushion or diversification | Funding runway and separately valued assets |
| $7.45 billion stated financing capacity | Support rivals can obtain and mostly uncommitted; funding is expensive and lender-controlled | Liquidity and funding risk |
| 12.5% mezzanine financing | No structural funding advantage; evidence points the other way | Interest cost and refinancing risk |
| Title, escrow, and mortgage breadth | Cushion/diversification; does not prevent customer substitution | Ancillary margin and execution |
| Management, AI expertise, culture, R&D, and technology spending | Capability claim unless evidenced in results rivals cannot match | Execution probability; demonstrated cost results are captured separately under process power |
| Pricing algorithms alone | Product merit/capability claim; rivals have similar MLS inputs and recent valuation losses contradict an established durable edge | Outcome probability and inventory-loss assumptions |
| Patents or trade secrets | No primary evidence established issued protection that materially blocks rivals | Nowhere until identified and tested |
| Efficient scale | Fragmented market, low direct-buyer share, and multiple local substitutes contradict a market supporting only a few firms | Nowhere |
| Counter-positioning | Traditional brokers, Offerpad, and hybrid agent models can copy components without demonstrated profit cannibalization preventing them | Nowhere |
| Structural brand trust | FTC order and self-selected complaints are contrary evidence; no measured price premium | Trust, conversion, and regulatory risk |
| Inventory breadth and recurring home sales | Cushion/result, not a barrier; individual homes and customers turn over | Working capital and risk |
| Falling marketing or operations cost per home by itself | Result mistaken for cause | Supports process-power moat only to the extent installed routines cause and sustain it |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Does the ROAD Act apply to Opendoor’s purchase-and-resale model, and under what exception? | Treasury’s proposed 350-home threshold and penalties could be material; the renovated-for-sale exception remains unresolved. [Treasury proposed rule, pp. 1–3, 65, 73, 80](https://public-inspection.federalregister.gov/2026-21675.pdf) | Final Treasury rule, effective-date guidance, and Opendoor’s documented legal interpretation |
| Can proprietary data and process improvements produce positive economics after property financing across a housing cycle? | Five-year contribution margin ranged from 6.5% to (3.7%); 2022 inventory adjustment was $737 million; Q3 2026 contribution profit equaled property-financing interest before fixed costs | Eight to twelve quarters of cohort-level margin after financing, inventory adjustments, holding periods, and corporate expense, including a slowing market |
| What are Cash Now, More Later’s true unit economics and working-capital requirements? | Management reports rapid adoption but discloses no product-specific volume, revenue, contribution, loss rate, or capital per home | Audited or consistently reconciled product-level disclosure |
| Can 2027 facility withdrawals and maturities be renewed without materially worse advance rates, covenants, or cost? | Several withdrawal periods and maturities fall in 2027; only $1.647 billion of $7.45 billion headline capacity was committed; mezzanine costs 12.5% | Executed renewals and disclosure of committed capacity, advance rates, covenants, and lender concentration |
| What is the eventual dilution from CEO market awards, warrants, and convertibles? | 107.602 million market RSUs, 99.587 million warrants, and 159.522 million convertible shares were excluded or contingent at Q3; capped calls only partly offset potential dilution | Vesting certifications, warrant exercises/expiries, note settlement choices, and actual shares issued |
| Does customer trust support lower acquisition cost without larger final-offer concessions? | Management reports strong consideration/NPS and lower marketing cost; FTC history and self-selected complaints identify offer-change and disclosure concerns | Independently measured initial-to-final offer changes, conversion, complaints, repeat/referral rates, and customer-acquisition cost by channel |
| Are recent marketing and operating cost reductions durable at higher purchase volume? | TTM cost per acquired home fell 57% and 36%, but Q3 contribution margin fell to 3.3% as purchases and inventory accelerated | Cost per acquired and sold home, service quality, resale velocity, and contribution margin over several higher-volume quarters |