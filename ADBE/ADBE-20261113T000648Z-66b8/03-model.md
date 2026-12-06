Constants — `r = 0.0951 = 0.0510` U.S. Treasury nominal 10-year par yield dated Nov. 12, 2026 + `0.0441` Damodaran monthly implied U.S. ERP dated Nov. 1, 2026; valuation date Nov. 12, 2026; diluted shares 389.7 million; excess assets $3,299 million; `L = $6,363 debt / $14,828 invested capital = 0.4291205827`; schedules are USD millions except per-share amounts.

# Adobe Inc. (ADBE) — Model stage

The calculation script is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261113T000648Z-66b8/workings/03-model-dcf.ps1). It passed the decimal arithmetic, balance-sheet reconciliation, and probability-sum tests.

No market quote, reverse DCF, analyst estimate, consensus forecast, rating, or price target entered the model.

## Material correction to the weigh-stage economics

All four outcomes and probabilities remain unchanged. However, the detailed schedules produce lower long-run owner-cash margins than some weigh-stage ranges.

The earlier ranges did not fully reconcile:

- Net borrowing to the mandated `L × net investment` rule.
- Debt repayment when D&A exceeds current investment.
- The technology, acquired-intangible and tuck-in reinvestment needed to sustain terminal growth.
- AI hosting, inference and R&D costs already expensed in net income.

| ID | Weigh-stage owner-cash range | Model path, periods 1–10 | Terminal owner-cash margin |
|---|---:|---:|---:|
| W1 | 32%–35% | 29.21%–30.66% | 29.46% |
| W2 | 28%–32% | 25.87%–28.64% | 25.86% |
| W3 | 23%–28% | 22.22%–26.89% | 22.15% |
| W4 | 14%–22% | 13.02%–25.26% | 13.02% |

This is a reproduced bridge correction and model-specific reinvestment finding, not a probability change.

## Model evidence

All sources were retrieved or last checked November 12, 2026 at 18:50 CT.

| ID | Publisher and source | Precise locator |
|---|---|---|
| M1 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | Nov. 12, 2026 row, nominal 10-year par yield: 5.10% |
| M2 | Aswath Damodaran/NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | Equity Risk Premiums, Nov. 1, 2026: 4.41%, trailing 12 months with adjusted payout |
| M3 | Adobe/SEC, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) | Statements pp. 47–51; Notes 2, 7, 12, 14–16; historical margin, capex, D&A, acquisitions and debt |
| M4 | Adobe/SEC, [Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Statements pp. 3–8; Notes 2–4, 9 and 14–15; MD&A pp. 26–37 |
| M5 | Adobe/SEC, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000112/adbe-20260529.htm) | Statements of income and cash flows; incremental Q3 D&A, capex and working-capital derivation |
| M6 | Adobe Investor Relations, [Q3 FY2026 prepared remarks](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf) | Customer-group results pp. 3–13; FY2026 and Q4 guidance pp. 15–19 |
| M7 | Adobe/SEC, [Q3 FY2026 earnings release](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm) | GAAP-to-non-GAAP operating-income reconciliation; Q3 acquisition expense |
| M8 | Adobe, [Topaz acquisition completion](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs) | Sept. 23, 2026 completion announcement; approximately $340 million consideration described in transaction materials |
| M9 | Federal Reserve, [Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/files/fomc_longerrungoals.pdf) | Reaffirmed Jan. 27, 2026; 2% longer-run PCE inflation objective |
| M10 | Congressional Budget Office, [Budget and Economic Outlook: 2026–2036](https://www.cbo.gov/publication/62105) | Economic outlook; 1.8% average real growth over 2027–2036 and nominal-GDP uncertainty range |
| M11 | UK Competition and Markets Authority, [Adobe/Figma provisional findings](https://assets.publishing.service.gov.uk/media/656f3c941104cf000dfa7563/Provisional_findings_report_3.pdf) | Professional switching evidence ¶¶8.22–8.33 and 9.21–9.31; entry barriers Chapter 11 |

## Rate

The required common-equity hurdle is:

```text
Treasury nominal 10-year par yield, 2026-11-12     0.0510
Damodaran implied U.S. ERP, 2026-11-01             0.0441
Common equity hurdle r                             0.0951
```

The percentages were converted to decimals and added without intermediate rounding. Damodaran’s adjusted risk-free rate and U.S. default-spread adjustment were not used because the policy requires Treasury’s nominal par yield plus the specified ERP alone.

Every outcome uses 9.51% throughout. The only alternative rates are the required 8.51% and 10.51% sensitivities.

## Opening operating balance sheet and financing

The pro-forma operating balance sheet is:

```text
Reported debt                                              $6,363
Reported equity                                            11,764
Less pro-forma excess cash and investments                 (3,299)
Operating invested capital                                $14,828

Debt share L = 6,363 / 14,828                         42.91205827%
```

Excess assets are:

```text
August cash and short-term investments                     $5,639
Less approximate Topaz cash consideration                    (340)
Less minimum operating cash                                (2,000)
Excess assets                                              $3,299
```

Topaz is represented as a $340 operating asset and a corresponding reduction in cash. The final purchase-price allocation and exact cash consideration were not disclosed; any difference changes excess assets dollar for dollar.

The simplified operating balance sheet begins with:

| Operating balance | Nov. 12, 2026 |
|---|---:|
| Minimum operating cash | $2,000 |
| Net operating working capital | $(6,683) |
| Net long-term operating assets | 19,511 |
| **Invested capital** | **$14,828** |
| Debt | 6,363 |
| **Equity operating capital** | **$8,465** |

Net working capital includes receivables and other current operating assets less trade payables, accrued liabilities, deferred revenue and current tax liabilities. Net long-term operating assets include PP&E, right-of-use assets, goodwill, intangibles, deferred-tax and other assets, Topaz at approximate cost, less non-debt operating liabilities.

Every period rolls forward as:

```text
Net investment = capex - D&A + working-capital investment
                 + other identified reinvestment

Net borrowing = L × net investment

Ending invested capital = opening invested capital + net investment
Ending debt = opening debt + net borrowing
```

The same `L` applies to every outcome. Adobe had $6.15 billion of senior notes, $250 million of commercial paper, an undrawn $1.5 billion revolver and no financial covenants in the senior notes. It intended to refinance the 2027 maturities. No filing evidence establishes a different lender-funded share for any particular outcome. `(M4 Note 14.)`

Interest is charged on opening debt. The annual rate path is 4.25%, 4.50%, 4.75%, 5.00%, 5.20%, and 5.30% from period 6 onward. Q3 interest expense annualized to approximately 4.15% of August debt. The fade reflects refinancing of 2.15%–5.30% notes into the current higher-rate environment.

## Period 1 construction

Period 1 runs from November 12, 2026 through November 12, 2027. Adobe’s FY2026 ends November 27, 2026.

The revenue schedule includes:

- 15/91 of Q4 FY2026 guidance after the valuation date.
- 350/365 of each outcome’s FY2027 customer-group run rate.
- No revenue or cash flow before November 12 as a future receipt.

Q4 midpoint revenue is $6,825, comprising $4,680 Creative & Marketing Professionals subscription revenue, $1,940 Business Professionals & Consumers subscription revenue and $205 other revenue. The post-valuation guided portion is **$1,125 D**.

Q3 annualized run rates, excluding the $18 acquisition expense from operating income, are:

| Metric | Q3 annualized run rate |
|---|---:|
| Revenue | $27,040 |
| Adjusted GAAP operating margin | 35.09% |
| D&A | $860, 3.18% of revenue |
| Capex | $340, 1.26% |
| Working-capital investment | $516, 1.91% |
| Effective tax rate | 22.49% |

Adobe reports one segment. The revenue driver schedule therefore uses its two disclosed customer groups plus Other:

- Creative & Marketing Professionals: $18,600 annualized.
- Business Professionals & Consumers: $7,640 annualized.
- Other: $800 annualized.

Adobe does not disclose paid users, ARPU, price realization, churn or renewal cohorts. Consequently, price and volume cannot be separately established. Customer-group revenue growth is a combined price, paid-volume, renewal, credit-usage and mix assumption.

### W1 period 1

| Metric | W1 selected | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $30,166 | FY2026 $26,576–$26,626; remaining guided Q4 portion $1,125 | $27,040 | No quantified Google, Disney or other partner commitment |
| GAAP operating margin | 38.00% | Q4 44% non-GAAP; no GAAP margin target | 35.09% adjusted | None |
| Capex | $362, 1.20% | None | $340, 1.26% | None |
| D&A | $905, 3.00% | None | $860, 3.18% | None |
| Tax | 22.50% | FY2026 22.5%; Q4 22% | 22.49% | None |

W1 revenue is 11.6% above the Q3 annualized run rate and 13.4% above the FY2026 guidance midpoint. The comparison with FY2026 is not like-for-like because 350 days of period 1 are in FY2027. The amount above the run rate is supported within W1 by current customer-group growth of approximately 12%–15%, AI-first ARR growth, credits and agent distribution. It is not used in the other outcomes.

### W2 period 1

| Metric | W2 selected | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $29,353 | FY2026 $26,576–$26,626; remaining Q4 portion $1,125 | $27,040 | No quantified contract |
| GAAP operating margin | 37.00% | Q4 44% non-GAAP; no GAAP target | 35.09% adjusted | None |
| Capex | $352, 1.20% | None | $340, 1.26% | None |
| D&A | $881, 3.00% | None | $860, 3.18% | None |
| Tax | 22.50% | FY2026 22.5%; Q4 22% | 22.49% | None |

Revenue is 8.6% above the latest run rate and 10.3% above the FY2026 midpoint because most of the modeled period is FY2027. It assumes durable renewals and pricing but no platform-level conversion.

### W3 period 1

| Metric | W3 selected | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $28,617 | FY2026 $26,576–$26,626; remaining Q4 portion $1,125 | $27,040 | Disney and partner announcements disclose no minimum value |
| GAAP operating margin | 35.50% | Q4 44% non-GAAP; no GAAP target | 35.09% adjusted | None |
| Capex | $343, 1.20% | None | $340, 1.26% | None |
| D&A | $916, 3.20% | None | $860, 3.18% | None |
| Tax | 22.50% | FY2026 22.5%; Q4 22% | 22.49% | None |

Revenue is 5.8% above the run rate and 7.6% above the FY2026 midpoint. Business Professionals & Consumers grows faster than Creative & Marketing Professionals, beginning the enterprise/document mix shift.

### W4 period 1

| Metric | W4 selected | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $27,255 | FY2026 $26,576–$26,626; remaining Q4 portion $1,125 | $27,040 | None |
| GAAP operating margin | 33.00% | Q4 44% non-GAAP; no GAAP target | 35.09% adjusted | None |
| Capex | $327, 1.20% | None | $340, 1.26% | None |
| D&A | $818, 3.00% | None | $860, 3.18% | None |
| Tax | 22.50% | FY2026 22.5%; Q4 22% | 22.49% | None |

Revenue is only 0.8% above the Q3 run rate. The 2.5% difference from FY2026 guidance mainly reflects period timing. Margin deterioration begins before outright revenue contraction because Adobe continues to fund product development, hosting and distribution.

## Post-balance-sheet cash treatment

The latest filed balance sheet is August 28, 2026.

- Topaz’s known post-balance-sheet acquisition is deducted from cash and added to operating assets.
- Other operating cash, repurchases, working-capital movements and debt changes from August 29 through November 12 are not disclosed and are not fabricated.
- The 389.7 million diluted-share proxy is held constant, with no buyback accretion.
- Period 1 contains only cash flows after the valuation date.
- Any undisclosed net cash accumulation or spending between August 28 and November 12 remains a limitation and changes equity value dollar for dollar.

Investment income from excess cash is removed. The income schedules contain interest expense but no income from the separately valued $3,299 excess asset.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Revenue drivers | Customer-group revenue, USD millions | Q3 annualized CMP $18,600; BPC $7,640; Other $800 | All | M4 and M6. Pricing and volume are combined because Adobe does not disclose users, ARPU or churn |
| Operating margin | GAAP operating income/revenue, including SBC | W1 38.0%→40.5%; W2 37.0%→36.0%; W3 35.5%→31.0%; W4 33.0%→18.0% | By outcome | Historical normalized GAAP margin approximately 36%; Q4 target is non-GAAP and not substituted for GAAP |
| Tax | Tax expense/pre-tax income | 22.5%→23.0% | All | Q3 actual 22.49%, FY2026 guidance 22.5%; geographic mix and SBC tax effects remain uncertain |
| D&A | D&A/revenue | W1/W2 3.0%→2.2%; W3 3.2%→2.5%; W4 3.0%→2.0% | By outcome | TTM 2.95%; latest-quarter annualized 3.18%; acquisition mix changes the path |
| Capex | PP&E purchases/revenue | W1 1.2%→1.5%; W2 1.2%→1.3%; W3 1.2%→1.5%; W4 1.2%→2.0% | By outcome | FY2019–FY2025 range 0.75%–3.54%; TTM 0.82%; Q3 annualized 1.26% |
| Working capital | Cash investment/revenue; positive is a use | W1 0.5%→0.3%; W2 0.4%→0.2%; W3 0.3%→0.1%; W4 1.0%→0% | By outcome | Historical range `(2.55)%` cash source to 1.83% use; W4 reflects lost deferred-revenue funding |
| Other reinvestment | Technology, content, intangibles and acquisition cash not in capex or WC | W1 0.5%→2.5%; W2 0.3%→3.0%; W3 1.5%→2.5%; W4 0% | By outcome | Semrush and Topaz required approximately $1.9 billion in 2026. Terminal amounts prevent acquisition-supported D&A and growth from being treated as costless |
| Debt-funded share | Net borrowing/net investment | `L = 42.91205827%` | All | Latest debt and operating invested capital. No outcome-specific lender evidence |
| Interest rate | Interest/opening debt | 4.25%, 4.50%, 4.75%, 5.00%, 5.20%, then 5.30% | All | Q3 expense implies approximately 4.15%; filed note coupons and maturities support refinancing fade |
| Terminal growth | Perpetual nominal revenue and cash growth | W1 3.0%; W2 2.5%; W3 2.0%; W4 0% | By outcome | Fed 2% inflation target and CBO long-run output evidence; W1 includes 1% real growth supported only by continuing switching-cost moats |
| Shares | Diluted shares, millions | 389.7 constant | All | Research-stage proxy; no buyback accretion |
| Excess assets | Cash/investments above operating balance | $3,299 | All | August balance less Topaz and $2,000 operating reserve |
| Discount rate | Common-equity hurdle | 9.51%; sensitivities 8.51% and 10.51% | All | M1 and M2 |
| Pre-fade sensitivity | Hold period-5 group growth, margin, D&A, capex, WC and other-reinvestment ratios through periods 6–10 | Outcome-specific | All | Shows the effect of omitting the modeled maturity fade; terminal `g` remains unchanged |

## W1 — Agent Platform

Adobe converts freemium reach, credits, custom models and partner-agent distribution while retaining the professional and enterprise workflow position. Years 1–5 revenue CAGR is 11.08%; years 6–10 CAGR is 6.04%. Year-10 growth is 3.99%, within one point of the 3.0% terminal rate.

### Income and owner cash

| T | End date | CMP rev. | BPC rev. | Other | Revenue | Op. margin | Op. income | Interest | Pre-tax | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | DF | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 20,747 | 8,671 | 747 | 30,166 | 38.0% | 11,463 | 270 | 11,193 | 2,518 | 8,674 | 905 | 362 | 151 | 151 | (104) | 8,812 | 0.9132 | 8,047 |
| 2 | 2028-11-12 | 23,237 | 9,799 | 710 | 33,746 | 39.0% | 13,161 | 282 | 12,879 | 2,930 | 9,949 | 995 | 405 | 135 | 270 | (80) | 10,055 | 0.8339 | 8,385 |
| 3 | 2029-11-12 | 25,909 | 10,975 | 689 | 37,572 | 40.0% | 15,029 | 294 | 14,735 | 3,389 | 11,346 | 1,090 | 470 | 113 | 451 | (24) | 11,378 | 0.7614 | 8,664 |
| 4 | 2030-11-12 | 28,759 | 12,182 | 689 | 41,630 | 40.5% | 16,860 | 308 | 16,552 | 3,807 | 12,745 | 1,186 | 541 | 125 | 624 | 45 | 12,686 | 0.6953 | 8,821 |
| 5 | 2031-11-12 | 31,635 | 13,400 | 695 | 45,731 | 41.0% | 18,750 | 322 | 18,427 | 4,238 | 14,189 | 1,280 | 617 | 137 | 823 | 128 | 14,019 | 0.6349 | 8,901 |
| 6 | 2032-11-12 | 34,324 | 14,539 | 706 | 49,569 | 41.0% | 20,323 | 335 | 19,988 | 4,597 | 15,391 | 1,338 | 694 | 149 | 991 | 213 | 15,108 | 0.5798 | 8,759 |
| 7 | 2033-11-12 | 36,727 | 15,557 | 720 | 53,004 | 41.0% | 21,731 | 347 | 21,385 | 4,919 | 16,466 | 1,378 | 742 | 159 | 1,166 | 296 | 16,073 | 0.5294 | 8,510 |
| 8 | 2034-11-12 | 38,930 | 16,490 | 738 | 56,159 | 40.8% | 22,913 | 362 | 22,550 | 5,187 | 17,364 | 1,404 | 786 | 168 | 1,348 | 386 | 16,851 | 0.4835 | 8,147 |
| 9 | 2035-11-12 | 40,877 | 17,315 | 760 | 58,952 | 40.6% | 23,934 | 383 | 23,552 | 5,417 | 18,135 | 1,385 | 855 | 177 | 1,474 | 481 | 17,495 | 0.4415 | 7,724 |
| 10 | 2036-11-12 | 42,512 | 18,007 | 783 | 61,302 | 40.5% | 24,827 | 408 | 24,419 | 5,616 | 18,803 | 1,349 | 920 | 184 | 1,533 | 552 | 18,068 | 0.4031 | 7,284 |

Period-1 owner-cash bridge:

```text
Net income                                              $8,674.302
+ D&A                                                      904.980
- capex                                                   (361.992)
- working-capital investment                              (150.830)
- other identified reinvestment                           (150.830)
+ net borrowing                                           (103.559)
= owner cash                                            $8,812.071
```

SBC remains expensed in operating income and net income.

### Operating balance sheet

| T | Operating cash | NWC | Net long-term operating assets | Invested capital | Debt | Equity operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,000 | (6,532) | 19,119 | 14,587 | 6,259 | 8,327 |
| 2 | 2,000 | (6,397) | 18,798 | 14,401 | 6,180 | 8,221 |
| 3 | 2,000 | (6,284) | 18,629 | 14,345 | 6,156 | 8,189 |
| 4 | 2,000 | (6,160) | 18,608 | 14,449 | 6,200 | 8,249 |
| 5 | 2,000 | (6,022) | 18,768 | 14,746 | 6,328 | 8,418 |
| 6 | 2,000 | (5,874) | 19,115 | 15,242 | 6,541 | 8,701 |
| 7 | 2,000 | (5,715) | 19,645 | 15,931 | 6,836 | 9,095 |
| 8 | 2,000 | (5,546) | 20,376 | 16,829 | 7,222 | 9,608 |
| 9 | 2,000 | (5,369) | 21,319 | 17,949 | 7,702 | 10,247 |
| 10 | 2,000 | (5,185) | 22,422 | 19,237 | 8,255 | 10,982 |

### Terminal economics and value

| Line | Period 10 | Terminal year, ending 2037-11-12 |
|---|---:|---:|
| Revenue | $61,302 | $63,141 |
| Operating margin | 40.50% | 40.50% |
| Net income | 18,803 | 19,354 |
| D&A | 1,349 | 1,389 |
| Capex | 920 | 947 |
| Working-capital investment | 184 | 189 |
| Other reinvestment | 1,533 | 1,579 |
| Net investment | 1,288 | 1,326 |
| Net borrowing | 552 | 569 |
| Owner cash | 18,068 | 18,597 |
| Terminal growth | — | 3.00% |

Terminal equity reinvestment is $757 million, or 3.91% of terminal net income. `g / reinvestment rate` implies a 76.70% return on new equity capital; the balance-sheet marginal calculation gives 72.79%. Both exceed `r` and the research-stage approximate 61.57% historical ROIC.

That premium is justified only in W1 by the structural **professional creative workflow switching-cost moat** and **installed enterprise Experience workflow moat**, both assumed to continue beyond period 10. The return also reflects accounting treatment: substantial R&D and sales investment is expensed before net income rather than capitalized. If AI interfaces remove workflow switching friction, W1 is not the applicable outcome.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $83,241 |
| PV terminal value | 115,164 |
| Excess assets | 3,299 |
| **Equity value** | **$201,705** |
| Unfloored equity value | 201,705 |
| **Per share** | **$517.59** |
| Per share, net borrowing set to zero | $507.72 |
| Per share at `r − 100 bp` | $615.71 |
| Per share at `r + 100 bp` | $445.80 |
| Per share with period-5 ratios held through period 10 | $603.51 |

The common-equity floor does not bind.

## W2 — Core Compounding

Core professional Creative and Acrobat renewal, pricing and switching costs remain durable, while AI revenue largely offsets compute cost and substitution. Years 1–5 revenue CAGR is 8.26%; years 6–10 CAGR is 4.41%. Year-10 growth is 2.99%, within 0.5 point of the 2.5% terminal rate.

### Income and owner cash

| T | End date | CMP rev. | BPC rev. | Other | Revenue | Op. margin | Op. income | Interest | Pre-tax | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | DF | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 20,212 | 8,378 | 763 | 29,353 | 37.0% | 10,861 | 270 | 10,590 | 2,383 | 8,207 | 881 | 352 | 117 | 88 | (139) | 8,392 | 0.9132 | 7,663 |
| 2 | 2028-11-12 | 22,031 | 9,174 | 740 | 31,945 | 37.2% | 11,884 | 280 | 11,604 | 2,640 | 8,964 | 942 | 367 | 96 | 160 | (137) | 9,146 | 0.8339 | 7,627 |
| 3 | 2029-11-12 | 23,904 | 10,000 | 725 | 34,629 | 37.4% | 12,951 | 289 | 12,662 | 2,912 | 9,750 | 1,004 | 398 | 69 | 242 | (126) | 9,918 | 0.7614 | 7,552 |
| 4 | 2030-11-12 | 25,816 | 10,850 | 725 | 37,391 | 37.5% | 14,022 | 298 | 13,724 | 3,156 | 10,567 | 1,066 | 449 | 75 | 374 | (72) | 10,663 | 0.6953 | 7,414 |
| 5 | 2031-11-12 | 27,753 | 11,718 | 732 | 40,203 | 37.5% | 15,076 | 306 | 14,770 | 3,397 | 11,373 | 1,126 | 482 | 80 | 482 | (35) | 11,419 | 0.6349 | 7,250 |
| 6 | 2032-11-12 | 29,418 | 12,480 | 743 | 42,641 | 37.3% | 15,905 | 310 | 15,595 | 3,587 | 12,008 | 1,151 | 512 | 85 | 640 | 37 | 11,959 | 0.5798 | 6,934 |
| 7 | 2033-11-12 | 30,889 | 13,166 | 758 | 44,813 | 37.0% | 16,581 | 312 | 16,268 | 3,742 | 12,527 | 1,165 | 560 | 90 | 807 | 125 | 12,360 | 0.5294 | 6,544 |
| 8 | 2034-11-12 | 32,279 | 13,759 | 777 | 46,814 | 36.7% | 17,181 | 319 | 16,862 | 3,878 | 12,984 | 1,170 | 585 | 94 | 983 | 211 | 12,703 | 0.4835 | 6,142 |
| 9 | 2035-11-12 | 33,408 | 14,240 | 796 | 48,445 | 36.4% | 17,634 | 330 | 17,304 | 3,980 | 13,324 | 1,138 | 630 | 97 | 1,211 | 343 | 12,868 | 0.4415 | 5,681 |
| 10 | 2036-11-12 | 34,411 | 14,667 | 816 | 49,894 | 36.0% | 17,962 | 348 | 17,614 | 4,051 | 13,563 | 1,098 | 649 | 100 | 1,497 | 492 | 12,907 | 0.4031 | 5,204 |

Period-1 owner-cash bridge:

```text
Net income                                              $8,207.454
+ D&A                                                      880.597
- capex                                                   (352.239)
- working-capital investment                              (117.413)
- other identified reinvestment                            (88.060)
+ net borrowing                                           (138.557)
= owner cash                                            $8,391.783
```

### Operating balance sheet

| T | Operating cash | NWC | Net long-term operating assets | Invested capital | Debt | Equity operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,000 | (6,566) | 19,071 | 14,505 | 6,224 | 8,281 |
| 2 | 2,000 | (6,470) | 18,655 | 14,186 | 6,087 | 8,098 |
| 3 | 2,000 | (6,400) | 18,292 | 13,891 | 5,961 | 7,930 |
| 4 | 2,000 | (6,326) | 18,049 | 13,723 | 5,889 | 7,834 |
| 5 | 2,000 | (6,245) | 17,888 | 13,643 | 5,854 | 7,788 |
| 6 | 2,000 | (6,160) | 17,888 | 13,728 | 5,891 | 7,837 |
| 7 | 2,000 | (6,070) | 18,090 | 14,019 | 6,016 | 8,003 |
| 8 | 2,000 | (5,977) | 18,488 | 14,511 | 6,227 | 8,284 |
| 9 | 2,000 | (5,880) | 19,190 | 15,310 | 6,570 | 8,740 |
| 10 | 2,000 | (5,780) | 20,238 | 16,458 | 7,062 | 9,395 |

### Terminal economics and value

| Line | Period 10 | Terminal year |
|---|---:|---:|
| Revenue | $49,894 | $51,142 |
| Operating margin | 36.00% | 36.00% |
| Net income | 13,563 | 13,888 |
| D&A | 1,098 | 1,125 |
| Capex | 649 | 665 |
| Working-capital investment | 100 | 102 |
| Other reinvestment | 1,497 | 1,534 |
| Net investment | 1,148 | 1,176 |
| Net borrowing | 492 | 505 |
| Owner cash | 12,907 | 13,217 |
| Terminal growth | — | 2.50% |

The terminal equity reinvestment rate is 4.84%; implied return on new equity capital is 51.71%, and the balance-sheet marginal return is 48.50%. Both are below Adobe’s approximate historical 61.57% but above `r`.

The excess return is assigned to the research-stage **professional creative workflow** and **installed enterprise Experience workflow** switching-cost moats. W2 assumes those structural mechanisms remain after period 10 even though AI itself does not create a new moat.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $68,010 |
| PV terminal value | 76,010 |
| Excess assets | 3,299 |
| **Equity value** | **$147,319** |
| Unfloored equity value | 147,319 |
| **Per share** | **$378.03** |
| Per share, net borrowing set to zero | $370.51 |
| Per share at `r − 100 bp` | $440.87 |
| Per share at `r + 100 bp` | $330.90 |
| Per share with period-5 ratios held | $443.36 |

## W3 — Enterprise Refuge

Low-end and prosumer creation commoditizes, while Acrobat, Experience, governed content and enterprise implementation switching costs preserve growth. Years 1–5 revenue CAGR is 4.42%; years 6–10 CAGR is 2.10%. Year-10 growth is 2.19%, effectively at the 2.0% terminal rate.

### Income and owner cash

| T | End date | CMP rev. | BPC rev. | Other | Revenue | Op. margin | Op. income | Interest | Pre-tax | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | DF | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 19,499 | 8,378 | 740 | 28,617 | 35.5% | 10,159 | 270 | 9,889 | 2,225 | 7,664 | 916 | 343 | 86 | 429 | (25) | 7,696 | 0.9132 | 7,028 |
| 2 | 2028-11-12 | 20,279 | 9,132 | 695 | 30,106 | 35.0% | 10,537 | 285 | 10,252 | 2,332 | 7,920 | 963 | 361 | 60 | 452 | (39) | 7,971 | 0.8339 | 6,647 |
| 3 | 2029-11-12 | 20,887 | 9,863 | 667 | 31,418 | 34.5% | 10,839 | 299 | 10,540 | 2,424 | 8,116 | 990 | 377 | 31 | 471 | (47) | 8,178 | 0.7614 | 6,227 |
| 4 | 2030-11-12 | 21,305 | 10,652 | 654 | 32,611 | 34.0% | 11,088 | 313 | 10,775 | 2,478 | 8,297 | 1,011 | 408 | 33 | 522 | (21) | 8,325 | 0.6953 | 5,788 |
| 5 | 2031-11-12 | 21,518 | 11,398 | 654 | 33,570 | 33.5% | 11,246 | 324 | 10,922 | 2,512 | 8,410 | 1,024 | 436 | 34 | 571 | 7 | 8,400 | 0.6349 | 5,334 |
| 6 | 2032-11-12 | 21,518 | 12,082 | 661 | 34,260 | 33.0% | 11,306 | 331 | 10,975 | 2,524 | 8,451 | 1,028 | 445 | 34 | 617 | 29 | 8,412 | 0.5798 | 4,877 |
| 7 | 2033-11-12 | 21,626 | 12,686 | 670 | 34,982 | 32.5% | 11,369 | 332 | 11,037 | 2,538 | 8,498 | 1,014 | 472 | 35 | 700 | 83 | 8,389 | 0.5294 | 4,441 |
| 8 | 2034-11-12 | 21,842 | 13,193 | 684 | 35,719 | 32.0% | 11,430 | 337 | 11,093 | 2,551 | 8,542 | 1,000 | 500 | 36 | 786 | 138 | 8,358 | 0.4835 | 4,041 |
| 9 | 2035-11-12 | 22,169 | 13,589 | 698 | 36,456 | 31.5% | 11,484 | 344 | 11,140 | 2,562 | 8,578 | 966 | 529 | 36 | 875 | 203 | 8,307 | 0.4415 | 3,667 |
| 10 | 2036-11-12 | 22,613 | 13,929 | 712 | 37,253 | 31.0% | 11,548 | 355 | 11,194 | 2,575 | 8,619 | 931 | 559 | 37 | 931 | 256 | 8,279 | 0.4031 | 3,338 |

Period-1 owner-cash bridge:

```text
Net income                                              $7,663.611
+ D&A                                                      915.737
- capex                                                   (343.401)
- working-capital investment                               (85.850)
- other identified reinvestment                           (429.252)
+ net borrowing                                            (24.560)
= owner cash                                            $7,696.284
```

### Operating balance sheet

| T | Operating cash | NWC | Net long-term operating assets | Invested capital | Debt | Equity operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,000 | (6,597) | 19,368 | 14,771 | 6,338 | 8,432 |
| 2 | 2,000 | (6,537) | 19,217 | 14,680 | 6,300 | 8,381 |
| 3 | 2,000 | (6,506) | 19,076 | 14,570 | 6,252 | 8,318 |
| 4 | 2,000 | (6,473) | 18,994 | 14,522 | 6,232 | 8,290 |
| 5 | 2,000 | (6,439) | 18,978 | 14,538 | 6,239 | 8,300 |
| 6 | 2,000 | (6,405) | 19,012 | 14,607 | 6,268 | 8,339 |
| 7 | 2,000 | (6,370) | 19,169 | 14,799 | 6,351 | 8,449 |
| 8 | 2,000 | (6,334) | 19,455 | 15,121 | 6,489 | 8,632 |
| 9 | 2,000 | (6,298) | 19,893 | 15,595 | 6,692 | 8,903 |
| 10 | 2,000 | (6,261) | 20,451 | 16,191 | 6,948 | 9,243 |

### Terminal economics and value

| Line | Period 10 | Terminal year |
|---|---:|---:|
| Revenue | $37,253 | $37,998 |
| Operating margin | 31.00% | 31.00% |
| Net income | 8,619 | 8,787 |
| D&A | 931 | 950 |
| Capex | 559 | 570 |
| Working-capital investment | 37 | 38 |
| Other reinvestment | 931 | 950 |
| Net investment | 596 | 608 |
| Net borrowing | 256 | 261 |
| Owner cash | 8,279 | 8,440 |
| Terminal growth | — | 2.00% |

Terminal equity reinvestment is 3.95% of net income. The implied return on new equity is 50.63%, and the balance-sheet marginal return is 48.23%.

Only the research-stage **installed enterprise Experience workflow switching-cost moat** supports returns above `r` in W3. The narrow professional-creative scale barrier is not credited because creator commoditization is part of this outcome. If enterprise data, connectors and implementation work become readily portable, the terminal excess return is unsupported and W4 becomes the applicable mechanism.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $51,389 |
| PV terminal value | 45,304 |
| Excess assets | 3,299 |
| **Equity value** | **$99,992** |
| Unfloored equity value | 99,992 |
| **Per share** | **$256.59** |
| Per share, net borrowing set to zero | $252.74 |
| Per share at `r − 100 bp` | $293.34 |
| Per share at `r + 100 bp` | $228.40 |
| Per share with period-5 ratios held | $284.12 |

## W4 — Interface Displacement

AI-native, collaborative and free interfaces become the primary system of record. Adobe loses pricing and interface control but remains profitable; this is operating impairment, not default. Years 1–5 revenue CAGR is 0.11%, followed by a 1.29% annual contraction over years 6–10. Year-10 growth is 0.34%, close to the 0% terminal rate.

### Income and owner cash

| T | End date | CMP rev. | BPC rev. | Other | Revenue | Op. margin | Op. income | Interest | Pre-tax | Tax | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrow | Owner cash | DF | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 18,607 | 7,939 | 709 | 27,255 | 33.0% | 8,994 | 270 | 8,724 | 1,963 | 6,761 | 818 | 327 | 273 | — | (94) | 6,885 | 0.9132 | 6,287 |
| 2 | 2028-11-12 | 18,793 | 8,177 | 638 | 27,608 | 30.0% | 8,282 | 282 | 8,000 | 1,820 | 6,180 | 801 | 304 | 221 | — | (118) | 6,338 | 0.8339 | 5,285 |
| 3 | 2029-11-12 | 18,793 | 8,341 | 587 | 27,721 | 27.0% | 7,485 | 292 | 7,192 | 1,654 | 5,538 | 776 | 277 | 166 | — | (143) | 5,728 | 0.7614 | 4,362 |
| 4 | 2030-11-12 | 18,605 | 8,424 | 552 | 27,581 | 24.0% | 6,619 | 300 | 6,319 | 1,453 | 4,866 | 745 | 248 | 110 | — | (166) | 5,086 | 0.6953 | 3,536 |
| 5 | 2031-11-12 | 18,233 | 8,424 | 530 | 27,187 | 22.0% | 5,981 | 304 | 5,677 | 1,306 | 4,371 | 707 | 245 | 54 | — | (175) | 4,604 | 0.6349 | 2,923 |
| 6 | 2032-11-12 | 17,686 | 8,255 | 514 | 26,455 | 21.0% | 5,556 | 300 | 5,255 | 1,209 | 4,047 | 661 | 265 | 26 | — | (159) | 4,258 | 0.5798 | 2,469 |
| 7 | 2033-11-12 | 17,156 | 8,173 | 503 | 25,832 | 20.0% | 5,166 | 292 | 4,874 | 1,121 | 3,753 | 620 | 310 | — | — | (133) | 3,930 | 0.5294 | 2,081 |
| 8 | 2034-11-12 | 16,812 | 8,173 | 498 | 25,484 | 19.0% | 4,842 | 285 | 4,557 | 1,048 | 3,509 | 586 | 357 | — | — | (98) | 3,640 | 0.4835 | 1,760 |
| 9 | 2035-11-12 | 16,644 | 8,255 | 498 | 25,397 | 18.5% | 4,699 | 280 | 4,419 | 1,016 | 3,402 | 546 | 432 | — | — | (49) | 3,468 | 0.4415 | 1,531 |
| 10 | 2036-11-12 | 16,644 | 8,337 | 501 | 25,482 | 18.0% | 4,587 | 277 | 4,310 | 991 | 3,319 | 510 | 510 | — | — | — | 3,319 | 0.4031 | 1,338 |

Period-1 owner-cash bridge:

```text
Net income                                              $6,760.822
+ D&A                                                      817.643
- capex                                                   (327.057)
- working-capital investment                              (272.548)
- other identified reinvestment                                  —
+ net borrowing                                            (93.565)
= owner cash                                            $6,885.295
```

Negative net borrowing is debt repayment dictated by `L × net investment`; it is not a discretionary W4 financing assumption.

### Operating balance sheet

| T | Operating cash | NWC | Net long-term operating assets | Invested capital | Debt | Equity operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,000 | (6,410) | 19,020 | 14,610 | 6,269 | 8,341 |
| 2 | 2,000 | (6,190) | 18,523 | 14,334 | 6,151 | 8,183 |
| 3 | 2,000 | (6,023) | 18,024 | 14,001 | 6,008 | 7,993 |
| 4 | 2,000 | (5,913) | 17,528 | 13,615 | 5,843 | 7,773 |
| 5 | 2,000 | (5,859) | 17,066 | 13,207 | 5,668 | 7,540 |
| 6 | 2,000 | (5,832) | 16,669 | 12,837 | 5,509 | 7,328 |
| 7 | 2,000 | (5,832) | 16,359 | 12,527 | 5,376 | 7,151 |
| 8 | 2,000 | (5,832) | 16,130 | 12,298 | 5,277 | 7,020 |
| 9 | 2,000 | (5,832) | 16,015 | 12,183 | 5,228 | 6,955 |
| 10 | 2,000 | (5,832) | 16,015 | 12,183 | 5,228 | 6,955 |

### Terminal economics and value

| Line | Period 10 | Terminal year |
|---|---:|---:|
| Revenue | $25,482 | $25,482 |
| Operating margin | 18.00% | 18.00% |
| Net income | 3,319 | 3,319 |
| D&A | 510 | 510 |
| Capex | 510 | 510 |
| Working-capital investment | — | — |
| Other reinvestment | — | — |
| Net investment | — | — |
| Net borrowing | — | — |
| Owner cash | 3,319 | 3,319 |
| Terminal growth | — | 0% |

There is no terminal growth or net investment, so both terminal return-on-new-capital calculations are zero. No moat or excess return is assigned after period 10.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $31,572 |
| PV terminal value | 14,068 |
| Excess assets | 3,299 |
| **Equity value** | **$48,939** |
| Unfloored equity value | 48,939 |
| **Per share** | **$125.58** |
| Per share, net borrowing set to zero | $126.69 |
| Per share at `r − 100 bp` | $136.83 |
| Per share at `r + 100 bp` | $116.37 |
| Per share with period-5 ratios held | $140.55 |

The zero-borrowing value is slightly higher because it removes the debt repayments generated by negative net investment. The common-equity floor does not bind.

## Valuation comparison

| ID | Base value/share | Net borrowing zero | `r − 100 bp` | `r + 100 bp` | Period-5 ratios held |
|---|---:|---:|---:|---:|---:|
| W1 | $517.59 | $507.72 | $615.71 | $445.80 | $603.51 |
| W2 | 378.03 | 370.51 | 440.87 | 330.90 | 443.36 |
| W3 | 256.59 | 252.74 | 293.34 | 228.40 | 284.12 |
| W4 | 125.58 | 126.69 | 136.83 | 116.37 | 140.55 |
| **Probability-weighted scenario value** | **$367.57** | **$360.99** | **$429.91** | **$321.12** | **$426.07** |

The weighted total is a scenario value, not a statistical expectation. Debt is not subtracted again because owner cash is after interest and includes net borrowing. Excess assets are added once. No outcome requires a shareholder cash injection, and all unfloored equity values are positive.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Initial DCF using the fully reconciled owner-cash bridge, common `r`, `L`-based financing and terminal reinvestment | W1 | 28% → 28% | Not previously valued → $517.59 |
| M1 — Initial DCF using the fully reconciled owner-cash bridge, common `r`, `L`-based financing and terminal reinvestment | W2 | 42% → 42% | Not previously valued → $378.03 |
| M1 — Initial DCF using the fully reconciled owner-cash bridge, common `r`, `L`-based financing and terminal reinvestment | W3 | 20% → 20% | Not previously valued → $256.59 |
| M1 — Initial DCF using the fully reconciled owner-cash bridge, common `r`, `L`-based financing and terminal reinvestment | W4 | 10% → 10% | Not previously valued → $125.58 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agent Platform | 28% | **$517.59** |
| W2 | Core Compounding | 42% | **$378.03** |
| W3 | Enterprise Refuge | 20% | **$256.59** |
| W4 | Interface Displacement | 10% | **$125.58** |
| Σ | Probability-weighted scenario value | 100% | **$367.57** |