# AMD research stage

## Research conclusion

AMD is now a diversified, fabless compute supplier rather than primarily a PC-CPU company. Its reported trailing results show a rapid Data Center expansion: trailing-twelve-month revenue is $45.436 billion and operating income is $8.050 billion. Those figures are sourced/derived from filings, but reported net income is not normalized: it includes a $918 million discrete stock-compensation tax benefit, $896 million of investment gains, a $1.097 billion customer-warrant fair-value loss, discontinued operations, and other transaction items.

The company has several real but circumscribed competitive advantages: issued IP and licensing rights, embedded-FPGA switching costs, semi-custom console design lock-in, and time-boxed customer incentives created by the OpenAI and Meta warrants. AMD’s product performance, chiplet architecture, open software strategy, recent market-share gains and AI market growth are not moats by themselves.

The largest operating dependencies are outside AMD: leading-edge production at TSMC, back-end manufacturing through a few Asian suppliers and joint ventures, memory and packaging availability, Microsoft and independent software support, and a small number of large customers. Supplier and customer bargaining power are therefore meaningful.

Capital allocation has also changed. Alongside conventional R&D and buybacks, AMD is now using acquisitions, debt, equity investments, warrants, capacity commitments, data-center leases and partner guarantees to help build an AI infrastructure ecosystem. These commitments materially exceed recorded debt and require separate treatment in later scenarios.

No valuation, outcome or probability is assigned in this research stage.

## Security, date and evidence conventions

- **Valuation date:** November 15, 2026. This is the local date returned by PowerShell at `2026-11-15 02:02:16 -06:00`.
- **Security:** Advanced Micro Devices, Inc. common stock, $0.01 par value, ticker **AMD**, listed on the **Nasdaq Global Select Market**. AMD has one publicly traded common class; each share carries one vote. This analysis therefore applies directly to the class traded under AMD. [AMD Q3 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) and [AMD 2026 proxy, pp. 6 and 36–37](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm), retrieved 2026-11-15 02:02 CST.
- Dollar amounts are USD millions unless stated otherwise.
- **Sourced fact** means copied or aggregated directly from a cited primary source.
- **Derived** means arithmetic from disclosed inputs.
- **Judgment** means an analytical choice rather than a company-reported fact.
- The reproducible decimal-arithmetic calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261115T074401Z-3db1/workings/01-research-baseline.ps1). The script first verifies `2 + 3 = 5`, recalculates the TTM figures, directly rechecks working capital and prints every result used below.

### Core filing record

The five latest filed annual reports and latest interim report were read in full:

- [AMD, FY2025 Form 10-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm): cover; Business, pp. 3–11; Risk Factors, pp. 14–41; MD&A, pp. 47–57; financial statements and Notes 3–18, pp. 58–95; auditor report, pp. 96–98.
- [AMD, FY2024 Form 10-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-25-000012/amd-20241228.htm): Business and Risk Factors, pp. 3–39; MD&A, pp. 43–51; financial statements and notes, pp. 52–88.
- [AMD, FY2023 Form 10-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-24-000012/amd-20231230.htm): Business and Risk Factors, pp. 3–42; MD&A, pp. 45–51; financial statements and notes, pp. 54–91.
- [AMD, FY2022 Form 10-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-23-000047/amd-20221231.htm): Business and Risk Factors, pp. 3–41; MD&A, pp. 44–51; financial statements and notes, pp. 53–93.
- [AMD, FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248822000016/amd-20211225.htm): Business and Risk Factors, pp. 3–37; MD&A, pp. 38–46; financial statements and notes, pp. 48–81.
- [AMD, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm): cover; financial statements and Notes 1–15, pp. 3–24; MD&A, pp. 25–34; Legal Proceedings and Risk Factors, pp. 35–65.

All were retrieved 2026-11-15 02:02 CST.

## Baseline financial inputs

### Trailing twelve months

TTM is FY2025 plus the nine months ended September 26, 2026, less the nine months ended September 27, 2025.

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 34,639 | 35,166 | 24,369 | **45,436** |
| Net income, consolidated | 4,335 | 6,108 | 2,824 | **7,619** |
| Net income from continuing operations | 4,269 | 6,105 | 2,649 | **7,725** |
| D&A, including acquired-intangible amortization | 3,004 | 2,295 | 2,253 | **3,046** |
| Capital expenditures | 1,012 | 1,845 | 782 | **2,075** |
| Working-capital investment | 2,378 | 3,631 | 1,845 | **4,164** |
| Stock-based compensation | 1,638 | 1,513 | 1,152 | **1,999** |
| R&D | 8,091 | 7,728 | 5,761 | **10,058** |
| Operating income | 3,694 | 6,298 | 1,942 | **8,050** |
| Gross profit | 17,152 | 18,829 | 11,575 | **24,406** |

FY2025 figures are sourced facts from the FY2025 10-K, Consolidated Statements of Operations and Cash Flows, pp. 58–61. Interim figures are sourced facts from the Q3 2026 10-Q, pp. 3–8. TTM amounts are derived.

D&A includes ordinary depreciation and acquired-intangible amortization:

- FY2025: $750 + $2,254 = $3,004.
- 9M 2026: $666 + $1,629 = $2,295.
- 9M 2025: $556 + $1,697 = $2,253.
- TTM: $3,046.

Capital expenditures include continuing and discontinued operations where applicable: FY2025 $974 + $38; 9M 2026 $1,845; and 9M 2025 $752 + $30.

Working-capital investment is derived as the negative of the cash-flow-statement changes in receivables, inventory, other operating assets, payables and accrued/other liabilities:

- FY2025: `-(-121 - 2,189 - 11 + 410 - 467) = 2,378`.
- 9M 2026: `-(-2,894 - 3,543 - 2,061 + 4,483 + 384) = 3,631`.
- 9M 2025: `-(-7 - 1,579 - 259 + 998 - 998) = 1,845`.
- TTM: `2,378 + 3,631 - 1,845 = 4,164`.

The 9M 2026 increase arose primarily from $3.543 billion of inventory growth, $2.894 billion of receivables growth and $2.061 billion of prepayments/other assets, partly funded by $4.483 billion of additional payables. AMD attributes the inventory build to advanced-node Data Center ramps and the prepayments to supply agreements. [AMD Q3 2026 10-Q, MD&A, pp. 31–33](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

### Five-year history and ratios

All absolute figures are sourced facts; ratios are derived.

| Year | Revenue | Net income | Gross margin | Operating margin | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue | R&D / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 16,434 | 3,162 | 48.25% | 22.20% | 19.24% | 2.48% | 1.83% | 4.71% | 2.31% | 17.31% |
| 2022 | 23,601 | 1,320 | 44.93% | 5.36% | 5.59% | 17.69% | 1.91% | 7.82% | 4.58% | 21.21% |
| 2023 | 22,680 | 854 | 46.12% | 1.77% | 3.77% | 15.22% | 2.41% | 13.44% | 6.10% | 25.89% |
| 2024 | 25,785 | 1,641 | 49.35% | 7.37% | 6.36% | 11.88% | 2.47% | 8.14% | 5.46% | 25.04% |
| 2025 | 34,639 | 4,335 | 49.52% | 10.66% | 12.51% | 8.67% | 2.92% | 6.87% | 4.73% | 23.36% |
| TTM | 45,436 | 7,619 | 53.72% | 17.72% | 16.77% | 6.70% | 4.57% | 9.16% | 4.40% | 22.14% |

The collapse in reported operating margin after 2021 was not solely deterioration in the underlying product businesses. The 2022 Xilinx acquisition added $3.548 billion of acquired-intangible amortization in 2022, falling to $2.254 billion by 2025. SBC and transaction expenses also rose. Conversely, the recent rise in net margin overstates normalized improvement because of unusual tax benefits and investment gains.

### Current guidance

AMD’s current company guidance is approximately **$17.0 billion of Q4 2026 revenue, plus or minus 3%**, implying approximately 66% year-over-year growth at the midpoint and 27% sequential growth. It expects approximately 55% **non-GAAP** gross margin; AMD states that it cannot provide a GAAP reconciliation because the timing and amount of future adjustments are uncertain. This is a company forecast, not an analytical assumption. [AMD, “AMD Reports Third Quarter 2026 Financial Results,” Current Outlook, p. 3](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/q32026991.htm), retrieved 2026-11-15 02:02 CST.

### Segment economics

FY2025 and FY2024 figures are sourced facts from Note 4, pp. 70–72 of the FY2025 10-K. AMD combined Client and Gaming into one reportable segment beginning in 2025 and retrospectively recast the prior period.

| Segment | FY2025 revenue | FY2024 revenue | FY2025 operating income | FY2024 operating income | FY2025 margin | FY2024 margin |
|---|---:|---:|---:|---:|---:|---:|
| Data Center | 16,635 | 12,579 | 3,603 | 3,482 | 21.66% | 27.68% |
| Client and Gaming | 14,550 | 9,649 | 2,855 | 1,187 | 19.62% | 12.30% |
| Embedded | 3,454 | 3,557 | 1,243 | 1,421 | 35.99% | 39.95% |
| All Other/unallocated | — | — | (4,007) | (4,190) | n/m | n/m |
| Consolidated | 34,639 | 25,785 | 3,694 | 1,900 | 10.66% | 7.37% |

The latest interim results show a different mix:

| Segment | 9M 2026 revenue | 9M 2026 operating income | Derived margin | 9M 2025 revenue | 9M 2025 operating income |
|---|---:|---:|---:|---:|---:|
| Data Center | 21,039 | 6,584 | 31.29% | 11,255 | 1,851 |
| Client and Gaming | 11,168 | 1,730 | 15.49% | 10,610 | 2,130 |
| Embedded | 2,959 | 1,177 | 39.78% | 2,504 | 886 |
| All Other | — | (3,193) | n/m | — | (2,925) |

[AMD Q3 2026 10-Q, Note 4 and MD&A, pp. 11–12 and 28–30](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

Data Center’s margin improved sharply with scale and mix. Client revenue increased 18% in 9M 2026: units rose 21%, while ASP fell 2% because of product mix. Gaming revenue fell 26%, principally from lower semi-custom revenue. AMD does not disclose Data Center units, accelerator ASPs, product-level gross margins or product-level capital employed.

### Non-recurring and normalization items

Acquired-intangible amortization is finite-lived and acquisition-derived, but not a one-period item: $15.101 billion of acquired intangibles remained at September 2026. SBC is a recurring economic expense and is **not** added back under the owner-cash policy.

| Period | Item | Amount and line | Status for later normalization |
|---|---|---|---|
| 2021 | Acquisition-related costs | $42 operating expense | Non-recurring transaction cost |
| 2021 | THATIC licensing gain | $12 operating gain | Separate licensing economics |
| 2021 | Public-equity fair-value gain | $56 in other income | Remove from normalized operations |
| 2021 | Convertible-debt conversion loss | $7 in other expense | Financing one-off |
| 2022 | Acquired-intangible amortization | $3,548 in cost of sales/operating expense | Add through D&A bridge; do not also normalize twice |
| 2022 | Acquisition-related costs | $452 in All Other | Primarily Xilinx/Pensando transaction, inventory step-up and compensation costs |
| 2022 | THATIC licensing gain | $102 operating gain | Milestone and royalty income |
| 2022 | Equity-investment fair-value loss | $62 in other income/expense | Remove from normalized operations |
| 2023 | Acquired-intangible amortization | $2,811 | Included in D&A |
| 2023 | Acquisition-related and other costs | $258 | Candidate normalization |
| 2023 | THATIC licensing gain | $34 | Separate licensing economics |
| 2023 | Unusually low tax rate | $346 tax benefit; included $185 FDII benefit and $169 R&D credits | Not all one-off, but reported net income cannot be projected at the effective rate |
| 2024 | Acquired-intangible amortization | $2,394 | Included in D&A |
| 2024 | Acquisition-related and other costs | $186 | Candidate normalization |
| 2024 | Restructuring | $186: $113 severance/benefits and $73 asset impairment | Non-recurring plan; workforce reduced about 4% |
| 2024 | Contract-manufacturer inventory loss | $65 operating charge | Incident-specific |
| 2024 | THATIC licensing gain | $48 | Separate licensing economics |
| 2024 | Intercompany tax integration | $373 adverse tax effect | Non-operating normalization item |
| 2025 | Acquired-intangible amortization | $2,254 | Included in D&A |
| 2025 | Acquisition-related and other costs | $228 | Candidate normalization |
| 2025 | MI308 export-control inventory charge | $800 charge in Q2, partly reversed by $360 in Q4; net $440 cost of sales | Regulation-driven, non-recurring in amount but export risk continues |
| 2025 | Contract-manufacturer recovery | $67 operating credit | Recovery of the 2024 incident |
| 2025 | THATIC licensing gain | $67 | Separate licensing economics |
| 2025 | Investment gains | $341 cash-flow-statement adjustment; AMD’s non-GAAP reconciliation reports the corresponding P&L gains separately | Remove from normalized operations |
| 2025 | Release of uncertain tax positions | $853 tax benefit | Remove from normalized earnings |
| 2025 | ZT manufacturing discontinued operations | $66 net income | Exclude from continuing normalized earnings |
| TTM | Acquired-intangible amortization | **$2,186 derived**: 2,254 + 1,629 − 1,697 | Included in D&A |
| TTM | Acquisition-related and other costs | **Approximately $143 derived** from Q4 2025 $50 and Q1–Q3 2026 $26, $40 and $27 | Candidate normalization; quarterly figures are company non-GAAP reconciliation inputs |
| TTM | Legal-loss contingencies | **$33 derived**: Q4 2025 $9 + Q2 2026 $17 + Q3 2026 $7 | Remove if genuinely resolved; underlying cases are not separately described as material |
| TTM | Long-term-investment gains | **$896 derived**: FY2025 $341 + 9M 2026 $616 − 9M 2025 $61 | Remove from operating earnings |
| TTM | Customer-warrant noncash impact | $1,179 cash-flow adjustment; $1,097 change in warrant fair value in other expense | Remove fair-value remeasurement from operations; retain economic dilution/contra-revenue separately |
| TTM | Discrete SBC tax benefit | **$918** | Remove from normalized tax expense |
| TTM | Export-control charge/recovery | **$360 recovery derived**, representing the Q4 2025 reversal inside the TTM period | Do not treat as recurring income |
| TTM | Discontinued operations | **$(106) loss derived**: $66 + $3 − $175 | Exclude; continuing NI is $7,725 |

Sources: AMD FY2021–FY2025 10-Ks, MD&A and segment/income-tax notes cited above; [Q3 2026 10-Q, cash flows and Notes 3, 6, 14 and 15, pp. 6, 10–14 and 22–24](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD Q1 2026 earnings reconciliation, pp. 21–23](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000072/amdq126earningsslidesfin.htm); [Q2 reconciliation, pp. 21–23](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000121/amdq22026earningsslidesf.htm); and [Q3 reconciliation, pp. 5–6](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/q32026991.htm), all retrieved 2026-11-15 02:02 CST.

The quarterly filings do not separately disclose a reliable TTM amount for THATIC licensing gains. That missing amount prevents a complete licensing-income normalization without later disclosure.

### Owner cash flow bridge

This is the prescribed bridge using reported, not yet normalized, net income. SBC remains an expense and is not added back.

| TTM owner-cash line | Amount |
|---|---:|
| Consolidated net income | 7,619 |
| Plus D&A | 3,046 |
| Less capex | (2,075) |
| Less working-capital investment | (4,164) |
| Plus net borrowing: proceeds $4,726 less repayments $875 | 3,851 |
| **Owner cash flow before other identified reinvestment** | **8,277** |
| Less purchases of long-term/strategic investments | (1,152) |
| Less cash acquisitions, net | (173) |
| **Owner cash flow after identified other reinvestment** | **6,952** |

All figures are derived from the filing inputs. This is not normalized owner cash: the starting net income contains the one-offs above, while working-capital investment may include temporary inventory and prepayment ramp effects. Pending acquisitions and uncalled equity commitments also are not yet reflected as cash acquisition spending.

## Balance sheet, debt and shares

### Liquidity and excess assets

At September 26, 2026, AMD reported:

- Cash and equivalents: $7.404 billion.
- Short-term investments: $8.372 billion.
- Total liquid assets: **$15.776 billion**.
- Current liabilities: approximately $14.5 billion.
- No material restricted cash.

[AMD Q3 2026 10-Q, balance sheet p. 5 and Note 8 pp. 15–17](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

**Minimum operating liquidity: $9.0 billion — judgment.** This equals approximately 19.8% of TTM revenue or 2.4 months of sales. It is above AMD’s earlier cash levels because the present business has much larger receivable, inventory, prepayment and supplier commitments: $33.4 billion of unconditional operating commitments were due during the remainder of 2026 and 2027.

Thus:

- Cash and short-term investments: $15.776 billion.
- Less minimum operating liquidity judgment: $9.000 billion.
- **Excess liquid assets: $6.776 billion — derived.**

Every $1 billion change in the operating-liquidity judgment changes excess assets by $1 billion. Long-term marketable securities, private strategic investments and deferred-compensation assets are excluded from excess assets: $1.1 billion of the marketable holdings was sale-restricted through October 2028, private investments are strategic/illiquid, and deferred-compensation investments offset an obligation.

### Debt

| Maturity | Instrument | Principal |
|---|---|---:|
| 2028 | 4.319% senior notes | 625 |
| 2029 | 4.600% senior notes | 1,250 |
| 2030 | 2.375% senior notes | 750 |
| 2031 | 5.000% senior notes | 1,500 |
| 2032 | 3.924% senior notes | 500 |
| 2033 | 5.250% senior notes | 1,000 |
| 2036 | 5.500% senior notes | 1,000 |
| 2052 | 4.393% senior notes | 500 |
| **Total principal** |  | **7,125** |

Carrying debt was $7.079 billion. None was due within twelve months. AMD also had an undrawn $5.0 billion revolver expiring in 2031 and an undrawn commercial-paper program allowing up to $5.5 billion. [AMD Q3 2026 10-Q, Note 9, pp. 17–18](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

Using only the stated excess-liquid-asset judgment, debt less excess cash is $349 million. Later valuation work must count debt, excess cash and separately valued investments exactly once.

### Contractual and contingent obligations

Recorded debt materially understates AMD’s broader commercial exposure:

- Unconditional operating purchase commitments: **$48.761 billion**, including $11.218 billion in the remainder of 2026 and $22.206 billion in 2027.
- Conditional equity-investment commitments: up to **$5.1 billion** through 2028, plus a $1.0 billion public-company investment made in October 2026.
- Cloud-compute capacity commitments: **$6.175 billion**.
- Uncommenced Data Center leases expected to be assigned or subleased: **$13.3 billion**, with 10–15-year terms beginning as early as Q2 2027.
- Maximum partner lease and debt guarantees: **$8.5 billion**, including $7.7 billion of leases and $750 million of debt. No partner was in default at September 2026.
- Recognized lease payments: $2.667 billion; contracted sublease receipts: $896 million through 2036.

These are maximum or gross contractual exposures, not amounts that should simply be added to debt. Their economic cost depends on capacity placement, sublease collections, partner credit and AMD’s own use. [AMD Q3 2026 10-Q, Notes 8, 10–12, pp. 16–21](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

### Diluted shares

- Cover-page shares outstanding on October 28, 2026: **1,640.087251 million**.
- Q3 incremental dilutive employee awards: **25 million**.
- Best-supported valuation-date diluted proxy: **1,665.087251 million**, derived by adding those awards to the later cover count.
- Q3 actual weighted-average diluted shares were 1,661 million; the proxy differs because it starts with October 28 point-in-time shares.

AMD has also issued two customer warrants—one in October 2025 and one in February 2026—each for up to 160 million shares at $0.01. None had vested or become exercisable by September 26, 2026, so they are correctly excluded from the base proxy. Maximum warrant issuance is 320 million shares, or **19.22%** of the diluted proxy. The maximum contractual fully diluted count would therefore be **1,985.087251 million**, before any future employee or acquisition shares.

AMD reported a $1.2 billion warrant liability and $4.5 billion of unrecognized grant-date fair value that would reduce future qualifying customer revenue. The warrants’ weighted-average fair value had risen to $178.58 per share, although recognized liability is tied only to qualifying revenue to date. [AMD Q3 2026 10-Q, cover and Notes 13–14, pp. 22–23](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Company investigation

### Business model

AMD derives substantially all revenue from product sales, generally with 30–60-day payment terms.

- **Data Center:** EPYC server CPUs; Instinct GPUs/accelerators; DPUs and AI network interface cards; FPGAs and adaptive SoCs; and system-design capabilities. Customers include hyperscalers, model developers, OEMs, ODMs, system integrators, enterprises and distributors.
- **Client and Gaming:** Ryzen CPUs and APUs, chipsets, Radeon discrete GPUs and semi-custom console SoCs. Customers include PC OEMs, distributors, add-in-board partners and console manufacturers.
- **Embedded:** Embedded CPUs/APUs, FPGAs, adaptive SoCs and system-on-modules used in aerospace and defense, automotive, industrial, communications, healthcare, test and broadcast markets.

Most non-custom products are sold under purchase orders or framework agreements that can be revised or cancelled, often without penalty. Backlog therefore is not a dependable future-revenue measure. Distributors and AIB partners are non-exclusive, may sell competing products, and receive price protection, rotation and return rights.

Custom and semi-custom development is different: if products have no alternative use, purchase commitments may be non-cancellable and revenue may be recognized over production or development. Custom-product and development-services revenue recognized over time was 9%, 8% and 25% of total revenue in 2025, 2024 and 2023, respectively, but fell to 4% in 9M 2026 as semi-custom gaming revenue declined. [AMD FY2025 10-K, Business and Note 3, pp. 3–10 and 68–70](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm); [Q3 2026 10-Q, Note 3 p. 10](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

The few operating drivers that matter most to owner cash are:

1. Unit volumes and ASP/mix across server CPUs, AI accelerators, client CPUs and semi-custom products.
2. Gross margin after wafer, packaging, HBM/memory and systems costs.
3. R&D required to maintain CPU, GPU, networking, FPGA and software roadmaps.
4. Inventory, receivables and supplier prepayments needed to support rapid ramps.
5. Acquired-intangible amortization, transaction spending and acquisition cash/equity.
6. Customer-warrant contra-revenue and potential dilution.
7. Debt, capacity, lease, guarantee and ecosystem-funding commitments.

### Industry structure and competitors

Semiconductors combine high design cost, rapid product obsolescence, short competitive cycles and cyclical inventory corrections. AMD is fabless, so it does not bear leading-edge fab construction cost, but it also lacks control of the manufacturing process and must compete for capacity.

AMD identifies the following main rivals:

- **Server and client CPUs:** Intel, Arm-based suppliers and customers’ internally designed processors.
- **Data Center accelerators:** NVIDIA, Intel, hyperscaler custom silicon and other specialized accelerators.
- **Discrete PC graphics:** NVIDIA and Intel.
- **FPGAs/adaptive compute:** Intel/Altera, Lattice, Microchip and smaller programmable-logic suppliers.
- **Embedded processors and SoCs:** Intel, Broadcom, Marvell, Qualcomm, NVIDIA, NXP, Texas Instruments, Analog Devices and others.
- **Substitutes:** ASICs, ASSPs, custom cloud accelerators, integrated graphics, Arm CPUs and potentially RISC-V designs.

AMD is a credible x86 challenger but remains smaller than its principal rivals in several markets:

- Mercury Research data reported by HotHardware placed AMD at 33.9% of Q3 2026 overall x86 unit shipments and 35.5% of x86 server units excluding IoT; desktop share was 29.9%. These are secondary estimates, not AMD filings. [HotHardware, “AMD Claws More Server CPU Share As Intel Rallies In Desktop Market”](https://hothardware.com/news/amd-snipes-more-server-cpu-share-intel-rallies-desktop-market), retrieved 2026-11-15 02:02 CST.
- Jon Peddie Research reported 12.5 million PC add-in boards shipped in Q2 2026. Trade reporting placed NVIDIA near 90% unit share, AMD around 8%, and Intel around 2%. [Jon Peddie Research, “Q2’26 PC graphics AIB shipments increased 10%”](https://www.jonpeddie.com/news/q226-pc-graphics-aib-shipments-increased-10-from-last-quarter-to-12-million-units/), retrieved 2026-11-15 02:02 CST. The exact chart values are proprietary and therefore are best treated as outside estimates.
- The European Commission found NVIDIA at 90–100% of discrete Data Center GPU value in 2023, with AMD and Intel each at 0–5%. A later OECD synthesis described NVIDIA as holding more than 80% of AI GPU chips and AMD as its most direct GPU-design rival. These figures are older than the valuation date and definitions vary. [European Commission, M.11766, paragraphs 139–143](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32024M11766); [OECD, “Competition in artificial intelligence infrastructure,” GPU section](https://www.oecd.org/en/publications/competition-in-artificial-intelligence-infrastructure_623d1874-en/full-report/component-5.html), retrieved 2026-11-15 02:02 CST.
- In FPGAs, the Commission found AMD at 50–60% and Intel at 20–30% in 2023, but concluded AMD lacked significant market power because Intel remained a strong alternative and Lattice, Microchip, Achronix and Onsemi also constrained it. [European Commission, M.11749 AMD/ZT, paragraphs 83–92](https://ec.europa.eu/competition/mergers/cases1/202523/M_11749_10643197_1155_3.pdf), retrieved 2026-11-15 02:02 CST.

Competitor economics demonstrate the scale gap but are not directly comparable because segment definitions differ:

- NVIDIA FY2026 revenue was $215.938 billion, Data Center revenue $193.737 billion, gross margin 71.1%, and consolidated operating income $130.387 billion. [NVIDIA FY2026 Form 10-K, MD&A pp. 43–47 and Note 16 p. 78](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), retrieved 2026-11-15 02:02 CST.
- Intel’s 9M 2026 client-product group recorded $24.701 billion revenue and $7.144 billion operating income; its Data Center and AI group recorded $18.632 billion revenue and $7.055 billion operating income. Intel’s foundry and corporate allocations make consolidated comparisons inappropriate. [Intel Q3 2026 Form 10-Q, segment Note and MD&A](https://www.intc.com/filings-reports/all-sec-filings/content/0000050863-26-000191/intc-20260926.htm), retrieved 2026-11-15 02:02 CST.

### Customers and distribution

No customer represented 10% or more of AMD revenue in 2025 or 2024. One Client and Gaming customer represented 18% in 2023, consistent with console-cycle concentration. One customer represented 11% of accounts receivable at year-end 2025; another represented 24% at year-end 2024. AMD nevertheless states that a small number of customers will continue to represent a substantial share of revenue and receivables. [AMD FY2025 10-K, Risk Factors pp. 18–19; Notes 4 and 11, pp. 71 and 81](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm).

Geographic billing in 2025 was:

- United States: $11.363 billion, 32.8% of revenue.
- China/Hong Kong: $7.751 billion, 22.4%.
- Taiwan: $5.186 billion, 15.0%.
- Singapore: $4.284 billion, 12.4%.
- Other: $6.055 billion, 17.5%.

Billing geography does not necessarily identify the ultimate end customer or product use.

Customer bargaining power is high in Data Center and semi-custom markets because hyperscalers, model developers, PC OEMs and console makers buy at scale, can qualify competing processors or develop internal silicon, and often influence roadmaps. AMD’s customer warrants and ecosystem financing make this power visible: AMD is sharing substantial potential equity value and assuming infrastructure exposures to secure deployments.

### Suppliers and manufacturing

AMD depends on:

- **TSMC** for all leading-edge HPC products and substantially all CPUs and GPUs at 7nm and below.
- **GlobalFoundries** for older-node 12nm and 14nm HPC products under a capacity-and-pricing agreement through 2026.
- **TSMC, UMC and Samsung** for programmable-logic devices.
- Two Tongfu joint ventures, SPIL and KYEC for assembly, testing, marking and packaging; AMD states that the majority of ATMP services come from the Tongfu joint ventures.
- A limited supplier base for HBM and other memory, substrates, interposers, packages and certain specialized materials.

[AMD FY2025 10-K, Business pp. 9–10 and Risk Factors pp. 20–25](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm).

AMD bought $1.8 billion of ATMP services from related equity-method investees in 9M 2026 and owed them $606 million at quarter-end. It also held a $100 million loan receivable from one investee. These are industrial joint-venture relationships, not identified insider self-dealing. [AMD Q3 2026 10-Q, Note 7, pp. 14–15](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

The fabless structure lowers AMD’s direct fixed capital, but it is not an exclusive cost advantage: NVIDIA and many smaller competitors use the same manufacturing ecosystem. It also transfers bargaining power and yield risk to foundries, packaging vendors and memory suppliers.

### Unit economics and capital returns

AMD does not disclose per-accelerator, per-CPU, per-console or per-FPGA gross profit. The cleanest available unit proxies are segment operating margins and Client volume/ASP disclosures.

- Embedded’s 36.0% FY2025 and 39.8% 9M 2026 operating margins are consistent with longer-lived products and design-in retention.
- Data Center’s margin increased from 21.7% in FY2025 to 31.3% in 9M 2026 as accelerator and EPYC revenue scaled.
- Client and Gaming margin fell to 15.5% in 9M 2026 as lower-margin mix and the console cycle offset Client growth.
- Client unit shipments rose 21% in 9M 2026, but ASP fell 2%; this shows volume growth does not automatically produce price power.

AMD does not allocate assets by segment. Segment ROIC therefore cannot be established from disclosed information. At September 2026, consolidated PP&E was $3.929 billion, versus $25.470 billion of goodwill and $15.101 billion of acquired intangibles. The capital base is therefore dominated by acquisitions, even though the operating model is fabless.

Xilinx cost approximately $48.8 billion in an all-stock transaction. Its acquired businesses produced $4.612 billion of Embedded revenue and $2.247 billion of Embedded segment income during the portion of 2022 after acquisition, but acquisition amortization, SBC and shared expenses were placed in All Other. Consequently, disclosed segment profit is not a clean cash return on the acquisition price.

### Management and capital allocation

Dr. Lisa Su has been CEO since October 2014 and is Chair, President and CEO. Jean Hu has been CFO since January 2023. Mark Papermaster leads technology; Forrest Norrod leads Data Center. AMD’s operating record under Su includes expansion from $16.434 billion of 2021 revenue to $45.436 billion TTM and R&D growth from $2.845 billion to $10.058 billion TTM, although acquisitions explain part of both increases.

Capital allocation has included:

- Xilinx: approximately $48.8 billion, primarily stock, closed February 2022.
- Pensando: approximately $1.7 billion recorded purchase consideration, cash, closed May 2022.
- ZT Systems: $4.4 billion purchase consideration in March 2025; AMD sold the manufacturing business to Sanmina, retaining design IP and employees.
- Pending Taalas acquisition: approximately $2.9 billion cash and stock, including up to $1.4 billion contingent consideration.
- Pending World Labs acquisition: approximately $8.2 billion, all stock.
- Equity-investment commitments of up to $5.1 billion through 2028.
- Share repurchases of approximately $8.85 billion from 2021 through 9M 2026, derived from the annual and interim filings.
- No common dividend and no near-term intention to begin one.
- Debt principal increased to $7.125 billion after $4.75 billion of August 2026 issuance.

[AMD FY2022 and FY2025 10-Ks, acquisition and capital-resource notes](https://ir.amd.com/financial-information/sec-filings/content/0000002488-23-000047/amd-20221231.htm); [AMD Q3 2026 10-Q, Notes 5 and 9–11, pp. 12–21](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

The operating record supports management’s product-execution credibility. The capital-allocation record is harder to judge: AMD has not disclosed enough product-level cash flow or acquisition returns to establish whether the large acquired and ecosystem capital base earns an adequate return. The recent strategy also uses substantially more debt, stock, contingent consideration and off-balance-sheet commercial support than AMD’s earlier model.

### Governance and ownership

- One common class; one vote per share.
- Vanguard: 142.443 million shares, 8.8%.
- BlackRock: 124.945 million, 7.7%.
- Lisa Su: 4.306 million, less than 1%.
- All directors and executive officers: approximately 8.108 million, less than 1%.
- Su combines Chair and CEO; Nora Denzel is lead independent director.
- All directors other than Su were classified as independent.
- AMD reported no related-person transaction requiring SEC disclosure for 2025.
- CEO 2025 total compensation was $55.162 million versus $161,780 for the median employee, a 341:1 ratio. Approximately 96% of target direct compensation was at risk and 89% was equity-based; CEO stock-ownership guidelines require six times salary.
- Ernst & Young issued unqualified opinions on the financial statements and internal control. Inventory valuation was a critical audit matter; no material weakness was reported. 2025 audit fees were $11.363 million and total auditor fees $11.797 million.

[AMD 2026 proxy, pp. 19–20, 36–37, 45, 62–63, 82–83 and 89–93](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm), retrieved 2026-11-15 02:02 CST.

### Litigation and regulation

AMD reported no material legal proceeding during Q3 2026 and believes ordinary-course matters are not reasonably likely to have a material aggregate effect, based on current knowledge. The company nevertheless recorded $33 million of identified legal-loss contingencies during the TTM period. [AMD Q3 2026 10-Q, Note 11 and Part II Item 1, pp. 20 and 35](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

The most immediate regulation is U.S. export control:

- April 2025 restrictions caused an $800 million MI308 inventory and related charge.
- AMD later received some licenses, began shipments and reversed $360 million in Q4 2025.
- The restrictions also affect certain EPYC “Venice” and Versal products.
- U.S. officials expressed an expectation that the government would receive a share of licensed China revenue, but AMD stated that no implementing regulation had been published at the relevant filing date.
- BIS announced in January 2026 that exports of certain advanced chips, including AMD MI325X-class products, would be reviewed case by case subject to supply, security-testing and customer-screening conditions. [U.S. Department of Commerce, BIS, “Department Revises License Review Policy for Semiconductors Exported to China,” January 13, 2026](https://media.bis.gov/sites/default/files/documents/DoC%20Revises%20License%20Review%20Policy%20for%20Semiconductors%20Exports.pdf), retrieved 2026-11-15 02:02 CST.

Other applicable exposures include EAR/ITAR controls on FPGAs and technical data, sanctions and entity-list restrictions, tariffs, environmental and conflict-minerals rules, privacy/cybersecurity requirements, product-safety and defect liability, responsible-AI rules, OECD Pillar Two minimum tax rules and regulatory approvals for pending acquisitions.

### Outside practitioner and trade evidence

These sources were used only to identify issues; none determines assumptions or probabilities.

- FPGA practitioners report that AMD/Xilinx tools are cumbersome and support can be difficult, but the same discussions describe projects being tied to vendor-specific toolchains and IP. See Reddit, [“Installation of AMD Vivado sucks”](https://www.reddit.com/r/FPGA/comments/1ecmj74/installation_of_amd_vivado_sucks/), [“Biggest pet peeve of FPGA toolchains”](https://www.reddit.com/r/FPGA/comments/1xcqika/biggest_pet_peeve_of_fpga_toolchains/) and [“Is Vitis Unified 2024.2 supposed to be a complete mess?”](https://www.reddit.com/r/FPGA/comments/1nzp7uu/is_vitis_unified_20242_supposed_to_be_a_complete/), retrieved 2026-11-15 02:02 CST. These are unverified anecdotes, but they identify tooling quality and redesign windows as the relevant erosion channel.
- Primary historical evidence supports the mechanism: Altera told investors that proprietary PLD architectures make switching after design and prototyping “very high” cost and that customers rarely switch for a particular design. [Altera FY2008 Form 10-K, Business, pp. 6–7](https://www.sec.gov/Archives/edgar/data/768251/000119312509037481/d10k.htm), retrieved 2026-11-15 02:02 CST.
- Current regulatory evidence tempers the moat: the European Commission’s 2025 market investigation found credible FPGA alternatives and concluded AMD lacked significant market power despite its leading share.

## Competitive-advantage assessment

### Protected IP

AMD reported approximately 12,600 issued patents and 6,300 pending applications worldwide at FY2025 year-end, alongside trade secrets, copyrights, mask-work rights and third-party licenses. No single patent was considered material. The portfolio protects particular architectures, interconnects, packaging, adaptive compute and software techniques, but competitors can challenge, design around or independently develop alternatives. [AMD FY2025 10-K, Intellectual Property and Licensing, pp. 10–11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm).

AMD and Intel’s 2009 patent cross-license gives each party rights under the other’s covered patents and continues until the last licensed patent expires, unless terminated earlier for defined breach or bankruptcy events. It is a scarce legal position supporting AMD’s ability to sell x86-compatible products. It does not stop Intel from competing and will erode as licensed patents expire or the software market shifts to other architectures. [AMD–Intel Patent Cross-License Agreement, §§4.1 and 5.1–5.2](https://ir.amd.com/financial-information/sec-filings/content/0001193125-09-236705/dex102.htm), retrieved 2026-11-15 02:02 CST.

### Embedded switching costs

The defensible benefit is retained product demand and some pricing resilience after a customer has designed an FPGA or adaptive SoC into a system. The barrier is the redesign, recoding, validation, certification, retraining and production delay involved in changing proprietary FPGA architectures and tools. It applies to the particular won design, not to the next open design competition.

The end condition is product redesign, platform refresh, AMD device end-of-life, a sufficiently attractive competing solution, or substitution by ASIC/ASSP/CPU/GPU. The European Commission’s finding that Intel and multiple smaller FPGA vendors remain credible alternatives is direct evidence against broad market power.

### Semi-custom design lock-in

Once an AMD semi-custom SoC is designed into a console platform, the customer cannot practically switch processors during the generation without a system redesign, software changes and recertification. This protects the won program’s demand, not the next console generation. It also makes AMD dependent on the end product’s success and gives the console customer substantial initial bargaining power.

### Customer-warrant incentives

The OpenAI and Meta arrangements create a current contractual barrier: customers lose access to extremely low-strike AMD shares if they do not satisfy defined purchase, technical and commercial milestones. The benefit to AMD is prospective accelerator volume and deployment scale, not demonstrated price power.

The advantage is time-boxed to the warrants’ five-year terms—approximately October 2030 and February 2031—or earlier failure, forfeiture, milestone completion or contract termination. It also comes at a potentially large shareholder and revenue cost: up to 320 million shares and $4.5 billion of unrecognized grant-date fair value.

### Items rejected as moats

- Chiplet designs, performance-per-watt and product cadence are product merits unless protected by specific IP or process evidence rivals cannot reproduce.
- ROCm’s openness improves compatibility and customer choice but is not a network effect rivals cannot join. AMD itself warns that NVIDIA uses a proprietary software ecosystem and market position to influence customers.
- TSMC access is not cornered: rivals can use TSMC, and TSMC retains bargaining power.
- AMD’s market share, growth, backlog, customer logos, margins and installed base are results rather than causal barriers.
- The AI addressable market is an opportunity that attracts entry and custom silicon.
- Management quality and R&D spending are capabilities; they become a moat only when linked to protected know-how, data or learning results rivals have not matched.
- Liquidity and breadth are cushions and diversification, not barriers.
- AMD has not disclosed evidence of a persistent brand price premium or an exclusive distribution channel.

## Required closing tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 34,639 sourced | 35,166 sourced | 24,369 sourced | **45,436 derived** |
| Net income | 4,335 sourced | 6,108 sourced | 2,824 sourced | **7,619 derived** |
| D&A | 3,004 derived from filing lines | 2,295 derived | 2,253 derived | **3,046 derived** |
| Capex | 1,012 derived from continuing/discontinued cash flows | 1,845 sourced | 782 derived | **2,075 derived** |
| Working-capital investment | 2,378 derived | 3,631 derived | 1,845 derived | **4,164 derived** |
| Stock-based compensation | 1,638 sourced | 1,513 sourced | 1,152 sourced | **1,999 derived** |
| R&D | 8,091 sourced | 7,728 sourced | 5,761 sourced | **10,058 derived** |
| Operating income | 3,694 sourced | 6,298 sourced | 1,942 sourced | **8,050 derived** |

Sources: [AMD FY2025 10-K, pp. 58–61](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) and [AMD Q3 2026 10-Q, pp. 3–8](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved 2026-11-15 02:02 CST.

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Data Center | 16,635 | 12,579 | 3,603 | 3,482 |
| Client and Gaming | 14,550 | 9,649 | 2,855 | 1,187 |
| Embedded | 3,454 | 3,557 | 1,243 | 1,421 |
| All Other/unallocated | — | — | (4,007) | (4,190) |
| Consolidated | **34,639** | **25,785** | **3,694** | **1,900** |

Source: [AMD FY2025 10-K, Note 4, pp. 70–72](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm), retrieved 2026-11-15 02:02 CST.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Issued patent and trade-secret portfolio | Whole company | Protected IP | Protects differentiated implementations and can support higher price or retained demand | Approximately 12,600 issued patents plus current trade secrets and enforceable contracts; rivals must license, invalidate or design around protected implementations | Patent expiry/invalidation, successful design-around, leakage, independent invention or technology substitution | **Structural**, through a rolling portfolio; individual rights are time-limited |
| AMD–Intel patent cross-license | Data Center and Client and Gaming | Protected IP | Preserves AMD’s legally supported access to x86-compatible product markets and their installed software demand | Reciprocal 2009 agreement covering the parties’ defined patent rights; few firms possess an equivalent position | Last licensed patent expiry, earlier termination for defined breach/bankruptcy, or erosion of x86 demand by Arm/RISC-V | **Time-boxed** |
| FPGA/adaptive-compute design-in | Embedded | Switching costs and lock-in | Retained demand and some price resilience during the life of a won design | Proprietary architecture, tools and IP; redesign, recoding, validation, certification and customer retraining after prototype | Customer platform redesign, next design competition, product EOL, ASIC/ASSP substitution or an alternative compelling enough to bear switching cost | **Structural** across a rolling installed portfolio; each individual design is time-boxed |
| Semi-custom console design win | Client and Gaming | Switching costs and lock-in | Captive SoC demand and development revenue during a console generation | Customer-specific hardware/software co-development, requalification and system-redesign cost; certain orders lack alternative use | Next console generation, contract expiry, platform failure or product EOL | **Time-boxed** |
| OpenAI and Meta purchase-milestone warrants | Data Center | Switching costs and lock-in | Prospective accelerator volume, deployment scale and retained purchasing | Contractual forfeiture of economically valuable $0.01 warrants if purchase, market, technical and commercial conditions are not met | Approximately October 2030/February 2031 expiry, forfeiture, completion of milestones or termination | **Time-boxed** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| CPU/GPU performance, energy efficiency and chiplet architecture | Product merit; rivals can improve or imitate unless a specific patent or process barrier is identified | Segment revenue, pricing and execution assumptions |
| MI450/Helios, future EPYC roadmaps, Taalas and World Labs | Contingent or unproven | Outcome-specific adoption, integration and execution |
| AI accelerator market size and demand growth | Market opportunity that attracts NVIDIA, custom silicon and new entrants | Market-size and demand assumptions |
| ROCm open-source ecosystem | Open standards can be joined by rivals; no exclusive user network demonstrated | Software adoption and execution risk |
| NVIDIA or Intel execution problems | Rival weakness/head start | Competitive outcome assumptions, not terminal return |
| TSMC access and lower foundry capital intensity | Support rivals can obtain; TSMC retains supplier power | Cost structure, supply and geopolitical risk |
| Customer announcements and non-binding backlog | Backlog can be revised or cancelled; logos do not establish captive revenue | Evidence for near-term demand only |
| Revenue growth, market share, installed base and segment margin | Results mistaken for causes | Evidence to test the actual mechanisms above |
| Broad CPU/GPU/FPGA/networking portfolio | Cushion/diversification unless customers face a demonstrated switching or bundling barrier | Revenue mix, cross-selling and resilience |
| Lisa Su, engineering talent, culture and R&D spending | Capability claim; strong record but no stand-alone barrier | Execution quality and governance |
| Cash balance and undrawn credit | Cushion, not a competitive barrier | Funding and downside resilience |
| Government incentives, strategic partners and capital markets | Support competitors can also obtain | Funding and policy risk |
| AMD brand | No measured price premium or customer preference disclosed | Nowhere unless later evidence establishes one |
| Early AI-PC or accelerator launches | Head start/product merit | Product-cycle timing and outcome assumptions |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What units, ASPs and gross margins underlie the Data Center acceleration? | Data Center revenue reached $21.039 billion in 9M 2026, but AMD discloses neither accelerator/CPU revenue split nor units, ASPs or gross margin. [Q3 2026 10-Q, Note 4 and MD&A](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) | Product-level revenue, volume, ASP, gross-margin or cost disclosure; customer deployment records |
| How much of the OpenAI and Meta warrants will vest, and what customer revenue is tied to them? | Up to 320 million shares; no shares vested at September 2026; $4.5 billion unrecognized grant-date value will reduce future qualifying revenue. [Q3 2026 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) | Future warrant-note disclosures of qualifying revenue, vested tranches, exercisable shares and milestone progress |
| Will infrastructure support become a profitable channel or an off-balance-sheet funding burden? | AMD has $6.175 billion compute commitments, $13.3 billion uncommenced leases and $8.5 billion maximum guarantees. No partner was in default at quarter-end. [Q3 2026 10-Q, Notes 8–12](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) | Partner identities and credit, completed assignments/subleases, capacity utilization, margins, defaults and cash payments |
| Is the working-capital build temporary or a permanent feature of accelerator scale? | TTM working-capital investment is $4.164 billion; 9M inventory, receivables and prepayments rose $3.543 billion, $2.894 billion and $2.061 billion. | Inventory turns, cancellations, sell-through, receivable aging and prepayment conversion in subsequent filings |
| Can supply scale without sacrificing margin or delivery reliability? | AMD depends on TSMC for leading-edge products, a few ATMP suppliers and limited memory/packaging sources; unconditional purchase commitments are $48.761 billion. | Yield, capacity, HBM/packaging availability, supplier pricing and product-ramp disclosures |
| Do Taalas and World Labs generate economics commensurate with their approximately $11.1 billion announced consideration? | Transactions were pending at September 2026; AMD disclosed strategic rationale but no target revenue or cash flow. [Q3 2026 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) | Closing terms, purchase-price allocation, acquired revenue/cash flow, retention costs and integration milestones |
| Is ROCm reducing customer switching cost versus CUDA across production workloads? | AMD reports broader framework/library support, while its own risk disclosure says NVIDIA leverages a proprietary software ecosystem and market position. [FY2025 10-K, Risk Factors pp. 16–18](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) | Independent workload coverage, developer usage, migration cost, production uptime and repeat-deployment data |
| How durable is FPGA lock-in at redesign dates? | Historical primary evidence supports high switching cost after prototype, but the 2025 Commission investigation found credible Intel and smaller-vendor alternatives. | Design-win renewal rates, tool migration data, customer qualification cycles and revenue retention at platform refresh |
| How will export restrictions affect China revenue and product economics? | China/Hong Kong was 22.4% of 2025 billing; MI308 restrictions caused an $800 million charge followed by a $360 million reversal after licenses. | Published rules, license decisions, government revenue-sharing terms and China product/customer disclosure |
| Can x86 retain its software and installed-base position against Arm and internal silicon? | AMD and Intel remain the dominant x86 vendors, but AMD identifies Arm and customer-designed processors as growing substitutes and depends on Microsoft/ISV support. | Server and client architecture shipment data, software certification, workload migrations and hyperscaler deployment mix |

**Research-stage finding:** AMD has demonstrated operating scale and product competitiveness, but the later analysis must separate that achievement from temporary tax and fair-value effects, substantial working-capital investment, customer-funded dilution, and a rapidly expanding set of acquisition and infrastructure commitments.