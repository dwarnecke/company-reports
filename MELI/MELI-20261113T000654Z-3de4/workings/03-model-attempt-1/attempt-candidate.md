Constants — `r = 9.51% = 5.10%` U.S. Treasury nominal 10-year par yield observed November 12, 2026 ([Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 12 row, retrieved November 12, 2026, 18:40 CST) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout, November 1, 2026 ([Implied ERP—Monthly](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 12, 2026, 18:40 CST); valuation date November 12, 2026; diluted shares `50,696,914`; excess assets `$4,626m`; `L = $8,871m corporate debt / $12,445m invested capital = 71.2816392125%`; schedules are USD millions except per-share amounts and rates.

# MercadoLibre, Inc. — Model stage

## Result

The probability-weighted scenario value is **$1,110.50 per share**. This is a probability-weighted scenario value, not a statistical expectation or a market-price comparison. No market quotation, consensus forecast, analyst estimate, price target or reverse DCF entered the model.

| ID | Value/share | Value with no net borrowing | Unfloored no-borrow value | `r − 100 bp` | `r + 100 bp` | Pre-fade ratios held | Weighted contribution |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $2,221.86 | $698.02 | $698.02 | $2,694.59 | $1,878.39 | $2,037.82 | $599.90 |
| O2 | $1,975.12 | **$0.00** | $(215.41) | $2,388.56 | $1,674.43 | $1,926.42 | $276.52 |
| O3 | $379.61 | **$0.00** | $(2,003.24) | $443.27 | $333.21 | $123.47 | $129.07 |
| O4 | $737.48 | $336.44 | $336.44 | $868.85 | $641.51 | $834.16 | $88.50 |
| O5 | $165.22 | **$0.00** | $(0.08) | $180.26 | $154.34 | $109.28 | $16.52 |
| O6 | **$0.00** | — | $(5.53) | — | — | — | $0.00 |
| **Weighted** | **$1,110.50** | — | — | — | — | — | **$1,110.50** |

The no-net-borrowing results expose material financing dependence. O2, O3 and O5 fall below zero before the common-equity floor when corporate borrowing is removed.

The model preserves every Weigh-stage outcome and probability. Its late owner-cash margins remain within the Weigh-stage ranges, but generally toward their upper ends because the prescribed financing method permits corporate borrowing equal to `L × net investment`, while receivable-linked funding is separately netted against credit assets.

## Calculation framework

`Derived:` The required equity hurdle is:

`0.0510 + 0.0441 = 0.0951`.

`Judgment:` Terminal nominal growth is 3.00%. The Treasury’s November 12 nominal and real 10-year yields were 5.10% and 2.86%. Their derived inflation component is:

`(1.0510 / 1.0286) − 1 = 2.1777173%`.

The 3.00% terminal rate therefore contains approximately 2.18% market-implied inflation and 0.82% real growth. The real-yield source is Treasury’s [Daily Treasury Real Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_real_yield_curve), November 12 row, retrieved November 12, 2026, 18:40 CST.

For operating outcomes:

`Owner cash = normalized NI attributable to common + D&A − capex − core-WC investment − other identified reinvestment + net borrowing`.

`Net borrowing = L × (capex − D&A + core-WC investment + other identified reinvestment)`.

`Other identified reinvestment = change in net loan assets − change in asset-linked operating funding`.

`Equity value = PV(periods 1–10 owner cash) + PV(terminal value) + excess assets`.

`Terminal value at period 10 = period-11 owner cash / (r − g)`.

All discount factors were built by repeated `[decimal]` multiplication. The known-value check `100 + 25 − 10 = 115` passed. The calculations are reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261113T000654Z-3de4/workings/03-model-dcf.ps1).

### Opening operating balance sheet and financing

| Line | Amount | Classification |
|---|---:|---|
| Reported equity | 8,200 | Fact |
| Financial debt | 13,190 | Fact |
| Operating leases | 2,964 | Fact |
| Total reported debt | 16,154 | Derived |
| Collateralized securities | (4,164) | Asset-linked operating funding |
| Financial bills/deposit certificates | (3,119) | Asset-linked operating funding |
| Corporate debt | **8,871** | Derived |
| Less excess assets | (4,626) | Separately valued |
| Invested capital | **12,445** | Derived |
| Corporate leverage `L` | **71.281639%** | Derived |

Only instruments clearly identified as collateralized securities or bills/deposit certificates were reclassified as asset-linked operating funding. Bank borrowings, commercial notes and promissory notes remain corporate debt because the filing does not establish that every such instrument exists solely against a credit asset. This is a least-assumptive classification; a later legal-entity funding schedule could change `L`.

Opening invested capital reconciles as follows:

| Operating component | Amount |
|---|---:|
| Property, equipment, right-of-use assets, goodwill and intangibles | 6,113 |
| Net loans | 13,040 |
| Less asset-linked operating funding | (7,283) |
| Net credit capital | 5,757 |
| Other operating capital, balancing amount | 575 |
| **Invested capital** | **12,445** |

The asset-funded share starts at `7,283 / 13,040 = 55.851227%`. Funding cost associated with these instruments remains inside operating margin. Corporate interest is charged on opening corporate debt at 5.50%, a sustainable blended judgment between the 4.9% 2033 and 5.85% 2036 note coupons.

Sources: SEC, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm), balance sheet and Notes 4 and 10, pp. 3–4, 13–16 and 29–33; liquidity reconciliation pp. 60–64. Retrieved November 12, 2026, 18:32 CST.

### Valuation-date timing

The latest factual balance sheet is September 30, 2026. Cash generated or spent from October 1 through November 12 is already past at the valuation date and is not counted as a future receipt. Because it is unreported, the opening operating balance sheet assumes no net change over that interval. This is a limitation, not a factual assertion that the change was zero.

The November 4 IFC-led $735 million facility was signed, but no disbursement was disclosed. It is therefore evidence of financing access, not opening cash or debt.

Period 1 begins November 13, 2026 and ends November 12, 2027:

| ID | Nov. 13–Dec. 31, 2026 | Q1 2027 | Q2 2027 | Q3 2027 | Oct. 1–Nov. 12, 2027 | Period-1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 6,126 | 12,308 | 13,108 | 13,894 | 6,851 | **52,287** |
| O2 | 6,098 | 12,250 | 13,046 | 13,764 | 6,755 | **51,913** |
| O3 | 6,069 | 12,079 | 12,743 | 13,380 | 6,535 | **50,806** |
| O4 | 5,840 | 11,184 | 11,520 | 11,981 | 5,824 | **46,348** |
| O5 | 5,554 | 10,219 | 10,117 | 10,117 | 4,776 | **40,782** |

## Period-1 comparison

MELI supplied no numerical revenue, margin, capex or earnings guidance, so no guidance midpoint exists. The latest-quarter annualized values are Q3 revenue `$10,750m × 4 = $43,000m`, capex `$503m × 4 = $2,012m`, D&A `$306m × 4 = $1,224m`, operating margin 6.3% and effective tax rate 25.5%.

| Outcome | Metric | Company guidance | Latest-quarter annualized | Period-1 model | Management target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | None | 43,000 | 52,287 | None numerical |
| O1 | Operating margin | None | 6.30% | 6.80% | None numerical |
| O1 | Capex | None | 2,012 | 2,353 | Continued fulfillment investment, unquantified |
| O1 | D&A | None | 1,224 | 1,569 | None |
| O1 | Tax rate | None | 25.50% | 25.50% | None |
| O2 | Revenue | None | 43,000 | 51,913 | Bank licences remain pending |
| O2 | Operating margin | None | 6.30% | 6.70% | None numerical |
| O2 | Capex | None | 2,012 | 2,232 | None |
| O2 | D&A | None | 1,224 | 1,557 | None |
| O2 | Tax rate | None | 25.50% | 25.50% | None |
| O3 | Revenue | None | 43,000 | 50,806 | None numerical |
| O3 | Operating margin | None | 6.30% | 6.30% | None numerical |
| O3 | Capex | None | 2,012 | 2,439 | Continued capacity additions, unquantified |
| O3 | D&A | None | 1,224 | 1,524 | None |
| O3 | Tax rate | None | 25.50% | 25.50% | None |
| O4 | Revenue | None | 43,000 | 46,348 | None |
| O4 | Operating margin | None | 6.30% | 3.50% | None |
| O4 | Capex | None | 2,012 | 1,622 | None |
| O4 | D&A | None | 1,224 | 1,390 | None |
| O4 | Tax rate | None | 25.50% | 25.50% | None |
| O5 | Revenue | None | 43,000 | 40,782 | None |
| O5 | Operating margin | None | 6.30% | 4.50% | None |
| O5 | Capex | None | 2,012 | 1,550 | None |
| O5 | D&A | None | 1,224 | 1,224 | None |
| O5 | Tax rate | None | 25.50% | 25.50% | None |

The O1–O3 revenue forecasts are 21.60%, 20.73% and 18.15% above the annualized Q3 run rate. They are justified by explicit sequential-quarter builds and Q3’s reported 39% revenue growth, 33% FX-neutral GMV growth and continued buyer, frequency, advertising and fintech growth. These are outcome judgments, not extrapolated company guidance.

O1–O4 D&A is more than 10% above the latest run rate because fulfillment square meters increased almost 20% sequentially and the model places new logistics assets into service. O1–O3 capex exceeds the run rate by 16.95%, 10.93% and 21.22%. O4 and O5 capex is 19.38% and 22.96% below the run rate because those mechanisms curtail credit or defensive growth investment. O4 and O5 margins are 44.44% and 28.57% below the Q3 margin because their defining mechanisms are credit loss recognition and competitive erosion.

Source: MercadoLibre/SEC, [Q3 2026 Letter to Shareholders](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm), pp. 1–7 and 11–17; Q3 10-Q, statements pp. 1–6. Retrieved November 12, 2026, 18:32 CST.

# Outcome schedules

All schedule figures are `Derived` from the factual baseline and judgmental assumptions disclosed below. Interest income on the separately valued excess assets is excluded. SBC and cash-settled retention expense remain inside operating expense and are not added back.

## O1 — Ecosystem compounding

Revenue grows through commerce volume, advertising monetization, logistics density and fintech engagement. Operating margin expands from 6.8% to 15.0%; gross credit investment moderates from 16% to 11% of revenue. Period-10 owner cash reaches 7.65% of revenue.

### Income and geographic revenue

| P | End date | Brazil | Mexico | Argentina | Other | Revenue | Growth | Op. margin | Op. income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 28,782 | 11,957 | 9,126 | 2,422 | 52,287 | 35.73% | 6.80% | 3,556 | 488 | 3,068 | 782 | 2,285 |
| 2 | 2028-11-12 | 35,575 | 14,532 | 10,716 | 2,968 | 63,791 | 22.00% | 8.00% | 5,103 | 715 | 4,389 | 1,132 | 3,256 |
| 3 | 2029-11-12 | 42,788 | 17,180 | 12,228 | 3,540 | 75,736 | 18.72% | 9.50% | 7,195 | 952 | 6,243 | 1,623 | 4,620 |
| 4 | 2030-11-12 | 50,485 | 19,918 | 13,675 | 4,140 | 88,219 | 16.48% | 11.00% | 9,704 | 1,205 | 8,499 | 2,235 | 6,264 |
| 5 | 2031-11-12 | 58,417 | 22,640 | 14,984 | 4,748 | 100,789 | 14.25% | 12.00% | 12,095 | 1,475 | 10,620 | 2,825 | 7,795 |
| 6 | 2032-11-12 | 66,270 | 25,220 | 16,079 | 5,338 | 112,907 | 12.02% | 13.00% | 14,678 | 1,754 | 12,924 | 3,489 | 9,435 |
| 7 | 2033-11-12 | 74,355 | 27,783 | 17,056 | 5,935 | 125,129 | 10.82% | 14.00% | 17,518 | 2,057 | 15,461 | 4,174 | 11,286 |
| 8 | 2034-11-12 | 82,505 | 30,263 | 17,884 | 6,525 | 137,178 | 9.63% | 14.50% | 19,891 | 2,384 | 17,507 | 4,727 | 12,780 |
| 9 | 2035-11-12 | 89,693 | 32,284 | 18,352 | 7,027 | 147,357 | 7.42% | 15.00% | 22,104 | 2,737 | 19,367 | 5,229 | 14,138 |
| 10 | 2036-11-12 | 94,854 | 33,489 | 18,294 | 7,360 | 153,997 | 4.51% | 15.00% | 23,100 | 3,110 | 19,990 | 5,397 | 14,593 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | Core WC | Gross loan investment | Operating-funding change | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin | Loan close | Funding close | IC close | Debt close |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,569 | 2,353 | 1,307 | 8,366 | 4,672 | 3,693 | 5,785 | 4,124 | 624 | 1.19% | 21,406 | 11,955 | 18,230 | 12,995 |
| 2 | 1,914 | 2,743 | 1,276 | 8,931 | 4,988 | 3,943 | 6,048 | 4,311 | 1,519 | 2.38% | 30,337 | 16,943 | 24,278 | 17,306 |
| 3 | 2,196 | 3,029 | 1,288 | 9,846 | 5,499 | 4,347 | 6,467 | 4,610 | 2,763 | 3.65% | 40,182 | 22,442 | 30,745 | 21,916 |
| 4 | 2,470 | 3,352 | 1,323 | 10,586 | 5,913 | 4,674 | 6,879 | 4,904 | 4,288 | 4.86% | 50,769 | 28,355 | 37,624 | 26,819 |
| 5 | 2,721 | 3,628 | 1,310 | 11,087 | 6,192 | 4,895 | 7,112 | 5,070 | 5,752 | 5.71% | 61,855 | 34,547 | 44,736 | 31,889 |
| 6 | 2,936 | 3,839 | 1,355 | 12,420 | 6,937 | 5,483 | 7,741 | 5,518 | 7,211 | 6.39% | 74,275 | 41,484 | 52,478 | 37,407 |
| 7 | 3,253 | 4,129 | 1,376 | 13,764 | 7,687 | 6,077 | 8,329 | 5,937 | 8,894 | 7.11% | 88,039 | 49,171 | 60,807 | 43,344 |
| 8 | 3,429 | 4,390 | 1,372 | 15,090 | 8,428 | 6,662 | 8,994 | 6,411 | 10,197 | 7.43% | 103,129 | 57,599 | 69,801 | 49,755 |
| 9 | 3,684 | 4,568 | 1,474 | 16,209 | 9,053 | 7,156 | 9,514 | 6,782 | 11,406 | 7.74% | 119,338 | 66,652 | 79,315 | 56,537 |
| 10 | 3,850 | 4,620 | 1,540 | 16,940 | 9,461 | 7,479 | 9,789 | 6,977 | 11,782 | 7.65% | 136,278 | 76,113 | 89,103 | 63,514 |

`Derived valuation:` explicit-period PV `$34,179.7m` + terminal-value PV `$73,835.8m` + excess assets `$4,626.0m` = equity value `$112,641.4m`, or **$2,221.86/share**. The undiscounted period-10 terminal value is `$183,149.0m`. With net borrowing set to zero, value is **$698.02/share**.

## O2 — Financial franchise

Bank licences become operational, and deposits, cards and credit become the principal economic engine. Credit investment remains near the current TTM ratio, and regulated or asset-linked funding rises only modestly from 55.85% to 60%, below Nu’s disclosed deposit-to-credit ratio. Period-10 owner cash is 6.25% of revenue.

### Income and geographic revenue

| P | End date | Brazil | Mexico | Argentina | Other | Revenue | Growth | Op. margin | Op. income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 28,291 | 12,034 | 9,188 | 2,399 | 51,913 | 34.76% | 6.70% | 3,478 | 488 | 2,990 | 763 | 2,228 |
| 2 | 2028-11-12 | 35,014 | 15,019 | 11,084 | 2,969 | 64,086 | 23.45% | 8.00% | 5,127 | 717 | 4,410 | 1,138 | 3,272 |
| 3 | 2029-11-12 | 42,523 | 18,396 | 13,116 | 3,606 | 77,641 | 21.15% | 9.50% | 7,376 | 964 | 6,412 | 1,667 | 4,745 |
| 4 | 2030-11-12 | 50,612 | 22,086 | 15,204 | 4,292 | 92,195 | 18.75% | 11.00% | 10,141 | 1,244 | 8,897 | 2,340 | 6,557 |
| 5 | 2031-11-12 | 59,022 | 25,984 | 17,260 | 5,005 | 107,271 | 16.35% | 12.00% | 12,873 | 1,609 | 11,263 | 2,996 | 8,267 |
| 6 | 2032-11-12 | 67,349 | 29,917 | 19,163 | 5,712 | 122,140 | 13.86% | 13.00% | 15,878 | 2,017 | 13,861 | 3,742 | 10,119 |
| 7 | 2033-11-12 | 75,172 | 33,698 | 20,800 | 6,375 | 136,046 | 11.38% | 13.50% | 18,366 | 2,467 | 15,899 | 4,293 | 11,606 |
| 8 | 2034-11-12 | 82,426 | 37,294 | 22,171 | 6,990 | 148,881 | 9.43% | 14.00% | 20,843 | 2,958 | 17,885 | 4,829 | 13,056 |
| 9 | 2035-11-12 | 88,351 | 40,353 | 23,089 | 7,493 | 159,286 | 6.99% | 14.50% | 23,096 | 3,489 | 19,607 | 5,294 | 14,313 |
| 10 | 2036-11-12 | 92,541 | 42,675 | 23,483 | 7,848 | 166,547 | 4.56% | 14.50% | 24,149 | 4,051 | 20,098 | 5,427 | 14,672 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | Core WC | Gross loan investment | Operating-funding change | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin | Loan close | Funding close | IC close | Debt close |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,557 | 2,232 | 1,038 | 9,344 | 5,219 | 4,125 | 5,839 | 4,162 | 551 | 1.06% | 22,384 | 12,502 | 18,284 | 13,033 |
| 2 | 1,923 | 2,628 | 961 | 12,176 | 7,543 | 4,633 | 6,299 | 4,490 | 1,463 | 2.28% | 34,561 | 20,045 | 24,583 | 17,523 |
| 3 | 2,252 | 2,950 | 932 | 15,528 | 10,008 | 5,520 | 7,151 | 5,097 | 2,691 | 3.47% | 50,089 | 30,053 | 31,733 | 22,620 |
| 4 | 2,581 | 3,227 | 922 | 19,361 | 11,617 | 7,744 | 9,312 | 6,638 | 3,883 | 4.21% | 69,450 | 41,670 | 41,045 | 29,258 |
| 5 | 2,896 | 3,433 | 858 | 22,527 | 13,516 | 9,011 | 10,405 | 7,417 | 5,279 | 4.92% | 91,977 | 55,186 | 51,450 | 36,675 |
| 6 | 3,176 | 3,664 | 733 | 25,649 | 15,390 | 10,260 | 11,481 | 8,184 | 6,821 | 5.58% | 117,626 | 70,576 | 62,932 | 44,859 |
| 7 | 3,401 | 3,809 | 680 | 28,570 | 17,142 | 11,428 | 12,516 | 8,922 | 8,012 | 5.89% | 146,196 | 87,717 | 75,448 | 53,780 |
| 8 | 3,722 | 4,020 | 744 | 31,265 | 18,759 | 12,506 | 13,548 | 9,657 | 9,166 | 6.16% | 177,461 | 106,477 | 88,996 | 63,438 |
| 9 | 3,982 | 4,141 | 796 | 33,450 | 20,070 | 13,380 | 14,336 | 10,219 | 10,196 | 6.40% | 210,911 | 126,547 | 103,332 | 73,657 |
| 10 | 4,164 | 4,164 | 833 | 34,975 | 20,985 | 13,990 | 14,823 | 10,566 | 10,415 | 6.25% | 245,886 | 147,531 | 118,154 | 84,222 |

`Derived valuation:` explicit-period PV `$31,153.0m` + terminal-value PV `$64,353.3m` + excess assets `$4,626.0m` = equity value `$100,132.3m`, or **$1,975.12/share**. The undiscounted terminal value is `$159,627.9m`. With no net borrowing, unfloored value is $(215.41)/share and reported value is **$0**.

## O3 — Reinvestment equilibrium

MELI retains leadership, but gross credit investment stays around 21% of revenue while capex and core working capital remain elevated. Operating margin improves gradually, but owner cash reaches only 1.42% of revenue in period 10 and depends on continued corporate borrowing.

### Income and geographic revenue

| P | End date | Brazil | Mexico | Argentina | Other | Revenue | Growth | Op. margin | Op. income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 27,801 | 11,639 | 9,027 | 2,339 | 50,806 | 31.89% | 6.30% | 3,201 | 488 | 2,713 | 692 | 2,021 |
| 2 | 2028-11-12 | 33,341 | 13,839 | 10,548 | 2,781 | 60,508 | 19.10% | 6.80% | 4,115 | 769 | 3,345 | 863 | 2,482 |
| 3 | 2029-11-12 | 39,262 | 16,155 | 12,097 | 3,246 | 70,761 | 16.94% | 7.30% | 5,166 | 1,101 | 4,065 | 1,057 | 3,008 |
| 4 | 2030-11-12 | 45,387 | 18,509 | 13,613 | 3,719 | 81,229 | 14.79% | 7.80% | 6,336 | 1,472 | 4,864 | 1,279 | 3,585 |
| 5 | 2031-11-12 | 51,487 | 20,808 | 15,026 | 4,181 | 91,503 | 12.65% | 8.20% | 7,503 | 1,885 | 5,618 | 1,495 | 4,124 |
| 6 | 2032-11-12 | 57,769 | 23,135 | 16,399 | 4,649 | 101,952 | 11.42% | 8.60% | 8,768 | 2,343 | 6,425 | 1,735 | 4,690 |
| 7 | 2033-11-12 | 63,808 | 25,317 | 17,612 | 5,088 | 111,825 | 9.68% | 9.00% | 10,064 | 2,841 | 7,223 | 1,950 | 5,273 |
| 8 | 2034-11-12 | 69,366 | 27,266 | 18,610 | 5,479 | 120,721 | 7.96% | 9.40% | 11,348 | 3,375 | 7,973 | 2,153 | 5,820 |
| 9 | 2035-11-12 | 73,854 | 28,754 | 19,248 | 5,778 | 127,634 | 5.73% | 9.70% | 12,380 | 3,942 | 8,439 | 2,279 | 6,160 |
| 10 | 2036-11-12 | 77,131 | 29,738 | 19,518 | 5,976 | 132,363 | 3.71% | 10.00% | 13,236 | 4,536 | 8,701 | 2,349 | 6,352 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | Core WC | Gross loan investment | Operating-funding change | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin | Loan close | Funding close | IC close | Debt close |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,524 | 2,439 | 1,778 | 10,161 | 5,675 | 4,486 | 7,179 | 5,117 | (41) | (0.08%) | 23,201 | 12,958 | 19,624 | 13,988 |
| 2 | 1,876 | 2,904 | 1,815 | 12,707 | 7,097 | 5,610 | 8,454 | 6,026 | 54 | 0.09% | 35,908 | 20,055 | 28,078 | 20,014 |
| 3 | 2,194 | 3,326 | 1,769 | 14,860 | 8,299 | 6,560 | 9,462 | 6,744 | 291 | 0.41% | 50,768 | 28,354 | 37,539 | 26,759 |
| 4 | 2,518 | 3,737 | 1,787 | 17,058 | 9,527 | 7,531 | 10,536 | 7,511 | 559 | 0.69% | 67,826 | 37,882 | 48,076 | 34,269 |
| 5 | 2,745 | 4,118 | 1,830 | 19,216 | 10,732 | 8,483 | 11,686 | 8,330 | 768 | 0.84% | 87,041 | 48,614 | 59,762 | 42,599 |
| 6 | 3,059 | 4,486 | 1,835 | 21,410 | 11,958 | 9,452 | 12,715 | 9,063 | 1,039 | 1.02% | 108,451 | 60,571 | 72,476 | 51,662 |
| 7 | 3,355 | 4,808 | 1,789 | 23,483 | 13,116 | 10,368 | 13,610 | 9,702 | 1,364 | 1.22% | 131,934 | 73,687 | 86,087 | 61,364 |
| 8 | 3,622 | 5,070 | 1,811 | 25,351 | 14,159 | 11,192 | 14,452 | 10,302 | 1,670 | 1.38% | 157,286 | 87,846 | 100,539 | 71,666 |
| 9 | 3,829 | 5,233 | 1,915 | 26,803 | 14,970 | 11,833 | 15,152 | 10,800 | 1,809 | 1.42% | 184,089 | 102,816 | 115,690 | 82,466 |
| 10 | 3,971 | 5,295 | 1,985 | 27,796 | 15,525 | 12,272 | 15,581 | 11,106 | 1,877 | 1.42% | 211,885 | 118,341 | 131,271 | 93,572 |

`Derived valuation:` explicit-period PV `$4,793.0m` + terminal-value PV `$9,825.9m` + excess assets `$4,626.0m` = equity value `$19,244.9m`, or **$379.61/share**. The undiscounted terminal value is `$24,373.0m`. With no net borrowing, unfloored value is $(2,003.24)/share and reported value is **$0**.

## O4 — Credit retrenchment

Credit assets contract for three periods and associated operating funding is repaid. Commerce, payments and advertising remain viable; lending resumes on a smaller base. The funding share falls to 25%, and period-10 owner cash settles at 3.77% of revenue.

### Income and geographic revenue

| P | End date | Brazil | Mexico | Argentina | Other | Revenue | Growth | Op. margin | Op. income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 25,387 | 10,615 | 8,213 | 2,133 | 46,348 | 20.31% | 3.50% | 1,622 | 488 | 1,134 | 289 | 845 |
| 2 | 2028-11-12 | 26,410 | 10,936 | 8,295 | 2,198 | 47,839 | 3.22% | 2.50% | 1,196 | 453 | 743 | 189 | 553 |
| 3 | 2029-11-12 | 28,146 | 11,544 | 8,588 | 2,320 | 50,598 | 5.77% | 4.00% | 2,024 | 438 | 1,586 | 412 | 1,173 |
| 4 | 2030-11-12 | 30,719 | 12,481 | 9,110 | 2,508 | 54,819 | 8.34% | 5.50% | 3,015 | 424 | 2,591 | 681 | 1,909 |
| 5 | 2031-11-12 | 34,153 | 13,750 | 9,850 | 2,763 | 60,516 | 10.39% | 6.30% | 3,812 | 441 | 3,372 | 897 | 2,475 |
| 6 | 2032-11-12 | 37,971 | 15,147 | 10,650 | 3,044 | 66,811 | 10.40% | 7.00% | 4,677 | 463 | 4,213 | 1,138 | 3,076 |
| 7 | 2033-11-12 | 41,747 | 16,498 | 11,384 | 3,315 | 72,945 | 9.18% | 7.30% | 5,325 | 508 | 4,817 | 1,301 | 3,516 |
| 8 | 2034-11-12 | 45,340 | 17,751 | 12,017 | 3,567 | 78,674 | 7.85% | 7.50% | 5,901 | 581 | 5,320 | 1,436 | 3,883 |
| 9 | 2035-11-12 | 48,178 | 18,682 | 12,404 | 3,754 | 83,018 | 5.52% | 7.70% | 6,392 | 686 | 5,707 | 1,541 | 4,166 |
| 10 | 2036-11-12 | 50,217 | 19,284 | 12,553 | 3,875 | 85,929 | 3.51% | 7.80% | 6,702 | 824 | 5,878 | 1,587 | 4,291 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | Core WC | Gross loan investment | Operating-funding change | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin | Loan close | Funding close | IC close | Debt close |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,390 | 1,622 | 927 | (4,635) | (2,589) | (2,046) | (888) | (633) | 1,100 | 2.37% | 8,405 | 4,694 | 11,557 | 8,238 |
| 2 | 1,435 | 1,531 | 718 | (3,827) | (2,634) | (1,193) | (380) | (271) | 662 | 1.38% | 4,578 | 2,060 | 11,178 | 7,968 |
| 3 | 1,518 | 1,518 | 506 | (2,024) | (1,166) | (858) | (352) | (251) | 1,274 | 2.52% | 2,554 | 894 | 10,826 | 7,717 |
| 4 | 1,645 | 1,535 | 274 | — | (255) | 255 | 420 | 299 | 1,789 | 3.26% | 2,554 | 639 | 11,246 | 8,016 |
| 5 | 1,815 | 1,634 | 303 | 605 | 151 | 454 | 575 | 410 | 2,310 | 3.82% | 3,159 | 790 | 11,821 | 8,426 |
| 6 | 2,004 | 1,804 | 334 | 1,336 | 334 | 1,002 | 1,136 | 810 | 2,750 | 4.12% | 4,496 | 1,124 | 12,957 | 9,236 |
| 7 | 2,188 | 2,042 | 365 | 2,188 | 547 | 1,641 | 1,860 | 1,326 | 2,982 | 4.09% | 6,684 | 1,671 | 14,817 | 10,562 |
| 8 | 2,360 | 2,282 | 393 | 3,147 | 787 | 2,360 | 2,675 | 1,907 | 3,115 | 3.96% | 9,831 | 2,458 | 17,492 | 12,468 |
| 9 | 2,491 | 2,491 | 415 | 4,151 | 1,038 | 3,113 | 3,528 | 2,515 | 3,153 | 3.80% | 13,982 | 3,495 | 21,020 | 14,983 |
| 10 | 2,578 | 2,578 | 430 | 4,296 | 1,074 | 3,222 | 3,652 | 2,603 | 3,242 | 3.77% | 18,278 | 4,570 | 24,672 | 17,587 |

In period 4, the loan book is flat but operating funding declines to the 25% target. The `$255m` repayment is therefore owner-funded reinvestment, not a cash release.

`Derived valuation:` explicit-period PV `$12,615.6m` + terminal-value PV `$20,146.4m` + excess assets `$4,626.0m` = equity value `$37,388.0m`, or **$737.48/share**. The undiscounted terminal value is `$49,972.9m`. With no net borrowing, value is **$336.44/share**.

## O5 — Ecosystem erosion

Revenue contracts in periods 2–3, operating margin bottoms at 2%, and asset-linked funding is deliberately reduced from 55.85% to 40%. The required repayment turns owner cash negative in periods 3–4 even though the gross loan book is approximately flat.

### Income and geographic revenue

| P | End date | Brazil | Mexico | Argentina | Other | Revenue | Growth | Op. margin | Op. income | Interest | Pretax | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 22,261 | 9,348 | 7,295 | 1,878 | 40,782 | 5.86% | 4.50% | 1,835 | 488 | 1,347 | 344 | 1,004 |
| 2 | 2028-11-12 | 21,816 | 9,114 | 7,039 | 1,831 | 39,801 | (2.41%) | 3.00% | 1,194 | 517 | 677 | 173 | 505 |
| 3 | 2029-11-12 | 21,816 | 9,068 | 6,934 | 1,822 | 39,641 | (0.40%) | 2.00% | 793 | 564 | 229 | 60 | 169 |
| 4 | 2030-11-12 | 22,144 | 9,159 | 6,934 | 1,841 | 40,078 | 1.10% | 2.00% | 802 | 606 | 196 | 52 | 144 |
| 5 | 2031-11-12 | 22,700 | 9,343 | 7,003 | 1,878 | 40,924 | 2.11% | 2.50% | 1,023 | 654 | 369 | 98 | 271 |
| 6 | 2032-11-12 | 23,270 | 9,531 | 7,073 | 1,915 | 41,789 | 2.11% | 3.00% | 1,254 | 681 | 572 | 155 | 418 |
| 7 | 2033-11-12 | 23,854 | 9,722 | 7,144 | 1,954 | 42,674 | 2.12% | 3.20% | 1,366 | 711 | 654 | 177 | 478 |
| 8 | 2034-11-12 | 24,453 | 9,917 | 7,216 | 1,993 | 43,579 | 2.12% | 3.50% | 1,525 | 744 | 782 | 211 | 571 |
| 9 | 2035-11-12 | 24,944 | 10,067 | 7,252 | 2,023 | 44,285 | 1.62% | 3.70% | 1,639 | 779 | 860 | 232 | 628 |
| 10 | 2036-11-12 | 25,319 | 10,167 | 7,252 | 2,043 | 44,781 | 1.12% | 3.80% | 1,702 | 814 | 887 | 240 | 648 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | Core WC | Gross loan investment | Operating-funding change | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin | Loan close | Funding close | IC close | Debt close |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,223 | 1,550 | 408 | — | — | — | 734 | 523 | 793 | 1.94% | 13,040 | 7,283 | 13,179 | 9,394 |
| 2 | 1,194 | 1,433 | 199 | — | (763) | 763 | 1,201 | 856 | 160 | 0.40% | 13,040 | 6,520 | 14,380 | 10,250 |
| 3 | 1,189 | 1,387 | — | 396 | (474) | 870 | 1,068 | 761 | (137) | (0.35%) | 13,436 | 6,046 | 15,448 | 11,012 |
| 4 | 1,202 | 1,403 | — | 601 | (431) | 1,033 | 1,233 | 879 | (210) | (0.52%) | 14,038 | 5,615 | 16,681 | 11,891 |
| 5 | 1,228 | 1,432 | — | 818 | 327 | 491 | 696 | 496 | 71 | 0.17% | 14,856 | 5,942 | 17,377 | 12,386 |
| 6 | 1,254 | 1,463 | — | 919 | 368 | 552 | 761 | 542 | 199 | 0.48% | 15,775 | 6,310 | 18,137 | 12,929 |
| 7 | 1,280 | 1,494 | — | 1,024 | 410 | 615 | 828 | 590 | 240 | 0.56% | 16,800 | 6,720 | 18,965 | 13,519 |
| 8 | 1,307 | 1,525 | — | 1,133 | 453 | 680 | 898 | 640 | 313 | 0.72% | 17,933 | 7,173 | 19,863 | 14,159 |
| 9 | 1,329 | 1,550 | — | 1,151 | 461 | 691 | 912 | 650 | 366 | 0.83% | 19,084 | 7,634 | 20,775 | 14,809 |
| 10 | 1,343 | 1,567 | — | 1,164 | 466 | 699 | 922 | 658 | 383 | 0.85% | 20,248 | 8,099 | 21,698 | 15,466 |

`Derived valuation:` explicit-period PV `$1,361.8m` + terminal-value PV `$2,388.2m` + excess assets `$4,626.0m` = equity value `$8,376.1m`, or **$165.22/share**. The undiscounted terminal value is `$5,924.0m`. With no net borrowing, unfloored value is $(0.08)/share and reported value is **$0**.

## O6 — Funding rupture

O6 is valued on a restructuring mechanism rather than a going-concern statement forecast. The representative event occurs at the end of period 2, with no pre-event common distributions.

| Recovery component | Basis | Recovery |
|---|---:|---:|
| Available assets | 8,126 × 75% | 6,094.5 |
| Net credit capital | 5,757 × 40% | 2,302.8 |
| Fixed and other operating capital | 6,688 × 20% | 1,337.6 |
| Corporate debt | 100% repayment | (8,871.0) |
| Priority, legal and administration claims | Judgment | (1,200.0) |
| **Residual at event** |  | **(336.1)** |
| **PV at 9.51% for two years** |  | **(280.3)** |
| Unfloored per share |  | **$(5.53)** |
| Reported common value | Equity floor | **$0.00** |

Restricted customer assets and their corresponding claims are excluded rather than counted as recoverable equity assets. The `$1.2 billion` priority and administration judgment includes the filing’s up-to-`$768m` reasonably possible unaccrued proceedings plus a wind-down allowance. With that entire line removed, the discounted upper-bound recovery would be approximately `$14.21/share`; the central path remains zero because the outcome itself requires a severe simultaneous credit and refinancing failure.

# Assumption register

## Common assumptions

| Assumption | Value and period | Applies to | Evidence and uncertainty |
|---|---|---|---|
| Geographic TTM revenue | Brazil `15,201 + 16,305 − 10,564 = 20,942`; Mexico `6,475 + 6,742 − 4,379 = 8,838`; Argentina `5,962 + 5,355 − 4,350 = 6,967`; Other `1,255 + 1,362 − 841 = 1,776` | O1–O5 | Derived from 2025 10-K and Q3 2026 10-Q segment tables. |
| Revenue formula | Prior segment revenue × `(1 + volume growth + country delta)` × `(1 + monetization)` | O1–O5 | Judgmental decomposition; MELI does not publish forecast volume and take-rate schedules. |
| Tax | 25.5% in P1, fading to 27% by P6 | O1–O5 | Q3 effective rate plus expiry of Argentina’s time-boxed knowledge-economy benefits after 2029. |
| Corporate interest | 5.50% of opening corporate debt | O1–O5 | Judgment between 4.9% 2033 and 5.85% 2036 note coupons; local rates and future refinancing could differ. |
| Net borrowing | 71.281639% of net investment | O1–O5 | Required `L` formula. It assumes lenders continue providing the present corporate financing share. |
| Asset-linked funding | Target share of the closing net loan book | O1–O5 | Current 55.85% is derived from collateralized securities and bills/certificates. Outcome changes are judgments tied to the mechanism. |
| Terminal growth | 3.00% | O1–O5 | 2.18% market-implied inflation plus 0.82% real growth judgment. |
| Excess assets | 4,626 added once | O1–O5 | 8,126 available assets less 3,500 minimum operating balance. Income on this amount is excluded. |
| Shares | 50.696914 million, constant | All | Cover shares plus Q3 incremental dilution; no buyback accretion. |
| Acquisitions/dividends | No separate forecast line | O1–O5 | Required policy; any operating consequence is captured in margins and reinvestment. |
| Shortfalls | Discounted at `r`; no share-count change | O1–O5 | O3 period-1 shortfall is included as a negative owner cash flow. |
| One-offs | No future `$19m` equity impairment or derived `$3m` digital-asset loss | O1–O5 | TTM items are not repeated. Loan-sale gains remain embedded because facilities are revolving rather than demonstrated one-time disposals. |

## Revenue-driver paths

Arrays run from P1 through P10. P1 volume and monetization determine geographic mix; consolidated P1 revenue comes from the quarterly timing build.

| ID | Sequential quarter growth used for P1 | Group volume path | Monetization path | Country volume deltas: BR / MX / AR / Other |
|---|---|---|---|---|
| O1 | `7, 7, 6.5, 6, 5.5%` | `26, 18, 15, 13, 11, 9, 8, 7, 5, 2.5%` | `5, 3, 2.8, 2.6, 2.4, 2.2, 2, 1.8, 1.6, 1.2%` | `+2 / 0 / −4 / +1 ppt` |
| O2 | `6.5, 7, 6.5, 5.5, 5%` | `25, 18, 16, 14, 12, 10, 8, 6.5, 4.5, 2.5%` | `5.5, 4, 3.8, 3.5, 3.2, 2.8, 2.4, 2, 1.6, 1.2%` | `+1 / +2 / −2 / +1 ppt` |
| O3 | `6, 6, 5.5, 5, 4.5%` | `24, 16, 14, 12, 10, 9, 7.5, 6, 4, 2.3%` | `4, 2.5, 2.4, 2.3, 2.2, 2, 1.8, 1.6, 1.4, 1.1%` | `+1 / 0 / −2 / 0 ppt` |
| O4 | `2, 2, 3, 4, 4%` | `8, 2, 4, 6, 8, 8, 7, 6, 4, 2.2%` | `3, 1, 1.5, 2, 2, 2, 1.8, 1.5, 1.2, 1%` | `+1 / 0 / −2 / 0 ppt` |
| O5 | `−3, −2, −1, 0, 1%` | `0, −2, 0, 1, 2, 2, 2, 2, 1.5, 1%` | `0, 0, 0, .5, .5, .5, .5, .5, .5, .5%` | `0 / −0.5 / −1.5 / −0.5 ppt` |

## Operating and reinvestment paths

| ID | Operating margin | D&A/revenue | Capex/revenue | Core-WC investment/revenue |
|---|---|---|---|---|
| O1 | `6.8, 8, 9.5, 11, 12, 13, 14, 14.5, 15, 15%` | `3, 3, 2.9, 2.8, 2.7, 2.6, 2.6, 2.5, 2.5, 2.5%` | `4.5, 4.3, 4, 3.8, 3.6, 3.4, 3.3, 3.2, 3.1, 3%` | `2.5, 2, 1.7, 1.5, 1.3, 1.2, 1.1, 1, 1, 1%` |
| O2 | `6.7, 8, 9.5, 11, 12, 13, 13.5, 14, 14.5, 14.5%` | `3, 3, 2.9, 2.8, 2.7, 2.6, 2.5, 2.5, 2.5, 2.5%` | `4.3, 4.1, 3.8, 3.5, 3.2, 3, 2.8, 2.7, 2.6, 2.5%` | `2, 1.5, 1.2, 1, .8, .6, .5, .5, .5, .5%` |
| O3 | `6.3, 6.8, 7.3, 7.8, 8.2, 8.6, 9, 9.4, 9.7, 10%` | `3, 3.1, 3.1, 3.1, 3, 3, 3, 3, 3, 3%` | `4.8, 4.8, 4.7, 4.6, 4.5, 4.4, 4.3, 4.2, 4.1, 4%` | `3.5, 3, 2.5, 2.2, 2, 1.8, 1.6, 1.5, 1.5, 1.5%` |
| O4 | `3.5, 2.5, 4, 5.5, 6.3, 7, 7.3, 7.5, 7.7, 7.8%` | `3%` throughout | `3.5, 3.2, 3, 2.8, 2.7, 2.7, 2.8, 2.9, 3, 3%` | `2, 1.5, 1, .5, .5, .5, .5, .5, .5, .5%` |
| O5 | `4.5, 3, 2, 2, 2.5, 3, 3.2, 3.5, 3.7, 3.8%` | `3%` throughout | `3.8, 3.6, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5%` | `1, .5, 0, 0, 0, 0, 0, 0, 0, 0%` |

| ID | Gross loan investment/revenue | Target asset-funded share | Evidence and uncertainty |
|---|---|---|---|
| O1 | `16, 14, 13, 12, 11, 11, 11, 11, 11, 11%` | 55.851227% throughout | Credit investment moderates materially from the 21.51% TTM ratio as cohorts mature. |
| O2 | `18, 19, 20, 21, 21, 21, 21, 21, 21, 21%` | `55.85, 58, then 60%` | Maintains current credit intensity; bank permissions permit a modestly higher funded share. Licence approval and legal use of deposits remain uncertain. |
| O3 | `20, then 21%` | 55.851227% throughout | Closely matches TTM loan investment, preserving the reinvestment mechanism. |
| O4 | `−10, −8, −4, 0, 1, 2, 3, 4, 5, 5%` | `55.85, 45, 35, then 25%` | Loan runoff and lender retrenchment are defining conditions; exact funding withdrawal is a judgment. |
| O5 | `0, 0, 1, 1.5, 2, 2.2, 2.4, 2.6, 2.6, 2.6%` | `55.85, 50, 45, then 40%` | Defensive credit growth and funding contraction; no company target supports the precise percentages. |

# Terminal economics

P10 growth is within two percentage points of terminal growth in every operating outcome: O1 4.51%, O2 4.56%, O3 3.71%, O4 3.51% and O5 1.12%.

The terminal period is the twelve months ending November 12, 2037.

| ID | Revenue | Op. margin | NI common | D&A | Capex | Core WC | Gross loan investment | Other reinvestment | Net investment | Net borrowing | Owner cash | OCF margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 158,617 | 15.00% | 14,819 | 3,965 | 4,759 | 1,586 | 17,448 | 7,703 | 10,082 | 7,187 | 11,923 | 7.52% |
| O2 | 171,543 | 14.50% | 14,776 | 4,289 | 4,289 | 858 | 36,024 | 14,410 | 15,267 | 10,883 | 10,392 | 6.06% |
| O3 | 136,334 | 10.00% | 6,196 | 4,090 | 5,453 | 2,045 | 28,630 | 12,640 | 16,048 | 11,439 | 1,587 | 1.16% |
| O4 | 88,507 | 7.80% | 4,334 | 2,655 | 2,655 | 443 | 4,425 | 3,319 | 3,762 | 2,681 | 3,253 | 3.68% |
| O5 | 46,125 | 3.80% | 659 | 1,384 | 1,614 | — | 1,199 | 720 | 950 | 677 | 386 | 0.84% |

| ID | Terminal reinvestment rate | `g / reinvestment rate` | Balance-sheet ROIC | `r` comparison |
|---|---:|---:|---:|---|
| O1 | 58.05% | 5.17% | 18.45% | Incremental return below 9.51% |
| O2 | 84.08% | 3.57% | 14.44% | Incremental return below 9.51% |
| O3 | 161.25% | 1.86% | 7.14% | Both measures below 9.51% |
| O4 | 74.64% | 4.02% | 18.98% | Incremental return below 9.51% |
| O5 | 74.26% | 4.04% | 5.77% | Both measures below 9.51% |

No terminal cash-flow RONIC exceeds `r`; therefore the terminal values do not require perpetual excess returns on new capital. O1, O2 and O4 retain higher balance-sheet ROIC because established assets and operating liabilities were created before the terminal year. Their persistence is conditional on the Research-stage moats that define those outcomes:

- O1: integrated commerce–fintech network effects, installed logistics distribution and proprietary cross-vertical data.
- O2: the same network and data advantages plus issued regulatory permissions and installed compliance infrastructure.
- O4: the residual commerce network and installed logistics system after credit contraction.

These are outcome-dependent barriers, not unconditional structural assumptions. If they erode, the appropriate mechanism is O5. Argentina’s time-boxed tax benefits are ended inside the forecast and provide no terminal moat.

The five-year historical owner-cash record was negative in every year, including `(8.36%)` of revenue for the TTM. Reported ROE was 51.5% in 2024 and 36.0% in 2025, but it is not comparable with the terminal return on new capital because MELI uses payment liabilities, securitizations and substantial financial leverage. Segment invested capital is not disclosed.

The pre-fade sensitivity holds each outcome’s P5 volume, monetization, margin, capex, D&A, working-capital, credit-investment and funding ratios through P10, then applies 3% terminal growth. Its values appear in the opening valuation table.

# Evidence and model-specific judgments

- `Fact:` TTM revenue was `$38.523b`; operating margin has ranged from 6.24% to 14.61% over 2021–2025, and Q3 2026 margin was 6.3%. Capex/revenue ranged from 3.37% to 8.91% and D&A/revenue from 2.83% to 3.82%. These histories anchor the margin and fixed-investment paths. SEC, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm), statements pp. 77–83 and Notes 2, 7 and 13 pp. 85–109; Q3 10-Q pp. 1–6. Retrieved November 12, 2026, 18:32 CST.

- `Fact:` Q3 FX-neutral GMV grew 33%; reported revenue grew 39%; ads grew 58% in U.S. dollars; fulfillment capacity increased nearly 20% sequentially. Mature Brazilian card cohorts were reported NIMAL-positive, while recent cohorts began with losses. These facts support—but do not prove—the O1 path. MercadoLibre/SEC, [Q3 Letter](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm), pp. 1–7 and 11–17. Retrieved November 12, 2026, 18:32 CST.

- `Fact:` Mexican and Argentine banking applications remained pending in the latest filings. O2 therefore conditions its economics on future approval and actual legal use of deposits or equivalent operating funding. Nu reported `$47.5b` of deposits against `$41.6b` of card and loan balances, demonstrating feasibility at a regional competitor but not establishing MELI’s eventual funding terms. SEC, 2025 10-K, Mexico and Argentina regulation sections pp. 13–14; Nu/SEC, [Q3 2026 Form 6-K](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005273/nupr3q26_6k.htm), business highlights and operating metrics pp. 1–4. Retrieved November 12, 2026, 18:32 CST.

- `Fact:` TTM gross loan investment was `$8.285b`, 21.51% of revenue, while gross loans reached approximately `$17.9b`; nine-month NIMAL fell to 19.7%, allowance reached 27.1% of gross loans and unused card commitments reached `$14.892b`. These facts anchor O2/O3 credit investment and the O4 runoff. Q3 10-Q, Note 4 pp. 13–16 and adjusted-free-cash-flow reconciliation pp. 63–64. Retrieved November 12, 2026, 18:32 CST.

- `Fact:` Amazon, Shopee, TikTok and Nu are investing in logistics, seller pricing, social discovery and financial services. These primary competitor disclosures support O5’s mechanism but do not establish current MELI share loss: Amazon, [Brazil logistics announcement](https://www.aboutamazon.com.br/noticias/noticias-da-empresa/300-centros-logisticos-e-a-opcao-de-entrega-mais-rapida-do-brasil), April 30, 2026, site-count and delivery sections; Amazon Mexico, [seller-fee announcement](https://www.aboutamazon.mx/noticias/noticias-da-compania/amazon-mexico-anuncia-reduccion-historica-de-comisiones-para-vender-impulsando-el-crecimiento-de-pymes-mexicanas), February 17, 2026, fee schedule; TikTok, [Brazil first-year announcement](https://newsroom.tiktok.com/tiktok-shop-cresce-102-vezes-em-seu-primeiro-ano-no-brasil?lang=pt-BR), June 4, 2026, opening metrics; Sea/SEC, [Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1703399/000119312526455420/d17880dex991.htm), pp. 1, 5–6 and 18. Retrieved November 12, 2026, 18:32 CST.

- `Judgment:` No vertical Commerce/Fintech segment schedule can be sourced because reportable segments are geographic. O2’s financial dominance is represented through sustained credit investment, funding share and margin rather than an invented vertical revenue split.

# Limitations and unresolved matters

- The filing does not identify the exact legal use of every bank loan, commercial note or promissory note. If more of those instruments are solely receivable-backed, corporate debt and `L` are overstated; if bills or certificates fund broader operations, asset-linked funding is overstated.
- No complete credit-vintage cash returns, regulatory-capital consumption or lifetime loss curves are disclosed. Gross credit-investment paths are consequently outcome judgments anchored to the TTM ratio.
- The October 1–November 12 balance-sheet movement is unknown. The model avoids counting it as future cash but necessarily begins from September 30 balances.
- The `$4.626b` excess-asset amount is gross. The filing does not establish how much can be distributed from non-U.S. regulated subsidiaries without tax, exchange-control or capital friction.
- Reportable segments are geographic, while most economic drivers are Commerce and Fintech. Country revenue is modeled directly, but country operating profit and capital cannot be forecast independently from published data.
- Terminal value constitutes approximately 66% of O1 and O2 equity value, 51% of O3, 54% of O4 and 29% of O5. Rate and fade sensitivities are therefore material.
- O6 recovery is particularly uncertain. Legal-entity priorities, collateral ownership, customer claims, regulatory capital and local insolvency rules are not disclosed sufficiently to calculate a sourced recovery waterfall.
- The model assumes future refinancing at 5.5% and the current corporate financing share. A loss of that access belongs in O6 rather than an operating DCF.
- The 3% terminal growth rate is a judgment based on current Treasury-implied inflation. It is not a company target or a forecast of Latin American GDP.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem compounding | 27% | **$2,221.86** |
| O2 | Financial franchise | 14% | **$1,975.12** |
| O3 | Reinvestment equilibrium | 34% | **$379.61** |
| O4 | Credit retrenchment | 12% | **$737.48** |
| O5 | Ecosystem erosion | 10% | **$165.22** |
| O6 | Funding rupture | 3% | **$0.00** |
| — | **Probability-weighted scenario value** | **100%** | **$1,110.50** |