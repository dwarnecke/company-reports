# Micron Technology refutation

**Corrected probability-weighted fair value is $729.27 per diluted share**, up **$0.79** from the model’s $728.48. I rebuilt all six valuations from the drivers and reproduced their original values to the cent. Three corrections changed the result. The discount rate, diluted share count, outcome definitions and probabilities remain as modeled.

## Independent findings and corrections

I completed the independent challenge before opening analyst forecasts. The valuation and retrieval date is **December 4, 2026**. Micron’s filing list and investor calendar showed no newer financial statements available at the cutoff. The next earnings release was scheduled for December 17. The Treasury page still showed December 3 as the latest published ten-year par yield, **5.08%**. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**. The exact sum is **`r = 0.0970`**. [Micron SEC filings](https://micron.gcs-web.com/sec-filings), [Micron Q1 earnings-date announcement](https://investors.micron.com/news/press-release/2026/Micron-Technology-to-Report-Fiscal-First-Quarter-Results-on-December-17-2026/default.aspx), [U.S. Treasury December 2026 par yield table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?os=vbkn42...&page=2), [Damodaran Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

1. **F1 — Use the filed fixed-asset breakdown for depreciation.** The model began with an estimated $15bn of uncommissioned plant and applied depreciation to a PP&E balance net of capex payables. Note 7 gives $11.424bn of construction in progress, $6.120bn of equipment not yet in service, and $0.420bn of land. Subtracting those amounts from $63.310bn of accounting PP&E gives **$45.346bn of opening productive PP&E**, versus the model’s implied $39.692bn. The correction keeps $8.618bn of capex payables netted in invested capital and uses the accounting asset base for depreciation. I retained the existing depreciation and commissioning rates because the filing does not give a future commissioning schedule. [Micron FY2026 Form 10-K, Notes 7 and 8](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
2. **F2 — Move the booked Singapore top-up tax to P2.** Micron reported $9.030bn of Singapore qualified domestic minimum top-up tax and $9.820bn of total noncurrent income taxes payable. Singapore’s published payment deadlines are 16 or 19 months after year-end, depending on transition status. Both dates fall in **P2** for the September 3, 2026 year-end. The model had put $2bn in the opening stub and $3.5bn in P1. I removed those estimated payments, put $9.030bn in P2 and left the remaining $0.790bn in P3. The P3 date remains an estimate. The filing does not identify when Micron will actually pay within the applicable window. Forward normalized tax rates are unchanged. [Micron FY2026 Form 10-K, Note 18](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [IRAS e-Tax Guide, section 10 payment deadlines](https://www.iras.gov.sg/docs/default-source/e-tax/e-tax-guide-mtt-and-dtt.pdf#page=25).
3. **F3 — Include the restricted Netlist shares acquired in October.** The opening bridge recorded the $1m purchase outflow and omitted the acquired investment. Netlist disclosed acquisition-date fair value of **$40.2m**, comprising the $1m price and $39.2m excess fair value, with restrictions released in installments over five years. Applying the model’s existing 50% haircut adds **$20.1m** to excess assets. The source also verifies the already-modeled $30m quarterly license payments. [Netlist September 2026 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1282631/000110465926125311/R17.htm).

The corrected opening excess-asset figure is **$93.139bn**. Filed invested capital remains **$87.699bn** and the borrowing share remains **5.905427%**. The **1,148.748958m** diluted share count remains provisional. The October 2 10-K cover gives 1,131.423m outstanding shares, and the proxy’s October 30 ownership table gives 1,132.749m. The same proxy’s November 18 voting section gives 1,280.934m. The latter sits near September’s gross issued count, which included treasury stock. I found no filed transaction that explained the difference. The higher count therefore remains a sensitivity. The $5.12bn foreign-cash exclusion also remains a conservative assumption. The filing establishes where the funds are held and does not quantify how much is distributable. [Micron FY2026 Form 10-K, cover, balance sheet, Liquidity and Notes 14 and 19](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [Micron FY2026 proxy, Stock Ownership and Annual Meeting Information](https://www.sec.gov/Archives/edgar/data/723125/000072312526000034/mu-20261124.htm).

### What held up

**Outcomes and probabilities.** The cases still separate recurring co-design, substitution away from purchased memory, Micron-specific qualification loss, prolonged loss of Micron’s Taiwan output, and formal distress. An ordinary AI spending pause or an earlier supply cycle can occur inside several of those paths. I found evidence for those risks and insufficient evidence for a separate operating regime or a revised probability. A disruption across Taiwan could also impair customers and suppliers. The geographic concentration establishes Micron’s exposure in E, but public disclosures do not quantify the additional worldwide memory-demand impact for that conditional case. [Micron FY2026 Form 10-K, Items 1 and 1A and Note 22](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [TSMC 2025 annual report, manufacturing footprint](https://investor.tsmc.com/static/annualReports/2025/english/index.html), [Cerebras Form S-1, inference architecture](https://www.sec.gov/Archives/edgar/data/2021728/000162828026025762/cerebras-sx1april2026.htm).

**Moats and returns.** Current fabrication scale and node and yield learning are the basis for the small premiums in A, C and E. The independent build gives DRAM about **81%, 70% and 76%** of those cases’ terminal-period revenue, respectively. B’s distinct premium requires recurring custom attachment and qualification. HBM is about **53%** of B’s final-period revenue. Peer qualification and CXMT’s ramp are evidence against giving that barrier to the other cases. The current contract cohort provides bounded protection and runs off well before the terminal period. D uses `R = r` while retaining a profitable operating margin. Damodaran’s **20.53%** ten-year industry ROIC covers a broader semiconductor sample and serves as an upper check. It does not establish Micron’s incremental return. I found no primary evidence that required removing an incumbent capability in a case that explicitly retains it. [Micron FY2026 Form 10-K, manufacturing, products and Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [CXMT G5 mass production](https://www.cxmt.com/en/news/info_22.html), [Samsung HBM4E sample shipments](https://news.samsung.com/global/samsung-electronics-begins-shipment-of-industry-first-hbm4e-samples), [Damodaran January 2026 sector ROIC, Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html).

**Revenue, costs and financing.** I rebuilt segment revenue from shipped capacity, attachment, product mix and price, then recalculated costs from the product and factory drivers. P1 revenue of **$270.71bn** is 24.8% above four times the latest $54.229bn quarter and 10.0% above four times $61.5bn guided revenue. The guided quarter belongs principally in opening cash. P1 uses the four subsequent fiscal quarters. The build assumes higher sold bits as the year progresses, with easing NAND offsetting some gains. P5 and P10 are within **14.2%** of the research sizes in every case. The modeled P4 reset is materially deeper than the FY2022–23 sales decline. That stress is applied from an exceptionally high price starting point. The evidence establishes the severity risk and leaves the precise date and size unverified. Neither a price-floor guarantee on all output nor a mandatory return to the old annual margins is supported. [Micron FY2026 Q4 release, financial results and FY2027 Q1 guidance](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/), [Micron FY2023 Form 10-K, results and underutilization](https://www.sec.gov/Archives/edgar/data/723125/000072312523000054/mu-20230831.htm), [Micron FY2026 Form 10-K, Note 16 contract terms](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The separate engine used each year’s opening debt, retained SBC as an expense, kept shares constant, and discounted negative owner cash flows. It reconciled assets to debt, deposits and equity in all **90** annual operating rows, and checked the change in invested capital against reinvestment. I reran all pre-fade cases with the applicable P7 or P10 ratios. At the terminal boundary, the stipulated `g / R` rule requires more net investment than the final explicit year in A, C and E. I retained that increase and did not replace the formula with a return calculated from historical book capital. F’s property realizations and senior claims remain conditional estimates. Its **−$7.60 unfloored value per share** still floors to zero. [Independent rebuild and reconciliation script](/C:/Users/Dylan/projects/company-reports/MU/MU-20261204T205444Z-5df0/workings/03-refute-independent.ps1), [Corrected detailed annual schedule](/C:/Users/Dylan/projects/company-reports/MU/MU-20261204T205444Z-5df0/workings/03-refute-annual.csv).

## Outside views and consensus basis

- **Primary filings and issuer disclosures** outrank analyst models for reported facts. In Micron’s December 1 UBS discussion, management described five-year agreements with several pricing structures, including volume-only contracts. It said the pricing floors on the applicable contracts provide margins above prior peaks and that the return to shareholders could start December 9. The discussion strengthens the case for modeling protected and exposed business separately. It gives no usable contracted volume-by-price schedule for extending the floor to the entire book. Management also expected more first-quarter free cash than in Q4, which suggests the opening cash bridge may be conservative. That statement gives no actual quarter-end cash balance or quantified working-capital bridge. [Micron investor relations, December 1 event](https://investors.micron.com/overview/), [December 1 UBS conference transcript, cash and customer agreements](https://stockanalysis.com/stocks/mu/transcripts/801563-30th-annual-ubs-global-technology-and-ai-conference/), [Micron FY2026 Form 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- **Morningstar’s published analyst model** was the most transparent outside valuation reviewed. Its October 1 report carries a **July 6** FCFF appendix with **9.6% WACC**, **9.7% cost of equity**, perpetuity in **year 11**, and **1,129m projected diluted shares**. Its appendix uses $10.307bn of cash and $14.577bn of debt. Our December 4 run values owner cash flow at 9.70%, has 10- or 20-year forecasts, and uses 1,148.749m shares and the updated excess-asset bridge. Morningstar models higher near-term fiscal EBIT margins and a sharp downturn rooted in supply. Its revenue goes from **$405.71bn in FY2028 to $214.24bn in FY2029 and $148.88bn in FY2030**. A reaches its **$89.25bn** trough in the year ending December 2030, about a quarter later than Morningstar’s FY2030 close. The outside model already has the supply-cycle possibility in research. It gives another depth and timing judgment. The appendix’s $890.341bn equity divided by 1.129bn shares gives **$788.61**, while the appendix and cover print **$700**. The unreconciled numerator and price, older balance-sheet date, and FCFF basis prevent a defensible conversion of the stated $700 to this run’s value. [Morningstar Equity Analyst Report, Financials, Key Valuation Drivers and DCF appendix](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/206117.pdf?_t=1790827221#page=15).
- **Data aggregators** provide analyst estimates with thinner coverage and less accounting detail. MarketScreener exposes quarterly net income and sales through FY2028 and annual estimates through FY2029. Tenet’s December 3 FY2027 and FY2028 estimates use different panels and fiscal aggregates. I used MarketScreener consistently for the calendar bridge. Publisher summaries without a disclosed methodology received less weight. FinKut, for example, listed December 23 as the Q1 release date, which Micron’s announcement contradicts. [MarketScreener financial calendar, quarterly and annual estimates](https://www.marketscreener.com/quote/stock/MICRON-TECHNOLOGY-INC-13639/calendar/), [Tenet December 3 consensus, annual table and panel notes](https://tenetinvesting.com/stock/MU/analyst), [FinKut estimate snapshot](https://finkut.com/analyst/MU/), [Micron December 17 announcement](https://investors.micron.com/news/press-release/2026/Micron-Technology-to-Report-Fiscal-First-Quarter-Results-on-December-17-2026/default.aspx).

**Consensus calendar bridge.** P1 sums reported consensus estimates for FY2027 Q2–Q4 and FY2028 Q1. P2 sums FY2028 Q2–Q4 and uses one-quarter of FY2029 annual consensus for the unavailable FY2029 Q1. That makes P2 partly imputed. Both periods approximate the December 4 endpoints using fiscal-quarter boundaries. I divided the provider’s dollar net income by **1.148748958bn shares** to put all EPS on a common denominator. The weighted model uses the original outcome weights. F contributes no operating forecast because it is valued on recovery. [MarketScreener financial calendar, Net sales and Net income rows](https://www.marketscreener.com/quote/stock/MICRON-TECHNOLOGY-INC-13639/calendar/), [Consensus bridge script](/C:/Users/Dylan/projects/company-reports/MU/MU-20261204T205444Z-5df0/workings/03-refute-consensus.ps1).

Against A, consensus is higher by **$20.79bn of P1 revenue and $24.16bn of net income**. Its P2 comparison is higher by **$12.38bn and $7.83bn**, respectively. Scale is the revenue gap times A’s normalized net margin. The provider does not disclose forecast excess-cash interest or the other adjustments needed to bridge its net income to the model’s basis. Those basis amounts therefore cannot be separated from the margin residual. EPS harmonization does not change dollar net income. No outside estimate or value was used in the DCF.

## Revised schedules

Each entry is **D&A / owner cash flow** in USD billions, in annual period order starting at P1. Revenue schedules are unchanged. The corrected annual file also reprints each affected income statement, financing roll and operating balance sheet. [Corrected annual schedules](/C:/Users/Dylan/projects/company-reports/MU/MU-20261204T205444Z-5df0/workings/03-refute-annual.csv).

| ID | P1–P10 | P11–P20 |
|---|---|---|
| A | 14.1/127.6, 20.4/148.0, 25.9/92.3, 29.5/−1.6, 31.7/18.3, 33.1/36.6, 34.4/44.2, 35.8/48.2, 37.5/54.4, 39.4/60.4 | 41.5/64.4, 43.9/68.6, 46.6/50.5, 49.5/47.7, 52.7/70.4, 55.9/75.1, 59.4/76.3, 62.9/77.8, 66.5/80.8, 70.0/83.2 |
| B | 14.1/127.6, 20.5/151.0, 26.3/97.4, 30.5/1.2, 33.6/28.6, 35.9/52.2, 38.0/64.6, 40.3/72.5, 43.0/80.8, 46.2/88.2 | 49.7/95.0, 53.6/101.8, 57.7/78.1, 62.2/74.3, 66.9/104.7, 71.8/111.5, 77.0/113.3, 82.3/115.6, 87.8/118.6, 93.3/120.8 |
| C | 14.1/127.6, 20.3/149.0, 25.3/77.2, 28.1/−10.4, 29.3/5.7, 29.6/16.6, 29.8/20.3, 30.0/23.2, 30.4/24.5, 30.9/25.1 | — |
| D | 14.1/127.6, 20.1/135.1, 25.1/69.4, 28.2/−15.9, 29.6/1.6, 30.0/11.4, 30.3/14.1, 30.7/15.2, 31.3/17.4, 32.1/19.8 | 33.0/21.6, 34.2/23.6, 35.3/13.3, 36.3/12.9, 37.6/23.6, 39.2/24.6, 41.0/24.5, 42.9/23.6, 45.0/24.0, 47.0/24.1 |
| E | 14.1/127.6, 20.4/148.0, 26.4/36.3, 31.8/−44.1, 35.5/−23.0, 37.7/−6.9, 39.3/3.0, 40.5/11.1, 41.6/18.6, 42.5/24.3 | 43.4/28.2, 44.3/33.1, 44.9/22.3, 45.4/21.0, 46.1/36.4, 47.0/39.3, 48.2/39.7, 49.5/40.2, 50.9/41.2, 52.4/41.9 |

For the common P1, the rebuilt owner flow is approximately **$181.030bn net income + $14.094bn D&A − $58.000bn capex − $12.886bn working-capital use + $3.354bn net borrowing = $127.591bn** using unrounded inputs. The corrected terminal and valuation schedules use annual end-of-period discounting and **$93.139bn** of excess assets for A–E. [Terminal schedule with unrounded inputs](/C:/Users/Dylan/projects/company-reports/MU/MU-20261204T205444Z-5df0/workings/03-refute-terminal.csv).

| ID | Terminal NOPAT | `R` | Terminal investment | Terminal owner cash flow | Terminal value | PV explicit owner cash flow | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 111.185 | 12.00% | 32.429 | 79.383 | 1,280.373 | 600.514 | 201.004 |
| B | 164.438 | 14.00% | 41.109 | 124.018 | 2,000.290 | 750.614 | 314.022 |
| C | 31.178 | 11.00% | 9.920 | 21.331 | 344.042 | 346.814 | 136.315 |
| D | 40.541 | 9.70% | 14.628 | 25.765 | 415.566 | 359.736 | 65.239 |
| E | 56.978 | 11.00% | 18.129 | 38.968 | 628.508 | 323.472 | 98.669 |

The final run reproduced each corrected outcome to the cent. Probabilities sum to **1.000000000**, and the weighted sum from the printed values is **729.2689**, which rounds to **$729.27**. The final JSON passed the parse, field-count and table-match checks.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The filed productive, idle and land balances supersede the model’s estimated opening depreciation base. [Micron 10-K, Notes 7–8](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) | Confirmed, applied | +$0.24 |
| F2 | Assumption | The statutory payment window places the $9.03bn Singapore top-up tax in P2, with exact remittance timing undisclosed. [Micron 10-K, Note 18](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [IRAS payment deadlines](https://www.iras.gov.sg/docs/default-source/e-tax/e-tax-guide-mtt-and-dtt.pdf#page=25) | Partly confirmed, applied | +$0.53 |
| F3 | Calculation error | The opening bridge deducted the Netlist purchase cash and omitted the acquired restricted investment. [Netlist 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1282631/000110465926125311/R17.htm) | Confirmed, applied | +$0.02 |
| F4 | Assumption | A newer official ten-year par yield was unavailable at the cutoff, so the dated Treasury and premium inputs still give 9.70%. [Treasury par yields](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?os=vbkn42...&page=2), [Damodaran December premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) | Rejected | — |
| F5 | Assumption | The November voting count cannot replace the October ownership-based denominator without a reconciliation of outstanding and treasury shares. [Micron proxy, Stock Ownership and Annual Meeting Information](https://www.sec.gov/Archives/edgar/data/723125/000072312526000034/mu-20261124.htm), [Micron 10-K, cover and Note 19](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) | Rejected | — |
| F6 | Assumption | Current agreements and peer entry do not warrant applying B’s recurring co-design premium outside B or removing the manufacturing barrier from the cases that retain it. [Micron 10-K, Item 1 and Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [Samsung HBM4E](https://news.samsung.com/global/samsung-electronics-begins-shipment-of-industry-first-hbm4e-samples) | Rejected | — |
| F7 | Assumption | The evidence supports testing an earlier AI or memory-cycle pause within the existing outcomes and does not establish a separate durable demand-collapse regime. [Micron Q4 prepared remarks, capacity and demand](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf), [Cerebras Form S-1, inference architecture](https://www.sec.gov/Archives/edgar/data/2021728/000162828026025762/cerebras-sx1april2026.htm) | Rejected | — |
| F8 | Assumption | The foreign custody disclosure does not quantify distributable cash closely enough to release the $5.12bn reserve. [Micron 10-K, Liquidity and Note 18](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) | Rejected | — |
| F9 | Calculation error | The independently rebuilt fade cases, present values and `g / R` terminal investment showed no remaining formula error. [Independent rebuild](/C:/Users/Dylan/projects/company-reports/MU/MU-20261204T205444Z-5df0/workings/03-refute-independent.ps1) | Rejected | — |
| F10 | Outside discrepancy | Morningstar’s professional FCFF report has stronger near-term margins and an earlier fiscal reset, and its printed appendix does not reconcile to the stated $700. [Morningstar DCF appendix](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/206117.pdf?_t=1790827221#page=15) | Rejected | — |
| F11 | Outside discrepancy | MarketScreener’s aggregator consensus implies higher P1 and P2 sales and earnings than A, with no primary quarterly results or forecast basis disclosure establishing a model error. [MarketScreener financial calendar](https://www.marketscreener.com/quote/stock/MICRON-TECHNOLOGY-INC-13639/calendar/) | Rejected | — |
| F12 | Outside discrepancy | The December 1 UBS discussion, issuer comments in a third-party transcript, indicates stronger opening-quarter cash flow and protected contract margins without enough amounts to revise opening cash or the P4 price path. [UBS event transcript, CFO cash remarks and SCA discussion](https://stockanalysis.com/stocks/mu/transcripts/801563-30th-annual-ubs-global-technology-and-ai-conference/) | Rejected | — |
| F13 | Outside discrepancy | FinKut’s aggregator release date of December 23 conflicts with Micron’s primary December 17 announcement. [FinKut](https://finkut.com/analyst/MU/), [Micron earnings announcement](https://investors.micron.com/news/press-release/2026/Micron-Technology-to-Report-Fiscal-First-Quarter-Results-on-December-17-2026/default.aspx) | Rejected | — |

## Workings

| Outcome | Modeled value | Independently recomputed, after corrections |
|---|---:|---:|
| A — Competitive Expansion | $777.88 | $778.81 |
| B — Durable Co-Design | $1,006.93 | $1,007.86 |
| C — Memory-Light Inference | $501.61 | $501.65 |
| D — Supplier Displacement | $450.08 | $451.02 |
| E — Taiwan Dislocation | $447.70 | $448.56 |
| F — Financial Restructuring | $0.00 | $0.00 |

## Consensus

Revenue and net income in USD billions. EPS uses the run’s diluted shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased quarterly consensus | 291.50 | 205.19 | $178.62 |
| 1 | Probability-weighted model | 268.00 | 179.22 | $156.01 |
| 1 | A — Competitive Expansion | 270.71 | 181.03 | $157.59 |
| 2 | Rebased consensus with FY2029 Q1 imputed | 322.82 | 209.68 | $182.53 |
| 2 | Probability-weighted model | 306.21 | 198.99 | $173.23 |
| 2 | A — Competitive Expansion | 310.45 | 201.85 | $175.71 |

## Gaps

Consensus less A, in USD billions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +24.16 | Not computable from the consensus disclosure | +13.91 | Not separately computable. Basis and margin combined **+10.25**. |
| 2 | +7.83 | Not computable from the consensus disclosure | +8.05 | Not separately computable. Basis and margin combined **−0.22**. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $888.53 | $699.15 | $769.98 | $862.99 |
| B | $1,174.62 | $887.71 | $996.50 | $1,149.57 |
| C | $545.73 | $469.01 | $496.28 | $495.56 |
| D | $483.38 | $425.47 | $446.62 | $479.45 |
| E | $499.88 | $411.80 | $442.55 | $456.16 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Competitive Expansion | 0.50 | $778.81 |
| B | Durable Co-Design | 0.20 | $1,007.86 |
| C | Memory-Light Inference | 0.15 | $501.65 |
| D | Supplier Displacement | 0.10 | $451.02 |
| E | Taiwan Dislocation | 0.04 | $448.56 |
| F | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value — $729.27 per share**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.50 → 0.50 | $777.88 → $778.25 |
| F1 | B | 0.20 → 0.20 | $1,006.93 → $1,007.30 |
| F1 | C | 0.15 → 0.15 | $501.61 → $501.10 |
| F1 | D | 0.10 → 0.10 | $450.08 → $450.47 |
| F1 | E | 0.04 → 0.04 | $447.70 → $448.00 |
| F2 | A | 0.50 → 0.50 | $778.25 → $778.79 |
| F2 | B | 0.20 → 0.20 | $1,007.30 → $1,007.84 |
| F2 | C | 0.15 → 0.15 | $501.10 → $501.63 |
| F2 | D | 0.10 → 0.10 | $450.47 → $451.01 |
| F2 | E | 0.04 → 0.04 | $448.00 → $448.54 |
| F3 | A | 0.50 → 0.50 | $778.79 → $778.81 |
| F3 | B | 0.20 → 0.20 | $1,007.84 → $1,007.86 |
| F3 | C | 0.15 → 0.15 | $501.63 → $501.65 |
| F3 | D | 0.10 → 0.10 | $451.01 → $451.02 |
| F3 | E | 0.04 → 0.04 | $448.54 → $448.56 |

```json
[
  {"name": "Competitive Expansion", "probability": 0.50, "fair_value": 778.81},
  {"name": "Durable Co-Design", "probability": 0.20, "fair_value": 1007.86},
  {"name": "Memory-Light Inference", "probability": 0.15, "fair_value": 501.65},
  {"name": "Supplier Displacement", "probability": 0.10, "fair_value": 451.02},
  {"name": "Taiwan Dislocation", "probability": 0.04, "fair_value": 448.56},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```