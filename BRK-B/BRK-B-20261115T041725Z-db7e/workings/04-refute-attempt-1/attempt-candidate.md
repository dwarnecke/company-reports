# Berkshire Hathaway Inc. — Refute stage

The refutation reduces the probability-weighted Class B scenario value from **$518.01 to $389.85 per share**. The original DCF arithmetic, discounting and TTM construction reproduce exactly; the material errors were asset, liability and financing classifications feeding the schedules.

Four findings are applied. The largest correction is that the model treated a `$695.527bn` gross financial-asset upper bound as excess equity despite Research explicitly identifying policyholder, tax and regulatory claims against those assets. The corrected `$463.116bn` remains an upper bound because Berkshire does not disclose the precise statutory capital that could be released.

All cited sources were retrieved or rechecked on **November 14, 2026 between 23:25 and 23:33 CST**. The valuation and retrieval dates coincide, so no later-dated filing was available.

## Findings

### R1 — Gross portfolio was not excess equity

Research described `$695.527bn` as a gross upper bound before deferred taxes, policyholder backing and statutory constraints. Model nevertheless added the full amount to equity and removed its earnings. It also deducted that amount when deriving operating invested capital, producing the implausibly high `63.10%` financing share.

The minimum evidenced correction is:

| Component | USDm | Status |
|---|---:|---|
| Model financial-asset addition | 695,527 | Derived from Q3 balances |
| Less: insurance float | (178,500) | Filing fact, approximate |
| Less: investment deferred-tax liability | (48,411) | Latest detailed filing fact |
| Less: investments deposited with regulators | (5,500) | Filing fact, approximate |
| Corrected financial-asset upper bound | **463,116** | Derived |
| Corrected amount per Class B-equivalent share | **$217.99** | Derived |

Berkshire reported `$178.5bn` of float and `$585.1bn` of insurance cash and investments at September 30. Its latest detailed tax note reported `$48.411bn` of deferred tax liabilities associated with investments. Approximately `$5.5bn` of securities were deposited with insurance regulators, and principal insurers could declare only about `$33bn` of ordinary 2026 dividends without approval. [Berkshire Q3 2026 Form 10-Q, Insurance MD&A p. 38 and Financial Condition p. 48](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm); [Berkshire 2025 Form 10-K, Notes 15 and 20, pp. K-86 and K-98](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm).

This removes `$109.39` per share directly. Recalculating `L` and future borrowing raises the total weighted reduction to **$127.54 per share**. The corrected value is still an upper bound: year-end 2025 statutory surplus was `$333bn`, but the filings do not disclose the separable minimum required to sustain ratings and underwriting capacity.

### R2 — Gross Washington sale proceeds were double-counted

Model treated PacifiCorp’s `$1.9bn` Washington base sale price as negative reinvestment while retaining the sold operations’ revenue, profit and operating assets throughout the forecast. The agreement covers both assets and liabilities; gross proceeds are not a value gain unless the surrendered net assets and future earnings are also removed.

The correction removes the `$1.9bn` receipt from every outcome. No gain is substituted because carrying values, transaction taxes and transferred earnings are not disclosed. This is conservative if sale consideration ultimately exceeds the economic value surrendered. [Berkshire Q3 2026 Form 10-Q, Note 22, p. 26](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm); [original model script, lines 119–162](<C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261115T041725Z-db7e/workings/03-model-dcf.ps1:119>).

The weighted correction is **−$0.70 per share**.

### R3 — Acquisition-accounting amortization was omitted from income but added back through D&A

The forecast starts from segment profits. Berkshire explicitly excludes certain acquisition-accounting amortization from those profits and reports it in “Other.” Model did not deduct that expense, while its consolidated D&A ratios include amortization and are added back in the owner-cash bridge.

The omitted after-tax amount was `$495m TTM`, derived as:

`$528m FY25 + $338m 9M26 − $371m 9M25 = $495m`.

The corrected schedule deducts the expense from net income while retaining the existing D&A addback:

| Period | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| After-tax correction, USDm | 418 | 366 | 366 | 340 | 290 | 240 | 190 | 140 | 90 | 40 | 0 |

P1–P4 scale the Q3 annualized `$444m` charge using Berkshire’s filed total-intangible-amortization schedule. P5–P10 are a labeled straight-line runoff judgment because no later schedule is disclosed and the forecast assumes no future acquisition program. [Berkshire Q3 2026 Form 10-Q, Manufacturing footnote p. 41 and “Other” pp. 47–48](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm); [Berkshire 2025 Form 10-K, MD&A p. K-54 and Note 13 pp. K-85–K-86](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm).

The weighted effect is an estimated **−$0.82 per share**.

### R4 — Other-subsidiary interest was charged twice

Model defined financing debt as reported debt less BHFC funding:

`$130.783bn − $18.181bn = $112.602bn`.

That retained `$7.141bn` of other subsidiary borrowings. However, the manufacturing, service/retailing, McLane and Pilot segment profits used by the model already include their interest expense. Model then charged financing interest against the same debt again.

The corrected financing debt is:

`$130.783bn − $18.181bn BHFC − $7.141bn other subsidiary debt = $105.461bn`.

The associated borrowing costs remain in the operating margins. Berkshire’s segment table reports `$4.304bn` of nine-month segment interest, including `$1.034bn` in manufacturing and further interest in service/retailing, McLane and Pilot. Note 16 reports `$5.609bn` of other long-term subsidiary borrowings and `$1.532bn` of short-term subsidiary borrowings. [Berkshire Q3 2026 Form 10-Q, Notes 16 and 24, pp. 19 and 31–32](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

Correcting the double charge increases weighted value by **$0.90 per share**.

### R5 — W1’s manufacturing terminal margin lacks moat support

Research correctly classified PCC quality and customer relationships as product merit rather than a demonstrated manufacturing moat. Nevertheless, W1 assumes manufacturing margins of `18.0%–18.5%`, compared with filed third-quarter and nine-month 2026 pretax margins of approximately `16.09%` and `16.42%`. Manufacturing contributes `$29.806bn`, or `39.2%`, of W1 terminal EBIT.

Capping W1 manufacturing at the filed nine-month `16.4%` margin would reduce W1 by **$11.72** and weighted value by **$2.93**. This is not applied: the filing establishes that moat support is incomplete, but it does not establish the appropriate terminal margin or segment invested capital. The effect remains a standalone sensitivity. [Berkshire Q3 2026 Form 10-Q, Manufacturing MD&A pp. 41–42](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

The Research-stage moat classifications themselves remain unchanged. W2’s modest terminal excess return can still be carried by the identified insurance, railroad, regulated-utility and aviation-service barriers. W3 and W4 remain below `r`.

### R6 — W4 compounds two tails that its definition joins with “or”

W4 is defined as insurance reserve/float deterioration **or** PacifiCorp wildfire and rate-disallowance losses. Its representative schedule simultaneously assumes a `−10%` insurance underwriting margin, `$7.615bn` reserve strengthening, depressed BHE earnings and an additional `$1.5bn` PacifiCorp use.

The compound-path objection is confirmed, but no correction is applied. Berkshire says PacifiCorp’s possible additional loss cannot be estimated, and the evidence supplies neither separate branch probabilities nor central conditional loss amounts. Splitting the outcome would invent both. W4 remains a common capital-retention outcome and is priority-partitioned ahead of W1–W3, so it does not overlap their tails. [Weigh outcome W4](<C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261115T041725Z-db7e/02-weigh.md:228>); [Berkshire Q3 2026 Form 10-Q, Note 22 pp. 24–25](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

## Checks that held

The following independently reproduced without correction:

- `r = 5.15% + 4.41% = 9.56%`. Treasury’s newest available observation was November 13, 2026; Damodaran’s ERP observation was November 1. [Treasury Daily Par Yield Curve, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran Online, November 2026 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- The probability sum is exactly `1.000000000`.
- The `2,124,519,594` Class B-equivalent count correctly converts `480,476` Class A shares at 1:1,500 plus `1,403,805,594` Class B shares. [Berkshire Q3 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).
- Original discounting, terminal-value formulas and per-share division reproduce exactly.
- Each corrected operating-capital identity balances within `$2×10^-23m`; each debt-plus-operating-equity identity balances exactly.
- No common-equity floor binds.
- Period-one revenue, margin, capex and D&A deviation tests are unchanged. Berkshire provides no consolidated guidance for these lines.

## Corrected constants and baseline

**Constants —** valuation date `2026-11-14`; NYSE Class B security `BRK.B` of Berkshire Hathaway Inc.; `r = 9.5600%`; shares `2,124,519,594`; financial-asset upper bound `$463,116m`; financing debt `$105,461m`; opening invested capital `$403,713m`; `L = 26.122765%`; schedules are USD millions except percentages and per-share values.

Opening invested capital is now:

`$761,368m common equity + $105,461m financing debt − $463,116m financial assets = $403,713m`.

### TTM recomputation

| Line | FY 2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 371,444 | 301,130 | 277,212 | **395,362** |
| Net income attributable | 66,968 | 57,885 | 47,769 | **77,084** |
| D&A | 13,476 | 10,693 | 9,927 | **14,242** |
| Capex | 20,927 | 16,137 | 14,725 | **22,339** |
| Working-capital investment | (2,355) | (766) | (464) | **(2,657)** |
| Net borrowing | 3,026 | (96) | 452 | **2,478** |
| Business acquisitions | 1,074 | 16,205 | 918 | **16,361** |

The first three columns are filing facts; TTM is independently derived as `FY25 + 9M26 − 9M25`. The unnormalized mechanical owner-cash bridge remains:

`77,084 + 14,242 − 22,339 − (−2,657) − 16,361 + 2,478 = $57,761m`.

This remains unsuitable as a forecast because reported income includes investment marks and other one-offs.

## Corrected schedules

The segment revenue, pricing, volume and operating-margin paths are unchanged. The schedules below incorporate the four applied corrections. Displayed amounts are rounded; valuation used unrounded `[decimal]` calculations in [04-refute-audit.ps1](<C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261115T041725Z-db7e/workings/04-refute-audit.ps1>).

Owner cash in every row is:

`net income + D&A − capex − WC investment − other reinvestment + net borrowing`.

### W1 — Deployment engine

| P | End | Revenue | EBIT | Net income | D&A | Capex | WC | Other | Borrowing | Owner cash | Debt | Invested capital |
|--:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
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
|--:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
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
|--:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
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
|--:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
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

## Terminal economics

| ID | Revenue | EBIT margin | D&A | Capex | WC | Other | Net investment | Borrowing | Owner cash | Reinvestment rate | Implied RONC | Balance-sheet RONC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 626,350 | 12.13% | 22,549 | 37,581 | (1,059) | 700 | 14,673 | 3,833 | 42,792 | 24.77% | 14.13% | 13.93% |
| W2 | 559,175 | 10.91% | 19,571 | 32,432 | 0 | 528 | 13,389 | 3,498 | 32,216 | 28.15% | 10.66% | 10.65% |
| W3 | 478,329 | 8.60% | 15,785 | 23,916 | 469 | 285 | 8,885 | 2,321 | 20,489 | 27.70% | 7.22% | 7.53% |
| W4 | 438,531 | 7.43% | 14,910 | 21,927 | 324 | 687 | 8,027 | 2,097 | 14,210 | 31.56% | 4.75% | 5.18% |

W1 and W2 remain above `r`; R5 records the unresolved manufacturing support issue. W3 and W4 remain below `r`.

## Corrected valuation and sensitivities

| ID | PV explicit | PV terminal | Financial assets | Per share | No borrowing | Hold P5 ratios | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 220,362 | 283,382 | 463,116 | **455.10** | 438.99 | 498.00 | 501.73 | 421.66 |
| W2 | 181,088 | 197,083 | 463,116 | **395.99** | 381.84 | 408.61 | 427.09 | 373.08 |
| W3 | 125,882 | 108,762 | 463,116 | **328.43** | 319.51 | 329.00 | 344.51 | 316.08 |
| W4 | 41,771 | 70,754 | 463,116 | **270.95** | 261.17 | 254.81 | 280.56 | 263.56 |
| Probability weighted | — | — | — | **389.85** | **376.46** | **405.86** | **420.63** | **367.30** |

The weighted amount is a scenario value, not a statistical expectation. Because `$463.116bn` remains an upper bound on separable financial assets, the corrected scenario values retain an upper-bound characteristic.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Model added the `$695.527bn` gross portfolio despite Research and filings identifying float, investment DTL, regulatory deposits and statutory restrictions. Correct to a `$463.116bn` upper bound and recalculate `L`. | Confirmed | Yes | W1 **−$131.26**; W2 **−$128.58**; W3 **−$121.42**; W4 **−$122.59**; weighted **−$127.54**, estimate; final values remain upper bounds |
| R2 | Calculation error | `$1.9bn` Washington gross sale price was treated as disinvestment while sold assets, liabilities and earnings remained forecast. Remove the gross receipt. | Confirmed | Yes | W1 **−$0.70**; W2 **−$0.70**; W3 **−$0.69**; W4 **−$0.69**; weighted **−$0.70**, exact to cent under the corrected R1 financing basis |
| R3 | Calculation error | Segment profit excludes acquisition-accounting amortization, while consolidated D&A was added back. Deduct the after-tax runoff from net income. | Confirmed | Yes | W1/W2/W3/W4 **−$0.82 each**; weighted **−$0.82**, estimate because P5–P10 runoff is judgment |
| R4 | Calculation error | `$7.141bn` of other-subsidiary debt remained in financing debt although its interest was already embedded in operating-segment profit. | Confirmed | Yes | W1 **+$0.85**; W2 **+$0.88**; W3 **+$1.03**; W4 **+$0.94**; weighted **+$0.90**, exact to cent within the corrected model |
| R5 | Assumption | W1 manufacturing supplies 39.2% of terminal EBIT at an 18% margin, above the filed 16.4% nine-month margin, without a named manufacturing moat or segment-capital return test. A 16.4% cap is the recommended sensitivity. | Partly confirmed | No | W1 **−$11.72 estimate**; W2/W3/W4 `$0`; weighted **−$2.93 estimate**. Not applied because evidence does not establish the correct terminal margin |
| R6 | Assumption | W4’s definition joins insurance and PacifiCorp triggers with “or,” but its representative path compounds both. Separate branch values and probabilities are not disclosed. | Partly confirmed | No | Cannot compute: PacifiCorp explicitly cannot estimate additional losses and no conditional branch probabilities exist |

## Workings

The independent column below recomputes the published formulas before applying R1–R4. Exact agreement establishes that the errors are classifications and omissions, not discounting arithmetic.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 | $587.04 | **$587.04** |
| W2 | $525.21 | **$525.21** |
| W3 | $450.34 | **$450.34** |
| W4 | $394.11 | **$394.11** |
| Probability weighted | $518.01 | **$518.01** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Deployment engine | 25% | **$455.10** |
| W2 | Disciplined continuity | 50% | **$395.99** |
| W3 | Capital drag | 18% | **$328.43** |
| W4 | Liability fracture | 7% | **$270.95** |
| — | Probability-weighted scenario value | 100% | **$389.85** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | W1 | 25% → 25% | $587.04 → **$455.78** |
| R1 | W2 | 50% → 50% | $525.21 → **$396.63** |
| R1 | W3 | 18% → 18% | $450.34 → **$328.92** |
| R1 | W4 | 7% → 7% | $394.11 → **$271.52** |
| R2 | W1 | 25% → 25% | $455.78 → **$455.07** |
| R2 | W2 | 50% → 50% | $396.63 → **$395.93** |
| R2 | W3 | 18% → 18% | $328.92 → **$328.23** |
| R2 | W4 | 7% → 7% | $271.52 → **$270.83** |
| R3 | W1 | 25% → 25% | $455.07 → **$454.25** |
| R3 | W2 | 50% → 50% | $395.93 → **$395.11** |
| R3 | W3 | 18% → 18% | $328.23 → **$327.40** |
| R3 | W4 | 7% → 7% | $270.83 → **$270.01** |
| R4 | W1 | 25% → 25% | $454.25 → **$455.10** |
| R4 | W2 | 50% → 50% | $395.11 → **$395.99** |
| R4 | W3 | 18% → 18% | $327.40 → **$328.43** |
| R4 | W4 | 7% → 7% | $270.01 → **$270.95** |