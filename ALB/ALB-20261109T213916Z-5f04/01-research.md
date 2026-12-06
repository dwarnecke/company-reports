# Albemarle Corporation (NYSE: ALB) — research dossier

All monetary figures are USD millions unless stated otherwise. **Fact** means directly reported; **derived** means reproduced from cited inputs; **judgment** means an analytical classification or estimate. Electronic sources were retrieved on November 9, 2026, between 15:39 and 15:55 CST. Calculations were rerun with PowerShell decimal arithmetic; the script and inputs are preserved in [01-research-baseline.ps1](C:\Users\Dylan\projects\company-reports\ALB\ALB-20261109T213916Z-5f04\workings\01-research-baseline.ps1).

No market quote, sell-side estimate, price target, reverse DCF, outcome, or outcome probability was used.

## Principal findings

- **Fact:** ALB names Albemarle Corporation’s one-vote common stock on the NYSE. A separate mandatory convertible preferred depositary share trades as ALB PR A. The valuation security is the common stock. [SEC, *Albemarle Q3 2026 Form 10-Q*, cover page](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).
- **Derived:** TTM revenue is $6,153.172 and reported net income attributable to common is $514.881. The TTM recovery is concentrated in Energy Storage and Windfield equity income, and remains highly sensitive to lithium prices.
- **Judgment:** Albemarle is economically two businesses: a volatile, price-taking lithium resource/conversion operation and a steadier bromine/specialty-chemicals operation. Their capital intensity, regulatory exposures, and return patterns should not be forecast as one homogeneous business.
- **Judgment:** The defensible competitive advantages are specific resource or concession rights—Greenbushes, the Chilean brine contract, JBC’s concession, and Magnolia leases—not Albemarle’s size, demand growth, patents in the aggregate, or conversion capacity.
- **Fact/derived:** Albemarle spent $6,640.185 on capex in 2021–2025, then recorded $1,180.806 of 2024 restructuring and asset-write-off adjustments, principally around Kemerton, before issuing approximately $2.2 billion net of mandatory convertible preferred stock. This is important adverse evidence on project selection and capital discipline. [SEC, *2025 Form 10-K*, Notes 17 and 19, pp. 124–126 and 129–130](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).
- **Judgment:** Reported TTM owner cash is not yet normalized. It contains a $172.748 working-capital release, $368.414 of nine-month joint-venture dividends, $726.8 of nine-month receivable sales, asset-sale effects, restructuring, and $1,732.949 of net debt repayment.

## Valuation date and security

**Valuation date:** November 9, 2026, from `Get-Date`; final research run timestamp was `2026-11-09T15:54:30-06:00`.

| Item | Finding |
|---|---|
| Legal issuer | **Fact:** Albemarle Corporation, a Virginia corporation |
| Valuation security | **Fact:** Common stock, $0.01 par value |
| Exchange and ticker | **Fact:** New York Stock Exchange, ALB |
| Voting class | **Fact:** One common class; one vote per share |
| Separate listed security | **Fact:** Depositary shares representing mandatory convertible preferred stock, ALB PR A |
| Common shares outstanding | **Fact:** 118,009,849 on October 28, 2026 |
| Best-supported diluted count | **Derived:** 137.137 million at the valuation date; reasonable mechanical range 136.065–139.566 million |

The diluted estimate is:

- 118.009849 common shares outstanding;
- plus 18.591 million incremental preferred shares using the Q3 conversion calculation;
- plus 0.536 million incremental stock awards;
- equals **137.136849 million**.

The preferred has 2.299769 million shares outstanding and converts on March 1, 2027 at 7.618–9.140 common shares per preferred share, producing the stated 136.065–139.566 million range. The actual rate depends on the prescribed future VWAP. The company’s Q3 adjusted diluted count of 137.135 million independently corroborates the central estimate. [SEC, *Q3 2026 10-Q*, cover and Note 11, pp. 1 and 22–23](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

## Baseline earnings and owner cash flow

The TTM calculation is latest fiscal year plus current nine months minus prior-year nine months.

| Line | Reproduced calculation | TTM result |
|---|---:|---:|
| Revenue | 5,142.733 + 4,725.141 − 3,714.702 | **6,153.172** |
| Net income attributable to common | (677.378) + 970.747 − (221.512) | **514.881** |
| D&A | 658.678 + 482.010 − 494.968 | **645.720** |
| Capex | 589.801 + 250.781 − 434.416 | **406.166** |
| Working-capital investment | (355.085) + 135.859 − (46.478) | **(172.748)** |
| SBC expense | 40.271 + 24.220 − 28.048 | **36.443** |
| Net borrowing | (454.665) + (1,291.593) − (13.309) | **(1,732.949)** |

Sources: [SEC, *2025 Form 10-K*, consolidated statements, pp. 68–72](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm); [SEC, *Q3 2026 10-Q*, statements of income and cash flows, pp. 5–8](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

### Mechanical owner-cash bridge

This is the policy-specified bridge before normalization:

| Component | Amount |
|---|---:|
| Reported TTM net income attributable to common | 514.881 |
| Plus D&A | 645.720 |
| Less capex | (406.166) |
| Less working-capital investment; negative investment is a cash release | +172.748 |
| **Owner cash before other identified reinvestment and net borrowing** | **927.183** |
| Plus net borrowing—new debt less repayments | (1,732.949) |
| **Owner cash after net borrowing, before other unidentified reinvestment** | **(805.766)** |

**Fact:** SBC remains inside net income and is not added back.

**Limitation:** “Other identified reinvestment” is not assumed to be zero. The filings do not isolate all Kemerton decommissioning, contract-cancellation, resource-development, factoring, and customer-prepayment cash effects in a way that supports a complete additional adjustment. The later modeling stage must normalize those items rather than interpreting $927.183 as sustainable owner cash.

### Cash-flow quality

- **Fact:** Albemarle sold $726.8 of receivables during the first nine months of 2026 and paid $4.8 of associated fees. This accelerates cash collection; the filing does not provide enough information to calculate CFO absent the program. [SEC, *Q3 2026 10-Q*, Note 7, p. 17](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).
- **Fact:** Windfield contributed $368.414 of cash dividends to operating cash flow during the same period, while $453.207 of total joint-venture equity income was reversed in the CFO reconciliation. [SEC, *Q3 2026 10-Q*, cash-flow statement, pp. 7–8](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).
- **Fact:** A customer prepaid $350 in 2025 for specified spodumene and lithium-salt deliveries through 2029; $87.5 was expected to be recognized within twelve months at year-end. This is financing from a customer, not free recurring cash. [SEC, *2025 10-K*, Note 2 and contract-liability disclosure, pp. 88–89](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

## Five-year financial history

Working-capital investment is the negative of the aggregate working-capital cash-flow effect. A negative ratio therefore denotes a cash release.

| Year | Revenue | Gross margin | Operating margin | Common net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 3,327.957 | 29.99% | 23.99% | 3.72% | 7.63% | 28.66% | (3.36%) | 0.60% |
| 2022 | 7,320.104 | 42.00% | 33.74% | 36.75% | 4.11% | 17.24% | 19.33% | 0.42% |
| 2023 | 9,617.203 | 12.33% | 2.62% | 16.36% | 4.47% | 22.40% | 9.42% | 0.38% |
| 2024 | 5,377.526 | 1.16% | (33.04%) | (24.47%) | 10.95% | 31.25% | (15.86%) | 0.60% |
| 2025 | 5,142.733 | 13.00% | (7.14%) | (13.17%) | 12.81% | 11.47% | (6.90%) | 0.78% |

Sources: [SEC, *2023 Form 10-K*, financial statements and Note 24, pp. 71–76 and 128–132](https://www.sec.gov/Archives/edgar/data/915913/000091591324000016/alb-20231231.htm); [SEC, *2025 Form 10-K*, financial statements and Note 25, pp. 68–72 and 143–146](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

**Meaning:** The cycle is not merely a revenue cycle. Margins, working capital, capex intensity, equity income, and D&A all move sharply. A five-year average that combines the 2022 lithium-price spike and 2024 trough would conceal the economics rather than normalize them.

### Segment baseline

| Segment | TTM revenue | TTM adjusted EBITDA | Margin |
|---|---:|---:|---:|
| Energy Storage | 4,045.703 | 2,001.677 | 49.48% |
| Specialties | 1,519.409 | 361.130 | 23.77% |

These are derived from FY2025 plus nine-month 2026 minus nine-month 2025 segment figures. Adjusted EBITDA is management’s non-GAAP measure and includes pre-tax Windfield equity income in Energy Storage. [SEC, *Q3 2026 10-Q*, Note 18, pp. 29–31](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

### Current company guidance—not an adopted forecast

Albemarle does not provide one price-independent 2026 outlook. It presents three cases based on observed lithium prices:

| Blended lithium price | Company revenue scenario | Company adjusted EBITDA scenario |
|---|---:|---:|
| Approximately $10/kg LCE | $4.1–$4.3bn | $0.9–$1.0bn |
| Approximately $20/kg LCE | $5.7–$6.0bn | $2.4–$2.6bn |
| Approximately $30/kg LCE | $7.5–$7.8bn | $4.2–$4.4bn |

Other current guidance includes Energy Storage volume of 225–235kt LCE; Specialties revenue of $1.4–$1.6 billion and adjusted EBITDA of $350–$375; capex of $300–$350; D&A of $660–$680; interest of $120–$140; and approximately 136 million diluted weighted-average shares. About 40% of salts volume, or one-third of total lithium volume, is under long-term agreements, but the scenarios assume current market prices flow through that contract book. [Albemarle, *Third Quarter 2026 Results*, “2026 Outlook Considerations,” tables following Q3 segment results](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Reports-Third-Quarter-2026-Results/default.aspx).

**Judgment:** This disclosure shows volume commitments but not fixed-price protection. It is evidence against treating the contract book as a pricing moat.

## Non-recurring and unusual items

Amounts below are pretax unless the filing specifies otherwise. Parentheses denote expenses or losses. The company’s non-GAAP reconciliation is used for identification, not accepted automatically as normalization: some “restructuring” reflects genuine failed investment.

| Period | Item and financial-statement location | Amount |
|---|---|---:|
| 2021 | Gain on sale of Fine Chemistry Services/business-sale line | +295.971 |
| 2021 | Acquisition and integration costs, SG&A | (12.670) |
| 2021 | Non-operating pension/OPEB | +78.814 |
| 2021 | Legal accruals/settlements, SG&A | (657.412) |
| 2021 | Charitable foundation contribution | (20.000) |
| 2021 | Indemnification expense | (39.381) |
| 2021 | Other unusual items | (47.702) |
| 2021 | Debt-extinguishment loss, interest | (28.955) |
| 2022 | Change in interest/property-sale loss | (8.400) |
| 2022 | Acquisition and integration costs | (16.259) |
| 2022 | Non-operating pension/OPEB | +57.032 |
| 2022 | Public-equity fair-value gain | +4.319 |
| 2022 | Other unusual expense | (8.331) |
| 2022 | Debt-extinguishment loss | (19.219) |
| 2023 | Inventory lower-of-cost-or-NRV charge, COGS | (604.099) |
| 2023 | MARBL restructuring gain | +71.190 |
| 2023 | Acquisition and integration costs | (26.767) |
| 2023 | Restructuring | (9.491) |
| 2023 | Goodwill impairment | (6.765) |
| 2023 | Non-operating pension/OPEB | +7.971 |
| 2023 | Public-equity fair-value loss | (44.732) |
| 2023 | DOJ/SEC legal accrual, SG&A | (218.510) |
| 2023 | Other unusual net gain | +10.588 |
| 2024 | Acquisition and integration costs | (6.223) |
| 2024 | Restructuring and asset write-offs, principally Kemerton | (1,180.806) |
| 2024 | Non-operating pension/OPEB | +11.335 |
| 2024 | Public-equity fair-value/sale loss | (70.758) |
| 2024 | Other unusual net gain | +67.760 |
| 2025 | Acquisition/integration/divestiture costs | (8.303) |
| 2025 | Restructuring and asset write-offs | (7.893) |
| 2025 | Goodwill impairment | (181.070) |
| 2025 | Refining Solutions long-lived-asset impairment | (245.600) |
| 2025 | Non-operating pension/OPEB | (17.710) |
| 2025 | Public-equity fair-value gain | +11.137 |
| 2025 | Other unusual expense | (41.423) |
| 2025 | Debt-extinguishment loss | (7.471) |

Sources: [SEC, *2023 10-K*, adjusted EBITDA reconciliation and related notes, pp. 54–58 and 129–132](https://www.sec.gov/Archives/edgar/data/915913/000091591324000016/alb-20231231.htm); [SEC, *2025 10-K*, adjusted EBITDA reconciliation and Notes 2 and 17, pp. 64–66, 82–85, and 124–126](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

The TTM specifically contains:

- **Q4 2025 derived from FY2025 less nine-month 2025:** acquisition/integration $3.212; restructuring $2.121; long-lived impairment $245.600; pension $16.732; public-equity gain $7.993; other expense $28.385; and debt-extinguishment loss $7.471.
- **Nine-month 2026:** $95.018 loss on sale of Refining Solutions, partly offset by a $42.300 gain on Eurecat; $41.241 restructuring; $6.087 acquisition/integration; $30.617 strategic costs; $3.279 pension; $6.838 public-equity loss; $21.862 other unusual expense; and a $12.5 debt-repurchase gain. [SEC, *Q3 2026 10-Q*, income statement, Notes 2 and 18, and adjusted-EBITDA reconciliation, pp. 5, 10–12, and 29–32](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

Tax effects cannot be reliably assigned to every item from disclosed data, so no after-tax normalization is asserted here.

## Balance sheet and excess assets

At September 30, 2026:

| Item | Amount | Treatment |
|---|---:|---|
| Cash and equivalents | 1,845.999 | Fact |
| Minimum operating cash | 500.000 | Judgment |
| Excess cash | 1,345.999 | Derived |
| Total debt, carrying value | 1,881.352 | Fact |
| Debt less all cash | 35.353 | Derived |
| Debt less excess cash | 535.353 | Derived |
| Excess cash per diluted share | $9.815 | Derived |

The $500 minimum is a **judgment**, informed by the company’s scale, cyclicality, foreign operations, and historical cash balances; it is not company guidance. Approximately $1.4 billion of current cash was held by foreign subsidiaries. Albemarle said access was not limited, although it intended to keep much of it outside the United States. [SEC, *Q3 2026 10-Q*, liquidity discussion, pp. 45–47](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

The $1,084.557 of investments is not classified as excess. It includes $970.6 of Windfield—an operating lithium supplier—and $113.957 containing retained Ketjen, public, private, and benefit-plan investments that are not sufficiently disaggregated to value separately without double counting. [SEC, *Q3 2026 10-Q*, Note 4, pp. 13–14](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

### Debt and maturities

| Instrument | September 2026 carrying value | Maturity/repayment |
|---|---:|---|
| 1.625% euro notes | 569.550 | 2028 |
| 3.45% notes | 109.240 | 2029 |
| 5.05% notes | 415.726 | 2032 |
| 5.45% notes | 200.966 | 2044 |
| 5.65% notes | 195.680 | 2052 |
| Interest-free loan | 300.000 | Five $60 annual installments beginning December 31, 2026 |
| Variable-rate borrowings | 17.808 | Primarily current/local |
| Finance leases | 103.836 | Through and beyond 2030 |
| Other | 10.500 | Various |
| Unamortized discount/issuance costs | (41.954) | Contra-debt |
| **Total debt** | **1,881.352** | $74.602 current; $1,806.750 long-term |

Albemarle repaid the $650 million 2027 notes and repurchased additional notes during 2026. After quarter-end it replaced its revolver with a $1.5 billion facility maturing October 29, 2031; no amount was drawn at inception. [SEC, *Q3 2026 10-Q*, Note 8 and subsequent-event credit disclosure, pp. 18–19 and 50–51](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

## Business model and operating drivers

### Energy Storage

**Fact:** Energy Storage sells lithium carbonate, lithium hydroxide, lithium chloride, and other lithium products into batteries, energy storage, automotive, and industrial applications. Revenue is driven principally by kilograms of LCE sold multiplied by realized price, with product and geography mix. Most revenue is recognized on shipment or delivery; many contracts use market indexes or variable pricing. [SEC, *2025 10-K*, Items 1 and 7, pp. 8–12 and 49–55](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

Its resource chain includes:

- 49% of Windfield/Talison’s Greenbushes hard-rock operation;
- 50% of MARBL/Wodgina;
- the Salar de Atacama brine contract in Chile;
- Silver Peak brine in Nevada;
- conversion plants in China, Chile, Australia, and the United States.

Windfield is economically central: nine-month 2026 sales were $2,266.024, net income was $1,161.169, and Albemarle recognized $466.775 of Windfield equity income. Albemarle also bought $1,116.736 of spodumene from unconsolidated affiliates, primarily Windfield, and owed them $330.110 at quarter-end. [SEC, *Q3 2026 10-Q*, Notes 4 and 17, pp. 13–14 and 28](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

**Owner-cash drivers:** lithium price and contract lag; LCE volume and mix; spodumene purchase and inventory cost; Windfield income and dividend conversion; Chilean royalties and commissions; conversion yield/utilization; maintenance and growth capex; and working capital.

### Specialties

**Fact:** Specialties sells bromine and bromine derivatives, cesium compounds, special lithium products, and related chemicals for flame retardants, oilfield completion fluids, pharmaceuticals, semiconductors, automotive uses, and other industrial applications. It sells principally through direct relationships with strategic customers. [SEC, *2025 10-K*, Item 1, pp. 9–12](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

Its principal bromine resources are:

- 50% of Jordan Bromine Company, using Arab Potash Company’s concession;
- Magnolia, Arkansas, brine leases and extraction infrastructure.

**Owner-cash drivers:** bromine volume and product mix, customer pricing, brine and chlorine costs, Jordan/Middle East logistics, plant utilization, and comparatively modest sustaining capex.

### Corporate and all other

After the 2026 sale of control of Refining Solutions, Albemarle reports two segments. Corporate and all other contains PCS, the retained 49% Ketjen interest, and corporate costs. Management expects post-transaction Ketjen/PCS earnings to be immaterial. [SEC, *Q3 2026 10-Q*, Note 18, pp. 29–31](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

## Industry and competitors

### Lithium

Albemarle identifies SQM, Tianqi, Ganfeng, Rio Tinto, Pilbara Minerals, Tesla, and numerous Chinese producers as competitors. Competition is based on price and indexes, product qualification, quality, reliability, service, and resource/conversion position. Albemarle expressly describes aggressive industry entry and expansion. [SEC, *2025 10-K*, Item 1, pp. 8–12](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

**Industry structure:**

- **Fact:** USGS reports 2025 global lithium mine output of approximately 290kt lithium metal excluding undisclosed U.S. production. Australia supplied 92kt, China 62kt, Chile 56kt, Argentina 23kt, and Zimbabwe 28kt. [USGS, *Mineral Commodity Summaries 2026—Lithium*, pp. 119–120](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026-lithium.pdf).
- **Derived:** Albemarle’s attributable 2025 production of 42kt lithium metal equates to 223.642kt LCE using the filing’s 0.1878 conversion factor. Its upper-bound mine share is 42/290 = **14.48%**; actual share is lower because U.S. production is omitted from the denominator.
- **Fact:** SQM reported 257.9kt of 2025 lithium-product sales and described that as about 14% of global lithium-chemical volume. Its lithium revenue of $2,288.2 implies $8.872 per sales kg, although product and contract mix make this an imperfect Albemarle comparison. [SQM, *2025 Annual Report*, lithium segment discussion, pp. 99, 109–110, and 147](https://ir.sqm.com/system/files-encrypted/nasdaq_kms/assets/2026/06/08/11-37-39/2025%20Annual%20Report.pdf).

**Judgment:** Mining is geographically concentrated, but ownership is not concentrated enough to give Albemarle unilateral pricing power. New resources require time, capital, permits, and qualification, yet the 2023–2025 price collapse and Albemarle’s own warnings show supply can eventually erode resource rents.

### Bromine and specialties

Albemarle identifies ICL, Lanxess, Rio Tinto, and producers in China and India as competitors.

- **Fact:** USGS reports only two primary bromine producers in Arkansas and 2025 non-U.S. output of roughly 430kt, led by Israel at 200kt and Jordan at 110kt; U.S. output is withheld. It also notes available flame-retardant substitutes, but no comparable substitute for bromine compounds in certain completion fluids. [USGS, *Mineral Commodity Summaries 2026—Bromine*, pp. 42–43](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026.pdf).
- **Fact:** Albemarle’s attributable 2025 bromine production was 126kt: 57kt from JBC and 69kt from Magnolia. A defensible global share cannot be calculated because USGS withholds U.S. production.
- **Fact:** ICL’s broader Industrial Products division reported 2025 revenue of $1,254, operating income of $220, adjusted EBITDA of $280, and capex of $81. The 22.3% EBITDA margin is useful context but not a pure bromine comparison. [ICL, *Fourth Quarter and Full Year 2025 Results*, Industrial Products table](https://investors.icl-group.com/reports-news-and-events/press-releases/press-releases-details/2026/ICL-Reports-Fourth-Quarter-and-Full-Year-2025-Results/default.aspx).

**Judgment:** Bromine has stronger entry barriers than lithium because resource quality, brine rights, environmental approvals, and extraction infrastructure are localized. Regulatory substitution risk partly offsets that structure.

## Customers, contracts, suppliers, and bargaining power

- **Fact:** Albemarle served approximately 1,900 customers in roughly 70 countries in 2025. No customer represented more than 10% of 2025 or 2024 sales; one represented approximately 12% in 2023. [SEC, *2025 10-K*, Item 1 and Note 25, pp. 8–12 and 145–146](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).
- **Fact:** Geographic concentration is material: 2025 China sales were $2,026.293, or 39.4% of consolidated revenue; South Korea was $789.547, the United States $890.498, and Japan $359.631.
- **Fact:** About 40% of salts volume is under long-term agreements, but management’s scenarios assume observed market pricing passes through the book. One customer’s $350 prepayment binds specified deliveries through 2029.
- **Judgment:** Individual-customer concentration is low, but geographic and end-market concentration is high. Market-indexed pricing means customers retain substantial price power during lithium oversupply.
- **Fact:** New lithium sources and products generally require customer quality certification. This creates delay and testing cost but the filings do not quantify churn, premium pricing, or renewal uplift sufficient to establish a broad switching-cost moat.
- **Fact:** Albemarle depends on joint-venture partners and operators for major inputs: Windfield/Talison at Greenbushes, MARBL at Wodgina, and APC at JBC. Its Windfield purchases materially increased in 2026.
- **Fact:** Important commodity inputs include chlorine, soda ash, energy, and freight. Albemarle cannot always pass cost increases through promptly. [SEC, *2025 10-K*, risk factors and raw-material discussion, pp. 13–28](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

## Unit economics and returns

### Reported operating units

For Q3 2026:

| Metric | Result |
|---|---:|
| Energy Storage sales volume | 56kt LCE |
| Energy Storage revenue | 1,118.795 |
| Disclosed realized price | $20.02/kg LCE |
| Implied revenue/kg | $19.978 |
| Energy Storage adjusted EBITDA | 559.806 |
| Adjusted EBITDA/kg | $9.997 |
| Adjusted EBITDA margin | 50.04% |
| Specialties adjusted EBITDA margin | 25.41% |

Q3 Energy Storage EBITDA includes $288.928 of equity income, principally Windfield, and therefore is not simply conversion-plant contribution margin. [SEC, *Q3 2026 10-Q*, Note 18, pp. 29–31](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm); [Albemarle, *Q3 2026 Results*, segment tables](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Reports-Third-Quarter-2026-Results/default.aspx).

### Resource economics

- **Greenbushes:** 79.8 million tonnes of attributable reserves at 1.9% Li₂O. The technical report’s mine, processing, G&A, and sustaining-capex estimates total about $58.24 per tonne of ore. This is not directly comparable to lithium-chemical revenue because it excludes conversion and other downstream costs.
- **Salar de Atacama:** 308kt of attributable lithium-metal reserves at 2,270 mg/L. The reserve model uses operating cost of approximately $6,742/t LCE plus $1,807/t of royalty, before all downstream and corporate costs. The economic contract runs to quota exhaustion or January 1, 2044.
- **JBC:** 2.1 million tonnes of attributable bromine reserves, exclusive concession access through 2058, and reserve-model operating cost of approximately $501/t; the reserve study assumes bromine prices of $2,690–$4,890/t.
- **Magnolia:** 2.658 million tonnes of attributable bromine reserves with reserve-model operating costs of approximately $1,460–$2,136/t, subject to lease terms, production, and royalty obligations.

Sources: [SEC, *2025 10-K*, Mineral Properties section and technical-report summaries, pp. 32–47](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

### Capital return proxies

True segment ROIC cannot be calculated because segment taxes, working capital, and joint-venture invested capital are not fully disclosed. A deliberately limited proxy is:

| 2025 proxy | Calculation | Result |
|---|---:|---:|
| Energy Storage adjusted EBITDA / average segment assets | 697.215 / 11,186.271 | 6.23% |
| Specialties adjusted EBITDA / average segment assets | 275.739 / 1,955.378 | 14.10% |

**Judgment:** Even before correcting EBITDA to NOPAT, the proxy shows Specialties produced materially more 2025 operating earnings per reported asset than Energy Storage. Energy Storage’s current high margins should not be projected without reconciling the price cycle, Windfield equity income, and failed conversion investment.

## Management, incentives, and capital allocation

**Current leadership:**

- Kent Masters remains chairman and CEO.
- Ragnar Udd is appointed president and CEO effective February 1, 2027. Masters is expected to become executive chair through the 2027 annual meeting.
- Neal Sheorey is CFO.

Udd previously held senior operational and commercial roles at BHP. [Albemarle, *CEO Succession Plan*, September 3, 2026](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Announces-CEO-Succession-Plan/default.aspx).

### Capital-allocation record

| 2021–2025 use/source | Amount |
|---|---:|
| Capex | 6,640.185 |
| Common dividends | 928.530 |
| Mandatory convertible preferred net proceeds in 2024 | Approximately 2,200 |
| Preferred liquidation value | Approximately 2,300 |

No common shares were repurchased in 2023–2025.

The strongest negative evidence is Kemerton:

- 2024 restructuring and asset-write-off adjustments totaled $1,180.806, including $1,013.503 of asset write-offs, $70.120 severance, $62.257 contract cancellation costs, and $34.926 other costs.
- Construction of Trains 3 and 4 stopped or was suspended; Train 2 entered care and maintenance.
- In February 2026 management also decided to put Train 1 into care and maintenance. Nine-month 2026 restructuring expense was $41.241, and another $60–$80 was expected during the remainder of 2026–2027. [SEC, *2025 10-K*, Note 17, pp. 124–126](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm); [SEC, *Q3 2026 10-Q*, restructuring footnote and MD&A, pp. 25–27 and 40–44](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

**Judgment:** Management responded quickly once the lithium price deteriorated, but the write-offs are evidence of weak prior cycle underwriting. Cost savings do not reverse the invested-capital loss.

### Incentives

The proxy reports:

- 2025 annual-incentive payout of 151.5%;
- zero payout on the three-year ROIC component because actual ROIC of 10.33% was below the 16% threshold;
- CEO reported compensation of $15.514 million and a 216:1 CEO-pay ratio;
- stock-ownership guidelines of six times salary for the CEO, four times for the CFO, and three times for other named executives.

[Albemarle, *2026 Proxy Statement*, compensation discussion and pay-ratio tables](https://www.sec.gov/Archives/edgar/data/915913/000091591326000050/alb-20260323.htm).

**Judgment:** The failed ROIC component is appropriately adverse evidence, but a 151.5% annual payout in a year with a common loss and major impairments suggests the annual plan can reward operational targets despite poor shareholder-level capital results.

## Governance, ownership, and reporting quality

- **Fact:** Major reported holders at March 11, 2026 were Vanguard at approximately 11.9%, Capital World Investors at 8.6%, and BlackRock at 8.2%. Directors and executives collectively held less than 1%. Some institutional percentages rely on each holder’s latest available Schedule 13G and therefore are not valuation-date holdings. [Albemarle, *2026 Proxy*, “Security Ownership,” pp. 29–30](https://www.sec.gov/Archives/edgar/data/915913/000091591326000050/alb-20260323.htm).
- **Fact:** The proxy reported no related-person transactions during 2025 or then proposed.
- **Fact:** PwC has audited Albemarle since 1994 and issued unqualified opinions on the 2025 financial statements and internal control. Energy Storage goodwill valuation was a critical audit matter.
- **Fact:** Albemarle revised prior cash-flow classifications for foreign-exchange forward settlements affecting 2022–2024 and Q1 2025. Management concluded the errors were immaterial; they did not affect the income statement or balance sheet. The 2026 Q3 filing continued to report effective disclosure controls. [SEC, *2025 10-K*, auditor report and Note 1, pp. 66–68 and 75–77](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).
- **Judgment:** The long auditor tenure merits monitoring but is not evidence of an audit failure. The cash-flow revision is a control-quality caution, not evidence that earnings were misstated.
- **Judgment:** The temporary executive-chair arrangement weakens separation during the CEO transition, partly mitigated by a lead independent director.

## Litigation, environmental regulation, and permits

### FCPA history

In September 2023 Albemarle agreed to pay more than $218 million to resolve DOJ and SEC investigations concerning agents and bribes in multiple countries from 2009–2017. DOJ attributed approximately $98.5 million of profit to the conduct. The company entered a three-year non-prosecution agreement, eliminated relevant agents, and terminated employees. [U.S. Department of Justice, *Albemarle to Pay Over $218 Million to Resolve FCPA Investigation*, September 29, 2023](https://www.justice.gov/archives/opa/pr/albemarle-pay-over-218m-resolve-foreign-corrupt-practices-act-investigation); [SEC, *Albemarle to Pay More Than $103.6 Million to Settle FCPA Violations*, Release 2023-209](https://www.sec.gov/newsroom/press-releases/2023-209).

The three-year period would ordinarily reach its scheduled end in 2026, but no primary document confirming formal termination was located. It therefore remains an unresolved monitoring item rather than a confirmed current liability.

### Current proceedings and environmental exposure

- **Fact:** The latest 10-Q reports ordinary-course CERCLA, product, contract, and premises matters and no material change in assessed legal exposure.
- **Fact:** Recorded environmental liabilities were $21.424; undiscounted estimated expenditures were approximately $33.8, with up to $38 pretax of additional reasonably possible loss.
- **Fact:** Albemarle remains exposed to water rights, pumping limits, royalties, community payments, and regulatory changes in Chile and at other extractive properties. [SEC, *Q3 2026 10-Q*, Notes 9 and 19, pp. 19–21 and 48–50](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

### Brominated flame retardants

Albemarle produces TBBPA and decabromodiphenyl ethane. In June 2026 EPA issued a draft TBBPA risk evaluation finding unreasonable risks to workers and the environment in certain conditions of use; final risk management could impose controls. [EPA, *EPA Takes Next Step in TSCA Review of Flame Retardant*, June 12, 2026](https://www.epa.gov/chemicals-under-tsca/epa-takes-next-step-tsca-review-flame-retardant-better-protect-workers-and).

ECHA is also preparing an Annex XV restriction dossier covering certain non-polymeric aromatic brominated flame retardants, with submission expected in December 2026. [ECHA, *Current activities on restrictions*, brominated flame-retardants entry](https://echa.europa.eu/en-GB/current-activities-on-restrictions).

**Missing:** Albemarle does not disclose revenue or profit by molecule, preventing quantification of the affected cash flow.

### Kings Mountain

The U.S. Department of Energy issued a final environmental assessment and finding of no significant impact in March 2026 for the proposed Kings Mountain lithium project, supported in part by a federal grant. It remains a development project, not a producing barrier. [U.S. Department of Energy, *DOE/EA-2265 Kings Mountain Lithium Mine Project*, March 30, 2026](https://www.energy.gov/nepa/doeea-2265-kings-mountain-lithium-mine-project-city-kings-mountain-nc).

## Outside views used as leads

These sources did not determine any forecast assumption:

- Indeed showed approximately 3.6/5 across 199 reviews, with management and job-security scores around 3.0; Glassdoor showed approximately 3.4/5 across 461 reviews and weaker senior-management scores. These are self-selected and unverifiable, but consistent with restructuring-related morale and execution risk. [Indeed, *Albemarle employee reviews*](https://www.indeed.com/cmp/Albemarle-6/reviews); [Glassdoor, *Albemarle reviews*](https://www.glassdoor.co.uk/Reviews/Albemarle-Reviews-E2561.htm).
- Australian reporting described roughly 275 jobs affected by Kemerton Train 1’s shutdown. The number is an outside report; the shutdown itself is verified in SEC filings. [ABC News, *Albemarle Kemerton lithium refinery shut down*, February 12, 2026](https://www.abc.net.au/news/2026-02-12/albemarle-kemerton-lithium-refinery-shut-down/106334822).
- Practitioner discussion raised concerns about repeated layoffs and management culture, but it is anecdotal and receives no quantitative weight. It is a lead for monitoring employee turnover, safety, and execution, not a sourced operating fact.

## Required closing tables

### Baseline

| Line | Latest fiscal year FY2025 | Current YTD—9M 2026 | Prior-year YTD—9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 5,142.733 | 4,725.141 | 3,714.702 | **6,153.172** |
| Net income attributable to common | (677.378) | 970.747 | (221.512) | **514.881** |
| D&A | 658.678 | 482.010 | 494.968 | **645.720** |
| Capex | 589.801 | 250.781 | 434.416 | **406.166** |
| Working-capital investment | (355.085) | 135.859 | (46.478) | **(172.748)** |
| SBC expense—already in net income | 40.271 | 24.220 | 28.048 | **36.443** |
| Net borrowing | (454.665) | (1,291.593) | (13.309) | **(1,732.949)** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| 49% Greenbushes/Windfield interest | Cornered resource | Access to a producing, high-grade 1.9% Li₂O deposit; supports lower feed cost and resource rent | Existing equity interest, producing mine, reserves, infrastructure, and qualified supply chain cannot be reproduced at the same deposit | Reserve depletion; title or JV loss; partner conflict; substitution; or sustained price below economic cost | **Structural**, but economics remain price-sensitive |
| Salar de Atacama contract and operating approvals | Regulatory and reimbursement standing | Access to high-grade brine and associated unit-cost/resource economics | Existing state contract, quota, permits, installed ponds and conversion infrastructure | Quota exhaustion or January 1, 2044; earlier revocation, water restriction, royalty/price-control change, or displacement | **Structural**—contract extends beyond year 10 |
| JBC/APC bromine concession | Regulatory and reimbursement standing | Low reserve-model extraction cost and retained access to scarce Jordanian brine | APC’s exclusive concession through 2058, Albemarle’s 50% JBC interest, installed extraction/processing facilities | 2058 expiry; concession or partner loss; nationalization; regulation; resource depletion | **Structural** |
| Magnolia brine leases and infrastructure | Cornered resource | Reserve-model cost below the study’s price range and access to U.S. bromine supply | Existing leases, mineral/brine access, wells, pipeline, and processing infrastructure | Lease noncompliance or expiry, reserve depletion, environmental restriction, substitution | **Structural** |
| $350 customer prepayment/delivery contract | Switching costs and lock-in | Contracted demand and customer funding for specified deliveries | Customer has prepaid and is contractually committed to specified spodumene/lithium-salt purchases | Delivery completion, termination, or 2029 expiry | **Time-boxed** |

The main erosion channels are lithium rival entry and imitation attacking Greenbushes/Salar rents; indexed customer pricing attacking any price premium; government water, royalty, and concession intervention attacking Salar and JBC; EPA/ECHA substitution rules attacking bromine demand; partner power attacking Windfield, Wodgina, and JBC; and conversion execution failure preventing resource advantages from reaching shareholders.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| More than 1,500 active patents and 750 pending applications | **Capability claim:** no material patent, protected revenue, expiry schedule, or demonstrated rival exclusion is identified | Product-development risk; nowhere in terminal economics until mapped to protected cash flow |
| Lithium and bromine demand growth | **Market opportunity:** growth attracts investment and entry | Outcome probability and industry volume, not moat-supported margin |
| Kings Mountain and other development projects | **Contingent or unproven; support rivals can obtain:** permitting and grants do not establish production or returns | Outcome probability, funding, and future reinvestment |
| Kemerton, Meishan, and other conversion capacity | **Head start/capability claim:** capacity itself blocks no rival; Kemerton impairments are contrary evidence | Execution risk, capex, utilization, and outcome probability |
| Wodgina resource and production growth | **Cornered asset but unproven advantage:** the filing does not establish a durable lower cost or superior return after full reinvestment | Volume and asset-specific economics; could become a moat if comparative returns are demonstrated |
| Approximately 1,900 customers in 70 countries | **Cushion or diversification** | Customer/geographic risk and cash-flow volatility |
| Approximately 40% of salts volume on long-term contracts | **Result mistaken for cause:** prices remain substantially market-linked; only the specific prepaid agreement evidences lock-in | Volume visibility and pricing sensitivity |
| Customer qualification requirements | **Product merit/time cost:** evidence shows certification friction but not quantified retention or premium | Volume ramp and customer adoption assumptions |
| Market share, production scale, installed base, and current EBITDA margin | **Result mistaken for cause** | Descriptive baseline only; the underlying resource barriers are classified separately |
| Vertical integration | **Result mistaken for cause:** its defensible mechanisms are the resource and concession rights already identified | Cost and execution analysis, without double counting |
| Cost-reduction program and productivity claims | **Capability claim:** rivals can also reduce cost; permanence is unproven | Margin evidence only after sustained results |
| Management expertise, culture, R&D, and capital spending | **Capability claim:** no evidenced result rivals cannot match; Kemerton is adverse evidence | Execution and capital-allocation risk |
| Liquidity and revolver availability | **Cushion or diversification** | Funding risk and survival, not growth or terminal returns |
| Federal grants, partners, and capital markets | **Support rivals can obtain** | Funding assumptions |
| Product reliability and quality claims | **Product merit:** valuable but no measured premium or exclusive protection was established | Volume, qualification, and outcome probability |
| Albemarle brand | **Brand not demonstrated:** no measured price premium or preference | Nowhere unless later evidence establishes pricing or retention |
| Network effects, counter-positioning, proprietary data, and structural funding advantage | **No present evidence** | Nowhere |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is sustainable cash cost and return by lithium asset and conversion route? | Resource technical reports disclose partial mine/brine costs; segment EBITDA combines products, conversion, and Windfield equity income. [2025 10-K, Mineral Properties and Note 25](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm) | Audited product-level sales, cash cost, maintenance capex, working capital, and invested capital for Greenbushes, Wodgina, Salar, Silver Peak, and each conversion plant |
| How much of Q3 2026 Energy Storage margin is durable rather than price and inventory timing? | Q3 realized price was $20.02/kg; management said Q4 would consume higher-cost spodumene inventory. [Q3 results, Energy Storage and outlook tables](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Reports-Third-Quarter-2026-Results/default.aspx) | Several quarters at stable market prices plus a bridge separating resource margin, conversion margin, inventory lag, royalties, and JV income |
| What return did Kemerton earn on total cash invested, and what liabilities remain? | More than $1.18bn of 2024 restructuring/asset-write-off adjustments and further 2026 care-and-maintenance costs are disclosed, but cumulative project cash spend and salvage are not. [2025 10-K, Note 17](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm) | Project-level invested capital, cumulative production and EBITDA, remaining cancellation/take-or-pay obligations, salvage proceeds, and restart economics |
| What protection does the lithium contract book actually provide? | Approximately 40% of salt volume is long term, but the company’s scenarios assume market pricing flows through it. | Contract duration, floor/ceiling formulas, lags, take-or-pay terms, termination rights, and customer concentration by committed volume |
| How reliably does Windfield equity income become cash available to Albemarle? | Nine-month 2026 equity income and dividends were both large but unequal; Albemarle also purchases material feedstock from Windfield. [Q3 10-Q, Notes 4 and 17](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm) | Windfield financial statements, dividend policy, debt/capex commitments, related-party pricing, and partner governance rights |
| How much Specialties revenue and profit is exposed to flame-retardant restrictions? | EPA and ECHA are evaluating products Albemarle manufactures, but molecule-level sales are undisclosed. | Revenue, contribution margin, and substitution readiness by TBBPA and other restricted molecule, plus final EPA/ECHA rules |
| Is reported cash conversion sustainable without receivable sales and customer prepayments? | $726.8 of nine-month receivables were sold; a customer prepaid $350 in 2025. | CFO bridge excluding receivable sales, prepayments, restructuring, divestiture cash, and nonrecurring JV distributions |
| What capital-allocation policy will Ragnar Udd adopt? | CEO transition becomes effective February 1, 2027; Kemerton and the preferred issuance are the inherited record. | Post-transition project hurdles, asset-level ROIC targets, dividend/debt priorities, and board oversight after Masters leaves the executive-chair role |
| What are Albemarle’s current global chemical and bromine shares? | Mine production gives only an upper-bound lithium share; U.S. bromine output is withheld and company chemical-sales volume is incomplete. | Full-year lithium chemical sales by LCE, global denominator on the same basis, and Albemarle/U.S. bromine output disclosure |