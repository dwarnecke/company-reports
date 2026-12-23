# Lennar refutation | December 21, 2026

The audit lowers probability-weighted fair value from **$88.60 to $87.95 per share**. Most of the change comes from removing the terminal return premium in A and B. Millrose gives Lennar durable preferential access to qualifying lots, but the disclosed portfolio yield spread does not establish the same advantage on replacement lots after 2036. I also corrected the treatment of new tax losses and the FY28 leap-year stub. The five outcome probabilities remain unchanged.

## Challenge and working

Before searching, I wrote two ways the valuation could fail. **On the downside**, slow sales could keep capital tied up in finished homes and deposits, drive up option carry, trigger impairments and force a retrenchment. A funding seizure could turn that operating problem into a restructuring. A separate downside would be competitors adding cheaper supply while Texas and Florida suffer a lasting slowdown in household growth. **On the upside**, Lennar could win share from builders with less access to lots, or mortgage reform could increase the entire purchase market. A third upside would be a much faster release of land capital even without share gains.

I rebuilt all five values from the operating inputs and filings with a separate PowerShell calculation. It rebuilt deliveries from community counts, net order pace and backlog, priced homes from the case and regional assumptions, rebuilt segment costs and asset balances, and rolled interest, tax, investment and owner cash flow. It used the original model’s input block and no calculated schedules or valuation functions. Before corrections, all five values matched to the cent. The revised operating balance sheets also reconcile in each year.

**The Millrose correction turns on the price of new lots.** Lennar’s capital-priority right is evergreen, and the Master Program continues until both parties agree to end admissions. But the fixed 8.5% rate applies to initial and supplemental transferred assets. New projects use a BBB credit index plus four points and a rating adjustment, bounded by 7% and 10%, subject to adjustment rights. The 8.5% versus 10.8% comparison also spans portfolios with weighted remaining lives of 3.8 versus 2.4 years. That supports continuing access and the modeled operating economics in A and B. It does not substantiate the 40 bp increment to consolidated returns on **new** capital in perpetuity. Set A and B’s `R` to `r = 9.60%`, with no change to operating margins. P11 reinvestment rises from 27.50% to 28.65% of NOPAT. Lennar’s reconstructed ROIC of 14.84% in FY24, 8.60% in FY25 and 4.12% in FY26 shows that attractive returns are achievable in a recovery, with wide variation across the cycle. [Millrose founder’s rights](https://www.sec.gov/Archives/edgar/data/2017206/000119312525022336/d760441d8k.htm), [Master Program Agreement §1.1 and Schedule 1](https://www.sec.gov/Archives/edgar/data/2017206/000119312525022336/d760441dex105.htm), [Millrose September 2026 10-Q, yield and remaining-life table](https://www.sec.gov/Archives/edgar/data/2017206/000119312526447297/ck0002017206-20260930.htm).

**The first-year loss has a credible operating basis.** FY26 Q4 annualizes to $30.6bn of revenue, but the next-quarter guide was 15,500 closings at $350,000, or $5.425bn of home sales. At 11% gross margin and 11% home SG&A, the core home-sale spread is approximately zero before land and JV income, the $70m Financial Services contribution, headquarters and interest. That supports a weak P1 even though the latest quarter’s headline revenue run rate is higher. The base P1 cash result depends on releasing inventory as starts fall. Management reported $632m of positive **homebuilding** cash flow in Q4 and a roughly flat deposit balance sequentially. That supports inventory conversion more directly than broad deposit recovery. The August filing shows that deposit and pre-acquisition balances include capitalized fees and municipal reimbursements. I kept the cash paths and probabilities, with D still depending heavily on a delayed release. [Lennar FY26 earnings exhibit, Q4 results and FY27 guidance](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm), [December 17 management remarks, Bessette and Miller](https://www.nasdaq.com/articles/lennar-len-q4-2026-earnings-call-transcript), [August 10-Q, Note 13 and operating cash flow discussion](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

No P5 or P10 revenue required resizing. A rebuilt to **$35.06bn / $43.75bn**, B to **$41.02bn / $54.72bn**, C to **$27.00bn / $32.84bn**, and D to **$28.50bn / $35.78bn**. The largest difference from Research was D’s P5 revenue, 1.74% below its anchor. E still has a **$2.290bn unfloored creditor shortfall**, equivalent to **−$7.31 per common share** discounted. There is no revised E schedule.

I found no newer Lennar operating filing through the review cutoff. Treasury updated the daily curve page to display December 21, but the accessible text still omitted the yield cells. A 5.010% market quote was intraday and on a different basis. I retained the December 18 **4.98%** par yield as the latest numerical par observation I could verify, plus Damodaran’s **4.62%** December premium. [Lennar EDGAR filing list](https://www.sec.gov/edgar/browse/?CIK=920760&owner=exclude), [Treasury daily par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612), [December 18 par-row reproduction](https://the479report.com/series/federal-yield-curve/par_10yr/), [December 21 intraday quote](https://equibles.com/bond-yields).

## Outside views

I recorded the independent findings before reading these views. None supplied primary evidence for a new outcome or a probability change.

| View | Comparison on this run’s basis | Assessment |
|---|---|---|
| **Higher value, StockAnaliz** | Its bull case reaches **$195 at the FY30 exit**, using 16× earnings and 5% annual share-count reduction. Holding shares constant and discounting that exit at 9.60% for four years gives **$110.07** before interim distributions. The original number is a future earnings exit, while this run values ten years of owner cash and a terminal perpetuity. | The volume recovery overlaps B. Financing four years of that share contraction would require substantial cash. Lennar paid $940m for about 10m shares in FY26 while parent income was $832m, and the model already includes owner distributions in cash flow. [StockAnaliz 2030 cases and assumptions](https://stockanaliz.com/stocks/len/forecast/), [Lennar FY26 results, repurchases and income](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm). |
| **Lower value, Stock Analyza** | On December 17 it used about **237.9m shares** and a **10%** equity discount rate. Its four-year earnings exit was **$53.09**, its residual-income value **$71.81**, and its blended base **$60.58**. Its **$36.99** bear value is close to D’s **$35.93**, although the bear case combines weak sales and sustained margin pressure while D isolates replacement-lot economics. | The reported 11% near-term gross-margin guide and slower takedowns support the stress. The low exit multiple and abbreviated recovery window explain much of the valuation difference. Its residual-income case also assumes capital can be released at better economics after FY31. The two methods share the same earnings inputs. [Stock Analyza, December 17 valuation and scenarios](https://stockanalyza.com/analysis/len/), [Lennar guidance and option-cost discussion](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm). |
| **Lower target, BofA Securities** | The December 18 **$48** target was reported as **18× FY28 estimated EPS**, implying **$2.67**. The public account did not disclose a share forecast or DCF discount rate. The target uses an earnings multiple rather than a long-horizon common cash-flow forecast. | The concern about returns and cash conversion checks out against earnings, buybacks and cash use. C and D model prolonged weakness, and A’s own P2 EPS is lower than that implied BofA estimate. The target does not establish a lower terminal margin or the probability of either downside. [Investing.com reporting on BofA](https://ca.investing.com/news/stock-market-news/lennar-stock-price-target-cut-to-48-from-58-by-bofa-on-weak-margins-93CH-5020822), [Lennar FY26 results](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm). |
| **Near-term cross-check, Equibles** | Its December 17 bridge used about **234m shares** and estimated a Q1 loss of **$0.26 per share**. It has a one-quarter earnings horizon and no discount rate. | The primary guide supports its zero home-sale spread. Its corporate, other segment and tax assumptions are estimates. The bridge supports a weak start to FY27 and says little about long-run capital release. [Equibles Q4 review and Q1 bridge](https://equibles.com/research/lennar-len-q4-2026-earnings-our-forecast-vs-the-results), [Lennar FY27 Q1 guidance](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm). |

## Revised schedules

USD millions. P1 ends December 21, 2027 and P10 ends December 21, 2036. `WC / other` is investment in working capital and other operating capital. P1 net borrowing includes payment of opening accrued interest. Unmodified segment drivers and their schedules carry forward.

### A — Gradual Normalization

| P | Revenue | EBIT | Cash tax | Common NI | Capex / D&A | WC / other | Net investment | Net borrowing | Capital / debt | Owner CF / PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26,049 | 207 | 0 | −41 | 138 / 115 | −1,369 / 0 | −1,345 | −284 | 22,999 / 4,033 | 1,021 / 932 |
| 2 | 26,467 | 316 | 5 | 76 | 140 / 116 | −819 / −4 | −799 | −142 | 22,200 / 3,891 | 734 / 611 |
| 3 | 29,458 | 1,474 | 298 | 949 | 156 / 130 | −197 / −4 | −174 | −31 | 22,027 / 3,861 | 1,092 / 829 |
| 4 | 32,631 | 2,023 | 443 | 1,353 | 173 / 144 | 541 / −4 | 566 | 100 | 22,593 / 3,961 | 887 / 615 |
| 5 | 35,057 | 2,466 | 550 | 1,683 | 186 / 154 | 245 / −4 | 273 | 48 | 22,866 / 4,009 | 1,458 / 922 |
| 6 | 37,933 | 3,055 | 693 | 2,124 | 201 / 167 | 611 / −4 | 641 | 114 | 23,507 / 4,123 | 1,597 / 921 |
| 7 | 41,471 | 4,502 | 1,046 | 3,211 | 220 / 182 | 436 / −4 | 470 | 83 | 23,977 / 4,206 | 2,825 / 1,487 |
| 8 | 39,712 | 2,358 | 520 | 1,590 | 210 / 175 | 1,272 / −4 | 1,304 | 231 | 25,281 / 4,438 | 517 / 248 |
| 9 | 42,160 | 3,619 | 826 | 2,531 | 223 / 186 | 11 / −4 | 46 | 8 | 25,326 / 4,446 | 2,493 / 1,093 |
| 10 | 43,754 | 4,076 | 938 | 2,875 | 232 / 193 | 421 / −4 | 456 | 81 | 25,783 / 4,527 | 2,499 / 999 |

### B — Builder Share Gains

| P | Revenue | EBIT | Cash tax | Common NI | Capex / D&A | WC / other | Net investment | Net borrowing | Capital / debt | Owner CF / PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 26,337 | 197 | 0 | −42 | 153 / 119 | −1,601 / 0 | −1,567 | −323 | 22,778 / 3,994 | 1,202 / 1,097 |
| 2 | 27,254 | 717 | 106 | 387 | 158 / 123 | −1,114 / 17 | −1,062 | −188 | 21,716 / 3,805 | 1,261 / 1,049 |
| 3 | 32,419 | 1,892 | 403 | 1,273 | 188 / 146 | 510 / 17 | 569 | 101 | 22,285 / 3,906 | 805 / 611 |
| 4 | 37,236 | 2,976 | 677 | 2,075 | 216 / 168 | 769 / 17 | 835 | 148 | 23,120 / 4,054 | 1,388 / 962 |
| 5 | 41,025 | 3,639 | 838 | 2,568 | 238 / 185 | 348 / 17 | 419 | 74 | 23,538 / 4,129 | 2,224 / 1,406 |
| 6 | 44,565 | 4,188 | 971 | 2,979 | 258 / 201 | 929 / 17 | 1,004 | 178 | 24,542 / 4,307 | 2,153 / 1,242 |
| 7 | 48,565 | 5,344 | 1,252 | 3,843 | 282 / 219 | 619 / 17 | 699 | 124 | 25,241 / 4,431 | 3,268 / 1,720 |
| 8 | 48,242 | 3,711 | 850 | 2,605 | 280 / 217 | 1,988 / 17 | 2,068 | 367 | 27,309 / 4,797 | 904 / 434 |
| 9 | 52,484 | 5,122 | 1,191 | 3,654 | 304 / 236 | 112 / 17 | 197 | 35 | 27,506 / 4,832 | 3,491 / 1,530 |
| 10 | 54,717 | 5,562 | 1,299 | 3,985 | 317 / 246 | 667 / 17 | 755 | 134 | 28,262 / 4,966 | 3,363 / 1,345 |

### C — Formation Downshift

| P | Revenue | EBIT | Cash tax | Common NI | Capex / D&A | WC / other | Net investment | Net borrowing | Capital / debt | Owner CF / PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25,052 | −266 | 0 | −531 | 118 / 110 | −1,509 / 0 | −1,501 | −311 | 22,844 / 4,005 | 659 / 602 |
| 2 | 22,699 | −776 | 0 | −1,024 | 107 / 100 | −1,002 / −25 | −1,021 | −181 | 21,823 / 3,824 | −184 / −154 |
| 3 | 23,789 | −163 | 0 | −400 | 112 / 105 | −644 / −25 | −662 | −117 | 21,161 / 3,707 | 144 / 110 |
| 4 | 25,174 | 361 | 11 | 119 | 118 / 111 | −426 / −25 | −443 | −79 | 20,718 / 3,629 | 484 / 335 |
| 5 | 27,003 | 801 | 45 | 530 | 127 / 119 | 167 / −25 | 150 | 27 | 20,868 / 3,655 | 406 / 257 |
| 6 | 28,457 | 1,220 | 77 | 915 | 134 / 125 | 340 / −25 | 323 | 57 | 21,191 / 3,712 | 649 / 374 |
| 7 | 30,799 | 2,082 | 339 | 1,510 | 145 / 136 | 99 / −25 | 83 | 15 | 21,274 / 3,727 | 1,442 / 759 |
| 8 | 30,137 | 1,051 | 203 | 615 | 142 / 133 | 1,255 / −25 | 1,239 | 220 | 22,513 / 3,947 | −404 / −194 |
| 9 | 31,615 | 1,794 | 381 | 1,166 | 149 / 139 | −1,004 / −25 | −1,019 | −181 | 21,494 / 3,766 | 2,004 / 878 |
| 10 | 32,844 | 2,372 | 526 | 1,609 | 154 / 145 | −374 / −25 | −389 | −69 | 21,105 / 3,697 | 1,929 / 771 |

### D — Land Bank Break

| P | Revenue | EBIT | Cash tax | Common NI | Capex / D&A | WC / other | Net investment | Net borrowing | Capital / debt | Owner CF / PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25,283 | −196 | 0 | −494 | 137 / 111 | −1,255 / 0 | −1,230 | −263 | 23,115 / 4,054 | 472 / 431 |
| 2 | 23,796 | −1,058 | 0 | −1,342 | 128 / 105 | −18 / −9 | −4 | −1 | 23,111 / 4,053 | −1,338 / −1,114 |
| 3 | 24,693 | −1,028 | 0 | −1,312 | 133 / 109 | −424 / −9 | −409 | −72 | 22,702 / 3,980 | −975 / −741 |
| 4 | 26,247 | −298 | 0 | −578 | 142 / 115 | 68 / −9 | 85 | 15 | 22,787 / 3,995 | −647 / −449 |
| 5 | 28,496 | 314 | 3 | 29 | 154 / 125 | 312 / −9 | 331 | 59 | 23,118 / 4,054 | −243 / −154 |
| 6 | 30,560 | 613 | 26 | 301 | 165 / 134 | 541 / −9 | 563 | 100 | 23,680 / 4,154 | −161 / −93 |
| 7 | 33,213 | 1,361 | 83 | 985 | 179 / 146 | 385 / −9 | 409 | 73 | 24,090 / 4,226 | 648 / 341 |
| 8 | 32,555 | 521 | 18 | 205 | 176 / 143 | 1,082 / −9 | 1,105 | 196 | 25,195 / 4,422 | −705 / −338 |
| 9 | 34,384 | 1,657 | 104 | 1,241 | 186 / 151 | −1,642 / −9 | −1,617 | −287 | 23,578 / 4,136 | 2,571 / 1,127 |
| 10 | 35,783 | 2,534 | 288 | 1,952 | 193 / 157 | −864 / −9 | −838 | −149 | 22,740 / 3,987 | 2,642 / 1,056 |

| ID | P11 revenue / EBIT / NOPAT | P11 common NI | P11 net investment / borrowing | P11 owner CF | PV explicit | PV terminal |
|---|---:|---:|---:|---:|---:|---:|
| A | 44,957.4 / 4,187.7 / 3,161.7 | 2,955.5 | 905.7 / 160.6 | 2,210.4 | 8,657.1 | 12,902.5 |
| B | 56,222.2 / 5,715.3 / 4,315.1 | 4,094.1 | 1,236.1 / 219.2 | 3,077.1 | 11,396.8 | 17,961.9 |
| C | 33,747.1 / 2,437.1 / 1,840.0 | 1,661.4 | 527.1 / 93.5 | 1,227.8 | 3,738.9 | 7,166.7 |
| D | 36,767.1 / 2,603.3 / 1,965.5 | 1,748.6 | 563.0 / 99.8 | 1,285.5 | 65.9 | 7,503.4 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| A durable mortgage-channel change raises the whole purchase market and accelerates deposit turnover. | Recovery is gradual and comes primarily through ordinary affordability and turnover. | FHFA raised the 2027 conforming limit to $855,400, far above Lennar’s $350k Q1 guided ASP. FHFA’s lock-in research supports a turnover response, but the announced limit change does not show a new mass-market financing regime. [FHFA 2027 limits](https://www.fhfa.gov/news/news-release/fhfa-announces-conforming-loan-limit-for-2027), [FHFA lock-in research](https://www.fhfa.gov/research/papers/wp2403). | A covers ordinary turnover relief. A regime change would be distinct, but current evidence does not support adding it. F5. |
| Lennar gains sites as weaker builders cut back, then uses local density to gain share. | Lennar’s post-cycle share remains close to today’s. | LGI reduced communities and lots, and Lennar reports a shorter build cycle. Horton’s 2026 lot position and Millrose funding for Dream Finders show that meaningful competition remains. [LGI FY25 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1580670/000158067026000019/lgih-20251231.htm), [Horton FY26 10-K, lots and Forestar](https://www.sec.gov/Archives/edgar/data/882184/000088218426000157/dhi-20260930.htm), [Millrose Q3 results](https://ir.millroseproperties.com/news/news-details/2026/Millrose-Properties-Reports-Third-Quarter-2026-Financial-Results/default.aspx). | **B, $127.48.** |
| The population and insurance shock persists in the markets where Lennar has the most capacity. | Home purchases recover when mortgage payments stabilize. | Census December 17 estimates put Florida growth at 0.3% and Texas at 0.6%, versus 1.8% and 2.0% in 2024. Treasury’s insurance study links higher premiums and nonrenewals to exposure. One year of population data cannot establish long-run household formation. [Census Vintage 2026 migration release](https://www.census.gov/newsroom/press-releases/2026/net-international-migration-historic-low.html), [Treasury FIO insurance report](https://home.treasury.gov/news/press-releases/jy2791). | **C, $49.95.** |
| Slower takedowns raise fees, impair deposits and force a lasting move to owned land. | The same finished-lot economics persist through a trough. | Management identified longer lot hold times. The contract allows temporary pauses, while Lennar identifies other providers. A prolonged break requires more than a single Millrose interruption. [LEN FY26 results](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm), [Master Option Agreement](https://www.sec.gov/Archives/edgar/data/2017206/000119312525022336/d760441dex106.htm), [LEN August 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm). | **D, $35.93.** |
| Creditors tighten at the same time as inventory and collateral fall, leaving common with no recovery. | Operating cutbacks and ordinary refinancing are sufficient. | Lennar has undrawn credit and collateralized mortgage funding, while historic WCI experienced a funding failure followed by Chapter 11. [October revolver agreement](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936dex101.htm), [WCI Chapter 11 release](https://www.sec.gov/Archives/edgar/data/1137778/000119312508167989/dex991.htm). | **E, $0.00.** |
| Rival supply expands without a matching rise in demand, compressing prices despite healthy household growth. | Lower starts and proven demand eventually restore adequate margins. | Federal supply and manufactured-home measures are real, and qualifying build-to-rent is excepted from the large-investor restriction. I found no evidence of rollout at a scale that would independently reset Lennar’s national pricing. [P.L. 119-101, Title X and §1001(a)(2)](https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm), [Freddie Mac Duty to Serve plan](https://www.fhfa.gov/document/d/dtsp/freddie-mac-2025-2027-duty-to-serve-ump-redline-updated-oct2026-ua.pdf#page=18). | **F5.** Competition is in the margins of A–D. A separate policy-led supply outcome lacks evidence of scale. |

## Findings

Weighted effects use the outcome values printed to cents at each successive step. Only applied findings have an effect.

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Evergreen access survives, but the initial-lot fee and unmatched portfolio yield comparison do not support the A/B terminal `R` premium. [Millrose Master Program, Schedule 1](https://www.sec.gov/Archives/edgar/data/2017206/000119312525022336/d760441dex105.htm), [September 10-Q, yields and lives](https://www.sec.gov/Archives/edgar/data/2017206/000119312526447297/ck0002017206-20260930.htm). | Partly confirmed | −$0.5995 |
| F2 | Calculation error | The forecast applied the federal loss limitation to blended federal and state tax. Use 21% and the federal 80% ceiling for new losses, retaining the separate legacy-benefit assumption. [26 USC §172](https://uscode.house.gov/us/usc/119-124/t26/s172/), [Lennar FY25 10-K, Note 6](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm). | Confirmed | −$0.0515 |
| F3 | Calculation error | The added FY28 Q1 stub runs through February 2028 and has 91 days. Use 21/91. The removed FY27 Q1 stub remains 21/90. | Confirmed | +$0.0000 at stated precision |
| F4 | Assumption | Deposits are less liquid than book values suggest. Evidence supports a distinction between inventory conversion and deposit recovery, which the existing cases already capture. [Lennar August 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [December 17 management remarks](https://www.nasdaq.com/articles/lennar-len-q4-2026-earnings-call-transcript). | Partly confirmed | |
| F5 | Assumption | The identified credit and supply policy changes have insufficient demonstrated scale for a distinct outcome. [FHFA 2027 limits](https://www.fhfa.gov/news/news-release/fhfa-announces-conforming-loan-limit-for-2027), [P.L. 119-101](https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm). | Rejected | |
| F6 | Calculation error | Independent reconstruction reproduced all original values to the cent. No further error emerged in annual funding identities, research sizes or the creditor waterfall. [LEN FY26 balance sheet and guidance](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm). | Rejected | |
| F7 | Assumption | Treasury displayed a December 21 effective date but no numeric par cells. The newer observable 5.010% is an intraday market yield. The December 18 par number remains the latest numerically verified input. [Treasury curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612), [Equibles intraday yields](https://equibles.com/bond-yields). | Partly confirmed | |
| F8 | Outside discrepancy | StockAnaliz’s $195 bull exit falls to about $110.07 after adjusting the 2030 exit for constant shares and discounting. Transparent scenario inputs, with incomplete interim cash flows. [StockAnaliz assumptions and exit table](https://stockanaliz.com/stocks/len/forecast/). | Partly confirmed | |
| F9 | Outside discrepancy | Stock Analyza’s $60.58 central figure reflects a short earnings exit and a residual-income cross-check. Its adverse operating story was already tested. Readable secondary model with shared inputs across both methods. [Stock Analyza December 17 valuation](https://stockanalyza.com/analysis/len/). | Partly confirmed | |
| F10 | Outside discrepancy | BofA’s $48 target reflects weaker relative returns and a FY28 earnings multiple. The public secondary report does not expose the full forecast. [Investing.com report on BofA’s December 18 note](https://ca.investing.com/news/stock-market-news/lennar-stock-price-target-cut-to-48-from-58-by-bofa-on-weak-margins-93CH-5020822). | Partly confirmed | |
| F11 | Outside discrepancy | Equibles’ Q1 earnings bridge corroborates the near-zero guided home-sale spread. The published one-quarter bridge supplies no long-run owner cash-flow test. [Equibles December 17 review](https://equibles.com/research/lennar-len-q4-2026-earnings-our-forecast-vs-the-results), [Lennar guidance](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm). | Confirmed as near-term evidence | |

## Workings

| Outcome | Modeled value | Independently recomputed value after corrections |
|---|---:|---:|
| A — Gradual Normalization | $95.45 | $94.71 |
| B — Builder Share Gains | $128.48 | $127.48 |
| C — Formation Downshift | $50.11 | $49.95 |
| D — Land Bank Break | $36.18 | $35.93 |
| E — Funding Restructuring | $0.00 | $0.00 |

The independent PowerShell rebuild and checks are saved in [03-refute-rebuild.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261221T202741Z-cdc8/workings/03-refute-rebuild.ps1) and [03-refute-reconcile.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261221T202741Z-cdc8/workings/03-refute-reconcile.ps1).

## Consensus

Consensus is a diagnostic only. MarketScreener’s November fiscal-year estimates are $26,655m and $29,252m in revenue and $603.1m and $986.9m in net income for FY27 and FY28. I rebased sales with reported quarterly consensus where available. For the December 2028 stub I used FY28 Q1 seasonality and BullBay’s FY29 mean sales. Quarterly net income coverage was incomplete, so I day-weighted annual earnings. The final December stub uses FY29 adjusted EPS from **one** analyst, converted at 238.0m shares. Rebased EPS is rebased net income divided by 238.0m, and is distinct from vendors’ separately averaged EPS. The weighted model conditions on the 98% going-concern outcomes because E has no P1/P2 earnings schedule. [MarketScreener annual and quarterly estimates](https://www.marketscreener.com/quote/stock/LENNAR-CORPORATION-13379/finances/), [BullBay estimates and contributor counts](https://bullbay.com/stocks/lennar/forecasts).

| Period | Series | Revenue, $m | Net income, $m | EPS |
|---|---|---:|---:|---:|
| P1 | Rebased consensus | 26,698.35 | 625.03 | $2.63 |
| P1 | Weighted model, conditional on going concern | 25,892.61 | −153.04 | −$0.64 |
| P1 | A — Gradual Normalization | 26,048.84 | −40.63 | −$0.17 |
| P2 | Rebased consensus | 29,340.47 | 1,065.29 | $4.48 |
| P2 | Weighted model, conditional on going concern | 25,832.66 | −144.64 | −$0.61 |
| P2 | A — Gradual Normalization | 26,466.74 | 76.14 | $0.32 |

In P1, A is only about 2.4% below consensus revenue, yet common income is $666m lower. The main gap is the model’s thinner spread between home gross profit and selling costs, plus corporate costs and financing. In P2, A still has about 70,000 closings and a 1.2% consolidated operating margin, while consensus assumes a much earlier recovery in both revenue and earnings. C and D deepen the weighted gap. The latest company guidance anchors Q1 and the FY27 delivery plan. It offers limited evidence about the speed of the subsequent margin recovery. [Lennar FY26 earnings exhibit, outlook and FY27 Q1 guidance](https://www.sec.gov/Archives/edgar/data/920760/000162828026079770/ex991-20261130x8kq4.htm).

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | $109.32 | $83.25 | $90.13 | $111.24 |
| B | $147.78 | $111.58 | $120.90 | $138.99 |
| C | $57.89 | $43.72 | $47.40 | $49.95 |
| D | $43.71 | $29.90 | $33.18 | $35.93 |
| E | $0.00 | $0.00 | $0.00 | $0.00, no operating peak |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.55 → 0.55 | $95.45 → $94.72 |
| F1 | B | 0.20 → 0.20 | $128.48 → $127.49 |
| F2 | A | 0.55 → 0.55 | $94.72 → $94.71 |
| F2 | B | 0.20 → 0.20 | $127.49 → $127.48 |
| F2 | C | 0.15 → 0.15 | $50.11 → $49.95 |
| F2 | D | 0.08 → 0.08 | $36.18 → $35.93 |
| F3 | A–D | Unchanged | Timing corrected. Each value is unchanged to the cent. |

**Weighted fair value is $87.95 per share.** The printed outcome values and the JSON both recompute to $87.9534 before rounding, with probabilities summing to 1.00.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Gradual Normalization | 0.55 | $94.71 |
| B | Builder Share Gains | 0.20 | $127.48 |
| C | Formation Downshift | 0.15 | $49.95 |
| D | Land Bank Break | 0.08 | $35.93 |
| E | Funding Restructuring | 0.02 | $0.00 |

```json
[
  {"name": "Gradual Normalization", "probability": 0.55, "fair_value": 94.71},
  {"name": "Builder Share Gains", "probability": 0.20, "fair_value": 127.48},
  {"name": "Formation Downshift", "probability": 0.15, "fair_value": 49.95},
  {"name": "Land Bank Break", "probability": 0.08, "fair_value": 35.93},
  {"name": "Funding Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```