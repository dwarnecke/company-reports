# JPMorgan Chase & Co. — Research stage

All monetary figures are USD millions unless stated otherwise. Evidence labels are:

- **Fact** — reported by a primary source.
- **Derived** — reproduced arithmetic from reported inputs.
- **Judgment** — analytical classification or interpretation.

Sources were retrieved between 2026-11-15 01:44 and 01:59 CST. No market price, analyst target, consensus estimate, reverse DCF, outcome, or probability enters this research.

## Evidence reviewed

The financial statements and relevant footnotes were reviewed for every fiscal year from 2021 through 2025 and the latest interim period:

- SEC, JPMorgan Chase, [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961722000272/jpm-20211231.htm), especially pp. 79–80 and the financial statements/EPS notes.
- SEC, JPMorgan Chase, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm), especially pp. 80 and 217–220.
- SEC, JPMorgan Chase, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961724000225/jpm-20231231.htm), Corporate results and Notes 6 and 34.
- SEC, JPMorgan Chase, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000001961725000270/jpm-20241231.htm), financial statements and Note 23.
- SEC, JPMorgan Chase, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm), pp. 1–6, 45–107, 161–163, 169, 200, 281, 286, and 305–312.
- SEC, JPMorgan Chase, [3Q 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm), pp. 5–59, 92–96, 129–133, 174, and 184–190.
- SEC, JPMorgan Chase, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm), pp. 14–28, 48–76 and 77–81.
- JPMorgan Chase, [current leadership roster](https://www.jpmorganchase.com/about/leadership), Operating Committee section.

The reproduced calculations are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261115T074402Z-1e6b/workings/01-research-baseline.ps1).

## Valuation date and security

**Valuation date:** 2026-11-15, obtained from PowerShell `Get-Date`; exact reading was 2026-11-15T01:44:21-06:00. **Fact.**

**Security:** JPMorgan Chase & Co. common stock, ticker **JPM**, listed on the **New York Stock Exchange**. JPMorgan Chase & Co. is a Delaware financial holding company. The valuation security is the ordinary common class traded as JPM, not any of the separately listed noncumulative preferred depositary shares. [The latest 10-Q cover](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm), pp. 1 and cover, reports 2,655,609,509 common shares outstanding at 2026-09-30. **Fact.**

## Baseline inputs

### Trailing twelve months

The TTM period is October 1, 2025 through September 30, 2026. Every bridge uses:

`FY 2025 + 9M 2026 − 9M 2025`

The resulting figures are revenue $203,153; consolidated net income $65,979; net income applicable to common equity $64,810; D&A $9,896; and SBC $4,138. **Derived.** The underlying FY amounts come from the 2025 income statement and cash flow statement; interim amounts come from the 3Q 2026 statements and Note 8. [2025 10-K, pp. 169–170 and 286](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q 2026 10-Q, pp. 92, 96, 132 and 174](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Fact inputs.**

The TTM total-net-income margin is 32.48%; common-attributable margin is 31.90%; D&A/revenue is 4.87%; and SBC/revenue is 2.04%. **Derived.** These are bank net-revenue ratios, not industrial gross-sales margins.

### Five-year history

| Fiscal year | Revenue | Net income | Net-income margin | D&A | D&A/revenue | SBC | SBC/revenue | Capex/revenue | Working capital/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---|---|
| 2021 | 121,649 | 48,334 | 39.73% | 7,932 | 6.52% | 2,929 | 2.41% | Not separately disclosed | Not meaningful for a bank |
| 2022 | 128,695 | 37,676 | 29.28% | 7,051 | 5.48% | 2,794 | 2.17% | Not separately disclosed | Not meaningful for a bank |
| 2023 | 158,104 | 49,552 | 31.34% | 7,512 | 4.75% | 3,117 | 1.97% | Not separately disclosed | Not meaningful for a bank |
| 2024 | 177,556 | 58,471 | 32.93% | 7,938 | 4.47% | 3,504 | 1.97% | Not separately disclosed | Not meaningful for a bank |
| 2025 | 182,447 | 57,048 | 31.27% | 8,821 | 4.83% | 3,614 | 1.98% | Not separately disclosed | Not meaningful for a bank |

Revenue, net income, D&A and SBC are **facts**; ratios are **derived**. The annual sources are the five SEC filings listed above. The 2025 filing’s cash flow statement reports D&A of $8,821/$7,938/$7,512 for 2025/2024/2023, while the 2022 filing reports $7,051/$7,932 for 2022/2021. SBC comes from the share-based compensation footnotes.

“Capex” cannot be inferred from JPM’s “all other investing activities, net”: that line was $(12,665) in 2025 and includes items beyond purchases of premises, equipment and software. The 9M26/9M25 figures were $(5,554)/$(9,393). [2025 10-K, consolidated cash flows, p. 170](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q26 10-Q, p. 96](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). Calling these amounts capex would be unsupported.

### Owner-cash-flow bridge status

The required bridge currently reads:

| Component | TTM amount | Status |
|---|---:|---|
| Reported net income applicable to common equity | 64,810 | Derived; not yet normalized |
| Plus D&A | 9,896 | Derived from disclosed D&A |
| Less capex | Not established | Purchases of premises/equipment/software are not separately disclosed |
| Less working-capital investment | Not meaningful | Loans, securities, deposits, repos and trading balances are operating assets and liabilities of a bank |
| Less other identified reinvestment | Not established | Capital required for asset growth must be assessed through RWA and regulatory capital |
| Plus net borrowing | Not meaningfully additive | Wholesale debt, deposits and secured funding are operating funding |
| Owner cash flow | **Not computable from disclosed data at this stage** | Reporting a total would overstate cash generation |

For illustration, 9M26 long-term debt proceeds of $119,245 less repayments of $85,224 equal $34,021 of net issuance. **Derived.** It is not added to owner cash flow because JPM uses debt issuance as operating funding. SBC remains an expense and is not added back. D&A also cannot sensibly be added without the corresponding capex estimate, particularly because it includes auto operating-lease depreciation.

For a regulated bank, distributable common earnings after required capital retention is the economically relevant later-stage measure. It should not be double-counted with debt or with a separately valued capital cushion.

### Current company guidance

Management’s October 13, 2026 outlook was:

| Period | Measure | Guidance |
|---|---|---:|
| 4Q26 | Net interest income | Approximately $28.0bn |
| 4Q26 | NII excluding Markets | Approximately $25.5bn |
| 4Q26 | Adjusted expense | Approximately $27.5bn |
| FY26 | Net interest income | Approximately $106.2bn |
| FY26 | NII excluding Markets | Approximately $97.2bn |
| FY26 | Adjusted expense | Approximately $108.6bn |
| FY26 | Card Services net charge-off rate | Approximately 3.2% |

These are **company guidance facts, not research forecasts**. All except the Card loss rate were described as market dependent; adjusted expense excludes firmwide legal expense. [3Q26 10-Q, Outlook, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

### Nonrecurring and normalization items

Amounts are pre-tax unless explicitly described as after-tax or tax benefits.

| Period | Item and income-statement location | Signed amount | Classification |
|---|---|---:|---|
| 2021 | Investment securities loss, noninterest revenue | (345) | Fact; portfolio repositioning |
| 2021 | Provision for credit losses benefit | +9,256 | Fact; unusually large reserve release, but credit-cycle rather than mechanically nonrecurring |
| 2022 | Investment securities loss | (2,380) | Fact |
| 2022 | Gain on sale of Visa B shares, other income | +914 | Fact; sale gain |
| 2023 | First Republic bargain-purchase gain, other income | +2,775 | Fact; acquisition accounting |
| 2023 | FDIC special assessment, expense | (2,900) | Fact; initial special assessment |
| 2023 | First Republic-related expense | (1,060) | Fact; includes $360 restructuring/integration |
| 2023 | CIFM acquisition remeasurement gain | +339 | Fact |
| 2023 | Investment securities loss | (3,180) | Fact |
| 2024 | Net Visa-share gain, other income | +7,900 | Fact |
| 2024 | Donation of Visa shares, expense | (1,000) | Fact |
| 2024 | FDIC special-assessment accrual increase | (725) | Fact |
| 2024 | First Republic bargain-gain measurement adjustment | +103 | Fact |
| 2024 | Investment securities loss | (1,020) | Fact |
| 2025 | Apple Card lending-commitment provision | (2,200) | Fact; transaction-specific reserve |
| 2025 | First Republic-related gain, other income | +588 | Fact |
| 2025 | FDIC special-assessment accrual releases | +763 | Fact |
| 2025 | Income-tax benefit from audits/regulations | +774 | Fact; after-tax benefit |
| 2025 | Investment securities loss | (58) | Fact |
| TTM | Visa-share gain in 2Q26 | +4,600 | Fact |
| TTM | Gains on certain equity investments in 2Q26 | +1,026 | Fact; $763 Corporate and $263 CIB |
| TTM | Apple Card provision carried from 4Q25 | (2,200) | Fact |
| TTM | Investment securities loss: `(58)+(989)−(14)` | (1,061) | Derived |
| TTM | 4Q25 FDIC-assessment release: `763−437` | +326 | Derived |

Sources: [2022 10-K, Treasury/CIO and Note 10, pp. 80 and 220](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm); [2023 10-K, Corporate and Note 6](https://www.sec.gov/Archives/edgar/data/19617/000001961724000225/jpm-20231231.htm); [2025 10-K, pp. 47, 80–82 and Notes 6 and 34](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q26 10-Q, pp. 3, 8–10](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

The 3Q26 securities loss alone was $658 pre-tax and $498 after tax. Tax effects are not separately disclosed for most other items, so this stage does not manufacture a normalized after-tax total. Aggregate legal expense—$426/$266/$1,436/$740/$361 in 2021–2025—is recurring exposure rather than automatically excludable one-off expense.

### Balance sheet, funding and excess assets

At 2026-09-30:

| Item | Amount | Interpretation |
|---|---:|---|
| Cash and due from banks | 21,259 | Operating liquidity |
| Deposits with banks | 305,012 | Operating liquidity |
| AFS securities | 547,191 | Liquidity/asset-liability management |
| HTM securities | 274,564 | Asset-liability management |
| Gross loans | 1,584,641 | Core earning assets |
| Allowance for loan losses | (26,272) | Credit reserve |
| Total assets | 5,091,545 | Fact |
| Deposits | 2,780,793 | Primary operating funding |
| Repo/securities-lending funding | 703,392 | Primarily Markets funding |
| Short-term borrowings | 71,339 | Operating/treasury funding |
| Trading liabilities | 297,911 | Client/market-making activity |
| Long-term debt | 460,160 | Wholesale funding and loss-absorbing capacity |
| Stockholders’ equity | 372,368 | Fact |

[3Q26 10-Q, balance-sheet analysis, pp. 15–17 and consolidated balance sheet, p. 94](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Facts.**

Eligible end-period HQLA was approximately $947bn and unencumbered marketable securities approximately $563bn, for $1.51tn of identified liquidity sources. Deposits were 59% of total liabilities and loans/deposits were 57%. Estimated uninsured deposits were $1,780.9bn, primarily wholesale operating deposits; divided by total deposits, that is 64.04%. [3Q26 10-Q, pp. 6 and 53–55](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). The balances are **facts** and the percentage is **derived**.

**Minimum operating balance and excess assets judgment:** JPM does not disclose one separable “minimum cash” balance. Its cash, central-bank deposits, investment securities and unencumbered marketable assets support LCR/NSFR, stress liquidity, collateral, client activity and confidence. I therefore treat the entire identified liquidity pool as operational and assign **$0 separately valued excess cash or investments** at this stage. This is a conservative **judgment**, not a claim that the assets have no value—their earnings already enter net income.

CET1 capital was $304,146, standardized RWA $2,177,516 and the current required CET1 ratio 11.5%. The dollar requirement is `2,177,516 × 11.5% = 250,414.34`; the apparent cushion is therefore $53,731.66. **Derived.** It is a regulatory/risk cushion, not an excess asset: internal targets, stress requirements, business growth and prospective capital rules may require it. [3Q26 10-Q, Capital Risk Management, pp. 45–52](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

### Debt and maturities

At 2025 year-end long-term debt was $435,206, including $70.0bn secured debt; $320.4bn was redeemable by JPM before contractual maturity. Reported maturities were:

| Maturity | Amount |
|---|---:|
| 2026 | Approximately 42,600 |
| 2027 | Approximately 55,800 |
| 2028 | Approximately 105,400 |
| 2029 | Approximately 31,400 |
| 2030 | Approximately 39,800 |
| After 2030, exact reported bucket | 160,299 |

The exact filing buckets—$42,589 due in 2026, $232,318 in 2027–2030 and $160,299 thereafter—sum to $435,206. [2025 10-K, Note 20, p. 281](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Facts and derived reconciliation.**

Deposits, repo, trading liabilities and most short-term borrowing are operating funding, not valuation debt to subtract while also valuing bank earnings. Long-term debt is similarly embedded in net interest expense and regulatory funding. Any later-stage excess-capital valuation must avoid subtracting it a second time.

### Shares

The best-supported valuation-date count is:

`2,655.609509m cover-page shares at 2026-09-30 + 4.4m 3Q treasury-stock-method dilution = 2,660.009509m diluted shares.`

**Derived.** The 4.4m is a quarterly-average incremental dilution applied to a period-end count because no exact date-specific fully diluted count is disclosed. Dividend-participating RSUs are already treated as a separate class in EPS and are not incremental diluted shares. [3Q26 10-Q, cover and Note 18, p. 174](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

## Company investigation

### Business model and cash-flow drivers

JPM is a regulated universal bank with three reportable segments and Corporate.

**Consumer & Community Banking.** CCB serves consumers and small businesses through branches, ATMs, mobile/online and telephone channels. It earns deposit spreads and fees; loan interest and origination/servicing fees; card interest, annual fees and interchange net of rewards and partner payments; and auto-loan/lease economics. Deposit and card accounts generally are open-ended rather than long contracts, so retention depends on convenience, service, rewards and pricing. Principal drivers are balances, deposit beta, card spending, revolving balances, credit losses, customer acquisition, rewards/partner costs and operating efficiency.

**Commercial & Investment Bank.** CIB combines Banking & Payments with Markets & Securities Services. Revenue comes from advisory and completed capital-raising transactions, underwriting and lending fees/spreads, payments and liquidity services, bid/offer and risk-management activity, prime brokerage and financing, custody, fund administration and data services. Investment-banking revenue is transactional; payments, custody and clearing are more recurring but contracts remain subject to repricing and competition.

**Asset & Wealth Management.** AWM manages investments across equities, fixed income, alternatives and money-market funds and provides private-bank brokerage, custody, estate planning, lending and deposits. Economics are driven principally by fee rates on AUM, market levels, net flows, performance fees, client lending/deposits and advisor productivity. Assets generally can be redeemed or transferred, although integrated private-bank relationships can impose operational and tax-related switching costs.

**Corporate.** Treasury/CIO manages liquidity, funding, capital and structural interest-rate/FX exposures. Corporate also holds central staff functions and initiatives not allocated to operating segments.

These descriptions come from [2025 10-K, Note 32, pp. 305–309](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). The few cross-firm owner-earnings drivers are interest rates and deposit pricing, earning-asset volume, credit losses, market/AUM levels, client activity, fee wallet, operating expense, RWA and required capital.

### Unit economics and return on capital

| Business/unit measure | 2025 evidence | Meaning |
|---|---:|---|
| CCB ROE | 32% | High reported return on allocated equity |
| CCB overhead ratio | 53% | $0.53 of noninterest expense per $1 managed revenue |
| Consumer Banking average deposits | $1,040.8bn | Scale of deposit base |
| Consumer deposit margin | 2.74% | Unit spread economics on average deposits |
| Card net revenue rate | 10.08% | Revenue relative to average card loans |
| Card net yield | 10.26% | Interest yield after funding treatment |
| Card net charge-off rate | 3.31% | Principal credit cost |
| Cards in force | 116.5m | Installed base; not itself a moat |
| CIB ROE / overhead ratio | 18% / 49% | Capital return and cost intensity |
| CIB Markets revenue | $35,782 | FICC plus Equities; activity-sensitive |
| CIB AUC | $41.172tn | Custody scale; a result, not automatically a barrier |
| CIB client deposits/other third-party liabilities | $1.098tn average | Funding tied principally to Payments and Securities Services |
| AWM ROE / pretax margin | 40% / 36% | Strong reported capital and operating economics |
| AWM AUM / client assets | $4.791tn / $7.118tn | Fee-bearing and broader relationship scale |
| AWM 2025 net flows | Approximately $392bn | $183bn liquidity, $94bn fixed income, $95bn equities, $16bn multi-asset, $4bn alternatives |

**Facts.** Source: [2025 10-K, CCB pp. 65–68, CIB pp. 69–75 and AWM pp. 76–79](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). At 3Q26, AUM had reached approximately $5.2tn and AWM ROE was 45%; these are interim facts rather than normalized economics.

JPM does not disclose customer-acquisition cost, cohort lifetime value or retention by product. Revenue per “customer” would be misleading because the 86.6m consumers, 7.4m small businesses and institutional relationships use very different combinations of products.

### Industry structure and competitors

The filing describes competition from banks, broker-dealers, investment banks, private-equity and hedge-fund firms, insurers, asset managers, card and mortgage companies, securities processors, auto finance, e-commerce, fintech and digital-asset companies. Competitors can disintermediate individual products without reproducing JPM’s whole balance sheet. [2025 10-K, Business pp. 1–2 and Risk Factors pp. 27–28](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Fact.**

Main product competitors, based on overlapping primary businesses, are a **judgment**:

- CCB: Bank of America, Wells Fargo, Citi, Capital One and American Express.
- CIB: Goldman Sachs, Morgan Stanley, Bank of America, Citi, Barclays and other global dealers.
- Payments/custody: Citi, Bank of America, BNY and State Street.
- AWM: Morgan Stanley, Bank of America/Merrill, UBS, BlackRock, Vanguard and Fidelity.

JPM ranked first in global investment-banking fees with 9.2% wallet share for 9M26, according to Dealogic data reproduced in the 10-Q. This is the latest available primary company disclosure; comparable wallet shares for every rival are not included, so they are not invented. [3Q26 10-Q, p. 6](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Fact.**

Indicative peer economics confirm intense competition but are not perfectly comparable because business mixes differ:

| Company | Latest primary-source metric |
|---|---|
| JPM | 9M26 ROTCE 24%; period-end assets $5.092tn |
| Bank of America | 9M26 ROTCE 15.2%; period-end assets $3.428tn and deposits $2.039tn |
| Citi | 9M26 ROTCE 12.6% |
| Goldman Sachs | 9M26 ROE 20.7%; assets $2.182tn |
| Morgan Stanley | 9M26 ROTCE 25.4% |

Sources: SEC, [Bank of America 3Q26 earnings exhibit, pp. 2 and 14–15](https://www.sec.gov/Archives/edgar/data/70858/000007085826000481/bac09302026ex991.htm); SEC, [Citi 3Q26 Form 10-Q, Overview and pp. 42–43](https://www.sec.gov/Archives/edgar/data/831001/000083100126000056/c-20260930.htm); SEC, [Goldman Sachs 3Q26 earnings results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/886982/000088698226000529/a3q26gsearningsresults.htm); SEC, [Morgan Stanley 3Q26 earnings release, pp. 1 and 16](https://www.sec.gov/Archives/edgar/data/895421/000089542126000288/a3q26msearningsrelease.htm). **Facts.**

Full-stack entry is constrained by chartering, capital, liquidity, compliance, clearing access and enormous fixed technology/risk costs. Entry into individual products is much easier: online deposits, payments, private credit, passive investing, automated advice and agentic software can separate profitable products from the universal-bank bundle.

### Customers, funding suppliers and bargaining power

- CCB has a broad consumer/small-business base; no single-customer revenue concentration is disclosed. The firm states no particular loan product or industry represents a significant credit concentration. [2025 10-K, Note 4, p. 200](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Fact.**
- CIB and AWM serve large corporates, governments, institutions and wealthy clients. Client concentration by revenue is not disclosed, so dependence on the largest fee relationships cannot be quantified.
- Retail customers face low contractual exit costs, while institutional payments, custody, clearing and collateral-management migrations involve data conversion, testing and operational risk.
- Depositors are JPM’s principal funding suppliers. The 64.04% uninsured share gives wholesale clients bargaining and run power despite the operating nature of many balances. Deposit pricing and migration to higher-yielding alternatives are visible erosion channels.
- Card networks, co-brand partners, exchanges, clearinghouses, market-data providers, cloud/software vendors and telecommunications providers are important external inputs. No single-vendor concentration is disclosed. The filing explicitly identifies third-party operational and cyber dependence, so absence of disclosed concentration is not proof of low supplier risk.
- In AWM, client assets are redeemable and advisor departure or investment underperformance can move relationships. CIB clients can split transaction wallets among dealers.

### Management and capital allocation

The current operating leadership is Jamie Dimon, Chair and CEO; Jennifer Piepszak, COO; Doug Petno, co-president and CIB CEO; Troy Rohrbaugh, co-president and CCB CEO; Mary Callahan Erdoes, AWM CEO; Jeremy Barnum, CFO; Ashley Bacon, CRO; and Lori Beer, CIO. [JPMorgan Chase leadership roster](https://www.jpmorganchase.com/about/leadership), Operating Committee section. **Fact.**

Dimon has been CEO since December 2005 and Chair since December 2006. The board says an orderly CEO transition is expected in the “medium term” and that several Operating Committee members are being developed, but it names no successor. [2025 10-K, Executive Officers, p. 37](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [2026 proxy, pp. 14 and 28](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm). **Fact.**

Dimon’s 2025 annual compensation was $43m. Operating Committee PSUs vest based on absolute and relative three-year ROTCE with a 0%–150% payout range and risk/control provisions. This aligns incentives with common-equity returns, although ROTCE-based compensation can reward capital optimization as well as underlying operating improvement. The compensation structure is **fact**; the incentive interpretation is **judgment**.

Cash-flow-statement capital allocation over 2021–2025 was:

- Repurchases: `18,408 + 3,162 + 9,824 + 18,830 + 31,591 = 81,815`.
- Total cash dividends paid, including preferred dividends: `12,858 + 13,562 + 13,463 + 14,783 + 16,625 = 71,291`.
- Combined distributions: $153,106.
- Consolidated net income: $251,081.
- Distribution/net-income ratio: 60.98%.

All totals and the ratio are **derived** from annual cash-flow statements. Repurchases were curtailed in 2022 as capital requirements rose, then accelerated. JPM also deployed capital in the First Republic acquisition, branch/technology investment and the Apple Card commitment. First Republic generated a $2.9bn final bargain-purchase gain, but acquisition accounting gain is not a full measure of realized return. Apple Card will not close for approximately 24 months from the January 2026 announcement, and its return cannot yet be measured.

The main unresolved allocation test is whether the expense step-up—from $95.640bn reported 2025 expense to $108.6bn guided 2026 adjusted expense—produces durable revenue, efficiency or risk benefits. The figures are not perfectly comparable because the guidance excludes firmwide legal expense.

### Governance and ownership

- JPM has one publicly traded common voting class; its preferred series are noncumulative depositary securities, not a dual-class control structure. **Fact.**
- Vanguard owned 265,758,185 shares, or 9.86%, and BlackRock 192,831,104, or 7.15%, at 2025 year-end. Directors and executive officers collectively held less than 1%. [2026 proxy, pp. 75–76](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm). **Fact.**
- Dimon is the only non-independent director; the board uses a lead independent director, and all principal standing committees are independent. **Fact.**
- Related-party banking transactions were reported as ordinary-course and on substantially comparable terms. Employee plans paid BlackRock approximately $5.7m for asset management, and JPM paid BlackRock $25.6m for the Aladdin platform in 2025. [2026 proxy, Related Person Transactions, pp. 34–35](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm). **Fact.**
- PwC gave unqualified opinions on the 2025 financial statements and internal control. Management and PwC concluded ICFR was effective and no material weakness was identified. Critical audit matters were the wholesale/card loan-loss allowance and certain Level 3 valuations. [2025 10-K, pp. 161–163](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Fact.**

### Litigation and regulation

At 2026-09-30 JPM estimated reasonably possible litigation losses above reserves at **$0–$1.3bn** for matters where an estimate could be made. Some matters cannot be estimated, so $1.3bn is not a comprehensive maximum. [3Q26 10-Q, Note 24, pp. 184–186](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Fact.**

Material proceedings include:

- A $31.5m Indian Enforcement Directorate fine related to Amrapali investments, under appeal.
- Cash-sweep putative class actions; contract claims survived in part and class certification was sought in June 2026.
- “Fair access to banking” governmental reviews and litigation, including an October 2026 OCC report and a federal motion to dismiss the Trump-related suit.
- Continuing interchange antitrust litigation, including an October 2026 putative class action.
- FX matters, including a South African competition proceeding; the DOL ERISA exemption runs through the ten-year disqualification period beginning January 2017.
- EURIBOR appellate litigation.
- Russian sanctions litigation, including one $439m judgment; reported Russian judgments exceed JPM’s available Russian assets.

The principal regulators are the Federal Reserve, OCC, FDIC, SEC, FINRA and CFTC, plus the PRA/FCA, ECB/BaFin and local non-U.S. authorities. [2025 10-K, Supervision and Regulation, pp. 2–6](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Fact.**

Key current rule exposures are:

- The current standardized CET1 requirement, including buffers, is 11.5%; the current 2.5% SCB remains through 2027.
- JPM’s current-rule GSIB surcharge calculated at 2025 year-end would be 5.5% from 2028; the reproposal would reduce that estimate to 5.2%.
- JPM estimates the Basel III and GSIB reproposals together would raise required CET1 by approximately 4% versus the current rules effective in 2028, before mitigation.
- The enhanced SLR final rule was adopted early on 2026-01-01.
- A March 2024 OCC consent order concerning the inventory of trading venues and completeness of trade-surveillance data remains an ongoing obligation.

[3Q26 10-Q, Key Regulatory Developments, pp. 45–46](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [2025 10-K, p. 6](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Facts.**

### Outside views checked

Outside sources were treated as leads, not as inputs to assumptions:

- Axios, [“JPMorgan’s $9 billion spend could be contagious”](https://www.axios.com/2026/01/14/jpmorgan-jamie-dimon-spending-wall-street), January 14, 2026, surfaced concern over the expense step-up. The underlying expense figures were verified against JPM’s filings.
- J.D. Power, [2025 U.S. Retail Banking Satisfaction Study](https://jdpower.com/business/press-releases/2025-us-retail-banking-satisfaction-study), March 27, 2025, found Chase first in some regions but not all. This supports customer preference in particular markets but does not establish a companywide price premium.
- Reddit employee discussions, including [2025 RIF/layoff anecdotes](https://www.reddit.com/r/JPMorganChase/comments/1plrehe/rif_and_layoff_experience_in_2025/), allege hiring freezes, role reductions and uneven culture. These anecdotes are unverified and are not used as facts or forecast inputs; they identify workforce execution as an issue to monitor.

## Competitive-advantage assessment

The strongest current mechanisms are JPM’s installed funding base, embedded institutional workflows, regulated full-service infrastructure and direct consumer distribution. Scale, market share and historical returns are evidence of results, not independent moats.

Evidence against durability is material:

- The 64.04% uninsured-deposit share attacks the funding advantage through customer power and flight/repricing risk.
- APIs, real-time payments, tokenization and agentic software can reduce payments and distribution switching costs.
- Passive investments and advisor mobility attack AWM retention and pricing.
- Higher capital requirements can turn scale and GSIB status into cost.
- Control failures, litigation, cyber incidents or loss of trust can damage every customer-captivity mechanism.
- Existing large banks and global dealers already possess comparable licenses and infrastructure, so scale principally deters new full-stack entrants rather than eliminating peer rivalry.

## Required closing tables

### Baseline

All figures are USD millions. F = sourced fact; D = derived; J = judgment.

| Line | Latest fiscal year: 2025 | Current year-to-date: 9M26 | Prior-year year-to-date: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 182,447 F | 157,355 F | 136,649 F | 203,153 D |
| Consolidated net income | 57,048 F | 52,954 F | 44,023 F | 65,979 D |
| Net income applicable to common equity | 55,949 F | 52,065 F | 43,204 F | 64,810 D |
| D&A | 8,821 F | 7,584 F | 6,509 F | 9,896 D |
| Capex | Not separately disclosed | Not separately disclosed | Not separately disclosed | Not established |
| Working-capital investment | N/M for a bank | N/M for a bank | N/M for a bank | N/M for a bank |
| SBC expense | 3,614 F | 3,446 F | 2,922 F | 4,138 D |

### Segments

Revenue is the filing’s managed/FTE measure and therefore does not equal GAAP consolidated revenue. JPM uses net income—not operating income—as its reportable segment profit measure. Corporate is the unallocated/remainder line.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Consumer & Community Banking | 76,029 | 71,507 | 18,245 net income | 17,603 net income |
| Commercial & Investment Bank | 78,454 | 70,114 | 27,761 net income | 24,846 net income |
| Asset & Wealth Management | 24,073 | 21,578 | 6,522 net income | 5,421 net income |
| Corporate / unallocated | 7,025 | 17,394 | 4,520 net income | 10,601 net income |
| Total managed basis | 185,581 | 180,593 | 57,048 net income | 58,471 net income |

Source: [2025 10-K, Business Segment & Corporate Results, pp. 63–82 and Note 32](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Facts.**

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Installed deposit and operating-balance franchise | Whole company | Structural funding advantage | Lower-cost, more reliable funding and balances that support lending, liquidity and transaction revenue | $2.781tn deposit base, insured retail relationships and operating deposits embedded in Payments/Securities Services workflows; access also requires a regulated bank platform | Trust loss, deposit flight or repricing, digital disintermediation, adverse liquidity rules or material service/control failure | Structural; 64% uninsured deposits are the main erosion channel |
| Payments, custody, clearing and treasury integration | CIB | Switching costs and lock-in | Retained balances and recurring service fees; broader transaction wallet | Conversion of treasury connections, account structures, custody data, collateral and controls requires time, testing and operational risk; $41.2tn AUC and $1.10tn client funding evidence installed scale | Standardized APIs/real-time rails reduce conversion cost, client service failure, price compression or successful migration to another provider | Structural |
| Integrated private-bank relationships | AWM | Switching costs and lock-in | Retained AUM, deposits, lending and advisory fees | Moving custody, credit, estate structures, reporting and advisor relationships can create tax, documentation and operational costs | Investment underperformance, advisor departure, fee compression or client migration; standalone funds themselves remain readily redeemable | Structural, but narrower than total AUM |
| National branch-plus-digital distribution | CCB | Distribution and ecosystem control | Lower incremental acquisition/cross-sell cost and repeated access to consumer and small-business demand | 5,083 branches, 74.6m active digital users and 116.5m cards constitute installed direct channels that are expensive to reproduce at national scale | Digital-only substitution, AI agents controlling product choice, branch economics deteriorate, service/trust failure or competitor pricing | Structural, but incumbent national banks can partially match it |
| Full-stack regulated infrastructure | Whole company | Efficient scale and entry deterrence | Spreads fixed technology, compliance, cyber, data, risk and clearing costs over a very large activity base; enables a broad product set | Capital/liquidity requirements, licenses, clearing access and sunk systems/control investment deter new universal-bank entrants | Technology modularization, regulatory asymmetry favoring nonbanks, persistent control failures or capital requirements making GSIB scale uneconomic | Structural against entrants, not against existing GSIB peers |
| Existing banking, broker-dealer and international regulatory permissions | Whole company | Regulatory and reimbursement standing | Legal ability to take insured deposits and provide regulated banking, securities, derivatives and custody services | Granted charters, licenses, supervisory approvals and continuing compliance infrastructure | Revocation, activity restriction, consent-order escalation, rule change or failure to meet capital/control standards | Structural while maintained |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| JPM/Chase brand and management’s “#1 consideration” claim | Brand, trust and reputation require a measured preference or price premium. Regional satisfaction evidence is mixed and no companywide premium is quantified | Customer-retention and funding-risk evidence; not terminal-return support by itself |
| $5.1tn assets, leading share, $41.2tn AUC, $7.9tn client assets or #1 IB rank | Result mistaken for cause | Evidence of scale; the barriers are classified separately |
| High ROE/ROTCE and segment margins | Result mistaken for cause | Historical economics and normalization |
| Broad product set and revenue diversification | Cushion or diversification | Earnings stability and outcome severity |
| $1.5tn liquidity sources and CET1 cushion | Cushion, not a rival-blocking mechanism | Funding resilience, regulatory capacity and risk |
| Technology spending, AI initiatives, talent, culture and “fortress balance sheet” | Capability claim without a demonstrated result rivals cannot match | Expense execution, operational risk and open questions |
| Proprietary customer data | No disclosed evidence that the data produces a protected economic improvement unavailable to peers | Contingent capability; possible future evidence |
| Visa/Mastercard payment rails | Network support rivals can also obtain; JPM does not own the open card networks | Supplier dependence and interchange regulation |
| Product quality, speed and advisory expertise | Product merit that rivals can imitate absent a protected mechanism | Retention, fee wallet and operating execution |
| First Republic and Apple Card transactions | Acquisition/head start, not an enduring barrier; Apple Card economics are not yet demonstrated | Capital allocation and execution |
| Financial-services growth, wealth accumulation and payments digitization | Market opportunity attracts entrants | Demand backdrop only |
| Patents, trade secrets or exclusivity | No material issued protection supporting group economics was identified in the filings | Nowhere unless specific protected economics are evidenced |
| Active-management performance | Product merit and potentially temporary performance | AWM flows, fee pressure and retention |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much of current NII and deposit margin is durable after deposit repricing and rate changes? | FY26 NII guidance is $106.2bn; deposits are $2.781tn, 64.04% estimated uninsured, and balances continue migrating toward higher-yielding products. [3Q26 10-Q, pp. 8 and 53–55](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) | Deposit beta by product, noninterest-bearing attrition, maturity/repricing profile and management’s normalized-rate sensitivity |
| Does the expense step-up earn an adequate incremental return? | 2025 reported expense was $95.640bn versus $108.6bn FY26 adjusted guidance; management cites people, volume, technology and marketing. [2025 10-K, p. 45](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q26 10-Q, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) | Cohort revenue, cost saves, control improvements and ROIC attributable to the incremental spending rather than market levels |
| What is the through-cycle loss and return profile of Apple Card? | $2.2bn provision, approximately $104bn estimated exposure including $23bn drawn loans, and expected closing roughly 24 months after announcement. [2025 10-K, pp. 47, 90 and Note 13](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Final acquired balances, purchase economics, customer mix, revenue/rewards/partner costs, losses and capital usage after migration |
| How much capital will actually be distributable under final 2028 rules? | Current CET1 ratio 14.0% versus 11.5% required; derived cushion $53.7bn. JPM estimates the Basel/GSIB reproposals add approximately 4% to required CET1 versus current 2028 rules. [3Q26 10-Q, pp. 45–52](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) | Final rules, stress losses, internal target, mitigation actions and business-growth RWA |
| Is payments/custody retention due to measurable switching costs or merely scale and service quality? | $41.2tn AUC and $1.10tn client deposits/third-party liabilities demonstrate scale, not the causal retention mechanism. [2025 10-K, p. 75](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Cohort retention, contract duration, migration cost, pricing and balances retained after client losses |
| Can AWM maintain fee economics as passive products and advisor competition grow? | 2025 AUM $4.791tn, $392bn net flows, 36% pretax margin; most AWM client assets are actively managed. [2025 10-K, pp. 76–79 and Note 32](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Fee rate by asset class, organic revenue excluding market appreciation, advisor retention and active-product performance/net flows |
| How dependent are CIB and AWM on their largest clients and partners? | JPM discloses no significant loan-product/industry credit concentration but does not disclose revenue concentration by client or co-brand partner. [2025 10-K, Note 4, p. 200](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Top-client/partner revenue, balances and profit concentration and contract renewal terms |
| Will Dimon’s succession preserve operating and risk discipline? | The board targets an orderly medium-term transition and is developing several unnamed Operating Committee candidates. [2026 proxy, pp. 14 and 28](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm) | Named successor, transition timetable, retention of senior leaders and stable control/risk results |
| What is the ultimate cost of open legal and control matters? | Quantified possible losses above reserves are $0–$1.3bn, but some matters cannot be estimated; the 2024 OCC trade-surveillance consent order remains open. [3Q26 10-Q, Note 24, pp. 184–186](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [2025 10-K, p. 6](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) | Resolutions, reserve changes, consent-order termination and evidence that surveillance/data defects are remediated |
| What is maintainable owner cash flow under the required bridge? | Common-attributable TTM income and D&A are available, but capex is not separately disclosed and bank working capital/net borrowing are operating balance-sheet flows | Separate premises/equipment/software purchases, normalized after-tax one-offs, capital needed for organic RWA growth and a clearly specified distributable-capital framework |