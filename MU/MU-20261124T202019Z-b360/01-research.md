# Micron Technology, Inc. (NASDAQ: MU) — Research stage

**Valuation date:** November 24, 2026, read from the shell in America/Chicago.  
**Financial units:** USD millions except per-share amounts and share counts.  
**Evidence notation:** **[S]** sourced; **[D]** derived from sourced inputs; **[J]** judgment. All linked sources were retrieved November 24, 2026.

The central fact for the next stages is that Micron remains a capital-intensive, cyclical memory producer despite a profound shift toward AI-oriented data-center products and multi-year customer contracts. FY2026 revenue rose 256% chiefly because DRAM and NAND average selling prices increased approximately 180% and 200%, respectively, not because physical output tripled. The new strategic customer agreements may dampen future cycles, but their economics have not yet been tested through a downturn.

## 1. Security and reporting baseline

**[S] Legal/security:** Micron Technology, Inc., a Delaware corporation. MU represents common stock, $0.10 par value, listed on the Nasdaq Global Select Market. There is no separately listed share class. [Micron FY2026 Form 10-K, cover pp. 3–4](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

**[S] Reporting period:** FY2026 ended September 3, 2026 and contained 53 weeks; FY2025 and FY2024 contained 52. No subsequent fiscal quarter had been reported by the valuation date, so TTM equals FY2026. [FY2026 10-K, definitions p. 5 and Item 7 p. 54](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The reproducible calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261124T202019Z-b360/workings/01-research-baseline.ps1). It uses decimal arithmetic, checks a known calculation first, and prints every derived figure.

### Five-year cycle context

Micron’s FY2022–FY2026 history shows why three years alone are insufficient:

| Fiscal year | Revenue [S] | Operating income [S] | Net income [S] | Operating margin [D] | CFO [S] | Gross PP&E capex [S] | Net PP&E capex [D] | Cash after net PP&E capex [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2026 | 133,188 | 99,340 | 84,969 | 74.6% | 89,675 | 30,712 | 27,367 | 62,308 |
| 2025 | 37,378 | 9,770 | 8,539 | 26.1% | 17,525 | 15,857 | 13,804 | 3,721 |
| 2024 | 25,111 | 1,304 | 778 | 5.2% | 8,507 | 8,386 | 8,121 | 386 |
| 2023 | 15,540 | (5,745) | (5,833) | (37.0%) | 1,559 | 7,676 | 7,012 | (5,453) |
| 2022 | 30,758 | 9,702 | 8,687 | 31.5% | 15,181 | 12,067 | 11,205 | 3,976 |

Sources: [FY2026 10-K, Item 7 pp. 55–59 and cash-flow statement p. 69](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm); [FY2024 10-K, Item 7 pp. 47–50 and cash-flow statement pp. 62–63](https://www.sec.gov/Archives/edgar/data/723125/000072312524000027/mu-20240829.htm).

Net PP&E capex is gross expenditures plus payments on equipment purchase contracts, less government incentives and PP&E-sale proceeds. “Cash after net PP&E capex” matches Micron’s adjusted-free-cash-flow construction but remains a non-GAAP analytical measure.

### Working capital and reinvestment

**[D] Working-capital investment** is defined consistently as the negative of the cash-flow effects from receivables, inventories, accounts payable/accrued expenses, and other current liabilities. It excludes noncurrent liabilities and the $12.75 billion customer deposits.

- FY2026: $15.375 billion investment, driven mainly by a $25.206 billion receivables cash outflow.
- FY2025: $666 million.
- FY2024: $1.165 billion.
- FY2023: $2.911 billion.
- FY2022: $1.255 billion.

**Other reinvestment and disclosure limitations:**

- **[S] R&D is expensed as incurred**, not capitalized: $5.650 billion in FY2026, $3.798 billion in FY2025 and $3.430 billion in FY2024. [FY2026 10-K, Item 7 pp. 56–58 and significant accounting policies](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- **[S] Nonmarketable equity purchases** were $1.046 billion, $34 million and $10 million, respectively. These are investments, not operating reinvestment.
- **[S] Micron acquired the Tongluo, Taiwan fabrication facility for $1.8 billion in March 2026.** It was recorded in PP&E and is therefore already included in capital spending, not shown as a separate business acquisition. [FY2026 10-K, Note 7 p. 76](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- Software is included in PP&E, but annual software additions are not disclosed separately. No separate cash-flow line identifies purchased intangibles or business acquisitions. “Other” investing outflows of $316 million, $9 million and $23 million are not decomposed, so bought-intangible spending cannot be established precisely.
- **[S] Management’s stated FY2027 plan implies more than $50 billion of net PP&E spending:** approximately $11.5 billion in Q1, $25 billion in the first half, and a higher amount in the second half. This is management guidance, not this report’s forecast. [FY2026 10-K, liquidity and capital resources pp. 59–60](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## 2. Earnings quality and normalization items

The FY2026 earnings level should not be used without separating price-cycle economics from accounting adjustments.

| Item | Period and amount [S] | Normalization treatment [J] |
|---|---|---|
| Patent-license charge | FY2026 operating expense $500; FY2025 $57 | Candidate addback if treated as discrete settlement/license cost. |
| Debt-prepayment loss | FY2026 $511 pretax; FY2025 $59 | Candidate non-operating addback; FY2026 followed repayment of $8.773 billion of principal. |
| SBC expense | FY2026 $1,282; FY2025 $975; FY2024 $821 | Recurring employee cost and dilution; do not automatically add back even though management excludes it. Cash-flow addbacks differ slightly because of capitalization/timing. |
| Other management adjustments | FY2026 operating $69; FY2025 $44 | Insufficient detail to treat automatically as nonrecurring. |
| FY2024 inventory benefit | $987 reduction in cost of goods sold from inventory written down in FY2023 | Subtract for a stand-alone normalized FY2024, or analyze jointly with the FY2023 charge. |
| FY2023 inventory accounting | $1,831 write-down offset by $844 lower costs on previously written-down inventory; net FY2023 impact $(987) | Cycle accounting effect; pair with FY2024’s equal benefit rather than extrapolate either year. |
| Other FY2023 items | Restructuring $171; goodwill impairment $101; litigation settlement $68 | Discrete candidates for normalization, subject to recurrence judgment. |
| 53rd week | FY2026 only | Improves comparability only if quantified; Micron does not disclose its incremental revenue or profit. |
| Tax incentives | FY2026 tax benefit $2,210; FY2025 $1,050 | Not a simple one-off. Singapore incentives run through various dates to 2034 but are conditional and now partly offset by Pillar Two. |

Micron’s own FY2026 reconciliation raises operating income from $99.340 billion to $101.191 billion by excluding $1.282 billion SBC, $500 million patent-license expense and $69 million other items. It raises net income from $84.969 billion to $86.758 billion after also excluding the debt-prepayment loss and applying $554 million of tax effects. These figures are management measures, not this report’s preferred normalization. [Micron FY2026 earnings release filed as Exhibit 99.1, pp. 8–9](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

FY2024’s management reconciliation did not exclude the $987 million inventory benefit, an important reason not to rely mechanically on “non-GAAP” earnings. [Micron FY2024 earnings release filed as Exhibit 99.1, reconciliation pp. 8–9](https://www.sec.gov/Archives/edgar/data/723125/000072312524000023/a2024q4ex991-pressrelease.htm).

## 3. Capital structure and shares

### Cash and debt

At September 3, 2026:

- **[S] Cash and marketable investments:** $73.450 billion.
- **[S] Debt and finance leases, carrying value:** $5.179 billion—$491 million current and $4.688 billion long-term.
- **[D] Headline net cash:** $68.271 billion.
- **[S] Refundable strategic-customer deposits received:** $12.747 billion, nearly all scheduled for repayment during 2029–2031 if customers satisfy purchase commitments.
- **[D/J] Deposit-adjusted net cash:** $55.524 billion if those deposits are treated as liability-like. They are not debt and Micron may retain some after customer default, but they should not be treated as unrestricted permanent capital without adjustment.
- **[S] Revolver:** $2 billion undrawn, due March 2030, with a 3.25x maximum net-leverage covenant.
- **[S] Purchase obligations:** $10.8 billion, including $4.18 billion of PP&E obligations expected substantially within one year.

Sources: [FY2026 10-K, liquidity pp. 59–60 and Notes 9–10 pp. 77–80](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

| Fiscal maturity | Notes principal [S] | Finance-lease cash payments [S] |
|---|---:|---:|
| 2027 | — | 577 |
| 2028 | — | 560 |
| 2029 | — | 500 |
| 2030 | — | 349 |
| 2031 | — | 130 |
| 2032 and thereafter | 2,808 | 659 |
| Less discounts/imputed interest | (16) | (388) |
| Carrying value | 2,792 | 2,387 |

The notes consist of $1.000 billion 2032 Green Bonds, $71 million 2032 notes, $391 million 2033 notes, $356 million 2035 notes, $500 million 2041 notes and $490 million 2051 notes. Thus, Micron has no note principal due before 2032; the near-term maturities are finance leases.

### Shares

- **[S] Basic shares legally outstanding:** 1,131,423,212 on October 2, 2026.
- **[S] FY2026 diluted weighted-average shares:** 1.143 billion, versus 1.125 billion in FY2025 and 1.118 billion in FY2024.
- **[S/J] Best current diluted proxy:** approximately **1.15 billion**, the share count management used for FQ1 FY2027 guidance. This is an estimate, not an observable point-in-time legal diluted share count.
- Approximately 19 million restricted awards were outstanding at fiscal year-end, but the incremental dilution depends on vesting and share-price assumptions.

Sources: [FY2026 10-K cover and Notes 14 and 19](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm); [FY2026 earnings release, outlook footnote p. 10](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

## 4. How the business earns and spends money

Micron fabricates DRAM, NAND and smaller amounts of NOR memory, packages the dies into components or modules, and sells components and complete solutions such as SSDs. Most manufacturing is conducted in wholly owned facilities; portions of assembly, testing, foundry work and component supply are outsourced.

### Technology mix

| Technology | FY2026 revenue [S] | FY2025 revenue [S] | FY2024 revenue [S] | FY2026 share [D] |
|---|---:|---:|---:|---:|
| DRAM | 100,679 | 28,578 | 17,603 | 75.6% |
| NAND | 31,785 | 8,503 | 7,227 | 23.9% |
| Other, primarily NOR | 724 | 297 | 281 | 0.5% |

Source: [FY2026 10-K, Business pp. 7–8 and Note 21](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

### Revenue and cost equation

For commodity components, the economic equation is essentially:

**Revenue = bits shipped × average selling price per bit, adjusted for product mix.**

**Cost per bit** depends on bit density per wafer, process-node transitions, NAND layers/cell levels, yields, fab utilization, material and labor costs, packaging/testing and, for higher-value products, controllers and advanced packaging.

FY2026 illustrates the sensitivity:

- DRAM sales increased 252%: approximately **180% higher ASP** plus **mid-20% higher bit shipments**.
- NAND sales increased 274%: approximately **200% higher ASP** plus **mid-20% higher bit shipments**.
- FY2025 DRAM sales had risen 62%, from low-40% ASP growth and mid-teens bit growth; NAND sales rose 18%, principally from high-teens bit growth.

The FY2026 80.7% gross margin and 74.6% operating margin therefore mainly reflect pricing and mix, supported by cost reductions—not a tripling of output. [FY2026 10-K, Item 7 pp. 55–58](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Micron does **not** disclose ASP dollars per bit, manufacturing cost per bit, HBM-specific revenue or margin, customer-level profitability, fab yields, or segment capital employed. Segment operating margins—72% to 80% in FY2026—are the closest disclosed unit-economics proxy but are not customer or product margins.

### Products, customers and channels

- **CMBU:** HBM, DDR, LPDDR, GDDR and high-capacity server memory for hyperscale cloud and other data-center customers.
- **CDBU:** Data-center SSDs and NAND components, plus DRAM for OEM server, enterprise and NeoCloud customers.
- **MCBU:** Mobile LPDDR and managed NAND, PC DRAM modules, client SSDs and components. Micron exited the Crucial-branded consumer portion of this business during FY2026.
- **AEBU:** Automotive, industrial and consumer-edge DRAM, NAND, managed NAND, SSD and NOR products, where product-life and reliability requirements can be longer.

Micron sells primarily through its direct sales force, supplemented by distributors, retailers and independent representatives. Approximately half of revenue came from the top ten customers in each of the last three years, although no individual customer represented 10% or more of FY2026 revenue. One customer represented 17% in FY2025 and one represented 10% in FY2024. [FY2026 10-K, Business pp. 8–13 and Note 21 pp. 93–94](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

### Strategic customer agreements

The largest potential business-model change is the introduction of multi-year take-or-pay agreements:

- **[S] Year-end remaining performance obligations:** $134 billion; approximately one-quarter expected within 12 months and the remainder principally within five years.
- **[S] Management’s September 30 update:** 26 agreements, estimated to cover more than 35% of revenue through 2030; roughly three-quarters had defined pricing and most used minimum/maximum price bands.
- **[S] Financial security:** $12.75 billion cash deposits plus $7 billion of issued or committed letters of credit.
- **[J] Limitation:** management says floor prices should produce margins above previous cycle peaks, but contract-level floors, customer identities, termination provisions and product/capacity commitments are not disclosed. The claim has not been observed in a downcycle.

Sources: [FY2026 10-K, strategic agreements p. 55, liquidity pp. 59–60 and revenue-recognition Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm); [Micron Q4 FY2026 prepared remarks, pp. 2 and 5–6](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).

## 5. Industry, competition and position

Memory is standardized and often interoperable. The U.S. Department of Commerce describes customers as generally able to substitute one producer’s compliant memory for another at the prevailing market price; producers consequently compete heavily on cost and scale. Large fab clusters reduce fixed and operating costs per wafer. Commerce found that 82% of major memory campuses have more than two fabs and 55% have more than three. [Commerce/NIST, *Micron Semiconductor Manufacturing Project Final Environmental Impact Statement*, pp. 1-6–1-7](https://www.nist.gov/system/files/documents/2025/11/07/2025_1105_MicronNY_FEIS_Final.pdf).

This is strong evidence against assuming broad commodity-memory pricing power. HBM, advanced SSDs and qualified automotive products may be less interchangeable for a period, but each product generation must re-earn that differentiation.

**Named competitors:** Samsung Electronics, SK hynix, Kioxia, Sandisk, CXMT and YMTC. Several have larger resources, government support or lower-cost jurisdictions, and Micron itself warns that aggressive pricing, consolidation and new capacity can impair returns. [FY2026 10-K, competitive conditions pp. 11–12 and Risk Factors](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

**Industry size and growth:** No audited primary filing gives a reliable total-dollar DRAM/NAND/HBM market size or Micron’s exact market share. Because ASPs are exceptionally volatile, bit demand is the more useful physical-growth measure:

- Micron management estimates data centers represented more than 50% of combined DRAM/NAND industry bit TAM during calendar 2026. [Micron FQ2 FY2026 presentation, p. 9](https://investors.micron.com/static-files/9c0becf5-df56-4eec-bd67-453dda68b273).
- Its latest management estimates were low-to-mid-20% calendar-2026 DRAM bit-shipment growth and low-20% NAND growth, followed by low-20% DRAM and mid-20% NAND growth in calendar 2027 and 2028. These are management judgments, not independent evidence or this report’s forecast. [Q4 FY2026 prepared remarks, pp. 4–5](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).
- Commerce identifies Micron as the only U.S.-based advanced-memory manufacturer, while all leading-edge DRAM production was overseas as of its June 2025 announcement. [Commerce/NIST announcement, June 12, 2025, paragraphs 121–125](https://www.nist.gov/news-events/news/2025/06/president-trump-secures-200b-investment-micron-technology-memory-chip).

Micron claims record data-center SSD share, but it does not quantify that share. Exact DRAM, NAND and HBM shares therefore remain unestablished from the available primary evidence.

## 6. Manufacturing, suppliers and capacity

Micron’s principal wafer fabrication is in Taiwan, Singapore, the United States and Japan, with assembly and testing also in Malaysia, China and India. The company reports generally utilizing all existing manufacturing capacity.

Key capacity projects include:

- First new Boise DRAM output targeted for mid-2027 and a second Boise fab for late 2028.
- First New York fab output targeted for 2030.
- New Singapore HBM packaging capacity targeted for early 2027 and NAND fab output for the second half of 2028.
- Tongluo, Taiwan acquisition expected to provide meaningful shipments beginning mid-2027.
- Japan expansion targeted for late 2028.
- Up to $6.4 billion of conditional U.S. CHIPS grants, subject to milestones, reduction, termination or clawback.

These are company plans, not achieved capacity. [FY2026 10-K, Properties pp. 49–51 and liquidity pp. 59–60](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm). Commerce’s finalized initial award was up to $6.165 billion, disbursed against project milestones. [Commerce/NIST award announcement, December 10, 2024, paragraphs 123–145](https://www.nist.gov/news-events/news/2024/12/department-commerce-awards-chips-incentives-micron-idaho-and-new-york).

Micron relies on third parties for manufacturing equipment, raw materials, controllers, other components, foundry capacity and some assembly/test work. Some inputs have limited or single sources; long-term arrangements do not always guarantee price or capacity. Rare-earth and other China-linked material restrictions are an explicit risk. [FY2026 10-K, Manufacturing and Materials/Suppliers pp. 12–15](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## 7. Management, governance and incentives

**Leadership:**

- Sanjay Mehrotra—Chairman and CEO; CEO since 2017, chairman since January 2025; previously co-founder and CEO of SanDisk.
- Manish Bhatia—President and COO from August 2026; responsible for business-unit P&Ls and demand-to-supply execution.
- Scott DeBoer—President and Chief Technology and Products Officer from August 2026; responsible for technology and product roadmaps.
- Mark Murphy—CFO since April 2022.

Source: [FY2026 10-K, Executive Officers pp. 19–21](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The latest available proxy is the FY2025 proxy; the FY2026 proxy had not yet been filed. It identifies nine independent directors. The CEO also chairs the board, with Lynn Dugle serving as lead independent director. [Micron FY2025 proxy, Board Structure pp. 18–21](https://www.sec.gov/Archives/edgar/data/723125/000072312525000038/mu-20251125.htm).

Executive compensation is predominantly variable. CEO long-term incentives were 65% performance RSUs and 35% restricted awards; performance RSUs use a three-year period and relative TSR against the SOX index, with a 200% maximum payout. Certain awards also depended on HBM3E+ and data-center SSD shipment goals. [FY2025 proxy, Compensation Discussion pp. 37–41 and award footnotes pp. 69–71](https://www.sec.gov/Archives/edgar/data/723125/000072312525000038/mu-20251125.htm).

**[J] Governance concern:** the disclosed design rewards product shipments and shareholder return but does not explicitly measure ROIC or free cash flow. Given the planned increase to more than $50 billion of FY2027 net capex, capital efficiency may be underweighted. The FY2026 compensation design remains unknown until the next proxy.

## 8. Regulation, litigation and geopolitical exposure

- The Cyberspace Administration of China has barred critical Chinese information-infrastructure operators from buying Micron products. China restrictions, U.S. export controls, tariffs and potential Section 232/301 measures can affect demand, inputs and competitors differently.
- Approximately 70% of FY2026 revenue was shipped outside the United States, and most FY2026 DRAM production output was in Taiwan. This produces material geopolitical and continuity exposure.
- Netlist and Micron dismissed all litigation claims on October 5, 2026 under settlement and license agreements; Micron recognized the $500 million FY2026 patent-license charge.
- In October 2026 a Munich court issued an injunction covering accused 3D NAND products in Germany in YMTC litigation; Micron appealed. Additional YMTC proceedings were scheduled for 2027.
- Putative U.S. class actions filed in June and July 2026 allege DRAM supply and price coordination and seek treble damages.
- Proceedings challenge environmental and other permits for the planned four-fab New York campus.
- Except for the recorded patent-license charge, Micron said it could not reasonably estimate loss amounts or ranges for the disclosed matters.

Sources: [FY2026 10-K, Risk Factors pp. 23–47 and Note 11, Contingencies pp. 80–82](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## 9. Findings for the next stage

1. **FY2026 is a price-cycle extreme, not a neutral base.** ASP increases of roughly 180% for DRAM and 200% for NAND explain much more of the growth than bit shipments.
2. **The company’s product mix has shifted materially toward data centers.** CMBU plus CDBU produced 61% of FY2026 revenue versus 35% in FY2024, but disclosed results do not separate HBM economics.
3. **The SCAs could change cycle behavior, but the evidence is contractual rather than observed.** Their duration, price bands, deposits and letters of credit are real; their claimed floor margins remain untested.
4. **Capital requirements are rising sharply.** Management’s FY2027 capex plan exceeds $50 billion, before the largest New York buildout reaches production.
5. **Micron has substantial liquidity, but $12.75 billion of cash came from refundable customer deposits.** Deposit-adjusted net cash is a more conservative $55.524 billion.
6. **The clearest durable barrier is the cost, scale and know-how required to fabricate advanced memory.** It deters entrants but does not eliminate rivalry among Samsung, SK hynix and Micron.
7. **The largest missing valuation facts are HBM revenue/margin/yield, SCA floor economics, normalized supply growth, and incremental returns on the current fab program.**

## Required end tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | FY2026 [S] | FY2026 [S] | FY2025 [S] | FY2024 [S] |
| Revenue [S] | 133,188 | 133,188 | 37,378 | 25,111 |
| Operating income [S] | 99,340 | 99,340 | 9,770 | 1,304 |
| Net income [S] | 84,969 | 84,969 | 8,539 | 778 |
| D&A [S] | 9,503 | 9,503 | 8,352 | 7,780 |
| Cash from operations [S] | 89,675 | 89,675 | 17,525 | 8,507 |
| Gross PP&E capex [S] | 30,712 | 30,712 | 15,857 | 8,386 |
| Net PP&E capex [D] | 27,367 | 27,367 | 13,804 | 8,121 |
| Cash after net PP&E capex [D] | 62,308 | 62,308 | 3,721 | 386 |
| Working-capital investment [D] | 15,375 | 15,375 | 666 | 1,165 |
| SBC expense [S] | 1,282 | 1,282 | 975 | 821 |
| R&D expense [S] | 5,650 | 5,650 | 3,798 | 3,430 |
| Nonmarketable equity purchases [S] | 1,046 | 1,046 | 34 | 10 |
| Other investing outflow, not decomposed [S] | 316 | 316 | 9 | 23 |
| Acquisitions/bought intangibles/capitalized software or R&D | No separately disclosed business acquisition or bought-intangible cash flow; Tongluo’s 1,800 was included in PP&E; R&D expensed [S] | Same | No separately disclosed amount [S] | No separately disclosed amount [S] |
| Diluted weighted-average shares, millions [S] | 1,143 | 1,143 | 1,125 | 1,118 |
| Operating margin [D] | 74.6% | 74.6% | 26.1% | 5.2% |
| Gross PP&E capex/revenue [D] | 23.1% | 23.1% | 42.4% | 33.4% |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Cloud Memory Business Unit (CMBU) | HBM and other DRAM for hyperscale/cloud and all data-center HBM customers; earns from bits shipped, ASP/mix and advanced-product qualification | 43,085 [S] | 13,524 [S] | 31,225 [S] |
| Core Data Center Business Unit (CDBU) | Data-center SSDs and NAND components plus DRAM for OEM, enterprise and NeoCloud customers | 37,592 [S] | 7,229 [S] | 29,539 [S] |
| Mobile and Client Business Unit (MCBU) | Mobile LPDDR/managed NAND, PC memory, client SSDs and components; Crucial consumer exit reduces branded exposure | 36,601 [S] | 11,859 [S] | 29,208 [S] |
| Automotive and Embedded Business Unit (AEBU) | Automotive, industrial and consumer-edge DRAM, NAND, managed NAND, SSD and NOR; reliability and long product-life requirements matter | 15,886 [S] | 4,753 [S] | 11,217 [S] |
| All Other | Operations below reportable thresholds | 24 [S] | 13 [S] | 2 [S] |
| Unallocated costs | Primarily SBC; FY2026 also included the $500 patent-license charge | — | — | (1,851) [S] |
| Total | — | 133,188 [S] | 37,378 [S] | 99,340 [S] |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Advanced-fab scale and manufacturing learning [J] | Whole company | Cost and scale | Lowers fixed and operating cost per wafer and makes recurring node investment economically possible | Multi-billion-dollar cleanrooms, specialized equipment, yield learning, supplier ecosystems and 24/7 operating expertise; Commerce evidence shows viable memory production generally requires multi-fab scale | Sustained technology/yield lag, underutilization, subsidized entrants reaching comparable scale, or excessive capex that destroys returns. Samsung and SK hynix already possess comparable scale, so this protects mainly against entrants | Structural |
| Process, packaging and product know-how [J] | Whole company, strongest in CMBU/CDBU | Scarce resources and know-how | Better bit density, power, performance, yield and time to qualification; supports HBM and SSD differentiation | Tacit process recipes, experienced engineers, advanced packaging, customer co-development, more than 62,000 granted patents and approximately 23,500 active U.S./foreign patents | Competitor node catch-up, product-generation miss, talent loss, adverse IP rulings or a new memory architecture | Outcome-dependent |
| Strategic customer agreements [J] | Primarily CMBU/CDBU; whole company | Customer captivity | Contracted volume, price-band floors, deposits and letters of credit may reduce revenue and margin volatility | Take-or-pay obligations, 26 agreements and substantial financial security; not merely customer preference | Expiration mainly around 2030–2031, renegotiation, customer default, Micron nonperformance, or floors proving uneconomic relative to capacity commitments | Time-boxed |
| Qualification and design relationships [J] | CMBU, CDBU and AEBU | Customer captivity | Can preserve design wins and higher-value mix where reliability, firmware, packaging or platform integration matter | Long qualification cycles, co-development, validation and reliability histories | Rival qualification, generational product miss, standardization reducing switching costs, or customer multi-sourcing. No quantified switching cost is disclosed | Outcome-dependent |
| U.S. manufacturing and policy position [J] | Whole company | Legal and regulatory position | Conditional grants, investment credits and possible domestic-source preference/support | Only U.S.-based advanced-memory producer; up to $6.4 billion of conditional CHIPS grants and established U.S. R&D/manufacturing footprint | Failure to meet milestones, clawbacks, policy change, foreign rivals building qualifying U.S. capacity, or U.S. fabs failing to reach competitive cost. Most leading-edge output remains overseas today | Outcome-dependent |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What revenue and gross margin do HBM products actually produce? | HBM is included in CMBU; Micron discloses qualifications and growth claims but not HBM revenue, ASP, cost, yield or gross margin | Product-level revenue/margin disclosure, HBM bit shipments, wafer trade ratio, stacking yield, customer concentration and external customer qualification records |
| Will strategic-customer agreements truly suppress the next downcycle? | $134 billion year-end RPO, 26 agreements, >35% estimated revenue coverage through 2030, deposits and price bands; floor-margin claim is management judgment | Contract terms, disclosed floor economics, deposit roll-forward and observed revenue/margins through an industry oversupply period |
| How much of FY2026 pricing can persist once new supply ramps? | FY2026 ASPs rose about 180% DRAM and 200% NAND; Micron and competitors are adding capacity | Contract and spot-price trends, competitor wafer-capacity disclosures, bit-supply growth and utilization as 2027–2030 cleanrooms ramp |
| Are HBM and advanced SSDs structurally less substitutable than standard memory? | Qualifications and integration create friction, but Commerce describes memory generally as standardized and interchangeable | Customer sourcing shares, duration of design wins, qualification failure rates and product-level pricing/margin durability across generations |
| What return will the >$50 billion FY2027 capex program earn? | Management has disclosed spending and production dates but not segment capital, maintenance capex, incremental capacity or project IRRs | Capacity additions, grant receipts, ramp yields, incremental EBIT/FCF and project-level invested capital |
| What is the true recurring tax rate? | FY2026 effective rate 14.8%; $2.21 billion incentive benefit; Pillar Two offsets much of Singapore’s incentive | Jurisdictional profit mix, cash taxes, Pillar Two disclosures and the terms/expiration of remaining incentives |
| How concentrated are the SCA customers and HBM customers? | Top ten customers generate about half of revenue; no customer was individually ≥10% in FY2026, but SCA identities and HBM concentration are undisclosed | Customer-level or concentration disclosure and contract deposit/RPO attribution |
| How resilient is Taiwan-dependent production? | The majority of FY2026 DRAM output was produced in Taiwan; diversification projects do not reach substantial output immediately | Geographic wafer-capacity percentages, business-continuity plans, insurance coverage and completed U.S./Japan ramps |
| What is the financial exposure from YMTC, antitrust and permitting cases? | German injunction and multiple proceedings exist; Micron cannot estimate most losses; New York permits are challenged | Final judgments, settlements, appeal outcomes, permit decisions and quantified loss accruals |
| What is the current fully diluted share count? | 1.131 billion basic shares outstanding on October 2; FY2026 diluted average 1.143 billion; FQ1 guidance uses approximately 1.15 billion | Next 10-Q’s weighted-average shares, award vesting and updated equity-award roll-forward |