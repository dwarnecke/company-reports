`r = 9.56% = 5.15% U.S. Treasury nominal 10-year par yield (November 13, 2026, [Daily Treasury Par Yield Curve Rates, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) + 4.41% Damodaran U.S. implied ERP (November 1, 2026, trailing 12 months with adjusted payout, [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date November 15, 2026; diluted shares 52.5m; excess assets $208m; L = $3,771m debt / ($3,771m debt + $4,155m equity − $208m excess assets) = 48.85980824%; schedules in USD millions except per-share values and percentages.`

# Molina Healthcare — Model stage

## Result

The probability-weighted scenario value is **$98.06 per share [D]**. It is a probability-weighted scenario value, not a statistical expectation or a market-price comparison.

| ID | Outcome | Central value/share | No net borrowing | r − 100 bp | r + 100 bp | Pre-fade ratios held |
|---|---|---:|---:|---:|---:|---:|
| O1 | Rate repair | $110.89 | $83.89 | $125.69 | $99.73 | $206.68 |
| O2 | Backlog compounding | $141.02 | $100.64 | $160.56 | $126.23 | $348.30 |
| O3 | Policy downsizing | $88.19 | $71.47 | $99.04 | $80.01 | $133.30 |
| O4 | Cost squeeze | $13.85 | $13.85 | $18.16 | $10.82 | $0.00 |
| O5 | Capital break | $0.00 | $0.00 | $0.00 | $0.00 | Not applicable |

O5’s unfloored value is **negative $40.89 per share** before applying the required common-equity floor. Its unfloored rate sensitivities are negative $41.44 at `r − 100 bp` and negative $40.35 at `r + 100 bp`.

No new evidence contradicted an outcome or its probability. The probabilities remain those established in the weigh stage. The O1 and O2 segment MCR paths were calibrated so their 2029 pretax margins remain inside the outcome definitions rather than exceeding them.

Calculations and assertions reproduce in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261115T151639Z-01a5/workings/03-model-dcf.ps1). All sources newly used here were retrieved November 15, 2026, between 09:56 and 10:15 CST.

## Model construction

### Timing and the post-balance-sheet stub

Each period ends on the anniversary of the valuation date:

- Period 1 ends November 15, 2027.
- Period 10 ends November 15, 2036.
- Cash is received at period end.

Period 1 contains **46 days remaining in calendar 2026 and 319 days of calendar 2027 [D]**. Segment revenue uses:

\[
\frac{46}{365}\times\text{Q4 2026 annualized residual}
+
\frac{319}{365}\times\text{2027 outcome run rate}.
\]

The Q4 residual starts with the company’s $42.0 billion 2026 premium guidance less $30.873 billion reported through September. [Molina, Q3 2026 earnings release, guidance pp. 2–3 and income statement pp. 4–5](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm).

No balance sheet after September 30 was available. Cash generated or spent from October 1 through the November 15 valuation date is not treated as a future receipt. Because its amount and allocation between regulated plans and the parent cannot be established, it is assumed absorbed within operating balances and does not increase the $208 million excess-asset amount. This is a judgment and a limitation; any demonstrably distributable change would affect equity value dollar-for-dollar.

### Opening operating balance sheet

The September 30 operating balance sheet reconciles as follows:

| Component | Amount |
|---|---:|
| Operating current assets: cash, investments, receivables and prepaids, excluding $208m excess assets | $12,306 |
| Less current liabilities | (7,394) |
| Net working capital | **4,912** |
| PP&E, software, goodwill and intangibles | **2,397** |
| Restricted investments, deferred tax assets and other assets, net of lease and other long-term liabilities | **409** |
| Operating invested capital | **7,718** |
| Debt | 3,771 |
| Operating equity capital | 3,947 |
| Debt / invested capital, `L` | **48.85980824%** |

Inputs come from [Molina September 2026 Form 10-Q, balance sheet p. 4 and debt Note 7 pp. 14–15](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

Finance-lease liabilities are netted against the related operating asset category rather than treated as senior-note debt. The model’s debt is the filed $3.771 billion long-term-debt balance.

## Period 1 calibration

Latest-quarter annualized figures are:

- Premium revenue: $10.457 billion × 4 = **$41.828 billion [D]**.
- Total revenue: $11.082 billion × 4 = **$44.328 billion [D]**.
- Pretax margin: **0.5% [F]**.
- D&A: $38 million × 4 = **$152 million [D]**.
- Capex: `(9M26 $94m − 6M26 $57m) × 4 = $148m [D]`.
- Effective tax rate: **28.5% [F]**.

Sources: [Q3 release, pp. 2 and 4–8](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm); [June 2026 Form 10-Q, cash-flow statement p. 5](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000039/moh-20260630.htm).

| Outcome | Line | Period 1 model | Guidance | Latest-quarter annualized | Period-1 target or signed-contract evidence |
|---|---|---:|---|---:|---|
| O1 | Revenue | $47,602 total; $44,938 premium | 2026 premium approximately $42,000 | $44,328 total; $41,828 premium | Preliminary 2027 premium at least $45,000; Florida operating |
| O1 | Pretax margin | 1.76% | 2026 adjusted pretax margin 0.8% | 0.5% | Florida toward breakeven; MAPD exit |
| O1 | Capex | $133 | Not guided | $148 | No specific target |
| O1 | D&A | $171 | Not guided | $152 | No specific target |
| O1 | Tax rate | 25.5% | 25.5% statutory rate in reconciliation | 28.5% | No separate 2027 target |
| O2 | Revenue | $48,524 total; $45,812 premium | 2026 premium approximately $42,000 | $44,328 total; $41,828 premium | At least $45,000 preliminary 2027 premium; Florida, Illinois and Wisconsin awarded; Georgia/Texas delayed |
| O2 | Pretax margin | 1.79% | 0.8% adjusted | 0.5% | Florida breakeven path and embedded operating leverage |
| O2 | Capex | $146 | Not guided | $148 | No specific target |
| O2 | D&A | $175 | Not guided | $152 | Growth and implementation asset base |
| O2 | Tax rate | 25.5% | 25.5% | 28.5% | No separate target |
| O3 | Revenue | $45,297 total; $42,753 premium | 2026 premium approximately $42,000 | $44,328 total; $41,828 premium | Policy reductions begin gradually; CMS pause affects early timing |
| O3 | Pretax margin | 1.44% | 0.8% adjusted | 0.5% | Acuity-adjusted rates preserve a smaller book |
| O3 | Capex | $118 | Not guided | $148 | Lower membership and no acquisition spending |
| O3 | D&A | $163 | Not guided | $152 | Existing acquired-intangible amortization continues |
| O3 | Tax rate | 25.5% | 25.5% | 28.5% | No separate target |
| O4 | Revenue | $44,375 total; $41,879 premium | 2026 premium approximately $42,000 | $44,328 total; $41,828 premium | No growth target adopted; contract and Marketplace weakness conditions the outcome |
| O4 | Pretax margin | (0.20)% | 0.8% adjusted | 0.5% | Cost trend remains above rates |
| O4 | Capex | $107 | Not guided | $148 | Defensive reduction in discretionary investment |
| O4 | D&A | $160 | Not guided | $152 | Existing amortization continues despite lower capex |
| O4 | Tax rate | 25.5% benefit | 25.5% | 28.5% | Tax benefit assumed usable |
| O5 | Revenue | $43,200 total; approximately $40,800 premium | 2026 premium approximately $42,000 | $44,328 total; $41,828 premium | No management default target; path is the separate capital-break mechanism |
| O5 | Pretax margin | (3.00)% | 0.8% adjusted | 0.5% | Severe reserve and statutory-capital loss |
| O5 | Capex | $130 | Not guided | $148 | Only essential spending continues |
| O5 | D&A | $160 | Not guided | $152 | Existing assets continue amortizing before the event |
| O5 | Tax rate | 25.5% benefit | 25.5% | 28.5% | Tax benefit assumed usable before restructuring |

Period-1 deviations requiring explanation:

- O1 and O2 premium revenue is more than 2% above 2026 guidance because period 1 contains 319 days of 2027, including Florida’s annualization, the MAPD exit and awarded contracts. O2 remains only 1.8% above management’s preliminary $45 billion 2027 figure.
- All period-1 margins differ materially from the latest quarter because Q3 still contained the underfunded cost structure, while O1–O3 include 2027 rates and MAPD exit benefits. O4 and O5 instead assume the cost problem worsens.
- O1 and O2 D&A is more than 10% above the Q3 annualized amount because period-1 revenue and implementation assets are higher. No new acquisition amortization is assumed.
- O1, O3, O4 and O5 capex is more than 10% below the annualized Q3 figure because acquisitions are excluded and the schedules assume lower capitalized-software and equipment spending as the scenarios mature or contract.
- The 25.5% tax rate is more than 10% below Q3’s 28.5% rate but equals the statutory rate used in management’s full-year guidance reconciliation. Q3’s rate was elevated by nondeductible and discrete items on low pretax income. [Q3 release, guidance reconciliation p. 10](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm).

## Assumption register

| Assumption | Definition and period | Value/outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Equity hurdle | Treasury plus specified implied ERP | 9.56%, all outcomes | Treasury November 13 rate; Damodaran November 1 ERP | Both inputs change after the valuation date |
| Terminal growth | Nominal perpetual revenue growth | 3.0%, O1–O4 | CMS projects 2025–2034 Medicaid spending growth of 5.0%, GDP growth of 4.1%; 3% is deliberately below both because Molina lacks a structural moat. [CMS NHE projections, pp. 2–3](https://www.cms.gov/files/document/national-health-expenditure-projections-results-presentation.pdf) | Regulation and government budgets can produce lower growth |
| Segment starting point | Q4 residual plus calendar-2027 outcome run rate | Outcome-specific | Q3 segment premium and membership tables, pp. 7–8; 2026 premium guidance | Actual Q4 segment allocation is not guided |
| Medicaid price | PMPM rate driver | Near-term 4.5%–5.0%, fading to 3% | Management cited approximately 6% 2027 rates versus 5.5%–6% cost trend; CMS permits acuity adjustments | State funding may lag |
| Medicaid volume | Membership/contract driver | O1 approximately flat; O2 award ramp; O3/O4 policy contraction | Contract awards and P.L. 119-21 evidence from weigh stage | State implementation and protests |
| Medicare driver | Integrated dual rate and membership | Faster in O2; contracts toward 3% terminal growth | CMS aligned D-SNP rules and Molina’s MAPD exit | State alignment and rate adequacy |
| Marketplace driver | Pricing and deliberate membership reduction | Early contraction except O1/O2 stabilization | Q3 membership 267,000; management year-end target approximately 250,000 | Post-subsidy morbidity |
| Segment MCR | Medical cost divided by segment premium | Outcome-specific paths; common terminal 92.5% Medicaid, 92.0% Medicare, 90.0% Marketplace | Filed Q3 MCRs were 93.0%, 93.0% and 92.5%; Investor Day’s 2029 targets were 92.0%, 90.5% and 82.5%. [Q3 release pp. 2, 7–8](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm); [Investor Day p. 55](https://molinahealthcare.gcs-web.com/static-files/fb34ad07-0207-4378-8bb1-43a83b0a6e7d) | Medical trend and reserve development |
| G&A | G&A divided by total revenue | 5.5%–6.6%, fading to 6.1% | Q3 filed ratio 6.4%; historical scale benefit | Compliance and implementation expense |
| SBC | Included within G&A; never added back | 0.20% of revenue, all operating outcomes | Five-year SBC history and 9M26 cash-flow statement | Awards and forfeitures vary |
| Investment income | Yield on operating cash, current and restricted investments; excludes $208m excess | 4.5%–4.7% | Q3 annualized investment income relative to operating financial assets | Portfolio duration and rates |
| Operating financial assets | Assets supporting claims and regulatory capital | 20.96% of premium | September cash, investments and restricted investments less excess assets | Statutory needs differ by state |
| Premium tax | Revenue and matching expense | 4.8% of premium | Q3 $500m on $10.457bn premium | State mix |
| D&A | Percentage of total revenue | 0.36% initially, fading to 0.32% | TTM $161m and Q3 annualized $152m | Acquired-intangible runoff |
| Capex | Percentage of total revenue | 0.23%–0.30% initially; 0.32% terminal | 2021–2025 history and Q3 annualized $148m | Software capitalization |
| Working capital | Operating NWC investment | 11.13% of revenue change | September operating NWC $4.912bn / TTM revenue $44.127bn | Government settlements are volatile |
| Total invested capital | Operating capital intensity | 17.4904% of revenue plus temporary stress capital | September invested capital $7.718bn / TTM revenue | Regulatory capital may not scale linearly |
| Other reinvestment | Residual required to reconcile capex, D&A and WC to operating capital | Outcome-specific; includes regulated and contract capital | Filed statutory-capital requirements and balance-sheet reconciliation | Exact plan-level capital unavailable |
| Financing share | Debt-funded share of net investment | 48.8598% O1–O3; 0% O4–O5 | Current debt/capital; facility maximum debt/capital 60%, interest-coverage covenant. [September 10-Q, p. 15](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm) | O4 lacks adequate covenant headroom for incremental lending |
| Interest | Interest on opening debt | Current 5.1%; terminal 7.25% O2, 7.75% O1, 8.0% O3 and 9.0% O4 | Filed coupons/maturities and BB−/Ba2 ratings; refinancing-rate increments are judgments anchored to the 5.15% Treasury | Future credit spreads |
| Shares | Constant diluted count | 52.5m | Research-stage cover shares plus dilution | No buyback accretion |
| O5 recovery | Common recovery following assumed June 2028 capital/refinancing break | Zero | Senior debt, regulated capital and claims rank ahead of common | No filing can establish an exact hypothetical recovery |

## O1 — Rate repair

Drivers: existing-footprint rates catch cost; Florida approaches breakeven; Georgia/Texas contribute only partially. Medicaid volume is approximately flat after the initial policy reduction. Pretax margin reaches 2.26% in 2029 and fades to 1.00% by year 10.

Value: **$110.89 per share**, versus **$83.89 with net borrowing set to zero**.

### Segment and income schedule

| End date | Medicaid | Medicare | Marketplace | Total revenue | Medical cost | G&A | SBC memo | Operating income | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 36,410 | 6,200 | 2,325 | 47,602 | 41,258 | 2,856 | 95 | 1,031 | 192 | 839 | 214 | 625 |
| 2028-11-15 | 37,848 | 6,703 | 2,341 | 49,693 | 42,868 | 2,932 | 99 | 1,334 | 224 | 1,110 | 283 | 827 |
| 2029-11-15 | 39,741 | 7,248 | 2,409 | 52,345 | 45,192 | 3,036 | 105 | 1,426 | 242 | 1,184 | 302 | 882 |
| 2030-11-15 | 41,529 | 7,799 | 2,517 | 54,940 | 47,459 | 3,132 | 110 | 1,531 | 282 | 1,249 | 319 | 931 |
| 2031-11-15 | 43,398 | 8,352 | 2,618 | 57,601 | 49,766 | 3,283 | 115 | 1,602 | 329 | 1,274 | 325 | 949 |
| 2032-11-15 | 45,264 | 8,857 | 2,717 | 60,220 | 52,067 | 3,493 | 120 | 1,576 | 364 | 1,212 | 309 | 903 |
| 2033-11-15 | 47,075 | 9,302 | 2,813 | 62,705 | 54,314 | 3,700 | 125 | 1,480 | 396 | 1,084 | 276 | 807 |
| 2034-11-15 | 48,864 | 9,674 | 2,905 | 65,093 | 56,500 | 3,906 | 130 | 1,355 | 415 | 939 | 240 | 700 |
| 2035-11-15 | 50,574 | 10,012 | 2,993 | 67,350 | 58,585 | 4,075 | 135 | 1,242 | 431 | 810 | 207 | 604 |
| 2036-11-15 | 52,091 | 10,313 | 3,082 | 69,372 | 60,446 | 4,232 | 139 | 1,142 | 446 | 696 | 177 | 518 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | Fixed/intangibles | Other net operating | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 625 | 171 | 133 | 387 | 259 | 297 | 314 | 5,299 | 2,359 | 668 | 4,068 | 4,258 |
| 2028-11-15 | 827 | 174 | 134 | 233 | 173 | 179 | 640 | 5,532 | 2,319 | 841 | 4,247 | 4,445 |
| 2029-11-15 | 882 | 178 | 136 | 295 | 211 | 227 | 645 | 5,827 | 2,277 | 1,051 | 4,473 | 4,682 |
| 2030-11-15 | 931 | 181 | 143 | 289 | 203 | 222 | 699 | 6,116 | 2,239 | 1,255 | 4,695 | 4,914 |
| 2031-11-15 | 949 | 184 | 156 | 296 | 198 | 227 | 711 | 6,412 | 2,210 | 1,453 | 4,922 | 5,152 |
| 2032-11-15 | 903 | 193 | 169 | 291 | 191 | 224 | 668 | 6,703 | 2,186 | 1,643 | 5,146 | 5,386 |
| 2033-11-15 | 807 | 201 | 182 | 277 | 177 | 212 | 585 | 6,980 | 2,167 | 1,820 | 5,359 | 5,609 |
| 2034-11-15 | 700 | 208 | 195 | 266 | 165 | 204 | 486 | 7,246 | 2,154 | 1,985 | 5,563 | 5,822 |
| 2035-11-15 | 604 | 216 | 209 | 251 | 150 | 193 | 402 | 7,497 | 2,147 | 2,135 | 5,756 | 6,024 |
| 2036-11-15 | 518 | 222 | 222 | 225 | 129 | 173 | 337 | 7,722 | 2,147 | 2,264 | 5,928 | 6,205 |

Period-1 bridge: `625 + 171 − 133 − 387 − 259 + 297 = 314`.

## O2 — Backlog compounding

Drivers: Florida reaches target economics, Georgia/Texas launch, and aligned duals and awarded contracts add membership. The 2029 premium is $59.205 billion, within the $53–$60 billion outcome range and excluding acquisitions. Pretax margin reaches 2.84% in 2029, 3.00% in 2030, then fades.

Value: **$141.02 per share**, versus **$100.64 with no net borrowing**.

### Segment and income schedule

| End date | Medicaid | Medicare | Marketplace | Total revenue | Medical cost | G&A | SBC memo | Operating income | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 37,109 | 6,375 | 2,325 | 48,524 | 42,049 | 2,911 | 97 | 1,059 | 192 | 867 | 221 | 646 |
| 2028-11-15 | 42,082 | 7,298 | 2,368 | 54,819 | 47,248 | 3,179 | 110 | 1,568 | 226 | 1,342 | 342 | 1,000 |
| 2029-11-15 | 48,605 | 8,123 | 2,474 | 62,711 | 53,931 | 3,512 | 125 | 2,044 | 264 | 1,780 | 454 | 1,326 |
| 2030-11-15 | 52,161 | 8,998 | 2,573 | 67,528 | 57,994 | 3,714 | 135 | 2,355 | 328 | 2,027 | 517 | 1,510 |
| 2031-11-15 | 55,599 | 9,777 | 2,671 | 72,088 | 61,923 | 3,965 | 144 | 2,509 | 387 | 2,122 | 541 | 1,581 |
| 2032-11-15 | 58,570 | 10,472 | 2,764 | 76,073 | 65,562 | 4,260 | 152 | 2,356 | 431 | 1,924 | 491 | 1,434 |
| 2033-11-15 | 61,217 | 11,052 | 2,856 | 79,585 | 68,764 | 4,576 | 159 | 2,169 | 471 | 1,698 | 433 | 1,265 |
| 2034-11-15 | 63,543 | 11,552 | 2,941 | 82,672 | 71,734 | 4,878 | 165 | 1,827 | 493 | 1,334 | 340 | 994 |
| 2035-11-15 | 65,767 | 11,956 | 3,030 | 85,543 | 74,441 | 5,133 | 171 | 1,588 | 512 | 1,076 | 274 | 802 |
| 2036-11-15 | 67,740 | 12,315 | 3,121 | 88,111 | 76,798 | 5,375 | 176 | 1,426 | 530 | 896 | 228 | 667 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | Fixed/intangibles | Other net operating | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 646 | 175 | 146 | 489 | 381 | 411 | 215 | 5,401 | 2,368 | 790 | 4,182 | 4,378 |
| 2028-11-15 | 1,000 | 192 | 164 | 701 | 410 | 529 | 446 | 6,102 | 2,340 | 1,200 | 4,711 | 4,931 |
| 2029-11-15 | 1,326 | 213 | 182 | 879 | 510 | 663 | 632 | 6,981 | 2,309 | 1,710 | 5,374 | 5,625 |
| 2030-11-15 | 1,510 | 223 | 189 | 536 | 309 | 396 | 1,095 | 7,517 | 2,275 | 2,019 | 5,771 | 6,040 |
| 2031-11-15 | 1,581 | 231 | 202 | 508 | 319 | 390 | 1,173 | 8,024 | 2,247 | 2,338 | 6,160 | 6,448 |
| 2032-11-15 | 1,434 | 243 | 221 | 444 | 276 | 341 | 1,077 | 8,468 | 2,224 | 2,614 | 6,501 | 6,804 |
| 2033-11-15 | 1,265 | 255 | 239 | 391 | 239 | 300 | 951 | 8,859 | 2,208 | 2,853 | 6,801 | 7,119 |
| 2034-11-15 | 994 | 265 | 248 | 344 | 213 | 264 | 718 | 9,203 | 2,191 | 3,066 | 7,065 | 7,395 |
| 2035-11-15 | 802 | 274 | 265 | 320 | 191 | 245 | 545 | 9,522 | 2,183 | 3,257 | 7,310 | 7,651 |
| 2036-11-15 | 667 | 282 | 282 | 286 | 163 | 219 | 438 | 9,808 | 2,183 | 3,420 | 7,530 | 7,881 |

Period-1 bridge: `646 + 175 − 146 − 489 − 381 + 411 = 215`.

## O3 — Policy downsizing

Drivers: Medicaid and Marketplace enrollment contract through 2029, with rate and acuity adjustments preserving positive margins. Capital and working capital are initially released as revenue declines. Growth resumes only after policy implementation stabilizes.

Value: **$88.19 per share**, versus **$71.47 with no net borrowing**.

### Segment and income schedule

| End date | Medicaid | Medicare | Marketplace | Total revenue | Medical cost | G&A | SBC memo | Operating income | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 34,488 | 6,025 | 2,237 | 45,297 | 39,306 | 2,808 | 91 | 845 | 192 | 653 | 166 | 486 |
| 2028-11-15 | 33,315 | 6,195 | 1,997 | 44,000 | 38,085 | 2,728 | 88 | 922 | 217 | 705 | 180 | 525 |
| 2029-11-15 | 32,182 | 6,370 | 1,782 | 42,757 | 36,950 | 2,630 | 86 | 981 | 222 | 759 | 194 | 566 |
| 2030-11-15 | 32,378 | 6,586 | 1,769 | 43,172 | 37,314 | 2,633 | 86 | 1,011 | 241 | 770 | 196 | 573 |
| 2031-11-15 | 33,158 | 6,846 | 1,840 | 44,338 | 38,329 | 2,682 | 89 | 1,055 | 269 | 786 | 200 | 586 |
| 2032-11-15 | 34,238 | 7,168 | 1,910 | 45,895 | 39,741 | 2,777 | 92 | 1,027 | 292 | 735 | 188 | 548 |
| 2033-11-15 | 35,608 | 7,476 | 1,977 | 47,738 | 41,412 | 2,888 | 95 | 994 | 314 | 680 | 173 | 506 |
| 2034-11-15 | 36,961 | 7,760 | 2,042 | 49,542 | 43,043 | 2,997 | 99 | 965 | 326 | 638 | 163 | 476 |
| 2035-11-15 | 38,254 | 8,016 | 2,103 | 51,244 | 44,595 | 3,111 | 102 | 915 | 339 | 576 | 147 | 429 |
| 2036-11-15 | 39,402 | 8,256 | 2,166 | 52,782 | 45,993 | 3,220 | 106 | 867 | 350 | 517 | 132 | 385 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | Fixed/intangibles | Other net operating | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 486 | 163 | 118 | 130 | 120 | 100 | 382 | 5,042 | 2,352 | 529 | 3,871 | 4,052 |
| 2028-11-15 | 525 | 154 | 110 | (144) | (38) | (111) | 641 | 4,898 | 2,308 | 490 | 3,760 | 3,936 |
| 2029-11-15 | 566 | 145 | 107 | (138) | (41) | (106) | 677 | 4,760 | 2,269 | 450 | 3,654 | 3,824 |
| 2030-11-15 | 573 | 142 | 108 | 46 | 61 | 35 | 536 | 4,806 | 2,235 | 511 | 3,689 | 3,862 |
| 2031-11-15 | 586 | 142 | 115 | 130 | 101 | 100 | 481 | 4,935 | 2,208 | 611 | 3,789 | 3,966 |
| 2032-11-15 | 548 | 147 | 124 | 173 | 122 | 133 | 409 | 5,109 | 2,185 | 733 | 3,922 | 4,105 |
| 2033-11-15 | 506 | 153 | 134 | 205 | 136 | 157 | 342 | 5,314 | 2,166 | 870 | 4,080 | 4,270 |
| 2034-11-15 | 476 | 159 | 144 | 201 | 130 | 154 | 314 | 5,515 | 2,151 | 999 | 4,234 | 4,431 |
| 2035-11-15 | 429 | 164 | 154 | 189 | 118 | 145 | 277 | 5,704 | 2,141 | 1,118 | 4,379 | 4,584 |
| 2036-11-15 | 385 | 169 | 169 | 171 | 98 | 131 | 247 | 5,875 | 2,141 | 1,215 | 4,511 | 4,721 |

Period-1 bridge: `486 + 163 − 118 − 130 − 120 + 100 = 382`.

Negative investment and borrowing in 2028–2029 are releases and proportionate debt repayment, not acquisition proceeds.

## O4 — Cost squeeze

Drivers: cost and acuity remain ahead of rates, with losses through 2030 and only gradual repair thereafter. The facility’s interest-coverage covenant and BB−/Ba2 ratings do not support incremental debt in this path, so net borrowing is set to zero. Existing notes are refinanced at progressively higher rates.

Value: **$13.85 per share**. The zero-borrowing value is identical because zero incremental lending is already the central financing assumption.

### Segment and income schedule

| End date | Medicaid | Medicare | Marketplace | Total revenue | Medical cost | G&A | SBC memo | Operating income | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 33,788 | 5,938 | 2,150 | 44,375 | 39,097 | 2,884 | 89 | 104 | 192 | (88) | (23) | (66) |
| 2028-11-15 | 32,837 | 5,923 | 1,919 | 43,123 | 38,017 | 2,846 | 86 | 40 | 245 | (206) | (52) | (153) |
| 2029-11-15 | 31,913 | 5,908 | 1,713 | 41,908 | 36,830 | 2,766 | 84 | 159 | 283 | (124) | (32) | (92) |
| 2030-11-15 | 32,348 | 6,079 | 1,700 | 42,530 | 37,298 | 2,764 | 85 | 286 | 311 | (25) | (6) | (19) |
| 2031-11-15 | 33,402 | 6,365 | 1,768 | 44,009 | 38,512 | 2,817 | 88 | 427 | 330 | 97 | 25 | 73 |
| 2032-11-15 | 34,738 | 6,639 | 1,835 | 45,785 | 40,016 | 2,884 | 92 | 540 | 339 | 201 | 51 | 149 |
| 2033-11-15 | 36,058 | 6,904 | 1,900 | 47,528 | 41,491 | 2,971 | 95 | 633 | 339 | 293 | 75 | 219 |
| 2034-11-15 | 37,320 | 7,146 | 1,962 | 49,188 | 42,886 | 3,050 | 98 | 734 | 339 | 395 | 101 | 294 |
| 2035-11-15 | 38,552 | 7,382 | 2,021 | 50,801 | 44,282 | 3,124 | 102 | 793 | 339 | 453 | 116 | 338 |
| 2036-11-15 | 39,708 | 7,603 | 2,082 | 52,325 | 45,599 | 3,192 | 105 | 855 | 339 | 516 | 131 | 384 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | Fixed/intangibles | Other net operating | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | (66) | 160 | 107 | 28 | 247 | — | (287) | 4,940 | 2,344 | 656 | 3,771 | 4,168 |
| 2028-11-15 | (153) | 151 | 99 | (139) | (33) | — | 71 | 4,800 | 2,292 | 623 | 3,771 | 3,944 |
| 2029-11-15 | (92) | 142 | 96 | (135) | (78) | — | 167 | 4,665 | 2,246 | 545 | 3,771 | 3,685 |
| 2030-11-15 | (19) | 140 | 102 | 69 | 37 | — | (87) | 4,734 | 2,208 | 582 | 3,771 | 3,753 |
| 2031-11-15 | 73 | 141 | 110 | 165 | 84 | — | (145) | 4,899 | 2,177 | 666 | 3,771 | 3,970 |
| 2032-11-15 | 149 | 147 | 119 | 198 | 96 | — | (117) | 5,097 | 2,149 | 762 | 3,771 | 4,237 |
| 2033-11-15 | 219 | 152 | 133 | 194 | 130 | — | (86) | 5,291 | 2,130 | 892 | 3,771 | 4,542 |
| 2034-11-15 | 294 | 157 | 143 | 185 | 120 | — | 4 | 5,475 | 2,116 | 1,012 | 3,771 | 4,832 |
| 2035-11-15 | 338 | 163 | 152 | 179 | 113 | — | 56 | 5,655 | 2,105 | 1,125 | 3,771 | 5,114 |
| 2036-11-15 | 384 | 167 | 167 | 170 | 97 | — | 117 | 5,825 | 2,105 | 1,222 | 3,771 | 5,381 |

Period-1 bridge: `(66) + 160 − 107 − 28 − 247 + 0 = (287)`.

The negative owner cash after accounting profit turns positive reflects required capital reinvestment and the absence of lender funding. Owners fund those shortfalls at `r`, with no new shares.

## O5 — Capital break

The assumed event occurs by June 2028 after medical and reserve losses require capital support and the 2028 notes cannot be refinanced sustainably. There are no dividends, repurchases or other pre-event common receipts. Common recovery is zero [J].

| Period/event | Revenue | Pretax margin | Pretax income | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash/common funding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Through 2027-11-15 | 43,200 | (3.0)% | (1,296) | (330) | (966) | 160 | 130 | 300 | 500 | — | **(1,736)** |
| To June 2028 event | 20,000 | (5.0)% | (1,000) | (255) | (745) | 70 | 50 | (200) | 400 | — | **(925)** |
| Restructuring recovery | — | — | — | — | — | — | — | — | — | — | **0** |

Period-1 bridge: `(966) + 160 − 130 − 300 − 500 + 0 = (1,736)`.

Discounted owner funding plus the $208 million excess asset produces negative $40.89 per share. The reported common value is therefore **$0.00**.

## Terminal economics

The central terminal assumptions deliberately end the excess returns from awarded contracts and aligned D-SNP positions. Research classified those advantages as time-boxed, not structural.

By period 10:

- Segment MCRs converge to approximately 92.5% Medicaid, 92.0% Medicare and 90.0% Marketplace.
- G&A converges to 6.1% of total revenue.
- D&A and capex both converge to 0.32% of revenue.
- Growth converges to 3%.
- Operating capital continues at the filed 17.4904% revenue intensity.
- Terminal-year net borrowing uses the same outcome financing share as the explicit schedule.

CMS projects 2029–2034 national health spending growth of 5.2%, Medicaid spending growth of 5.3%, and longer-term GDP growth near 4%. The lower 3% terminal rate reflects contract rebidding, buyer power and Molina’s lack of a structural moat. [CMS Office of the Actuary, *NHE Projections 2025–34*, pp. 2, 7–8](https://www.cms.gov/files/document/national-health-expenditure-projections-results-presentation.pdf).

| Outcome | Terminal revenue | Pretax margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Terminal owner cash | Reinvestment rate | `g / reinvestment` | Balance-sheet return |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 71,453 | 1.00% | 229 | 229 | 232 | 132 | 364 | 178 | 348 | 41.55% | 7.22% | 7.22% |
| O2 | 90,754 | 1.02% | 290 | 290 | 294 | 168 | 462 | 226 | 451 | 42.26% | 7.10% | 7.10% |
| O3 | 54,366 | 0.98% | 174 | 174 | 176 | 101 | 277 | 135 | 255 | 41.63% | 7.21% | 7.21% |
| O4 | 53,895 | 1.00% | 172 | 172 | 175 | 100 | 275 | — | 129 | 41.85% | 7.17% | 7.17% |

Both return calculations are below `r = 9.56%`; no structural moat is needed to support them. The `g / reinvestment rate` result agrees with NOPAT divided by opening terminal invested capital, subject only to displayed rounding.

Holding the stronger period-5 ratios through period 10 produces values of $206.68, $348.30 and $133.30 for O1–O3. Those are sensitivities, not accepted central values, because they preserve time-boxed contract economics beyond their evidenced end condition. O4’s pre-fade path remains economically impaired and its common value floors at zero.

## Valuation composition

| Outcome | PV of explicit owner cash | PV of terminal value | Excess assets | Equity value | Terminal share of equity |
|---|---:|---:|---:|---:|---:|
| O1 | 3,487 | 2,127 | 208 | 5,822 | 36.5% |
| O2 | 4,437 | 2,758 | 208 | 7,403 | 37.3% |
| O3 | 2,863 | 1,559 | 208 | 4,630 | 33.7% |
| O4 | (268) | 787 | 208 | 727 | 108.2% |
| O5 | Negative pre-event funding | 0 | 208 included in unfloored calculation | Below zero | Not applicable |

The $208 million excess asset is added once and its income is excluded from forecast investment income. Acquisitions and dividends are not separate forecast items. No buyback accretion is used.

No change log is required: this is the first stage assigning per-share values, and no weigh-stage outcome or probability changed.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate repair | 44% | **$110.89** |
| O2 | Backlog compounding | 20% | **$141.02** |
| O3 | Policy downsizing | 22% | **$88.19** |
| O4 | Cost squeeze | 12% | **$13.85** |
| O5 | Capital break | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$98.06** |