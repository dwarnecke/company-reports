# Stage 04 · Refute · Lennar Class A (NYSE: LEN)

The corrected probability-weighted value is **$104.99 per share**, versus $105.29 in the model stage. I reproduced the original valuation before applying four corrections. The outcome probabilities still sum to 1.00 and remain at 0.30, 0.55, 0.10 and 0.05.

The valuation date is **November 30, 2026**, read from the shell. All sources were retrieved that day. The discount rate is exactly `0.0493 + 0.0441 = 0.0934`, using the November 30 nominal 10-year Treasury par yield and Damodaran’s November 1 implied U.S. premium with trailing-12-month adjusted payout. The share denominator is **237.900239 million**, the sum of 207,876,222 Class A and 30,024,017 Class B shares outstanding on August 31. Lennar reports the same basic and diluted EPS for the quarter, and the August count remains the latest verified point-in-time proxy. Lennar reports in U.S. dollars. Amounts below are USD millions except share prices, home prices and where specified. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve Rates, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Lennar, August 2026 Form 10-Q, cover and Note 6](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

## Findings and evidence

### The baseline reproduces

I rebuilt the trailing year through August 31 as FY2025 plus the FY2026 nine months less the comparable FY2025 nine months. The three inputs are sourced and the trailing figures are derived. [Lennar, FY2025 Form 10-K, consolidated operations and cash flows and Note 3](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar, August 2026 Form 10-Q, condensed operations and cash flows and Note 2](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Recomputed trailing year |
|---|---:|---:|---:|---:|
| Revenue | 34,186.934 | 22,605.467 | 24,819.325 | 31,973.076 |
| Revenue less reported costs | 2,667.824 | 1,074.311 | 2,023.899 | 1,718.236 |
| Pretax earnings | 2,813.863 | 1,102.719 | 2,130.822 | 1,785.760 |
| Consolidated net earnings | 2,108.300 | 826.977 | 1,610.344 | 1,324.933 |
| Net earnings attributable to Lennar | 2,078.179 | 818.031 | 1,587.942 | 1,308.268 |
| D&A | 134.310 | 104.610 | 99.326 | 139.594 |
| Conventional capex | 188.629 | 40.829 | 103.424 | 126.034 |
| Working-capital investment | 2,386.910 | 2,282.956 | 3,521.155 | 1,148.711 |
| SBC | 163.494 | 117.907 | 138.363 | 143.038 |
| Operating cash flow | 216.812 | −822.184 | −1,542.675 | 937.303 |
| Acquisitions, net of cash | 254.492 | 0 | 254.492 | 0 |
| JV contributions / capital distributions | 253.713 / 281.536 | 87.871 / 182.632 | 203.010 / 235.593 | 138.574 / 228.575 |
| Purchases of investment securities | 3.456 | 6.218 | 3.456 | 6.218 |

Working-capital investment is $1,424.317m after excluding $275.606m of cash released from mortgage loans held for sale. Home sales of $30,456.393m and home costs of $25,599.859m imply a **15.95%** trailing home gross margin. Total deliveries were 81,256 and orders were 81,161. I reproduced the research stage’s limited pretax normalization of **$1,841.499m**, adding back the $156.076m Millrose exchange loss and subtracting $61.137m of technology marks and the $39.2m Financial Services benefit. The $323.249m cash-flow adjustment for write-offs includes recurring losses and remains outside that normalization. Standalone capitalized software and R&D were unquantified in the disclosures. [Lennar, FY2025 Form 10-K, statements of cash flows and Notes 2 and 8](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar, August 2026 Form 10-Q, cash flows, Note 8 and MD&A results and operating tables](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### Four issues change value

**R1 · Home deliveries and revenue.** Research’s total delivery count was correct. The model multiplied that count, which includes unconsolidated deliveries, by a consolidated realized price. Through August, Lennar reported 58,222 total deliveries, of which 208 were unconsolidated. The $21,601.549m of consolidated home sales divided by 58,014 consolidated deliveries gives $372.35k per home, consistent with the reported $372k price. I applied the derived **58,014 / 58,222** consolidation factor to forecast delivery counts when computing home sales. Carrying that mix forward is a judgment because the future mix is undisclosed. I also rebuilt regional weights from filed consolidated home sales of $5,049.380m, $4,951.404m, $3,995.511m, $7,598.189m and $7.065m for East, Central, South Central, West and Other. The regional reallocation has zero standalone value effect because the model applies common regional margins. [Lennar, August 2026 Form 10-Q, Note 2 regional operations and MD&A nine-month deliveries](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

**R2 · Nonrecourse financing.** The August balance-sheet footnote identifies $6.9m in the Homebuilding notes and other debt line as nonrecourse obligations of consolidated variable interest entities, or VIEs. I paired that amount with operating assets under the model’s asset-linked funding rule. At this step August corporate financing debt falls from $4,297.251m to $4,290.351m and invested capital falls from $25,708.527m to $25,701.627m. The forecast holds the $6.9m operating offset constant and charges each scenario’s borrowing rate as its operating carrying-cost proxy. The filing supplies the recourse classification. The future balance and rate are judgments. The correction is limited to the amount explicitly identified. [Lennar, August 2026 Form 10-Q, balance-sheet footnote 2 and Note 9, Consolidated VIEs](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

**R3 · Common recovery.** The distress calculation pooled the VIEs’ recovery with parent-creditor claims and passed their deficit through to Lennar common. Note 9 limits VIE assets to each VIE’s obligations, and the balance-sheet footnote identifies $920.8m of liabilities with no recourse to Lennar. Under the model’s haircuts, VIE proceeds are **$692.333m**, comprising $29.6m cash, 52% of $1,226.9m inventory, 15% of $108.5m deposits and 35% of $24.2m in JV and Multifamily assets. Deducting VIE proceeds and claims from the original $13,044.435m and $13,181.905m leaves **$12,352.102m** of proceeds and **$12,261.105m** of claims outside that pool. The resulting $90.997m residual becomes **$90.420m** after allocating a share to minorities using August book equity. Discounted two years, that is **$0.32 per share**. The original unfloored value was **−$0.48**. [Lennar, August 2026 Form 10-Q, balance-sheet footnotes 1–2 and Notes 9–10](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

The distress waterfall still uses the model’s recovery haircuts, cash burn, two-year timing and $850m priority-cost allowance. The filing gives aggregate VIE balances. Entity-level liens, guarantees, statutory claims and ownership of any positive VIE residual cannot be priced from the disclosure. I used the August VIE asset mix, allocated unspecified fourth-quarter working-capital releases outside the VIE pool and allowed zero residual from the combined VIE group. Those are judgments. An approximately 0.8-point reduction in recovery on inventory outside that group would absorb the common residual. WCI’s bankruptcy supports the treatment of administrative and secured claims as senior to common, while Lennar’s actual recoveries remain conditional on its own claim structure. [Lennar, October 2026 notes prospectus, Risk Factors and The Guarantees](https://www.sec.gov/Archives/edgar/data/1564042/000119312526421862/d184105d424b5.htm), [WCI Communities, FY2008 Form 10-K, Chapter 11 and Risk Factors](https://www.sec.gov/Archives/edgar/data/1137778/000119312509105475/d10k.htm)

**R4 · Cash available to common.** The same filing places $29.6m of VIE cash in the ordinary Homebuilding cash line, separately from reported restricted cash. I retained that cash in consolidated operating capital and excluded it from the going-concern excess-asset addition, alongside the model’s $1,200m minimum operating reserve. Carrying the August VIE balance through November is a judgment pending a new balance sheet. The final debt share is **`L = 4,290.351 / 25,731.227 = 0.1667371322790009197773584602`**, and excess assets are **$1,653.484m**. The distress schedule already accounts for the VIE cash in its own pool. [Lennar, August 2026 Form 10-Q, balance-sheet footnote 1 and Notes 8–9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

### The evidence supports keeping the four outcomes

A requires an economic advantage from preferential lot funding. B requires enough lot supply to maintain the network at competitive economics. C requires a material interruption and a funded rebuild, reflected in early losses, transition costs and higher inventory needs. D is a failure to fund or refinance. Recession, mortgage rates and incentives can affect each operating path. The August credit disclosures and completed October financing support continued access. Millrose’s expansion to rival builders and NVR’s use of third-party lot agreements support substitution, with equivalent terms and access to specific locations still uncertain. These findings support the distinct causes and the original odds. [Lennar, August 2026 Form 10-Q, Notes 7 and 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar, October credit Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm), [Millrose, Q3 2026 results, Portfolio Highlights and Dream Finders financing](https://www.sec.gov/Archives/edgar/data/2017206/000119312526432747/ck0002017206-ex99_1.htm), [NVR, September 2026 Form 10-Q, Note 2 and MD&A](https://www.sec.gov/Archives/edgar/data/906163/000090616326000104/nvr-20260930.htm)

Millrose confirmed buying 1,233 homes from Lennar in its rental pilot. The *Triggs* complaint raises questions about the economics and reporting. The filed evidence leaves realized bulk sale margins and rental returns unverified. The new institutional-purchase rules can affect that sales outlet from January 7, 2027, with an exception for qualifying new build-to-rent purchases and implementation details still proposed. A and B can absorb changes in the bulk-sale outlet. C captures a disruption large enough to force replacement of the lot network. The issuer’s earnings archive still ended with the August quarter at the November 30 review, and I found no subsequent filing or release that settled any of these paths. [Millrose, September 2026 Form 10-Q, Note 7 and MD&A, Residential Rental Properties](https://www.sec.gov/Archives/edgar/data/2017206/000119312526447297/ck0002017206-20260930.htm), [S.D. Florida, *Triggs v. Lennar*, complaint Doc. 1, ¶¶40–51](https://ksfcounsel.com/wp-content/uploads/2026/11/Lennar-Corporation-Complaint-rd.pdf), [Public Law 119-101, §1001](https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm), [U.S. Treasury, October 23 proposed rule, §36.5](https://www.govinfo.gov/content/pkg/FR-2026-10-23/pdf/2026-21675.pdf), [Lennar, earnings archive](https://investors.lennar.com/earnings)

### The return premium survives only in A

The evergreen founder’s priority grants Lennar a reservation right over eligible Millrose capital for homesite transactions. Individual lot options have their own terms. The August amendment excludes specified financing proceeds and dedicated rental funding, and other builders compete for the capital outside the agreement. Millrose disclosed about **$5.9bn** in the Lennar program at an **8.5%** yield versus **10.8%** on other agreements. Project and counterparty differences limit the comparison. The contract protects replenishment in the core Homebuilding business, at a scale sufficient for the consolidated test. Its value beyond period 10 depends on eligible capital remaining available on favorable terms under A. Trade relationships and mortgage distribution by themselves supply insufficient evidence for a consolidated return premium. [Millrose, FY2025 Form 10-K, Item 1, Operational Agreements and Founder’s Rights](https://www.sec.gov/Archives/edgar/data/2017206/000201720626000002/ck0002017206-20251231.htm), [Millrose, August 27 amendment, Exhibit 10.1, §1](https://www.sec.gov/Archives/edgar/data/2017206/000119312526378466/d83131dex101.htm), [Millrose, Q3 2026 results, Portfolio Highlights](https://www.sec.gov/Archives/edgar/data/2017206/000119312526432747/ck0002017206-ex99_1.htm)

I reproduced Lennar’s historical operating return proxies of **14.93%** in FY2024 and **8.48%** in FY2025 from after-tax operating income including the interest adjustment and average adjusted capital. D.R. Horton’s after-interest returns on adjusted ending capital were **13.16%** and **10.67%**, using net income of $3,620.9m and $2,937.4m divided by $27,514.0m and $27,535.7m of adjusted capital. These figures bracket A’s **12.00%** as a benchmark judgment for incremental return. B and C use **9.34%**. The moat test governs that return assumption. The margin paths depend on Lennar’s cost, pricing and operating assumptions. [Lennar, FY2024 Form 10-K, balance sheet and fair value note](https://www.sec.gov/Archives/edgar/data/920760/000162828025002404/len-20241130.htm), [Lennar, FY2025 Form 10-K, balance sheet, operations and Notes 1, 6 and 8](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [D.R. Horton, FY2026 Form 10-K, consolidated statements and Note D](https://www.sec.gov/Archives/edgar/data/882184/000088218426000157/dhi-20260930.htm)

## Corrections and independent calculations

**Opening bridge and period 1.** The Q4 midpoint inputs are 22,500 deliveries at $375k, a 15.75% home gross margin, 8.85% Homebuilding selling expense and $92.5m of Financial Services earnings. The latest reported quarter had 20,840 deliveries and a 15.8% home gross margin. The volume step is within guidance, with the fiscal year ending at the valuation date. After R1, Q4 home sales are **$8,407.357m**, common income **$323.390m**, and owner cash before financing **$882.390m**. The latter adds $34m of D&A and a $600m modeled working-capital release, then deducts $45m of capex and $30m of net JV investment. The comparable FY2025 Q4 working-capital release excluding mortgage loans was $1,250.906m. Management expected a seasonal inventory decline. Its magnitude, deposit conversion and Q4 repurchases remain estimates. [Lennar, Q3 2026 earnings release, Q4 Guidance and delivery table](https://www.sec.gov/Archives/edgar/data/920760/000162828026062287/ex991-2026831x8kq3.htm), [Lennar, Q3 2026 earnings call, CFO outlook pp. 12–13 and inventory Q&A](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q3-2026-len-earnings-call-transcript.pdf), [Lennar, FY2025 Form 10-K and August 2026 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm)

The derived November cash balance is **$2,824.391m**, using $1,426.451m in August cash, $882.390m of Q4 owner cash before financing, $594.5m of estimated net October note proceeds, the $40m term draw and an estimated $118.950m dividend. Excess assets equal that cash less $1,200m of operating cash and $29.6m of VIE cash, plus $58.693m of quoted equity securities. The separate $72.439m restricted cash stays in operating capital. Corrected opening invested capital is **$25,172.227m**, equal to $4,924.851m of financing debt plus $20,109.915m of common book equity and $137.461m of minority equity. The size and timing of any other cash uses remain part of the A–C valuations’ opening-balance uncertainty. [Lennar, August 2026 Form 10-Q, balance sheet and Notes 1 and 8](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar, October notes prospectus, Use of Proceeds](https://www.sec.gov/Archives/edgar/data/1564042/000119312526421862/d184105d424b5.htm), [Lennar, October credit Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm)

The corrected fiscal 2026 estimate is **$31,357.159m** of revenue, **80,722 total deliveries** and **$373.09k** blended consolidated home price. The first discounted flow is fiscal 2027, ending November 30, 2027. A assumes 81,000 deliveries at $372k and revenue of **$31,330.56m**. B assumes 78,500 at $365k and **$29,783.37m**. C assumes 72,500 at $360k and **$27,093.63m**. The judgments imply roughly flat revenue, a 5% contraction and a 14% contraction respectively. C’s first year requires **$187.17m** in new corporate borrowing under the revised `L`. The October commitments and last disclosed utilization support capacity of that order, subject to covenants, continued refinancing and available commitments. Owners fund the negative cash flows in years 1–3 with the share count held fixed. [Lennar, August 2026 Form 10-Q, MD&A, Outlook and Financial Condition and Capital Resources](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Lennar, October credit Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm)

**Margins, reinvestment and fade.** Reported home gross margin fell from 22.3% in FY2024 to 17.7% in FY2025 and 15.8% in the latest quarter. FY2025 home and land cost included $160.944m of interest, about half a point of home revenue, relevant when comparing reported margins with forecasts that charge corporate interest separately. In A, shorter builds and newer lots support the 21.0% home gross margin and 8.0% Homebuilding SG&A at year 10, with some construction savings absorbed by pricing. In B, competitive lot costs and incentives hold those ratios at 19.0% and 8.8%. In C, the rebuild incurs $460m of modeled transition expense across five years, with year-10 ratios of 18.4% and 9.2%. Period-10 incremental operating profit per added dollar of revenue is **9.45¢, 8.86¢ and 10.24¢** respectively. Across years 1–10 it is **22.07¢, 17.72¢ and 22.36¢**, reflecting the recovery from low starting margins. The largest working-capital improvement still belongs to A. Its inventory and deposit ratios fall from 38.0% and 23.5% of home sales to 32.0% and 17.0%. C’s year-10 ratios of 41.0% and 23.5% retain the higher ongoing cost of securing and carrying replacement lots. Pricing and actual cash tied up on newer lots will determine which margins and capital ratios Lennar can sustain. [Lennar, FY2025 Form 10-K, MD&A and Note 1, Interest and Real Estate Taxes](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar, August 2026 Form 10-Q, MD&A, Outlook and Option Contracts](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Meritage, September 2026 Form 10-Q, MD&A, Home Closing Gross Profit](https://www.sec.gov/Archives/edgar/data/833079/000083307926000135/mth-20260930.htm)

The year-10 operating margins are **11.75%, 8.78% and 7.68%** and conventional capex is **0.42%, 0.45% and 0.48%** of revenue. Year-10 revenue growth of **3.99%, 3.93% and 4.03%** is within two points of terminal growth of **3.00%, 3.00% and 2.50%**. Holding year-6 operating margin, capex, D&A and working-capital ratios materially helps A and hurts C, consistent with the former surrendering part of its peak margin and the latter still recovering after year 6. The expense budgets retain SBC. The tax calculation retains the 25.5% normalized rate, limited temporary carryforward benefits and C’s use of its modeled loss subject to the federal cap. Remaining usable carryforwards at the valuation date are estimated. [Lennar, FY2025 Form 10-K, consolidated cash flows and Note 6](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar, August 2026 Form 10-Q, cash flows and Income Taxes note](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [U.S. Code, 26 USC §172(a)](https://uscode.house.gov/view.xhtml?req=granuleid:USC-prelim-title26-section172&num=0&edition=prelim)

### Corrected owner cash flow and valuation bridge

I rebuilt owner cash flow from common earnings, D&A, capex, working-capital changes, other reinvestment and incremental financing. The script checks the source balance sheet, opening bridge and operating balance sheet for every year and sensitivity to $0.000001m. It uses decimal arithmetic and repeated multiplication of the annual discount factor, with a two-year $100 cash flow discounted at 10% to $82.644628099 as the initial check. It reproduces the original base values and sensitivities to the cent before applying the corrections. [04-refute-independent-dcf.ps1](<C:/Users/Dylan/projects/company-reports/LEN/LEN-20261130T210951Z-506e/workings/04-refute-independent-dcf.ps1>)

| Period ending November 30 | A owner cash flow | B owner cash flow | C owner cash flow |
|---|---:|---:|---:|
| 2027 | 1,197.39 | 994.36 | −850.62 |
| 2028 | 1,361.18 | 751.83 | −243.68 |
| 2029 | 1,950.78 | 876.09 | −210.22 |
| 2030 | 2,629.03 | 1,165.40 | 69.29 |
| 2031 | 3,167.29 | 1,440.54 | 465.98 |
| 2032 | 3,440.28 | 1,659.59 | 887.31 |
| 2033 | 3,251.76 | 1,770.83 | 1,071.50 |
| 2034 | 3,388.41 | 1,869.43 | 1,263.46 |
| 2035 | 3,498.39 | 1,921.43 | 1,341.52 |
| 2036 | 3,581.54 | 1,987.26 | 1,374.28 |

Period-11 NOPAT comes from year-10 operating income grown at `g` and taxed at 25.5%. Reinvestment is `g / R × NOPAT` and represents **25.00%, 32.12% and 26.77%** of NOPAT. A’s terminal reinvestment rises from $536.64m in period 10 to $1,096.97m in period 11 as the explicit working-capital improvements give way to perpetual growth with reinvestment. Period-11 owner cash flow deducts net investment and adds `L × net investment`; terminal value divides that cash flow by `r − g`. The unfloored corrected per-share values are positive in all four outcomes.

| ID | P11 NOPAT | P11 common earnings | P11 net investment | P11 new debt | P11 owner cash flow | Terminal value at P10 | PV periods 1–10 | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 4,387.89 | 4,152.54 | 1,096.97 | 182.91 | 3,238.47 | 51,080.01 | 16,037.37 | 20,915.12 |
| B | 2,879.54 | 2,626.94 | 924.91 | 154.22 | 1,856.25 | 29,278.36 | 8,453.76 | 11,988.26 |
| C | 2,245.05 | 1,948.19 | 600.92 | 100.20 | 1,447.47 | 21,161.81 | 2,078.63 | 8,664.87 |

For A–C, the equity calculation adds $1,653.484m of excess assets to the two present-value columns and divides by 237.900239m shares. The D waterfall already includes cash and securities. In the rate sensitivities A retains its 12.00% benchmark and B and C reset `R` to the sensitivity rate. The no-new-borrowing case refinances existing debt and sets incremental borrowing and repayment to zero. The ratio case holds the period-6 ratios with the prescribed terminal reinvestment formula. The last two sensitivities leave D’s recovery unchanged.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The revenue formula multiplied consolidated realized prices by deliveries that include unconsolidated entities. [Lennar, August 2026 10-Q, Note 2 and MD&A deliveries](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Confirmed, applied | −$0.186431 |
| R2 | Assumption | The model included $6.9m of expressly nonrecourse VIE debt in the corporate financing base. [Lennar, August 2026 10-Q, balance-sheet footnote 2 and Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Confirmed, applied | −$0.004750 |
| R3 | Calculation error | The pooled distress waterfall charged Lennar common for a deficit on expressly nonrecourse VIE liabilities. [Lennar, August 2026 10-Q, balance-sheet footnotes 1–2 and Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Confirmed, applied | +$0.015896 |
| R4 | Assumption | The going-concern excess-asset calculation treated $29.6m of ring-fenced VIE cash as available to common. [Lennar, August 2026 10-Q, balance-sheet footnote 1 and Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Confirmed, applied | −$0.123700 |
| R5 | Assumption | The objection to separate outcome causes or their current odds is unsupported by the evidence on funding substitution, regulatory scope and credit access. [Lennar, August 2026 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [Millrose, Q3 2026 results, Portfolio Highlights](https://www.sec.gov/Archives/edgar/data/2017206/000119312526432747/ck0002017206-ex99_1.htm), [Public Law 119-101, §1001](https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm) | Rejected | $0.00 |
| R6 | Assumption | The objection to A’s terminal return premium is unsupported given its conditional access to eligible Millrose capital and the observed peer return range. [Millrose, FY2025 10-K, Founder’s Rights](https://www.sec.gov/Archives/edgar/data/2017206/000201720626000002/ck0002017206-20251231.htm), [D.R. Horton, FY2026 10-K, consolidated statements and Note D](https://www.sec.gov/Archives/edgar/data/882184/000088218426000157/dhi-20260930.htm) | Rejected | $0.00 |
| R7 | Assumption | The objection that the first-year bridge requires unsupported volume or a record seasonal cash release is contradicted by guidance and prior-year cash conversion. [Lennar, Q3 2026 release, Q4 Guidance](https://www.sec.gov/Archives/edgar/data/920760/000162828026062287/ex991-2026831x8kq3.htm), [Lennar, FY2025 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) | Rejected | $0.00 |
| R8 | Assumption | The objection that the margin and reinvestment paths require capital-free growth or unsupported mature margins is unsupported by the rebuilt schedules and historical cost range. [Lennar, FY2025 10-K, MD&A and Note 1](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [04-refute-independent-dcf.ps1](<C:/Users/Dylan/projects/company-reports/LEN/LEN-20261130T210951Z-506e/workings/04-refute-independent-dcf.ps1>) | Rejected | $0.00 |

## Workings

These are the independent reproductions using the original model inputs, before the four corrections.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Land Advantage | $162.79 | $162.79 |
| B · Competitive Continuity | $93.15 | $93.15 |
| C · Land Network Reset | $52.25 | $52.25 |
| D · Credit Failure | $0.00 | $0.00 |
| **Probability-weighted value** | **$105.29** | **$105.29** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $192.44 | $140.29 | $156.66 | $165.24 |
| B | $106.71 | $82.05 | $87.90 | $88.82 |
| C | $61.44 | $44.82 | $48.60 | $41.12 |
| D | $0.32 | $0.31 | $0.32 | $0.32 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Land Advantage | 0.30 | $162.28 |
| B | Competitive Continuity | 0.55 | $92.88 |
| C | Land Network Reset | 0.10 | $52.11 |
| D | Credit Failure | 0.05 | $0.32 |
| | **Probability-weighted value** | **1.00** | **$104.99** |

## Change log

Corrections are applied sequentially. R2 changes all three going-concern values at full precision, with the intermediate values rounding to the same cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | A | 0.30 → 0.30 | $162.79 → $162.41 |
| R1 | B | 0.55 → 0.55 | $93.15 → $93.01 |
| R1 | C | 0.10 → 0.10 | $52.25 → $52.24 |
| R2 | A | 0.30 → 0.30 | $162.41 → $162.41 |
| R2 | B | 0.55 → 0.55 | $93.01 → $93.01 |
| R2 | C | 0.10 → 0.10 | $52.24 → $52.24 |
| R3 | D | 0.05 → 0.05 | $0.00 → $0.32 |
| R4 | A | 0.30 → 0.30 | $162.41 → $162.28 |
| R4 | B | 0.55 → 0.55 | $93.01 → $92.88 |
| R4 | C | 0.10 → 0.10 | $52.24 → $52.11 |