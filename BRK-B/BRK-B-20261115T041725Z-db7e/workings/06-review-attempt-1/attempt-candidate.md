# Berkshire Hathaway Review

The corrected model requires no further change. All four outcomes changed by Refute were independently recomputed from their drivers and matched the corrected schedules and unrounded per-share values exactly. Compare applied no subsequent changes.

Calculations are in [06-review-audit.ps1](<C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261115T041725Z-db7e/workings/06-review-audit.ps1>) with reproduced output in [06-review-output.txt](<C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261115T041725Z-db7e/workings/06-review-output.txt>).

## Review constants

- Valuation date: `2026-11-14`.
- Common discount rate: `r = 5.15% Treasury yield + 4.41% implied ERP = 9.56%`. These are sourced facts for November 13 and November 1, 2026, respectively; the sum is derived. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran Online, November 2026 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Diluted Class B-equivalent shares: `2,124,519,594`, derived from `480,476` Class A shares at 1:1,500 plus `1,403,805,594` Class B shares on October 28, 2026. [Berkshire Hathaway, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).
- Excess financial assets: `$463,116m`, an upper-bound estimate.
- Financing debt: `$105,461m`.
- Opening invested capital: `$403,713m`.
- Financing share: `L = $105,461m / $403,713m = 26.12276543%`.
- Ten-year discount factor: `(1.0956)^10 = 2.4918404750976889742838800059`.
- Schedule units: USD millions except ratios and per-share values.

All primary filings below were re-opened on November 14, 2026 at approximately 23:55 CST.

## Applied-finding verification

| Finding | Primary-evidence check | Reproduced signed per-share effect | Review conclusion |
|---|---|---|---|
| R1 | Berkshire reported `$178.5bn` of float. Its 2025 tax note reported `$48.411bn` of investment-related deferred tax liabilities, and approximately `$5.5bn` of securities were deposited with regulators. Thus `$695.527bn − $178.500bn − $48.411bn − $5.500bn = $463.116bn`. The separable amount remains an upper-bound judgment. [Q3 2026 Form 10-Q, Insurance MD&A p. 38](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm); [2025 Form 10-K, Notes 15 and 20, pp. K-86 and K-98](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm). | W1 `−$131.26`; W2 `−$128.58`; W3 `−$121.42`; W4 `−$122.59`; weighted `−$127.54`, estimate | Supported and correctly applied |
| R2 | The `$1.9bn` PacifiCorp agreement transfers both Washington assets and liabilities. Retaining the business’s forecast earnings while also treating gross proceeds as disinvestment double-counted value. [Q3 2026 Form 10-Q, Note 22, p. 26](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm). | W1 `−$0.70`; W2 `−$0.70`; W3 `−$0.69`; W4 `−$0.69`; weighted `−$0.70`, exact to cents within the corrected model | Calculation error reproduced and correctly fixed |
| R3 | Segment performance excludes certain acquisition-accounting amortization, while the consolidated D&A ratios already include amortization. Berkshire reported `$111m` after tax for Q3 and `$338m` for nine months; its annual filing supplied the 2026–2030 amortization schedule. P5–P10 remain a labeled runoff judgment. [Q3 2026 Form 10-Q, Note 24 and MD&A pp. 41, 47–48](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm); [2025 Form 10-K, Note 13 pp. K-85–K-86](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm). | W1/W2/W3/W4 `−$0.82`; weighted `−$0.82`, estimate | Calculation error reproduced and correctly fixed |
| R4 | Note 16 reports `$5.609bn` of other long-term subsidiary borrowings and `$1.532bn` short-term, totaling `$7.141bn`. Note 24 includes subsidiary interest in segment costs, including `$1.034bn` of nine-month manufacturing interest. Charging financing interest again was duplication. Corrected debt is `$130.783bn − $18.181bn − $7.141bn = $105.461bn`. [Q3 2026 Form 10-Q, Notes 16 and 24, pp. 19 and 31–32](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm). | W1 `+$0.85`; W2 `+$0.88`; W3 `+$1.03`; W4 `+$0.94`; weighted `+$0.90`, exact to cents | Calculation error reproduced and correctly fixed |

Each applied change therefore satisfies the policy’s change rule: R1 rests on a sourced balance-sheet finding, while R2–R4 are reproduced calculation or classification errors. No probability changed.

## Independently recomputed schedules

All amounts below are derived. Displayed figures are rounded; valuation used unrounded decimal calculations. Owner cash is:

`net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

### W1 — Deployment engine

| P | End | Revenue | EBIT | Net income | D&A | Capex | WC | Other | Borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 416,500 | 50,514 | 37,874 | 15,202 | 24,990 | (510) | 751 | 2,620 | 30,465 | 108,081 | 413,742 |
| 2 | 2028-11-14 | 437,045 | 53,464 | 39,716 | 15,898 | 26,550 | (1,027) | 763 | 2,714 | 32,041 | 110,795 | 424,130 |
| 3 | 2029-11-14 | 457,915 | 56,450 | 41,522 | 16,599 | 28,162 | (1,044) | 772 | 2,949 | 33,181 | 113,744 | 435,421 |
| 4 | 2030-11-14 | 479,022 | 59,454 | 43,350 | 17,305 | 29,819 | (1,055) | 777 | 3,196 | 34,310 | 116,941 | 447,657 |
| 5 | 2031-11-14 | 500,271 | 62,458 | 45,184 | 18,010 | 31,517 | (1,062) | 779 | 3,454 | 35,414 | 120,395 | 460,881 |
| 6 | 2032-11-14 | 521,565 | 64,865 | 46,671 | 18,776 | 32,546 | (1,065) | 769 | 3,520 | 36,717 | 123,915 | 474,355 |
| 7 | 2033-11-14 | 542,803 | 67,180 | 48,084 | 19,541 | 33,545 | (1,062) | 754 | 3,578 | 37,965 | 127,492 | 488,051 |
| 8 | 2034-11-14 | 563,883 | 69,384 | 49,408 | 20,300 | 34,510 | (1,054) | 733 | 3,628 | 39,148 | 131,121 | 501,940 |
| 9 | 2035-11-14 | 584,705 | 71,461 | 50,632 | 21,049 | 35,433 | (1,041) | 707 | 3,670 | 40,252 | 134,791 | 515,990 |
| 10 | 2036-11-14 | 605,169 | 73,392 | 51,741 | 21,786 | 36,310 | (1,023) | 676 | 3,703 | 41,267 | 138,494 | 530,168 |

### W2 — Disciplined continuity

| P | End | Revenue | EBIT | Net income | D&A | Capex | WC | Other | Borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 408,900 | 46,319 | 34,615 | 14,925 | 23,512 | 0 | 501 | 2,374 | 27,901 | 107,835 | 412,801 |
| 2 | 2028-11-14 | 422,746 | 47,893 | 35,321 | 15,325 | 24,572 | 0 | 505 | 2,548 | 28,117 | 110,382 | 422,553 |
| 3 | 2029-11-14 | 436,882 | 49,467 | 35,962 | 15,728 | 25,667 | 0 | 507 | 2,729 | 28,245 | 113,111 | 432,999 |
| 4 | 2030-11-14 | 451,295 | 51,038 | 36,611 | 16,134 | 26,796 | 0 | 509 | 2,918 | 28,359 | 116,029 | 444,169 |
| 5 | 2031-11-14 | 465,972 | 52,600 | 37,262 | 16,542 | 27,958 | 0 | 509 | 3,115 | 28,452 | 119,145 | 456,095 |
| 6 | 2032-11-14 | 480,902 | 53,986 | 38,029 | 17,024 | 28,662 | 0 | 512 | 3,174 | 29,053 | 122,318 | 468,244 |
| 7 | 2033-11-14 | 496,071 | 55,344 | 38,772 | 17,511 | 29,367 | 0 | 514 | 3,231 | 29,633 | 125,550 | 480,614 |
| 8 | 2034-11-14 | 511,466 | 56,669 | 39,486 | 18,004 | 30,074 | 0 | 514 | 3,288 | 30,189 | 128,837 | 493,199 |
| 9 | 2035-11-14 | 527,076 | 57,957 | 40,170 | 18,500 | 30,781 | 0 | 514 | 3,342 | 30,718 | 132,180 | 505,994 |
| 10 | 2036-11-14 | 542,888 | 59,204 | 40,820 | 19,001 | 31,488 | 0 | 513 | 3,396 | 31,216 | 135,575 | 518,993 |

### W3 — Capital drag

| P | End | Revenue | EBIT | Net income | D&A | Capex | WC | Other | Borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 397,800 | 36,438 | 26,440 | 14,719 | 21,083 | (425) | 125 | 1,584 | 21,960 | 107,045 | 409,778 |
| 2 | 2028-11-14 | 404,504 | 36,631 | 26,126 | 14,663 | 21,338 | 335 | 126 | 1,864 | 20,854 | 108,910 | 416,914 |
| 3 | 2029-11-14 | 411,490 | 36,816 | 25,738 | 14,608 | 21,603 | 349 | 128 | 1,952 | 20,218 | 110,861 | 424,386 |
| 4 | 2030-11-14 | 418,763 | 36,993 | 25,361 | 14,552 | 21,880 | 364 | 129 | 2,043 | 19,583 | 112,905 | 432,207 |
| 5 | 2031-11-14 | 426,333 | 37,161 | 24,990 | 14,495 | 22,169 | 378 | 130 | 2,138 | 18,945 | 115,042 | 440,390 |
| 6 | 2032-11-14 | 434,208 | 37,777 | 25,277 | 14,676 | 22,405 | 394 | 158 | 2,163 | 19,159 | 117,205 | 448,671 |
| 7 | 2033-11-14 | 442,396 | 38,401 | 25,568 | 14,864 | 22,651 | 409 | 186 | 2,190 | 19,376 | 119,395 | 457,053 |
| 8 | 2034-11-14 | 450,908 | 39,033 | 25,865 | 15,060 | 22,906 | 426 | 216 | 2,217 | 19,595 | 121,612 | 465,540 |
| 9 | 2035-11-14 | 459,755 | 39,674 | 26,167 | 15,264 | 23,172 | 442 | 247 | 2,246 | 19,816 | 123,858 | 474,137 |
| 10 | 2036-11-14 | 468,950 | 40,323 | 26,475 | 15,475 | 23,448 | 460 | 279 | 2,276 | 20,040 | 126,133 | 482,848 |

### W4 — Liability fracture

| P | End | Revenue | EBIT | Net income | D&A | Capex | WC | Other | Borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 393,000 | 19,100 | 11,975 | 14,934 | 23,580 | (1,994) | 8,865 | 4,053 | 512 | 109,514 | 419,229 |
| 2 | 2028-11-14 | 392,410 | 20,808 | 12,878 | 14,617 | 23,054 | (81) | 6,816 | 3,963 | 1,669 | 113,478 | 434,401 |
| 3 | 2029-11-14 | 394,473 | 22,409 | 13,635 | 14,398 | 22,682 | 258 | 4,879 | 3,506 | 3,720 | 116,983 | 447,822 |
| 4 | 2030-11-14 | 398,001 | 24,020 | 14,432 | 14,229 | 22,388 | 397 | 2,940 | 3,003 | 5,939 | 119,987 | 459,318 |
| 5 | 2031-11-14 | 403,025 | 25,698 | 15,312 | 14,106 | 22,166 | 502 | 1,500 | 2,629 | 7,878 | 122,615 | 469,381 |
| 6 | 2032-11-14 | 408,430 | 26,877 | 16,116 | 14,213 | 22,055 | 486 | 536 | 2,316 | 9,568 | 124,931 | 478,245 |
| 7 | 2033-11-14 | 413,985 | 28,109 | 16,973 | 14,324 | 21,941 | 444 | 572 | 2,255 | 10,595 | 127,186 | 486,878 |
| 8 | 2034-11-14 | 419,688 | 29,391 | 17,873 | 14,437 | 21,824 | 399 | 608 | 2,193 | 11,672 | 129,379 | 495,272 |
| 9 | 2035-11-14 | 425,665 | 30,728 | 18,816 | 14,558 | 21,709 | 359 | 645 | 2,130 | 12,791 | 131,509 | 503,427 |
| 10 | 2036-11-14 | 432,050 | 32,122 | 19,807 | 14,690 | 21,602 | 319 | 684 | 2,068 | 13,959 | 133,577 | 511,343 |

## Terminal and valuation checks

`Terminal value = terminal owner cash / (r − g)`. Excess assets are then added once, and the result is divided by the constant diluted share count.

| ID | Terminal revenue | Terminal margin | Terminal D&A | Terminal capex | WC | Other | Net investment | Borrowing | Owner cash | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 626,350 | 12.13% | 22,549 | 37,581 | (1,059) | 700 | 14,673 | 3,833 | 42,792 | 706,142 |
| W2 | 559,175 | 10.91% | 19,571 | 32,432 | 0 | 528 | 13,389 | 3,498 | 32,216 | 491,099 |
| W3 | 478,329 | 8.60% | 15,785 | 23,916 | 469 | 285 | 8,885 | 2,321 | 20,489 | 271,018 |
| W4 | 438,531 | 7.43% | 14,910 | 21,927 | 324 | 687 | 8,027 | 2,097 | 14,210 | 176,308 |

| ID | PV explicit | PV terminal | Excess assets | Equity value | Unrounded per share | Final per share |
|---|---:|---:|---:|---:|---:|---:|
| W1 | 220,361.654 | 283,381.624 | 463,116 | 966,859.279 | 455.095487 | **455.10** |
| W2 | 181,088.098 | 197,082.973 | 463,116 | 841,287.071 | 395.989321 | **395.99** |
| W3 | 125,881.510 | 108,762.128 | 463,116 | 697,759.637 | 328.431726 | **328.43** |
| W4 | 41,771.345 | 70,753.958 | 463,116 | 575,641.303 | 270.951280 | **270.95** |

The independent control produced zero difference from Refute for every checked annual field, terminal amount and unrounded per-share value. Operating-capital balance differences were at most `$2×10^-23m`; financing identities balanced exactly.

## Prior change-log audit

Every outcome changed by Refute appears in its change log; Compare applied no discrepancy.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | W1 | 25% → 25% | $587.04 → $455.78 |
| R1 | W2 | 50% → 50% | $525.21 → $396.63 |
| R1 | W3 | 18% → 18% | $450.34 → $328.92 |
| R1 | W4 | 7% → 7% | $394.11 → $271.52 |
| R2 | W1 | 25% → 25% | $455.78 → $455.07 |
| R2 | W2 | 50% → 50% | $396.63 → $395.93 |
| R2 | W3 | 18% → 18% | $328.92 → $328.23 |
| R2 | W4 | 7% → 7% | $271.52 → $270.83 |
| R3 | W1 | 25% → 25% | $455.07 → $454.25 |
| R3 | W2 | 50% → 50% | $395.93 → $395.11 |
| R3 | W3 | 18% → 18% | $328.23 → $327.40 |
| R3 | W4 | 7% → 7% | $270.83 → $270.01 |
| R4 | W1 | 25% → 25% | $454.25 → $455.10 |
| R4 | W2 | 50% → 50% | $395.11 → $395.99 |
| R4 | W3 | 18% → 18% | $327.40 → $328.43 |
| R4 | W4 | 7% → 7% | $270.01 → $270.95 |

## Final checks

- Probability sum: `0.25 + 0.50 + 0.18 + 0.07 = 1.000000000`.
- Weighted unrounded value: `$389.85283231364614545637359862`.
- Weighted value using displayed outcome values: `$389.8539`, which also rounds to `$389.85`.
- The final JSON parsed as four outcomes, contains exactly `name`, `probability`, and `fair_value`, and matches the table.
- No model, table, change-log or JSON-content error required correction. Review therefore adds no ledger row. Previously disclosed unapplied Refute and Compare findings are not repeated under the policy’s stage-ledger rule.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Deployment engine | 25% | $455.10 |
| W2 | Disciplined continuity | 50% | $395.99 |
| W3 | Capital drag | 18% | $328.43 |
| W4 | Liability fracture | 7% | $270.95 |

**Weighted fair value: $389.85**

**Ledger:** No rows. No Review-stage error was fixed, and no new larger problem was identified.

```json
[
  {"name": "Deployment engine", "probability": 0.25, "fair_value": 455.10},
  {"name": "Disciplined continuity", "probability": 0.5, "fair_value": 395.99},
  {"name": "Capital drag", "probability": 0.18, "fair_value": 328.43},
  {"name": "Liability fracture", "probability": 0.07, "fair_value": 270.95}
]
```