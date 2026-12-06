# MercadoLibre, Inc. (NASDAQ: MELI) — Refute stage

## Findings

The model contains two material central-valuation errors and one sensitivity-calculation error. Correcting the central errors raises the probability-weighted scenario value from **$1,110.50 to $1,539.87 per share**, an increase of **$429.37**.

The two central corrections are:

1. Operating-lease expense was counted both in operating income and through an additional below-operating-income interest charge.
2. The model treated the $8.285 billion cash-flow movement in loans as an equal increase in net loan assets, even though net income already includes expected-credit-loss expense. The policy-consistent TTM net-loan investment was $4.848 billion.

**The earlier statement that owner cash was negative in every historical year examined was wrong.** Using changes in net loan assets, corrected owner cash was close to zero but volatile: positive in 2021, 2022, 2024 and the TTM period, and negative in 2023 and 2025.

The outcome mechanisms remain distinct and the probabilities remain unchanged. The corrected evidence still supports Reinvestment equilibrium as the highest-probability outcome, but because owner cash has hovered around zero—not because it has been negative every year.

No filing or release later than the valuation date was available: the latest filing remained the November 5, 2026 Q3 10-Q. The valuation date is November 12, 2026, verified with `Get-Date` at 19:23 CST.

### R1 — Operating-lease interest was double-counted

`Fact:` At September 30, 2026, MELI reported $2.964 billion of operating-lease liabilities and $116 million of finance-lease liabilities. Nine-month operating-lease cost was $450 million. Finance-lease depreciation of $40 million and interest of $13 million were reported separately. [Q3 2026 10-Q, Note 12, “Leases”](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

`Calculation error:` The model included the $2.964 billion operating-lease liability in $8.871 billion of corporate debt and then charged 5.5% interest below operating income on the entire balance. Operating-lease expense was already included in operating expenses; the incremental below-operating-income charge counted its financing component twice.

`Correction:` Operating leases remain in invested capital and `L`, preserving the model’s financing convention, but are excluded from the below-operating-income interest base:

- Corporate debt: $8.871 billion.
- Less operating leases: $2.964 billion.
- Corrected interest-bearing base: **$5.907 billion**.
- Interest-bearing share applied to forecast corporate debt: **66.5855%**.

This correction adds $148.71 per share to the weighted value.

### R2 — Loan reinvestment was measured inconsistently with net income

`Fact:` The cash-flow statements produce a TTM loan cash-flow movement of:

`$6,659m + $6,212m − $4,586m = $8,285m`.

That remains a valid cash-flow fact. It was not, however, a valid one-for-one increase in the modeled net loan asset.

At September 30, 2026, gross loans were $17.884 billion, allowance for doubtful accounts was $4.844 billion and net loans were $13.040 billion. September 2025 net loans were $8.192 billion. [Q3 2026 10-Q, Note 4, “Loans receivable”](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm); [Q3 2025 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000051/meli-20250930.htm).

`Derived:` TTM net-loan investment was therefore:

`$13,040m − $8,192m = $4,848m`.

The ratio of net-loan asset investment to the cash-flow loan driver was:

`$4,848m / $8,285m = 58.515389%`.

Because net income already includes expected-credit-loss expense, subtracting the full cash-flow loan movement without adding back that expense understated owner cash. Net-loan asset growth approximates the amount that remains invested after the credit-loss expense already recognized in net income.

`Correction:` The forecast retains each outcome’s filed-evidence-based loan cash driver but converts it into net-loan asset investment at 58.515389%. Net loans and their associated operating funding then roll forward from that corrected amount.

The TTM bridge changes from:

`$1,890 + $1,082 − $1,642 − $1,524 − $8,285 + $5,259 = −$3,220m`

to:

`$1,890 + $1,082 − $1,642 − $1,524 − $4,848 + $5,259 = $217m`.

This correction adds an estimated $280.66 per share to the weighted value after R1.

The 58.515389% forward conversion is a judgment anchored to the latest TTM evidence. Foreign exchange, loan sales and portfolio-mix changes could cause the future ratio to differ.

### R3 — The reported pre-fade sensitivity did not hold the ratios through periods 6–10

`Calculation error:` The model’s reported “pre-fade ratios held” sensitivity substituted period-5 ratios only in the terminal year. Periods 6–10 continued using the faded ratios.

`Correction:` The refute calculation holds the period-5 growth drivers, operating margin, D&A, capex, working-capital, loan-investment, funding and tax assumptions through periods 6–10, then applies the 3% terminal growth rate. This does not change the central values.

| ID | Terminal-only method | Correct held-ratio sensitivity | Difference |
|---|---:|---:|---:|
| O1 | $2,172.75 | $2,497.43 | +$324.68 |
| O2 | $2,192.95 | $2,690.76 | +$497.82 |
| O3 | $743.51 | $828.34 | +$84.83 |
| O4 | $775.64 | $858.37 | +$82.74 |
| O5 | $180.92 | $170.49 | −$10.43 |
| Weighted | $1,257.61 | $1,452.70 | **+$195.09** |

### Unapplied challenges

#### Excess assets

The $4.626 billion excess-asset figure remains unresolved rather than disproved. It is derived from $8.126 billion of available cash and investments less a judgmental $3.5 billion minimum operating balance.

At September 30, 2026, 88.1% of cash, restricted cash and investments was held by non-U.S. subsidiaries. Conversely, MELI says treasury policy transfers most excess working capital into U.S.-dollar accounts. The filing does not provide a legal-entity schedule sufficient to determine how much is distributable without regulatory, tax or operating constraints. [Q3 2026 10-Q, liquidity and market-risk sections](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

Removing all $4.626 billion would reduce O1–O5 by $91.25 per share and the weighted value by $88.51. That is a lower bound, not an evidence-supported central correction.

#### Period-1 revenue

O1–O3 revenue is 18.15%–21.60% above the Q3 annualized run rate. MELI gave no numerical revenue, margin, capex or earnings guidance. The explicit sequential builds are supported by Q3 revenue growth of 39%, FX-neutral GMV growth of 33%, continued buyer growth and rising purchase frequency, but no primary evidence settles the exact 2027 result. [Q3 2026 shareholder letter, pp. 1–7 and KPI tables](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm).

The assumptions are aggressive but not contradicted, so no alternative value was imposed.

#### Funding and interest allocation

The 2025 10-K says lending and Mercado Pago are financed using securitizations, financial bills, certificates of deposit, commercial notes and bank borrowings. The model treats collateralized securities and bills/deposit certificates as operating funding but leaves bank borrowings, commercial notes and promissory notes in corporate debt. [2025 10-K, MD&A, liquidity and capital resources](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).

That treatment is conservative but not fully verifiable because MELI does not publish a complete instrument-by-instrument asset-use schedule. Similarly, 5.5% is a judgment between disclosed note coupons, not a reported blended corporate borrowing rate. There is no source-supported replacement, so this remains unapplied.

## Findings that held

### Rate, arithmetic and balance sheets

The rate was independently verified:

`r = 0.0510 + 0.0441 = 0.0951`, or **9.51%**.

- Treasury nominal ten-year par yield: 5.10% on November 12, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran implied U.S. ERP, trailing twelve-month adjusted payout: 4.41% on November 1, 2026. [Damodaran, “Implied ERP—Monthly”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The probability total is exactly 1. The independent uncorrected schedule rebuild matched every tested prior schedule field with a maximum difference of zero. Every corrected operating balance sheet reconciles with a maximum residual of $0.00000000 million.

### Outcome partition

The six mechanisms do not overlap materially:

- O1 requires joint commerce, logistics, advertising and fintech maturation.
- O2 requires finance to become the principal profit engine.
- O3 retains leadership but continues absorbing cash through logistics and credit investment.
- O4 contracts credit without default while commerce survives.
- O5 loses ecosystem primacy through competition and weaker cross-selling.
- O6 separately covers refinancing failure, restructuring or default.

The corrected historical cash conversion weakens one sentence in O3’s rationale but does not remove the mechanism. Owner cash was near zero and volatile while revenue and credit assets expanded rapidly.

### Competitive advantages and terminal returns

The existing classifications remain supportable:

- Network effects, logistics distribution, proprietary data and brand/trust remain outcome-dependent because users multi-home, rivals are adding logistics and financial capacity, and service-quality evidence is mixed.
- Regulatory standing is a limited present barrier: financial services require country-level licences and compliance infrastructure, although the 10-K also says banks can develop competing payment services. [2025 10-K, Item 1, competition and regulation](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).
- The barriers span MELI’s country-based reportable segments, so whole-company assignment remains consistent with the filing.
- The time-boxed Argentina tax benefit is ended within the explicit forecast and does not support terminal excess returns.

No terminal cash-flow return on new capital exceeds `r`; consequently, no terminal excess return depends on an invalid moat classification.

## Corrected baseline

All amounts are USD millions. Facts are filing figures; TTM amounts are derived.

| Line | FY2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 28,893 | 29,764 | 20,134 | **38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Core working-capital investment | 602 | 1,472 | 550 | **1,524** |
| Loan cash-flow movement | 6,659 | 6,212 | 4,586 | **8,285** |
| Net borrowing | 2,962 | 3,860 | 1,563 | **5,259** |
| Net-loan asset investment | — | — | — | **4,848** |
| Corrected owner cash | — | — | — | **217** |

Historical corrected owner cash:

| Period | Net-loan investment | Corrected owner cash | Owner-cash margin |
|---|---:|---:|---:|
| 2021 | 858.4 | 160.6 | 2.27% |
| 2022 | 475.9 | 277.1 | 2.63% |
| 2023 | 958.0 | (66.0) | (0.44%) |
| 2024 | 2,201.0 | 40.0 | 0.19% |
| 2025 | 4,470.0 | (622.0) | (2.15%) |
| TTM September 2026 | 4,848.0 | 217.0 | 0.56% |

Historical net-loan balances come from the loan notes in the [2021 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000156276222000049/meli-20211231x10k.htm), [2022 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959023000007/meli-20221231.htm), [2023 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959024000008/meli-20231231.htm), [2024 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000007/meli-20241231.htm), [2025 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) and September 2025 and 2026 10-Qs. These sources were retrieved November 12, 2026, 19:02–19:15 CST.

## Corrected constants and period-1 audit

Constants: valuation date November 12, 2026; MercadoLibre, Inc. common stock, Nasdaq Global Select Market ticker MELI; diluted shares 50,696,914; excess assets $4.626 billion; `L = $8.871bn / $12.445bn = 71.281639%`; `r = 9.51%`; terminal growth 3.00%. Schedules are USD millions except per-share values and rates.

Latest-quarter annualized reference figures were $43.000 billion revenue, 6.3% operating margin, $2.012 billion capex, $1.224 billion D&A and a 25.5% effective tax rate.

| ID | P1 revenue | Revenue vs run rate | Operating margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 52,287 | 21.60% | 6.80% | 2,353 | 1,569 | 25.50% |
| O2 | 51,913 | 20.73% | 6.70% | 2,232 | 1,557 | 25.50% |
| O3 | 50,806 | 18.15% | 6.30% | 2,439 | 1,524 | 25.50% |
| O4 | 46,348 | 7.79% | 3.50% | 1,622 | 1,390 | 25.50% |
| O5 | 40,782 | (5.16%) | 4.50% | 1,550 | 1,224 | 25.50% |

The September 30, 2026 balance sheet remains the opening balance sheet. Unreported cash generated or spent from October 1 through the November 12 valuation date is assumed to net to zero. This is a limitation, not a claim that no cash flow occurred.

## Corrected annual owner-cash schedules

Periods end November 12 of 2027 through 2036. Displayed figures are rounded; valuation uses full-precision decimals.

`Other reinvestment = net-loan investment − change in asset-linked funding`.

`Owner cash = NI + D&A − capex − core WC − other reinvestment + net borrowing`.

### O1 — Ecosystem compounding

| P | Revenue | NI | D&A | Capex | Core WC | Net-loan investment | Funding Δ | Other reinvestment | Net borrowing | Owner cash | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 52,287 | 2,407 | 1,569 | 2,353 | 1,307 | 4,895 | 2,734 | 2,161 | 3,031 | 1,186 | 16,698 | 11,902 |
| 2 | 63,791 | 3,463 | 1,914 | 2,743 | 1,276 | 5,226 | 2,919 | 2,307 | 3,145 | 2,196 | 21,110 | 15,048 |
| 3 | 75,736 | 4,916 | 2,196 | 3,029 | 1,288 | 5,761 | 3,218 | 2,543 | 3,325 | 3,577 | 25,774 | 18,372 |
| 4 | 88,219 | 6,656 | 2,470 | 3,352 | 1,323 | 6,195 | 3,460 | 2,735 | 3,522 | 5,237 | 30,714 | 21,894 |
| 5 | 100,789 | 8,289 | 2,721 | 3,628 | 1,310 | 6,487 | 3,623 | 2,864 | 3,622 | 6,830 | 35,796 | 25,516 |
| 6 | 112,907 | 10,033 | 2,936 | 3,839 | 1,355 | 7,267 | 4,059 | 3,209 | 3,897 | 8,463 | 41,263 | 29,413 |
| 7 | 125,129 | 12,002 | 3,253 | 4,129 | 1,376 | 8,054 | 4,498 | 3,556 | 4,140 | 10,334 | 47,071 | 33,553 |
| 8 | 137,178 | 13,623 | 3,429 | 4,390 | 1,372 | 8,830 | 4,931 | 3,898 | 4,441 | 11,834 | 53,301 | 37,994 |
| 9 | 147,357 | 15,120 | 3,684 | 4,568 | 1,474 | 9,485 | 5,297 | 4,187 | 4,666 | 13,240 | 59,846 | 42,659 |
| 10 | 153,997 | 15,722 | 3,850 | 4,620 | 1,540 | 9,912 | 5,536 | 4,376 | 4,766 | 13,802 | 66,532 | 47,425 |

### O2 — Financial franchise

| P | Revenue | NI | D&A | Capex | Core WC | Net-loan investment | Funding Δ | Other reinvestment | Net borrowing | Owner cash | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 51,913 | 2,349 | 1,557 | 2,232 | 1,038 | 5,468 | 3,054 | 2,414 | 2,942 | 1,164 | 16,572 | 11,813 |
| 2 | 64,086 | 3,483 | 1,923 | 2,628 | 961 | 7,125 | 4,530 | 2,595 | 3,037 | 2,259 | 20,833 | 14,850 |
| 3 | 77,641 | 5,056 | 2,252 | 2,950 | 932 | 9,086 | 5,964 | 3,122 | 3,388 | 3,691 | 25,586 | 18,238 |
| 4 | 92,195 | 6,982 | 2,581 | 3,227 | 922 | 11,329 | 6,797 | 4,532 | 4,347 | 5,230 | 31,685 | 22,585 |
| 5 | 107,271 | 8,841 | 2,896 | 3,433 | 858 | 13,182 | 7,909 | 5,273 | 4,753 | 6,927 | 38,352 | 27,338 |
| 6 | 122,140 | 10,860 | 3,176 | 3,664 | 733 | 15,009 | 9,005 | 6,004 | 5,150 | 8,785 | 45,577 | 32,488 |
| 7 | 136,046 | 12,539 | 3,401 | 3,809 | 680 | 16,718 | 10,031 | 6,687 | 5,542 | 10,306 | 53,352 | 38,030 |
| 8 | 148,881 | 14,199 | 3,722 | 4,020 | 744 | 18,295 | 10,977 | 7,318 | 5,959 | 11,798 | 61,712 | 43,989 |
| 9 | 159,286 | 15,684 | 3,982 | 4,141 | 796 | 19,573 | 11,744 | 7,829 | 6,262 | 13,161 | 70,497 | 50,252 |
| 10 | 166,547 | 16,285 | 4,164 | 4,164 | 833 | 20,466 | 12,279 | 8,186 | 6,429 | 13,695 | 79,516 | 56,681 |

### O3 — Reinvestment equilibrium

| P | Revenue | NI | D&A | Capex | Core WC | Net-loan investment | Funding Δ | Other reinvestment | Net borrowing | Owner cash | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 50,806 | 2,143 | 1,524 | 2,439 | 1,778 | 5,946 | 3,321 | 2,625 | 3,791 | 615 | 17,763 | 12,662 |
| 2 | 60,508 | 2,709 | 1,876 | 2,904 | 1,815 | 7,435 | 4,153 | 3,283 | 4,367 | 949 | 23,889 | 17,029 |
| 3 | 70,761 | 3,361 | 2,194 | 3,326 | 1,769 | 8,695 | 4,856 | 3,839 | 4,804 | 1,425 | 30,629 | 21,833 |
| 4 | 81,229 | 4,080 | 2,518 | 3,737 | 1,787 | 9,982 | 5,575 | 4,407 | 5,284 | 1,952 | 38,042 | 27,117 |
| 5 | 91,503 | 4,778 | 2,745 | 4,118 | 1,830 | 11,244 | 6,280 | 4,964 | 5,821 | 2,433 | 46,208 | 32,938 |
| 6 | 101,952 | 5,520 | 3,059 | 4,486 | 1,835 | 12,528 | 6,997 | 5,531 | 6,268 | 2,995 | 55,002 | 39,206 |
| 7 | 111,825 | 6,299 | 3,355 | 4,808 | 1,789 | 13,741 | 7,675 | 6,067 | 6,636 | 3,625 | 64,311 | 45,842 |
| 8 | 120,721 | 7,058 | 3,622 | 5,070 | 1,811 | 14,835 | 8,285 | 6,549 | 6,992 | 4,241 | 74,120 | 52,834 |
| 9 | 127,634 | 7,625 | 3,829 | 5,233 | 1,915 | 15,684 | 8,760 | 6,924 | 7,301 | 4,684 | 84,363 | 60,135 |
| 10 | 132,363 | 8,055 | 3,971 | 5,295 | 1,985 | 16,265 | 9,084 | 7,181 | 7,477 | 5,042 | 94,853 | 67,613 |

### O4 — Credit retrenchment

| P | Revenue | NI | D&A | Capex | Core WC | Net-loan investment | Funding Δ | Other reinvestment | Net borrowing | Owner cash | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46,348 | 966 | 1,390 | 1,622 | 927 | (2,712) | (1,515) | (1,197) | (28) | 978 | 12,406 | 8,843 |
| 2 | 47,839 | 650 | 1,435 | 1,531 | 718 | (2,239) | (2,128) | (111) | 501 | 448 | 13,109 | 9,344 |
| 3 | 50,598 | 1,244 | 1,518 | 1,518 | 506 | (1,184) | (1,223) | 39 | 389 | 1,088 | 13,654 | 9,733 |
| 4 | 54,819 | 1,959 | 1,645 | 1,535 | 274 | — | (690) | 690 | 609 | 1,714 | 14,509 | 10,342 |
| 5 | 60,516 | 2,520 | 1,815 | 1,634 | 303 | 354 | 89 | 266 | 276 | 2,409 | 14,895 | 10,618 |
| 6 | 66,811 | 3,130 | 2,004 | 1,804 | 334 | 782 | 195 | 586 | 513 | 2,923 | 15,615 | 11,131 |
| 7 | 72,945 | 3,590 | 2,188 | 2,042 | 365 | 1,281 | 320 | 960 | 841 | 3,251 | 16,794 | 11,971 |
| 8 | 78,674 | 3,987 | 2,360 | 2,282 | 393 | 1,841 | 460 | 1,381 | 1,209 | 3,500 | 18,490 | 13,180 |
| 9 | 83,018 | 4,314 | 2,491 | 2,491 | 415 | 2,429 | 607 | 1,822 | 1,594 | 3,672 | 20,727 | 14,775 |
| 10 | 85,929 | 4,498 | 2,578 | 2,578 | 430 | 2,514 | 629 | 1,886 | 1,650 | 3,833 | 23,042 | 16,425 |

### O5 — Ecosystem erosion

| P | Revenue | NI | D&A | Capex | Core WC | Net-loan investment | Funding Δ | Other reinvestment | Net borrowing | Owner cash | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40,782 | 1,125 | 1,223 | 1,550 | 408 | — | — | — | 523 | 914 | 13,179 | 9,394 |
| 2 | 39,801 | 633 | 1,194 | 1,433 | 199 | — | (763) | 763 | 856 | 288 | 14,380 | 10,250 |
| 3 | 39,641 | 309 | 1,189 | 1,387 | — | 232 | (548) | 780 | 697 | 28 | 15,358 | 10,947 |
| 4 | 40,078 | 295 | 1,202 | 1,403 | — | 352 | (523) | 875 | 766 | (13) | 16,433 | 11,714 |
| 5 | 40,924 | 436 | 1,228 | 1,432 | — | 479 | 192 | 287 | 351 | 295 | 16,925 | 12,064 |
| 6 | 41,789 | 593 | 1,254 | 1,463 | — | 538 | 215 | 323 | 379 | 440 | 17,456 | 12,443 |
| 7 | 42,674 | 664 | 1,280 | 1,494 | — | 599 | 240 | 360 | 408 | 500 | 18,029 | 12,852 |
| 8 | 43,579 | 770 | 1,307 | 1,525 | — | 663 | 265 | 398 | 439 | 593 | 18,645 | 13,291 |
| 9 | 44,285 | 841 | 1,329 | 1,550 | — | 674 | 270 | 404 | 446 | 661 | 19,271 | 13,737 |
| 10 | 44,781 | 875 | 1,343 | 1,567 | — | 681 | 273 | 409 | 451 | 693 | 19,903 | 14,188 |

## Terminal checks

The terminal year is the twelve months following period 10.

| ID | Revenue | NI | D&A | Capex | Core WC | Net-loan investment | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin | Reinvestment rate | `g / reinvestment` | BS ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 158,617 | 16,101 | 3,965 | 4,759 | 1,586 | 10,210 | 4,507 | 6,887 | 4,909 | 14,123 | 8.90% | 39.65% | 7.57% | 24.82% |
| O2 | 171,543 | 16,642 | 4,289 | 4,289 | 858 | 21,080 | 8,432 | 9,290 | 6,622 | 13,975 | 8.15% | 51.16% | 5.86% | 21.58% |
| O3 | 136,334 | 8,145 | 4,090 | 5,453 | 2,045 | 16,753 | 7,396 | 10,805 | 7,702 | 5,042 | 3.70% | 108.56% | 2.76% | 9.93% |
| O4 | 88,507 | 4,600 | 2,655 | 2,655 | 443 | 2,590 | 1,942 | 2,385 | 1,700 | 3,916 | 4.42% | 47.32% | 6.34% | 20.80% |
| O5 | 46,125 | 900 | 1,384 | 1,614 | — | 702 | 421 | 652 | 465 | 713 | 1.55% | 50.93% | 5.89% | 6.33% |

Each cash-flow return on new capital is below the 9.51% hurdle rate. The higher balance-sheet ROICs in O1, O2 and O4 measure returns on accumulated capital, not the return required to fund terminal growth.

## Corrected valuation and sensitivities

| ID | PV periods 1–10 | PV terminal | Excess assets | Equity value | Value/share | No-borrow value | `r − 100 bp` | `r + 100 bp` | Ratios held from P6 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 41,124.3 | 87,459.1 | 4,626 | 133,209.4 | **$2,627.56** | $1,569.31 | $3,187.24 | $2,220.96 | $2,497.43 |
| O2 | 41,378.0 | 86,541.1 | 4,626 | 132,545.2 | **$2,614.46** | $1,253.36 | $3,168.93 | $2,211.49 | $2,690.76 |
| O3 | 15,147.6 | 31,222.8 | 4,626 | 50,996.4 | **$1,005.91** | $0.00¹ | $1,205.90 | $860.57 | $828.34 |
| O4 | 13,090.9 | 24,248.4 | 4,626 | 41,965.4 | **$827.77** | $541.57 | $984.28 | $713.77 | $858.37 |
| O5 | 2,652.3 | 4,415.7 | 4,626 | 11,694.0 | **$230.67** | $104.79 | $258.86 | $210.19 | $170.49 |
| O6 | — | — | — | — | **$0.00** | — | — | — | — |

¹ O3’s unfloored no-borrow value is negative $623.22 per share.

O6 was independently rebuilt: 75% recovery on $8.126 billion of available assets, 40% recovery on net credit capital, 20% recovery on other operating assets, less $8.871 billion of corporate debt and $1.2 billion of administrative/priority claims. The discounted unfloored value is negative $5.53 per share, so the common-equity floor remains $0.

The calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261113T000654Z-3de4/workings/04-refute-recompute.ps1). It uses decimal arithmetic, begins with the successful known-value test `100 + 25 − 10 = 115`, and independently reimplements the bridges, balance-sheet roll-forwards, discount factors, terminal values and equity floors.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Operating leases of $2.964bn were included in corporate debt and charged 5.5% below operating income even though operating-lease cost was already in operating expenses. Recommendation: exclude operating leases from the below-operating-income interest base while retaining them in invested capital and `L`. | Confirmed | Yes | O1 +$148.84; O2 +$189.91; O3 +$212.30; O4 +$44.27; O5 +$44.47; O6 $0.00; weighted **+$148.71**, exact model correction. |
| R2 | Calculation error | The $8.285bn cash-flow loan movement was rolled one-for-one into net loans despite expected-credit-loss expense already being included in NI. Net loans increased $4.848bn. Recommendation: use net-loan investment and roll funding from that asset balance. | Confirmed | Yes | O1 +$256.87; O2 +$449.44; O3 +$414.00; O4 +$46.02; O5 +$20.98; O6 $0.00; weighted **+$280.66**, estimate because the forward 58.515389% conversion is judgmental. |
| R3 | Calculation error | The prior pre-fade sensitivity changed only terminal ratios; periods 6–10 still faded. Recommendation: hold period-5 ratios through periods 6–10. | Confirmed | Yes | Central values: $0.00 each and weighted. Sensitivity effects: O1 +$324.68; O2 +$497.82; O3 +$84.83; O4 +$82.74; O5 −$10.43; weighted **+$195.09**, exact model-sensitivity correction. |
| R4 | Assumption | $4.626bn of excess assets is not proven fully distributable: 88.1% of cash, restricted cash and investments was outside the U.S., but treasury policy also transfers excess working capital to USD accounts. Recommendation: retain centrally until a legal-entity restriction schedule supports a haircut. | Unresolved | No | Removing all is a bound of −$91.25 for O1–O5, O6 $0.00, weighted **−$88.51**. |
| R5 | Assumption | O1–O3 period-1 revenue is 18.15%–21.60% above the annualized Q3 run rate without numerical company guidance. Current growth evidence supports but does not settle the builds. | Unresolved | No | Cannot compute without substituting an unsupported alternative forecast. |
| R6 | Assumption | The 5.5% corporate rate and classification of non-collateralized bank/commercial instruments cannot be tied fully to asset use from public filings. | Partly confirmed | No | Cannot compute without the undisclosed legal-entity debt and funding schedule. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $2,221.86 | **$2,627.56** |
| O2 | $1,975.12 | **$2,614.46** |
| O3 | $379.61 | **$1,005.91** |
| O4 | $737.48 | **$827.77** |
| O5 | $165.22 | **$230.67** |
| O6 | $0.00 | **$0.00** |
| Probability-weighted | $1,110.50 | **$1,539.87** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem compounding | 27% | **$2,627.56** |
| O2 | Financial franchise | 14% | **$2,614.46** |
| O3 | Reinvestment equilibrium | 34% | **$1,005.91** |
| O4 | Credit retrenchment | 12% | **$827.77** |
| O5 | Ecosystem erosion | 10% | **$230.67** |
| O6 | Funding rupture | 3% | **$0.00** |
| — | Probability-weighted scenario value | **100%** | **$1,539.87** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 27% → 27% | $2,221.86 → $2,370.70 |
| R1 | O2 | 14% → 14% | $1,975.12 → $2,165.02 |
| R1 | O3 | 34% → 34% | $379.61 → $591.91 |
| R1 | O4 | 12% → 12% | $737.48 → $781.75 |
| R1 | O5 | 10% → 10% | $165.22 → $209.69 |
| R1 | Weighted | 100% → 100% | $1,110.50 → $1,259.22 |
| R2 | O1 | 27% → 27% | $2,370.70 → $2,627.56 |
| R2 | O2 | 14% → 14% | $2,165.02 → $2,614.46 |
| R2 | O3 | 34% → 34% | $591.91 → $1,005.91 |
| R2 | O4 | 12% → 12% | $781.75 → $827.77 |
| R2 | O5 | 10% → 10% | $209.69 → $230.67 |
| R2 | Weighted | 100% → 100% | $1,259.22 → $1,539.87 |
| R3 | O1 | 27% → 27% | $2,627.56 → $2,627.56; pre-fade sensitivity $2,172.75 → $2,497.43 |
| R3 | O2 | 14% → 14% | $2,614.46 → $2,614.46; pre-fade sensitivity $2,192.95 → $2,690.76 |
| R3 | O3 | 34% → 34% | $1,005.91 → $1,005.91; pre-fade sensitivity $743.51 → $828.34 |
| R3 | O4 | 12% → 12% | $827.77 → $827.77; pre-fade sensitivity $775.64 → $858.37 |
| R3 | O5 | 10% → 10% | $230.67 → $230.67; pre-fade sensitivity $180.92 → $170.49 |
| R3 | Weighted | 100% → 100% | $1,539.87 → $1,539.87; pre-fade sensitivity $1,257.61 → $1,452.70 |