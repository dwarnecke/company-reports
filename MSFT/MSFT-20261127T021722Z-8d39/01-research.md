# 01 Research — Microsoft Corporation (NASDAQ: MSFT)

**Valuation date:** November 26, 2026, America/Chicago, read from the shell (S).  
**Evidence cutoff:** November 26, 2026.  
**Reporting currency:** U.S. dollars; no translation of Microsoft filings was required.  
**Units:** USD billions unless stated otherwise.

**Figure legend:** **S** = sourced; **D** = derived from sourced inputs; **J** = judgment. Parentheses around amounts denote an inflow, credit, or negative investment where specified.

## Research conclusion

Microsoft combines two barriers that exist today: an entrenched enterprise-software ecosystem and hyperscale cloud infrastructure. The enterprise barrier is visible in Windows, Microsoft 365, identity, security, SQL Server and related workflows; the cloud barrier comes from sunk datacenter, energy, networking and accelerator capacity plus utilization economies. LinkedIn has a smaller, distinct professional-network barrier. Search and Xbox are meaningful businesses but do not presently demonstrate comparable protection.

The central valuation issue is no longer whether Microsoft can fund AI infrastructure. It is whether the sharply higher investment earns durable returns. TTM cash capex reached $135.921 billion (D), versus $44.477 billion in FY2024 (S), and TTM finance-lease additions add another $20.653 billion (D). Microsoft also had $364.6 billion of primarily datacenter leases not yet commenced at September 30, 2026 (S). Meanwhile, Microsoft Cloud gross margin was 66%, down because of mix and AI infrastructure, although Azure revenue growth accelerated to 48% in the September quarter (S).

A second issue is the quality and independence of AI demand. OpenAI is simultaneously an approximately 24%-owned equity-method investee, a strategic technology partner and a large related-party customer. Microsoft recognized $10.0 billion of OpenAI commercial-arrangement revenue in the September 2026 quarter, inclusive of revenue-sharing payments, against $92.279 billion of company revenue; that is 10.8% of quarterly revenue (D). OpenAI receivables were $7.2 billion (S). These arrangements may be economically attractive, but the disclosure does not establish how much represents independently funded, recurring end demand rather than linked investment, capacity and revenue-sharing commitments.

## Security and accounting baseline

Microsoft Corporation has one publicly traded common share class, $0.00000625 par value, trading as **MSFT on Nasdaq**. This is the security to value; it is not an ADR or ADS. Each share has one vote. [Microsoft FY2027 Q1 Form 10-Q, cover page and outstanding-share table](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), pp. 1–2 (retrieved November 26, 2026).

There were **7,426,194,552 basic common shares outstanding on October 22, 2026** (S). Microsoft does not publish an exact spot “fully diluted” count. The best current dilution proxy is therefore the **7.446 billion diluted weighted-average shares** used for the September 2026 quarter (S), versus 7.426 billion basic weighted-average shares. Later valuation stages should use 7.446 billion unless they explicitly model unvested awards and option dilution. [Microsoft Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), cover outstanding-share table and Income Statements, p. 3 (retrieved November 26, 2026).

Microsoft’s financial statements are in U.S. dollars, generally in millions. No company-account translation rate is needed. For the one external sterling market-size statistic below, £1 was converted at **$1.3062**, the Bank of England’s latest available market spot rate on November 25, 2026 (S). The Bank expressly says these are market observations, not official rates. [Bank of England, “Daily spot exchange rates against Sterling,” U.S. Dollar row](https://www.bankofengland.co.uk/boeapps/database/Rates.asp), November 25, 2026 (retrieved November 26, 2026).

## Financial history and calculation method

The TTM period is the twelve months ended September 30, 2026. Every TTM income and cash-flow figure uses:

> FY2026 + September 2026 quarter − September 2025 quarter.

The calculations, including a decimal-arithmetic control, are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/01-research-baseline.ps1). The control `1.25 + 0.75 = 2.00` passed.

Microsoft’s FY2026 revenue was $331.839 billion, operating income $155.237 billion and GAAP net income $133.749 billion. The September 2026 quarter added $92.279 billion, $45.915 billion and $36.629 billion, respectively, while the comparable prior-year quarter contributed $77.673 billion, $37.961 billion and $27.747 billion. The resulting TTM figures are $346.445 billion revenue, $163.191 billion operating income and $142.631 billion GAAP net income (all D). [Microsoft FY2026 Form 10-K, Item 8, Income Statements](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), p. 50; [Microsoft Q1 FY2027 Form 10-Q, Income Statements](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), pp. 3–4 (both retrieved November 26, 2026).

Derived operating margins rose from 44.64% in FY2024 to 45.62% in FY2025, 46.78% in FY2026 and 47.10% TTM. Those consolidated margins, however, coexist with falling cloud gross-margin percentage and very high infrastructure investment; they should not be extrapolated without separating mature software from Azure and AI capacity.

### D&A, capex and reinvestment

Microsoft’s cash-flow statement combines “depreciation, amortization, and other.” To avoid treating “other” as D&A, the baseline instead adds the separate Note 6 depreciation and Note 8 intangible-amortization disclosures. These amounts are rounded by Microsoft to the nearest $0.1 billion:

- FY2026: $34.3 billion depreciation + $4.7 billion amortization = approximately $39.0 billion D&A (D).
- FY2025: $22.0 billion + $6.0 billion = approximately $28.0 billion (D).
- FY2024: $15.2 billion + $4.8 billion = approximately $20.0 billion (D).
- TTM: $39.0 billion + September 2026 $12.1 billion − September 2025 $8.6 billion = approximately $42.5 billion (D).

[Microsoft FY2026 Form 10-K, Note 6 “Property and Equipment,” p. 69, and Note 8 “Goodwill and Intangible Assets,” p. 71](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Microsoft Q1 FY2027 Form 10-Q, Notes 6 and 8, pp. 17–19](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

Cash additions to property and equipment rose from $44.477 billion in FY2024 to $64.551 billion in FY2025 and $115.948 billion in FY2026 (S). TTM cash capex is $135.921 billion (D), or 39.23% of TTM revenue. But cash capex understates infrastructure additions because Microsoft also obtained assets through finance leases: $11.633 billion, $20.511 billion and $24.608 billion in FY2024–FY2026 (S), producing TTM additions of $20.653 billion (D). Cash capex plus finance-lease additions therefore reached **$156.574 billion TTM** (D). [Microsoft 10-K, Cash Flows Statements, pp. 53–54, and Note 12 “Leases,” pp. 77–78](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Microsoft 10-Q, Cash Flows Statements, pp. 6–7, and Note 12, pp. 20–22](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

CFO less cash capex fell from $74.071 billion in FY2024 to $71.611 billion in FY2025, $66.987 billion in FY2026 and $59.957 billion TTM (D), notwithstanding higher operating income. This is not free cash flow after all reinvestment because it excludes finance-lease additions, acquisitions and component-procurement investing cash flows.

Microsoft also reported $35.7 billion of current receivables relating to activities that facilitate purchases of server components and $12.6 billion of investments restricted under a supplier agreement at September 30, 2026 (S). Of the latter, $4.0 billion was included in short-term investments, so not all reported cash and short-term investments are freely deployable. [Microsoft Q1 FY2027 Form 10-Q, Note 2 “Accounts Receivable” and Note 4 “Investments”](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), pp. 10–12 (retrieved November 26, 2026).

R&D expense was $29.510 billion, $32.488 billion and $35.562 billion in FY2024–FY2026 and $36.463 billion TTM (S for fiscal years; D for TTM). Software-development costs are expensed until technological feasibility, normally shortly before release, and then capitalized and amortized; Microsoft does **not** separately disclose the amount capitalized. Contract-acquisition assets were immaterial. [Microsoft 10-K, Note 1 “Accounting Policies,” Research and Development and Contract Costs](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), pp. 57–58 (retrieved November 26, 2026).

### Working-capital convention

Working-capital investment is defined here as the negative of the cash-flow-statement changes in receivables, inventories, other current assets, accounts payable, unearned revenue and other current liabilities. It excludes cash, debt, income taxes and long-term assets/liabilities.

For example, FY2026’s components were:

> −$12.737bn − $0.461bn − $2.627bn + $5.268bn + $9.361bn + $6.847bn  
> = $5.651bn cash source, hence **−$5.651bn investment** (D).

The TTM calculation is:

> FY2026 −$5.651bn + September 2026 quarter −$4.820bn − September 2025 quarter −$3.597bn  
> = **−$6.874bn investment**, meaning a working-capital release (D).

This convention is seasonal and sensitive to large advance billings and collection timing. The unusually large OpenAI receivable is embedded in receivables and should not be separately deducted again.

### One-offs and normalization

OpenAI equity-method gains and losses are the only material items Microsoft quantifies sufficiently to normalize consistently. Their after-tax impacts on GAAP net income were:

- FY2024: $1.126 billion loss (S).
- FY2025: $3.620 billion loss (S).
- FY2026: $4.963 billion gain (S), primarily a dilution gain following OpenAI’s recapitalization.
- September 2025 quarter: $3.086 billion loss (S).
- September 2026 quarter: $0.207 billion gain (S).

The resulting TTM after-tax OpenAI impact is an $8.256 billion gain (D), and TTM net income excluding it is $134.375 billion (D). This normalization does not assert the investment is valueless; it separates volatile equity-method accounting from Microsoft’s consolidated operations. [Microsoft 10-K, Item 7 “Non-GAAP Financial Measures,” pp. 41–42](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Microsoft 10-Q, Item 2 “Non-GAAP Financial Measures,” pp. 35–36](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

Other identified items cannot be normalized precisely:

- FY2026 operating expenses included Xbox impairment and related expenses, but Microsoft did not disclose the amount (S). No operating-income adjustment has been made.
- FY2025 G&A benefited from divestiture gains, but the amount was not disclosed (S). No adjustment has been made.
- FY2024 acquisition cash outflow included the Activision Blizzard transaction. The cash-flow acquisition/intangible bucket was $69.132 billion, while the disclosed purchase price was $75.408 billion, including $12.976 billion of acquired cash and $21.969 billion of identified intangible assets (S). [Microsoft 10-K, Note 7 “Business Combinations,” pp. 69–70](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) (retrieved November 26, 2026).
- FY2026 revenue and operating income each benefited by approximately two percentage points from foreign exchange (S). No adjustment is made because foreign-currency exposure is recurring, not an isolated transaction.

## Debt, leases and contingent claims

At September 30, 2026 Microsoft reported $64.509 billion of cash, equivalents and short-term investments and $35.481 billion of senior debt at book value (S), creating $29.028 billion of net cash before leases (D). Senior debt face value was $41.269 billion and estimated fair value $29.3 billion (S). The $4.0 billion restricted short-term investment noted above means deployable net cash is lower than the simple balance-sheet calculation.

Senior-debt face maturities were $4.400 billion during the remainder of FY2027, zero in FY2028, $1.988 billion in FY2029, zero in FY2030, $0.500 billion in FY2031 and $34.381 billion thereafter (S). The obligations are senior unsecured. [Microsoft Q1 FY2027 Form 10-Q, Note 9 “Debt,” pp. 19–20](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

Recognized finance-lease liabilities were $70.973 billion and operating-lease liabilities $27.477 billion (S). Using book debt:

- Senior debt plus finance leases less cash = **$41.945 billion net debt** (D).
- Adding operating leases = **$69.422 billion net debt** (D).

Treating operating leases as debt is a modeling judgment; treating datacenter finance leases as debt is more compelling because they finance infrastructure assets. The figures above deliberately do not add the uncommenced $364.6 billion, which is undiscounted, partly conditional and not yet recognized.

| Year ending June 30 | Senior-debt face maturity (S) | Finance-lease gross payments (S) | Operating-lease gross payments (S) |
|---|---:|---:|---:|
| Remaining FY2027 | $4.400bn | $6.006bn | $5.088bn |
| FY2028 | $0.000bn | $8.163bn | $5.191bn |
| FY2029 | $1.988bn | $7.433bn | $4.010bn |
| FY2030 | $0.000bn | $7.323bn | $3.472bn |
| FY2031 | $0.500bn | $7.300bn | $3.081bn |
| Thereafter | $34.381bn | $59.021bn | $12.170bn |

Finance-lease gross payments total $95.246 billion before $24.273 billion of imputed interest; operating-lease payments total $33.012 billion before $5.535 billion of imputed interest (S). An additional **$364.6 billion of primarily datacenter leases had not commenced**, will begin between FY2027 and FY2034, run for one to 20 years and in some cases remain conditional (S). [Microsoft 10-Q, Note 12 “Leases,” pp. 20–22](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

Other claims that later stages should scenario-test rather than silently net against cash are:

- $30.6 billion of unrecognized tax benefits and other long-term income-tax liabilities (S).
- An IRS proposed adjustment seeking $28.9 billion plus penalties and interest for 2004–2013 transfer pricing; Microsoft disputes it (S).
- $582 million of accrued legal liabilities at September 30, 2026 and approximately $400 million of additional reasonably possible loss (S).
- LinkedIn’s appeal of the Irish Data Protection Commission’s targeted-advertising decision remains pending (S).

[Microsoft 10-Q, Note 10 “Income Taxes” and Note 13 “Contingencies,” pp. 20 and 22](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

## How the business earns money

### Reporting transition

FY2026 was reported through Productivity and Business Processes, Intelligent Cloud and More Personal Computing. In September 2026 Microsoft changed to two segments:

- **Agents and Infra:** Azure; Microsoft 365 cloud, GitHub, Copilots and security; productivity and server licenses; Dynamics, LinkedIn talent/sales and other industry solutions; and support services.
- **Devices and Consumer:** search and advertising, including LinkedIn advertising and premium subscriptions; Xbox; and Windows OEM and devices.

The September 2026 quarter and comparable prior quarter were recast, but Microsoft has not supplied full three-year annual histories under the new structure. Consequently, the required segment table retains the audited FY2026 structure. [Microsoft Q1 FY2027 Form 10-Q, Note 16 “Segment Information,” pp. 24–27](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

### Agents and Infra

September-quarter Agents and Infra revenue was $76.795 billion and operating income $40.558 billion (S), a derived 52.8% segment margin. Revenue increased 25%:

- Azure revenue grew 48%, driven by demand across workloads.
- Microsoft 365 cloud revenue grew 17%. Commercial revenue per user rose through Copilot, E5 and E7 upselling and GitHub Copilot usage; commercial seats rose 5%, led by small and medium businesses and frontline workers.
- Microsoft 365 Consumer cloud revenue grew 17%, with subscribers up 7%.
- Industry-solutions cloud revenue grew 10%.
- Productivity and server licensing declined 3% because of lower transactional purchasing.

Cost of revenue rose 35%, chiefly because of datacenter investment; the segment margin fell slightly as Azure mix more than offset platform efficiencies (S). [Microsoft Q1 FY2027 Form 10-Q, Item 2, “Agents and Infra,” pp. 32–34](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

The core earning mechanisms are:

- Azure is principally consumption-based IaaS and PaaS: compute, GPUs, storage, networking, databases, analytics, security and model/agent services.
- Microsoft 365 earns predominantly recurring per-user subscriptions, supplemented by usage-based services and on-premises licenses.
- Windows Server, SQL Server and related products earn volume-license, OEM and client-access-license revenue.
- Dynamics earns cloud subscriptions and on-premises licenses.
- LinkedIn Talent, Sales and Learning earn subscriptions; support and industry services earn service fees.

Microsoft does not disclose Azure dollar revenue, GPU versus non-GPU revenue, Azure gross profit, Microsoft 365 seat count, Copilot seat count or inference cost per user. That prevents customer-level unit economics from being established.

### Devices and Consumer

September-quarter Devices and Consumer revenue was $15.484 billion and operating income $5.357 billion (S), a derived 34.6% margin. Revenue declined 3%:

- Search and advertising rose 10%, or 12% excluding traffic-acquisition costs, from higher rate and volume across LinkedIn, Edge and Bing.
- Xbox declined 2%; content and services fell 2% as lower third-party content and Game Pass outweighed first-party growth, while hardware fell 14% on lower console volume.
- Windows OEM and devices declined 22% against the prior Windows 10 end-of-support cycle, with channel inventory reductions and weaker PC demand.

[Microsoft Q1 FY2027 Form 10-Q, Item 2, “Devices and Consumer,” pp. 33–34](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

Windows OEM revenue is primarily price multiplied by licenses preinstalled on new devices, with unit demand, device mix, Pro/non-Pro mix, OEM inventory and attachment rates as drivers. Xbox earns subscriptions, first- and third-party content sales, in-game revenue, advertising, cloud services and hardware sales. Search earns primarily advertising revenue driven by queries, engagement, revenue per search and distribution.

FY2026 product-line revenue illustrates relative scale: server products and cloud services $129.425 billion, Microsoft 365 Commercial $101.997 billion, Xbox $21.790 billion, LinkedIn $19.817 billion, Windows and Devices $17.084 billion and search advertising $15.176 billion (S). [Microsoft FY2026 Form 10-K, Note 18, product and service revenue table, p. 84](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) (retrieved November 26, 2026).

### Customers, distribution and concentration

Microsoft sells directly to multinational enterprises, public-sector organizations and smaller businesses, and indirectly through a global partner network, OEM preinstallation, resellers and digital marketplaces. Volume agreements integrate purchasing, deployment and support across product families. [Microsoft 10-K, Item 1, “Distribution, Sales and Marketing” and “Licensing Options,” pp. 10–11](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) (retrieved November 26, 2026).

No individual customer and no country other than the United States exceeded 10% of annual revenue in FY2024–FY2026 (S). Nevertheless, OpenAI represented:

- FY2026 related-party commercial-arrangement revenue of $24.1 billion, inclusive of revenue-sharing payments, or 7.3% of annual revenue (S/D).
- September 2026 quarter revenue of $10.0 billion, or 10.8% of quarterly revenue (S/D).
- Accounts receivable of $7.2 billion at September 30, 2026 (S).
- A Microsoft equity-method interest of approximately 24% on an as-converted basis and $13.0 billion of funding commitments, $12.0 billion funded (S).

[Microsoft Q1 FY2027 Form 10-Q, Note 1, “Investments,” pp. 8–9](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026). This related-party linkage is a judgmental credit-quality and demand-quality issue, even though the accounting disclosure complies with related-party rules.

Commercial remaining performance obligation was $677 billion, up 73%, with approximately 2.3 years’ weighted-average duration and about 30% expected to be recognized over the following twelve months (S). RPO supports contracted demand but requires judgment about variable consideration, renegotiation, customer mix and the inclusion of very large strategic counterparties. [Microsoft 10-Q, Note 11 “Unearned Revenue,” p. 20, and Item 2, p. 28](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (retrieved November 26, 2026).

### Suppliers and capacity

Datacenters depend on permitted land, predictable energy, networking equipment, servers, GPUs and other components. Microsoft states there are few qualified suppliers for some server and device components. Devices are manufactured by third parties. These dependencies can constrain volume and raise capital or operating costs even when end demand is strong. [Microsoft 10-K, Item 1, “Operations,” p. 9](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) (retrieved November 26, 2026).

## Industry position

### Cloud infrastructure

The UK Competition and Markets Authority’s final cloud investigation found that UK customers spent £10.5 billion on cloud services in 2024, with spending growing nearly 30% annually since 2020 (S). At the November 25, 2026 Bank of England market rate, this is approximately **$13.715 billion** (D). This is UK spending, not a global market estimate.

In the CMA’s UK+EEA geography, Microsoft and AWS each held 30–40% of IaaS supply in 2024; Microsoft held 20–30% of PaaS, AWS 10–20% and Google 5–10% (S). The CMA found significant sunk-capital barriers, lower average costs for scaled providers, service-breadth barriers and evidence that Microsoft’s and AWS’s positions were likely to endure. [CMA, “Cloud Services Market Investigation: Summary of final decision,” paragraphs 3–19, pp. 1–4](https://assets.publishing.service.gov.uk/media/688b20e6ff8c05468cb7b120/summary_of_final_decision.pdf) (retrieved November 26, 2026).

Microsoft’s own explanation of cloud scale is consistent: larger datacenters lower cost per unit, aggregated demand improves utilization and multi-tenancy reduces maintenance labor. [Microsoft 10-K, Item 1, “What We Offer,” p. 3](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) (retrieved November 26, 2026).

Competition remains substantial. AWS reported September-quarter sales of $45.984 billion, up 39%, operating income of $17.773 billion, and TTM sales of $161.382 billion (S). Microsoft reported Azure growth but not Azure sales, so a like-for-like global revenue comparison cannot be made. [Amazon, Q3 2026 results, Exhibit 99.1, “Segment Information” and supplemental metrics](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm) (retrieved November 26, 2026).

### Enterprise software

The CMA’s October 2026 proposed—not final—Strategic Market Status decision estimated:

- Microsoft global PC operating-system share at 70–80%.
- Productivity-suite revenue share at 70–80% in the UK and 60–70% globally.
- UK security-software share at 60–70%.
- UK server-OS revenue share at 70–80%.
- UK relational-database revenue share at 40–50%, versus Oracle at 30–40%.

It also found that 10,000–20,000 large UK customers buying across five Microsoft software activities produced 80–90% of Microsoft’s UK ecosystem revenue and spent over $600,000 on average. The CMA provisionally concluded that application compatibility, integration, familiarity, commercial bundles and switching costs support entrenched power and that expected developments were unlikely to eliminate it over the next five years. [CMA, “Proposed decision: Microsoft Business Software Ecosystem,” paragraphs 4.227–4.228, 5.23, 5.38, 5.73, 5.104, 5.126 and 5.205–5.210](https://assets.publishing.service.gov.uk/media/6ad250ed0f7b53973e02684b/Proposed_decision__1_.pdf) (retrieved November 26, 2026).

The CMA process remains provisional, with a statutory final-decision deadline of February 13, 2027. Its market ranges are regulator estimates for particular geographies, not Microsoft-reported global shares. They are strong evidence of present barriers but not proof that those barriers survive all AI or regulatory outcomes beyond ten years.

### Search and gaming counterevidence

Search is not counted as a current Microsoft moat. The U.S. Department of Justice reports that Google accounted for approximately 90% of U.S. search queries for years, and the federal court found unlawful maintenance of search and search-advertising monopolies. Remedies require data and syndication access that may help Bing, but they also establish Microsoft’s historically weak position. [U.S. Department of Justice, “Department of Justice Wins Significant Remedies Against Google,” facts and remedies, paragraphs following the September 2, 2025 release](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google) (updated April 15, 2026; retrieved November 26, 2026).

Xbox has valuable content and a platform network, but FY2026 Xbox revenue declined 7%, the September 2026 quarter declined 2%, Game Pass declined in the latest quarter, hardware units fell and FY2026 contained an undisclosed impairment. The evidence does not yet establish a durable economic barrier strong enough to classify alongside enterprise software, Azure or LinkedIn.

## Management and governance

Satya Nadella has been CEO since February 2014 and chair since June 2021. Amy Hood has been CFO since 2013; Brad Smith is vice chair and president; Judson Althoff has led Microsoft’s commercial business since October 2025. This is a long-tenured team through the cloud transition. [Microsoft FY2026 Form 10-K, “Information About Our Executive Officers,” pp. 11–12](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) (retrieved November 26, 2026).

Eleven of twelve director nominees are independent. Sandra Peterson is lead independent director with authority over executive sessions, CEO evaluation and succession planning, board agendas and independent advisers. The CEO/chair combination still concentrates leadership authority, but these powers provide meaningful independent counterweight. [Microsoft 2026 Proxy Statement, “Board Leadership,” pp. 1–3](https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/d61756ddef14a.htm) (retrieved November 26, 2026).

More than 95% of Nadella’s target compensation was performance-based; all his target equity was performance stock rather than time-based equity, with a relative-TSR modifier. FY2026 cash incentives emphasized revenue and operating-income targets. [Microsoft 2026 Proxy, “Performance-Based Pay and Goal Setting” and “Fiscal Year 2026 Compensation Program Design,” pp. 37–42](https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/d61756ddef14a.htm) (retrieved November 26, 2026).

**Judgment:** equity and TSR exposure create substantial shareholder alignment, but revenue and operating-income measures do not by themselves enforce a return-on-invested-capital threshold. That matters when infrastructure additions and long-dated lease commitments are growing much faster than revenue.

## Regulation and legal risks affecting cash flow

The European Commission made Microsoft’s Teams remedies legally binding in September 2025. Microsoft must offer lower-priced professional suites without Teams, let long-term customers move to those suites, provide interoperability and support data export. The Commission had preliminarily found Microsoft dominant in worldwide professional SaaS productivity applications and considered the prior Teams tie abusive. [European Commission, “Commission accepts commitments offered by Microsoft to address competition concerns related to Teams,” pp. 1–2](https://ec.europa.eu/commission/presscorner/api/files/document/print/en/ip_25_2048/IP_25_2048_EN.pdf) (retrieved November 26, 2026).

Windows PC OS and LinkedIn are already designated gatekeeper services under the EU Digital Markets Act. A November 2025 investigation is assessing whether Azure should also be designated and examining interoperability, data access, tying, bundling and contractual terms. [European Commission, “EU Citizens Q&A—Digital Markets Act,” Microsoft and cloud-investigation sections](https://digital-markets-act.ec.europa.eu/citizens-and-whistleblower-portal/eu-citizens-qa_en) (retrieved November 26, 2026).

The UK CMA’s proposed Microsoft Business Software Ecosystem designation could lead to conduct requirements affecting bundling, interoperability and switching. This is not final and should not be treated as an existing remedy. These actions chiefly threaten the commercial mechanisms that reinforce customer captivity; they do not remove Microsoft’s installed workflows or compatibility base immediately.

## Evidence limitations and disagreements

- Actual D&A is rounded because Microsoft separately reports depreciation and amortization only to the nearest $0.1 billion; the cash-flow “D&A and other” line is more precise but contaminated by “other.”
- Microsoft does not disclose Azure revenue, Azure gross margin, AI revenue, GPU utilization, Copilot seats, inference cost or customer-level retention. This prevents direct calculation of AI infrastructure return or Copilot unit economics.
- FY2027’s segment reorganization has only quarterly recast history. The FY2026 segment table is audited but no longer matches current management reporting.
- OpenAI revenue is disclosed inclusive of revenue-sharing payments. The filing does not disaggregate gross Azure consumption, revenue share, cash collections, contract duration or independent end-customer demand.
- The Xbox impairment and FY2025 divestiture gains are unquantified, preventing complete operating normalization.
- The CMA cloud decision is final but geographically limited to UK+EEA supply shares. Its business-software decision is provisional. Neither establishes a global market value.
- The $364.6 billion of uncommenced leases is not a present-value liability disclosure, and some contracts are conditional. Adding the headline amount directly to debt would overstate current debt; ignoring it would understate capacity commitments.
- No separately disclosed capitalized-software or capitalized-R&D amount is available.

## Source register

All sources were retrieved November 26, 2026.

1. [Microsoft Corporation, FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), filed July 29, 2026: cover; Item 1, pp. 3–12; Item 7, pp. 36–48; Item 8 financial statements, pp. 50–54; Notes 1, 6–9, 12–15 and 18, pp. 55–84.
2. [Microsoft Corporation, Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), filed October 28, 2026: cover; statements, pp. 3–7; Notes 1, 2, 4, 6, 8–13 and 16, pp. 8–27; Item 2, pp. 28–41.
3. [Microsoft Corporation, 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/d61756ddef14a.htm): Board Leadership, pp. 1–3; executive-compensation design, pp. 35–42.
4. [UK CMA, “Cloud Services Market Investigation: Summary of final decision”](https://assets.publishing.service.gov.uk/media/688b20e6ff8c05468cb7b120/summary_of_final_decision.pdf), July 31, 2025, paragraphs 1–22, pp. 1–4.
5. [UK CMA, “Proposed decision: Microsoft Business Software Ecosystem”](https://assets.publishing.service.gov.uk/media/6ad250ed0f7b53973e02684b/Proposed_decision__1_.pdf), October 2026, paragraphs 4.227–4.228, 5.23–5.210 and 7.3–7.10.
6. [European Commission, Microsoft Teams commitments](https://ec.europa.eu/commission/presscorner/api/files/document/print/en/ip_25_2048/IP_25_2048_EN.pdf), September 12, 2025, pp. 1–2.
7. [European Commission, Digital Markets Act Q&A](https://digital-markets-act.ec.europa.eu/citizens-and-whistleblower-portal/eu-citizens-qa_en), Microsoft and cloud-investigation sections.
8. [U.S. Department of Justice, Google search remedies](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google), September 2, 2025, updated April 15, 2026, facts and remedies.
9. [Amazon.com, Q3 2026 results, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm), segment information and supplemental AWS metrics.
10. [Bank of England, Daily spot exchange rates against Sterling](https://www.bankofengland.co.uk/boeapps/database/Rates.asp), November 25, 2026, U.S. Dollar row.

The tables below use **S**, **D** and **J** as defined at the beginning. “Investment” is positive when it consumes cash and negative when it releases cash. D&A is approximate due to source rounding. “Infrastructure additions” equals cash capex plus finance-lease right-of-use additions and is not a GAAP subtotal.

### Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period end | Sep. 30, 2026 | Jun. 30, 2026 | Jun. 30, 2025 | Jun. 30, 2024 |
| Revenue | $346.445bn (D) | $331.839bn (S) | $281.724bn (S) | $245.122bn (S) |
| Revenue growth | 15.1% versus comparable prior TTM (D; quarterly bridge) | 17.79% (D) | 14.93% (D) | — |
| Operating income | $163.191bn (D) | $155.237bn (S) | $128.528bn (S) | $109.433bn (S) |
| Operating margin | 47.10% (D) | 46.78% (D) | 45.62% (D) | 44.64% (D) |
| GAAP net income | $142.631bn (D) | $133.749bn (S) | $101.832bn (S) | $88.136bn (S) |
| OpenAI after-tax impact included in net income | $8.256bn gain (D) | $4.963bn gain (S) | $3.620bn loss (S) | $1.126bn loss (S) |
| Net income excluding OpenAI impact | $134.375bn (D) | $128.786bn (D/S company reconciliation) | $105.452bn (D/S) | $89.262bn (D/S) |
| D&A | approximately $42.500bn (D) | approximately $39.000bn (D) | approximately $28.000bn (D) | approximately $20.000bn (D) |
| Cash flow from operations | $195.878bn (D) | $182.935bn (S) | $136.162bn (S) | $118.548bn (S) |
| Cash capex | $135.921bn (D) | $115.948bn (S) | $64.551bn (S) | $44.477bn (S) |
| Finance-lease additions | $20.653bn (D) | $24.608bn (S) | $20.511bn (S) | $11.633bn (S) |
| Cash capex + finance-lease additions | $156.574bn (D) | $140.556bn (D) | $85.062bn (D) | $56.110bn (D) |
| Working-capital investment | $(6.874)bn release (D) | $(5.651)bn release (D) | $1.387bn investment (D) | $(6.205)bn release (D) |
| Stock-based compensation | $12.556bn (D) | $12.405bn (S) | $11.974bn (S) | $10.734bn (S) |
| R&D expense | $36.463bn (D) | $35.562bn (S) | $32.488bn (S) | $29.510bn (S) |
| Acquisitions, divestitures and purchases of intangible/other assets, net cash use | $1.562bn (D) | $1.743bn (S) | $5.978bn (S) | $69.132bn (S) |
| Other investing cash use, principally component-purchase facilitation | $26.601bn (D) | $19.861bn (S) | $(2.317)bn inflow (S) | $1.298bn (S) |
| Capitalized software/R&D | Not separately disclosed | Not separately disclosed | Not separately disclosed | Not separately disclosed |
| CFO less cash capex | $59.957bn (D) | $66.987bn (D) | $71.611bn (D) | $74.071bn (D) |
| Current diluted share-count proxy | 7.446bn quarter-average shares (S) | — | — | — |
| Spot basic shares | 7.426194552bn at Oct. 22, 2026 (S) | — | — | — |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Productivity and Business Processes | Microsoft 365 commercial and consumer subscriptions and licenses; Copilot; security and compliance; LinkedIn talent, sales, premium and advertising products; Dynamics subscriptions and licenses. Driven by seats, revenue per user, cloud migration, usage and advertising engagement. | $139.996bn (S) | $120.810bn (S) | $83.879bn (S); 59.9% margin (D) |
| Intelligent Cloud | Azure consumption, including AI/GPU and conventional compute, storage, networking, databases and security; GitHub; server and developer licenses; support and industry services. Driven by consumption, workloads, licenses and service engagements. | $137.791bn (S) | $106.265bn (S) | $56.972bn (S); 41.3% margin (D) |
| More Personal Computing | Windows OEM licenses and devices; Xbox subscriptions, content, advertising and hardware; Bing, Edge and partner search advertising. Driven by PC units/mix, console units, users, content, subscriptions, queries and ad rates. | $54.052bn (S) | $54.649bn (S) | $14.386bn (S); 26.6% margin (D) |
| Unallocated costs | None reported separately. Microsoft allocates corporate legal, IT, HR, finance, field selling, facilities, support, severance and shared AI infrastructure/training costs to segments. | $0.000bn (D) | $0.000bn (D) | $0.000bn (D) |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Enterprise software and identity ecosystem | Agents and Infra / whole company | Customer captivity | Supports renewals, premium-seat upselling, cross-selling and high software margins across Microsoft 365, Windows, Entra, security, SQL Server and Dynamics. | Application compatibility, user familiarity, accumulated data and workflows, identity integration, partner skills, enterprise agreements and switching costs. CMA evidence shows high shares and customers buying across multiple linked activities. | Binding unbundling/interoperability remedies materially reduce switching costs; browser/AI agents make underlying applications and OS interchangeable; or a rival stack achieves comparable compatibility and enterprise acceptance. | Structural (J), with moderate confidence because regulator evidence directly supports five years, not the full period beyond year 10. |
| Hyperscale cloud infrastructure | Azure / Agents and Infra | Cost and scale | Lower unit cost, better capacity utilization, service breadth and ability to serve large global or AI workloads. | Sunk datacenters, networks, power access, accelerators, software tooling, security/compliance and utilization economies. CMA identifies substantial capital barriers and lower average costs at scale. | Workload portability and commoditized compute eliminate utilization/service-breadth advantages; rivals consistently achieve lower cost; energy/chip constraints prevent efficient scaling; or capacity returns remain below capital cost. | Structural (J). |
| LinkedIn professional graph | LinkedIn; split between Agents and Infra and Devices and Consumer | Strategic position | Supports recruiting, sales, premium subscriptions and targeted advertising using professional identity and relationship data. | Two-sided network of professionals, employers, recruiters and advertisers; accumulated profiles and employment histories; integrations with enterprise workflows. | Persistent user/recruiter multi-homing makes the graph non-unique; privacy rules prevent useful targeting; or a new network becomes the primary professional identity layer. | Structural (J), but smaller and more regulation-sensitive than the enterprise-software moat. |
| OpenAI technology and commercial relationship | Agents and Infra / whole company | Scarce resources and know-how | Provides contractual model/IP access, product integration, revenue sharing and Azure-related demand. | Existing investment, integration work, contractual rights to OpenAI IP/models/infrastructure and accumulated deployment know-how. | OpenAI loses model leadership; rights or commercial terms change; competing/open models become equivalent; or OpenAI distributes models broadly enough that access is no longer scarce. AWS now offers OpenAI models, which argues against permanent exclusivity. | Outcome-dependent (J). |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What return will the AI infrastructure program earn? | TTM cash capex plus finance-lease additions was $156.574bn; another $364.6bn of primarily datacenter leases had not commenced. Azure grew 48%, but Microsoft Cloud gross margin was 66% and Azure dollars/profit are undisclosed. | Azure revenue and gross profit split between GPU and non-GPU workloads; capacity utilization, pricing, depreciation and cohort-level cash returns; annual commencement schedule for datacenter leases. |
| How independent and collectible is OpenAI-related demand? | OpenAI generated $10.0bn of quarterly related-party revenue, inclusive of revenue-sharing payments, and owed $7.2bn; Microsoft owns approximately 24% and has funded $12.0bn. | Contract terms, cash collections, revenue-share mechanics, renewal duration, OpenAI’s independently funded customer revenue and disclosure of OpenAI’s share of RPO. |
| Is Copilot producing attractive unit economics or mainly supporting suite retention? | Microsoft 365 revenue per user rose and commercial seats grew 5%, but paid Copilot seats, retention, usage and inference costs are absent. | Paid-seat counts, ARPU, gross retention, net expansion, usage per seat and inference/support cost per active user. |
| How much of the $677bn commercial RPO is firm, diversified demand? | RPO grew 73%, has a 2.3-year weighted duration and only about 30% is expected within twelve months. Estimation includes variable consideration and possible renegotiation. | Counterparty concentration, product composition, cancellation rights, minimum consumption obligations and cash-deposit terms. |
| Will regulators materially weaken bundling and switching barriers? | EU Teams remedies are binding; Windows and LinkedIn are DMA gatekeepers; Azure is under investigation; the CMA business-software designation is proposed but not final. | Final CMA decision and conduct requirements, Azure DMA outcome, enforcement experience under Teams commitments, and measurable changes in churn or pricing. |
| Can enterprise software captivity survive beyond ten years as AI agents alter workflows? | Current market shares, compatibility, integration and switching-cost evidence are strong; the CMA sees no development likely to eliminate power over five years, but Microsoft itself argues AI could lower migration friction. | Adoption and retention data for third-party agents, changes in underlying application usage, interoperability standards and evidence of large enterprises replacing rather than supplementing Microsoft products. |
| What is the normalized earning power of Xbox? | FY2026 Xbox revenue fell 7%; the latest quarter fell 2%, including lower Game Pass and hardware, and FY2026 included an unquantified impairment. | Impairment amount, active users, Game Pass subscribers and churn, title-level economics, content amortization and segment cash return on the Activision purchase price. |
| Are server useful lives and reported depreciation keeping pace with AI-hardware obsolescence? | Servers, network equipment and software cost reached $244.840bn at September 30, 2026; depreciation rose sharply, but accelerator cohort lives and residual values are not disclosed. | Asset-life policy by hardware cohort, impairment history, refresh cycles, resale values and realized utilization before retirement. |
| How should historical segment economics map into the new two-segment structure? | Microsoft recast only FY2027 and its comparable quarter into Agents and Infra and Devices and Consumer; the audited FY2026 history remains in three segments. | Full annual recast of FY2024–FY2026 revenue, gross profit, operating expenses, assets and infrastructure allocation under the new structure. |