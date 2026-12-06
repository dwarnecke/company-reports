# Intel Corporation (INTC) — research

**Valuation date:** November 24, 2026, America/Chicago, read from the shell.  
**Security:** Intel Corporation common stock, par value $0.001, ticker INTC, listed on the Nasdaq Global Select Market. Intel is incorporated in Delaware. [Sourced: Intel Q3 2026 Form 10-Q, cover and p. 2.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Financial information is current through Intel’s September 26, 2026 quarter; subsequent events disclosed in that filing are included. Monetary figures are USD millions unless stated otherwise.

## Evidence and calculation conventions

- **Sourced** means directly reported by Intel or an identified market-data publisher.
- **Derived** means arithmetic from sourced inputs.
- **Judgment** means an analytical assessment rather than a company assertion.
- TTM means FY2025 + nine months ended September 26, 2026 − nine months ended September 27, 2025.
- All calculations use PowerShell `[decimal]` arithmetic. The reproducible script, including a known `2 + 3 = 5` check, is [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261124T202008Z-f284/workings/01-research-baseline.ps1).

Principal sources, all retrieved November 24, 2026:

- [Intel Corporation, Form 10-Q for the quarter ended September 26, 2026, accession 0000050863-26-000191](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), especially cover and pp. 3–28 and 31–45.
- [Intel Corporation, 2025 Form 10-K for the year ended December 27, 2025, accession 0000050863-26-000011](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), especially pp. 3–12, 19–41 and 60–100.
- [Intel Corporation, 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/50863/000005086324000010/intc-20231230.htm), MD&A pp. 37–38 and Consolidated Statements of Income p. 74.
- [Intel, “Intel Announces Leadership Appointment at Intel Foundry to Accelerate Development and Manufacturing,” June 18, 2026](https://www.intc.com/news-events/press-releases/detail/1773/intel-announces-leadership-appointment-at-intel-foundry-to), leadership announcement.
- [WSTS, “Global Semiconductor Market grows 26% in 2025 to $796B”](https://www.wsts.org/76/103/Global-Semiconductor-Market-grows-26-in-2025-to-796B), full-year results, and [WSTS, “Global Semiconductor Market Surges Beyond $1.5T 2026”](https://www.wsts.org/76/Recent-News-Release?trk=public_post_comment-text), forecast summary.
- [Gartner, “Worldwide PC Shipments Declined 22.4% in Third Quarter of 2026,” October 12, 2026](https://www.gartner.com/en/newsroom/press-releases/2026-10-12-gartner-says-worldwide-pc-shipments-declined-22-point-4-percent-in-third-quarter-of-2026-as-component-cost-inflation-raised-asps), shipment table and methodology notes.

## Financial baseline and cyclicality

Intel is both a processor designer and a capital-intensive semiconductor manufacturer. Its reported results therefore reflect product cycles, process-node ramps, factory utilization and asset impairments, not merely end-market semiconductor demand.

The longer history confirms the cyclicality and structural decline from the prior peak:

| Period | Revenue | Operating income (loss) | Net income (loss) attributable to Intel |
|---|---:|---:|---:|
| 2021 | 79,024 | 19,456 | 19,868 |
| 2022 | 63,054 | 2,334 | 8,014 |
| 2023 | 54,228 | 93 | 1,689 |
| 2024 | 53,101 | (11,678) | (18,756) |
| 2025 | 52,853 | (2,214) | (267) |
| TTM to Sep. 2026 | 59,892 | 1,762 | (12,032) |

The 2021 comparison is not fully like-for-like: it included $4.306 billion of NAND revenue from a business subsequently sold; Intel presented 2021 revenue excluding NAND as $74.718 billion. Even after that adjustment, current revenue and operating income remain well below the former peak. [Sourced: Intel 2023 Form 10-K, MD&A pp. 37–38 and financial statements p. 74; Intel 2025 Form 10-K, pp. 20–25 and 60.](https://www.sec.gov/Archives/edgar/data/50863/000005086324000010/intc-20231230.htm)

The exact TTM inputs were:

| Line | FY2025 | 9M 2026 | 9M 2025 | Derived TTM |
|---|---:|---:|---:|---:|
| Revenue | 52,853 | 46,218 | 39,179 | 59,892 |
| Operating income (loss) | (2,214) | 1,182 | (2,794) | 1,762 |
| Net income attributable to Intel | (267) | (11,441) | 324 | (12,032) |
| D&A | 11,706 | 9,592 | 8,679 | 12,619 |
| Gross cash capex | 17,672 | 11,834 | 13,651 | 15,855 |
| Working-capital/other operating investment | 1,747 | 3,271 | 2,206 | 2,812 |
| SBC | 2,434 | 1,894 | 1,896 | 2,432 |
| Cash acquisitions | — | 596 | — | 596 |
| R&D expense | 13,774 | 10,233 | 10,555 | 13,452 |
| Cash from operations | 9,697 | 13,184 | 5,409 | 17,472 |

[Sourced inputs: Intel 2025 Form 10-K, pp. 60–63; Intel Q3 2026 Form 10-Q, pp. 3–7. Derived TTM figures.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

### Reinvestment definitions and limitations

- D&A comprises depreciation plus intangible amortization. Annual inputs were $10,757 + $949 million in 2025, $9,951 + $1,428 million in 2024 and $7,847 + $1,755 million in 2023.
- Gross cash capex includes both cash PP&E additions reported in investing activities and payments for PP&E obtained on extended terms reported in financing activities. Thus 2025 capex was $14,646 + $3,026 million and 2024 was $23,944 + $1,178 million. This avoids understating factory investment merely because a supplier financed the payment.
- Intel’s non-GAAP “net capital expenditures” after capital-related government incentives and SCIP partner contributions were materially lower: $11,204 million in 2025, $10,515 million in 2024 and $23,228 million in 2023. Those offsets reduce Intel’s direct cash burden but are not equivalent to lower underlying factory cost or lower contractual obligations. [Sourced: Intel 2025 Form 10-K, pp. 30–31 and 63.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)
- Government incentives had reduced gross PP&E by $16.1 billion by FY2025 and reduced 2025 depreciation expense by $1.0 billion. Operating-related incentives also benefited 2025 operating income by $529 million. Earnings therefore already contain a material government-support benefit. [Sourced: Intel 2025 Form 10-K, Note 5, pp. 79–80.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)
- Working-capital investment is defined broadly as the negative cash effect of changes in accounts receivable, inventory, accounts payable, accrued compensation, income taxes and other assets/liabilities. Positive figures mean cash investment. The 2025 inputs were −449, −138, +297, +788, −995 and −1,250 million, producing a $1,747 million investment. The corresponding investment was negative $1,103 million in 2024—a cash release—and positive $569 million in 2023.
- This broad working-capital measure is not pure trade working capital. Intel sold $2.6 billion, $2.3 billion and $2.0 billion of receivables in 2025, 2024 and 2023, respectively, and classified the proceeds as operating cash flow. It sold none in 9M 2026 versus $2.4 billion in 9M 2025. Consequently, annual CFO and receivable movements are not directly comparable without considering factoring. [Sourced: Intel 2025 Form 10-K, Note 5 p. 78; Q3 2026 Form 10-Q, Note 5 p. 14.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- Intel expenses R&D rather than reporting it as a separately capitalized R&D asset. Capitalized internal software is not separately disclosed. The Mentee Robotics purchase included $128 million of identified technology intangibles and $498 million of goodwill, but those are purchase-accounting allocations within the $637 million acquisition consideration, not additional cash reinvestment. [Sourced: Intel Q3 2026 Form 10-Q, Note 9 p. 19.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

### One-offs and normalization boundary

| Item | Reported effect | Treatment |
|---|---:|---|
| TTM restructuring and other charges | 4,264 expense | Derived from $2,191 FY2025 + $4,294 9M26 − $2,221 9M25. Adding this to reported TTM operating income gives a mechanical $6,026 million subtotal. It is not a recurring-earnings estimate. |
| Mobileye goodwill impairment | 3,900 expense in Q1 2026 | Non-cash and included in the TTM restructuring figure; do not add it a second time. Mobileye retained $4.3 billion of goodwill and had less than a 10% fair-value cushion at September 2026. |
| Manufacturing impairments and accelerated depreciation | 950 in 2025; about 3,300 in 2024 | Recorded mainly in cost of sales rather than restructuring. Adding these and restructuring to reported operating income produces mechanical subtotals of $927 million for 2025 and negative $1,408 million for 2024. |
| Escrow-share mark-to-market | 12,723 TTM loss | Derived from $1,796 FY2025 loss + $12,614 9M26 loss − $1,687 9M25 loss. This is below operating income and driven by Intel’s share price, not semiconductor operations. No tax-adjusted normalized net income is calculated because the tax and share-settlement effects are not separately disclosed. |
| Altera divestiture | 5,553 pre-tax gain in 2025 | Below operating income. Almost all of it rolled out of TTM by September 2026. |
| 2024 deferred-tax valuation allowance | 9,900 non-cash tax charge | Major cause of the 2024 net loss and irrelevant to operating income. It does affect the timing and confidence of future cash-tax benefits. |
| Israel fab accident | Amount not estimable | The October 2026 accident halted Kiryat Gat production for about two weeks. Intel expects inventory, remediation and under-absorption costs in Q4 2026 and effects through the first half of 2027 but could not estimate them or insurance recoveries. |

[Sourced: Intel 2025 Form 10-K, MD&A pp. 18–26 and Notes 7 and 16; Intel Q3 2026 Form 10-Q, pp. 13, 20, 31 and 40.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

The normalized operating base remains uncertain. Removing identifiable restructuring and impairment charges is reasonable for understanding current capacity, but some “period charges,” inventory reserves, start-up costs and low factory utilization are recurring economic consequences of Intel’s manufacturing model rather than harmless accounting noise.

## Liquidity, debt and capital claims

At September 26, 2026, Intel reported $21.846 billion of cash, $32.159 billion of short-term investments and $50.134 billion of carrying debt. Cash plus short-term investments less carrying debt was therefore **$3.871 billion of derived net cash**. Restricted cash of $552 million is excluded. [Sourced: Intel Q3 2026 Form 10-Q, pp. 5, 14 and 43.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Contractual debt principal is higher than carrying debt because of discounts, issuance costs and hedge adjustments. Starting with the filed FY2025 principal schedule, subtracting the $2.5 billion of 2026 notes repaid and adding the $6.5 billion of new notes produces this derived September 2026 schedule:

| Principal maturity | Amount |
|---|---:|
| 2027 | 3,826 |
| 2028 | 3,173 |
| 2029 | 3,288 |
| 2030 | 2,750 |
| 2031 and thereafter | 38,198 |
| **Total principal** | **51,235** |

The new notes comprise $1.0 billion due 2031 at 4.65%, $1.0 billion due 2033 at 5.00%, $2.2 billion due 2036 at 5.30%, $1.8 billion due 2056 at 6.13% and $0.5 billion due 2066 at 6.20%. Intel had no commercial paper or revolver borrowings at quarter-end. [Sourced: Intel 2025 Form 10-K, Note 13 pp. 91–93; Intel Q3 2026 Form 10-Q, Note 11 pp. 20–21.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Liquidity was materially reshaped during 2026:

- Intel paid $14.2 billion to reacquire Apollo’s 49% interest in Ireland SCIP. Because Intel had already consolidated the entity, this is not in the cash-acquisition baseline; it was an equity transaction and partner distribution. It was initially funded partly with a $6.5 billion term loan that was refinanced with the new notes. [Sourced: Q3 2026 Form 10-Q, Note 3 pp. 11–12 and MD&A p. 43.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- Intel issued approximately 242 million shares at $95 and received $22.6 billion net in August 2026. [Sourced: Q3 2026 Form 10-Q, Note 4 p. 13.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- Quarter-end capex commitments were $19.6 billion, with the substantial majority due within twelve months; other purchase obligations were $9.8 billion. Subsequent substrate agreements require an estimated $5.3–$6.1 billion, including about $3.3 billion by the end of 2027, although some terms remained unfinished. Supplier prepayments were $1.2 billion in 9M 2026. [Sourced: Q3 2026 Form 10-Q, Note 14 p. 24 and MD&A pp. 43–44.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- The pending Classiq acquisition is approximately $1.9 billion plus up to $350 million contingent consideration and may be paid in cash or Intel shares. It is excluded from TTM acquisitions because it had not closed. [Sourced: Q3 2026 Form 10-Q, Note 9 p. 19.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

### Share count

There is no GAAP point-in-time “diluted shares outstanding” figure:

- Quarter-end legally issued and outstanding shares: **5.310 billion sourced**.
- Q3 weighted-average basic and diluted shares: **5.244 billion and 5.307 billion sourced**.
- Best mechanical current diluted proxy: **5.373 billion derived**, calculated as 5.310 billion quarter-end shares plus the Q3 incremental dilution of 63 million.

The proxy is deliberately conservative and should not be treated as an exact treasury-stock calculation. Of the 132 million government escrow shares not released at quarter-end, 66 million were included in basic EPS and 66 million remained contingently issuable. The balance-sheet outstanding count already includes legally issued escrow shares, so the escrow must not be added again mechanically. A further 241 million warrants at $20 become exercisable only if Intel ceases to own at least 51% of Foundry; these are excluded from the proxy because the condition was not exercisable or expected to become exercisable. Employee-award dilution and the potential share settlement of Classiq should be modeled separately. [Sourced: Intel Q3 2026 Form 10-Q, pp. 3, 5 and 13.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

The $13.7 billion quarter-end derivative liability associated with escrowed shares is not conventional debt. It represents an equity-linked settlement obligation whose fair value changes with Intel’s share price. A valuation should not count both the entire liability as debt and the related shares as dilution without reconciling the settlement mechanism.

## How the business works

### Intel Products

Intel Products generated most consolidated revenue and the substantial majority of gross profit. It contains CCPG and DCAI.

**CCPG**, renamed Client Computing and Physical AI Group from CCG in 2026, sells processors and platforms for notebooks, desktops and edge devices to OEMs, ODMs and other system vendors serving consumers, businesses, governments and industrial markets. Revenue is principally units × selling price, with mix, customer incentives and channel inventory affecting both.

Current evidence shows price/mix offsetting weaker units:

- Q3 2026 client revenue was $6.9 billion; volume fell 14% while ASP increased 9%.
- 9M 2026 client revenue was $21.3 billion; volume fell 12% while ASP increased 17%.
- Q3 CCPG operating income was $2.285 billion and 9M operating income was $7.144 billion. Higher inventory-related period charges partly offset lower operating expenses. [Sourced: Intel Q3 2026 Form 10-Q, MD&A pp. 32–35.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

**DCAI** sells Xeon and other x86 server CPUs, AI accelerators, NICs, infrastructure processing units and purpose-built silicon to cloud-service providers, enterprises, communications providers and high-performance-computing customers. Revenue is driven by units, core/product mix, price and custom-silicon demand.

In Q3 2026, server volume increased 10%, but server ASP rose 54%, primarily because of premium-product mix; in 9M 2026 volume increased only 4% while ASP rose 44%. Purpose-built-silicon revenue also increased. DCAI operating income reached $3.039 billion in Q3 and $7.055 billion in 9M 2026. This means the recent DCAI revenue acceleration was much more price/mix-driven than unit-driven and was constrained by substrates and other components. [Sourced: Intel Q3 2026 Form 10-Q, MD&A pp. 32–35.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Intel does not disclose absolute unit shipments, absolute ASPs, unit manufacturing cost or customer-level profitability. Consequently, per-CPU economics cannot be established from filings; segment operating income and disclosed price/volume changes are the closest evidence.

### Intel Foundry

Foundry contains process-technology development, wafer fabrication, assembly, advanced packaging and test. It sells manufacturing services internally to Intel Products and seeks to sell them externally. Almost all current capacity supports Intel’s own products.

This accounting is crucial:

- FY2025 Foundry segment revenue was $17.826 billion, but consolidated Intel revenue was only $52.853 billion because $17.683 billion of intersegment revenue was eliminated.
- 9M 2026 Foundry revenue was $17.883 billion, of which only $878 million was external. The external amount was driven principally by post-divestiture Altera becoming a customer; Q3 also included a nonrecurring foundry contract.
- Foundry lost $10.318 billion in 2025 and $6.379 billion in 9M 2026. Its higher 2026 revenue principally reflected internal Intel 18A, Intel 3 and Intel 4 transfers rather than evidence of an established external business. [Sourced: Intel 2025 Form 10-K, Note 3 pp. 69–74; Intel Q3 2026 Form 10-Q, Note 2 pp. 9–12 and MD&A pp. 34–35.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Intel 18A entered high-volume manufacturing in late 2025 and introduced RibbonFET gate-all-around transistors and PowerVia backside power. Intel 14A is in development and designed from inception for external customers. Intel states that leading-edge economics require more volume than its own products supply and that it had not secured a significant external foundry customer as of the 2025 filing. Failure to secure one could cause Intel to pause or discontinue 14A and later nodes and rely more heavily on TSMC. The Q3 filing says Intel continued meeting evaluation milestones with potential customers, but does not report a signed anchor customer. [Sourced: Intel 2025 Form 10-K, pp. 10–12 and 39–40; Q3 2026 Form 10-Q, MD&A pp. 30–31.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

### All Other

All Other includes Mobileye, IMS Nanofabrication, start-ups and historical results from divested businesses. Altera ceased consolidation in September 2025 after Intel sold 51%; Intel retained a 49% equity-method interest.

Mobileye sells EyeQ processors and software-based driver-assistance and autonomous-driving systems. IMS develops multi-beam mask-writing equipment. In 9M 2026, All Other revenue was $2.021 billion and operating income was $511 million; Mobileye contributed $1.6 billion of revenue. Mobileye’s $3.9 billion goodwill impairment and narrow remaining goodwill cushion show that its carrying economics remain uncertain despite current operating profitability. [Sourced: Intel Q3 2026 Form 10-Q, Notes 2, 8 and 10 and MD&A p. 36.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

## Market, competitive position and operating dependencies

WSTS reported 2025 global semiconductor sales of $795.6 billion, up 26.2%, with computer applications growing more than 60%. Its latest forecast projects $1.51 trillion in 2026, up 90%, but more than $800 billion is expected to be memory; the forecast for microprocessors, a closer though still imperfect comparison to Intel Products, is 20% growth. The broad headline market is therefore not Intel’s addressable market and should not be applied to Intel revenue. [Sourced: WSTS full-year 2025 results, sections “End-market segments” and “Product segments”; WSTS 2026 forecast summary.](https://www.wsts.org/76/Recent-News-Release?trk=public_post_comment-text)

The client market was sharply weaker in the latest quarter. Gartner estimated 55.4 million worldwide PC shipments in Q3 2026, down 22.4%, principally because memory and storage inflation raised system prices and reduced low-cost device availability. The figures are preliminary channel shipments and do not map exactly to Intel’s processor revenue. [Sourced: Gartner release, shipment table and notes.](https://www.gartner.com/en/newsroom/press-releases/2026-10-12-gartner-says-worldwide-pc-shipments-declined-22-point-4-percent-in-third-quarter-of-2026-as-component-cost-inflation-raised-asps)

Competitive boundaries are broader than traditional x86 rivals:

- CCPG competes with AMD x86 CPUs and ARM-based products from Apple, Qualcomm and others.
- DCAI competes with AMD server CPUs, NVIDIA and AMD accelerators, ARM-based CPUs and custom chips developed by hyperscalers and other Intel customers.
- Foundry competes with TSMC, Samsung, GlobalFoundries, UMC and SMIC. Intel identifies TSMC as the leading scaled advanced-node manufacturer.
- Intel itself uses TSMC for some complete products or product tiles. That provides schedule and performance flexibility but makes a key Foundry competitor a critical supplier.
- Intel says only Intel, TSMC and Samsung are investing in the next generation around 2nm-class lithography. Scale narrows the field, but Intel’s losses show that membership in this group does not by itself create protected profits. [Sourced: Intel 2025 Form 10-K, pp. 6–12 and risk factors pp. 37–40.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

No reliable current CPU or foundry market-share figure was available in Intel’s primary filings. Market leadership claims are therefore omitted rather than imported from secondary estimates.

## Customers, suppliers and geography

Intel’s three largest customers generated 43% of 2025 revenue: 19%, 12% and 12% individually. Nearly all of that concentration came from Intel Products. Customer bargaining power is therefore material despite qualification and switching costs. [Sourced: Intel 2025 Form 10-K, Note 3 p. 74.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

Seventy percent of 2025 revenue was billed outside the United States, including 24% to China. Billing location is not necessarily the ultimate end-user location, but it exposes Intel to trade controls, tariffs, foreign-subsidy rules and geopolitical disruptions. Intel states that expanding U.S. export controls already reduced some sales and required specific government authorizations. [Sourced: Intel 2025 Form 10-K, risk factors pp. 41–43 and geographic revenue Note 3 p. 74.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

Intel uses thousands of suppliers but has several concentrated dependencies:

- ASML is the sole supplier of EUV lithography tools used for Intel 4, Intel 3, Intel 18A and planned later nodes.
- China is a principal source for some critical minerals.
- TSMC supplies important dies and, for some products, the entire chip.
- Substrate, memory and component shortages constrained server supply and raised client-system prices in 2026. Intel committed additional capital to secure substrates, indicating both strong demand in some products and supplier bargaining power. [Sourced: Intel 2025 Form 10-K, pp. 12 and 44; Q3 2026 Form 10-Q, MD&A pp. 31–33.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

## Management and governance

Lip-Bu Tan has been CEO since March 2025 and, as chief operating decision maker, allocates resources using segment revenue and operating income. David Zinsner remains CFO. Foundry was further divided in June 2026: Naga Chandrasekaran leads front-end technology development, manufacturing, design enablement and customer-facing Foundry functions, while Seok-Hee Lee leads advanced packaging, system integration and back-end manufacturing. [Sourced: Intel 2025 Form 10-K, pp. 49–50 and Note 3 p. 73; Intel June 18, 2026 leadership release.](https://www.intc.com/news-events/press-releases/detail/1773/intel-announces-leadership-appointment-at-intel-foundry-to)

Management reduced Intel’s core workforce by approximately 15% from Q2 2025 through fiscal year-end, simplified layers and reduced R&D and MG&A. The lower operating-cost base is visible in 2026 segment profits, but the restructuring also raises execution and technical-talent retention risk during simultaneous 18A and 14A ramps. [Sourced: Intel 2025 Form 10-K, MD&A pp. 18–26 and risk factors pp. 39–40.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

The U.S. government is now a large shareholder. The arrangement originally issued 275 million shares, put 159 million into escrow and granted the conditional 241 million warrants. The government generally agreed to vote with Intel’s board, subject to legal and protective exceptions. Intel warns that the ownership could restrict strategic transactions, create foreign regulatory complications and dilute other holders. It also strengthens the alignment around preserving U.S. leading-edge capacity. [Sourced: Intel 2025 Form 10-K, pp. 40–41 and Note 5 pp. 77–78.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

## Litigation and regulation

Intel had accrued $1.0 billion for VLSI litigation and $312 million for a European Commission competition fine at September 2026.

The VLSI matters include a first Texas case where infringement on one patent was affirmed but the $1.5 billion damages component was vacated for further proceedings, alongside patent-validity and license defenses. A separate jury awarded approximately $949 million plus interest and a running royalty, but final judgment had not been entered and Intel prevailed in a related license-defense jury trial. Intel does not provide a reliable maximum-loss estimate above the accrual. [Sourced: Intel Q3 2026 Form 10-Q, Note 14 pp. 24–28.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

A securities class action challenging Intel’s internal-Foundry reporting was dismissed twice, but the plaintiffs appealed; related derivative cases remain stayed. This is presently more a disclosure/governance risk than a quantifiable cash claim. [Sourced: Intel Q3 2026 Form 10-Q, Note 14 pp. 25–26.](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

Government grants, refundable credits and equity funding come with performance, ownership and compliance conditions. Failure to continue leading-edge development could lead to lost incentives, repayment claims or penalties under manufacturing co-investment agreements. Export-control changes can also remove customers or restrict the products Intel may sell. These rules affect both funding cost and addressable demand rather than merely producing isolated legal expenses.

## Moat conclusion

Intel has barriers, but the current financial evidence does not establish a broad structural moat protecting excess returns. Products remain profitable before corporate costs, yet Foundry losses, customer concentration, reliance on TSMC and ASML, ARM/custom-silicon substitution and the absence of a significant external Foundry customer all constrain Intel’s ability to retain economics.

The external Foundry ambition is not counted as a moat: scale, spending and advanced-node development are inputs, while the presently observable output is large losses and minimal third-party revenue. The cash balance, government shareholding, broad semiconductor growth and individual new products are likewise not moats by themselves.

## Required concluding tables

Annual figures below are sourced. TTM figures are derived using FY2025 + 9M26 − 9M25. Positive working-capital figures indicate investment. Gross capex includes investing and financing cash payments for PP&E.

### Baseline

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Revenue | 59,892 | 52,853 | 53,101 | 54,228 |
| Operating income (loss) | 1,762 | (2,214) | (11,678) | 93 |
| Net income (loss) attributable to Intel | (12,032) | (267) | (18,756) | 1,689 |
| Depreciation and amortization | 12,619 | 11,706 | 11,379 | 9,602 |
| Gross cash capex | 15,855 | 17,672 | 25,122 | 25,750 |
| Working-capital/other operating investment | 2,812 | 1,747 | (1,103) | 569 |
| Share-based compensation | 2,432 | 2,434 | 3,410 | 3,229 |
| Cash acquisitions | 596 | — | 82 | 13 |
| R&D expense, not capitalized | 13,452 | 13,774 | 16,546 | 16,046 |
| Cash from operations | 17,472 | 9,697 | 8,288 | 11,471 |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| CCPG, called CCG in 2025 | Client and edge processors/platforms; units × ASP, affected by product mix, customer incentives and inventory cycles | 32,228 | 33,346 | 9,317 |
| DCAI | Server CPUs, accelerators, NICs, IPUs and purpose-built silicon; units × ASP plus custom-silicon demand | 16,919 | 16,125 | 3,422 |
| Intel Foundry | Process development, wafer fabrication, packaging and test, mainly for Intel Products; reported revenue is overwhelmingly internal | 17,826 | 17,317 | (10,318) |
| All Other | Mobileye driving systems, IMS mask writers, start-ups and historical Altera results | 3,563 | 3,601 | 264 |
| Corporate unallocated | No revenue; restructuring, SBC, acquisition-related costs and other expenses excluded from segment results | — | — | (5,518) |
| Intersegment eliminations | Removes internal Foundry charges and related inventory/profit effects | (17,683) | (17,288) | 619 |
| **Consolidated** |  | **52,853** | **53,101** | **(2,214)** |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Participation in the x86 software and installed-base ecosystem | CCPG and DCAI | Strategic position | Compatibility, developer support and a large base of existing applications reduce architecture-switching friction | Decades of software, tools, OEM platforms and enterprise operating processes built around x86 | ARM or custom processors reach sufficient software compatibility and price/performance, or AMD captures the x86 economics from Intel | Outcome-dependent |
| Customer qualification and fleet-management integration | CCPG and DCAI | Customer captivity | Supports repeat OEM designs and enterprise/server purchases | Validation cycles, firmware and security qualification, platform management and support processes | Customers standardize alternative CPUs, cloud abstraction reduces switching cost, or Intel’s roadmap becomes unreliable | Time-boxed |
| Leading-edge manufacturing scale and installed capacity | Intel Foundry and Intel Products | Cost and scale | Can provide internal supply, design/manufacturing co-optimization and lower unit cost when utilization and yield are high | More than $100 billion of PP&E, scarce equipment and the capital required for modern nodes | Persistent underutilization, poor yields, loss of external volume, or superior economics from TSMC/Samsung make ownership a cost disadvantage | Outcome-dependent |
| Process and advanced-packaging know-how | Intel Foundry | Scarce resources and know-how | Supports performance, power efficiency, yield improvement and complex chiplet integration | Decades of tacit process knowledge, trade secrets, patents, specialist talent and EMIB/Foveros capabilities | 18A/14A miss customer economics or schedules, key talent leaves, or competitors replicate/surpass the processes | Outcome-dependent |
| Sole U.S. company combining leading-edge logic R&D and high-volume manufacturing | Whole company | Legal and regulatory position | Access to trusted-government demand, Secure Enclave work, incentives and customers seeking geographic diversification | National-security procurement, government funding arrangements and the scarcity of domestic leading-edge capacity | Policy or procurement priorities change, Intel violates funding conditions, competing U.S. capacity emerges, or Intel stops later-node development | Time-boxed |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can 14A attract enough external volume to make leading-edge Foundry economics viable? | Intel had no significant external node customer in the 2025 filing; 9M26 external Foundry revenue was only $878 million and was mainly Altera transition revenue plus a nonrecurring contract. Intel reports progress against evaluation milestones but no anchor commitment. | A binding high-volume customer agreement, disclosed wafer commitments, yield and defect-density evidence, and external wafer revenue that is material without related-party or one-time contracts |
| Are 18A and later nodes economically competitive, not merely technically functional? | 18A reached high-volume production, but Foundry still lost $6.379 billion in 9M26 and new-node ramps carry high depreciation, yield and inventory costs. | Sustained yield and cost-per-good-die disclosure, lower period charges, rising utilization and Foundry losses narrowing without relying on internal transfer-price changes |
| How durable is the DCAI revenue step-up? | Q3 server volume increased 10%, but ASP increased 54%; 9M volume rose only 4% versus a 44% ASP increase. Supply constraints limited shipments. | Several quarters of disclosed volume/ASP trends, stable server share, product-level margins and evidence that premium mix persists after substrate supply normalizes |
| How much of client pricing can survive weak PC units and rising component costs? | Intel’s Q3 client volume fell 14% while ASP rose 9%; Gartner estimated total PC shipments down 22.4%. Intel also recorded higher client inventory charges. | Channel inventory normalization, Intel processor shipment/share data, realized ASPs and segment margins after memory pricing and product-launch effects subside |
| What is the sustainable cash requirement of the manufacturing strategy? | TTM gross capex was $15.855 billion, while capex commitments were $19.6 billion and later substrate agreements require $5.3–$6.1 billion. Government and partner funding materially reduce reported net capex. | A node-by-node capital plan, actual incentive collections, partner distributions, utilization and several periods of cash flow after supplier prepayments and Ireland SCIP funding |
| What is the correct diluted valuation denominator and treatment of the escrow liability? | Best current mechanical proxy is 5.373 billion shares; 66 million escrow shares remain contingent, 241 million warrants depend on Foundry ownership, and Classiq may use stock. The $13.7 billion escrow liability reflects many of the same equity claims. | Final escrow releases/cancellations, updated award dilution, Classiq settlement choice and an explicit reconciliation preventing double-counting of shares and the derivative liability |
| How large are the Israel disruption and remaining legal cash claims? | Intel could not estimate the Kiryat Gat impact. It accrued $1.0 billion for VLSI and $312 million for the EC fine, while significant verdicts and appeals remain unresolved. | Actual Q4/H1 remediation and under-absorption charges, insurance recovery disclosure, and final court or settlement outcomes |