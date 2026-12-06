Constants — `r = 0.0498 + 0.0441 = 0.0939` (9.39%): U.S. Treasury nominal 10-year par yield 4.98% on 2026-11-10 ([Daily Treasury Par Yield Curve, 11/10/26 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus Damodaran implied U.S. ERP 4.41% on 2026-11-01, trailing 12 months with adjusted payout ([ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text)); valuation date 2026-11-10; diluted shares 317.7 million; excess assets $558 million; `L = $15,856 debt / $12,809 invested capital = 1.2378796159`; schedules are USD millions except ratios and per-share values.

# HONA model

Figures are classified as sourced facts `[F]`, derived amounts `[D]`, or judgments `[J]`. All linked evidence was retrieved November 10, 2026, by approximately 15:51 CST. Decimal calculations, schedules, discount factors, sensitivities, and the successful `100 × 1.10² = 121` check are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/HONA/HONA-20261110T211346Z-79b6/workings/03-model-dcf.ps1:1).

No new evidence contradicts the weigh-stage outcomes or probabilities, so all four are retained unchanged. The probability-weighted scenario value is **$145.44 per share** `[D]`.

## Starting balance sheet and financing

At September 26, 2026, HONA reported $23,032 million of assets, $25,521 million of liabilities, $15,856 million of debt including current maturities, and $1,558 million of cash. The debt has $1,251 million due in 2028, $1,751 million in 2029, $2,000 million in 2031, and $11,000 million thereafter. The $4 billion revolving facilities were undrawn, have no financial covenants, and price at SOFR plus 0.75%–1.25%, depending on ratings. [F; [Q3 10-Q, balance sheet p.6 and Note 9 pp.16–18](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)]

Invested capital is constructed as:

\[
23{,}032\ assets-558\ excess\ cash-9{,}665\ noninterest\ liabilities=12{,}809
\]

Thus the policy-required financing share is:

\[
L=15{,}856/12{,}809=123.78796159\%
\]

This unusually exceeds 100% because the spin loaded debt onto an operating book with negative common equity. Applying it mechanically means incremental borrowing exceeds incremental investment, increasing modeled equity cash flow. It is not a claim that lenders have promised to finance 123.8% of every future investment. Management instead targets medium-term leverage of 2.5× and investment-grade ratings. [F; [Investor Day slides 120–121](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a)] The required zero-net-borrowing values are therefore economically important sensitivities.

Starting operating balances `[D]` are:

| Balance | P0 |
|---|---:|
| Operating NWC | 2,751 |
| PP&E | 2,318 |
| Intangibles | 2,239 |
| Goodwill | 3,035 |
| Other net operating assets | 2,466 |
| Invested capital | 12,809 |
| Debt | 15,856 |

Operating NWC excludes cash and interest-bearing debt and removes the identified environmental and interest accruals from operating accrued liabilities. PP&E, intangibles, goodwill, and the underlying current-account inputs come from the Q3 balance sheet. [F/D; [Q3 10-Q pp.6, 16, and 28](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)]

## Historical anchors and assumption register

The selected reinvestment ratios span the filed history and the current capacity program rather than extrapolating the TTM working-capital release.

| Period | Segment-profit margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 predecessor | 27.67% | 2.52% | 2.58% | U | U |
| 2022 predecessor | 27.29% | 2.36% | 2.08% | U | U |
| 2023 | 27.37% | 2.19% | 2.81% | 1.21% | 0.53% |
| 2024 | 24.01% | 2.24% | 3.16% | 3.02% | 0.48% |
| 2025 | 23.47% | 2.37% | 2.90% | (2.05)% | 0.48% |
| TTM Sep. 2026 | 22.63% | 2.57% | 3.11% | (0.34)% | 0.61% |

Sources: audited 2023–2025 statements and segment tables, plus the latest interim filing. [F/D; [Information Statement, MD&A and segment information pp.116–133](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm); [Q3 10-Q cash-flow and segment tables pp.7 and 30–32](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)]

TTM starting segment revenue is ES $7,212 million, E&PS $5,610 million, and CS $5,204 million `[D]`.

| Assumption | Definition and selected value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Segment growth | O1 ES/E&PS/CS P1–P10: `7,8,7.5,7,6.5,5.5,4.8,4.2,3.7,3.2%` / `9,10,9,8,7,6,5.2,4.6,4,3.5%` / `7,9,8.5,8,7.5,6.5,5.7,5,4.4,3.8%` `[J]` | O1 | 6%–8% 2025–2030 target, growing backlog and orders, and supplier remedies. |
| Segment growth | O2: ES `5→2.9%`; E&PS `6→2.9%`; CS `4→2.8%` `[J]` | O2 | Partial supply repair but continuing capacity and mix costs. |
| Segment growth | O3: initial 2%–3%, contraction through P6, then 0%–2% recovery `[J]` | O3 | Represents lasting program losses without insolvency. |
| Segment margins | O1 ES 30.0%→32.0%→30.8%; E&PS 15.0%→23.5%→23.0%; CS 28.0%→30.0%→29.0% `[J]` | O1 | Anchored to 2023–2026 segment history and the >$6.5 billion 2030 target. |
| Segment margins | O2 ES 29.5%→30.3%→29.2%; E&PS 14.0%→18.7%→18.0%; CS 27.5%→28.3%→27.4% `[J]` | O2 | Improvement remains below O1 because redundancy, OE/defense mix, and stand-alone costs persist. |
| Segment margins | O3 ES 28%→22%→24%; E&PS 11%→5%→9%; CS 26%→20%→24% `[J]` | O3 | E&PS history demonstrates downside sensitivity; later recovery retains installed-base cash flow. |
| Corporate cost | 0.9%→0.7% of revenue O1; 0.9% O2; 1.0%→1.5%→1.2% O3 `[J]` | O1–O3 | Stand-alone public-company cost is still emerging. |
| D&A | 2.7%–3.0% of revenue O1/O2; 2.5%–2.9% O3 `[J]` | O1–O3 | Filed range was 2.19%–2.57%; early capacity additions lift depreciation. |
| Capex | O1 3.7%, 4.0%, 3.8%, 3.3%, then 3.0%; O2 3.8%, 4.2%, 4.0%, 3.7%, then fades to 3.0%; O3 3.5% falling to 1.8%, then 2.5% `[J]` | O1–O3 | 2026 guidance is about $650 million; Tempe and supply investments raise early requirements. Historical capex was $387/$488/$504 million in 2023–2025. [Information Statement p.133](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm) |
| NWC | Ending NWC/revenue: O1 16.0%→14.0%; O2 16.5%→16.0%; O3 17.0%→20.0%→18.0% `[J]` | O1–O3 | Starting ratio is 15.26%; 9M26 absorbed $940 million as inventory and receivables increased. |
| SBC | 0.61% of revenue, expensed and never added back `[D/J]` | O1–O3 | TTM ratio; Q3 expense was $28 million. [Q3 10-Q p.32](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) |
| Acquisition amortization | 0.50% of revenue `[J]` | O1–O3 | Close to the TTM rate; Q3 was $28 million. |
| Environmental expense | O1 $100 million annually; O2 $100–$120 million; O3 $120–$250 million `[J]` | O1–O3 | Accrual is $815 million; possible aggregate liability is two to three times the accrual. [Q3 10-Q Note 16 p.28](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) |
| Transaction expense | $150 million P1, $50 million P2, then zero `[J]` | O1–O3 | Q3 expense was $18 million but 9M expense remained $540 million. |
| Trademark | $225 million P1–P4, $150 million P5, then zero `[D/J]` | O1–O3 | $1.125 billion payable over five years in $18.75 million monthly installments. [Q3 10-Q related-party note p.13](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) |
| Pension | $150 million pretax noncash income annually; its after-tax common portion is removed in other reinvestment `[J]` | O1–O3 | Q3 pension income was $76 million; the filing warns that it is assumption-sensitive. |
| Other reinvestment | After-tax pension adjustment plus 0.2%–0.6% of revenue O1, 0.4%–0.9% O2, and 1.0%–2.5% O3 `[J]` | O1–O3 | Supplier tooling, insourcing, remediation, and program cash not captured in reported capex; uncertainty is high. |
| Interest rate | O1 5.05%→5.35%; O2 5.05%→6.00%; O3 5.50%→8.00% on opening debt `[J]` | O1–O3 | Existing coupons range from 3.90% to 5.852%; current guidance is approximately $0.8 billion interest. Revolvers price at SOFR+0.75%–1.25%. [Q3 10-Q Note 9](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) |
| Tax | 19% O1/O2 and 20% O3; no tax benefit on losses `[J]` | O1–O3 | Q3 effective rate was 18.2%; guidance was 18%–19%. |
| NCI | 1.7% of positive consolidated net income `[D/J]` | O1–O3 | 9M26 NCI was $29 million on $1,635 million consolidated net income. |
| Financing | Net borrowing = `L × net investment`; debt rolls forward; interest is on opening debt `[D]` | O1–O3 | Required policy treatment. Zero-borrowing sensitivity shown separately. |
| Terminal growth | O1 2.75%; O2 2.25%; O3 1.00% `[J]` | As shown | Mature nominal growth judgments below the current 10-year Treasury yield; no outcome relies on perpetual 6%–8% growth. |
| Shares and assets | 317.7 million shares held constant; $558 million excess assets added once; no excess-cash income `[D/J]` | All | Q3 diluted denominator and research-stage excess-cash judgment. |

Management’s primary target evidence is 6%–8% organic sales CAGR from normalized 2025 sales of $17.7 billion, adjusted EBIT above $6.5 billion, and FCF above $4.0 billion by 2030. [F; [Investor Day slides 115–120](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a)] Current evidence is more restrained: 2026 organic growth guidance is 4%–5%, adjusted EBIT guidance $4.375–$4.425 billion, and second-half FCF guidance $1.2–$1.4 billion. [F; [Q3 results release pp.1–2](https://investor.honeywellaerospace.com/static-files/2c399e10-fcd9-4db8-9716-cd71d79567e8)]

## Period 1 construction

P1 runs from November 11, 2026 through November 10, 2027. It contains 51 remaining days of 2026, 273 days through Q3 2027, and 41 days of Q4 2027. The first component uses 2026 guidance; because no quarterly 2027 guidance exists, the two 2027 components are the residual annualized outcome path.

| Outcome/component | Revenue | Adjusted EBIT | Margin | Capex | D&A |
|---|---:|---:|---:|---:|---:|
| O1: remaining Q4 2026 | 2,584 | 615 | 23.79% | 91 | 68 |
| O1: Q1–Q3 2027 | 14,620 | 3,479 | 23.80% | 545 | 396 |
| O1: first 41 days Q4 2027 | 2,196 | 523 | 23.80% | 82 | 59 |
| **O1 P1** | **19,400** | **4,617** | **23.80%** | **718** | **524** |
| O2: remaining Q4 2026 | 2,584 | 615 | 23.79% | 91 | 68 |
| O2: Q1–Q3 2027 | 14,212 | 3,277 | 23.06% | 546 | 385 |
| O2: first 41 days Q4 2027 | 2,134 | 492 | 23.06% | 82 | 58 |
| **O2 P1** | **18,931** | **4,384** | **23.16%** | **719** | **511** |
| O3: remaining Q4 2026 | 2,584 | 615 | 23.79% | 91 | 68 |
| O3: Q1–Q3 2027 | 13,801 | 2,861 | 20.73% | 483 | 374 |
| O3: first 41 days Q4 2027 | 2,073 | 430 | 20.73% | 72 | 56 |
| **O3 P1** | **18,459** | **3,905** | **21.15%** | **646** | **498** |

Required comparison:

| Metric | O1 | O2 | O3 | Company guidance/current anchor | Latest quarter annualized, excluding identified one-off | P1 target or signed contract |
|---|---:|---:|---:|---|---:|---|
| Revenue | 19,400 | 18,931 | 18,459 | 4%–5% organic; $18,497 derived midpoint from $17.7B normalized base | 18,576 | No quantified P1 contract; $20B awards are lifetime value |
| Adjusted EBIT margin | 23.80% | 23.16% | 21.15% | About 23.79% derived from $4.4B/$18.497B | 23.92% after removing the Q3 $50M tariff benefit | 2030 target, not P1 |
| Capex | 718 | 719 | 646 | About 650 | 672 | Tempe is a multi-year facility expected in late 2028 |
| D&A | 524 | 511 | 498 | No guidance | 488 | None |
| Tax rate | 19.0% | 19.0% | 20.0% | 18%–19% | 18.2% | None |

The Q3 run rate uses revenue of $4,644 million; adjusted EBIT of $1,161 million less the disclosed $50 million tariff benefit; Q3 capex of $168 million; D&A of $94 million plus $28 million acquisition amortization; and the 18.2% tax rate. [F/D; [Q3 release pp.1–2](https://investor.honeywellaerospace.com/static-files/2c399e10-fcd9-4db8-9716-cd71d79567e8); [Q3 10-Q pp.16, 30–32](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)]

Justifications required by the deviation tests:

- O1 revenue is 4.9% and O2 revenue 2.4% above the derived 2026 midpoint because P1 is predominantly 2027. Management says qualified sources and supplier actions position the company for stronger 2027 output, while only O1 assumes substantial closure of the supplier gap. [Company supply-chain FAQ, questions on 2027 output](https://investor.honeywellaerospace.com/news-releases/news-release-details/hona-investor-horizons-supply-chain-frequently-asked-investor)
- O1/O2 capex is about 10.4%/10.7% above 2026 guidance because supplier tooling, multi-sourcing, insourcing, and Tempe spending extend into 2027.
- O3’s margin is more than 10% below both guidance and the adjusted Q3 run rate because this outcome specifically assumes recurring delivery and program failures rather than normal operating leverage.

No interim balance sheet exists for September 27–November 10. The September 26 balance sheet is therefore carried to the valuation date `[J]`; cash generated or spent before November 11 is neither counted as a future receipt nor added to excess assets. This is a valuation-date limitation.

# O1 — Installed-base unlock

The supplier gap closes through P3–P4, E&PS recovers, and the P5 observation satisfies the 2030 economic architecture. P1–P4 remain provisionally classified O2 because the partition rule does not confirm O1 until the P5 test.

Income schedule:

| P/end | ES rev. | E&PS rev. | CS rev. | Revenue | Adj. EBIT | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 7,717 | 6,115 | 5,568 | 19,400 | 4,617 | 4,076 | 801 | 3,276 | 622 | 45 | 2,608 |
| 2 / 2028-11-10 | 8,334 | 6,726 | 6,069 | 21,130 | 5,311 | 4,851 | 875 | 3,976 | 756 | 55 | 3,166 |
| 3 / 2029-11-10 | 8,959 | 7,332 | 6,585 | 22,876 | 6,015 | 5,586 | 957 | 4,629 | 880 | 64 | 3,686 |
| 4 / 2030-11-10 | 9,586 | 7,918 | 7,112 | 24,617 | 6,723 | 6,275 | 996 | 5,279 | 1,003 | 73 | 4,203 |
| 5 / 2031-11-10 | 10,210 | 8,473 | 7,646 | 26,328 | 7,325 | 6,933 | 1,026 | 5,907 | 1,122 | 81 | 4,703 |
| 6 / 2032-11-10 | 10,771 | 8,981 | 8,143 | 27,895 | 7,783 | 7,524 | 1,050 | 6,474 | 1,230 | 89 | 5,155 |
| 7 / 2033-11-10 | 11,288 | 9,448 | 8,607 | 29,343 | 8,135 | 7,860 | 1,071 | 6,788 | 1,290 | 93 | 5,405 |
| 8 / 2034-11-10 | 11,762 | 9,883 | 9,037 | 30,682 | 8,443 | 8,153 | 1,097 | 7,056 | 1,341 | 97 | 5,618 |
| 9 / 2035-11-10 | 12,197 | 10,278 | 9,435 | 31,910 | 8,717 | 8,413 | 1,124 | 7,289 | 1,385 | 100 | 5,804 |
| 10 / 2036-11-10 | 12,588 | 10,638 | 9,793 | 33,018 | 8,933 | 8,616 | 1,153 | 7,463 | 1,418 | 103 | 5,942 |

For every operating outcome:

\[
EBIT=Adjusted\ EBIT-0.5\%\ revenue\ amortization-0.61\%\ revenue\ SBC-environment-transaction-trademark+pension
\]

Owner-cash bridge and discounting:

| P | NI common | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,608 | 524 | 718 | 353 | 236 | 969 | 2,794 | 1.093900 | 2,555 |
| 2 | 3,166 | 613 | 845 | 382 | 246 | 1,066 | 3,371 | 1.196617 | 2,817 |
| 3 | 3,686 | 686 | 869 | 174 | 234 | 731 | 3,826 | 1.308980 | 2,923 |
| 4 | 4,203 | 739 | 812 | 155 | 218 | 554 | 4,309 | 1.431893 | 3,010 |
| 5 | 4,703 | 764 | 790 | 134 | 198 | 444 | 4,789 | 1.566347 | 3,057 |
| 6 | 5,155 | 781 | 837 | 96 | 175 | 404 | 5,232 | 1.713428 | 3,054 |
| 7 | 5,405 | 792 | 880 | 122 | 178 | 480 | 5,497 | 1.874318 | 2,933 |
| 8 | 5,618 | 828 | 920 | 129 | 181 | 497 | 5,714 | 2.050317 | 2,787 |
| 9 | 5,804 | 862 | 957 | 172 | 183 | 558 | 5,911 | 2.242842 | 2,636 |
| 10 | 5,942 | 891 | 991 | 155 | 185 | 544 | 6,047 | 2.453444 | 2,465 |

Operating balance sheet:

| P | NWC | PP&E | Intangibles | Goodwill | Other net operating assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|
| P0 | 2,751 | 2,318 | 2,239 | 3,035 | 2,466 | 12,809 | 15,856 |
| 1 | 3,104 | 2,542 | 2,209 | 3,035 | 2,702 | 13,592 | 16,825 |
| 2 | 3,486 | 2,808 | 2,175 | 3,035 | 2,948 | 14,453 | 17,891 |
| 3 | 3,660 | 3,049 | 2,118 | 3,035 | 3,182 | 15,044 | 18,622 |
| 4 | 3,816 | 3,215 | 2,026 | 3,035 | 3,400 | 15,491 | 19,176 |
| 5 | 3,949 | 3,349 | 1,918 | 3,035 | 3,598 | 15,849 | 19,619 |
| 6 | 4,045 | 3,508 | 1,814 | 3,035 | 3,773 | 16,176 | 20,023 |
| 7 | 4,167 | 3,693 | 1,718 | 3,035 | 3,952 | 16,564 | 20,504 |
| 8 | 4,295 | 3,886 | 1,616 | 3,035 | 4,132 | 16,965 | 21,001 |
| 9 | 4,467 | 4,087 | 1,511 | 3,035 | 4,316 | 17,416 | 21,559 |
| 10 | 4,623 | 4,295 | 1,402 | 3,035 | 4,501 | 17,856 | 22,103 |

Partition-rule tests; the final four columns are O1/O2/O3/O4 pass flags:

| P | Gap closed % | Past-due growth % | Multi-source % | Aftermarket OK | Revenue | Adj. EBIT | FCF proxy | Franchise/default | Pass flags |
|---|---:|---:|---:|---:|---:|---:|---:|---|---|
| 1 | 35 | 5 | 38 | 0 | 19,400 | 4,617 | 1,989 | 0 / 0 | 0/1/0/0 |
| 2 | 60 | 0 | 45 | 0 | 21,130 | 5,311 | 2,489 | 0 / 0 | 0/1/0/0 |
| 3 | 80 | (5) | 50 | 1 | 22,876 | 6,015 | 3,299 | 0 / 0 | 0/1/0/0 |
| 4 | 90 | (7) | 55 | 1 | 24,617 | 6,723 | 3,979 | 0 / 0 | 0/1/0/0 |
| 5 | 95 | (8) | 58 | 1 | 26,328 | 7,325 | 4,587 | 0 / 0 | **1/0/0/0** |
| 6 | 95 | (5) | 60 | 1 | 27,895 | 7,783 | 5,087 | 0 / 0 | **1/0/0/0** |
| 7 | 95 | (3) | 62 | 1 | 29,343 | 8,135 | 5,290 | 0 / 0 | **1/0/0/0** |
| 8 | 95 | (2) | 63 | 1 | 30,682 | 8,443 | 5,501 | 0 / 0 | **1/0/0/0** |
| 9 | 95 | 0 | 64 | 1 | 31,910 | 8,717 | 5,648 | 0 / 0 | **1/0/0/0** |
| 10 | 95 | 0 | 65 | 1 | 33,018 | 8,933 | 5,806 | 0 / 0 | **1/0/0/0** |

The P4 forecast narrowly misses the $4 billion FCF proxy; P5 is the first period in which every O1 condition passes. It does not satisfy another final outcome once the prescribed P5 observation becomes available.

Terminal and valuation:

| Terminal item | O1 |
|---|---:|
| Growth | 2.75% |
| Revenue | 33,926 |
| Adjusted EBIT / margin | 9,178 / 27.05% |
| EBIT | 8,852 |
| NI common | 6,106 |
| D&A / capex | 916 / 1,018 |
| NWC / WC investment | 4,750 / 127 |
| Other reinvestment | 187 |
| Net investment / net borrowing | 416 / 515 |
| Owner cash | 6,205 |
| NOPAT / invested capital | 7,170 / 18,272 |
| Reinvestment rate | 5.81% |
| Implied RONIC `g/reinvestment rate` | 47.38% |
| Balance-sheet incremental return | 45.85% |
| Terminal value / PV | 93,454 / 38,091 |

The terminal return exceeds `r`. It rests on the research-stage structural moats—certified platform switching costs, regulatory approvals, efficient scale, and proprietary installed-base service distribution. No terminal premium is assigned to time-boxed patents or the Honeywell trademark licence.

O1 value:

- PV of P1–P10 cash flows: $28,235 million.
- PV of terminal value: $38,091 million.
- Excess assets: $558 million.
- Equity value: $66,884 million.
- **Per share: $210.53.**
- With net borrowing set to zero: **$194.83**.
- Ratios held from pre-fade P4 onward: **$209.19**.
- At `r−100 bp`: **$249.95**; at `r+100 bp`: **$181.50**.

# O2 — Costly capacity

Supply improves, but the company does not fully convert demand into the target FCF economics. The partition remains O2 in every period.

Income schedule:

| P/end | ES rev. | E&PS rev. | CS rev. | Revenue | Adj. EBIT | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 7,573 | 5,947 | 5,412 | 18,931 | 4,384 | 3,849 | 801 | 3,049 | 579 | 42 | 2,427 |
| 2 / 2028-11-10 | 7,989 | 6,333 | 5,683 | 20,005 | 4,778 | 4,321 | 888 | 3,433 | 652 | 47 | 2,734 |
| 3 / 2029-11-10 | 8,389 | 6,681 | 5,967 | 21,037 | 5,151 | 4,722 | 987 | 3,735 | 710 | 51 | 2,974 |
| 4 / 2030-11-10 | 8,766 | 7,016 | 6,235 | 22,017 | 5,479 | 5,040 | 1,081 | 3,958 | 752 | 55 | 3,152 |
| 5 / 2031-11-10 | 9,161 | 7,331 | 6,485 | 22,977 | 5,751 | 5,376 | 1,171 | 4,205 | 799 | 58 | 3,348 |
| 6 / 2032-11-10 | 9,527 | 7,624 | 6,731 | 23,883 | 5,967 | 5,732 | 1,205 | 4,527 | 860 | 62 | 3,604 |
| 7 / 2033-11-10 | 9,879 | 7,907 | 6,967 | 24,753 | 6,143 | 5,898 | 1,236 | 4,662 | 886 | 64 | 3,712 |
| 8 / 2034-11-10 | 10,215 | 8,175 | 7,190 | 25,581 | 6,297 | 6,043 | 1,265 | 4,778 | 908 | 66 | 3,804 |
| 9 / 2035-11-10 | 10,532 | 8,429 | 7,405 | 26,366 | 6,437 | 6,174 | 1,297 | 4,878 | 927 | 67 | 3,884 |
| 10 / 2036-11-10 | 10,837 | 8,673 | 7,613 | 27,124 | 6,568 | 6,296 | 1,328 | 4,968 | 944 | 68 | 3,956 |

Owner-cash bridge:

| P | NI common | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,427 | 511 | 719 | 373 | 271 | 1,054 | 2,630 | 1.093900 | 2,404 |
| 2 | 2,734 | 580 | 840 | 277 | 299 | 1,036 | 2,933 | 1.196617 | 2,451 |
| 3 | 2,974 | 631 | 841 | 175 | 309 | 860 | 3,139 | 1.308980 | 2,398 |
| 4 | 3,152 | 661 | 815 | 123 | 296 | 708 | 3,288 | 1.431893 | 2,296 |
| 5 | 3,348 | 666 | 781 | 92 | 257 | 575 | 3,459 | 1.566347 | 2,208 |
| 6 | 3,604 | 669 | 764 | 78 | 239 | 510 | 3,702 | 1.713428 | 2,161 |
| 7 | 3,712 | 668 | 743 | 91 | 218 | 476 | 3,803 | 1.874318 | 2,029 |
| 8 | 3,804 | 691 | 767 | 132 | 222 | 533 | 3,907 | 2.050317 | 1,906 |
| 9 | 3,884 | 712 | 791 | 126 | 225 | 532 | 3,986 | 2.242842 | 1,777 |
| 10 | 3,956 | 732 | 814 | 121 | 228 | 533 | 4,058 | 2.453444 | 1,654 |

Operating balance sheet:

| P | NWC | PP&E | Intangibles | Goodwill | Other net operating assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|
| P0 | 2,751 | 2,318 | 2,239 | 3,035 | 2,466 | 12,809 | 15,856 |
| 1 | 3,124 | 2,551 | 2,214 | 3,035 | 2,737 | 13,661 | 16,910 |
| 2 | 3,401 | 2,833 | 2,192 | 3,035 | 3,036 | 14,498 | 17,946 |
| 3 | 3,576 | 3,085 | 2,150 | 3,035 | 3,345 | 15,192 | 18,806 |
| 4 | 3,699 | 3,300 | 2,090 | 3,035 | 3,641 | 15,764 | 19,514 |
| 5 | 3,791 | 3,486 | 2,019 | 3,035 | 3,898 | 16,229 | 20,089 |
| 6 | 3,869 | 3,658 | 1,942 | 3,035 | 4,137 | 16,641 | 20,600 |
| 7 | 3,960 | 3,814 | 1,860 | 3,035 | 4,355 | 17,025 | 21,075 |
| 8 | 4,093 | 3,975 | 1,776 | 3,035 | 4,577 | 17,456 | 21,609 |
| 9 | 4,219 | 4,141 | 1,689 | 3,035 | 4,802 | 17,886 | 22,141 |
| 10 | 4,340 | 4,312 | 1,599 | 3,035 | 5,030 | 18,316 | 22,673 |

Partition tests:

| P | Gap % | Past-due % | Multi-source % | Aftermarket OK | Revenue | Adj. EBIT | FCF proxy | Franchise/default | Pass flags O1/O2/O3/O4 |
|---|---:|---:|---:|---:|---:|---:|---:|---|---|
| 1 | 30 | 8 | 36 | 0 | 18,931 | 4,384 | 1,733 | 0/0 | 0/1/0/0 |
| 2 | 45 | 5 | 42 | 0 | 20,005 | 4,778 | 2,066 | 0/0 | 0/1/0/0 |
| 3 | 60 | 3 | 48 | 0 | 21,037 | 5,151 | 2,459 | 0/0 | 0/1/0/0 |
| 4 | 70 | 1 | 52 | 1 | 22,017 | 5,479 | 2,768 | 0/0 | 0/1/0/0 |
| 5 | 75 | 0 | 55 | 1 | 22,977 | 5,751 | 3,082 | 0/0 | 0/1/0/0 |
| 6 | 80 | 0 | 57 | 1 | 23,883 | 5,967 | 3,400 | 0/0 | 0/1/0/0 |
| 7 | 82 | (1) | 59 | 1 | 24,753 | 6,143 | 3,543 | 0/0 | 0/1/0/0 |
| 8 | 84 | (1) | 60 | 1 | 25,581 | 6,297 | 3,595 | 0/0 | 0/1/0/0 |
| 9 | 85 | 0 | 61 | 1 | 26,366 | 6,437 | 3,682 | 0/0 | 0/1/0/0 |
| 10 | 85 | 0 | 62 | 1 | 27,124 | 6,568 | 3,759 | 0/0 | 0/1/0/0 |

Later adjusted EBIT reaches the nominal target, but the P5 target timing and $4 billion FCF condition fail, so the residual O2 rule continues to apply.

Terminal and valuation:

| Terminal item | O2 |
|---|---:|
| Growth | 2.25% |
| Revenue | 27,734 |
| Adjusted EBIT / margin | 6,715 / 24.21% |
| EBIT / NI common | 6,437 / 4,042 |
| D&A / capex | 749 / 832 |
| NWC / WC investment | 4,437 / 98 |
| Other reinvestment | 230 |
| Net investment / borrowing | 411 / 509 |
| Owner cash | 4,140 |
| NOPAT / invested capital | 5,214 / 18,728 |
| Reinvestment rate | 7.89% |
| Implied RONIC / balance-sheet return | 28.53% / 27.77% |
| Terminal value / PV | 57,988 / 23,635 |

O2’s terminal return above `r` relies on the same structural platform, regulatory, efficient-scale, and service-distribution moats, but less of their benefit reaches owners than in O1.

- PV P1–P10: $21,284 million.
- PV terminal: $23,635 million.
- Excess assets: $558 million.
- Equity value: $45,478 million.
- **Per share: $143.15.**
- Zero net borrowing: **$128.22**.
- Pre-fade P4 ratios held: **$144.44**.
- `r−100 bp`: **$166.85**; `r+100 bp`: **$125.28**.

# O3 — Franchise erosion

Recurring delivery and program failures trigger the franchise test in P4. O2 is the provisional classification through P3; the forecast then moves exclusively to O3.

Income schedule:

| P/end | ES rev. | E&PS rev. | CS rev. | Revenue | Adj. EBIT | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 7,428 | 5,722 | 5,308 | 18,459 | 3,905 | 3,355 | 872 | 2,483 | 497 | 34 | 1,953 |
| 2 / 2028-11-10 | 7,503 | 5,722 | 5,308 | 18,533 | 3,721 | 3,240 | 1,016 | 2,224 | 445 | 30 | 1,749 |
| 3 / 2029-11-10 | 7,353 | 5,551 | 5,202 | 18,105 | 3,261 | 2,785 | 1,152 | 1,634 | 327 | 22 | 1,285 |
| 4 / 2030-11-10 | 7,058 | 5,273 | 4,994 | 17,325 | 2,763 | 2,246 | 1,285 | 961 | 192 | 13 | 756 |
| 5 / 2031-11-10 | 6,847 | 5,062 | 4,844 | 16,753 | 2,494 | 2,058 | 1,415 | 642 | 128 | 9 | 505 |
| 6 / 2032-11-10 | 6,778 | 4,961 | 4,796 | 16,535 | 2,450 | 2,192 | 1,535 | 657 | 131 | 9 | 516 |
| 7 / 2033-11-10 | 6,778 | 4,961 | 4,796 | 16,535 | 2,582 | 2,348 | 1,544 | 804 | 161 | 11 | 632 |
| 8 / 2034-11-10 | 6,846 | 4,986 | 4,820 | 16,651 | 2,751 | 2,536 | 1,562 | 974 | 195 | 13 | 766 |
| 9 / 2035-11-10 | 6,949 | 5,036 | 4,868 | 16,852 | 2,936 | 2,739 | 1,583 | 1,157 | 231 | 16 | 910 |
| 10 / 2036-11-10 | 7,088 | 5,111 | 4,941 | 17,140 | 3,141 | 2,951 | 1,613 | 1,338 | 268 | 18 | 1,052 |

Owner-cash bridge:

| P | NI common | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,953 | 498 | 646 | 387 | 339 | 1,082 | 2,161 | 1.093900 | 1,975 |
| 2 | 1,749 | 519 | 556 | 198 | 396 | 781 | 1,899 | 1.196617 | 1,587 |
| 3 | 1,285 | 525 | 453 | 104 | 480 | 633 | 1,406 | 1.308980 | 1,074 |
| 4 | 756 | 502 | 347 | 25 | 551 | 520 | 856 | 1.431893 | 598 |
| 5 | 505 | 469 | 302 | (114) | 537 | 315 | 566 | 1.566347 | 361 |
| 6 | 516 | 446 | 298 | (209) | 449 | 112 | 538 | 1.713428 | 314 |
| 7 | 632 | 430 | 331 | (83) | 366 | 228 | 676 | 1.874318 | 361 |
| 8 | 766 | 416 | 366 | (62) | 318 | 255 | 815 | 2.050317 | 397 |
| 9 | 910 | 421 | 404 | 36 | 286 | 378 | 982 | 2.242842 | 438 |
| 10 | 1,052 | 428 | 428 | 52 | 289 | 422 | 1,133 | 2.453444 | 462 |

Operating balance sheet:

| P | NWC | PP&E | Intangibles | Goodwill | Other net operating assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|
| P0 | 2,751 | 2,318 | 2,239 | 3,035 | 2,466 | 12,809 | 15,856 |
| 1 | 3,138 | 2,504 | 2,201 | 3,035 | 2,805 | 13,683 | 16,938 |
| 2 | 3,336 | 2,609 | 2,133 | 3,035 | 3,201 | 14,314 | 17,719 |
| 3 | 3,440 | 2,634 | 2,036 | 3,035 | 3,681 | 14,826 | 18,352 |
| 4 | 3,465 | 2,592 | 1,921 | 3,035 | 4,233 | 15,246 | 18,873 |
| 5 | 3,351 | 2,537 | 1,809 | 3,035 | 4,769 | 15,501 | 19,188 |
| 6 | 3,142 | 2,492 | 1,705 | 3,035 | 5,218 | 15,592 | 19,301 |
| 7 | 3,059 | 2,482 | 1,616 | 3,035 | 5,584 | 15,776 | 19,528 |
| 8 | 2,997 | 2,507 | 1,541 | 3,035 | 5,902 | 15,982 | 19,784 |
| 9 | 3,033 | 2,558 | 1,473 | 3,035 | 6,188 | 16,288 | 20,162 |
| 10 | 3,085 | 2,622 | 1,409 | 3,035 | 6,478 | 16,629 | 20,584 |

Partition tests:

| P | Gap % | Past-due % | Multi-source % | Aftermarket OK | Revenue | Adj. EBIT | FCF proxy | Franchise/default | Pass flags O1/O2/O3/O4 |
|---|---:|---:|---:|---:|---:|---:|---:|---|---|
| 1 | 20 | 10 | 35 | 0 | 18,459 | 3,905 | 1,225 | 0/0 | 0/1/0/0 |
| 2 | 25 | 15 | 38 | 0 | 18,533 | 3,721 | 1,261 | 0/0 | 0/1/0/0 |
| 3 | 20 | 20 | 40 | 0 | 18,105 | 3,261 | 906 | 0/0 | 0/1/0/0 |
| 4 | 15 | 25 | 42 | 0 | 17,325 | 2,763 | 454 | 1/0 | **0/0/1/0** |
| 5 | 15 | 20 | 44 | 0 | 16,753 | 2,494 | 361 | 1/0 | **0/0/1/0** |
| 6 | 20 | 15 | 45 | 0 | 16,535 | 2,450 | 535 | 1/0 | **0/0/1/0** |
| 7 | 25 | 10 | 46 | 0 | 16,535 | 2,582 | 560 | 1/0 | **0/0/1/0** |
| 8 | 30 | 5 | 47 | 0 | 16,651 | 2,751 | 674 | 1/0 | **0/0/1/0** |
| 9 | 35 | 3 | 48 | 0 | 16,852 | 2,936 | 722 | 1/0 | **0/0/1/0** |
| 10 | 40 | 2 | 49 | 0 | 17,140 | 3,141 | 834 | 1/0 | **0/0/1/0** |

Terminal and valuation:

| Terminal item | O3 |
|---|---:|
| Growth | 1.00% |
| Revenue | 17,311 |
| Adjusted EBIT / margin | 3,173 / 18.33% |
| EBIT / NI common | 2,980 / 1,049 |
| D&A / capex | 433 / 433 |
| NWC / WC investment | 3,116 / 31 |
| Other reinvestment | 291 |
| Net investment / borrowing | 322 / 398 |
| Owner cash | 1,125 |
| NOPAT / invested capital | 2,384 / 16,951 |
| Reinvestment rate | 13.50% |
| Implied RONIC / balance-sheet return | 7.41% / 7.33% |
| Terminal value / PV | 13,413 / 5,467 |

The terminal return is below `r`; no continuing excess return is attributed to the moats after franchise erosion.

- PV P1–P10: $7,573 million.
- PV terminal: $5,467 million.
- Excess assets: $558 million.
- Equity value: $13,598 million.
- **Per share: $42.78.**
- Zero net borrowing: **$33.54**.
- Pre-fade P4 ratios held: **$34.32**.
- `r−100 bp`: **$47.85**; `r+100 bp`: **$38.81**.

# O4 — Restructuring

O4 is valued on its credit mechanism rather than an operating statement. The representative path assumes no ordinary refinancing at the 2028 and 2029 maturity tests. Current owners receive the declared $0.40 dividend, then are assumed under the policy to fund the unrefinanced principal shortfalls; common recovery is zero `[J]`.

| P/end | Common receipt/(funding) | Default flag | O4 pass |
|---|---:|---:|---:|
| 1 / 2027-11-10 | 126.8 | 0 | 0 |
| 2 / 2028-11-10 | (1,251.0) | 1 | 1 |
| 3 / 2029-11-10 | (1,751.0) | 1 | 1 |
| 4 / 2030-11-10 | 0 | 1 | 1 |
| 5 / 2031-11-10 | 0 | 1 | 1 |
| 6 / 2032-11-10 | 0 | 1 | 1 |
| 7 / 2033-11-10 | 0 | 1 | 1 |
| 8 / 2034-11-10 | 0 | 1 | 1 |
| 9 / 2035-11-10 | 0 | 1 | 1 |
| 10 / 2036-11-10 | 0 | 1 | 1 |

The $126.8 million receipt is the declared $0.40 dividend on approximately 317 million shares, payable December 4, 2026. [F/D; [Q3 release p.1](https://investor.honeywellaerospace.com/static-files/2c399e10-fcd9-4db8-9716-cd71d79567e8)] The $1,251 million and $1,751 million funding tests are the filed 2028 and 2029 principal maturities. [F; [Q3 10-Q Note 9](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm)]

Subordinate O1–O3 tests are not reached after default because O4 has first priority in the partition.

- PV of pre-event receipt and funding: **$(2,267) million**.
- Common recovery: **$0** `[J]`.
- Excess assets added under the common policy: **$558 million**.
- Unfloored equity value: **$(1,709) million**, or **$(5.38) per share**.
- Equity floor binds: **$0.00 per share**.
- Zero-borrowing and ±100 bp reported values remain **$0.00** after the floor.

## Terminal fade and financing findings

P10 segment growth is within two percentage points of terminal growth in every outcome:

- O1 P10 growth is 3.2%/3.5%/3.8% against `g=2.75%`.
- O2 is 2.9%/2.9%/2.8% against `g=2.25%`.
- O3 is 2.0%/1.5%/1.5% against `g=1.00%`.

Terminal capex is at least equal to D&A in each outcome, and terminal WC and other reinvestment fund the remaining growth. The pre-fade sensitivity holds P4 margins, D&A, capex, NWC, and other-reinvestment ratios through P10 while retaining the scheduled growth fade.

The policy leverage rule materially affects the result:

| Outcome | Base value | Zero-net-borrowing value | Financing increment |
|---|---:|---:|---:|
| O1 | 210.53 | 194.83 | +15.69 |
| O2 | 143.15 | 128.22 | +14.93 |
| O3 | 42.78 | 33.54 | +9.25 |
| O4 | 0.00 | 0.00 | 0.00 |

O1 ends near management’s 2.5× leverage objective when debt is compared with adjusted EBIT, but O2 and especially O3 carry materially higher leverage. The filed facilities do not contain financial covenants, yet no primary evidence establishes that lenders would indefinitely fund the modeled O2/O3 debt path. This remains an important financing limitation, not a reason to override the mandated `L` rule.

## Valuation summary

| Outcome | PV P1–P10 | PV terminal | Excess assets | Equity value | Per share | Zero borrowing | Pre-fade ratios | `r−100bp` | `r+100bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Installed-base unlock | 28,235 | 38,091 | 558 | 66,884 | **210.53** | 194.83 | 209.19 | 249.95 | 181.50 |
| O2 Costly capacity | 21,284 | 23,635 | 558 | 45,478 | **143.15** | 128.22 | 144.44 | 166.85 | 125.28 |
| O3 Franchise erosion | 7,573 | 5,467 | 558 | 13,598 | **42.78** | 33.54 | 34.32 | 47.85 | 38.81 |
| O4 Restructuring | (2,267) | 0 | 558 | (1,709) unfloored | **0.00** | 0.00 | N/A | 0.00 | 0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — first forward DCF assigned | O1 | 0.30 → 0.30 | Unmodeled → $210.53 |
| M2 — first forward DCF assigned | O2 | 0.53 → 0.53 | Unmodeled → $143.15 |
| M3 — first forward DCF assigned | O3 | 0.15 → 0.15 | Unmodeled → $42.78 |
| M4 — restructuring mechanism and equity floor assigned | O4 | 0.02 → 0.02 | Unmodeled → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Installed-base unlock | 0.30 | **$210.53** |
| O2 | Costly capacity | 0.53 | **$143.15** |
| O3 | Franchise erosion | 0.15 | **$42.78** |
| O4 | Restructuring | 0.02 | **$0.00** |
| **Probability-weighted scenario value** |  | **1.00** | **$145.44** |