# NIC — Stage 01 Research

## Research conclusion

Nicolet Bankshares is now a $15.1 billion, single-segment Upper Midwest bank following its February 2026 acquisition of MidWestOne Financial Group. The acquisition nearly doubled its balance sheet and materially changed its geography, funding, expense base, intangible assets, and regulatory obligations. Consequently, historical trends and 2026 headline earnings are not directly comparable without separating acquisition accounting and integration costs.

The defensible competitive barrier is the bank’s existing national charter, FDIC-insured funding access, and regulatory approvals. That barrier deters unlicensed entrants but is shared with incumbent banks. High local deposit shares, customer relationships, credit performance, acquisition skill, and a branch network may be valuable, but the evidence does not establish that competitors cannot reproduce or displace them. They therefore do not qualify as moats at this stage.

Exact TTM depreciation and amortization cannot be established from the interim filing: it combines depreciation, amortization, and purchase-accounting accretion in one net cash-flow line. The resulting $8.508 million TTM figure is only a cash-flow proxy and must not be treated as standalone D&A.

All monetary amounts below are US dollars. Tables use millions unless otherwise stated.

## Valuation date and security

The shell returned **November 15, 2026, 02:02 CST**.

The security is **Nicolet Bankshares, Inc. common stock, $0.01 par value**, listed on the **New York Stock Exchange under ticker NIC**. This is the only outstanding common class; each share has one vote. The company also has authorized preferred stock, but none was outstanding at September 30, 2026. These are sourced facts from the cover and balance sheet of the latest [Form 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), cover page and Consolidated Balance Sheets, retrieved November 15, 2026 at 01:50 CST.

## Evidence base

Primary documents read:

- Nicolet Bankshares, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), filed October 30, 2026: cover; financial statements; Notes 2–9; MD&A Tables 2, 6, 8–13; controls. Retrieved November 15, 2026, 01:45–02:02 CST.
- Nicolet Bankshares, [Form 10-K for 2025](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm), filed February 27, 2026: Items 1, 1A, 7, 8 and 9A; Consolidated Financial Statements; Notes 1, 5, 6 and 14–21. Retrieved November 15, 2026, 01:45–02:02 CST.
- Nicolet Bankshares, [Form 10-K for 2023](https://www.sec.gov/Archives/edgar/data/1174850/000117485024000010/nic-20231231.htm): MD&A; financial statements; premises, intangible, servicing-right, acquisition and one-off disclosures. This supplies 2021–2023 data not repeated in the latest filing. Retrieved November 15, 2026, 01:45–02:02 CST.
- Nicolet Bankshares, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm), especially pp. 1–6, Net Interest Income Analysis and Non-GAAP Reconciliation. Retrieved November 15, 2026, 01:45–02:02 CST.
- Nicolet Bankshares, [Acquisition of MidWestOne presentation](https://s25.q4cdn.com/385946476/files/doc_presentations/2025/Oct/NIC-MOFG-Merger-Presentation.pdf), especially pp. 7 and 15–18. Its synergy and purchase-accounting figures are management estimates made at announcement, not realized facts. Retrieved November 15, 2026, 01:45–02:02 CST.
- Nicolet Bankshares, [2026 definitive proxy statement](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm), ownership, management, compensation, related parties and audit sections. Retrieved November 15, 2026, 01:45–02:02 CST.
- Nicolet Bankshares, [May 18, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000118/nic-20260518.htm), Item 5.07 voting results. Retrieved November 15, 2026, 01:45–02:02 CST.
- BlackRock, [Schedule 13G/A](https://www.sec.gov/Archives/edgar/data/1174850/000201238326001948/primary_doc.xml), event date June 30, 2026; State Street, [Schedule 13G](https://www.sec.gov/Archives/edgar/data/1174850/000009375126000506/primary_doc.xml), same event date. Retrieved November 15, 2026, 01:45–02:02 CST.
- OCC, [National Banks Active as of October 31, 2026](https://www.occ.gov/topics/charters-and-licensing/financial-institution-lists/national-by-name.pdf), entry for Nicolet National Bank, charter 24107. Retrieved November 15, 2026, 01:45–02:02 CST.
- FDIC, [Summary of Deposits market-share system](https://banks.data.fdic.gov/bankfind-suite/SOD/marketShare) and [API documentation](https://api.fdic.gov/banks/docs), annual branch-deposit methodology. Retrieved November 15, 2026, 01:45–02:02 CST.
- Associated Banc-Corp, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/7789/000000778926000260/asb-20260930.htm), balance sheet, Tables 2 and 19. Retrieved November 15, 2026, 02:01 CST.

Five fiscal years were reconstructed from the 2023 and 2025 10-Ks, and the latest interim period from the September 2026 10-Q. Calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261115T074402Z-6873/workings/01-research-baseline.ps1).

“Fact” below means a directly disclosed amount. “Derived” means arithmetic from disclosed inputs. “Judgment” is explicitly identified.

## Baseline inputs

### Definitions

For this bank:

- Revenue is defined as net interest income plus noninterest income.
- Net income equals net income attributable to common because no preferred stock was outstanding.
- Capex is net cash invested in premises and equipment, using purchases less sale proceeds.
- Working-capital investment is the inverse of the cash-flow effect of accrued interest/other operating assets and accrued interest/other liabilities. Loans, securities and deposits are excluded: they are the bank’s principal financial operations rather than conventional working capital. A later valuation must separately model the capital needed to support loan and asset growth.
- SBC remains an expense and is not added back to owner cash flow.
- Net borrowing includes corporate borrowings and repayments, not customer deposits.

### TTM bridge and D&A limitation

TTM equals fiscal 2025 plus nine months ended September 30, 2026 less the comparable 2025 period.

Revenue of **$591.019 million**, net income of **$176.149 million**, net capex of **$11.752 million**, a **$10.033 million working-capital release**, and SBC of **$15.051 million** are derived amounts from the filings.

Standalone TTM D&A is unavailable. The cash-flow statements report a net “depreciation, amortization and accretion” adjustment of $14.988 million for 2025, $4.501 million for 9M26 and $10.981 million for 9M25, producing an $8.508 million TTM proxy. This is not D&A because, among other items, 9M26 loan purchase-accounting accretion was $20.762 million and offsets noncash expenses inside that cash-flow adjustment. The company separately disclosed $12.726 million of 9M26 intangible amortization after tax, but did not disclose all interim depreciation and servicing-right amortization needed to reconstruct total D&A. Sources: 2026 10-Q, Consolidated Cash Flows and Notes 2, 5–7; Q3 release, pp. 5–6.

### Five-year history

| Fiscal year | Revenue | Net income | Net margin | D&A | D&A/revenue | Net capex | Capex/revenue | WC investment | WC/revenue | SBC | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 225.319 | 60.652 | 26.92% | 10.739 | 4.77% | 12.791 | 5.68% | 9.507 | 4.22% | 7.307 | 3.24% |
| 2022 | 297.881 | 94.260 | 31.64% | 26.115 | 8.77% | 12.234 | 4.11% | 0.210 | 0.07% | 7.016 | 2.36% |
| 2023 | 277.488 | 61.516 | 22.17% | 21.445 | 7.73% | 18.202 | 6.56% | 10.579 | 3.81% | 6.438 | 2.32% |
| 2024 | 350.332 | 124.059 | 35.41% | 19.358 | 5.53% | 16.520 | 4.72% | (5.522) | (1.58%) | 6.635 | 1.89% |
| 2025 | 392.040 | 150.686 | 38.44% | 18.176 | 4.64% | 1.768 | 0.45% | 2.157 | 0.55% | 7.340 | 1.87% |

These are derived ratios from sourced financial-statement figures. Exact annual D&A includes premises depreciation, identifiable-intangible amortization, and mortgage/loan servicing-right amortization. For example, 2025 D&A is $8.100 million + $5.740 million + $4.336 million = $18.176 million. Sources: 2025 10-K, Consolidated Statements of Income and Cash Flows and Notes 5–6; 2023 10-K, corresponding statements and notes.

The 2023 margin trough largely reflects $32.808 million of net asset losses and a $9.118 million state-tax charge. The 2025 capex ratio is unusually low because $4.092 million of purchases were offset by $2.324 million of sale proceeds. Neither should be projected mechanically.

### Nonrecurring and volatile items

| Period | Item | Amount | Statement line | Classification |
|---|---|---:|---|---|
| 2021 | Acquisition “Day 2” CECL provision | 14.400 expense | Provision for credit losses | Acquisition-specific fact |
| 2021 | Net asset gains | 4.181 gain | Net asset gains/losses | Volatile fact |
| 2021 | Merger expense | 5.651 expense | Merger-related expense | Nonrecurring fact |
| 2021 | Branch closure expense | 0.944 expense | Other noninterest expense | Nonrecurring fact |
| 2022 | Acquisition “Day 2” CECL provision | 8.000 expense | Provision for credit losses | Acquisition-specific fact |
| 2022 | Net asset gains | 3.130 gain | Net asset gains/losses | Volatile fact |
| 2022 | Merger expense | 1.664 expense | Merger-related expense | Nonrecurring fact |
| 2023 | Expected loss on bank subordinated-debt investment | 2.340 expense | Provision for credit losses | Identified investment loss |
| 2023 | Net asset losses | 32.808 loss | Net asset gains/losses | Volatile/nonrecurring fact |
| 2023 | Merger expense | 0.189 expense | Merger-related expense | Nonrecurring fact |
| 2023 | Contract-termination expense | 2.689 expense | Other noninterest expense | Nonrecurring fact |
| 2023 | Wisconsin tax-law charge | 9.118 expense | Income-tax expense | One-time tax fact |
| 2024 | Net asset gains | 4.212 gain | Net asset gains/losses | Volatile fact |
| 2025 | Net asset gains | 1.163 gain | Net asset gains/losses | Volatile fact |
| 2025 | Merger expense | 1.956 expense | Merger-related expense | Nonrecurring fact |
| TTM | MidWestOne merger expense | 54.633 expense | Merger-related expense | Derived: 1.956 + 52.677 − 0 |
| TTM | Net asset gains | 1.333 gain | Net asset gains/losses | Derived: 1.163 + 0.911 − 0.741 |
| TTM | Acquired unfunded-commitment provision | 4.700 expense | Provision expense | Acquisition-specific fact |
| TTM | Early debt-extinguishment loss | 5.377 expense | Other noninterest expense | Nonrecurring fact |

The 2023 asset loss included a $37.723 million held-to-maturity securities loss, partly offset by a $9.372 million other-investment sale gain, plus smaller AFS, equity, OREO and other-investment items. Sources: 2023 10-K, MD&A and Note 1; 2025 10-K, MD&A; Q3 2026 earnings release, Non-GAAP Reconciliation, lines 342–353.

Management’s acquisition presentation originally estimated $60 million of one-time merger costs. The $54.633 million TTM expense is actual through September, but the difference must not automatically be treated as a remaining $5.367 million: scope, timing and accounting classification can change.

### Owner-cash bridge

An exact TTM owner-cash amount cannot be established until standalone D&A is disclosed:

| Component | Amount | Status |
|---|---:|---|
| Net income attributable to common | 176.149 | Sourced/derived TTM |
| Plus standalone D&A | Not disclosed | Missing |
| Less net capex | (11.752) | Derived TTM |
| Less working-capital investment | +10.033 | Derived; working-capital release |
| Plus net borrowing | (141.106) | Derived; net repayment |
| Owner cash before D&A | 33.324 | Derived |
| Using the combined D&A/accretion cash-flow proxy | 41.832 | Proxy only, not owner cash |

The bridge is unnormalized and includes the identified one-offs. It also does not include the additional regulatory capital that may be needed to support future risk-asset growth. SBC is already expensed in net income and is not added back.

### Balance sheet, debt and excess assets

At September 30, 2026:

| Item | Amount | Status |
|---|---:|---|
| Total assets | 15,064.808 | Fact |
| Cash and cash equivalents | 510.531 | Fact |
| Restricted cash | 10.000 | Fact; unavailable |
| AFS securities | 1,980.623 | Fact |
| Other investments | 118.067 | Fact |
| Gross loans | 10,882.449 | Fact |
| Allowance for loan losses | 134.780 | Fact |
| Goodwill and other intangibles | 959.659 | Fact |
| Deposits | 12,596.635 | Fact |
| Long-term debt | 92.750 | Fact |
| Common equity | 2,234.240 | Fact |
| Tangible common equity | 1,274.581 | Derived |
| Tangible common equity/tangible assets | 9.04% | Derived |

Source: 2026 10-Q, Consolidated Balance Sheets; Q3 earnings release, tangible-equity reconciliation.

There were no short-term borrowings. The remaining debt was $92.750 million of subordinated notes due July 15, 2031. The notes paid 6.12% at September 30, after converting from a fixed 3.125% rate to three-month SOFR plus 237.5 basis points. They became redeemable quarterly beginning July 15, 2026, and management stated that it intended to redeem them on the next interest-payment date. No subsequent filing confirming redemption was found by the valuation date, so the baseline retains the full $92.750 million. The $42.215 million of acquired and legacy trust-preferred debt was redeemed in Q2, producing the $5.377 million loss. Source: 2026 10-Q, Note 8.

**Minimum operating cash judgment:** 1.5% of assets, or $225.972 million. This is informed by the 2022 historical cash trough of $154.723 million, equal to 1.77% of then-assets, but rounded down because other contingent liquidity sources are available.

That produces nominal unrestricted cash above the floor of:

`$510.531m − $10.000m − $225.972m = $274.559m.`

However, the separately valued excess-asset amount should be **$0 at this stage**. Cash and the $2.099 billion of securities/other investments support deposit liquidity, collateral requirements and regulatory capital; roughly 30% of securities were pledged. There is no primary evidence that $274.559 million can be distributed without replacing funding or reducing capital. The nominal excess is therefore a liquidity diagnostic, not a valuation addition.

At September 30, the holding company reported $5.457 billion of available liquidity sources and approximately $43 million of parent-company cash. Company and bank CET1 ratios were 11.3% and 11.5%; total-capital ratios were 13.1% and 12.7%. Both institutions were classified as well capitalized. Source: 2026 10-Q, Liquidity and Capital Resources, Tables 12–13.

### Diluted share count

- Common shares outstanding on October 29, 2026: **20,789,055**, sourced from the 10-Q cover.
- Q3 weighted-average basic shares: **20,934,161**.
- Q3 weighted-average diluted shares: **21,542,491**.
- Derived Q3 dilutive increment: **608,330**.
- Best-supported valuation-date diluted count: **21,397,385**, calculated as 20,789,055 + 608,330.

This is a judgment because the filing does not supply a treasury-stock-method calculation using October 29 share and award prices. It is preferable to using the quarter’s diluted weighted average unchanged after substantial Q3 repurchases.

## Company investigation

### Business model

Nicolet is the bank holding company for Nicolet National Bank and related wealth, retirement-plan, brokerage and crop-insurance activities. It reports one operating and reportable segment, “banking.”

The bank earns money through:

- Interest spreads on commercial, agricultural, residential and consumer lending funded primarily by deposits.
- Wealth-management, trust and retirement-plan fees, generally based on assets under management or administration.
- Mortgage origination and sale gains, servicing fees, deposit-service charges, and card/interchange income.
- Smaller brokerage, crop-insurance and other banking fees.

The principal customers are owner-managed businesses, farmers, property owners, professionals and retail households in Wisconsin, Iowa, Michigan and Minnesota. The two Denver branches acquired with MidWestOne were sold in July 2026, with approximately $390 million of loans and $380 million of deposits transferred.

Deposit accounts are generally terminable at will. Wealth-management contracts are generally cancellable and fees are calculated monthly from asset balances. Mortgage loans are originated for both the balance sheet and sale into secondary markets. The bank serviced $2.490 billion of residential mortgages and $342.777 million of agricultural loans at September 30. Sources: 2025 10-K, Item 1 and Note 1; 2026 10-Q, Notes 2 and 7.

The few decisive owner-cash drivers are:

1. Loan and deposit volume, mix and repricing.
2. Net interest margin and purchase-accounting accretion.
3. Credit losses, particularly within commercial, agricultural and CRE lending.
4. Wealth asset levels and mortgage/card transaction volume.
5. Personnel, branch, technology and compliance costs.
6. Capital retained for growth, acquisitions or stress protection.
7. Debt repayment and share issuance or repurchase.

### MidWestOne acquisition and comparability

Nicolet completed the MidWestOne acquisition on February 13, 2026. It issued 6.641428 million shares valued at $1.031 billion at the closing-date share price. The preliminary purchase allocation recorded approximately $6.045 billion of acquired assets, $5.485 billion of liabilities and **$471 million of goodwill**.

Goodwill therefore represented a derived **45.7% of consideration**. Total company goodwill and intangibles reached $959.659 million, leaving $1.275 billion of tangible common equity. Source: 2026 10-Q, Note 2.

The company’s unaudited pro forma presentation, as if MidWestOne had been acquired January 1, 2025, showed:

- 9M26 revenue of $522.936 million and net income of $192.723 million.
- Full-year 2025 revenue of $661.267 million and net income of $158.011 million.

These figures are accounting comparability aids, not acquisition-return measures. They include estimated purchase-accounting and transaction adjustments and cannot establish the acquired franchise’s normalized return.

At announcement, management estimated:

- $38 million of annual pretax cost savings, 50% realized during 2026 and fully thereafter.
- A $73 million credit mark, equal to 1.65% of loans.
- A $125 million loan-rate mark accreted over approximately 2.25 years.
- A $63 million AFS securities mark accreted over approximately 3.5 years.
- An eventual $8.5 million annual Durbin/interchange reduction, 50% phased in during 2027.

These remain management estimates. The 9M26 loan purchase-accounting accretion actually recognized was $20.762 million, adding 21 basis points to net interest margin. The remaining marks and runoff schedule were not disclosed.

### Revenue and pricing economics

For 9M26:

- Average loans were $10.490 billion at a 6.26% tax-equivalent yield.
- Average earning assets were $12.917 billion at a 5.83% yield.
- Average interest-bearing core deposits were $8.975 billion at a 2.18% cost.
- Total interest-bearing deposits cost 2.27%.
- Tax-equivalent net interest margin was 4.11%.

Thus each $100 of average loans generated $6.26 of annualized interest, each $100 of interest-bearing core deposits cost $2.18, and each $100 of average earning assets supported $4.11 of tax-equivalent net interest income before operating and credit costs. Purchase-accounting accretion temporarily contributed $0.21 of the margin.

Q3 margin was 4.19%, including a 23-basis-point contribution from loan accretion. Therefore the current margin is not wholly recurring. Source: Q3 earnings release, Net Interest Income and Margin Analysis, pp. 4–5.

9M26 noninterest income included:

- Wealth-management fees: $34.950 million.
- Mortgage income: $10.787 million.
- Service charges: $11.196 million.
- Card income: $17.375 million.

No customer-acquisition cost, customer lifetime value, deposit-account count, revenue per branch or branch contribution margin is disclosed. Those unit economics cannot be established.

Reported 2025 ROAA and return on average common equity were 1.68% and 12.58%. For 9M26, acquisition and merger costs lowered GAAP ROAA and ROE to 1.26% and 8.61%. Management’s non-GAAP “core” versions were 1.71% and 11.69%, but exclude selected expenses. Source: 2025 10-K, selected financial data; Q3 release, Reconciliation of Non-GAAP Financial Measures.

### Loan, deposit and credit mix

At September 30, commercial-based lending represented approximately 79% of gross loans:

| Loan category | Amount | Share |
|---|---:|---:|
| Commercial and industrial | 2,335 | 21% |
| Owner-occupied CRE | 1,596 | 15% |
| Agricultural | 1,831 | 17% |
| Investment CRE | 2,246 | 21% |
| Construction and land development | 0.592 | 5% |
| Residential mortgage | 2.205 | 20% |
| Retail and other | 0.078 | 1% |

Deposit mix was:

| Deposit category | Amount | Share |
|---|---:|---:|
| Noninterest-bearing demand | 2,818 | 22% |
| Interest-bearing demand | 2,066 | 16% |
| Money market | 3,237 | 26% |
| Savings | 1,699 | 14% |
| Time deposits | 2,777 | 22% |

Management classified $12.262 billion, or 97%, as core deposits and $335 million, or 3%, as brokered. During Q1, fully reciprocated ICS balances were reclassified from brokered to core, with prior periods restated; the label therefore does not by itself demonstrate stickiness. Estimated uninsured deposits were approximately $3.7 billion, or 29% of deposits. Source: 2026 10-Q, Tables 6 and 10; Q3 release, p. 5.

Credit measures at September 30:

- Allowance/loans: 1.24%.
- Annualized net charge-offs/average loans: approximately 0.03%.
- Nonperforming assets: $77.742 million, or 0.52% of assets.
- Nonperforming loans: $73.364 million, or 0.67% of loans.
- Potential problem loans: approximately $184 million, or 2% of loans.

Potential-problem loans rose substantially with acquired balances. The credit mark provides an additional acquisition-date buffer but is not interchangeable with the recurring allowance. Sources: 2026 10-Q, Tables 8–9.

No largest-borrower, largest-depositor or top-ten concentration is disclosed. The observable customer-concentration evidence is therefore the 79% commercial-based loan mix, 41% combined investment-CRE/agricultural mix and 29% uninsured-deposit share.

### Industry and competitors

The industry combines high legal entry barriers with intense competition among licensed institutions. Nicolet competes with regional and community banks, credit unions, internet banks, out-of-market lenders, mortgage companies, finance companies, brokerages, mutual funds, trust companies and insurers. Digital delivery reduces geographic barriers and enables much larger rivals to compete without matching Nicolet branch for branch. Source: 2025 10-K, Item 1 and Risk Factors.

FDIC branch data measures deposits booked at physical offices and omits credit unions and nonbranch digital balances. It is useful but not a full customer-market share.

The company’s October 2025 presentation, using S&P data as of 2024, reported pro forma deposit shares of 19.3% in Green Bay, 19.5% in Iowa City, 25.0% in Dubuque, 62.8% in Door County, 11.2% in Appleton, 17.2% in Oshkosh, 11.7% in Eau Claire, 33.5% in Muscatine and 0.5% in the Twin Cities. The Denver share is obsolete following the branch sale.

As an outside cross-check, a third-party transformation of the June 2026 FDIC Summary of Deposits reports:

- Green Bay MSA: Associated Bank 50.0%, Nicolet 18.0%, BMO 7.4%.
- Door County: Nicolet 64.1%, Associated 19.3%, North Shore 8.5%.
- Iowa City MSA, banks only: Hills Bank 46.8%, Nicolet 15.3%, Washington State Bank 6.8%.

Sources: [BankRegReports Green Bay](https://www.bankregreports.com/rankings/deposits-by-metro/green-bay-wi/), [Door County](https://www.bankregreports.com/rankings/deposits-by-state/wi/door-county/) and [Iowa City](https://www.bankregreports.com/rankings/deposits-by-metro/iowa-city-ia/), each citing FDIC SOD as of June 30, 2026; retrieved November 15, 2026 at 02:00 CST. These are outside transformations rather than downloaded primary records and are used only as corroborating evidence. Iowa City’s bank-only calculation omits GreenState and other credit unions, materially understating substitution.

Associated Banc-Corp is the clearest large local rival. At September 30, 2026 it had $51.4 billion of assets, $40.4 billion of deposits, a 3.20% Q3 net interest margin and a 10.38% CET1 ratio. Nicolet had $15.1 billion, $12.6 billion, a 4.19% margin and 11.3% CET1. Associated therefore has substantially greater scale and product/technology resources, while Nicolet currently reports the higher margin. Because Nicolet’s margin includes acquisition accretion and its mix differs, this comparison does not establish a protected cost advantage. Source: Associated Q3 2026 10-Q, Balance Sheets and Tables 2 and 19.

Hills Bank is the dominant bank in Iowa City, while GreenState is an important credit-union substitute. National banks, online banks, money-market funds and brokerages exert pricing pressure even where Nicolet has high branch-deposit share.

### Suppliers and operating dependencies

The most important “supplier” is the depositor base: deposits provide $12.597 billion of funding and can reprice or leave. Uninsured commercial depositors have particular bargaining power because balances can be moved rapidly.

The bank also depends on:

- Fiserv for its core-processing environment and conversion.
- Other outsourced data-processing, loan, deposit, online and cybersecurity systems.
- FHLB, Federal Reserve and correspondent-bank liquidity.
- Secondary-market mortgage buyers.
- IntraFi/ICS reciprocal deposit infrastructure.
- SBA and Farm Service Agency programs.

The 2025 shareholder materials said the MidWestOne conversion was intentionally delayed roughly six months because of its size and the Fiserv conversion. The Q3 release says the systems conversion was completed. The filings warn that Nicolet lacks direct control over important outsourced systems. No supplier contract duration, spend concentration, termination payment or alternative-conversion cost is disclosed, so supplier concentration cannot be quantified.

### Management and capital allocation

Michael Daniels is chairman, president and CEO. He has been with the bank since its formation and CEO since 2021. H. Phillip Moore Jr. has served as CFO since 2021. Other principal operating executives include Eric Witczak in retail/agricultural banking, Brad Hutjens in credit, and William Bohn in wealth management. Source: 2026 proxy, directors and executive officers.

Daniels’ reported 2025 compensation was $14.944 million, including $12.391 million of stock awards, compared with $3.208 million in 2024. The principal long-term award consisted of 30,000 restricted shares vesting in December 2030 and up to 60,000 performance RSUs tied to peer ROAA and cumulative EPS. A separate 2026 merger award covered 101,000 RSUs for senior management, with one-third tied to closing and the remainder to performance.

Annual incentives use adjusted EPS, net interest income and nonperforming-assets/assets. This creates mixed incentives: EPS can benefit from purchase accretion and buybacks, while ROAA and asset-quality measures discourage unprofitable size and excessive credit risk. One-third of the merger award vested for completing the transaction rather than producing an integration return. That is a judgment based on the disclosed plan design.

The shareholder advisory vote on compensation was:

- For: 10,078,861.
- Against: 4,938,131.
- Abstain: 87,770.

Against votes were a derived **32.88% of for-plus-against votes**, meaningful governance dissent though the proposal passed. Source: May 18, 2026 8-K, Proposal 3.

Five-year cash deployment from 2021–2025 was:

| Use/source | Amount |
|---|---:|
| Share repurchases | 212.299 |
| Dividends | 46.326 |
| Debt issued | 103.953 |
| Debt repaid | 299.533 |
| Net borrowing | (195.580) |

During 9M26, Nicolet repurchased $102.662 million of shares, paid $22.169 million of dividends and made $141.106 million of debt repayments. Approximately $127 million remained under repurchase authorizations at September 30. The board subsequently declared a $0.36 quarterly dividend.

Nicolet completed ten acquisitions between 2012 and 2025 before MidWestOne. The principal capital-allocation question is no longer whether management can close transactions, but whether the $1.031 billion MidWestOne consideration and $471 million of new goodwill produce durable incremental earnings after purchase accretion and cost saves run off.

### Governance and ownership

There is no dual-class voting structure and no controlling shareholder.

As of the February 28, 2026 proxy record date:

- Directors and executives as a group owned 1,574,523 shares, or 7.2%.
- Daniels owned 277,854 shares, or 1.3%.
- Oliver Pierce Smith owned 447,472 shares, or 2.0%.

Later Schedule 13Gs reported:

- BlackRock: 2,771,625 shares, or 13.0%, as of June 30.
- State Street: 1,174,566 shares, or 5.5%, as of June 30.

Both filed on Schedule 13G as institutional holders rather than control investors.

Related-party items include:

- Approximately $131 million of loans to insiders and related interests at December 31, 2025, about 2% of loans. The company states these were made on substantially the same terms as comparable outside loans.
- $812,000 paid to former CEO/co-founder Robert Atwell for consulting in 2025, versus $717,000 in 2024.
- Earlier director-related branch leases and construction arrangements, including approximately $11.5 million of branch-construction work across 2023–2024; the principal lease and construction relationships were disclosed as competitively bid or ordinary-course and have ended.

Source: 2025 10-K, Note 15; 2026 proxy, Related Person Transactions.

Forvis Mazars has audited the company since 2021. It issued unqualified opinions on the 2025 financial statements and internal control. Management concluded controls were effective at year-end and at the latest interim date, with no material change. The proxy reports minor late Form 4 filings but no restatement, auditor disagreement or material weakness.

### Litigation and regulation

The latest filing identifies only routine legal proceedings arising in the ordinary course. Some claims could involve substantial amounts, but management believes their resolution will not materially harm the company. No named material case or loss range is disclosed. Consequently, no litigation liability can be estimated beyond recorded amounts. Source: 2026 10-Q, Note 9; 2025 10-K, Item 3.

The holding company is supervised by the Federal Reserve and Wisconsin authorities. Nicolet National Bank is a national bank supervised by the OCC and insured by the FDIC. The acquisition moved consolidated assets above thresholds that change the economics:

- CFPB direct supervision applies above $10 billion.
- The Durbin debit-interchange cap is expected by management to reduce annual pretax revenue by approximately $8.5 million, with a 50% 2027 phase-in.
- Crossing $15 billion caused trust-preferred instruments to cease qualifying as Tier 1 capital, contributing to their redemption.
- Capital, liquidity, CRA, fair-lending, BSA/AML, privacy and consumer-protection rules restrict operations and distributions.

The filings discuss uncertainty from possible changes to CFPB staffing, scope and enforcement priorities, but do not quantify a pending rule outcome. Regulatory capital and compliance costs therefore remain operating constraints rather than separately forecast assumptions at this stage.

### Interest-rate exposure

Management’s September 30 simulation estimated that an immediate parallel:

- 100-basis-point rate increase would raise 12-month net interest income by 2.3%.
- 100-basis-point decrease would reduce it by 2.2%.
- 200-basis-point increase would raise it by 4.6%.
- 200-basis-point decrease would reduce it by 4.5%.

These are model outputs rather than guarantees and exclude some nonlinear customer behavior. Source: 2026 10-Q, Table 12.

### Outside views and contrary evidence

Outside evidence was used to identify issues, not to choose assumptions.

- [Apple App Store reviews](https://apps.apple.com/us/app/nicolet-bank-digital/id6504625826?platform=iphone&see-all=reviews) include recent reports of login, card, transfer and conversion problems, alongside reviews praising branch service and security. Retrieved November 15, 2026 at 02:00 CST.
- [Indeed](https://www.indeed.com/cmp/Nicolet-National-Bank/reviews) showed 3.5/5 from 56 reviews as updated October 12, 2026, with mixed views on culture and work-life balance and recurring complaints about pay, advancement, workload and M&A stress. Retrieved November 15, 2026 at 02:00 CST.
- An [Iowa City Reddit discussion](https://www.reddit.com/r/IowaCity/comments/1vmujfb/midwestone_nicolet_bank_merger_debacle/) contains conversion complaints but also reports that instructions were clear and the Nicolet app was better than the predecessor platform. Retrieved November 15, 2026 at 02:00 CST.

These samples are self-selected, unaudited and not representative. They support an integration-retention question, not a factual conclusion that customers or staff left. The primary counterevidence is that Q3 core deposits increased $223 million and management reported completion of the systems and wealth-platform conversions. Account counts, attrition, organic AUM flows and acquired-employee retention were not disclosed.

## Competitive-advantage assessment

The national charter, FDIC insurance and regulatory approvals constitute a real legal barrier because an unlicensed entrant cannot accept insured deposits or conduct equivalent national-bank activities. The benefit is access to insured funding and the ability to operate a regulated bank. The end conditions are charter or insurance revocation, failure to maintain capital/compliance, or a legal change that removes the advantage.

Its durability is structural, but its strength is narrow: Associated, Hills, national banks and other licensed rivals possess similar standing. It protects banking from unlicensed entrants, not Nicolet from existing banks.

No evidence currently establishes:

- Protected IP or proprietary data.
- A contractual customer lock-in or network effect.
- A price premium or measured brand preference.
- A unit-cost advantage that peers cannot reproduce.
- A scarce input or exclusive distribution agreement.
- Learning-curve yields or quality that rivals have not matched.
- A counter-positioned model incumbents cannot copy.
- Cheaper structural funding protected by a barrier.

The principal erosion channels are digital substitution, deposit repricing, customer migration after integration, larger-bank technology spending, credit-union competition, regulatory price controls and acquisition execution.

# Required closing tables

## Baseline

| Line | Latest fiscal year 2025 | Current YTD 9M26 | Prior-year YTD 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Net interest income | 306.473 | 393.260 | 225.579 | **474.154 derived** |
| Noninterest income | 85.567 | 93.773 | 62.475 | **116.865 derived** |
| Revenue | 392.040 | 487.033 | 288.054 | **591.019 derived** |
| Net income attributable to common | 150.686 | 135.825 | 110.362 | **176.149 derived** |
| Standalone D&A | 18.176 | Not separately disclosed | Not separately disclosed | **Cannot be established** |
| Net D&A/amortization/accretion cash-flow proxy | 14.988 | 4.501 | 10.981 | **8.508 derived; not D&A** |
| Net capex | 1.768 | 10.987 | 1.003 | **11.752 derived** |
| Working-capital investment/(release) | 2.157 | (19.765) | (7.575) | **(10.033) derived** |
| SBC expense | 7.340 | 12.989 | 5.278 | **15.051 derived** |
| Net borrowing/(repayment) | (27.400) | (141.106) | (27.400) | **(141.106) derived** |

Sources: 2025 10-K, Statements of Income and Cash Flows and Notes 5–6; 2026 Q3 10-Q, corresponding statements and notes. Revenue, TTM and ratios are derived; filing inputs are sourced facts.

## Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Banking—single reportable segment | 392.040 | 350.332 | 150.686 segment profit measure: net income | 124.059 segment profit measure: net income |
| Unallocated/reconciliation | 0 | 0 | 0 | 0 |

The CODM is the CEO and assesses the single segment using net income; no separate operating-income measure or unallocated-cost reconciliation is reported. Source: 2025 10-K, Note 21, Segment Reporting.

## Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| National-bank charter, FDIC insurance and existing regulatory approvals | Whole company | Regulatory and reimbursement standing | Access to insured deposit funding and regulated national-bank activities | Issued OCC charter, FDIC insurance, established compliance and regulatory-capital infrastructure that an unlicensed entrant cannot immediately reproduce | Charter or insurance revocation; failure of capital, CRA, BSA/AML or consumer compliance; legal change that removes insured-funding or charter benefit | **Structural**, but shared by incumbent licensed banks and therefore a narrow moat |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| High Green Bay, Door County and selected Iowa deposit share | Result mistaken for cause; share does not identify what prevents switching or entry | Funding stability and competitive-position evidence |
| Branch footprint and installed customer base | Result mistaken for cause; digital competitors can serve markets without replicating every branch | Deposit growth, operating cost and integration risk |
| “Core” deposits and 22% noninterest-bearing mix | Result mistaken for cause; accounts are at will and the ICS classification was changed | Funding cost, deposit beta and liquidity |
| Personalized service and local relationships | Product merit/brand claim without a measured price premium, preference or retention advantage | Customer-retention and outcome probability |
| Low historical charge-offs and underwriting discipline | Result mistaken for cause/capability claim; no protected process evidence | Credit-loss assumptions and management assessment |
| 4.19% Q3 net interest margin | Result mistaken for cause; includes 23 bp of purchase accretion | Earnings normalization and interest-rate sensitivity |
| Acquisition record and integration culture | Capability claim; closing transactions is demonstrated, but superior acquisition returns are not | Execution and capital-allocation assessment |
| $38 million planned MidWestOne cost saves | Contingent or unproven | Integration execution and future expense base |
| Wealth, mortgage, crop-insurance and banking breadth | Cushion/diversification; breadth does not block imitation | Fee-income stability and cyclicality |
| Fiserv and other technology partnerships | Support rivals can obtain; also a supplier dependency | Technology cost and operational risk |
| IntraFi, FHLB, Federal Reserve and SBA/FSA access | Support rivals can obtain | Liquidity and funding |
| $5.457 billion of available liquidity | Cushion, not a barrier | Funding and stress resilience |
| 11.3% CET1 ratio | Cushion, not a barrier | Capital capacity and distribution constraints |
| Large goodwill and purchase-accounting accretion | Accounting results, not causes of competitive advantage | Acquisition-return and normalization analysis |
| Completion of the 2026 systems conversion | Head start/event completion; customer and employee retention remain unmeasured | Integration execution risk |
| Digital platform and product features | Product merit that larger banks and vendors can match | Customer experience and operating cost |
| Management tenure, talent or culture | Capability claim without a demonstrated result rivals cannot match | Execution probability and governance |
| Size and post-merger scale | Result mistaken for cause; Associated is materially larger and online providers need not match branch scale | Efficiency, regulation and bargaining power |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Did the conversion retain acquired customers, deposits, wealth assets and employees? | Primary evidence: Q3 core deposits rose $223 million and management reported conversion completion. Outside App Store, Reddit and employee reviews identify service and workload complaints but are nonrepresentative. | Organic deposit growth excluding acquired balances and ICS reclassification; account closures; acquired AUM flows; customer and employee retention disclosed over Q4 2026–2027. |
| How much current NII will disappear as purchase-accounting marks accrete? | 9M26 loan accretion was $20.762 million/21 bp. Announcement estimates were a $125 million loan mark over 2.25 years and $63 million securities mark over 3.5 years. Remaining balances were not disclosed. | A roll-forward of remaining loan and securities marks, accretion schedules and accretion-free NIM in the 2026 10-K and 2027 filings. |
| Are the planned $38 million cost saves real, or offset by compliance and technology costs? | Management estimated $38 million; actual TTM merger expense was $54.633 million; Q3 expense fell and management expects a “cleaner” Q4 but provided no quantified guide. | 2027 personnel, data-processing, occupancy and professional costs excluding merger, amortization and valuation items; realized-synergy disclosure. |
| What is the actual >$10 billion regulatory cost? | Management estimated an $8.5 million annual Durbin revenue reduction with 50% phase-in during 2027. CFPB supervision and compliance costs are not quantified. | Actual interchange revenue after applicability, incremental compliance staffing/vendor expense and examination disclosures. |
| Will acquired commercial, CRE and agricultural credits perform through a full cycle? | Commercial-based loans are 79% of the book; potential-problem loans rose to approximately $184 million; ACL/loans is 1.24%, supplemented by an acquisition credit mark. | Acquired-versus-organic criticized-loan migration, charge-offs, CRE/agriculture stress disclosures and credit-mark utilization. |
| Is the funding mix genuinely lower-cost and durable? | Core deposits are reported at 97%, NIB deposits at 22%, and interest-bearing core cost at 2.18%; accounts are at will and ICS balances were reclassified as core. | Deposit betas by category, organic attrition, renewal rates for time deposits, and peer-relative all-in funding costs without acquisition effects. |
| How much capital is genuinely distributable? | CET1 is 11.3%, TCE ratio 9.04%, and management is repurchasing shares while planning to redeem $92.750 million of debt. Cash and securities are needed for liquidity and regulation. | Management’s target capital buffer, stress results, confirmed note redemption and regulatory distribution approvals; until then, separately valued excess assets remain $0. |
| What is exact TTM D&A and therefore owner cash flow? | Annual D&A is reconstructable, but the interim cash-flow statement nets D&A with substantial purchase-accounting accretion. | The 2026 10-K’s premises, intangible and servicing-right notes. Current owner cash is indeterminate rather than $41.832 million. |
| Did the $1.031 billion MidWestOne acquisition earn an adequate return after dilution and goodwill? | It created $471 million of goodwill and raised total intangibles to $959.659 million. Pro forma figures and early “core” results remain affected by accretion and integration accounting. | Accretion-free incremental earnings, realized cost saves, acquired credit losses, retained deposits/AUM and tangible-capital generation over several reporting periods. |