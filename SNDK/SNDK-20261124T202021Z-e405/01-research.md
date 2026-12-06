# Sandisk Corporation (NASDAQ: SNDK) — research stage

**Valuation date:** November 24, 2026, read from PowerShell in America/Chicago.  
**Currency:** USD millions unless stated otherwise.  
**Evidence notation:** **[S]** directly sourced; **[D]** derived from sourced figures; **[J]** judgment or interpretation.

## Research conclusion

Sandisk is a single-segment NAND-flash designer and supplier whose economics are currently dominated by an exceptional pricing and mix cycle. The 53-week trailing period ended October 2, 2026 produced $28.971 billion of revenue, $20.993 billion of operating income and $19.422 billion of net income [D]. Those figures should not be treated as normalized: in Q1 FY2027, revenue rose 378% even though total exabytes sold rose only about 10%, with revenue per gigabyte up almost 320% in Datacenter and more than 450% in Edge [S1, S2].

The company nevertheless has tangible present-day barriers: shared manufacturing scale and process technology with Kioxia, controller/firmware expertise, a large patent and trade-secret portfolio, lengthy customer qualification, multi-year customer contracts and a recognized consumer brand. None is unconditionally structural. Flash Ventures expires in 2034, current New Business Model contracts last only several years, and technological barriers survive only if Sandisk continues to execute its roadmap [J].

The balance sheet is unusually strong for a cyclical manufacturer: $5.136 billion cash, $2.289 billion of marketable Nanya shares and no funded debt at October 2, 2026 [S2]. That is offset by $13.066 billion of disclosed purchase, Flash Ventures and lease commitments, $838 million of Flash Ventures lease guarantees, and substantial customer advances and refundable deposits [S2].

The central valuation question for later stages is therefore not whether the current results are real—they are—but how much represents durable contractual economics rather than a temporary increase in NAND prices and scarcity [J].

## Security and corporate identity

- **Legal issuer:** Sandisk Corporation, a Delaware corporation [S1, S2].
- **Security:** Common stock, $0.01 par value [S2, S6].
- **Exchange and ticker:** Nasdaq Global Select Market, **SNDK** [S1, S2].
- Sandisk separated from Western Digital on February 21, 2025 and began regular-way trading on February 24, 2025 [S1]. Pre-separation results are carve-out financial statements derived from WDC records and allocations, so they are not perfectly comparable with standalone results [S1].
- An **8-for-1 forward stock split** became effective at 4:01 p.m. Eastern on November 19, 2026; split-adjusted trading began November 20 [S6].

### Current share count

- October 26 outstanding basic shares were 142.289365 million before the split, or **1,138.314920 million post-split** [S2, D].
- Q1 FY2027 diluted weighted-average shares were 154 million before the split, or **1.232 billion post-split** [S2, D].
- Management’s Q2 FY2027 guidance used approximately 151 million diluted shares before the split, or **1.208 billion post-split** [S5, D].
- **Modeling conclusion:** use **approximately 1.208 billion diluted shares** as the closest current proxy [J]. It is guidance, not a literal point-in-time fully diluted count, and will move with repurchases, equity vesting and the share price.

## Financial baseline and cyclicality

TTM figures are FY2026 plus Q1 FY2027 less Q1 FY2026. Because FY2026 contained 53 weeks and both first quarters contained 14 weeks, this is a trailing four-quarter **53-week** reporting span [S1, S2, D]. The calculations and reconciliation checks are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/01-research-baseline.ps1).

### Current economics

- TTM revenue was **$28.971 billion**, gross margin **79.95%**, and operating margin **72.46%** [D].
- FY2026 revenue was $20.248 billion versus $7.355 billion in FY2025. Gross margin rose from 30.1% to 71.5%; FY2024 gross margin was only 16.1% [S1, D].
- Q1 FY2027 gross margin reached **85.0%** and operating margin 79.6% [S2].
- Total Q1 exabytes rose only about 10% year over year while revenue rose 378%. The current earnings step-up is therefore principally price and mix rather than equivalent physical-volume growth [S2, J].
- FY2023 provides useful downside-cycle context: revenue was $6.086 billion, operating loss $2.035 billion and net loss $2.143 billion [S3]. The same business has recently produced margins from deeply negative to approximately 80%, demonstrating the magnitude of NAND cyclicality [J].

### Cash flow and working capital

Reported TTM operating cash flow was $17.546 billion and capex $181 million, implying $17.365 billion of simple CFO-minus-capex free cash flow [D]. That is not normalized cash generation:

- Sandisk received substantial NBM advances and deposits. For Q1 FY2027, management reduced reported free cash flow of $6.309 billion by $465 million for NBM payments and $148 million for net Flash Ventures activity to reach adjusted free cash flow of $5.696 billion [S5].
- At October 2, contract liabilities were $1.529 billion and refundable customer deposits were $1.597 billion [S2]. These provide cash now but create future delivery or refund obligations.
- Consolidated capex excludes most wafer-fab economics because Flash Ventures is equity-method accounted. Net equipment loans to Flash Ventures were another $433 million in the TTM period [D].
- Sandisk also had $7.141 billion of Flash Ventures commitments and $5.628 billion of purchase and other obligations at October 2 [S2].

“Working-capital investment” below is the negative of the cash-flow-statement effects of receivables, inventory, payables, related-party payables, accrued expenses and compensation, refund liabilities, contract liabilities, taxes payable and other operating assets/liabilities. A positive figure is a cash use [D].

There is a material filing inconsistency. The FY2026 MD&A says operating-asset-and-liability changes **used $212 million in FY2026** and **provided $380 million and $86 million in FY2025 and FY2024**. Adding the audited cash-flow-statement lines produces exactly the reverse: a $212 million source in FY2026 and uses of $380 million and $86 million in FY2025 and FY2024 [S1, D]. The FY2025 10-K agrees that FY2025 used $380 million but still describes FY2024 as providing $86 million [S3]. The baseline therefore uses statement arithmetic and flags the narrative as erroneous.

A supplemental “core” measure excludes tax payable and the opaque “other assets and liabilities” line. It shows a $2.948 billion TTM cash investment, principally receivables and inventory, partly offset by customer advances [D].

### Reinvestment

- **R&D:** $1.396 billion TTM; R&D is expensed rather than presented as capitalized development [S1, S2, D].
- **Consolidated PP&E capex:** $181 million TTM [D].
- **Flash Ventures equipment financing:** $433 million net TTM loan investment; gross new loans were $526 million and repayments $93 million [D].
- **Acquisitions/bought intangibles:** no acquisition cash outflow or material newly acquired finite-lived intangibles was disclosed for the periods shown [S1]. Finite-lived intangible assets were immaterial at July 3, 2026 and fully amortized at June 27, 2025 [S1].
- **Capitalized software:** not separately disclosed. PP&E combines computer equipment and software, so no defensible cash amount can be isolated [S1].
- **Nanya investment:** $970 million was invested in FY2026. This is a financial and strategic investment, not operating capex; its fair value was $2.289 billion at October 2 and the shares are subject to a three-year statutory lock-up [S1, S2].
- Nanya mark-to-market gains included in net income were $808 million in FY2026 and $513 million in Q1 FY2027, or **$1.321 billion TTM before tax** [S1, S2, D].

## One-offs and normalization issues

| Period | Items requiring normalization or separate treatment |
|---|---|
| FY2026 | $46 million debt-extinguishment loss; $25 million separation cost; $10 million divestiture loss; $2 million employee/other credit; $11 million underutilization charge; $91 million inventory charges; $808 million Nanya gain below operating income; $93 million legal-settlement expense below operating income [S1]. |
| FY2025 | $1.830 billion goodwill impairment; $67 million separation cost; $21 million employee/other charge; $34 million divestiture gain; $75 million underutilization charge; $45 million inventory charges [S1]. |
| FY2024 | $64 million separation cost; $40 million employee/other net credit, including a $60 million allocated sale-leaseback gain; $249 million underutilization charge; $22 million inventory-reserve release [S1]. |
| FY2023 | $671 million goodwill impairment; $69 million employee/termination charge; $296 million underutilization charge; $108 million market-price inventory write-down [S3]. |

Inventory reserves and underutilization are cycle-dependent but economically recurring in NAND; automatically removing them would overstate through-cycle earnings [J]. Conversely, the Nanya gains are unrealized financial gains and should not be included in normalized operating earnings [J].

The FY2026 effective tax rate was 12% and Q1 FY2027’s rate was about 13% [S1, S2]. Malaysia tax holidays increased FY2026 earnings by $492 million and expire in stages from FY2028 through FY2031. A later-stage model should not perpetuate the current rate without explicitly modeling those expirations and U.S. minimum-tax effects [S1, J].

## How the business earns money

Sandisk reports one operating segment, but disaggregates revenue into Datacenter, Edge and Consumer end markets [S1].

Revenue economics can be approximated as:

> exabytes sold × revenue per gigabyte × product/customer mix − incentives and rebates

Absolute revenue and cost per gigabyte, end-market gross margins and customer profitability are not disclosed. Sales incentives and marketing programs reduced gross revenue by approximately 11% in FY2026, versus 19% in FY2025 and FY2024 [S1].

Costs include NAND wafers, controllers, DRAM and other components, assembly and testing, warranty, and Sandisk’s share of Flash Ventures’ fixed and variable costs. Sandisk must pay half of Flash Ventures’ fixed costs regardless of how much output it takes, creating operating leverage in both directions [S1].

### Datacenter

Products are enterprise SSDs and related flash solutions for hyperscale/public cloud, private cloud, AI infrastructure and transactional workloads [S1].

- FY2026 revenue: **$5.153 billion**, up 437% [S1].
- Exabytes rose almost 120%, while revenue per GB rose almost 150% [S1].
- Q1 FY2027 revenue: $4.802 billion, up 1,685%; exabytes rose almost 330% and revenue per GB almost 320% [S2].
- Datacenter is the fastest-growing end market but still has no disclosed segment margin or customer-level return data [S1, S2].

### Edge

Products include client SSDs and embedded flash for PCs, mobile devices, gaming, automotive, physical AI, industrial devices, wearables and connected-home equipment [S1].

- FY2026 revenue: **$12.160 billion**, up 195% [S1].
- Exabytes grew by high-single digits, while revenue per GB rose almost 180% [S1].
- Q1 FY2027 revenue was $5.832 billion, up 320%, despite a 20% decline in exabytes; revenue per GB rose more than 450% [S2].
- This is the clearest evidence that current reported growth cannot be extrapolated from physical bit demand alone [J].

### Consumer

Products include portable SSDs, memory cards and USB flash drives sold through retail, reseller and distribution channels [S1].

- FY2026 revenue: **$2.935 billion**, up 29%; exabytes declined by mid-teens while revenue per GB rose in the low-50% range [S1].
- Q1 FY2027 revenue fell 39% to $397 million; exabytes fell more than 70%, partly offset by revenue per GB rising more than 110% [S2].
- Brand and distribution remain useful barriers, but the sharp volume contraction argues against treating them as an unqualified growth moat [J].

## Manufacturing and supply chain

All Sandisk NAND wafers come from three Flash Ventures with Kioxia across eight Japanese fabs. Sandisk owns 49.9% of each venture, the partners generally receive half the output each, and Flash Ventures represents approximately 80% of manufacturing capacity in Kioxia’s facilities [S1].

Kioxia owns the fab buildings and supplies manufacturing services at cost; Flash Ventures owns or leases much of the equipment. Sandisk pays cost plus a small markup for wafers and must fund approximately half of capital requirements not covered by venture cash flow [S1].

The arrangements produce scale and capital efficiency, but also create concentration:

- Sandisk is restricted from broadly manufacturing NAND itself or sourcing third-party NAND while the ventures operate [S1].
- All three ventures expire December 31, 2034 unless extended; default, bankruptcy or partner agreement can terminate them earlier [S1].
- Sandisk committed approximately $1.2 billion of direct payments to Kioxia during 2026–2029 for manufacturing services and continued supply through 2034 [S1].
- October 2 exposure comprised $727 million notes receivable, $100 million equity investment, $838 million lease guarantees and $1.279 billion inventory/prepayments, totaling **$2.944 billion** excluding lost profits [S2].
- Remaining K1/Y7/K2 building prepayments were $835 million, plus $459 million of future building commitments through FY2035 [S2].
- Controllers are primarily designed internally but made by third-party foundries. Enterprise SSDs also use externally sourced DRAM, which has experienced shortages [S1].

This arrangement is simultaneously Sandisk’s strongest scale advantage and its largest single operational dependency [J].

## Customers and New Business Models

Customers include computer and device OEMs, cloud service providers, resellers, distributors and retailers [S1].

- No customer exceeded 10% of FY2026 revenue; the top ten represented 44% [S1].
- In Q1 FY2027, two customers each represented 12% of revenue. At October 2, three customers represented 16%, 15% and 11% of receivables [S2].
- International customers represented 82% of FY2026 revenue [S1].

NBMs are multi-year contracts with committed volumes, structured fixed and variable pricing, financial guarantees and, in some cases, cash advances or third-party collateral [S2, S7, S8].

At August 3, 2026, management reported:

- Eight NBM customers;
- $93.9 billion total contract value at floor pricing;
- $91.1 billion remaining performance obligations at floor pricing;
- approximately half of FY2027 bits and two-thirds of FY2028 bits covered by NBMs [S7, S8].

At October 2, reported NBM remaining performance obligations were $88.9 billion, including $1.5 billion already recorded as contract liabilities; about 20% was expected to be recognized during the next twelve months [S2]. Sandisk also held $1.6 billion of refundable deposits and customers had established $12.8 billion of contingent third-party collateral [S2].

The contracts improve volume and cash-flow visibility, but do not remove risk. Their economics depend on floor prices, variable-price formulas, customer credit, enforceability, performance requirements and Sandisk’s ability to supply qualified products. Most of those details are not public [J].

## Industry and competitive position

The NAND industry remains concentrated but highly competitive. Named vertically integrated competitors include Samsung, SK hynix, Micron, Kioxia and YMTC, plus smaller product assemblers. Kioxia is both Sandisk’s manufacturing partner and a competitor [S1].

Demand and pricing depend on data growth, new fab capacity, technology transitions, customer deployments and inventory cycles. Customer qualification can be lengthy, while excess capacity historically produces rapid price declines, write-downs and underutilization [S1].

Industry-size evidence is unusually uncertain:

- Sandisk’s August 2026 Investor Day estimated a historical flash market around $60 billion, plus or minus $20 billion over cycles, but projected more than $300 billion in CY2026 and approaching $500 billion in CY2027 [S7].
- A January 2026 Sandisk/Kioxia release had described the expected 2026 market as approximately $150 billion [S9].
- Both are management estimates rather than audited or independently verified market data. The doubling of the 2026 estimate within seven months makes this unsuitable as a firm valuation input without external corroboration [S/J].

The proxy reports an 8.4% FY2026 Datacenter exabyte share, calculated using averages of Forward Insights, TechInsights and IDC estimates [S4]. Because the underlying proprietary reports were not available for primary-source review, that figure should be treated as company-reported positioning rather than independently verified share [J].

## Technology and intellectual property

Sandisk reports approximately 8,000 granted patents and 3,000 pending applications, plus confidential process, product-design and manufacturing know-how [S1]. The filing explicitly cautions that patents alone cannot ensure success [S1].

The company and Kioxia co-develop NAND process technology and memory designs. Sandisk also develops controllers, firmware and system-level integration internally [S1].

Management has disclosed promising BiCS9/BiCS10 and High Bandwidth Flash technology. BiCS10 QLC is claimed to provide approximately 60% greater bit density than BiCS8, but production yield, customer qualification, volume economics and adoption remain unproven publicly [S8, J]. These future products are therefore not counted as present moats.

## Management, governance and capital allocation

David Goeckeler has been CEO and chair since February 2025 and was WDC CEO from March 2020 through the separation. Luis Visoso is CFO and Alper Ilkbahar is CTO. Seven of eight 2026 director nominees were independent, with Richard Cassidy serving as lead independent director [S4].

FY2026 annual incentives weighted profit metrics 50%, adjusted free cash flow 25%, and strategy metrics 25%, including net debt, consumer revenue and Datacenter share. The plan paid at its 200% maximum. The first annual tranche of revenue and non-GAAP EPS performance shares also achieved 200% [S4]. These incentives align management with profitability and cash generation, but one-year targets can reward unusually favorable cycle conditions unless multi-year awards and future targets counterbalance them [J].

Sandisk repurchased $4.524 billion of shares in FY2026 and another $5.0 billion in Q1 FY2027. It had $10.5 billion of authorization remaining at October 2 [S1, S2]. Management states an intention to return all excess cash after business investment; the prudence of doing so depends on normalized earnings and JV funding requirements [S8, J].

## Balance sheet, debt and commitments

At October 2, 2026 [S2]:

- Cash and equivalents: **$5.136 billion**
- Short-term investments: **$70 million**
- Nanya marketable shares: **$2.289 billion**
- Accounts receivable: **$6.585 billion**
- Inventory: **$3.016 billion**
- Funded debt: **zero**

The $2.0 billion term loan borrowed at separation was fully repaid on March 4, 2026 [S1, S2]. The company has a fully available $1.5 billion secured revolving facility expiring September 9, 2031, priced at SOFR plus 1.375% or base rate plus 0.375%, subject to leverage- or rating-based adjustments [S2].

Known material cash requirements were $13.066 billion: $7.141 billion Flash Ventures commitments, $5.628 billion purchase and other commitments and $297 million operating leases. $3.700 billion was due during the remaining nine months of FY2027 [S2]. These are not funded debt, but they materially reduce the economic meaning of the headline net-cash balance [J].

## Legal, regulatory and geographic risks

- Sandisk disclosed no material legal proceeding beyond ordinary litigation, although it recorded $93 million of FY2026 legal-settlement expense [S1].
- Pending U.S. Section 232 and Section 301 investigations could change tariffs. Most U.S. sales were exempt at the filing date, but withdrawal of exemptions would raise cost or prices [S1].
- Export controls, trade restrictions and geopolitical disruption can affect customers, Japan-based wafer production, Asian assembly and component supply [S1].
- Malaysia tax holidays expire in stages from FY2028 through FY2031 [S1].
- The company is exposed to yen-denominated Flash Ventures investments, guarantees and costs [S1, S2].

## Source register

- **S1 — [SEC, Sandisk Corporation FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm), filed August 17, 2026.** Exact locations: cover and Item 1 pp. 1, 5–9; risk factors pp. 13–33; legal proceedings p. 38; MD&A pp. 43–53; audited statements pp. 58–61; Notes 2, 5, 8–11 and 14–15 pp. 71–100. Retrieved November 24, 2026.
- **S2 — [SEC, Sandisk Corporation Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), filed October 30, 2026.** Exact locations: cover pp. 1–2; statements pp. 5–9; Notes 4–12 and 14–16 pp. 13–31; MD&A pp. 32–42; legal proceedings p. 43. Retrieved November 24, 2026.
- **S3 — [SEC, Sandisk Corporation FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2023554/000202355425000034/sndk-20250627.htm), filed August 21, 2025.** Exact locations: MD&A pp. 47–52; audited statements pp. 61–62; cash-flow statement and accompanying notes pp. 62–100. Retrieved November 24, 2026.
- **S4 — [SEC, Sandisk Corporation 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/2023554/000130817926000423/sndk-20261005.htm), filed October 5, 2026.** Exact locations: directors and executive biographies pp. 9–25; board leadership p. 26; compensation discussion pp. 38–53; compensation tables pp. 56–63. Retrieved November 24, 2026.
- **S5 — [SEC, Sandisk Q1 FY2027 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm), furnished October 29, 2026.** Exact locations: results pp. 2–3; cash-flow statements p. 8; non-GAAP and adjusted-free-cash-flow reconciliation pp. 9–12. Retrieved November 24, 2026.
- **S6 — [SEC, Sandisk November 19, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/2023554/000162828026075127/sndk-20261119.htm).** Exact location: Item 5.03, 8-for-1 split and effective date. Retrieved November 24, 2026.
- **S7 — [Sandisk, 2026 Investor Day full presentation](https://investor.sandisk.com/static-files/c050c0a0-91fe-4186-bb34-3b331378060f), August 13, 2026.** Exact locations: titled slides “Flash Demand Mixes to Premium Swimlanes to Reset the Flash TAM Baseline,” “Eight Customers—Meaningful Relationships,” “Long-Term Sustainable Model Through 2030,” and technology-roadmap slides. Retrieved November 24, 2026.
- **S8 — [Sandisk, “Sandisk Details Growth Strategy and Long-Term Financial Model at 2026 Investor Day”](https://investor.sandisk.com/news-releases/news-release-details/sandisk-details-growth-strategy-and-long-term-financial-model), August 13, 2026.** Exact locations: “Advancing Innovation in NAND Flash,” “Comprehensive Portfolio,” “Durable New Business Model Agreements,” and “Sandisk Unveils New, Sustainable Financial Model.” Retrieved November 24, 2026.
- **S9 — [Sandisk/Kioxia, “Kioxia and Sandisk Extend Yokkaichi Joint Venture Agreement Through 2034”](https://investor.sandisk.com/news-releases/news-release-details/kioxia-and-sandisk-extend-yokkaichi-joint-venture-agreement), January 29, 2026.** Exact location: discussion of 2034 extension, $1.165 billion payments and management’s 2026 market estimate. Retrieved November 24, 2026.

## Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | 53 weeks ended Oct. 2, 2026 | FY2026, ended Jul. 3, 2026 | FY2025, ended Jun. 27, 2025 | FY2024, ended Jun. 28, 2024 |
| Revenue [D TTM; S fiscal] | $28,971 | $20,248 | $7,355 | $6,663 |
| Operating income (loss) [D/S] | $20,993 | $12,389 | $(1,377) | $(468) |
| Net income (loss) [D/S] | $19,422 | $11,433 | $(1,641) | $(672) |
| Cash from operations [D/S] | $17,546 | $11,671 | $84 | $(309) |
| D&A [D/S] | $156 | $149 | $163 | $224 |
| Consolidated PP&E capex [D/S] | $181 | $177 | $204 | $166 |
| Simple CFO less capex [D] | $17,365 | $11,494 | $(120) | $(475) |
| Working-capital investment; positive = use [D] | $1,385 | $(212) | $380 | $86 |
| Core working-capital investment, excluding tax and other [D] | $2,948 | $1,029 | $156 | $(20) |
| Stock-based compensation [D/S] | $270 | $232 | $182 | $149 |
| Expensed R&D [D/S] | $1,396 | $1,328 | $1,132 | $1,061 |
| Flash Ventures net equipment-loan investment [D] | $433 | $275 | $(182) | $(239) |
| Acquisitions/bought intangibles [S] | None disclosed | None disclosed | None disclosed | None disclosed |
| Capitalized software or R&D [S] | Not separately disclosed | Not separately disclosed | Not separately disclosed | Not separately disclosed |
| Nanya financial investment, cash cost [S] | $970 | $970 | — | — |
| Gross margin [D] | 79.95% | 71.47% | 30.07% | 16.09% |
| Operating margin [D] | 72.46% | 61.19% | (18.72)% | (7.02)% |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Datacenter | Enterprise SSDs and flash for public/private cloud, AI infrastructure and transactional workloads; revenue driven by exabytes, price/GB, capacity/performance mix and customer contracts [S] | $5,153 | $960 | Not disclosed |
| Edge | Client SSDs and embedded flash for PCs, mobile, gaming, automotive, physical AI, industrial and connected devices; revenue driven by device volumes, content per device, price/GB and mix [S] | $12,160 | $4,127 | Not disclosed |
| Consumer | Portable SSDs, memory cards and USB drives through retail and distribution; revenue driven by units, capacity mix, price and channel incentives [S] | $2,935 | $2,268 | Not disclosed |
| Unallocated/corporate costs | No separate end-market cost or profit allocation is disclosed; R&D, SG&A, SBC and other corporate items are included in the single reported segment [S] | — | — | Not disclosed separately |
| Whole company — single reportable segment | NAND devices and solutions across all three end markets [S] | $20,248 | $7,355 | $12,389 |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Patent, process and systems IP portfolio | Whole company | Legal and regulatory position | Protects product design, process technology and some performance/cost advantages | Approximately 8,000 granted patents, 3,000 applications, trade secrets, safeguards and cross-licenses [S] | Patent expiry, successful workarounds, leakage, adverse litigation or failure to keep the portfolio relevant | Outcome-dependent |
| Multi-year NBMs and product qualification | Datacenter and Edge | Customer captivity | Protects committed volumes, floor economics and planning visibility | Enforceable volume/pricing frameworks, guarantees, collateral and lengthy qualification cycles [S] | Contract expiry, breach, customer default, performance failure, replacement qualification or dual-sourcing | Time-boxed |
| Flash Ventures manufacturing access and scale | Whole company | Cost and scale | Shared fab investment, cost-plus wafer access, quality control and high-volume process scale | Co-owned technology, sunk equipment, eight-fab manufacturing network and contractual access to about half of output [S] | Current agreements expire in 2034; earlier default, Kioxia misalignment, capital shortage or technology lag could erode it | Time-boxed |
| NAND, controller, firmware and integration know-how | Whole company | Scarce resources and know-how | Supports density, yield, reliability, power, firmware and system-level performance | Decades of accumulated engineering, joint process development and internal controller/firmware design [S/J] | Talent loss, failed node transitions, inferior yields or competitor catch-up | Outcome-dependent |
| Sandisk consumer brand and global retail distribution | Consumer | Strategic position | Supports shelf access, consumer trust and potential price premium | Established brand, channel relationships and broad retail presence [S] | Quality failure, channel displacement, continued product-volume decline or commoditization | Outcome-dependent |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What is normalized revenue per GB and gross margin after the present scarcity/pricing cycle? | Q1 revenue rose 378% on only about 10% more exabytes; revenue/GB rose almost 320% in Datacenter and over 450% in Edge [S]. Historical margins have ranged from deeply negative to 85% [S]. | Several quarters of absolute price/GB, cost/GB and exabyte data; competitor capacity additions; inventory and lead-time normalization. |
| What are the actual annual margins and downside protections in the $88.9 billion NBM backlog? | Sandisk discloses floor-value RPO, advances, deposits and collateral, but not customer identities, annual floor prices, cost escalation clauses or gross margins [S]. | Contract-level or cohort disclosures showing annual volumes, pricing formulas, cancellation/default provisions and margin at floor pricing. |
| Will the Kioxia manufacturing relationship extend beyond 2034 on similar economics? | All three Flash Ventures co-terminate in 2034; Sandisk is restricted from broad alternative manufacturing and cannot direct the ventures unilaterally [S]. | A further extension, credible alternative-supply plan, or disclosed economics for post-2034 capacity. |
| Can BiCS9/BiCS10 and HBF deliver production yields, qualification and cost advantages? | Management reports strong density/performance characteristics, but the relevant products are sampling or early in their adoption cycle [S]. | High-volume production, independent customer qualification, disclosed yield/cost improvements and sustained design wins. |
| What is the sustainable tax rate after Malaysia incentives expire? | FY2026’s 12% rate benefited by $492 million from holidays expiring during FY2028–FY2031; U.S. and foreign R&D/minimum-tax rules are changing [S]. | Jurisdictional profit guidance and a bridge of cash and book tax rates through the holiday expirations. |
| Which industry-size estimate is credible? | Company communications moved from an expected approximately $150 billion 2026 market in January to more than $300 billion in August [S]. | Consistent supplier revenue/capacity data and independently reviewable market definitions separating NAND wafer value from finished-product value. |