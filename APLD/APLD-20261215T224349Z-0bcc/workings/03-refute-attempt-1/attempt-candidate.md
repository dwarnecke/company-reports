# Applied Digital Corporation | Refute

**Corrected probability-weighted fair value is $1.63 per APLD common share as of December 15, 2026, down from $2.16.** The 25% Power-led expansion outcome is worth $6.52 per share. The other four outcomes reach the zero common-equity floor. The largest correction brings first-year ChronoScale equipment spending into line with its filed commitments. The rebuild also corrected maintenance capex, preferred financing, the Delta Forge redemption, minority cash attribution and the diluted share count.

The security is Nasdaq Global Select Market common stock. Figures are in USD millions except per-share amounts, percentages and share counts. I verified the **4.84%** December 15 Treasury 10-year nominal par yield and the **4.62%** December 1 Damodaran U.S. implied premium using adjusted trailing payout. Their exact sum is `r = 0.0946`. The model uses `g = 0.0300`, **364.885275 million** gross diluted shares, **$7.8 million** of excess assets, and `L = 6,767.552 / 10,560.083 = 64.086163%`. Source retrieval was December 15, 2026 throughout. [U.S. Treasury, December daily par curve, December 15 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?%3Bfield_tdr_date_value=2025&page=29&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Applied Digital, August Form 10-Q, balance sheet and Notes 9–10 and 14–16](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, November prospectus, Description of Capital Stock](https://www.sec.gov/Archives/edgar/data/1144879/000149315226054701/formposasr.htm)

## Findings

### Independent rebuild

I rebuilt the forecast from the numerical drivers and filed starting figures before opening outside estimates. With the original formulas and inputs, the independent calculation reproduced all five original values, including their unfloored values. I then applied the corrections one at a time. The scripts use decimal arithmetic and repeated multiplication for discounting. The known-value check gives `121 / (1.10 × 1.10) = 100`. [Independent audit script](/Users/Dylan/projects/company-reports/APLD/APLD-20261215T224349Z-0bcc/workings/03-refute-audit.ps1), [Consensus and recheck script](/Users/Dylan/projects/company-reports/APLD/APLD-20261215T224349Z-0bcc/workings/03-refute-consensus.ps1)

The filed FY2026 statements plus the change in the August quarter give trailing revenue of **$872.252 million**, operating loss of **$289.079 million**, and common loss of **$468.843 million**. Trailing D&A was **$105.147 million**, SBC was **$271.169 million**, and cash capital purchases were **$4.691 billion**. The December operating bridge starts at $8,925.821 million of PP&E and equipment advances, −$308.2 million of operating working capital and $2,880 million of other operating assets. Opening debt is $8,257.552 million, including the $1.49 billion December note at face. The roll-forward uses a judgment of $2.05 billion of intervening physical investment and $125 million of depreciation. The August filing and December note closing establish the endpoints and the proceeds restrictions. The December parent cash balance, cash movements by project and bridge draws remained unavailable. The August cash balance and December proceeds therefore provide limited evidence of cash that common can use. I retained the $7.8 million separately valued B&W common investment and no additional excess cash. [Applied Digital, FY2026 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000048/apld-20260531.htm), [Applied Digital, August Form 10-Q, statements and Notes 7, 9–12 and 16](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, December 14 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/form8-k.htm)

### Outcomes and moats

The five outcomes retain distinct causes and sum to **1.000000000**. In A, repeat access to firm power and financing wins multiple additional campuses. In B, the signed estate is substantially delivered and repeat expansion is selective. C starts with a material CoreWeave payment or lease impairment while Applied remains financeable. D starts with a power or construction miss that triggers remedies while the group survives. E starts with a capital failure that forces a parent or common restructuring. The investment-grade lease book and evidence of project financing support A and B. The size of the unfunded build, tenant concentration and completion guarantees also support C through E. A simultaneous credit and delivery problem follows the cause that principally resets the operating platform, or E if it forces restructuring. The record supports retaining the prior probability judgments. [Applied Digital, November presentation, slides 7, 19–21 and 27–34](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [CoreWeave, September Form 10-Q, debt and customer concentration](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [Applied Digital, December 14 Form 8-K, guarantee and security terms](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/form8-k.htm)

ChronoScale’s August liquidity disclosure raises a genuine risk. The same filing describes mitigating prepayments and sponsor support. The November transaction subsequently funded $153 million of external common equity and a $97 million intercompany note, and the December 14 filing records first commercial billings for 4,000 Odessa GPUs. Direct GPU deployment and customer acceptance still condition A–D. The landlord remains the main source of revenue in each of those paths, and the material corporate funding failure already has its own outcome in E. A standalone GPU remedy, smaller deployment or omitted optional Odessa phase lacks evidence of a separate parent operating path at the valuation date. I found no subsequent issuer disclosure by the shell-date cutoff that settled a branch. [ChronoScale, August Form 10-Q, Notes 2, 16 and 19](https://www.sec.gov/Archives/edgar/data/1549084/000162828026065876/chrn-20260831.htm), [ChronoScale, December prospectus, Recent Developments and The Transactions](https://www.sec.gov/Archives/edgar/data/1549084/000149315226056424/form424b3.htm), [ChronoScale, December 14 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1549084/000149315226056608/form8-k.htm), [Applied Digital, filing index](https://ir.applieddigital.com/sec-filings)

An energized campus can save years of development and give Applied a time-boxed advantage at that location. A depends on a similar conditional lead at additional sites. Competing developers can secure other utility positions and hyperscalers can build directly. Site-specific lease protections help cash collection once the facilities are delivered. Evidence of a renewal premium, enduring exclusivity, or superior group returns on new capital is missing. `R` therefore remains **9.46%** in A–D. The terminal margin check uses property costs, occupancy and depreciation separately. At $1.60 million rent per new MW-year and an 82% site cash margin, gross site earnings are about $1.31 million on $12.15 million of build cost. That is about **10.8% before depreciation, central costs and tax**. The figure helps explain why positive operating margins can coexist with a competitive return assumption and negative near-term cash flow. [Applied Digital, November presentation, slides 19, 27–34 and 41](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [TeraWulf, Q3 2026 results, project updates](https://investors.terawulf.com/sec-filings/all-sec-filings/content/0001628280-26-071306/a_wulfearningsreleaseq32026.htm), [Meta, Hyperion expansion announcement](https://datacenters.atmeta.com/2026/07/deepening-our-investment-in-richland-parish-louisiana/)

### Revenue, costs and financing

**Period 1** covers December 16, 2026 to December 15, 2027. B produces $829 million in the remainder of FY2027 and $1,385 million in early FY2028. Its total comprises $833 million of base rent, $640 million of fit-out, $44 million of recoveries, $153 million of legacy hosting and $544 million of direct cloud. Annualizing the latest quarter gives $1,368 million of reported revenue and $263 million of base rent. The quarter also contained $183.5 million of fit-out and about $23 million of one-time cloud hardware revenue. The forecast’s rent step-up follows dated phase deliveries, and the cloud ramp follows contracted deployments and management’s $1 billion annualized target for calendar Q3 2027. Fit-out still depends on the timing of tenant acceptance. The $467.961 million FY2027 minimum rent table was measured at August 31 and covers payments then remaining in that fiscal year. The prior model described it as a full-year figure. The P1 stub was independently built from lease cohorts, so the source correction changes its interpretation and leaves its calculation intact. [Applied Digital, August Form 10-Q, Note 17 and MD&A](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, November presentation, slides 19 and 27–34](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [ChronoScale, October results, Operations and Subsequent Events](https://www.sec.gov/Archives/edgar/data/1549084/000149315226047278/ex99-1.htm)

**Periods 5 and 10** reproduce the modeled revenue paths. I tested every gap above 25% and retained the modeled consolidated figures. Direct cloud contributes about $893 million in P5 and $776 million in P10, based on contracted deliveries and then a smaller mature run rate. For C and D, the remaining gaps come from the timing of replacement or unaffected lease billings, fit-out and recoveries. The contracted MW and priced rent per MW provide a stronger basis for those components than the initial rough consolidated sizes. The Odessa venture is equity-accounted in the model pending a filed accounting determination. Its sales stay outside consolidated revenue. [Applied Digital, November presentation, slides 19 and 27–37](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [ChronoScale, August Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1549084/000162828026065876/chrn-20260831.htm), [ChronoScale, December prospectus, Development Partnership](https://www.sec.gov/Archives/edgar/data/1549084/000149315226056424/form424b3.htm)

| ID | P5 revenue, research → model | P10 revenue, research → model | Change |
|---|---:|---:|---|
| A | 5,946 → 7,096 | 9,650 → 10,606 | +19% / +10% |
| B | 3,454 → 4,396 | 4,539 → 5,400 | +27% / +19% |
| C | 2,619 → 3,898 | 3,823 → 4,994 | +49% / +31% |
| D | 2,018 → 3,123 | 3,086 → 4,115 | +55% / +33% |

From P1 to P2 the incremental operating margin is **38.3% in A, 38.8% in B, 31.8% in C and 31.3% in D**. High-margin base rent grows faster than fit-out, site cash cost starts at 15.5% of rent and rises to 18%, and corporate cost rises more slowly than sales. Fit-out and recoveries carry 5% and 2% margins. D has lower utilization and site costs incurred ahead of rent. B’s pre-fade margin is 36.24% in P6, with capex at 44.65% of revenue, D&A at 29.84% and working capital at 3.80%. Its last-year margin is 37.38%, with higher rent mix and the modeled cost fade. A fades after P10, B after P6, and C and D after P7. Holding those years’ ratios through the end gives an unfloored **−$1.32 in A**, versus its corrected $6.52 base, and deepens the shortfalls in B–D. A’s value depends heavily on the construction program eventually slowing. The latest filing’s site NOI reconciliation supports positive property margins, while the long-run reinvestment ratios remain forecasts. [Applied Digital, August Form 10-Q, MD&A operating results and NOI reconciliation](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, November presentation, slides 27–34 and 41](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm)

I checked the customer advances as operating working capital, finance leases as debt, and the separately financed Odessa venture outside consolidated debt. SBC stays in operating costs, including $86 million in B’s P1. The filed unrecognized RSU and PSU expense of $150.6 million and $90.8 million supports a sizable continuing charge. The tax schedule uses the modeled loss carryforward, a 24.5% combined rate and an interest deductibility constraint. Available tax basis, the timing of capex deductions and loss utilization by entity remain uncertain. The debt share and owner funding convention imply $3.77 billion of net new debt and a $2.47 billion common-owner cash shortfall in B’s first year. Actual financing remains tranche-specific, with project cash restrictions, pledged collateral and construction tests. Removing new borrowing makes A’s unfloored value **−$17.13**. The terminal calculation uses the stated FCFE formula. Its first-year net borrowing can differ from 3% of closing debt, especially in B–D, so the perpetuity is an approximation of leveraged cash flows. [Applied Digital, August Form 10-Q, Notes 9, 13, 15–17 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [ComputeCo 4 indenture, Articles 4, 14 and 15](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/ex4-1.htm), [IRS, Form 8990 instructions, Adjusted Taxable Income](https://www.irs.gov/instructions/i8990)

## Corrections

**F1. Maintenance capex.** The original mixed-type `[math]::Min(1, (period−1)/[decimal]14)` selected the integer overload. In P8 it returned `0` for a fractional age of `0.5`, then jumped to `1` in P9. With decimal arguments, the intended fraction increases throughout the first 15 years. I rolled the corrected capex through debt, opening interest, cash flow and the balance sheet.

**F2. Macquarie preferred.** I replaced flat simple 12.75% with daily accrual, semiannual compounding and the filed 87.5 bp increases on October 7, 2030 and October 7, 2031. The annual model uses a mid-period compounding point as a timing approximation. It retains the P6 exit and $300 million estimate for the attached common interest. Aggregate modeled P6 redemption and buyout rise from $4.072 billion to $4.184 billion, with the current-period preferred return also charged to common. The modeled redemption exceeds the ordinary 1.8× floor on the reported funding. The agreement also has conditions for an additional financing or default step-up. Eligible debt balances and the negotiated cash prices of the exit are unresolved. [Applied Digital, FY2026 Form 10-K, Note 16, TopCo 2](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000048/apld-20260531.htm), [Applied Digital, November presentation, slide 25](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm)

**F3. Delta Forge redemption.** In D, the June 30, 2027 escrow failure results in redemption 30 days later. The indenture gives cash principal of `989 × 0.95607 + 500 × 0.96607 = 1,428.58823`, before accrued interest and assuming no earlier repurchases. The debt roll removes the full $1,490 million face and cash flow receives the $61.41177 million difference. The note’s 8.50% coupon through the modeled redemption gives $79.156 million of post-cutoff interest on that debt, versus $115.475 million under the prior full-year blended charge. [ComputeCo 4 indenture, §15.02 and back of note §1](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/ex4-1.htm)

**F4. ChronoScale minority cash.** The original forecast deducted a minority share of accrual earnings and charged common owners 100% of the subsidiary’s investment. I retained the common-income presentation and added a cash-flow reconciliation for the approximately 15% outside owners. The central case allocates 15% of positive attributable cash to them, including their indirect Odessa interest. Applied common funds cloud shortfalls after modeled borrowing and advances because the filings establish no corresponding minority cash call. The allocation includes $48.320 million of identified opening ChronoScale debt and finance leases as an analytical allocation of group debt. The precise payout policy, and the timing and vesting of prospective subsidiary warrants, remain judgments. [ChronoScale, August Form 10-Q, Notes 14–16 and 19](https://www.sec.gov/Archives/edgar/data/1549084/000162828026065876/chrn-20260831.htm), [ChronoScale, December prospectus, Convertible Note, GPU Services Agreement and Selling Stockholders](https://www.sec.gov/Archives/edgar/data/1549084/000149315226056424/form424b3.htm)

**F5. Diluted shares.** The denominator is `321,551,578 + 7,767,668 + 7,475,000 + 28,091,029 = 364,885,275`. The original used rounded August warrants as though they were exact. The estimate combines November basic shares and the latest filed award and warrant counts. It carries forward the model’s fixed gross-share convention. Some warrants permit cashless exercise and others require payment. No cash exercise proceeds are assumed, and actual dilution depends on exercises, vesting and intervening share movements. Series G and convertible debt remain financing claims in the model. [Applied Digital, August Form 10-Q, Notes 9 and 14–16](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, November prospectus, Capital Stock](https://www.sec.gov/Archives/edgar/data/1144879/000149315226054701/formposasr.htm)

**F6. ChronoScale deployment capex.** Two three-year GPU contracts carry about $2.7 billion of revenue. ChronoScale reported approximately **$2.3 billion** of related spending commitments through August 2027, including, within that amount, about **$2.0 billion** of purchase obligations. The original $880 million of P1 direct capex would require roughly 62% of the $2.3 billion to have been fulfilled before December 15, during 29% of the disclosed time window. The intervening hardware payments are unavailable. I use a cash-timing estimate of `2,300 × 259 / 365 = 1,632.055` in P1, up $752.055 million. This is a judgment about timing of a filed commitment. It preserves the opening cash and investment bridge, leaves equipment depreciation on its delivery schedule and keeps the separate $170 million Odessa contribution in P1. At `L`, the increase finances about $482 million of additional borrowing and adds about $37 million of P2 interest in A and B. [ChronoScale, August Form 10-Q, Note 16, Customer Contracts and Purchase Obligations](https://www.sec.gov/Archives/edgar/data/1549084/000162828026065876/chrn-20260831.htm), [ChronoScale, December prospectus, Private Placements and Development Partnership](https://www.sec.gov/Archives/edgar/data/1549084/000149315226056424/form424b3.htm)

**F7. Parent preferred.** I replaced $86.3 million of opening parent preferred with **$75.998 million** of stated value, derived from November’s 75,998 outstanding shares, of which 14,750 are Series G. August had no original Series E shares outstanding. I applied the 9% cash dividend to the inferred $61.248 million Series E-1 balance. Series G retains the model’s P1 cash settlement at stated value as a valuation convention. Actual settlement can involve conversion or a contractual premium. The E recovery estimate already used $76 million of parent preferred and stays within rounding of the corrected figure. [Applied Digital, November prospectus, Recent Developments and Capital Stock](https://www.sec.gov/Archives/edgar/data/1144879/000149315226054701/formposasr.htm), [Applied Digital, August Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, Series G Certificate of Designation, Exhibit 3.1](https://www.sec.gov/Archives/edgar/data/1144879/000164117225008007/ex3-1.htm)

## Outside views

I ranked filed contracts, issuer statements and regulatory records highest for facts, followed by original credit research for project financing, identifiable sell-side work where the public excerpt exposes its method, vendor consensus for forecast dispersion, and independent commentary or automated summaries for leads. I compared each source’s date, cash-flow basis, horizon, equity denominator and discounting before drawing conclusions.

- **Fitch, original credit research, December 7.** Its BB− expected rating covers a single 150 MW project, the Meta guarantee, a December 2031 refinance and cash available to secured creditors. It gives evidence on limited near-term maintenance for a new facility, tenant remedies and pending power approvals. Those observations support low early maintenance and make long-term replacement and parent financing separate questions. The primary LPSC record shows U-38035 open, with January 26–27 hearings and consideration targeted by March 2027. The June 30 bond deadline is independently binding. These dates and risks are already represented in D. [Fitch, ComputeCo 4 Rating Action Commentary, Completion, Supply, Obsolescence and Debt Structure](https://www.fitchratings.com/research/infrastructure-project-finance/fitch-expects-to-rate-apld-computeco-4-llc-proposed-sr-secured-notes-bb-exp-outlook-stable-07-12-2026), [Louisiana PSC, docket U-38035](https://lpscpubvalence.lpsc.louisiana.gov/portal/PSC/DocketDetails?docketId=32914), [Louisiana PSC, procedural schedule, pp. 1–2](https://lpscpubvalence.lpsc.louisiana.gov/portal/PSC/ViewFile?fileId=Zgad4DThgUA%3D)
- **Roth, identifiable sell-side research via Cantech Letter, November 24 note.** The $28 target uses a property sum-of-the-parts, with cap rates, development value and a separate ChronoScale stake. Its public account gives FY2027/FY2028 sales of $965.6 million/$1.918 billion and adjusted EBITDA of $390.6 million/$1.261 billion. The public account omits a full cash-flow schedule, diluted count, precise target horizon and discount rate. The new lease it cites really carries about $5.4 billion over 18 years for 150 MW. I retained the model’s unit rent and construction economics because the filed contract supports the lease as a specific cohort. Roth’s treatment of ChronoScale as a distinct asset also requires removing its cash flows and related claims before including a stake value. The current DCF already includes its attributable cash flows. [Cantech Letter, November 25 account of Roth’s note](https://www.cantechletter.com/2026/11/applied-digital-is-still-a-buy-this-analyst-says/), [Applied Digital, November presentation, slide 34](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm)
- **S&P Global Market Intelligence through Simply Wall St and Stock Analysis, vendor consensus.** The December 15 Simply Wall St series provides three matching fiscal years of sales and earnings. Stock Analysis’s December 14 page identifies the same vendor, gives $991 million in FY2027 sales, rounds FY2028 sales to $1.95 billion, and identifies its EPS line as adjusted. The aggregators expose neither contributor-level segment numbers nor their forecast expense and dilution bridges. I used the December 15 series throughout the rebasing. The sales differences are large. The forecast evidence for the higher DCF revenue remains the staged rent openings, pass-through and fit-out billings, and the direct cloud deployments described above. [Simply Wall St, Applied Digital Future, Raw Data, December 15 snapshot](https://simplywall.st/stocks/us/software/nasdaq-apld/applied-digital/future), [Stock Analysis, Financial Forecast and Data Sources, December 14](https://stockanalysis.com/stocks/apld/forecast/), [Applied Digital, November presentation, slides 19 and 27–37](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm)
- **DalalBytes, independent commentary, September 23.** Its $41.50 FY2029 base target uses an 8× EV/sales multiple, $3.5 billion of forecast net debt and 340 million shares. Its $14.1 billion equity numerator becomes about $38.64 with this run’s denominator alone, still at the FY2029 horizon and on a sales-multiple basis. Its cited $611.3 million historical revenue is the May 2026 fiscal-year figure. The August filing subsequently increased TTM revenue to $872.252 million. The group’s August financing debt is $6.768 billion at face including finance leases, and the December note adds $1.49 billion. The report’s freely nettable cash and $3.5 billion FY2029 net-debt assumption lack a project-by-project bridge that can be compared to this DCF. Site delivery, tenant credit and dilution risks are already represented. Automated retail summaries and rating-only recaps provided no additional verifiable operating driver. [DalalBytes, Applied Digital Investment Report, pp. 5, 14–15 and 19](https://www.dalalbytes.com/research/apld-investment-report.pdf), [Applied Digital, August Form 10-Q, cash, debt and revenue](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Applied Digital, December 14 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/form8-k.htm)

## Recheck and corrected schedules

For each year I recomputed `net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`, with the preferred, minority cash and redemption adjustments shown above. I checked the operating assets against debt, preferred and minority interests, and common capital for all 50 forecast years. I independently summed discounted annual flows and recomputed terminal investment at `(0.03 / 0.0946) × NOPAT`. Every balance and formula passed to less than $0.000001 million before display rounding.

The table shows changed annual lines in USD millions. The financing column lists net debt, paid-in-kind and preferred cash adjustments, and the ChronoScale minority cash reconciliation. D1 also includes **+$61.4 million** of redemption cash adjustment. Closing balances list net operating assets, debt, preferred plus minority, and common book capital.

| ID and period | Interest / tax / common income | Capex | Net debt / preferred flow / cloud adjustment | Owner CF / PV | Closing assets / debt / preferred and minority / common |
|---|---:|---:|---:|---:|---:|
| A1 | 640.0 / 8.3 / −481.0 | 7,653.9 | 4,003.5 / 257.6 / 22.2 | −2,595.4 / −2,371.1 | 17,895.4 / 12,261.1 / 2,584.5 / 3,049.8 |
| A2 | 950.2 / 83.0 / −255.7 | 6,454.2 | 3,312.7 / 308.2 / 6.6 | −1,766.7 / −1,474.5 | 23,033.8 / 15,573.8 / 2,899.2 / 4,560.8 |
| A3 | 1,207.0 / 176.1 / −100.5 | 6,220.2 | 3,039.0 / 287.5 / 2.7 | −1,482.1 / −1,130.1 | 27,744.6 / 18,612.8 / 3,189.4 / 5,942.5 |
| A4 | 1,442.5 / 226.6 / −7.7 | 8,037.1 | 4,108.2 / 399.9 / 8.8 | −1,870.0 / −1,302.6 | 34,123.8 / 22,721.0 / 3,598.1 / 7,804.8 |
| A5 | 1,726.8 / 300.4 / 165.6 | 7,992.7 | 3,850.5 / 484.9 / 7.6 | −1,468.5 / −934.5 | 40,100.8 / 26,571.4 / 4,090.6 / 9,438.8 |
| A6 | 2,019.4 / 369.0 / 269.2 | 5,373.8 | 2,045.4 / −4,184.0 / 3.3 | −5,028.4 / −2,923.4 | 43,263.1 / 28,616.8 / 209.9 / 14,436.4 |
| A7 | 2,174.9 / 414.3 / 969.9 | 5,006.9 | 1,601.3 / 0.0 / 3.2 | 100.1 / 53.2 | 45,737.4 / 30,218.1 / 213.0 / 15,306.2 |
| A8 | 2,296.6 / 458.9 / 1,129.7 | 4,758.9 | 1,330.0 / 0.0 / 3.8 | 408.8 / 198.4 | 47,792.1 / 31,548.2 / 216.9 / 16,027.1 |
| A9 | 2,397.7 / 503.6 / 1,306.6 | 4,514.5 | 1,072.2 / 0.0 / 4.4 | 729.2 / 323.2 | 49,446.1 / 32,620.3 / 221.2 / 16,604.5 |
| A10 | 2,479.1 / 545.8 / 1,487.4 | 4,343.1 | 868.9 / 0.0 / 4.8 | 1,023.8 / 414.6 | 50,783.4 / 33,489.2 / 226.0 / 17,068.2 |
| A11 | 2,545.2 / 586.1 / 1,669.9 | 4,291.3 | 753.4 / 0.0 / 5.2 | 1,271.0 / 470.3 | 51,940.8 / 34,242.5 / 231.2 / 17,467.1 |
| A12 | 2,602.4 / 625.0 / 1,852.7 | 4,298.1 | 678.5 / 0.0 / 5.4 | 1,496.0 / 505.7 | 52,981.5 / 34,921.1 / 236.6 / 17,823.8 |
| A13 | 2,654.0 / 663.5 / 2,037.1 | 4,324.3 | 620.3 / 0.0 / 5.7 | 1,713.3 / 529.1 | 53,931.2 / 35,541.3 / 242.3 / 18,147.5 |
| A14 | 2,701.1 / 700.4 / 2,213.0 | 4,375.8 | 583.7 / 0.0 / 6.0 | 1,910.0 / 538.8 | 54,823.9 / 36,125.1 / 248.3 / 18,450.5 |
| A15 | 2,745.5 / 736.9 / 2,386.9 | 4,463.4 | 575.9 / 0.0 / 6.3 | 2,088.6 / 538.3 | 55,704.4 / 36,700.9 / 254.6 / 18,748.8 |
| A16 | 2,789.3 / 767.5 / 2,522.2 | 4,539.5 | 570.4 / 0.0 / 6.6 | 2,227.2 / 524.4 | 56,576.2 / 37,271.3 / 261.2 / 19,043.8 |
| A17 | 2,832.6 / 802.0 / 2,685.0 | 4,710.0 | 627.1 / 0.0 / 6.8 | 2,358.5 / 507.3 | 57,536.7 / 37,898.4 / 268.0 / 19,370.3 |
| A18 | 2,880.3 / 842.0 / 2,887.4 | 4,973.8 | 732.2 / 0.0 / 8.7 | 2,493.2 / 490.0 | 58,671.8 / 38,630.6 / 276.7 / 19,764.4 |
| A19 | 2,935.9 / 877.3 / 3,046.8 | 5,302.0 | 879.4 / 0.0 / 10.1 | 2,564.1 / 460.4 | 60,043.9 / 39,510.0 / 286.8 / 20,247.1 |
| A20 | 3,002.8 / 909.9 / 3,170.7 | 5,700.1 | 1,081.9 / 0.0 / 10.4 | 2,574.9 / 422.3 | 61,732.1 / 40,591.9 / 297.2 / 20,843.0 |
| B1 | 640.0 / 8.3 / −481.0 | 7,293.5 | 3,772.6 / 257.6 / 22.2 | −2,465.9 / −2,252.8 | 17,535.0 / 12,030.1 / 2,584.5 / 2,920.4 |
| B2 | 932.3 / 77.6 / −278.3 | 5,021.8 | 2,408.9 / 308.2 / 6.6 | −1,282.9 / −1,070.7 | 21,263.3 / 14,439.1 / 2,899.2 / 3,925.0 |
| B3 | 1,119.0 / 150.4 / −204.1 | 2,354.6 | 603.3 / 287.5 / 2.7 | −220.8 / −168.4 | 22,173.4 / 15,042.4 / 3,189.4 / 3,941.7 |
| B4 | 1,165.8 / 160.0 / −222.5 | 2,195.2 | 590.6 / 399.9 / 8.8 | −113.5 / −79.1 | 23,063.7 / 15,633.0 / 3,598.1 / 3,832.7 |
| B5 | 1,188.1 / 170.0 / −250.3 | 2,167.4 | 534.8 / 484.9 / 7.6 | −26.2 / −16.7 | 23,867.0 / 16,167.8 / 4,090.6 / 3,608.6 |
| B6 | 1,228.7 / 184.2 / −278.9 | 2,045.2 | 440.2 / −4,184.0 / 3.3 | −4,676.9 / −2,719.1 | 24,524.5 / 16,608.0 / 209.9 / 7,706.7 |
| B7 | 1,262.2 / 195.2 / 319.0 | 1,963.1 | 365.2 / 0.0 / 3.2 | 141.9 / 75.4 | 25,070.1 / 16,973.2 / 213.0 / 7,883.8 |
| B8 | 1,290.0 / 206.9 / 363.1 | 1,916.9 | 303.0 / 0.0 / 3.8 | 217.7 / 105.6 | 25,522.3 / 17,276.3 / 216.9 / 8,029.2 |
| B9 | 1,313.0 / 219.4 / 417.0 | 1,957.5 | 298.8 / 0.0 / 4.4 | 272.9 / 121.0 | 25,969.5 / 17,575.1 / 221.2 / 8,173.2 |
| B10 | 1,335.7 / 230.9 / 469.2 | 2,042.2 | 321.6 / 0.0 / 4.8 | 312.3 / 126.5 | 26,452.9 / 17,896.7 / 226.0 / 8,330.1 |
| C1 | 640.0 / 8.2 / −483.5 | 7,087.6 | 3,640.2 / 257.6 / 22.2 | −2,394.3 / −2,187.4 | 17,328.4 / 11,897.8 / 2,584.5 / 2,846.2 |
| C2 | 1,011.3 / 49.2 / −508.4 | 4,782.3 | 2,332.6 / 308.2 / 7.4 | −1,469.4 / −1,226.4 | 20,937.5 / 14,230.3 / 2,900.1 / 3,807.1 |
| C3 | 1,209.6 / 103.7 / −568.0 | 1,789.9 | 352.2 / 287.5 / 3.6 | −443.1 / −337.9 | 21,455.8 / 14,582.5 / 3,191.1 / 3,682.2 |
| C4 | 1,239.5 / 112.8 / −579.4 | 1,745.5 | 369.4 / 399.9 / 9.7 | −345.5 / −240.7 | 22,000.9 / 14,951.9 / 3,600.7 / 3,448.4 |
| C5 | 1,248.5 / 130.3 / −557.4 | 2,065.3 | 482.1 / 484.9 / 8.6 | −302.8 / −192.7 | 22,721.9 / 15,434.0 / 4,094.1 / 3,193.9 |
| C6 | 1,288.7 / 153.2 / −538.2 | 2,001.9 | 442.2 / −4,184.0 / 4.2 | −4,936.4 / −2,870.0 | 23,382.6 / 15,876.2 / 214.4 / 7,292.0 |
| C7 | 1,325.7 / 170.0 / 87.3 | 1,977.7 | 446.3 / 0.0 / 4.1 | −134.2 / −71.3 | 24,054.6 / 16,322.5 / 218.5 / 7,513.6 |
| C8 | 1,240.5 / 182.8 / 253.5 | 1,840.6 | 320.4 / 0.0 / 3.8 | 98.4 / 47.7 | 24,533.9 / 16,642.8 / 222.3 / 7,668.7 |
| C9 | 1,264.9 / 194.8 / 303.4 | 1,793.7 | 258.0 / 0.0 / 4.4 | 182.2 / 80.8 | 24,917.5 / 16,900.9 / 226.7 / 7,789.9 |
| C10 | 1,284.5 / 204.7 / 348.7 | 1,891.4 | 291.2 / 0.0 / 4.8 | 208.8 / 84.6 | 25,353.4 / 17,192.1 / 231.5 / 7,929.8 |
| D1 | 603.6 / 2.9 / −615.1 | 5,167.4 | 1,544.3 / 257.6 / 22.2 | −2,565.0 / −2,343.3 | 15,333.0 / 9,801.9 / 2,584.5 / 2,946.6 |
| D2 | 833.2 / 7.2 / −631.6 | 2,623.3 | 975.3 / 308.2 / 1.8 | −837.5 / −699.0 | 16,824.3 / 10,777.2 / 2,894.5 / 3,152.6 |
| D3 | 916.1 / 62.7 / −431.1 | 2,321.7 | 878.7 / 287.5 / 3.6 | −601.2 / −458.4 | 18,164.2 / 11,655.9 / 3,185.5 / 3,322.7 |
| D4 | 990.8 / 89.4 / −537.5 | 2,075.6 | 720.4 / 399.9 / 9.7 | −500.4 / −348.5 | 19,257.1 / 12,376.3 / 3,595.1 / 3,285.6 |
| D5 | 1,033.4 / 94.7 / −628.1 | 1,724.9 | 496.1 / 484.9 / 8.6 | −381.4 / −242.7 | 19,999.9 / 12,872.4 / 4,088.5 / 3,038.9 |
| D6 | 1,074.8 / 116.2 / −616.6 | 2,715.8 | 1,075.7 / −4,184.0 / 4.2 | −5,369.8 / −3,121.9 | 21,649.1 / 13,948.2 / 208.8 / 7,492.2 |
| D7 | 1,164.7 / 138.4 / 1.9 | 2,287.5 | 796.7 / 0.0 / 4.1 | −416.1 / −221.0 | 22,867.9 / 14,744.9 / 212.9 / 7,910.1 |
| D8 | 1,120.6 / 145.2 / 85.3 | 2,090.1 | 630.6 / 0.0 / 3.8 | −243.6 / −118.2 | 23,831.2 / 15,375.4 / 216.8 / 8,239.0 |
| D9 | 1,168.5 / 153.2 / 85.0 | 1,428.2 | 187.7 / 0.0 / 4.4 | 3.2 / 1.4 | 24,105.1 / 15,563.2 / 221.1 / 8,320.8 |
| D10 | 1,182.8 / 159.9 / 115.0 | 1,530.6 | 232.9 / 0.0 / 4.8 | 7.8 / 3.2 | 24,450.1 / 15,796.0 / 226.0 / 8,428.0 |

`g / R` is **31.712474%** for each going concern. The terminal common-income column includes the normalized minority cash attribution used for valuation. The terminal discount divisors are **6.096897252** for A and **2.469189594** for B–D. Adding $7.8 million of excess assets and dividing by 364.885275 million shares reproduces each unfloored value.

| ID | Last period and EBIT margin | Terminal NOPAT | Terminal common income | Terminal investment / borrowing | Terminal owner CF | Explicit PV / terminal PV | Unfloored per share |
|---|---|---:|---:|---:|---:|---:|---:|
| A | P20 / 45.21% | 5,482.94 | 3,197.70 | 1,738.78 / 1,114.31 | 2,573.24 | −4,160.34 / 6,533.38 | $6.52 |
| B | P10 / 37.38% | 1,569.89 | 524.56 | 497.85 / 319.05 | 345.76 | −5,878.29 / 2,167.63 | −$10.15 |
| C | P10 / 36.46% | 1,415.98 | 401.20 | 449.04 / 287.77 | 239.94 | −6,913.24 / 1,504.21 | −$14.80 |
| D | P10 / 35.01% | 1,120.36 | 161.91 | 355.29 / 227.69 | 34.31 | −7,548.52 / 215.08 | −$20.08 |

E’s independent waterfall gives $8.35 billion of gross project realization less $1.16 billion of completion and priority costs, leaving $7.19 billion against $7.685 billion of secured and priority debt. With the $350 million guarantee claim, parent proceeds of $172.8 million fall $878.2 million short of modeled senior and preferred claims. At the P2 resolution date, the unfloored result is **−$2.01 per share**. The result uses estimated collateral realizations and resolution costs. [Applied Digital, August Form 10-Q, Notes 9, 12 and 16](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [ComputeCo 4 indenture, security and guarantee provisions](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/ex4-1.htm)

## Findings table

Effects are sequential changes in probability-weighted value per share, calculated before rounding.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | calculation error | The maintenance capex formula rounded the asset-age fraction to an integer. [Independent audit script](/Users/Dylan/projects/company-reports/APLD/APLD-20261215T224349Z-0bcc/workings/03-refute-audit.ps1) | Confirmed | −$0.09964 |
| F2 | assumption | Flat simple preferred accrual omitted semiannual compounding and the scheduled rate increases. [Applied Digital FY2026 Form 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000048/apld-20260531.htm) | Confirmed | −$0.07744 |
| F3 | calculation error | D used face value for cash redemption and a full-year blended coupon despite the filed price and timing. [ComputeCo 4 indenture, §15.02 and note §1](https://www.sec.gov/Archives/edgar/data/1144879/000149315226056589/ex4-1.htm) | Confirmed | $0.00000 |
| F4 | assumption | ChronoScale’s minority claim was measured on accrual income against a cash forecast funded by the parent. [ChronoScale December prospectus, Transactions and Selling Stockholders](https://www.sec.gov/Archives/edgar/data/1549084/000149315226056424/form424b3.htm) | Partly confirmed | +$0.03251 |
| F5 | calculation error | Exact August warrants were 28,091,029 versus the 28,100,000 used in the gross share calculation. [Applied Digital August Form 10-Q, Notes 14–15](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm) | Confirmed | +$0.00005 |
| F6 | assumption | The $880 million P1 cloud capex estimate is low against the $2.3 billion filed 12-month commitments. [ChronoScale August Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1549084/000162828026065876/chrn-20260831.htm) | Partly confirmed | −$0.38729 |
| F7 | assumption | Opening parent preferred and its dividend base exceeded the amounts supported by the November count and series terms. [Applied Digital November prospectus, Recent Developments and Capital Stock](https://www.sec.gov/Archives/edgar/data/1144879/000149315226054701/formposasr.htm) | Confirmed | +$0.00781 |
| F8 | assumption | The FY2027 contracted-payment comparator was an August 31 outstanding balance, while the independently scheduled P1 stub remains supported. [Applied Digital August Form 10-Q, Note 17](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm) | Confirmed | $0.00000 |
| F9 | assumption | The claim that B–D should revert to research’s rough revenue sizes fails to account for separately supported direct cloud and billable campus phases. [ChronoScale August Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1549084/000162828026065876/chrn-20260831.htm) | Rejected | $0.00000 |
| F10 | assumption | Available expansion sites and competitor projects do not justify a structural return premium on the terminal estate. [Applied Digital November presentation, slides 19–21](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm), [TeraWulf Q3 project updates](https://investors.terawulf.com/sec-filings/all-sec-filings/content/0001628280-26-071306/a_wulfearningsreleaseq32026.htm) | Rejected | $0.00000 |
| F11 | outside discrepancy | Fitch’s original project credit analysis limits early maintenance at one facility and identifies a power risk already modeled in D. [Fitch, ComputeCo 4 rating action](https://www.fitchratings.com/research/infrastructure-project-finance/fitch-expects-to-rate-apld-computeco-4-llc-proposed-sr-secured-notes-bb-exp-outlook-stable-07-12-2026) | Rejected | $0.00000 |
| F12 | outside discrepancy | Roth’s sell-side sum-of-the-parts, available through trade press, gives a higher target without a bridge to owner cash flows or this run’s denominator. [Cantech Letter, November 25](https://www.cantechletter.com/2026/11/applied-digital-is-still-a-buy-this-analyst-says/) | Rejected | $0.00000 |
| F13 | outside discrepancy | S&P Global vendor consensus shows lower near-term sales and smaller losses, with no segment bridge supporting a driver change. [Simply Wall St, December 15 Raw Data](https://simplywall.st/stocks/us/software/nasdaq-apld/applied-digital/future) | Rejected | $0.00000 |
| F14 | outside discrepancy | DalalBytes’ independent sales-multiple report uses a stale trailing period for today’s comparison and a FY2029 debt estimate with no project financing bridge. [DalalBytes, pp. 14–15 and 19](https://www.dalalbytes.com/research/apld-investment-report.pdf) | Rejected | $0.00000 |

## Workings

The rebuilt original inputs and formulas matched the original modeled values before correction. Parenthetical amounts are unfloored where the common-equity floor applies.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A Power-led expansion | $8.62 | $6.52 |
| B Contracted platform | $0.00 (−$7.49) | $0.00 (−$10.15) |
| C Tenant credit reset | $0.00 (−$12.17) | $0.00 (−$14.80) |
| D Delivery reset | $0.00 (−$17.85) | $0.00 (−$20.08) |
| E Capital restructuring | $0.00 (−$2.01) | $0.00 (−$2.01) |

## Consensus

The December 15 fiscal inputs for FY2027, FY2028 and FY2029 are approximately **$991 million, $1,900 million and $3,000 million of revenue**, and **−$504.6 million, −$163.0 million and −$37.2 million of earnings**. P1 uses weights `167/365` and `198/366`. P2 uses `168/366` and `198/365`. These are daily allocations of fiscal-year forecasts. Removing the reported August quarter first would give a P1 diagnostic of about **$1,425 million of revenue and −$262 million of earnings**, illustrating the timing sensitivity. The vendor’s FY2026 earnings history matches GAAP continuing common income to rounding, so I use its earnings series as a provisional common-income proxy. EPS divides rebased net income by 364.885275 million shares. The probability-weighted model sums A–D at their unconditional probabilities. E has a recovery waterfall and adds no operating forecast. [Simply Wall St, December 15 Raw Data](https://simplywall.st/stocks/us/software/nasdaq-apld/applied-digital/future), [Applied Digital, FY2026 Form 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000048/apld-20260531.htm), [Applied Digital, August Form 10-Q, statements of operations](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Dec. 15, 2027 | Rebased consensus | 1,481.3 | −319.1 | −$0.87 |
| P1 ending Dec. 15, 2027 | Probability-weighted model | 2,058.8 | −477.4 | −$1.31 |
| P1 ending Dec. 15, 2027 | B Contracted platform | 2,213.9 | −481.0 | −$1.32 |
| P2 ending Dec. 15, 2028 | Rebased consensus | 2,499.5 | −95.0 | −$0.26 |
| P2 ending Dec. 15, 2028 | Probability-weighted model | 3,386.6 | −346.2 | −$0.95 |
| P2 ending Dec. 15, 2028 | B Contracted platform | 3,726.4 | −278.3 | −$0.76 |

## Gaps

The gap is consensus less B. Scale applies B’s net margin to the revenue difference. The share-count basis contributes $0 to the **net income** gap after rebasing EPS. The August filing documents $35.8 million of quarterly interest income and $16.054 million of discontinued losses, but the vendor does not quantify future investment income, financing capitalization, preferred accretion, SBC adjustments or minority accounting by period. Historical amounts cannot fill those forecast basis cells. Basis and margin together account for the residual shown below. [Applied Digital, August Form 10-Q, statements of operations and MD&A](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm), [Simply Wall St, December 15 Raw Data](https://simplywall.st/stocks/us/software/nasdaq-apld/applied-digital/future)

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +161.91 | Not computable | +159.15 | Not computable separately. Basis plus margin is +2.76. |
| P2 | +183.26 | Not computable | +91.62 | Not computable separately. Basis plus margin is +91.65. |

## Sensitivities

Figures are floored per share, with unfloored amounts in parentheses where the floor applies. The pre-fade periods are A10, B6, C7 and D7. E has no operating fade or forecast borrowing.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $14.73 | $0.73 | $0.00 (−$17.13) | $0.00 (−$1.32) |
| B | $0.00 (−$9.31) | $0.00 (−$10.72) | $0.00 (−$18.48) | $0.00 (−$14.88) |
| C | $0.00 (−$14.60) | $0.00 (−$14.89) | $0.00 (−$21.27) | $0.00 (−$18.85) |
| D | $0.00 (−$20.98) | $0.00 (−$19.33) | $0.00 (−$24.87) | $0.00 (−$29.75) |
| E | $0.00 (−$2.05) | $0.00 (−$1.97) | $0.00 (−$2.01) | $0.00 (−$2.01) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Power-led expansion | 0.25 | $6.52 |
| B | Contracted platform | 0.40 | $0.00 |
| C | Tenant credit reset | 0.15 | $0.00 |
| D | Delivery reset | 0.15 | $0.00 |
| E | Capital restructuring | 0.05 | $0.00 |

**Weighted fair value is $1.63 per share.** The printed values give `0.25 × $6.52 = $1.63`. The unrounded weighted value is $1.63122494. The checked JSON has five objects and repeats the names, probabilities and cent values from the table.

## Change log

Parentheses show unfloored values. F5 changed the unrounded share values by less than a cent in each outcome. F8 corrected the timing description with no cash-flow change.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.25 → 0.25 | $8.62 → $8.22 |
| F1 | B | 0.40 → 0.40 | $0.00 → $0.00 (−$7.49 → −$8.27) |
| F1 | C | 0.15 → 0.15 | $0.00 → $0.00 (−$12.17 → −$12.89) |
| F1 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$17.85 → −$18.40) |
| F2 | A | 0.25 → 0.25 | $8.22 → $7.91 |
| F2 | B | 0.40 → 0.40 | $0.00 → $0.00 (−$8.27 → −$8.58) |
| F2 | C | 0.15 → 0.15 | $0.00 → $0.00 (−$12.89 → −$13.20) |
| F2 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$18.40 → −$18.71) |
| F3 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$18.71 → −$18.46) |
| F4 | A | 0.25 → 0.25 | $7.91 → $8.04 |
| F4 | B | 0.40 → 0.40 | $0.00 → $0.00 (−$8.58 → −$8.46) |
| F4 | C | 0.15 → 0.15 | $0.00 → $0.00 (−$13.20 → −$13.08) |
| F4 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$18.46 → −$18.36) |
| F5 | A | 0.25 → 0.25 | $8.04 → $8.04 |
| F5 | B | 0.40 → 0.40 | $0.00 → $0.00 (−$8.46 → −$8.46) |
| F5 | C | 0.15 → 0.15 | $0.00 → $0.00 (−$13.08 → −$13.08) |
| F5 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$18.36 → −$18.36) |
| F5 | E | 0.05 → 0.05 | $0.00 → $0.00 (−$2.01 → −$2.01) |
| F6 | A | 0.25 → 0.25 | $8.04 → $6.49 |
| F6 | B | 0.40 → 0.40 | $0.00 → $0.00 (−$8.46 → −$10.18) |
| F6 | C | 0.15 → 0.15 | $0.00 → $0.00 (−$13.08 → −$14.83) |
| F6 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$18.36 → −$20.11) |
| F7 | A | 0.25 → 0.25 | $6.49 → $6.52 |
| F7 | B | 0.40 → 0.40 | $0.00 → $0.00 (−$10.18 → −$10.15) |
| F7 | C | 0.15 → 0.15 | $0.00 → $0.00 (−$14.83 → −$14.80) |
| F7 | D | 0.15 → 0.15 | $0.00 → $0.00 (−$20.11 → −$20.08) |

```json
[
  {"name": "Power-led expansion", "probability": 0.25, "fair_value": 6.52},
  {"name": "Contracted platform", "probability": 0.40, "fair_value": 0.00},
  {"name": "Tenant credit reset", "probability": 0.15, "fair_value": 0.00},
  {"name": "Delivery reset", "probability": 0.15, "fair_value": 0.00},
  {"name": "Capital restructuring", "probability": 0.05, "fair_value": 0.00}
]
```