# NVIDIA Corporation — Research stage

**Valuation date: November 12, 2026.** Currency is USD; financial-statement amounts are in millions except per-share data. Labels: **SF** = sourced fact, **D** = derived amount, **J** = judgment, **Lead** = outside evidence not treated as established fact.

A critical date-specific finding is that **Jen-Hsun Huang resigned as President, CEO and director effective November 11, 2026**. Colette Kress became interim CEO while remaining CFO, and Harvey C. Jones became chair. Any analysis identifying Huang as current CEO is stale as of the valuation date. The 8-K does not state a reason for the resignation, so no reported allegation is treated as established fact. [[P3]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/0001045810-26-000082-index.htm)

## Required tables

### Baseline

TTM is the 52 weeks through July 26, 2026: FY2026 + H1 FY2027 − H1 FY2026.

| Line, USDm | Latest fiscal year FY2026 | Current YTD H1 FY2027 | Prior-year YTD H1 FY2026 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 215,938 SF | 177,837 SF | 90,805 SF | **302,970 D** |
| Net income attributable to common | 120,067 SF | 118,010 SF | 45,197 SF | **192,880 D** |
| Depreciation and amortization | 2,843 SF | 2,124 SF | 1,280 SF | **3,687 D** |
| Capital expenditure | 6,042 SF | 4,434 SF | 3,122 SF | **7,354 D** |
| Working-capital investment | 15,949 D | 27,164 D | 2,368 D | **40,745 D** |

Sources: NVIDIA consolidated statements of income and cash flows in [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) and [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm). Working-capital investment is the sign-reversed sum of the cash-flow-statement changes in operating assets and liabilities.

### Segments

| Segment, USDm | Revenue FY2026 | Revenue FY2025 | Operating income FY2026 | Operating income FY2025 |
|---|---:|---:|---:|---:|
| Compute & Networking | 193,479 | 116,193 | 130,141 | 82,875 |
| Graphics | 22,459 | 14,304 | 9,156 | 5,085 |
| Unallocated corporate costs | — | — | **(8,910) D** | **(6,507) D** |
| Consolidated | **215,938** | **130,497** | **130,387** | **81,453** |

Unallocated costs reconcile segment profit to consolidated operating income. FY2026 comprised $6,386 million of SBC, $1,997 million of other unallocated operating expense and $527 million of acquisition-related/other costs. Source: [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Note 21, “Segment Information.”

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| CUDA application and workflow compatibility | Whole company | Switching costs and lock-in | Retained demand and some ability to sustain premium economics because customers avoid porting, testing and retraining costs | Proprietary CUDA APIs, libraries, tools and accumulated customer code; NVIDIA reports 7.5 million developers and more than 6,000 accelerated applications | Cross-vendor abstractions, ROCm or custom accelerators reach sufficient compatibility/TCO; customers complete migration | **Structural J**, but subject to technology substitution |
| CUDA developer/complement loop | Whole company | Network effects | More libraries, models and applications increase GPU utility; a larger installed user base attracts additional development | CUDA-specific complements and developer familiarity create a two-sided hardware/software reinforcement loop rivals cannot immediately reproduce | Developers and frameworks shift to portable back ends, or workload share moves to custom silicon/open standards | **Structural J**, with active erosion |
| Issued patents and trade secrets | Whole company | Protected IP | Restricts direct copying of chip, interconnect, system and software implementation and supports differentiated pricing | Issued patent claims, trade-secret controls and confidentiality arrangements | Patent expiry, invalidation, design-around or loss/theft of trade secrets; disclosed patent expiries run from March 2026 through June 2045 | **Time-boxed** by claim; rolling portfolio currently reaches 2045 |
| PORTS campus NVIDIA exclusivity | Compute & Networking | Switching costs and lock-in | Prospective captive demand at a disclosed 4.25-GW site | Signed arrangement under which the campus will exclusively host NVIDIA infrastructure, subject to limited exceptions, in exchange for NVIDIA credit support | Limited exceptions, renegotiation, applicable 20-year lease expiry or failure of the project to enter service | **Time-boxed**, phases expected from FY2029 |

Sources: [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Item 1 “Business,” Intellectual Property and Competition; [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Notes 10 and 12.

Evidence against durability:

- NVIDIA itself identifies AMD, Intel, Huawei and customer-designed accelerators from Alphabet, Amazon, Microsoft, Alibaba and others as competitors. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)
- Practitioner evidence is mixed: some users still report greater CUDA stability and ROCm configuration work, but an August 2026 user reported that ROCm 10.1 worked out of the box on older hardware. These are anecdotes, not market-share evidence, but they identify a real imitation/substitution channel. [[O2]](https://www.reddit.com/r/LocalLLaMA/comments/1vtqrv1/did_amd_just_fucking_fix_rocm_and_nobody_told_me/)
- The PORTS exclusivity was purchased with maximum disclosed guarantee exposure of $105 billion. It is therefore a protected contract, but its net economic benefit cannot be inferred from exclusivity alone.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Blackwell, Blackwell Ultra or Rubin performance | Product merit; performance can be matched or displaced unless protected by another mechanism | Product competitiveness and outcome probability |
| AI market size and hyperscaler capital spending | Market opportunity that attracts competitors and customer-built silicon | Demand investigation |
| Revenue growth, market capitalization, segment share and margins | Results mistaken for causes | Calibration and financial history only |
| Large installed base | Result mistaken for cause; CUDA switching costs and network effects are the mechanisms | Evidence supporting the two CUDA moats |
| Gaming brand and Steam installed share | No independently measured price premium or brand-specific preference separated from performance, availability and CUDA compatibility | Competitive position; not terminal moat by itself |
| Full-stack product breadth | Cushion/diversification unless customers face a demonstrated cost of unbundling | Operating risk and customer value proposition |
| Fabless manufacturing model | Capability/support rivals can obtain; AMD and others use external foundries | Capital intensity and supplier risk |
| TSMC, Samsung, memory and assembly relationships | Support rivals can obtain; commitments do not demonstrate exclusive scarce access | Supply probability, working capital and funding risk |
| $279 billion of supply/capacity commitments | Contracted support, not evidence of a lower unit cost; it raises take-or-pay and obsolescence exposure | Reinvestment and downside risk |
| $36 billion of AI-cloud commitments and partner financing | Counterparties can unilaterally stop providing capacity to NVIDIA and sell it elsewhere at better rates | Funding, demand-quality and circularity investigation |
| Balance-sheet liquidity and equity investments | Cushion that buys time but does not stop competition | Separately valued assets and funding |
| Engineering talent, culture and R&D spending | Capability claim without a quantified result that rivals cannot reproduce | Execution probability |
| Management’s architecture cadence | Capability/head start; temporary unless protected by IP, switching costs or network effects | Execution and transition risk |
| Pending Hugging Face acquisition | Contingent/unproven; transaction requires approvals and Hugging Face must remain open and support other silicon | Outcome probability and other reinvestment |
| Groq non-exclusive technology licence | Non-exclusive and not yet tied to disclosed revenue or cost advantage | Reinvestment and execution risk |
| Export licences | Regulatory permission is fragile and product/country-specific, not durable preferential standing | Regulatory and China exposure |
| Customer concentration | Scale result, and potentially a source of customer bargaining power | Revenue concentration and terms |
| Employee-review ratings | Useful culture lead, but self-selected and not proof of scarce talent or process power | Execution-risk investigation |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can NVIDIA retain its technical/product cadence after Huang’s immediate departure? | Kress is an experienced CFO but is serving simultaneously as interim CEO and CFO; the 8-K gives no permanent succession timetable. [[P3]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/0001045810-26-000082-index.htm) | Permanent CEO appointment, allocation of product leadership, executive retention, subsequent 8-Ks and earnings calls |
| How much reported demand is independent of NVIDIA’s investment, credit support and capacity commitments? | NVIDIA disclosed $99 billion of equity investments, $25 billion of additional equity commitments, $36 billion of AI-cloud agreements and $108.5 billion maximum guarantee exposure. [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Contract-level counterparty revenue, utilization, third-party customer demand, credit quality and disclosure of transactions with investees |
| How quickly can ROCm, portable frameworks and custom silicon erode CUDA lock-in? | NVIDIA lists AMD and customer-built accelerators as competitors; practitioner reports show both continued friction and meaningful ROCm improvement. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [[O2]](https://www.reddit.com/r/LocalLLaMA/comments/1vtqrv1/did_amd_just_fucking_fix_rocm_and_nobody_told_me/) | Independent workload-level TCO, porting-time and reliability studies; accelerator deployment and framework-back-end shares |
| Are customer AI workloads producing returns sufficient to renew the current infrastructure buildout? | Five direct customers represented 22%, 14%, 13%, 11% and 10% of latest-quarter receivables; some investment-grade customers receive 90-day to one-year terms. [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Note 7 | Customer utilization, AI revenue/cost savings, cash returns, renewal data, DSO and aging |
| Are $279 billion of supply commitments adequately covered by non-cancellable demand? | Most ordinary purchase orders may be cancelled or changed with little notice, while supplier commitments extend several years; inventory provisions have been recurrent. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Firm customer backlog matched by architecture and delivery date, utilization of committed capacity, future provision and cancellation disclosures |
| What is the sustainable margin of full-rack systems? | FY2026 margin fell as mix moved from Hopper HGX to Blackwell full-scale systems; H1 FY2027 margin recovered with Blackwell Ultra, but warranty and inventory balances rose. | Architecture-level bill of materials, warranty experience, yield, tariff and system-mix disclosures |
| How large is genuine recurring software revenue? | NVIDIA sells AI Enterprise, vGPU and support, but says standalone software/services revenue is not yet meaningful and does not report it separately. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | Annual recurring revenue, renewal, seat, attach-rate and software gross-margin disclosure |
| What returns will Groq, Hugging Face and the investment portfolio earn? | Groq cost $17 billion for a non-exclusive licence and related assets, with no acquired customer contracts, products or equity; Hugging Face consideration could reach $12.9 billion. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [[P10]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) | Incremental revenue/cost savings, acquired-technology deployment and investee cash returns rather than unrealized valuation gains |
| What will export-control and competition investigations ultimately restrict? | H20 controls caused a $4.5 billion charge; multiple jurisdictions are examining GPU sales, supply allocation, investments and model-company agreements. | Final licences, rules, remedies, fines and China-market product approvals |
| What is the fully diluted share count at November 12? | Latest cover count is later than the quarter-end equity statement but rounded; Q3 results are not due until November 17. | Q3 10-Q or a later exact-date share disclosure |

## Valuation date and security

`Get-Date` returned **2026-11-12 18:19:35 −06:00**, America/Chicago. That is the valuation date; no market quote or reverse DCF was used.

The security is **NVIDIA Corporation common stock, $0.001 par value**, ticker **NVDA**, listed on the **Nasdaq Global Select Market**. NVIDIA has one disclosed common share class; this is therefore the class to which a later per-share valuation should be tied. **SF.** [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), cover page.

## Baseline inputs

### Five-year financial history

| Fiscal year, USDm | Revenue | Gross margin | Operating margin | Net margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 26,914 | 64.93% | 37.31% | 36.23% | 3.63% | 4.36% | 12.50% | 7.45% |
| FY2023 | 26,974 | 56.93% | 15.66% | 16.19% | 6.80% | 5.72% | 8.18% | 10.05% |
| FY2024 | 60,922 | 72.72% | 54.12% | 48.85% | 1.75% | 2.48% | 6.11% | 5.83% |
| FY2025 | 130,497 | 74.99% | 62.42% | 55.85% | 2.48% | 1.43% | 7.19% | 3.63% |
| FY2026 | 215,938 | 71.07% | 60.38% | 55.60% | 2.80% | 1.32% | 7.39% | 2.96% |
| TTM | 302,970 | 74.67% | 65.21% | 63.66% | 2.43% | 1.22% | 13.45% | 2.39% |

All percentages are derived from the audited annual statements and latest interim statements. Sources: [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [[P6]](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm), [[P7]](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm), [[P8]](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm), [[P9]](https://www.sec.gov/Archives/edgar/data/1045810/000104581022000036/nvda-20220130.htm), and [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

Interpretation without forecasting:

- The five-year history includes the FY2023 gaming/inventory downturn and the subsequent data-center expansion.
- FY2026 revenue increased $85,441 million over FY2025 while consolidated operating income increased $48,934 million: **57.27% incremental operating margin D**.
- H1 FY2027 revenue increased $87,032 million year over year and operating income increased $67,192 million: **77.20% reported incremental margin D**. Removing the $4.5 billion year-over-year benefit from the prior-period H20 charge gives **72.03% D**.
- TTM net margin is not a clean operating run rate because net income includes large equity-security gains.

### Current guidance

For Q3 FY2027, NVIDIA guided to:

- revenue of **$108.0 billion ±2%**;
- GAAP gross margin of **74.0% ±0.5 percentage points**;
- GAAP operating expense of approximately **$9.2 billion**;
- FY2027 GAAP and non-GAAP tax rate of **16%–18%**; and
- **no China Data Center compute revenue** in the outlook.

These are management guidance, not research assumptions. [[P4]](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/), “Outlook.”

### One-offs and volatile items

| Period | Item, statement line and amount | Treatment note |
|---|---|---|
| FY2022 | No separately identified material restructuring, impairment, settlement or disposal gain; approximately $100 million of net equity-security gain was included in other income | Volatile non-operating item |
| FY2023 | $1,353 million Arm acquisition-termination charge, separate operating-expense line | Non-recurring |
| FY2023 | $2,170 million inventory charges: $1,040 million inventory on hand and $1,130 million purchase obligations, in cost of revenue | Cycle/transition charge; normalization requires care |
| FY2024 | $2,200 million inventory/purchase-obligation provisions less $540 million releases = **$1,660 million net D**, cost of revenue | Recurrent but architecture/demand-sensitive |
| FY2024 | $613 million acquisition-related and other costs in segment reconciliation | Identified operating adjustment |
| FY2025 | $3,700 million provisions less $689 million releases = **$3,011 million net D**, cost of revenue | Recurrent but architecture/demand-sensitive |
| FY2025 | $599 million acquisition-related costs | Identified operating adjustment |
| FY2025 | $1,030 million equity-security gains, other income | Volatile non-operating |
| FY2026 | $7,200 million provisions less $1,500 million releases = **$5,700 million net D**, including the $4,500 million H20 export-control charge | H20 portion is specifically non-recurring; other provisions are not assumed away |
| FY2026 | $527 million acquisition-related costs | Identified operating adjustment |
| FY2026 | $8,918 million net equity-security gains | Volatile non-operating |
| H1 FY2027 | $2,100 million provisions less $280 million releases = **$1,820 million net D**, including a $400 million H200-related charge | Export-control/transition exposure |
| H1 FY2027 | $469 million acquisition-related costs | Identified operating adjustment |
| H1 FY2027 | $23,707 million net equity-security gains | Volatile non-operating |
| TTM | **$30,552 million equity-security gains D** | FY2026 + current H1 − prior H1 |
| TTM | **$733 million acquisition-related costs D** | Same bridge |
| TTM | **$2,157 million net inventory/purchase-obligation provisions D** | Same bridge; includes the $400 million H200 charge |
| TTM | **$233 million impairments/unrealized losses within net equity gains D** | Already included in net equity gain; do not double count |

Sources: annual MD&A, other-income notes and segment reconciliations in [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), [[P6]](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm), [[P7]](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm), [[P8]](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm), and Note 5/MD&A in [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

No material settlement or gain/loss on a business disposal was identified in these periods. The later model should not add back all inventory provisions automatically: such charges have occurred repeatedly, are tied to fast architecture cycles and represent real capital lost.

### Owner-cash bridge

The research-stage bridge, before earnings normalization, is:

| TTM owner-cash component, USDm | Amount |
|---|---:|
| Reported net income attributable to common | 192,880 |
| Plus D&A | 3,687 |
| Less capex | (7,354) |
| Less working-capital investment | (40,745) |
| Less Groq licence cash paid | (15,944) |
| Less acquisition cash, net | (1,156) |
| Plus net borrowing | 24,896 |
| **Reported owner cash before normalization** | **156,264 D** |

This follows the required owner-cash definition. SBC is already expensed in net income and is **not** added back.

The $156,264 million figure is not a normalized forecast base:

- Reported net income contains $30,552 million of TTM equity-security gains. The filing does not disclose a security-specific tax amount sufficient to remove them after tax precisely.
- The $2,157 million of net inventory provisions contains both export-control items and recurring architecture-cycle costs.
- Working-capital investment was $40,745 million, or 13.45% of revenue, and should not be replaced with a lower normalized amount until receivable, inventory and customer-advance behavior is examined.
- Groq and acquisition spending is included once as other identified operating reinvestment.
- Purchases of investment securities are excluded from operating reinvestment because the resulting securities are separately valued non-operating assets; subtracting them here and adding the assets later would double count.

### Balance sheet, excess assets and debt

At July 26, 2026:

- Cash and equivalents were **$22,443 million SF** and marketable debt securities were **$34,143 million SF**, totaling **$56,586 million D**.
- A **$10,000 million minimum operating-liquidity balance J** is retained. This is anchored to fiscal year-end cash of roughly $8.6–$10.6 billion before the business reached its current scale and recognizes large working-capital and commitment volatility.
- Excess cash and debt securities are therefore **$46,586 million D**.
- Marketable equity securities were **$42,783 million SF**, of which **$36,900 million** was subject to short-term lockups. The unrestricted remainder is **$5,883 million D**.
- Immediately accessible excess assets are therefore **$52,469 million D**: $46,586 million excess cash/debt securities plus $5,883 million unrestricted public equity.
- An additional approximately **$5.0 billion** of public securities was classified in other assets and locked through December 2027. It is excluded from immediate excess.
- Non-marketable equity securities were **$47,898 million**, and equity-method infrastructure-financier investments were **$3,300 million**. These are illiquid and separately valued; they are not treated as operating cash.
- Aggregate debt principal was **$33,500 million**: $1,000 million due within one year, $15,000 million in one to five years, $7,500 million in five to ten years and $10,000 million beyond ten years. Carrying amount was $33,366 million.
- NVIDIA also had a $25 billion commercial-paper program with nothing outstanding.

Source: [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), balance sheet, Notes 5, 6 and 9, and MD&A “Liquidity and Capital Resources.”

### Shares

The single valuation share-count input is **24,195 million diluted shares J**: the August 21, 2026 cover-page amount of approximately 24,100 million shares outstanding plus 95 million of latest-quarter dilutive award impact. Because the cover-page figure is rounded, this input carries an approximately ±50 million share measurement uncertainty until the Q3 filing. Outstanding equity awards were 168 million at July 26, and unrecognized SBC expense was $19.4 billion over an expected 2.6 years. [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), cover page and Note 2.

## Company investigation

### Business model

NVIDIA designs accelerated-computing platforms rather than only standalone chips. Its offer combines GPUs, CPUs, DPUs, networking, systems, CUDA software, libraries, development tools and domain frameworks. Hardware and systems still produce the overwhelming majority of revenue; the filing says standalone software and services are not yet meaningful.

The reportable segments are:

- **Compute & Networking:** data-center accelerated compute, networking, full systems, software and automotive platforms.
- **Graphics:** GeForce gaming GPUs and platforms, cloud gaming, workstation RTX graphics and related software.

FY2026 end-market revenue was:

| End market, USDm | FY2026 revenue |
|---|---:|
| Data Center | 193,737 |
| Gaming | 16,042 |
| Professional Visualization | 3,191 |
| Automotive | 2,349 |
| OEM and Other | 619 |

Data Center included $162,361 million of compute and $31,376 million of networking. Source: [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Note 21.

Revenue is principally recognized when product control transfers. Support and maintenance revenue is recognized over the service period. Rebates, marketing-development funds and returns reduce revenue. Most customer purchase orders can be cancelled or changed with little notice and no material penalty; consequently, headline demand commentary is not equivalent to contractual backlog. At July 26, revenue from contracts longer than one year was only $3.2 billion of remaining obligations, with 39% expected within twelve months. [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Note 7.

The principal owner-cash drivers are:

1. Data-center system volume and architecture mix.
2. Price and total system content, including networking.
3. CUDA retention versus alternative accelerators and portable software.
4. Foundry, memory, advanced-packaging, yield and warranty cost.
5. Inventory and receivable investment during architecture ramps.
6. Export licences and tariffs.
7. Customer financing, investment and guarantee arrangements.
8. R&D compute, acquisitions and technology licences.

### Industry and competitors

The accelerator industry has several layers:

- merchant accelerated-compute vendors, principally NVIDIA and AMD;
- incumbent CPU/platform vendors including Intel;
- networking vendors including Broadcom, Cisco, Arista, Marvell and AMD;
- internally designed accelerators from Alphabet, Amazon, Microsoft, Alibaba, Baidu and others;
- foundry, memory, packaging and assembly suppliers with scarce leading-edge capacity.

NVIDIA names AMD, Intel and Huawei as direct compute competitors and identifies customer-designed silicon as a substitution threat. Microsoft also discloses its own Maia and Cobalt silicon alongside use of NVIDIA and AMD systems. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Item 1; [[P13]](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), Business and Competition.

No defensible normalized Data Center accelerator share can be derived from primary filings because companies use materially different segment definitions:

- NVIDIA’s FY2026 Data Center revenue was $193.7 billion.
- AMD reported Q3 2026 Data Center revenue of $8.5 billion and nine-month revenue of $21.0 billion, including EPYC CPUs as well as Instinct GPUs. [[P11]](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm)
- Intel reported Q3 2026 DCAI revenue of $7.318 billion and operating income of $3.039 billion, principally server CPUs and related products rather than a comparable accelerator category. [[P12]](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Those figures establish scale but are not market-share denominators.

Valve’s October 2026 participating-system survey showed roughly 72.9% NVIDIA, 18.7% AMD and 7.9% Intel GPU-vendor usage. **Lead**, not total-market share: the survey is voluntary, gaming-oriented and sensitive to its sampled population. [[O1]](https://store.steampowered.com/hwsurvey/)

Entry is constrained by design cost, leading-edge manufacturing, networking/system integration and software support, but not foreclosed. Alphabet, Amazon and Microsoft have the capital, workloads and distribution to build substitute silicon. The most serious substitution threat is therefore not a conventional startup; it is a major customer internalizing high-volume workloads.

### Customers and suppliers

Customer bargaining power is significant:

- Five direct customers represented 22%, 14%, 13%, 11% and 10% of latest-quarter accounts receivable—70% in aggregate. These direct buyers can be distributors, ODMs or system builders rather than ultimate users.
- FY2026 revenue concentration included direct customers at 22% and 14%; FY2025 included customers at 12%, 11% and 11%.
- Payment is generally shortly after delivery, but some investment-grade customers receive terms from 90 days to one year.
- Ordinary purchase orders often lack cancellation penalties.

NVIDIA has gained customer advances—$2.8 billion was included in current liabilities at July 26—but those advances do not offset the broader concentration, extended terms or partner-financing questions. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Note 3; [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Notes 7 and 12.

Supplier dependence is also concentrated. NVIDIA is fabless and depends on:

- TSMC and Samsung for wafer fabrication;
- SK Hynix, Micron and Samsung for memory;
- advanced packaging including CoWoS;
- Hon Hai/Foxconn, Wistron, Fabrinet and other contractors for assembly and testing.

This keeps on-balance-sheet fabrication capex low but transfers bargaining power and capacity risk to a limited supplier set. At July 26, NVIDIA disclosed:

| Commitment, USDbn | Amount |
|---|---:|
| Supply and capacity | 279 |
| Cloud services | 29 |
| Data-center leases not commenced | 25 |
| Equity investments | 25 |
| Capital expenditures | 8 |
| **Total future commitments** | **366** |

A further table disclosed $36 billion of AI-cloud agreements and $20 billion of third-party data-center leases. Guarantees had maximum gross exposure of $3.5 billion for selected AI-cloud partners plus $105 billion for the SB Energy/OpenAI project. These are contingent or contractual exposures rather than booked debt, but they make “asset-light” an incomplete description. [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Note 10.

### Unit economics and capital intensity

NVIDIA does not disclose unit shipments, chip ASPs, architecture-level gross margins, software attach rates or segment assets. Per-chip economics and a clean segment ROIC therefore cannot be established.

The reproducible consolidated proxy per $100 of TTM revenue is:

| Per $100 TTM revenue | Amount |
|---|---:|
| Gross profit | $74.67 |
| Operating income | $65.21 |
| Reported net income | $63.66 |
| D&A | $1.22 |
| Capex | $2.43 |
| Working-capital investment | $13.45 |
| SBC expense already included above | $2.39 |

The business has low owned-factory capex, but that does not mean it requires little capital. Working capital, prepaid capacity, non-cancellable supply arrangements, equity investments, cloud commitments and guarantees move economic capital outside conventional PP&E. A balance-sheet-only ROIC would materially understate the capital and risk used to support revenue.

Scale has so far produced high incremental margins because the same architecture and software base supports larger system sales. Conversely, the FY2023 inventory charges and FY2026 H20 charge show that architecture and regulatory errors can destroy inventory and purchase-obligation capital quickly.

### Management and capital allocation

As of the valuation date:

- **Colette Kress**, age 59, is interim CEO and remains CFO.
- **Harvey C. Jones** is chair.
- The board is conducting a search for a permanent CEO.
- Huang no longer holds an executive or board role. [[P3]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/0001045810-26-000082-index.htm)

Kress has been CFO since 2013 and therefore has deep institutional, financial and supply-chain familiarity. The open issue is product leadership and governance capacity while one person holds both CEO and CFO roles.

Before the resignation, Huang’s FY2026 compensation was $36.344 million, 129 times the median employee amount. Executive incentives used revenue, non-GAAP operating income and relative TSR. Following H20 restrictions, the compensation committee lowered FY2026 stretch goals from $190 billion revenue/$120 billion non-GAAP operating income to $160 billion/$96 billion. Actual results exceeded even the original goals, but the automatic adjustment shows that incentive hurdles can move after regulatory shocks. [[P5]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm), “Compensation Discussion and Analysis” and CEO Pay Ratio.

Cash allocation over FY2022–FY2026 was:

- **$93,364 million buybacks D**;
- **$3,000 million dividends D**;
- **$13,156 million capex D**.

H1 FY2027 added $39,044 million of cash buybacks and $6,290 million of dividends after the quarterly dividend rose from $0.01 to $0.25. Employee stock-plan tax withholding was a separate $4,531 million outflow. Shares outstanding declined despite SBC issuance, so repurchases have more than offset award dilution over the examined period.

More recent allocation is less conventionally asset-light:

- NVIDIA paid $17 billion for a **non-exclusive Groq licence and related assets**. It acquired no Groq equity, customer contracts or products; $14.4 billion was assigned to goodwill and $2.5 billion to developed technology.
- H1 FY2027 equity-security purchases were $42.404 billion.
- The pending Hugging Face transaction would pay $11.9 billion to shareholders plus up to $1.0 billion of employee retention consideration. Hugging Face is to remain open and support competing silicon. [[P10]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm)
- The portfolio produced large unrealized gains, but those gains do not establish operating returns or cash realization.

### Governance and ownership

NVIDIA has no dual-class control structure. Based on the 2026 proxy:

- Huang beneficially owned 870.6 million shares, or 3.58%.
- Directors and executive officers as a group owned 3.94%.
- BlackRock held 7.43%.
- Vanguard Capital Management held 7.31%.

These are the proxy’s disclosed dates and not valuation-date trading records. [[P5]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm), “Security Ownership.”

Related-party disclosures included employment of Huang family members and the son of director Aarti Shah, with compensation reviewed under ordinary company processes. The Huang Foundation also purchased CoreWeave capacity and received ordinary-course engineering support. The amounts disclosed were not material to NVIDIA’s financial statements, but the leadership change makes future related-party and independence disclosures more important.

PricewaterhouseCoopers has audited NVIDIA since 2004. It issued an unqualified FY2026 opinion and found internal control effective. Inventory valuation remained a critical audit matter because provisions depend on demand, product-cycle and export-control judgments. [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), “Report of Independent Registered Public Accounting Firm.”

### Litigation, tax and regulation

Material exposures include:

- **Securities litigation:** *In re NVIDIA Corporation Securities Litigation*, 4:18-cv-07669-HSG, concerning historic cryptocurrency/channel-inventory disclosures. The class was certified in March 2026; related derivative cases remain. NVIDIA recorded no accrual and says loss cannot be estimated.
- **Competition investigations:** regulators in the EU, United States, United Kingdom, China, France and South Korea have sought information concerning GPU sales, supply allocation, investments and relationships with model companies. China issued a preliminary finding alleging violation of conditions attached to the Mellanox approval.
- **Export controls:** the April 2025 H20 licence requirement caused the $4.5 billion charge. NVIDIA states that a competitive China Data Center product is currently difficult under the applicable controls. Current guidance assumes no China Data Center compute revenue.
- **Tax:** unrecognized tax benefits were $5.0 billion, including $503 million of interest and penalties. The IRS is examining FY2023 and FY2024.
- **AI/privacy regulation:** the EU AI Act, U.S. state AI rules, privacy rules and product-liability standards can increase compliance costs and constrain model/software deployment.
- **Hugging Face:** the acquisition requires competition and other regulatory approval.

Sources: [[P1]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Item 1A and Note 16; [[P2]](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Notes 10–11 and Item 1A.

### Outside checks

Outside evidence was used only to identify issues, not set assumptions:

- Practitioner reports continue to describe CUDA as the lower-friction path, but they also show improving ROCm installation and performance. This supports both the existence of current switching costs and an active erosion channel. [[O2]](https://www.reddit.com/r/LocalLLaMA/comments/1vtqrv1/did_amd_just_fucking_fix_rocm_and_nobody_told_me/), [[O2b]](https://www.reddit.com/r/LocalLLaMA/comments/1q0mg6w/how_is_running_local_ai_models_on_amd_gpus_today/)
- Glassdoor showed a 4.6/5 rating from about 4,044 reviews and Indeed showed 4.2/5, with lower work-life-balance scores. These self-selected reviews suggest strong employee attraction but also workload risk; they do not prove a moat. [[O3]](https://www.glassdoor.com/Reviews/NVIDIA-Reviews-E7633.htm), [[O4]](https://www.indeed.com/cmp/Nvidia/reviews?start=1)
- Valve’s survey supports a large gaming installed base but cannot separate brand, product quality, pricing, channel availability and CUDA compatibility.

## Reproducibility

The PowerShell calculation file is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261113T000658Z-8f7d/workings/01-research-baseline.ps1). It states inputs at the top, passes a known-value decimal arithmetic test and prints the five-year ratios, TTM bridge, incremental margins, one-offs, owner-cash bridge, balance-sheet derivations, share count and capital-allocation totals.

## Source register

All primary filings were read directly rather than from search snippets.

| ID | Publisher, title and precise locator | Retrieval time |
|---|---|---|
| P1 | NVIDIA, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), cover; Items 1, 1A, 7 and 8; consolidated statements; Notes 1, 3, 5, 6, 9, 12, 13, 15, 16 and 21 | 2026-11-12 18:19 CST |
| P2 | NVIDIA, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), cover; financial statements; Notes 2, 5–10, 12 and 14; MD&A; legal proceedings and risk factors | 2026-11-12 18:25 CST |
| P3 | NVIDIA, [November 11, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/0001045810-26-000082-index.htm), Item 5.02 and Exhibit 99.1 | 2026-11-12 18:20 CST |
| P4 | NVIDIA Investor Relations, [“NVIDIA Announces Financial Results for Second Quarter Fiscal 2027”](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/), Outlook | 2026-11-12 18:19 CST |
| P5 | NVIDIA, [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm), board/governance, security ownership, CD&A, compensation tables and related-person transactions | 2026-11-12 18:24 CST |
| P6 | NVIDIA, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm), Items 7–8, financial statements and inventory notes | 2026-11-12 18:19 CST |
| P7 | NVIDIA, [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm), Items 7–8, financial statements, inventory and commitment notes | 2026-11-12 18:19 CST |
| P8 | NVIDIA, [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm), Items 7–8, Arm termination and inventory-charge disclosures | 2026-11-12 18:19 CST |
| P9 | NVIDIA, [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581022000036/nvda-20220130.htm), Items 1, 7 and 8 and financial statements | 2026-11-12 18:19 CST |
| P10 | NVIDIA, [September 2, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm), Item 1.01, Hugging Face merger agreement | 2026-11-12 18:05 CST |
| P11 | AMD, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), segment revenue and operating income | 2026-11-12 18:00 CST |
| P12 | Intel, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), DCAI segment results | 2026-11-12 18:00 CST |
| P13 | Microsoft, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), Business, Competition and data-center infrastructure | 2026-11-12 18:00 CST |
| O1 | Valve, [Steam Hardware & Software Survey, October 2026](https://store.steampowered.com/hwsurvey/), GPU vendor usage | 2026-11-12 18:10 CST |
| O2 | Reddit r/LocalLLaMA, [“Did AMD just fix ROCm…”](https://www.reddit.com/r/LocalLLaMA/comments/1vtqrv1/did_amd_just_fucking_fix_rocm_and_nobody_told_me/), post and comments | 2026-11-12 18:27 CST |
| O2b | Reddit r/LocalLLaMA, [“How is running local AI models on AMD GPUs today?”](https://www.reddit.com/r/LocalLLaMA/comments/1q0mg6w/how_is_running_local_ai_models_on_amd_gpus_today/), practitioner comments | 2026-11-12 18:27 CST |
| O3 | Glassdoor, [“NVIDIA Reviews”](https://www.glassdoor.com/Reviews/NVIDIA-Reviews-E7633.htm), aggregate rating and category scores | 2026-11-12 18:29 CST |
| O4 | Indeed, [“NVIDIA Employee Reviews”](https://www.indeed.com/cmp/Nvidia/reviews?start=1), aggregate and category scores | 2026-11-12 18:29 CST |

The decisive research findings are that NVIDIA’s demonstrated competitive protection resides principally in CUDA switching costs, its proprietary complement network and time-limited IP—not growth or market share; that current profitability is unusually strong but reported net income is materially inflated by investment gains; and that the company now carries much larger working-capital, supply, investment, guarantee and leadership risks than its traditional fabless description implies.