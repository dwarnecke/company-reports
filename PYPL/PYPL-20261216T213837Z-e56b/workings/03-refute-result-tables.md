# PayPal Holdings common stock, December 16, 2026

USD billions except per-share values, ratios and probabilities. Sources retrieved 2026-12-16. Annual calculations and sensitivities are in `03-refute-recompute.ps1`. The schedule correction affects Wallet flywheel's terminal year only.

| B terminal item | Model | Refuted model |
|---|---:|---:|
| R | 12.00% | 9.52% |
| NOPAT reinvested | 25.00% | 31.51% |
| Revenue | 78.583 | 78.583 |
| Operating margin | 26.42% | 26.42% |
| NOPAT | 16.455 | 16.455 |
| Net income | 15.764 | 15.764 |
| Net investment | 4.114 | 5.185 |
| Net borrowing | 2.367 | 2.984 |
| Owner cash flow | 14.018 | 13.563 |
| Terminal value | 215.002 | 208.024 |
| Present value of terminal value | 86.598 | 83.788 |
| Present value of forecast owner cash flows | 51.370 | 51.370 |
| Excess assets | 8.255 | 8.255 |
| Per-share value | 177.20 | 173.80 |

| Angle | Story in December 2036 | Strongest evidence | Outcome |
|---|---|---|---|
| Trend | PayPal remains a large utility as pricing yields fall and higher volumes support sales. | Q3 TPV +6%, revenue and transaction margin dollars +2%, and active accounts +0.6%. [PayPal Q3 results, financial and operating highlights](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm) | A |
| Downside | Integrated competitors take the wallet default and some merchant processing, leaving a lower-margin utility. | Shopify reports Shop Pay at 46% of eligible holiday orders vs 39% on the restated basis a year before. [Shopify, BFCM, Shop Pay and methodology](https://www.shopify.com/news/bfcm-data-2026) | C, E only for insolvency |
| Attacker | Agents and platforms carry the customer credential and channel the payment to another network. | Google Pay direct checkout in U.S. YouTube ads and Stripe's competing integrations. [Google, Buy right from YouTube Ads and Onboard to UCP](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/) | C, F1 tests B's terminal premium |
| Break | Credit buyers withdraw or binding rules weaken wallet pricing and funding. | KKR's eligible purchase facility runs through March 2028, while CSSF limits designation of balances and the FCA is investigating. [KKR and PayPal, SEC exhibit](https://www.sec.gov/Archives/edgar/data/1633917/000119312525284822/d93754dex991.htm) [PayPal 10-Q, Liquidity](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm) [FCA announcement](https://www.fca.org.uk/news/press-releases/competition-act-1998-investigations) | A–D financing condition, D regulatory break, E settlement failure |
| Upside | Repeated wallet, debit and paid activity makes PayPal a spending habit at more merchants. | PayPal cites individual checkout and Pay Later cohorts with better growth and a multi-year underwriting horizon. [PayPal Q3 transcript, pp. 15–16](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Transcript.pdf#page=15) | B |
| Other | A bank expands PayPal’s financing options. Open instant rails compress consumer transfer fees. | PayPal applied for an industrial charter, and a possible 2029 digital euro would use open standards and allow PSP participation. [PayPal bank announcement](https://newsroom.paypal-corp.com/2025-12-15-PayPal-Submits-Applications-to-Establish-an-Industrial-Bank-to-Expand-Access-to-Financial-Services-for-U-S-Small-Businesses) [ECB, digital euro economic model and status](https://www.ecb.europa.eu/press/key/date/2026/html/ecb.sp261006~0da978f159.da.html) | A/B funding option, A/C/D fee condition |

| ID | Type | Finding | Disposition | Weighted effect |
|---|---|---|---|---:|
| F1 | Assumption | Actual merchant and wallet alternatives weaken the evidence for an above-hurdle return on new capital after P10 in B, despite narrower repeat preference today. | Partly confirmed, applied | −$0.68 |
| F2 | Assumption | Agent-channel competition, lender renewal, the bank and real-time rails do not require additional materially distinct outcomes on verified evidence. | Rejected | — |
| F3 | Assumption | The opening forecast, revenue sizing and margin and reinvestment fades reproduce, with deferred operating leverage in A and B. | Rejected | — |
| F4 | Assumption | September historical capital and shares reproduce, with December diluted shares and excess cash still estimated. | Rejected | — |
| F5 | Outside discrepancy | MarketScreener’s industry-data aggregation yields P1 net income $0.390bn above A and P2 $0.151bn below A, with unobservable prospective basis adjustments. | Rejected | — |
| F6 | Outside discrepancy | MarketScreener’s FY25 FCF is PayPal’s adjusted measure, with $0.847bn of held-for-sale loan timing adjustment. | Rejected | — |
| F7 | Outside discrepancy | The publicly relayed RBC and Susquehanna sell-side estimates differ in forecast basis, with no primary change to the 2027 spending plan. | Rejected | — |
| F8 | Outside discrepancy | Morningstar’s independent $80 conditional valuation and Moschovakis’s lower-quality $72.50 multiple estimate give lower values on materially different or unreconciled inputs. | Rejected | — |
| F9 | Outside discrepancy | The Axios/Bloomberg financial press lead concerning a takeover or asset sale adds no verified transaction to the research possibilities. | Rejected | — |

| Outcome | Original modeled value | Independent value before and after corrections |
|---|---:|---:|
| A Wallet coexistence | 105.65 | 105.65 |
| B Wallet flywheel | 177.20 | 177.20 → 173.80 |
| C Checkout displacement | 56.40 | 56.40 |
| D Mandatory unbundling | 50.67 | 50.67 |
| E Settlement failure | 0.00 | 0.00 |

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased MarketScreener | 35.843 | 4.614 | 5.59 |
| 1 | Weighted model | 35.082 | 4.159 | 5.04 |
| 1 | A Wallet coexistence | 35.466 | 4.224 | 5.12 |
| 2 | Rebased MarketScreener | 37.505 | 4.618 | 5.60 |
| 2 | Weighted model | 37.143 | 4.584 | 5.56 |
| 2 | A Wallet coexistence | 37.798 | 4.769 | 5.78 |

| Period | Net income gap, consensus less A | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +0.390 | Not computable | +0.045 | Not computable separately, basis plus margin +0.345 |
| 2 | −0.151 | Not computable | −0.037 | Not computable separately, basis plus margin −0.114 |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| B | 204.79 | 150.56 | 148.68 | 168.12 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Wallet coexistence | 0.45 | 105.65 |
| B | Wallet flywheel | 0.20 | 173.80 |
| C | Checkout displacement | 0.30 | 56.40 |
| D | Mandatory unbundling | 0.04 | 50.67 |
| E | Settlement failure | 0.01 | 0.00 |

Weighted fair value $101.25 per share, from the unrounded sum of the displayed values of $101.2493.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | B | 0.20 → 0.20 | 177.20 → 173.80 |
