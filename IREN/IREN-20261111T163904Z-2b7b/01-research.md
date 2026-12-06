# IREN Limited — Research

All monetary amounts are USD unless stated otherwise. **Sourced fact**, **derived**, and **judgment** identify the evidence status. All online sources were retrieved **November 11, 2026 at 10:50 CST**. No market quote, analyst estimate, price target, consensus forecast, or reverse DCF was used.

## Research conclusion

IREN is no longer economically comparable with its historical Bitcoin-mining business. It is undertaking a rapid, debt-, equity-, and customer-prepayment-funded conversion into a vertically integrated AI cloud operator. The key established assets are its operating/grid-connected campuses, signed multi-year customer contracts, and contract-specific project financing. The larger development pipeline, vertical integration, NVIDIA relationship, and construction capability remain important but do not yet satisfy the required moat test.

The financial baseline is unusually distorted:

- TTM revenue is **$695.0 million**, but TTM capex is **$9.050 billion**.
- TTM net loss is **$1.351 billion**, including miner impairments, held-for-sale remeasurement, derivative volatility, and conversion costs.
- TTM operating working capital supplied **$2.269 billion**, principally because customer advances increased deferred revenue; that is financing from customers, not recurring operating margin.
- A mechanical owner-cash bridge produces positive cash only because it includes **$9.484 billion of net borrowing** and the working-capital release. It is not normalized owner cash flow.
- At September 30, debt principal was **$10.041 billion**, finance leases were **$311 million**, unrestricted cash was **$3.522 billion**, and restricted cash was **$2.256 billion**.
- Three AI customers supplied **70%** of Q1 FY2027 revenue. Microsoft and NVIDIA represented a substantial majority of contracted revenue before later contracts.
- Management’s current more-than-$4 billion ARR target is fully contracted and described as funded, but commissioning, testing, and acceptance were delayed to January 2027 and may extend to February. Management separately expects **$15 billion** of remaining FY2027 capex, of which **$6 billion** depends on financing, prepayments, data-center financing, or corporate sources that remain subject to market conditions. This is company guidance, not an adopted forecast. [IREN, “Q1 FY27 Results,” pp. 1–3 and notes 3–12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm)

The principal unanswered valuation question is therefore not whether the announced backlog is large. It is how much of that backlog converts into accepted, revenue-producing capacity with returns above the full cost of GPUs, data centers, refresh capex, financing, SBC, and customer-performance obligations.

## Valuation date and security

- **Valuation date:** November 11, 2026, read from PowerShell `Get-Date` in America/Chicago.
- **Legal issuer:** IREN Limited, an Australian corporation.
- **Security:** ordinary shares, no par value.
- **Ticker and market:** IREN on the **Nasdaq Global Select Market**. The latest 10-Q cover reports 424,357,381 ordinary shares outstanding on October 30, 2026 and two B Class shares. [IREN Q1 FY2027 Form 10-Q, cover page](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer); [IREN 2026 Form 10-K, Item 5](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

The valuation is tied to the publicly traded ordinary shares. The two unlisted B Class shares have no economic rights but confer enhanced founder voting rights.

## Baseline financial inputs

### TTM bridge

TTM equals FY2026 plus Q1 FY2027 less Q1 FY2026. The interim filing rounds monetary values to the nearest $1 million, so the TTM amounts should not be treated as more precise than approximately $1 million.

| $ millions | FY2026 | Q1 FY2027 | Q1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 707.007 | 228 | 240 | **695.007** |
| Net income/(loss) | (702.621) | (263) | 385 | **(1,350.621)** |
| D&A | 417.729 | 148 | 85 | **480.729** |
| Capex | 4,440.660 | 4,889 | 280 | **9,049.660** |
| Working-capital investment | (1,832.518) | (485) | (49) | **(2,268.518)** |
| SBC expense | 205.023 | 106 | 72 | **239.023** |

Facts come from the filed statements of operations and cash flows. Capex is cash paid for PP&E, computer hardware, and intangibles. Working-capital investment is the negative of the cash-flow effect from receivables, payables/accruals, other operating assets and liabilities, deferred revenue, and operating prepayments; taxes and leases are excluded. Thus a negative investment is a cash source. [IREN 2026 Form 10-K, Consolidated Statements of Operations and Cash Flows, pp. F-6 and F-10](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [IREN Q1 FY2027 Form 10-Q, Statements of Operations and Cash Flows](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)

The arithmetic was reproduced with decimal calculations in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261111T163904Z-2b7b/workings/01-research-baseline.ps1).

### Owner-cash diagnostic

The policy bridge is normalized net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing. Before normalization, the mechanical TTM bridge is:

```text
Net loss                                      (1,350.621)
+ D&A                                            480.729
- capex                                       (9,049.660)
- working-capital investment                  +2,268.518
- other investing prepayments/deposits          (540.439)
+ net borrowing                                9,484.466
                                               ---------
Mechanical, unnormalized owner cash            1,292.993
```

This **$1.293 billion derived amount is not normalized owner cash flow**. It is positive only because new borrowing and customer advances exceeded capex and losses. Equity issuance is excluded from net borrowing. FY2026 net borrowing was $7.179 billion and Q1 FY2027 was $2.305 billion, derived from filed debt proceeds and principal/finance-lease repayments. The later model must normalize earnings and ensure debt is counted once.

### Five-year history

FY2023–FY2026 use US GAAP. FY2022 uses IFRS because IREN did not provide a US-GAAP recast for that year. FY2022 “operating margin” is the filed result before interest, foreign exchange, and tax and is only a comparability proxy.

| Fiscal year | Revenue $m | Operating margin | Net margin | D&A/revenue | Cash capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 59.037 | 0.5% | (711.0%) | 13.1% | 498.4% | (10.7%) | 23.5% |
| 2023 | 75.509 | (208.2%) | (227.6%) | 40.6% | 153.7% | (10.3%) | 19.0% |
| 2024 | 187.192 | (14.5%) | (15.4%) | 27.0% | 256.4% | (5.6%) | 12.6% |
| 2025 | 501.023 | 3.5% | 17.4% | 36.2% | 274.0% | 1.5% | 8.5% |
| 2026 | 707.007 | (148.0%) | (99.4%) | 59.1% | 628.1% | (259.2%) | 29.0% |

The FY2025 profit includes large unrealized financial-instrument gains and therefore is not evidence of a normalized positive operating cycle. FY2026’s large negative working-capital investment was principally customer prepayments recorded as deferred revenue. [IREN 2025 Form 10-K, pp. F-4–F-6 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000063/iren-20250630.htm); [IREN 2026 Form 10-K, pp. F-6–F-10](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [IREN 2024 Form 20-F, pp. 95–102 and F-48](https://www.sec.gov/Archives/edgar/data/1878848/000162828024038677/iren-20240630.htm)

### Segment history

The reported “cash gross margin” excludes D&A and, under the Q1 presentation, site-level costs. It therefore is not a full economic gross margin or ROIC.

| Period | AI revenue $m | AI cash gross margin | Bitcoin revenue $m | Bitcoin cash gross margin |
|---|---:|---:|---:|---:|
| FY2023 | — | n/m | 75.509 | 47.8% |
| FY2024 | 3.105 | 87.8% | 184.087 | 52.9% |
| FY2025 | 16.394 | 92.0% | 484.629 | 67.5% |
| FY2026 | 128.795 | 86.9% | 578.212 | 64.9% |
| Q1 FY2027 | 200 | 86.0% | 28 | 35.7% |

Q1 FY2027 AI Cloud Services revenue was $135 million at an 87.4% margin before D&A, while AI Cloud Lease revenue was $65 million at an 83.1% margin. Total company D&A was $148 million and SG&A plus R&D was $224 million during the same quarter. [IREN Q1 FY2027 Form 10-Q, Note 3 and statement of operations](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)

### Current company guidance

Management currently states:

- More than **$4 billion of contracted ARR** is targeted to be operational by January 31, 2027 and may extend to the end of February.
- The related **0.3 GW IT program** is described as fully funded, subject to financing conditions, escrow releases, and availability periods.
- The broader target is **0.8 GW by calendar year-end 2027**.
- Remaining FY2027 capex is approximately **$15 billion**: $9 billion from cash, committed GPU financing, and prepayments, and $6 billion from targeted financing and other sources subject to market conditions.
- The latest signed five-year contract was described as approximately **$22 million annual revenue per IT-MW**, with customer prepayment covering 90% of associated GPU capex; a short-term contract was approximately $40 million per IT-MW.
- ARR is GPU/hour price multiplied by 8,760 hours, plus storage and ancillary revenue. It is not GAAP revenue and recognized revenue can be materially lower.

These are company targets and definitions, not research-stage assumptions. [IREN, “Q1 FY27 Results,” pp. 1–5](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm)

### Non-recurring and normalization items

Amounts below are sourced facts unless marked derived. Expenses/losses are shown as positive potential normalization adjustments; gains would reduce normalized earnings.

| Period | Item and statement line | Amount $m | Treatment issue |
|---|---|---:|---|
| TTM | Impairment of assets | **624.805 derived** | Miner and displaced-infrastructure write-downs |
| TTM | Decrease in fair value of assets held for sale | **131.622 derived** | Bitcoin-miner exit |
| TTM | Net loss on PP&E disposals | **16.908 derived** | Damaged/displaced equipment |
| TTM | Debt-conversion inducement expense | **111.799 derived** | Financing transaction |
| TTM | Unrealized financial-instrument loss | **134.459 derived** | Capped-call/derivative valuation; highly period-sensitive |
| TTM | Realized financial-instrument loss | **3.269 derived** | Derivatives/options |
| TTM | Capped-call and acquisition transaction costs | **about 19.2 derived** | Identified non-operating expansion transactions |
| FY2026 | Impairments | 638.805 | Principally miners plus IT/electrical and data-center assets displaced by AI conversion |
| FY2026 | Held-for-sale fair-value loss | 110.622 | Miner exit |
| FY2026 | PP&E disposal loss | 24.908 | Primarily damaged equipment |
| FY2026 | Debt-conversion inducement | 111.799 | Convertible-note repurchase/conversion |
| FY2026 | Unrealized financial-instrument gain | (558.541) | Capped calls and related instruments |
| FY2026 | Capped-call transaction costs | 10.907 | Other operating expense |
| FY2026 | Acquisition professional fees | 4.250 | Other operating expense |
| FY2025 | NYDIG settlement provision | 20.000 | Partly offset in the same line by a $13.4m GST-contingency reversal |
| FY2025 | Impairment | 7.223 | S19j Pro miners |
| FY2025 | Held-for-sale fair-value loss | 2.160 | Miners |
| FY2025 | PP&E disposal gain | (4.002) | Bitmain miner exchange |
| FY2025 | Unrealized financial-instrument gain | (77.518) | Derivative valuation |
| FY2025 | Partial debt-extinguishment gain | (9.093) | Financing item |
| FY2025 | Capped-call transaction costs | 4.242 | Other operating expense |
| FY2025 | Theft loss / deposit write-off | 1.724 / 1.548 | Specific losses |
| FY2025 | Insurance income | (1.699) | Theft-related recovery |
| FY2024 | Unrealized financial-asset loss | 3.448 | Electricity contract |
| FY2024 | Realized financial-asset gain | (4.121) | Electricity resale |
| FY2024 | Securities-litigation costs | 1.700 | Identified one-off professional fees |
| FY2023 | Impairment | 105.172 | $90.5m miners, $13.0m hardware prepayments, $1.1m development assets, $0.6m goodwill |
| FY2023 | PP&E disposal loss | 6.628 | Miner and other-asset disposals |
| FY2023 | Subsidiary deconsolidation gain | (3.258) | Non-recourse SPVs |
| FY2023 | Finance expense | 16.207 | Included SPV debt interest and late fees that did not recur after deconsolidation |
| FY2022 | Embedded-derivative fair-value loss | 390.743 | Hybrid financing derivative |
| FY2022 | Impairment | 0.167 | Asset impairment |

Tax effects cannot be normalized reliably from the disclosed totals alone. The later model should tax-effect only adjustments for which deductibility and jurisdiction can be supported. [IREN 2026 Form 10-K, pp. 114–117 and Notes 7–8](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [IREN 2025 Form 10-K, Notes 6 and 24](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000063/iren-20250630.htm); [IREN 2024 Form 20-F, pp. 95–98 and Note 8](https://www.sec.gov/Archives/edgar/data/1878848/000162828024038677/iren-20240630.htm)

### Balance sheet and excess assets

At September 30, 2026:

| Item | Amount $m | Evidence status and treatment |
|---|---:|---|
| Unrestricted cash | 3,522 | Sourced fact |
| Restricted cash | 2,256 | Sourced; excluded from excess assets because debt and letter-of-credit arrangements restrict withdrawal |
| Minimum operating cash | 1,000 | Judgment |
| Excess unrestricted cash | **2,522** | Derived from $3,522m − $1,000m |
| Assets held for sale | 70 | Sourced; principally miners, measured with Level 3 inputs |
| Capped-call derivative assets | 384 | Sourced; count only together with the corresponding convertible-note treatment |
| Interest-rate-swap assets | 26 | Sourced; tied to debt rather than independent surplus assets |

The $1 billion minimum cash judgment reflects the step-change in scale, $118 million of Q1 cash operating expense before SBC, $18.947 billion of capital commitments, and financing conditions. Although $2.522 billion is arithmetically above that minimum, it is economically committed to the construction program unless IREN reduces spending or replaces it with financing. Restricted cash is not excess. [IREN Q1 FY2027 Form 10-Q, balance sheet, Notes 11, 13, 19 and 24](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)

### Debt and maturities

| Instrument | Principal $m | Effective rate | Final maturity |
|---|---:|---:|---|
| 2029 convertible notes | 233 | 4.22% | Dec. 2029 |
| 2030 convertible notes | 212 | 3.87% | June 2030 |
| 2031 convertible notes | 1,000 | 0.37% | July 2031 |
| 2032 convertible notes | 1,150 | 0.45% | June 2032 |
| June 2033 convertible notes | 1,150 | 1.18% | June 2033 |
| December 2033 convertible notes | 3,000 | 1.18% | Dec. 2033 |
| GPU Financing 2.0 | 947 funded | 10.70% effective | May 2029 |
| GPU Financing 3.0 | 355 | 10.38% effective | Aug. 2029 |
| DDTL facility | 409 | 7.22% | Dec. 2031 |
| US private-placement notes | 1,571 | 7.09% | Dec. 2031 |
| Other debt | 14 | Various | 2027–2029 |
| **Total principal** | **10,041** |  |  |
| Finance leases | **311** | 9.9% weighted average | Principally FY2027–FY2029 |

Aggregate principal maturities are $723 million in the rest of FY2027, $1.059 billion in FY2028, $821 million in FY2029, $733 million in FY2030, $274 million in FY2031, and $6.431 billion thereafter. Debt carrying value after $144 million of issuance costs was $9.897 billion. The conversion trigger for the 2029 and 2030 notes had been met at September 30. [IREN Q1 FY2027 Form 10-Q, Note 19](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)

### Shares

The selected valuation denominator is **456,077,478 diluted ordinary shares**, a judgment derived from:

```text
424,357,381 ordinary shares outstanding at October 30, 2026
+31,720,097 anti-dilutive RSUs disclosed for Q1 FY2027
-----------
456,077,478 baseline diluted shares
```

This excludes:

- 5,050,763 options because the filing does not support a treasury-stock incremental count without using the market quote;
- 30 million NVIDIA investment rights at a $70 exercise price because vesting depends on GPU deliveries and regulatory conditions;
- 127,225,107 shares underlying convertible notes because the baseline retains the notes as debt. A later conversion treatment must replace debt with shares rather than count both;
- capped-call offsets, which apply only within their respective strike caps and should be modeled together with the convertible notes.

[IREN Q1 FY2027 Form 10-Q, cover and Note 22 EPS table](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)

## Company investigation

### Business model

IREN owns and operates three layers:

1. **Data centers:** land, grid connections, substations, buildings, cooling, and electrical systems.
2. **Compute:** GPUs, CPUs, servers, storage, and high-speed networking.
3. **Software and support:** workload provisioning, orchestration, monitoring, lifecycle management, and enterprise support, expanded through the Mirantis acquisition.

AI customers include hyperscalers, frontier laboratories, AI developers, enterprises, and channel partners. Contracts are primarily reserved multi-year capacity arrangements specifying capacity, hardware, pricing, service levels, prepayments, construction and acceptance dates, and ramp periods. Revenue begins only when capacity is delivered, commissioned, placed in service, and accepted where applicable. [IREN 2026 Form 10-K, Business, pp. 12–16; MD&A, pp. 109–112](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

Accounting follows the contract substance:

- Managed cloud/service obligations are recognized under ASC 606.
- Dedicated hardware arrangements whose lease component predominates are operating leases under ASC 842.
- Mirantis subscriptions and services generally have 30–90-day payment terms.
- AI Cloud Services and lease customers generally have payment terms of 30 days or less.

At September 30, ASC 606 remaining performance obligations were $6.347 billion and remaining aggregate lease contract value was $13.957 billion. Of the ASC 606 amount, $1.529 billion was expected within 12 months, $1.652 billion in months 13–24, and the rest in months 25–60. The company’s $20.3 billion “backlog” includes these amounts and other management estimates subject to delivery and availability requirements. [IREN Q1 FY2027 Form 10-Q, Note 15](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)

Bitcoin mining supplied 82% of FY2026 revenue but only 12% in Q1 FY2027. IREN contributes hashrate to three pools, receives daily block rewards and transaction fees, and normally sells Bitcoin within one day. Its economics are driven by Bitcoin price, network difficulty, global hashrate, miner efficiency, uptime, and electricity. Management aims to have substantially completed the transition away from mining by December 31, 2026. [IREN 2026 Form 10-K, Business, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

The few decisive owner-cash drivers are accepted IT MW, revenue per IT MW, uptime and service credits, electricity and site operating cost, GPU/data-center capex, GPU useful life and refresh cost, customer prepayments, financing cost, and dilution.

### Industry and competitors

IREN identifies:

- Hyperscalers: AWS, Google Cloud, Microsoft Azure, and Oracle Cloud.
- Specialized AI clouds: CoreWeave, Nebius, Crusoe, Lambda, Nscale, SpaceX, and others.
- Data-center developers and infrastructure owners competing for land, grid connections, equipment, contractors, labor, and capital.
- Customers that may substitute their own internal compute capacity.

Competition operates at every infrastructure layer. IREN acknowledges that many competitors have greater capital, longer cloud histories, larger customer bases, stronger distribution, and broader IP portfolios. It also reports increasing entrant numbers and pricing pressure. [IREN 2026 Form 10-K, “Our Competition,” pp. 16–17 and Risk Factors, pp. 31–59](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

Audited market shares are unavailable because providers define AI cloud, colocation, committed capacity, and backlog differently, and several important rivals are private. The evidence does establish IREN’s relative scale:

| Provider | Primary-source operating evidence | Meaning |
|---|---|---|
| IREN | FY2026 AI revenue $128.8m; Q1 FY2027 AI revenue $200m | Rapid growth from a small base |
| CoreWeave | FY2025 revenue $5.1bn; 98% of Q2 FY2026 revenue from committed contracts; $4.0bn accumulated deficit at June 2026 | Far larger specialized-cloud revenue base, also capital-intensive and concentrated |
| Nebius | Q2 FY2026 group revenue $582m and company-reported 50% AI-cloud adjusted EBITDA margin | Larger quarterly revenue; non-GAAP margin not directly comparable |
| Hyperscalers | IREN identifies them as competitors and customers; AI-only market shares are not separately reported | Greater internal capital, customer reach, and substitution capacity |

[CoreWeave 2025 Form 10-K and Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [Nebius Q2 2026 shareholder materials furnished on Form 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm)

Entry is constrained by grid interconnection, large upfront capital, long-lead electrical equipment, advanced GPUs, specialized construction labor, and customer credit requirements. Those constraints do not by themselves give IREN a broad moat because large incumbents and well-financed entrants can obtain the same inputs. Substitution threats include customer self-builds, hyperscaler capacity, competing clouds, custom accelerators, newer GPU generations, and model-efficiency improvements that reduce required compute.

### Customers and suppliers

Q1 FY2027 customer concentrations were **28%, 24%, and 18%**, all within AI Cloud. Their names were not linked to those percentages in the filing. Microsoft and NVIDIA contracts represented a substantial majority of contracted revenue before the later customer additions. [IREN Q1 FY2027 Form 10-Q, Note 15](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer); [IREN 2026 Form 10-K, Risk Factors, pp. 58–59](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

Customer bargaining power is high:

- Revenue waits for commissioning, testing, and acceptance.
- Delay or service failures may produce credits, refunds, capacity reductions, damages, or termination.
- Customers may impose design changes, as occurred with the current Microsoft schedule.
- Some customers are early-stage private AI companies, creating counterparty risk.
- Dedicated infrastructure may be difficult to re-contract on equivalent terms after termination.

Against this, customer prepayments and signed terms give IREN contractual funding and demand visibility.

Supplier concentration is also material. In FY2026 IREN had one mining-hardware supplier and four HPC-hardware suppliers. The limited AI hardware group includes NVIDIA, AMD, Dell, Lenovo, Supermicro, Gigabyte, and networking/storage suppliers. NVIDIA is simultaneously a supplier, customer, strategic partner, and potential shareholder. Prior NVIDIA component shortages delayed Horizon 1 before Microsoft accepted it in August 2026. [IREN 2026 Form 10-K, Note 2 “Concentrations” and Risk Factors, pp. 38–39](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

Power terms differ by region:

- British Columbia uses BC Hydro regulated tariffs. The historical agreements had one-year initial terms and then continued subject to six months’ termination notice.
- Texas purchases are tied to ERCOT wholesale markets, sometimes with derivatives, curtailment, or demand response.
- Oklahoma is expected to use Public Service Company of Oklahoma regulated tariffs.
- Longer-term PPAs remain under evaluation rather than established across the portfolio.

The dependence on utilities, grid rules, and hardware vendors means suppliers retain substantial bargaining and timing power.

### Unit economics and capital returns

The strongest current unit evidence is contractual rather than accounting profit:

- Q1 FY2027 AI cash gross margin was 86%, but this excludes D&A and site-level costs.
- The latest five-year contract was approximately $22 million annual revenue per IT-MW and included 90% GPU-capex prepayment.
- The Microsoft facility’s 6% investment-grade GPU financing, together with prepayments, was described as funding 96% of associated GPU capex.
- Non-investment-grade GPU financing has cost approximately 9%.

A reliable return on invested capital cannot yet be established. IREN does not disclose segment D&A, maintenance versus growth capex, data-center capex per accepted MW, GPU refresh costs per MW, or fully loaded site contribution by customer. The TTM comparison—$9.050 billion of capex against $695 million of revenue—also spans construction ahead of revenue and therefore cannot be used as a steady-state return measure.

The later model should not capitalize the 86% cash gross margin as an economic margin without allocating D&A, site expenses, financing, refresh capex, and SBC.

### Management and capital allocation

Co-founders Daniel Roberts and William Roberts serve as co-CEOs and directors. Anthony Lewis became CFO in September 2025. Management has demonstrated that it can acquire land, build large power-dense campuses, raise capital, sign large contracts, and deliver Horizon 1. It has not yet demonstrated a full AI-hardware replacement cycle or a normalized positive owner-cash return.

Capital allocation has been aggressive:

- FY2026 raised approximately $4.743 billion of equity and $7.238 billion of debt before repayments.
- Q1 FY2027 raised another $498 million of equity and $2.360 billion from financing facilities.
- Ordinary shares increased from 187.864 million at June 2024 to 424.357 million at October 2026, a **125.9% derived increase**.
- The Bitcoin transition caused $638.805 million of FY2026 impairment, after $105.172 million in FY2023.
- Nostrum cost $147.9 million, including $94.8 million cash and $47.5 million of shares.
- Mirantis cost approximately $544 million, primarily 12.6 million shares plus roughly $40 million of cash and RSUs.
- No dividends were declared in FY2024–FY2026.

[IREN 2026 Form 10-K, cash-flow and equity statements; Notes 9 and 24](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

Incentives are equity-heavy but unusually large. Each co-CEO received approximately $49.9 million of FY2026 total compensation. Each then received 9,099,328 time-based RSUs in July 2026 with a $275.9 million grant-date value, vesting over four years followed by two-year holding periods, in lieu of further equity grants through FY2031. FY2026 short-term bonuses were 125% of target. These structures create exposure to the share price but also material dilution and reward scale/TSR more directly than realized owner cash. [IREN 2026 Proxy, pp. 21–34](https://www.sec.gov/Archives/edgar/data/1878848/000114036126039451/ny20078226x1_def14a.htm)

### Governance and ownership

Each ordinary share has one vote. Each B Class share gives its founder holder 15 votes for every ordinary share held by that holder or affiliates and the right to nominate a director. The B shares carry no dividends and expire on the earlier of specified founder/director events, liquidation, improper transfer, or **November 17, 2033**.

At September 28, 2026:

- Daniel Roberts beneficially owned 3.22% of ordinary shares but controlled 19.76% of total voting power.
- William Roberts had the same percentages.
- Directors and executive officers as a group controlled 39.68% of voting power.
- Goldman Sachs reported 33.642 million shares in the proxy’s latest cited filing.
- Bank of America subsequently amended its holding to 16.388 million, or 4.1%, and indicated it was no longer above 5%.

[IREN 2026 Proxy, pp. 42–43](https://www.sec.gov/Archives/edgar/data/1878848/000114036126039451/ny20078226x1_def14a.htm); [Bank of America Schedule 13G/A, October 28, 2026](https://www.sec.gov/Archives/edgar/data/1878848/000007085826000535/xslSCHEDULE_13G_X02/primary_doc.xml)

Related-party disclosures identified employment of a director’s family member and company-facilitated sales of vested founder options to B. Riley. The company incurred approximately $270,000 of legal costs facilitating the latter. Both were approved under the related-party policy. [IREN 2026 Proxy, p. 10](https://www.sec.gov/Archives/edgar/data/1878848/000114036126039451/ny20078226x1_def14a.htm)

KPMG issued unqualified FY2026 financial-statement and internal-control opinions. A FY2024 material weakness was remediated by June 2025. RCGT’s dismissal and KPMG’s appointment involved no reported accounting disagreement, although RCGT’s FY2024 report had included going-concern uncertainty. [IREN 2026 Form 10-K, pp. F-2–F-4](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [IREN 2026 Proxy, pp. 55–57](https://www.sec.gov/Archives/edgar/data/1878848/000114036126039451/ny20078226x1_def14a.htm)

### Litigation and regulation

- **Securities action:** the district court dismissed the complaint with prejudice in February 2026; plaintiffs appealed to the Third Circuit in March. Damages remain unspecified. [IREN 2026 Form 10-K, Item 3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)
- **CRA GST dispute:** approximately $28 million was disputed at September 30, 2026. Management judged an outflow reasonably possible but not probable and recorded no contingency. [IREN Q1 FY2027 Form 10-Q, Note 24](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer)
- **US import tariff:** Customs approved IREN’s protests in October 2026, eliminating the previously contested approximately $100 million tariff assessment.
- **NYDIG:** the legacy non-recourse-SPV litigation was settled for $20 million and the proceedings concluded in 2025.
- **Texas interconnection:** ERCOT’s Batch Zero process studies large loads of at least 75 MW collectively. ERCOT reported more than 438 GW of requests, nearly 89% from data centers, and subsequently required verification of conditionally included projects. IREN’s 2 GW Sweetwater Hub is only conditionally included. [ERCOT, “PUCT Approves ERCOT’s Batch Zero Process,” June 18, 2026](https://www.ercot.com/news/release/06182026-puct-approves-ercots); [ERCOT Market Notice M-A090926-01](https://www.ercot.com/services/comm/mkt_notices/M-A090926-01)
- **British Columbia:** new rules subject qualifying AI/data-center connections to a competitive process and initially limit new AI capacity to 300 MW and conventional data centers to 100 MW over two years. This supports the scarcity of existing connections but also limits expansion. [British Columbia, Data Centre Facility and Hydrogen Production Facility Power Supply Regulation, §§2–4](https://www.bclaws.gov.bc.ca/civix/document/id/complete/statreg/8_2026)
- **Export controls:** advanced-computing hardware and access for certain restricted-country entities remain subject to US export-control licensing. This affects customer screening and the geographic use of GPUs rather than IREN’s present North American operation alone. [US Bureau of Industry and Security, May 2026 advanced-computing guidance](https://media.bis.gov/media/documents/bis-guidance-may-31-2026.pdf)

### Outside-view checks

Trade reporting and investor forums consistently raised three issues: Microsoft delivery delays, the remaining FY2027 funding requirement, and whether headline backlog will become GAAP revenue. The delivery delay and $6 billion targeted-funding requirement are confirmed by IREN’s own November filing and release. The stronger claim that contracts are being cancelled is not supported by the filing. [Data Center Dynamics, “Microsoft design change delays IREN’s data center delivery in Texas”](https://www.datacenterdynamics.com/en/news/microsoft-design-change-delays-irens-data-center-delivery-in-texas/)

Employee-review evidence is too sparse—Glassdoor displayed only four reviews—to support conclusions about culture or execution. Forum posts were treated only as leads; their price opinions, estimates, and probabilities were excluded.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current YTD | Prior-year YTD | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue, $m | 707.007 | 228 | 240 | **695.007 derived** |
| Net income/(loss), $m | (702.621) | (263) | 385 | **(1,350.621) derived** |
| D&A, $m | 417.729 | 148 | 85 | **480.729 derived** |
| Capex, $m | 4,440.660 | 4,889 | 280 | **9,049.660 derived** |
| Working-capital investment, $m | (1,832.518) | (485) | (49) | **(2,268.518) derived** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Installed, energized power and owned campuses at existing operating sites | Cornered resource | Faster access to scarce power and lower time-to-service than a new entrant starting in the queue; possible prospective pricing/cost benefit | Site-specific land, substations, completed grid connections, interconnection studies, and installed infrastructure cannot be duplicated at the same location without new utility capacity | Utility termination, loss of connection rights, regulatory curtailment, site failure, or sufficient competing transmission/site capacity | **Time-boxed** to maintained grid and utility rights; evidence does not support assuming permanence |
| Signed multi-year reserved-capacity and lease contracts | Switching costs and lock-in | Retained/captive demand and customer prepayment during the contract term | Contractual payment obligations, dedicated hardware, prepayments, and monetary/time cost of moving workloads | Contract expiry—principally by approximately 2031—or earlier termination, capacity reduction, rejection, default, or persistent service failure | **Time-boxed** |
| Microsoft contract-backed funding and similar prepaid deployments | Structural funding advantage | Contract-specific 6% project financing and customer prepayments reduce equity funding and mismatch between GPU spending and receipts | Investment-grade customer contract, pledged assets, escrow/financing covenants, and prepaid customer obligations unavailable without the underlying signed credit | Loan amortization, contract expiry, customer default/termination, failure of funding conditions, or asset obsolescence | **Time-boxed**, principally through the financed contract term |

Evidence against durability includes hyperscaler self-builds and rival entry; GPU and model technology change; customer acceptance and termination rights; NVIDIA and equipment-supplier power; ERCOT/BC grid regulation; financing availability; and IREN’s own history of large miner impairments. These attack the contract, scarce-power, and funding advantages directly.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| More than 35 GW development pipeline | Contingent or unproven; management explicitly calls it speculative and does not expect a significant portion to be secured | Development/execution risk and funding requirements |
| Non-energized portion of the approximately 5 GW “secured power” portfolio | Executed agreements are evidence of progress, but estimated capacity may be delayed, reduced, conditioned, or lost | Probability of eventual available capacity; capex and regulatory risk |
| Vertical integration | Product merit/capability claim; no demonstrated protected unit-cost or price advantage rivals cannot match | Execution, capex, margin, and delivery assumptions |
| NVIDIA Preferred Partner, Exemplar status, and strategic partnership | Product merit and partner support; no measured price premium, exclusive supply, or rival exclusion; the 5 GW partnership is conditional | Customer/supplier confidence and execution risk |
| NVIDIA right to purchase up to 30m shares | Support a supplier can obtain plus contingent dilution; rights vest with GPU supply | Share dilution and GPU-supply scenarios |
| Liquid cooling, construction speed, and in-house general contractor | Capability claims with no peer-controlled evidence of persistently lower cost or faster cycles | Delivery risk and prospective capital efficiency |
| Mirantis/k0rdent software layer | Product merit/capability; based on open-source technology and no demonstrated customer lock-in or network effect | Utilization, support cost, and integration risk |
| $20.3bn backlog | Result mistaken for cause; signed contractual obligations are the barrier, while backlog also includes uncommenced and estimated amounts | Revenue-conversion evidence and customer concentration |
| 86% AI cash gross margin | Result mistaken for cause and excludes D&A and site-level costs | Starting evidence for operating costs, not terminal margin |
| Diversified financing sources | Cushion; public markets, asset-backed debt, and customer prepayments are available to rivals with suitable contracts | Funding risk and cost of capital |
| Renewable-power positioning | Product merit/market preference without evidenced price premium or exclusive access beyond the specific connected sites | Customer preference, regulatory exposure, and operating cost |
| Scale, land acreage, GPU count, and installed capacity | Results, not barriers; the underlying connection rights or contracts must be evaluated separately | Capex requirements, execution capacity, and operating leverage |
| Brand/reputation from Microsoft and NVIDIA | Head start/trust signal, but no measured premium or retention independent of contract terms | Customer-winning probability |
| AI demand and market growth | Market opportunity that attracts hyperscalers, specialized clouds, and infrastructure capital | Industry demand and entry risk, not moat |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Will the contracted >$4bn ARR capacity be delivered, accepted, and revenue-producing on the revised schedule? | Horizon 1 was accepted; remaining delivery moved to January and may extend through February because of customer design changes and supplier timing. [Q1 FY27 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) | Customer acceptance certificates, in-service MW, and subsequent 10-Q recognized revenue and credits |
| What is full AI unit profitability after D&A, site costs, GPU refresh, financing, and SBC? | Q1 AI margin was 86% before D&A and site-level costs; segment D&A and maintenance capex are undisclosed. | Segment D&A, site contribution, capex/MW, GPU useful-life and refresh disclosures over a complete hardware cycle |
| How enforceable and durable is the $20.3bn backlog? | Filed RPO and lease values support signed commitments, but revenue requires delivery/availability and customers possess credits and termination rights. | Unredacted contract terms, RPO conversion, cancellations, credits, and renewal disclosures |
| How much of the >5 GW power is presently firm, energized, and protected against regulatory repricing or queue loss? | About 5 GW has executed agreements or equivalents, but only a fraction operates; Sweetwater is conditionally included in ERCOT Batch Zero and BC now limits new AI capacity. | Utility agreements, completed studies, financial security, permits, energization notices, and ERCOT/BC final decisions |
| Can the remaining FY2027 build be financed without materially more dilution or expensive recourse debt? | $15bn capex remains; $9bn is described as cash/committed/prepaid and $6bn is targeted subject to markets. | Executed financing agreements, rates, collateral, guarantees, customer prepayments, and subsequent share issuance |
| What normalized owner cash remains after customer prepayments reverse into revenue and construction spending matures? | TTM cash is dominated by a $2.269bn working-capital source and $9.484bn net borrowing against $9.050bn capex. | Several quarters after the principal construction ramp, including maintenance/refresh capex and debt service |
| How should convertibles, capped calls, RSUs, options, and NVIDIA rights be combined without double counting? | 127.225m convertible shares, 31.720m RSUs, 5.051m options, and 30m NVIDIA rights were anti-dilutive in Q1; capped calls partly offset conversions within strike caps. | Outcome-specific conversion prices and dates, capped-call settlement, option treasury calculations, and NVIDIA GPU deliveries |
| What is the ultimate GST and securities-litigation exposure? | $28m GST dispute is reasonably possible but not accrued; the securities complaint was dismissed with prejudice but remains on appeal. | Final Tax Court and Third Circuit judgments or settlements |