Constants — **r = 9.27% = 4.86%** U.S. nominal 10-year par yield on **2026-11-06** ([U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/06/26 row, 10-year column) **+ 4.41%** implied U.S. ERP on **2026-11-01**, trailing 12 months with adjusted payout ([Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”); valuation date **2026-11-09**; diluted shares **459.394174 million**; excess assets **$2,269 million**; **L = 35.6629% = $10,650 MP&E debt / ($21,482 common equity + $10,650 debt − $2,269 excess assets)**; schedules are **USD millions except percentages, multiples, shares and per-share values**.

# Caterpillar Inc. — Model Stage

## Result

The probability-weighted scenario value is **$389.08 per share**. This is a scenario value, not a statistical expectation, market-price comparison, price target or reverse DCF.

| Outcome | Probability | Per-share value | Value with net borrowing zero |
|---|---:|---:|---:|
| O1 Power Platform | 32% | $514.94 | $496.36 |
| O2 Diversified Conversion | 37% | $391.26 | $377.73 |
| O3 Capacity Overhang | 16% | $246.91 | $242.84 |
| O4 Industrial Retrenchment | 14% | $285.90 | $281.61 |
| O5 Financial Distress | 1% | $0.00 | $0.00 |

A reproduced calculation contradicts the Weigh stage’s preliminary owner-cash-margin bands. After applying the required rule that Cat Financial’s matched borrowing is an operating liability rather than enterprise debt, O1–O4 produce more owner cash than those preliminary ranges. The discrepancy is most visible in O3 and O4, where working-capital release and a still-profitable Power & Energy segment cushion the downturn. The five outcomes and their probabilities are retained unchanged.

All calculations use unrounded decimal inputs. Displayed schedules are rounded, so a displayed bridge can differ by $1 million. Calculations are reproducible in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CAT/CAT-20261109T192346Z-a60e/workings/03-model-dcf.ps1>) and [03-model-period1.ps1](</C:/Users/Dylan/projects/company-reports/CAT/CAT-20261109T192346Z-a60e/workings/03-model-period1.ps1>).

## Evidence convention and primary sources

- **Fact** means reported by the cited primary source.
- **Derived** means reproduced from sourced inputs.
- **Judgment** means a disclosed model assumption.
- Rate and incremental model sources were retrieved **2026-11-09 at 14:23 CST**. Research-stage filings were retrieved at 13:49 CST and Weigh-stage sources at 14:05 CST.

Principal sources:

- **M1 — SEC/Caterpillar, “Third-Quarter 2026 Results.”** [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm). Locators: pp. 2–11 segment results; pp. 15–25 statements, MP&E/Financial Products consolidation and cash flow.
- **M2 — SEC, Caterpillar Form 10-Q, quarter ended September 30, 2026.** [Filing index](https://www.sec.gov/Archives/edgar/data/18230/000001823026000057/0000018230-26-000057-index.htm). Locators: statements; Notes 3, 12, 20, 22 and 23; backlog, liquidity and segment MD&A.
- **M3 — SEC, Caterpillar Form 10-Q, quarter ended June 30, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/18230/000001823026000046/cat-20260630.htm). Locators: cash-flow statement; Note 16 tables reconciling quarterly D&A and capex; liquidity and credit facilities.
- **M4 — SEC, Caterpillar 2025 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm). Locators: MD&A; statements; Notes 14, 18 and 21–25.
- **M5 — Caterpillar, Third-Quarter 2026 Earnings Call Transcript.** [Transcript](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf). Locators: pp. 2–16 results, guidance and backlog; pp. 18–24 capacity, construction, mining and power questions.
- **M6 — Caterpillar, First-Quarter 2026 Earnings Call and analyst deck.** [Transcript](https://s25.q4cdn.com/358376879/files/doc_financials/2026/q1/Q1-2026-Earnings-Transcript.pdf), pp. 10–18; [deck](https://s25.q4cdn.com/358376879/files/doc_financials/2026/q1/1Q-2026-Analyst-Slide-Deck_Final.pdf), slide 5. Locators: 2030 growth, capacity and capex targets.
- **M7 — Caterpillar, Power & Energy Investor Presentation.** [Presentation](https://s25.q4cdn.com/358376879/files/doc_downloads/2026/03/Power-Energy-Investor-Presentation-2026.pdf). Locators: pp. 9–10 services; pp. 13–19 capacity and applications.
- **M8 — SEC, Cat Financial Form 10-Q, September 30, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/764764/000076476426000030/cfsc-20260930.htm). Locators: statements pp. 3–6; finance receivables Note 3; liquidity and debt.
- **M9 — SEC, ProPetro framework evidence.** [Form 8-K](https://www.sec.gov/Archives/edgar/data/1680247/000168024726000058/pump-20260428.htm), Item 1.01; [framework agreement](https://www.sec.gov/Archives/edgar/data/1680247/000168024726000097/exhibit101-globalframework.htm), §§1–6.
- **M10 — SEC/Caterpillar, 2009 Results.** [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/18230/000001823010000040/ex_99-1.htm), revenue decline, dealer inventory and liquidity; [Cat Financial 2009 results](https://www.sec.gov/Archives/edgar/data/764764/000076476410000015/exh99-1.htm), past dues and write-offs.

## Shared model mechanics

The latest-quarter annualized segment bases are CI $31,932, RI $18,460, P&E $35,136 and Financial Products $4,708. Fixed intersegment-elimination ratios reconcile those figures to $82,728 of consolidated annualized revenue. Segment margins include SBC expense. No SBC addback, acquisition expenditure, dividend or buyback accretion is modeled.

Pretax income is:

> segment profit − corporate/unallocated cost − interest on opening MP&E debt.

Financial Products’ interest remains in its segment margin. Other income, including income on excess assets, is excluded. Tax is 23% of positive pretax income; no tax benefit is recognized on losses.

Owner cash is:

> net income attributable to common + D&A − total capex − working-capital investment − other identified reinvestment + net borrowing.

The operating balance sheet begins with:

| Component | Opening amount |
|---|---:|
| Operating working capital | 4,031 |
| Industrial net PP&E | 11,728 |
| Owner-funded net finance book | 4,413 |
| Other net operating assets, including goodwill/intangibles | 9,691 |
| **Invested capital** | **29,863** |

Cat Financial had $35,971 of net finance receivables, $2,993 of lease assets and $34,551 of debt. Thus **88.6742%** of the finance asset base is treated as asset-backed operating funding; the remaining $4,413 is in invested capital. Growth in that funding can make “other reinvestment” negative because total leased-equipment capex remains in capex while matched Financial Products funding is an operating liability. **Derived from M2 and M8.**

O1–O4 retain **L = 35.6629%**. Net borrowing each period equals L times net investment. O5 assumes ordinary refinancing is unavailable and therefore has no new borrowing. Interest is charged on opening debt. The base path starts at the Q3 annualized 4.85% industrial interest run rate and moves toward 5%; O3–O5 carry stress spreads.

# Period 1

Period 1 is **2026-11-10 through 2027-11-09**. October 1–November 9, 2026 is already past and is not counted as a future receipt. The September 30 balance sheet is the latest available opening balance; the disclosed Fabick cash payment and holdback are already reflected in excess assets. Other undisclosed post-quarter cash generation or spending is not separately estimated, which is a limitation.

## Timing build

| Outcome | Remaining Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 40 days Q4 2027 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 11,350 | 21,500 | 22,700 | 23,500 | 11,014 | 90,064 |
| O2 | 11,350 | 21,000 | 21,700 | 22,100 | 10,885 | 87,035 |
| O3 | 11,350 | 21,000 | 21,600 | 21,800 | 10,781 | 86,531 |
| O4 | 11,350 | 20,000 | 20,300 | 21,000 | 9,464 | 82,114 |
| O5 | 10,500 | 18,500 | 18,000 | 17,000 | 10,345 | 74,345 |

These quarter/stub allocations are judgments; the annual outcome total controls the DCF.

## Guidance and run-rate comparison

The Q3 annualized run rate excluding identified one-offs is revenue $82,728, operating profit $16,508 and margin 19.95%. Normalized operating profit is `(reported $4,214 + $41 restructuring − $128 IEEPA recovery) × 4`. Quarterly capex is `(9M $3,226 − 6M $2,162) × 4 = $4,256`; D&A is `(9M $1,826 − 6M $1,211) × 4 = $2,460`; tax is `968 / 4,220 = 22.94%`. **Derived from M1 and M3.**

Management described 2026 growth as mid-to-high teens. A 17% midpoint translates to $79,079 from FY2025 revenue; this is a model translation, not company point guidance. The interpolated low end of the progressive margin range at that revenue is approximately 17.86%. The latest MP&E capex guidance is approximately $3.3 billion and excludes leased-equipment expenditure. **Facts/judgment from M5–M7.**

| Outcome | Line | Model P1 | Guidance | Q3 annualized, ex one-offs | P1 target or signed-contract evidence |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 90,064 | 79,079 translated midpoint | 82,728 | 6–9% 2024–30 target; AIP/ProPetro deliveries support power ramp but provide no enterprise P1 total |
| O1 | Operating margin | 18.09% | ≈17.86% low end | 19.95% | Progressive range; no signed margin |
| O1 | Capex | 5,769 total | 3,300 MP&E | 4,256 total | MP&E capex 4–5% through 2030 |
| O1 | D&A | 2,882 | None | 2,460 | None |
| O1 | Tax | 23.00% | 23.00% | 22.94% | None |
| O2 | Revenue | 87,035 | 79,079 | 82,728 | Same targets, with partial rather than full power conversion |
| O2 | Operating margin | 17.61% | ≈17.86% | 19.95% | Progressive range |
| O2 | Capex | 5,438 | 3,300 MP&E | 4,256 | 4–5% MP&E through 2030 |
| O2 | D&A | 2,785 | None | 2,460 | None |
| O2 | Tax | 23.00% | 23.00% | 22.94% | None |
| O3 | Revenue | 86,531 | 79,079 | 82,728 | Backlog converts before deferrals appear |
| O3 | Operating margin | 17.59% | ≈17.86% | 19.95% | No signed margin |
| O3 | Capex | 5,483 | 3,300 MP&E | 4,256 | Capacity is installed before overhang becomes observable |
| O3 | D&A | 2,769 | None | 2,460 | None |
| O3 | Tax | 23.00% | 23.00% | 22.94% | None |
| O4 | Revenue | 82,114 | 79,079 | 82,728 | P&E offsets initial CI/RI weakness |
| O4 | Operating margin | 15.27% | ≈17.86% | 19.95% | No signed margin |
| O4 | Capex | 3,791 | 3,300 MP&E | 4,256 | Retrenchment cuts discretionary industrial capex |
| O4 | D&A | 2,710 | None | 2,460 | None |
| O4 | Tax | 23.00% | 23.00% | 22.94% | None |
| O5 | Revenue | 74,345 | 79,079 | 82,728 | Contract disruption and funding stress override normal targets |
| O5 | Operating margin | 8.11% | ≈17.86% | 19.95% | No signed margin |
| O5 | Capex | 2,278 | 3,300 MP&E | 4,256 | Emergency cuts |
| O5 | D&A | 2,528 | None | 2,460 | None |
| O5 | Tax | 23.00% | 23.00% | 22.94% | None |

All P1 revenue figures differ by more than 2% from the translated guidance midpoint because P1 includes mostly 2027. O1–O3 retain the near-term backlog and capacity ramp; O4 retains P&E but weakens machinery; O5 assumes immediate compound stress. Only O5 differs from the latest revenue run rate by more than 10%.

O1–O3 capex exceeds the total run rate by 29–36%, reflecting the disclosed 2027–29 capacity program and continuing leased-equipment purchases. O4 and O5 cut capex as their mechanisms require. O1–O4 D&A is more than 10% above the latest run rate because the model depreciates the larger installed industrial and lease-asset base. O2–O5 margins are more than 10% below the normalized Q3 run rate because Q3’s high volume and mix are not extrapolated unchanged.

# O1 — Power Platform

**Representative mechanism.** Power capacity enters service, long-dated orders convert, service attachment rises, and the dealer/service ecosystem retains aftermarket demand. Revenue reaches $144.6 billion in P10. Owner-cash margin rises from 10.95% to 14.05%.

**Value.** $514.94 per share; $496.36 with net borrowing zero; $511.48 if P5 margins and reinvestment ratios are held through P10. Rate sensitivity is $617.24 at r−100 bp and $440.97 at r+100 bp.

## Segment schedule

Cells show sales/revenue followed by segment margin.

| P | End date | CI | RI | P&E | Financial Products | Consolidated revenue |
|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 33,529 / 20.0% | 19,568 / 12.5% | 40,055 / 22.0% | 5,085 / 22.0% | 90,064 |
| 2 | 2028-11-09 | 35,373 / 20.5% | 20,742 / 14.0% | 44,862 / 22.5% | 5,441 / 22.0% | 97,567 |
| 3 | 2029-11-09 | 37,141 / 21.0% | 21,882 / 15.5% | 49,348 / 23.0% | 5,767 / 22.0% | 104,650 |
| 4 | 2030-11-09 | 38,813 / 21.5% | 22,977 / 16.5% | 53,296 / 23.5% | 6,084 / 22.0% | 111,098 |
| 5 | 2031-11-09 | 40,365 / 21.5% | 24,011 / 17.0% | 57,026 / 23.5% | 6,388 / 22.0% | 117,171 |
| 6 | 2032-11-09 | 41,980 / 21.5% | 24,971 / 17.5% | 60,448 / 23.5% | 6,676 / 22.0% | 122,934 |
| 7 | 2033-11-09 | 43,659 / 21.4% | 25,970 / 17.5% | 63,470 / 23.2% | 6,943 / 22.0% | 128,407 |
| 8 | 2034-11-09 | 45,405 / 21.3% | 27,009 / 17.5% | 66,644 / 23.0% | 7,221 / 22.0% | 134,126 |
| 9 | 2035-11-09 | 46,995 / 21.2% | 27,954 / 17.5% | 69,643 / 22.8% | 7,473 / 22.0% | 139,433 |
| 10 | 2036-11-09 | 48,639 / 21.0% | 28,932 / 17.5% | 72,429 / 22.5% | 7,735 / 22.0% | 144,633 |

## Income and owner cash

| P | Operating profit | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,290 | 517 | 15,774 | 3,628 | 12,146 | 2,882 | 5,769 | 1,321 | (658) | 1,266 | 9,862 | 10.95% |
| 2 | 18,519 | 584 | 17,935 | 4,125 | 13,810 | 3,122 | 6,321 | 1,276 | (737) | 1,333 | 11,405 | 11.69% |
| 3 | 20,775 | 656 | 20,120 | 4,627 | 15,492 | 3,349 | 6,700 | 1,133 | (765) | 1,327 | 13,099 | 12.52% |
| 4 | 22,888 | 729 | 22,159 | 5,097 | 17,063 | 3,555 | 6,829 | 967 | (772) | 1,237 | 14,831 | 13.35% |
| 5 | 24,403 | 791 | 23,613 | 5,431 | 18,182 | 3,749 | 6,795 | 850 | (775) | 1,113 | 16,174 | 13.80% |
| 6 | 25,750 | 846 | 24,904 | 5,728 | 19,176 | 3,934 | 6,703 | 749 | (773) | 979 | 17,410 | 14.16% |
| 7 | 26,673 | 895 | 25,778 | 5,929 | 19,849 | 4,109 | 6,679 | 657 | (767) | 877 | 18,266 | 14.23% |
| 8 | 27,693 | 939 | 26,754 | 6,153 | 20,601 | 4,292 | 6,768 | 686 | (729) | 868 | 19,035 | 14.19% |
| 9 | 28,613 | 982 | 27,630 | 6,355 | 21,275 | 4,462 | 6,894 | 637 | (780) | 816 | 19,803 | 14.20% |
| 10 | 29,370 | 1,023 | 28,347 | 6,520 | 21,827 | 4,628 | 7,146 | 624 | (805) | 833 | 20,324 | 14.05% |

P1 bridge: `12,146 + 2,882 − 5,769 − 1,321 − (−658) + 1,266 ≈ 9,862`.

## Operating balance sheet

| P | NWC | Industrial net PP&E | Net finance book | Other net operating assets | Invested capital | Industrial debt |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 5,352 | 13,505 | 4,865 | 9,691 | 33,412 | 11,916 |
| 2 | 6,627 | 15,526 | 5,306 | 9,691 | 37,150 | 13,249 |
| 3 | 7,760 | 17,696 | 5,722 | 9,691 | 40,870 | 14,575 |
| 4 | 8,728 | 19,790 | 6,130 | 9,691 | 44,339 | 15,813 |
| 5 | 9,578 | 21,665 | 6,526 | 9,691 | 47,460 | 16,925 |
| 6 | 10,327 | 23,281 | 6,906 | 9,691 | 50,205 | 17,904 |
| 7 | 10,984 | 24,726 | 7,264 | 9,691 | 52,665 | 18,782 |
| 8 | 11,670 | 26,109 | 7,628 | 9,691 | 55,098 | 19,649 |
| 9 | 12,307 | 27,414 | 7,975 | 9,691 | 57,386 | 20,466 |
| 10 | 12,931 | 28,769 | 8,333 | 9,691 | 59,723 | 21,299 |

Every invested-capital roll reconciles exactly to prior invested capital plus net investment.

## Terminal value

| Line | P10 | Terminal P11 |
|---|---:|---:|
| Revenue | 144,633 | 148,972 |
| Operating margin | 20.31% | 20.31% |
| D&A | 4,628 | 4,767 |
| Capex | 7,146 | 7,361 |
| WC investment | 624 | 521 |
| Other reinvestment | (805) | (862) |
| Net investment | 2,337 | 2,252 |
| Net borrowing | 833 | 803 |
| Owner cash | 20,324 | 21,025 |
| Terminal growth | — | 3.00% |

Operating reinvestment is 9.67% of terminal NOPAT, giving `g/reinvestment = 31.03%`; incremental NOPAT divided by the P10–P11 invested-capital increase is 30.12%. Equity reinvestment is 6.45% of net income, implying 46.53%. These returns exceed r and rely on the research-stage **structural dealer distribution and service ecosystem**, not continuing equipment scarcity. The P&E capacity head start is not treated as a terminal moat.

Explicit cash-flow PV is $96,111; terminal PV is $138,181; adding $2,269 excess assets gives $236,561 of common value.

# O2 — Diversified Conversion

**Representative mechanism.** Most backlog converts, P&E grows without becoming the full service platform, and CI/RI remain cyclical. Revenue reaches $119.9 billion in P10. Owner-cash margin rises from 11.24% to 12.92%.

**Value.** $391.26 per share; $377.73 with net borrowing zero; $392.61 with P5 ratios held. Rate sensitivity is $460.14 at r−100 bp and $340.17 at r+100 bp.

## Segment schedule

| P | End date | CI | RI | P&E | Financial Products | Consolidated revenue |
|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 32,890 / 19.5% | 19,198 / 12.5% | 37,947 / 21.5% | 4,896 / 21.5% | 87,035 |
| 2 | 2028-11-09 | 34,206 / 20.0% | 20,062 / 14.0% | 40,603 / 22.0% | 5,092 / 21.5% | 91,652 |
| 3 | 2029-11-09 | 35,403 / 20.5% | 20,865 / 15.0% | 43,039 / 22.0% | 5,296 / 21.5% | 95,907 |
| 4 | 2030-11-09 | 36,465 / 20.7% | 21,595 / 16.0% | 45,191 / 22.0% | 5,481 / 21.5% | 99,694 |
| 5 | 2031-11-09 | 37,559 / 20.5% | 22,243 / 16.5% | 46,999 / 21.8% | 5,673 / 21.5% | 103,124 |
| 6 | 2032-11-09 | 38,686 / 20.3% | 22,910 / 16.5% | 48,879 / 21.6% | 5,843 / 21.5% | 106,650 |
| 7 | 2033-11-09 | 39,846 / 20.2% | 23,598 / 16.5% | 50,590 / 21.4% | 6,019 / 21.5% | 110,074 |
| 8 | 2034-11-09 | 41,041 / 20.1% | 24,305 / 16.5% | 52,360 / 21.2% | 6,199 / 21.5% | 113,609 |
| 9 | 2035-11-09 | 42,068 / 20.0% | 24,913 / 16.5% | 53,931 / 21.0% | 6,354 / 21.5% | 116,690 |
| 10 | 2036-11-09 | 43,119 / 20.0% | 25,536 / 16.5% | 55,549 / 21.0% | 6,513 / 21.5% | 119,855 |

## Income and owner cash

| P | Operating profit | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,327 | 517 | 14,810 | 3,406 | 11,404 | 2,785 | 5,438 | 603 | (739) | 897 | 9,785 | 11.24% |
| 2 | 16,882 | 566 | 16,316 | 3,753 | 12,563 | 2,933 | 5,706 | 646 | (761) | 948 | 10,853 | 11.84% |
| 3 | 18,117 | 619 | 17,499 | 4,025 | 13,474 | 3,069 | 5,817 | 553 | (740) | 913 | 11,826 | 12.33% |
| 4 | 19,183 | 670 | 18,513 | 4,258 | 14,255 | 3,190 | 5,795 | 492 | (736) | 842 | 12,736 | 12.77% |
| 5 | 19,845 | 713 | 19,132 | 4,400 | 14,732 | 3,300 | 5,742 | 412 | (712) | 764 | 13,354 | 12.95% |
| 6 | 20,355 | 751 | 19,604 | 4,509 | 15,095 | 3,413 | 5,670 | 423 | (702) | 705 | 13,822 | 12.96% |
| 7 | 20,871 | 786 | 20,085 | 4,619 | 15,465 | 3,522 | 5,684 | 377 | (669) | 667 | 14,262 | 12.96% |
| 8 | 21,398 | 819 | 20,579 | 4,733 | 15,846 | 3,635 | 5,755 | 389 | (687) | 649 | 14,674 | 12.92% |
| 9 | 21,832 | 852 | 20,980 | 4,825 | 16,155 | 3,734 | 5,796 | 339 | (728) | 596 | 15,079 | 12.92% |
| 10 | 22,427 | 882 | 21,545 | 4,955 | 16,590 | 3,835 | 5,950 | 348 | (745) | 613 | 15,485 | 12.92% |

P1 bridge: `11,404 + 2,785 − 5,438 − 603 − (−739) + 897 ≈ 9,785`.

## Operating balance sheet

| P | NWC | Industrial net PP&E | Net finance book | Other net operating assets | Invested capital | Industrial debt |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 4,634 | 13,363 | 4,691 | 9,691 | 32,380 | 11,547 |
| 2 | 5,280 | 15,088 | 4,979 | 9,691 | 35,039 | 12,496 |
| 3 | 5,833 | 16,802 | 5,273 | 9,691 | 37,600 | 13,409 |
| 4 | 6,326 | 18,396 | 5,548 | 9,691 | 39,960 | 14,251 |
| 5 | 6,737 | 19,848 | 5,826 | 9,691 | 42,102 | 15,015 |
| 6 | 7,161 | 21,147 | 6,082 | 9,691 | 44,080 | 15,720 |
| 7 | 7,537 | 22,383 | 6,338 | 9,691 | 45,950 | 16,387 |
| 8 | 7,926 | 23,552 | 6,602 | 9,691 | 47,771 | 17,036 |
| 9 | 8,265 | 24,641 | 6,846 | 9,691 | 49,443 | 17,633 |
| 10 | 8,613 | 25,760 | 7,097 | 9,691 | 51,161 | 18,245 |

## Terminal value

| Line | P10 | Terminal P11 |
|---|---:|---:|
| Revenue | 119,855 | 122,851 |
| Operating margin | 18.71% | 18.71% |
| D&A | 3,835 | 3,931 |
| Capex | 5,950 | 6,098 |
| WC investment | 348 | 330 |
| Other reinvestment | (745) | (764) |
| Net investment | 1,718 | 1,733 |
| Net borrowing | 613 | 618 |
| Owner cash | 15,485 | 15,883 |
| Terminal growth | — | 2.50% |

Operating reinvestment is 9.79% of terminal NOPAT; `g/reinvestment = 25.53%`, while incremental NOPAT/ΔIC is 24.91%. Equity reinvestment is 6.56%, implying 38.11%. The excess return relies only on the structural dealer/service ecosystem and installed aftermarket access. It does not rely on backlog, brand, market growth or unprotected product merit.

Explicit PV is $80,794 and terminal PV $96,679; equity value including excess assets is $179,742.

# O3 — Capacity Overhang

**Representative mechanism.** P1–P2 backlog converts, then cancellations and deferrals strand power capacity. P&E margin falls below 15% in P4–P7 and capacity is partly cancelled. Recovery uses the remaining dealer/service network and existing installed capacity.

**Value.** $246.91 per share; $242.84 with net borrowing zero; $213.28 with P5 ratios held, showing the importance of the modeled recovery. Rate sensitivity is $284.71 at r−100 bp and $218.27 at r+100 bp.

## Segment schedule

| P | End date | CI | RI | P&E | Financial Products | Consolidated revenue |
|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 32,571 / 19.5% | 19,014 / 12.5% | 37,947 / 21.5% | 4,849 / 21.0% | 86,531 |
| 2 | 2028-11-09 | 33,222 / 20.0% | 19,584 / 14.0% | 39,844 / 20.5% | 4,995 / 20.5% | 89,525 |
| 3 | 2029-11-09 | 33,222 / 19.5% | 19,584 / 14.0% | 37,852 / 16.0% | 4,995 / 19.0% | 87,694 |
| 4 | 2030-11-09 | 32,558 / 18.5% | 19,193 / 13.0% | 33,310 / 13.5% | 4,845 / 17.5% | 82,417 |
| 5 | 2031-11-09 | 31,581 / 18.0% | 18,617 / 12.5% | 30,645 / 11.5% | 4,651 / 17.0% | 78,372 |
| 6 | 2032-11-09 | 31,581 / 18.2% | 18,431 / 13.0% | 30,032 / 12.5% | 4,558 / 17.5% | 77,556 |
| 7 | 2033-11-09 | 31,897 / 18.5% | 18,615 / 13.5% | 30,332 / 14.5% | 4,558 / 18.0% | 78,292 |
| 8 | 2034-11-09 | 32,535 / 18.8% | 18,987 / 14.0% | 30,939 / 16.0% | 4,604 / 18.5% | 79,818 |
| 9 | 2035-11-09 | 33,185 / 19.0% | 19,367 / 14.5% | 31,558 / 17.0% | 4,696 / 19.0% | 81,414 |
| 10 | 2036-11-09 | 33,849 / 19.0% | 19,754 / 15.0% | 32,189 / 18.0% | 4,790 / 19.5% | 83,042 |

## Income and owner cash

| P | Operating profit | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,222 | 517 | 14,706 | 3,382 | 11,324 | 2,769 | 5,483 | 609 | (769) | 911 | 9,681 | 11.19% |
| 2 | 15,803 | 578 | 15,225 | 3,502 | 11,723 | 2,954 | 5,836 | 479 | (769) | 924 | 10,056 | 11.23% |
| 3 | 13,332 | 649 | 12,682 | 2,917 | 9,765 | 3,069 | 4,832 | (366) | (648) | 267 | 9,284 | 10.59% |
| 4 | 10,896 | 714 | 10,182 | 2,342 | 7,840 | 3,132 | 3,400 | (1,055) | (509) | (462) | 8,674 | 10.52% |
| 5 | 9,348 | 737 | 8,611 | 1,981 | 6,630 | 3,135 | 2,658 | (809) | (380) | (594) | 7,702 | 9.83% |
| 6 | 9,826 | 702 | 9,124 | 2,099 | 7,026 | 3,102 | 2,814 | (147) | (322) | (270) | 7,513 | 9.69% |
| 7 | 10,892 | 663 | 10,230 | 2,353 | 7,877 | 3,053 | 3,146 | 118 | (334) | (44) | 7,956 | 10.16% |
| 8 | 11,863 | 637 | 11,226 | 2,582 | 8,644 | 3,033 | 3,441 | 214 | (390) | 82 | 8,495 | 10.64% |
| 9 | 12,684 | 619 | 12,065 | 2,775 | 9,290 | 3,012 | 3,711 | 208 | (418) | 174 | 8,976 | 11.02% |
| 10 | 13,465 | 605 | 12,860 | 2,958 | 9,902 | 2,990 | 3,912 | 195 | (488) | 225 | 9,496 | 11.44% |

P1 bridge: `11,324 + 2,769 − 5,483 − 609 − (−769) + 911 ≈ 9,681`.

## Operating balance sheet

| P | NWC | Industrial net PP&E | Net finance book | Other net operating assets | Invested capital | Industrial debt |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 4,640 | 13,437 | 4,649 | 9,691 | 32,416 | 11,561 |
| 2 | 5,119 | 15,309 | 4,889 | 9,691 | 35,008 | 12,485 |
| 3 | 4,752 | 16,340 | 4,972 | 9,691 | 35,756 | 12,751 |
| 4 | 3,697 | 16,181 | 4,891 | 9,691 | 34,459 | 12,289 |
| 5 | 2,888 | 15,464 | 4,750 | 9,691 | 32,793 | 11,695 |
| 6 | 2,741 | 14,903 | 4,701 | 9,691 | 32,036 | 11,425 |
| 7 | 2,859 | 14,620 | 4,743 | 9,691 | 31,913 | 11,381 |
| 8 | 3,072 | 14,543 | 4,838 | 9,691 | 32,144 | 11,463 |
| 9 | 3,280 | 14,680 | 4,981 | 9,691 | 32,632 | 11,638 |
| 10 | 3,475 | 14,962 | 5,135 | 9,691 | 33,263 | 11,863 |

## Terminal value

| Line | P10 | Terminal P11 |
|---|---:|---:|
| Revenue | 83,042 | 84,703 |
| Operating margin | 16.21% | 16.21% |
| D&A | 2,990 | 3,049 |
| Capex | 3,912 | 3,991 |
| WC investment | 195 | 199 |
| Other reinvestment | (488) | (497) |
| Net investment | 631 | 643 |
| Net borrowing | 225 | 229 |
| Owner cash | 9,496 | 9,687 |
| Terminal growth | — | 2.00% |

Operating reinvestment is 6.08% of NOPAT; `g/reinvestment = 32.88%`, while incremental NOPAT/ΔIC is 32.23%. Equity reinvestment is 4.10%, implying 48.81%. The return comes from reuse of already installed capacity plus the structural dealer/service ecosystem; no value is assigned to continuing scarcity or an unproven power-product moat.

Explicit PV is $56,252 and terminal PV $54,907; common value including excess assets is $113,429.

# O4 — Industrial Retrenchment

**Representative mechanism.** CI and RI contract and dealers destock while P&E remains viable. Combined CI/RI sales decline more than 20% from their prior peak in P3–P5. Consolidated revenue bottoms at $74.4 billion because P&E provides a material cushion.

**Value.** $285.90 per share; $281.61 with net borrowing zero; $243.97 with P5 ratios held. Rate sensitivity is $334.31 at r−100 bp and $249.40 at r+100 bp.

## Segment schedule

| P | End date | CI | RI | P&E | Financial Products | Consolidated revenue |
|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 30,335 / 16.0% | 17,722 / 10.0% | 36,893 / 21.0% | 4,614 / 19.0% | 82,114 |
| 2 | 2028-11-09 | 26,695 / 12.0% | 15,949 / 6.5% | 38,369 / 21.0% | 4,383 / 14.0% | 78,294 |
| 3 | 2029-11-09 | 24,026 / 8.0% | 14,036 / 4.0% | 39,520 / 20.5% | 4,164 / 8.0% | 74,948 |
| 4 | 2030-11-09 | 23,305 / 10.0% | 13,474 / 6.0% | 40,310 / 20.5% | 4,081 / 10.0% | 74,423 |
| 5 | 2031-11-09 | 24,470 / 14.0% | 14,148 / 10.0% | 41,519 / 20.8% | 4,162 / 15.0% | 77,296 |
| 6 | 2032-11-09 | 26,183 / 17.0% | 15,280 / 13.5% | 43,180 / 21.0% | 4,329 / 18.0% | 81,583 |
| 7 | 2033-11-09 | 27,492 / 18.5% | 16,196 / 15.0% | 44,907 / 21.0% | 4,502 / 19.5% | 85,368 |
| 8 | 2034-11-09 | 28,592 / 19.5% | 16,844 / 16.0% | 46,254 / 21.0% | 4,637 / 20.5% | 88,331 |
| 9 | 2035-11-09 | 29,450 / 20.0% | 17,350 / 16.5% | 47,642 / 21.0% | 4,776 / 21.0% | 90,980 |
| 10 | 2036-11-09 | 30,186 / 20.0% | 17,783 / 16.5% | 48,833 / 21.0% | 4,896 / 21.0% | 93,255 |

## Income and owner cash

| P | Operating profit | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,540 | 517 | 12,024 | 2,765 | 9,258 | 2,710 | 3,791 | (153) | (626) | 107 | 9,065 | 11.04% |
| 2 | 9,936 | 559 | 9,377 | 2,157 | 7,220 | 2,819 | 2,751 | (955) | (430) | (518) | 8,154 | 10.41% |
| 3 | 7,545 | 594 | 6,952 | 1,599 | 5,353 | 2,998 | 2,033 | (837) | (190) | (710) | 6,634 | 8.85% |
| 4 | 8,610 | 572 | 8,039 | 1,849 | 6,190 | 3,051 | 2,152 | (105) | (47) | (375) | 6,866 | 9.23% |
| 5 | 11,086 | 531 | 10,555 | 2,428 | 8,128 | 3,092 | 2,674 | 517 | 18 | 42 | 8,052 | 10.42% |
| 6 | 13,505 | 506 | 13,000 | 2,990 | 10,010 | 3,100 | 3,252 | 686 | (52) | 280 | 9,504 | 11.65% |
| 7 | 15,092 | 502 | 14,590 | 3,356 | 11,234 | 3,073 | 3,776 | 530 | (207) | 366 | 10,574 | 12.39% |
| 8 | 16,196 | 512 | 15,684 | 3,607 | 12,077 | 3,092 | 4,080 | 385 | (349) | 365 | 11,418 | 12.93% |
| 9 | 17,031 | 521 | 16,510 | 3,797 | 12,713 | 3,093 | 4,337 | 318 | (422) | 406 | 11,980 | 13.17% |
| 10 | 17,457 | 531 | 16,926 | 3,893 | 13,033 | 3,171 | 4,445 | 273 | (453) | 390 | 12,329 | 13.22% |

P1 bridge: `9,258 + 2,710 − 3,791 − (−153) − (−626) + 107 ≈ 9,065`.

## Operating balance sheet

| P | NWC | Industrial net PP&E | Net finance book | Other net operating assets | Invested capital | Industrial debt |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 3,878 | 12,194 | 4,401 | 9,691 | 30,164 | 10,757 |
| 2 | 2,923 | 11,868 | 4,231 | 9,691 | 28,712 | 10,240 |
| 3 | 2,086 | 10,903 | 4,041 | 9,691 | 26,721 | 9,529 |
| 4 | 1,981 | 10,031 | 3,966 | 9,691 | 25,669 | 9,154 |
| 5 | 2,498 | 9,554 | 4,043 | 9,691 | 25,787 | 9,196 |
| 6 | 3,184 | 9,485 | 4,212 | 9,691 | 26,573 | 9,477 |
| 7 | 3,714 | 9,786 | 4,408 | 9,691 | 27,599 | 9,843 |
| 8 | 4,099 | 10,249 | 4,584 | 9,691 | 28,623 | 10,208 |
| 9 | 4,417 | 10,880 | 4,774 | 9,691 | 29,762 | 10,614 |
| 10 | 4,690 | 11,528 | 4,948 | 9,691 | 30,857 | 11,004 |

## Terminal value

| Line | P10 | Terminal P11 |
|---|---:|---:|
| Revenue | 93,255 | 95,120 |
| Operating margin | 18.72% | 18.72% |
| D&A | 3,171 | 3,234 |
| Capex | 4,445 | 4,534 |
| WC investment | 273 | 224 |
| Other reinvestment | (453) | (482) |
| Net investment | 1,095 | 1,041 |
| Net borrowing | 390 | 371 |
| Owner cash | 12,329 | 12,617 |
| Terminal growth | — | 2.00% |

Operating reinvestment is 7.59% of terminal NOPAT; `g/reinvestment = 26.34%`, while incremental NOPAT/ΔIC is 25.82%. Equity reinvestment is 5.04%, implying 39.67%. The above-r return rests on the dealer/service ecosystem and retained P&E aftermarket, not an assumption that construction and mining cease being cyclical.

Explicit PV is $57,556 and terminal PV $71,518; common value including excess assets is $131,343.

# O5 — Financial Distress

**Representative mechanism.** Industrial contraction, failed power investment and Cat Financial credit/funding stress occur together. Ordinary refinancing is unavailable; default occurs at P3.

**Value.** The unfloored common value is **negative $1,844 million**, or negative $4.01 per share. The common-equity floor binds, producing **$0.00 per share**. Rate sensitivities and the zero-borrowing case also remain zero after the floor.

## Pre-default operating schedule

| P | End date | Revenue | Operating profit | Interest | Pretax | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 74,345 | 6,032 | 586 | 5,446 | 1,253 | 4,194 | 2,528 | 2,278 | (671) | (534) | 0 | 5,648 |
| 2 | 2028-11-09 | 61,199 | (2,431) | 852 | (3,283) | 0 | (3,283) | 2,326 | 1,064 | (1,052) | (373) | 0 | (597) |
| 3 | 2029-11-09 | 45,900 | (6,134) | 1,278 | (7,412) | 0 | (7,412) | 1,928 | 486 | (765) | (492) | 0 | (4,714) |

P1 bridge: `4,194 + 2,528 − 2,278 − (−671) − (−534) ≈ 5,648`.

The P1 positive owner cash is retained by the failing enterprise and is not assumed distributed to common. P2–P3 shortfalls are common funding requirements discounted at r. Their PV is negative $4,113 million. Excess assets absorb $2,269 million, leaving negative $1,844 million before the equity floor. Common recovery at default is **zero**, a judgment consistent with the outcome’s insolvency/coercive-restructuring condition. No terminal value is assigned.

## Pre-default operating balance sheet

| P | NWC | Industrial net PP&E | Net finance book | Other net operating assets | Invested capital | Industrial debt |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 3,360 | 11,243 | 4,114 | 9,691 | 28,408 | 10,650 |
| 2 | 2,309 | 10,195 | 3,527 | 9,691 | 25,722 | 10,650 |
| 3 | 1,544 | 9,097 | 2,692 | 9,691 | 23,024 | 10,650 |

# Partition-rule tests

The ordered rule remains:

1. O5 if default, coercive exchange, insolvency or liquidation occurs anywhere in P1–P10.
2. Otherwise O3 if, from P3 onward, at least two power-overhang criteria pass.
3. Otherwise O4 if CI+RI fall at least 20% from their prior anniversary peak, remain at least 15% below at the following test, and a corroborating indicator passes.
4. Otherwise O1 if the platform tests pass at P5 and are confirmed at P10.
5. O2 is the residual.

Abbreviations:

- **D**: default pass.
- **C/ΔPE/M**: committed-MW cancellations; P&E sales change from prior peak; P&E margin.
- **K/I**: capacity-plan cancellation; impairment in $ millions.
- **PG/W**: Power Generation multiple of 2024; target withdrawn flag.
- **#/O3**: O3 criterion count and pass.
- **ΔCR/P**: combined CI+RI change from prior peak and following-test persistence flag.
- **DI/PD/WO/R**: dealer-inventory reduction in $ millions; past dues; write-offs; demand restructuring in $ millions.
- **S/Cap**: services revenue in $ millions and capacity operating percentage.

## O1 tests

| P | End | D | C/ΔPE/M | K/I | PG/W | #/O3 | ΔCR/P | DI/PD/WO/R | O4 | S/Cap | O1 |
|---|---|---:|---|---|---|---|---|---|---:|---|---:|
| 1 | 2027-11-09 | 0 | 5% / +14.0% / 22.0% | 0% / 0 | 1.40 / 0 | 0 / 0 | +5.4% / 0 | 0 / 1.30% / 0.15% / 200 | 0 | 24,000 / 65% | 0 |
| 2 | 2028-11-09 | 0 | 5% / +12.0% / 22.5% | 0% / 0 | 1.80 / 0 | 0 / 0 | +5.7% / 0 | 0 / 1.40% / 0.17% / 200 | 0 | 25,500 / 75% | 0 |
| 3 | 2029-11-09 | 0 | 5% / +10.0% / 23.0% | 0% / 0 | 2.40 / 0 | 0 / 0 | +5.2% / 0 | 0 / 1.40% / 0.18% / 200 | 0 | 27,000 / 85% | 0 |
| 4 | 2030-11-09 | 0 | 5% / +8.0% / 23.5% | 0% / 0 | 2.90 / 0 | 0 / 0 | +4.7% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 29,000 / 92% | 0 |
| 5 | 2031-11-09 | 0 | 5% / +7.0% / 23.5% | 0% / 0 | 3.30 / 0 | 0 / 0 | +4.2% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 31,000 / 96% | 1 |
| 6 | 2032-11-09 | 0 | 5% / +6.0% / 23.5% | 0% / 0 | 3.60 / 0 | 0 / 0 | +4.0% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 32,500 / 97% | 0 |
| 7 | 2033-11-09 | 0 | 5% / +5.0% / 23.2% | 0% / 0 | 3.80 / 0 | 0 / 0 | +4.0% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 34,000 / 97% | 0 |
| 8 | 2034-11-09 | 0 | 5% / +5.0% / 23.0% | 0% / 0 | 4.00 / 0 | 0 / 0 | +4.0% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 35,500 / 97% | 0 |
| 9 | 2035-11-09 | 0 | 5% / +4.5% / 22.8% | 0% / 0 | 4.20 / 0 | 0 / 0 | +3.5% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 37,000 / 97% | 0 |
| 10 | 2036-11-09 | 0 | 5% / +4.0% / 22.5% | 0% / 0 | 4.40 / 0 | 0 / 0 | +3.5% / 0 | 0 / 1.50% / 0.20% / 200 | 0 | 38,500 / 97% | 1 |

O1 passes at P5 and P10 and passes no higher-priority test.

## O2 tests

| P | End | D | C/ΔPE/M | K/I | PG/W | #/O3 | ΔCR/P | DI/PD/WO/R | O4 | S/Cap | O1 |
|---|---|---:|---|---|---|---|---|---|---:|---|---:|
| 1 | 2027-11-09 | 0 | 8% / +8.0% / 21.5% | 0% / 0 | 1.35 / 0 | 0 / 0 | +3.4% / 0 | 0 / 1.40% / 0.18% / 250 | 0 | 23,500 / 62% | 0 |
| 2 | 2028-11-09 | 0 | 8% / +7.0% / 22.0% | 0% / 0 | 1.60 / 0 | 0 / 0 | +4.2% / 0 | 0 / 1.50% / 0.20% / 250 | 0 | 24,800 / 70% | 0 |
| 3 | 2029-11-09 | 0 | 10% / +6.0% / 22.0% | 0% / 0 | 1.85 / 0 | 0 / 0 | +3.7% / 0 | 0 / 1.60% / 0.22% / 250 | 0 | 26,000 / 76% | 0 |
| 4 | 2030-11-09 | 0 | 10% / +5.0% / 22.0% | 0% / 0 | 2.05 / 0 | 0 / 0 | +3.2% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 27,300 / 80% | 0 |
| 5 | 2031-11-09 | 0 | 10% / +4.0% / 21.8% | 0% / 0 | 2.25 / 0 | 0 / 0 | +3.0% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 28,500 / 82% | 0 |
| 6 | 2032-11-09 | 0 | 10% / +4.0% / 21.6% | 0% / 0 | 2.40 / 0 | 0 / 0 | +3.0% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 29,800 / 84% | 0 |
| 7 | 2033-11-09 | 0 | 10% / +3.5% / 21.4% | 0% / 0 | 2.50 / 0 | 0 / 0 | +3.0% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 31,000 / 85% | 0 |
| 8 | 2034-11-09 | 0 | 10% / +3.5% / 21.2% | 0% / 0 | 2.60 / 0 | 0 / 0 | +3.0% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 32,200 / 85% | 0 |
| 9 | 2035-11-09 | 0 | 10% / +3.0% / 21.0% | 0% / 0 | 2.70 / 0 | 0 / 0 | +2.5% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 33,400 / 85% | 0 |
| 10 | 2036-11-09 | 0 | 10% / +3.0% / 21.0% | 0% / 0 | 2.80 / 0 | 0 / 0 | +2.5% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 34,600 / 85% | 0 |

No defined test passes, so O2 is the residual.

## O3 tests

| P | End | D | C/ΔPE/M | K/I | PG/W | #/O3 | ΔCR/P | DI/PD/WO/R | O4 | S/Cap | O1 |
|---|---|---:|---|---|---|---|---|---|---:|---|---:|
| 1 | 2027-11-09 | 0 | 8% / +8.0% / 21.5% | 0% / 0 | 1.35 / 0 | 0 / 0 | +2.4% / 0 | 0 / 1.50% / 0.20% / 250 | 0 | 23,500 / 62% | 0 |
| 2 | 2028-11-09 | 0 | 15% / +5.0% / 20.5% | 0% / 0 | 1.65 / 0 | 0 / 0 | +2.4% / 0 | 0 / 1.70% / 0.24% / 250 | 0 | 24,800 / 72% | 0 |
| 3 | 2029-11-09 | 0 | 25% / −5.0% / 16.0% | 10% / 0 | 1.80 / 0 | 1 / 0 | 0.0% / 0 | 500 / 2.00% / 0.30% / 400 | 0 | 25,000 / 68% | 0 |
| 4 | 2030-11-09 | 0 | 32% / −16.4% / 13.5% | 28% / 1,200 | 1.75 / 1 | 2 / 1 | −2.0% / 0 | 800 / 2.40% / 0.38% / 450 | 0 | 24,500 / 55% | 0 |
| 5 | 2031-11-09 | 0 | 35% / −23.1% / 11.5% | 30% / 300 | 1.65 / 1 | 4 / 1 | −4.9% / 0 | 800 / 2.60% / 0.42% / 450 | 0 | 24,000 / 48% | 0 |
| 6 | 2032-11-09 | 0 | 35% / −24.6% / 12.5% | 30% / 0 | 1.65 / 1 | 4 / 1 | −5.3% / 0 | 300 / 2.50% / 0.40% / 350 | 0 | 24,200 / 52% | 0 |
| 7 | 2033-11-09 | 0 | 32% / −23.9% / 14.5% | 30% / 0 | 1.70 / 1 | 4 / 1 | −4.3% / 0 | 0 / 2.30% / 0.35% / 300 | 0 | 24,600 / 58% | 0 |
| 8 | 2034-11-09 | 0 | 30% / −22.3% / 16.0% | 30% / 0 | 1.75 / 1 | 4 / 1 | −2.4% / 0 | 0 / 2.10% / 0.30% / 250 | 0 | 25,200 / 63% | 0 |
| 9 | 2035-11-09 | 0 | 28% / −20.8% / 17.0% | 30% / 0 | 1.80 / 1 | 4 / 1 | −0.5% / 0 | 0 / 2.00% / 0.28% / 250 | 0 | 25,800 / 67% | 0 |
| 10 | 2036-11-09 | 0 | 25% / −19.2% / 18.0% | 30% / 0 | 1.90 / 1 | 4 / 1 | +1.5% / 0 | 0 / 1.90% / 0.25% / 250 | 0 | 26,400 / 70% | 0 |

O3 first passes in P4 and never passes O4 or O5.

## O4 tests

| P | End | D | C/ΔPE/M | K/I | PG/W | #/O3 | ΔCR/P | DI/PD/WO/R | O4 | S/Cap | O1 |
|---|---|---:|---|---|---|---|---|---|---:|---|---:|
| 1 | 2027-11-09 | 0 | 8% / +5.0% / 21.0% | 0% / 0 | 1.25 / 0 | 0 / 0 | −4.6% / 1 | 800 / 2.00% / 0.30% / 350 | 0 | 23,000 / 60% | 0 |
| 2 | 2028-11-09 | 0 | 10% / +4.0% / 21.0% | 0% / 0 | 1.45 / 0 | 0 / 0 | −15.4% / 1 | 1,600 / 3.20% / 0.55% / 500 | 0 | 23,800 / 65% | 0 |
| 3 | 2029-11-09 | 0 | 10% / +3.0% / 20.5% | 0% / 0 | 1.65 / 0 | 0 / 0 | −24.5% / 1 | 2,600 / 4.50% / 0.80% / 700 | 1 | 24,500 / 70% | 0 |
| 4 | 2030-11-09 | 0 | 10% / +2.0% / 20.5% | 0% / 0 | 1.85 / 0 | 0 / 0 | −27.0% / 1 | 2,200 / 5.00% / 0.90% / 650 | 1 | 25,200 / 73% | 0 |
| 5 | 2031-11-09 | 0 | 10% / +3.0% / 20.8% | 0% / 0 | 2.05 / 0 | 0 / 0 | −23.4% / 1 | 800 / 4.30% / 0.70% / 400 | 1 | 26,000 / 76% | 0 |
| 6 | 2032-11-09 | 0 | 10% / +4.0% / 21.0% | 0% / 0 | 2.25 / 0 | 0 / 0 | −17.7% / 0 | 0 / 3.50% / 0.50% / 300 | 0 | 27,000 / 80% | 0 |
| 7 | 2033-11-09 | 0 | 10% / +4.0% / 21.0% | 0% / 0 | 2.45 / 0 | 0 / 0 | −13.3% / 0 | 0 / 2.80% / 0.40% / 250 | 0 | 28,000 / 82% | 0 |
| 8 | 2034-11-09 | 0 | 10% / +3.0% / 21.0% | 0% / 0 | 2.60 / 0 | 0 / 0 | −9.8% / 0 | 0 / 2.40% / 0.35% / 250 | 0 | 29,000 / 84% | 0 |
| 9 | 2035-11-09 | 0 | 10% / +3.0% / 21.0% | 0% / 0 | 2.75 / 0 | 0 / 0 | −7.1% / 0 | 0 / 2.20% / 0.30% / 250 | 0 | 30,000 / 85% | 0 |
| 10 | 2036-11-09 | 0 | 10% / +2.5% / 21.0% | 0% / 0 | 2.90 / 0 | 0 / 0 | −4.8% / 0 | 0 / 2.00% / 0.28% / 250 | 0 | 31,000 / 85% | 0 |

O4 passes in P3–P5 and never passes O3 or O5.

## O5 tests

| P | End | D | C/ΔPE/M | K/I | PG/W | #/O3 | ΔCR/P | DI/PD/WO/R | O4 | S/Cap | O1 |
|---|---|---:|---|---|---|---|---|---|---:|---|---:|
| 1 | 2027-11-09 | 0 | 15% / −5.0% / 14.0% | 10% / 0 | 1.15 / 0 | 0 / 0 | −13.9% / 1 | 1,500 / 3.50% / 0.60% / 500 | 0 | 22,000 / 50% | 0 |
| 2 | 2028-11-09 | 0 | 30% / −19.3% / 5.0% | 30% / 1,500 | 1.05 / 1 | 3 / 0 | −31.1% / 1 | 3,000 / 6.00% / 1.20% / 1,200 | 1 | 20,500 / 35% | 0 |
| 3 | 2029-11-09 | 1 | 50% / −39.4% / −2.0% | 60% / 4,000 | 0.80 / 1 | 3 / 1 | −48.3% / 1 | 5,000 / 10.00% / 3.00% / 3,000 | 1 | 17,000 / 20% | 0 |
| 4–10 | 2030–36 | 1 | Not meaningful after default | — | — | — | — | — | — | — | — |

O5 also satisfies the O4 test in P2 and both O3 and O4 in P3. This is not an overlap failure: the partition tests default over the entire future first, so O5 has priority.

# Assumption register and justifications

| ID | Assumption | Values/outcomes | Evidence and classification | Uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.27% all outcomes | 4.86% Treasury + 4.41% Damodaran ERP; sourced facts and exact derived sum | Both published inputs move over time |
| A2 | Shares | 459.394174 million, constant | Latest cover shares plus 1.8 million dilutive awards; derived from M1–M2 | Treasury-stock-method dilution varies with future awards; no buyback accretion allowed |
| A3 | Excess assets | 2,269 | MP&E liquidity less Fabick payment/holdback and $5.0 billion minimum operating cash; derived plus labeled judgment | Minimum operating cash is not company guidance |
| A4 | L | 35.6629% in O1–O4 | Latest equity and MP&E debt from M1–M2; Financial Products funding separately matched | Future lender capacity could differ |
| A5 | FP operating funding | 88.6742% of finance receivables plus lease assets | $34,551 debt / $38,964 assets, derived from M8 | Mix and securitization can change |
| A6 | Revenue drivers | Segment schedules above | Q3 segment run rates; backlog and capacity evidence from M1, M5–M9; outcome paths are judgments | Long-dated orders, permits and customer credit are not fully disclosed |
| A7 | Segment margins | Schedules above | Five-year segment history from M4 and earlier 10-Ks; Q3 margins from M1; judgments by outcome | Tariffs, mix, pricing and underutilization are volatile |
| A8 | Capex | Industrial capex initially 1.8–4.8% of MP&E sales depending on outcome; leased capex 5–36% of FP revenue | Historical total capex 4.37–6.34% of revenue and management’s 4–5% MP&E target through 2030 | No project-level return or cancellation schedule disclosed |
| A9 | D&A | 3.2% of revenue in O1/O2; stress paths rise temporarily to 4.2% | Historical 3.20–4.61% of revenue; Q3 annualized $2,460 | Asset lives and impairment timing are uncertain |
| A10 | Working capital | 11–25% of revenue change, with release during contraction | Historical cash investment ranged from −0.23% to 3.03% of revenue; 9M26 inventory/receivable build in M1–M3 | Customer advances can make cash behavior non-linear |
| A11 | Tax | 23% of positive pretax income | Current management guidance and latest normalized rate, M3 and M5 | Jurisdiction mix and discrete items excluded |
| A12 | Interest | Base 4.85–5.00%; O3 up to 6%; O4 up to 6%; O5 5.5%, 8%, 12% | Q3 annualized MP&E interest/opening debt gives approximately 4.85%; high-A/mid-A ratings and available facilities in M3; stress spreads are judgments | No future term sheet exists |
| A13 | Terminal growth | O1 3.0%, O2 2.5%, O3/O4 2.0% | Judgments below forecast growth and within one point of P10 segment growth | Nominal growth and mix may differ |
| A14 | Terminal moat | Structural dealer distribution/service ecosystem | Research-stage classification from M4 and Caterpillar dealer evidence | Service attachment and pricing are not separately disclosed |
| A15 | Distress recovery | Common recovery zero; default P3 | Judgment conditional on O5’s insolvency/coercive mechanism | No current evidence indicates distress is developing |
| A16 | Partition operationalization | “Substantially operating” means at least 90%; material impairment threshold $1 billion | Judgments needed to make the Weigh rule observable | Company may use different disclosures |
| A17 | Impairment/restructuring tests | Test amounts are not separately subtracted from the schedules | Stress margins and corporate-cost paths already incorporate underutilization and recurring restructuring; impairment is treated as a noncash indicator | Separate cash/noncash disclosure could require later revision |

Acquisitions and dividends are not separate forecast lines. Owners fund any modeled shortfall at r without a share-count change. Excess assets are added once and are not simultaneously reserved against owner funding.

The terminal growth fades satisfy the policy: O1 P10 segment growth is 3.5–4.0% against 3.0% terminal growth; O2 is 2.5–3.0% against 2.5%; O3 is 2.0%; and O4 is 2.5% against 2.0%. P5-ratio sensitivities show the effect of withholding the modeled margin and reinvestment fade.

No time-boxed moat supports terminal excess returns. Capacity scarcity, backlog, product merit and data-center demand are explicitly excluded as terminal moats. O3 and O4 retain above-r returns only because the structural dealer/service system survives and because existing underutilized capacity supports recovery without equivalent new capital.

# Limitations

- Caterpillar does not disclose Power Generation revenue, service attachment, customer concentration, cancellation percentages or project-level capacity returns. The observable paths are judgments anchored to company targets and contract evidence.
- The September 30 balance sheet is used as the November 9 opening proxy. Apart from the disclosed Fabick payment, no unpublished valuation-date balance sheet was inferred.
- The fixed intersegment-elimination ratios and 25% finance share of D&A simplify consolidated accounting.
- Stress restructuring and impairment paths are embedded in margins rather than modeled as separate cash items, avoiding double counting but making normalization less granular.
- The high terminal returns are arithmetically driven by Caterpillar’s asset-light dealer structure, customer advances, asset-backed finance funding and reuse of installed capacity. If the dealer/service moat does not retain pricing or aftermarket demand, terminal value is overstated.
- The preliminary Weigh-stage owner-cash ranges are not reproduced by the detailed financing treatment. They should not be used to overwrite these schedules without identifying a missing reinvestment item or a calculation error.

# Change log

Values were not available before this stage; no outcome or probability changed.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — initial modeled value | O1 | 32% → 32% | Not modeled → $514.94 |
| M2 — initial modeled value | O2 | 37% → 37% | Not modeled → $391.26 |
| M3 — initial modeled value | O3 | 16% → 16% | Not modeled → $246.91 |
| M4 — initial modeled value | O4 | 14% → 14% | Not modeled → $285.90 |
| M5 — initial modeled value; equity floor binds | O5 | 1% → 1% | Not modeled → $0.00 |

**Probability-weighted scenario value: $389.08 per share.**

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 32% | $514.94 |
| O2 | Diversified Conversion | 37% | $391.26 |
| O3 | Capacity Overhang | 16% | $246.91 |
| O4 | Industrial Retrenchment | 14% | $285.90 |
| O5 | Financial Distress | 1% | $0.00 |