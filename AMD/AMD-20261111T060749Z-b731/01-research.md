# AMD — Research stage

## Scope and evidence convention

Valuation date: **November 11, 2026**, from PowerShell `Get-Date` at `2026-11-11 00:26:34 -06:00` in America/Chicago.

Security: **Advanced Micro Devices, Inc. common stock, $0.01 par value, ticker AMD, listed on the Nasdaq Global Select Market.** AMD has one publicly traded common class; the valuation therefore attaches to that class. [AMD, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), cover page.

Evidence was retrieved through November 11, 2026, 00:26 CST. Filing page references are the printed filing pages. Figures are USD millions except shares and per-share amounts.

- **[F]** sourced fact.
- **[D]** amount derived from sourced inputs.
- **[J]** analytical judgment.
- External estimates and practitioner commentary are explicitly identified and are not used to select forecasts, outcomes or probabilities.
- No market quote, analyst valuation, price target, consensus estimate or reverse DCF was used.

The reproducible calculations, including a decimal-arithmetic sanity test, are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/AMD/AMD-20261111T060749Z-b731/workings/01-research-baseline.ps1).

## Research conclusion

AMD is now predominantly a data-center and high-performance-computing company economically, although client processors, gaming/semi-custom products and embedded/adaptive devices remain material. TTM Data Center revenue was $26.419 billion of $45.436 billion consolidated revenue. [D]

The evidence supports four presently operating barriers: a broad issued-IP/trade-secret portfolio, AMD’s non-transferable Intel patent cross-license, embedded/adaptive-product design-in switching costs, and semi-custom platform-generation lock-in. Product performance, AI demand, ROCm, market share, purchase commitments and the OpenAI/Meta agreements are important, but are not themselves moats under the stated test.

The most important baseline cautions are:

- TTM net income of $7.619 billion contains a $1.097 billion warrant-liability loss, $897 million of investment gains, a $918 million discrete SBC tax benefit and a $106 million discontinued-operations loss. [F/D]
- Reported segment margins exclude $4.275 billion of TTM “All Other” expense, principally acquired-intangible amortization and SBC. [F/D]
- AMD’s apparently liquid balance sheet is paired with $48.761 billion of unconditional purchase commitments, of which $33.424 billion falls in the remainder of 2026 and 2027, plus significant partner-support commitments and guarantees. These exposures are not all additive because some may overlap. [F]
- OpenAI and Meta together hold warrants for up to 320 million shares. None was vested or exercisable at September 26, 2026, but $4.5 billion of unrecognized grant-date value may reduce future qualifying revenue and the recorded warrant liability was already $1.2 billion. [F]

## Baseline financial inputs

### TTM construction and recheck

TTM is FY2025 plus the nine months ended September 26, 2026, less the nine months ended September 27, 2025. The annual figures come from [AMD, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Statements of Operations and Cash Flows, pp. 58 and 62–63. Interim figures come from [AMD, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), pp. 3 and 6–7.

D&A includes both ordinary depreciation/amortization and acquisition-related intangible amortization:

- FY2025: $750 + $2,254 = $3,004.
- 9M2026: $666 + $1,629 = $2,295.
- 9M2025: $556 + $1,697 = $2,253.
- TTM: $3,004 + $2,295 − $2,253 = **$3,046**. [D]

Capex includes continuing and discontinued operations:

- FY2025: $974 + $38 = $1,012.
- 9M2026: $1,845 + $0 = $1,845.
- 9M2025: $752 + $30 = $782.
- TTM: $1,012 + $1,845 − $782 = **$2,075**. [D]

Working-capital investment is the negative of the cash-flow effect of receivables, inventories, prepaids/other assets, accounts payable and accrued/other liabilities:

- FY2025: `−121 − 2,189 − 11 + 410 − 467 = −2,378`; investment **$2,378**.
- 9M2026: `−2,894 − 3,543 − 2,061 + 4,483 + 384 = −3,631`; investment **$3,631**.
- 9M2025: `−7 − 1,579 − 259 + 998 − 998 = −1,845`; investment **$1,845**.
- TTM: $2,378 + $3,631 − $1,845 = **$4,164**. [D]

This definition avoids treating SBC as working capital and follows the stated owner-cash bridge.

### Five-year consolidated history

Raw figures are [F]; ratios are [D]. Sources: [AMD, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), pp. 58 and 62–63 and Note 4; and [AMD, 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248823000047/amd-20221231.htm), Statements of Operations and Cash Flows and Note 4.

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 16,434 | 48.248% | 22.198% | 19.241% | 2.477% | 1.832% | 4.710% | 2.306% |
| 2022 | 23,601 | 44.926% | 5.356% | 5.593% | 17.686% | 1.907% | 7.822% | 4.580% |
| 2023 | 22,680 | 46.120% | 1.768% | 3.765% | 15.225% | 2.407% | 13.444% | 6.102% |
| 2024 | 25,785 | 49.350% | 7.369% | 6.364% | 11.883% | 2.467% | 8.137% | 5.457% |
| 2025 | 34,639 | 49.516% | 10.664% | 12.515% | 8.672% | 2.922% | 6.865% | 4.729% |

The 2022–25 D&A ratios are dominated by acquired-intangible amortization following Xilinx and other acquisitions, not by physical depreciation:

| Year | Ordinary D&A [F] | Acquired-intangible amortization [F] | Total |
|---|---:|---:|---:|
| 2021 | 407 | — | 407 |
| 2022 | 626 | 3,548 | 4,174 |
| 2023 | 642 | 2,811 | 3,453 |
| 2024 | 671 | 2,393 | 3,064 |
| 2025 | 750 | 2,254 | 3,004 |

### Segment history and current economics

AMD combined Client and Gaming beginning in 2025 and retrospectively recast prior periods. Segment operating income excludes acquired-intangible amortization, SBC and acquisition-related items recorded in All Other, so these margins overstate each segment’s contribution to consolidated GAAP profitability. [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Note 4, pp. 70–71.

| Year | Data Center revenue / margin | Client & Gaming revenue / margin | Embedded revenue / margin | All Other operating loss |
|---|---:|---:|---:|---:|
| 2021 | 3,694 / 26.827% | 12,494 / 24.188% | 246 / 17.886% | (409) |
| 2022 | 6,043 / 30.581% | 13,006 / 16.477% | 4,552 / 49.473% | (4,979) |
| 2023 | 6,496 / 19.504% | 10,863 / 8.515% | 5,321 / 49.389% | (4,419) |
| 2024 | 12,579 / 27.681% | 9,649 / 12.302% | 3,557 / 39.949% | (4,190) |
| 2025 | 16,635 / 21.659% | 14,550 / 19.622% | 3,454 / 35.987% | (4,007) |
| TTM | 26,419 / 31.553% | 15,108 / 16.250% | 3,909 / 39.243% | (4,275) |

TTM consolidated gross, operating and net margins were 53.715%, 17.717% and 16.769%. TTM R&D was $10.058 billion, or 22.137% of revenue; capex was 4.567%, working-capital investment 9.165%, and SBC 4.400%. [D]

For the nine months of 2026, client-processor units increased 21% while ASP declined 2%; in Q3 alone, units increased 6% and ASP increased 1%. AMD does not disclose comparable units or ASPs for accelerators, EPYC, FPGAs or semi-custom products. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), MD&A, pp. 27–29.

Current company guidance—not an analyst assumption—is Q4 2026 revenue of approximately $17 billion, plus or minus 3%, with approximately 55% non-GAAP gross margin. AMD says the revenue midpoint represents 66% year-over-year and 27% sequential growth. [AMD, “AMD Reports Third Quarter 2026 Financial Results”](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results), “Current Outlook.”

### Non-recurring and normalization items

The following are identifiable unusual or non-recurring items. Acquired-intangible amortization is shown separately above because, although purchase-accounting related, it recurs throughout the amortization schedule.

| Period | Item and amount | Financial-statement location | Status and implication |
|---|---|---|---|
| 2021 | Acquisition-related costs $42; licensing gain $12 | All Other operating loss | [F] Normalize separately if not expected to recur. |
| 2022 | Acquisition-related costs $452; licensing gain $102 | All Other operating loss | [F] Principally acquisition-period costs around Xilinx/Pensando. |
| 2023 | Acquisition-related and other costs $258; licensing gain $34; investment gain $1 | All Other; other income | [F] |
| 2024 | Acquisition-related costs $186; restructuring $186; contract-manufacturer inventory loss $65; licensing gain $48; investment loss $2 | All Other; other income | [F] Tax provision also contained a $373 tax effect from an intercompany integration transaction. |
| 2025 | MI308 export-control inventory charge $440 | Cost of sales | [F] Occurred in 9M2025 and is therefore not in the TTM result. |
| 2025 | Acquisition-related and other costs $228, including $47 of ZT transaction cost; contract-manufacturer recovery $67; licensing gain $67; other expense $21 | All Other | [F] |
| 2025 | Long-term-investment gain $366 | Other income | [F] |
| 2025 | Uncertain-tax-position release $853 | Income tax benefit | [F] Occurred in 9M2025 and cancels out of TTM. |
| 2025 | Discontinued-operations income $66, including a $121 contingent-consideration gain | Discontinued operations | [F] |
| TTM | Residual acquisition-related and other operating costs $203 | All Other | [D] FY2025 plus 9M2026 residual less 9M2025 residual. |
| TTM | Long-term-investment gains $897 | Other income | [D] $366 + $616 − $85. |
| TTM | Warrant-liability remeasurement loss $1,097 | Other income/expense | [F/D] Entirely in 9M2026. |
| TTM | Discontinued-operations loss $106 | Discontinued operations | [D] $66 + $3 − $175. |
| TTM | Discrete SBC tax benefit $918 | Income taxes | [F] Volatile benefit tied to equity vesting and share price. |

Sources: [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Note 4, Note 17 and Note 18, pp. 70–71 and 88–90; [AMD 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248823000047/amd-20221231.htm), Note 4; and [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Notes 3, 4, 14 and 15, pp. 11–12 and 22–24.

No material goodwill or acquired-intangible impairment was disclosed for 2021–25. That absence does not establish acquisition returns: AMD does not disclose segment assets or acquired-company cash returns sufficient to calculate acquisition IRRs.

### Mechanical owner cash flow

This is a baseline bridge, not normalized valuation cash:

| Line | USD millions | Status |
|---|---:|---|
| TTM net income attributable to common | 7,619 | [D]; AMD has no preferred/minority claim requiring a further deduction |
| Add: D&A | 3,046 | [D] |
| Less: capex | (2,075) | [D] |
| Less: working-capital investment | (4,164) | [D] |
| Add: net borrowing, $4,726 proceeds less $875 repayments | 3,851 | [D] |
| Mechanical owner cash before other identified reinvestment | **8,277** | [D] |
| Less: cash acquisitions $173 | (173) | [D] |
| Less: purchases of long-term investments $1,152 | (1,152) | [D] |
| Mechanical owner cash after identified reinvestment | **6,952** | [D] |

SBC was already expensed in net income and is not added back. The $3.851 billion net borrowing makes the mechanical result unusually high and must be counted only once. Later normalization also needs to address the listed one-offs and distinguish growth investment from maintenance needs.

### Balance sheet, debt and excess assets

At September 26, 2026, AMD reported cash of $7.404 billion, short-term investments of $8.372 billion, inventory of $11.463 billion, goodwill of $25.470 billion, acquired intangibles of $15.101 billion and total assets of $94.812 billion. Goodwill plus acquired intangibles were 42.791% of assets. [F/D] [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), balance sheet, p. 5.

Debt principal was $7.125 billion; carrying value was $7.079 billion. All notes are fixed-rate, unsecured senior obligations. The $5.0 billion revolver expiring in 2031 and $5.5 billion commercial-paper program were undrawn. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 9, pp. 17–18 and MD&A p. 31.

| Maturity | Rate | Principal |
|---|---:|---:|
| 2028 | 4.319% | 625 |
| 2029 | 4.600% | 1,250 |
| 2030 | 2.375% | 750 |
| 2031 | 5.000% | 1,500 |
| 2032 | 3.924% | 500 |
| 2033 | 5.250% | 1,000 |
| 2036 | 5.500% | 1,000 |
| 2052 | 4.393% | 500 |
| **Total** |  | **7,125** |

Excess-assets calculation:

- Cash: $7,404 [F]
- Short-term investments: $8,372 [F]
- Long-term marketable instruments: $1,348 [F]
- Less sale-restricted long-term instruments: $1,100 [F], restricted through October 2028
- Less minimum operating liquidity: **$5,000 [J]**
- Eligible excess assets: **$11,024 [D]**
- Less debt principal: $7,125 [F]
- Eligible excess assets less debt: **$3,899 [D]**

The $5.0 billion minimum is a conservative lower-bound judgment: cash plus short-term investments were about $5.1 billion at FY2024 when AMD was smaller, but present commitments and inventory requirements are much larger. The estimate should not be read as immediately distributable cash.

AMD also held approximately $1.9 billion of non-marketable equity and other securities, excluded from cash-like excess assets because liquidity and realizable value are not established. These may require separate valuation. The October 2026 $1.0 billion public-company investment changes the post-quarter composition of liquidity, but AMD has not provided a complete valuation-date balance sheet. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Notes 8 and 11, pp. 15–16 and 20.

### Commitments and contingent financing exposure

| Exposure at September 26, 2026 | Amount | Evidence and meaning |
|---|---:|---|
| Unconditional purchase commitments | 48,761 | [F] Wafers, substrates, memory, components, ATMP, cloud compute, software and technology arrangements; $33,424 due in remainder 2026 and 2027. |
| Conditional equity-investment commitments | Up to 5,100 | [F] Expected through 2028, primarily SI/technology companies. |
| Subsequent public-company investment | 1,000 | [F] Made in October 2026. |
| Cloud-compute capacity commitments supporting partners | 6,200 | [F] Reduced as third parties purchase capacity. |
| Data-center leases not commenced, intended for assignment/sublease | 13,300 | [F] Mostly 10–15-year arrangements beginning as early as Q2 2027. |
| Maximum guarantees of partner lease/debt obligations | 8,500 | [F] Up to 15 years; includes about $7.7 billion of lease support and $750 million of short-term debt support. |
| Recognized remaining lease payments | 2,667 | [F] Includes SI-infrastructure leases. |

These amounts should not be mechanically summed: lease guarantees, partner arrangements and capacity commitments may overlap. They nevertheless demonstrate that AMD is taking material balance-sheet and quasi-capital risk to seed AI infrastructure. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 11, pp. 20–22 and MD&A pp. 31–32.

### Shares

- Shares outstanding: **1,640.087251 million as of October 28, 2026**. [F]
- Q3 average employee-plan dilution: **25 million**, from 1,661 million diluted less 1,636 million basic weighted-average shares. [D]
- Best-supported valuation-date diluted count: **1,665.087251 million**. [J]
- Up to 320 million OpenAI/Meta warrant shares are excluded because none was vested, exercisable or issued at the latest balance date. They belong in later outcome-specific dilution calculations.
- Pending World Labs and Taalas acquisition shares are likewise excluded because the transactions had not closed and final shares issued were not available.

Sources: [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), cover page and Notes 14 and 16, pp. 22–24.

## Company investigation

### Business model

AMD is fabless: it designs processors, accelerators, adaptive devices, software and system-level intellectual property, while external foundries and packaging/test partners perform manufacturing.

Its three segments are:

- **Data Center:** AI accelerators, EPYC server CPUs, GPUs/APUs, DPUs, AI NICs, FPGAs and adaptive SoCs. Revenue is primarily hardware sales; cash economics depend on units, product mix/ASP, HBM and advanced packaging availability, foundry yield, software adoption and R&D cadence.
- **Client and Gaming:** desktop/notebook CPUs, APUs and chipsets; discrete GPUs; and semi-custom SoCs and development services. Client and graphics are mainly shipment-based product sales. Semi-custom earns non-recurring engineering fees plus chip sales tied to the customer platform’s unit sales.
- **Embedded:** embedded CPUs/APUs, FPGAs, system-on-modules and adaptive SoCs. Design qualification and longer industrial/customer product cycles create more durable demand after a design win, but customers can redesign at the next cycle.

[AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 4 and MD&A, pp. 11–12 and 25–29.

Substantially all revenue is product revenue. Standard products are recognized when shipped, generally with net 30–60-day terms. Distributor arrangements include returns, rebates and price protection. Standard-product purchase orders can generally be cancelled more than 30 days before shipment without significant fees. Custom products are usually under non-cancellable orders with no alternative use and are recognized during production. [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Note 3, pp. 69–70; [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Risk Factors, p. 39.

Long-duration contracted backlog is limited relative to revenue: remaining performance obligations with original duration over one year were $246 million at September 2026, while custom-product/development revenue was 4% of 9M2026 revenue. [F] This means most reported demand is not protected by long-term customer minimums.

The few operating drivers of owner cash are therefore:

1. Unit demand, ASP and mix across data-center accelerators/CPUs, client processors, embedded products and semi-custom platforms.
2. Foundry, HBM, substrate, packaging and test cost/yield.
3. R&D and product-cadence spending.
4. Inventory, supplier prepayments, receivable collection and payable timing.
5. Capex and off-balance infrastructure/partner support.
6. SBC, customer warrants and acquisition spending.
7. Export licences and tariffs.

### Customers and bargaining power

No customer represented 10% of annual revenue in 2025 or 2024; one Client and Gaming customer represented 18% in 2023. One customer represented 11% of receivables at FY2025, while another represented 24% at FY2024. [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Note 4 and credit-risk disclosure, pp. 71 and 80.

Billing-location sales in 2025 were United States $11.363 billion, China including Hong Kong $7.751 billion, Taiwan $5.186 billion, Singapore $4.284 billion and other regions $6.055 billion. Billing location is not end-user demand and should not be treated as exact geographic exposure. [F]

Customer bargaining power is high:

- Most business lacks minimum purchase requirements and uses cancellable purchase orders.
- OEM/distributor terms include rebates, returns and price protection.
- Hyperscalers can design proprietary accelerators and CPUs.
- AMD has granted economically large warrants and is supporting partner infrastructure through leases, guarantees, investment and capacity purchases.

OpenAI’s agreement covers up to six gigawatts, with an initial one-gigawatt MI450 deployment beginning in 2H2026. [AMD/OpenAI SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189dex991.htm), “News Highlights.” Meta’s February 2026 agreement also contemplates up to six gigawatts and a 160-million-share warrant. [AMD/Meta Form 8-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm), Items 1.01 and 3.02 and Exhibits 10.1/99.1.

Each warrant has a $0.01 exercise price, five-year term and purchase, stock-price and technical/commercial milestones. The weighted-average grant-date fair value was $14.25 per share; Q3 remeasurement fair value was $178.58. None was vested or exercisable at September 26. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 14, pp. 22–23.

### Suppliers

AMD relies on TSMC for HPC, FPGA and adaptive-SoC wafers and for all microprocessor/GPU wafers at 7nm or smaller nodes. GlobalFoundries supplies larger-node products; UMC and Samsung also fabricate programmable-logic devices. Packaging/test partners include the Tongfu ATMP joint ventures, SPIL and KYEC. [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Item 1, “Manufacturing Arrangements,” p. 10 and Risk Factors.

Supplier power is high because leading-edge wafers, HBM and advanced packaging capacity cannot be replaced quickly. TTM working-capital investment illustrates the ramp: inventory increased $3.543 billion, supply-related prepaids and other assets increased $2.061 billion, and payables increased $4.483 billion in 9M2026. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), cash-flow statement and MD&A, pp. 6 and 32.

The ATMP joint ventures are related parties operationally: AMD purchased $1.8 billion of services from them in 9M2026 and had $606 million payable, a $306 million equity-method investment and a $100 million loan receivable. [F] These are not SEC related-person transactions involving insiders.

### Industry and competitors

The industry combines high fixed R&D and tooling costs, rapid product obsolescence and price erosion with outsourced manufacturing capacity that can become scarce. It remains cyclical despite current AI demand. Entry at the leading edge requires IP, design talent, software, foundry access, packaging and customer qualification, but Arm vendors, hyperscaler ASICs and fabless accelerator entrants demonstrate that entry and substitution remain possible.

Principal competitive sets identified by AMD are:

- Data-center CPUs: Intel, Arm-based processors and customer-designed CPUs.
- AI/data-center accelerators: NVIDIA, Intel and customer-designed ASICs.
- Client CPUs: Intel and Arm suppliers.
- Discrete graphics: NVIDIA and Intel.
- Semi-custom: alternative internal or merchant SoC designs.
- Embedded/adaptive: Altera, Lattice, Microchip, Broadcom, Marvell, Analog Devices, Texas Instruments, NXP, Qualcomm and NVIDIA, plus ASIC/ASSP substitution.

[AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Item 1, “Competition,” pp. 9–10.

Audited competitor economics establish the intensity and scale without supplying AMD assumptions:

- NVIDIA reported Q2 FY2027 Data Center revenue of $89.023 billion and Compute & Networking revenue/operating income of $88.299/$62.696 billion. Definitions differ from AMD’s segments, but the figures demonstrate NVIDIA’s accelerator and networking scale. [NVIDIA, Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Note 13 and MD&A, pp. 23 and 27–29.
- Intel reported Q2 2026 DCAI revenue of $6.262 billion, operating income of $2.474 billion and 40% segment margin; H1 revenue/operating income were $11.314/$4.016 billion. Intel’s integrated manufacturing structure makes its segment accounting different from AMD’s. [Intel, Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/50863/000005086326000157/intc-20260627.htm), Note 2 and MD&A, pp. 13 and 29–30.

As an external estimate rather than primary evidence, Mercury Research figures reported by Tom’s Hardware put AMD’s Q2 2026 x86 unit share at 30.7% overall, 30.3% client and 34.5% broad server, with 46.4% for the narrower EPYC-versus-Xeon definition. These definitions materially affect the result and AMD does not provide audited market shares. [Tom’s Hardware, “Desktop CPU shipments crater…”](https://www.tomshardware.com/pc-components/cpus/desktop-cpu-shipments-crater-20-percent-amid-high-component-costs-but-amd-gains-record-share-despite-ugly-desktop-processor-market-intel-floods-laptop-market-with-millions-of-cpus-but-amd-still-sets-all-time-share-records), market-share table and “Server CPUs” section. The figures are leads about competitive position, not valuation assumptions.

### Unit economics and return on capital

The disclosed evidence is insufficient to calculate reliable per-accelerator, per-server-CPU, per-wafer, per-customer or per-design-win unit economics:

- AMD discloses client units and ASP changes, but not absolute units or product gross margins.
- It does not disclose AI-GPU/EPYC/FPGA units, ASPs, HBM/package cost, yields, customer rebates or warrant value by qualifying customer revenue.
- Segment operating income excludes SBC, acquisition amortization and acquisition costs.
- AMD does not allocate assets to segments, preventing segment return-on-capital calculations.
- Supplier and partner commitments create quasi-capital exposure not captured by historical capex.

The best observable proxies are the segment margins, consolidated working-capital intensity and the warrant/commitment disclosures. A reliable consolidated acquisition-adjusted ROIC cannot be established without segment assets, acquisition cash flows and maintenance-versus-growth spending.

### Software and ecosystem evidence

ROCm is a broad and increasingly functional software stack, but its open-source nature does not create an exclusive network effect. AMD’s own documentation says HIP can port CUDA code but is not a drop-in replacement and may require manual coding and performance tuning. [AMD ROCm documentation, “AMD GPU programming on ROCm”](https://rocmdocs.amd.com/en/latest/reference/hip-programming.html), “Porting CUDA applications to AMD GPUs.”

Meta researchers reported production work on MI350X requiring hardware/model co-design, analytical kernel selection and microarchitecture-aware optimization; they also described agentic porting tools as reducing the CUDA-porting barrier. This is primary evidence from a customer team that AMD hardware can be productionized, and equally evidence that portability is not automatic. [Meta researchers, “Architecting for Hardware Diversity”](https://arxiv.org/abs/2610.22230), abstract, submitted October 15, 2026.

A practitioner discussion reported competitive MI350X inference after kernel-level optimization, while commenters described uneven out-of-box support on consumer/workstation products. The claims are not independently verified and are treated only as a lead consistent with AMD’s own portability warning. [r/ROCm discussion, “We tested whether software not hardware is holding back AMD LLM inference”](https://www.reddit.com/r/ROCm/comments/1vymi5v/we_tested_whether_software_not_hardware_is/).

### Management and capital allocation

Lisa Su has been president and CEO since October 2014 and board chair since February 2022. Jean Hu is CFO; Mark Papermaster is CTO; Forrest Norrod leads Data Center Solutions. [AMD 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm), pp. 13 and 37–40.

Su’s 2025 reported compensation was $55.162 million, including $41.669 million of stock awards and $8.952 million of non-equity incentive compensation. Incentive metrics include revenue, adjusted non-GAAP net income, adjusted free cash flow and strategic objectives. [F] The equity emphasis aligns management with equity value, while the reliance on adjusted metrics that exclude SBC, acquired amortization and other items requires later attention. [J]

Capital allocation since 2021 includes:

- **Repurchases:** $8.627 billion in 2021–25 and $221 million in 9M2026. The authorization was $14 billion with $9.2 billion remaining at September 2026. [F/D]
- **Dividends:** none; AMD does not currently pay a dividend.
- **Xilinx:** approximately $48.8 billion stock consideration in 2022.
- **Pensando:** approximately $1.5 billion cash net of acquired cash.
- **Silo AI:** approximately $665 million cash in 2024.
- **ZT Systems:** $4.4 billion consideration, including $3.2 billion cash, $860 million stock and $361 million contingent consideration. AMD later sold the manufacturing operation; retained design results were not material at Q3 2026.
- **Pending Taalas:** approximately $2.9 billion cash and stock, including up to $1.4 billion contingent consideration.
- **Pending World Labs:** approximately $8.2 billion all-stock.
- **R&D:** $10.058 billion TTM.
- **Supply and ecosystem:** the commitments detailed above.

[AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Notes 5, 11 and 14; [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Notes 5 and 14.

Acquisition results remain incompletely observable. Embedded margins demonstrate that acquired Xilinx operations contain profitable franchises, but goodwill and acquired intangibles now equal $40.571 billion, acquired-company results are often described as immaterial or integrated, and segment assets are not disclosed. It is therefore not possible to establish whether cumulative acquisition returns exceed AMD’s cost of capital. [J]

### Governance, ownership and reporting

AMD has one common class and no controlling shareholder. The 2026 proxy reported Vanguard at 142.443 million shares/8.8%, BlackRock at 124.945 million/7.7% and Lisa Su at 4.306 million/<1%. The proxy states that the Vanguard and BlackRock figures rely on 2024 Schedule 13Gs, so they should not be treated as exact valuation-date ownership. [AMD 2026 Proxy](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm), “Security Ownership,” pp. 35–37.

Su combines CEO and chair roles; Nora Denzel is lead independent director. Other than Su, directors are independent under the company’s stated Nasdaq/SEC tests. AMD reported no SEC-defined related-person transactions in 2025. [AMD 2026 Proxy](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm), governance and related-transactions sections, pp. 20–28 and 89–90.

Ernst & Young, AMD’s auditor since 1970, issued unqualified opinions on the 2025 financial statements and internal control. Its critical audit matter concerned inventory valuation. [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), auditor reports, pp. 92–94.

The subsequent 2025 10-K/A corrected transposed client unit/ASP growth data; the corrected figures were units +15% and ASP +31%. It did not amend financial statements or constitute a financial restatement. [AMD 2025 Form 10-K/A](https://www.sec.gov/Archives/edgar/data/2488/000000248826000021/amd-20251227.htm), Explanatory Note. This is a minor disclosure-control error, not evidence of misstated accounts.

### Litigation and regulation

AMD reported no material legal proceedings in Q3 2026. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 11 p. 20 and Part II Item 1 p. 35.

The decisive regulatory exposure is advanced-computing export control:

- April 2025 licence requirements affected MI308 exports and caused a $440 million inventory/related charge in 2025.
- AMD obtained some MI308 licences and began some China shipments at the end of 2025.
- Some MI325 licences were obtained in 1H2026, but licensed products must undergo U.S. inspection and face a 25% tariff on importation for that process.
- U.S. officials expressed an expectation in August 2025 that the government would receive 15% of licensed MI308 China revenue, but AMD stated that no regulation establishing that requirement had been published as of the Q3 filing.

[AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Risk Factors, pp. 46 and 51–53. BIS separately confirms that MI325X and similar China export licences are reviewed case by case under security and inspection conditions. [U.S. Bureau of Industry and Security, “Department of Commerce Revises License Review Policy for Semiconductors Exported to China”](https://media.bis.gov/press-release/department-commerce-revises-license-review-policy-semiconductors-exported-china), January 13, 2026.

The EU AI Act entered general application on August 2, 2026, with high-risk-system rules phased into 2027–28. AMD is principally an upstream hardware supplier, but compliance costs or deployment restrictions imposed on its customers can delay accelerator demand. [European Commission, “AI Act”](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai), “Application timeline”; AMD Q3 2026 10-Q, Risk Factors, pp. 56–57.

## Competitive-advantage assessment

AMD’s 12,600 issued patents and trade secrets provide legal exclusion, but the company says no individual patent is material. [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), “Intellectual Property and Licensing,” pp. 10–11. This is a portfolio barrier, not proof of a particular product’s enduring superiority.

The 2009 Intel agreement grants AMD a worldwide, paid-up, non-transferable licence under covered Intel patents to make and have made AMD licensed products. The patent capture period ended at the fifth anniversary of the 2009 agreement, while the licence continues until the last covered patent expires unless terminated earlier for specified causes. [AMD–Intel Patent Cross-License Agreement](https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm), §§1.11, 1.28, 3.2 and 5.1–5.2. The licence is scarce and important, but is non-exclusive and therefore does not by itself give AMD monopoly control of x86.

Design-in switching costs are evidenced by AMD’s statement that failure to win the initial system design typically excludes it until the next cycle and that qualification can be lengthy. [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Risk Factors, pp. 38–39. The barrier is strongest in embedded/adaptive products and semi-custom SoCs, where customer designs, software and qualification are product-specific. It ends at redesign or platform replacement.

Evidence against durability is substantial:

- Patents expire, can be designed around or cross-licensed; trade secrets can leak.
- Customer platforms reach redesign windows.
- FPGA/adaptive devices face ASIC/ASSP and rival FPGA substitution.
- Semi-custom demand depletes with each console/platform generation.
- CUDA-specific optimization and customer ASICs attack AMD accelerator adoption.
- TSMC, HBM and packaging suppliers can capture economics.
- Export controls and customer incentives can reduce realized pricing.
- Open standards allow competitors to use the same frameworks.

## Required closing tables

The following tables are the compact hand-off for later stages.

### Baseline

| Line | Latest fiscal year 2025 | Current YTD 9M2026 | Prior-year YTD 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue [F/D] | 34,639 | 35,166 | 24,369 | **45,436** |
| Gross profit [F/D] | 17,152 | 18,829 | 11,575 | **24,406** |
| Operating income [F/D] | 3,694 | 6,298 | 1,942 | **8,050** |
| Net income attributable to common [F/D] | 4,335 | 6,108 | 2,824 | **7,619** |
| Ordinary D&A [F/D] | 750 | 666 | 556 | **860** |
| Acquired-intangible amortization [F/D] | 2,254 | 1,629 | 1,697 | **2,186** |
| Total D&A [D] | 3,004 | 2,295 | 2,253 | **3,046** |
| Capex, continuing and discontinued [F/D] | 1,012 | 1,845 | 782 | **2,075** |
| Working-capital investment [D] | 2,378 | 3,631 | 1,845 | **4,164** |
| SBC expense [F/D] | 1,638 | 1,513 | 1,152 | **1,999** |
| R&D [F/D] | 8,091 | 7,728 | 5,761 | **10,058** |
| Cash acquisitions [F/D] | 1,760 | 129 | 1,716 | **173** |
| Purchases of long-term investments [F/D] | 502 | 1,082 | 432 | **1,152** |
| Debt proceeds [F/D] | 2,441 | 4,726 | 2,441 | **4,726** |
| Debt repayments [F/D] | 950 | 875 | 950 | **875** |
| Net borrowing [D] | 1,491 | 3,851 | 1,491 | **3,851** |
| Mechanical owner cash before other identified reinvestment [D] | — | — | — | **8,277** |
| Mechanical owner cash after acquisitions and long-term investments [D] | — | — | — | **6,952** |

Sources: [AMD 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), pp. 58 and 62–63; [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), pp. 3 and 6–7.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Issued patent and trade-secret portfolio | Protected IP | Legal exclusion and negotiating leverage can protect pricing, demand and product differentiation; benefit is not separately quantified. | Approximately 12,600 issued worldwide patents, contracts, copyrights, mask-work rights and existing trade secrets. | Individual patent expiry/invalidation/design-around; trade-secret disclosure; technology substitution. No single patent is material. | **Structural** as a rolling portfolio with currently issued recent patents; individual rights are time-limited. |
| Intel patent cross-license | Cornered resource—scarce in-licence | Gives AMD legal freedom to make, outsource and sell covered AMD products, including compatible processors. | Paid-up worldwide bilateral licence; non-transferable and subject to agreement restrictions. A rival needs its own rights. | Last covered patent expires, or earlier termination for specified breach/bankruptcy/change-of-control events. Capture period ended by November 2014; exact final expiry is undisclosed. | **Time-boxed** |
| Embedded FPGA/adaptive-product design-ins | Switching costs and lock-in | Retains demand and supports pricing during the customer product/program life. | Lengthy qualification plus customer redesign, software, validation and re-certification cost after AMD is designed in. | Customer redesign/next qualification cycle, program end, ASIC/ASSP substitution or rival FPGA replacement. | **Time-boxed** to each customer program |
| Semi-custom SoC platform generation | Switching costs and lock-in | NRE plus chip sales over the platform generation once incorporated in the customer product. | Deep co-design, non-cancellable custom production orders, no alternative use, and high mid-generation redesign/qualification cost. | Console/platform generation ends, customer product fails, or a rival/internal design wins the next generation. | **Time-boxed** to each platform generation |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| CPU/GPU performance, energy efficiency, chiplets, Infinity architecture | **Product merit**; rivals can improve or imitate and product generations turn rapidly. | Near-term demand, price/mix, margins and outcome probability. |
| AI/SI market size and growth | **Market opportunity**; large markets attract NVIDIA, Intel, custom ASICs and new entrants. | Outcome probability and reinvestment requirements. |
| ROCm/open-source software stack | **Capability claim/contingent or unproven**; open components are accessible to rivals, and AMD documents that CUDA ports may require manual work and tuning. | Adoption probability, customer cost and required R&D. |
| OpenAI and Meta agreements | **Head start or contingent/unproven**; purchase/technical milestones remain, no exclusivity was disclosed, and warrants subsidize adoption. | Revenue visibility, customer concentration, unit economics and dilution. |
| Market share, design-win totals, installed base and segment margins | **Result mistaken for cause**. Only the underlying qualification or contractual mechanism can be a moat. | Evidence of current position and traction, not terminal durability. |
| TSMC access, HBM and packaging commitments | **Support rivals can obtain**; no exclusive or preferential unit-cost rights were disclosed. | Supply capacity, working capital, funding and supplier risk. |
| Management, engineering talent, R&D spending and acquisition activity | **Capability claim** unless evidenced by an unreplicated process or protected result. | Execution and capital-allocation assessment. |
| Portfolio breadth, segment diversification and liquidity | **Cushion or diversification**; these buy time but do not stop competition. | Funding resilience and downside severity. |
| AMD/Ryzen/EPYC brand | No measured price premium or preference sufficient to establish **brand, trust and reputation** as a moat. | Nowhere until customer-choice or pricing evidence establishes the benefit. |
| Fabless model | Not **counter-positioning**: NVIDIA and many entrants are fabless, while integrated rivals can outsource. | Capital intensity, flexibility and supplier dependence. |
| OEM and distributor channel access | **Support rivals can obtain**; relationships are non-exclusive and product orders are generally cancellable. | Sales reach, inventory and customer power. |
| Pending patents, Taalas/World Labs technology and future product roadmaps | **Contingent or unproven**; not yet an issued, installed or demonstrated barrier. | Outcome probability and future reinvestment. |
| Customer/partner financing, leases and guarantees | Not a **structural funding advantage**; they consume AMD liquidity and competitors can also finance customers. | Funding, credit and off-balance-sheet risk. |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are the true incremental gross profit and dilution economics of the OpenAI and Meta arrangements? | Up to 320 million $0.01 warrant shares; no vesting at Q3; $4.5 billion unrecognized grant-date value may reduce qualifying revenue. [AMD Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 14, pp. 22–23. | Qualifying revenue and purchase volumes by customer, milestone schedule, shares vested, warrant revenue offsets, incremental production cost and cash collected. |
| Can ROCm deliver broad deployment without customer-specific engineering that weakens retention and margins? | AMD acknowledges manual porting/tuning; Meta’s production case required co-design and kernel work. [AMD ROCm docs](https://rocmdocs.amd.com/en/latest/reference/hip-programming.html); [Meta paper](https://arxiv.org/abs/2610.22230). | Independent production workload data, engineering hours/cost, repeat deployments without incentives, software-support cost and renewal/share-of-wallet evidence. |
| Will $48.761 billion of purchase commitments convert into profitable shipments rather than excess inventory or write-offs? | Inventory reached $11.463 billion and 9M working-capital investment was $3.631 billion; $33.424 billion of commitments falls by end-2027. [AMD Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), pp. 5–6, 20 and 31–32. | Commitment composition and cancellation terms, inventory turns by product, realized selling prices, write-offs, customer purchase milestones and supplier-delivery schedules. |
| How much economic risk remains in partner leases, guarantees and cloud-capacity support? | $13.3 billion leases intended for assignment/sublease, $8.5 billion maximum guarantees and $6.2 billion cloud-capacity commitments; overlap is not fully disclosed. Same filing, Note 11. | Partner identities and credit quality, overlap reconciliation, executed assignments, sublease receipts, utilization, collateral and default history. |
| Is recent AI demand broad or concentrated in a small number of heavily incentivized customers? | No customer exceeded 10% in FY2025, but annual data predate the 2026 ramp; AMD says a small number will remain important and does not disclose Q3 customer concentration. | Quarterly customer concentration, backlog by customer, non-cancellable purchase orders, repeat orders and demand excluding warrant-supported customers. |
| What sustainable China revenue and margin remain under export controls? | MI308 incurred a $440 million charge; some MI308/MI325 licences exist, but MI325 inspection carries a 25% tariff and a proposed 15% revenue share had no published regulation at Q3. [AMD Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), pp. 46 and 51–53. | Final regulations, licence duration/volume, China import rules, product-level revenue, tariffs and replacement demand outside China. |
| Will the acquisition program earn more than its capital cost? | Goodwill plus acquired intangibles are $40.571 billion; pending Taalas and World Labs consideration totals about $11.1 billion before final adjustments; segment assets and acquired cash returns are unavailable. | Post-acquisition revenue, operating cash flow, segment assets, integration costs, issued-share counts and explicit return-on-invested-capital reporting. |
| What is a normalized cash tax rate? | FY2025 included an $853 million uncertain-tax-position release; TTM includes a $918 million discrete SBC tax benefit; 9M2026 continuing-operations effective rate was negative. [AMD 2025 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm), Note 17; [AMD Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Note 15. | Cash taxes by jurisdiction after discrete items, recurring FDDEI/R&D benefits, Singapore incentive terms and treatment after current incentives expire. |
| What are product-level unit economics and maintenance reinvestment? | Only client unit/ASP changes are disclosed; no accelerator/EPYC/FPGA units, gross margins, yields or segment assets are available. | Product units and ASPs, wafer/HBM/package cost and yields, customer incentives, segment assets, maintenance capex/R&D and product-level working capital. |
| What is the fully diluted valuation-date share count after warrants, equity plans and pending acquisitions? | Best current baseline is 1,665.087 million; customer warrants, 104 million equity-plan shares available and unissued acquisition consideration are excluded. [AMD Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), Notes 14 and 16. | Warrant vesting, award grants/forfeitures, final Taalas/World Labs share issuance and an updated post-closing share reconciliation. |