# CoreWeave, Inc. (Nasdaq: CRWV) — Model Stage

**Constants —** `r = 9.32% = 4.91%` U.S. Treasury nominal 10-year par yield dated November 24, 2026 **(S)** + `4.41%` Damodaran implied U.S. ERP dated November 1, 2026, trailing 12 months with adjusted payout **(S)**; valuation date November 24, 2026; diluted Class A-equivalent shares `614.125724 million` **(D)**; excess assets `$3,184 million` **(D/J)**; debt share `L = 92.1916%` **(D)**; schedules are unrounded USD millions except per-share amounts. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/24/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, ERP update, line “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 24, 2026.

Evidence labels: **S** = sourced; **D** = derived; **J** = judgment. Period 1 ends November 24, 2027; period 10 ends November 24, 2036. Cash flows occur at period-end. Displayed schedules are rounded to the nearest million, but the PowerShell model uses `[decimal]` inputs without intermediate rounding and repeated multiplication for discount factors. The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261125T035123Z-60d6/workings/03-model-dcf.ps1).

## Outcome schedules

CoreWeave has one reportable segment, its cloud-computing platform, so segment revenue equals consolidated revenue. In the schedules:

- `WC` is working-capital investment; a negative figure is a cash source.
- `Other` is acquisitions, strategic/VIE investment and other non-capex reinvestment.
- `Borrow` is `L × net investment`; a negative amount is repayment.
- `Owner CF = normalized NI to common + D&A − capex − WC − other + borrowing`.
- SBC is included in operating expense and is never added back.
- Negative owner cash flow is funded by owners at `r`, without issuing shares, as required by the stage rules.

### O1 — Durable platform

Period 1 revenue of `$24,427 million` bridges 37 days at the annualized Q4 2026 guidance run rate and 328 days at `$25.0 billion` next-year activity. Forge, managed services, recontracting and scarce energized capacity produce platform-like operating leverage. The period-10 margin reaches 30%, below Google Cloud’s Q3 2026 36.2% segment operating margin, but materially above competitive infrastructure economics.

| P | Revenue | Growth | Op. margin | EBIT | Interest | Tax | NI common | SBC included | D&A | Capex | WC | Other | Borrow | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24,427 | 147.1% | 10.0% | 2,443 | 3,754 | 0 | -1,312 | 977 | 11,000 | 40,000 | -6,000 | 489 | 21,654 | -3,146 |
| 2 | 34,197 | 40.0% | 20.0% | 6,839 | 5,465 | 0 | 1,375 | 1,197 | 17,000 | 40,000 | -3,000 | 684 | 19,069 | -241 |
| 3 | 44,457 | 30.0% | 24.0% | 10,670 | 6,971 | 193 | 3,505 | 1,334 | 22,000 | 36,000 | -1,500 | 667 | 12,139 | 2,477 |
| 4 | 55,126 | 24.0% | 27.0% | 14,884 | 7,930 | 1,738 | 5,215 | 1,378 | 26,000 | 32,000 | -500 | 551 | 5,579 | 4,743 |
| 5 | 65,049 | 18.0% | 29.0% | 18,864 | 8,371 | 2,623 | 7,870 | 1,431 | 29,000 | 28,000 | 0 | 650 | -322 | 7,897 |
| 6 | 74,156 | 14.0% | 30.0% | 22,247 | 8,346 | 3,475 | 10,426 | 1,483 | 31,000 | 24,000 | 300 | 556 | -5,664 | 10,906 |
| 7 | 81,571 | 10.0% | 30.0% | 24,471 | 7,898 | 4,143 | 12,430 | 1,631 | 32,000 | 22,000 | 500 | 612 | -8,194 | 13,124 |
| 8 | 88,097 | 8.0% | 30.0% | 26,429 | 7,251 | 4,795 | 14,384 | 1,762 | 32,000 | 21,000 | 600 | 440 | -9,182 | 15,161 |
| 9 | 93,383 | 6.0% | 30.0% | 28,015 | 6,525 | 5,372 | 16,117 | 1,868 | 32,000 | 21,000 | 700 | 467 | -9,065 | 16,885 |
| 10 | 98,052 | 5.0% | 30.0% | 29,416 | 5,809 | 5,902 | 17,705 | 1,961 | 32,000 | 22,000 | 800 | 490 | -8,030 | 18,385 |

Operating balance sheet:

| P | Net PPE | Operating NWC | Other operating capital | Operating assets | Debt | Book owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 85,778 | -18,354 | 7,612 | 75,036 | 69,176 | 5,859 | 0 |
| 2 | 108,778 | -21,354 | 8,295 | 95,719 | 88,245 | 7,474 | 0 |
| 3 | 122,778 | -22,854 | 8,962 | 108,886 | 100,384 | 8,502 | 0 |
| 4 | 128,778 | -23,354 | 9,514 | 114,938 | 105,963 | 8,975 | 0 |
| 5 | 127,778 | -23,354 | 10,164 | 114,588 | 105,641 | 8,948 | 0 |
| 6 | 120,778 | -23,054 | 10,720 | 108,444 | 99,976 | 8,468 | 0 |
| 7 | 110,778 | -22,554 | 11,332 | 99,556 | 91,782 | 7,774 | 0 |
| 8 | 99,778 | -21,954 | 11,773 | 89,597 | 82,600 | 6,996 | 0 |
| 9 | 88,778 | -21,254 | 12,239 | 79,763 | 73,535 | 6,228 | 0 |
| 10 | 78,778 | -20,454 | 12,730 | 71,054 | 65,506 | 5,548 | 0 |

Period 11 revenue is `$101,484 million`; NOPAT is `$22,834 million`; terminal net investment is `$5,328 million`; normalized NI is `$18,953 million`; borrowing is `$4,912 million`; and owner cash flow is `$18,537 million`. At `R = 15.00%`, terminal reinvestment is 23.33% of NOPAT.

Explicit-period PV is `$43,164 million`; terminal value is `$318,498 million`, with PV of `$130,650 million`. Adding `$3,184 million` of excess assets gives equity value of `$176,999 million`, or **$288.21 per share**, both floored and unfloored.

### O2 — Contracted utility

Period 1 revenue of `$23,079 million` uses `$23.5 billion` next-year activity, close to the `$23.814 billion` annual average implied by the first 24 months of the September RPO. Most contracted capacity is delivered, but margins fade after period 4 as customers rebid infrastructure and no enduring platform moat develops.

| P | Revenue | Growth | Op. margin | EBIT | Interest | Tax | NI common | SBC included | D&A | Capex | WC | Other | Borrow | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,079 | 133.4% | 10.0% | 2,308 | 3,754 | 0 | -1,446 | 923 | 11,000 | 38,000 | -5,500 | 462 | 20,247 | -3,161 |
| 2 | 30,002 | 30.0% | 18.0% | 5,400 | 5,354 | 0 | 47 | 1,140 | 16,500 | 35,000 | -2,000 | 450 | 15,627 | -1,277 |
| 3 | 36,903 | 23.0% | 21.0% | 7,750 | 6,588 | 0 | 1,161 | 1,292 | 21,000 | 30,000 | -500 | 369 | 8,176 | 469 |
| 4 | 43,176 | 17.0% | 22.0% | 9,499 | 7,234 | 0 | 2,265 | 1,382 | 24,500 | 26,000 | 0 | 432 | 1,781 | 2,114 |
| 5 | 48,357 | 12.0% | 22.0% | 10,639 | 7,375 | 609 | 2,655 | 1,451 | 27,000 | 23,000 | 300 | 363 | -3,077 | 2,915 |
| 6 | 52,710 | 9.0% | 21.0% | 11,069 | 7,132 | 984 | 2,953 | 1,476 | 28,500 | 20,000 | 500 | 264 | -7,132 | 3,557 |
| 7 | 56,399 | 7.0% | 20.0% | 11,280 | 6,568 | 1,178 | 3,534 | 1,523 | 29,000 | 18,000 | 600 | 282 | -9,328 | 4,324 |
| 8 | 59,783 | 6.0% | 19.0% | 11,359 | 5,831 | 1,382 | 4,146 | 1,495 | 29,000 | 17,000 | 700 | 299 | -10,142 | 5,005 |
| 9 | 62,772 | 5.0% | 18.5% | 11,613 | 5,030 | 1,646 | 4,937 | 1,569 | 28,500 | 17,000 | 800 | 314 | -9,575 | 5,748 |
| 10 | 65,283 | 4.0% | 18.0% | 11,751 | 4,274 | 1,869 | 5,608 | 1,632 | 28,000 | 18,000 | 900 | 326 | -8,089 | 6,293 |

Operating balance sheet:

| P | Net PPE | Operating NWC | Other operating capital | Operating assets | Debt | Book owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 83,778 | -17,854 | 7,585 | 73,509 | 67,769 | 5,740 | 0 |
| 2 | 102,278 | -19,854 | 8,035 | 90,459 | 83,395 | 7,063 | 0 |
| 3 | 111,278 | -20,354 | 8,404 | 99,328 | 91,572 | 7,756 | 0 |
| 4 | 112,778 | -20,354 | 8,835 | 101,259 | 93,353 | 7,907 | 0 |
| 5 | 108,778 | -20,054 | 9,198 | 97,922 | 90,276 | 7,646 | 0 |
| 6 | 100,278 | -19,554 | 9,462 | 90,186 | 83,144 | 7,042 | 0 |
| 7 | 89,278 | -18,954 | 9,744 | 80,068 | 73,816 | 6,252 | 0 |
| 8 | 77,278 | -18,254 | 10,043 | 69,067 | 63,674 | 5,393 | 0 |
| 9 | 65,778 | -17,454 | 10,356 | 58,680 | 54,098 | 4,582 | 0 |
| 10 | 55,778 | -16,554 | 10,683 | 49,907 | 46,010 | 3,897 | 0 |

Period 11 revenue is `$67,568 million`; NOPAT is `$9,122 million`; terminal net investment is `$3,426 million`; NI is `$6,396 million`; borrowing is `$3,158 million`; and owner cash flow is `$6,128 million`. With no terminal moat, `R = r = 9.32%`, so 37.55% of NOPAT is reinvested.

Explicit-period PV is `$11,760 million`; terminal value is `$105,295 million`, with PV of `$43,193 million`. Including excess assets gives equity value of `$58,136 million`, or **$94.66 per share**, both floored and unfloored.

### O3 — Capacity glut

Existing contracts initially support revenue, but supply, custom accelerators and customer-owned infrastructure weaken pricing and utilization after the first deployment wave. Working-capital inflows reverse as prepayments run off. Capex is curtailed, but interest and depreciation adjust more slowly.

| P | Revenue | Growth | Op. margin | EBIT | Interest | Tax | NI common | SBC included | D&A | Capex | WC | Other | Borrow | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21,731 | 119.8% | 6.0% | 1,304 | 3,754 | 0 | -2,450 | 869 | 10,500 | 34,000 | -4,500 | 326 | 17,817 | -3,959 |
| 2 | 26,077 | 20.0% | 8.0% | 2,086 | 5,162 | 0 | -3,076 | 1,043 | 15,000 | 22,000 | -500 | 261 | 6,233 | -3,604 |
| 3 | 28,163 | 8.0% | 5.0% | 1,408 | 5,654 | 0 | -4,246 | 1,127 | 18,000 | 12,000 | 2,000 | 141 | -3,558 | -3,945 |
| 4 | 26,755 | -5.0% | 0.0% | 0 | 5,373 | 0 | -5,373 | 1,070 | 18,500 | 6,000 | 3,000 | 0 | -8,758 | -4,631 |
| 5 | 24,079 | -10.0% | -5.0% | -1,204 | 4,681 | 0 | -5,885 | 963 | 17,000 | 5,000 | 2,500 | 0 | -8,758 | -5,143 |
| 6 | 22,875 | -5.0% | -2.0% | -458 | 3,989 | 0 | -4,447 | 915 | 14,000 | 6,000 | 1,500 | 0 | -5,992 | -3,939 |
| 7 | 22,875 | 0.0% | 1.0% | 229 | 3,516 | 0 | -3,287 | 801 | 11,500 | 7,000 | 500 | 57 | -3,635 | -2,979 |
| 8 | 23,333 | 2.0% | 3.0% | 700 | 3,229 | 0 | -2,529 | 817 | 10,000 | 8,000 | 300 | 117 | -1,460 | -2,405 |
| 9 | 24,033 | 3.0% | 4.0% | 961 | 3,113 | 0 | -2,152 | 721 | 9,000 | 8,500 | 300 | 120 | -74 | -2,146 |
| 10 | 24,754 | 3.0% | 5.0% | 1,238 | 3,108 | 0 | -1,870 | 743 | 8,500 | 9,000 | 300 | 124 | 852 | -1,942 |

Operating balance sheet:

| P | Net PPE | Operating NWC | Other operating capital | Operating assets | Debt | Book owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 80,278 | -16,854 | 7,449 | 70,873 | 65,339 | 5,534 | 0 |
| 2 | 87,278 | -17,354 | 7,710 | 77,634 | 71,572 | 6,062 | 0 |
| 3 | 81,278 | -15,354 | 7,851 | 73,775 | 68,014 | 5,761 | 0 |
| 4 | 68,778 | -12,354 | 7,851 | 64,275 | 59,256 | 5,019 | 0 |
| 5 | 56,778 | -9,854 | 7,851 | 54,775 | 50,498 | 4,277 | 0 |
| 6 | 48,778 | -8,354 | 7,851 | 48,275 | 44,505 | 3,769 | 0 |
| 7 | 44,278 | -7,854 | 7,908 | 44,332 | 40,870 | 3,462 | 0 |
| 8 | 42,278 | -7,554 | 8,024 | 42,748 | 39,410 | 3,338 | 0 |
| 9 | 41,778 | -7,254 | 8,145 | 42,669 | 39,337 | 3,332 | 0 |
| 10 | 42,278 | -6,954 | 8,268 | 43,592 | 40,188 | 3,404 | 0 |

Period 11 owner cash flow remains negative `$1,449 million`: revenue is `$25,620 million`, NOPAT `$961 million`, terminal net investment `$361 million`, NI negative `$1,420 million`, and borrowing `$333 million`. Terminal value is negative `$24,890 million`.

Explicit-period PV is negative `$23,036 million`; terminal PV is negative `$10,210 million`; after excess assets, unfloored equity is negative `$30,062 million`, or **negative $48.95 per share**. The floored value is **$0.00**. The company can remain a going concern while current common equity is economically exhausted because the model requires existing owners to finance every shortfall without issuing new shares.

### O4 — Delivery stall

Revenue conversion slips despite continuing customer demand. Idle construction, remediation, service credits and delayed financing keep EBIT below interest throughout the explicit forecast.

| P | Revenue | Growth | Op. margin | EBIT | Interest | Tax | NI common | SBC included | D&A | Capex | WC | Other | Borrow | Owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17,238 | 74.4% | -2.0% | -345 | 3,754 | 0 | -4,099 | 862 | 10,000 | 28,000 | -2,500 | 345 | 14,608 | -5,336 |
| 2 | 18,617 | 8.0% | -4.0% | -745 | 4,908 | 0 | -5,653 | 931 | 14,000 | 30,000 | 1,000 | 372 | 16,016 | -7,009 |
| 3 | 21,968 | 18.0% | -1.0% | -220 | 6,173 | 0 | -6,393 | 989 | 17,500 | 28,000 | 1,500 | 330 | 11,367 | -7,356 |
| 4 | 25,482 | 16.0% | 3.0% | 764 | 7,071 | 0 | -6,307 | 1,019 | 20,000 | 25,000 | 1,000 | 255 | 5,766 | -6,795 |
| 5 | 28,540 | 12.0% | 6.0% | 1,712 | 7,527 | 0 | -5,815 | 1,085 | 21,500 | 22,000 | 500 | 285 | 1,185 | -5,915 |
| 6 | 31,109 | 9.0% | 8.0% | 2,489 | 7,621 | 0 | -5,132 | 1,089 | 22,000 | 19,000 | 300 | 233 | -2,274 | -4,939 |
| 7 | 33,287 | 7.0% | 9.0% | 2,996 | 7,441 | 0 | -4,445 | 1,165 | 21,500 | 17,000 | 300 | 166 | -3,719 | -4,130 |
| 8 | 35,284 | 6.0% | 10.0% | 3,528 | 7,147 | 0 | -3,619 | 1,235 | 20,500 | 16,000 | 300 | 176 | -3,709 | -3,305 |
| 9 | 37,048 | 5.0% | 11.0% | 4,075 | 6,854 | 0 | -2,779 | 1,297 | 19,500 | 16,000 | 300 | 185 | -2,779 | -2,543 |
| 10 | 38,530 | 4.0% | 11.0% | 4,238 | 6,635 | 0 | -2,396 | 1,349 | 18,500 | 17,000 | 300 | 193 | -929 | -2,318 |

Operating balance sheet:

| P | Net PPE | Operating NWC | Other operating capital | Operating assets | Debt | Book owners’ capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 74,778 | -14,854 | 7,468 | 67,392 | 62,130 | 5,262 | 0 |
| 2 | 90,778 | -13,854 | 7,840 | 84,764 | 78,145 | 6,619 | 0 |
| 3 | 101,278 | -12,354 | 8,170 | 97,094 | 89,512 | 7,581 | 0 |
| 4 | 106,278 | -11,354 | 8,424 | 103,348 | 95,279 | 8,070 | 0 |
| 5 | 106,778 | -10,854 | 8,710 | 104,634 | 96,464 | 8,170 | 0 |
| 6 | 103,778 | -10,554 | 8,943 | 102,167 | 94,190 | 7,978 | 0 |
| 7 | 99,278 | -10,254 | 9,110 | 98,134 | 90,471 | 7,663 | 0 |
| 8 | 94,778 | -9,954 | 9,286 | 94,110 | 86,762 | 7,348 | 0 |
| 9 | 91,278 | -9,654 | 9,471 | 91,095 | 83,982 | 7,113 | 0 |
| 10 | 89,778 | -9,354 | 9,664 | 90,088 | 83,053 | 7,034 | 0 |

Period 11 revenue is `$39,878 million`, but NI remains negative `$1,631 million`; NOPAT is `$3,290 million`, terminal net investment `$1,236 million`, borrowing `$1,139 million`, and owner cash flow negative `$1,727 million`. Terminal value is negative `$29,681 million`.

Explicit-period PV is negative `$33,742 million`; terminal PV is negative `$12,175 million`; after excess assets, unfloored equity is negative `$42,733 million`, or **negative $69.58 per share**. The floored value is **$0.00**.

### O5 — Capital restructuring

This outcome is valued by a creditor waterfall, not a DCF. September 2026 book assets were `$91,481 million` and liabilities `$87,456 million` **(S)**. A 10% impairment to `$56,778 million` of net PPE—a `$5,678 million` loss **(J/D)**—is enough to reduce unfloored common equity to negative `$1,653 million`, or **negative $2.69 per share**, before restructuring costs, contract claims, or the `$47.4 billion` of uncommenced lease payments. Existing common therefore receives a floored **$0.00 per share**.

This is not an estimate of creditor recovery. It only establishes that the book-equity cushion is too small to support a positive middle-case common recovery under the restructuring outcome.

## Material assumptions

| Assumption | Value and outcomes | Evidence and status |
|---|---|---|
| Period 1 bridge | Q4 2026 revenue midpoint `$4,836m = $13,150m FY guidance midpoint − $8,314m nine-month actual`; annualized Q4 rate `$19,344m`. P1 equals `37/365 × $19,344m + 328/365 × next-year activity`. Next-year activity is `$25,000m` O1, `$23,500m` O2, `$22,000m` O3 and `$17,000m` O4. **D/J** | Management guided to FY2026 revenue of `$13.0–$13.3b` and exit ARR of `$20–$21b`. The filing reported `$132.3b` RPO, 36% expected in the first 24 months, implying `$23.814b` per year on a straight-line basis. [Q3 release, “Business Outlook”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm); [10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Revenue after P1 | O1 growth: 40%, 30%, 24%, 18%, 14%, 10%, 8%, 6%, 5%; O2: 30%, 23%, 17%, 12%, 9%, 7%, 6%, 5%, 4%; O3: 20%, 8%, -5%, -10%, -5%, 0%, 2%, 3%, 3%; O4: 8%, 18%, 16%, 12%, 9%, 7%, 6%, 5%, 4%. **J** | O1 assumes the weigh-stage platform moat; O2 chiefly converts RPO; O3 assumes renewal and utilization pressure after the supply wave; O4 delays conversion. The 10-Q says 98% of Q3 revenue came from commitments but also warns customers can switch or insource after contracts expire. [10-Q, Note 2 and Risk Factors “limited number of customers” and “current business model”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Operating costs and margins | Paths are shown in the schedules. P10 margins are 30% O1, 18% O2, 5% O3 and 11% O4. **J** | Q3 2026 cost of revenue was `$1,183m`, technology and infrastructure `$2,025m`, sales and marketing `$58m`, and G&A `$188m` on `$3,661m` revenue, producing a 5.7% GAAP margin **(S/D)**. Q3 D&A was approximately `$1.9b`; therefore expense excluding D&A was about 42% of revenue **(D)**. O1’s terminal margin remains below Google Cloud’s 36.2% Q3 2026 margin; Alphabet is a test, not a direct comparable. [CoreWeave 10-Q, statement of operations and MD&A cost sections](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [Alphabet 10-Q, Note 15, Google Cloud](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). |
| SBC | O1 fades from 4.0% to 2.0% of revenue; O2 from 4.0% to 2.5%; O3 from 4.0% to 3.0%; O4 from 5.0% to 3.5%. It remains inside operating expense and is not added back. **J** | Q3 SBC was `$160m`, 4.4% of revenue, and unrecognized RSU/RSA expense was `$1.8b` over about three years. [10-Q, Note 12, “Stock-Based Compensation Expense”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Capex | P1 capex is `$40b` O1, `$38b` O2, `$34b` O3 and `$28b` O4; subsequent amounts appear in the schedules. **J** | FY2026 guidance is `$37–$39b`. Management said a 2027 plan limited to committed backlog would leave capex approximately in line with 2026. O3 curtails uncommitted construction; O4 delays deployment. [Q3 release, “Business Outlook”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm); [Q3 transcript, pp. 5–6](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf). |
| D&A | P1 is `$10–$11b`, rising as recent deployments enter service and later declining or stabilizing by outcome. **J** | Nine-month 2026 D&A was `$4,429m`, including about `$1.9b` in Q3. Technology equipment has a six-year accounting life; data-center equipment is up to 12 years. [10-Q, cash-flow statement and Note 5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [2025 10-K, Note 1, “Property and Equipment” useful-life table](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm). |
| Working capital | P1 cash sources are `$6.0b` O1, `$5.5b` O2, `$4.5b` O3 and `$2.5b` O4. O1/O2 sources diminish; O3/O4 later consume cash as prepayments run off or contracts are delayed. **J** | Nine-month changes in receivables, prepaids, payables/accruals and deferred revenue produced an approximately `$1.918b` cash source **(D)**. Management expected about `$9b` of prepayments and deposits in the following three months, including more than `$3b` against already-deployed infrastructure. [10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [Q3 transcript, pp. 2 and 5–6](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf). |
| Other reinvestment | Initially 1.5%–2.0% of revenue and generally fades to 0.5%; exact amounts appear in the schedules. **J** | Nine-month 2026 cash investment included `$960m` in joint ventures/VIEs, `$173m` in strategic investments and `$44m` in other investing activities. These are modeled separately from PPE. [10-Q, cash-flow statement, investing activities](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Debt and `L` | Financing debt is `$47,522m = $46,873m` carrying debt + `$649m` finance leases. Invested capital is `$51,547m = debt + $4,025m equity`; therefore `L = 92.1916%`. Every going-concern period borrows `L × net investment`; negative net investment repays debt. **S/D** | The September balance sheet reports the debt, finance leases and equity. Management says DDTLs can finance 70%–100% of associated capex; the modeled `L` is inside that range. [10-Q balance sheet and Notes 8 and 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm); [Q3 transcript, p. 2](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf). Contract-level lender advances are undisclosed, so `L` remains a material limitation, particularly in O3/O4. |
| Interest and refinancing | 7.90% on opening debt each period; existing maturities are refinanced. **S/J** | Management reported a 7.9% weighted-average debt cost at Q3 and said DDTLs finance 70%–100% of associated capex. Actual Q4 guidance of `$1.05–$1.15b` interest is higher than the model’s first-period opening-debt charge because it reflects intra-period debt growth and accounting items. [Q3 transcript, pp. 2 and 5–6](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf); [Q3 release, “Business Outlook”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm). |
| Lease classification | `$18,697m` operating leases and related ROU assets are operating; rent remains in operating costs. `$649m` finance leases are financing debt. **S/J** | Classification follows the company’s balance-sheet and expense presentation. The model excludes `$47.4b` of uncommenced lease payments from current debt because neither the asset nor liability has commenced; they remain a major commitment risk. [10-Q, Note 8, “Leases” and “Leases Not Yet Commenced”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Taxes | `$4.3b` opening federal NOL; normalized cash tax is zero until positive pretax income exhausts it, then 25%. O1 first pays tax in P3; O2 in P5; O3/O4 pay none. **S/J** | The `$4.3b` NOL is from December 2025. The 25% rate approximates federal plus state tax. CoreWeave nevertheless recorded tax expense during 2026 losses because of valuation allowances and limitations, so modeled normalized cash tax will not equal GAAP tax. [2025 10-K, Note 13, federal NOL disclosure](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q3 10-Q, Note 12, “Income Taxes”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Excess assets | `$3,184m = $4,122m cash + $62m securities − $1,000m minimum operating cash`. Restricted cash of `$2,282m` is excluded. Income on excess assets is excluded from the forecast. **S/D/J** | Cash, securities and restricted cash come from the September balance sheet. The `$1b` minimum is a judgment, slightly above one month of TTM revenue. Announced post-quarter prepayments are not added as valuation-date cash because no subsequent balance sheet establishes how much had arrived, and the receipts are tied to future performance; they enter the WC forecast instead. [10-Q balance sheet and MD&A liquidity table](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| Diluted shares | `614.125724m = 465.847732m Class A + 90.277992m Class B + 23m options + 31m RSUs/RSAs + 4m warrants`. Constant in every outcome. The 100m shares underlying converts are excluded because the notes remain debt; including both would double-count them. **S/D** | Outstanding common shares are dated October 30, 2026; potential securities are dated September 30. [10-Q cover and Note 13, potentially dilutive securities table](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). Gross rather than treasury-stock treatment is conservative. |
| Operating balance sheet | Opening net PPE `$56,778m`; operating NWC negative `$12,354m`; other operating capital `$7,123m`, derived as the plug to `$51,547m` invested capital. Net PPE rolls by capex less D&A; NWC by WC investment; other capital by other reinvestment. `Operating assets = debt + book owners’ capital`; every displayed check is zero. **S/D** | The starting balances are from the September balance sheet. “Other operating capital” includes the net operating-lease position, goodwill, intangible and other operating balances not separately forecast. It is an aggregated model line, not a reported balance. |
| Terminal growth | `g = 3.50%` in all outcomes. P10 growth is 5% O1, 4% O2, 3% O3 and 4% O4, each within two points of `g`. **J** | The rate is below the 4.91% nominal Treasury yield and is not inferred from the stock price or analyst forecasts. |
| Return on new capital | O1 `R = 15.00%`; O2–O4 `R = r = 9.32%`. Resulting P11 reinvestment/NOPAT is 23.33% O1 and 37.55% O2–O4. **J/D** | Only O1 carries the weigh-stage moat beyond period 10. The 15% return is deliberately below Damodaran’s January 2026 26.35% lease-and-R&D-adjusted after-tax ROIC for 64 U.S. computer-services companies. [Damodaran, “Return on Capital by Sector,” Computer Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). The benchmark is broad and not a direct neocloud peer. |
| Historical ROIC | FY2024 2.61%, FY2025 negative 0.27%, TTM September 2026 negative 0.20%. **D** | NOPAT uses reported EBIT and a 25% tax where positive; invested capital is financial debt, finance leases, common equity and pre-IPO preferred capital. These figures are accounting returns during a rapid build and are not evidence of O1’s terminal return. [2025 10-K balance sheets, debt note and statements of operations](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). |
| O5 recovery | 10% net-PPE haircut; liabilities otherwise at book; common recovery floored at zero. **J** | A 10% PPE impairment alone exceeds book equity. This is consistent with the weigh-stage restructuring premise but does not model individual secured-creditor recoveries, lease rejection, administrative costs or contract transfer values. |

All sources above were retrieved November 24, 2026. The model does not use the share price, analyst estimates or price targets.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 30.0% | High utilization, paid-off cohorts, software/orchestration leverage, sustained older-GPU usefulness and sales/overhead leverage; SBC remains 2% of revenue | Structural integrated-workflow/customer-captivity moat assumed; ends if customers migrate cheaply or rivals match performance and financing | 15.00%; P11 reinvestment is 23.33% of NOPAT | Damodaran U.S. Computer Services lease-and-R&D-adjusted after-tax ROIC 26.35%; Google Cloud Q3 margin 36.2% is a profitability cross-check, not an ROC measure |
| O2 | 18.0% | Contract conversion, utilization and overhead leverage offset by recurring hardware replacement, power, rent and competitive rebidding | None | 9.32%; P11 reinvestment is 37.55% of NOPAT | None; `R = r` |
| O3 | 5.0% | Lower utilization and renewal pricing, partially offset by capex cuts and debt repayment | None | 9.32%; P11 reinvestment is 37.55% of NOPAT | None; `R = r` |
| O4 | 11.0% | Gradual recovery from delayed sites, but remediation, service costs and excess financing burden persist | None | 9.32%; P11 reinvestment is 37.55% of NOPAT | None; `R = r` |

## Sensitivities

“Ratios held” keeps period-4 operating margin and capex/revenue, D&A/revenue and WC-investment/revenue ratios through periods 5–10. In the rate sensitivities, no-moat `R` moves with `r`; O1’s 15% `R` remains fixed. “Without new borrowing” permits repayment when net investment is negative but no positive borrowing.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $362.22 | $236.47 | $217.77 | $178.39 |
| O2 | $118.63 | $77.81 | $47.08 | $71.10 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |
| O5 | $0.00 | $0.00 | N/A | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.15 | $288.21 |
| O2 | Contracted utility | 0.40 | $94.66 |
| O3 | Capacity glut | 0.20 | $0.00 |
| O4 | Delivery stall | 0.15 | $0.00 |
| O5 | Capital restructuring | 0.10 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$81.10** |