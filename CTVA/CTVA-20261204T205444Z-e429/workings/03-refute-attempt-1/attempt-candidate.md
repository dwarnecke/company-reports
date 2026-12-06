# Corteva refutation

**Corrected probability-weighted fair value is $12.96 per CTVA share as of December 4, 2026.** The largest correction was the opening cash bridge. Corteva’s CFO expected a fourth-quarter cash outflow and about $1.5 billion of year-end gross cash. The prior bridge projected a cash build. I also incorporated two disclosed obligations, used the filed amortization schedule for existing intangibles, and revised Registration Loss using Corteva’s disclosure of Enlist sales. The seven outcome probabilities remain in place.

## Findings

### What the independent rebuild established

I rebuilt the revenue drivers, operating costs, financing, cash flows and terminal calculations in a separate decimal PowerShell script. The rebuild reproduced the original unrounded values before I applied corrections. An exact recomputation caught a display error in E. Its original value was $20.924989, which rounds to $20.92. It also caught a discrepancy in the prior weighted display. The previously printed outcome rows sum to $13.9142, which rounds to $13.91. The original unrounded calculation of $13.91591 explains the published $13.92. [Independent rebuild](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/03-refute-recompute.ps1), [Original model results](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/02-model-results.md)

The security and valuation conventions check out. The December 3 Treasury par yield of 5.08% and Damodaran’s December 1 adjusted-payout premium of 4.62% add to `r = 0.0970`. The November 5 basic share count of 667.323 million plus 1.2 million incremental diluted shares gives the model’s 668.523 million proxy. September post-spin pro forma debt is $60 million short term plus $944 million long term. The operating capital convention gives `L = 1,004 / 13,445 = 7.4674600223%`. The exact December 4 diluted count and unrestricted cash by jurisdiction remain unavailable. [U.S. Treasury, December daily par yields, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202612&type=daily_treasury_yield_curve), [Federal Reserve H.15, December 4 release, 10-year row](https://www.federalreserve.gov/releases/h15/), [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Corteva September 10-Q, cover and EPS note](https://www.sec.gov/Archives/edgar/data/30554/000175567226000035/ctva-20260930.htm), [Corteva September pro forma, p. 3 and Note 4](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm)

P1 uses the 27 days remaining in fiscal Q4 2026 and fiscal 2027 through December 4. The modeled Q4 sales of $2.053 billion are within the CFO’s approximate $2 billion indication. The $169.5 million Q4 EBITDA input reproduces the midpoint of the $1.100–1.125 billion full-year range less the $943 million nine-month result. The latest Q3 pro forma sales and adjusted operating EBITDA were $1.591 billion and $222 million. Corrected A earns $891.9 million of P1 EBIT and $399.3 million of D&A, implying $1.291 billion of EBITDA on the model’s basis. That improvement requires more ordinary channel ordering and new-product contribution during 2027. Management gave a directional growth view and described the late-2026 headwinds. Its full-year adjusted EPS guide implies roughly $0.00–$0.04 for Q4 after the $0.76 nine-month result. That EPS measure excludes specified amortization and other items. A comparable fourth-quarter normalized net-income bridge is unavailable. [Corteva Q3 release, pp. 1–4](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm), [Corteva November 12 call, cash, pricing and Q4 sales Q&A, pp. 14–18](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3#page=14)

### Outcomes, moats and economics

- **Outcome structure.** A requires ordinary portfolio renewal. B requires incremental paid adoption across multiple platforms. C requires sustained competitive displacement after channel stocks normalize. D and F have different financing consequences, and E needs an implemented remedy that restores control and conveys economic rights. G requires the loss of material permitted uses. The cyclical decline remains inside every going concern. The December 3 JPML schedule placed the transfer motion in the group considered without oral argument. I found no published decision or subsequent filing through the December 4 retrieval cutoff that changes a legal trigger. A taxable separation remains a disclosed contingent risk. The signed tax agreement allocates liability, and there is no identified adverse tax determination to justify a new branch. [JPML December hearing amendment, MDL 2873 Dkt. 4685](https://www.jpml.uscourts.gov/sites/jpml/files/First%20Amendment%20to%20Hearing%20Session%20Order%20Filed_December%202026.pdf), [S.D. Indiana Dkt. 106, pp. 4–5 and order](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-2.pdf), [Corteva September 10-Q, separation risk factors](https://www.sec.gov/Archives/edgar/data/30554/000175567226000035/ctva-20260930.htm)
- **Moats and terminal returns.** Individual crop patents and data rights expire by product and jurisdiction. Management described three relevant products with some rights expiring in late 2027, some protection continuing into 2032–33, and roughly $600–900 million of revenue across the three. That is exposed revenue over a period, with erosion and replacements to estimate. The FTC’s November 13 order removes covered loyalty practices. The Vylor supply agreement protects specified volume during applicable terms, with redactions limiting quantification. EPA’s January 2029 registration expiry remains distinct from management’s approximate 2032 patent date. These facts support the finite classifications. B’s 11.30% return depends on existing formulation and registration know-how repeatedly renewing a substantial marketed portfolio in that outcome. The 11.12% crop benchmark recalculates as $1,077 million × 75.5% ÷ $7,315 million of tangible operating capital. E’s 10.90% lies between the approximately 8.6% full-capital and 14.5% tangible Vylor benchmarks. Seed contributes about one-third of attributable terminal NOPAT in E. Those benchmarks support the conditional returns as judgments. The other cases earn `r` on terminal investment. [EPA, FIFRA data-compensation manual, Chapter 10](https://www.epa.gov/pesticide-registration/pesticide-registration-manual-chapter-10-data-compensation-requirements), [EPA Enlist Duo registration letter, expiration on p. 1](https://www3.epa.gov/pesticides/chem_search/ppls/062719-00649-20240125.pdf#page=1), [FTC, Corteva settlement and entered order](https://www.ftc.gov/legal-library/browse/cases-proceedings/191-0031-syngenta-corteva-ftc-v), [Corteva–Vylor Seed Treatment Agreement, §§2, 5 and 9](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-ex10_5.htm), [Vylor September pro forma, F-3](https://www.sec.gov/Archives/edgar/data/2128626/000212862626000007/vylorarticle11proformafs1.htm), [Corteva December 2 conference, patent and Vylor Q&A](https://stockanalysis.com/stocks/ctva/transcripts/809578-goldman-sachs-industrials-and-materials-conference-2026/)
- **Margin and reinvestment.** The most exposed fade is C. Its EBIT rises about $570 million on about $421 million of added sales between P7 and P10, a 135.3% incremental EBIT margin. The cost reset therefore accounts for much of the recovery. Holding P7 economics gives $3.32 per share versus $6.47. The filings show actual site exits and restructuring, and ADAMA has demonstrated lower costs while prices fell. The evidence leaves Corteva’s retained savings uncertain. B has the opposite fade, with P10 EBIT below P7 despite more sales as launch-stage economics normalize. FY24–25 working capital, rising credit provisions and reported factoring support continued substantial financing of the channel. The September carve-out reports $72 million of nine-month proceeds from receivable sales and describes outstanding recourse exposure as immaterial. The 49% mature core working-capital base still requires improvement. I found no evidence to replace it with the lower peer ratio or to reverse the case-specific capex assumptions. [Corteva interim carve-out, Notes 5, 8 and 9](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [Corteva Investor Day, slide 49](https://investors.corteva.com/static-files/08b09a88-af5b-4c5e-9c0a-0b77dd6f45d1#page=49), [ADAMA FY25 results, Gross Profit](https://investors.adama.com/news-and-filings/quarterly-earnings-reports/Quarterly-Results-Q4-2025/)
- **Financing and settlement coverage.** The continuing cases retain refinanceable principal, charge interest on opening debt, expense SBC and use owner contributions for negative cash flow. The $2 billion committed revolver supports seasonal access. Its availability does not establish a precise cash minimum or the amount lenders would fund after an adverse judgment. The routine legacy series totals $435 million in P1–P10 and $255 million thereafter. The original write-up said $440 million for the first interval. The script used $435 million. The separate FTC states order calls for $35 million, the Arkansas settlement provides for $3.1 million, and the private class settlement has a distinct approval process. I left those within the ordinary and fourth-quarter cash allowance where settlement and payment dates could overlap it. The record does not establish a further net payment outside the modeled allowances. D’s incremental cash stress depends on obligations outside the remaining shared-cost coverage or on constraints beyond those reimbursements. [Corteva interim carve-out, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [FTC stipulated order, payment provision](https://www.ftc.gov/system/files/ftc_gov/pdf/Stipulated%20Order%28Corteva%29PUBLIC.pdf#page=26), [Arkansas settlement administrator, settlement and hearing](https://arkansascortevacppsettlement.com/home/), [Chemours September 10-Q, Note 19](https://www.sec.gov/Archives/edgar/data/1627223/000162722326000035/R28.htm)

### Outside views and consensus

I ranked the sources by what they could establish. **SEC filings, agency orders and company statements** settle the perimeter and reported facts. **Issuer-specific analyst work** is useful for testing a thesis. **MarketScreener and S&P Global data published by Stock Analysis** are useful for dated consensus inputs, with aggregation and definition limits. **Stockrow and QDD** mix post-spin projections with historical consolidated fields and require a line-by-line perimeter check. **News and AI-assisted summaries** are leads. For example, an Investing.com recap reported guidance of about $2.8 billion EBITDA in its CTVA coverage. That is Vylor’s guidance. The issuer’s CTVA range is $1.100–1.125 billion. [Corteva Q3 release, outlook](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm), [Vylor Q3 release, outlook](https://www.sec.gov/Archives/edgar/data/2128626/000212862626000009/a3q_2026xearningsxnewsxr.htm), [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/CORTEVA-INC-59241389/finances/), [Stock Analysis, Financial Forecast and Data Sources](https://stockanalysis.com/stocks/ctva/forecast/), [Stockrow, Latest Quarter and Capital & Financial Ratios](https://stockrow.com/CTVA), [QDD, Balance Sheet and Estimates](https://www.qddresearch.com/us/ctva/), [Investing.com, CTVA earnings summary](https://www.investing.com/equities/corteva)

Morningstar published a $20 post-spin fair value on October 1 and subsequently flagged a reduction after the Brazil guidance cut. The latest valuation workings were unavailable in the public material retrieved. Stock Analysis’s dated broker panel shows the December 3 Exane BNP Paribas target of $11 and Goldman Sachs’s November 16 target of $14. These are post-spin quotes with a one-year target horizon. The underlying forecast shares, discount rates, treatment of legal cash and terminal assumptions are unavailable. The Morningstar estimate also predates the post-spin quarterly update. Those limitations preclude a quantitative reconciliation to the December 4, ten-period, 9.70% owner-cash-flow valuation. The Brazil execution objection in the published Oppenheimer coverage was checked against the company’s November and December remarks. Management confirmed weaker sell-in and reiterated that the channel and farm-gate measures tell different stories. That keeps delayed normalization and competitive loss relevant without showing that either new-product renewal or a sustained loss has already occurred. [Morningstar, October 1 post-spin estimate](https://www.morningstar.com/company-reports/1501555-corteva-our-fair-value-estimate-is-20-following-vylor-seeds-spinoff), [Morningstar, November 12 analysis](https://www.morningstar.com/stocks/xnys/ctva/analysis), [Stock Analysis, dated analyst target panel](https://stockanalysis.com/stocks/ctva/forecast/), [Investing.com, November 13 Oppenheimer coverage](https://www.investing.com/news/analyst-ratings/oppenheimer-downgrades-corteva-stock-rating-on-execution-challenges-93CH-5025369), [Corteva December 2 conference, Brazil discussion](https://stockanalysis.com/stocks/ctva/transcripts/809578-goldman-sachs-industrials-and-materials-conference-2026/)

The December 2 conference added two useful facts. First, Corteva sized its Enlist herbicide business at about **$500 million**, giving a better anchor than the model’s $650 million estimate. Second, management acknowledged possible acreage losses to Bayer’s Vyconic. Bayer confirms a planned 2027 U.S. and Canada introduction and a later Latin American rollout. That is a concrete substitute to track. Its effect on paid acres, herbicide choice and Corteva’s net price remains unresolved. It fits the existing product substitution and replacement paths in A and C and informs competitive risk in E. G still requires a regulatory loss, and its probability does not change. [Corteva December 2 official event](https://investors.corteva.com/events/event-details/goldman-sachs-industrials-and-materials-conference), [Corteva December 2 transcript, Enlist and Vyconic Q&A](https://stockanalysis.com/stocks/ctva/transcripts/809578-goldman-sachs-industrials-and-materials-conference-2026/), [Bayer September 2 launch update, soybean pipeline](https://www.bayer.com/media/en-us/bayer-advances-combined-seed-and-crop-protection-pipeline-and-enters-phase-of-blockbuster-launches/)

For consensus, I used the MarketScreener current-perimeter panel. It reports FY27 and FY28 revenues of $7,419 million and $7,631 million and net income of $467.5 million and $566.9 million. Subtracting its first three FY27 quarters from those FY27 means gives implied Q4 sales of $2,017 million and net income of $49.74 million. These are derived from the annual and quarterly panels. The Q4 FY26 figures are $2,000 million and $23.3 million. The FY28 quarterly split is unavailable, so I carry the implied FY27 Q4 shares into FY28. I shift each fiscal forecast by `27 / 92 × (prior Q4 − current Q4)` and divide the rebased net income by 668.523 million shares. The displayed EPS is on that common denominator. Stock Analysis’s separate FY27 adjusted EPS of $0.87 has no published item bridge into this net-income series. [MarketScreener, annual and quarterly income statement projections](https://www.marketscreener.com/quote/stock/CORTEVA-INC-59241389/finances/), [Stock Analysis, EPS basis and financial forecast](https://stockanalysis.com/stocks/ctva/forecast/)

The published net-income series falls below A by $172.66 million in P1 and $171.10 million in P2. Revenue scale explains $21.16 million and $34.97 million of the respective shortfalls at A’s net margin. The residual contains basis and margin. For example, MarketScreener lists FY27 EBIT of $792.6 million, interest of $82.17 million and pretax earnings of $551.8 million, leaving $158.63 million between EBIT less interest and pretax income. The panel does not itemize that difference or establish identical analyst samples across lines. The company’s Q3 adjusted EPS definition identifies several possible basis items, but there are no sourced consensus dollar amounts for those items in P1 or P2. I therefore leave basis and margin individually unresolved. [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/CORTEVA-INC-59241389/finances/), [Corteva Q3 release, non-GAAP definitions](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm)

## Corrections and recheck

1. **Opening cash and remaining Q4 flows.** I start with $1,798 million September pro forma cash, add the $39 million October insurance receipt and reserve $33.366 million for the dividend payable to December 1 holders. The CFO’s $1,500 million year-end cash target implies a $303.634 million Q4 outflow excluding those two items. Applying 65 of 92 days to that outflow puts December 4 cash available to the modeled claim at **$1,589.110 million**. The $1 million marketable investment and $1,200 million operating reserve yield **$390.110 million of excess assets**. The CFO also indicated $100–150 million less prepayment and early pay. Using the midpoint against the $346 million prior-year deferred revenue proxy reduces the modeled December deferred balance from $280 million to $221 million and reduces the December 4 balance by $41.685 million. The remaining P1 cash bridge carries $148.246 million of the guidance-implied Q4 outflow after the separately modeled items. Its composition and any later release are unverified. I have treated that amount as finite cash, using elapsed days as a timing estimate. The $183 million note settlement stays inside the September pro forma figure. [Corteva November call, cash and prepayment Q&A, pp. 15 and 18](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3#page=15), [Corteva September pro forma, Note 2(a)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm), [Interim carve-out, Note 12, insurance receipt](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [FY25 carve-out, contract balances](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-fy23xfy25carvex.htm), [Corteva dividend declaration](https://www.prnewswire.com/news-releases/corteva-declares-quarterly-dividend-302917451.html)
2. **Separation tax obligation.** Corteva recognizes an estimated net $187 million liability and Vylor recognizes the matching asset. I charge $187 million in P2, outside normalized tax and the environmental series, and include it in F’s creditor waterfall. P2 is a timing judgment based on the noncurrent presentation and the prospect of a year-end true-up after relevant return filings. The agreement provides for annual net settlement and earlier payment on demand in specified circumstances. [Corteva September pro forma, Note 2(f)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm), [Vylor September pro forma, Note 2(b)](https://www.sec.gov/Archives/edgar/data/2128626/000212862626000007/vylorarticle11proformafs1.htm), [Tax Matters Agreement, §§3.2 and 7.1](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-ex10_1.htm)
3. **Current pension liability.** The September pro forma separately transfers $16 million of current pension and postretirement liabilities. I include it alongside the $789 million noncurrent liability. The model pays it in P1, with a $12.08 million cash cost under the same modeled tax treatment as the rest of pension runoff. F includes the full gross claim. [Corteva September pro forma, balance sheet and Note 2(e)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm)
4. **Intangible amortization.** I separate the $56 million of indefinite-lived in-process R&D. For existing finite-lived assets I use the filing’s $39 million Q4 2026 estimate and FY27–FY31 estimates of $150 million, $128 million, $105 million, $95 million and $95 million, rebased onto the December 4 anniversaries. Thereafter the modeled 16.8% runoff applies to the remaining finite balance. New purchases are amortized separately at the same modeled rate on their opening balance. The fiscal quarter allocation after 2026 is a timing estimate. [New Corteva September interim carve-out, Note 10](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm)
5. **Enlist in G.** I replace the $650 million exposure base with the disclosed approximate $500 million. The existing 1.10× P3 loss factor now removes $550 million, and the 0.90× P10 loss is $450 million. The operating trigger and resolution remain a ruling or renewal result followed by commercially material loss of labeled uses. [Corteva December 2 conference, Enlist Q&A](https://stockanalysis.com/stocks/ctva/transcripts/809578-goldman-sachs-industrials-and-materials-conference-2026/), [EPA Enlist Duo registration letter, p. 1](https://www3.epa.gov/pesticides/chem_search/ppls/062719-00649-20240125.pdf#page=1)

The correction ledger uses unrounded values internally. The five economic changes take the weighted result from **$13.91591 to $12.96183**. The final printed values imply **$12.9615**. Both final calculations round to **$12.96**. All probabilities sum to exactly 1.00, use the required grid, and match the parsed JSON. I recomputed each annual operating balance, segment total, owner cash flow and period-end PV, and each terminal investment from `(g / R) × NOPAT`. The independent checks passed within `1e-9`. [Recompute script](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/03-refute-recompute.ps1), [Recheck and consensus script](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/04-refute-recheck-and-consensus.ps1), [Sequential correction ledger](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/03-refute-ledger.csv)

### Revised schedules

Amounts are USD millions. NI is normalized net income to common. Claims include the separate finite cash adjustments. The annual table reprints the changed income and cash schedules. Capex and other investment for A–E retain the model’s stated drivers. G’s lower revenue loss changes its sales-driven costs and capital after P2. For E, EBIT consolidates Seed, while NI, reinvestment and owner cash reflect CTVA’s modeled economic share. [Full corrected annual schedules, including capex, working-capital components and debt](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/03-refute-schedules.csv)

| ID | Period | EBIT | NI | D&A | WC investment | Net borrowing | Claims | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 891.9 | 632.4 | 399.3 | −5.7 | −8.9 | 260.0 | 483.2 | 440.4 |
| A | 2 | 1,032.4 | 734.9 | 384.7 | 174.4 | 6.3 | 286.7 | 370.5 | 307.9 |
| A | 3 | 553.0 | 368.7 | 368.2 | −888.5 | −76.7 | 97.7 | 1,222.0 | 925.6 |
| A | 4 | 901.9 | 631.6 | 358.9 | 796.1 | 51.8 | 93.7 | −103.4 | −71.4 |
| A | 5 | 1,163.0 | 822.4 | 363.5 | 341.0 | 19.9 | 90.7 | 485.0 | 305.3 |
| A | 6 | 1,415.4 | 1,012.0 | 331.0 | 396.5 | 28.0 | 83.7 | 580.9 | 333.3 |
| A | 7 | 1,572.2 | 1,129.1 | 332.9 | 295.3 | 21.5 | 81.7 | 780.8 | 408.4 |
| A | 8 | 1,630.4 | 1,172.0 | 336.9 | 222.9 | 19.7 | 79.7 | 848.3 | 404.5 |
| A | 9 | 1,647.3 | 1,183.9 | 342.2 | 206.1 | 18.9 | 78.7 | 871.2 | 378.7 |
| A | 10 | 1,626.0 | 1,166.9 | 348.5 | 185.8 | 17.7 | 76.7 | 871.4 | 345.3 |
| B | 1 | 891.9 | 632.4 | 399.3 | −5.7 | −3.8 | 260.0 | 420.1 | 382.9 |
| B | 2 | 1,114.4 | 796.6 | 395.4 | 294.1 | 20.0 | 286.7 | 261.8 | 217.6 |
| B | 3 | 649.7 | 440.8 | 389.0 | −908.0 | −74.4 | 97.7 | 1,265.4 | 958.5 |
| B | 4 | 1,179.3 | 840.2 | 387.7 | 1,086.9 | 77.9 | 93.7 | −219.2 | −151.4 |
| B | 5 | 1,599.2 | 1,149.5 | 401.5 | 532.2 | 40.3 | 90.7 | 559.6 | 352.3 |
| B | 6 | 2,020.3 | 1,465.6 | 381.2 | 630.2 | 52.0 | 83.7 | 737.7 | 423.3 |
| B | 7 | 2,362.3 | 1,721.4 | 396.1 | 550.4 | 47.4 | 81.7 | 1,052.0 | 550.3 |
| B | 8 | 2,453.4 | 1,787.9 | 413.7 | 440.5 | 42.9 | 79.7 | 1,176.4 | 560.9 |
| B | 9 | 2,417.2 | 1,758.5 | 432.9 | 376.8 | 38.5 | 78.7 | 1,202.8 | 522.8 |
| B | 10 | 2,284.7 | 1,656.7 | 452.7 | 298.1 | 32.5 | 76.7 | 1,176.7 | 466.2 |
| C | 1 | 708.5 | 494.0 | 399.3 | −51.0 | −15.5 | 260.0 | 426.5 | 388.8 |
| C | 2 | 626.2 | 428.5 | 378.0 | −100.8 | −17.8 | 286.7 | 362.1 | 300.9 |
| C | 3 | 127.2 | 48.6 | 354.4 | −830.2 | −75.0 | 97.7 | 880.8 | 667.2 |
| C | 4 | 155.1 | 69.2 | 339.8 | 277.8 | 9.3 | 93.7 | −139.5 | −96.4 |
| C | 5 | 167.7 | 74.3 | 336.8 | 62.8 | −6.5 | 90.7 | 64.2 | 40.4 |
| C | 6 | 253.3 | 139.2 | 293.2 | 189.3 | 6.9 | 83.7 | −29.5 | −16.9 |
| C | 7 | 256.7 | 141.5 | 283.9 | 97.6 | 1.1 | 81.7 | 46.6 | 24.4 |
| C | 8 | 422.5 | 266.6 | 276.7 | 72.3 | 3.0 | 79.7 | 150.1 | 71.6 |
| C | 9 | 621.7 | 416.8 | 271.3 | 95.3 | 5.4 | 78.7 | 270.9 | 117.7 |
| C | 10 | 826.5 | 571.2 | 267.5 | 117.4 | 7.8 | 76.7 | 398.0 | 157.7 |
| D | 1 | 856.8 | 605.9 | 399.3 | 127.1 | −0.4 | 295.0 | 316.1 | 288.2 |
| D | 2 | 952.3 | 674.0 | 381.7 | 107.2 | −0.2 | 444.2 | 231.9 | 192.7 |
| D | 3 | 477.2 | 311.3 | 362.2 | −892.7 | −78.2 | 447.7 | 832.3 | 630.5 |
| D | 4 | 744.2 | 512.6 | 350.7 | 662.9 | 40.4 | 408.7 | −396.5 | −273.8 |
| D | 5 | 942.2 | 656.2 | 352.3 | 264.7 | 12.2 | 335.7 | 169.1 | 106.4 |
| D | 6 | 1,152.8 | 814.6 | 315.8 | 343.8 | 22.1 | 276.2 | 264.5 | 151.8 |
| D | 7 | 1,269.4 | 901.6 | 313.7 | 240.6 | 15.4 | 239.2 | 471.1 | 246.4 |
| D | 8 | 1,340.9 | 954.8 | 313.8 | 181.3 | 14.7 | 202.2 | 570.8 | 272.2 |
| D | 9 | 1,389.7 | 991.0 | 315.4 | 178.4 | 15.0 | 183.7 | 621.2 | 270.0 |
| D | 10 | 1,411.7 | 1,006.9 | 318.1 | 173.6 | 15.1 | 146.7 | 673.0 | 266.7 |
| E | 1 | 891.9 | 632.4 | 399.3 | −5.7 | −8.9 | 260.0 | 483.2 | 440.4 |
| E | 2 | 1,032.4 | 734.9 | 384.7 | 174.4 | 6.3 | 286.7 | 370.5 | 307.9 |
| E | 3 | 553.0 | 368.7 | 368.2 | −888.5 | −76.7 | 97.7 | 1,222.0 | 925.6 |
| E | 4 | 3,204.2 | 1,022.8 | 575.9 | 866.4 | 48.3 | 343.7 | 80.2 | 55.4 |
| E | 5 | 3,622.0 | 1,243.1 | 571.7 | 385.0 | 15.5 | 90.7 | 960.9 | 604.8 |
| E | 6 | 4,101.4 | 1,475.4 | 531.5 | 468.5 | 26.7 | 83.7 | 1,060.8 | 608.7 |
| E | 7 | 4,418.3 | 1,622.6 | 527.0 | 343.6 | 19.2 | 81.7 | 1,303.2 | 681.6 |
| E | 8 | 4,604.8 | 1,689.7 | 525.6 | 262.1 | 17.3 | 79.7 | 1,395.1 | 665.2 |
| E | 9 | 4,750.2 | 1,725.7 | 526.2 | 246.5 | 17.2 | 78.7 | 1,433.7 | 623.1 |
| E | 10 | 4,858.0 | 1,733.0 | 528.4 | 227.4 | 16.6 | 76.7 | 1,450.0 | 574.5 |
| G | 1 | 891.9 | 632.4 | 399.3 | 32.6 | −5.5 | 260.0 | 441.2 | 402.2 |
| G | 2 | 1,031.2 | 733.8 | 385.8 | 176.0 | 6.8 | 286.7 | 362.4 | 301.2 |
| G | 3 | 316.4 | 189.8 | 370.3 | −1,256.7 | −104.9 | 97.7 | 1,391.9 | 1,054.3 |
| G | 4 | 713.7 | 490.7 | 360.0 | 807.1 | 52.1 | 93.7 | −248.1 | −171.3 |
| G | 5 | 982.1 | 686.9 | 363.6 | 373.4 | 21.7 | 90.7 | 328.0 | 206.4 |
| G | 6 | 1,236.2 | 877.8 | 329.9 | 406.1 | 28.2 | 83.7 | 444.6 | 255.1 |
| G | 7 | 1,395.7 | 996.9 | 330.8 | 304.1 | 21.7 | 81.7 | 645.9 | 337.9 |
| G | 8 | 1,441.8 | 1,030.7 | 334.1 | 231.1 | 20.0 | 79.7 | 703.6 | 335.5 |
| G | 9 | 1,442.6 | 1,030.3 | 338.8 | 214.2 | 19.2 | 78.7 | 713.5 | 310.1 |
| G | 10 | 1,402.4 | 999.0 | 344.6 | 193.8 | 18.1 | 76.7 | 698.7 | 276.8 |

The revised operating balance sheets below show **assets / liabilities and preferred capital**. Their difference gives book equity. The underlying unrounded schedules roll and reconcile equity independently. In E the Seed balance sheet enters in P4.

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---|---|---|---|---|---|---|---|---|---|
| A | 15,986/5,585 | 16,236/5,455 | 15,004/5,060 | 15,999/5,306 | 16,695/5,648 | 17,314/5,822 | 17,783/5,930 | 18,076/5,886 | 18,338/5,822 | 18,569/5,744 |
| B | 16,054/5,590 | 16,554/5,539 | 15,348/5,142 | 16,857/5,577 | 17,959/6,073 | 19,041/6,414 | 20,014/6,704 | 20,731/6,796 | 21,334/6,830 | 21,804/6,806 |
| C | 15,776/5,457 | 15,552/5,151 | 14,362/4,777 | 14,502/4,693 | 14,630/4,796 | 14,834/4,817 | 14,906/4,781 | 14,910/4,655 | 14,956/4,542 | 15,045/4,444 |
| D | 16,070/7,278 | 16,193/6,944 | 14,947/6,203 | 15,706/6,038 | 16,232/6,061 | 16,731/5,996 | 17,080/5,901 | 17,285/5,709 | 17,485/5,525 | 17,680/5,373 |
| E | 15,986/5,585 | 16,236/5,455 | 15,004/5,060 | 37,536/11,887 | 38,088/12,307 | 38,790/12,630 | 39,239/12,833 | 39,491/12,864 | 39,751/12,880 | 40,018/12,888 |
| G | 16,031/5,588 | 16,289/5,459 | 14,461/4,818 | 15,477/5,079 | 16,198/5,426 | 16,823/5,604 | 17,299/5,716 | 17,605/5,681 | 17,881/5,627 | 18,126/5,558 |

The largest P5 or P10 gap from research is G in P10 at **4.95%**. The corrected Enlist scale explains the change in G. The other cases retain the original revenue build.

| ID | P5 model / research, $bn | P10 model / research, $bn | P7 EBIT margin | P10 EBIT margin |
|---|---:|---:|---:|---:|
| A | 8.731 / 8.700 | 10.735 / 10.500 | 16.06% | 15.15% |
| B | 9.624 / 9.600 | 13.146 / 13.400 | 20.66% | 17.38% |
| C | 6.845 / 7.100 | 7.690 / 7.500 | 3.53% | 10.75% |
| D | 8.190 / 8.300 | 9.841 / 9.800 | 14.02% | 14.34% |
| E | 20.621 / 20.300 | 24.921 / 24.600 | 19.36% | 19.49% |
| G | 8.231 / 8.000 | 10.285 / 9.800 | 14.99% | 13.63% |

Terminal growth is 2.40%. Each going concern has $390.11 million of excess assets and a finite pension and legal tail of $262.89 million at P10. PV of the terminal value below is after that tail. F’s revised waterfall has $6,466.35 million of proceeds and $9,408.81 million of claims and wind-down costs. Its P2 shortfall of $2,942.46 million gives **−$3.66 per share unfloored** and **$0.00** common recovery. [Corrected terminal calculations](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/03-refute-terminal.csv)

| ID | P11 NI | P11 NOPAT | R | P11 net investment | P11 borrowing | P11 owner cash | Gross terminal value | PV of terminal | PV of explicit cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1,195.51 | 1,257.07 | 9.70% | 311.03 | 23.23 | 907.70 | 12,434.31 | 4,822.53 | 3,778.00 |
| B | 1,696.57 | 1,766.34 | 11.30% | 375.15 | 28.01 | 1,349.43 | 18,485.39 | 7,220.08 | 4,283.45 |
| C | 585.79 | 638.95 | 9.70% | 158.09 | 11.81 | 439.50 | 6,020.57 | 2,281.29 | 1,655.43 |
| D | 1,031.81 | 1,091.41 | 9.70% | 270.04 | 20.17 | 781.93 | 10,711.38 | 4,139.88 | 2,151.02 |
| E | 1,776.23 | 1,877.63 | 10.90% | 413.42 | 30.87 | 1,393.68 | 19,091.53 | 7,460.24 | 5,487.34 |
| G | 1,023.61 | 1,084.20 | 9.70% | 268.26 | 20.03 | 775.39 | 10,621.72 | 4,104.35 | 3,308.25 |

## Findings table

Sources were retrieved December 4, 2026. Effects are sequential and calculated from unrounded outcomes.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The projected Q4 cash build conflicted with guidance for a cash outflow and about $1.5 billion at year-end. [Corteva November call, pp. 15 and 18](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3#page=15) | Partly confirmed, applied | −$0.74 |
| F2 | Assumption | The model omitted the $187 million net liability under the separation Tax Matters Agreement. [Corteva September pro forma, Note 2(f)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm) | Confirmed, applied | −$0.23 |
| F3 | Assumption | The $789 million noncurrent pension balance excluded a separately recorded $16 million current transfer. [Corteva September pro forma, Note 2(e)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm) | Confirmed, applied | −$0.02 |
| F4 | Assumption | The aggregate amortization rate included indefinite-lived assets and missed the schedule available for the finite-lived balance. [Corteva interim carve-out, Note 10](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) | Confirmed, applied | +$0.02 |
| F5 | Outside discrepancy | The December 2 conference transcript, primary management remarks hosted by Stock Analysis, sizes the Enlist herbicide business at about $500 million versus the model’s $650 million anchor. [Enlist Q&A](https://stockanalysis.com/stocks/ctva/transcripts/809578-goldman-sachs-industrials-and-materials-conference-2026/) | Confirmed, applied | +$0.01 |
| F6 | Calculation error | E’s original unrounded value of $20.924989 was displayed as $20.93 after intermediate rounding. [Independent rebuild ledger](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/03-refute-ledger.csv) | Confirmed, applied | $0.00 |
| F7 | Calculation error | The original printed outcome rows produced $13.91 to the cent while the original weighted display was $13.92. [Printed-value recheck](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/04-refute-recheck-and-consensus.ps1) | Confirmed, applied in presentation | −$0.01 display |
| F8 | Calculation error | The first ten routine cash payments add to $435 million versus the written $440 million. [Original model inputs](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261204T205444Z-e429/workings/02-model-dcf.ps1) | Confirmed, applied in presentation | $0.00 |
| F9 | Assumption | The proposed merger of the legal outcomes would erase the distinct court-control, solvent cash-restriction and creditor-recovery triggers. [S.D. Indiana Dkt. 106](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-2.pdf) | Rejected | — |
| F10 | Assumption | The challenge to the B and E return premiums did not overturn the existing renewal know-how or breeding barriers under those conditional paths. [EPA data rights](https://www.epa.gov/pesticide-registration/pesticide-registration-manual-chapter-10-data-compensation-requirements), [Vylor information statement](https://www.sec.gov/Archives/edgar/data/2128626/000119312526396054/ck0002128626-ex99_1.htm) | Rejected | — |
| F11 | Assumption | C’s late margin recovery depends on a material cost reset, with the site program and peer experience leaving a wide range for retained savings. [Corteva interim carve-out, Note 5](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [ADAMA FY25, Gross Profit](https://investors.adama.com/news-and-filings/quarterly-earnings-reports/Quarterly-Results-Q4-2025/) | Rejected as a figure change | — |
| F12 | Outside discrepancy | Goldman’s Vyconic challenge in the December 2 transcript, analyst questioning with primary management replies, identifies an existing competitive risk whose launch is documented and whose acreage effects remain open. [Conference Q&A](https://stockanalysis.com/stocks/ctva/transcripts/809578-goldman-sachs-industrials-and-materials-conference-2026/), [Bayer launch update](https://www.bayer.com/media/en-us/bayer-advances-combined-seed-and-crop-protection-pipeline-and-enters-phase-of-blockbuster-launches/) | Rejected as a new outcome | — |
| F13 | Outside discrepancy | MarketScreener, a consensus aggregator, projects substantially lower P1 and P2 net income than A after date and share rebasing, with the estimate basis incompletely disclosed. [Projected Income Statement](https://www.marketscreener.com/quote/stock/CORTEVA-INC-59241389/finances/) | Rejected as a model change | — |
| F14 | Outside discrepancy | Historical TTM and debt fields from Stockrow and QDD, data aggregators, carry different reporting perimeters from the latest standalone pro forma figures. [Stockrow metrics](https://stockrow.com/CTVA), [QDD balance sheet](https://www.qddresearch.com/us/ctva/), [Corteva September pro forma](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm) | Rejected as model inputs | — |
| F15 | Outside discrepancy | Morningstar’s published analyst valuation and the broker targets redistributed by Stock Analysis lack a common valuation date, horizon and disclosed cash-flow bridge to this run. [Morningstar October 1 report](https://www.morningstar.com/company-reports/1501555-corteva-our-fair-value-estimate-is-20-following-vylor-seeds-spinoff), [Stock Analysis target panel](https://stockanalysis.com/stocks/ctva/forecast/) | Rejected as model inputs | — |
| F16 | Outside discrepancy | Investing.com’s low-quality summary conflates Vylor’s EBITDA guidance with CTVA coverage. [Summary](https://www.investing.com/equities/corteva), [CTVA release](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm), [Vylor release](https://www.sec.gov/Archives/edgar/data/2128626/000212862626000009/a3q_2026xearningsxnewsxr.htm) | Rejected | — |

## Workings

| Outcome | Modeled value | Independently recomputed, corrected value |
|---|---:|---:|
| A — Portfolio Renewal | $14.42 | $13.45 |
| B — Platform Breakthrough | $18.76 | $17.79 |
| C — Generic Substitution | $7.45 | $6.47 |
| D — Legacy Encumbrance | $10.97 | $9.99 |
| E — Court-Ordered Recombination | $20.93 published | $19.95 |
| F — Creditor Restructuring | $0.00 | $0.00 |
| G — Registration Loss | $12.43 | $11.67 |

## Consensus

The weighted operating rows use the published outcome probabilities. The six going concerns account for 0.99 of total probability. F is a recovery-only forecast, so its operating revenue and earnings contribution is unavailable. The conditional rows show the model’s weighted operating average within the six going concerns.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener, rebased | 7,414.01 | 459.74 | $0.69 |
| P1 | Model, weighted operating contribution on 0.99 probability | 7,535.77 | 602.66 | $0.90 |
| P1 | Model, weighted conditional on going concern | 7,611.89 | 608.75 | $0.91 |
| P1 | A — Portfolio Renewal | 7,670.70 | 632.40 | $0.95 |
| P2 | MarketScreener, rebased | 7,614.08 | 563.80 | $0.84 |
| P2 | Model, weighted operating contribution on 0.99 probability | 7,820.04 | 687.79 | $1.03 |
| P2 | Model, weighted conditional on going concern | 7,899.03 | 694.74 | $1.04 |
| P2 | A — Portfolio Renewal | 7,994.45 | 734.90 | $1.10 |

## Gaps

| Period | Net income gap, consensus less A | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | −172.66 | Not computable from disclosed line items | −21.16 | Not separately computable. Basis plus margin is −151.50. |
| P2 | −171.10 | Not computable from disclosed line items | −34.97 | Not separately computable. Basis plus margin is −136.13. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $15.36 | $11.93 | $13.24 | $14.00 |
| B | $21.08 | $15.32 | $17.48 | $20.29 |
| C | $7.33 | $5.80 | $6.42 | $3.32 |
| D | $11.56 | $8.76 | $9.82 | $9.82 |
| E | $23.44 | $17.32 | $19.69 | $20.36 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |
| G | $13.29 | $10.38 | $11.50 | $12.47 |
| **Weighted** | **$14.98** | **$11.39** | **$12.76** | **$13.28** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Portfolio Renewal | 0.45 | $13.45 |
| B | Platform Breakthrough | 0.20 | $17.79 |
| C | Generic Substitution | 0.15 | $6.47 |
| D | Legacy Encumbrance | 0.10 | $9.99 |
| E | Court-Ordered Recombination | 0.04 | $19.95 |
| F | Creditor Restructuring | 0.01 | $0.00 |
| G | Registration Loss | 0.05 | $11.67 |

**Weighted fair value — $12.96 per share**

## Change log

F6 corrects the original displayed E value before the economic changes. For F, parentheses give the unfloored value when the common recovery remains zero.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F6 | E | 0.04 → 0.04 | $20.93 → $20.92 |
| F1 | A | 0.45 → 0.45 | $14.42 → $13.68 |
| F1 | B | 0.20 → 0.20 | $18.76 → $18.02 |
| F1 | C | 0.15 → 0.15 | $7.45 → $6.70 |
| F1 | D | 0.10 → 0.10 | $10.97 → $10.23 |
| F1 | E | 0.04 → 0.04 | $20.92 → $20.18 |
| F1 | F | 0.01 → 0.01 | $0.00 → $0.00 (−$2.78 → −$3.41) |
| F1 | G | 0.05 → 0.05 | $12.43 → $11.69 |
| F2 | A | 0.45 → 0.45 | $13.68 → $13.45 |
| F2 | B | 0.20 → 0.20 | $18.02 → $17.79 |
| F2 | C | 0.15 → 0.15 | $6.70 → $6.47 |
| F2 | D | 0.10 → 0.10 | $10.23 → $9.99 |
| F2 | E | 0.04 → 0.04 | $20.18 → $19.95 |
| F2 | F | 0.01 → 0.01 | $0.00 → $0.00 (−$3.41 → −$3.64) |
| F2 | G | 0.05 → 0.05 | $11.69 → $11.46 |
| F3 | A | 0.45 → 0.45 | $13.45 → $13.43 |
| F3 | B | 0.20 → 0.20 | $17.79 → $17.77 |
| F3 | C | 0.15 → 0.15 | $6.47 → $6.45 |
| F3 | D | 0.10 → 0.10 | $9.99 → $9.98 |
| F3 | E | 0.04 → 0.04 | $19.95 → $19.93 |
| F3 | F | 0.01 → 0.01 | $0.00 → $0.00 (−$3.64 → −$3.66) |
| F3 | G | 0.05 → 0.05 | $11.46 → $11.44 |
| F4 | A | 0.45 → 0.45 | $13.43 → $13.45 |
| F4 | B | 0.20 → 0.20 | $17.77 → $17.79 |
| F4 | C | 0.15 → 0.15 | $6.45 → $6.47 |
| F4 | D | 0.10 → 0.10 | $9.98 → $9.99 |
| F4 | E | 0.04 → 0.04 | $19.93 → $19.95 |
| F4 | G | 0.05 → 0.05 | $11.44 → $11.46 |
| F5 | G | 0.05 → 0.05 | $11.46 → $11.67 |

```json
[
  {"name": "Portfolio Renewal", "probability": 0.45, "fair_value": 13.45},
  {"name": "Platform Breakthrough", "probability": 0.20, "fair_value": 17.79},
  {"name": "Generic Substitution", "probability": 0.15, "fair_value": 6.47},
  {"name": "Legacy Encumbrance", "probability": 0.10, "fair_value": 9.99},
  {"name": "Court-Ordered Recombination", "probability": 0.04, "fair_value": 19.95},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Registration Loss", "probability": 0.05, "fair_value": 11.67}
]
```