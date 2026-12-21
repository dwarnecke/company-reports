# Shift4 Payments (NYSE: FOUR) | Refutation as of December 19, 2026

**Revised probability-weighted fair value is $91.79 per diluted Class A share, down $7.52 from $99.31.** The independent rebuild reproduced all six original values to the cent. One correction changes the valuation. The terminal model used opening debt to calculate the first year’s interest, then grew the entire owner cash flow at the revenue growth rate. Following the same borrowing policy through subsequent years produces higher interest expense in every base going concern. The explicit forecasts, outcome definitions and probabilities are unchanged.

## Findings and working

I rebuilt revenue, operating costs, depreciation, tax, working capital and debt from the prior model’s raw inputs without loading its forecast or valuation functions. The rebuild confirmed the **9.60%** discount rate and **89.122 million** diluted Class A equivalents. Period-5 revenues were 10.1%–17.7% above their research anchors and period-10 revenues were 2.5%–10.6% above. All were within the 25% test. The first-period bridge used $634 million of Q4 revenue less network fees, within Shift4’s $625–640 million guidance, and projected $270–290 billion in first-period reported volume against FY2026 guidance of $240–250 billion. The step-up is an underwriting assumption about conversion and the closed acquisition perimeter. [U.S. Treasury December 18 par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve), [Damodaran December 1 adjusted-payout U.S. premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), [Shift4 Q3 10-Q, cover, equity notes and KPIs](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), [Shift4 Q3 shareholder letter, FY2026 and Q4 outlook](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm).

**F1 | Terminal interest.** Let \(D_0\) be debt entering period 11, \(B\) period-11 net borrowing, \(i\) the refinancing rate and \(t\) the cash tax rate. When borrowing grows at \(g\), interest follows the accumulated debt. The stock of debt grows at \(g\) from the first terminal year only if \(B=gD_0\). In A, period-11 borrowing is $387.71 million against $5,664.79 million of opening debt. The steady-growth debt scale implied by that borrowing is $11,077.50 million. That scale is a coefficient in the debt roll. The first-year debt balance does not jump.

I retained the original first-year owner cash flow \(C_1\), the borrowing formula \(B=L\times\text{net investment}\), and the cost of debt. The growing and level components can each be discounted with the appropriate perpetuity:

\[
K=(1-t)i(B/g-D_0),\qquad
TV_{10}=\frac{C_1-K}{r-g}+\frac{K}{r}.
\]

The formula matched a separate **500-period** debt and interest roll in each tested case. The original one-leg Gordon calculation remains visible in the rebuild. The correction addresses the interaction between growing borrowing and interest on accumulated debt. It leaves the prescribed \(L\), \(R\), \(g\), and discount rate intact. [Independent rebuild and terminal roll](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261220T014837Z-ebbe/workings/03-refute-rebuild.ps1).

### Changed terminal schedules

USD millions. Period 11 ends December 19, 2037. The original explicit-period schedules and F recovery schedule carry forward.

| ID | Opening debt | P11 net investment | P11 net borrowing | P11 owner cash flow | Growing component | Level component | Terminal value | PV of terminal value | PV of periods 1–10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 5,664.79 | 444.41 | 387.71 | 866.96 | 594.59 | 272.37 | 12,584.56 | 5,031.90 | 3,176.83 |
| B | 8,202.39 | 835.95 | 729.30 | 1,793.60 | 1,213.92 | 579.68 | 25,938.66 | 10,371.51 | 5,596.16 |
| C | 4,445.29 | 232.44 | 202.78 | 358.16 | 285.32 | 72.85 | 5,436.16 | 2,173.64 | 1,367.27 |
| D | 4,942.01 | 362.95 | 316.64 | 685.81 | 470.14 | 215.67 | 9,953.83 | 3,980.01 | 2,485.18 |
| E | 5,278.37 | 309.99 | 270.44 | 515.86 | 383.59 | 132.27 | 7,666.14 | 3,065.29 | 2,080.84 |

**Moats and funding.** Adyen’s Toast expansion reinforces the case for M1 expiring at refresh. The evidence supports switching costs for a live installation while leaving current renewal prices and retention by cohort unverified. Global Blue’s merchant retention supports M2 in tax refunds. Japan’s new workflow allows Global Blue and multiple competing providers to participate, reinforcing the outcome-dependent classification. Neither supports a consolidated return on new capital above **9.60%**, especially against Shift4’s historical acquisition-inclusive returns of roughly **4%–8%**. This test leaves room for the margins earned in B. The **87.2421%** borrowing convention follows the requested balance-sheet rule, while the actual credit agreement establishes conditional availability and a springing secured-leverage test. It provides no commitment to fund that share of reinvestment indefinitely. [Adyen–Toast U.S. partnership](https://www.adyen.com/press-and-media/adyen-expands-global-toast-partnership-into-us), [Global Blue FY2024 20-F, Item 4, TFS retention](https://www.sec.gov/Archives/edgar/data/1799983/000162828024026754/gb-20240331.htm), [Japanese Tax-Free Shop Association, refund-provider roster](https://www.zenmenkyo.jp/download/henkinjigyousha2603.pdf#page=1), [Shift4 credit agreement, definitions and §6.15](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000040/form8-k7826ex101.htm).

**Cut-off and cash-tax checks.** I found no verified post-cut-off issuer development that changes the December 19 facts. Paramount was already live on Canada’s Real-Time Rail before Shift4 closed the purchase. The latest filed common count remains October’s. The filed September preferred count of 10.253 million reconciles to the larger issuance count after the disclosed 170,000 repurchases. The December cash and buyback bridge remains estimated. Section 163(j) remains a tax uncertainty. The IRS rule applies to taxable adjusted income and interest, and the consolidated filings do not provide enough borrower-level detail to calculate an additional cash tax reliably. [Shift4 issuer filings index](https://investors.shift4.com/sec-filings), [Shift4 Q3 10-Q, cover, equity note and tax note](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), [Paramount November 9 launch](https://www.paramountcommerce.com/resources/blog/paramount-commerce-among-first-to-go-live-on-canadas-real-time-rail), [IRS §163(j) FAQs, limitation and adjusted taxable income](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense).

### Outside views

I recorded the independent findings before reading these valuations. Outside prices and estimates served as diagnostics only.

- **Higher case, Emeth Value Capital.** Its H1 2026 investor letter valued common at **$127.37**, using 2026–30 forecasts, an **8%** required equity return, **9×** terminal adjusted EBITDA and **78.47 million** projected ending diluted shares. Its cash-flow forecast deducts cash interest, cash taxes, equipment maintenance and capitalized software. Translating only its stated 2030 exit equity to this run’s date, 9.60% rate and 89.122 million shares gives **$105.43**. That comparison leaves its exit multiple and operating assumptions intact. Shift4’s filings substantiate the acquired gateway base and $383 million of gross deployed lease equipment. They provide no public audit of Emeth’s restaurant-level returns or pipeline conversion economics. The later November outlook of $1.11–1.13 billion adjusted EBITDA was also below Emeth’s $1.148 billion 2026 forecast. The conversion mechanism belongs in A and B, with no verified reason to increase their weights. [Emeth H1 2026 letter, pp. 27–29, operating and valuation table](https://www.emethvaluecapital.com/_files/ugd/b2ee4c_1316a576226d400f8b2892ead53fa664.pdf), [Shift4 Q3 10-Q, Note 10 Equipment for Lease](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), [Shift4 Q3 shareholder letter, guidance](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm).
- **Lower case, MCH Analysis.** Its December 14 publication uses a November 4 model and reports a **$22.07** five-year company DCF and a separate **$51.10** scenario blend. The DCF uses **9% WACC**, an **8×** terminal multiple, **96 million** starting diluted shares and modeled SBC dilution. Changing only the share denominator gives **$23.77**. Its forecast reaches about $7 billion of revenue in year 5, near our C case and below A. Its take-rate and disintermediation arguments are credible mechanisms. Adyen–Toast and direct bank rails corroborate their existence, while Shift4’s latest reported payments fees and processed volume were still growing. Multiple-based downside anchors that share inputs offer limited independent evidence for a lower probability-weighted operating path. [MCH December 14 research, valuation methods and inputs](https://www.mchanalysis.com/research/four-research-2026.html), [Shift4 Q3 shareholder letter, payments revenue and volume](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), [Adyen–Toast expansion](https://www.adyen.com/press-and-media/adyen-expands-global-toast-partnership-into-us).
- **Cash-quality bear, Blue Orca.** Its April 2023 short report used FY2022 cash and leverage economics and did not provide a comparable forward equity DCF with a common discount rate and horizon. The FY2022 filing confirms the sponsor returned a deposit in December and Shift4 redeposited $33 million in January. That timing matters to the old cash-flow comparison. The 2026 model already excludes merchant settlement balances from distributable cash. The securities complaint was dismissed with prejudice. Separately, the SEC’s January 2025 order recorded a **$750,000** civil penalty for related-person disclosure violations, resolved without admission or denial. Research omitted that order. It belongs in the governance record, with no new forward cash deduction established by the order. [Blue Orca original short report, sponsor cash and leverage](https://www.blueorcacapital.com/wp-content/uploads/2024/12/Blue-Orca-Short-Shift4-Payments-Inc-NYSE-FOUR-5.pdf), [Shift4 FY2022 10-K, sponsor settlement account note](https://www.sec.gov/Archives/edgar/data/1794669/000179466923000006/four-20221231.htm), [E.D. Pa. dismissal order, January 22, 2025](https://www.govinfo.gov/content/pkg/USCOURTS-paed-5_23-cv-03206/pdf/USCOURTS-paed-5_23-cv-03206-5.pdf), [SEC administrative order 34-102146](https://www.sec.gov/files/litigation/admin/2025/34-102146.pdf).

## Futures

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding |
|---|---|---|---|
| Merchants retain software and reauction processing, making subsidies uneconomic. | An installed workflow protects payment attachment. | [Adyen–Toast U.S. partnership, scope](https://www.adyen.com/press-and-media/adyen-expands-global-toast-partnership-into-us) | C |
| Retailers bypass intermediaries and the refund-to-payments channel contracts. | Intermediation keeps earning a commission. | [Japan NTA refund method](https://www.nta.go.jp/publication/pamph/shohi/menzei/201805/pdf/caution_en.pdf), [Japanese refund-provider roster](https://www.zenmenkyo.jp/download/henkinjigyousha2603.pdf#page=1) | D |
| Bank rails grow, with merchants capturing most of the savings. | Routing volume retains card-like economics. | [Payments Canada Q4 launch update](https://www.payments.ca/canadas-real-time-rail-quarterly-update-jude-pinto-2026-q4), [Paramount launch](https://www.paramountcommerce.com/resources/blog/paramount-commerce-among-first-to-go-live-on-canadas-real-time-rail) | E |
| Travel and settlement stress coincide with closed refinancing markets. | Credit and merchant liquidity remain available together. | [Shift4 Q3 10-Q, debt and liquidity](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm) | F |
| Debt accumulated to fund growth absorbs more terminal cash than the first coupon suggests. | Interest grows at the same rate as operating earnings from year 11. | [Independent debt and interest roll](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261220T014837Z-ebbe/workings/03-refute-rebuild.ps1) | F1 |
| Luxury and hotel chains deploy the bundle across entire estates. | International conversion remains selective. | [Shift4 Q3 letter, Shift4 One rollout and merchant wins](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm) | B |
| Gateway conversions accelerate without a broad international mandate. | Existing merchant cohorts convert only gradually. | [Shift4 FY2025 10-K, Item 7, gateway conversion](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm) | A’s upside tail, F12 |
| Cheaper rails and outsourced refund compliance expand merchant economics. | New settlement and refund standards primarily compress fees. | [Paramount launch capabilities](https://www.paramountcommerce.com/resources/blog/paramount-commerce-among-first-to-go-live-on-canadas-real-time-rail), [Japan NTA refund method](https://www.nta.go.jp/publication/pamph/shohi/menzei/201805/pdf/caution_en.pdf) | Upside conditions in A/B, F4–F5 |
| Management stops low-return deals and pays down debt sooner. | Existing growth and financing policy persist. | [Shift4 Q3 10-Q, financing and capital uses](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm) | A/B financing tail, F6 |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | A one-leg perpetuity undercharges interest given the modeled debt roll. The two-leg result matched 500 years of annual cash flows. [PowerShell rebuild](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261220T014837Z-ebbe/workings/03-refute-rebuild.ps1) | Confirmed | **−$7.52** |
| F2 | Assumption | Reported volume includes some third-party routing and alternative payments. Use that description for the blended denominator. [Shift4 Q3 10-Q, Volume KPI](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm) | Confirmed, reporting | +$0.00 |
| F3 | Assumption | Toast–Adyen validates C’s cause without supplying a Shift4 churn rate or contradicting the 15% rationale. [Adyen partnership release](https://www.adyen.com/press-and-media/adyen-expands-global-toast-partnership-into-us) | Rejected as a weight change | — |
| F4 | Assumption | The Japanese transition is real and multiple vendors can serve it. Direction and magnitude of Global Blue’s fee change remain open. [Japan NTA notice](https://www.nta.go.jp/publication/pamph/shohi/menzei/201805/pdf/caution_en.pdf), [Provider roster](https://www.zenmenkyo.jp/download/henkinjigyousha2603.pdf#page=1) | Partly confirmed | — |
| F5 | Assumption | Paramount was live on RTR before closing, with no verified evidence of material U.S. replication or Shift4’s retained fees at scale. [Payments Canada launch update](https://www.payments.ca/canadas-real-time-rail-quarterly-update-jude-pinto-2026-q4), [Paramount launch](https://www.paramountcommerce.com/resources/blog/paramount-commerce-among-first-to-go-live-on-canadas-real-time-rail) | Partly confirmed | — |
| F6 | Assumption | The credit agreement confirms the contingent leverage test and leaves future funding uncertain. It does not supply a replacement for the required \(L\) convention. [Credit agreement, §6.15 and definitions](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000040/form8-k7826ex101.htm) | Partly confirmed | — |
| F7 | Assumption | The U.S. interest deduction is limited, but public consolidated data do not establish usable deductions by tax entity. [IRS FAQs](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense), [Shift4 FY2025 10-K, income taxes](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm) | Partly confirmed | — |
| F8 | Assumption | M1’s installed protection and M2’s refund retention leave the group without a qualifying post-horizon moat for \(R>r\). [Shift4 FY2025 10-K, Risk Factors](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), [Global Blue FY2024 20-F, retention](https://www.sec.gov/Archives/edgar/data/1799983/000162828024026754/gb-20240331.htm) | Rejected as an \(R\) change | — |
| F9 | Assumption | Period 1 reconciles to guidance and the run rate on the stated growth assumptions. December cash movements remain estimates. [Shift4 Q3 8-K, outlook](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), [Issuer SEC filings](https://investors.shift4.com/sec-filings) | Partly confirmed | — |
| F10 | Calculation error | The rebuild matched the original values, sizes and share bridge apart from F1’s terminal policy interaction. The filed preferred balance controls over the issuer’s larger web-display count. [Shift4 Q3 10-Q, balance sheet and preferred repurchases](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm) | Rejected | — |
| F11 | Outside discrepancy | Blue Orca’s interested report found a real historical sponsor-cash timing issue. The separate, primary SEC order verifies a $750,000 disclosure settlement to add to Research. Neither establishes a new forward charge. [Blue Orca report](https://www.blueorcacapital.com/wp-content/uploads/2024/12/Blue-Orca-Short-Shift4-Payments-Inc-NYSE-FOUR-5.pdf), [SEC order](https://www.sec.gov/files/litigation/admin/2025/34-102146.pdf) | Partly confirmed, reporting | +$0.00 |
| F12 | Outside discrepancy | Emeth’s original investor letter gives a transparent upside scenario. Its unpublished cohort economics and different exit, discount rate and share assumptions do not support replacing A or B. [Emeth H1 2026 letter, pp. 27–29](https://www.emethvaluecapital.com/_files/ugd/b2ee4c_1316a576226d400f8b2892ead53fa664.pdf) | Partly confirmed | — |
| F13 | Outside discrepancy | MCH provides a useful downside argument with limited numerical comparability. Its older cash-flow forecast and 8× exit feed several valuation methods. C and E already reflect spread pressure. [MCH December 14 research, valuation and inputs](https://www.mchanalysis.com/research/four-research-2026.html) | Rejected as a valuation or weight input | — |

## Workings

| Outcome | Modeled value | Independent recomputed value after F1 |
|---|---:|---:|
| A | $96.58 | $89.27 |
| B | $191.88 | $176.33 |
| C | $38.85 | $36.90 |
| D | $75.49 | $69.71 |
| E | $58.46 | $54.91 |
| F | $0.00 | $0.00 |

## Consensus

I used the published fiscal-year sales and common earnings series and rebased it by adding \(12/92\) of the preceding Q4 and removing \(12/92\) of the ending Q4. FY2028 Q4 is the residual of the annual forecast after Q1–Q3. All EPS figures divide common net income by **89.122044 million** shares. The weighted operating diagnostic gives F the same pre-stress activity as A in periods 1 and 2. The period-6 recovery calculation is unaffected. [MarketScreener, Forecast Income Statement, full-year and quarterly sales and net income](https://www.marketscreener.com/quote/stock/SHIFT4-PAYMENTS-INC-107863247/finances/), [December 18 S&P Global Market Intelligence earnings comparison via Simply Wall St](https://simplywall.st/stocks/us/diversified-financials/nyse-four/shift4-payments/future), [PowerShell consensus rebasing](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261220T014837Z-ebbe/workings/03-refute-consensus.ps1).

| Period | Series | Revenue ($m) | Common net income ($m) | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus rebased | 5,467.00 | 161.33 | $1.81 |
| 1 | Weighted operating model | 5,740.72 | 148.51 | $1.67 |
| 1 | A, Selective Conversion | 5,731.39 | 156.88 | $1.76 |
| 2 | Consensus rebased | 6,008.48 | 203.43 | $2.28 |
| 2 | Weighted operating model | 6,602.79 | 288.82 | $3.24 |
| 2 | A, Selective Conversion | 6,576.52 | 302.35 | $3.39 |

The most likely outcome is close to consensus common income in period 1 despite higher revenue. Its cost base still carries integration, interest and preferred dividends. The material gap opens in period 2, when the model assumes faster processed-volume growth and the incremental fees earn higher operating margins as shared costs absorb that volume. Consensus does not expose enough jurisdictional and security-level detail to attribute the entire residual gap. The rebased comparisons were excluded from outcome selection, probability setting and valuation.

## Sensitivities

USD per share. The rate tests recompute the corrected terminal debt roll at 8.60% and 10.60%. The no-new-borrowing test refinances existing principal with zero net borrowing. The peak tests use the original peak periods for A–E, respectively **6, 8, 8, 7 and 8**.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $104.62 | $77.02 | $73.78 | $97.13 |
| B | $208.53 | $151.06 | $137.76 | $192.98 |
| C | $43.30 | $31.70 | $32.12 | $40.86 |
| D | $81.64 | $60.13 | $59.55 | $73.85 |
| E | $64.04 | $47.50 | $45.42 | $61.28 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.45 → 0.45 | $96.58 → $89.27 |
| F1 | B | 0.20 → 0.20 | $191.88 → $176.33 |
| F1 | C | 0.15 → 0.15 | $38.85 → $36.90 |
| F1 | D | 0.10 → 0.10 | $75.49 → $69.71 |
| F1 | E | 0.07 → 0.07 | $58.46 → $54.91 |

PowerShell verified the terminal schedules, change log, printed values and JSON. The printed probabilities sum to **1.00** and the printed values weight to **$91.7872** before rounding. [Verification script](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261220T014837Z-ebbe/workings/03-refute-check.ps1) · [Saved tables](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261220T014837Z-ebbe/workings/03-refute-tables.md)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Selective Conversion | 0.45 | $89.27 |
| B | Global Merchants | 0.20 | $176.33 |
| C | Open Checkout | 0.15 | $36.90 |
| D | Direct Refunds | 0.10 | $69.71 |
| E | Cheap Rails | 0.07 | $54.91 |
| F | Creditor Restructuring | 0.03 | $0.00 |

**Weighted fair value: $91.79 per share.**

```json
[
  {"name": "Selective Conversion", "probability": 0.45, "fair_value": 89.27},
  {"name": "Global Merchants", "probability": 0.20, "fair_value": 176.33},
  {"name": "Open Checkout", "probability": 0.15, "fair_value": 36.90},
  {"name": "Direct Refunds", "probability": 0.10, "fair_value": 69.71},
  {"name": "Cheap Rails", "probability": 0.07, "fair_value": 54.91},
  {"name": "Creditor Restructuring", "probability": 0.03, "fair_value": 0.00}
]
```