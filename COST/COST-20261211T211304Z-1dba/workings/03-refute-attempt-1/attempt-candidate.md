# Costco Wholesale Corporation · Refute

**Corrected probability-weighted fair value is $350.52 per Nasdaq common share as of December 11, 2026**, up $0.24 from the model. Rebuilding interest from the filed debt maturities adds $0.38 per share. Allowing for the remaining tariff-related price reductions reduces value by $0.14 per share. The four operating paths and their probabilities stand.

## Findings and independent checks

### Starting figures and valuation mechanics

I rebuilt revenue by geography from the published warehouse, traffic, ticket, fuel and membership drivers, then calculated costs, reinvestment, borrowing and owner cash flow before comparing with the archived schedules. On the original inputs, the rebuild reproduced all four valuations and all 16 sensitivity values. Assets equaled liabilities plus equity in each of the 30 forecast years before and after the corrections. The calculations use December 11 period ends and year-end discounting. [PowerShell rebuild and checks](<C:/Users/Dylan/projects/company-reports/COST/COST-20261211T211304Z-1dba/workings/03-refute-rebuild.ps1>)

- **Discount rate.** The latest published official observation I could verify was the December 10 nominal 10-year par yield of **4.93%**. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**. The exact sum is `0.0493 + 0.0462 = 0.0955`. The December 11 Federal Reserve release also ends with the December 10 observation. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [Federal Reserve, December 11 H.15, nominal Treasury constant maturities](https://www.federalreserve.gov/releases/h15/), [Damodaran, Equity Risk Premiums, December 1 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)
- **Trailing results and opening cash.** FY2026 plus the latest quarter less the comparable quarter gives **$311.614 billion revenue, $12.142 billion EBIT and $9.739 billion reported net income**. The November 22 quarter-end balance sheet carried the **$13.314 billion** special dividend as a liability. The December 4 payment reduces both cash and liabilities and leaves book equity intact. The model’s post-payment cash and investments are **$9.884 billion**. After **$3.203 billion** in estimated card settlements, **$3.100 billion** in minimum cash and a **$0.500 billion** foreign-cash reserve, eligible excess assets are **$3.081 billion**. The card estimate scales the last disclosed balance by quarterly net-sales growth. The minimum and foreign-cash reserve remain judgments. Financing debt of **$7.574 billion**, including the latest separately disclosed finance-lease balance, over **$28.359 billion** of invested capital gives `L = 26.707722%`. I found no subsequent Costco filing or release that superseded the opening financial statements at the cutoff. [Costco FY2026 Form 10-K, Items 7–8 and Notes 1, 4 and 5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco FY2027 Q1 Form 8-K, Exhibit 99.1, income statement and balance sheet](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9918-k121026.htm), [Costco special-dividend announcement](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Declares-30-Special-Cash-Dividend-and-Reauthorizes-Stock-Repurchase-Program/default.aspx), [SEC issuer submissions](https://data.sec.gov/submissions/CIK0000909832.json)
- **Share count.** The **444.138 million** point-in-time diluted proxy is 443.801 million quarter-end common shares plus the 0.329 million quarterly dilution increment adjusted for the 1.025 award factor disclosed after the dividend. The company’s **444.176 million** GAAP diluted count is a quarterly weighted average. The award disclosure supplies the adjustment factor and leaves the aggregate point-in-time diluted count estimated. [Costco FY2027 Q1 Exhibit 99.1, shares and equity](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9918-k121026.htm), [Costco Form 4, December 7, explanation 1](https://www.sec.gov/Archives/edgar/data/909832/000090983226000163/xslF345X06/form4.xml)
- **P1 and the research sizes.** P1 spans 261 days of FY2027 and 104 days of FY2028. The rebuild gives P1 revenue of **$337.86 billion in A, $338.26 billion in B and $335.35 billion in C**. Costco’s Q1 comparable sales rose 7.7% excluding gasoline-price and FX effects. Management put the underlying pace around the top of its recent 6%–7% range after allowing for stock-up purchases and tariff-funded price cuts. The full-year bridge incorporates roughly $7.5 billion of FY2027 cash capex and 33 openings including five relocations. Costco’s goal of 1,000 warehouses by FY2028 year-end fits A’s opening pace. The reconstructed P5/P10 revenue pairs are **$424.85/$576.10 billion**, **$451.53/$648.82 billion** and **$376.44/$445.89 billion**. The largest difference from a research midpoint is C’s 4.9% in P10, within the 25% threshold. [Costco FY2026 Form 10-K, Item 7, capital expenditure plans](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco FY2027 Q1 Exhibit 99.2, slides 3–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9928-k121026.htm), [Costco December 10 earnings call, Vachris prepared remarks and Millerchip’s answer to Melich](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript)

### Outcome, moat and economics tests

The evidence still supports four different causes. A relies on established warehouse clusters extending their reach. B requires profitable repeat orders through partners to make additional catchments viable. JD and DoorDash establish access, while their public terms leave incrementality and unit contribution unresolved. C requires rivals to close the delivered-value gap enough to weaken Costco’s repeat traffic and warehouse economics. Sam’s expansion supports that possibility. D requires ordinary operating and supplier funding to fail and creditors to intervene. The rebuild gives D **$55.608 billion** of estate proceeds against **$60.987 billion** of claims and costs, a **−$9.21** discounted residual per share before the equity floor. The remote 1% weight and the 64% residual for A leave B and C on five-point increments and sum to exactly 1. [JD.com, Costco China flagship launch](https://jdcorporateblog.com/costco-launches-official-store-on-jd-com-with-fast-delivery-nationwide-in-china/), [DoorDash, Costco nationwide U.S. launch](https://ir.doordash.com/news/news-details/2026/DoorDash-and-Costco-Expand-Global-Partnership-with-Nationwide-U-S--Launch/default.aspx), [Walmart, Sam’s Club growth strategy](https://corporate.walmart.com/about/samsclub/news/2025/04/11/sams-club-unveils-ambitious-growth-strategy-at-2025-investment-community-meeting/), [Costco FY2026 Form 10-K, Item 1A and Notes 4–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [U.S. Bankruptcy Court, A&P case 15-23007, procedural history](https://www.govinfo.gov/content/pkg/USCOURTS-nysb-7_15-bk-23007/pdf/USCOURTS-nysb-7_15-bk-23007-5.pdf)

**M1 survives the challenge in A and B.** Costco’s U.S. merchandise sales were about **$333 million per year-end warehouse**, versus **$155 million** at Sam’s Club U.S. Reported operating expenses analogous to Costco’s SG&A were about **9.4% of total revenue** at Costco U.S. and **11.1%** at Sam’s Club U.S. Those are imperfect comparisons because segment definitions, channel mix and fiscal dates differ. The combination of sales density and lower overhead still supports a throughput advantage in established clusters. The U.S. and Canada supplied **83.5% of Costco’s FY2026 EBIT**. Sam’s ability to build overseas and to compete on convenience limits how far that conclusion travels. B’s terminal premium rests on the established business and on new clusters earning comparable density over time. In C, the premium expires and mature warehouses still earn a positive operating margin. [Costco FY2026 Form 10-K, Note 1 warehouse count and Note 11 segment results](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Walmart FY2026 Form 10-K, Sam’s Club U.S. segment and Note 11](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm), [Walmart, China market operations](https://corporate.walmart.com/about/international/markets/china)

- **Reinvestment and fade.** From P1 to P10, incremental EBIT per dollar of additional revenue is **4.94 cents in A, 5.14 cents in B and −0.39 cents in C**. In C, mature-store expense absorption and fee economics weaken even as revenue grows. In A and B, payroll, occupancy and central costs are spread over higher volume, with some savings passed through to customers. The P7 ratio hold anchors EBIT margin, economic capex, D&A and operating working capital at **4.20%, 2.07%, 1.05%, −3.88%** for A, **4.31%, 2.46%, 1.08%, −3.50%** for B and **3.02%, 1.93%, 1.14%, −3.04%** for C. The P3 market stress follows the census channel’s roughly 4% annual decline in the most recent downturn. New space offsets part of the industry contraction in A and B. [Costco FY2026 Form 10-K, Items 1 and 7 and Note 11](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [U.S. Census Bureau via FRED, warehouse clubs and supercenters, monthly unadjusted sales](https://fred.stlouisfed.org/data/SM452311USN)
- **Terminal investment.** I rederived PriceSmart’s **15.61%** historical return from **$190.96 million** of NOPAT and **$1.224 billion** of average invested capital after excess cash and investments. It falls to **12.35%** when cash is kept in capital. Costco’s FY2026 historical proxies were **35.69%** and **21.79%**, respectively. These comparisons support **15.50%** as a judgment for A and B, with C at `r = 9.55%`. At `g = 3.20%`, terminal reinvestment is **20.65% of NOPAT** in A and B and **33.51%** in C. Multiplying those rates by terminal NOPAT of **$19.338 billion, $22.458 billion and $9.664 billion** gives **$3.992 billion, $4.637 billion and $3.238 billion** of terminal net investment. Terminal owner cash flows of **$15.922 billion, $18.449 billion and $6.829 billion** then give discounted terminal values of **$100.719 billion, $116.704 billion and $43.195 billion**. [PriceSmart FY2026 Form 10-K, F-4–F-5 and Note 12](https://www.sec.gov/Archives/edgar/data/1041803/000104180326000039/psmt-20260831.htm), [Costco FY2026 Form 10-K, consolidated statements and Notes 4–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)
- **Funding and SBC.** SBC remains an expense. Operating leases and merchant funding stay in the operating balance sheet, finance leases in debt, and modeled borrowing offsets 26.71% of net investment. Costco told investors it expects to fund capex from operations and existing liquidity and sees little need for incremental borrowing. The constant debt share therefore remains a valuation convention. The no-new-borrowing sensitivity measures the consequence of funding growth without it. All continuing cases have positive owner cash flow in each central forecast year. [Costco FY2026 Form 10-K, Item 7, financing and capex plans, and Note 5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco December 10 earnings call, Vachris’s answer to Bellinger](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript)

## Corrections

**F1 · Refinance at the filed maturities.** The original P1 formula charged 2.05% on all opening debt and then added 3.80% on 40% of that same balance. It also moved the entire opening balance to the normalized rate in P2 despite the low fixed coupons on the 2030 and 2032 notes. I start with FY2026’s **$145 million** in filed interest expense and the model’s **$8 million** estimate of interest embedded in merchandise costs. The Q1 reported quarterly interest expense was **$33 million**. I replace each old coupon from its contractual maturity. The two 2027 notes are **$1.000 billion at 3.000% due May 18** and **$1.250 billion at 1.375% due June 20**. Their five-year refinancing rate is an estimated **5.28%**, using the December 10 five-year Treasury rate of 4.78% plus a 50 bp spread. The **$1.750 billion 1.600%** note and **$1.000 billion 1.750%** note retain their coupons through April 2030 and April 2032. The 3.80% normalized financing assumption applies to incremental balances, the later refinancings and the remaining projection after P6. P1 interest falls from **$270 million to $189 million**. The change raises the weighted value from **$350.28 to $350.66**. [Costco FY2026 Form 10-K, Item 7 interest expense, Notes 4–5 and exhibits 4.2–4.6](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco FY2027 Q1 Exhibit 99.1, reported interest expense](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9918-k121026.htm), [Federal Reserve H.15, December 10 five-year nominal rate](https://www.federalreserve.gov/releases/h15/)

**F2 · Recognize the cash cost of the remaining tariff price reductions.** The research possibilities table already included tariff proceeds and price reinvestment. The model removed the historic gains from recurring earnings, and the December 10 call establishes a further cash cost in Q2. Costco expects price cuts to exceed remaining refunds in that quarter, with the program’s earnings effects ending after Q2. The CFO identified **$0.41 per share** of net benefits received over the preceding two quarters as a reference for what remains available to give back. He did not quantify the Q2 amount. I use half of that reference, scaled to the **65 of 84 Q2 days** after the valuation date, as a judgment for **$70.5 million after tax** across A, B and C. I deduct it once from P1 owner cash, below normalized earnings. The equity roll-forward includes both the cash cost and the lower distribution. This reduces weighted value by **$0.14**. [Costco FY2026 Form 10-K, Note 10, tariff refunds and member price investment](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco FY2027 Q1 Exhibit 99.2, slide 5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9928-k121026.htm), [Costco December 10 earnings call, Millerchip prepared remarks and answer to Horvers](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript)

### Changed schedules

USD billions. These are the affected rows through P6. Taxes and net income are on a recurring basis. The tariff cash cost is after tax.

| ID | Period | Interest | Taxes | Normalized net income | Tariff cash cost | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 0.189 | 3.386 | 9.840 | 0.070 | 6.986 | 6.377 |
| A | 2 | 0.263 | 3.496 | 10.160 | 0.000 | 7.700 | 6.416 |
| A | 3 | 0.297 | 3.437 | 9.987 | 0.000 | 6.470 | 4.921 |
| A | 4 | 0.371 | 3.762 | 10.934 | 0.000 | 9.815 | 6.814 |
| A | 5 | 0.400 | 4.287 | 12.458 | 0.000 | 9.672 | 6.130 |
| A | 6 | 0.435 | 4.716 | 13.707 | 0.000 | 11.003 | 6.365 |
| B | 1 | 0.189 | 3.357 | 9.755 | 0.070 | 6.839 | 6.243 |
| B | 2 | 0.264 | 3.498 | 10.167 | 0.000 | 7.150 | 5.958 |
| B | 3 | 0.306 | 3.526 | 10.247 | 0.000 | 5.873 | 4.467 |
| B | 4 | 0.391 | 3.926 | 11.409 | 0.000 | 9.126 | 6.336 |
| B | 5 | 0.436 | 4.575 | 13.295 | 0.000 | 9.172 | 5.813 |
| B | 6 | 0.490 | 5.171 | 15.027 | 0.000 | 10.669 | 6.172 |
| C | 1 | 0.189 | 3.284 | 9.545 | 0.070 | 6.745 | 6.157 |
| C | 2 | 0.262 | 3.291 | 9.565 | 0.000 | 7.107 | 5.922 |
| C | 3 | 0.296 | 2.785 | 8.095 | 0.000 | 4.659 | 3.544 |
| C | 4 | 0.369 | 2.921 | 8.489 | 0.000 | 7.418 | 5.151 |
| C | 5 | 0.397 | 3.021 | 8.778 | 0.000 | 6.284 | 3.983 |
| C | 6 | 0.428 | 3.020 | 8.778 | 0.000 | 6.412 | 3.710 |

| ID | Corrected explicit-period PV | Terminal PV | Excess assets | Equity value |
|---|---:|---:|---:|---:|
| A | 62.352 | 100.719 | 3.081 | 166.152 |
| B | 61.942 | 116.704 | 3.081 | 181.727 |
| C | 40.374 | 43.195 | 3.081 | 86.650 |

## Outside views and consensus basis

I completed the independent rebuild and the maturity correction before opening analyst estimates. The source order for this comparison was **SEC filings and issuer disclosures**, then **attributed sell-side research**, then **consensus aggregators**, then **independent online valuation reports**, then **blogs and AI summaries**. Management’s statements transcribed from the earnings call are issuer evidence, with the filing and official call used to check what was reported. All sources were retrieved December 11, 2026. [Independent checks recorded before the outside comparison](<C:/Users/Dylan/projects/company-reports/COST/COST-20261211T211304Z-1dba/workings/03-refute-independent-checks.md>), [Costco investor relations, Q1 FY2027 event](https://investor.costco.com/events-and-presentations/default.aspx)

- **Sell-side views.** UBS’s Michael Lasser identified sustaining 6%–7% core comps and maintaining fee growth as the main questions. The filing and call support both as drivers of A and C. Q1 fee income rose **6.2%**, paid membership rose **4.0%**, and Executive memberships grew faster. That evidence leaves room for favorable tier mix alongside slower fee growth. Public target lists are one-year price forecasts. The underlying owner cash flows, share-count paths and discount rates for those targets were unavailable. [Kiplinger, December 7–11 earnings calendar, UBS analyst excerpt](https://www.kiplinger.com/investing/stocks/17494/earnings-calendar-and-analysis-for-this-week), [Costco FY2027 Q1 Exhibit 99.2, slides 3–4](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9928-k121026.htm), [Stock Analysis, December 11 S&P Global targets and forecast methodology](https://stockanalysis.com/stocks/cost/forecast/)
- **Outside valuation methods.** MCH’s November 22 run values five years of **firm** cash flows at an **8.0% WACC**. It reports **$664** using a 30× terminal multiple and **$461** using 2.5% perpetual growth, with about **445 million** diluted shares and **$14.326 billion** net cash from its May balance-sheet feed. The comparable filed-input bridge for this run is **$2.310 billion** of gross post-dividend net cash after financing debt, before the operating-cash and card adjustments. The corrected model uses ten years of owner cash flow, **9.55%** and **3.20%** growth. MCH’s stated **7%** incremental return lacks a comparable net-investment bridge in the published schedule. The filed Costco and PriceSmart evidence supports the return assumptions used here. Moschovakis’s November 25 **$789** figure is **38× FY2026 EPS of $20.76**. Its separate ten-year dividend and exit-multiple exercise applies a 7% hurdle and supplies no equivalent discounted owner cash-flow schedule. Its FY2026 operating cash-flow figure is also $8 million above the final filed **$15.817 billion**. The dates, cash-flow definitions and terminal methods prevent a like-for-like rerun of either published value. [MCH Analysis, November 22 run, DCF appendix and input provenance](https://www.mchanalysis.com/research/cost-research-2026.html), [Moschovakis Capital, November 25 report, pp. 4–6 and 8](https://moschovakiscapital.com/wp-content/uploads/2026/11/COST_research.pdf), [Costco FY2026 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)
- **Additional operating prospects.** The retail-media thesis has primary support. Moloco confirms the onsite ad launch, and Costco’s CFO describes retail media as a contributor to e-commerce economics alongside a policy of returning most efficiency gains to members. I added it as a condition affecting A–C through vendor funding, merchandise margin and traffic. A standalone dollar contribution is unverified. JBS also disclosed U.S. beef-packing investigative demands. That supports a possible supplier-price or availability condition within A–C. The filings reviewed did not establish a Costco-specific charge. Neither prospect changes the central cash flows or probabilities. [Moloco, March 19 Costco partnership announcement](https://www.moloco.com/de/blog/costco-chooses-moloco), [Costco December 10 call, Millerchip’s answer to Tarlowe](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript), [JBS SEC filing, contingencies, U.S. federal matters](https://www.sec.gov/Archives/edgar/data/1791942/000121390026034213/R26.htm)

MarketScreener shows FY2027–29 revenue of **$331.252 billion, $355.608 billion and $380.618 billion**, and net income of **$10.132 billion, $11.166 billion and $12.285 billion**. The page was observed after the Q1 actual appeared. Individual estimate timestamps and adjustments are unavailable. I used its annual estimates as anchors, its quarterly estimates for seasonal weights, and Costco’s FY2026 quarterly profile for the FY2029 opening stub. The partial Q2 windows use day weights, with the model’s 1.20 holiday factor for sales. P1 removes Q1 FY2027 actuals and the 19 elapsed Q2 days, then includes Q1 FY2028 and 20 days of its Q2. P2 takes the remaining FY2028 and includes Q1 FY2029 and 15 days of its Q2. EPS is recomputed from net income at **444.138 million** shares. The weighted earnings comparison assigns D the A operating path before D’s assumed P3 failure solely for this diagnostic. [MarketScreener, projected annual and quarterly income statements and financial ratios](https://www.marketscreener.com/quote/stock/COSTCO-WHOLESALE-CORPORAT-4866/finances/), [Costco FY2026 Q1 and Q2 statements](https://www.sec.gov/Archives/edgar/data/909832/000090983225000169/cost-20251123.htm), [Costco FY2026 Q2 Form 10-Q, income statement](https://www.sec.gov/Archives/edgar/data/909832/000090983226000029/cost-20260215.htm), [Consensus calculation](<C:/Users/Dylan/projects/company-reports/COST/COST-20261211T211304Z-1dba/workings/03-refute-consensus.ps1>)

The earnings gap is measured as consensus less A. The basis estimate is the outside series’ implied **interest income and other, net**, derived as pretax income minus EBIT plus interest expense. After periodization, it is **$0.342 billion** before tax in P1 and **$0.701 billion** in P2. Applying each rebased consensus period’s implied tax rate produces the basis line below. The stock-count rebase has **zero** effect on net income. A separate split between cash interest, FX, other items and discrete tax or tariff adjustments is **not computable** from the aggregate series. The margin residual includes any such unidentified effects and differences in financing expense. The P2 gap warrants attention to operating margins and nonoperating income, but the source provides no operating cost or unit evidence that warrants replacing the model’s drivers. Costco’s disclosed **$420–470 million** reduction in remaining FY2027 pretax interest income from the dividend also makes the outside interest-income path sensitive to update timing. [MarketScreener, EBIT, interest, pretax and net income rows](https://www.marketscreener.com/quote/stock/COSTCO-WHOLESALE-CORPORAT-4866/finances/), [Costco FY2026 Form 10-K, Item 7, interest income and other](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco December 10 call, Millerchip’s interest-income guidance](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The interest schedule stacked replacement interest in P1 and reset other fixed coupons before maturity. [Costco FY2026 10-K, Note 4](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Confirmed | +$0.38 |
| F2 | Assumption | The forecast omitted the remaining Q2 tariff-related net price investment management expects to incur. [Costco earnings call, prepared remarks and Horvers Q&A](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript) | Partly confirmed | −$0.14 |
| F3 | Assumption | The challenge to A and B’s terminal return fails because reported throughput and cost evidence support M1 in a material part of the group. [Costco Note 11](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Walmart Sam’s Club U.S. results](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm), [PriceSmart F-4–F-5 and Note 12](https://www.sec.gov/Archives/edgar/data/1041803/000104180326000039/psmt-20260831.htm) | Rejected | $0.00 |
| F4 | Assumption | The proposed scale and fade challenge did not produce a material mismatch with the company’s plans, research sizes or the reconstructed ratio hold. [Costco Item 7](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco Q1 supplemental slides](https://www.sec.gov/Archives/edgar/data/909832/000090983226000181/costex9928-k121026.htm) | Rejected | $0.00 |
| F5 | Outside discrepancy | Independent research from MCH and Moschovakis produces higher values using different dates, reinvestment definitions and terminal methods, with no sourced replacement for a model driver. [MCH DCF appendix](https://www.mchanalysis.com/research/cost-research-2026.html), [Moschovakis report](https://moschovakiscapital.com/wp-content/uploads/2026/11/COST_research.pdf) | Rejected | $0.00 |
| F6 | Outside discrepancy | MarketScreener’s aggregator consensus implies higher P2 margin and other income, and its published series lacks the operating evidence needed to adopt those inputs. [MarketScreener projected statements](https://www.marketscreener.com/quote/stock/COSTCO-WHOLESALE-CORPORAT-4866/finances/) | Rejected | $0.00 |
| F7 | Outside discrepancy | Retail media is an operating prospect omitted from the possibilities table, supported by the issuer call and the technology partner’s primary announcement. [Costco call, Tarlowe Q&A](https://www.benzinga.com/content/64063421/costco-wholesale-q1-2027-earnings-call-transcript), [Moloco announcement](https://www.moloco.com/de/blog/costco-chooses-moloco) | Confirmed | $0.00 |
| F8 | Outside discrepancy | The beef investigation identified by Moschovakis, an independent report, is supported as a supplier condition by JBS’s primary filing. [Moschovakis report, monitoring checklist](https://moschovakiscapital.com/wp-content/uploads/2026/11/COST_research.pdf), [JBS contingencies note](https://www.sec.gov/Archives/edgar/data/1791942/000121390026034213/R26.htm) | Partly confirmed | $0.00 |

## Workings

The work below compares the published value with the independent rebuild on the original inputs. The final corrected values follow in the outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Warehouse Replication | $373.85 | $373.85 |
| B · Partner-Led Expansion | $408.92 | $408.92 |
| C · Club Convergence | $194.85 | $194.85 |
| D · Liquidity Failure | $0.00 | $0.00 |

## Consensus

Revenue and net income in USD billions. EPS in USD per common share.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 · Dec 11, 2027 | Rebased consensus | 337.67 | 10.122 | 22.79 |
| P1 · Dec 11, 2027 | Probability-weighted model | 337.56 | 9.779 | 22.02 |
| P1 · Dec 11, 2027 | A · Warehouse Replication | 337.86 | 9.840 | 22.16 |
| P2 · Dec 11, 2028 | Rebased consensus | 355.83 | 11.326 | 25.50 |
| P2 · Dec 11, 2028 | Probability-weighted model | 362.39 | 10.072 | 22.68 |
| P2 · Dec 11, 2028 | A · Warehouse Replication | 363.23 | 10.160 | 22.88 |

## Gaps

USD billions. Scale uses A’s normalized net margin.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | +0.282012 | +0.256781 | −0.005528 | +0.030759 |
| P2 | +1.165717 | +0.528900 | −0.207149 | +0.843966 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $449.69 | $319.39 | $350.63 | $361.96 |
| B | $495.77 | $346.71 | $379.96 | $391.88 |
| C | $223.30 | $173.29 | $175.15 | $204.03 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Warehouse Replication | 0.64 | $374.10 |
| B | Partner-Led Expansion | 0.20 | $409.17 |
| C | Club Convergence | 0.15 | $195.10 |
| D | Liquidity Failure | 0.01 | $0.00 |

**Weighted fair value is $350.52 per share.** The printed values give $350.523 before rounding. The final JSON parsed and reproduced the same probabilities and fair value. [Checked outcome table](<C:/Users/Dylan/projects/company-reports/COST/COST-20261211T211304Z-1dba/workings/03-refute-checked-outcomes.md>)

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| F1 | A | 0.64 → 0.64 | $373.85 → $374.24 |
| F1 | B | 0.20 → 0.20 | $408.92 → $409.31 |
| F1 | C | 0.15 → 0.15 | $194.85 → $195.24 |
| F2 | A | 0.64 → 0.64 | $374.24 → $374.10 |
| F2 | B | 0.20 → 0.20 | $409.31 → $409.17 |
| F2 | C | 0.15 → 0.15 | $195.24 → $195.10 |

```json
[
  {"name": "Warehouse Replication", "probability": 0.64, "fair_value": 374.10},
  {"name": "Partner-Led Expansion", "probability": 0.20, "fair_value": 409.17},
  {"name": "Club Convergence", "probability": 0.15, "fair_value": 195.10},
  {"name": "Liquidity Failure", "probability": 0.01, "fair_value": 0.00}
]
```