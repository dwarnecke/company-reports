# LULU refute — valuation date November 24, 2026

Three findings were applied. The corrected probability-weighted value is **$100.29 per share**, up **$0.14** from $100.15. Outcome definitions and probabilities remain unchanged.

Unless marked otherwise, dollar figures are USD millions. “Sourced” means reported by the cited primary source; “derived” means arithmetic; “judgment” means a forecast, normalization, or recovery assumption. The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261124T201940Z-59c9/workings/04-refute-recompute.ps1:1). It uses `[decimal]` arithmetic, repeated discounting, and passes the known check `100 / 1.10 / 1.10 = 82.644628099174`.

## Findings

### Discount rate

The model used the November 23 Treasury yield of 4.92%, but Treasury’s table now contains a newer valuation-date row: the November 24 nominal 10-year par yield was **4.91% sourced**. Damodaran’s November 1 trailing-12-month adjusted-payout premium remains **4.41% sourced**. The corrected rate is therefore:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.32% derived**, not 9.33%.

Sources: [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 24, 2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved November 24, 2026; [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 estimate](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved November 24, 2026.

The November 24 company release only schedules Q3 results for December 8; it contains no new operating results. There is therefore no post-valuation financial evidence to change the outcomes. [lululemon, “announces third quarter fiscal 2026 earnings conference call,” November 24, 2026](https://corporate.lululemon.com/newsroom/press-releases/2026/11-24-2026-113020277), retrieved November 24, 2026.

### Baseline and normalization

The independently re-derived reported TTM baseline agrees with research:

- Revenue: **$11,093.955 derived**
- Operating income: **$1,978.775 derived**
- Net income: **$1,417.977 derived**
- D&A: **$539.651 derived**
- Capex: **$627.697 derived**
- Narrow working-capital investment: **$(221.953) derived**, meaning a release
- SBC: **$91.231 derived**, already expensed
- Other reinvestment: **$84.857 derived**

These equal FY2025 plus H1 FY2026 less H1 FY2025. The underlying figures agree with the audited annual statements and interim filing. [SEC, lululemon FY2025 Form 10-K, statements of operations and cash flows, pp. 45–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), filed March 17 and retrieved November 24, 2026; [SEC, lululemon Q2 FY2026 Form 10-Q, statements pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), filed September 3 and retrieved November 24, 2026.

Reported TTM owner cash flow is:

`1,417.977 + 539.651 − 627.697 − (−221.953) − 84.857 = $1,467.027 derived`.

The normalization bridge was incomplete. It added back $20.3 million of FY2025 transition and proxy costs but omitted **$24.8 million sourced** of proxy-contest costs incurred in H1 FY2026. The filing identifies $24.8 million for the first two quarters, of which $13.4 million occurred in Q2. [SEC, Q2 FY2026 Form 10-Q, MD&A “Selling, General and Administrative Expenses,” pp. 23 and 27](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026.

Applying the same non-recurring treatment selected by research:

- Normalized TTM operating income changes from **$1,864.575 to $1,889.375 derived/judgment**.
- Using the derived H1 effective tax rate of `229.157 / 753.428 = 30.42%`, normalized net income changes from **$1,335.178 to $1,352.435 derived/judgment**.
- Normalized owner cash flow becomes  
  `1,352.435 + 539.651 − 627.697 − (−221.953) − 84.857 = $1,401.485 derived/judgment`.
- Approximate historical ROIC changes from **34.05% to 34.51% derived/judgment**.

Treating proxy costs as non-recurring remains a judgment: they persisted across two fiscal periods. The correction makes the chosen normalization internally consistent; it does not affect the DCF, whose forecasts start from guidance and operating-margin assumptions rather than normalized TTM income.

### Outcomes and probabilities

The outcome structure survives refutation:

- W1 requires restoration of a global, full-price customer preference.
- W2 requires the moat to survive regionally but not globally.
- W3 assumes customer preference and excess returns fail globally.
- W4 requires formal restructuring and is properly separate under the restructuring exception.

Faster or slower versions of these paths are tails rather than missing outcomes. Their rationales contain evidence both for and against, and their probabilities sum exactly to 1.00. No probability rests on an analyst target or market price.

The Q2 filing’s all-region comparable-sales weakness supports W3 and argues against W1/W2, but that evidence was already incorporated in their rationales: Americas comparable sales fell 12%, China fell 8% constant currency, and Rest of World fell 3% constant currency. [SEC, Q2 FY2026 Form 10-Q, MD&A pp. 20–24](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026.

### Moats and terminal returns

The research-stage moat classification also holds, with important limits:

- Trademarks remain a narrow structural legal barrier but do not justify excess returns.
- Customer captivity, controlled DTC, product know-how, and scale are correctly outcome-dependent rather than structural.
- Product technology alone is not a moat. The company states that its fabrics and manufacturing technology generally are not patented, are often supplier-controlled, and can be imitated. [SEC, Q2 FY2026 Form 10-Q, Risk Factors pp. 37–38 and 46–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026.
- Against that weakness, FY2025 gross margin remained 56.6%, while stores plus e-commerce generated a derived 89.8% of revenue. These demonstrate present premium economics and direct guest access, although not contractual switching costs. [SEC, FY2025 Form 10-K, MD&A p. 28 and Note 3 pp. 56–57](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), retrieved November 24, 2026.

W1’s **15.77% judgment** return on new capital is conditional on the global outcome-dependent moat surviving and equals Damodaran’s January 2026 lease- and R&D-adjusted after-tax U.S. apparel benchmark. W2’s regional moat covers **43.14% derived** of period-10 revenue. Illustratively weighting 15.77% only to international revenue and corrected `r=9.32%` elsewhere gives **12.10% derived**, slightly above the model’s conservative 12.00%. [Damodaran, “Return on Capital by Sector—US,” Apparel row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), data as of January 2026 and retrieved November 24, 2026.

W3 correctly has no terminal moat and therefore must have `R=r`. The base model observed this equality, but its rate sensitivities did not: they changed `r` while leaving `R` fixed at 9.33%. That sensitivity error is corrected by setting `R` equal to each sensitivity rate.

### Forecast economics and arithmetic

Period 1 remains consistent with the stated timing. The weights sum to 1.003604 because November 25, 2026 through November 24, 2027 contains 365 days, while the intervening 52-week fiscal year contains 364 days. The apparent excess is one day, not duplicated revenue.

Period-1 revenue remains:

- W1: **$10,567.2 derived**
- W2: **$10,526.7 derived**
- W3: **$10,052.5 derived**

The first two are modestly above the $10,425 midpoint because they include part of FY2027 under their recovery or international-growth assumptions. W3 is below it because its causal path assumes further deterioration. Management’s FY2026 revenue range was $10.350–$10.500 billion, Q3 guidance was $2.290–$2.320 billion, and the assumed tax rate was approximately 30%. [lululemon, “Second Quarter Fiscal 2026 Results,” 2026 Outlook](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733), issued September 3 and retrieved November 24, 2026.

Period-10 operating margins remain supported as outcome-specific judgments:

- W1’s 15% and W2’s 13% sit below LULU FY2025’s 19.9% but above Nike FY2026’s derived 8.18%.
- W3’s 6% lies between Nike’s 8.18% and Under Armour’s latest six-month 2.63%.

Nike’s margin is derived as `(19,911 − 16,114) / 46,398`; Under Armour’s is `61.530 / 2,339.670`. [Nike FY2026 Form 10-K, consolidated statements of income p. 55](https://www.sec.gov/Archives/edgar/data/320187/000032018726000088/nke-20260531.htm), retrieved November 24, 2026; [Under Armour Q2 FY2027 Form 10-Q, statement of operations p. 2](https://www.sec.gov/Archives/edgar/data/1336917/000133691726000163/ua-20260930.htm), retrieved November 24, 2026.

Period-10 consolidated growth is approximately 3.18% for W1, 2.77% for W2 and 1.50% for W3, each within two percentage points of its terminal growth rate.

The independent calculation reproduced every original per-share value before changing inputs. It also established:

- Owner cash flow equals net income minus net investment, to less than $0.000000000001 in every period.
- Every operating balance sheet balances exactly; inventory and implied PP&E depreciation remain positive.
- Every terminal investment uses `(g / R) × period-11 NOPAT`.
- SBC remains expensed and is never added back.
- `L=0`, so the no-new-borrowing sensitivity equals base.
- All forecast owner cash flows are positive, so owners do not need to fund an explicit shortfall.
- W4 recovered assets of $3,026.112 and claims/costs of $3,144.091 reproduce unfloored equity of $(117.978), or approximately $(1.07) per share; the common value remains floored at zero.

The latest balance-sheet cash, no-funded-debt position, and subsequent $118.8 million repurchase were confirmed. [SEC, Q2 FY2026 Form 10-Q, balance sheet p. 3 and Notes 4 and 9 pp. 10 and 14–15](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026.

The excess-assets estimate remains a conservative judgment, not a verified November balance: post-August operating cash movements and repurchases other than the disclosed $118.8 million are unknown, and the August geographic cash split was not disclosed. The share count likewise remains an August proxy. Neither can be corrected from available primary evidence.

## Corrections

With `r=9.32%`:

- W1 has period-11 NOPAT of $1,711.501, net investment of $271.322, owner cash flow of $1,440.178, terminal value of $21,116.986, explicit PV of $7,501.217 and terminal PV of $8,662.350. Adding $361.777 excess assets gives equity of $16,525.344 and **$149.24 per share derived**.
- W2 has period-11 NOPAT of $1,263.187, net investment of $263.164, owner cash flow of $1,000.023, terminal value of $14,663.093, explicit PV of $5,641.711 and terminal PV of $6,014.913. Equity is $12,018.401, or **$108.54 per share derived**.
- W3 has period-11 NOPAT of $421.275, `R=r=9.32%`, net investment of $67.802, owner cash flow of $353.473, terminal value of $4,520.115, explicit PV of $3,143.567 and terminal PV of $1,854.186. Equity is $5,359.530, or **$48.40 per share derived**.
- W4 remains **$0.00 per share derived after flooring**.
- The probability-weighted result is **$100.286693 derived**, reported as **$100.29 per share**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model used Treasury’s November 23 4.92% yield although the newer November 24 row reports 4.91%, making `r=9.32%`; Treasury daily par-yield table, November 24 row, retrieved November 24, 2026. | Confirmed; applied | **+$0.14/share** |
| R2 | Calculation error | W3’s rate sensitivities changed `r` but left terminal `R` fixed even though the no-moat policy requires `R=r`; [original calculation](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261124T201940Z-59c9/workings/03-model-dcf.ps1:310). | Confirmed; applied | $0.00 base value; sensitivities corrected |
| R3 | Calculation error | The normalized TTM bridge omitted $24.8 million of H1 FY2026 proxy-contest costs despite adding back earlier contest costs; LULU Q2 FY2026 10-Q, MD&A p. 27, retrieved November 24, 2026. | Confirmed; applied | $0.00; historical baseline only |
| R4 | Calculation error | The period-one weights were suspected of double counting because they sum to 1.003604, but the forecast contains 365 days versus a 364-day 52-week fiscal year. | Rejected | — |
| R5 | Assumption | The four outcomes were challenged as overlapping or incomplete, but global moat recovery, regional survival, global failure and formal restructuring are causally distinct and restructuring is separately permitted. | Rejected | — |
| R6 | Assumption | W1/W2 terminal returns were challenged as unsupported by a sufficiently broad moat, but W1 is conditional on global moat survival and W2’s 43.14% international share supports a derived 12.10% blended benchmark versus the modeled 12.00%. | Rejected | — |
| R7 | Calculation error | Independent reconstruction reproduced the original owner cash flows, discounting, terminal investments, recovery totals and per-share values, while all exact balance-sheet checks were zero. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 Product renewal | $149.02 | $149.02 |
| W2 Regional franchise | $108.38 | $108.38 |
| W3 Brand commoditization | $48.36 | $48.36 |
| W4 Formal retrenchment | $0.00; unfloored $(1.07) | $0.00; unfloored $(1.07) |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $174.91 | $130.12 | $149.24 | $162.65 |
| W2 | $126.43 | $95.20 | $108.54 | $113.42 |
| W3 | $53.38 | $44.37 | $48.40 | $48.17 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Product renewal | 0.30 judgment | $149.24 derived |
| W2 | Regional franchise | 0.40 judgment | $108.54 derived |
| W3 | Brand commoditization | 0.25 judgment | $48.40 derived |
| W4 | Formal retrenchment | 0.05 judgment | $0.00 derived |
| **Total** | **Probability-weighted value** | **1.00** | **$100.29 derived** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| R1 | W1 | 0.30 -> 0.30 | $149.02 -> $149.24 (**+$0.22** from unrounded values) |
| R1 | W2 | 0.40 -> 0.40 | $108.38 -> $108.54 (**+$0.15** from unrounded values) |
| R1 | W3 | 0.25 -> 0.25 | $48.36 -> $48.40 (**+$0.04** from unrounded values) |