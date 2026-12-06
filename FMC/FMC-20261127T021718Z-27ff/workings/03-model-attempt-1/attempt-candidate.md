# FMC Corporation — Model Stage

**Constants —** `r = 0.0926 = 0.0485` nominal 10-year Treasury par yield on November 25, 2026 **+ `0.0441`** Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, on November 1, 2026 (D; M1–M2); valuation date **November 26, 2026**; **156.0 million FMC common shares** (S/J; M5); **excess assets $0.0 million** (J); latest-balance-sheet `L = $4,177.7m / ($4,177.7m + $9.5m) = 0.9977311807413068398930072602` (D; M3). Units are **USD millions**, except per-share amounts and percentages.

“S,” “D” and “J” mean sourced, derived and judgment. Every forecast schedule figure is derived from the assumptions identified below.

## Evidence register

All sources were retrieved November 26, 2026.

- **M1 — U.S. Department of the Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 25, 2026 row, 10-year column: **4.85%**.
- **M2 — Aswath Damodaran, NYU Stern**, [Damodaran Online home page, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 panel: **4.41%**, trailing 12 months with adjusted payout.
- **M3 — FMC Corporation**, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm): cover; balance sheet pp. 4–5; Notes 3, 8, 9, 11, 12 and 16, pp. 13–29; ROIC reconciliation pp. 44–45; MD&A pp. 46–59.
- **M4 — FMC Corporation**, [2025 Annual Report/Form 10-K](https://www.sec.gov/Archives/edgar/data/37785/000130817926000058/fmc015327-ars.pdf): products and patents pp. 7–12; adjusted EBITDA, ROIC and tax reconciliations pp. 29–35 and 39–40; cash flow pp. 51–56; tax note pp. 76–78.
- **M5 — FMC Corporation**, [“FMC Corporation Reports Third-Quarter 2026 Results and Revised Fourth-Quarter Outlook”](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Reports-Third-Quarter-2026-Results-and-Revised-Fourth-Quarter-Outlook/default.aspx), outlook and commercial-action sections and outlook table: Q4 revenue, EBITDA and diluted-share guidance.
- **M6 — FMC Corporation**, [third-quarter 2026 prepared remarks](https://s21.q4cdn.com/968238644/files/content_files/FMC-3Q26-Earnings_Transcript-as-Prepared.pdf): Q4 outlook pp. 8–9; interest, tax and cash flow pp. 10–15; operational plans and preliminary 2027–2028 EBITDA pp. 16–19.
- **M7 — FMC Corporation**, [“FMC Corporation Announces $114 Million Sale-Leaseback of Newark, Delaware Property”](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Announces-114-Million-Sale-Leaseback-of-Newark-Delaware-Property/default.aspx), opening and transaction-terms paragraphs.
- **M8 — Federal Open Market Committee**, [Statement on Longer-Run Goals and Monetary Policy Strategy](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf), reaffirmed January 27, 2026, first page: 2% longer-run inflation objective.
- **M9 — BASF SE**, [BASF Factbook 2026](https://www.basf.com/dam/jcr%3Acd6a53ae-cf3d-4bd4-aeb2-219449ee6f48/basf/www/global/documents/en/investor-relations/calendar-and-publications/Factbook/BASF-Factbook_2026.pdf): strategy target table p. 16, approximately 10% 2028 ROCE; Agricultural Solutions pp. 65–67, including 2021–2025 EBITDA margins.
- **M10 — S&P Global Ratings**, [“FMC Corp. Downgraded To ‘BB-’ …; Outlook Negative”](https://spratings.spglobal.com/ratings/%5Blang%5D/regulatory/article/-/view/type/HTML/id/3655102), November 5, 2026: rating rationale, base case, liquidity and recovery sections.
- **M11 — FMC Corporation**, [India commercial-business sale announcement](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Announces-Agreement-to-Divest-India-Commercial-Business-to-Crystal-Crop-Protection-Limited/default.aspx), opening and transaction-terms sections.

## Baseline correction and model conventions

The research-stage period-end debt row was wrong for FY2024 and FY2025. It reported $4,047.7 million and $4,071.3 million; FMC’s 2025 10-K reports **$3,365.3 million at December 31, 2024 and $4,074.9 million at December 31, 2025**. Latest September 30, 2026 debt remains **$4,177.7 million**, which this model uses. (S; M3, balance sheet and Note 9; M4, p. 35)

Owner cash flow is:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC is expensed inside SG&A and is never added back. Cash flows occur at period end. No value is taken from FMC’s market price, analyst estimates or price targets.

FMC is one reportable segment. To expose the revenue drivers, the model divides that segment into analytical product cohorts:

- Mature diamides and other post-patent or legacy products.
- New active ingredients: principally fluindapyr, Isoflex, Dodhylex and rimisoxafen.
- The remaining portfolio.

These are modeling cohorts, not additional GAAP segments.

Opening modeled operating NWC is **$1,131.6 million**, derived as $1,723.1 receivables + $1,326.5 inventory + $472.6 prepaid/other current assets − $723.9 payables − $67.8 customer advances − $811.9 rebates − $51.6 vendor-financing guarantees − $735.4 accrued/other current liabilities. Opening net operating assets are **$4,187.2 million**, equal to debt plus total equity. Net operating assets roll by net investment; debt rolls by net borrowing; equity is the balancing financing claim. Every period balances exactly. (D; M3, balance sheet)

### Cash since the latest balance sheet

The $403.2 million Tessenderlo equity proceeds and $200 million rimisoxafen payment were already reflected in September 30 cash and debt and are not added again. The pending $252 million India disposal and $114 million Delaware sale-leaseback are included in P1 at gross announced proceeds of **$366 million**, offset by an equal debt repayment. (S/D; M3, liquidity section; M7; M11)

Although FMC held $735.8 million of cash, $486.1 million was held by foreign subsidiaries; FMC also forecast negative 2026 free cash flow, restructuring and environmental cash spending, and a seasonal 2027 working-capital build. No amount was demonstrably distributable on the valuation date, so excess assets are **zero**. Cash income is therefore excluded. (S/J; M3, pp. 52–59; M6, pp. 12–15)

---

# O1 — Channel reset

**Probability: 0.40.** P1 revenue is $3,488.65 million: 35/92 of Q4 2026 midpoint revenue of $1,090 million plus 330/365 of a $3,400 million FY2027 judgment. P1 EBITDA is $708 million, almost the same as the corresponding blend of management’s $220 million Q4 midpoint and $690 million FY2027 preliminary midpoint. The model therefore broadly accepts management’s initial recovery path but does not restore the 2022 peak. (D/J; M5–M6)

Mature-product erosion continues, while replenishment and moderate growth in new actives and the rest of the portfolio bring P10 growth to 1.7%, close to `g = 2%`.

### Product revenue schedule

| P | Mature | New actives | Other | Total | Growth |
|---:|---:|---:|---:|---:|---:|
| 1 | 1,050 | 300 | 2,139 | 3,489 | — |
| 2 | 1,008 | 375 | 2,224 | 3,607 | 3.4% |
| 3 | 968 | 450 | 2,313 | 3,731 | 3.4% |
| 4 | 939 | 518 | 2,383 | 3,839 | 2.9% |
| 5 | 910 | 580 | 2,454 | 3,944 | 2.7% |
| 6 | 892 | 638 | 2,515 | 4,045 | 2.6% |
| 7 | 874 | 689 | 2,578 | 4,141 | 2.4% |
| 8 | 857 | 730 | 2,643 | 4,230 | 2.1% |
| 9 | 840 | 766 | 2,704 | 4,310 | 1.9% |
| 10 | 823 | 797 | 2,763 | 4,383 | 1.7% |

### Income schedule

SG&A/other includes SBC. P1 EBITDA margin is 20.3%; P10 EBITDA margin is 22.0%. Gross-margin repair, the $200 million targeted Foundation savings and lower return/rework costs are partly retained, but generic pricing prevents an innovation-level margin. (J; evidence M3, pp. 46–50 and 58–59; M6, pp. 16–18)

| P | Revenue | Gross margin | R&D | SG&A/other | D&A | EBIT | EBIT margin | Interest | Tax rate | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,489 | 40.5% | 237 | 467 | 157 | 551 | 15.8% | 280 | 13.0% | 236 |
| 2 | 3,607 | 41.0% | 242 | 480 | 159 | 599 | 16.6% | 259 | 14.0% | 292 |
| 3 | 3,731 | 41.5% | 246 | 496 | 160 | 645 | 17.3% | 260 | 16.0% | 324 |
| 4 | 3,839 | 42.0% | 250 | 518 | 161 | 683 | 17.8% | 253 | 18.0% | 353 |
| 5 | 3,944 | 42.0% | 256 | 532 | 162 | 706 | 17.9% | 246 | 20.0% | 368 |
| 6 | 4,045 | 42.0% | 263 | 546 | 162 | 728 | 18.0% | 239 | 21.0% | 387 |
| 7 | 4,141 | 42.0% | 269 | 559 | 166 | 745 | 18.0% | 241 | 21.0% | 399 |
| 8 | 4,230 | 42.0% | 275 | 571 | 169 | 761 | 18.0% | 242 | 21.0% | 410 |
| 9 | 4,310 | 42.0% | 280 | 582 | 172 | 776 | 18.0% | 244 | 21.0% | 420 |
| 10 | 4,383 | 42.0% | 285 | 592 | 175 | 789 | 18.0% | 246 | 21.0% | 429 |

### Owner cash flow and operating balance sheet

P1 other reinvestment of **negative $216 million** equals $150 million of restructuring/environmental and other legacy cash less $366 million disposal proceeds. The $366 million debt repayment separately offsets those proceeds in owner cash flow. Thereafter, other reinvestment declines to $80 million. Positive borrowing starts only after P5 and funds 25% of positive net investment. (J)

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | NWC | NOA | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 236 | 157 | 105 | -364 | -216 | -366 | 502 | 768 | 3,555 | 3,812 | -257 |
| 2 | 292 | 159 | 115 | -10 | 130 | -100 | 115 | 758 | 3,631 | 3,712 | -80 |
| 3 | 324 | 160 | 131 | -11 | 110 | -100 | 155 | 746 | 3,700 | 3,612 | 89 |
| 4 | 353 | 161 | 142 | 2 | 100 | -100 | 170 | 749 | 3,783 | 3,512 | 272 |
| 5 | 368 | 162 | 158 | 1 | 90 | -100 | 181 | 749 | 3,870 | 3,412 | 459 |
| 6 | 387 | 162 | 162 | 19 | 80 | 25 | 312 | 769 | 3,970 | 3,437 | 533 |
| 7 | 399 | 166 | 166 | 18 | 80 | 25 | 325 | 787 | 4,068 | 3,461 | 607 |
| 8 | 410 | 169 | 169 | 17 | 80 | 24 | 337 | 804 | 4,165 | 3,485 | 679 |
| 9 | 420 | 172 | 172 | 15 | 80 | 24 | 349 | 819 | 4,260 | 3,509 | 751 |
| 10 | 429 | 175 | 175 | 14 | 80 | 23 | 359 | 833 | 4,354 | 3,533 | 821 |

Negative modeled book equity in early periods is not a fair-value floor; it is the balancing financing claim after impairments, disposal proceeds and debt repayment.

### Terminal value and O1 valuation

With no moat beyond P10, `R = r = 9.26%` and P11 reinvestment is `2% / 9.26% = 21.60%` of P11 NOPAT.

| Terminal item | Amount |
|---|---:|
| P11 revenue | 4,470.68 |
| P11 EBIT | 804.72 |
| P11 NOPAT | 635.73 |
| P11 net income to common | 440.38 |
| P11 net investment | 137.31 |
| P11 borrowing, 25% | 34.33 |
| P11 owner cash flow | 337.40 |
| Terminal value | 4,647.40 |
| PV of P1–P10 owner cash flow | 1,740.66 |
| PV of terminal value | 1,916.89 |
| Excess assets | 0.00 |
| Unfloored and floored equity value | 3,657.55 |
| **Value per share** | **$23.45** |

---

# O2 — Portfolio renewal

**Probability: 0.20.** P1 revenue is $3,624.26 million, built from the same remaining-Q4 midpoint and a $3,550 million FY2027 judgment. P1 EBITDA is $743 million, approximately the corresponding blend of Q4 midpoint and management’s $730 million preliminary FY2027 high end. P2 EBITDA is $824 million, within management’s preliminary $760–840 million 2028 range. (D/J; M5–M6)

Unlike O1, the operating cause is sustained new-active commercial success. The new-active cohort reaches $1.78 billion in P10 while mature products continue declining. P10 growth is 3.5%, within two points of `g`.

### Product revenue schedule

| P | Mature | New actives | Other | Total | Growth |
|---:|---:|---:|---:|---:|---:|
| 1 | 1,050 | 375 | 2,199 | 3,624 | — |
| 2 | 1,019 | 506 | 2,309 | 3,834 | 5.8% |
| 3 | 988 | 658 | 2,425 | 4,071 | 6.2% |
| 4 | 968 | 823 | 2,522 | 4,313 | 5.9% |
| 5 | 949 | 987 | 2,623 | 4,559 | 5.7% |
| 6 | 939 | 1,165 | 2,701 | 4,805 | 5.4% |
| 7 | 930 | 1,340 | 2,782 | 5,052 | 5.1% |
| 8 | 921 | 1,500 | 2,866 | 5,287 | 4.7% |
| 9 | 911 | 1,650 | 2,937 | 5,499 | 4.0% |
| 10 | 902 | 1,782 | 3,005 | 5,690 | 3.5% |

### Income schedule

The P10 EBITDA margin is 24.0%, above BASF Agricultural Solutions’ 2025 21.7% margin. It is not taken from BASF: it reflects O2’s assumed higher-value mix and is therefore an outcome-specific judgment. Continued R&D of 7.3% of revenue prevents the margin from becoming a pure scale extrapolation. (J; M3–M4; peer check M9, pp. 65–67)

| P | Revenue | Gross margin | R&D | SG&A/other | D&A | EBIT | EBIT margin | Interest | Tax rate | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,624 | 41.0% | 272 | 471 | 163 | 580 | 16.0% | 280 | 13.0% | 261 |
| 2 | 3,834 | 42.0% | 288 | 498 | 169 | 656 | 17.1% | 252 | 14.0% | 347 |
| 3 | 4,071 | 43.0% | 305 | 529 | 175 | 741 | 18.2% | 238 | 15.0% | 427 |
| 4 | 4,313 | 43.5% | 323 | 552 | 181 | 819 | 19.0% | 228 | 16.0% | 497 |
| 5 | 4,559 | 44.0% | 337 | 583 | 187 | 898 | 19.7% | 219 | 17.0% | 564 |
| 6 | 4,805 | 44.5% | 351 | 634 | 192 | 961 | 20.0% | 209 | 18.0% | 617 |
| 7 | 5,052 | 44.5% | 369 | 667 | 202 | 1,010 | 20.0% | 212 | 19.0% | 647 |
| 8 | 5,287 | 44.5% | 386 | 698 | 211 | 1,057 | 20.0% | 215 | 20.0% | 674 |
| 9 | 5,499 | 44.5% | 401 | 726 | 220 | 1,100 | 20.0% | 218 | 21.0% | 696 |
| 10 | 5,690 | 44.5% | 415 | 751 | 228 | 1,138 | 20.0% | 222 | 21.0% | 724 |

### Owner cash flow and operating balance sheet

The transaction and legacy-cash treatment matches O1. Stronger operations permit $150 million annual repayments in P2–P5 and lender financing of 35% of positive net investment thereafter.

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | NWC | NOA | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 261 | 163 | 127 | -334 | -216 | -366 | 481 | 797 | 3,601 | 3,812 | -211 |
| 2 | 347 | 169 | 153 | 8 | 130 | -150 | 75 | 805 | 3,723 | 3,662 | 61 |
| 3 | 427 | 175 | 171 | 9 | 110 | -150 | 162 | 814 | 3,838 | 3,512 | 326 |
| 4 | 497 | 181 | 194 | 5 | 100 | -150 | 228 | 819 | 3,956 | 3,362 | 595 |
| 5 | 564 | 187 | 205 | 24 | 90 | -150 | 282 | 843 | 4,088 | 3,212 | 877 |
| 6 | 617 | 192 | 216 | 22 | 80 | 44 | 535 | 865 | 4,214 | 3,256 | 958 |
| 7 | 647 | 202 | 227 | 44 | 80 | 52 | 550 | 909 | 4,364 | 3,308 | 1,056 |
| 8 | 674 | 211 | 238 | 42 | 80 | 52 | 577 | 952 | 4,512 | 3,360 | 1,152 |
| 9 | 696 | 220 | 247 | 38 | 80 | 51 | 602 | 990 | 4,658 | 3,411 | 1,247 |
| 10 | 724 | 228 | 256 | 34 | 80 | 50 | 631 | 1,024 | 4,801 | 3,461 | 1,340 |

### Terminal value and O2 valuation

The weigh stage assigned O2 an outcome-dependent moat beyond P10. `R = 10.00%`, 74 basis points above `r`, benchmarked to BASF’s approximately 10% 2028 group ROCE target. BASF is only a reasonableness benchmark; O2’s R depends on FMC proving repeat innovation. P11 reinvestment is `2% / 10% = 20%` of NOPAT. (J; M9, p. 16)

| Terminal item | Amount |
|---|---:|
| P11 revenue | 5,803.48 |
| P11 EBIT | 1,160.70 |
| P11 NOPAT | 916.95 |
| P11 net income to common | 739.22 |
| P11 net investment | 183.39 |
| P11 borrowing, 35% | 64.19 |
| P11 owner cash flow | 620.02 |
| Terminal value | 8,540.22 |
| PV of P1–P10 owner cash flow | 2,395.29 |
| PV of terminal value | 3,522.55 |
| Excess assets | 0.00 |
| Unfloored and floored equity value | 5,917.84 |
| **Value per share** | **$37.93** |

---

# O3 — Generic decline

**Probability: 0.30.** P1 revenue is $3,081.80 million, using a $2,950 million FY2027 judgment. P1 EBITDA is approximately $508 million, well below management’s preliminary $650–730 million 2027 range. This departure is intentional: the weigh stage’s O3 cause is that generic erosion and weak replenishment absorb the cost savings. The model preserves that outcome rather than forcing management guidance into it. (J; contrary evidence M6, pp. 17–18)

The mature cohort falls from $900 million to $497 million. Revenue contracts through P6 and then stabilizes; P10 growth is 1.3%, near `g`.

### Product revenue schedule

| P | Mature | New actives | Other | Total | Growth |
|---:|---:|---:|---:|---:|---:|
| 1 | 900 | 250 | 1,932 | 3,082 | — |
| 2 | 792 | 275 | 1,893 | 2,960 | -3.9% |
| 3 | 713 | 297 | 1,855 | 2,865 | -3.2% |
| 4 | 656 | 315 | 1,837 | 2,807 | -2.0% |
| 5 | 610 | 331 | 1,837 | 2,777 | -1.1% |
| 6 | 573 | 344 | 1,855 | 2,772 | -0.2% |
| 7 | 545 | 354 | 1,883 | 2,782 | 0.3% |
| 8 | 523 | 365 | 1,921 | 2,808 | 1.0% |
| 9 | 507 | 372 | 1,959 | 2,838 | 1.1% |
| 10 | 497 | 379 | 1,998 | 2,875 | 1.3% |

### Income schedule

Margin bottoms as price pressure and underutilization absorb savings, then stabilizes after the portfolio becomes smaller. P10 EBITDA margin is 17.5%, below O1 and O2 but comparable to the lower end of BASF Agricultural Solutions’ historical range. R&D falls to 5.5% of revenue, weakening the replacement pipeline. (J; M3–M4; peer check M9)

| P | Revenue | Gross margin | R&D | SG&A/other | D&A | EBIT | EBIT margin | Interest | Tax rate | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,082 | 38.0% | 200 | 462 | 139 | 370 | 12.0% | 280 | 13.0% | 78 |
| 2 | 2,960 | 37.0% | 186 | 453 | 130 | 326 | 11.0% | 274 | 13.0% | 45 |
| 3 | 2,865 | 36.5% | 172 | 444 | 123 | 307 | 10.7% | 286 | 14.0% | 18 |
| 4 | 2,807 | 36.5% | 163 | 435 | 118 | 309 | 11.0% | 305 | 15.0% | 3 |
| 5 | 2,777 | 37.0% | 158 | 425 | 114 | 330 | 11.9% | 305 | 17.0% | 21 |
| 6 | 2,772 | 37.5% | 155 | 424 | 111 | 349 | 12.6% | 305 | 19.0% | 36 |
| 7 | 2,782 | 38.0% | 153 | 417 | 111 | 376 | 13.5% | 305 | 21.0% | 56 |
| 8 | 2,808 | 38.0% | 154 | 421 | 112 | 379 | 13.5% | 305 | 21.0% | 59 |
| 9 | 2,838 | 38.0% | 156 | 426 | 114 | 383 | 13.5% | 305 | 21.0% | 62 |
| 10 | 2,875 | 38.0% | 158 | 431 | 115 | 388 | 13.5% | 305 | 21.0% | 66 |

### Owner cash flow and operating balance sheet

O3 retains no access to incremental lending. Owners fund negative owner cash flow without share issuance, as required by the stage rules. Debt remains $3.812 billion after the announced P1 disposal-funded repayment.

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | NWC | NOA | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 78 | 139 | 77 | -361 | -196 | -366 | 331 | 770 | 3,568 | 3,812 | -243 |
| 2 | 45 | 130 | 74 | -1 | 160 | 0 | -58 | 770 | 3,671 | 3,812 | -140 |
| 3 | 18 | 123 | 77 | 4 | 150 | 0 | -90 | 774 | 3,779 | 3,812 | -32 |
| 4 | 3 | 118 | 84 | -16 | 140 | 0 | -87 | 758 | 3,870 | 3,812 | 58 |
| 5 | 21 | 114 | 89 | -36 | 130 | 0 | -48 | 722 | 3,939 | 3,812 | 128 |
| 6 | 36 | 111 | 97 | -15 | 120 | 0 | -55 | 707 | 4,030 | 3,812 | 219 |
| 7 | 56 | 111 | 97 | -11 | 110 | 0 | -29 | 695 | 4,115 | 3,812 | 303 |
| 8 | 59 | 112 | 98 | 7 | 100 | 0 | -34 | 702 | 4,207 | 3,812 | 396 |
| 9 | 62 | 114 | 99 | 8 | 100 | 0 | -32 | 710 | 4,301 | 3,812 | 489 |
| 10 | 66 | 115 | 101 | 9 | 100 | 0 | -29 | 719 | 4,395 | 3,812 | 584 |

### Terminal value and O3 valuation

There is no moat, so `R = r = 9.26%`. High terminal interest and no borrowing leave only $4.27 million of P11 owner cash flow.

| Terminal item | Amount |
|---|---:|
| P11 revenue | 2,932.14 |
| P11 EBIT | 395.84 |
| P11 NOPAT | 312.71 |
| P11 net income to common | 71.81 |
| P11 net investment | 67.54 |
| P11 borrowing | 0.00 |
| P11 owner cash flow | 4.27 |
| Terminal value | 58.85 |
| PV of P1–P10 owner cash flow | 1.87 |
| PV of terminal value | 24.28 |
| Excess assets | 0.00 |
| Unfloored and floored equity value | 26.15 |
| **Value per share** | **$0.17** |

---

# O4 — Capital restructuring

**Probability: 0.10.** The outcome is valued through the creditor waterfall rather than a going-concern DCF.

S&P expects only 10%–30%, with a rounded 15% estimate, on FMC’s unsecured debt in a payment default because secured debt has priority. An optimistic proxy that recovers the $1.2 billion secured notes at par and 15% of all remaining $2,977.7 million debt produces:

- Recoverable debt value: `$1,200 + 15% × $2,977.7 = $1,646.66 million`.
- Unfloored residual after $4,177.7 million debt: **negative $2,531.05 million**, or **negative $16.22 per share**.
- Common-equity recovery after the limited-liability floor: **$0.00 per share**.

This proxy overstates rather than understates common recovery because it treats subordinated and other debt like unsecured notes and ignores operating liabilities, environmental claims and restructuring costs. Existing equity therefore receives zero in the middle case. (D/J; M3, Note 9; M10, recovery section)

---

# Material assumptions

| Assumption | Value and outcomes | Status | Evidence and limitation |
|---|---|---|---|
| Discount rate | 9.26% in every period and outcome | D | 4.85% Treasury + 4.41% ERP, without rounding. M1–M2 |
| Terminal growth | 2.00%, all going concerns | J | Anchored to the FOMC’s 2% longer-run inflation objective; assumes no perpetual real volume growth. M8 |
| P1 timing | 35/92 of Q4 2026 plus 330/365 of FY2027 | D/J | One-year period ending November 26, 2027. Q4 midpoint is sourced; FY2027 revenue is scenario judgment. M5–M6 |
| P1 revenue | O1 $3,488.65m; O2 $3,624.26m; O3 $3,081.80m | D/J | FY2027 annual judgments are $3.40bn, $3.55bn and $2.95bn. O3 deliberately departs below management’s operating outlook. |
| Product cohorts | O1 P1 mature/new/other $1,050m/$300m/$2,138.65m; O2 $1,050m/$375m/$2,199.26m; O3 $900m/$250m/$1,931.80m | J | Anchored to FMC’s disclosed mature-product and new-active contributions, but FMC does not provide complete cohort accounting. M4, pp. 7–12; M10 |
| Mature-product growth | O1 -4% fading to -2%; O2 -3% to -1%; O3 -12% to -2% | J | Composition-patent expiry, generic price pressure and disclosed Rynaxypyr erosion support decline; exact rates are judgments. M3–M4; M10 |
| New-active growth | O1 25% fading to 4%; O2 35% to 8%; O3 10% to 2% | J | Reflects the same launched products but different commercial outcomes. O2 alone assumes repeat innovation. M4, pp. 7–12; M6, pp. 16–19 |
| Gross margin | O1 40.5% to 42.0%; O2 41.0% to 44.5%; O3 38.0%, trough 36.5%, ending 38.0% | J | Based on FMC’s 2025 gross margin, pricing pressure, manufacturing savings and commercial reset. Reported 2026 margins are not a normalized base. M3–M6 |
| R&D | O1 6.8% to 6.5%; O2 7.5% to 7.3%; O3 6.5% to 5.5% of revenue | J | FY2025 R&D was $266.1m; nine-month 2026 was $183.6m. O2 preserves the pipeline; O3 narrows it. M3, pp. 47–48; M4, pp. 37 and 55 |
| SG&A/other | O1 13.4% to 13.5%; O2 13.0% to 13.2%; O3 15.0% ending 15.0% | J | Includes operating lease and pension cost and SBC. It excludes separately modeled legacy cash spending. |
| SBC | 0.7% of revenue, included in SG&A; never added back | J | FY2025 SBC was $24.0m, 0.69% of reported revenue. M4, p. 55 |
| D&A | 4.5% of revenue in P1, fading to 4.0% | J | FY2025 D&A was $173.6m; 2026 guidance was $160–170m. M4, pp. 33 and 55; M6, p. 10 |
| Capex | O1 3.0% to 4.0%; O2 3.5% to 4.5%; O3 2.5% to 3.5% | J | Historical capex was $133.9m/$67.9m/$96.3m in 2023–2025; 2026 guidance was $45–55m during restructuring. M3, p. 59; M4, pp. 45 and 56 |
| NWC ratios | O1 22% to 19%; O2 22% to 18%; O3 25%, peaking at 27%, ending 25% | J | Opening NWC is balance-sheet derived. O1/O2 assume cleaner pricing and rebates reduce capital intensity; O3 retains poor channel efficiency. M3 |
| Other reinvestment/legacy cash | P1 O1/O2 -$216m; O3 -$196m; later O1/O2 decline to $80m, O3 to $100m | D/J | P1 nets $366m announced disposal proceeds against $150m or $170m legacy cash. Later amounts cover normalized environmental, restructuring and similar cash excluded from normalized NI. FMC projected $80–100m 2026 environmental spending and $180m restructuring spending. M3, pp. 58–59 |
| Asset-sale debt repayment | $366m in P1, all going concerns | D/J | $252m India plus $114m Delaware gross announced proceeds. Closing and adjustments were still uncertain at the valuation date. M7; M11 |
| Tax | O1 13% to 21%; O2 13% to 21%; O3 13% to 21%; no benefit recognized on a loss | J | FMC’s adjusted rate was 13.0% in FY2025 and nine-month 2026 versus a 21% U.S. federal statutory rate. Large deferred-tax assets carry valuation allowances, so the model does not add a separate tax asset. M3, Note 16 and pp. 50–51; M4, pp. 39–40 and 76–78 |
| Interest | O1 6.7% to 7.0%; O2 6.7% to 6.5%; O3 6.7% to 8.0%, charged on opening debt | J | 2026 interest guidance midpoint of $275m is 6.6% of latest gross debt. O3 assumes more expensive refinancing. M3, Note 9; M6, p. 10 |
| Debt share `L` | Latest book L is 99.7731%, but it is not used mechanically | D/J | Book L is distorted by impairments and does not represent available credit. FMC planned to self-finance the 2027 working-capital build and S&P expected elevated leverage. M3; M6, p. 15; M10 |
| Actual borrowing | O1: debt repayment through P5, then 25% of positive net investment; O2: larger repayments, then 35%; O3: no new borrowing | J | These caps implement “borrow what lenders provide.” They are judgments, not lender commitments. |
| Share count | 156.0m held constant | S/J | FMC’s Q4 guidance denominator. Owners fund shortfalls without additional issuance under the stage rule. M5, outlook table |
| Excess assets | $0 | J | Cash is required for seasonal operations, restructuring, environmental payments and foreign subsidiaries; pending sale proceeds are modeled in P1. M3; M6 |
| Return on new capital | O1/O3 9.26%; O2 10.00% | J | No-moat outcomes use `R=r`. O2’s 10% is benchmarked to BASF’s approximately 10% 2028 ROCE target. M9 |
| O4 recovery | Secured debt at par plus 15% of other debt | J/D | S&P’s 15% applies to unsecured recovery, so using it on all remaining debt is an optimistic simplification. M10 |

## Liability classification

- Notes, foreign borrowings and the revolver are **financing liabilities** and included in debt.
- Operating leases, including the proposed Delaware leaseback, are **operating**; rent is in gross margin or SG&A, and lease assets and liabilities are netted in operating assets.
- Pension and postretirement liabilities are **operating**; normalized cost is in SG&A/other and cash effects are included in operating or legacy cash.
- Environmental, legal and restructuring liabilities are **operating**. Cash settlement beyond normalized expense is included in other reinvestment/legacy cash.
- Payables, rebates, customer advances, vendor-financing guarantees and supplier-finance obligations are **operating** and included in NWC.
- Rimisoxafen deferred revenue is **operating**, not debt: the $200 million payment carries a product-delivery or refund obligation.
- Asset-specific receivables programs are operating funding and are netted against the associated operating assets rather than treated as general borrowing.

## Return and terminal-reinvestment check

| Measure | Historical FMC | O1 | O2 | O3 |
|---|---:|---:|---:|---:|
| Discount rate `r` | — | 9.26% | 9.26% | 9.26% |
| Return on new capital `R` | FY2025 adjusted ROIC 8.29%; TTM September 2026 adjusted ROIC -3.20% | 9.26% | 10.00% | 9.26% |
| GAAP ROIC context | FY2025 -31.99%; TTM September 2026 -68.23% | — | — | — |
| `g / R`, share of P11 NOPAT reinvested | — | 21.60% | 20.00% | 21.60% |

FMC’s adjusted ROIC is company-defined and excludes large special items; the sharp deterioration from FY2025 to September 2026 is why it is not used directly as terminal R. (S/J; M3, pp. 44–45; M4, pp. 35–36)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 18.0% | 42.0% gross margin less 6.5% R&D, 13.5% SG&A/other and 4.0% D&A; Foundation savings largely offset mature-product price pressure | None | 9.26% | None; R equals r |
| O2 | 20.0% | 44.5% gross margin less 7.3% R&D, 13.2% SG&A/other and 4.0% D&A; higher-value new-active mix while maintaining discovery spending | Outcome-dependent legal/regulatory rights plus repeat innovation and registration capability | 10.00% | BASF’s approximately 10% 2028 group ROCE target; FMC-specific persistence remains unproven |
| O3 | 13.5% | 38.0% gross margin less 5.5% R&D, 15.0% SG&A/other and 4.0% D&A; smaller portfolio stabilizes after generic erosion | None | 9.26% | None; R equals r |

## Sensitivities

The ratio sensitivity holds P5 gross margin, R&D, SG&A, capex, D&A and NWC ratios through P10 while retaining each outcome’s revenue path. “Without new borrowing” retains scheduled debt repayments but removes positive P6–P10 and terminal borrowing. Values are per share.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $26.73 | $20.82 | $22.09 | $23.35 |
| O2 | $44.29 | $33.01 | $35.35 | $37.28 |
| O3 | $0.00 | $0.39 | $0.17 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

O3’s rate sensitivity is non-monotonic because the mandated no-moat rule sets `R=r`: reducing `r` raises `g/R` and therefore terminal reinvestment while O3 has no lender participation and very little terminal income after interest. The lower-rate case has a negative unfloored value and is floored at zero.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Channel reset | 0.40 | $23.45 |
| O2 | Portfolio renewal | 0.20 | $37.93 |
| O3 | Generic decline | 0.30 | $0.17 |
| O4 | Capital restructuring | 0.10 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$17.02** |

The auditable `[decimal]` model, including repeated-multiplication discount factors and all sensitivity reruns, is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261127T021718Z-27ff/workings/03-model-dcf.ps1).