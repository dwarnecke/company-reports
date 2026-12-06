# Nicolet Bankshares, Inc. — Research stage

All dollar figures are USD millions unless stated otherwise. Evidence labels:

- **S — sourced fact:** directly reported by the cited primary source.
- **D — derived:** calculated from cited sourced facts.
- **J — judgment:** analytical classification or assumption.
- **U — unavailable:** the public evidence does not establish the requested figure.

Unless otherwise stated, sources were retrieved on **2026-11-11 at approximately 00:24 CST**. Calculations are reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261111T060748Z-e56e/workings/01-research-baseline.ps1).

## Valuation date and security

The valuation date is **2026-11-11**, read from the shell with `Get-Date` as `2026-11-11T00:23:49-06:00`.

**NIC identifies Nicolet Bankshares, Inc. common stock, $0.01 par value, listed on the New York Stock Exchange.** The latest filing reported 20,789,055 common shares outstanding on October 29, 2026. There is one traded common class; each common share has one vote. The analysis therefore applies to the NYSE common stock traded as NIC. **S.** [SEC, Nicolet Bankshares 3Q26 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm); [SEC, 2026 proxy, “Voting Securities” and “Security Ownership”](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm).

## Baseline financial inputs

### Trailing twelve months

Trailing figures use the required formula:

\[
\text{TTM}=\text{FY 2025}+\text{9M 2026}-\text{9M 2025}
\]

Revenue is net interest income plus noninterest income, equivalent here to total revenue net of interest expense.

| Line | FY 2025 (S) | 9M 2026 (S) | 9M 2025 (S) | TTM (D) |
|---|---:|---:|---:|---:|
| Revenue | 392.040 | 487.033 | 288.054 | **591.019** |
| Net income attributable to common | 150.686 | 135.825 | 110.362 | **176.149** |
| Depreciation, amortization and accretion, net | 14.988 | 4.501 | 10.981 | **8.508** |
| Net premises and equipment investment | 1.768 | 10.987 | 1.003 | **11.752** |
| Stock-based compensation | 7.340 | 12.989 | 5.278 | **15.051** |
| New debt less repayments | (27.400) | (141.106) | (27.400) | **(141.106)** |

The income-statement and cash-flow inputs come from the consolidated statements in the latest annual and interim filings. **S/D.** [SEC, 2025 Form 10-K, pp. 49–53, consolidated income and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [SEC, 3Q26 Form 10-Q, pp. 4 and 7, consolidated income and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

Two limitations matter:

1. The interim filing reports one combined cash-flow line, **“depreciation, amortization and accretion, net.”** It does not disclose pure D&A separately. Purchase-accounting accretion offsets depreciation and amortization in that line; this explains the unusually low $8.508 million TTM result. Intangible amortization alone was $16.211 million in 9M26. A pure TTM D&A number therefore cannot be established from the public interim statements. **U.** [SEC, 3Q26 Form 10-Q, pp. 7 and 22–23, cash flows and intangible-assets note](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

2. Interim capital expenditures are disclosed net of premises-and-equipment sale proceeds. The table consequently uses net premises-and-equipment investment consistently. Gross TTM capex cannot be reproduced from the disclosed interim line. **U.**

A conventional working-capital investment figure is not meaningful for this bank. Loans, deposits, securities and other interest-bearing balances are the operating business, and the company does not classify a conventional current-asset/current-liability working-capital subtotal. Treating loan or deposit changes as ordinary working capital would double-count the bank’s operating assets and funding. The later owner-cash model should instead identify required regulatory capital and incremental capital supporting loan growth as “other identified reinvestment.” **J.**

The net-borrowing bridge counts contractual debt issuance less repayments. Deposits are operating funding, not valuation debt. The TTM result is:

\[
-27.400 + (-141.106)-(-27.400)=\mathbf{-141.106}
\]

**D.**

### Five-year history

Revenue equals net interest income plus noninterest income. Net capex is purchases of premises and equipment less sale proceeds. Every ratio below is derived from reported figures.

| Fiscal year | Revenue | Net income | Net margin | D&A/amortization/accretion ÷ revenue | Net capex ÷ revenue | SBC ÷ revenue | Reported NIM |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 225.319 | 60.652 | 26.92% | 6.15% | 5.68% | 3.24% | 3.37% |
| 2022 | 297.881 | 94.260 | 31.64% | 7.36% | 4.11% | 2.36% | 3.40% |
| 2023 | 277.488 | 61.516 | 22.17% | 6.63% | 6.56% | 2.32% | 3.18% |
| 2024 | 350.332 | 124.059 | 35.41% | 4.84% | 4.72% | 1.89% | 3.47% |
| 2025 | 392.040 | 150.686 | 38.44% | 3.82% | 0.45% | 1.87% | 3.76% |

**S/D.** [SEC, 2025 Form 10-K, pp. 49–53, consolidated statements](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [SEC, 2022 Form 10-K, pp. 50–54, consolidated statements](https://www.sec.gov/Archives/edgar/data/1174850/000117485023000008/nic-20221231.htm).

Interpretation:

- Reported profitability spans both the 2023 securities repositioning and the later recovery in net interest margin. The 2023 margin is not a clean through-cycle earning rate.
- Net premises-and-equipment capex is volatile because asset-sale proceeds offset purchases. The 0.45% 2025 ratio should not be treated as a durable maintenance-capex rate without the gross purchase and sale components.
- SBC remained expensed in net income. It must not be added back in owner cash flow.

### Non-recurring and transient items

The following items are inside the historical or TTM results and should be available to later stages when normalizing earnings. Amounts are pretax unless identified as tax expense.

| Period | Amount | Reported line and character |
|---|---:|---|
| 2021 | 14.400 expense | Day-two acquisition credit provision, provision for credit losses |
| 2021 | 5.651 expense | Merger-related expense, noninterest expense |
| 2021 | 0.944 expense | Branch-closure expense |
| 2021 | 4.181 gain | Net asset gains |
| 2021 | Approximately 2.0 expense | Contract termination in other noninterest expense; not included in management’s principal adjusted-income reconciliation |
| 2022 | 8.000 expense | Day-two acquisition credit provision |
| 2022 | 1.664 expense | Merger-related expense |
| 2022 | 3.130 gain | Net asset gains |
| 2023 | 2.340 expense | Expected-loss provision on a bank subordinated-debt investment |
| 2023 | 32.808 net loss | Asset losses, including the securities repositioning |
| 2023 | 37.723 loss | Gross loss on sale of held-to-maturity U.S. Treasury securities; a component of net asset losses |
| 2023 | 3.313 loss | Available-for-sale securities losses |
| 2023 | 9.372 gain | Other investment-sale gains, partially offsetting the losses |
| 2023 | 0.189 expense | Merger expense |
| 2023 | 2.689 expense | Contract termination |
| 2023 | 9.118 expense | One-time Wisconsin tax-law charge |
| 2024 | 4.212 gain | Net asset gains, including approximately $1 million from early debt extinguishment |
| 2025 | 1.163 gain | Net asset gains |
| 2025 | 1.956 expense | Merger-related expense |
| 2025 | 0.400 expense | Lease termination inside occupancy expense |
| TTM | 54.633 expense | Merger-related expense |
| TTM | 1.333 gain | Net asset gains |
| TTM | 4.700 expense | Day-two acquisition credit provision |
| TTM | 5.377 expense | Debt-extinguishment loss |
| 9M26 | 20.762 income | Loan-purchase accretion, versus 4.324 in 9M25; the $16.438 increase is transient purchase-accounting income rather than a separately reported one-off expense line |

**S/D.** [SEC, 2026 proxy, Appendix A, p. 46, adjusted-performance reconciliation](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm); [SEC, 2025 Form 10-K, MD&A and Note 16, pp. 31 and 86–87](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [SEC, 2022 Form 10-K, MD&A, approximately p. 34](https://www.sec.gov/Archives/edgar/data/1174850/000117485023000008/nic-20221231.htm); [SEC, 3Q26 Form 10-Q, pp. 4–7 and loan-interest discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The 2023 Wisconsin item was a **charge**, not a benefit. The underlying change reduced some future state-tax expense, but the transition accounting reduced reported 2023 earnings. Intangible amortization is finite-lived but recurring during the remaining schedule and should not simply be removed as a one-off.

### Balance sheet, debt and excess assets

At September 30, 2026:

| Item | Amount | Status |
|---|---:|---|
| Cash and cash equivalents | 510.531 | S |
| Restricted cash | 10.000 | S; excluded from excess cash |
| Available-for-sale securities | 1,980.623 | S; operating liquidity/earning assets |
| Other investments | 118.067 | S; includes regulatory and other operating investments |
| Loans held for investment | 10,882.449 | S |
| Allowance for credit losses | 134.780 | S |
| Premises and equipment | 193.341 | S |
| Bank-owned life insurance | 298.496 | S |
| Goodwill and other intangibles | 959.659 | S |
| Total assets | 15,064.808 | S |
| Deposits | 12,596.635 | S |
| Long-term debt | 92.750 | S |
| Common shareholders’ equity | 2,234.240 | S |

[SEC, 3Q26 Form 10-Q, pp. 3 and 7, consolidated balance sheet and cash flows](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The remaining contractual debt was $92.750 million of subordinated notes due July 15, 2031. The notes became callable on July 15, 2026 and thereafter bear a floating rate of SOFR plus 237.5 basis points. Management stated that it intended to redeem them at the next interest-payment date. The company had no short-term borrowings at quarter-end. Trust-preferred securities outstanding at year-end 2025 were redeemed during 2026 after the company exceeded $15 billion in assets, producing the $5.377 million extinguishment loss. **S.** [SEC, 3Q26 Form 10-Q, debt note and MD&A](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

For excess cash:

- Historical 2022 cash was $154.723 million, 1.765% of $8.764 billion of assets. **S/D.**
- A minimum operating-cash balance equal to **2.0% of current assets**, or $301.296 million, is a conservative analytical assumption slightly above that historical trough. **J.**
- Unrestricted cash is $510.531 million less $10.000 million restricted cash, or $500.531 million. **D.**
- Excess cash is therefore:

\[
500.531-301.296=\mathbf{199.235}
\]

**D/J.**

No securities are classified as excess assets. The securities portfolio supplies liquidity, collateral and interest income; approximately 30% was pledged. Other investments include assets needed for banking relationships and regulatory access. Treating those balances as separately distributable would remove operating liquidity and risk counting the same value twice.

At quarter-end, available liquidity was approximately $5.457 billion. Uninsured deposits were approximately $3.7 billion, or 29% of deposits. These figures support adequate near-term liquidity but do not by themselves create a competitive barrier. **S.** [SEC, 3Q26 Form 10-Q, liquidity and deposit-risk discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

### Share count

The best-supported diluted count at the valuation date is:

| Component | Shares |
|---|---:|
| Common shares outstanding, October 29, 2026 | 20.789 million |
| 3Q26 incremental dilutive securities | 0.608 million |
| Estimated current diluted shares | **21.397 million** |

**S/D.** The latest-quarter weighted-average diluted count was 21.542 million, consisting of 20.934 million basic weighted-average shares plus 0.608 million of dilutive awards. Fewer than 0.1 million awards were anti-dilutive. The company also disclosed 885,354 options with a $72.87 weighted-average exercise price and 249,675 unvested restricted shares. **S.** [SEC, 3Q26 Form 10-Q, cover and Note 4, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

Adding the latest quarterly treasury-stock-method increment to the dated cover-page count is the most current reproducible estimate. It remains an estimate because the dilution changes with NIC’s share price, exercises, forfeitures and repurchases.

## Company investigation

### Business model and operating drivers

Nicolet reports one banking segment. The chief operating decision maker is the CEO, who evaluates consolidated net income and total assets; there are no segment-reconciliation items. **S.** [SEC, 3Q26 Form 10-Q, Note 1, approximately p. 8](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The company earns money primarily from:

- Interest spread on commercial, agricultural, commercial-real-estate, residential and consumer loans and on investment securities, funded mainly by deposits.
- Wealth-management, trust and brokerage fees.
- Mortgage-origination, gain-on-sale and servicing revenue.
- Deposit service charges and card interchange.
- Bank-owned life-insurance income and smaller ancillary services, including crop insurance.

Its customers are principally owner-managed small and midsized businesses, their owners and employees, individuals and local governments in Wisconsin, Michigan and Iowa. The MidWestOne acquisition expanded Iowa and adjacent markets. Distribution consists of approximately 114 branches after the acquisition and before giving effect to the Denver branch sale, plus online, mobile and call-center channels. **S.** [SEC, 2025 Form 10-K, pp. 4–6, “Business”](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [SEC, 3Q26 Form 10-Q, business-combination and branch-sale notes](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The few operating drivers of owner cash flow are:

1. Average earning assets, particularly loan balances.
2. Loan and securities yields relative to deposit and wholesale funding costs.
3. Deposit composition, customer retention and deposit beta.
4. Credit costs, charge-offs and the capital required to support loan growth.
5. Fee-producing accounts, wealth assets, mortgage activity and card transactions.
6. Employee, technology, compliance and branch costs.
7. Acquisition pricing, integration costs and the durability of acquired deposits and customers.
8. Capital returned through dividends and repurchases versus capital retained for growth and regulation.

Loans and deposits are contractual financial products, but the company does not report a conventional subscription backlog or customer-renewal rate. Commercial borrowers may refinance, depositors may withdraw or reprice, and wealth clients can transfer assets. Commitments are generally short-dated and conditional. This limits the evidentiary support for claims of contractually captive revenue.

### Loan, deposit and fee mix

September 2026 loans were approximately:

| Category | Balance | Share of loans |
|---|---:|---:|
| Commercial and industrial | 2,335 | 21% |
| Owner-occupied commercial real estate | 1,596 | 15% |
| Agricultural | 1,831 | 17% |
| Commercial real-estate investment | 2,246 | 21% |
| Construction and land development | 592 | 5% |
| Residential real estate | 2,205 | 20% |
| Retail and other | 78 | 1% |

Commercial categories collectively represent approximately 79% of loans; commercial-real-estate investment and construction are approximately 26%, and agriculture approximately 17%. This produces meaningful concentration in borrower and collateral types even though no named individual customer concentration is disclosed. **S/D.** [SEC, 3Q26 Form 10-Q, loan-composition and credit-risk tables](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

Deposits were approximately 22% noninterest-bearing demand, 16% interest-bearing demand, 26% money market, 14% savings and 22% time deposits. Management classified 97% as customer or “core” deposits and 3% as brokered. However, fully reciprocated insured-cash-sweep balances were reclassified from brokered to core in 2026. The core label therefore should not be equated mechanically with relationship deposits originated and retained without third-party networks. **S/J.** [SEC, 3Q26 Form 10-Q, deposit-composition and funding discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

Nine-month 2026 noninterest revenue included $34.950 million from wealth management, $10.787 million from mortgage activities, $11.196 million in service charges, $17.375 million of card interchange and $6.588 million of bank-owned life-insurance income. **S.** [SEC, 3Q26 Form 10-Q, p. 4, consolidated income statement](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

### Unit economics and scale

For 3Q26:

| Measure | Result |
|---|---:|
| Average loans | 10.996 billion |
| Loan yield | 6.32% |
| Average investment securities | 2.081 billion |
| Securities yield | 4.15% |
| Average interest-bearing core deposits | 9.499 billion |
| Core interest-bearing deposit cost | 2.19% |
| Average brokered deposits | 0.420 billion |
| Brokered deposit cost | 4.15% |
| Core-versus-brokered funding cost difference | **196 bp (D)** |
| Net interest margin | 4.19% |
| Purchase-accounting accretion contribution to NIM | 23 bp |
| Annualized net charge-offs | 0.03% |
| Nonperforming assets/assets | 0.52% |
| Problem loans/loans | Approximately 2% |
| Allowance/loans | 1.24% |
| Allowance/nonperforming loans | 184% |
| Reported return on assets | 1.66% |
| Management-defined core return on tangible common equity | 22.01% |

**S/D.** [Nicolet Bankshares, “Third Quarter 2026 Financial Results,” financial tables and credit-quality sections](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm).

The 196-basis-point funding-cost difference is evidence that relationship deposits were economically valuable during the quarter. It is not proof that those deposits are permanently captive. The reported 4.19% NIM also contains 23 basis points of purchase accretion and should not be treated as an entirely organic unit margin.

Regulatory capital is the most relevant capital requirement for a bank. At September 30, 2026, company-level total risk-based capital was 13.1%, common-equity Tier 1 and Tier 1 capital were 11.3%, and the leverage ratio was 9.7%. Bank-level total capital was 12.7%, CET1/Tier 1 was 11.5%, and leverage was 9.9%. Both remained “well capitalized.” **S.** [SEC, 3Q26 Form 10-Q, pp. 47–48, regulatory-capital tables](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The public record does not disclose contribution profit by branch, account, wealth client, borrower or relationship, nor customer-acquisition costs, attrition cohorts or fee assets under management in enough detail to calculate full customer-level lifetime economics. **U.**

### Industry structure and competitors

Nicolet competes with national and regional banks, community banks, credit unions, online banks, fintech lenders and payments firms, mortgage and insurance providers, brokers and money-market funds. Banking charters, deposit insurance, capital, compliance and supervisory requirements create entry costs. Digital delivery nevertheless reduces the need to reproduce a physical branch footprint.

A secondary compilation of the FDIC’s June 2026 Summary of Deposits reports the following statewide deposit positions:

- Wisconsin: U.S. Bank 16.35%, Associated Bank 13.11%, BMO 10.65%, JPMorgan 6.62%, Nicolet 3.43% and Bank First 2.31%.
- Iowa: Principal Bank 7.03%, U.S. Bank 5.98%, Wells Fargo 5.96%, Bankers Trust 4.63%, Hills Bank 2.68% and Nicolet 2.52%.
- Nicolet’s reported Brown County, Wisconsin share was approximately 17.3%, ranking second.

These are **outside-source compilations of FDIC data**, useful for market structure but not independently reproduced from the raw FDIC download in this research stage. [FDIC, BankFind Suite, Summary of Deposits market-share tool and methodology](https://banks.data.fdic.gov/bankfind-suite/SOD/marketShare); [BankRegReports, Wisconsin deposit rankings](https://www.bankregreports.com/rankings/deposits-by-state/wi/); [BankRegReports, Iowa deposit rankings](https://www.bankregreports.com/rankings/deposits-by-state/ia/); [BankRegReports, Brown County rankings](https://www.bankregreports.com/rankings/deposits-by-state/wi/brown-county/).

The evidence shows local density in select markets rather than statewide dominance. Large banks have greater technology budgets, national brands and broader product sets; small community banks can maintain deeper local relationships.

For an economic comparison:

| Company, 3Q26 | Assets | NIM | Reported ROA | Credit indicator |
|---|---:|---:|---:|---|
| Nicolet | 15.1 billion | 4.19% | 1.66% | NCO 0.03%; NPA/assets 0.52% |
| Associated Banc-Corp | Approximately 51.4 billion | 3.20% | 1.13% | Different portfolio and funding mix |
| Bank First | Approximately 5.95 billion | 4.07% | 1.57% | NCO 0.02%; NPL 0.59% |

**S.** [SEC, Associated Banc-Corp 3Q26 Form 10-Q, Tables 1–2, approximately pp. 56–58](https://www.sec.gov/Archives/edgar/data/7789/000000778926000260/asb-20260930.htm); [SEC, Bank First 3Q26 Form 10-Q, MD&A performance table, approximately p. 30](https://www.sec.gov/Archives/edgar/data/1746109/000110465926123798/bfc-20260930x10q.htm).

These comparisons are not perfectly like-for-like: Nicolet’s NIM benefited from purchase accounting, while portfolio mix, geography and acquisition timing differ.

### Customers, funding suppliers and operating suppliers

No individual borrower, depositor, wealth customer or commercial relationship is named as a material concentration in the filing. That does not establish that no relationship concentration exists; it means the public disclosures do not quantify one. **U.**

Customer bargaining power is meaningful:

- Commercial borrowers can refinance with regional, national or nonbank lenders.
- Deposit customers can shift to money-market funds, direct banks or higher-rate deposits.
- Wealth and brokerage customers can transfer assets.
- The 196-basis-point cost gap between core interest-bearing and brokered deposits demonstrates the economic penalty if relationship deposits leave.

Funding suppliers are mainly depositors, supplemented when needed by brokered deposits, Federal Home Loan Bank capacity and capital markets. Depositors became more price-sensitive as market rates rose. Uninsured and large balances can move quickly, while insured transaction accounts tend to be operationally stickier.

The company relies on third parties for data processing, loan and deposit systems, digital banking, cybersecurity, payments and telecommunications. The filings do not disclose supplier concentration, contract pricing or termination terms. Vendor switching can itself be expensive, as illustrated by the scale of the MidWestOne system conversion, but competing banks can buy similar platforms. Third-party technology therefore represents operating dependence, not a proprietary advantage. **S/J.** [SEC, 2025 Form 10-K, risk factors concerning third-party service providers, cybersecurity and systems](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm).

### Management, incentives and capital allocation

Michael Daniels is chairman, president and CEO; Phillip Moore is CFO. Other senior executives oversee commercial banking, retail/wealth operations and risk. Daniels’ employment term extends through 2030. His special 90,000-share award includes 30,000 service-based shares and up to 60,000 performance shares tied to peer-relative return on average assets and cumulative EPS. Executive stock-ownership requirements are six times salary for the CEO and three times salary for other named executive officers. **S.** [SEC, 2026 proxy, “Executive Compensation,” employment agreements, equity awards and stock-ownership guidelines](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm).

The incentive design rewards profitability and per-share growth and provides long-duration equity exposure. It can also reward acquisition-driven EPS growth and repurchases even when accounting accretion precedes demonstrated economic returns; this is an incentive-risk judgment, not evidence of misconduct. **J.**

Nicolet has used capital primarily for acquisitions, organic banking growth, premises and systems, repurchases and dividends. It completed numerous bank acquisitions between 2012 and 2025, followed by MidWestOne in February 2026. **S.** [SEC, 2025 Form 10-K, “Business” and acquisition history, pp. 4–6](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm).

The MidWestOne acquisition involved:

- 6.641 million Nicolet shares issued.
- Approximately $1.031 billion of consideration.
- $6.045 billion of acquired assets and $5.485 billion of liabilities.
- $4.387 billion of acquired loans and $5.321 billion of deposits.
- $471 million of goodwill and $123 million of identifiable intangibles.

Purchase-price estimates remain subject to refinement during the measurement period. **S.** [SEC, 3Q26 Form 10-Q, business-combination note](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The Denver branch sale closed July 28, 2026 and transferred approximately $390 million of loans and $380 million of deposits for net cash of $26.056 million. No separately quantified sale gain was disclosed. **S.** [SEC, 3Q26 Form 10-Q, branch-sale note](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

Cash returned to shareholders was:

| Period | Repurchases | Dividends |
|---|---:|---:|
| 2021 | 62.583 | — |
| 2022 | 61.497 | — |
| 2023 | 1.521 | 11.119 |
| 2024 | 10.137 | 16.548 |
| 2025 | 76.561 | 18.659 |
| 9M26 | 102.662 | 22.169 |
| Total | **314.961** | **68.495** |

**S/D.** Derived from the annual and interim cash-flow and equity statements cited above.

The capital-allocation record is mixed rather than conclusively good or bad. Reported profitability and capital remain strong, but acquisitions have created $959.659 million of goodwill and intangibles, and the $471 million of new MidWestOne goodwill is too recent for a multi-year return assessment. The 2023 balance-sheet repositioning also crystallized a $37.723 million Treasury-securities loss. The economic return on the latest acquisition remains an open question. **J.**

### Governance, ownership and reporting

Nicolet has no dual-class voting structure. The 2026 proxy reported approximately:

- 7.2% beneficial ownership by directors and executive officers as a group.
- 1.3% for CEO Michael Daniels.
- 6.8% for BlackRock.

Some reported beneficial-ownership figures rely on Schedule 13G information dated before the proxy and, in the case of recently acquired holders, conversion assumptions. They are ownership snapshots, not current trading records. **S.** [SEC, 2026 proxy, “Security Ownership of Certain Beneficial Owners and Management”](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm).

The board states that all directors other than Robert Atwell and Michael Daniels are independent. Related-party items included approximately $131 million of loans to directors, executives and affiliates on terms represented as comparable to those available to unrelated borrowers. Atwell received consulting fees of approximately $812,000 in 2025 and $717,000 in 2024. Earlier related-party property transactions included a terminated lease and an approximately $11.5 million construction contract involving a director-related business. **S.** [SEC, 2026 proxy, director-independence and related-party-transactions sections](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm).

Forvis Mazars has served as auditor since 2021. The auditor issued an unqualified opinion on the 2025 statements and internal control over financial reporting. The filing disclosed no auditor disagreements. Audit and audit-related fees were approximately $0.842 million in 2025, with no tax or other fees. **S.** [SEC, 2025 Form 10-K, pp. 92–95, auditor reports and controls](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [SEC, 2026 proxy, Audit Committee matters](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000086/nic-20260324.htm).

### Litigation and regulation

The holding company is supervised by the Federal Reserve and Wisconsin Department of Financial Institutions; the bank is supervised by the OCC and is FDIC insured. Its size also subjects it to CFPB supervision, enhanced consumer-compliance obligations, capital and liquidity requirements, BSA/AML rules, privacy and cybersecurity requirements, CRA rules and the Durbin interchange cap. **S.** [SEC, 2025 Form 10-K, “Supervision and Regulation”](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm).

Management estimates the Durbin threshold will reduce annual interchange revenue by more than $5 million. Crossing $15 billion in assets also changed the regulatory-capital treatment of legacy trust-preferred securities and led to their redemption. **S.** [SEC, 2025 Form 10-K/shareholder letter, interchange discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [SEC, 3Q26 Form 10-Q, debt discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

Pending or recently changed rules include:

- The CFPB’s amended small-business lending rule extends principal compliance dates to January 1, 2028 and changes coverage and data requirements. Nicolet’s commercial lending makes applicability likely, but its precise covered-loan population is not disclosed. **S/J.** [CFPB, “Small business lending rulemaking,” Section 1071 compliance material](https://www.consumerfinance.gov/1071-rule/).
- The OCC and other agencies proposed replacement CRA rules in 2026. As of the valuation date, the proposal was not a final effective regime. **S.** [OCC Bulletin 2026-35, proposed CRA framework](https://occ.gov/news-issuances/bulletins/2026/bulletin-2026-35.html).
- The Federal Reserve proposed “payment accounts” for some legally eligible institutions. If finalized broadly, easier direct payment-system access could weaken banks’ payments-access advantage, but that effect remains contingent. **S/J.** [Federal Reserve, May 20, 2026 payment-account proposal](https://www.federalreserve.gov/newsevents/pressreleases/other20260520a.htm).

The company reports ordinary-course pending and threatened legal claims. Management believes no currently identified proceeding is likely to have a material adverse effect on the consolidated company, while acknowledging that individual proceedings could generate substantial liabilities or become material in a particular period. No reliable loss range is disclosed. **S/U.** [SEC, 3Q26 Form 10-Q, Note 9, pp. 25–26, commitments and contingencies](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

### Current company guidance

Management did not issue numerical revenue, margin, expense or credit guidance in the 3Q26 release. It reported completion of the principal MidWestOne systems conversion, Denver branch sale and wealth-system conversion, and described the fourth quarter as a “cleaner” period focused on customer, loan, credit and expense execution. This is qualitative direction, not a quantified forecast. **S.** [Nicolet Bankshares, “Third Quarter 2026 Financial Results,” management commentary](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm).

### Outside evidence and contrary leads

Outside evidence raises two issues that filings cannot yet quantify:

- Recent App Store and social-media reviews contain complaints about login, card, access and account-conversion problems, alongside customers reporting uneventful conversions and good branch service. These reports are self-selected anecdotes, not representative attrition evidence. [Apple App Store, Nicolet Bank Digital reviews](https://apps.apple.com/us/app/nicolet-bank-digital/id6504625826?platform=iphone&see-all=reviews); [Reddit, Iowa City discussion of the MidWestOne/Nicolet conversion](https://www.reddit.com/r/IowaCity/comments/1vmujfb/midwestone_nicolet_bank_merger_debacle/).
- Employee reviews describe both positive local culture and complaints about compensation or integration. Anonymous reviews are neither verified nor statistically representative. They are leads for evaluating employee retention and integration costs, not facts used in assumptions. [Glassdoor, Nicolet National Bank reviews](https://www.glassdoor.com/Reviews/Nicolet-National-Bank-Reviews-E644438.htm).

The filing itself corroborates that post-conversion customer and employee retention are genuine operating risks, but no disclosed attrition statistic currently confirms that outside complaints have caused a material financial effect. [Nicolet Bankshares, 3Q26 results, management discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm).

## Competitive-advantage assessment

The evidence supports three narrow or conditional advantages, not a broad franchise moat.

### Regulatory deposit access

An operating national-bank charter and FDIC insurance allow Nicolet to gather insured deposits and provide regulated payments and credit products that an unlicensed entrant cannot legally offer. The benefit is access to operating deposits that were materially cheaper than brokered funding in 3Q26. The barrier is the current charter, insurance, supervisory approvals, capital and compliance infrastructure. This is structural against nonbank entrants but does not distinguish Nicolet from incumbent banks and credit unions.

### Relationship switching costs

Business checking, treasury management, remote deposit capture, direct deposit, payment workflows, linked borrowing and wealth relationships impose time, data-transfer, retraining and operational costs when a customer changes banks. The demonstrated economic benefit is lower deposit cost relative to brokered funding.

The evidence does not quantify retention cohorts, pricing premiums or account-level attrition, and the recent system conversion may have temporarily reduced rather than strengthened captivity. This advantage is therefore outcome-dependent until organic deposit retention is demonstrated.

### Efficient scale in select local markets

Nicolet has meaningful branch and relationship density in several local markets, particularly northeastern Wisconsin. Fixed compliance, technology and branch costs can deter a new full-service entrant where a finite local revenue pool already supports established banks.

The barrier is local rather than statewide: statewide Wisconsin and Iowa shares remain low, and national banks, credit unions and digital competitors are already present. The advantage ends if digital distribution erodes local density, customer relationships leave with bankers, or acquisition integration weakens service.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 392.040 **S** | 487.033 **S** | 288.054 **S** | 591.019 **D** |
| Net income attributable to common | 150.686 **S** | 135.825 **S** | 110.362 **S** | 176.149 **D** |
| D&A/amortization/accretion, net | 14.988 **S** | 4.501 **S** | 10.981 **S** | 8.508 **D** |
| Net premises/equipment capex | 1.768 **S** | 10.987 **S** | 1.003 **S** | 11.752 **D** |
| Conventional working-capital investment | N/A **U** | N/A **U** | N/A **U** | N/A **U** |
| Stock-based compensation | 7.340 **S** | 12.989 **S** | 5.278 **S** | 15.051 **D** |
| New debt less repayments | (27.400) **S** | (141.106) **S** | (27.400) **S** | (141.106) **D** |

Sources: [SEC, 2025 Form 10-K, pp. 49–53](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm) and [SEC, 3Q26 Form 10-Q, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), retrieved 2026-11-11 at approximately 00:24 CST.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| National-bank charter and FDIC-insured deposit access | Regulatory and reimbursement standing | Access to insured operating deposits and regulated payment/credit products; 3Q26 core interest-bearing deposits cost 2.19% versus 4.15% for brokered deposits | Issued charter, FDIC insurance, regulatory approval, capital and compliance infrastructure; protects against unlicensed entrants, not incumbent banks | Charter or insurance loss, major rule change, price control, direct-payment access or substitution that removes the value of insured bank intermediation | **Structural, but narrow** |
| Embedded business and household banking relationships | Switching costs and lock-in | Retained transaction deposits and lower-cost funding; opportunities to retain linked lending, payments and wealth revenue | Time, retraining, payment-workflow, data-transfer and operational risk involved in moving treasury, deposit, loan and wealth relationships | Refinancing, banker departure, service or conversion failure, aggressive repricing, open-data/payment substitution, or evidenced attrition | **Outcome-dependent** |
| Density in select local markets | Efficient scale and entry deterrence | Lower customer-acquisition and service cost in dense local markets; greater local relationship access | Installed branches and bankers, sunk technology/compliance expense and finite local market revenue | Digital entry, consolidation, demographic change, customer migration, acquisition-integration failure or sustained local-share erosion | **Outcome-dependent and local** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| “Community bank” brand or local reputation | No measured price premium or representative customer preference was disclosed | Product merit; possible customer-retention evidence if later quantified |
| Broad loan, deposit, mortgage and wealth product set | Products are widely available from banks, credit unions and fintechs | Product merit and revenue diversification |
| Management experience, culture and acquisition capability | Capability claim without a demonstrated outcome rivals cannot match | Execution and integration risk |
| Current 4.19% NIM | Result mistaken for cause; includes 23 bp of purchase accretion | Baseline earnings and margin normalization |
| Low current charge-offs and nonperforming assets | Result mistaken for cause; may change over the credit cycle | Credit risk and normalized provision expense |
| Total assets, branch count or statewide deposit share | Size and share are results; only select local density has an identified barrier | Scale, cost structure and probability of local retention |
| Goodwill, acquisition pipeline and purchase marks | Accounting or contingent items; purchase accretion declines as acquired loans run off | Earnings normalization, integration and capital-allocation analysis |
| Liquidity, capital ratios and business-line breadth | Cushion or diversification that buys time but does not block competitors | Funding, solvency and downside resilience |
| Recurring fee revenue | Revenue characteristic, not a barrier by itself | Earnings stability |
| Third-party core and digital systems | Support rivals can buy from the same or comparable vendors | Operating cost, vendor and conversion risk |
| Large addressable market or unmet credit demand | Market opportunity attracts competitors | Industry growth and competitive intensity |
| Internal loan and CECL history | No evidence that the data creates a customer-facing product rivals cannot reproduce | Credit underwriting and risk control |
| Employee and lender relationships in general | Capability claim until retention, pricing or customer-migration evidence demonstrates captivity | Organic growth and key-person risk |
| Recent acquisition scale | Head start only; scale has not yet demonstrated lower durable unit cost | Integration, expense and capital-allocation analysis |
| Wealth, mortgage and crop-insurance ancillary services | Product merit and diversification; competing banks and specialists offer substitutes | Fee-revenue growth and cyclicality |
| Customer deposits classified as “core” | Classification is a result; insured-cash-sweep balances were reclassified and no retention cohort is disclosed | Funding-cost and deposit-retention analysis |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much MidWestOne customer and deposit attrition occurred after conversion? | Management disclosed completed conversion and emphasized retention; outside reviews contain mixed conversion anecdotes. 3Q26 release and [10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm) | Same-market organic account, household, deposit and loan balances; attrition cohorts; pricing needed to retain deposits |
| What is sustainable NIM excluding purchase accounting? | 3Q26 NIM was 4.19%, with 23 bp from accretion; 9M26 loan accretion was 20.762 versus 4.324 in 9M25. [3Q26 results](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm) | Remaining discount-accretion schedule, deposit betas, fixed/floating loan repricing and post-conversion funding mix |
| How will acquired credit perform through a full cycle? | NPA/assets was 0.52%, problem loans approximately 2%, and acquired PCD loans carry purchase accounting. [3Q26 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm) | Acquired-loan migration, criticized/classified balances, charge-offs and provision development over several periods |
| What is the post-integration expense run rate? | TTM merger expense was 54.633; management offered only qualitative “cleaner fourth quarter” language. [3Q26 results](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm) | 2027 quarterly compensation, occupancy, data-processing, FTE and efficiency-ratio disclosures after merger costs cease |
| Did the MidWestOne acquisition earn an adequate return on issued shares and goodwill? | Consideration was 1.031 billion, including 6.641 million shares; it created 471 million of goodwill and 123 million of identifiable intangibles. [3Q26 10-Q, acquisition note](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm) | Multi-year incremental earnings, tangible-capital generation, retained deposits, realized cost savings and any impairment |
| What are the actual Durbin and scale-related compliance costs? | Management estimated more than 5 million of annual interchange reduction; the company is now above major regulatory thresholds. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm) | Separate interchange, regulatory headcount, technology and compliance-cost disclosure after full implementation |
| How durable are deposits labeled “core”? | Core interest-bearing deposits cost 2.19% versus 4.15% for brokered deposits, but insured-cash-sweep balances were reclassified into core. [3Q26 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm) | Reciprocal-deposit amount, account tenure, household concentration, runoff by acquisition cohort and rate paid by cohort |
| Will the remaining subordinated debt be redeemed, and what capital replaces it? | Management intended to redeem 92.750 of notes; 9M26 already included 141.106 of net debt repayment and 102.662 of repurchases. [3Q26 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm) | Redemption notice, 4Q26 balance sheet, regulatory-capital ratios and updated repurchase activity |
| What are pure D&A and gross maintenance capex? | Interim statements combine depreciation, amortization and purchase accretion and disclose premises/equipment investment net of proceeds. [3Q26 10-Q, p. 7](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm) | 2026 annual cash-flow footnotes and the new expense-disaggregation disclosure |
| How will pending small-business, CRA and payment-account rules affect NIC specifically? | Relevant rules are amended or proposed, but NIC has not quantified covered loans, compliance expense or competitive impact. [CFPB 1071](https://www.consumerfinance.gov/1071-rule/), [OCC Bulletin 2026-35](https://occ.gov/news-issuances/bulletins/2026/bulletin-2026-35.html), [Federal Reserve payment-account proposal](https://www.federalreserve.gov/newsevents/pressreleases/other20260520a.htm) | Final rules, implementation dates and company-specific covered-volume, staffing and revenue disclosures |