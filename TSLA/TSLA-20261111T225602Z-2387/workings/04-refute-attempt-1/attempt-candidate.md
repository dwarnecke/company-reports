# TSLA — Refute

**Valuation date:** November 11, 2026  
**Security:** Tesla, Inc. common stock, ticker TSLA, Nasdaq Global Select Market.

The original DCF arithmetic independently reproduces to the cent, but two applied assumption defects change the probability-weighted scenario value from **$42.93 to $47.73 per share**. Probabilities, outcome definitions, diluted shares, excess assets, hurdle rate and terminal RONIC remain unchanged.

## Findings

### R1 — Four schedules cease to represent their outcomes

The weigh stage explicitly defined settled owner-cash margins for periods 8–10. The model instead faded four outcomes below their own lower bounds:

| Outcome | Required settled owner-cash margin | Modeled periods 8 / 9 / 10 | Corrected periods 8 / 9 / 10 |
|---|---:|---:|---:|
| O2 Autonomy network | 12.5%–18.0% | 12.18% / 10.54% / 8.88% | **13.55% / 13.04% / 12.50%** |
| O3 Robot labor | 8.0%–14.0% | 9.27% / 7.82% / 6.68% | **9.22% / 8.02% / 8.00%** |
| O4 Vehicle revival | 5.0%–8.0% | 5.94% / 4.99% / 4.32% | **5.89% / 5.14% / 5.00%** |
| O5 Energy engine | 5.1%–9.0% | 5.70% / 4.98% / 4.52% | **5.62% / 5.18% / 5.10%** |

This is an assumption error, not an arithmetic error. Nothing found in the new primary-source review overturns the weigh-stage definitions, so the model is the side that was wrong.

The minimum correction raises effective operating margins only enough to keep owner cash within each outcome’s lower bound, using a non-rising terminal margin:

- O2 periods 8–10: 21.83% / 21.83% / 21.83%
- O3: 15.94% / 14.76% / 14.76%
- O4: 9.93% / 9.40% / 9.40%
- O5: 9.90% / 9.78% / 9.78%

Terminal reinvestment is increased with the additional NOPAT, so terminal RONIC remains exactly **9.39%**, not an unsupported excess return. The estimated effects are O2 **+$17.07**, O3 **+$6.32**, O4 **+$2.94**, O5 **+$1.77**, and weighted value **+$5.18 per share**.

### R2 — Operating-funding cost was omitted

The model classified $2.665 billion of automotive ABS notes, $651 million of energy ABS notes and $256 million of finance leases as operating funding, but charged interest only on the separately classified $5.968 billion of financial debt.

Tesla reports the ABS contractual ranges as 3.03%–5.82% and 5.08%–6.35%. Its audited lease note states that finance-lease interest is reported below operating income and gives a 4.7% weighted-average finance-lease discount rate. Under the policy, once these liabilities are treated as operating funding, their cost must be retained in operating margin. [Tesla Q3 2026 Form 10-Q, Note 8, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [Tesla 2025 Form 10-K, Note 10, pp. 75–76](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm).

The applied annual estimate is:

\[
2{,}665(4.425\%)+651(5.715\%)+256(4.7\%)
=\$167.163\text{ million}
\]

This is a derived estimate using filed principal and rate midpoints, not a sourced interest allocation. It reduces O1–O5 by **$0.39 each**, O6 by **$0.43**, O7 by **$0.12 unfloored** but $0 reported, and weighted value by **$0.38 per share**.

### R3 — O4 period-1 component was transcribed incorrectly

The O4 period-1 table reported $12.8135 billion for the first 42 days of Q4 2027. The stated day-weighting calculation gives:

\[
117{,}430\times\frac{42}{365}
=\$13{,}512.5\text{ million}
\]

The correction makes the five revenue components sum to $117.430 billion. It does not enter the annual DCF and has an exact **$0.00** per-share effect.

### R4 — Future asset-backed funding remains unresolved

Tesla issued $706 million net automotive ABS proceeds in Q3 and $344 million net energy ABS proceeds in Q2, with the underlying leased vehicles and financing receivables servicing principal and interest. [Tesla Q3 2026 Form 10-Q, Note 8, “Automotive Asset-backed Notes” and “Energy Asset-backed Notes,” pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

The model classified the opening liabilities as operating funding but did not forecast the associated eligible assets or roll the liabilities with them. This can understate owner cash when eligible assets grow. The amount cannot be applied responsibly because the schedules do not identify future leased vehicles and financing receivables separately from factories, compute and other PP&E, and future advance rates and performance triggers are unknown. The direction and size therefore cannot be computed for every outcome.

### R5 — O1 remains transaction-term dependent

O1 assumes an all-stock exchange at fair relative standalone value, making the SpaceX transaction neutral to existing TSLA holders. Tesla discloses only that a disinterested committee is exploring arrangements including a business combination; it gives no exchange ratio, agreement, fairness opinion or assurance of closing. [Tesla Q3 2026 Form 10-Q, Item 5, p. 41](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

This remains unresolved and unapplied. The effect could be positive or negative and cannot be bounded without transaction terms. O1’s $30.04 corrected value is therefore a provisional transaction-neutral value, not a valuation of the combined company.

## Corrections and rechecks

### Source freshness

As of November 11, 2026, Tesla’s latest SEC financial filing remained its October 22 Q3 2026 Form 10-Q, and its investor-relations page listed the October 21 Q3 release as the latest quarterly disclosure. No later company filing or announcement touching an outcome was found. [SEC Tesla filing history](https://www.sec.gov/edgar/browse/?CIK=1318605); [Tesla Investor Relations](https://ir.tesla.com/).

Online sources were retrieved November 11, 2026, through 18:10 CST.

### TTM baseline re-derivation

All three filing-period columns are sourced facts; TTM and owner cash are derived. USD millions.

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 94,827 | 78,669 | 69,926 | **103,570** |
| Net income attributable to common | 3,794 | 2,378 | 2,954 | **3,218** |
| D&A and impairment | 6,148 | 5,061 | 4,505 | **6,704** |
| Capex | 8,527 | 13,014 | 6,134 | **15,407** |
| Working-capital investment; negative is a source | (642) | (4,368) | (856) | **(4,154)** |
| SBC expense; not added back | 2,825 | 3,346 | 1,871 | **4,300** |
| Net borrowing | 40 | 880 | (566) | **1,486** |

\[
3{,}218+6{,}704-15{,}407-(-4{,}154)+1{,}486
=\boxed{\$155\text{ million}}
\]

The figures reproduce from Tesla’s statements of operations and cash flows. [Tesla 2025 Form 10-K, statements of operations and cash flows, pp. 46 and 49–50](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 6 and 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

### Constants and financing

The rate is unchanged:

\[
r=4.9800\%+4.4100\%=9.3900\%
\]

The first term is Treasury’s November 10, 2026 nominal ten-year par yield; the second is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Other checks:

- Diluted shares remain **3,541 million**. Tesla reported this Q3 diluted weighted count and states that unearned restricted awards are excluded until earned. The 3.953 billion legal shares outstanding include unearned restricted stock, so substituting the cover-page count would overstate current economic dilution. [Tesla Q3 2026 Form 10-Q, Note 2 EPS reconciliation, p. 12](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- Excess assets remain **$39.043 billion**.
- Invested capital independently reproduces as:

\[
(157{,}517-39{,}043)-(67{,}628-5{,}968)
=\$56{,}814\text{ million}
\]

- \(L=5{,}968/56{,}814=10.504453\%\).
- Every annual operating balance sheet satisfies invested capital = debt + common invested equity exactly; maximum reproduced error was $0.
- The probability sum is exactly **1.000000000000**.
- Owner funding of shortfalls, constant shares, SBC treatment and the equity floor were retained as policy conventions.

### Original model arithmetic

The independent reconstruction reproduced the original explicit-period PV, terminal PV, rate sensitivities and pre-fade sensitivities. Examples:

| ID | \(r-100\) bp | \(r+100\) bp | Pre-fade ratios | Maximum balance-sheet error |
|---|---:|---:|---:|---:|
| O1/O5 | 35.51 | 26.75 | 28.41 | 0 |
| O2 | 97.63 | 69.55 | 91.45 | 0 |
| O3 | 77.85 | 55.21 | 68.63 | 0 |
| O4 | 51.92 | 38.97 | 56.90 | 0 |
| O6 | 11.34 | 9.87 | 7.77 | 0 |

Thus the corrected values do not arise from changing discounting, terminal timing or arithmetic.

### Corrected settled-period economics

Revenue, D&A, capex, working capital and financing paths remain as modeled. The following are the corrected rows where outcome consistency matters most:

| ID | Period | Revenue | Effective operating margin | Common NI | Owner cash | Owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|
| O2 | 8 | 260,550 | 21.83% | 42,070 | 35,311 | 13.55% |
| O2 | 9 | 285,800 | 21.83% | 46,162 | 37,269 | 13.04% |
| O2 | 10 | 296,550 | 21.83% | 47,877 | 37,069 | 12.50% |
| O3 | 8 | 276,848 | 15.94% | 32,499 | 25,534 | 9.22% |
| O3 | 9 | 303,490 | 14.76% | 32,958 | 24,333 | 8.02% |
| O3 | 10 | 317,830 | 14.76% | 34,501 | 25,426 | 8.00% |
| O4 | 8 | 249,480 | 9.93% | 18,094 | 14,684 | 5.89% |
| O4 | 9 | 264,910 | 9.40% | 18,171 | 13,628 | 5.14% |
| O4 | 10 | 275,330 | 9.40% | 18,881 | 13,767 | 5.00% |
| O5 | 8 | 165,860 | 9.90% | 11,853 | 9,324 | 5.62% |
| O5 | 9 | 174,285 | 9.78% | 12,302 | 9,032 | 5.18% |
| O5 | 10 | 182,600 | 9.78% | 12,893 | 9,313 | 5.10% |

### Corrected terminal economics

All amounts are USD millions. Terminal reinvestment rate is **31.949%** and both direct and balance-sheet RONIC checks equal **9.39%** in every solvent outcome.

| ID | Revenue | Effective margin | D&A | Capex | WC investment | Reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 188,078 | 8.91% | 9,404 | 13,309 | 110 | 4,015 | 8,460 |
| O2 | 305,447 | 21.83% | 14,356 | 30,154 | 178 | 15,976 | 34,984 |
| O3 | 327,365 | 14.76% | 15,714 | 27,102 | 191 | 11,579 | 25,149 |
| O4 | 283,590 | 9.40% | 13,612 | 19,838 | 165 | 6,391 | 13,718 |
| O5 | 188,078 | 9.78% | 9,404 | 13,700 | 110 | 4,406 | 9,333 |
| O6 | 118,816 | 2.86% | 5,109 | 5,853 | 69 | 813 | 1,472 |

No terminal return above \(r\) rests on a moat. The research-stage moat classifications therefore do not create a valuation error: data, Supercharger access and direct distribution remain outcome-dependent, and OTA access remains time-boxed to the installed vehicle. Tesla’s own data also continue to show active rival and erosion channels, while no item was used to capitalize perpetual excess returns. [Tesla Q3 2026 Update, operational summary and infrastructure, pp. 5–8](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm).

### Corrected valuation

| ID | Explicit-period PV | Terminal PV | Excess assets | Equity value | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 | 13,352 | 53,960 | 39,043 | 106,355 | **$30.04** |
| O2 | 84,941 | 223,146 | 39,043 | 347,129 | **$98.03** |
| O3 | 50,689 | 160,413 | 39,043 | 250,145 | **$70.64** |
| O4 | 39,787 | 87,499 | 39,043 | 166,329 | **$46.97** |
| O5 | 14,053 | 59,534 | 39,043 | 112,630 | **$31.81** |
| O6 | (12,836) | 9,392 | 39,043 | 35,599 | **$10.05** |
| O7 | (56,906) | 0 | 39,043 | (17,863) unfloored | **$0.00** |

O7’s corrected unfloored value is negative **$5.04 per share**; the common-equity floor continues to bind.

The calculations are reproduced in [04-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/workings/04-refute-audit.ps1), SHA-256 `0272F78DE4C439067643C21C5991546FE586EF2E9B53FB78691D93B140ECE256`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | O2–O5 periods 8–10 fell below the settled owner-cash margins defining those outcomes. No new evidence overturned the definitions; correct the schedules to their lower bounds while retaining terminal RONIC = \(r\). | Confirmed | Yes | O2 **+$17.07**, O3 **+$6.32**, O4 **+$2.94**, O5 **+$1.77**; O1/O6/O7 $0; weighted **+$5.18**, estimates |
| R2 | Assumption | The model treated $3.316bn ABS notes and $256m finance leases as operating funding but omitted their cost from operating margin. Filed principal, coupon midpoints and the 4.7% lease rate give a $167.163m annual estimate. | Confirmed | Yes | O1–O5 **−$0.39 each**; O6 **−$0.43**; O7 $0 reported and **−$0.12 unfloored**; weighted **−$0.38**, estimates |
| R3 | Calculation error | O4’s first 42 days of Q4 2027 were printed as $12,813.5m; \(117{,}430\times42/365=\$13{,}512.5m\). The annual DCF used $117,430m and was unaffected. | Confirmed | Yes | O4 **$0.00**; weighted **$0.00**, exact |
| R4 | Assumption | Asset-backed balances were classified as operating funding but not rolled with eligible leased vehicles or financing receivables. Tesla’s 2026 ABS issuances confirm the mechanism, but the modeled schedules do not identify future eligible asset balances or advance rates. Add explicit asset/funding schedules when disclosed or modeled. | Unresolved | No | Cannot compute by outcome or weighted value because eligible asset growth and lender advance paths are missing |
| R5 | Assumption | O1 assumes a fair, transaction-neutral exchange although Tesla discloses no exchange ratio, agreement, fairness opinion or combined capitalization. Retain only as a labeled provisional value until terms exist. | Unresolved | No | O1 and weighted effect cannot be computed or bounded; value transfer could have either sign |

## Workings

This table compares the published model values with the independent reconstruction before applying R1 and R2.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 | $30.42 | **$30.42** |
| O2 | $81.35 | **$81.35** |
| O3 | $64.71 | **$64.71** |
| O4 | $44.42 | **$44.42** |
| O5 | $30.42 | **$30.42** |
| O6 | $10.48 | **$10.48** |
| O7 | $0.00; $(4.93) unfloored | **$0.00; $(4.93) unfloored** |
| **Probability-weighted** | **$42.93** | **$42.93** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R2 — retain operating-funding cost | O1 | 15% → 15% | $30.42 → $30.04 |
| R2 — retain operating-funding cost | O2 | 23% → 23% | $81.35 → $80.96 |
| R2 — retain operating-funding cost | O3 | 5% → 5% | $64.71 → $64.32 |
| R2 — retain operating-funding cost | O4 | 17% → 17% | $44.42 → $44.03 |
| R2 — retain operating-funding cost | O5 | 25% → 25% | $30.42 → $30.04 |
| R2 — retain operating-funding cost | O6 | 12% → 12% | $10.48 → $10.05 |
| R2 — retain operating-funding cost | O7 | 3% → 3% | $0.00 → $0.00; unfloored $(4.93) → $(5.04) |
| R1 — enforce outcome margin definition | O2 | 23% → 23% | $80.96 → $98.03 |
| R1 — enforce outcome margin definition | O3 | 5% → 5% | $64.32 → $70.64 |
| R1 — enforce outcome margin definition | O4 | 17% → 17% | $44.03 → $46.97 |
| R1 — enforce outcome margin definition | O5 | 25% → 25% | $30.04 → $31.81 |
| R3 — correct period-1 transcription | O4 | 17% → 17% | $46.97 → $46.97 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | SpaceX combination | 15% | **$30.04** |
| O2 | Autonomy network | 23% | **$98.03** |
| O3 | Robot labor | 5% | **$70.64** |
| O4 | Vehicle revival | 17% | **$46.97** |
| O5 | Energy engine | 25% | **$31.81** |
| O6 | Commodity squeeze | 12% | **$10.05** |
| O7 | Funding rupture | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$47.73** |