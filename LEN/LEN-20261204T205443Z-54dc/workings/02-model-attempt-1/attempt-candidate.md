# Lennar Corporation valuation model

**Constants** | Valuation date **December 4, 2026** | **`r = 0.0508 + 0.0462 = 0.0970`** | U.S. Treasury nominal 10-year par yield **5.08% on December 3**, the latest published observation at retrieval | Damodaran U.S. implied equity risk premium **4.62% on December 1**, trailing 12 months with adjusted payout | **237.900239 million** diluted LEN-equivalent shares | **$896.458 million** of estimated excess assets | **`L = 16.794543%`**, displayed, calculated as $4,290.351 million of corporate debt divided by $25,546.102 million of August operating invested capital | **`g = 2.50%`** | USD millions except per-share amounts, home counts and USD thousands per home. [Treasury Daily Par Yield Curve, December 3 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve), [Damodaran, December 1 Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Lennar Q3 FY2026 10-Q, cover, balance sheets and VIE footnotes](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

## 1. Outcome schedules and values

### Opening balance and first forecast period

**The probability-weighted value is $125.24 per LEN share.** The model uses ten annual periods, with a December 4 valuation anniversary and payment at each period end. P10 revenue growth is 4.37%–4.45% across the going concerns, within two percentage points of terminal growth. The first period uses 361 days of fiscal 2027 and four days of fiscal 2028. Later operating schedules use the corresponding fiscal years as approximations for the four-day difference.

The August cash balance becomes an estimated **$1,626.015 million of usable homebuilding cash** at valuation. Starting with $1,150.115 million, remove $29.600 million of consolidated VIE cash. Add $340 million of estimated Q4 common earnings and $42 million of D&A, subtract $62 million of capex, release $800 million of WIP, and invest $280 million in deposits. Add the $40 million term draw and subtract $119 million of dividends and $250 million of estimated buybacks. I assume the $600 million October note issue replaced an equal revolver draw and deduct $5.5 million of issuance costs. The prospectus specifies general corporate purposes and $594.5 million in net proceeds. Actual revolver repayment and December cash were unavailable. The estimated buybacks reduce opening cash while the share denominator stays at the latest disclosed economic share count. [Lennar Q3 FY2026 10-Q, balance sheets, cash flows and Note 7](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar October 2026 note prospectus, Use of Proceeds](https://www.sec.gov/Archives/edgar/data/920760/000119312526421862/d184105d424b5.htm), [Lennar October 26 credit amendment 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm).

The $850 million operating cash floor leaves $776.015 million of excess cash. The securities contribution is $120.443 million after a realization reserve. Its inputs are $58.693 million of quoted equity, half of $72.657 million of unquoted equity, and $38.804 million of other available-for-sale securities, less a 10% reserve. The forecast excludes income on these excess assets. Mortgage and restricted cash stay with their businesses. The opening operating balance is $25,046.102 million, made up of $850 million of cash, $17,395.773 million of net operating working capital, $662.838 million of PP&E and $6,137.491 million of other net long-term operating assets. Funding is $4,330.351 million of corporate debt, $137.461 million of noncontrolling interests and $20,578.290 million of common operating equity. PP&E starts from the latest annual disclosure plus estimated net Q4 additions. [Lennar Q3 FY2026 10-Q, Note 2 asset composition and Note 8 fair value tables](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar FY2025 10-K, Operating Properties and Equipment](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm).

P1 begins from the Q4 guidance midpoints of 20,000 orders, 22,500 deliveries and $375,000 ASP. Added to nine-month deliveries of 58,222, the guidance implies roughly 80,722 FY2026 deliveries. August backlog of 16,857 plus guided orders less guided deliveries gives an estimated 14,357 homes entering FY2027. P1 then uses about 1,720 communities, 3.78 monthly net orders per community, and a closing-backlog adjustment. This yields about 77,200 consolidated closings at $371,000, below the Q4 delivery pace and price. Q3 orders were already down 9% and the first model year assumes weaker absorption, with U.S. single-family starts projected to soften. P1 consolidated EBIT is about $1.60–$1.61 billion and common earnings about $1.04 billion. This reflects continued concessions and the absence of Q3’s one-time Financial Services litigation benefit. Lennar’s FY2026 release was scheduled for December 16, so the bridge and FY2027 starting balances are estimates. [Lennar Q3 FY2026 results, Q4 Guidance and Operating Highlights](https://investors.lennar.com/press-releases/2026/09-16-2026-213038087), [Lennar December 2 release calendar](https://investors.lennar.com/press-releases/2026/12-02-2026-213019513), [Fannie Mae November 2026 Housing Forecast, single-family starts and sales rows](https://www.fanniemae.com/media/58571/display).

### Schedule conventions

All schedules below are model outputs. `Communities × pace` gives average communities and monthly net orders per community. Regional revenue is shown as East / Central / South Central / West / Other Homebuilding and lots. Ancillary revenue is Financial Services / Multifamily / Lennar Other. Unit costs are hard construction / finished lot including fees / other home costs. Segment earnings are Homebuilding / Financial Services / Multifamily / Lennar Other, before corporate costs. Income deductions are interest / cash tax / noncontrolling income. Regional SG&A is already included in Homebuilding earnings. SBC is already in corporate costs.

Owner cash flow is common net income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. Interest is charged on opening corporate debt. The net borrowing rule applies `L` to net investment, including repayment when investment is negative. Existing maturities refinance in A, B and C. Negative owner cash flow would be borne by holders at `r`, with a fixed share count. The modeled common equity roll is beginning common equity plus net income less owner cash flow. Each year’s operating assets equal debt plus common book equity plus $137.461 million of noncontrolling interests. Minor differences in the displayed schedules are rounding.

### A. Lot Access Holds

**$150.00 per share, floored and unfloored.** Explicit cash flows contribute $15,974.97 million of PV, terminal cash flows $18,813.24 million, and excess assets $896.46 million. P5 revenue is **$32.95 billion versus research’s $31.1 billion**. The difference is primarily about 4,300 additional closings from beginning backlog. P10 is **$50.92 billion versus $50.8 billion**, with essentially the same scale, net price and market share.

In P2–P4, renewed lot access and stronger absorption lower incentives per closing and improve overhead recovery. P5 revenue drops **25.29%** as monthly orders per community fall from 4.30 to 3.29 and net ASP from $453,000 to $412,000. Inventory release partly offsets the earnings loss. P6 still carries weaker absorption and rebuilds WIP. P7–P9 recover from improved order conversion and lower concessions. P10 margin settles at **11.33%**, versus a 10.33% mean over the explicit forecast. Lower regional selling expense per sales dollar and durable trade throughput sustain the difference from the first two adjustment years. P10 also carries higher construction and lot costs than P8, reducing margin from the post-trough recovery level.

| P | Communities × pace | Closings | ASP $k | Revenue by Homebuilding region | Ancillary revenue | Total revenue |
|---|---:|---:|---:|---|---|---:|
| 1 | 1,720 × 3.78 | 77,235 | 370.9 | 6,848 / 6,527 / 5,258 / 10,011 / 173 | 928 / 251 / 78 | 30,073 |
| 2 | 1,750 × 3.94 | 81,452 | 382.8 | 7,454 / 7,104 / 5,724 / 10,896 / 178 | 998 / 269 / 76 | 32,698 |
| 3 | 1,790 × 4.16 | 87,591 | 410.9 | 8,605 / 8,201 / 6,607 / 12,579 / 182 | 1,124 / 300 / 73 | 37,671 |
| 4 | 1,820 × 4.30 | 93,131 | 453.1 | 10,089 / 9,615 / 7,747 / 14,748 / 190 | 1,278 / 370 / 71 | 44,106 |
| 5 | 1,770 × 3.29 | 76,294 | 411.9 | 7,513 / 7,161 / 5,769 / 10,983 / 221 | 988 / 248 / 68 | 32,951 |
| 6 | 1,780 × 3.72 | 76,547 | 432.0 | 7,906 / 7,535 / 6,071 / 11,557 / 188 | 1,025 / 326 / 65 | 34,673 |
| 7 | 1,850 × 4.15 | 88,627 | 448.1 | 9,494 / 9,049 / 7,290 / 13,879 / 192 | 1,211 / 408 / 61 | 41,584 |
| 8 | 1,900 × 4.25 | 95,315 | 462.1 | 10,531 / 10,037 / 8,087 / 15,395 / 198 | 1,329 / 471 / 58 | 46,105 |
| 9 | 1,940 × 4.27 | 98,463 | 473.2 | 11,139 / 10,616 / 8,553 / 16,284 / 203 | 1,395 / 509 / 54 | 48,755 |
| 10 | 1,950 × 4.30 | 99,917 | 487.3 | 11,640 / 11,093 / 8,938 / 17,015 / 208 | 1,446 / 533 / 51 | 50,924 |

| P | Unit costs $k | Homebuilding SG&A | Segment earnings | Corporate, incl. SBC | EBIT / margin | Interest / tax / NCI | Common NI |
|---|---|---:|---|---:|---|---|---:|
| 1 | 163 / 113 / 38 | 2,483 | 1,935 / 382 / 11 / −46 | 672 | 1,610 / 5.35% | 238 / 315 / 14 | 1,043 |
| 2 | 165 / 116 / 39 | 2,609 | 2,560 / 417 / 12 / −43 | 711 | 2,235 / 6.84% | 238 / 478 / 20 | 1,499 |
| 3 | 167 / 121 / 40 | 2,832 | 4,513 / 483 / 15 / −40 | 777 | 4,194 / 11.13% | 242 / 982 / 39 | 2,932 |
| 4 | 168 / 132 / 42 | 3,112 | 7,255 / 564 / 22 / −37 | 858 | 6,946 / 15.75% | 248 / 1,685 / 65 | 4,948 |
| 5 | 168 / 126 / 43 | 2,670 | 3,048 / 405 / −14 / −34 | 727 | 2,678 / 8.13% | 256 / 598 / 24 | 1,801 |
| 6 | 172 / 131 / 43 | 2,759 | 3,887 / 423 / 17 / −30 | 752 | 3,544 / 10.22% | 234 / 826 / 32 | 2,452 |
| 7 | 176 / 138 / 44 | 3,068 | 5,017 / 521 / 24 / −27 | 845 | 4,690 / 11.28% | 245 / 1,116 / 43 | 3,286 |
| 8 | 179 / 144 / 45 | 3,280 | 5,735 / 582 / 30 / −23 | 907 | 5,417 / 11.75% | 262 / 1,297 / 50 | 3,809 |
| 9 | 183 / 150 / 46 | 3,417 | 5,933 / 615 / 34 / −19 | 945 | 5,619 / 11.52% | 273 / 1,345 / 52 | 3,949 |
| 10 | 186 / 156 / 49 | 3,545 | 6,085 / 641 / 36 / −15 | 976 | 5,771 / 11.33% | 282 / 1,382 / 53 | 4,054 |

| P | WIP / lots / deposits | NWC | PP&E / other long-term | Operating assets net | Debt / common equity | ΔNWC | D&A / capex / M&A | Net borrow | Owner cash / PV |
|---|---|---:|---|---:|---|---:|---|---:|---|
| 1 | 8,939 / 836 / 7,049 | 16,010 | 687 / 6,137 | 23,685 | 4,102 / 19,446 | −1,385 | 135 / 159 / 0 | −229 | 2,176 / 1,984 |
| 2 | 9,311 / 912 / 7,095 | 16,360 | 713 / 6,137 | 24,060 | 4,165 / 19,758 | 350 | 147 / 173 / 0 | 63 | 1,187 / 986 |
| 3 | 10,074 / 1,011 / 7,192 | 17,020 | 743 / 6,137 | 24,750 | 4,281 / 20,332 | 660 | 170 / 200 / 0 | 116 | 2,358 / 1,786 |
| 4 | 10,981 / 1,173 / 7,251 | 17,797 | 778 / 6,137 | 25,563 | 4,417 / 21,008 | 777 | 198 / 234 / 0 | 136 | 4,271 / 2,949 |
| 5 | 9,004 / 845 / 6,585 | 15,499 | 805 / 6,137 | 23,291 | 4,036 / 19,118 | −2,298 | 148 / 175 / 0 | −382 | 3,691 / 2,323 |
| 6 | 9,873 / 973 / 6,661 | 16,579 | 833 / 6,137 | 24,399 | 4,222 / 20,040 | 1,080 | 156 / 184 / 0 | 186 | 1,530 / 878 |
| 7 | 11,416 / 1,162 / 6,990 | 18,271 | 866 / 6,137 | 26,124 | 4,511 / 21,475 | 1,692 | 187 / 220 / 0 | 290 | 1,851 / 968 |
| 8 | 12,275 / 1,282 / 7,332 | 19,374 | 903 / 6,137 | 27,264 | 4,703 / 22,424 | 1,103 | 207 / 244 / 0 | 191 | 2,860 / 1,364 |
| 9 | 12,957 / 1,373 / 7,629 | 20,325 | 942 / 6,137 | 28,254 | 4,869 / 23,248 | 951 | 219 / 258 / 0 | 166 | 3,124 / 1,358 |
| 10 | 13,453 / 1,447 / 7,810 | 20,975 | 982 / 6,137 | 28,945 | 4,985 / 23,822 | 650 | 229 / 270 / 0 | 116 | 3,479 / 1,378 |

### B. Lot Advantage Erodes

**$83.44 per share, floored and unfloored.** Explicit cash flows contribute $8,260.02 million of PV, terminal cash flows $10,693.86 million, and excess assets $896.46 million. P5 revenue is **$25.44 billion versus research’s $24.1 billion**, mostly from more backlog-supported closings. P10 revenue is **$36.64 billion versus $36.6 billion**. The 75,662 modeled closings are close to research’s 76,000. Smaller share of a common national market drives the difference from A.

In P2 and P3, community closures and higher effective land and selling costs consume much of the operating recovery. P4 benefits from a temporary improvement in sales pace and price. P5 revenue falls **22.07%**, and the consolidated margin falls to **2.04%** with sticky selling and support costs. P6 earns only $174 million of owner cash after replacement inventory investment. P7–P10 recover as remaining communities fill, fewer unprofitable markets require support and net prices recover. Owned lot inventory remains larger than in A despite fewer homes sold. The **9.88%** P10 margin is above the **6.58%** explicit mean because the latter includes both the change in lot sourcing and a downturn during that adjustment. The mature B case retains roughly $278 million of corporate interest, higher regional overhead per sale than A, and ordinary incremental returns.

| P | Communities × pace | Closings | ASP $k | Revenue by Homebuilding region | Ancillary revenue | Total revenue |
|---|---:|---:|---:|---|---|---:|
| 1 | 1,720 × 3.78 | 77,176 | 370.8 | 6,841 / 6,520 / 5,253 / 10,001 / 173 | 927 / 251 / 78 | 30,044 |
| 2 | 1,700 × 3.70 | 76,052 | 375.7 | 6,832 / 6,511 / 5,246 / 9,987 / 179 | 923 / 257 / 76 | 30,010 |
| 3 | 1,650 × 3.75 | 74,381 | 396.8 | 7,057 / 6,726 / 5,419 / 10,316 / 197 | 938 / 275 / 73 | 31,001 |
| 4 | 1,580 × 3.88 | 73,654 | 422.0 | 7,430 / 7,082 / 5,706 / 10,862 / 214 | 970 / 306 / 71 | 32,640 |
| 5 | 1,500 × 3.20 | 62,020 | 388.8 | 5,765 / 5,495 / 4,427 / 8,428 / 260 | 780 / 215 / 68 | 25,437 |
| 6 | 1,500 × 3.45 | 60,551 | 399.9 | 5,789 / 5,517 / 4,445 / 8,462 / 199 | 778 / 260 / 65 | 25,514 |
| 7 | 1,500 × 3.75 | 65,624 | 417.9 | 6,557 / 6,249 / 5,035 / 9,585 / 180 | 866 / 286 / 61 | 28,820 |
| 8 | 1,505 × 4.03 | 71,028 | 440.0 | 7,473 / 7,122 / 5,738 / 10,924 / 177 | 968 / 333 / 58 | 32,791 |
| 9 | 1,515 × 4.13 | 74,246 | 451.1 | 8,007 / 7,631 / 6,149 / 11,705 / 178 | 1,029 / 353 / 54 | 35,107 |
| 10 | 1,525 × 4.17 | 75,662 | 462.1 | 8,360 / 7,967 / 6,419 / 12,221 / 183 | 1,066 / 375 / 51 | 36,642 |

| P | Unit costs $k | Homebuilding SG&A | Segment earnings | Corporate, incl. SBC | EBIT / margin | Interest / tax / NCI | Common NI |
|---|---|---:|---|---:|---|---|---:|
| 1 | 163 / 113 / 38 | 2,482 | 1,926 / 381 / 11 / −46 | 672 | 1,600 / 5.33% | 238 / 312 / 14 | 1,036 |
| 2 | 165 / 117 / 40 | 2,480 | 1,659 / 377 / 11 / −43 | 676 | 1,327 / 4.42% | 238 / 247 / 11 | 832 |
| 3 | 169 / 122 / 42 | 2,610 | 2,204 / 383 / 12 / −40 | 692 | 1,868 / 6.03% | 264 / 383 / 16 | 1,205 |
| 4 | 170 / 130 / 44 | 2,637 | 3,115 / 399 / 15 / −37 | 715 | 2,777 / 8.51% | 268 / 617 / 25 | 1,867 |
| 5 | 170 / 121 / 46 | 2,280 | 905 / 294 / −14 / −34 | 632 | 520 / 2.04% | 272 / 43 / 3 | 202 |
| 6 | 172 / 122 / 45 | 2,280 | 1,453 / 291 / 10 / −30 | 637 | 1,086 / 4.26% | 250 / 195 / 8 | 632 |
| 7 | 176 / 126 / 45 | 2,415 | 2,313 / 335 / 12 / −27 | 684 | 1,950 / 6.77% | 256 / 414 / 17 | 1,263 |
| 8 | 179 / 132 / 46 | 2,587 | 3,342 / 388 / 17 / −23 | 739 | 2,985 / 9.10% | 262 / 676 / 27 | 2,020 |
| 9 | 183 / 136 / 47 | 2,701 | 3,674 / 418 / 18 / −19 | 773 | 3,318 / 9.45% | 271 / 759 / 30 | 2,258 |
| 10 | 184 / 141 / 48 | 2,775 | 3,978 / 436 / 20 / −15 | 797 | 3,622 / 9.88% | 277 / 835 / 33 | 2,477 |

| P | WIP / lots / deposits | NWC | PP&E / other long-term | Operating assets net | Debt / common equity | ΔNWC | D&A / capex / M&A | Net borrow | Owner cash / PV |
|---|---|---:|---|---:|---|---:|---|---:|---|
| 1 | 8,935 / 836 / 7,048 | 16,008 | 687 / 6,137 | 23,682 | 4,101 / 19,444 | −1,388 | 135 / 159 / 0 | −229 | 2,171 / 1,979 |
| 2 | 8,918 / 931 / 7,078 | 16,149 | 711 / 6,137 | 23,848 | 4,129 / 19,581 | 141 | 135 / 159 / 0 | 28 | 694 / 577 |
| 3 | 9,381 / 1,120 / 6,806 | 16,506 | 736 / 6,137 | 24,229 | 4,193 / 19,899 | 357 | 140 / 164 / 0 | 64 | 887 / 672 |
| 4 | 9,880 / 1,392 / 6,435 | 16,855 | 762 / 6,137 | 24,604 | 4,256 / 20,211 | 349 | 147 / 173 / 0 | 63 | 1,555 / 1,074 |
| 5 | 8,214 / 1,307 / 5,652 | 14,748 | 782 / 6,137 | 22,518 | 3,906 / 18,474 | −2,107 | 114 / 135 / 0 | −350 | 1,938 / 1,220 |
| 6 | 8,525 / 1,441 / 5,661 | 15,279 | 803 / 6,137 | 23,069 | 3,998 / 18,933 | 531 | 115 / 135 / 0 | 93 | 174 / 100 |
| 7 | 9,060 / 1,638 / 5,650 | 15,815 | 826 / 6,137 | 23,628 | 4,092 / 19,398 | 536 | 130 / 153 / 0 | 94 | 798 / 418 |
| 8 | 9,805 / 1,862 / 5,721 | 16,653 | 852 / 6,137 | 24,493 | 4,237 / 20,118 | 839 | 148 / 174 / 0 | 145 | 1,300 / 620 |
| 9 | 10,221 / 1,988 / 5,836 | 17,191 | 880 / 6,137 | 25,058 | 4,332 / 20,589 | 538 | 158 / 186 / 0 | 95 | 1,787 / 777 |
| 10 | 10,533 / 2,101 / 5,916 | 17,638 | 909 / 6,137 | 25,534 | 4,412 / 20,985 | 447 | 165 / 194 / 0 | 80 | 2,081 / 825 |

### C. Acquisition-Led Expansion

**$177.07 per share, floored and unfloored.** Explicit cash flows contribute $15,521.38 million of PV, terminal cash flows $25,706.61 million, and excess assets $896.46 million. P5 revenue is **$36.46 billion versus research’s $35.1 billion** because more of the acquired-network backlog closes during the trough. P10 is **$62.25 billion versus $62.2 billion**. The added share comes from acquired community networks, with a four-point shift in closing mix from West to South Central by P10.

P2–P4 volume growth reflects acquisitions and a recovery of net orders. Purchase consideration, integration and incremental WIP absorb early cash. P5 revenue declines **23.58%**, with net ASP falling from $447,000 to $400,000 and temporary concessions rising. P6–P9 margins improve as acquired communities fill and local scheduling density rises. The P10 margin falls to **12.65%** from 13.90% in P8–P9 as costs catch up and the mix continues to shift toward affordable homes. The explicit mean is **11.12%**, including early integration and the downturn. P10 cost per closing remains below A’s through smaller average floor plans, greater purchasing throughput and a less expensive regional mix. It still includes integration expense and higher nominal lot basis.

| P | Communities × pace | Closings | ASP $k | Revenue by Homebuilding region | Ancillary revenue | Total revenue |
|---|---:|---:|---:|---|---|---:|
| 1 | 1,721 × 3.78 | 77,255 | 370.8 | 6,850 / 6,529 / 5,261 / 10,011 / 173 | 928 / 251 / 78 | 30,081 |
| 2 | 1,790 × 3.97 | 83,350 | 382.2 | 7,648 / 7,289 / 5,960 / 10,962 / 179 | 1,019 / 275 / 76 | 33,407 |
| 3 | 1,870 × 4.25 | 92,884 | 408.6 | 9,147 / 8,718 / 7,234 / 12,850 / 189 | 1,185 / 337 / 73 | 39,733 |
| 4 | 1,975 × 4.39 | 102,196 | 446.6 | 11,046 / 10,528 / 8,863 / 15,203 / 210 | 1,384 / 408 / 71 | 47,712 |
| 5 | 2,010 × 3.32 | 86,846 | 400.3 | 8,448 / 8,052 / 6,875 / 11,387 / 261 | 1,097 / 274 / 68 | 36,461 |
| 6 | 2,080 × 3.75 | 89,984 | 422.2 | 9,272 / 8,837 / 7,653 / 12,233 / 216 | 1,178 / 373 / 65 | 39,827 |
| 7 | 2,150 × 4.15 | 103,286 | 442.1 | 11,189 / 10,664 / 9,363 / 14,443 / 222 | 1,391 / 475 / 61 | 47,807 |
| 8 | 2,260 × 4.36 | 115,201 | 458.8 | 13,005 / 12,395 / 11,032 / 16,417 / 232 | 1,588 / 568 / 58 | 55,295 |
| 9 | 2,320 × 4.41 | 121,227 | 470.4 | 14,093 / 13,432 / 12,117 / 17,389 / 238 | 1,700 / 602 / 54 | 59,625 |
| 10 | 2,350 × 4.46 | 124,809 | 477.2 | 14,779 / 14,086 / 12,877 / 17,814 / 244 | 1,768 / 633 / 51 | 62,252 |

| P | Unit costs $k | Homebuilding SG&A | Segment earnings | Corporate, incl. SBC | EBIT / margin | Interest / tax / NCI | Common NI |
|---|---|---:|---|---:|---|---|---:|
| 1 | 163 / 113 / 38 | 2,484 | 1,937 / 382 / 11 / −46 | 673 | 1,612 / 5.36% | 238 / 315 / 14 | 1,044 |
| 2 | 165 / 115 / 39 | 2,678 | 2,746 / 428 / 13 / −43 | 755 | 2,388 / 7.15% | 238 / 517 / 21 | 1,612 |
| 3 | 166 / 121 / 40 | 2,994 | 4,795 / 515 / 19 / −40 | 854 | 4,434 / 11.16% | 260 / 1,038 / 41 | 3,095 |
| 4 | 168 / 131 / 42 | 3,377 | 7,810 / 621 / 25 / −37 | 956 | 7,462 / 15.64% | 281 / 1,808 / 70 | 5,303 |
| 5 | 167 / 123 / 43 | 2,950 | 3,218 / 463 / −15 / −34 | 805 | 2,827 / 7.75% | 300 / 624 / 25 | 1,877 |
| 6 | 169 / 129 / 43 | 3,136 | 4,709 / 505 / 21 / −30 | 871 | 4,334 / 10.88% | 280 / 1,016 / 39 | 2,998 |
| 7 | 172 / 136 / 44 | 3,518 | 6,476 / 616 / 31 / −27 | 972 | 6,125 / 12.81% | 304 / 1,466 / 57 | 4,298 |
| 8 | 176 / 143 / 45 | 3,890 | 8,008 / 720 / 40 / −23 | 1,061 | 7,684 / 13.90% | 327 / 1,858 / 71 | 5,427 |
| 9 | 179 / 150 / 46 | 4,125 | 8,593 / 778 / 43 / −19 | 1,110 | 8,285 / 13.90% | 350 / 2,006 / 77 | 5,853 |
| 10 | 183 / 158 / 48 | 4,281 | 8,166 / 812 / 45 / −15 | 1,136 | 7,873 / 12.65% | 364 / 1,897 / 73 | 5,539 |

| P | WIP / lots / deposits | NWC | PP&E / other long-term | Operating assets net | Debt / common equity | ΔNWC | D&A / capex / M&A | Net borrow | Owner cash / PV |
|---|---|---:|---|---:|---|---:|---|---:|---|
| 1 | 8,945 / 837 / 7,050 | 16,018 | 687 / 6,141 | 23,696 | 4,104 / 19,455 | −1,378 | 135 / 159 / 4 | −227 | 2,168 / 1,976 |
| 2 | 9,877 / 953 / 7,212 | 17,040 | 714 / 6,491 | 25,095 | 4,339 / 20,619 | 1,023 | 150 / 177 / 350 | 235 | 447 / 372 |
| 3 | 11,307 / 1,155 / 7,497 | 18,604 | 745 / 6,991 | 27,191 | 4,691 / 22,363 | 1,564 | 179 / 211 / 500 | 352 | 1,351 / 1,023 |
| 4 | 12,448 / 1,430 / 7,886 | 19,947 | 784 / 7,491 | 29,072 | 5,007 / 23,928 | 1,343 | 215 / 253 / 500 | 316 | 3,738 / 2,581 |
| 5 | 10,081 / 1,036 / 7,670 | 17,633 | 813 / 7,791 | 27,087 | 4,673 / 22,276 | −2,315 | 164 / 193 / 300 | −333 | 3,530 / 2,222 |
| 6 | 11,450 / 1,252 / 7,948 | 19,412 | 845 / 8,291 | 29,398 | 5,061 / 24,199 | 1,779 | 179 / 211 / 500 | 388 | 1,075 / 617 |
| 7 | 13,120 / 1,495 / 8,308 | 21,268 | 883 / 8,741 | 31,742 | 5,455 / 26,150 | 1,856 | 215 / 253 / 450 | 394 | 2,348 / 1,228 |
| 8 | 14,593 / 1,717 / 8,824 | 23,084 | 927 / 9,091 | 33,953 | 5,826 / 27,989 | 1,816 | 249 / 293 / 350 | 371 | 3,588 / 1,711 |
| 9 | 15,465 / 1,861 / 9,228 | 24,257 | 975 / 9,341 | 35,423 | 6,073 / 29,213 | 1,173 | 268 / 316 / 250 | 247 | 4,629 / 2,012 |
| 10 | 16,237 / 2,006 / 9,518 | 25,340 | 1,025 / 9,466 | 36,681 | 6,284 / 30,259 | 1,083 | 280 / 330 / 125 | 211 | 4,493 / 1,780 |

### D. Liquidity-Driven Restructuring

**$0.00 per share floored, −$3.53 per share unfloored.** The conditional middle case uses a P5 workout, an August-sized asset base and a $1.1 billion additional draw consumed before restructuring. The model removes $920.8 million of identified nonrecourse VIE liabilities and the associated asset balances from parent recovery. Residential and commercial mortgage funding claims remain paired with Financial Services asset realizations. The gross percentages below are judgments for a forced process, after remaining construction costs in the WIP realization rate. Existing deposits, completion costs and the lien structure make book equity especially unreliable in this outcome. WCI provides evidence of the mechanism rather than a Lennar-specific recovery percentage. [Lennar Q3 FY2026 10-Q, assets, liabilities, VIE footnotes and commitments](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [WCI FY2013 10-K, reorganization and creditor treatment](https://www.sec.gov/Archives/edgar/data/1574532/000104746914001494/a2218205z10-k.htm).

| Recovery item | Rate or basis | USD m |
|---|---|---:|
| Usable cash | August homebuilding cash less VIE cash | 1,120.52 |
| Receivables | 75% | 693.64 |
| WIP and completed homes | 50% of eligible book value | 5,326.93 |
| Owned land | 45% | 272.81 |
| Controlled inventory | 50% of eligible carrying amount | 228.22 |
| Option deposits and pre-acquisition costs | 5% | 360.93 |
| Financial Services | 70% of gross segment assets | 1,939.46 |
| Multifamily and Other | 48% of eligible assets | 713.92 |
| Remaining homebuilding assets | 28% excluding goodwill and restricted balances | 916.80 |
| **Gross proceeds** | | **11,573.23** |
| Workout and sale costs | 7.5% of proceeds | (867.99) |
| Senior, operating and noncontrolling claims | August liabilities less nonrecourse VIE claims, plus term and stress draws and minority claims | (12,038.47) |
| **Unfloored residual at workout** | | **(1,333.23)** |

### Terminal cash flow and return

The terminal year grows P10 revenue and EBIT by 2.50%, carries P10 capex and D&A ratios, and grows working capital proportionally. Other reinvestment is the remainder needed to fund `g / R × NOPAT`. It represents continuing capital for new communities and related operating capacity. The terminal-year interest charge is on opening debt. The October financing cost and the end of the energy-efficiency credit enter the appropriate cash flows through the assumptions below.

| ID | P11 revenue | EBIT | Interest | NOPAT | Common NI | Capex / D&A / ΔNWC / other investment | Net investment | Net borrowing | Owner cash | PV terminal |
|---|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| A | 52,197 | 5,915 | 289 | 4,425 | 4,155 | 277 / 235 / 524 / 319 | 885 | 149 | 3,419 | 18,813 |
| B | 37,558 | 3,712 | 282 | 2,784 | 2,540 | 199 / 169 / 441 / 247 | 718 | 121 | 1,943 | 10,694 |
| C | 63,809 | 8,070 | 377 | 6,031 | 5,675 | 338 / 287 / 633 / 522 | 1,206 | 203 | 4,671 | 25,707 |

Lennar’s derived historical after-tax return on average operating capital was **17.33% in FY2023, 14.67% in FY2024 and 8.51% in FY2025**. The proxy adds back homebuilding interest embedded in operating costs, taxes the resulting subtotal at 25.5% and divides by average common book equity plus homebuilding debt less homebuilding cash above $850 million. Financial Services warehouse funding stays within operations. The proxy uses a simpler historical excess-asset adjustment than the forward opening balance. **`R = 12.50%`** in A and C sits below the stronger historical observations and above the weak latest year. Pulte’s FY2023–25 incentive measure of 29.2% is a higher, adjusted **pretax** peer benchmark. **`R = r = 9.70%`** in B, where the remaining local cost benefit has insufficient reach for a consolidated uplift. Terminal NOPAT reinvestment is **20.00%** in A and C and **25.7732%** in B. [Lennar FY2023 10-K, debt-to-capital table](https://www.sec.gov/Archives/edgar/data/920760/000162828024002371/len-20231130.htm), [Lennar FY2024 10-K, debt-to-capital and balance sheets](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm), [Lennar FY2025 10-K, MD&A, consolidated operations and Interest and Real Estate Taxes](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [PulteGroup 2026 proxy, FY2023–25 performance-award results and ROIC definition](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm).

## 2. Material assumptions

Amounts in the schedules are judgments unless described as sourced. The inputs below apply across outcomes as indicated. The 20 one-at-a-time tests were run at both endpoints. The five largest are detailed in the evidence section. All source retrievals were December 4, 2026.

| Assumption | Figure and coverage | Basis |
|---|---|---|
| Community capacity and regional mix | A/B/C start around 1,720 active communities. P10 1,950 / 1,525 / 2,350. C shifts four points of mix from West to South Central. Opening mix is 23.9% East, 23.6% Central, 29.7% South Central and 22.8% West | The August count was 1,713. A adds communities organically, B closes marginal locations and C buys networks. Regional price factors approximately match the FY2026 nine-month regional delivery data. [Lennar Q3 10-Q, Communities and Deliveries](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar Rausch announcement, markets and product](https://investors.lennar.com/press-releases/2024/11-19-2024-133149049) |
| Closings, price and margin drivers | A/B/C use opening backlog plus net orders less ending backlog, with 0.3% deducted for JV closings. Ending backlog is roughly two to 2.4 months of orders. N1–N5 cover price, lot costs, build costs, absorption and selling expenses | P1 ASP includes about $52,000 of incentives per home. P5 allowances increase to $60,000 / $66,000 / $65,000 before geographic mix. Hard construction is modeled square feet times direct cost per square foot. Other costs include warranty, indirect construction and normal real-estate loss allowances. [Lennar Q3 FY2026 10-Q, Business Outlook, Sales Incentives and delivery data](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) |
| WIP and owned lots | A/B/C start at 143 effective WIP days. P10 is 134 / 145 / 134. The tested WIP range is **0.89–1.15×**, or about 119–154 days on A’s mature schedule. P10 owned lot cover is about 1.0 / 2.4 / 1.1 months of site basis | Lennar achieved 116 physical build days in Q3. Effective WIP days include time carrying completed homes and other production capital before sale. A and C retain more timely lot takedowns. B substitutes some direct land and carries inventory longer. [Lennar Q3 FY2026 10-Q, Business Outlook, inventories and controlled homesites](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) |
| Deposits and other Homebuilding working capital | A/B/C begin around 261 controlled sites per community and $15.7k of deposits per site. P10 deposits are approximately $7.81bn / $5.92bn / $9.52bn. Deposit range **0.85–1.18×**. Receivables and payables or operating accruals are 3.1% and 13.0% of home sales | August $7.33bn of deposits against 476,153 controlled sites implies roughly $15.4k per site. Aging, contractual coverage and how much is purchased instead of optioned drive the subsequent divergence. The working-capital balances include warranties and lease-related operating amounts. [Lennar Q3 FY2026 10-Q, balance sheet, Note 9 and Homesites](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Millrose FY2025 10-K, Option and Multiparty Cross Agreements](https://www.sec.gov/Archives/edgar/data/2017206/000201720626000002/ck0002017206-20251231.htm) |
| Financial Services capture and monetization | A/B/C use **83%** capture, tested at **76%–87%**, on 83% eligible closings, an external-origination allowance of 4% of closings and loan size at 85% of home price. Mortgage revenue yield **2.9%**, tested at **2.4%–3.4%**. Title volume 1.07 per closing at $3.3k revenue and $1.74k cost. Commercial production starts at $1.05bn and earns a 3.8% fee yield | Capture is filed. Eligibility, loan sizing, unit fees and revenue yield are judgments calibrated to $13.718bn of nine-month mortgage originations, 63,200 title transactions and about $90m–$95m in guided Q4 segment earnings. Normalize out the litigation reversal and temporary lock or hedge marks. Financing and fulfillment costs remain in the segment. [Lennar Q3 FY2026 10-Q, Note 2 and Financial Services MD&A](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar Q3 FY2026 results, Guidance](https://investors.lennar.com/press-releases/2026/09-16-2026-213038087) |
| Warehouse funding and Financial Services working capital | A/B/C use 35 days of loan inventory, 82% warehouse advance, 6.8% warehouse cost and 5.9% loan carry. Other net capital is a $350m starting base plus 2% of originations | August warehouse debt of about $1.47bn against $1.78bn of loans held for sale supports the advance proxy. Receivables, collateral and operating capital remain in the segment. FS net capital is $1.55bn / $1.23bn / $1.80bn at P10. [Lennar Q3 FY2026 10-Q, ASU segment assets table and warehouse facilities](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) |
| Multifamily, Lennar Other and corporate | A/B/C forecast apartment exits from 850 starting annual units at about $220k each, plus rents and fees. Apartment exit margin is 8.5% in ordinary years and −4.5% at P5. Other underlying loss fades from $46m toward $15m. Corporate costs include $270m fixed at P1, 0.65% of revenue, about $1k per home for foundation contribution, and SBC at **0.43% of revenue** | Multifamily is an explicit project pipeline and capital schedule. Project-level rents, costs and sale prices were unavailable, so the apartment assumptions are proxies. Corporate and SBC starting points reconcile to recent cost scale. Equity gains and excluded-securities income are removed. [Lennar FY2025 10-K, income statement and segment notes](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar Q3 FY2026 10-Q, Multifamily and Lennar Other](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) |
| Capex and D&A | A/B/C **0.53%** and **0.45%** of consolidated revenue. Tested capex **0.39%–0.66%**, D&A **0.37%–0.52%** | TTM net PP&E additions were about 0.39% of sales and D&A about 0.44%. FY2025 PP&E additions were about 0.55% of sales. Land and development cash primarily appear in inventory, deposits and JV capital. [Lennar FY2025 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar Q3 FY2026 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) |
| Other reinvestment | C spends **$3.33bn** over the explicit period on acquisitions beyond working capital already in the balance roll, with integration expense equal to 10% of consideration. Tested consideration **0.72–1.55×**. A/B have no separate acquisition outlays | Rausch provides a cash-cost benchmark for an entry-level network with much of the land outside the acquired homebuilder. CalAtlantic establishes the cost and scale of a larger transaction with a different asset perimeter. The model lacks committed deal terms and assigns continuing acquired working capital to the ordinary roll. [Lennar FY2025 10-K, acquisitions and cash flows](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar CalAtlantic closing announcement](https://investors.lennar.com/press-releases/2018/02-12-2018-203614378) |
| Ordinary financing and operating liabilities | A/B/C start at **5.5%** corporate interest, reach **5.8% / 6.4% / 6.0%** from P3 and use `L` for incremental financing. Reference rate tested **5.1%–6.7%** | Q3 homebuilding interest averaged 4.9% and the October new coupons were 5.70% and 5.95%. Treat leases as operating, with rent in expenses and the $238.0m ROU asset and $237.0m liability within operating capital. Trade accruals, warranties, mortgage warehouse funding and asset-specific nonrecourse financing are operating. Corporate notes, recourse term debt and revolving credit are financing. Retirement contributions remain in labor expense. A separately quantified material pension liability was unavailable. [Lennar Q3 FY2026 10-Q, Notes 2, 7 and Leases](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar October note pricing](https://www.sec.gov/Archives/edgar/data/920760/000119312526420546/d91936dfwp.htm) |
| Tax | A/B/C **25.5%** before scoped credits, tested **23.7%–26.7%**. Use **$15m / $12m / $6m** of tax-effected losses in P1–P3, and ongoing non-45L credits of **$18m–$23m** annually | Federal statutory rate was 21%. Filed FY2024, FY2025 and 9M FY2026 effective rates were 23.6%, 25.3% and 25.2%. Cash taxes were 35.85%, 15.25% and 35.13% of pretax income in FY2023–25, with settlement timing and purchased credits. FY2025 reported $19.8m federal and $18.5m state tax-effected NOLs and a $2.5m valuation allowance. Precise future utilization is a judgment. IRS states that 45L eligibility ended for homes acquired after June 30, 2026. [Lennar FY2025 10-K, cash flow supplemental disclosure and Income Taxes](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar Q3 FY2026 10-Q, tax table](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [IRS Form 8908 instructions, What's New](https://www.irs.gov/instructions/i8908) |
| Valuation-date uses of cash | A/B/C use **$800m** Q4 WIP release, tested **$300m–$1.25bn**, and **$850m** operating cash, tested **$600m–$1.15bn**. The opening share proxy and securities deductions are held as given above | Seasonality, the Q4 delivery midpoint, Q3 WIP build and the enlarged revolver support release and a lower unrestricted operating balance than annual peaks. Post-quarter settlement and capital-allocation figures remain unavailable. [Lennar Q3 FY2026 10-Q, cash flow and inventories](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar October credit amendment](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm) |
| Terminal growth and return | A/B/C `g` **2.50%**, tested **1.75%–3.25%**. `R` **12.50%** for A/C, tested **10.5%–15.0%**, and **9.70%** for B | The Fed’s longer-run PCE projection is 2%. A modest nominal premium allows replacement demand and limited real growth under slower household formation. Historical Lennar capital returns and the Pulte benchmark support above-hurdle incremental returns where lot access and local scale persist. [Fed September 2026 projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Harvard JCHS household projections, figures 1–4](https://www.jchs.harvard.edu/blog/new-projections-anticipate-slowdown-household-growth-and-housing-demand), [PulteGroup 2026 proxy, ROIC results and definition](https://www.sec.gov/Archives/edgar/data/822416/000082241626000016/phm-20260312.htm) |
| Distressed asset recoveries | D center WIP **50%**, tested **41%–60%**, and deposits **5%**, tested **2%–17%**. Other rates and claims are in D’s waterfall | The ranges reflect the difference between finished realizations and partly built homes, together with deposit forfeiture under land-bank contracts. The tested endpoints still produce zero common recovery with base senior claims. Asset-specific forced-sale data for Lennar were unavailable. [Lennar Q3 FY2026 10-Q, VIE assets, Note 9 and commitments](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [WCI FY2013 10-K, Chapter 11 history and assets](https://www.sec.gov/Archives/edgar/data/1574532/000104746914001494/a2218205z10-k.htm) |

## 3. Research on the five key assumptions

**N1. Net realized selling price.** LGI’s Q3 closed ASP of $367,962 was down 1.2% while its closings rose 11.6%. Its nine-month ASP was up 0.7%. Meritage closed at $365,000, down 4%, and its order ASP fell 2% with more buydowns and shifts in mix. KB’s Q3 closed ASP was $473,000 versus $475,700, while incoming orders were $462,900, down 5%. The stable prices show some ability to protect net realization while shipping volume. The signed-order weakness supports a persistent downside from concessions. The reports give different mixes and do not identify a durable common discount across Lennar’s regions and paths. I kept the modeled prices. [LGI Q3 FY2026 results, Highlights](https://investor.lgihomes.com/news-releases/news-release-details/lgi-homes-inc-reports-third-quarter-2026-results), [Meritage Q3 FY2026 earnings exhibit, Orders and Closings](https://www.sec.gov/Archives/edgar/data/833079/000083307926000133/mth20260930earningsrelease.htm), [KB Home Q3 FY2026 exhibit, Homebuilding and Order Backlog](https://www.sec.gov/Archives/edgar/data/795266/000079526626000068/exh991kbh-earningsrelease0.htm).

**N2. Finished-lot cost including option carry.** Forestar realized $111,200 per lot in FY2026 versus $108,400 a year earlier despite selling 5% fewer lots. Forestar attributed the price change primarily to mix. The NAHB builder survey shows finished-lot share fell from 17.8% of selling price in 2022 to 13.7% in 2024 in its sample. These are credible ways for cost to rise or fall. Forestar prices finished lots to customers, and the NAHB sample represents a different product mix. Lennar’s economic cost also includes the actual option and carrying burden. The evidence supports the modeled interval around the $113,000 near-term allowance and the higher nominal mature allowance. I kept the costs, including greater owned-lot commitment in B. [Forestar FY2026 10-K, residential lot volume and price table and revenue discussion](https://www.sec.gov/Archives/edgar/data/1406587/000162828026074699/for-20260930.htm), [NAHB 2024 Cost of Construction Survey, finished-lot share table](https://www.nahb.org/-/media/NAHB/news-and-economics/docs/housing-economics-plus/special-studies/2025/special-study-cost-of-constructing-a-home-2024-january-2025.pdf).

**N3. Direct build cost.** BLS single-family construction-goods inputs rose from 150.847 in October 2025 to 164.304 in October 2026, about 8.9%, and were flat from September. Construction wages rose 3.0% in the year to September. Builders FirstSource reported commodity deflation of 0.1% on its own sales mix. Lennar reported installed construction cost near $80 per square foot, down 6% year over year, and construction time of 116 days. The national and supplier series support both directions of input risk. Lennar’s installed-cost measure is the closer starting point. The model retains some process savings as nominal costs rise and allows smaller plans in C. I kept the direct-cost path. [BLS single-family goods input PPI, October observations](https://fred.stlouisfed.org/data/WPUIP2311101), [BLS September 2026 ECI, Table 9 Construction wages](https://www.bls.gov/news.release/eci.t09.htm), [Builders FirstSource Q3 FY2026 results, net sales bridge](https://investors.bldr.com/news/news-details/2026/Builders-FirstSource-Reports-Third-Quarter-2026-Results/default.aspx), [Lennar Q3 FY2026 10-Q, Business Outlook](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

**N4. Net orders per community.** Lennar Q3 implies about 4.06 monthly orders using 20,879 orders and 1,713 period-end communities. KB fell to 3.1 from 3.8. Pulte recorded 6,208 net orders across 1,077 average communities, about 1.92 per month, and Meritage disclosed a 21% drop in average absorption. LGI’s closing-based pace improved to 2.6 from 2.5. The large spread makes the peer rates useful downside and relative-position checks. Lennar’s own pace has more weight for Lennar’s model given its lower price points and even-flow production. I retained the absorption assumptions across the cycle. The last-year pace was flattened to 4.30 / 4.17 / 4.46 so the explicit paths end near terminal growth. [Lennar Q3 FY2026 10-Q, Homebuilding Orders](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [KB Q3 FY2026 exhibit, Net Orders](https://www.sec.gov/Archives/edgar/data/795266/000079526626000068/exh991kbh-earningsrelease0.htm), [Pulte Q3 FY2026 exhibit, orders and average communities](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm), [Meritage Q3 FY2026 exhibit, Operations](https://www.sec.gov/Archives/edgar/data/833079/000083307926000133/mth20260930earningsrelease.htm), [LGI Q3 FY2026 results, Absorption Table](https://investor.lgihomes.com/news-releases/news-release-details/lgi-homes-inc-reports-third-quarter-2026-results).

**N5. Regional selling expense.** D.R. Horton’s FY2026 homebuilding SG&A rose to 8.9% of revenue from 8.3%, with employee compensation about $2.1 billion in both years. Pulte Q3 rose to 10.3% from 9.4%, and KB to 11.3% from 10.0%. Meritage rose to 11.0% from 10.8% while reducing some discretionary costs. The large builders’ earlier expense ratios and the discretionary reductions support a recovery at scale. The recurring compensation evidence supports stickier costs when communities and closings contract. I increased B’s regional selling expense **4% from P3**, about **30 basis points of P10 home sales**. A and C keep their prior cost paths. On the final timing and balance-sheet conventions, the change moved B from **$86.24 to $83.44** and the weighted value from **$126.08 to $125.24**. [D.R. Horton FY2026 10-K, Homebuilding SG&A and regional comparisons](https://www.sec.gov/Archives/edgar/data/882184/000088218426000157/dhi-20260930.htm), [Pulte Q3 FY2026 exhibit, Homebuilding](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm), [KB Q3 FY2026 exhibit, Homebuilding](https://www.sec.gov/Archives/edgar/data/795266/000079526626000068/exh991kbh-earningsrelease0.htm), [Meritage Q3 FY2026 exhibit, SG&A](https://www.sec.gov/Archives/edgar/data/833079/000083307926000133/mth20260930earningsrelease.htm).

## 4. Persistence, evidence and sensitivities

### Persistence

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | R and NOPAT reinvested | Benchmark for R |
|---|---|---|---|---|---|
| A | P10, Dec. 4, 2036. **11.33%** EBIT margin, 4.45% revenue growth | Renewed finished-lot access, lower selling cost per home at greater density, and nominal lot and construction costs catching up after the recovery | Local production density and usable Millrose contractual access | **12.50%**, **20.00%** reinvested | Lennar historical 17.33%, 14.67%, 8.51%. Pulte adjusted pretax FY2023–25 benchmark 29.2% |
| B | P10, Dec. 4, 2036. **9.88%** EBIT margin, 4.37% growth | Recovered absorption in a smaller footprint, ordinary lot sourcing, higher selling burden and more owned-lot capital | Some local production density persists. Its modeled reach supports ordinary consolidated incremental returns | **9.70%**, **25.7732%** reinvested | Hurdle rate |
| C | P10, Dec. 4, 2036. **12.65%** EBIT margin, 4.41% growth | Acquired local density, smaller house plans, entry-level geographic mix, higher lot basis and continuing integration expense | Local production density in integrated markets and usable Millrose contractual access | **12.50%**, **20.00%** reinvested | Same Lennar and Pulte benchmarks as A. Acquired assets and working capital remain charged in the cash flow |

### Evidence

Weighted values are dollars per share from the **final** model with one assumption varied at a time. “Low” and “high” refer to the input, so higher cost produces lower value.

| ID | Assumption and outcomes | Figure and range | Weighted value at low / high | What would raise or lower it | Evidence | Figure after |
|---|---|---|---:|---|---|---|
| N1 | Net realized home price from P3, A/B/C | Base schedule, tested **0.960–1.025×**. P10 A $487.3k, range about $467.8k–$499.5k | **$82.54 / $151.81** | Higher with sustained matched-product prices and lower concessions. Lower with weaker signed prices at comparable absorption | [LGI Q3 FY2026](https://investor.lgihomes.com/news-releases/news-release-details/lgi-homes-inc-reports-third-quarter-2026-results), [Meritage Q3 FY2026](https://www.sec.gov/Archives/edgar/data/833079/000083307926000133/mth20260930earningsrelease.htm), [KB Q3 FY2026](https://www.sec.gov/Archives/edgar/data/795266/000079526626000068/exh991kbh-earningsrelease0.htm) | **Kept.** Order concessions support the low end, with insufficient matched-product evidence to reset realized prices across all paths |
| N2 | Lot basis with option costs from P3, A/B/C | P10 A **$156k**, tested **$145.1k–$168.5k** via **0.93–1.08×** | **$150.42 / $96.37** | Higher if actual takedowns or all-in fees rise. Lower with cheaper substitute lots and less cash carry | [Forestar FY2026 10-K, lot price table](https://www.sec.gov/Archives/edgar/data/1406587/000162828026074699/for-20260930.htm), [NAHB Cost of Construction, finished-lot breakdown](https://www.nahb.org/-/media/NAHB/news-and-economics/docs/housing-economics-plus/special-studies/2025/special-study-cost-of-constructing-a-home-2024-january-2025.pdf) | **Kept.** Developer sale prices and survey lot shares do not resolve Lennar’s net cost including carry |
| N3 | Direct build cost per square foot from P3, A/B/C | P10 A **$93**, tested **$88.35–$98.12** via **0.95–1.055×** | **$147.50 / $100.66** | Higher with sustained higher trade wages or materials per house. Lower with repeatable installed-cost reductions | [BLS goods input PPI](https://fred.stlouisfed.org/data/WPUIP2311101), [BLS wages table](https://www.bls.gov/news.release/eci.t09.htm), [Builders FirstSource Q3 FY2026](https://investors.bldr.com/news/news-details/2026/Builders-FirstSource-Reports-Third-Quarter-2026-Results/default.aspx) | **Kept.** Higher broad inputs and lower Lennar installed costs support both tails |
| N4 | Net orders per community from P3, A/B/C | P10 A **4.30**, tested about **3.96–4.62** via **0.92–1.075×** | **$113.86 / $135.91** | Higher with comparable community throughput and stable cancellations. Lower with weaker conversion after controlling for product and incentives | [Pulte Q3 FY2026](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm), [KB Q3 FY2026](https://www.sec.gov/Archives/edgar/data/795266/000079526626000068/exh991kbh-earningsrelease0.htm), [Lennar Q3 FY2026 operating data](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | **Kept the through-cycle assumption.** Moderated P10 pace for convergence to terminal growth |
| N5 | Regional selling expense from P3, A/B/C | Common test **0.94–1.08×**. A mature reference about **7.27%** of home revenue before the common test | **$130.29 / $118.50** | Higher with persistent overhead after community contraction. Lower with direct evidence of sustainable per-home savings | [D.R. Horton FY2026 10-K, homebuilding SG&A](https://www.sec.gov/Archives/edgar/data/882184/000088218426000157/dhi-20260930.htm), [Pulte Q3 FY2026](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm), [Meritage Q3 FY2026](https://www.sec.gov/Archives/edgar/data/833079/000083307926000133/mth20260930earningsrelease.htm) | **B rises to 1.04×** its prior selling schedule from P3. A/C held |

### Sensitivities

The no-borrowing case sets future net borrowing to zero, while opening debt remains outstanding and refinances. The pre-fade case holds P8 EBIT, capex, D&A and operating working-capital ratios through P9, P10 and the terminal base. The fixed-rate sensitivities adjust `R` with `r` in B and retain the independently selected 12.50% `R` in A and C. D remains floored in all four runs.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P8 |
|---|---:|---:|---:|---:|
| A | $174.80 | $131.31 | $146.13 | $152.81 |
| B | $95.24 | $74.12 | $80.83 | $77.40 |
| C | $210.08 | $152.37 | $170.47 | $188.18 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Lot Access Holds | 0.55 | $150.00 |
| B | Lot Advantage Erodes | 0.30 | $83.44 |
| C | Acquisition-Led Expansion | 0.10 | $177.07 |
| D | Liquidity-Driven Restructuring | 0.05 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$125.24** |