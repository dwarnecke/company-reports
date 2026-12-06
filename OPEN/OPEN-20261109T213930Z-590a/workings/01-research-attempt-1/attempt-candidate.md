# Opendoor Technologies Inc. — Research

## Research-stage conclusion

Opendoor is a scaled, single-segment residential market maker: it buys homes for cash, repairs and resells them, and cross-sells title, escrow, and recently mortgage services. Scale is real—4,865 homes purchased in 3Q26, approximately eight times Offerpad’s purchases—but durable economic advantage is not yet demonstrated.

The record shows three central facts:

- The model can produce positive per-home contribution, but that contribution has not consistently covered financing, corporate expense, stock compensation, and inventory errors. Five-year cumulative GAAP losses were $3.982 billion.
- Growth resumed sharply in 2026, but it consumed working capital. The mechanical trailing-twelve-month owner-cash-flow bridge is negative $2.870 billion, including $1.588 billion of working-capital investment and $358 million of net borrowing.
- The largest near-term external uncertainty is the enacted ROAD Act and its pending implementing rule. If Opendoor cannot use a purchased-for-resale or other exception, the company says the law could materially restrict its core activity.

No competitive advantage is yet proven to be structural beyond year ten. Opendoor has plausible proprietary-data, operating-process, and brand/trust advantages, but each remains outcome-dependent because filings do not show a matched-rival cost, pricing, or error-rate advantage.

No market quote, reverse DCF, sell-side estimate, price target, consensus figure, or desired valuation result enters this research.

## Valuation date and security

| Item | Identification |
|---|---|
| Valuation date | **November 9, 2026**, read from the shell at 15:59:47 CST |
| Legal issuer | **Opendoor Technologies Inc.**, a Delaware corporation |
| Security being researched | Common stock, par value $0.0001 per share |
| Exchange and ticker | The Nasdaq Stock Market LLC, **OPEN** |
| Other listed securities | OPENW, OPENL, and OPENZ warrants with $9, $13, and $17 exercise prices; these are separate securities and are not the valuation security |
| Latest cover-page shares | 930,238,919 common shares outstanding on October 29, 2026 |

Source: [SEC, Opendoor 3Q26 Form 10-Q, cover page; filed November 5, 2026](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

## Evidence and calculation conventions

All linked online sources were retrieved November 9, 2026 between 15:40 and 15:59 CST.

- **Sourced fact** means a reported filing, regulator, or company-document amount.
- **Derived** means arithmetic reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261109T213930Z-590a/workings/01-research-baseline.ps1).
- **Judgment** means an analytical classification or estimate, explicitly labeled.
- Monetary amounts are USD millions unless stated otherwise.
- The PowerShell script begins with a `2 + 3 = 5` decimal-arithmetic test and prints every material calculation.

Primary financial sources:

- [SEC, Opendoor FY2025 Form 10-K, Business pp. 3–12; MD&A pp. 51–57; financial statements pp. 76–81; relevant Notes pp. 82–117; filed February 19, 2026](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).
- [SEC, Opendoor 3Q26 Form 10-Q, financial statements pp. 4–9; debt Note 5 pp. 16–21; equity Note 10 pp. 24–25; Notes 13–19 pp. 27–31; MD&A pp. 32–50; market risk p. 52; legal/risk factors pp. 53–56](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- [SEC, Opendoor 3Q26 earnings release, selected highlights, guideposts, and financial tables; furnished November 5, 2026](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).
- [SEC, Opendoor FY2023 Form 10-K, MD&A pp. 42–49 and cash-flow statements pp. 74–75; filed February 15, 2024](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm).

## Baseline inputs

### Trailing twelve months

The period is FY2025 plus the nine months ended September 30, 2026 minus the nine months ended September 30, 2025.

The working-capital line reverses the sign of the cash-flow-statement contribution from mortgage loans held for sale, escrow receivables, inventory, other operating assets, accounts payable/accruals, interest payable, and operating leases. Thus, a positive number means cash investment.

Recheck:

- Revenue: `4,371 + 2,625 − 3,635 = 3,361`.
- Net loss: `−1,300 − 553 − (−204) = −1,649`.
- D&A: `44 + 24 − 33 = 35`.
- Capex: `12 + 13 − 9 = 16`.
- Working-capital investment: `−1,155 + 1,698 − (−1,045) = 1,588`.
- SBC, already expensed in net income: `159 + 347 − 54 = 452`.
- Net borrowing: `−1,906 + 1,755 − (−509) = 358`.

Sources: FY2025 and nine-month figures are sourced facts from the consolidated/condensed income and cash-flow statements in the [FY2025 10-K, pp. 76–80](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [3Q26 10-Q, pp. 4–8](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm); results are derived.

### Owner-cash-flow starting bridge

| Line | TTM amount | Status and treatment |
|---|---:|---|
| Net loss attributable to common | (1,649) | Sourced starting amount; not yet normalized |
| D&A | +35 | Sourced cash-flow add-back |
| Capex | (16) | Purchases of property/equipment and capitalized software |
| Working-capital investment | (1,588) | Derived; principally inventory expansion |
| Other identified reinvestment | (10) | Doma acquisition cash |
| Net borrowing | +358 | New borrowings less principal repayments |
| **Mechanical owner cash flow** | **(2,870)** | **Derived** |

This is a starting bridge, not a sustainable run-rate estimate. It includes a $934 million TTM debt-extinguishment loss in net income and a $1.588 billion inventory-driven working-capital use. Inventory valuation adjustments also recur. Later normalization therefore requires line-by-line judgment rather than adding all labeled adjustments back.

SBC receives no add-back: the TTM $452 million remains an expense under the specified owner-cash-flow policy. If a later valuation subtracts outstanding debt from enterprise assets, it must not also count the historical net-borrowing benefit a second time.

### Five-year operating history

| Sourced fact or derived ratio | 2021 | 2022 | 2023 | 2024 | 2025 |
|---|---:|---:|---:|---:|---:|
| Revenue | 8,021 | 15,567 | 6,946 | 5,153 | 4,371 |
| Gross margin | 9.1% | 4.3% | 7.0% | 8.4% | 8.0% |
| Contribution margin | 6.5% | 3.4% | (3.7)% | 4.7% | 3.4% |
| Adjusted EBITDA margin | 0.7% | (1.1)% | (9.0)% | (2.8)% | (1.9)% |
| Net margin | (8.3)% | (8.7)% | (4.0)% | (7.6)% | (29.7)% |
| D&A/revenue | 0.6% | 0.5% | 0.9% | 0.9% | 1.0% |
| Capex/revenue | 0.4% | 0.2% | 0.5% | 0.5% | 0.3% |
| Working-capital investment/revenue | 71.4% | (6.2)% | (36.8)% | 8.3% | (26.4)% |
| SBC/revenue | 6.7% | 1.1% | 1.8% | 2.2% | 3.6% |
| Homes sold | 21,725 | 39,183 | 18,708 | 13,593 | 11,791 |
| Homes purchased | 36,908 | 34,962 | 11,246 | 14,684 | 8,241 |
| Contribution per home sold | $24.2k | $13.4k | $(13.8)k | $17.8k | $12.7k |
| Ending inventory, homes | 17,009 | 12,788 | 5,326 | 6,417 | 2,867 |
| Ending inventory | 6,096 | 4,460 | 1,775 | 2,159 | 925 |
| Inventory over 120 days old | 8% | 55% | 18% | 46% | 33% |

Sources: [FY2023 10-K, MD&A pp. 42–49 and cash-flow statement pp. 74–75](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm) for 2021–2023; [FY2025 10-K, MD&A pp. 51–57 and cash-flow statement p. 80](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) for 2024–2025. Ratios and per-home figures are derived.

The full cycle shows that contribution economics can be positive, but have not established positive bottom-line economics. Even 2021—the only year in this series with positive adjusted EBITDA—had a $662 million GAAP loss. The 2022 inventory correction produced a $737 million inventory valuation adjustment and demonstrates that realized house-price and holding-period errors can erase several years of ordinary contribution.

### One-offs and normalization flags

Amounts are pre-tax sourced facts unless described as cash reinvestment. Parentheses denote gains.

| Period | Item, amount, and reported line |
|---|---|
| 2021 | Inventory valuation adjustment $56 in cost of revenue; legal contingency $14; RSU-related payroll tax $5; warrant fair-value gain $(12); equity fair-value gain $(35); acquisition cash $33 |
| 2022 | Inventory valuation adjustment $737; goodwill impairment $60; restructuring $17; legal contingency $46; debt-extinguishment loss $25; equity fair-value loss $35; acquisition cash $10 |
| 2023 | Inventory valuation adjustment $65; restructuring $14; debt-extinguishment gain $(216); equity fair-value loss $1 |
| 2024 | Inventory valuation adjustment $57; restructuring $17; debt-extinguishment loss $2; legal expense $5; Mainstay deconsolidation gain $(14); equity fair-value loss $7 |
| 2025 | Inventory valuation adjustment $57; restructuring $10; debt-extinguishment loss $924; equity fair-value loss $3; CEO make-whole expense $5; market-condition RSU SBC $103 |
| 9M26 | Inventory valuation adjustment $76; restructuring $3; debt-extinguishment loss $1; market-condition RSU SBC $301; CEO make-whole expense $9; Doma acquisition cash $10 |
| **TTM derived flags** | **Inventory valuation adjustment $85; restructuring $3; debt-extinguishment loss $934; market-RSU SBC $390; CEO make-whole $14; Doma reinvestment $10** |

Sources: [FY2023 10-K, MD&A pp. 48–49](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm); [FY2025 10-K, MD&A pp. 56–57 and cash-flow statement p. 80](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [3Q26 10-Q, cash-flow statement p. 8, equity Note 10 pp. 24–25, and restructuring Note 16 p. 29](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Inventory adjustments and restructuring have recurred, so labeling them does not by itself justify normalization. Market-RSU SBC is also a real cost to common owners. At September 30, none of the market conditions had been satisfied, and the company reported approximately $466 million of related unrecognized compensation expense over a weighted-average 2.2 years.

### Balance sheet, debt, and excess assets

At September 30, 2026:

- Cash and cash equivalents were $910 million.
- Restricted cash was $98 million and is excluded from excess assets.
- Inventory was $2.568 billion.
- Asset-backed debt had $2.367 billion of principal and $2.364 billion carrying value.
- Convertible debt had $712 million principal and $698 million carrying value.
- Total debt was therefore $3.079 billion principal and $3.062 billion carrying value, derived.
- Approximately 59% of asset-backed debt was floating-rate; the company estimated a 100-basis-point rate increase would add approximately $14 million of annual interest expense.
- The asset-backed obligations are generally limited to their VIE collateral, but collateral-value declines, aged inventory, and covenants can still create cash demands.

| Facility/note | Principal at 9/30/26 | Rate | Maturity |
|---|---:|---:|---|
| 2018-3 asset facility | 433 | 6.59% | Dec. 11, 2028 |
| 2019-1 | 172 | 6.70% | Feb. 18, 2028 |
| 2019-2 | 432 | 6.56% | Oct. 1, 2027 |
| 2019-3 | 255 | 6.66% | Apr. 4, 2029 |
| 2021-S1 | 100 | 6.43% | Aug. 24, 2027 |
| 2021-S3 | 625 | 3.75% | Jul. 31, 2027 |
| 2020-M1 mortgage facility | 200 | 12.50% | Feb. 25, 2029 |
| 2022-M1 mortgage facility | 150 | 12.50% | Nov. 1, 2027 |
| 2030-A convertible notes | 62 | 7.00% | May 15, 2030 |
| 2030-B convertible notes | 650 | 0.00% | Aug. 15, 2030 |

An additional 2018-2 facility had $1.0 billion of undrawn capacity and a June 25, 2027 maturity. Subsequent to quarter-end, two new facilities maturing in October and November 2030 raised aggregate capacity to approximately $8.5 billion and fully committed senior capacity to approximately $2.1 billion.

Source: [3Q26 10-Q, debt Note 5 pp. 16–21, subsequent-events Note 19 p. 31, and market risk p. 52](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

**Excess-assets judgment:** A $500 million minimum unrestricted operating cash balance is appropriate given historical year-end unrestricted cash of $999 million in 2023, $671 million in 2024, and $962 million in 2025; rapid inventory funding needs; collateral risks; and current losses. This produces:

- Excess cash: `910 − 500 = $410 million`.
- Retained Mainstay interest: $48 million, potentially non-operating but nonmarketable and related-party.
- **Possible excess assets: $458 million.**
- Restricted cash, operating inventory, and restricted VIE assets are excluded.

The Mainstay amount should receive a liquidity/realizability review before being separately valued. Sources: [FY2025 10-K, cash reconciliation p. 81](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [3Q26 10-Q, fair-value Note 7 p. 22 and related-party Note 14 pp. 27–28](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

### Best-supported diluted share count

| Component | Shares, millions | Treatment |
|---|---:|---|
| Cover-page common shares, Oct. 29, 2026 | 930.238919 | Sourced |
| Service-condition RSUs | 27.591 | Included |
| Options | 2.823 | Included gross; conservative because no treasury-stock offset |
| ESPP shares | 1.124 | Included |
| **Base diluted count** | **961.776919** | **Derived judgment** |
| Market-condition RSUs | 107.602 | Excluded from base; outcome-specific |
| Listed and other warrants | 99.587 | Excluded; exercise-price dependent |
| Shares underlying convertible notes | 163.324 | Excluded; settlement-price dependent |

Sources: [3Q26 10-Q, cover page, equity Note 10 pp. 24–25, and anti-dilutive-security table in Note 13 p. 27](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

The 9M26 GAAP weighted-average count of 958.163 million is historical and is not the best valuation-date denominator. Later valuation must not subtract convertible debt and simultaneously count all underlying conversion shares without a consistent settlement assumption. Capped calls also belong in the same scenario-specific treatment.

## Company investigation

### Business model and operating drivers

Opendoor reports one operating and reportable segment: residential real estate products and services. Its principal economics are:

1. **Cash Offer:** Opendoor uses its own balance sheet and asset-backed facilities to purchase a home, perform repairs, hold it, and resell it. Reported revenue is the gross resale price, so gross margin is the resale spread after purchase and direct home costs rather than a fee-only margin.
2. **Cash Now, More Later:** Formerly Cash Plus, this provides a large upfront payment and a potential residual after repair, resale costs, and contractual charges. It uses less upfront capital than a conventional purchase, but filings do not disclose cohort-level contract terms, seller outcomes, or profitability.
3. **Title and escrow:** More than 80% of eligible 2025 transactions used company title or escrow services. Revenue consists of transaction-related fees and insurance premiums; no recurring renewal stream is established.
4. **Mortgage:** Launched in Colorado in early 2026. Originations grew more than 400% sequentially in 3Q26, but the company does not yet disclose dollar revenue, loss rates, or standalone economics.

Sources: [FY2025 10-K, Business pp. 5–11](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [3Q26 earnings release, selected highlights](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

The few drivers that matter most to owner cash flow are:

- Homes acquired and sold.
- Purchase price relative to eventual resale value.
- Repair, holding, and direct selling cost per home.
- Inventory days and the percentage over 120 days.
- Contribution per home after direct costs.
- Property-financing cost.
- Marketing and acquisition cost per home.
- Fixed technology, operations, and G&A expense.
- SBC and other dilution.
- Inventory growth and its working-capital funding.
- Attach rates and incremental economics of title, escrow, and mortgage.

Contracts are generally transaction-specific. A completed home sale produces no renewal obligation or customer lock-in.

### Current operating position and guidance

3Q26 sourced facts:

| Measure | 3Q26 |
|---|---:|
| Revenue | 1,022 |
| Gross profit / margin | 38 / 3.7% |
| Net loss | (218) |
| Homes sold | 2,728 |
| Homes purchased | 4,865 |
| Contribution profit / margin | 34 / 3.3% |
| Adjusted EBITDA | (31) |
| Adjusted net loss | (66) |
| Ending inventory | 7,596 homes / 2,568 |
| Inventory over 120 days | 18% |

Derived unit figures:

- Revenue per home sold: **$374.6 thousand**.
- Gross profit per home sold: **$13.9 thousand**.
- Contribution per home sold: **$12.5 thousand**.
- Ending inventory per home: **$338.1 thousand**.

Contribution includes purchase, repair, holding, and direct selling costs, but excludes property financing, corporate fixed costs, SBC, taxes, and other owner claims. It is therefore not net unit profit or return on capital.

For 9M26, contribution was $117 million on 6,988 homes sold, or approximately $16.7 thousand per home. The decline to $12.5 thousand in 3Q and the rise in inventory over 120 days from 9% in 2Q to 18% in 3Q indicate that rapid acquisition growth must be assessed on eventual sell-through, not acquisition volume alone.

The company guided to:

- At least 40% year-over-year 4Q26 revenue growth. Applied to 4Q25 revenue of $736 million, the derived floor is approximately **$1.030 billion**.
- Sequentially lower contribution-profit dollars.
- Adjusted EBITDA loss of $70–$85 million.
- Approximately $90 million of SBC.

Source: [3Q26 earnings release, selected highlights, guideposts, and tables](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm). The original objective of positive adjusted net income within twelve months was not reached on the disclosed 3Q26 result.

### Industry structure and competitors

The company estimates that more than four million existing homes representing approximately $1.7 trillion of value trade annually, while less than 1% of transactions are completed through a digital cash-offer model. Nearly 90% of sellers still use an agent. These are market-opportunity facts, not evidence of a moat. A large unpenetrated market also attracts competing capital and technology. Source: [FY2025 10-K, Business pp. 3–5](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

Industry structure:

- Traditional agents, brokers, and ordinary listings remain the dominant substitute.
- Local brokerage entry is relatively easy.
- Principal iBuying requires more capital, centralized pricing, repair operations, and warehouse funding, making entry harder—but Offerpad demonstrates that it is replicable.
- Sellers can compare an Opendoor offer with an agent-assisted sale or other cash buyers. Bargaining power therefore remains meaningful, particularly when housing data are widely accessible.
- Housing cyclicality, interest rates, and local inventory affect both home-sale speed and financing expense.

Offerpad is the most directly comparable public cash-offer operator with separately disclosed economics. In 3Q26 it reported $78.1 million revenue, $6.5 million gross profit, an $11.5 million net loss, 210 cash-offer homes sold, and 605 purchased. It estimated only about 0.2% share in its active markets. Opendoor purchased 4,865 homes, **8.04 times** Offerpad’s purchases, but both remained loss-making at the net-income level. Source: [SEC, Offerpad 3Q26 Form 10-Q, financial statements p. 5; operating data pp. 26–27 and 31–35; market-share discussion p. 40](https://www.sec.gov/Archives/edgar/data/1825024/000119312526443850/opad-20260930.htm).

A reliable national company-share table cannot be established from primary disclosures because traditional brokered transactions are fragmented and the two companies define addressable markets differently.

Zillow is primarily a portal and lead platform rather than a current balance-sheet iBuyer, but it illustrates distribution and data power outside Opendoor. Zillow reports a database covering approximately 173 million U.S. homes and estimates that about 80% of U.S. residential transactions involve an agent using at least one Zillow product. This makes portals simultaneously customer-acquisition partners, price-transparency providers, and substitution threats. Source: [SEC, Zillow FY2025 Form 10-K, Business pp. 3–7](https://www.sec.gov/Archives/edgar/data/1617640/000161764026000015/z-20251231.htm).

### Customers, suppliers, and bargaining power

**Customers.** Home sellers and home buyers are dispersed consumers; no single-customer concentration is reported. Transactions are episodic, usually one-time, and lack contractual renewal. Customers can obtain agent valuations and competing cash offers, so switching cost is low. Opendoor’s convenience and closing certainty can matter, but the FTC record shows that net proceeds, repair deductions, and market-value comparisons are sensitive trust points.

**Suppliers and channels.** The company reports a network of approximately 450 local trade and service providers. It also depends on:

- Warehouse and mortgage lenders.
- Title underwriters.
- MLS data and listing systems.
- Real-estate agents and homebuilders.
- Lead and traffic channels such as Zillow and Redfin.
- Cloud and other technology vendors.

No quantitative contractor, lender, or portal concentration is disclosed. The capital providers have meaningful bargaining power through advance rates, maturities, interest rates, collateral tests, and covenants. Portals possess customer attention and property data that Opendoor cannot assume it controls exclusively.

Sources: [FY2025 10-K, Business pp. 7–11 and risk factors](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [3Q26 10-Q, debt Note 5 pp. 16–21](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

### Unit economics and capital return

The best disclosed unit measure is contribution per home. Its strengths and limitations are:

- It captures realized resale economics after purchase, repair, holding, and direct selling costs.
- It moves materially with acquisition cohort and housing conditions: $24.2 thousand per home in 2021, $13.4 thousand in 2022, negative $13.8 thousand in 2023, $17.8 thousand in 2024, and $12.7 thousand in 2025.
- It excludes financing, fixed expense, SBC, and taxes.
- Homes sold in a quarter are not the same cohort as ending inventory, so dividing quarterly contribution by ending inventory would not produce a valid capital return.
- The company does not disclose cohort-level invested capital or Cash Now, More Later economics. A reliable return on invested capital per home therefore cannot be established.

Scale has reduced certain reported costs: TTM marketing cost per acquired home fell approximately 57% and operations cost per home approximately 36% in the 3Q26 disclosure. That is evidence of operating leverage, but not yet a durable rival-relative cost advantage because total contribution margin remained 3.3% in 3Q and fixed operating expense was approximately $37 million for the quarter.

### Management, incentives, and capital allocation

Current leadership:

- **Kaz Nejatian**, CEO since September 2025 and President since October 21, 2026; formerly Shopify COO and VP of Product.
- **Christina Schwartz**, CFO since January 2026.
- **Giang LeGrice**, COO since November 2025.
- **Keith Rabois**, board chair.
- **Michael Alfred**, director since October 29, 2026.

Lucas Matheson stepped down as President on October 21, 2026 and is expected to advise through July 15, 2027. Previous CEO Carrie Wheeler resigned in August 2025; the former CFO ceased serving in September 2025. The short tenure and turnover mean the present team does not yet have a demonstrated full-cycle operating record.

Sources: [SEC, 2026 proxy statement, executive biographies pp. 26–28 and compensation pp. 39–44](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm); [SEC, October 21, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1801169/000114036126040415/ef20084206_8k.htm); [SEC, October 29, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1801169/000114036126041096/ef20084539_8k.htm).

CEO incentives are unusually equity-price sensitive:

- Approximately 40.886 million first-award performance RSUs have an initial $6.24 price gate.
- Another approximately 40.886 million performance RSUs have tranches at $9, $13, $17, $21, $25, $29, and $33.
- These awards align management with price appreciation, but create potentially material dilution and may reward share-price performance before durable owner cash flow is established.
- The 2025 annual performance awards were forfeited after the performance threshold was missed.

Capital-allocation record:

- Inventory has required large, rapidly changing working-capital commitments.
- In 2023, convertible-note repurchases generated a $216 million extinguishment gain.
- In 2025, equity issuance helped fund the repurchase of $264 million principal of convertible debt for approximately $1.176 billion, generating a $924 million accounting loss. Cover-page shares increased from approximately 720 million at year-end 2024 to approximately 957 million at year-end 2025.
- In 2026, Opendoor issued $650 million of zero-coupon convertible debt, spent $53 million on capped calls, and repurchased approximately 45.3 million shares for $161 million, or approximately $3.49 per share.
- Five-year cumulative GAAP losses were $3.982 billion.

The record demonstrates access to equity and structured debt, but also substantial dilution, debt restructuring, and capital churn. It does not yet demonstrate value-accretive through-cycle reinvestment.

### Governance, ownership, and reporting

Opendoor has one class of common stock with one vote per share and no disclosed controlling shareholder. The board remains divided into three classes, and directors may be removed only for cause by a majority vote—an entrenchment feature.

Reported holders include:

- Morgan Stanley: 111.627 million shares, or 11.5%, as of June 30, 2026. Source: [SEC Schedule 13G/A, Item 4](https://www.sec.gov/Archives/edgar/data/895421/000089542126000249/xslSCHEDULE_13G_X02/primary_doc.xml).
- BlackRock: 68.482 million shares, or 7.1%, on its reported measurement date. Source: [SEC Schedule 13G, Item 4](https://www.sec.gov/Archives/edgar/data/1801169/000201238326002919/xslSCHEDULE_13G_X02/primary_doc.xml).
- Directors and officers as a group held less than 1% as of the proxy’s March 30 measurement date; this percentage predates later issuances and awards.

Related-party items include:

- The CEO’s brother, Kia Nejatian, leads homebuilder partnerships and received disclosed salary, bonus, and RSU compensation.
- Co-founder Eric Wu bought approximately $5 million of shares in a private placement.
- The company retained a $48 million nonmarketable interest in related-party Mainstay following deconsolidation.

Source: [2026 proxy, governance p. 17, beneficial ownership pp. 71–72, and related-party transactions pp. 74–75](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm).

Deloitte has audited the company since 2015. Its FY2025 opinions on the financial statements and internal control were unqualified, and management reported effective disclosure controls in 3Q26. Inventory valuation was the auditor’s critical audit matter because forecast resale prices and related adjustments require significant judgment. No auditor disagreement is reported. This is a valuation-estimation sensitivity, not evidence that the statements are misstated. Source: [FY2025 10-K, auditor report pp. 74–75 and Item 9B](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

### Litigation and regulation

No individually material pending proceeding is disclosed beyond ordinary-course litigation and regulatory matters. Management says it does not currently expect those ordinary matters to have a material adverse effect; that is management’s assessment, not assurance. Source: [3Q26 10-Q, Note 17 p. 29 and Part II Item 1 p. 53](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

**FTC order.** In 2022, Opendoor entered a final FTC consent order and paid $62 million. The order prohibits misleading or unsubstantiated representations regarding seller net proceeds, costs, repair deductions, and home value. Opendoor neither admitted nor denied the allegations except as to jurisdiction. In 2024, the FTC reported distributing nearly $62 million to 54,689 consumers. Sources: [FTC, Final Consent Package, Decision and Order §§I–II, document pp. 15–17](https://www.ftc.gov/system/files/ftc_gov/pdf/C4777OpendoorFinalConsentPackage.pdf) and [FTC, “Opendoor Refunds,” April 2024](https://www.ftc.gov/enforcement/refunds/opendoor-refunds). The order directly attacks the proposed brand/trust advantage if disclosures or seller outcomes disappoint.

**ROAD Act.** The Restricting the Ownership of American Dwellings Act was enacted July 11, 2026 and becomes effective January 7, 2027. It generally prohibits a “large institutional investor,” defined around control of at least 350 single-family homes, from acquiring additional covered homes absent an exception, with penalties potentially equal to the greater of $1 million or three times the purchase price.

Treasury’s October 2026 proposed rule interprets being “in the business” broadly enough to include holding homes for resale or financial gain, while proposing a narrow temporary/incidental ownership exclusion. The proposal did not yet resolve the scope of a renovated/purchased-for-sale exception in a way that establishes Opendoor’s treatment. Opendoor states that classification as a covered, nonexempt investor could significantly harm its ability to buy and sell homes and access housing-related programs.

Sources: [U.S. Treasury, proposed ROAD Act regulations, pp. 1–3, 7–8, 65–74 and 80](https://public-inspection.federalregister.gov/2026-21675.pdf) and [Opendoor 3Q26 10-Q, risk factors pp. 54–56](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Other applicable regimes include state brokerage, title, escrow, mortgage, contractor and insurance licensing; RESPA, FCRA, TILA, ECOA, Fair Housing Act, GLBA, HMDA, SAFE Act, FTC Act, Dodd-Frank, privacy, data-security, and emerging AI/fair-lending rules. The company reports brokerage licenses in 44 states and Washington, D.C., title-agent licenses in 28 states, escrow licenses in six states, and a Colorado mortgage license obtained in February 2026. These licenses permit operation but are obtainable by qualified competitors and are not a demonstrated regulatory moat. Source: [FY2025 10-K, Business pp. 11–12](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

### Outside views used only as leads

These sources are self-selected, incomplete, and not inputs to assumptions, outcomes, or probabilities.

- A Reddit seller described valuing transaction speed while believing the final net proceeds were lower than an ordinary listing. The anecdote flags the central convenience-versus-price tradeoff but cannot establish typical economics. Source: [Reddit, “Selling to Opendoor in 2025,” original post](https://www.reddit.com/r/RealEstate/comments/1ojg2zh/selling_to_opendoor_in_2025/).
- BBB displayed 84 complaints over three years and 42 over twelve months at retrieval, including a Cash Now, More Later complaint involving expected listing price and residual payment. BBB itself warns that displayed narratives can be incomplete. These are unverified leads about disclosure and servicing, not established facts. Source: [Better Business Bureau, Opendoor complaint profile, complaint statistics and narratives](https://www.bbb.org/us/az/tempe/profile/real-estate/opendoor-1126-1000034363/complaints).
- Glassdoor displayed a 3.1/5 rating from 956 reviews, 45% willing to recommend, and 2.7/5 for senior management. Self-selection prevents inference about the entire workforce, but the comments reinforce the need to investigate turnover and execution capacity. Source: [Glassdoor, Opendoor employee ratings summary](https://www.glassdoor.com/Reviews/Opendoor-Reviews-E1021515.htm).

## Competitive-advantage assessment

The research supports no currently proven structural moat. Three mechanisms have a present barrier and potentially valuable benefit, but their durability depends on evidence not yet disclosed:

1. Proprietary transaction and condition data may improve pricing and repair decisions.
2. An integrated national workflow and provider network may produce lower costs at volume.
3. Transaction history and measured seller consideration may create trust and lower acquisition cost.

Evidence against durability is substantial:

- The $737 million 2022 inventory adjustment attacks the underwriting-data advantage.
- Offerpad’s continued operation demonstrates that the process is imitable, even if at smaller scale.
- Zillow has a much larger property database and powerful customer-distribution position.
- Positive contribution has not translated into positive net income.
- FTC restrictions and consumer complaints attack the trust mechanism.
- The ROAD Act can override all operating advantages by restricting inventory acquisition.
- The model sells a one-time, nonrenewing product, so it has no conventional switching-cost or network-effect moat.

## Required ending tables

### Baseline

| Line | Latest fiscal year FY2025 | Current YTD 9M26 | Prior-year YTD 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 4,371 | 2,625 | 3,635 | **3,361** |
| Net income/(loss) | (1,300) | (553) | (204) | **(1,649)** |
| D&A | 44 | 24 | 33 | **35** |
| Capex | 12 | 13 | 9 | **16** |
| Working-capital investment | (1,155) | 1,698 | (1,045) | **1,588** |

All three filing columns are sourced facts from the [FY2025 10-K, income/cash-flow statements pp. 76–80](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [3Q26 10-Q, pp. 4–8](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm); TTM results are derived and independently reproduced by the calculation script.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Proprietary home-condition and transaction evidence | Proprietary data and evidence base | Prospective benefit: fewer pricing, repair, and resale errors and faster offers | More than 313,000 completed transactions by 3Q26; proprietary home-condition fields and repair/resale feedback not fully present in public records | Ends if public/portal data, rival transaction histories, or AI close the error gap; data become stale; or adverse cohorts show no superior accuracy | **Outcome-dependent:** only in a later evidence-confirmed data-edge condition |
| Integrated acquisition, renovation, resale, and provider workflow | Process power and learning curve | Prospective lower marketing, acquisition, and operating cost per completed home | Centralized systems, national operating processes, approximately 450 local service providers, and materially greater purchase volume than the disclosed public direct rival | Ends if rivals copy the workflow, unit costs reverse at scale, or faster volume causes repair, holding-period, or quality failures | **Outcome-dependent:** only if scaled operating costs remain lower than matched rivals |
| Seller awareness and transaction trust | Brand, trust and reputation | Prospective lower customer-acquisition cost and greater seller consideration | A decade of completed transactions; company-reported seller NPS near 80 since 2021; over 20% consideration in its 21 oldest markets | Ends through FTC-order recurrence, disappointing seller net proceeds, service failures, or substitution by agent/portal brands | **Outcome-dependent:** only if independent customer outcomes confirm durable trust |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| $1.7 trillion market and less than 1% digital penetration | Market opportunity; attracts entrants | Addressable demand and later outcome probabilities |
| Nationwide footprint, volume, market share, and installed inventory | Result mistaken for cause | Scale measure; only the evidenced cost mechanism can qualify |
| Fast, convenient, certain cash offer | Product merit competitors can match | Customer adoption and outcome probability |
| Cash, warehouse capacity, zero-coupon debt, and capped calls | Cushion or funding; no unmatched structural funding cost established | Liquidity, dilution, refinancing, and solvency analysis |
| Brokerage, title, escrow, and mortgage licenses | Regulatory requirements obtainable by qualified rivals | Compliance cost and operating risk |
| Thirteen patents and trademarks | Issued rights are real, but no blocking claim scope, pricing premium, or cost advantage is evidenced | Nowhere unless blocking economics are demonstrated |
| Portal, agent, homebuilder, and lender relationships | Support rivals may obtain; also dependencies | Distribution, funding, counterparty risk |
| Title, escrow, and mortgage breadth | Cushion/diversification; transaction-tied and no lock-in shown | Incremental revenue and contribution |
| AI, talent, culture, and R&D spending | Capability claim without rival-relative outcome evidence | Execution assessment |
| Registered seller leads, offer volume, and seller consideration | Head start or result; not a network effect | Customer-acquisition evidence |
| 450-provider network and volume discounts by themselves | Result/capability; providers are not shown to be exclusive | Inputs to the process-power test |
| Recurring revenue label | No contractual renewal stream: home sales and attached services are episodic | Nowhere |
| Inventory diversification across markets | Cushion that reduces localized exposure but blocks no rival | Risk and capital requirements |
| Offerpad’s smaller scale or competitor weakness | Head start/rival weakness | Competitive intensity, not terminal advantage |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Does the ROAD Act permit Opendoor’s purchase-renovate-resale activity? | Act effective Jan. 7, 2027; proposed definition includes holding for resale, and Opendoor warns of significant adverse impact ([Treasury proposal pp. 65–74](https://public-inspection.federalregister.gov/2026-21675.pdf); [3Q26 10-Q pp. 54–56](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm)) | Final Treasury rule, authoritative exception interpretation, and resulting Opendoor operating changes |
| Will the 2026 acquisition cohorts retain positive contribution after full sell-through? | Purchases rose to 4,865 in 3Q while contribution per home fell and aged inventory doubled sequentially to 18% ([3Q26 release](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm)) | Cohort-level resale prices, days held, IVA, contribution, and financing through 2027 |
| Is Cash Now, More Later economically better than the conventional purchase model for both owners and sellers? | Company describes the structure but does not disclose cohort terms or economics; outside complaints flag residual-payment understanding | Standard contract, seller net-proceeds comparison, capital use, default/cancellation data, and cohort contribution |
| Does proprietary data produce superior pricing accuracy? | Large proprietary transaction history exists, but 2022’s $737 million IVA and continued current IVA show material errors | Matched-market forecast-error, loss-rate, and holding-period comparisons against competitors |
| Is there a durable unit-cost lead? | Marketing and operating costs per acquired home fell materially; Opendoor bought 8.04 times Offerpad’s homes in 3Q26, but remained loss-making | Consistent rival-relative acquisition, repair, holding, and fixed costs through multiple housing conditions |
| Can 2027 debt maturities be refinanced without costly equity or collateral calls? | Several asset facilities mature in 2027; current capacity is ample but secured and covenant-dependent ([3Q26 10-Q Note 5](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm)) | Renewal terms, advance rates, covenants, collateral performance, and liquidity after inventory sell-through |
| What is the fully diluted common-owner claim? | Base diluted count is 961.777 million, while market RSUs, warrants, and convertible shares could add materially | Share-price-dependent vesting/exercise, convertible settlement elections, and capped-call effectiveness |
| Can title, escrow, and mortgage generate adequate incremental capital returns? | High title/escrow attachment and rapid mortgage-originations growth, but no standalone profit or invested-capital disclosure | Segment-like revenue, loss, capital, attach-rate, and cohort-return disclosure |
| Has the FTC order impaired or strengthened seller trust and disclosure quality? | Consent order addresses net proceeds, costs, repairs, and value claims; company reports high NPS, while outside complaints remain self-selected | Independent post-order seller-outcome study, complaint rates per transaction, repeat regulatory history, and measured acquisition-cost retention |

**Research-stage finding:** OPEN is a scaled but still economically unproven residential market maker. Its proprietary data, operating process, and brand could support an advantage, but current primary evidence supports only outcome-dependent durability, while inventory risk, dilution, financing dependence, and unresolved ROAD Act treatment remain decisive constraints.