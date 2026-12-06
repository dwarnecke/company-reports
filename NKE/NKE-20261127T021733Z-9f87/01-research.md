# NIKE, Inc. — Research

**Valuation date:** November 26, 2026  
**Security:** NIKE, Inc. Class B common stock  
**Ticker / exchange:** NKE / New York Stock Exchange  
**Reporting and valuation currency:** U.S. dollars  
**Latest financial period available:** Quarter ended August 31, 2026  
**Units:** USD millions except per-share data and where stated otherwise

Labels used below:

- **[S]** directly sourced.
- **[D]** derived from sourced inputs.
- **[J]** analytical judgment.

## 1. Valuation perimeter

NIKE, Inc. is an Oregon corporation. Its Class B common stock trades on the NYSE as NKE; this is the security to value. Class A and Class B shares have the same dividend and liquidation rights, and Class A converts one-for-one into Class B. The economic equity denominator should therefore include both classes, even though only Class B is publicly traded. Class B elects 25% of the board and Class A elects the remainder. [NIKE FY2026 Form 10-K, cover and Note 9](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [2026 Proxy, “Capital Structure,” p. 19](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000089/nke-20260715.htm).

At July 8, 2026, exact shares outstanding were 281.388 million Class A plus 1,202.111 million Class B, or **1,483.499 million total [D]**. The August 2026 balance sheet rounded these amounts to 281 million and 1,202 million. First-quarter diluted weighted-average shares were **1,484.2 million [S]**, which is the best current disclosed diluted denominator. A further 84.0 million awards were excluded from diluted EPS as anti-dilutive; some could become dilutive at a higher modeled share value. [FY2026 Form 10-K, cover](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [FY2027 Q1 Form 10-Q, Statements of Shareholders’ Equity and Note 8](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

Swoosh LLC owned 221.75 million Class A shares, 78.8% of that class at the proxy record date. This preserves significant influence over the Class A-elected directors and reduces ordinary takeover discipline, although the two classes share the same economics. [2026 Proxy, beneficial-ownership table, p. 70](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000089/nke-20260715.htm).

The financial statements are in U.S. dollars, so no currency translation or research-stage exchange rate is required.

## 2. Financial baseline and calculation method

Trailing-twelve-month figures cover the year ended August 31, 2026 and use:

> FY2026 − Q1 FY2026 + Q1 FY2027

Nike does not present a line explicitly called operating income. I define it as reported gross profit less reported selling and administrative expense. This excludes interest and “Interest expense (income), net” and “Foreign currency and other,” and reconciles exactly across the geographic and unallocated segment tables.

The detailed calculation is reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NKE/NKE-20261127T021733Z-9f87/workings/01-research-baseline.ps1). It uses PowerShell `[decimal]` arithmetic and first verifies that 0.1 + 0.2 = 0.3.

### TTM bridge

| Line | Calculation | TTM result |
|---|---:|---:|
| Revenue | 46,398 − 11,720 + 11,213 | **45,891 [D]** |
| Operating income | 3,797 − 927 + 888 | **3,758 [D]** |
| Net income | 3,108 − 727 + 712 | **3,093 [D]** |
| D&A | 747 − 190 + 193 | **750 [D]** |
| Capital expenditure | 684 − 207 + 199 | **676 [D]** |
| Working-capital investment | 1,678 − 897 + 846 | **1,627 [D]** |
| Stock-based compensation | 715 − 185 + 158 | **688 [D]** |
| Other investing outflow | 65 − 0 + 0 | **65 [D]** |

Annual inputs come from the FY2026 income statement and cash-flow statement; quarterly bridge inputs come from the August 2026 10-Q. [FY2026 Form 10-K, pp. 55 and 58](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [FY2027 Q1 Form 10-Q, financial statements pp. 1–4](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

Working-capital investment uses the negative of the cash-flow effects from accounts receivable, inventory, prepaid/right-of-use/other assets, and accounts payable/accrued/lease/tax/other liabilities. It is therefore a broad operating working-capital measure, not a simple change in current assets less current liabilities:

- FY2026: −(−1,207 − 31 + 519 − 959) = **1,678 [D]**.
- FY2025: −(−257 + 120 − 224 − 426) = **787 [D]**.
- FY2024: −(−329 + 908 − 260 + 397) = **−716 [D]**, a cash release.
- Q1 FY2026 investment was 897; Q1 FY2027 was 846.

“Other reinvestment” uses Nike’s “Purchases of other assets, net” investing line because Nike disclosed no separate material acquisition, purchased-intangible, capitalized R&D or capitalized-software cash-flow line. The FY2025 value of **−8** means an $8 million net cash inflow. Research and product-development spending is expensed within operating costs but is not separately quantified, so total economic reinvestment cannot be isolated from the filings.

### Economics per $100 of FY2026 revenue

For every $100 of FY2026 revenue, Nike reported or incurred:

- Cost of sales: **$57.09 [D]**
- Demand creation: **$10.25 [D]**
- Operating overhead: **$24.48 [D]**
- Operating income: **$8.18 [D]**

Inputs were revenue of $46,398 million, cost of sales of $26,487 million, demand creation of $4,754 million and operating overhead of $11,360 million. [FY2026 Form 10-K, income statement p. 55](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

Nike does not disclose contribution profit per shoe, customer-acquisition cost, member retention, returns expense by channel, or gross margin by wholesale versus Direct. Consequently, a true customer or unit-level economic model cannot be established from primary disclosure.

## 3. Normalization items

| Period/item | Evidence | Normalization implication |
|---|---|---|
| FY2026 tariff recovery | Nike recognized a **$986 million [S]** benefit in cost of sales from an IEEPA-related tariff recovery: $965 million in North America and $21 million in Converse. A $684 million receivable remained at May 31 and was largely collected afterward. [FY2026 Form 10-K, MD&A pp. 29–30](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm). | Do not mechanically remove the full benefit: Nike says it largely offset tariffs recognized during FY2026, but it did not disclose the associated tariff expense separately. The net normalized tariff burden is therefore unknown. |
| FY2026 severance | **$385 million [S]**, comprising $231 million of operating overhead and $154 million in cost of sales; $142 million was paid by year-end and $243 million remained accrued. Substantially all of that liability was paid in Q1 FY2027. [FY2026 Form 10-K, Note 17, p. 89](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [FY2027 Q1 Form 10-Q, restructuring note](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm). | A candidate pre-tax add-back, but restructuring is recurring: Nike also incurred a similar FY2024 program and has announced Pace. Treating all severance as nonrecurring would overstate normalized profit. |
| FY2024 restructuring | **$443 million [S]**, with $379 million in operating overhead and $64 million in cost of sales. Cash payments were $123 million in FY2024 and $247 million in FY2025. [FY2026 Form 10-K, Note 17, p. 89](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm). | Shows that restructuring costs are not isolated to FY2026. |
| FY2025 tax benefit | **$133 million [S]** noncash deferred-tax benefit associated with IRC Section 987 regulations. [FY2026 Form 10-K, income-tax note pp. 71–74](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm). | Exclude when assessing recurring after-tax earnings. |
| FY2024 tax benefits | Nike describes one-time benefits from temporary regulatory relief but does not separately quantify all components. [FY2026 Form 10-K, income-tax note pp. 71–74](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm). | Normalized FY2024 net income cannot be precisely reconstructed. |
| Q1 FY2027 tax settlements | Nike says foreign audit settlements increased the quarter’s tax rate but does not quantify the dollar effect. [FY2027 Q1 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm). | TTM normalized net income remains partly uncertain. |
| Pace | Nike expects about **$1.0 billion [S]** of additional pre-tax charges through FY2031, beyond approximately $0.3 billion of FY2026 severance; about $0.3 billion was expected in FY2027. These are management estimates. [October 1, 2026 Form 8-K, Item 2.05](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000184/0000320187-26-000184.pdf). | Prospective cash and accounting costs belong in future scenarios; the associated savings are not yet established. |

## 4. Debt, liquidity and fixed obligations

At August 31, 2026 Nike had:

- Term debt: **$7,893 million [S]**
- Lease liabilities: **$3,179 million [S]**, comprising $473 million current and $2,706 million long-term
- Cash: **$6,903 million [S]**
- Short-term investments: **$1,465 million [S]**
- Cash plus short-term investments: **$8,368 million [D]**
- Net debt excluding leases: **−$475 million [D]**, or net cash
- Net debt including leases: **$2,704 million [D]**

[FY2027 Q1 Form 10-Q, balance sheet p. 3](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

### Principal maturities disclosed at May 31, 2026

| Maturity | Principal | Coupon |
|---|---:|---:|
| November 1, 2026 | $1,000 | 2.38% |
| March 27, 2027 | 1,000 | 2.75% |
| March 27, 2030 | 1,500 | 2.85% |
| March 27, 2040 | 1,000 | 3.25% |
| May 1, 2043 | 500 | 3.63% |
| November 1, 2045 | 1,000 | 3.88% |
| November 1, 2046 | 500 | 3.38% |
| March 27, 2050 | 1,500 | 3.38% |

These are original principal amounts; their $8.0 billion total differs from balance-sheet carrying value because of discounts, issuance costs and fair-value adjustments. [FY2026 Form 10-K, Note 6, pp. 69–70](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

The latest balance sheet predates the November 1, 2026 maturity. Nike’s subsequent investor-day transcript said upcoming maturities would be managed through a combination of repayment and potential refinancing, but Nike’s SEC filings available through November 23 did not identify how the November note was settled. Post-maturity debt and cash therefore remain unresolved. [Investor Day transcript, David Denton capital-allocation remarks](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript); [Nike SEC filing list](https://investors.nike.com/sec-filings/all-sec-filings).

Nike also had a $1.0 billion 364-day credit facility due March 2027 and a $2.0 billion five-year facility due March 2030, with none drawn at May or August 2026, plus a $3.0 billion commercial-paper program with no outstanding commercial paper. [FY2026 Form 10-K, Notes 5–6](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

## 5. How the business works

Nike designs, develops, markets and sells athletic footwear, apparel, equipment and accessories. It reports that it is the world’s largest seller of athletic footwear and apparel. Products are sold through:

- Wholesale customers, including footwear and sporting-goods chains, department stores, independent retailers and distributors.
- NIKE Direct, comprising Nike-owned stores and digital commerce.
- Converse wholesale and direct channels.

Almost all footwear and apparel manufacturing is performed by independent contractors outside the United States. Nike’s economic role is principally brand ownership, product creation, demand generation, assortment planning, sourcing coordination and distribution rather than factory ownership. [FY2026 Form 10-K, Business pp. 1–5](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

### Product and channel mix

FY2026 NIKE Brand revenue was:

| Category | FY2026 revenue |
|---|---:|
| Footwear | $29,525 million [S] |
| Apparel | 13,449 million [S] |
| Equipment | 2,199 million [S] |
| Global Brand Divisions/other | 49 million [S] |
| Total NIKE Brand | **45,222 million [S]** |

Channel revenue was $27,453 million wholesale and $17,720 million NIKE Direct. Converse added $1,174 million. [FY2026 Form 10-K, MD&A product and channel tables pp. 31–34](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

Jordan Brand, included within the geographic NIKE Brand segments, generated $7,034 million in FY2026 versus $7,270 million in FY2025 and $8,701 million in FY2024. This franchise contraction is material to the group despite Jordan not being separately reported as an operating segment. [FY2026 Form 10-K, MD&A](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

### Revenue drivers

The most observable revenue bridge is units and average selling price:

- In FY2026, NIKE Brand footwear currency-neutral revenue declined 2%; units fell 1% and average selling price fell 1%. Apparel rose 2%; units and average selling price each increased 1%.
- Wholesale currency-neutral revenue rose 4%, while Direct fell 8%. Digital revenue was approximately $8.6 billion versus $9.6 billion, down 12%; owned-store comparable sales fell 4%.
- In Q1 FY2027, footwear currency-neutral revenue fell 7%, with units down 5% and average selling price down 1%. Apparel was approximately flat, with units down 2% and average selling price up 4%.
- Q1 NIKE Direct fell 9% currency-neutral and digital fell 13%; wholesale fell 1%.

[FY2026 Form 10-K, MD&A pp. 31–43](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [FY2027 Q1 Form 10-Q, MD&A product and channel tables](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

Price/mix has therefore not consistently offset footwear unit weakness. Apparel had greater price realization in Q1, but footwear—Nike’s largest category—had both lower units and lower average price.

### Geographic movement

North America was the largest operating geography, at $20.5 billion in FY2026. Greater China fell from $6.6 billion to $5.8 billion in FY2026 and then declined another 26% currency-neutral in Q1 FY2027. In that quarter, China wholesale fell 31%, Direct fell 18%, and footwear units fell 26%. North America was comparatively stronger, with Q1 currency-neutral revenue up 2%, including wholesale up 9% and Direct down 6%. [FY2026 Form 10-K, segment note pp. 83–87](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [FY2027 Q1 Form 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

Management acknowledges that Nike Sportswear, Jordan and Converse remain challenged, especially in Greater China, and that inventory, full-price selling and profitability require further work. That admission is consistent with the reported channel and unit data. [Investor Day transcript, Elliott Hill remarks](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

Inventory was **$7,846 million [S]** at August 31, up 5% from May, and consisted substantially of finished goods. The inventory increase, weakening footwear units and Direct declines make markdown risk and purchasing discipline central to near-term cash conversion. [FY2027 Q1 Form 10-Q, balance sheet and inventory note](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

## 6. Customers and distribution

The United States supplied 44% of FY2026 sales, with non-U.S. markets supplying 56%. No single customer represented 10% or more of consolidated revenue:

- The three largest U.S. customers represented about 29% of U.S. sales.
- The three largest non-U.S. customers represented about 16% of non-U.S. sales.
- Nike operated 347 U.S. and 641 non-U.S. retail stores at fiscal year-end.

[FY2026 Form 10-K, Business p. 2](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

No single disclosed customer creates a consolidated concentration problem, but major wholesale partners collectively retain meaningful bargaining power over shelf space, assortments and markdowns. Nike’s wholesale rebound alongside Direct weakness also suggests wholesale relationships remain strategically necessary rather than merely an optional channel. **[J]**

Nike says it has more than 70,000 distribution points and over 6,000 athlete, team, club, league and federation partnerships. These are management figures from Investor Day and were not independently audited in the filing. [Investor Day transcript, Elliott Hill remarks](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

## 7. Supply chain and reinvestment

Nike footwear was made by 95 factories in 11 countries. Fifteen footwear manufacturers accounted for substantially all footwear production:

- Vietnam: 52%
- Indonesia: 27%
- China: 16%
- Four largest footwear manufacturers: 60%

Apparel was made by 321 factories in 34 countries and 64 manufacturers:

- Vietnam: 34%
- Cambodia: 15%
- China: 12%
- Six largest apparel manufacturers: 54%

Nike also identified 205 strategic Tier 2 suppliers. [FY2026 Form 10-K, Business p. 3](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

This outsourced model avoids heavy factory capital but exposes Nike to supplier execution, labor practices, transport disruption, tariffs and country concentration. Manufacturing concentration is particularly relevant because Vietnam, Indonesia, China and Cambodia account for most production.

Supplier-finance obligations included in accounts payable were approximately **$1.1 billion [S]** at August 31, 2026. This does not change the accounting debt total, but it is a financing-like component of working capital that later modeling should monitor. [FY2027 Q1 Form 10-Q, supplier-finance note](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).

Nike employs specialist product-development teams, uses athlete testing and owns technologies and marks including Air, Zoom, Dri-FIT, Flyknit and React. The filing does not quantify R&D expense or returns on individual innovation programs. [FY2026 Form 10-K, Business pp. 3–5](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

## 8. Industry and competition

A defensible global athletic-footwear-and-apparel market size was not available from a regulator or statistical-agency primary source. Nike asserted at Investor Day that the market exceeds $330 billion and grows 3%–4%, but the transcript expressly says some market data came from third parties or Nike’s internal estimates. I therefore do not use that number as an independent industry baseline. [Investor Day transcript, safe-harbor and Elliott Hill remarks](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

The closest official U.S. demand benchmarks are broader than Nike’s addressable market:

- BEA estimated 2025 U.S. personal consumption expenditure on all clothing and footwear at **$559.8 billion [S]**. Real clothing-and-footwear PCE grew 5.9% in 2025, after 2.5% in 2024, 1.3% in 2023 and 0.3% in 2022. [BEA, “Updated Summary of NIPA Methodologies,” Table 1](https://apps.bea.gov/scb/issues/2026/09-september/0926-nipa-methodologies.htm); [BEA, “2026 Annual Update of the National Economic Accounts,” Table A1 line 10](https://apps.bea.gov/scb/issues/2026/09-september/0926-nea-annual-update.htm).
- U.S. clothing and accessories store sales were **$244.147 billion [S]** for the first ten months of 2026, 5.3% above the comparable 2025 period. Sporting-goods, hobby, music and book stores grew 9.1%, although that category is much broader than athletic goods. The figures are nominal, sample-based and exclude much online and general-merchandise activity. [U.S. Census Bureau, “Advance Monthly Sales for Retail and Food Services, October 2026,” Table 1 pp. 3–4](https://www.census.gov/retail/marts/www/marts_current.pdf?release=20261117).

These official measures show that broad apparel and footwear demand is not structurally contracting, but they cannot establish Nike’s global addressable market or market share.

Nike identifies adidas, Anta, ASICS, Deckers, Li Ning, lululemon, New Balance, On, Puma, Under Armour and VF among its competitors. Competition turns on product attributes, innovation, brand and athlete affinity, price, sourcing, marketing, digital experiences and distribution. Switching costs for consumers are low, and wholesale shelf space can be reallocated. [FY2026 Form 10-K, Competition p. 4](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).

## 9. Leadership, governance and current operating plan

Elliott Hill has served as president and chief executive officer since October 2024. Mark Parker is executive chairman, and Tim Cook is lead independent director. David Denton became CFO in August 2026 after senior financial roles at Pfizer and Lowe’s. [FY2026 Form 10-K, executive officers pp. 7–8](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm); [2026 Proxy, board leadership p. 15](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000089/nke-20260715.htm); [June 16, 2026 Form 8-K, Item 5.02](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000070/nke-20260616.htm).

The FY2024–FY2026 performance-share award paid out at zero because Nike’s relative total shareholder return ranked at the first percentile of its peer group. This indicates that at least part of incentive compensation responded to shareholder underperformance, although it does not establish that future incentives will produce successful execution. [2026 Proxy, performance-share discussion](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000089/nke-20260715.htm).

Management’s current “Full Stride Ahead” plan concentrates resources on running, training, global football, basketball, outdoor and Sportswear, and on 23 countries. “Pace” is intended to simplify work, improve speed and lower cost. Management reported nine consecutive quarters of running growth and six consecutive quarters of double-digit running growth, but Nike does not report running as a financial segment, so this cannot be independently reconciled to the accounts. [Investor Day transcript, Elliott Hill remarks](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript).

Management’s FY2031 revenue, margin, savings and EPS targets are forecasts, not research facts. They should be tested in the weigh and refute stages rather than embedded in the historical baseline.

## 10. Legal, tax and regulatory exposures

- Belgian customs authorities allege underpaid duties from fiscal 2018 onward. Nike has provided bank guarantees, cannot estimate the loss range and says an adverse outcome could be material. [FY2026 Form 10-K, contingencies p. 88](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).
- The European Commission’s state-aid investigation concerns tax rulings granted by the Netherlands. Nike considers the investigation meritless, but an adverse conclusion could increase prior-period tax. [FY2027 Q1 Form 10-Q, contingencies note](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm).
- Tax holidays contributed **$254 million [S]** to FY2026 tax benefits and generally expire in 2031. This is an ongoing but time-boxed benefit rather than a permanent tax rate. [FY2026 Form 10-K, income-tax note pp. 71–74](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm).
- Trade policy is a direct margin and working-capital risk, demonstrated by the FY2026 tariff expense and unusual $986 million recovery.
- Nike reports customary legal proceedings but no other proceeding expected individually to have a material adverse effect. That assessment is management’s and does not eliminate aggregate litigation risk.

## 11. Evidence limitations

1. Nike does not report channel gross margin, product-level profit, customer economics, retention, acquisition cost or returns expense.
2. Running, Jordan and Sportswear are strategically important but are not reportable operating segments with full profit statements.
3. Normalized FY2026 tariff cost cannot be isolated because the tariff recovery and underlying tariff expense were not separately reconciled.
4. The latest balance sheet predates the November 1 debt maturity.
5. Economic reinvestment exceeds reported capex because product development, brand creation and much software work are expensed; Nike does not separately quantify them.
6. Current diluted weighted-average shares exclude 84 million anti-dilutive awards whose future dilution depends on modeled share price and award terms.
7. Official industry statistics are much broader than performance athletic goods, while Nike’s narrower market-size claim depends on undisclosed third-party or internal research.

## 12. Source register

All sources were retrieved November 26, 2026.

- **S1:** NIKE, Inc., [Form 10-K for the year ended May 31, 2026](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm), filed July 15, 2026. Relevant locations: cover; Business pp. 1–8; Risk Factors pp. 9–28; MD&A pp. 29–43; financial statements pp. 55–58; debt pp. 69–70; tax pp. 71–74; stock compensation pp. 75–77; segments pp. 83–87; contingencies and restructuring pp. 88–89.
- **S2:** NIKE, Inc., [Form 10-Q for the quarter ended August 31, 2026](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm), filed October 2, 2026. Relevant locations: financial statements pp. 1–4; Notes 7–9 and 13; segment note; contingencies; restructuring and supplier finance; MD&A.
- **S3:** NIKE, Inc., [2026 Proxy Statement](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000089/nke-20260715.htm), filed July 15, 2026. Relevant locations: board leadership p. 15; capital structure p. 19; performance shares; beneficial ownership p. 70.
- **S4:** NIKE, Inc., [Investor Day 2026 Transcript](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript), November 17, 2026. Relevant locations: Elliott Hill’s strategy and portfolio remarks; operations presentation; David Denton’s financial framework and capital-allocation remarks.
- **S5:** NIKE, Inc., [Form 8-K dated June 16, 2026](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000070/nke-20260616.htm), Item 5.02, CFO appointment.
- **S6:** NIKE, Inc., [Form 8-K dated October 1, 2026](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000184/0000320187-26-000184.pdf), Item 2.05, Pace program.
- **S7:** U.S. Bureau of Economic Analysis, [“Updated Summary of NIPA Methodologies”](https://apps.bea.gov/scb/issues/2026/09-september/0926-nipa-methodologies.htm), September 30, 2026, Table 1, clothing and footwear.
- **S8:** U.S. Bureau of Economic Analysis, [“The 2026 Annual Update of the National Economic Accounts”](https://apps.bea.gov/scb/issues/2026/09-september/0926-nea-annual-update.htm), September 30, 2026, Table A1 line 10.
- **S9:** U.S. Census Bureau, [“Advance Monthly Sales for Retail and Food Services, October 2026”](https://www.census.gov/retail/marts/www/marts_current.pdf?release=20261117), November 17, 2026, Table 1 pp. 3–4.

# Findings

### Baseline

| Line | Trailing twelve months | Latest fiscal year: FY2026 | Prior fiscal year: FY2025 | Two fiscal years ago: FY2024 |
|---|---:|---:|---:|---:|
| Revenue | **45,891 [D]** = 46,398 − 11,720 + 11,213 | **46,398 [S]** | **46,309 [S]** | **51,362 [S]** |
| Operating income | **3,758 [D]** = 3,797 − 927 + 888 | **3,797 [D]** = 19,911 GP − 16,114 SG&A | **3,702 [D]** = 19,790 − 16,088 | **6,311 [D]** = 22,887 − 16,576 |
| Net income | **3,093 [D]** = 3,108 − 727 + 712 | **3,108 [S]** | **3,219 [S]** | **5,700 [S]** |
| D&A | **750 [D]** = 747 − 190 + 193 | **747 [S]** | **775 [S]** | **796 [S]** |
| Capital expenditure | **676 [D]** = 684 − 207 + 199 | **684 [S]** | **430 [S]** | **812 [S]** |
| Working-capital investment | **1,627 [D]** = 1,678 − 897 + 846 | **1,678 [D]** | **787 [D]** | **−716 [D]**, cash release |
| Stock-based compensation | **688 [D]** = 715 − 185 + 158 | **715 [S]** | **709 [S]** | **804 [S]** |
| Other reinvestment: purchases of other assets, net | **65 [D]** = 65 − 0 + 0 | **65 [S]** outflow | **−8 [S]**, net inflow | **15 [S]** outflow |

### Segments

Segment operating income is derived as segment gross profit less segment SG&A, rather than Nike’s non-GAAP EBIT. The rows reconcile to consolidated operating income of $3,797 million.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, FY2026 | Revenue, FY2025 | Operating income, FY2026 |
|---|---|---:|---:|---:|
| North America | NIKE Brand footwear, apparel and equipment through wholesale, digital and owned stores | **20,511 [S]** | **19,572 [S]** | **5,362 [D]** = 9,351 GP − 3,989 SG&A |
| EMEA | Same NIKE Brand categories and channels across Europe, Middle East and Africa | **12,572 [S]** | **12,257 [S]** | **2,418 [D]** = 5,259 − 2,841 |
| Greater China | Same NIKE Brand categories and channels in Greater China | **5,847 [S]** | **6,586 [S]** | **1,222 [D]** = 2,670 − 1,448 |
| APLA | Same NIKE Brand categories and channels across Asia Pacific and Latin America | **6,243 [S]** | **6,251 [S]** | **1,380 [D]** = 2,624 − 1,244 |
| Global Brand Divisions | Centrally managed product creation, design, sports marketing, digital and enterprise activities; reported revenue is mainly licensing and miscellaneous brand activity | **49 [S]** | **48 [S]** | **−4,607 [D]** = −604 − 4,003 |
| Converse | Lifestyle footwear, apparel and accessories through wholesale and direct channels | **1,174 [S]** | **1,692 [S]** | **17 [D]** = 514 − 497 |
| Corporate / unallocated | Corporate administration, headquarters costs, centralized benefits, stock compensation, insurance and other unallocated items | **2 [S]** | **−97 [S]** | **−1,995 [D]** = 97 − 2,092 |

### Moats

| Item | Segment (or whole company) | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| NIKE, Swoosh, Jordan and related trademarks | Whole company | Legal and regulatory position | Prevents direct copying of names and brand identifiers; protects accumulated recognition | NIKE and Swoosh marks are registered in more than 190 jurisdictions. Counterpoint: legal exclusivity protects identifiers, not product demand. | Loss of use, enforcement or brand relevance; consumer attention migrates away from protected marks | **Structural** |
| Consumer and cultural affinity | NIKE Brand and Jordan | Customer captivity | Can support traffic, shelf demand, repeat purchase and full-price realization | Decades of sports and cultural association, athlete relationships and global recognition. Counterpoint: footwear switching costs are low, Direct sales are declining and several classic franchises are being reduced. | Sustained product misses, excessive discounting, reputational damage or competitors becoming more culturally relevant | **Outcome-dependent** |
| Product-creation system and technical know-how | NIKE Brand | Scarce resources and know-how | Differentiated performance products and a continuing pipeline rather than reliance on one model | Specialist design and engineering teams, athlete testing, proprietary Air components, patents and accumulated product data. Counterpoint: individual patents expire and competitors have demonstrated the ability to catch up. | Innovation fails to produce consumer demand, key know-how leaves, or rival performance becomes equivalent | **Outcome-dependent** |
| Athlete, team, league and federation relationships | Whole company | Strategic position | Product insight, sporting credibility, visibility at major events and marketing inventory unavailable to every rival | Thousands of relationships and the budget and operational reach to service them globally. Counterpoint: contracts are contestable, expensive and sometimes create endorser risk. | Contracts expire or are outbid, athletes lose relevance, or endorsements cease to affect purchase behavior | **Time-boxed** |
| Global sourcing and distribution scale | Whole company | Cost and scale | Amortizes design and demand creation across large volume and provides broad manufacturing and route-to-market options | Network of 95 footwear and 321 apparel factories, global distribution infrastructure and wholesale plus Direct reach. Counterpoint: factories are outsourced and accessible to rivals; logistics overcapacity and supplier concentration show that size does not guarantee lower cost. | Volumes fall below the fixed-cost base, suppliers gain bargaining power, tariffs fragment the network or partners reallocate shelf space | **Outcome-dependent** |
| Wholesale relationships plus owned digital/store access | NIKE Brand and Converse | Strategic position | Multiple routes to consumers, local assortments and the ability to launch products at global scale | Long-standing retailer relationships, 988 owned stores and established digital platforms. Counterpoint: retailers can switch brands and Nike’s digital revenue is currently contracting. | Partners reduce Nike allocation, Direct traffic economics deteriorate, or marketplace inventory remains promotional | **Outcome-dependent** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can performance products replace declining Sportswear, Jordan and Converse franchises without more discounting? | Management reports strong running growth, but running is not a reportable segment; Q1 footwear units fell 5%, Direct fell 9% currency-neutral and Converse fell 28%. | Quarterly unit, average-price, full-price sell-through and gross-margin disclosures by performance sport and Sportswear; reduced aged inventory without lower realized price. |
| When does Greater China stabilize, and at what profitability? | FY2026 revenue fell to $5.8 billion; Q1 FY2027 currency-neutral revenue fell 26%, wholesale 31% and footwear units 26%. | Several quarters of stable unit demand, average selling price, marketplace inventory and segment operating income, rather than FX-driven reported improvement. |
| What are the relative economics of wholesale and NIKE Direct? | Wholesale has recovered relative to Direct, but Nike does not disclose gross or contribution margin by channel. Digital revenue continues to fall. | Channel gross margin, fulfillment and returns expense, customer-acquisition cost, partner sell-through and inventory returns. |
| How much of Pace’s savings will remain after reinvestment and execution disruption? | Management targets $2.5 billion of FY2031 annual run-rate savings and expects roughly $1.0 billion of additional charges. These are forecasts, while earlier restructurings already cost $443 million in FY2024 and $385 million in FY2026. | Reported gross savings, reinvestment, net P&L benefit, cash charges and evidence that product creation and service levels are not deteriorating. |
| What is normalized gross margin after tariffs and the one-time tariff recovery? | FY2026 included a $986 million recovery that largely offset an undisclosed amount of tariff expense. | A filing reconciliation of gross tariff cost, refunds, product-price offsets and continuing sourcing changes. |
| Is the $1.6 billion TTM working-capital investment temporary? | Inventory rose to $7.8 billion, while receivable collections, severance payments and tax settlements distorted quarterly cash-flow lines. | Clean quarterly inventory, receivable, payable and supplier-finance movements together with weeks of supply and markdown data. |
| How was the November 1, 2026 $1.0 billion maturity settled? | The latest balance sheet still includes it; later filings reviewed do not specify repayment or refinancing. | The next balance sheet, a debt issuance filing or explicit company confirmation. |
| How large is dilution at the eventual fair value? | Q1 diluted shares were 1,484.2 million, but 84.0 million awards were excluded as anti-dilutive. | Award exercise-price and vesting detail run through the treasury-stock method at each modeled fair value. |
| What is the loss range from Belgian customs and European tax proceedings? | Nike says the Belgian matter could be material and cannot estimate the range; it disputes the EU state-aid inquiry. | Final rulings, quantified accruals, settlement terms or disclosed reasonably possible loss ranges. |