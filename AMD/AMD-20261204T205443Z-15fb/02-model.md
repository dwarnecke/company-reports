**Constants** — Valuation date **December 4, 2026** · **\(r=0.0508+0.0462=0.0970\)**, using Treasury’s December 3 nominal 10-year par yield and Damodaran’s December 1 trailing-12-month implied U.S. equity risk premium with adjusted payout · **\(g=0.035\)** · **1.681783776 billion diluted common shares** · **$13.563778 billion of estimated excess assets** · **\(L=7.125/63.044=0.1130163061\ldots\)** · U.S. dollars, billions except per share, per unit and where otherwise stated. Sources retrieved December 4. [U.S. Treasury, Daily Treasury Par Yield Curve, December 2026, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [AMD Q3 Form 10-Q, balance sheet and Notes 8–9 and 13–14](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [AMD November 23 Form S-3ASR, shares outstanding and exchangeable shares](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm)

## 1. Outcome schedules and values

### Opening capital and period 1

- **Revenue bridge.** AMD’s Q4 FY2026 outlook is $17 billion of revenue, 55% adjusted gross margin and $3.75 billion of adjusted operating expense. That implies **$5.60 billion of adjusted operating income**. I estimate $4.50 billion on a normalized basis after $1.10 billion for SBC, acquired amortization and other excluded costs, anchored to the Q3 reconciliation. I allocate the $17 billion across Data Center, Client, Gaming and Embedded at $12.40 billion, $3.02 billion, $0.62 billion and $0.96 billion. The allocation is a judgment. Period 1 adds the **22 days remaining in FY2026** after December 4 to the FY2027 operating build and removes the **last 21 days of FY2027**, using product-specific Q4 seasonality. Period 1 ends December 4, 2027, with cash at period end. All continuing cases start at **$67.08 billion** of sales because their distinct breaks occur after the initial rollout. [AMD Q3 2026 earnings slides, pp. 10–11, 17 and GAAP reconciliations](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/attachments/AMD_Q3_2026_Earnings_Slides_FINAL.pdf)
- **Departure from the latest quarter.** Period 1 Data Center revenue is $46.34 billion versus $34.18 billion from annualizing Q3. The increase reflects the initial Helios ramp and more EPYC shipments. The fiscal build uses a 19 million node market, 25% AMD CPU attach, 1.20 sockets per attached host and $3,400 per socket. It adds about 2.48 million AMD accelerator packages at $10,100 each, plus $800 of system and networking content per package. The 227 million PC shipment base reflects the memory-constrained PC market. Period 1 EBIT margin of **18.2–18.4%** is below Q3 GAAP’s roughly 21% and the estimated Q4 normalized margin of 26.5%. New rack and customer support, approximately $4.0 billion of D&A, $2.4 billion of SBC and still-high design spending absorb part of the revenue increase. The model gives AMD less near-term expense leverage than the Q4 adjusted outlook implies. [AMD Q3 Form 10-Q, Note 4](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [AMD Q3 outlook and business highlights](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/q32026991.htm) · [IDC December 2 PC shipment forecast](https://www.idc.com/resource-center/blog/smartphones-and-pcs-forecast-to-drop-by-double-digits-in-2027/)
- **Excess assets and opening balance sheet.** The bridge starts with $15.776 billion of September cash and short-term investments. It adds $0.248 billion of potentially disposable long-term marketable holdings and **$2.189778 billion of estimated organic cash generation** over the 69 elapsed Q4 days. It deducts the $1 billion October strategic investment, $1.25 billion of estimated Taalas closing cash and a $2.4 billion operating minimum. The $0.248 billion is the residual of $1.348 billion of recurring fair-value long-term investments after approximately $1.1 billion of reported sale restrictions. Classification of that residual at carrying value is a judgment. I left the restricted and strategic positions in operating capital. World Labs was paid in stock. Its purchase price and Taalas closing consideration enter provisional opening purchase assets, with no World Labs cash charge. The exact Taalas cash split, purchase-price allocations and December 4 cash balance were unavailable. [AMD Q3 Form 10-Q, Notes 5, 8 and 11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [AMD November 16 Form 8-K/A, Item 3.02](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-462340/d105780d8ka.htm) · [AMD November 23 Form S-3ASR, Selling Stockholders](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm)

### How to read the schedules

The annual figures below are rounded to $0.1 billion. **NI** is normalized net income to common after cash tax and interest, with SBC expensed. **WC** is the increase in operating working capital. **Other** is other operating reinvestment. **NB** is signed net borrowing. **Owner** is NI + D&A − capex − WC − Other + NB. **Net assets** are operating assets less operating liabilities, and equal debt plus operating equity each period. The full schedule in `02-model-schedules.csv` shows annual product volumes and prices, hardware costs, R&D, SG&A, SBC, interest, tax, individual balance-sheet lines and discount factors. Balance-sheet and owner-cash identities pass on unrounded decimals.

Trade credit, accruals, operating leases and their related assets and sublease receipts are operating. Lease and compute-placement losses enter operating costs. Deferred compensation and related trust assets are operating, as are ordinary income tax balances. The filings identify no material separate pension financing balance to deduct, and AMD describes finance leases as immaterial. Senior notes are financing. The model charges interest on opening debt, refinances maturities and borrows or repays \(L\) times signed net investment. Where owner cash is negative, existing owners fund it through the discounted cash-flow stream. The share count stays constant. [AMD FY2025 Form 10-K, Notes 2 and 11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) · [AMD Q3 Form 10-Q, Notes 8–11 and 14](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm)

All continuing cases include the P2 industry digestion. Against the underlying shipment paths the model cuts accelerator units 25%, CPU volume 12% and PC volume 22%, with smaller cuts in the other products. It adds inventory days and near-term cost pressure while a portion of engineering and support costs remains committed. The P3 shock is about one-third as large. A still grows 1.7% in P2 because planned platform shipments were ramping before the shock, while EBIT drops from $12.4 billion to $8.0 billion. In E, the separate foundry break compounds the industry downturn. A and B have smaller later inventory swings as well. [AMD FY2022 Form 10-K, Item 7, Client](https://ir.amd.com/financial-information/sec-filings/content/0000002488-23-000047/amd-20221231.htm) · [TSMC 2023 Annual Report, wafer shipments](https://investor.tsmc.com/static/annualReports/2023/english/index.html) · [SIA 2020 industry report, p. 3](https://www.semiconductors.org/wp-content/uploads/2020/07/2020-SIA-State-of-the-Industry-Report-FINAL-1.pdf#page=3)

### A — Merchant Platform · $221.83 per share

Independent repeat orders let AMD increase accelerator and rack content through successive generations. P5 and P10 revenue are **$146.15 billion and $230.57 billion**, versus research’s $145 billion and $230 billion. P11 growth is about 8.6%, so the explicit forecast runs to P20. Recurring engineering and support scale through P14. Later pricing, system costs and ongoing software spending bring EBIT margin down from 26.7% to a cycle-normalized **22.7%**. [AMD Q3 2026 results, Business Highlights](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/q32026991.htm) · [HPE December 2 Helios announcement](https://www.hpe.com/us/en/newsroom/press-release/2026/12/hpe-and-amd-accelerate-open-at-scale-ai-infrastructure-solutions.html)

| P | DC / Client / Gaming / Embedded | Sales | EBIT % | NI | D&A / Capex | WC / Other / NB | Owner | Net assets / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.3/12.0/4.2/4.6 | 67.1 | 18.4 | 10.2 | 4.0/2.9 | 1.6/1.3/0.2 | 8.6 | 76.2/7.3/68.8 |
| 2 | 48.3/10.5/4.7/4.8 | 68.3 | 11.7 | 6.5 | 4.2/2.9 | 2.0/1.6/0.3 | 4.4 | 78.5/7.6/70.9 |
| 3 | 70.9/14.0/6.0/5.6 | 96.4 | 17.4 | 13.8 | 4.5/4.2 | 3.8/1.4/0.6 | 9.4 | 83.3/8.1/75.2 |
| 4 | 93.5/16.8/7.3/6.4 | 123.9 | 20.0 | 20.3 | 4.8/5.4 | 3.6/1.1/0.6 | 15.5 | 88.7/8.7/80.0 |
| 5 | 112.1/18.6/8.4/7.0 | 146.2 | 20.5 | 24.5 | 5.2/6.4 | 3.6/1.1/0.7 | 19.2 | 94.6/9.4/85.2 |
| 6 | 126.3/19.9/8.8/7.4 | 162.4 | 21.1 | 27.9 | 5.7/7.1 | 2.3/1.0/0.5 | 23.7 | 99.4/9.9/89.4 |
| 7 | 140.8/21.3/9.1/7.8 | 179.0 | 21.8 | 31.7 | 6.3/7.8 | 2.3/1.2/0.6 | 27.3 | 104.4/10.5/93.8 |
| 8 | 155.5/22.7/9.5/8.2 | 195.8 | 22.5 | 35.7 | 6.9/8.5 | 2.3/1.3/0.6 | 31.1 | 109.5/11.1/98.4 |
| 9 | 170.4/24.2/9.9/8.6 | 213.0 | 23.2 | 40.1 | 7.5/9.2 | 2.3/1.4/0.6 | 35.4 | 114.8/11.7/103.1 |
| 10 | 185.6/25.7/10.2/9.0 | 230.6 | 23.9 | 44.7 | 8.2/9.9 | 2.2/1.5/0.6 | 39.9 | 120.2/12.3/107.9 |
| 11 | 203.4/26.9/10.7/9.5 | 250.4 | 24.6 | 49.9 | 8.8/10.6 | 2.5/1.7/0.7 | 44.5 | 126.3/13.0/113.3 |
| 12 | 202.7/25.7/10.6/9.8 | 248.8 | 23.3 | 46.9 | 9.3/10.5 | 1.8/1.7/0.5 | 42.8 | 130.9/13.5/117.4 |
| 13 | 230.3/28.2/11.3/10.5 | 280.3 | 25.3 | 57.4 | 9.3/11.8 | 2.8/1.9/0.8 | 51.1 | 138.1/14.3/123.8 |
| 14 | 257.5/30.5/11.9/11.2 | 311.2 | 26.7 | 67.5 | 10.0/13.0 | 2.6/2.2/0.9 | 60.6 | 145.9/15.2/130.7 |
| 15 | 269.2/31.9/12.3/11.9 | 325.1 | 26.0 | 68.5 | 10.7/13.3 | 1.9/3.6/0.9 | 61.4 | 154.0/16.1/137.8 |
| 16 | 260.2/30.8/12.2/12.2 | 315.4 | 23.7 | 60.5 | 11.2/12.6 | 1.3/4.9/0.9 | 53.7 | 161.5/17.0/144.6 |
| 17 | 282.7/33.5/12.8/13.0 | 342.0 | 23.9 | 66.3 | 11.7/13.4 | 2.2/6.4/1.2 | 57.2 | 171.9/18.1/153.7 |
| 18 | 304.1/36.1/13.4/13.8 | 367.3 | 24.0 | 71.5 | 12.2/14.1 | 2.1/8.6/1.4 | 60.3 | 184.4/19.6/164.9 |
| 19 | 312.9/37.3/13.5/14.6 | 378.3 | 23.3 | 71.5 | 12.6/14.1 | 1.4/11.1/1.6 | 59.0 | 198.5/21.1/177.3 |
| 20 | 327.3/39.0/14.1/15.3 | 395.7 | 22.7 | 72.8 | 13.0/14.5 | 2.3/12.4/1.8 | 58.5 | 214.6/23.0/191.6 |

### B — Competitive Multisourcing · $119.58 per share

Buyers keep AMD as a regular source of accelerators and a larger supplier of server CPUs. P5 and P10 revenue are **$93.56 billion and $139.98 billion**, versus $93 billion and $140 billion in research. P11 growth of about 6.7% warrants a P20 horizon. The P2 drop unwinds as contracted deployments resume, but recurrent price competition and support costs limit the sustainable margin to **17.9%**. [Meta AMD infrastructure agreement](https://about.fb.com/news/2026/02/meta-amd-partner-longterm-ai-infrastructure-agreement/amp/) · [Meta NVIDIA infrastructure agreement](https://about.fb.com/news/2026/02/meta-nvidia-announce-long-term-infrastructure-partnership/) · [TrendForce October 2026 server CPU forecast](https://www.trendforce.com/presscenter/news/20261022-13279.html)

| P | DC / Client / Gaming / Embedded | Sales | EBIT % | NI | D&A / Capex | WC / Other / NB | Owner | Net assets / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.3/12.0/4.2/4.6 | 67.1 | 18.3 | 10.2 | 4.0/2.9 | 1.6/1.2/0.2 | 8.6 | 76.1/7.3/68.8 |
| 2 | 41.2/9.8/4.4/4.6 | 59.9 | 10.5 | 5.1 | 4.2/2.5 | 0.4/1.4/0.0 | 5.0 | 76.2/7.3/68.8 |
| 3 | 52.5/12.1/5.3/5.1 | 75.1 | 16.2 | 9.9 | 4.3/3.2 | 1.6/1.2/0.2 | 8.5 | 77.8/7.5/70.3 |
| 4 | 61.4/13.6/6.2/5.6 | 86.8 | 18.8 | 13.3 | 4.3/3.6 | 1.2/0.8/0.2 | 12.0 | 79.2/7.7/71.5 |
| 5 | 66.6/14.1/6.9/6.0 | 93.6 | 19.3 | 14.6 | 4.3/3.9 | 1.1/0.7/0.2 | 13.4 | 80.6/7.8/72.8 |
| 6 | 74.1/15.2/7.1/6.2 | 102.6 | 19.5 | 16.2 | 4.4/4.2 | 1.4/0.6/0.2 | 14.6 | 82.4/8.0/74.4 |
| 7 | 81.7/16.4/7.3/6.4 | 111.8 | 19.8 | 17.9 | 4.5/4.5 | 1.4/0.7/0.2 | 16.0 | 84.5/8.3/76.2 |
| 8 | 89.4/17.6/7.4/6.6 | 121.0 | 20.0 | 19.4 | 4.8/4.9 | 1.4/0.7/0.3 | 17.4 | 86.8/8.5/78.2 |
| 9 | 97.2/18.9/7.6/6.8 | 130.5 | 20.1 | 21.1 | 5.0/5.2 | 1.4/0.8/0.3 | 19.0 | 89.2/8.8/80.4 |
| 10 | 105.0/20.2/7.8/7.0 | 140.0 | 20.2 | 22.8 | 5.3/5.5 | 1.4/0.8/0.3 | 20.6 | 91.6/9.1/82.6 |
| 11 | 112.7/21.1/8.1/7.3 | 149.3 | 20.3 | 24.4 | 5.5/5.8 | 1.3/0.9/0.3 | 22.2 | 94.2/9.4/84.8 |
| 12 | 111.0/20.3/8.0/7.5 | 146.8 | 18.5 | 21.9 | 5.6/5.6 | 1.0/0.9/0.2 | 20.2 | 96.1/9.6/86.5 |
| 13 | 123.8/22.2/8.5/7.9 | 162.5 | 20.1 | 26.4 | 5.2/6.1 | 1.5/1.0/0.4 | 23.4 | 99.4/10.0/89.5 |
| 14 | 136.2/24.1/9.0/8.4 | 177.7 | 21.1 | 30.3 | 5.4/6.6 | 1.4/1.1/0.4 | 27.0 | 103.1/10.4/92.7 |
| 15 | 142.1/25.1/9.4/8.9 | 185.4 | 20.5 | 30.7 | 5.7/6.8 | 1.2/1.9/0.5 | 27.0 | 107.2/10.8/96.4 |
| 16 | 137.9/24.3/9.3/9.1 | 180.6 | 18.4 | 26.7 | 5.9/6.4 | 1.0/2.6/0.5 | 23.0 | 111.3/11.3/100.0 |
| 17 | 149.1/26.4/9.9/9.6 | 195.0 | 18.7 | 29.4 | 6.1/6.8 | 1.4/3.5/0.6 | 24.5 | 116.9/11.9/105.0 |
| 18 | 159.8/28.4/10.4/10.2 | 208.8 | 18.9 | 31.8 | 6.3/7.2 | 1.3/4.8/0.8 | 25.7 | 123.8/12.7/111.1 |
| 19 | 164.3/29.3/10.6/10.7 | 214.9 | 18.4 | 31.8 | 6.5/7.2 | 0.9/6.1/0.9 | 25.0 | 131.6/13.6/118.0 |
| 20 | 171.9/30.6/11.1/11.2 | 224.8 | 17.9 | 32.3 | 6.7/7.4 | 1.5/6.6/1.0 | 24.4 | 140.4/14.6/125.9 |

### C — Closed Stacks · $72.54 per share

The initial GPU build gives way to selected deployments. P5 and P10 revenue are **$60.95 billion and $87.98 billion**, versus $61 billion and $88 billion in research. The P2 margin falls to 8.6% as volumes and engineering absorption drop. EPYC and Client volumes, lower placement costs and a smaller GPU investment program restore margins to **17.6%** by P10. [Omdia 2028 custom-ASIC transition, Figure 1](https://omdia.tech.informa.com/blogs/2026/aug/2028-the-year-of-the-custom-asic-transition) · [Intel FY2025 Form 10-K, consolidated gross profit and Gaudi inventory charges](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

| P | DC / Client / Gaming / Embedded | Sales | EBIT % | NI | D&A / Capex | WC / Other / NB | Owner | Net assets / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.3/12.0/4.2/4.6 | 67.1 | 18.2 | 10.1 | 4.0/2.9 | 1.6/1.1/0.2 | 8.7 | 76.0/7.3/68.7 |
| 2 | 35.4/9.5/4.3/4.4 | 53.6 | 8.6 | 3.7 | 4.2/2.2 | -0.7/1.1/-0.2 | 5.0 | 74.5/7.1/67.3 |
| 3 | 38.7/11.4/5.1/4.7 | 59.9 | 13.1 | 6.3 | 4.1/2.4 | 0.3/1.0/0.0 | 6.7 | 74.1/7.1/67.0 |
| 4 | 39.0/12.4/5.9/4.9 | 62.2 | 15.6 | 7.8 | 3.9/2.4 | 0.0/0.7/-0.1 | 8.6 | 73.2/7.0/66.2 |
| 5 | 36.9/12.5/6.5/5.0 | 60.9 | 16.2 | 7.9 | 3.7/2.3 | -0.1/0.5/-0.1 | 8.7 | 72.3/6.9/65.4 |
| 6 | 40.4/13.7/6.7/5.4 | 66.2 | 16.6 | 8.8 | 3.5/2.4 | 1.2/0.5/0.1 | 8.3 | 72.8/6.9/65.8 |
| 7 | 43.9/14.9/7.0/5.9 | 71.6 | 16.7 | 9.5 | 3.4/2.6 | 1.2/0.5/0.1 | 8.7 | 73.6/7.0/66.6 |
| 8 | 47.4/16.1/7.2/6.3 | 77.1 | 17.0 | 10.4 | 3.4/2.6 | 0.3/1.5/0.1 | 9.5 | 74.6/7.2/67.5 |
| 9 | 52.6/17.5/7.3/6.7 | 84.1 | 17.5 | 11.7 | 3.4/2.7 | 0.4/2.7/0.3 | 9.6 | 77.0/7.4/69.6 |
| 10 | 55.0/18.3/7.7/7.0 | 88.0 | 17.6 | 12.4 | 3.4/2.6 | -0.2/4.8/0.4 | 9.1 | 80.7/7.8/72.9 |

### D — Compatibility Break · $44.10 per share

P5 and P10 revenue are **$67.06 billion and $93.21 billion**, versus $67 billion and $93 billion. Accelerator volume sustains Data Center growth, but declining CPU attach reduces the pool of high-margin sockets over which AMD can spread design costs. The 12.7% recovery margin at P4 fades to **8.4%** at P10 as portable workloads and competing architectures gain acceptance. [Arm FY2027 Q2 shareholder letter, p. 2](https://investors.arm.com/static-files/0b5baa2e-fc47-4d05-b724-e49de7bd4356#page=2) · [Google Axion, workloads and price-performance](https://cloud.google.com/products/axion)

| P | DC / Client / Gaming / Embedded | Sales | EBIT % | NI | D&A / Capex | WC / Other / NB | Owner | Net assets / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.3/12.0/4.2/4.6 | 67.1 | 18.3 | 10.1 | 4.0/2.9 | 1.6/1.2/0.2 | 8.7 | 76.1/7.3/68.7 |
| 2 | 37.9/8.4/4.2/4.1 | 54.7 | 8.0 | 3.4 | 4.2/2.3 | -0.4/1.3/-0.1 | 4.3 | 75.1/7.2/67.9 |
| 3 | 45.0/8.9/4.9/4.2 | 62.9 | 11.7 | 5.9 | 4.2/2.7 | 0.8/1.0/0.0 | 5.6 | 75.4/7.2/68.2 |
| 4 | 49.2/8.3/5.5/4.2 | 67.2 | 12.7 | 6.9 | 4.1/2.9 | 0.4/0.7/0.0 | 6.9 | 75.4/7.2/68.1 |
| 5 | 50.0/7.1/6.0/4.0 | 67.1 | 11.6 | 6.2 | 3.9/2.8 | 0.2/0.6/0.0 | 6.4 | 75.1/7.2/67.9 |
| 6 | 56.2/6.9/6.1/4.3 | 73.5 | 10.9 | 6.3 | 3.9/3.1 | 1.5/0.5/0.1 | 5.2 | 76.4/7.3/69.0 |
| 7 | 62.5/6.8/6.2/4.6 | 80.0 | 10.0 | 6.2 | 3.8/3.3 | 1.5/0.6/0.2 | 4.8 | 78.0/7.5/70.5 |
| 8 | 68.8/6.6/6.3/4.9 | 86.6 | 9.5 | 6.4 | 3.9/3.5 | 0.6/1.1/0.1 | 5.2 | 79.3/7.7/71.6 |
| 9 | 71.8/6.2/6.2/4.9 | 89.1 | 8.9 | 6.1 | 4.0/3.5 | -0.2/2.2/0.2 | 4.8 | 80.8/7.8/72.9 |
| 10 | 75.1/6.5/6.5/5.1 | 93.2 | 8.4 | 6.1 | 4.0/3.5 | 0.0/2.9/0.3 | 4.0 | 83.1/8.1/75.0 |

### E — Foundry Disruption · $34.80 per share

P5 and P10 revenue are **$33.98 billion and $52.89 billion**, versus $34 billion and $53 billion. P2 produces a substantial operating loss. On-hand inventory and receivable collections release cash at first, followed by owner funding in P3–4 while AMD requalifies supply. New yields and production recover, while some customers remain with competitors. The **15.0%** terminal margin reflects normal operation at the smaller scale after the exceptional production losses have cleared. [AMD Q3 Form 10-Q, Part II Item 1A, third-party manufacturing and supply risks](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [TSMC Q3 2026 transcript, capacity and geography](https://investor.tsmc.com/english/encrypt/files/encrypt_file/reports/2026-10/eba4fac72873bf546b669bd2b5d973df5c93215d/TSMC%203Q26%20Transcript.pdf#page=4)

| P | DC / Client / Gaming / Embedded | Sales | EBIT % | NI | D&A / Capex | WC / Other / NB | Owner | Net assets / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.3/12.0/4.2/4.6 | 67.1 | 18.2 | 10.1 | 4.0/2.9 | 1.6/1.3/0.2 | 8.5 | 76.2/7.3/68.8 |
| 2 | 9.7/3.2/3.3/2.8 | 19.0 | -19.5 | -4.0 | 4.0/0.7 | -7.3/1.4/-1.0 | 4.1 | 67.0/6.3/60.7 |
| 3 | 11.9/4.4/3.8/3.1 | 23.2 | -9.4 | -2.5 | 3.6/0.9 | 0.8/1.3/-0.1 | -1.8 | 66.2/6.2/60.0 |
| 4 | 15.2/5.9/4.9/3.1 | 29.1 | -2.2 | -0.9 | 3.2/1.1 | 1.4/1.0/0.0 | -1.2 | 66.5/6.2/60.3 |
| 5 | 18.0/7.1/5.9/3.0 | 34.0 | 8.7 | 2.2 | 2.8/1.2 | 1.0/0.7/0.0 | 2.1 | 66.6/6.2/60.4 |
| 6 | 21.0/7.7/5.8/3.4 | 38.0 | 9.5 | 2.7 | 2.7/1.4 | 1.4/0.3/0.1 | 2.3 | 67.1/6.3/60.8 |
| 7 | 24.3/8.4/5.8/3.9 | 42.4 | 9.3 | 2.9 | 2.5/1.6 | 1.6/0.4/0.1 | 2.0 | 68.1/6.4/61.7 |
| 8 | 27.8/9.1/5.7/4.4 | 47.0 | 11.4 | 4.1 | 2.5/1.7 | 0.3/1.0/0.0 | 3.7 | 68.5/6.5/62.0 |
| 9 | 30.5/10.1/5.2/4.8 | 50.6 | 13.5 | 5.3 | 2.5/1.7 | -0.1/2.0/0.1 | 4.2 | 69.7/6.6/63.1 |
| 10 | 31.9/10.5/5.5/5.0 | 52.9 | 15.0 | 6.2 | 2.5/1.7 | -0.4/3.5/0.3 | 4.1 | 72.0/6.9/65.2 |

### F — Commitment Restructuring · $0.00 per share

The P4 midpoint assumes net realizations from a distressed sale or restructuring. The asset and claim amounts are judgments. AMD discloses the gross commitments and financial balance sheet, while liquidation proceeds and cures or assignment offsets are unobservable. [AMD Q3 Form 10-Q, balance sheet and Notes 8–11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm)

| P4 recovery schedule | USD billions |
|---|---:|
| Cash remaining after operating losses and calls | 2.000 |
| Collectible receivables | 6.000 |
| Inventory realizations | 4.000 |
| PP&E realizations | 1.800 |
| Sale of technology and viable operations | 6.000 |
| Strategic securities and other recoveries | 1.000 |
| **Total realizations** | **20.800** |
| Supplier and other accrued claims | (12.000) |
| Senior notes | (7.125) |
| Net lease, guarantee and other commitment claims | (6.000) |
| Restructuring costs | (1.200) |
| **Residual before equity floor** | **(5.525)** |

Discounting the deficiency four periods gives **−$2.27 per share unfloored**. The estimated payment to common is **$0.00**.

### G — Capacity Retrenchment · $66.98 per share

P5 and P10 revenue are **$59.00 billion and $83.12 billion**, versus $59 billion and $83 billion. Low utilization and weak economics cause several years of restrained AI investment. General compute and selected inference drive recovery. Lower new commitments and higher absorption restore operating margin from 8.0% at the trough to **16.6%**. [Gartner October 2026 AI infrastructure impairment sensitivity](https://www.gartner.com/en/newsroom/press-releases/2026-10-14-gartner-says-over-us-dollars-three-and-a-half-trillion-of-artificial-intelligence-infrastructure-spending-could-be-exposed-to-impairment-by-the-end-of-2030) · [IEA World Energy Outlook 2026, Box 3.5](https://www.iea.org/files/c214ef29-fde5-4f8b-889a-4f64ea4bd5e6/WorldEnergyOutlook2026.pdf#page=151)

| P | DC / Client / Gaming / Embedded | Sales | EBIT % | NI | D&A / Capex | WC / Other / NB | Owner | Net assets / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.3/12.0/4.2/4.6 | 67.1 | 18.3 | 10.1 | 4.0/2.9 | 1.6/1.1/0.2 | 8.7 | 76.0/7.3/68.7 |
| 2 | 35.1/9.5/4.3/4.4 | 53.2 | 8.0 | 3.3 | 4.2/2.2 | -0.7/1.1/-0.2 | 4.7 | 74.5/7.1/67.4 |
| 3 | 37.8/11.4/5.1/4.7 | 59.1 | 12.5 | 6.0 | 4.1/2.4 | 0.3/1.0/-0.1 | 6.4 | 74.0/7.1/66.9 |
| 4 | 37.6/12.4/5.9/4.9 | 60.8 | 15.3 | 7.5 | 3.9/2.3 | 0.0/0.6/-0.1 | 8.4 | 73.1/7.0/66.1 |
| 5 | 35.0/12.5/6.5/5.0 | 59.0 | 15.8 | 7.5 | 3.6/2.2 | -0.1/0.5/-0.1 | 8.4 | 72.0/6.9/65.1 |
| 6 | 38.7/13.4/6.7/5.2 | 64.1 | 16.3 | 8.3 | 3.5/2.4 | 1.2/0.4/0.1 | 7.9 | 72.5/6.9/65.6 |
| 7 | 42.5/14.4/7.0/5.4 | 69.2 | 16.1 | 8.9 | 3.4/2.5 | 1.3/0.4/0.1 | 8.1 | 73.3/7.0/66.3 |
| 8 | 46.3/15.3/7.3/5.5 | 74.5 | 16.3 | 9.6 | 3.3/2.5 | 0.1/1.5/0.1 | 8.9 | 74.1/7.1/67.0 |
| 9 | 49.8/16.7/7.2/5.7 | 79.5 | 16.5 | 10.4 | 3.3/2.6 | -0.1/2.8/0.2 | 8.7 | 76.0/7.3/68.7 |
| 10 | 52.1/17.5/7.6/6.0 | 83.1 | 16.6 | 11.0 | 3.3/2.5 | -0.5/4.6/0.4 | 8.0 | 79.3/7.7/71.6 |

### Terminal and equity bridge

All continuing cases finish at **4.6%** revenue growth before entering the 3.5% terminal year. The margins and physical capex ratios reflect mature product mix, normal pricing and normal inventory losses. Net investment is \((g/R)\) times terminal-year NOPAT. The late explicit years add capital for tooling, technology access and ecosystem commitments to reach that level of net investment, after the expense already charged for R&D. That incremental capital is inferred from the terminal return requirement, with no public line-by-line forecast of what AMD will buy. Omitting it would carry through the benefit of unusually low net investment while acquired intangibles are amortizing. [AMD FY2025 Form 10-K, Notes 2 and 5](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) · [AMD Q3 Form 10-Q, Note 11 commitments](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm)

The OpenAI and Meta warrants are third-party equity claims. The modeled quantities, in millions, are **210 / 128 / 35 / 90 / 12 / 37** for A/B/C/D/E/G. I place the claims at P4, near the contractual windows, and apply their share of the present value of cash flows after that point, net of the $0.01 exercise proceeds. This holds the 1.681783776 billion denominator fixed and recognizes the economics of contingent delivery and market milestones. The modeled revenue uses cash prices. The customer-warrant charge is captured by the equity claim, with no second deduction for the related GAAP remeasurement. Exact vesting dates and performance conditions remain uncertain. [AMD Q3 Form 10-Q, Notes 2 and 14](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [AMD November 23 Form S-3ASR, OpenAI and Meta Warrant terms](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm)

| ID | Terminal NOPAT | Terminal NI | Net investment | Net borrowing | Terminal owner cash | Terminal value | PV of explicit cash | PV of terminal | Warrant claim PV | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 76.35 | 75.28 | 16.70 | 1.89 | 60.46 | 975.19 | 247.63 | 153.09 | 41.21 | 221.83 |
| B | 34.10 | 33.41 | 9.18 | 1.04 | 25.27 | 407.62 | 135.78 | 63.99 | 12.24 | 119.58 |
| C | 13.15 | 12.79 | 3.84 | 0.43 | 9.38 | 151.37 | 50.23 | 59.97 | 1.78 | 72.54 |
| D | 6.66 | 6.29 | 2.40 | 0.27 | 4.15 | 67.00 | 36.20 | 26.55 | 2.14 | 44.10 |
| E | 6.74 | 6.42 | 2.43 | 0.27 | 4.26 | 68.79 | 17.96 | 27.25 | 0.26 | 34.80 |
| F | — | — | — | — | — | — | — | — | — | −2.27 |
| G | 11.68 | 11.33 | 3.41 | 0.39 | 8.31 | 133.96 | 47.70 | 53.08 | 1.69 | 66.98 |

For the continuing cases, explicit and terminal PV plus $13.563778 billion of excess assets less the claim PV is the equity numerator. All six continuing cases clear the zero floor.

## 2. Material assumptions

Ranges below are the bounds used in the one-input-at-a-time screen. They compare materially different within-outcome realizations. Case probabilities remain the research probabilities. Where the screen uses a factor, it applies to the modeled unit, price or cost line rather than the entire company.

| Assumption | Used and tested | Applies to and basis |
|---|---|---|
| Starting sales | FY2026 Q4 $17bn, P1 $67.08bn. Tested 0.90–1.12 for the modeled FY2027 part of P1 with the guided stub fixed. | All continuing cases. Delays can move a portion of anticipated Helios and CPU output by a quarter. Launch volumes and customer validation support the upper end. [AMD Q3 guidance](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/q32026991.htm) |
| Data Center quantities | Market nodes × CPU attach × sockets, and separately equipped nodes × accelerator packages per node. P10 CPU attach is 27% / 24% / 22% / 12% / 14.5% / 22.5% in A/B/C/D/E/G. Accelerator packages are roughly 10.71m / 6.20m / 2.00m / 5.40m / 1.30m / 1.90m. Tested 0.85–1.13 CPU attach and 0.72–1.25 accelerator units. | A–E/G. Ranges reflect differences in architecture share, actual deployment and replacement timing. System dollars per package are separate from chip ASP. [TrendForce worldwide CPU forecast](https://www.trendforce.com/presscenter/news/20261022-13279.html) · [Omdia AI accelerator unit outlook](https://omdia.tech.informa.com/blogs/2026/aug/2028-the-year-of-the-custom-asic-transition) |
| Data Center pricing | P10 CPU ASP $3.55k / $3.85k / $4.40k / $3.50k / $3.55k / $4.20k. GPU ASP $11.40k / $10.30k / $10.00k / $10.50k / $10.50k / $10.30k. Incremental system revenue $0.55k–$1.90k per package. Tested 0.88–1.13 CPU ASP and 0.83–1.18 GPU ASP. | A–E/G. Judgment blends OEM and direct procurement across configurations. Higher-density compute expands content, while open procurement and substitution constrain price. Price shocks hold per-unit hardware cost fixed. [AMD EPYC pricing tool, November 2 price basis](https://servertcotool.amd.com/) · [Oracle Cloud Global Price List, GPU compute entries](https://www.oracle.com/sg/a/ocom/docs/corporate/pricing/oracle-paas-and-iaas-global-price-list.pdf#page=58) |
| Client, Gaming and Embedded | Client market × attach × net processor ASP. Gaming builds console and Radeon volumes and prices separately. Embedded builds program count × units per program × price. A–E/G P10 Client attach is 33% / 30% / 29% / 13% / 20.5% / 28%. Tested Client attach 0.82–1.16, Gaming volumes 0.72–1.23, Embedded program count 0.79–1.23. | A–E/G. Console testing spans renewal and cycle effects. Embedded testing spans fewer funded OEM programs through more retention and replacement. [AMD FY2025 Form 10-K/A, segment analysis](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000021/amd-20251227.htm) · [IDC December 2026 PC outlook](https://www.idc.com/resource-center/blog/smartphones-and-pcs-forecast-to-drop-by-double-digits-in-2027/) |
| Hardware cost | P1 cash cost ratios before D&A and stock pay are 40.2% CPU, 49.0% GPU, 85.5% systems, 46.0% Client, 69.0% console, 59.0% Radeon and 38.5% Embedded. Mature GPU ratios are 52.2% / 59.4% / 66.6% / 61.2% / 59.9% / 64.6%. Tested GPU BOM −7.0 to +5.5 points of base accelerator ASP. Tested other chip BOM −2.5 to +3.5 points. | A–E/G. Cost changes reflect mix, yield, packaging and memory. E also incurs an 8.5-point sales charge for requalification and lower yields in P2–4. AMD does not disclose separate package BOMs. [AMD Q3 Form 10-Q, Cost of Sales and manufacturing risks](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [Micron FY2026 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) |
| Recurring overhead and SBC | Start at 16.9% cash R&D, 7.9% cash SG&A and 3.6% SBC before the stub adjustment. Terminal R&D + SG&A is 18.7% / 20.8% / 20.6% / 22.9% / 22.2% / 21.6%. Terminal SBC ranges from 3.0% to 3.6%. Tested cash overhead −2.5 to +3.0 revenue points. | A–E/G. Leading deployments reuse software and design work. Fragmentation and support raise overhead in weaker cases. Part of expense follows the shipment plan through down periods. At 55% adjusted gross margin, management’s greater-than-35% adjusted operating-margin plan implies adjusted operating expense below about 20% of sales. The Q4 guidance implies 22.1%, and the model retains SBC, D&A and long-run price pressure. [AMD 2025 Financial Analyst Day, long-term model](https://ir.amd.com/news-events/press-releases/detail/1266/amd-unveils-strategy-to-lead-the-1-trillion-compute-market-and-accelerate-next-phase-of-growth) · [AMD Q3 2026 slides, p. 17](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/attachments/AMD_Q3_2026_Earnings_Slides_FINAL.pdf#page=17) |
| Cycle severity and timing | P2 at the 2028 anniversary, partial P3 recovery. Tested 0.75–1.30 times the specified volume, inventory and absorption shock. | A–E/G. The observed range includes an 8.2% and a 12.1% industry sales decline and a 21.6% foundry volume decline. The assumed accelerator shock is a judgment. [SIA 2019 cycle data](https://www.semiconductors.org/wp-content/uploads/2020/07/2020-SIA-State-of-the-Industry-Report-FINAL-1.pdf#page=3) · [SIA 2023 cycle data](https://www.semiconductors.org/global-semiconductor-sales-decrease-8-2-in-2023-market-rebounds-late-in-year/) · [TSMC 2023 Annual Report](https://investor.tsmc.com/static/annualReports/2023/english/index.html) |
| Working capital | Starting receivables, inventory and payable days of 63, 170 and 115. Mature days are roughly 60–62, 151–166 and 104–112. Inventory and AP days use cash hardware cost. Gross operating current assets tested at 0.77–1.29 times baseline, with supplier credit held fixed. | A–E/G. Forecast also models prepayments and other operating accruals. The gross asset range spans much of the swing across the latest ramps. Mature receivables were revised in A and B after the second pass. [AMD Q2 slides, balance sheet, p. 13](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000121/amdq22026earningsslidesf.htm) · [AMD Q3 Form 10-Q, balance sheet and cash flows](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) |
| PP&E, D&A and other reinvestment | P1 physical capex is 2.3% of sales plus 2.9% of Data Center sales. Terminal physical capex is roughly 3.0–3.7% of consolidated sales. Physical depreciation is 24% of opening PP&E plus half of capex. Acquired amortization starts at $2.6bn and runs down against the opening acquired asset. Tested capex 0.77–1.35 and early other investment 0.62–1.62. | A–E/G. TTM capex of $2.067bn on $45.436bn of sales anchors P1. International foundry capex is borne by suppliers. AMD still funds development labs, tool access and customer ecosystem capital. The other-investment test fades to the prescribed terminal reinvestment relationship. [AMD FY2025 Form 10-K, cash flows, PP&E and acquisitions](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) · [AMD Q3 Form 10-Q, Notes 5 and 11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) |
| Unplaced capacity and financing | P2 net placement and commitment losses range from $0.60bn in A to $1.60bn in E, with a later normalized 0.2% of revenue. Tested 0.45–2.20 times the losses. Existing coupons total $0.3264bn annually at opening. New or refinanced debt costs 5.75%, tested at 4.7–7.5%. | A–E/G. The net loss range allows for assignment, placement shortfalls and counterparty exposures. Notes and operating commitments have different payment terms. F uses stressed gross claims and realizations instead. [AMD Q3 Form 10-Q, Notes 8–11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [AMD August 2026 underwriting agreement, pricing annex](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-354029/d142696dex11.htm) |
| Cash tax | 15.8% rising to 18%, less $0.245bn of combined early-period usable credits. Tested −2.5 to +3.0 points. Taxes are floored at zero in loss periods, with no incremental loss asset assumed in E. | A–E/G. Federal statute is 21%. FY2025 cash taxes of $884m were 21.2% of reported pretax income including equity income. FY2024’s ratio was 68.6% amid disclosures that include tax integration effects and timing differences. Q3 2026 had a $918m nine-month discrete SBC tax benefit. FY2025 disclosed $94m of federal NOLs and larger state and foreign attributes, with jurisdiction limits and a $1.338bn valuation allowance. The cash forecast credits only a small portion of those balances. [AMD FY2025 Form 10-K, cash-flow supplement and Note 17](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) · [AMD Q3 Form 10-Q, Note 15](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) |
| Excess assets and equity claims | Excess tested at −$2.3bn to +$2.2bn around $13.564bn. Contingent share claims tested at 0.45–1.52 times case quantities, capped at 320m. | A–E/G. Bounds reflect opening cash timing, restricted or strategic positions, and the purchase and market milestones. F values the post-stress cash balance separately. [AMD Q3 Form 10-Q, Notes 8, 11 and 14](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [AMD November 23 Form S-3ASR, warrant terms](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm) |
| Terminal economics | \(g=3.5\%\), tested 2.7–4.2%. Annual growth fades to 4.6% before terminal. Moat-case R tested −2.5 to +4.0 points around the case-specific basis. D and E use \(r\). | A–E/G. The 3.5% rate sits below the nominal growth implied by longer-run Fed medians, and within CBO’s 2.7–5.1% 2036 uncertainty interval. Returns above \(r\) are supported by the specific franchises listed below. [Federal Reserve September 2026 Summary of Economic Projections, longer run](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) · [CBO 2026–2036 outlook, Figure 2-8](https://www.cbo.gov/publication/62105/) |

## 3. Follow-up research on the five largest drivers

The largest changes in weighted value were from accelerator ASP, accelerator BOM, recurring overhead, **EPYC ASP** and accelerator package volumes, in that order. The second screen added individual CPU and other segment tests, which placed EPYC pricing ahead of working capital. The endpoints below are independent runs against the final model. Neither case probabilities nor the forecast horizons changed.

**Accelerator prices.** Oracle’s same-provider bare-metal list is $6.00 per hour for MI300X, $8.60 for MI355X and $14.00 for NVIDIA B200. There is evidence of higher pricing across AMD generations and a meaningful gap to a competing configuration. Adomani’s November S-1 quotes $472,000–$720,000 for fully configured NVIDIA B300 systems, with the range attributed to customization. Neither source identifies AMD’s net silicon invoice price or an equivalent performance-adjusted purchase price. AMD’s OpenAI filing identifies the warrant and deployment agreement but supplies no usable package price. I kept the midpoint and the wide price range. [Oracle Global Price List, GPU entries, p. 58](https://www.oracle.com/sg/a/ocom/docs/corporate/pricing/oracle-paas-and-iaas-global-price-list.pdf#page=58) · [Adomani November 2026 S-1, Business, August hardware agreement](https://www.sec.gov/Archives/edgar/data/1563568/000143774926038469/adom20261124_s1.htm) · [AMD October 2025 Form 8-K filing and exhibits](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/0001193125-25-230895-index.htm)

**Accelerator BOM.** Micron’s FY2026 10-K describes price-band contracts whose floors can support unusually high memory margins. That argues for persistent HBM cost pressure. The same filing describes Singapore advanced packaging capacity starting to expand in early 2027, which supports the lower-cost case if supply catches up. NVIDIA’s gross margin decreased from 75.0% to 71.1% when its mix moved toward full-scale Blackwell systems and it took the H20 charge. The result supports using separate chip and systems costs. The filings do not establish AMD’s yield, HBM cost or system BOM, so I kept the base. [Micron FY2026 Form 10-K, Item 7, customer agreements and capital investment](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) · [NVIDIA FY2026 Form 10-K, Item 7, Gross Profit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

**Recurring engineering and overhead.** AMD’s Q2 disclosure shows adjusted expenses falling from 31% to 29% of revenue sequentially as revenue grew. NVIDIA achieved 10.7% total GAAP operating expense at much larger platform scale. At the other end, Marvell’s FY2026 R&D alone was 25.3% of sales as it invested in advanced IP and customer design work. Neither peer duplicates AMD’s mix or corporate allocations. The evidence supports operating leverage in A and B, alongside the higher retained costs already built into C, D, E and G. I kept the overhead paths. [AMD Q2 2026 slides, p. 11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000121/amdq22026earningsslidesf.htm) · [NVIDIA FY2026 Form 10-K, Item 7, ratios to revenue](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [Marvell FY2026 Form 10-K, Item 7, R&D](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm)

**EPYC prices.** Intel reported **54% higher server ASP and 10% higher volume** in Q3 2026. It attributes most of the price gain to premium mix and a smaller portion to pricing actions. This establishes that richer socket content can move realized server ASP substantially. On the other side, AWS sells newer EPYC instances on up to 19% better price-performance than their predecessor, and Google actively markets Axion as a lower-cost alternative on portable workloads. Public CPU list prices vary widely by SKU. Neither the Intel mix change nor cloud instance economics settles AMD’s mix and net socket price. I kept the base prices. [Intel Q3 2026 Form 10-Q, Item 2, Intel Products quarterly revenue](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) · [AWS M8a launch, pricing and performance discussion](https://aws.amazon.com/blogs/aws/new-general-purpose-amazon-ec2-m8a-instances-are-now-available/) · [Google Cloud Axion, general-purpose workload comparison](https://cloud.google.com/products/axion)

**Accelerator volumes.** Microsoft accepted an initial Helios rack and powered it up for workload validation. The reference rack contains 72 accelerators. That verifies actual hardware and dense content, with commercial fleet acceptance still ahead. Applied Digital’s September commitments include the work needed to deliver AMD-leased capacity. CoreWeave reported over 1.7 GW active across its fleet, demonstrating that powered capacity takes time to catch up with contractual announcements. The evidence supports the initial ramp and the high-volume branch. It does not quantify independently paid follow-on AMD packages at sufficient scale to move the case medians. [AMD November 23 Microsoft validation, deployment status](https://newsroom.amd.com/news/microsoft-running-workload-validation-amd-helios-rackscale-solution/) · [AMD Helios product specifications, rack configuration](https://www.amd.com/en/products/rackscale-solutions/helios.html) · [Applied Digital Q3 Form 10-Q, Commitments and Contingencies](https://www.sec.gov/Archives/edgar/data/1839341/000183934126000030/R16.htm) · [CoreWeave Q3 2026 earnings release, operational highlights](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm)

**Working capital adjustment.** I raised mature receivable days in A and B from **58 and 59 to 62**. AMD’s receivables and quarterly sales imply roughly 57 days in Q2 and 63 in Q3. NVIDIA’s October 2026 disclosures likewise imply about 63 days at much larger scale. NVIDIA also reports substantial receivable concentration, which weakens the assumption that scale alone improves collection. I kept inventory and supplier terms unchanged. The gross-current-asset test still spans **$126.11 to $111.87** of weighted value at 0.77–1.29 times the updated balances. I also updated the opening cash bridge to reflect the confirmed Q4 expense guidance and the identifiable unrestricted-investment residual. The valuation was rerun with those changes. [AMD Q2 2026 slides, pp. 10 and 13](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000121/amdq22026earningsslidesf.htm) · [AMD Q3 Form 10-Q, balance sheet and statements of operations](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [NVIDIA Q3 FY2027 supplemental financial information, balance sheet and receivable concentration](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf)

## 4. Persistence, evidence and sensitivities

### Persistence

AMD’s normalized book-capital ROIC on a comparable operating basis was **2.75% on FY2024 ending capital**, **5.29% on FY2025 average capital** and **10.47% on September 2026 ending capital using trailing EBIT**. These use a common 18% tax rate and include acquisition capital. For comparison, Broadcom FY2025 EBIT of $25.484 billion on average equity plus borrowings less cash gives **16.32%** with the same normalized tax. That benchmark includes VMware and is an observed group return, so the selected incremental returns rely on the economics of AMD’s own retained segments. [AMD FY2025 Form 10-K, consolidated statements](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) · [AMD Q3 Form 10-Q, balance sheet and statements of operations](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) · [Broadcom FY2025 Form 10-K, consolidated balance sheets and operations](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm)

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | R | Terminal NOPAT reinvested | Benchmark for R |
|---|---|---|---|---:|---:|---|
| A | P20, **22.7%** | GPU cash BOM 52.2% of base ASP, system integration cost, cash overhead of 18.7%, SBC and normalized capacity costs. Physical capex about 3.6% of sales. | Repeated qualification and integrated fleet support in a large Data Center franchise, plus x86 and embedded barriers. | **16.0%** | **21.88%** | Broadcom 16.32%. A needs repeat economics across generations to sustain a comparable return. |
| B | P20, **17.9%** | GPU BOM 59.4%, customer price leverage and cash overhead of 20.8%. Physical capex about 3.3%. | Installed CPU qualifications, x86 access and embedded switching costs. R uses the protected portion of the portfolio while GPU purchasing stays competitive. | **13.0%** | **26.92%** | AMD trailing 10.47% and Broadcom 16.32% bound a moderate premium. |
| C | P10, **17.6%** | CPU-heavy mix supports cash earnings despite 66.6% GPU BOM and selected accelerator orders. Physical capex about 2.9%. | x86 and deployment compatibility remain material across Server and Client, alongside embedded qualifications. | **12.0%** | **29.17%** | AMD trailing 10.47%, with a modest premium within the Broadcom benchmark. |
| D | P10, **8.4%** | Smaller CPU franchise, continuing accelerator competition and engineering effort. Physical capex about 3.7%. | — | **9.70%** | **36.08%** | — |
| E | P10, **15.0%** | End of exceptional qualification and yield charges, partially recovered supply and fewer retained designs. Physical capex about 3.3%. | — | **9.70%** | **36.08%** | — |
| G | P10, **16.6%** | Core CPU and Client margins and stable general compute while dense AI placement remains limited. Physical capex about 3.0%. | x86 and installed qualifications cover a material part of remaining sales. | **12.0%** | **29.17%** | AMD trailing 10.47%, with a modest premium within the Broadcom benchmark. |

### Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence | Figure after |
|---|---|---|---|---|---|---|
| N1 | Accelerator ASP, A–E/G | Base 1.00× case ASP. **0.83–1.18×**. | **$82.05 / $159.77** | Higher realized prices on unsubsidized repeat orders would raise it. Routine discounts or lower like-for-like bids would lower it. | OCI price ladder in one cloud, public B300 systems range and lack of direct AMD package invoice disclosure. [Oracle Global Price List, p. 58](https://www.oracle.com/sg/a/ocom/docs/corporate/pricing/oracle-paas-and-iaas-global-price-list.pdf#page=58) · [Adomani S-1, Business](https://www.sec.gov/Archives/edgar/data/1563568/000143774926038469/adom20261124_s1.htm) | **Kept.** Evidence measures rented capacity or full systems and leaves package ASP unsettled. |
| N2 | Accelerator cash BOM, A–E/G | Base case costs, with **−7.0 to +5.5 points** of package ASP. | **$138.50 / $105.12** | Higher contracted HBM and advanced packaging costs would raise it. Improved yields and competing supply would lower it. | Micron price floors and new packaging, and NVIDIA’s reported margin change with full systems. [Micron FY2026 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) · [NVIDIA FY2026 Form 10-K, Gross Profit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | **Kept.** Supplier and system economics point in both directions. |
| N3 | Recurring overhead, A–E/G | Base R&D and SG&A paths, with **−2.5 to +3.0 sales points**. | **$134.34 / $102.37** | Recurring porting, support and custom designs raise the ratio. Reuse and broader sales across the same engineering base lower it. | AMD’s expense leverage and the different operating structures of NVIDIA and Marvell. [AMD Q2 2026 slides, p. 11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000121/amdq22026earningsslidesf.htm) · [Marvell FY2026 Form 10-K, R&D](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm) · [NVIDIA FY2026 Form 10-K, operating expense ratios](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | **Kept.** AMD’s own progress and the peer range support the current case ordering. |
| N4 | EPYC ASP, A–E/G | Base 1.00× socket prices. **0.88–1.13×**. A and B are $3.55k and $3.85k at P10. | **$105.75 / $135.04** | Premium mix and stronger realized prices raise it. Portable workloads, Arm competition and broader use of lower-priced CPUs lower it. | Intel’s 54% server ASP rise was largely mix. AWS and Google show how quickly cloud price-performance changes. [Intel Q3 2026 Form 10-Q, Intel Products](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) · [AWS M8a launch](https://aws.amazon.com/blogs/aws/new-general-purpose-amazon-ec2-m8a-instances-are-now-available/) · [Google Axion](https://cloud.google.com/products/axion) | **Kept.** The evidence brackets mix and pricing power, with no comparable AMD realized ASP series. |
| N5 | Accelerator packages, A–E/G | Base 1.00× modeled packages. **0.72–1.25×**. A and B are 10.71m and 6.20m at P10. | **$109.65 / $128.88** | Accepted commercial fleet deliveries and funded renewals raise it. Duplicate announcements, delayed power and custom-chip deployment lower it. | Accepted AMD lab delivery, 72-package rack specifications and evidence of continued site construction. [AMD Microsoft validation](https://newsroom.amd.com/news/microsoft-running-workload-validation-amd-helios-rackscale-solution/) · [AMD Helios product specifications](https://www.amd.com/en/products/rackscale-solutions/helios.html) · [Applied Digital Q3 commitments](https://www.sec.gov/Archives/edgar/data/1839341/000183934126000030/R16.htm) | **Kept.** Hardware and customer validation have progressed. The pace of paid follow-on deployments remains unsettled. |

### Sensitivities

Each column changes one assumption at a time. With no new borrowing, existing notes still refinance and net incremental borrowing is zero. The last column freezes EBIT margin, capex, D&A and gross operating working-capital ratios at **P14 for A/B and P7 for C/D/E/G**. Terminal reinvestment still follows \(g/R\). Values are floored per share. All four F sensitivities still leave a shortfall to creditors.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $270.86 | $186.68 | $218.11 | $240.20 |
| B | $141.97 | $103.32 | $117.62 | $128.04 |
| C | $84.65 | $63.77 | $70.89 | $70.10 |
| D | $48.25 | $40.76 | $43.03 | $47.36 |
| E | $38.81 | $31.65 | $33.87 | $27.09 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |
| G | $77.76 | $59.17 | $65.53 | $65.78 |
| **Probability-weighted** | **$143.29** | **$102.84** | **$117.68** | **$126.83** |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Merchant Platform | 0.25 | $221.83 |
| B | Competitive Multisourcing | 0.35 | $119.58 |
| C | Closed Stacks | 0.15 | $72.54 |
| D | Compatibility Break | 0.08 | $44.10 |
| E | Foundry Disruption | 0.04 | $34.80 |
| F | Commitment Restructuring | 0.03 | $0.00 |
| G | Capacity Retrenchment | 0.10 | $66.98 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$119.81** |