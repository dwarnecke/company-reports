# JPMorgan Chase & Co. (NYSE: JPM) — Research stage

All dollar figures are USD millions unless otherwise stated.  
**[F]** = sourced fact; **[D]** = derived amount; **[J]** = judgment.  
All cited material was retrieved on **November 9, 2026 at approximately 3:52 p.m. CST**.

## Scope and source basis

I reviewed JPMorgan Chase’s five latest filed annual reports—2021 through 2025—and its latest interim filing for the nine months ended September 30, 2026:

- [JPMorgan Chase, 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm), cover; Consolidated Results pp. 92–96; capital pp. 50–57; Notes 16, 18, 20 and 24.
- [JPMorgan Chase, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm), Business and MD&A; financial statements pp. 165–169; Notes 15, 16, 20 and 29.
- [JPMorgan Chase, 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961725000270/jpm-20241231.htm), Consolidated Results, segment tables and significant items.
- [JPMorgan Chase, 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961724000225/jpm-20231231.htm), Consolidated Results, First Republic disclosures and segment tables.
- [JPMorgan Chase, 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm), Consolidated Results and segment reporting, particularly p. 63.
- [JPMorgan Chase, 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961722000272/jpm-20211231.htm), Consolidated Results, provision and segment disclosures.
- The comparative nine-month figures were rechecked against [JPMorgan Chase, 2025 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/19617/000162828025048859/jpm-20250930.htm), financial statements and cash-flow statement.

A reproducible PowerShell calculation is in `01-research-baseline.ps1`. It uses `[decimal]` arithmetic and prints the TTM bridge, historical ratios, share count and capital-headroom checks.

## Security and valuation date

The security is **JPMorgan Chase & Co. common stock**, par value $1 per share, listed on the **New York Stock Exchange under JPM**. The issuer is a Delaware corporation. JPM has no separately traded superior-voting common class; the valuation therefore attaches to the common stock identified by JPM. [F] [2026 Q3 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

The shell returned **November 9, 2026** in the America/Chicago time zone. That is the valuation date. [F]

## Principal findings

JPM is economically a collection of regulated deposit-taking, lending, payments, market-making, investment-banking, custody and asset-management businesses. Ordinary industrial-company cash-flow definitions do not map cleanly onto it: loans, securities, trading inventory, deposits, repos and regulatory liquidity are operating assets and inputs, not merely working capital or surplus cash.

The policy-prescribed mechanical owner-cash-flow bridge produces **negative $70.743 billion TTM**. [D] That number is arithmetically reproducible but is not an economic measure of JPM’s distributable earning power: the $175.139 billion working-capital proxy includes normal trading and intermediation flows, while the bridge counts long-term debt but omits deposits and repos that fund those assets. It should not be used unadjusted in a later valuation.

The strongest evidenced competitive advantages are:

1. A structural funding advantage from the regulated deposit franchise.
2. Switching costs in integrated corporate payments, treasury, custody and prime-brokerage workflows.
3. Efficient scale in global market making, custody, clearing and compliance-heavy wholesale finance.
4. The regulatory permissions and infrastructure needed to operate those businesses.

JPM’s size, market share, broad product range, reported returns, brand claims and technology budget are not separate moats. They are results, cushions or capabilities unless connected to one of the barriers above.

The major unresolved matters for later work are the normalized economics of deposits after the rate cycle, the Apple Card portfolio’s eventual economics, final capital-rule requirements, returns on the sharp expense increase, succession after Jamie Dimon, and whether service or account-access controversies damage the deposit franchise.

# Baseline inputs

## Trailing twelve months

The TTM period is the year ended September 30, 2026, calculated as fiscal 2025 plus 9M 2026 less 9M 2025.

| Line | FY 2025 [F] | 9M 2026 [F] | 9M 2025 [F] | TTM calculation | TTM [D] |
|---|---:|---:|---:|---|---:|
| Total net revenue | 182,447 | 157,355 | 136,649 | 182,447 + 157,355 − 136,649 | **203,153** |
| Net income | 57,048 | 52,954 | 44,023 | 57,048 + 52,954 − 44,023 | **65,979** |
| Net income attributable to common | 55,681 | 51,837 | 42,991 | 55,681 + 51,837 − 42,991 | **64,527** |
| D&A | 8,821 | 7,584 | 6,509 | 8,821 + 7,584 − 6,509 | **9,896** |
| Fixed-asset investment proxy | 10,132 | 7,562.5 | 7,388 | 10,132 + 7,562.5 − 7,388 | **10,306.5** |
| Operating working-capital investment proxy | 244,341 | 271,541 | 340,743 | 244,341 + 271,541 − 340,743 | **175,139** |
| Long-term net borrowing | 12,661 | 34,021 | 6,402 | 12,661 + 34,021 − 6,402 | **40,280** |

Sources: [2025 Form 10-K, consolidated statements pp. 165–169](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [2026 Q3 Form 10-Q, financial statements pp. 92–96](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [2025 Q3 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/19617/000162828025048859/jpm-20250930.htm).

### Capex limitation and derivation

JPM does not disclose a clean consolidated cash-capex line. I therefore use this fixed-asset investment proxy:

> Change in net premises and equipment + total D&A − auto-lease depreciation − finite-lived intangible amortization.

The components are from the balance sheet and Notes 15–16 of the annual and interim filings. The 2026 interim calculation uses JPM’s 2025 year-end estimate of $266 million of 2026 finite-lived intangible amortization, prorated nine-twelfths. [D/J]

This proxy is imperfect because premises and equipment includes lease-related balances and can be affected by disposals, acquisitions and currency changes. It is not a sourced cash-capex amount or a defensible upper or lower bound.

### Working-capital definition

For a bank, the usual receivables-plus-inventory-less-payables definition is inapplicable. The reported proxy includes:

- Loans originated or purchased for sale, net of sale proceeds.
- Changes in trading assets.
- Securities borrowed.
- Receivables and other operating assets.
- Trading liabilities and accounts payable funding.

It excludes deposits, repos and debt so that those are not simultaneously counted as operating working capital and net borrowing. [J] The detailed inputs are taken from the consolidated cash-flow statements.

The proxy is extremely volatile:

- 2021: cash release of $24,450.
- 2022: cash release of $51,228.
- 2023: investment of $54,983.
- 2024: investment of $121,155.
- 2025: investment of $244,341. [D]

The volatility reflects ordinary intermediation and trading activity more than a conventional reinvestment requirement.

### Mechanical owner cash flow

The required bridge gives:

\[
64,527+9,896-10,306.5-175,139+40,280
=\mathbf{-70,742.5}
\]

[D]

SBC is already expensed in common net income and is not added back. The result is retained as the mechanically compliant baseline, but the later model should use a bank-specific distributable-earnings or excess-capital framework rather than treating this number as economic free cash flow.

## Five-year financial history

| Fiscal year | Revenue [F] | Common NI [F] | Common NI margin [D] | D&A [F] | D&A/revenue [D] | Capex proxy [D] | Capex/revenue [D] | WC investment/revenue [D] | SBC [F] | SBC/revenue [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 121,649 | 46,503 | 38.23% | 7,932 | 6.52% | 4,513* | 3.71% | (20.10%) | 2,929 | 2.41% |
| 2022 | 128,695 | 35,892 | 27.89% | 7,051 | 5.48% | 5,095 | 3.96% | (39.81%) | 2,794 | 2.17% |
| 2023 | 158,104 | 47,760 | 30.21% | 7,512 | 4.75% | 7,842 | 4.96% | 34.78% | 3,117 | 1.97% |
| 2024 | 177,556 | 56,868 | 32.03% | 7,938 | 4.47% | 7,980 | 4.49% | 68.23% | 3,504 | 1.97% |
| 2025 | 182,447 | 55,681 | 30.52% | 8,821 | 4.83% | 10,132 | 5.55% | 133.92% | 3,614 | 1.98% |

\*The 2021 capex proxy is overstated by the unknown amount of finite-lived intangible amortization, which the filing did not isolate sufficiently for this calculation.

The margins and ratios are derived from each year’s annual report. A bank operating margin is not economically comparable with an industrial-company operating margin; common-net-income margin is presented only as a consistent historical relationship.

## Segment history and current structure

JPM reorganized reporting by combining the former Corporate & Investment Bank and Commercial Banking businesses into the current CIB. Consequently, no fully comparable five-year current-structure series is filed. Capex, D&A, working capital and SBC are also not disclosed by operating segment. [F]

### Historical managed revenue

| Segment | 2021 | 2022 | 2023 | 2024 | 2025 |
|---|---:|---:|---:|---:|---:|
| Consumer & Community Banking | 50,073 | 55,017 | 70,148 | 71,507 | 76,029 |
| Legacy CIB | 51,749 | 47,899 | — | — | — |
| Legacy Commercial Banking | 10,008 | 11,533 | — | — | — |
| Current CIB | — | — | 64,353 | 70,114 | 78,454 |
| Asset & Wealth Management | 16,957 | 17,748 | 19,827 | 21,578 | 24,073 |
| Corporate | (3,483) | 80 | 8,038 | 17,394 | 7,025 |

[F] Sources: [2022 Form 10-K, segment table p. 63](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm); [2025 Form 10-K, business-segment results](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). Managed revenue differs from GAAP revenue because of fully taxable-equivalent adjustments.

### Current-structure returns

| Segment | 2023 NI | 2023 ROE | 2024 NI | 2024 ROE | 2025 NI | 2025 ROE |
|---|---:|---:|---:|---:|---:|---:|
| CCB | 21,232 | 38% | 17,603 | 32% | 18,245 | 32% |
| CIB | 20,272 | 14% | 24,846 | 18% | 27,761 | 18% |
| AWM | 5,227 | 31% | 5,421 | 34% | 6,522 | 40% |
| Corporate | 2,821 | n.m. | 10,601 | n.m. | 4,520 | n.m. |

[F] Source: [2025 Form 10-K, segment results and allocated-capital tables](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). Segment ROE depends on management’s capital-allocation methodology and is not a direct cash return on identifiable assets.

### Current company guidance

JPM’s October 2026 guidance was:

- 2026 total net interest income of approximately **$106.2 billion**.
- 2026 NII excluding Markets of approximately **$97.2 billion**.
- 2026 adjusted expense of approximately **$108.6 billion**.
- Card net charge-off rate of approximately **3.2%**.
- Preliminary 2027 central-case NII excluding Markets of approximately **$107 billion**. [F]

These are management estimates, not research-stage assumptions. Source: [JPMorgan Chase, Q3 2026 earnings presentation, slide 8](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/2b5b9a7e-a968-4985-94ad-5fa949a08d1c.pdf).

## Non-recurring and separately identifiable items

No normalization is applied at this stage. The table identifies items for the later model.

| Period | Item | Pretax amount unless stated | Reported line / location | Classification |
|---|---|---:|---|---|
| TTM | Visa-related gain in Q2 2026 | 4,600 | Other income, principally Corporate | [F] One-time gain |
| TTM | Other equity-investment gains in Q2 2026 | 1,026 | 763 Corporate; 263 CIB | [F] Separately identified gains |
| TTM | Investment-securities losses | 1,061 loss | Securities gains/(losses) | [D] FY25 loss 58 + 9M26 loss 989 − 9M25 loss 14 |
| 2025 | Apple Card forward-commitment provision | 2,200 | Provision for credit losses | [F] Portfolio-acquisition-related |
| 2025 | Discrete income-tax benefit | 774 after tax | Income tax expense | [F] Non-recurring tax item |
| 2025 | First Republic legal-settlement gain | 588 | Other income | [F] Non-recurring |
| 2025 | FDIC special-assessment accrual release | 763 | Noninterest expense | [F] Reversal of earlier charge |
| 2024 | Visa share-exchange gain | 7,990 | Other income | [F] Non-recurring |
| 2024 | Contribution of Visa shares to the JPMorgan Chase Foundation | 1,000 | Noninterest expense | [F] Non-recurring |
| 2024 | Investment-securities losses | 1,020 loss | Securities gains/(losses) | [F] Realized balance-sheet action |
| 2024 | Additional FDIC special assessment | 725 | Noninterest expense | [F] Regulatory assessment |
| 2023 | First Republic bargain-purchase gain | 2,775 | Other income | [F] Acquisition gain |
| 2023 | FDIC special assessment | 2,900 | Noninterest expense | [F] Regulatory assessment |
| 2023 | First Republic acquisition/integration expense | 1,060 | Noninterest expense | [F] Acquisition-related |
| 2023 | Investment-securities losses | 3,180 loss | Securities gains/(losses) | [F] Realized balance-sheet action |
| 2022 | Investment-securities losses | 2,380 loss | Securities gains/(losses) | [F] Realized balance-sheet action |
| 2022 | Net reserve build, including macroeconomic and Russia effects | 902 | Provision for credit losses | [F] Components not sufficiently isolated |
| 2021 | Credit-reserve release | 9,256 benefit | Provision for credit losses | [F] Cycle-related reserve release |
| 2021 | Foundation contribution | 550 | Noninterest expense | [F] Separately identified contribution |
| 2021 | Investment-securities losses | 345 loss | Securities gains/(losses) | [F] Realized balance-sheet action |

Sources: the “significant items,” Corporate and provision discussions in the respective [2021](https://www.sec.gov/Archives/edgar/data/19617/000001961722000272/jpm-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/19617/000001961724000225/jpm-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/19617/000001961725000270/jpm-20241231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) annual reports; [2026 Q3 Form 10-Q, Consolidated Results and segment discussions](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

Some securities losses may reflect recurring balance-sheet management rather than exceptional economic losses. That classification must be addressed explicitly during normalization.

## Balance sheet, capital and excess assets

### September 30, 2026 balance sheet

| Item | Amount [F] |
|---|---:|
| Cash and due from banks | 21,259 |
| Deposits with banks | 305,012 |
| Investment securities | 821,755 |
| Trading assets | 1,093,352 |
| Gross loans | 1,584,641 |
| Total assets | 5,091,545 |
| Deposits | 2,780,793 |
| Repos and securities loaned | 703,392 |
| Other short-term borrowings | 71,339 |
| Trading liabilities | 297,911 |
| Beneficial interests issued by consolidated VIEs | 28,228 |
| Long-term debt | 460,160 |
| Stockholders’ equity | 372,368 |

Source: [2026 Q3 Form 10-Q, consolidated balance sheet p. 94](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

JPM reported approximately **$1.522 trillion of pledged assets**, and approximately **$1.5 trillion of available liquidity sources**, comprising $947 billion of HQLA plus $563 billion of unencumbered marketable securities. [F] Source: [2026 Q3 Form 10-Q, liquidity discussion and Note 24](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

### Regulatory capital

At September 30, 2026:

- CET1 capital: **$304,146**.
- Standardized risk-weighted assets: **$2,177,516**.
- CET1 ratio: **14.0%**.
- Applicable CET1 requirement: **11.5%**.
- Supplementary leverage ratio: **5.5%**, versus a **4.3%** requirement. [F]

The bare arithmetic headroom over the 11.5% CET1 requirement is:

\[
304,146-(2,177,516\times 11.5\%)=\mathbf{53,731.7}
\]

[D]

Using a judgmental 13.0% operating minimum gives:

\[
304,146-(2,177,516\times 13.0\%)=\mathbf{21,068.9}
\]

[D/J]

Neither amount is classified as a separately valued excess asset. JPM must hold buffers above legal minima to absorb market, credit, operational and regulatory volatility, and its liquidity portfolio supports deposits and trading liabilities. The minimum operating cash/investment balance is therefore the entire reported balance for research-stage valuation purposes, making separately valued excess cash and investments **zero**. [J]

The Federal Reserve’s 2026 stress test showed JPM’s CET1 ratio falling from 14.6% to a 12.6% stressed minimum, with $118.6 billion of stressed pre-provision net revenue and $95.0 billion of provisions. [F] [Federal Reserve, 2026 DFAST Results, Table A.17 p. 44](https://www.federalreserve.gov/publications/files/2026-dfast-results-20260624.pdf).

### Debt and maturities

At December 31, 2025, long-term debt was $435,206, with contractual maturities:

| Maturity | Amount [F] |
|---|---:|
| 2026 | 42,589 |
| 2027 | approximately 55,800 |
| 2028 | approximately 105,400 |
| 2029 | approximately 31,400 |
| 2030 | approximately 39,800 |
| After 2030 | 160,299 |
| Total | 435,206 |

Approximately $320.4 billion could be called earlier, approximately $70 billion was secured, and the modified-average interest rate was 4.75%. [F] Source: [2025 Form 10-K, Note 20, long-term debt and maturity table](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm).

Long-term debt rose to $460,160 by September 30, 2026. [F] Deposits, repos and trading liabilities are not included in “debt” above, but they are indispensable operating funding and must be accounted for in any bank valuation.

## Shares

At September 30, 2026, JPM had **2,655.609509 million** common shares outstanding. [F] The Q3 2026 diluted weighted-average calculation added **4.4 million** shares for dilutive instruments. [F]

The best-supported valuation-date diluted share count is therefore:

\[
2,655.609509+4.4=\mathbf{2,660.009509\ million}
\]

[D/J]

The period-end count is more current than the Q3 weighted-average diluted count of 2,683.0 million, while adding the latest-quarter dilutive impact recognizes outstanding awards. Source: [2026 Q3 Form 10-Q, cover and EPS note](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

# Company investigation

## Business model

### Consumer & Community Banking

CCB provides consumer deposits, investments, payments, mortgages, card, auto lending and small-business banking.

Revenue is generated from:

- Net interest spread on deposits, loans and leases.
- Card interchange and annual fees, net of rewards and partner payments.
- Mortgage origination and servicing.
- Deposit, investment and transaction fees.
- Auto-lease income.

Retail deposits and cards are generally open-ended customer relationships, not contracted recurring revenue. Customer retention depends on primary-account status, payments integration, service, rewards and switching inconvenience rather than a fixed renewal term.

Principal owner-earnings drivers are deposit balances and mix, deposit pricing or “beta,” card spending and balances, charge-offs, rewards and partner payments, branch/digital expense, and required credit and regulatory capital.

### Corporate & Investment Bank

CIB provides investment banking, markets, securities services, wholesale payments, commercial banking and lending.

Revenue is generated from:

- Advisory and debt/equity underwriting fees.
- Lending spreads and commitment fees.
- Market-making spreads and financing income.
- Treasury-service, cash-management and payment fees.
- Custody, administration and transaction fees.

Individual mandates can be episodic, but treasury, custody, clearing and collateral workflows can persist because replacing a bank requires integration, KYC, risk approval, testing and data migration.

Principal drivers are investment-banking wallet and issuance activity, client trading volumes and volatility, corporate deposit balances, lending spreads and credit losses, assets under custody, payment flows, compensation, market-risk capital and RWA.

### Asset & Wealth Management

AWM serves institutions, high-net-worth clients and retail investors. It earns management and performance fees on AUM, brokerage and transaction fees, and spreads and fees on loans and deposits.

Principal drivers are market levels, net inflows, fee rates and mix, advisor productivity, deposit and lending balances, and retention.

### Corporate

Corporate manages liquidity, funding, capital, centrally held investment securities, residual expenses and certain strategic investments. Its results can be dominated by interest-rate positioning and non-recurring gains or charges.

## Unit economics and returns

The filings do not disclose customer-acquisition cost, lifetime value, per-branch capital or contract-level contribution margins. Therefore no unsupported customer-level ROIC is reported.

Useful disclosed proxies for Q3 2026 include:

| Business | Operating measure | Amount [F] | Economic meaning |
|---|---|---:|---|
| CCB | Average deposits | $1.079T | Low-duration operating funding |
| CCB | Deposit margin | 2.78% | Spread generated on deposit franchise |
| Card | Net revenue rate | 10.76% | Revenue per average loan balance |
| Card | Net yield | 10.67% | Interest yield after funding effects |
| Card | Net charge-off rate | 2.91% | Realized credit cost |
| Card | Purchase sales | $376B | Quarterly payment volume |
| CCB | ROE | 36% | Return on management-allocated capital |
| CIB | Quarterly revenue | $22.734B | Scale of wholesale franchise |
| CIB | ROE | 18% | Return on allocated capital |
| CIB | Assets under custody | $44.107T | Installed custody position; not itself a moat |
| AWM | AUM | $5.2T | Fee base; not itself a moat |
| AWM | Pretax margin | 36% | Operating-profit conversion |
| AWM | ROE | 45% | Return on allocated capital |

JPM also reported 5,164 branches, 77.960 million active digital customers and 64.919 million active mobile customers. [F] These are scale results, not proof of a barrier.

Source: [2026 Q3 Form 10-Q, segment tables](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) and [Q3 2026 earnings presentation](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/2b5b9a7e-a968-4985-94ad-5fa949a08d1c.pdf).

## Industry structure and competitors

JPM competes across several overlapping industries:

- Consumer and small-business deposits and lending: Bank of America, Wells Fargo, Citigroup, Capital One, U.S. Bancorp, regional banks, credit unions, broker cash products and fintechs.
- Wholesale banking and markets: Bank of America, Citigroup, Goldman Sachs, Morgan Stanley, Barclays, European and Asian universal banks, exchanges, electronic market makers and private-credit funds.
- Asset and wealth management: BlackRock, Morgan Stanley, Bank of America, Goldman Sachs, private banks, passive platforms and independent advisers.
- Payments: other banks, Visa/Mastercard ecosystem participants, merchant acquirers, fintech wallets, stablecoin systems and real-time-payment platforms.

At June 30, 2026, JPMorgan Chase Bank reported approximately $4.091 trillion of assets and $2.227 trillion of domestic deposits, compared with Bank of America at $2.655 trillion/$1.983 trillion, Wells Fargo at $1.908 trillion/$1.554 trillion and Citibank at $1.976 trillion/$897 billion. [F] Source: [FDIC BankFind Suite, institution financial reports, June 30, 2026](https://banks.data.fdic.gov/bankfind-suite/financialreporting).

JPM reported an 11.1% U.S. retail-deposit share and a top-three position in 48 of its 125 principal markets at year-end 2025. [F] [2025 Form 10-K, CCB business description](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm).

The OCC reported that the four largest commercial banks held 85.1% of U.S. bank derivative notional at Q4 2025. [F] [OCC, Quarterly Report on Bank Trading and Derivatives Activities, Q4 2025](https://www.occ.treas.gov/topics/supervision-and-examination/capital-markets/financial-markets/derivatives/derivatives-quarterly-report.html). That concentration supports an efficient-scale barrier in dealer infrastructure, but also raises regulatory and counterparty-concentration risk.

For comparison, the FDIC-insured banking industry generated a 1.26% return on assets and 3.31% net interest margin in Q1 2026, while JPM’s nine-month 2026 ROA was 1.44%. [F] [FDIC, Quarterly Banking Profile, Q1 2026](https://www.fdic.gov/quarterly-banking-profile).

Entry into insured banking is constrained by charters, capital, liquidity, examination and compliance costs. Those barriers do not prevent substitution by money-market funds, broker cash products, fintech interfaces, private credit, passive asset management, stablecoins or non-bank payment systems.

## Customers, contracts and suppliers

JPM does not disclose a single material customer concentration and states that its credit exposure is diversified by industry, geography and product. [F] [2025 Form 10-K, credit concentration disclosures](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm).

Customer bargaining power varies:

- Retail customers have little individual negotiating power but can move deposits or cards readily when rates, rewards or service disappoint.
- Large corporate and institutional clients negotiate pricing, maintain multiple banks and can unbundle services.
- Integrated payments, custody, collateral and data connections raise switching effort but do not make customers contractually captive.

Depositors are JPM’s largest funding suppliers. Their aggregate pricing and willingness to remain are therefore central to economics. Wholesale and uninsured deposits are generally more rate-sensitive than operational retail balances.

Other important suppliers and counterparties include card networks, clearinghouses, exchanges, data providers, cloud and telecommunications vendors, card affinity partners and payment processors. JPM identifies operational and third-party concentration as material risks, but does not quantify dependence on a single technology or network vendor. [F] [2025 Form 10-K, operational and third-party risk factors](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm).

The proposed Apple Card transaction creates a notable future partner and portfolio exposure. JPM recorded a $2.2 billion forward-commitment provision against an expected approximately $104 billion exposure, including roughly $23 billion already drawn, with closing expected over an approximately 24-month period. [F] The provision demonstrates material credit and execution exposure; the portfolio’s purchase economics and customer behavior remain unobservable.

## Management and capital allocation

Jamie Dimon, age 70, has been CEO since 2005 and chair since 2006. On June 24, 2026, JPM named Doug Petno and Troy Rohrbaugh co-presidents; Petno leads CIB and Rohrbaugh leads CCB. Jennifer Piepszak is COO, Mary Erdoes leads AWM and Jeremy Barnum is CFO. [F] [JPMorgan Chase, “Names Doug Petno and Troy Rohrbaugh Co-Presidents,” June 24, 2026](https://www.jpmorganchase.com/newsroom/press-releases/2026/jpmc-names-doug-petno-and-troy-rohrbaugh-co-presidents-of-the-company); [SEC Form 8-K, June 24, 2026](https://www.sec.gov/Archives/edgar/data/19617/000001961726000241/jpm-20260624.htm).

Retention awards were $30 million each for Petno and Rohrbaugh and $20 million each for Erdoes and Piepszak. [F] This supports management continuity but does not disclose the CEO succession timetable.

Dimon’s 2025 compensation was $43 million: $1.5 million salary, $5 million cash incentive and $36.5 million of performance share units. [F] PSU vesting incorporates ROTCE and relative performance, and awards are subject to risk and clawback provisions. [JPMorgan Chase, 2026 proxy statement, executive compensation tables](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm).

### Use of capital

| Period | Common buybacks | Common dividends | Long-term net borrowing |
|---|---:|---:|---:|
| 2023 | 9,824 | 13,463 | 10,537 |
| 2024 | 18,830 | 14,783 | 13,310 |
| 2025 | 31,591 | 16,625 | 12,661 |
| 9M 2026 | 16,222 | 13,038 | 34,021 |

[F/D] Sources: annual and interim cash-flow statements.

JPM authorized a new $50 billion repurchase program in 2026, but Q3 repurchases were only $1.057 billion and purchases were paused during August and September. [F] This illustrates management’s practice of varying repurchases with capital needs rather than mechanically exhausting authorizations.

Other major deployments include the 2023 First Republic acquisition, including approximately $10.6 billion paid to the FDIC and a $50 billion note, and the pending Apple portfolio commitment. Management’s stated greater-than-20% expected return on the First Republic transaction is a company estimate, not a verified realized return.

Tangible book value per share increased from $86.08 in 2023 to $107.56 in 2025 and $112.64 at September 2026. ROTCE was 21% in 2023, 22% in 2024, 20% in 2025 and 20% in Q3 2026. [F] These measures document the record but do not, by themselves, establish a moat.

## Governance and ownership

JPM combines the chair and CEO roles. Stephen Burke serves as lead independent director, and the board’s principal committees are composed of independent directors. [F] [2026 proxy statement, board leadership and committee sections](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm).

At December 31, 2025:

- Vanguard beneficially owned approximately 9.86%.
- BlackRock owned approximately 7.15%.
- Dimon beneficially owned approximately 6.267 million shares and related units, less than 1%.
- Directors and executive officers as a group owned approximately 8.573 million shares, less than 1%. [F]

There is no controlling shareholder or superior-voting class.

The related-party note describes transactions conducted in the ordinary course; I found no disclosed related-party transaction that was material to consolidated economics. [F]

PwC issued an unqualified opinion on the financial statements and internal control over financial reporting. The audit identified the wholesale and card-loan allowance and certain Level 3 valuations as critical audit matters. JPM reported effective disclosure controls and no material 2026 change in internal control. [F] [2025 Form 10-K, auditor’s report and critical audit matters](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [2026 Q3 Form 10-Q, Controls and Procedures](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

## Litigation and regulation

At September 30, 2026, JPM estimated reasonably possible legal losses above existing reserves at **zero to $1.3 billion**. [F] [2026 Q3 Form 10-Q, Note 24, pp. 183–185](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

Material disclosed proceedings and exposures include:

- Amrapali litigation, including a $31.5 million judgment under appeal.
- Cash-sweep litigation and class-certification questions.
- Fair-access and alleged “debanking” investigations and litigation.
- Foreign-exchange matters.
- Payment-card interchange litigation and settlement proceedings.
- LIBOR and EURIBOR-related appeals.
- Russian court judgments, including a $439 million judgment, with aggregate Russian judgments exceeding JPM’s Russian assets.
- Claims concerning safeguarding and treatment of client assets. [F]

These are not all probable losses. The $1.3 billion disclosure is the company’s aggregate upper estimate of reasonably possible additional loss where estimable.

Relevant rules and pending changes include:

- JPM’s 2026 CET1 requirement is 11.5%. [F] [Federal Reserve, Large Bank Capital Requirements, June 24, 2026, Table 1](https://www.federalreserve.gov/publications/files/large-bank-capital-requirements-20260624.pdf).
- The enhanced supplementary leverage ratio final rule is effective from April 1, 2026; JPM’s applicable requirement is 4.3%. [F]
- The agencies’ March 19, 2026 capital proposal would revise Basel and GSIB rules and use a single capital stack. It remains a proposal. JPM estimates that the combined proposals would raise its required CET1 by roughly four percentage points relative to the future current framework; that is a company estimate, not a final regulatory requirement. [Federal Reserve, “Agencies request comment on proposal to modify capital requirements,” March 19, 2026](https://www.federalreserve.gov/newsevents/pressreleases/bcreg20260319a.htm).
- The CFPB’s personal-financial-data-rights rule remains subject to reconsideration and stayed compliance dates following the October 29, 2025 order. [F] [CFPB, Personal Financial Data Rights compliance page](https://www.consumerfinance.gov/compliance/compliance-resources/other-applicable-requirements/personal-financial-data-rights/).
- Central clearing deadlines for eligible Treasury cash transactions and repos are December 31, 2026 and June 30, 2027. [F] [SEC, Treasury Clearing Implementation](https://www.sec.gov/featured-topics/treasury-clearing-implementation).

On October 14, 2026, the OCC reported that a review of nine large banks, including JPMorgan Chase, found policies during 2020–September 2025 that could restrict access to financial services. [F] [OCC, “OCC Releases Findings from Review of Large Bank Account Access Practices,” October 14, 2026](https://www.occ.treas.gov/news-issuances/news-releases/2026/nr-occ-2026-90.html). The report confirms an industry-wide policy issue but does not quantify JPM-specific customer loss or financial damage.

## Outside views checked

Outside material was used to identify questions, not to choose assumptions:

- Glassdoor’s current aggregate for JPMorgan Chase was approximately 3.9/5 across about 36,477 reviews, with lower scores for work-life balance and senior management. [F as displayed; unverified employee submissions] [Glassdoor, JPMorgan Chase reviews](https://www.glassdoor.com/Reviews/JPMorganChase-Reviews-E5224839.htm). Complaints about bureaucracy and hours are non-representative leads, not facts about company-wide productivity.
- Social-media complaints describe account freezes, fraud controls and abrupt closures. These anecdotes are unverified and not a statistical sample. The primary OCC review makes account-access policy a legitimate investigation topic but does not validate individual stories.
- The CFPB expressly warns that its complaint database is not a statistical sample of consumer experience. [F] [CFPB, Consumer Complaint Database methodology](https://www.consumerfinance.gov/data-research/consumer-complaints/).
- Trade-press and analyst discussion questioned the return on JPM’s roughly $9 billion year-over-year expense increase. That concern is an outside judgment; the verifiable facts are management’s $108.6 billion adjusted-expense guidance and the disclosed investment areas. [Axios, “JPMorgan’s spending spree tests Wall Street,” January 14, 2026](https://www.axios.com/2026/01/14/jpmorgan-jamie-dimon-spending-wall-street).

No outside rating, price target, consensus estimate or market quote enters this research.

# Competitive advantages

## Durability and erosion

The principal erosion channels are deposit substitution and higher deposit beta; standardized APIs and open banking; mandatory interoperability; fintech or stablecoin payment substitution; cyber or operational failures; regulation and capital surcharges; customer-service or account-access damage; and technology that lowers the fixed cost of wholesale-market infrastructure.

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Total net revenue [F/D] | 182,447 | 157,355 | 136,649 | **203,153** |
| Net income [F/D] | 57,048 | 52,954 | 44,023 | **65,979** |
| Common net income [F/D] | 55,681 | 51,837 | 42,991 | **64,527** |
| D&A [F/D] | 8,821 | 7,584 | 6,509 | **9,896** |
| Fixed-asset investment proxy [D/J] | 10,132 | 7,562.5 | 7,388 | **10,306.5** |
| Operating working-capital investment proxy [D/J] | 244,341 | 271,541 | 340,743 | **175,139** |
| Long-term net borrowing [D] | 12,661 | 34,021 | 6,402 | **40,280** |
| Mechanical owner cash flow [D/J] | — | — | — | **(70,742.5)** |

Source for the three filing columns: [2025 Form 10-K, financial statements pp. 165–169](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [2026 Q3 Form 10-Q, pp. 92–96](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [2025 Q3 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/19617/000162828025048859/jpm-20250930.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Regulated deposit franchise | **Structural funding advantage** | Lower-cost, more stable funding; associated NII and cross-sell | Bank charter and deposit insurance combined with an installed primary-account, branch, payments and digital-service footprint that a new entrant cannot reproduce quickly at equivalent scale | Material deposit flight or beta convergence; money-fund/broker-cash substitution; open-banking disintermediation; service, cyber or account-access damage; rule changes that remove the funding benefit | **Structural**, but sensitive to deposit pricing and regulation |
| Integrated corporate treasury, payments, custody and prime-brokerage workflows | **Switching costs and lock-in** | Retained balances and transaction/servicing fees; opportunity to sell financing and risk products | KYC and credit approval, ERP/payment integration, data history, settlement instructions, collateral and netting arrangements, testing and operational risk of migration | APIs and mandatory portability make migration cheap; clients unbundle services; repeated outages or pricing outweigh migration cost | **Structural** |
| Global market-making, clearing, custody and servicing infrastructure | **Efficient scale and entry deterrence** | Lower unit cost, broader liquidity and service coverage, and the ability to spread technology/compliance costs over large flows | Large sunk technology, capital, risk, compliance and clearing-membership requirements; concentrated dealer economics evidenced by OCC data | Regulation forces access or breakup; technology commoditizes infrastructure; outsourcing removes the fixed-cost barrier; sustained loss of client flow | **Structural** |
| Bank, broker-dealer and international permissions and memberships | **Regulatory and reimbursement standing** | Legal right to accept insured deposits and provide regulated banking, securities, clearing and custody services | Existing charters, licenses, examinations, memberships, capital and control systems | License revocation, rule change, mandatory open access or regulatory restrictions that eliminate the privilege | **Structural** against unlicensed entrants, though not a differentiator from established global banks |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| $5.1T balance sheet, deposit share, wallet share, AUM/AUC and installed customer counts | **Result mistaken for cause** | Evidence of present scale; the underlying funding, switching and efficient-scale mechanisms are classified separately |
| Reported ROE, ROTCE, margin and growth | **Result mistaken for cause** | Historical unit economics and evidence to test persistence |
| “Fortress balance sheet,” HQLA and capital surplus | **Cushion or diversification** | Funding, solvency and distribution capacity; not a barrier preventing competition |
| Broad product range and geographic diversification | **Cushion or diversification** | Earnings resilience and cross-business risk |
| Chase or JPMorgan brand by itself | No measured price premium or preference isolated from primary-account switching, trust and regulatory standing | Possible customer-retention evidence; not used as a separate moat |
| Visa, Mastercard, ACH, Fedwire and SWIFT participation | **Support rivals can obtain** | Operating dependency and supplier/platform risk |
| Consumer rewards and digital product quality | **Product merit** | Customer acquisition, retention and deposit/card economics |
| Technology and AI spending | **Capability claim** | Expense and execution risk until it produces a rival-inaccessible cost, data or quality advantage |
| Proprietary data | **Capability claim** | Potential operating efficiency; no evidence establishes a dataset rivals lack the access or time to reproduce |
| Management, culture, risk controls and talent | **Capability claim** | Execution quality and outcome risk |
| Apple Card portfolio | **Contingent or unproven** | Acquisition economics, credit risk, capital needs and execution |
| First Republic acquisition | **Head start or rival weakness** | Acquired deposits, clients and integration economics; any durable switching mechanism must be separately demonstrated |
| Market growth, wealth creation and payments growth | **Market opportunity** | Demand and competitive-entry intensity |
| Network effects | No proprietary user network was demonstrated; major payment and messaging networks are open to competing institutions | Nowhere as a distinct moat |
| Patents, exclusive IP, cornered resources or counter-positioning | No material current barrier of these types was evidenced | Nowhere unless later evidence identifies one |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is normalized deposit spread and beta after the rate cycle? | JPM guides to $97.2B 2026 and approximately $107B preliminary 2027 NII excluding Markets; Q3 CCB deposit margin was 2.78%. [Q3 2026 presentation, slides 8 and segment tables](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/2b5b9a7e-a968-4985-94ad-5fa949a08d1c.pdf) | Several quarters of balances, paid rates, mix, cumulative beta and deposit retention across lower and higher policy rates |
| What are the Apple Card portfolio’s through-cycle economics? | $2.2B provision against approximately $104B expected exposure, including about $23B drawn; closing remains staged. [2025 Form 10-K, significant items and commitments](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Final purchase price, acquired yield, customer attrition, credit curve, funding cost, partner payments and capital allocation |
| How much capital is genuinely distributable? | CET1 is 14.0% against 11.5% required; mechanical headroom is $53.7B, but proposed rules remain unsettled and management estimates a roughly four-point increase versus the future current framework. [2026 Q3 10-Q capital tables](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [Federal Reserve capital proposal](https://www.federalreserve.gov/newsevents/pressreleases/bcreg20260319a.htm) | Final Basel/GSIB rules, resulting RWA, stress-capital buffer and management’s enduring operating buffer |
| Will the large expense increase earn an adequate return? | Adjusted 2026 expense guidance is $108.6B, while 2025 adjusted expense was materially lower. Management attributes growth to investment and business expansion. [Q3 2026 presentation, slide 8](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/2b5b9a7e-a968-4985-94ad-5fa949a08d1c.pdf) | Disclosed unit-cost changes, incremental revenue, retention, fraud loss, employee productivity and operating leverage by investment cohort |
| How and when will CEO succession occur? | Dimon remains chair/CEO; Petno and Rohrbaugh became co-presidents and received retention awards. [June 2026 press release](https://www.jpmorganchase.com/newsroom/press-releases/2026/jpmc-names-doug-petno-and-troy-rohrbaugh-co-presidents-of-the-company) | Board-announced timetable, designated successor and clear allocation of authority |
| Are service, fraud-control and account-access practices eroding the deposit franchise? | The OCC found potentially restrictive practices at nine large banks; public complaints are anecdotal and non-statistical. [OCC review](https://www.occ.treas.gov/news-issuances/news-releases/2026/nr-occ-2026-90.html); [CFPB complaint caveat](https://www.consumerfinance.gov/data-research/consumer-complaints/) | Complaints and involuntary closures per account, remediation data, customer attrition, primary-account share and affected deposit outflow |
| What are CIB’s through-cycle returns after full capital and compensation? | CIB produced 18% reported ROE in 2024–2025 and 9M 2026, while wholesale revenue is cyclical and derivative activity is concentrated. [2025 10-K segment tables](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [OCC derivatives report](https://www.occ.treas.gov/topics/supervision-and-examination/capital-markets/financial-markets/derivatives/derivatives-quarterly-report.html) | Revenue, compensation, credit/market losses and allocated capital across a full stressed issuance and trading cycle |
| What is actual recurring cash capex and software reinvestment? | JPM discloses D&A and net premises/equipment but no clean consolidated cash-capex figure; this report uses a proxy. | Direct cash additions for premises, equipment, capitalized software and intangibles, including acquisitions, disposals and lease effects |
| How concentrated are critical technology and payment suppliers? | The 10-K identifies third-party and infrastructure risk but does not quantify vendor-level concentration. [2025 10-K, operational-risk factors](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Vendor/network exposure, substitutability, outage history, contractual termination rights and migration cost |