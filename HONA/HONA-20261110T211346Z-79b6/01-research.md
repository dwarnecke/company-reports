# HONA research

This stage identifies the business and establishes historical inputs; it does not choose scenarios, probabilities, growth assumptions, or a value. No market quote, consensus estimate, analyst target, or reverse DCF was used.

Unless stated otherwise, amounts are USD millions.

- **[F]** sourced fact
- **[D]** derived from sourced figures
- **[J]** analytical judgment
- **[U]** information the available evidence does not establish

Calculations were reproduced with decimal arithmetic in [01-research-baseline.ps1](C:\Users\Dylan\projects\company-reports\HONA\HONA-20261110T211346Z-79b6\workings\01-research-baseline.ps1).

## Required tables

### Baseline

Trailing twelve months are fiscal 2025 plus the nine months ended September 26, 2026, less the comparable 2025 period. Revenue, income, D&A, and capital expenditure come directly from the issuer’s statements; working-capital investment is the inverse of the cash-flow statement’s working-capital cash effect. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 17,404 [F] | 13,518 [F] | 12,896 [F] | **18,026 [D]** |
| Net income attributable to HONA/common | 2,687 [F] | 1,606 [F] | 2,265 [F] | **2,028 [D]** |
| D&A | 412 [F] | 355 [F] | 303 [F] | **464 [D]** |
| Capital expenditure | 504 [F] | 428 [F] | 372 [F] | **560 [D]** |
| Working-capital investment/(release) | (357) [D] | 940 [D] | 644 [D] | **(61) [D]** |

Recheck:

- Revenue: \(17,404+13,518-12,896=18,026\).
- Net income: \(2,687+1,606-2,265=2,028\).
- D&A: \(412+355-303=464\).
- Capex: \(504+428-372=560\).
- Working-capital investment: \(-357+940-644=-61\), a $61 million TTM release.

The unnormalized owner-cash subtotal before other identified reinvestment and net borrowing is:

\[
2,028+464-560-(-61)=1,993
\]

This is **not normalized owner cash flow**. It still contains the spin, environmental, Flexjet, pension, tariff, and other unusual items discussed below.

The 2026 cash-flow statement also contains $15.843 billion of new debt raised principally to fund a $15.080 billion transfer to the former parent. Mechanically adding the borrowing without the related transfer would create a false owner-cash result. Later valuation work should recognize the spin financing and transfer together and count the resulting debt only once. [S1, financing cash flows and Note 4](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Certified, platform-specific installed content | Switching costs and lock-in | Retained replacement, repair, software, and aftermarket demand; less need to reacquire the customer for every service event | Aircraft systems are integrated into certified platform designs; changing them can require engineering, testing, customer approval, and regulatory recertification. HONA reports sole-source positions on numerous platforms. | Fleet retirement, platform redesign, approved substitute or PMA part, open interfaces, or persistent product/service failure | **Structural**, but separately finite for each platform |
| Existing product and repair approvals | Regulatory and reimbursement standing | Continued access to safety-critical aircraft and repair work while unapproved entrants bear delay and certification expense | Existing FAA and other national-airworthiness approvals, certified facilities, repair processes, and technicians | Revocation, rule change, approved substitution, or loss of compliance | **Structural**, conditional on continuing compliance |
| Economics of long, low-volume platform programs | Efficient scale and entry deterrence | Fewer economically viable bidders for specialized systems and more opportunity to recover development spending over long production and aftermarket lives | Large sunk engineering and certification costs, customer co-development, long qualification periods, and the need to support products for decades | Modular/open architectures, subsidized entry, technological discontinuity, or sufficient demand to support additional suppliers | **Structural** |
| Proprietary installed-base service ecosystem | Distribution and ecosystem control | Recurrent aftermarket access and a lower customer-acquisition burden for supported proprietary equipment | Platform-specific parts, documentation, technical interfaces, maintenance programs, and a global network of more than 90 service locations and authorized partners | Fleet retirement, independent access to parts/data, customer insourcing, approved third-party repair, or service execution failure | **Structural** |
| Issued portion of the owned patent portfolio | Protected IP | Exclusion of direct copying and support for differentiated content or licensing | Legally issued patents within the company’s reported portfolio of more than 9,000 active patent assets, which also includes applications | Each patent’s statutory expiry, invalidation, non-enforcement, or design-around; the filing does not disclose an expiry schedule | **Time-boxed** |
| Proprietary designs and trade secrets | Protected IP | Restricts direct replication of designs, manufacturing methods, and support information | Confidentiality controls and know-how not publicly disclosed or licensed to competitors | Leakage, employee transfer, reverse engineering, independent invention, or loss of secrecy | **Structural while secrecy holds** |

Evidence: company descriptions of installed positions, platform lives, patent assets, regulatory requirements, service facilities, engine/APU fleets, and competition are in the information statement’s “Business,” “Intellectual Property,” “Regulation,” and “Competition” sections. [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

Durability is not assured:

- Third-party parts and MRO, lower-cost competitors, and customer dual-sourcing attack the switching-cost and distribution benefits.
- Fleet retirement and losing positions on new platforms erode all installed-base mechanisms.
- Patent expiry, design-arounds, and the former parent’s control over enforcement of licensed IP weaken protected-IP benefits.
- Open architectures or certification reform could reduce switching and entry costs.
- Supply and delivery failures do not themselves remove the installed barrier, but they can cause customers to design around HONA on later platforms.
- Government and large OEM bargaining power, fixed-price contracts, audits, and termination rights can appropriate part of the moat’s economic benefit.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| $19.324 billion backlog and reported market position | Result mistaken for cause | Demand visibility and execution risk; use only after examining cancellation, delivery, and pricing terms |
| Presence on approximately 90% of the in-service fleet | Result mistaken for cause when stated alone | Evidence supporting platform switching costs and service distribution, not an independent moat |
| Product reliability, safety, speed, or fuel efficiency | Product merit unless protected by IP, certification, or switching cost | Customer demand and product competitiveness |
| Aerospace demand growth and aging fleets | Market opportunity | Industry demand, not a barrier; growth attracts investment and entry |
| New products, pending patent applications, and development programs | Contingent or unproven | Later outcome-specific commercial and execution evidence |
| Honeywell Accelerator, engineering talent, culture, and R&D spending | Capability claim; no comparative cost, yield, quality, or cycle-time result proves rivals cannot match it | Execution assessment |
| Vertical integration and common manufacturing facilities | Claimed cost benefit without demonstrated unmatchable unit-cost evidence | Margin and execution investigation, not a cost-advantage moat |
| Broad product portfolio, 10,000 customers, and three segments | Cushion or diversification | Volatility and concentration risk |
| Supplier partnerships, grants, and access to capital markets | Support rivals can obtain | Funding and execution |
| First-to-market position or a rival’s temporary difficulty | Head start or rival weakness | Near-term competitive conditions |
| Cash, investment-grade ratings, and an undrawn revolver | Cushion, not structural funding advantage | Liquidity and refinancing risk |
| Acquisitions and acquisition experience | Capability claim; realized acquisition returns have not been disclosed | Capital-allocation assessment |
| Honeywell name and trademark licence | A brand benefit or price premium has not been measured; the licence is also paid, field-limited, and terminable beginning in 2032 | Customer trust, operating expense, related-party dependence, and rebranding risk |
| Non-exclusive technology licensed by the former parent | Rivals may be licensed and the former parent generally controls enforcement | Operating continuity and related-party risk |
| Proprietary flight or operating data | Contingent or unproven; the filings do not establish an exclusive dataset that improves the product | Open question, not a current data moat |
| Scale or reported margins by themselves | Result mistaken for cause | Evidence to test the efficient-scale mechanism, not a moat independently |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How rapidly can supplier throughput recover, and at what cost? | The 2026 organic-growth and profit outlook was reduced because of constrained castings, forgings, bearings, machining, skilled labor, sub-tier capacity, and quality problems. Qualification of alternatives requires engineering and customer approvals. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S4](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000020/exhibit991q22026earningsre.htm) | Quarterly delivery, past-due backlog, inventory, expedite cost, source-qualification, and segment-margin disclosure |
| What are the actual aftermarket unit economics? | Aftermarket was 44% of 2025 sales, supported by large installed engine and APU fleets, but no OE-versus-aftermarket margin, price, retention, shop-visit, or maintenance-plan economics are disclosed. [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) | OE and aftermarket contribution margins, shop-visit volumes, renewal/churn, pricing, and maintenance-plan cash economics |
| What is normalized stand-alone income and cash generation? | Current results contain $649 million of TTM spin expense, new debt interest, a $225 million annualized trademark fee, public-company costs, and carve-out allocations. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) | A full stand-alone annual report, cash tax reconciliation, corporate-cost disclosure, and recurring separation-cost run rate |
| Has E&PS profitability been structurally impaired? | E&PS segment profit margin fell from 22.2% in 2023 to 14.6% in 2024 and 12.8% in 2025, before improving to 16.2% in 9M 2026. Flexjet and Bombardier arrangements affected reported results. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) | Program-level margins, delivery performance, warranty expense, settlement recurrence, and supplier recovery |
| What will environmental remediation ultimately cost and when? | $815 million is accrued, while management says aggregate final cost may be two to three times the accrued amount. [S1, environmental contingencies](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) | Site studies, regulator settlements, remediation schedules, insurance/recovery evidence, and cash payments |
| What is the Paradigm and Green litigation exposure? | HONA cannot estimate a Paradigm loss; the securities complaint is early, without a certified class or quantified range. A secondary docket showed post-trial-date filings but no verified disposition. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S9](https://docketnexus.com/case/paradigm-powerboats-incorporated-v-honeywell-international-incorporated-66703647/) | Court orders, verdict, dismissal, settlement, or a company loss-range disclosure |
| How will management allocate capital under $16 billion of principal debt? | The board authorized $3.5 billion of repurchases, declared an inaugural dividend, and retained acquisition ambitions; no repurchases occurred through September 26. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) | Actual debt reduction, repurchases, acquisitions, and disclosed post-acquisition returns |
| How durable are the patent and Honeywell-brand rights? | The issued-patent count and expiry schedule are absent. The paid trademark licence can be terminated by the former parent at its sixth anniversary, June 29, 2032, subject to the agreement’s terms. [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) | Patent-level expiry/challenge data and renewal, termination, enforcement, or rebranding decisions |
| How much cash is genuinely excess and accessible? | $1.558 billion of cash was reported, about $1.0 billion at foreign subsidiaries; no jurisdictional restriction analysis is disclosed. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) | Jurisdiction, tax, legal, repatriation, daily-liquidity, and working-capital data |
| Are stand-alone controls and governance functioning well? | Deloitte gave a clean financial-statement opinion, but did not audit internal control over financial reporting; HONA has only a short stand-alone reporting record. [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) | The 2026 10-K ICFR assessment, later auditor reporting, and the first stand-alone proxy |
| Did CAES and Civitanavi earn adequate returns? | Approximately $2.135 billion was spent, with substantial goodwill and acquired intangibles; no realized ROIC or stand-alone cash return is disclosed. [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) | Acquisition revenue, margin, cash return, synergy, and invested-capital disclosures |
| How concentrated is economic exposure by individual customer and platform? | Segment top-five/top-ten concentration is disclosed, but named customer and program economics are not. | Named-customer/program revenue, margin, contract duration, termination rights, and renewal disclosures |

---

## Valuation date and security

**Valuation date:** November 10, 2026 [F], obtained from the shell in America/Chicago at `2026-11-10T15:19:53.7744490-06:00`.

**Security:** HONA identifies **Honeywell Aerospace Inc. common stock, par value $0.01 per share**, listed on Nasdaq under **HONA**. It is the company’s single outstanding common class. The charter authorizes 40 million preferred shares, but none was issued at September 26, 2026. [S1, cover page and balance sheet](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

The analysis is tied to this publicly traded common class.

## Baseline inputs

### Financial history

HONA’s audited carve-out statements cover 2023–2025. Earlier Honeywell filings provide Aerospace segment data for 2021 and 2022, but not stand-alone HONA net income, working capital, or SBC. Those earlier figures are therefore directional rather than a continuous common-stock history.

| Period | Revenue | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue | Segment-profit margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 predecessor segment | 11,026 [F] | U | 2.52% [D] | 2.58% [D] | U | U | 27.67% [D] |
| 2022 predecessor segment | 11,827 [F] | U | 2.36% [D] | 2.08% [D] | U | U | 27.29% [D] |
| 2023 carve-out | 13,790 [F] | 20.93% [D] | 2.19% [D] | 2.81% [D] | 1.21% [D] | 0.53% [D] | 27.37% [D] |
| 2024 carve-out | 15,445 [F] | 18.24% [D] | 2.24% [D] | 3.16% [D] | 3.02% [D] | 0.48% [D] | 24.01% [D] |
| 2025 carve-out | 17,404 [F] | 15.44% [D] | 2.37% [D] | 2.90% [D] | (2.05)% [D] | 0.48% [D] | 23.47% [D] |
| TTM through September 2026 | 18,026 [D] | 11.25% [D] | 2.57% [D] | 3.11% [D] | (0.34)% [D] | 0.61% [D] | 22.63% [D] |

Sources: HONA audited statements and segment tables for 2023–2025; Honeywell’s 2022 Form 10-K for the predecessor segment. [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) [S5](https://www.sec.gov/Archives/edgar/data/773840/000077384023000013/hon-20221231.htm)

“Segment profit” is not GAAP operating income. It excludes, among other items, acquisition-intangible amortization, stock compensation, environmental charges, pension items, transaction expense, interest, taxes, and the trademark fee. It should not be compared directly with peer GAAP operating margins.

Segment history:

| Segment | 2023 | 2024 | 2025 | 9M 2026 |
|---|---:|---:|---:|---:|
| Electronic Solutions revenue / margin | 5,098 / 31.0% | 6,025 / 31.7% | 6,816 / 29.2% | 5,299 / 28.9% |
| Engines & Power Systems revenue / margin | 4,595 / 22.2% | 4,731 / 14.6% | 5,411 / 12.8% | 4,341 / 16.2% |
| Control Systems revenue / margin | 4,097 / 30.9% | 4,689 / 26.2% | 5,177 / 29.4% | 3,878 / 28.3% |

All margins are derived from disclosed segment revenue and profit. [S1, Note 12](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S2, segment information](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

### Current guidance and operating indicators

At the third-quarter release, management reported:

- 2026 organic growth of **4%–5%** [F].
- Pro forma adjusted EBIT of **$4.375–$4.425 billion** [F].
- Adjusted EPS of **$7.85–$8.00** [F].
- Second-half free cash flow of **$1.2–$1.4 billion** [F].
- Backlog of **$19.324 billion**, up 12%, and TTM orders up 9% [F].

These are company non-GAAP measures and guidance, not forecast inputs selected by this research stage. The issuer said complete GAAP reconciliation was unavailable because of the separation and other uncertain items. [S3](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm)

The second-quarter guidance reduction was material: organic growth moved from 7%–9% to 4%–5%, and adjusted EBIT from $4.65–$4.75 billion to $4.35–$4.45 billion, principally because of supply-chain constraints. [S4](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000020/exhibit991q22026earningsre.htm)

### Non-recurring and normalization items

| Item | Amount and period | Accounting location | Analytical treatment |
|---|---|---|---|
| Spin/separation expense | 2025: 269; 9M26: 540; 9M25: 160; **TTM: 649 [D]** | Other/transaction expense and segment-profit reconciliation | Unusual and related to separation, but the continuing public-company cost base must not be removed |
| Flexjet settlement | 2025 revenue reduction 312; segment-profit charge 373; cash paid 434 across December 2025 and Q1 2026 | Revenue, segment profit, and cash flows | Non-recurring settlement, but evidence of contractual and delivery risk; MSA extended through 2035 |
| Bombardier strategic agreement | 2024 revenue and segment-profit reduction of 372 | E&PS revenue and segment profit | Upfront, non-recurring accounting effect connected to intended future platform content |
| Environmental expense | 2023: 204; 2024: 235; 2025: 389; 9M26: 61; 9M25: 363; **TTM: 87 [D]** | Other expense/segment reconciliation | Volatile but recurring exposure; do not normalize it entirely away |
| Acquisition-intangible amortization | 2023: 17; 2024: 34; 2025: 52; 9M26: 72; 9M25: 37; **TTM: 87 [D]** | Amortization and segment reconciliation | Recurring accounting cost; already included in D&A and therefore added back only once in owner cash flow |
| Trademark licence | 9M26 and TTM expense: 54 | Related-party expense | Contractual continuing cost, not an unusual item; gross cash commitment is $1.125 billion over five years |
| IEEPA tariff refunds | Q3 2026 benefit: 50 | Segment profit | Non-recurring benefit; the exact GAAP net-income line effect is not separately disclosed |
| DOJ cybersecurity settlement | $2.043 million, September 2026 | Not separately identified in the financial statements | Immaterial to current totals; allegations covered April 2020–December 2023 |
| Pension income | 9M26 income 72 versus 9M25 expense 4 | Non-operating pension income/expense | Volatile; exact comparable TTM normalization is not established from the carve-out presentation |
| Goodwill impairment | None in 2023–2025 | Goodwill note | No adjustment |

Sources: [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm), [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm), and [S8](https://www.justice.gov/opa/pr/honeywell-aerospace-inc-agrees-pay-over-2m-settle-false-claims-act-allegations-failing).

### Balance sheet and excess assets

At September 26, 2026:

- Cash and equivalents: **$1.558 billion** [F].
- Cash held by foreign subsidiaries: approximately **$1.0 billion** [F].
- Debt principal: **$16.005 billion** [D].
- Debt carrying amount after unamortized issuance costs: **$15.856 billion** [F].
- Undrawn revolving facility: **$4.0 billion** [F].
- Commercial paper program: $4.0 billion authorized, with no amount outstanding [F].
- Pension asset: **$3.039 billion** [F], restricted to pension obligations and therefore not an excess shareholder asset.
- Environmental accrual: **$815 million** [F].

Debt principal:

| Instrument | Principal | Maturity |
|---|---:|---:|
| 3.90% notes | 1,250 | 2028 |
| 4.00% notes | 1,250 | 2029 |
| SOFR + 0.63% term loan | 500 | 2029 |
| 4.30% notes | 2,000 | 2031 |
| 4.60% notes | 1,750 | 2033 |
| 4.95% notes | 3,250 | 2036 |
| 5.622% notes | 1,000 | 2046 |
| 5.732% notes | 3,500 | 2056 |
| 5.852% notes | 1,500 | 2066 |
| Other | 5 | Various |
| **Total principal** | **16,005** |  |

Contractual principal maturities are approximately $3 million in 2027, $1.251 billion in 2028, $1.751 billion in 2029, none in 2030, $2.0 billion in 2031, and $11.0 billion thereafter. [S1, Note 4](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

**Minimum operating cash:** **$1.0 billion [J]**. This is anchored to management’s stated anticipated post-separation cash balance, the company’s scale, defense and fixed-price working-capital needs, and recent $940 million YTD working-capital investment.

**Excess cash:** \(1,558-1,000=\mathbf{558}\) [D/J].

This is not a conclusion that all $558 million is freely distributable. The filing does not provide the jurisdictional and tax detail needed to establish whether the approximately $1.0 billion held abroad is restricted or costly to repatriate. The $1.0 billion operating reserve effectively prevents counting that foreign pool separately as excess.

Environmental sensitivity:

- Accrued: $815 million [F].
- Company-indicated possible aggregate final cost at two to three times accrual: **$1.630–$2.445 billion [D]**.
- Implied unaccrued incremental exposure: **$815 million–$1.630 billion [D]**.

This is a bound derived from management’s disclosure, not a predicted liability.

### Shares

- Cover-page shares outstanding on September 26, 2026: **317.031836 million** [F].
- Q3 basic weighted-average shares: **317.0 million** [F].
- Q3 diluted weighted-average shares: **317.7 million** [F].
- Incremental dilution represented in the Q3 denominator: approximately **0.668 million** [D].
- Outstanding equity awards included approximately 1.3 million RSUs and 4.2 million options; approximately 1.9 million awards were antidilutive in Q3. [S1, cover, Note 7, and EPS note](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

**Best-supported valuation denominator:** **317.7 million diluted shares [J]**.

It is a quarterly weighted-average proxy, not an exact November 10 fully diluted count. Adding all gross options and RSUs to it would overstate dilution because exercise prices, treasury-stock treatment, vesting, and already included awards matter. No later issuer filing establishes a better valuation-date count.

## Company investigation

### Business model

HONA sells aerospace systems, equipment, software, maintenance, repair, overhaul, spares, and engineering services to commercial OEMs and operators, defense customers, and governments. The business reports three operating segments. [S2, Business and segment descriptions](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

**Electronic Solutions**

- 2025 revenue: $6.816 billion, 39% of total.
- Avionics, navigation, communications, sensors, displays, flight management, radar, surveillance, and space/defense electronics.
- Five largest customers represented approximately 37% of segment sales.
- Economics depend on platform selection, installed content, production volume, upgrades, software, spares, and support.

**Engines & Power Systems**

- 2025 revenue: $5.411 billion, 31%.
- Turbofan and turboprop engines, auxiliary power units, propulsion, and electric-power systems.
- Ten largest customers represented approximately 43% of segment sales.
- The installed base includes more than 20,000 engines and approximately 47,000 APUs.
- Economics include initial equipment, pay-per-visit and maintenance-plan service, shop visits, parts, and long platform lives.

**Control Systems**

- 2025 revenue: $5.177 billion, 30%.
- Air and thermal systems, environmental controls, actuation, motion control, wheels and brakes, and federal solutions.
- Five largest customers represented approximately 30% of segment sales.
- Economics depend on equipment volume, aircraft utilization, repair cycles, replacement parts, and defense programs.

2025 sales by end market were:

| End market | Revenue | Share |
|---|---:|---:|
| Commercial aftermarket | 7,661 | 44% |
| Commercial original equipment | 2,594 | 15% |
| Defense and space | 7,149 | 41% |

The 9M 2026 mix was $6.123 billion aftermarket, $2.026 billion OE, and $5.369 billion defense and space. [S1, revenue disaggregation](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

Products represented about 57% of 2025 sales and services 43%. Product revenue is generally recognized at shipment or over time where contract terms qualify. Defense equipment and engineering work often use cost-to-cost recognition; maintenance can use right-to-invoice or contractual progress measures. Contracts include fixed prices, progress payments, milestones, customer advances, and long-duration obligations. [S2, revenue-recognition policy](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

The main owner-cash drivers are:

1. Flight hours, fleet utilization, shop visits, and maintenance pricing.
2. Aircraft and engine production rates and HONA content per platform.
3. Defense appropriations, contract awards, funding, and execution.
4. Supplier throughput and the cost of shortages, expedites, and quality failures.
5. Price realization relative to material and labor inflation.
6. Fixed-price program performance and warranty/settlement costs.
7. R&D, production capacity, capex, inventory, and customer advances.
8. Interest on $16 billion of debt.
9. The five-year trademark payment and continuing stand-alone corporate costs.
10. Environmental, litigation, and regulatory cash requirements.

### Industry structure and competitors

The aerospace-systems industry has long platform cycles, high engineering and certification expense, relatively few qualified suppliers in many niches, strong OEM and government purchasing power, and valuable aftermarket revenue once equipment is installed. Certification raises entry costs but also slows HONA’s ability to qualify replacement suppliers.

Named competitors include:

- Electronic Solutions: BAE Systems, RTX/Collins Aerospace, Garmin, L3Harris, Safran, SpaceX/Starlink, Teledyne, and Thales.
- Engines & Power Systems: GE Aerospace, RTX/Pratt & Whitney, Rolls-Royce, Safran, and Williams International.
- Control Systems: RTX/Collins, Liebherr, Parker-Hannifin, Safran, and Woodward. [S2, Competition](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

Primary filings do not disclose reliable product-category market shares. HONA’s approximately 90% fleet presence is an installed-coverage statistic, not a share of current revenue or new awards. No unsupported market-share estimate is supplied.

Selected 2025 competitor economics:

| Company/segment | Revenue | Segment profit | Margin |
|---|---:|---:|---:|
| HONA total segments | 17,404 | 4,085 | 23.5% |
| GE Aerospace Commercial Engines & Services | 33,314 | 8,861 | 26.6% |
| GE Aerospace Defense & Propulsion Technologies | 10,554 | 1,296 | 12.3% |
| RTX Collins Aerospace | 30,196 | 4,923 | 16.3% |
| RTX Pratt & Whitney | 32,916 | 2,596 | 7.9% |

Sources: [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm), [S6](https://www.sec.gov/Archives/edgar/data/40545/000004054526000008/ge-20251231.htm), and [S7](https://www.sec.gov/Archives/edgar/data/101829/000010182926000006/rtx-20251231.htm).

These segment measures are not fully comparable because product mix and excluded corporate, pension, amortization, environmental, and transaction costs differ.

Substitution threats include alternative avionics and connectivity, lower-cost independent MRO, approved replacement parts, platform redesigns, new propulsion technology, open architectures, and customer insourcing. HONA itself acknowledges that third parties can offer lower-cost replacement parts and services.

### Customers and suppliers

HONA serves approximately 10,000 customers and employs approximately 36,000 people. No individual customer concentration sufficient to identify the customer is disclosed, but segment top-customer concentrations are material. [S3](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm)

U.S. government sales were approximately:

- 2023: $3.313 billion.
- 2024: $4.143 billion.
- 2025: $4.604 billion, or 26.5% of revenue.

Government customers can audit costs, adjust prices, terminate contracts for convenience or default, suspend contractors, and impose cybersecurity, sourcing, export, and accounting requirements. That bargaining power can limit the economic return from otherwise strong installed positions. [S2, “U.S. Government Sales” and regulation](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

Supplier power is concentrated in specialized castings, forgings, bearings, machining, electronics, and other certified components. Some inputs are available only from sole or limited sources. Alternatives often require HONA engineering work and customer approval. Current supply problems involve skilled labor, capacity, sub-tier failures, and quality—not merely commodity availability. [S1, MD&A](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

This creates a contradiction important for later analysis: certification and specialization protect HONA from new competitors, but the same mechanisms make its supply chain slow to replace and give critical suppliers bargaining power.

### Unit economics and returns on capital

The public evidence supports the direction of unit economics but not a full calculation:

- An installed system can generate spares, repairs, upgrades, and maintenance for a platform life that can exceed 30 years.
- HONA reports content on approximately 90% of the in-service fleet and more than 250 in-production platforms.
- The large engine and APU fleets support recurrent maintenance demand.
- Scale spreads development, certification, service-network, and engineering costs over more units and service events.
- OE pricing can be used to secure later aftermarket economics, while fixed-price development and supply contracts can produce losses when cost or delivery assumptions fail.

However, HONA does not disclose:

- OE versus aftermarket contribution margins.
- Customer acquisition or platform-development cost by award.
- Maintenance-plan renewal and churn.
- Per-shop-visit revenue and cost.
- Program-level invested capital.
- Platform-level warranty or settlement economics.
- Segment cash return on invested capital.

Accordingly, a defensible “one unit/customer/platform” ROIC cannot be established. Segment margin is the best disclosed operating indicator, but it is not a unit return and excludes material corporate costs.

### Management and capital allocation

**Leadership**

- Jim Currier has served as Aerospace president and CEO since August 2023 and has worked at Honeywell since 2006.
- Joshua Jepsen is CFO.
- Revenue increased from 2023 through 2025, but the new stand-alone company reduced 2026 guidance shortly after separation because supply constraints were more severe than anticipated. The evidence therefore supports a mixed execution record, not a conclusive management-quality judgment. [S2, management biographies](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

Currier’s disclosed compensation includes:

- Base salary: $1.4 million.
- Target annual incentive: 175% of salary.
- Annual long-term incentive target: $13 million.
- One-time $9 million separation bridge award, half options and half RSUs. [S13](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000020/hona-20260723.htm)

Historical Honeywell performance awards used revenue, segment margin, ROI, and relative TSR measures, but the evidence does not yet establish how the first full HONA stand-alone compensation program will balance growth, returns, leverage, and per-share value.

**Capital allocation**

- CAES acquisition: approximately $1.935 billion net cash.
- Civitanavi acquisition: approximately $200 million.
- Combined cash acquisition spending: approximately $2.135 billion.
- The acquisitions produced substantial goodwill and acquired intangibles; realized ROIC is not disclosed.
- Capital expenditures were $387 million in 2023, $488 million in 2024, and $504 million in 2025.
- The separation placed approximately $16 billion of debt on HONA and funded a $15.080 billion transfer to Honeywell.
- The board authorized $3.5 billion of repurchases in July 2026, with none completed through September 26.
- The inaugural quarterly dividend was $0.40 per share. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S2](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

The filings do not establish that the acquisitions or planned capacity spending have earned returns above the cost of capital.

### Governance and ownership

HONA has one common class and no issued preferred shares. Governance protections include a classified board that phases out by 2030 and, during the transition, supermajority provisions for some director-removal or governance actions. [S2, corporate governance](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

Reported major holders include:

- Vanguard Capital: 23.914 million shares, 7.54%, as of June 30, 2026. [S10](https://www.sec.gov/Archives/edgar/data/2089271/000210011926001417/0002100119-26-001417.txt)
- BlackRock: 20.878 million shares, 6.6%, as of June 30, 2026. [S11](https://www.sec.gov/Archives/edgar/data/2089271/000201238326002518/xslSCHEDULE_13G_X02/primary_doc.xml)

Neither filing indicates voting control. The pre-separation information statement estimated directors and officers as a group owned less than 1%, but that estimate preceded final distribution and subsequent awards. Craig Arnold later purchased 6,400 shares at $156, while Currier’s initial Form 4 reported 2,261 directly held shares plus equity awards. [S12](https://www.sec.gov/Archives/edgar/data/2089271/000162828026060444/xslF345X06/wk-form4_1788466285.xml)

**Related parties**

The separation agreements were prepared while HONA remained wholly owned by Honeywell and were not negotiated between independent parties:

- HONA received generally perpetual, non-exclusive licences to certain former-parent IP.
- The Honeywell trademark licence costs a gross $1.125 billion over five years.
- Honeywell generally controls enforcement of licensed IP.
- The trademark agreement is field-limited and can be terminated by Honeywell at its sixth anniversary, with a stated refund mechanism.
- Transition services generally last no more than two years and are provided at agreed cost.

These arrangements preserve operating continuity but create cost, enforcement, and rebranding dependencies. [S2, separation and trademark agreements](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

**Reporting**

Deloitte has audited HONA since 2025 and issued an unqualified opinion on the carve-out financial statements. It was not required to audit internal control over financial reporting. Management reported disclosure controls effective in the latest quarter, but the company has only a brief stand-alone record. [S1, controls](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S2, auditor report](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

### Litigation and regulation

**Environmental**

HONA is responsible for remediation at numerous current and former sites. The $815 million accrual and management’s two-to-three-times aggregate-cost disclosure make this the largest quantified off-balance-sheet uncertainty. Timing and recoveries remain uncertain. [S1, environmental contingencies](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

**Flexjet**

The 2025 settlement reduced revenue by $312 million, reduced segment profit by $373 million, and required $434 million of cash. It resolved the immediate dispute and extended the master supply agreement to 2035, but it also demonstrates how delivery and contractual performance can transfer value to a concentrated customer. [S2, Flexjet proceeding](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)

**Paradigm Powerboats**

The latest 10-Q described a November 2026 trial timetable and stated that a loss could not be estimated. A secondary docket subsequently showed an amended complaint, answer, and transcript-related filings through November 4, but no primary order establishing a verdict or settlement was found. The exposure remains unresolved; the secondary docket is a lead, not primary proof. [S1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) [S9](https://docketnexus.com/case/paradigm-powerboats-incorporated-v-honeywell-international-incorporated-66703647/)

**Securities litigation**

The Green complaint filed in September 2026 alleges misleading statements concerning supply-chain conditions, outlook, and cybersecurity. The proceeding is early; no class has been certified and no loss range is available. Allegations are not established facts. [S1, legal proceedings](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)

**Cybersecurity settlement**

HONA agreed to pay $2,042,518 to settle U.S. False Claims Act allegations concerning compliance with contractual cybersecurity requirements from April 2020 through December 2023. The DOJ characterized these as allegations; the settlement is not evidence of adjudicated liability. [S8](https://www.justice.gov/opa/pr/honeywell-aerospace-inc-agrees-pay-over-2m-settle-false-claims-act-allegations-failing)

**Regulation**

Material regimes include:

- FAA, EASA, U.K. CAA, Transport Canada, and other airworthiness and repair approvals.
- FAR/DFARS, cost accounting, procurement integrity, audit, and government termination provisions.
- ITAR, EAR, OFAC, sanctions, and export controls.
- NIST and contractual cybersecurity rules.
- Environmental remediation, hazardous materials, emissions, and workplace safety.
- Tariffs, trade restrictions, and international tax/Pillar Two rules.

No filing identifies a single pending rule change with a reliably quantifiable effect. The evidence supports exposure, not a numerical forecast.

### Outside views and contrary evidence

Outside sources were used only to identify questions:

- Aviation trade coverage said supply-chain problems were worse than initially expected.
- Reuters reported investor concern that suppliers might prioritize HONA below larger aerospace customers after the separation.
- Employee reviews and practitioner discussion raised culture and supply-chain integration concerns, but samples were small and self-selected.

The verified primary evidence is narrower: the company cut guidance, identified a relatively small number of constrained component categories and sub-tier suppliers, reported limited rapid alternatives, and acknowledged near-term margin pressure. Claims about supplier prioritization or corporate culture remain judgments rather than established facts. [HONA supply-chain FAQ](https://investor.honeywellaerospace.com/news-releases/news-release-details/hona-investor-horizons-supply-chain-frequently-asked-investor) [Reuters syndication](https://www.investing.com/news/stock-market-news/a-leaner-more-focused-honeywell-aerospace-projects-strong-growth-after-spinoff-4724734?ampMode=1)

## Source register

All sources were retrieved November 10, 2026, approximately 15:13–15:55 CST.

1. **SEC / Honeywell Aerospace Inc.**, “Quarterly Report on Form 10-Q for the quarter ended September 26, 2026,” cover; financial statements; Notes 2, 4, 7, legal contingencies and segment information; MD&A and controls. [Filing](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)
2. **SEC / Honeywell Aerospace Inc.**, “Information Statement,” audited statements and Deloitte report; Business; Risk Factors; revenue recognition; segment information; separation agreements; ownership and governance. [Filing exhibit](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm)
3. **Honeywell Aerospace**, “Third Quarter 2026 Earnings Release,” results, backlog, segment performance, and guidance tables. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm)
4. **Honeywell Aerospace**, “Second Quarter 2026 Earnings Release,” revised outlook and supply-chain explanation. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000020/exhibit991q22026earningsre.htm)
5. **Honeywell International**, “2022 Annual Report on Form 10-K,” Aerospace segment revenue, profit, D&A, and capital expenditure tables for 2021–2022. [Filing](https://www.sec.gov/Archives/edgar/data/773840/000077384023000013/hon-20221231.htm)
6. **GE Aerospace**, “2025 Annual Report on Form 10-K,” segment results, Commercial Engines & Services and Defense & Propulsion Technologies tables. [Filing](https://www.sec.gov/Archives/edgar/data/40545/000004054526000008/ge-20251231.htm)
7. **RTX Corporation**, “2025 Annual Report on Form 10-K,” Collins Aerospace and Pratt & Whitney segment-results tables. [Filing](https://www.sec.gov/Archives/edgar/data/101829/000010182926000006/rtx-20251231.htm)
8. **U.S. Department of Justice**, “Honeywell Aerospace Inc. Agrees to Pay Over $2M to Settle False Claims Act Allegations…,” September 1, 2026, settlement amount and allegation period. [Release](https://www.justice.gov/opa/pr/honeywell-aerospace-inc-agrees-pay-over-2m-settle-false-claims-act-allegations-failing)
9. **DocketNexus**, “Paradigm Powerboats, Inc. v. Honeywell International Inc.,” docket entries through November 4, 2026. Secondary source used only for unresolved-status checking. [Docket](https://docketnexus.com/case/paradigm-powerboats-incorporated-v-honeywell-international-incorporated-66703647/)
10. **SEC / Vanguard Capital**, Schedule 13G, June 30 position, filed July 31, 2026, items 5–9. [Filing](https://www.sec.gov/Archives/edgar/data/2089271/000210011926001417/0002100119-26-001417.txt)
11. **SEC / BlackRock**, Schedule 13G, June 30 position, filed July 28, 2026, items 5–9. [Filing](https://www.sec.gov/Archives/edgar/data/2089271/000201238326002518/xslSCHEDULE_13G_X02/primary_doc.xml)
12. **SEC / Craig Arnold**, Form 4, September 1, 2026 purchase and post-transaction ownership. [Filing](https://www.sec.gov/Archives/edgar/data/2089271/000162828026060444/xslF345X06/wk-form4_1788466285.xml)
13. **SEC / Honeywell Aerospace**, Form 8-K dated July 23, 2026, executive-compensation arrangements and one-time CEO equity award. [Filing](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000020/hona-20260723.htm)
14. **Honeywell Aerospace Investor Relations**, “Investor Horizons: Supply Chain Frequently Asked Investor Questions,” constrained-component categories, source qualification, and near-term margin comments. [Company FAQ](https://investor.honeywellaerospace.com/news-releases/news-release-details/hona-investor-horizons-supply-chain-frequently-asked-investor)

## Findings carried forward

- HONA has real platform switching, certification, efficient-scale, service-distribution, and protected-IP barriers. Installed base, backlog, breadth, and reported margins are evidence or results—not independent moats.
- TTM revenue is $18.026 billion, attributable net income $2.028 billion, D&A $464 million, capex $560 million, and working-capital release $61 million.
- The $1.993 billion raw owner-cash subtotal is materially unnormalized and must not be capitalized without adjusting recurring stand-alone costs and identified unusual items.
- The most consequential baseline liabilities are $16.005 billion of debt principal and environmental costs whose disclosed aggregate bound is $1.630–$2.445 billion.
- The best-supported diluted count is 317.7 million, with a valuation-date precision limitation.
- Aftermarket economics appear central but are not separately disclosed; platform-level returns and acquisition ROIC cannot presently be established.
- Supply constraints are the principal current operating contradiction: the certification and specialization that support competitive barriers also make alternative supply difficult.
- E&PS margin deterioration, stand-alone cost normalization, environmental cash cost, foreign-cash accessibility, litigation, and management’s post-spin capital allocation are the decisive unresolved issues for the weigh stage.