# Charter Communications refutation

**Corrected probability-weighted fair value is $196.50 per Nasdaq Class A share as of December 16, 2026, down $7.54 from $204.04.** The largest reduction came from rebuilding interest expense around Charter’s contractual debt maturities. Aligning FY2027 capital spending with management’s guidance recovered part of that reduction. The four operating outcomes and their probabilities held up.

## Findings

### Independent challenge

I wrote the six futures in the table below before searching for evidence. I then rebuilt the valuation in PowerShell from the operating drivers and reported opening balances. The rebuild reproduced all four original per-share values to the cent. It also reproduced the original fade sensitivities, including a formula error in their terminal reinvestment. I completed that challenge before reviewing analyst views and consensus.

The evidence still distinguishes four operating paths. **A** requires paid bundles to improve retention and restore organic broadband growth. **B** stabilizes on a smaller footprint after ceding share in contested areas. **C** loses local scarcity across enough addresses to sustain declines in subscribers and real yield, while retaining access to credit. **D** requires a separate event that transfers value to creditors. Cable One’s missed November interest payment shows that the funding mechanism is real. Its subsequent funding of the payment trustee and its separate Mega Broadband put make it a poor direct estimate of Charter’s default probability. Charter’s current compliance, access to secured and unsecured issuance, and cash generation support keeping D at 5%. [Cable One, December 7 and December 11 Forms 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1632127/000095015726001319/form8-k.htm) · [December 11 filing](https://www.sec.gov/Archives/edgar/data/1632127/000095015726001339/form8-k.htm) · [Charter Q3 Form 10-Q, Items 2–3](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)

**The access advantage survives locally.** M1, reusable network plant, lowers the cost of connecting or upgrading addresses where Charter can reuse its routes and drops. A fiber owner with plant already in place can bypass that advantage. M2, scarcity of comparable local access, depends on address-level alternatives and busy-hour capacity. CostQuest’s December analysis found that licensed fixed-wireless serviceable locations grew only 0.24% to 57.625 million between December 2025 and June 2026, while reported national 5G coverage grew 5.4%. AT&T’s open-access fiber venture creates another route into contested neighborhoods. Together these support both a viable residual footprint and a displacement case. They leave the profitable extent of that residual footprint uncertain. [CostQuest, December 10 U.S. Licensed Fixed Wireless Access Market report, footprint and capacity sections](https://www.costquest.com/resources/articles/broadband-in-america/broadband-in-america-report-us-licensed-fixed-wireless-access-market-winter-2026-edition/) · [AT&T, Forged Fiber 37 and Gigapower joint venture](https://about.att.com/story/2026/forged-fiber-37-gigapower-joint-venture.html) · [FCC, Charter–Cox transfer order, ¶¶15–24](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf)

**The evidence for returns on new capital is weaker than the evidence for local cost savings.** I rebuilt legacy Charter’s FY2024 and FY2025 book ROIC at **8.75% and 8.49%**. The calculation uses EBIT of $13.118 billion and $12.908 billion, a common 25% normalized tax assumption, and average debt plus total equity less unrestricted cash. The original 12.12% cable-sector benchmark is an average return on existing capital. AT&T’s 9.7% compensation measure uses a different numerator. Neither establishes a return above the hurdle on another fleet of rural builds, a Cox migration or new mobile investment. Charter’s $6.326 billion legacy franchise impairment and Cox’s separate $5.604 billion FY2025 impairment reinforce that distinction. I set `R = r` in A and B, with each case retaining its explicit operating margin. [Charter FY2024 and FY2025 Forms 10-K, income statements and balance sheets](https://www.sec.gov/Archives/edgar/data/1091667/000109166725000034/chtr-20241231.htm) · [FY2025 filing](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) · [Charter Q3 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Cox FY2025 audited statements, intangible assets note](https://www.sec.gov/Archives/edgar/data/1091667/000110465926086302/tm2621145d1_ex99-2.htm) · [Damodaran, Return on Capital by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) · [AT&T 2026 proxy, pp. 60–61](https://investors.att.com/~/media/Files/A/ATT-IR-V2/financial-reports/annual-reports/2026/2026-notice-of-annual-meeting-of-stockholders-and-proxy-statement.pdf#page=62)

### Operating and accounting checks

The comparable trailing revenue bridge is **$67.359 billion + $49.720 billion − $50.615 billion = $66.464 billion**. The first period ends December 16, 2027 and contains 15 days of estimated Q4 2026 and 350 days of FY2027. Estimated Q4 sales of $16.537 billion compare with $16.505 billion in Q3 on a combined basis. The Q4 gross capex estimate of $3.150 billion takes nine-month pro forma spend of $9.924 billion to approximately $13.1 billion, with management’s approximately $13 billion outlook excluding transition capex. The valuation-date cash bridge estimates $1.010 billion generated after September 30 and applies it to financing debt. Management said most Q4 free cash flow would go toward debt reduction. The exact December cash and debt balances remain estimates. [Charter August Form 8-K, Exhibit 99.2, FY2025 pro forma statements](https://www.sec.gov/Archives/edgar/data/1091667/000110465926089522/tm2621789d1_ex99-2.htm) · [Charter Q3 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Charter Q3 earnings call, Kevin Howard’s prepared remarks accompanying slides 16–17](https://www.fool.com/earnings/call-transcripts/2026/11/06/charter-chtr-q3-2026-earnings-call-transcript/)

P1 revenue is **$65.723 billion in A, $64.149 billion in B and $62.684 billion in C**. B’s P1 adjusted EBITDA proxy is about $23.38 billion, compared with $6.587 billion in the latest pro forma quarter. Its lower level reflects weaker fixed and video revenue, retention costs and sticky field and support expenses during integration. It assumes a slower realization of savings than management’s plan. A earns about **$0.46 of additional EBIT per $1 of additional revenue** from P1 to P10 as savings and network reuse compound. B ends with $1.09 billion more sales than P1 and roughly $0.92 billion less EBIT as wage and retention costs absorb part of the savings. C loses about $0.18 of EBIT per $1 of lost sales. Its late margin depends on reducing field, service, selling and overhead costs to 72% of their unpruned cost build. Higher service costs alongside lower SG&A at Cable One support distinguishing those cost lines. They leave the amount Charter can remove in C uncertain. [Charter Q3 earnings exhibit, pro forma revenues, expenses and adjusted EBITDA](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm) · [Cable One Q3 Form 10-Q, Item 2, operating expenses and SG&A](https://d18rn0p25nwr6d.cloudfront.net/CIK-0001632127/11e2d86c-8d18-477a-b792-187b614e3f07.html)

P5 and P10 revenue remain within 1% of research’s sizes. A is **$71.896/$82.781 billion** versus $71.24/$82.37 billion, B **$64.005/$65.237 billion** versus $63.47/$65.10 billion, and C **$53.202/$46.471 billion** versus $53.15/$46.58 billion. The differences reflect modeled yields, mix and device sales. P10 growth of 2.99%, 0.99% and 0.13% brackets the transition to `g = 2.25%`. C’s shift to the terminal growth rate remains dependent on stabilizing the residual customer base.

The economic common denominator remains **164.769090 million**. It comprises 114.454220 million filed Class A shares, 15.511283 million Advance/Newhouse common units, 33.586045 million Cox common units and a 1.217542 million employee dilution estimate. The $573 million unrestricted cash balance is the operating minimum, leaving **zero excess assets**. I confirmed the distinction between $608 million of supplier-initiated financing that stays in operating payables and $1.180 billion of interest-bearing vendor deferrals treated as debt. SBC stays in earnings. The option and restricted-unit expense disclosures support retaining a recurring charge around the model’s $0.74 billion P1 estimate. It still takes a judgment about replacement grants. The contingent tax benefits and payments from future unit exchanges remain unquantifiable. [Charter Q3 Form 10-Q, cover, Notes 2, 5, 8–9 and 13](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Advance/Newhouse Schedule 13D/A, ownership notes](https://www.sec.gov/Archives/edgar/data/1091667/000095014226002396/xslSCHEDULE_13D_X02/primary_doc.xml) · [Cox Schedule 13D/A, ownership notes](https://www.sec.gov/Archives/edgar/data/1091667/000110465926112404/xslSCHEDULE_13D_X02/primary_doc.xml)

C’s P3–P6 owner cash shortfalls are funded by owners under the model convention. C assumes creditors still roll debt at an 8.4% replacement rate. Its modeled leverage is a warning about access, while the legal incurrence test uses contractual EBITDA adjustments and entity-specific debt measures. The model cannot establish future lender willingness from covenant compliance alone. Management’s 3.5× deleveraging goal is a plan, with actual progress dependent on cash generation and use. [Charter Q3 Form 10-Q, Items 2–3, liquidity, covenants and market risk](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Charter management at UBS, December 2026, capital-allocation Q&A](https://stockanalysis.com/stocks/chtr/transcripts/823362-ubs-global-media-and-communications-conference/)

### Outside views and consensus

I ranked issuer filings, contracts and regulator data first for facts. Direct management remarks establish guidance and plans. Independent equity and broker research supply outside judgments, with attributed targets below direct reports when the underlying notes are unavailable. Aggregated estimates supply the dated consensus series. Summary sites and blogs provide leads. The filing review through December 16 found no new operating results that superseded the September quarter. All sources cited here were retrieved December 16, 2026. [Charter investor relations, results and SEC filings](https://ir.charter.com/financial-information/quarterly-results)

- **Morningstar Equity Research.** Its December 11 publication lists **$280** per share. The public extracts of its November and July analysis emphasize cost savings, lower broadband penetration and satellite capacity. The full workbook, share bridge, discount rate and forecast horizon were unavailable. The July view also predates the Cox close. SpaceX reports **13.6 million global Starlink consumer lines** at September 30, including nonresidential and roaming plans. The FCC identifies congestion, capacity and line-of-sight limits. The primary evidence supports satellite as another route inside C, particularly on low-density edges. It supplies no Charter-specific take rate for a separate case. [Morningstar, December 11 Markets Wrap](https://www.morningstar.com/markets/weekly-markets-wrap-stocks-lose-327-energy-utilities-fall) · [Morningstar, July 17 US Cable penetration note](https://www.morningstar.com/stocks/us-cable-lower-broadband-penetration-assumptions-hit-fair-values-shares-still-look-cheap) · [SpaceX Q3 Form 10-Q, Connectivity metrics](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) · [FCC 26-55, satellite capacity discussion](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf#page=64)
- **Wells Fargo and Citigroup, via broker-target aggregators.** The December 3 Wells Fargo target was **$107** and the November 10 Citi target was **$150**. The public records carry broker target dates and ratings. The cash-flow basis, forecast horizon behind the targets, diluted denominator and discount rates were unavailable. The numbers therefore cannot be aligned to this run’s ten-year owner-cash-flow valuation. [Yahoo Finance, CHTR Analyst Insights](https://finance.yahoo.com/quote/CHTR/analyst-insights/) · [FundSpec, CHTR broker actions](https://fundspec.vembar.io/stocks/chtr)
- **MarketScreener and QDD Research, aggregators.** MarketScreener’s annual and quarterly results tables provide fiscal forecasts, and its FY2025 and Q3 2026 historical net-income fields map to parent-attributable earnings. QDD’s $128.192 billion net debt field has no reproducible bridge to Charter’s $108.574 billion reported regular-debt principal. Adding the modeled vendor and lease financing and subtracting unrestricted cash produces **$109.898 billion** on the September principal basis. The filing settles the debt basis used here. [MarketScreener, CHTR Calendar, Annual and Quarterly Results](https://www.marketscreener.com/quote/stock/CHARTER-COMMUNICATIONS-IN-27738754/calendar/) · [QDD Research, CHTR, Balance Sheet](https://www.qddresearch.com/us/chtr/) · [Charter Q3 Form 10-Q, balance sheet and Notes 5–6](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)
- **The Spectrum SportsNet dispute.** The Lakers’ signed December 15 reply describes Charter’s intended stoppage of rights payments and asserts that a transfer to affiliates did not release Charter under §13.8. Charter’s FY2025 filing describes the rights through 2032. The counterparty correspondence establishes the dispute. Settlement terms, lost carriage and advertising contribution, and avoidable expenses remain unknown. The dispute conditions the existing video paths. The reported roughly $200 million annual fee is a gross payment figure. [Los Angeles Lakers, December 15 letter, pp. 1–3](https://www.scribd.com/document/1107669577/Letter-Re-Rights-Agreement-December-14-2026-Notice-of-Refusal-to-Pay-1-pdf) · [Charter FY2025 Form 10-K, Item 1, Advertising Services](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm)

Consensus FY2027/FY2028 revenue is **$64.567/$63.845 billion**, parent net income **$5.721/$6.279 billion**, and vendor EPS **$47.2/$61.8**. I rebased the fiscal estimates by adding 15/92 of the preceding Q4 and subtracting 15/92 of the ending Q4. The publisher shows Q4 2026 and Q4 2027 directly. For Q4 2028 I used annual revenue and net income less the three published quarters. I used the annual daily rate for the missing vendor Q4 EPS because the quarterly and annual EPS means can represent different samples. The equivalent-common comparison applies a fixed parent denominator of **115.671762 million** and grosses up to **164.769090 million** equivalents at the same earnings per share. It is an ownership proxy. Future vendor share counts, effective tax assumptions and recurring adjustments are undisclosed. The overall probability-weighted operating comparison is unavailable because D has a recovery waterfall and no P1–P2 income schedule. The table shows the weighted comparison conditional on the other 95% of outcomes. [MarketScreener, CHTR Calendar, Annual and Quarterly Results](https://www.marketscreener.com/quote/stock/CHARTER-COMMUNICATIONS-IN-27738754/calendar/) · [Charter Q3 Form 10-Q, cover and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)

## Corrections and recheck

1. **Fade and parent preferred.** I held P5 ratios through P10 for the pre-fade sensitivity and restored `(g / R) × NOPAT` in P11. The original sensitivity used $0.240 billion, −$0.425 billion and −$1.149 billion of terminal reinvestment. The correct sensitivity now uses **$3.396 billion, $2.018 billion and $1.272 billion** at the final inputs. The continuing-case base had already used the required reinvestment formula. For CHTRP, 7,183,812 issued shares at $0.43750001 quarterly imply **$12.572 million** annual cash service. The $25 liquidation preference implies **$179.595 million** before arrears, with redemption due March 9, 2039. I retained the $159 million carrying value in the book balance and used the contractual claim in valuation. The terminal adjustment replaces the perpetuity’s implied parent coupon with the finite coupon and redemption, using P13 year-end timing for the 2039 payment. [Charter September 15 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000055/chtr0915268kexh991.htm) · [Charter Q3 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm)
2. **Leases and maturities.** Cox’s latest separate statements put finance lease liabilities at **$717 million**, versus the $737 million FY2025 proxy. The consolidated filing does not identify a separate updated post-close amount. The revised debt share is **78.42119659%** and estimated opening financing debt is **$109.461 billion**. The 2027–36 contractual principal buckets are **$2.305, $6.516, $7.183, $16.588, $9.383, $6.537, $6.117, $6.001, $3.900 and $2.441 billion**. I rolled off the retiring instruments’ coupons or filed floating-rate estimates and added each outcome’s replacement coupon. Retirement by annual bucket and the sterling and floating-rate interest estimates are approximations. [Cox June 2026 financial statements, Note 6](https://www.sec.gov/Archives/edgar/data/1091667/000110465926089522/tm2621789d1_ex99-1.htm) · [Charter Q3 Form 10-Q, Note 6 and Item 3](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Charter Q3 Debt Schedules, pp. 1–7](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318#page=7)
3. **Discount rate and terminal return.** The model’s 9.46% reproduced from the December 15 Treasury observation of 4.84% plus the December 1 NYU premium of 4.62%. The Treasury’s December 16 par update is **4.90%**, producing **`r = 0.0952`**. The Federal Reserve series still displayed December 15 on its December 16 release. The final `R` is 9.52% in A–C. At `g = 2.25%`, terminal reinvestment is **23.63% of NOPAT**. [U.S. Treasury, Data Center, December 16 nominal par CMT](https://www.ustreas.gov/#data-center) · [Federal Reserve H.15, December 16 release](https://www.federalreserve.gov/releases/h15/) · [Damodaran, December 1 implied ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
4. **Cox preferred.** The $6 billion issue pays a fixed $412.5 million annual distribution and is convertible into **12.567840 million** equivalents at an initial $477.41 conversion price. The holder’s economic choice matters in A. I remove the amount implicitly reserved for growing Cox distributions in the Gordon value and deduct the larger of the fixed distributions’ value or the conversion claim at P10. The conversion claim is **$10.190 billion** at P10 in A. The fixed distribution claim is larger in B and C. The existing common share count stays fixed because the conversion entitlement is charged against the numerator. P10 is the exercise convention used for this approximation. The agreement also permits redemption after August 19, 2031 if the share-price condition is met. [Charter Q3 Form 10-Q, Notes 2 and 9](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Cox Form 3, derivative securities and footnote 5](https://www.sec.gov/Archives/edgar/data/1091667/000214261826000006/xslF345X06/wk-form3_1787343374.xml)
5. **FY2027 capex.** The CFO’s Q3 prepared remarks gave **$11 billion or less excluding transition capex**, with the combined operating plan still in progress. Transition capex was $33 million in Q3 and $70 million through nine months. I used **$11.30 billion** for B’s FY2027 gross capex, allowing an estimated $0.30 billion for transition. The $1.37 billion reduction comes from $0.77 billion of rural extensions and $0.60 billion of upgrades in each case, preserving their other spending differences. I also reduced estimated rural grants on the same basis. The result is **$11.589/$11.349/$11.167 billion** of gross P1 capex for A/B/C after the Q4 stub. The transition allowance and allocation between projects are judgments. [Charter Q3 call, Kevin Howard’s remarks accompanying slide 16](https://www.fool.com/earnings/call-transcripts/2026/11/06/charter-chtr-q3-2026-earnings-call-transcript/) · [Charter Q3 Form 8-K, Exhibit 99.1, capex addendum, p. 27](https://charter.gcs-web.com/static-files/64858e7b-2f8a-4c7f-8440-cec9c7e6ad8b#page=27)

I reran all four outcomes and checked every annual owner-cash-flow identity and balance sheet. The largest absolute balance difference was below $0.000000001 billion. The dated discount factors were compounded by repeated multiplication. D has **$84.323 billion** available against **$118.347 billion** of senior claims, a **$34.024 billion** shortfall at the modeled event date. The unfloored present value is **−$143.53 per share** and common recovery is zero. The final JSON parsed and matched the values below on a second run. [Independent rebuild and checks](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261216T213837Z-5b85/workings/03-refute-rebuild.ps1) · [Consensus bridge](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261216T213837Z-5b85/workings/03-refute-consensus.ps1)

### Changed annual schedules

Amounts are USD billions. A1, B1 and C1 end December 16, 2027. P10 ends December 16, 2036. The annual lines below reflect the financing and capex corrections.

| ID and period | Interest | NI to common | Net borrowing | Owner cash flow | PV of cash flow | Closing debt | Closing common book |
|---|---:|---:|---:|---:|---:|---:|---:|
| A1 | 5.826 | 4.975 | −1.946 | 2.705 | 2.470 | 107.515 | 25.707 |
| A2 | 5.743 | 5.541 | −2.300 | 2.334 | 1.945 | 105.214 | 28.915 |
| A3 | 5.693 | 5.747 | −3.253 | 2.243 | 1.707 | 101.961 | 32.419 |
| A4 | 5.570 | 6.998 | −1.742 | 4.927 | 3.425 | 100.219 | 34.490 |
| A5 | 5.616 | 7.506 | −0.782 | 6.254 | 3.969 | 99.437 | 35.741 |
| A6 | 5.689 | 8.335 | 0.050 | 7.365 | 4.268 | 99.486 | 36.712 |
| A7 | 5.805 | 8.780 | 0.746 | 7.938 | 4.200 | 100.232 | 37.554 |
| A8 | 5.877 | 9.736 | 1.684 | 9.273 | 4.480 | 101.917 | 38.018 |
| A9 | 6.026 | 10.064 | 1.893 | 9.543 | 4.210 | 103.810 | 38.539 |
| A10 | 6.164 | 10.598 | 2.112 | 10.017 | 4.035 | 105.922 | 39.120 |
| B1 | 5.826 | 3.987 | −1.584 | 2.318 | 2.117 | 107.877 | 25.106 |
| B2 | 5.770 | 3.697 | −1.579 | 1.543 | 1.287 | 106.298 | 27.259 |
| B3 | 5.790 | 3.041 | −2.173 | 1.005 | 0.765 | 104.124 | 29.296 |
| B4 | 5.762 | 3.534 | −1.236 | 2.472 | 1.718 | 102.888 | 30.358 |
| B5 | 5.917 | 3.266 | −0.752 | 2.708 | 1.718 | 102.136 | 30.916 |
| B6 | 6.035 | 3.405 | −0.072 | 2.978 | 1.726 | 102.063 | 31.343 |
| B7 | 6.175 | 3.156 | 0.746 | 2.950 | 1.561 | 102.810 | 31.548 |
| B8 | 6.282 | 3.391 | 1.207 | 3.059 | 1.478 | 104.017 | 31.880 |
| B9 | 6.436 | 2.956 | 1.366 | 2.580 | 1.138 | 105.383 | 32.256 |
| B10 | 6.567 | 2.732 | 1.513 | 2.316 | 0.933 | 106.896 | 32.673 |
| C1 | 5.826 | 3.199 | −2.271 | 1.018 | 0.929 | 107.190 | 25.618 |
| C2 | 5.723 | 2.730 | −2.077 | 0.457 | 0.381 | 105.113 | 27.891 |
| C3 | 5.776 | 1.946 | −2.869 | −0.228 | −0.173 | 102.245 | 30.065 |
| C4 | 5.764 | 1.884 | −3.286 | −0.424 | −0.295 | 98.959 | 32.372 |
| C5 | 5.978 | 1.057 | −2.990 | −0.695 | −0.441 | 95.969 | 34.124 |
| C6 | 6.036 | 1.023 | −1.971 | −0.305 | −0.176 | 93.998 | 35.452 |
| C7 | 6.114 | 0.634 | −0.550 | 0.079 | 0.042 | 93.448 | 36.007 |
| C8 | 6.215 | 0.714 | 0.441 | 0.512 | 0.248 | 93.889 | 36.208 |
| C9 | 6.413 | 0.432 | 0.675 | 0.246 | 0.109 | 94.564 | 36.394 |
| C10 | 6.565 | 0.388 | 0.826 | 0.160 | 0.065 | 95.390 | 36.621 |

| ID | P10 operating margin | P11 NOPAT | P11 NI | P11 net investment | P11 borrowing | P11 owner cash | Gordon value | Preferred adjustments at P10 | Terminal value at P10 | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 25.14% | 16.064 | 10.862 | 3.797 | 2.977 | 10.043 | 138.143 | −4.542 | 133.601 | 34.709 | 53.812 |
| B | 16.54% | 8.332 | 2.840 | 1.969 | 1.544 | 2.415 | 33.221 | +1.315 | 34.536 | 14.441 | 13.910 |
| C | 16.54% | 5.933 | 0.441 | 1.402 | 1.100 | 0.139 | 1.910 | +1.315 | 3.226 | 0.688 | 1.299 |

### Futures

| Angle | Story in December 2036 | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| Trend | Another decade of internet and video attrition offsets mobile growth. Charter cuts expansion and stabilizes a smaller subscription business. | Combined Q3 internet net losses were 233,000. Licensed fixed-wireless address coverage grew slowly even as adoption grew. [Charter Q3 exhibit, trending schedule](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm) · [CostQuest, December footprint report](https://www.costquest.com/resources/articles/broadband-in-america/broadband-in-america-report-us-licensed-fixed-wireless-access-market-winter-2026-edition/) | B |
| Downside | Persistent discounting weakens the business and creditors decline ordinary rollover at the 2030 maturity concentration. | Charter shows $16.588 billion due in 2030. Cable One’s creditor discussions demonstrate a path from an interest miss to potential cross-default. [Charter Q3 Form 10-Q, Item 3](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) · [Cable One December 7 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1632127/000095015726001319/form8-k.htm) | C if funded, D if rollover fails |
| Attacker | A carrier wins valuable suburban households with a mobile bundle and steers households from fixed wireless to fiber as capacity fills. | AT&T is expanding through shared fiber infrastructure. Verizon promoted home internet with two months free. [AT&T, Forged Fiber 37 and Gigapower](https://about.att.com/story/2026/forged-fiber-37-gigapower-joint-venture.html) · [Verizon, holiday home-internet offer](https://www.verizon.com/about/news/home-internet-two-months-free-holidays) | C |
| Break | Verizon reprices or restricts consumer wholesale mobile access. Replacement is costly while Charter is refinancing. | Verizon discloses wholesale minimum commitments without Charter-specific repricing terms. Charter and Comcast have arranged T-Mobile access for business customers. [Verizon FY2025 Form 10-K, wholesale commitments](https://www.verizon.com/about/sites/default/files/2025-Annual-Report-on-Form-10k.pdf) · [Charter, T-Mobile business wireless agreement](https://corporate.charter.com/newsroom/charter-comcast-announce-agreement-to-leverage-t-mobile-5g-for-wireless-business-customers) | F9. Conditions A–D |
| Upside | Cox migration and paid bundles improve retention after free trials. Reuse and selective builds help restore organic growth and cash generation. | Spectrum extended its offers to 11 million homes and businesses in former Cox markets. Paid-cohort retention after the free period is still unreported. [Charter, Spectrum Day launch](https://corporate.charter.com/newsroom/spectrum-says-hi-to-11-million-homes-and-businesses) | A |
| Other | Open-access operators reach more apartment buildings and remove a distribution advantage. Separately, a fiber sale or wholesale arrangement releases cash during refinancing. | AT&T has a funded wholesale model. Lumen completed a $5.75 billion consumer-fiber sale to AT&T. Charter has disclosed no comparable sale. [AT&T, fiber ventures](https://about.att.com/story/2026/forged-fiber-37-gigapower-joint-venture.html) · [Lumen, completed fiber sale](https://ir.centurylink.com/news/news-details/2026/Lumen-Completes-Sale-of-Consumer-Fiber-to-the-Home-Business-to-ATT/default.aspx) | C for access erosion. A financing condition in C or D for a sale |

### Findings

Effects are per share and reconcile to the difference between successive probability-weighted values calculated from the printed cents.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The published pre-fade sensitivity overrides the required terminal reinvestment formula. [Independent rebuild](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261216T213837Z-5b85/workings/03-refute-rebuild.ps1) | Confirmed, applied | $0.00 |
| F2 | Calculation error | The parent preferred cash service and recovery used a proxy coupon and book amount in place of dated contractual payments and redemption. [Charter September 15 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000055/chtr0915268kexh991.htm) | Confirmed, applied | −$0.13 |
| F3 | Assumption | The $737 million Cox finance lease estimate used FY2025 even though the June filing reports $717 million. [Cox June financials, Note 6](https://www.sec.gov/Archives/edgar/data/1091667/000110465926089522/tm2621789d1_ex99-1.htm) | Confirmed, applied | +$0.05 |
| F4 | Assumption | The cited sector and peer return measures do not support an aggregate terminal premium for A or B given Charter’s returns and the limited address-level reach of its barriers. [Charter FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) · [Damodaran sector ROIC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) | Confirmed, applied | −$1.53 |
| F5 | Assumption | Estimated maturity buckets and average retired-debt coupons differ from the disclosed principal and coupons. [Charter Q3 Debt Schedules](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318#page=7) | Confirmed, applied | −$8.79 |
| F6 | Assumption | Treasury released a 4.90% valuation-date par observation after the 4.84% observation used in the published model. [U.S. Treasury daily CMT](https://www.ustreas.gov/#data-center) | Confirmed, applied | −$1.65 |
| F7 | Assumption | Continuing Cox preferred service as a growing perpetuity omits the fixed distribution terms and undervalues the conversion entitlement in A. [Charter Q3 Form 10-Q, Notes 2 and 9](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | Confirmed, applied | +$0.27 |
| F8 | Assumption | FY2027 gross capex exceeds management’s ex-transition outlook by more than the disclosed transition spending supports for the middle case. [Charter Q3 call, slide 16 remarks](https://www.fool.com/earnings/call-transcripts/2026/11/06/charter-chtr-q3-2026-earnings-call-transcript/) · [Capex addendum](https://charter.gcs-web.com/static-files/64858e7b-2f8a-4c7f-8440-cec9c7e6ad8b#page=27) | Confirmed, applied | +$4.24 |
| F9 | Assumption | Public wholesale terms establish supplier exposure but provide no evidence of an impending consumer cutoff or repricing that merits a separate outcome. [Verizon FY2025 Form 10-K](https://www.verizon.com/about/sites/default/files/2025-Annual-Report-on-Form-10k.pdf) | Rejected | $0.00 |
| F10 | Outside discrepancy | MarketScreener, a consensus aggregator, shows materially higher rebased earnings than B without a disclosed ownership, tax and normalized-cost bridge for its analyst samples. [MarketScreener annual and quarterly results](https://www.marketscreener.com/quote/stock/CHARTER-COMMUNICATIONS-IN-27738754/calendar/) | Rejected | $0.00 |
| F11 | Outside discrepancy | Morningstar, independent equity research, publishes $280 and a lower-penetration thesis, while its public figures leave the valuation bridge unresolved and the FCC evidence places satellite competition inside C. [Morningstar December 11 wrap](https://www.morningstar.com/markets/weekly-markets-wrap-stocks-lose-327-energy-utilities-fall) · [FCC 26-55](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf#page=64) | Rejected | $0.00 |
| F12 | Outside discrepancy | Wells Fargo and Citi sell-side targets, available through aggregators, differ from the corrected value with insufficient disclosed inputs to align their methods. [Yahoo Finance Analyst Insights](https://finance.yahoo.com/quote/CHTR/analyst-insights/) | Rejected | $0.00 |
| F13 | Outside discrepancy | QDD, a quant and data aggregator, reports $128.192 billion net debt, which cannot be traced to Charter’s filed principal and separately identified financing obligations. [QDD](https://www.qddresearch.com/us/chtr/) · [Charter Q3 Form 10-Q, Notes 5–6](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | Rejected | $0.00 |
| F14 | Outside discrepancy | The SportsNet payment-stop report is supported by a primary counterparty letter, while the contract dispute and undisclosed network economics leave the net cash effect unresolved. [Lakers December 15 letter, pp. 1–3](https://www.scribd.com/document/1107669577/Letter-Re-Rights-Agreement-December-14-2026-Notice-of-Refusal-to-Pay-1-pdf) | Partly confirmed, applied as a condition | $0.00 |

### Workings

| Outcome | Modeled value | Independent reproduction before changes | Recomputed corrected value |
|---|---:|---:|---:|
| A | $558.89 | $558.89 | $537.24 |
| B | $175.19 | $175.19 | $172.07 |
| C | $18.67 | $18.67 | $12.06 |
| D | $0.00 | $0.00 | $0.00 |

### Consensus

Revenue and net income are USD billions. EPS is USD per share.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, date-aligned vendor basis | 64.612 | 5.684 | 46.81 |
| 1 | Consensus, date-aligned common-equivalent proxy | 64.612 | 8.096 | 49.14 |
| 1 | Model B, most likely | 64.149 | 3.987 | 24.20 |
| 1 | Model weighted, conditional on A–C | 64.095 | 3.987 | 24.20 |
| 1 | Model weighted, all outcomes | Not computable | Not computable | Not computable |
| 2 | Consensus, date-aligned vendor basis | 63.940 | 6.333 | 61.37 |
| 2 | Consensus, date-aligned common-equivalent proxy | 63.940 | 9.021 | 54.75 |
| 2 | Model B, most likely | 63.728 | 3.697 | 22.44 |
| 2 | Model weighted, conditional on A–C | 63.394 | 3.831 | 23.25 |
| 2 | Model weighted, all outcomes | Not computable | Not computable | Not computable |

### Gaps

The gap starts with date-aligned vendor parent net income less B’s common-equivalent net income. Basis removes the modeled ownership gross-up from the comparison. Scale uses the sales difference at B’s net margin. The remaining amount balances the displayed bridge. A pure margin difference is not computable without the vendor’s tax and normalization assumptions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---|
| 1 | +$1.697bn | −$2.412bn | +$0.029bn | +$4.080bn residual, including unallocated basis |
| 2 | +$2.636bn | −$2.688bn | +$0.012bn | +$5.312bn residual, including unallocated basis |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P5 |
|---|---:|---:|---:|---:|
| A | $634.27 | $463.30 | $437.23 | $488.62 |
| B | $197.66 | $152.20 | $116.12 | $194.65 |
| C | $13.26 | $10.96 | $0.00 | $3.11 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Bundle Recovery | 0.20 | $537.24 |
| B | Footprint Stabilization | 0.50 | $172.07 |
| C | Access Displacement | 0.25 | $12.06 |
| D | Refinancing Failure | 0.05 | $0.00 |

**Weighted fair value is $196.50 per share.** The printed probabilities sum to 1.00 and the weighted sum of the printed values is $196.498 before rounding.

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F2 | A | 0.20 → 0.20 | $558.89 → $558.74 |
| F2 | B | 0.50 → 0.50 | $175.19 → $175.05 |
| F2 | C | 0.25 → 0.25 | $18.67 → $18.53 |
| F2 | D | 0.05 → 0.05 | $0.00 → $0.00, revised senior claim |
| F3 | A | 0.20 → 0.20 | $558.74 → $558.80 |
| F3 | B | 0.50 → 0.50 | $175.05 → $175.11 |
| F3 | C | 0.25 → 0.25 | $18.53 → $18.59 |
| F3 | D | 0.05 → 0.05 | $0.00 → $0.00, revised lease claim |
| F4 | A | 0.20 → 0.20 | $558.80 → $554.44 |
| F4 | B | 0.50 → 0.50 | $175.11 → $173.79 |
| F5 | A | 0.20 → 0.20 | $554.44 → $549.11 |
| F5 | B | 0.50 → 0.50 | $173.79 → $165.50 |
| F5 | C | 0.25 → 0.25 | $18.59 → $4.29 |
| F6 | A | 0.20 → 0.20 | $549.11 → $543.91 |
| F6 | B | 0.50 → 0.50 | $165.50 → $164.24 |
| F6 | C | 0.25 → 0.25 | $4.29 → $4.35 |
| F6 | D | 0.05 → 0.05 | $0.00 → $0.00, revised discounting |
| F7 | A | 0.20 → 0.20 | $543.91 → $532.98 |
| F7 | B | 0.50 → 0.50 | $164.24 → $167.52 |
| F7 | C | 0.25 → 0.25 | $4.35 → $7.63 |
| F8 | A | 0.20 → 0.20 | $532.98 → $537.24 |
| F8 | B | 0.50 → 0.50 | $167.52 → $172.07 |
| F8 | C | 0.25 → 0.25 | $7.63 → $12.06 |

```json
[
  {"name": "Bundle Recovery", "probability": 0.20, "fair_value": 537.24},
  {"name": "Footprint Stabilization", "probability": 0.50, "fair_value": 172.07},
  {"name": "Access Displacement", "probability": 0.25, "fair_value": 12.06},
  {"name": "Refinancing Failure", "probability": 0.05, "fair_value": 0.00}
]
```