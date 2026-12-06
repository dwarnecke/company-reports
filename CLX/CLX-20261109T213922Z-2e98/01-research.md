# The Clorox Company (NYSE: CLX) — Research stage

All dollar amounts are USD millions unless stated otherwise. Evidence labels:

- **Fact** — reported by the cited primary source.
- **Derived** — reproduced from cited inputs with decimal arithmetic.
- **Judgment** — analytical classification or estimate; evidence and limitation stated.
- **Outside lead** — non-primary evidence used only to identify an issue, not to choose assumptions.

No market quote, analyst forecast, reverse DCF, outcome, or probability enters this research.

## Executive findings

1. **The reported history is unusually distorted.** FY2023–FY2026 contains a $445 VMS impairment, a $240 Argentina exit loss, a $171 pension settlement, a $118 VMS divestiture loss, a cyberattack and insurance recovery, and ERP shipment timing that added roughly 3.5 percentage points to FY2025 sales and subtracted roughly 7.5 points from FY2026 growth. Those items must be separated before establishing normalized earnings.

2. **The latest TTM baseline is substantially more comparable than FY2026 revenue, but not yet normalized.** TTM revenue is $7,196, common net income $677, D&A $265, capex $209, and working-capital investment negative $64—a $64 cash release. The TTM includes only six months of GOJO and $84 of pretax GOJO acquisition/integration costs.

3. **GOJO changes both the business mix and financial risk.** Clorox paid $2,147 gross cash consideration, acquired a professional-products business with an installed base of roughly 20 million dispensers, and materially increased debt. Debt carrying value was $5,158 at September 30, 2026, versus $2,488 at June 30, 2025.

4. **The balance sheet is not a source of material excess value.** Cash was $184. A $150 minimum operating balance is a judgment based on recent cash balances and operating scale, leaving only $34 of estimated excess cash; $3 of restricted cash and offsetting deferred-compensation trust assets are excluded.

5. **Customer power is a central constraint.** Walmart represented 25% of Q1 FY2027 sales and 26%–27% in recent fiscal years. The five largest customers account for approximately half of sales. Products are generally sold through individual purchase orders rather than protective long-term contracts.

6. **Only four present advantages meet the stated moat test:** established consumer/professional brand trust; GOJO’s installed dispenser switching cost; GOJO’s issued patent portfolio; and the exclusive, royalty-free Glad IP rights acquired from P&G. Only the established brand advantage is presently supported as structural. Scale, category share, regulatory compliance, innovation spending, ERP savings, broad distribution and category growth are not themselves moats.

---

## Valuation date and security

**Valuation date — Fact:** November 9, 2026, obtained with PowerShell `Get-Date` at 15:53:28 CST.

**Security — Fact:** The legal issuer is **The Clorox Company**, a Delaware corporation. Ticker **CLX** identifies its **common stock, $1 par value**, listed on the **New York Stock Exchange**. The balance sheet authorizes preferred stock but none is issued; there is no second publicly traded common class requiring a class adjustment. The valuation therefore attaches to the single common class traded as CLX. [S1, cover page](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm) [S4, cover and p.5](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

**Shares — Fact and derived estimate:** The October 19, 2026 cover-page count was 121,147,396 shares outstanding. Q1 FY2027 basic and diluted weighted-average shares were 121.619 million and 122.027 million, respectively, a 0.408 million incremental dilutive effect. Applying that effect to the newer cover count gives a **121.555396 million point diluted-share estimate**. This is a valuation-date estimate, not a reported GAAP weighted average. Another 2.589 million awards were antidilutive at the quarter’s average market price and are not included. [S4, cover; Note 7](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

Calculation:

```text
121.147396 + (122.027 - 121.619) = 121.555396 million
```

---

# Baseline financial inputs

## TTM reconciliation

The TTM period is October 1, 2025 through September 30, 2026. It is calculated as FY2026 plus Q1 FY2027 less Q1 FY2026. Income-statement and cash-flow inputs come from the FY2026 annual financial statements and latest 10-Q. [S2, pp.27 and 31](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S4, pp.3 and 6](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | TTM | Classification |
|---|---:|---:|---:|---:|---|
| Revenue | 6,720 | 1,905 | 1,429 | **7,196** | Derived |
| Net income attributable to Clorox/common | 587 | 170 | 80 | **677** | Derived |
| D&A | 247 | 74 | 56 | **265** | Derived |
| Capital expenditures | 207 | 38 | 36 | **209** | Derived |
| Working-capital investment | (120) | 74 | 18 | **(64)** | Derived; negative is a cash release |
| Stock-based compensation | 48 | 9 | 10 | **47** | Derived; remains an expense |

Working-capital investment is the negative of the cash-flow-statement changes in receivables, inventory, prepaid/current assets and accounts payable/accruals. Operating leases and income-tax balances are excluded to avoid treating financing/tax timing as operating working capital.

Rechecks:

```text
Revenue:             6,720 + 1,905 - 1,429 = 7,196
Common net income:     587 +   170 -    80 =   677
D&A:                   247 +    74 -    56 =   265
Capex:                 207 +    38 -    36 =   209
WC investment:        (120)+    74 -    18 =   (64)
SBC:                     48 +     9 -    10 =    47
```

TTM ratios derived from the same inputs are: net margin **9.41%**, D&A/revenue **3.68%**, capex/revenue **2.90%**, working-capital investment/revenue **negative 0.89%**, and SBC/revenue **0.65%**.

### Research-stage owner-cash diagnostic

No normalized net-income assumption is selected at this stage. The mechanical bridge using reported TTM income is therefore only a diagnostic:

```text
Before acquisition/IP reinvestment and financing:
677 + 265 - 209 - (-64) = 797

Net borrowing:
2,565 new long-term debt + 89 increase in short-term notes - 214 repayments
= 2,440

After $2,104 GOJO net-cash acquisition and $476 Glad IP payment:
677 + 265 - 209 - (-64) - 2,104 - 476 + 2,440 = 657
```

**Derived:** reported-period owner cash is $657 under the prescribed bridge. It is not normalized owner cash because it includes unusual expenses and a large debt-funded acquisition. SBC is not added back. GOJO is counted as other reinvestment and the associated borrowing is counted once. [S2, Statement of Cash Flows and Note 2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S4, p.6](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

The reproducible calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261109T213922Z-2e98/workings/01-research-baseline.ps1). It begins with a successful decimal test, `2 + 3 = 5`.

## Five-year history

Amounts before slashes are dollars; percentages after slashes are ratios to revenue. Net income is attributable to Clorox/common. [S2, Statements of Earnings and Cash Flows](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S3, Statements of Earnings and Cash Flows](https://www.sec.gov/Archives/edgar/data/21076/000002107623000037/clx-20230630_d2.htm)

| Fiscal year | Revenue | Common NI / margin | Gross margin | D&A / sales | Capex / sales | WC investment / sales | SBC / sales |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 7,107 | 462 / 6.50% | 35.8% | 224 / 3.15% | 251 / 3.53% | 133 / 1.87% | 52 / 0.73% |
| 2023 | 7,389 | 149 / 2.02% | 39.4% | 236 / 3.19% | 228 / 3.09% | (201) / (2.72%) | 73 / 0.99% |
| 2024 | 7,093 | 280 / 3.95% | 43.0% | 235 / 3.31% | 212 / 2.99% | 94 / 1.33% | 74 / 1.04% |
| 2025 | 7,104 | 810 / 11.40% | 45.2% | 219 / 3.08% | 220 / 3.10% | 215 / 3.03% | 81 / 1.14% |
| 2026 | 6,720 | 587 / 8.74% | 42.3% | 247 / 3.68% | 207 / 3.08% | (120) / (1.79%) | 48 / 0.71% |

**Interpretation — Judgment:** capex and D&A are relatively stable at roughly 3%–4% of sales, but reported net margins and working capital are not stable normalization anchors. ERP shipment timing, restructuring, divestitures, the cyberattack and GOJO acquisition meaningfully alter individual years.

## Segment history and unit economics

Clorox reports adjusted EBIT rather than operating capital or owner cash by segment. The following therefore measures accounting contribution per $100 of segment sales, not full unit economics. [S2, Note 22](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S3, Note 19](https://www.sec.gov/Archives/edgar/data/21076/000002107623000037/clx-20230630_d2.htm)

| FY | Health & Wellness sales / EBIT / margin | Household | Lifestyle | International |
|---|---:|---:|---:|---:|
| 2022 | 2,427 / 381 / 15.70% | 1,984 / 234 / 11.79% | 1,253 / 280 / 22.35% | 1,180 / 97 / 8.22% |
| 2023 | 2,532 / 594 / 23.46% | 2,098 / 308 / 14.68% | 1,338 / 284 / 21.23% | 1,181 / 89 / 7.54% |
| 2024 | 2,485 / 719 / 28.93% | 1,950 / 260 / 13.33% | 1,275 / 253 / 19.84% | 1,162 / 122 / 10.50% |
| 2025 | 2,697 / 840 / 31.15% | 2,001 / 325 / 16.24% | 1,303 / 290 / 22.26% | 1,065 / 110 / 10.33% |
| 2026 | 2,697 / 678 / 25.14% | 1,787 / 192 / 10.74% | 1,123 / 208 / 18.52% | 1,113 / 113 / 10.15% |
| Q1 FY2027 | 918 / 209 / 22.77% | 423 / 30 / 7.09% | 283 / 60 / 21.20% | 281 / 31 / 11.03% |

Health & Wellness includes only three months of GOJO in FY2026 and six months in the TTM. Household is currently the lowest-margin domestic segment and has meaningful resin, agricultural-commodity and retailer exposure.

**Fact:** Clorox does not disclose customer acquisition cost, lifetime value, SKU-level contribution, retailer churn, unit volumes, manufacturing cost per unit, or invested capital by segment. Those missing data prevent a true customer-, SKU- or asset-level return calculation.

**Derived:** Clorox’s company-defined FY2026 adjusted ROIC was approximately **18.44%**, calculated as $775 adjusted after-tax profit divided by $4,202 average capital employed. The measure is non-GAAP and the average-capital denominator underweights GOJO because the acquisition closed late in the year. [S2, non-GAAP measures](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

## Current company guidance

This is reported company guidance, not an adopted forecast assumption. As of November 2, 2026, Clorox guided to:

| FY2027 company guidance | Reported range/amount |
|---|---:|
| Net-sales growth | 13%–14% |
| GOJO contribution to growth | about 9.5 percentage points |
| Organic-sales growth | 3.5%–4.5% |
| ERP drawdown-lap benefit | more than 3.5 percentage points |
| Gross margin | about 41.5% |
| S&A | about 15.5% of sales |
| Advertising and promotion | about 10%; about 12% for retail businesses |
| Effective tax rate | about 23% |
| GAAP diluted EPS | $5.41–$5.71 |
| Adjusted diluted EPS | $5.70–$6.00 |

Management said higher input-cost inflation and mix caused it to lower its gross-margin expectation and expect adjusted EPS nearer the bottom of the range. [S6, “Fiscal Year 2027 Outlook,” lines 94–104](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx)

---

# One-offs and comparability

| Period | Item | Amount and accounting location | Treatment for later normalization |
|---|---|---|---|
| FY2022 | Digital/productivity investment | $61 pretax, $47 after tax; operating expense | Identified unusual program cost |
| FY2022 | Early debt extinguishment | $13 pretax in interest expense | Financing one-off |
| FY2023 | VMS impairment | $445 pretax/$362 after tax: $306 goodwill and $139 trademark | Noncash impairment |
| FY2023 | Digital/productivity | $100 pretax/$76 after tax | Identified unusual program cost |
| FY2023 | Streamlined operating model | $60 pretax/$45 after tax | Restructuring |
| FY2024 | Argentina exit | $240 pretax/$231 after tax | Divestiture/exit loss |
| FY2024 | Pension settlement | $171 pretax/$130 after tax | Settlement charge |
| FY2024 | Cyberattack costs | $29 pretax/$22 after tax | Unusual event cost |
| FY2024 | Streamlined operating model | $32 pretax/$25 after tax | Restructuring |
| FY2024 | Digital/productivity | $108 pretax/$82 after tax | Identified unusual program cost |
| FY2025 | Better Health VMS divestiture | $118 pretax and after tax | Divestiture loss |
| FY2025 | Cyber insurance recovery | $70 pretax/$53 after tax benefit | Unusual recovery; do not treat as recurring |
| FY2025 | Digital/productivity | $111 pretax/$85 after tax | Identified unusual program cost |
| FY2026 | GOJO acquisition/integration | $58 pretax, including $29 inventory step-up and $29 transaction/integration costs | Acquisition one-off |
| FY2026 | Digital/productivity | $59 pretax | Identified unusual program cost |
| Q1 FY2027 | GOJO acquisition/integration | $26 pretax/$20 after tax | Acquisition one-off |
| Q1 FY2026 | Digital/productivity comparator | $32 pretax/$25 after tax | Removed in the TTM roll-forward |
| TTM | GOJO acquisition/integration | **$84 pretax** | Derived: $58 + $26 |
| TTM | Digital/productivity | **$27 pretax** | Derived: $59 + $0 − $32 |

Sources: [S2, MD&A non-GAAP reconciliations and Notes 2 and 5](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [S3, MD&A and impairment/divestiture notes](https://www.sec.gov/Archives/edgar/data/21076/000002107623000037/clx-20230630_d2.htm), and [S4, Note 11](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm).

Two additional comparability issues are not separately booked one-offs:

- **ERP timing — Fact:** retailer pre-orders added about 3.5 percentage points to FY2025 sales and approximately $0.90 to EPS. The subsequent retailer inventory drawdown reduced FY2026 sales growth by about 7.5 percentage points and EPS by approximately $0.90. The inventory reversal is embedded in reported sales and profit rather than a separate expense line. [S6, “ERP Transition Impact,” lines 88–92](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx)

- **Q1 FY2027 tax rate — Fact/limitation:** the 16.4% effective rate benefited from an international legal-entity reorganization, versus 23.4% in the prior-year quarter. The filing does not isolate a complete dollar amount suitable for normalization.

**Important classification correction:** the **$476 Glad payment is not an income-statement loss or expense**. It is a cash purchase of exclusive, royalty-free core IP rights and belongs in other reinvestment. [S2, cash flow statement and venture-agreement disclosure](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

---

# Balance sheet and funding

## Debt

At September 30, 2026:

| Debt component | Carrying value |
|---|---:|
| Commercial paper/notes and loans payable | 1,175 |
| Current long-term maturities | 1 |
| Long-term debt | 3,982 |
| **Total debt** | **5,158** |
| Estimated fair value | 5,020 |

The current ratio was below one: current liabilities of $2,954 exceeded current assets of $1,931 by $1,023. Revolving facilities provide liquidity, but unused bank capacity is funding availability rather than an excess asset. [S4, balance sheet and Note 6](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

Contractual long-term debt maturities reported at June 30, 2026 were:

| Fiscal maturity | Amount |
|---|---:|
| FY2027 | 1 |
| FY2028 | 901 |
| FY2029 | 500 |
| FY2030 | 501 |
| FY2031 | 554 |
| Thereafter | 1,550 |

Principal notes included $400 at 3.10% due October 2027; $500 at 3.90% due May 2028; $500 at 4.40% due May 2029; $500 at 1.80% due May 2030; $550 at 4.70% due May 2031; $600 at 4.60% due May 2032; $400 at 4.95% due May 2033; and $550 at 5.25% due May 2036. The $1,175 commercial-paper balance at September 30 is in addition to the annual long-term maturity schedule. [S2, Note 13](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S4, Note 6](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

**Fact:** after the GOJO financing, S&P ratings were A-2/BBB and later BBB+, while Moody’s ratings were P-2/Baa1. This is adequate access to investment-grade funding, not a structural funding advantage.

## Cash and excess assets

| Item | Amount | Treatment |
|---|---:|---|
| Cash and cash equivalents | 184 | Fact |
| Restricted cash | 3 | Excluded |
| Minimum operating cash | (150) | Judgment |
| **Estimated excess cash** | **34** | Derived |
| Deferred-compensation trust assets | about 188 | Excluded because associated obligations offset them |

The $150 operating minimum is a judgment based on cash of $143 at June 30, 2026, $167 at June 30, 2025, $184 at September 30, 2026, the negative working-capital position and approximately $7.2 billion TTM revenue. Cash below that level would leave little buffer for intra-quarter working capital, interest and operational shocks. Foreign cash is generally available but may incur withholding taxes on repatriation. [S2, balance sheet/liquidity notes](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S4, balance sheet](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

---

# Company investigation

## Business model

Clorox manufactures and markets branded consumer and professional products in four reportable segments. It sells through mass retailers, supermarkets, warehouse clubs, dollar stores, hardware, drug, pet and military stores, e-commerce and distributors. Approximately 84% of FY2026 sales were generated in the United States. [S1, Item 1](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm) [S2, pp.1–3](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

| Segment | What it sells | How it earns |
|---|---|---|
| Health & Wellness | Clorox, Pine-Sol, Liquid-Plumr and other cleaning/disinfecting products; Purell, GOJO, CloroxPro and Clorox Healthcare professional products | Consumer retail price/mix and volume; professional consumables, including refills placed through distributors and installed dispensing systems |
| Household | Glad bags/wraps; Fresh Step and Scoop Away litter; Kingsford grilling products | Retail units at branded price/mix, with material resin, agricultural-input, packaging and logistics costs |
| Lifestyle | Hidden Valley food; Brita filtration; Burt’s Bees personal care | Retail product and replacement-filter sales; branded price/mix and volumes |
| International | Similar brands outside the United States | Local price/mix and volume, affected by currencies, local inflation and distributor economics |

FY2026 operating-segment sales mix was approximately Cleaning 32%, Professional Products 8%, Bags and Wraps 11%, Cat Litter 8%, Grilling 7%, Food 10%, Water Filtration 4%, Natural Personal Care 3%, and International 17%. [S2, Note 22](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

**Contract economics — Fact:** consumer products are primarily sold through individual customer orders, not long-term take-or-pay contracts. Professional accounts may have negotiated prices, terms and expected volumes, but renewal rates, remaining contract terms and contracted backlog are not disclosed. Revenue is therefore generally recurring by consumer habit and retailer replenishment, not legally recurring.

The principal owner-cash drivers are:

- unit demand and category share;
- retail shelf space and customer inventory ordering;
- price/mix, promotion and elasticity;
- resin, chemical, nonwoven, agricultural, packaging, manufacturing and freight costs;
- advertising required to sustain brand preference;
- working-capital timing;
- maintenance and productivity capex; and
- post-GOJO interest expense and debt repayment.

## GOJO acquisition

Clorox acquired GOJO on April 1, 2026 for $2,147 of cash consideration; cash acquired reduced the net cash outlay to $2,104. Preliminary allocation included approximately $717 goodwill, $487 trademarks, $547 customer relationships and $22 technology. Most customer-relationship value is amortized over 20 years; certain trademarks are indefinite-lived. [S2, Note 2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

GOJO contributed $211 of sales and $6 of common net income during its three months inside FY2026. Pro forma FY2026 consolidated sales were $7,331, implying roughly $611 of GOJO pre-acquisition sales during the first nine months. Clorox described GOJO as having nearly $800 in annual sales, more than 80% from B2B markets, approximately 20 million installed dispensers, more than 680 patents and roughly 1,650 employees. [S7, transaction overview and “GOJO at a Glance” slides](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf)

**Derived:** $2,147 divided by nearly $800 of annual sales is approximately **2.7 times revenue** before considering acquired cash. Clorox has not disclosed sufficient standalone normalized EBITDA, capex or working capital to calculate an acquisition return.

## Customers and bargaining power

Walmart and affiliates generated 26%, 27% and 25% of consolidated sales in FY2026, FY2025 and FY2024 respectively, and 25% in Q1 FY2027. The five largest customers account for approximately half of sales. [S2, Note 22 and Item 1A](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S4, Note 11](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

**Judgment:** retailers have high bargaining power because they control shelf placement, promotion, inventory timing and private-label alternatives. Walmart concentration is therefore a direct constraint on pricing and working capital. GOJO reduces retail concentration but introduces professional distributors, group-purchasing organizations and healthcare systems with their own purchasing leverage.

## Suppliers

Important inputs include resin, nonwovens, sodium hypochlorite and other chemicals, cardboard, soybean oil and other agricultural commodities. Clorox identifies single- and sole-source arrangements for some materials and manufacturing. It does not disclose a quantified supplier-concentration table. [S1, Item 1A](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm)

Confirmed supplier-finance obligations were approximately $229 at year-end, with payment terms generally no longer than 120 days. Contractual purchase obligations totaled about $592: $154 due in FY2027, $144 in FY2028, $92 in FY2029, $79 in FY2030, $39 in FY2031 and $84 thereafter. [S2, contractual obligations and supplier-finance disclosures](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm)

**Judgment:** Clorox has procurement scale but has not shown a unit-cost advantage competitors cannot match. Exposure to commodity inputs and sole-source dependencies gives some suppliers meaningful power.

## Industry and competitors

The categories are mature, highly competitive and generally contain branded multinationals, category specialists and retailer private labels. Clorox reports that more than 80% of sales come from brands holding a No. 1 or No. 2 category position, but that is a company assertion and a result, not the mechanism of an advantage. Clorox’s company-presented Circana data showed private label at roughly 17% of relevant categories in 2025 versus 18% in 2019. Exact current brand-level shares are not disclosed in SEC filings. [S2, pp.1–3](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S8, category/private-label slides](https://s204.q4cdn.com/178752512/files/doc_events/2026/Feb/19/Clorox-Presentation-at-CAGNY-2026.pdf)

Selected competitor economics illustrate the range:

| Competitor/comparable activity | Reported economics | Relevance and limitation |
|---|---|---|
| Procter & Gamble Fabric & Home Care | FY2026 sales $30,314; net earnings $5,632, 18.6% margin | Much larger procurement, advertising and retailer scale; segment also includes laundry |
| Church & Dwight | FY2025 consolidated sales $6,203; gross margin 44.7%; Consumer Domestic operating profit $920.8 on $4,774.8 sales | Arm & Hammer litter/OxiClean and Touchland sanitizer overlap; segment mix is broader |
| Reynolds Consumer Products, Hefty Waste & Storage | FY2025 revenue $1,011; adjusted EBITDA $279, 27.6% | Close Glad comparison; EBITDA is non-GAAP and excludes shared corporate items |
| Colgate-Palmolive Oral, Personal & Home Care | FY2025 sales $15,769; operating profit $3,959, 25.1% | Ajax/Fabuloso overlap; oral and personal care dominate the segment |

Sources: [S10, P&G FY2026 Form 10-K, segment results](https://www.sec.gov/Archives/edgar/data/80424/000008042426000103/pg-20260630.htm), [S11, Church & Dwight FY2025 Form 10-K, segment note](https://www.sec.gov/Archives/edgar/data/313927/000119312526048139/chd-20251231.htm), [S12, Reynolds FY2025 Form 10-K, segment results](https://www.sec.gov/Archives/edgar/data/1786431/000162828026005284/reyn-20251231.htm), and [S13, Colgate FY2025 Form 10-K, segment results](https://www.sec.gov/Archives/edgar/data/21665/000002166526000006/cl-20251231.htm).

Additional principal rivals named by Clorox include Reckitt, Henkel, SC Johnson, Nestlé Purina, Kraft Heinz, Conagra and Royal Oak, plus numerous private-label suppliers. Private ownership or broad segment reporting prevents a reliable like-for-like market-share and margin comparison for several categories.

**Entry and substitution:**

- Contract manufacturing, commodity formulations and retailer private label lower entry barriers for basic bleach, bags and simple cleaning products.
- National shelf access, advertising, quality assurance and consumer trust make large-scale branded entry more expensive.
- GOJO’s installed dispensing base creates more friction than ordinary retail products, but professional buyers can replace equipment or specify alternative systems.
- Water filtration, natural personal care, food and litter have many branded and private-label substitutes.

## Management and capital allocation

As of the valuation date Linda Rendle remained chair and CEO. She is scheduled to step down for health reasons, with Fabian Garcia becoming CEO on January 5, 2027. Garcia was most recently president of Unilever Personal Care and previously held senior roles at Unilever, Revlon, Colgate-Palmolive and P&G. Lead independent director George Shattock is to become independent chair. [S9, CEO appointment announcement](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Appoints-Fabian-Garcia-as-CEO/default.aspx)

Luc Bellet is CFO and Chris Hyder is COO. The CEO transition is material because GOJO integration, ERP stabilization and debt reduction overlap with the handover.

Five-year cash allocation, FY2022–FY2026:

| Use/source | Total |
|---|---:|
| Capital expenditures | 1,118 |
| Cash dividends | 2,953 |
| Share repurchases | 613 |
| Common net income | 2,288 |
| Net borrowing | 2,249 |

**Derived:** dividends exceeded aggregate common net income by **$665**. Shares outstanding nevertheless declined from about 123.152 million at June 2022 to 121.147 million by October 2026. This shows modest net share reduction, but the dividend and acquisition program also increased reliance on debt.

Major portfolio decisions included the $445 VMS impairment, later VMS divestiture at a further $118 loss, the $240 Argentina exit, the $2,147 GOJO acquisition and the $476 Glad IP purchase. These results establish a mixed acquisition/divestiture record rather than evidence that capital allocation itself is a moat.

Annual incentives are weighted 50% to net sales, 30% to net earnings and 20% to gross margin. FY2026’s annual-incentive multiplier was 54%, and the FY2024–FY2026 performance-share payout was 69%. Stock-ownership guidelines are six times salary for the CEO and three times for other covered executives. The compensation committee adjusts economic-profit and performance measures for many unusual items, creating judgment over which costs affect incentive outcomes. [S5, “Compensation Discussion and Analysis”](https://www.sec.gov/Archives/edgar/data/21076/000155278126000516/e26316_clx-def14a.htm)

## Governance, ownership and reporting

There is one common class and no controlling shareholder. Beneficial ownership reported at August 31, 2026 included:

| Holder | Shares | Percent |
|---|---:|---:|
| BlackRock | 9,954,343 | 8.23% |
| Vanguard | 8,889,552 | 7.35% |
| State Street | 8,410,519 | 6.95% |
| Directors and executive officers as a group | 613,362 | less than 1% |
| Linda Rendle | 295,764 | included above |

The board is independent except for Rendle. Related transactions above $120,000 are subject to Audit Committee review; the proxy disclosed no material related-party interest requiring separate treatment. [S5, “Security Ownership,” “Corporate Governance” and “Related Person Transactions”](https://www.sec.gov/Archives/edgar/data/21076/000155278126000516/e26316_clx-def14a.htm)

Ernst & Young has served as auditor since 2003 and issued unqualified opinions on the FY2026 financial statements and internal control. Because GOJO was acquired shortly before year-end, management excluded GOJO’s controls from its FY2026 internal-control assessment; GOJO represented approximately 30% of consolidated assets but only 3% of FY2026 sales and 1% of common net income. That permitted exclusion is temporary and makes the first full controls review important. [S1, Item 9A and auditor report](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm)

## Litigation and regulation

### Environmental proceedings

Clorox reported environmental reserves of approximately $28 at September 30, 2026. The Alameda County site accounted for roughly $12 of that reserve; regulators have issued an order, and management estimates possible aggregate undiscounted remediation payments of approximately $28 over around 30 years. The Dickinson County site reserve was about $10, and Clorox’s allocated share was 24.3%, subject to joint-and-several liability. Additional exposure cannot be reliably estimated. [S4, contingencies note](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

No other proceeding was reported as individually or collectively expected to have a material adverse effect, but that is management’s assessment rather than a maximum-loss estimate.

### Product and packaging regulation

- Disinfectant and pesticide claims are governed by EPA registration under FIFRA. Registration is necessary but competitors can obtain it; it is not a unique regulatory moat. [S14, EPA FIFRA summary](https://www.epa.gov/laws-regulations/summary-federal-insecticide-fungicide-and-rodenticide-act)
- Hand sanitizers are regulated by the FDA as over-the-counter drugs. Active ingredients, labeling, manufacturing quality and claims are continuing compliance exposures for GOJO/Purell. [S15, FDA hand-sanitizer guidance](https://www.fda.gov/consumers/if-soap-and-water-are-not-available-hand-sanitizers-may-be-good-alternative)
- California’s SB 54 packaging regime requires producer-responsibility funding and plastic source reductions of 10% by 2027, 20% by 2030 and 25% by 2032. The producer-responsibility organization must collect $500 annually for ten years, but Clorox’s allocation is not yet disclosed. [S16, CalRecycle packaging EPR](https://calrecycle.ca.gov/packaging/packaging-epr/) [S17, source-reduction requirements](https://calrecycle.ca.gov/packaging/packaging-epr/sourcereduction/)
- Other relevant regimes include CPSC product safety, OSHA workplace rules, FTC marketing, food/cosmetic regulation, privacy and international chemical and packaging rules.

**Judgment:** the largest currently quantifiable legal exposure is environmental remediation, but the less quantifiable commercial exposures are packaging redesign/cost, disinfectant claims, GOJO quality compliance and any loss of consumer trust following a recall or efficacy failure.

## Impairment watch item

Burt’s Bees’ indefinite-lived trademark had a carrying value of approximately $322 and estimated fair-value headroom of 20% or less. No impairment was recorded, but small changes in growth, royalty rate or discount rate could create a charge. [S4, “Critical Accounting Estimates”](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm)

---

# Outside views and contrary evidence

Outside evidence was used only to identify questions; it did not set financial assumptions.

- A consumer discussion included the view that inexpensive store-brand bleach performs as well as Clorox bleach. This is an anecdotal, unverified lead, not measured substitution data, but it identifies the commodity-substitution test the brand thesis must pass. [Reddit, “What expensive product isn’t any better…,” comment discussion](https://www.reddit.com/r/AskReddit/comments/1bwrxf8/what_expensive_product_isnt_any_better_than/)
- Water-filter discussions show mixed preferences among Brita, PUR and ZeroWater, often based on local water chemistry and filter cost rather than brand alone. The sample is unrepresentative but argues against treating Brita product quality or category share as an automatic moat. [Reddit, “Best water filter pitcher?”](https://www.reddit.com/r/BuyItForLife/comments/17ns1f3/best_water_filter_pitcher/)
- A complaint about Purell/GOJO dispenser/refill compatibility suggests that proprietary refill systems can create customer frustration as well as retention. The alleged product details were not verified against company documentation, so the item remains a lead about the limits of switching costs. [Reddit, GOJO/Purell dispenser discussion](https://www.reddit.com/r/assholedesign/comments/1rrpoky/gojopurell_hand_sanitizer_and_soap/)

No sell-side estimates, ratings, targets or consensus figures have been used. Reliable independent category-share data were not available in the reviewed primary filings; company-presented Circana data are identified as such.

---

# Source register

Unless otherwise noted, all sources were retrieved or rechecked **November 9, 2026 at 15:53 CST**.

| ID | Publisher and title | Precise locator |
|---|---|---|
| S1 | SEC, [The Clorox Company FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm) | Cover; Items 1, 1A, 3, 7A, 8 and 9A |
| S2 | SEC/Clorox, [FY2026 Exhibit 99.1, MD&A and audited financial statements](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) | MD&A pp.1–26; earnings p.27; balance sheet pp.29–30; cash flows p.31; Notes 2, 8, 13 and 22; non-GAAP reconciliations |
| S3 | SEC/Clorox, [FY2023 Exhibit 99.1, MD&A and audited financial statements](https://www.sec.gov/Archives/edgar/data/21076/000002107623000037/clx-20230630_d2.htm) | Earnings and cash flows, including p.33; impairment/restructuring notes; Note 19 segment results |
| S4 | SEC, [Clorox Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Cover; statements pp.3–6; Notes 2, 6, 7, 10 and 11; MD&A; Critical Accounting Estimates |
| S5 | SEC, [Clorox 2026 definitive proxy](https://www.sec.gov/Archives/edgar/data/21076/000155278126000516/e26316_clx-def14a.htm) | Security Ownership; Corporate Governance; Related Person Transactions; Compensation Discussion and Analysis |
| S6 | Clorox, [“Clorox Reports Q1 Fiscal Year 2027 Results, Updates Outlook”](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx) | Q1 summary lines 44–52; ERP Transition Impact lines 88–92; FY2027 Outlook lines 94–104 and reconciliation table |
| S7 | Clorox, [GOJO acquisition investor presentation](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf) | “Transaction Summary,” “GOJO at a Glance,” installed-base, patent and strategic-rationale slides |
| S8 | Clorox, [CAGNY 2026 presentation](https://s204.q4cdn.com/178752512/files/doc_events/2026/Feb/19/Clorox-Presentation-at-CAGNY-2026.pdf) | Portfolio, category position, consumer reach and private-label slides |
| S9 | Clorox, [“Clorox Appoints Fabian Garcia as CEO”](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Appoints-Fabian-Garcia-as-CEO/default.aspx) | CEO succession announcement and executive biographies |
| S10 | SEC, [Procter & Gamble FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/80424/000008042426000103/pg-20260630.htm) | Fabric & Home Care segment results and competition discussion |
| S11 | SEC, [Church & Dwight FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/313927/000119312526048139/chd-20251231.htm) | Consumer Domestic segment note; customer concentration; gross margin |
| S12 | SEC, [Reynolds Consumer Products FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1786431/000162828026005284/reyn-20251231.htm) | Hefty Waste & Storage segment results and customer concentration |
| S13 | SEC, [Colgate-Palmolive FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/21665/000002166526000006/cl-20251231.htm) | Oral, Personal & Home Care and North America segment tables |
| S14 | EPA, [Summary of FIFRA](https://www.epa.gov/laws-regulations/summary-federal-insecticide-fungicide-and-rodenticide-act) | Registration and enforcement overview |
| S15 | FDA, [Hand Sanitizers: Consumer guidance](https://www.fda.gov/consumers/if-soap-and-water-are-not-available-hand-sanitizers-may-be-good-alternative) | OTC-drug status, active ingredients and manufacturing/labeling warnings |
| S16 | CalRecycle, [Packaging EPR](https://calrecycle.ca.gov/packaging/packaging-epr/) | SB 54 producer-responsibility obligations and implementation |
| S17 | CalRecycle, [Plastic source reduction](https://calrecycle.ca.gov/packaging/packaging-epr/sourcereduction/) | 2027, 2030 and 2032 source-reduction targets |

---

# Required concluding tables

## Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 6,720 | 1,905 | 1,429 | **7,196** |
| Net income attributable to common | 587 | 170 | 80 | **677** |
| D&A | 247 | 74 | 56 | **265** |
| Capital expenditures | 207 | 38 | 36 | **209** |
| Working-capital investment | (120) | 74 | 18 | **(64)** |
| Stock-based compensation | 48 | 9 | 10 | **47** |

All TTM amounts are derived as FY2026 + Q1 FY2027 − Q1 FY2026 from [S2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) and [S4](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm).

## Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Established Clorox, Purell and other leading brands | Brand, trust and reputation | Retained consumer/professional demand and shelf velocity; supports branded rather than private-label demand | Long-established recognition and trust, particularly in disinfecting and safety-sensitive use; registered marks protect identity | Sustained loss of share/preference, inability to maintain a price premium, recall/efficacy failure, private-label substitution or technology change | **Structural**, but attacked by retailer power, value seeking and high required advertising |
| GOJO installed dispenser base | Switching costs and lock-in | Recurring refill demand and customer retention | Roughly 20 million installed dispensers; leaving may require hardware replacement, workflow change and product requalification | Interoperable alternatives, customer-funded replacement, distributor specification change, contract loss or customer backlash | **Outcome-dependent** until refill retention, churn and replacement economics are disclosed |
| GOJO issued patent portfolio | Protected IP | Can delay direct copying of dispenser, formulation and delivery-system features | More than 680 issued global patents reported by the company | Patent expiry, invalidation, design-around or proof that protected claims do not drive purchasing | **Outcome-dependent**; schedules and claim-level economics are undisclosed |
| Glad exclusive, royalty-free core IP rights acquired from P&G | Protected IP | Avoided royalty expense and exclusive access to covered technology | Contracted exclusive licence/IP rights already acquired for $476 | Contract termination, underlying IP expiry, successful design-around or substitution | **Outcome-dependent** because duration and covered economics are not disclosed |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| No. 1/No. 2 share, sales scale and segment margin | Result mistaken for cause | Evidence that a mechanism may exist; not itself support for growth or terminal returns |
| The installed-base count by itself | Result mistaken for cause | Only the actual replacement/requalification cost supports the GOJO switching-cost classification |
| Broad retailer distribution | Result mistaken for cause; retailers control access and rivals can use the same channels | Customer concentration, execution risk and outcome probability |
| Product efficacy, fragrance, speed and innovation | Product merit unless protected or demonstrably unmatched | Demand and outcome probability |
| Consumer hygiene demand, category size and unmet need | Market opportunity that attracts competitors | Industry growth and outcome probability |
| ERP, cost-savings programs, R&D and capital spending | Capability claim without proof of an unmatched process result | Margin execution and reinvestment |
| Management experience and corporate culture | Capability claim | Execution and capital-allocation assessment |
| Consumer-data/personalization claims | Contingent or unproven; no evidence rivals lack access or time to recreate it | Outcome probability if evidence emerges |
| EPA/FDA compliance and product registrations generally | Regulatory support rivals can obtain | Compliance cost and downside risk |
| Diversification, recurring replenishment and liquidity facilities | Cushion/diversification, not a rival-blocking barrier | Funding, resilience and risk |
| Advertising expenditure | Input to sustaining a brand, not the barrier itself | Required reinvestment and margin |
| Commodity procurement and ordinary manufacturing scale | No demonstrated unit-cost advantage rivals cannot match; P&G is substantially larger | Margin and supplier exposure |
| Category leadership/first mover | Head start or result unless locked in by another mechanism | Outcome probability |
| Acquisition synergies and GOJO cross-selling | Contingent/unproven | Outcome probability and integration execution |
| Debt capacity/investment-grade rating | Support rivals can obtain; leverage has increased | Funding risk and interest expense |
| Burt’s Bees, Brita and other trademarks without measured preference or premium | Legal ownership alone does not prove an economic moat | Brand-specific evidence gathering and outcome probability |
| Pipeline, pending innovation and undisclosed patent applications | Contingent or unproven | Outcome probability |
| Professional distributor network | No evidence rivals cannot access comparable distributors | Commercial execution and customer power |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are GOJO’s normalized EBITDA, owner cash and return on the $2.147 billion purchase? | Only post-close sales, common income and purchase allocation are disclosed; the investor deck gives sales and strategic metrics but not normalized cash economics. [S2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S7](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf) | A full-year standalone revenue, EBIT, D&A, capex and working-capital bridge, plus acquisition accounting and synergy detail |
| Do GOJO’s 20 million dispensers create measurable captive demand? | Company says the base drives recurring refill demand; churn, refill attach rate, contract duration and replacement cost are not disclosed. [S7](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf) | Installed-base retention, dispenser replacement cycles, refill attach rates, customer concentration and lost-account disclosures |
| What is Clorox’s underlying retail demand after ERP distortions? | FY2025 received a 3.5-point shipment benefit, FY2026 a 7.5-point growth reduction, and FY2027 laps the drawdown. [S6](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx) | Several quarters of retailer sell-through, normalized shipments, share and household penetration after the lap ends |
| Which brands sustain a price premium after promotion, and how elastic is volume? | Clorox supplies aggregate price/mix and share positions but not brand-level price gaps or elasticity. [S1](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm) | Brand/category price indexes, promotional lift, private-label switching and consumer-panel retention data |
| How quickly will acquisition debt decline? | Debt was $5,158 at September 30, including $1,175 commercial paper; current liabilities exceed current assets. [S4](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Board/management debt targets, quarterly repayments, dividend policy and full-year post-GOJO free cash generation |
| Will the CEO transition change capital allocation or integration execution? | Fabian Garcia starts January 5, 2027 while ERP stabilization and GOJO integration remain underway. [S9](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Appoints-Fabian-Garcia-as-CEO/default.aspx) | New strategic and leverage targets, executive-team retention and integration milestones |
| Is the FY2027 gross-margin pressure temporary or structural? | Company lowered guidance to about 41.5% because of inflation and mix; recent segment margins remain below FY2025 levels. [S6](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx) | Commodity, logistics, price/mix and savings bridges across multiple post-ERP quarters |
| Will Burt’s Bees require impairment? | $322 trademark has 20% or less estimated headroom. [S4](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Updated royalty-rate, sales-growth and discount-rate sensitivity or an impairment test result |
| What will SB 54 and other EPR rules cost Clorox? | Statutory reduction and funding duties exist, but no company allocation is disclosed. [S16](https://calrecycle.ca.gov/packaging/packaging-epr/) [S17](https://calrecycle.ca.gov/packaging/packaging-epr/sourcereduction/) | Producer-responsibility fee schedules, Clorox packaging tonnage and redesign/capex plans |
| Are GOJO’s controls and regulatory systems effective inside Clorox? | GOJO was excluded from FY2026’s internal-control assessment due to acquisition timing. [S1](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm) | Completion of SOX integration without material weakness, recalls or significant FDA/EPA findings |
| How much economic power does Walmart retain over pricing and inventory timing? | Walmart represents roughly one quarter of sales and contracts are generally order-based. [S2](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm) [S4](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm) | Customer-level pricing, promotional funding, inventory turns, shelf-space changes and contract-term disclosure |