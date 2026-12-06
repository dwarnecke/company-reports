# 04 Refute — Costco Wholesale Corporation (COST)

The independent rebuild reproduced the model’s **$300.26 per-share value** before corrections. Three corrections to reinvestment raise the probability-weighted value to **$301.92 per share**, a **$1.67** increase calculated before rounding. The six outcomes and their probabilities still hold. All external sources were retrieved November 30, 2026.

## Findings and evidence

**R1 — The model counted finance-lease asset growth twice.** Costco reports **$1.413 billion** of finance-lease assets inside other long-term assets. The model grew that entire balance with revenue and separately added new finance-lease assets at **0.04% of revenue**. A finance-lease asset grows through additions and declines through amortization. Scaling the opening stock created an additional investment flow alongside the specified additions. The filed opening asset and debt were already correct. The error was in their forecast treatment. [Costco, FY2026 Form 10-K, Note 5, lease assets and liabilities table, footnote 1, and supplemental cash-flow table](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)

**R2 — Revenue growth generated goodwill without a corresponding acquisition assumption.** Filed goodwill consists of **$953 million U.S., $26 million Canada and $15 million Other International**, totaling **$994 million** inside other long-term assets. Note 1 defines goodwill as the residual of an acquisition and explains that it is subject to impairment review. Scaling it with revenue implied acquisitions absent from all five going-concern forecasts. W6 also applied its generic other-asset recovery rate to the same goodwill balance, even though its recovery method is an asset-by-asset realization. A sale of an operating business could monetize some of the underlying relationships or brand value. The W6 middle case gives the goodwill carrying amount zero separate proceeds. [Costco, FY2026 Form 10-K, Note 1, Goodwill and Acquired Intangible Assets](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Sears Holdings, February 2019 Form 8-K, Item 2.01, distinction between a going-concern sale and individual asset realizations](https://www.sec.gov/Archives/edgar/data/1310067/000119312519041193/d704657d8k.htm)

**R3 — The balance-sheet roll introduced a deferred-tax cash benefit despite the common cash and accrual tax rate.** The model charged **26%** for both cash and accrual tax. It also grew the **$635 million** long-term deferred tax asset and **$1.066 billion** long-term deferred tax liability with revenue. The net increase in the liability then reduced modeled reinvestment and raised owner cash flow. That formula implements a second tax-timing assumption without a separately forecast book-to-cash tax schedule. Keeping both balances in operating capital at their opening amounts preserves the stated normalized tax assumption. [Costco, FY2026 Form 10-K, Note 8, deferred tax balances and location in the balance sheet](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)

### Claims that held up

- **Rate and publication cutoff.** Treasury’s November 30 10-year par yield is **4.93%**. Damodaran’s November 1 trailing adjusted-payout premium is **4.41%**, also visible as the previous-month figure on the December update. The December 1 premium is dated after the valuation date. The rate adds exactly to **9.34%**. The issuer’s filings, releases and event calendar showed no subsequent Costco result by the audit cutoff that could replace October as the latest published trading update. The calendar still listed November sales for December 2 and fiscal Q1 earnings for December 10. [U.S. Treasury, November 2026 daily par curve, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, NYU Stern, Equity Risk Premiums, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), [Costco, SEC Filings](https://investor.costco.com/financials/sec-filings/default.aspx), [Costco, Events and Presentations, December schedule](https://investor.costco.com/events-and-presentations/default.aspx)
- **Outcome definitions and probabilities.** W2 requires repeated international clusters to carry their own economics after local sourcing, warehouse and depot costs. A few extra openings fit W1. W3 requires incremental supplier-funded profit. Ad-supported merchandise growth alone fits W1 or W2, consistent with Costco’s public emphasis on selling merchandise through Velocity. W4 captures trips, renewals and upgrades lost to a more convenient competitor while Costco’s delivered-cost advantage survives. W5 requires sustained cost parity across core baskets. Walmart’s live bundle confirms the W4 mechanism, and Sam’s Club’s reported price investment and fulfillment pressure leave durable W5 cost parity unproven. W6 remains a separate default trigger. These distinctions and weigh’s ordering address overlap without changing the odds. International cohort returns, ad profitability and competitive adoption remain uncertainties inside their respective outcomes. The six probabilities sum to **1.00**. [Costco, FY2026 Form 10-K, Items 1A, 5 and 7 and Note 11](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco Retail Media, *Meet Costco Velocity*, platform objectives](https://www.linkedin.com/pulse/transparency-trust-turnover-meet-costco-velocity-9ezfc), [Walmart, October 20 membership-bundle launch, terms and benefits](https://corporate.walmart.com/news/2026/10/meet-your-120-life-hack), [Walmart, October 2026 Form 10-Q, Sam’s Club U.S. gross profit discussion](https://www.sec.gov/Archives/edgar/data/104169/000010416926000174/wmt-20261031.htm)
- **Moat and terminal return.** The strongest barrier remains the combination of direct purchasing, limited assortments, high volume per item, cross-docking and supplier-funded inventory. It operates across enough of the business to support a return premium in W1–W4. Site advantages and Kirkland differentiation are more local or product-specific. Kirkland’s trademarks can be renewed while in use, but rival private labels constrain their economic protection. Membership renews annually and faces a live competitive offer, so W4 can lose meaningful captivity while retaining procurement scale. W2’s premium depends on replicating the same scale mechanism in new clusters. W3 carries the club return and earns no separate return premium for media. In W5, surviving local and product advantages are too narrow to support a system-wide premium, so `R = r`. I reproduced PriceSmart’s **12.35%** after-tax book return and Costco’s FY2026 **21.36%** including cash, or **39.44%** excluding all cash and investments, using the research definition. Walmart’s **15.4%** is a broader pretax ROI measure and provides a secondary check. The modeled **13.0%, 13.5%, 13.0% and 11.0%** new-capital returns in W1–W4 are judgments within that evidence. None of the moat tests changes an operating margin. [Costco, FY2026 Form 10-K, Items 1–2 and 7, balance sheet, and Notes 4–5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [PriceSmart, FY2026 Form 10-K, balance sheets, income statement and finance leases](https://www.sec.gov/Archives/edgar/data/1041803/000104180326000039/psmt-20260831.htm), [Walmart, November 19 Form 8-K Exhibit 99.1, trailing ROI reconciliation](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000168/earningsreleasefy27q3.htm)
- **P1 and the equity bridge.** The rebuild starts from the reported **$54.520 billion** of nine-week sales and uses the prior autumn’s actual seasonality. It reproduces estimated FY2027 revenue of **$330.712 billion**, less **$82.866 billion** through the valuation date, plus the applicable FY2028 opening stub. The resulting P1 revenue range is **$336.89–$338.45 billion**, with margins of **3.75%–3.82%**. That sits between the prior autumn quarter’s **3.66%** and the latest Q4’s **3.97%** reported margin. The latest Q4 includes a tariff benefit and a different seasonal mix. The nine-week **7.5%** fuel- and FX-adjusted comp also supports a step down from the **12.8%** reported net-sales increase. P1 cash capex of **$7.679 billion** comprises the remaining **$5.552 billion** of FY2027’s filed **$7.500 billion** plan and a **$2.127 billion** opening FY2028 estimate. The independent cash bridge yields **$6.793 billion** after the known distributions and estimated stub trading, and **$3.293 billion** after operating and foreign-access reserves. The special dividend went ex November 24 and is deducted once. November trading cash, the minimum balance and foreign cash access remain estimates shared across the going-concern paths. [Costco, October Sales Results, reported net sales and adjusted comps](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Reports-October-Sales-Results/default.aspx), [Costco, FY2026 Q1 Form 10-Q, income and cash-flow statements](https://www.sec.gov/Archives/edgar/data/909832/000090983225000169/cost-20251123.htm), [Costco, FY2026 Q4 release, income statement and tariff adjustment](https://www.sec.gov/Archives/edgar/data/909832/000090983226000084/costex9918-k92426.htm), [Costco, FY2026 Form 10-K, Item 7, Capex and Liquidity, and Note 8](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [OCC, memo 60200, p. 1](https://infomemo.theocc.com/infomemos?number=60200)
- **Borrowing, SBC and the fade.** I reproduced `L = $7.575 billion / $28.419 billion = 26.65470284%`. After correction, the largest annual net borrowing is **$1.75 billion**, peak gross debt/EBITDA is **1.03×**, and owner cash flow remains positive in every going-concern year. This supports retaining the borrowing convention. The current facilities’ tenors and country restrictions limit what they establish about actual future access. SBC stays deducted from net income and no shares are issued in the model. Note 5 reports **$64 million** of finance-lease interest in aggregate across interest expense and merchandise costs. The filing provides no dollar split, so an exact further reclassification cannot be supported. The original four sensitivities reproduce. I also verified that the pre-fade test holds the four P5 ratios in P6–P10, with terminal investment again set by `g/R`. Extending the held capex indefinitely would instead imply terminal returns of **4.91%–8.42%**, in conflict with the prescribed terminal assumptions. The corrected P10 growth rates are within **0.47 percentage points** of `g`. [Costco, FY2026 Form 10-K, Item 7, Bank Credit Facilities, and Notes 4–5 and 7](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)

## Corrections and verification

The independent script first rebuilt the baseline, fiscal stubs, geographic revenues, costs, interest, owner cash flow and terminal values from filed inputs and the stated driver curves. It then compared **1,000 annual income, cash-flow and balance-sheet cells** with the original schedules. All matched before applying the corrections. The separate known discount calculation, all four original sensitivities, segment totals and balance-sheet checks passed. The corrected script is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/COST/COST-20261201T022936Z-5649/workings/04-refute-recompute.ps1).

The common filed TTM baseline is FY2026. I reconstructed **$303.154 billion** in revenue from merchandise sales and fees, **$11.685 billion** EBIT from revenue less merchandise costs and SG&A, and **$9.226 billion** net income from EBIT, other income, interest and tax. The checks also reproduced **$2.674 billion** D&A, **$6.435 billion** cash capex, **$0.924 billion** SBC and **$15.817 billion** CFO. The three disclosed operating asset and liability movements add to a **$2.320 billion cash source**. That historical working-capital contribution is distinct from the forecast net investment. [Costco, FY2026 Form 10-K, consolidated income statement p. 37 and cash-flow statement p. 41](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm)

I applied the three findings in order:

1. **R1.** Removed the existing finance-lease asset from the revenue-scaled balance. Its separate roll adds new lease assets once and allocates amortization using the filed **$106 million** relative to **$2.674 billion** of total D&A. Total D&A, opening capital and financing debt are preserved.
2. **R2.** Kept going-concern goodwill at its opening carrying amount and removed its modeled standalone W6 proceeds. W6 proceeds are now **$44.089 billion** against **$48.120 billion** of claims and costs. At the other recovery assumptions, positive common recovery requires **68.31%** of book PP&E. There is no Costco-specific liquidation appraisal to justify replacing the middle-case haircut. Recovery to common remains zero after flooring.
3. **R3.** Kept the identified long-term deferred tax assets and liabilities at their filed amounts within operating capital. The model continues to use a common **26%** tax assumption. It receives no incremental deferred-tax cash benefit through reinvestment.

Each change flows through operating assets and liabilities, net investment, borrowing and interest on opening debt. EBIT, revenue, the discount rate, the debt-share policy, the opening excess-assets estimate and the diluted share count are preserved. The terminal capex ratio was re-solved to reproduce `(g / R) × NOPAT` while reflecting the corrected working-capital and other-investment flows. Every corrected annual balance sheet balances. The following diagnostic amounts are in USD billions except percentages.

| ID | P1 revenue | P1 owner CF | P10 owner CF | P1–P10 EBIT margin on added revenue | P10 cash capex / revenue | P11 NOPAT | `g / R` | P11 net investment | P11 owner CF | PV of annual CF | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 338.27 | 6.55 | 11.92 | 3.61% | 1.774% | 15.91 | 25.00% | 3.98 | 12.27 | 54.76 | 82.46 |
| W2 | 338.45 | 6.09 | 12.73 | 3.96% | 1.925% | 17.09 | 25.93% | 4.43 | 12.97 | 48.98 | 90.94 |
| W3 | 338.30 | 6.55 | 12.35 | 3.91% | 1.814% | 16.47 | 25.00% | 4.12 | 12.71 | 56.25 | 85.45 |
| W4 | 336.94 | 6.27 | 9.00 | 2.24% | 1.670% | 12.22 | 25.00% | 3.05 | 9.26 | 44.52 | 57.52 |
| W5 | 336.89 | 6.07 | 7.35 | 1.05% | 1.658% | 10.74 | 26.77% | 2.87 | 7.74 | 35.96 | 46.36 |

The added-revenue test captures the downside mechanisms. W4 retains procurement economics but loses fee and operating leverage. W5 earns about one cent of added EBIT per incremental sales dollar over P1–P10, even though the established business still earns a positive margin. W2 gives up more cash during rollout and has the largest pre-fade penalty. W3 earns a small incremental contribution from the existing warehouse estate. The corrected capex ratios and terminal cash flows retain these differences.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The forecast scaled the opening finance-lease asset and counted specified finance-lease additions separately. [Costco FY2026 10-K, Note 5](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Confirmed, applied | +$1.19 |
| R2 | Assumption | The forecast assumed goodwill grows organically and recovers separately in W6’s asset realization. [Costco FY2026 10-K, Note 1, Goodwill](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Confirmed, applied | +$0.84 |
| R3 | Calculation error | Scaling the disclosed deferred tax balances created a cash-tax benefit in addition to the normalized tax schedule. [Costco FY2026 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Confirmed, applied | −$0.36 |
| R4 | Assumption | A later premium or operating release supersedes the inputs available at the November 30 valuation date. [Damodaran, monthly ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), [Costco, December events](https://investor.costco.com/events-and-presentations/default.aspx) | Rejected | — |
| R5 | Assumption | The international, media, membership and cost paths overlap enough to invalidate the outcome set or its weights. [Costco FY2026 10-K, Items 5 and 7](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco, Velocity launch rationale](https://www.linkedin.com/pulse/transparency-trust-turnover-meet-costco-velocity-9ezfc), [Walmart, October 20 bundle terms](https://corporate.walmart.com/news/2026/10/meet-your-120-life-hack) | Rejected | — |
| R6 | Assumption | The forecast lacks a sufficiently broad durable barrier or a usable benchmark for `R` above `r` in W1–W4. [Costco FY2026 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [PriceSmart FY2026 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1041803/000104180326000039/psmt-20260831.htm) | Rejected | — |
| R7 | Assumption | P1 revenue, costs or spending conflict with the latest disclosed run rate or capital plan. [Costco, October sales](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Reports-October-Sales-Results/default.aspx), [Costco FY2026 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Rejected | — |
| R8 | Assumption | The cash bridge or the going-concern borrowing amounts require a further adjustment based on disclosed liquidity and distributions. [Costco FY2026 10-K, Liquidity and Note 4](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm), [Costco November 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/909832/000090983226000134/costex9918-k111026.htm) | Rejected | — |
| R9 | Assumption | Filed lease disclosures support a further quantified reclassification of finance-lease interest from merchandise costs. [Costco FY2026 10-K, Note 5, lease-expense footnote 2](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm) | Rejected | — |

## Workings

Recomputation here uses the original inputs and formulas before applying R1–R3. Values are USD per share.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 — Warehouse Compounding | $314.51 | $314.51 |
| W2 — International Replication | $320.42 | $320.42 |
| W3 — Retail Media | $324.55 | $324.55 |
| W4 — Membership Erosion | $235.80 | $235.80 |
| W5 — Cost Parity | $191.44 | $191.44 |
| W6 — Financial Distress | $0.00 | $0.00 |
| **Weighted** | **$300.26** | **$300.26** |

## Sensitivities

Corrected USD per share, floored at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $380.27 | $270.40 | $293.68 | $313.84 |
| W2 | $394.14 | $271.78 | $295.54 | $300.07 |
| W3 | $392.65 | $278.80 | $302.98 | $326.36 |
| W4 | $279.78 | $205.65 | $219.74 | $236.88 |
| W5 | $221.74 | $170.07 | $175.72 | $191.72 |
| W6 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Warehouse Compounding | 0.60 | $316.23 |
| W2 | International Replication | 0.20 | $322.30 |
| W3 | Retail Media | 0.05 | $326.29 |
| W4 | Membership Erosion | 0.10 | $237.04 |
| W5 | Cost Parity | 0.04 | $192.67 |
| W6 | Financial Distress | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$301.92** |

## Change log

Changes are sequential. The W6 row also shows the unfloored effect of removing standalone goodwill proceeds.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | W1 | 0.60 → 0.60 | $314.51 → $315.74 |
| R1 | W2 | 0.20 → 0.20 | $320.42 → $321.76 |
| R1 | W3 | 0.05 → 0.05 | $324.55 → $325.80 |
| R1 | W4 | 0.10 → 0.10 | $235.80 → $236.69 |
| R1 | W5 | 0.04 → 0.04 | $191.44 → $192.32 |
| R2 | W1 | 0.60 → 0.60 | $315.74 → $316.61 |
| R2 | W2 | 0.20 → 0.20 | $321.76 → $322.70 |
| R2 | W3 | 0.05 → 0.05 | $325.80 → $326.67 |
| R2 | W4 | 0.10 → 0.10 | $236.69 → $237.31 |
| R2 | W5 | 0.04 → 0.04 | $192.32 → $192.94 |
| R2 | W6 | 0.01 → 0.01 | $0.00 → $0.00, unfloored −$5.49 → −$5.80 |
| R3 | W1 | 0.60 → 0.60 | $316.61 → $316.23 |
| R3 | W2 | 0.20 → 0.20 | $322.70 → $322.30 |
| R3 | W3 | 0.05 → 0.05 | $326.67 → $326.29 |
| R3 | W4 | 0.10 → 0.10 | $237.31 → $237.04 |
| R3 | W5 | 0.04 → 0.04 | $192.94 → $192.67 |