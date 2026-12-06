# LPLA refutation

**Corrected probability-weighted value is $316.75 per diluted share, up $0.72 from $316.03.** I deducted the dividend payable on the valuation date and carried the existing debt coupons through their contractual maturities. The five outcomes and their probabilities are unchanged.

## Evidence and working

I rebuilt the valuation from the filed financial statements and the model’s published driver assumptions in a separate PowerShell script. Before corrections, it matched all five modeled values and every reported sensitivity to the cent. It also reconciled opening debt principal and every annual operating balance sheet, including the sensitivities. The largest balance difference was below $0.000001 million. The script prints the annual schedules and the effect of applying each correction in order. [04-refute-rebuild.ps1](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261130T210943Z-4760/workings/04-refute-rebuild.ps1)

### Baseline, timing and cash flow

The independent trailing bridge is FY2025 plus nine months of 2026 less nine months of 2025, in USD millions. The operating-income proxy adds back corporate borrowing interest to pretax income. Working capital sums the signed cash-flow movements and treats a cash use as positive. [LPL, FY2025 Form 10-K, pp. 67 and 70–71](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [LPL, September 2026 Form 10-Q, pp. 18 and 22–23](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

| Line | FY2025 | 9M2026 | 9M2025 | Rebuilt TTM |
|---|---:|---:|---:|---:|
| Revenue | 16,989.479 | 15,469.087 | 12,057.009 | 20,401.557 |
| Pretax income | 1,149.507 | 1,485.214 | 751.946 | 1,882.775 |
| Corporate borrowing interest | 403.406 | 307.628 | 297.793 | 413.241 |
| Net income | 863.024 | 1,092.226 | 562.305 | 1,392.945 |
| Total D&A | 630.012 | 543.803 | 442.639 | 731.176 |
| Cash capex | 570.376 | 594.897 | 398.695 | 766.578 |
| SBC | 79.362 | 68.693 | 58.979 | 89.076 |
| Working-capital investment excluding advisor loans | 846.340 | 447.595 | 1,031.270 | 262.665 |
| Advisor-loan cash funding | 1,751.748 | 761.403 | 1,565.992 | 947.159 |
| Loan forgiveness | 430.787 | 435.975 | 295.429 | 571.333 |
| Acquisitions net of cash acquired | 1,787.592 | 336.295 | 1,730.077 | 393.810 |
| Financing-classified contingent acquisition payments | 47.395 | 29.438 | 34.895 | 41.938 |

Trailing operating income is **$2,296.016 million**, total working-capital investment including loans is **$1,209.824 million**, and advisor-loan funding above forgiveness is **$375.826 million**. The last figure matters because the forecast already expenses loan amortization in net income. Subtracting only the modeled net loan asset build in other investment captures the remaining cash cost. SBC is charged in net income throughout. The diluted denominator is **78.178413 million**, using the October 27 basic count plus 0.310 million quarterly dilutive equivalents. It remains an estimate of valuation-date dilution. [LPL, September 2026 Form 10-Q, cover, cash flows and Notes 6 and 13](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

Treasury’s November 30 nominal 10-year par yield was **0.0493**, and Damodaran’s November 1 adjusted trailing-payout implied U.S. ERP was **0.0441**. Their decimal sum is **0.0934**. I confirmed the probabilities total **1.00** and discounted November 30, 2027 through November 30, 2036 cash flows by successive multiplication. The first period includes one month of the Q4 2026 forecast and eleven months of 2027. The reconstructed Q4 revenue and normalized EBIT were **$5,530.0 million** and **$664.0 million**. Q3 reported revenue was $5,344.0 million, and its $591.0 million EBIT proxy rises to about $674.1 million after the disclosed acquisition-cost adjustment. The Q4 bridge uses the $565 million midpoint for core G&A, $160 million for transition-assistance amortization and $130 million for property and software D&A, consistent with guidance. The revenue uplift is an estimate based on the fee, sweep and asset trends. [U.S. Treasury, daily par curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [LPL, Q3 2026 earnings release, income statement and acquisition-cost reconciliation](https://www.sec.gov/Archives/edgar/data/1397911/000162828026067590/a2026q3earningsrelease.htm), [LPL, Q4 2026 Outlook Summary, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1)

### Outcomes, moats and fade

**The five causes remain distinct.** Commonwealth attrition is evidence that moving is possible. It does not establish ongoing erosion across the installed LPL base. Management reported 98% overall asset retention over the twelve months to Q3, separately from its 83% pre-conversion estimate for Commonwealth. LPL’s own Commonwealth page confirms the combination, while the filings and releases reviewed through November 30 did not establish final retained assets or production. B remains the case where sweep economics reset while the platform survives. The sector enforcement record supports that mechanism, and the court’s order granting leave to amend establishes no damages or pricing remedy. C requires persistent portability and bargaining pressure across the platform. D requires practice income during ownership and cash recycling at successor handoff, a different source of returns supported by an existing acquisition program. The undisclosed cohort returns and sale proceeds are reflected in D’s low probability and the existing carrying-cost handoff assumption. E remains a slim funding-failure case given the November issuance and disclosed covenant headroom. These checks support the existing weights. [LPL, October 27 earnings call, pp. 3, 7, 9 and 14](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e#page=3), [LPL, Commonwealth integration page](https://www.lpl.com/commonwealth.html), [LPL, SEC filing index](https://investor.lpl.com/financials/sec-filings), [SEC, Wells Fargo and Merrill cash-sweep enforcement release](https://www.sec.gov/newsroom/press-releases/2025-16), [S.D. California, In re LPL Financial Cash Sweep Litigation, ECF 126, pp. 14–15](https://law.justia.com/cases/federal/district-courts/california/casdce/3%3A2024cv01228/789158/126/), [LPL, Q3 investor presentation, p. 27](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d#page=27)

**The terminal return premium rests on the core platform.** FINRA’s transfer rule facilitates authorized securities transfers. Practices still face the work of moving billing, custody, compliance and service workflows, and smaller platforms must build or buy shared clearing and supervision. The barriers operate across LPL’s sole reportable segment. Rival scaled platforms and recurring recruiting expense limit the returns LPL can retain. I independently obtained **15.27%** for the Raymond James benchmark using pretax income of $3,075 million, senior-note interest of $172 million, tax of $707 million and average book equity plus senior notes of $16,375 million. Its banking and capital-markets businesses limit direct comparability. LPL’s trailing book ROIC of 13.09% provides a second check on the 12.00% judgment in A, B and D. B’s premium rests on the surviving platform, and D’s rests on the platform through handoff. C uses 9.34%. The moat test governs `R`; the operating cost and revenue schedules govern margin. [FINRA Rule 11870, paragraphs (a)–(b)](https://www.finra.org/rules-guidance/rulebooks/finra-rules/11870), [LPL, FY2025 Form 10-K, Business and Competition](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [LPL, September 2026 Form 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [Raymond James, FY2026 Form 10-K, consolidated statements and Note 22](https://www.sec.gov/Archives/edgar/data/720005/000072000526000086/rjf-20260930.htm)

**The margin and reinvestment paths reconcile.** From periods 1 to 10, each additional dollar of revenue earns **12.01¢** of EBIT in A, **9.61¢** in B, **−3.33¢** in C and **14.94¢** in D. A benefits from slow overhead growth. B loses cash yield despite higher balances. C grows gross assets while fee compression, richer advisor terms and recruiting costs reduce EBIT. D’s higher marginal contribution includes practice income and carries a larger initial cash investment. I independently froze period-5 margin, capex, D&A, non-loan ΔWC and advisor-loan build ratios for periods 6–10. Period-10 revenue growth of 3.60%, 3.43%, 2.29% and 3.74% respectively is within 0.24 percentage points of each terminal rate. Period-11 net investment equals `(g / R) × NOPAT` in all four cases. The resulting step-up from period 10 is a conservative additional charge for mature growth. Opening debt, September book capital and `L` reconcile, and the going-concern cases remain within the model’s funding envelope. C’s tighter late-period coverage remains part of that case. [LPL, September 2026 Form 10-Q, MD&A expense reconciliation, Debt and Related Covenants and Notes 4, 6 and 9](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm)

## Corrections

**R1 · Deduct the valuation-date dividend.** LPL declared **$0.30 per common share**, payable November 30 to November 12 holders. The model used the pre-dividend cash balance from the earlier capitalization bridge. The equity valued on November 30 carries the residual cash after settling that prior entitlement. Using the latest filed basic count as the record-date proxy, the cash amount is **$23.360524 million**. Excess assets fall from **$112.759 million** to **$89.398476 million**. The operating cash reserve and the income strip calibrated to the pre-dividend run rate stay in place. The division between parent cash and cash held in regulated subsidiaries remains an estimate of normal access. LPL distinguishes regulatory minimums from excess capital, and the filing identifies approval thresholds for distributions. The model’s $450 million reserve remains the allowance for operating and upstreaming needs. This correction reduces weighted value by **$0.29 per share**. E’s unfloored recovery falls from −$13.05 to −$13.34 per share, leaving common recovery at zero. [LPL, September 2026 Form 10-Q, cover, MD&A Corporate Cash and Notes 14 and 17](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL Holdings, November 2026 Form 424B5, Capitalization, p. S-24](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=26)

**R2 · Carry existing coupons through maturity.** The model applied the marginal financing rate to all opening principal, including fixed notes whose coupons are already contracted. I tied the tranche schedule to **$8,253.4 million** of as-adjusted opening principal. Existing fixed coupons apply through scheduled maturity, using the proportion of each annual period before maturity. The two floating tranches use their latest filed rates of 5.151% and 5.299% until modeled replacement. The November 5.850% notes retain their filed coupon. Replacements and incremental borrowing use the model’s existing scenario rates, including C’s progressively higher spread. Period-1 interest falls from **$482.824 million** to **$439.408 million** in all four cases, based on a **$438.808 million** opening coupon run rate and the two notes refinancing during period 1. Management’s Q4 guide of about $116.8 million is an expense forecast for the quarter spanning the financing, whereas the correction uses cash coupons on post-offering principal. Fee amortization, future floating resets and early redemption are outside this coupon estimate. The documented fixed coupons are sufficient to correct the blanket repricing assumption. This correction adds **$1.01 per weighted share**. [LPL, September 2026 Form 10-Q, Note 9 debt table](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [LPL, November 18 Form 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1397911/000119312526467125/d195145d8k.htm), [LPL Holdings, November Form 424B5, Use of Proceeds and Capitalization](https://investor.lpl.com/static-files/a6d7227c-1350-41b6-a9c8-97a3c0efe330#page=26), [LPL, Q4 2026 Outlook Summary, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b#page=1)

The corrected owner cash flow is `NI + D&A − capex − ΔWC − other investment + net borrowing`. For example, period 1 in A is **$1,787.447 + $804.713 − $901.229 − $146.344 − $662.255 + $523.055 = $1,405.386 million**, using unrounded inputs. The financing correction changes the interest and cash-flow schedules, while the annual net borrowing amounts and operating balance sheets reconcile as before. All original tranches mature by period 10, so the terminal cash flows and terminal values are unchanged.

| ID | Corrected P1 owner cash flow | P10 owner cash flow | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value at P10 | Corrected PV of P1–10 | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1,405.4 | 2,391.6 | 3,348.8 | 976.7 | 2,390.2 | 40,927.7 | 11,851.8 | 16,758.2 |
| B | 1,275.4 | 2,019.4 | 2,885.4 | 781.5 | 2,029.1 | 33,317.8 | 9,662.3 | 13,642.2 |
| C | 1,161.5 | 1,027.6 | 1,768.3 | 473.3 | 1,000.1 | 14,620.7 | 6,387.0 | 5,986.6 |
| D | 1,235.3 | 2,626.9 | 3,783.8 | 1,103.6 | 2,670.8 | 45,733.5 | 11,565.6 | 18,726.0 |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The excess-cash bridge omitted the declared $0.30 dividend payable on the valuation date. [LPL September 2026 Form 10-Q, Note 17](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) | Confirmed, applied | −$0.29 |
| R2 | Assumption | Applying the marginal rate to all opening debt repriced existing fixed coupons before their filed maturities. [LPL September 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) | Partly confirmed, applied | +$1.01 |
| R3 | Assumption | The proposed merger of the sweep, portability and ownership cases would combine distinct sources of earnings changes supported by the pricing review, verified advisor moves and existing practice purchases. [LPL Q3 call, pp. 9–14](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e#page=9), [LPL Q3 investor presentation, p. 27](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d#page=27) | Rejected | — |
| R4 | Assumption | The challenge to the terminal return premium is outweighed by ongoing platform switching costs, shared infrastructure and a 12.00% modeled return below the independently derived 15.27% peer benchmark. [LPL FY2025 Form 10-K, Business and Competition](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [Raymond James FY2026 Form 10-K, consolidated statements and Note 22](https://www.sec.gov/Archives/edgar/data/720005/000072000526000086/rjf-20260930.htm) | Rejected | — |
| R5 | Assumption | The challenge to the margin and fade paths is unsupported by the rebuilt cost lines, incremental EBIT and terminal capital requirements. [LPL September 2026 Form 10-Q, MD&A expense reconciliation and cash flows](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), [Independent rebuild](/C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261130T210943Z-4760/workings/04-refute-rebuild.ps1) | Rejected | — |
| R6 | Assumption | The proposed exclusion of all remaining excess cash as permanently trapped is unsupported by the filing’s distinction between required capital, excess subsidiary cash and approval thresholds. [LPL September 2026 Form 10-Q, Corporate Cash and Note 14](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm) | Rejected | — |

## Workings

The recomputed values in this table test the original model before applying R1 and R2.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Platform Holds | $366.49 | $366.49 |
| B · Sweep Reset | $298.63 | $298.63 |
| C · Advisor Portability | $157.99 | $157.99 |
| D · Practice Ownership | $388.00 | $388.00 |
| E · Financial Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$316.03** | **$316.03** |

## Sensitivities

Each value includes both corrections. The held ratios are from period 5, and C’s terminal `R` follows the discount rate in the rate sensitivities.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $443.80 | $312.83 | $303.71 | $369.50 |
| B | $359.75 | $255.87 | $248.20 | $289.87 |
| C | $182.39 | $141.67 | $128.98 | $165.06 |
| D | $473.57 | $328.68 | $311.42 | $378.19 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Holds | 0.55 | $367.10 |
| B | Sweep Reset | 0.20 | $299.24 |
| C | Advisor Portability | 0.15 | $159.42 |
| D | Practice Ownership | 0.08 | $388.61 |
| E | Financial Restructuring | 0.02 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$316.75** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.55 → 0.55 | $366.49 → $366.19 |
| R1 | B | 0.20 → 0.20 | $298.63 → $298.33 |
| R1 | C | 0.15 → 0.15 | $157.99 → $157.69 |
| R1 | D | 0.08 → 0.08 | $388.00 → $387.70 |
| R2 | A | 0.55 → 0.55 | $366.19 → $367.10 |
| R2 | B | 0.20 → 0.20 | $298.33 → $299.24 |
| R2 | C | 0.15 → 0.15 | $157.69 → $159.42 |
| R2 | D | 0.08 → 0.08 | $387.70 → $388.61 |