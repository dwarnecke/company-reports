# Cleveland-Cliffs (NYSE: CLF) — Refutation

**Corrected probability-weighted fair value is $8.63 per common share as of December 16, 2026**, up from $8.59. Most of the change came from putting forecast cash flows into the actual December 16 periods. The six outcome probabilities remain unchanged. I also corrected the shared first-year tax allocation and the fourth-quarter opening bridge after finding more specific guidance in the company’s earnings call.

## Findings

### Independent challenge

I rebuilt the opening balance, forecast cash flows, balances, terminal reinvestment, and equity values from the filed amounts and the model’s operating drivers before reading analyst estimates. With the original conventions, the independent calculation reproduced all six published values and matched 15 fields in each of the 50 going-concern forecast years. The revised schedules also balance in every year. All sources cited below were retrieved December 16, 2026. [Independent PowerShell calculation](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-recompute.ps1), [Independent findings recorded before the outside review](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-independent.md).

- **Starting figures.** Treasury’s December 15 nominal 10-year par yield of 4.84% and Damodaran’s December 1 trailing-12-month adjusted-payout premium of 4.62% sum to **9.46%**. The September filing supports $7,712 million of funded principal, $7,645 million of carrying debt, $77 million cash, and $5,687 million common equity. The latest separately disclosed finance-lease liability adds a $402 million proxy. Adjusting for the $67 million principal-to-book difference and the $16 million MinnTac option gives $5,604 million of common operating funding. Adjusted capital independently reconciles to $13,718 million, and `L = $8,114m / $13,718m = 59.1485639306%`. The common denominator remains 570,584,966 October 20 shares plus the profitable quarter’s 2 million employee-plan increment, or **572.584966 million**. The December 11 ownership filing uses a June share count. The December 16 Form 4 records a secondary purchase, which does not add to issuer shares. The $77 million operating cash floor and the September option mark remain estimates of December conditions. [U.S. Treasury, Data Center, December 15 CMT table](https://home.treasury.gov/?trk=organization_guest_main-feed-card-text), [Aswath Damodaran, December 1 Equity Risk Premiums entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), [Cliffs September 2026 Form 10-Q, cover, balance sheet and Notes 7, 12, 16–17](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs FY2025 Form 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Slate Path December 11 Schedule 13G, Item 4](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings/content/0000919574-26-008454/primary_doc.html), [December 16 Form 4, Table I](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings/content/0000764065-26-000127/wk-form4_1797430663.html).
- **Outcomes and probabilities.** A remains the residual operating path when the catalysts for B through F do not govern the economics. I tested overlapping catalysts by asking which one drives cash flow. A creditor process takes precedence in E. A lasting import-policy change, sustained lost automotive awards, a financed expansion, and civilian electrical-steel substitution each have a distinct mechanism. Nucor expects first production from its 3-million-ton West Virginia sheet mill in Q1 2027, and Hyundai-POSCO’s Louisiana mill targets 2.7 million metric tons and 2029 production. Those projects support C as a distinct risk. Initial mill production gives limited evidence about the timing of qualified customer awards. The Cliffs-POSCO memorandum remains subject to definitive terms. A stake sale that reduces debt without adding tonnage is a possible financing development within a continuing outcome. A booked divestiture or a negotiated transfer of operating earnings would give it a measurable effect. The filing still describes rare earths as exploration requiring technical and economic studies. [Cliffs September 2026 Form 10-Q, MD&A, POSCO and rare earths](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Nucor, Low-Carbon Automotive Steel, Innovations and Future Facilities](https://nucor.com/article/low-carbon-automotive-steel/), [Hyundai Motor Group, September 4 Louisiana project announcement](https://www.hyundaimotorgroup.com/en/news/hyundai-steel-celebrates-louisiana-eaf-steel-mill-project-launch-driving-growth-for-us-manufacturing).
- **Stelco enforcement.** A court can order divestiture under §40 of the Investment Canada Act after the statutory conditions are satisfied. The reporting surfaced on a December-dated page points back to the October demand. Cliffs subsequently announced a recall of 175 Hamilton workers beginning December 1. I found no current court order or confirmed divestiture process. The legal and labor constraint belongs in the Canadian operating and trade assumptions on the evidence available. The company filing and release lists covered the valuation-date morning. The new Form 4 was the only same-day issuer-related filing I found that was relevant to checking the model inputs. [Investment Canada Act, §§39–40](https://laws-lois.justice.gc.ca/eng/acts/I-21.8/section-40.html), [Canadian House of Commons, October 28 Hansard, Stelco exchange](https://publications.gc.ca/collections/collection_2026/parl/x3/X3-451-157-eng.pdf#page=12), [Cliffs, November 13 Hamilton recall](https://www.clevelandcliffs.com/investors/news-events/press-releases/detail/708/stelco-to-recall-hamilton-workforce-in-response-to-improved), [Cliffs SEC filings list](https://www.clevelandcliffs.com/investors/sec-filings/all-sec-filings).
- **Moat and reinvestment.** Automotive qualification supports existing high-spec programs through their award cycles. New domestic finishing and metallurgy capacity limits its durability after rebids. The GOES barrier is narrower than total electrical and stainless output, and imports or alternative core materials can bypass it on eligible applications. The additional procurement evidence discussed below strengthens the time-boxed portion of that barrier. It leaves **`R = r = 9.46%`** in each terminal case. Terminal reinvestment is **26.4271% of terminal NOPAT**, calculated from `g = 2.50%` and `R = 9.46%`. For example, A reinvests $293.5 million on $1,110.5 million of terminal NOPAT. Historical operating returns and current qualification evidence support keeping competitive operating margins even with `R` set at the required return. [Cliffs FY2025 Form 10-K, Items 1–2 and Item 8](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [U.S. DOE, Distribution Transformers, final rule and 2026 request for information](https://www.energy.gov/cmei/buildings/distribution-transformers), [Nucor, West Virginia plant and automotive capabilities](https://nucor.com/article/low-carbon-automotive-steel/).
- **Operating economics and funding.** B earns roughly $1.69 billion more P10 EBIT on $7.60 billion more revenue than A, a **22% incremental EBIT margin**. Its modeled variable spread and loading have to deliver that result, and its peak debt is $10.36 billion. C requires about $1.48 billion of P10 fixed-site savings relative to A for the smaller footprint. Neither is established by an executed operating plan. Cliffs’ disclosures support plant consolidation and incremental capacity as mechanisms, while the amounts remain conditional. Modeled undiscounted owner contributions in negative cash-flow years are $1.69 billion in A, $2.43 billion in B, $3.61 billion in C, $6.43 billion in D and $1.81 billion in F. The September $3.169 billion undrawn ABL capacity is subject to collateral and a springing coverage test. It gives evidence of opening liquidity. The model relies on cash from owners and refinancing through the downturn, particularly in C and D. D stays negative before the equity floor even with that support. E’s $7.188 billion estimated gross recovery is below $8.114 billion of debt and finance leases alone. The common recovery remains zero. [Cliffs September 2026 Form 10-Q, Note 7 and MD&A Liquidity](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs amended ABL agreement, §7](https://www.sec.gov/Archives/edgar/data/764065/000076406524000206/clf-202493010xqex103.htm), [Cliffs FY2025 Form 10-K, operating footprint and Notes 2 and 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm).

### Outside views

I ranked the evidence by what it could establish. Company filings, the issuer’s earnings-call transcript, government contracts and rival project disclosures establish the underlying facts. Named sell-side research is useful for identifying different operating assumptions, although I could access public reporting of the Goldman Sachs, Jefferies, B. Riley and Barclays notes rather than their full models. I found the original S&P Ratings article listing and used the published summary for its forecast discussion. Dated consensus aggregators provide estimates with visible fiscal periods but incomplete metric definitions. Independent credit commentary, trade blogs and AI summaries supplied leads, which I checked against the applicable filing or government record.

**Pricing and deleveraging.** Goldman’s December 15–16 view puts U.S. HRC at $1,382 per net ton for FY2027 and $1,180 in FY2028, versus implied A benchmarks of about $1,111 and $1,116 before grade and contract adjustments. Goldman’s view draws on stronger nonresidential demand, restricted imports and long lead times. World Steel Dynamics’ December 16 canvass also found a tight spot market, and identified returning capacity and imports as sources of supply. Nucor’s Q1 2027 startup is documented, while its shipment ramp and competitive effect are still estimates. The evidence supports higher near-term prices as a possibility. It does not establish the annual Cliffs contract realization at Goldman’s spot benchmark. Jefferies expects faster deleveraging, and the public account of S&P’s November credit update puts 2027 ratings-adjusted EBITDA near $3 billion. B. Riley’s reported revised figure is $3.1 billion of adjusted EBITDA. The model’s FY2027 normalized EBITDA after SBC is about $3.28 billion. These are fiscal-year earnings or credit measures. Their public extracts provide no matching 10-year owner-cash-flow schedules, diluted denominators or discount rates for a per-share comparison. Cliffs expects to use contracted property-sale proceeds to reduce debt, with some closing extensions discussed. The amount and actual closing dates remain unverified. I left those receipts out of the December debt bridge. [Investing.com, Sam Boughedda, Goldman note coverage, December 16](https://www.investing.com/news/stock-market-news/goldman-upgrades-clevelandcliffs-says-steel-pricing-cycle-has-further-to-run-5090476), [Investing.com, Jefferies, B. Riley and Barclays coverage](https://ca.investing.com/news/stock-market-news/jefferies-upgrades-clevelandcliffs-stock-rating-to-buy-on-steel-strength-93CH-4992536), [S&P Global Ratings, November research update listing](https://www.spglobal.com/ratings/en/regulatory/article/-/view/type/HTML/id/3662828), [FT Mercati, November 18 S&P research summary](https://www.ftmercati.com/en/cleveland-cliffs-outlook-revised-to-positive-on-expected-deleveraging-s-p-affirm-217418.html), [World Steel Dynamics, December 16 HRC canvass](https://www.worldsteeldynamics.com/usa-hrc-above-1400-ton-nucor-lifts-mbq-by-40-ton/), [Cliffs October 19 earnings-call transcript, pp. 10–11](https://openfilings.org/companies/us/CLF/transcripts/55eb2684-9981-4695-8a21-13a0cf062743).

**Customer commitments.** The contract terms discussed in the October call are more protective than the September 10-Q’s general statement that contracts usually leave quantities to purchase orders. Management described take-or-pay minimums in some renewals, with negotiated thresholds and limited disclosed coverage for automotive programs. This improves near-term visibility and leaves minimum tonnage, deficiency payments and expiration schedules unquantified. Separately, the Defense Logistics Agency’s **sole-source GOES award has a $400 million ceiling, a September 8, 2030 completion date and no option periods**. The award was made in September 2025 and publicly listed in July 2026. This is evidence of a specific federally protected order channel. I include that channel in existing GOES demand. The ceiling supplies neither an incremental revenue amount nor a basis for extending the barrier beyond P10. F’s substitution shock applies to civilian demand and allows performance of existing federal orders. Its operating trigger and resolution remain qualified substitute materials or cores taking recurring commercial orders by 2031–32. [Cliffs September 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs October 19 earnings-call transcript, pp. 8–9 and 13](https://openfilings.org/companies/us/CLF/transcripts/55eb2684-9981-4695-8a21-13a0cf062743), [U.S. Department of War, July 1 contract awards, SP8000-25-D-0008](https://www.war.gov/serve-from-netstorage/News/Contracts/Contract/Article/4531882/contracts-for-july-1-2026/index.html), [Cleveland-Cliffs 2025 Sustainability Report, Electrical Steel, p. 19](https://www.clevelandcliffs.com/_assets/_904405b2b262e8b0d6d17a215fa19780/clevelandcliffs/db/1188/12026/file/CLF_SustainabilityReport_2025.pdf#page=19).

**Trailing basis.** Aephel’s roughly 9.8× net leverage is reproducible on carrying debt less cash divided by filed EBIT plus D&A, about `$7,568m / $770m`. The model research’s 7.85× uses face debt less cash and the issuer’s adjusted EBITDA, `$7,635m / $972m`. The two measures have a different denominator and debt basis. Simply Wall St displays a $464 million trailing earnings loss. Filed common net income rolls to **−$473 million** from `−1,478 − 230 + 1,235`, and trailing revenue is **$20,073 million**. I used the filed figures for the factual comparison. [Aephel, December 2 credit deep dive, Liquidity and Profitability](https://www.aephel.com/research/corporate-credit/cleveland-cliffs-inc), [Simply Wall St, Future Growth, December 15 data](https://simplywall.st/stocks/us/materials/nyse-clf/cleveland-cliffs/future), [Cliffs September 2026 Form 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Cliffs FY2025 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm).

### Consensus reconciliation

I used MarketScreener’s December 16 retrieval of full fiscal-year revenue and net income, with FY2027 at **$23,773 million and $1,494 million** and FY2028 at **$22,959 million and $614.5 million**. P1 adds 15/92 of Q4 2026 and removes 15/92 of Q4 2027, using published quarterly estimates of $5,663 million/$262 million and $5,603 million/$182 million, respectively. P2 uses the 15-day Q4 2027 stub plus 351/366 of FY2028. I used a daily proxy for the FY2028 boundary because a Q4 2028 forecast was unavailable. Rebased EPS is rebased net income divided by 572.584966 million. MarketScreener’s separately published EPS series would calendarize to about $2.58 and $1.62. Those figures cannot be reconciled to its net income series at the common denominator, so the consensus table uses the net-income series consistently. [MarketScreener, Annual and Quarterly Results, revenue, net income and EPS rows](https://www.marketscreener.com/quote/stock/CLEVELAND-CLIFFS-INC-37488524/calendar/), [MarketScreener, Projected Income Statement, FY2027–28 net income](https://www.marketscreener.com/quote/stock/CLEVELAND-CLIFFS-INC-37488524/finances/).

Consensus has lower net income than A by **$167.9 million in P1** and **$1,098.8 million in P2**. The scale component is **+$27.8 million** and **−$86.5 million**, respectively, using A’s own net margin. The remaining combined basis and margin differences are **−$195.7 million** and **−$1,012.4 million**. The filing quantifies historical items that can differ across bases, including $192 million of non-service pension credits, $37 million of MinnTac remeasurement expense and $32 million of noncontrolling income in 9M2026. The consensus source does not provide comparable forward amounts or an itemized bridge from book to cash tax. A separate basis and margin split is therefore not computable. The share-count adjustment affects EPS only. For the weighted operating comparison I use A as an explicit pre-trigger proxy for E in P1–2, because E has a recovery schedule and its modeled event is in P3. Conditional on the five published going concerns, P2 revenue and net income are $24,009.2 million and $1,675.1 million. Neither diagnostic enters the DCF. [Cliffs September 2026 Form 10-Q, statements of operations and Notes 8, 12 and 17](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/CLEVELAND-CLIFFS-INC-37488524/finances/), [Consensus calculations](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-consensus.ps1).

## Corrections and revised schedules

1. **F1 — Period timing.** P2–10 now include the last 15 days of the preceding fiscal year and the elapsed portion of the ending fiscal year, with leap years in the fractions. Closing working capital uses the applicable fiscal run-rate drivers at the December 16 close. This changes the allocation of revenue, capital spending, taxes and interest between adjacent periods. It preserves the operating assumptions in each fiscal driver vector.
2. **F2 — Shared P1 taxes.** I use the common 10.5% Canadian taxable-income allocation across all five P1 operating cases. C and D use their differentiated allocations from P2, when their operating paths diverge.
3. **F3 — Q4 working capital.** I replaced the unsupported $180 million full-quarter release with neutral working capital, management’s stated base expectation. The modeled pre-date sweep falls from $405.9 million to **$255.2 million** and modeled December 16 debt rises from $7,708.1 million to **$7,858.8 million**. P1 working-capital investment falls from $538 million to $387 million, since collections previously attributed to the pre-date bridge remain in the opening balance. The P1 net borrowing and future interest changes explain the small net value effect.
4. **F4 — Q4 realized price.** I replaced $1,250 with **$1,227 per net ton**, the midpoint of the stated $45–$55 increase on $1,177. This reduces full-quarter revenue by $92.46 million and P1 revenue by $15.08 million. I reduce the residual quarter operating cost by the same amount to preserve the $717.5 million normalized EBITDA estimate, which is anchored to the company’s $715 million adjusted guidance. The residual is a calibration of the quarter’s undisclosed cost split. It creates no earnings or valuation change. Corrected P1 revenue is **$23,394 million** and EBITDA is **$3,263 million**, against $5,612 million of Q3 reported quarterly revenue and $612 million of Q3 adjusted EBITDA. P1 assumes the new contract book and seasonal Q4 freight, mix and maintenance. Its $979 million capex is consistent with the filing’s approximately $1 billion next-12-month cash spending expectation. [Cliffs Q3 2026 Results, Steelmaking and Outlook](https://www.sec.gov/Archives/edgar/data/764065/000076406526000112/clf-202609308xkex991.htm), [Cliffs Q3 earnings-call transcript, pp. 10–11](https://openfilings.org/companies/us/CLF/transcripts/55eb2684-9981-4695-8a21-13a0cf062743), [Cliffs September 2026 Form 10-Q, MD&A Investing Activities](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm).

The corrected P5/P10 revenue pairs in billions are **$21.53/$24.79** for A, **$26.02/$32.39** for B, **$16.36/$18.12** for C, **$17.76/$20.13** for D and **$21.26/$24.13** for F. The largest absolute size gap is 1.81%, in B P5. The annual fiscal downturn drivers are unchanged. On the corrected valuation periods, P4 revenue is 71.8%, 72.7%, 68.3%, 64.7% and 71.3% of P2 for A/B/C/D/F, respectively. I reran the pre-fade test at P7 for all five going concerns. A’s margin rises from 5.26% in P7 to 5.80% in P10, and B’s from 8.29% to 9.64%. The hold test lowers B by about $4.01 per share, the largest fade exposure. [Research size and cycle tables](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/01-research.md), [Corrected full operating and balance-sheet schedules](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-schedules.csv).

The amended schedules below use USD millions, rounded. The complete driver, segment, cash flow and operating balance schedules are in the linked workings. A negative investment releases cash. A negative borrowing figure is a repayment.

### A. Core Renewal

| P | Revenue | EBIT | Interest | Tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Borrowing | Owner CF | Capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23394 | 2290 | 558 | 58 | 1675 | 973 | 979 | 387 | -36 | 211 | 1529 | 14085 | 8070 | 6014 |
| 2 | 24147 | 2366 | 581 | 67 | 1718 | 1001 | 1114 | 131 | -117 | 75 | 1666 | 14212 | 8146 | 6067 |
| 3 | 20484 | 162 | 602 | 0 | -440 | 1005 | 1058 | -461 | -92 | -296 | -235 | 13712 | 7849 | 5862 |
| 4 | 17328 | -1188 | 588 | 0 | -1777 | 1016 | 906 | -708 | 20 | -471 | -1451 | 12914 | 7378 | 5536 |
| 5 | 21532 | 908 | 539 | 14 | 354 | 1028 | 866 | 612 | 83 | 316 | 136 | 13448 | 7694 | 5755 |
| 6 | 22456 | 1119 | 554 | 21 | 544 | 1047 | 1028 | 124 | 66 | 101 | 475 | 13619 | 7795 | 5824 |
| 7 | 23114 | 1215 | 554 | 23 | 638 | 1057 | 1054 | 108 | 56 | 96 | 572 | 13780 | 7890 | 5890 |
| 8 | 23701 | 1305 | 560 | 44 | 701 | 1075 | 1077 | 93 | 47 | 84 | 643 | 13923 | 7974 | 5948 |
| 9 | 24242 | 1379 | 566 | 140 | 673 | 1090 | 1099 | 87 | 44 | 83 | 616 | 14063 | 8057 | 6006 |
| 10 | 24792 | 1439 | 572 | 152 | 715 | 1106 | 1126 | 90 | 42 | 90 | 652 | 14216 | 8148 | 6068 |

### B. Partner Expansion

| P | Revenue | EBIT | Interest | Tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Borrowing | Owner CF | Capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23394 | 2290 | 558 | 58 | 1675 | 973 | 979 | 387 | -36 | 211 | 1529 | 14085 | 8070 | 6014 |
| 2 | 24269 | 2389 | 581 | 68 | 1739 | 1001 | 1148 | 152 | -117 | 108 | 1665 | 14267 | 8178 | 6089 |
| 3 | 20854 | 73 | 612 | 0 | -539 | 1024 | 1318 | -405 | -92 | -120 | -456 | 14064 | 8058 | 6006 |
| 4 | 17643 | -1470 | 620 | 0 | -2089 | 1074 | 1488 | -715 | 20 | -166 | -1975 | 13784 | 7892 | 5892 |
| 5 | 26020 | 1678 | 593 | 36 | 1049 | 1169 | 1696 | 1285 | 83 | 1121 | 275 | 15679 | 9013 | 6666 |
| 6 | 27880 | 2092 | 667 | 48 | 1376 | 1226 | 1686 | 248 | 66 | 458 | 1060 | 16453 | 9471 | 6982 |
| 7 | 29404 | 2437 | 692 | 271 | 1474 | 1283 | 1551 | 238 | 56 | 332 | 1245 | 17015 | 9803 | 7211 |
| 8 | 30528 | 2742 | 716 | 444 | 1582 | 1330 | 1488 | 166 | 47 | 220 | 1430 | 17386 | 10023 | 7363 |
| 9 | 31482 | 2958 | 732 | 548 | 1679 | 1363 | 1469 | 147 | 44 | 176 | 1557 | 17683 | 10199 | 7485 |
| 10 | 32393 | 3124 | 745 | 588 | 1791 | 1400 | 1491 | 143 | 42 | 164 | 1678 | 17960 | 10362 | 7598 |

### C. Domestic Displacement

| P | Revenue | EBIT | Interest | Tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Borrowing | Owner CF | Capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23394 | 2290 | 558 | 58 | 1675 | 973 | 979 | 387 | -36 | 211 | 1529 | 14085 | 8070 | 6014 |
| 2 | 23840 | 2314 | 589 | 63 | 1663 | 1001 | 1105 | 75 | -112 | 40 | 1635 | 14152 | 8110 | 6042 |
| 3 | 19467 | -90 | 631 | 0 | -721 | 981 | 995 | -581 | -49 | -364 | -469 | 13536 | 7746 | 5790 |
| 4 | 16285 | -1279 | 649 | 0 | -1928 | 947 | 793 | -710 | 99 | -453 | -1615 | 12770 | 7293 | 5478 |
| 5 | 16363 | -40 | 620 | 0 | -660 | 857 | 680 | -68 | 177 | -40 | -632 | 12702 | 7252 | 5450 |
| 6 | 16707 | 242 | 610 | 0 | -368 | 834 | 805 | 46 | 118 | 79 | -423 | 12836 | 7332 | 5505 |
| 7 | 17035 | 396 | 602 | 1 | -207 | 813 | 810 | 49 | 92 | 82 | -263 | 12975 | 7414 | 5561 |
| 8 | 17358 | 507 | 608 | 5 | -105 | 821 | 818 | 47 | 68 | 66 | -151 | 13087 | 7480 | 5607 |
| 9 | 17732 | 618 | 613 | 8 | -3 | 821 | 828 | 57 | 59 | 73 | -53 | 13210 | 7553 | 5657 |
| 10 | 18118 | 750 | 619 | 12 | 118 | 826 | 837 | 56 | 52 | 71 | 70 | 13329 | 7623 | 5706 |

### D. Trade Reset

| P | Revenue | EBIT | Interest | Tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Borrowing | Owner CF | Capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23394 | 2290 | 558 | 58 | 1675 | 973 | 979 | 387 | -36 | 211 | 1529 | 14085 | 8070 | 6014 |
| 2 | 23561 | 2142 | 589 | 54 | 1500 | 1001 | 1105 | 37 | -112 | 17 | 1488 | 14113 | 8087 | 6026 |
| 3 | 18732 | -634 | 621 | 0 | -1255 | 995 | 1028 | -633 | -78 | -401 | -978 | 13436 | 7686 | 5749 |
| 4 | 15238 | -2031 | 629 | 0 | -2660 | 982 | 824 | -743 | 54 | -500 | -2314 | 12590 | 7186 | 5404 |
| 5 | 17762 | -313 | 582 | 0 | -895 | 954 | 719 | 339 | 127 | 137 | -990 | 12821 | 7323 | 5498 |
| 6 | 18394 | -102 | 586 | 0 | -688 | 944 | 864 | 85 | 101 | 63 | -732 | 12928 | 7386 | 5542 |
| 7 | 18847 | 70 | 584 | 0 | -514 | 937 | 889 | 67 | 79 | 58 | -554 | 13025 | 7444 | 5582 |
| 8 | 19332 | 229 | 588 | 0 | -359 | 944 | 912 | 71 | 63 | 61 | -401 | 13128 | 7504 | 5624 |
| 9 | 19723 | 357 | 593 | 0 | -236 | 947 | 932 | 57 | 54 | 57 | -276 | 13225 | 7561 | 5663 |
| 10 | 20128 | 463 | 597 | 2 | -136 | 951 | 956 | 61 | 52 | 70 | -185 | 13343 | 7632 | 5712 |

### F. Electrical Substitution

| P | Revenue | EBIT | Interest | Tax | Common NI | D&A | Capex | W/C inv. | Other inv. | Borrowing | Owner CF | Capital | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23394 | 2290 | 558 | 58 | 1675 | 973 | 979 | 387 | -36 | 211 | 1529 | 14085 | 8070 | 6014 |
| 2 | 24147 | 2366 | 581 | 67 | 1718 | 1001 | 1114 | 131 | -117 | 75 | 1666 | 14212 | 8146 | 6067 |
| 3 | 20484 | 162 | 602 | 0 | -440 | 1005 | 1058 | -461 | -92 | -296 | -235 | 13712 | 7849 | 5862 |
| 4 | 17223 | -1265 | 588 | 0 | -1853 | 1016 | 906 | -722 | 25 | -477 | -1524 | 12906 | 7373 | 5533 |
| 5 | 21258 | 721 | 553 | 9 | 159 | 1028 | 852 | 590 | 96 | 302 | -50 | 13416 | 7675 | 5741 |
| 6 | 22077 | 894 | 568 | 14 | 312 | 1047 | 1009 | 110 | 78 | 88 | 251 | 13566 | 7763 | 5802 |
| 7 | 22659 | 978 | 567 | 16 | 395 | 1057 | 1034 | 96 | 64 | 81 | 338 | 13703 | 7844 | 5859 |
| 8 | 23171 | 1056 | 573 | 18 | 465 | 1075 | 1057 | 81 | 52 | 68 | 418 | 13818 | 7913 | 5906 |
| 9 | 23646 | 1114 | 578 | 20 | 516 | 1090 | 1079 | 77 | 47 | 67 | 470 | 13932 | 7980 | 5952 |
| 10 | 24135 | 1167 | 583 | 79 | 505 | 1106 | 1106 | 80 | 45 | 74 | 454 | 14057 | 8054 | 6003 |

### Revised terminal values

| ID | Explicit PV | Terminal PV | Terminal NOPAT | Interest | Cash tax | Common NI | Net investment | Net borrowing | Owner CF | Terminal value at P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3112 | 3230 | 1110 | 578 | 222 | 675 | 293 | 174 | 555 | 7975 |
| B | 4580 | 9198 | 2411 | 756 | 604 | 1841 | 637 | 377 | 1581 | 22712 |
| C | 422 | 61 | 578 | 625 | 70 | 73 | 153 | 90 | 11 | 152 |
| D | -1460 | -1030 | 357 | 603 | 10 | -138 | 94 | 56 | -177 | -2543 |
| F | 2435 | 2098 | 900 | 588 | 150 | 458 | 238 | 141 | 361 | 5181 |

## Findings table

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | P2–10 used whole fiscal years in place of the stated December 16 periods. [Original timing and independent recomputation](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-recompute.ps1) | Confirmed, applied | +$0.03625 |
| F2 | Calculation error | C and D used different Canadian tax allocations in the otherwise identical P1. [Original drivers and revised tax calculation](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-recompute.ps1) | Confirmed, applied | −$0.00067 |
| F3 | Outside discrepancy | Cliffs’ Q3 call, primary management evidence, guided to neutral Q4 working capital where the bridge assumed a $180 million release. [Cliffs call, p. 11](https://openfilings.org/companies/us/CLF/transcripts/55eb2684-9981-4695-8a21-13a0cf062743) | Confirmed, applied | +$0.00312 |
| F4 | Outside discrepancy | Cliffs’ Q3 call, primary management evidence, supports $1,227 Q4 realization with the aggregate EBITDA guide held. [Cliffs call, p. 10](https://openfilings.org/companies/us/CLF/transcripts/55eb2684-9981-4695-8a21-13a0cf062743) | Confirmed, applied | $0.00 |
| F5 | Outside discrepancy | The DLA award, primary procurement evidence, establishes time-boxed federal GOES demand through September 2030, with $400 million as the ceiling. [U.S. Department of War, July 1 contracts](https://www.war.gov/serve-from-netstorage/News/Contracts/Contract/Article/4531882/contracts-for-july-1-2026/index.html) | Confirmed, applied to GOES scope | $0.00 |
| F6 | Outside discrepancy | Cliffs’ Q3 call, primary management evidence, describes take-or-pay minimums on some renewals with undisclosed eligible volume. [Cliffs call, pp. 8–9 and 13](https://openfilings.org/companies/us/CLF/transcripts/55eb2684-9981-4695-8a21-13a0cf062743) | Confirmed, applied to contract assessment | $0.00 |
| F7 | Assumption | Rival projects, the POSCO memorandum and the Stelco recall support multiple paths, with insufficient evidence for a new dominant outcome or a probability change. [Cliffs Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm), [Nucor project](https://nucor.com/article/low-carbon-automotive-steel/), [Cliffs Stelco recall](https://www.clevelandcliffs.com/investors/news-events/press-releases/detail/708/stelco-to-recall-hamilton-workforce-in-response-to-improved) | Rejected | — |
| F8 | Outside discrepancy | Goldman Sachs, sell-side research reported by Investing.com, assumes a higher FY2027–28 HRC curve that lacks a matching annual Cliffs contract realization. [Goldman coverage, December 16](https://www.investing.com/news/stock-market-news/goldman-upgrades-clevelandcliffs-says-steel-pricing-cycle-has-further-to-run-5090476) | Rejected | — |
| F9 | Outside discrepancy | Jefferies and S&P, sell-side and credit views available through public coverage, expect deleveraging without establishing December property-sale proceeds or a funded debt schedule. [Jefferies coverage](https://ca.investing.com/news/stock-market-news/jefferies-upgrades-clevelandcliffs-stock-rating-to-buy-on-steel-strength-93CH-4992536), [S&P research summary](https://www.ftmercati.com/en/cleveland-cliffs-outlook-revised-to-positive-on-expected-deleveraging-s-p-affirm-217418.html) | Rejected | — |
| F10 | Outside discrepancy | Aephel, independent credit commentary, uses a trailing leverage basis that reconciles to carrying debt and EBIT plus D&A. [Aephel credit deep dive](https://www.aephel.com/research/corporate-credit/cleveland-cliffs-inc), [Cliffs September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) | Rejected as a model error | — |
| F11 | Outside discrepancy | Simply Wall St, a data aggregator, displays a $464 million trailing earnings loss where the filed parent-income roll gives $473 million. [Simply Wall St future results](https://simplywall.st/stocks/us/materials/nyse-clf/cleveland-cliffs/future), [Cliffs FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm), [Cliffs September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm) | Confirmed, applied to the outside comparison | $0.00 |
| F12 | Outside discrepancy | MarketScreener, a consensus aggregator, implies materially lower P2 earnings and provides no itemized basis bridge to the owner model. [MarketScreener annual and quarterly results](https://www.marketscreener.com/quote/stock/CLEVELAND-CLIFFS-INC-37488524/calendar/) | Rejected as a DCF change | — |

## Workings

The independent original-settings column reproduces the model as published. Values include the equity floor.

| Outcome | Modeled value | Independently reproduced, original settings | Recomputed after corrections |
|---|---:|---:|---:|
| A. Core Renewal | $11.04 | $11.04 | $11.10 |
| B. Partner Expansion | $24.09 | $24.09 | $24.09 |
| C. Domestic Displacement | $0.82 | $0.82 | $0.87 |
| D. Trade Reset | $0.00 | $0.00 | $0.00 |
| E. Creditor Restructuring | $0.00 | $0.00 | $0.00 |
| F. Electrical Substitution | $7.87 | $7.87 | $7.95 |

## Consensus

Revenue and net income are USD millions. EPS uses the run’s common diluted denominator. The weighted diagnostic uses A for E’s pre-trigger years only.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, rebased | 23,782.8 | 1,507.0 | $2.63 |
| 1 | Probability-weighted operating diagnostic | 23,394.1 | 1,674.9 | $2.93 |
| 1 | A. Core Renewal | 23,394.1 | 1,674.9 | $2.93 |
| 2 | Consensus, rebased | 22,931.6 | 619.0 | $1.08 |
| 2 | Probability-weighted operating diagnostic | 24,016.1 | 1,677.3 | $2.93 |
| 2 | A. Core Renewal | 24,147.2 | 1,717.8 | $3.00 |

## Gaps

Consensus minus A, USD millions. The stated residual is the combined amount left after scale.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | −167.9 | Not computable. Forward pension, derivative, minority and tax adjustments are undisclosed. | +27.8 | Not computable separately. Combined basis and margin **−195.7**. |
| 2 | −1,098.8 | Not computable for the same reason. | −86.5 | Not computable separately. Combined basis and margin **−1,012.4**. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | $12.69 | $9.88 | $9.28 | $9.99 |
| B | $28.61 | $20.66 | $19.56 | $20.08 |
| C | $0.70 | $1.00 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $8.93 | $7.18 | $6.48 | $6.91 |

## Change log

Sub-cent changes are included where the underlying value moved. D’s unfloored figures show the movement through the zero floor. F4 changed revenue presentation and left all per-share values unchanged.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---|
| F1 | A | 0.40 → 0.40 | $11.04 → $11.09 |
| F1 | B | 0.15 → 0.15 | $24.09 → $24.07 |
| F1 | C | 0.20 → 0.20 | $0.82 → $0.89 |
| F1 | D | 0.15 → 0.15 | $0.00 → $0.00, unfloored −$4.40 → −$4.30 |
| F1 | F | 0.05 → 0.05 | $7.87 → $7.94 |
| F2 | C | 0.20 → 0.20 | $0.89 → $0.89 |
| F2 | D | 0.15 → 0.15 | $0.00 → $0.00, unfloored −$4.30 → −$4.31 |
| F3 | A | 0.40 → 0.40 | $11.09 → $11.10 |
| F3 | B | 0.15 → 0.15 | $24.07 → $24.09 |
| F3 | C | 0.20 → 0.20 | $0.89 → $0.87 |
| F3 | D | 0.15 → 0.15 | $0.00 → $0.00, unfloored −$4.31 → −$4.32 |
| F3 | F | 0.05 → 0.05 | $7.94 → $7.95 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core Renewal | 0.40 | $11.10 |
| B | Partner Expansion | 0.15 | $24.09 |
| C | Domestic Displacement | 0.20 | $0.87 |
| D | Trade Reset | 0.15 | $0.00 |
| E | Creditor Restructuring | 0.05 | $0.00 |
| F | Electrical Substitution | 0.05 | $7.95 |

**Weighted fair value is $8.63 per share.** The probabilities sum to exactly 1.00. The sum from the printed outcomes is $8.6250, which rounds half up to $8.63. The unrounded model produces $8.62678. The JSON array parses and repeats the six rows. [Decimal and JSON verification](/C:/Users/Dylan/projects/company-reports/CLF/CLF-20261216T161538Z-940d/workings/03-refute-consensus.ps1).

```json
[
  {"name": "Core Renewal", "probability": 0.40, "fair_value": 11.10},
  {"name": "Partner Expansion", "probability": 0.15, "fair_value": 24.09},
  {"name": "Domestic Displacement", "probability": 0.20, "fair_value": 0.87},
  {"name": "Trade Reset", "probability": 0.15, "fair_value": 0.00},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00},
  {"name": "Electrical Substitution", "probability": 0.05, "fair_value": 7.95}
]
```