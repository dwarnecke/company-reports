**Constants — `r = 0.0515` U.S. Treasury 10-year nominal par yield (November 13, 2026, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) + `0.0441` Damodaran trailing-12-month adjusted-payout implied U.S. ERP (November 1, 2026, [Damodaran Online](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)) `= 0.0956`; valuation date November 15, 2026; diluted count 1,566.196198 million ADS equivalents; excess assets RMB59,066 million; `L = RMB16,529m / RMB38,536m = 0.4289236039`; schedules are RMB millions except ratios and per-ADS values; USD translations use RMB6.6760/US$ from the Federal Reserve’s November 6, 2026 observation in its [November 9 H.10 release](https://www.federalreserve.gov/releases/h10/Current/default.htm).**

# TME — model stage

## Result

The probability-weighted scenario value is **RMB94.43 per ADS, or US$14.14 per ADS**. This is a scenario value, not a statistical expectation or market-price comparison.

| Outcome | Probability | RMB/ADS | US$/ADS | US$/ADS with net borrowing zero |
|---|---:|---:|---:|---:|
| O1 Ecosystem flywheel | 24% | 121.79 | **18.24** | 16.87 |
| O2 Premium defense | 50% | 94.17 | **14.11** | 13.36 |
| O3 Traffic displacement | 22% | 70.87 | **10.62** | 10.27 |
| O4 Operating restriction | 4% | 63.04 | **9.44** | 8.94 |
| **Probability-weighted** | **100%** | **94.43** | **14.14** | **13.35** |

No model-stage evidence contradicted the four weigh-stage outcomes or justified changing their probabilities. All have been retained.

The equity floor does not bind. Reported values equal their positive unfloored values.

Calculations are reproduced in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/03-model-dcf.ps1>).

## Rate and valuation mechanics

The required hurdle was calculated without intermediate rounding:

```text
0.0515 + 0.0441 = 0.0956
```

No country premium, beta, debt spread or other term was added.

Cash flows occur at each period end. Period 1 covers November 16, 2026 through November 15, 2027. Period 10 ends November 15, 2036. The terminal year ends November 15, 2037.

The latest filed balance sheet is June 30, 2026. Consequently:

- July 1–November 15 operating cash is not counted as a future DCF receipt.
- The RMB59,066 million excess-asset add-on remains the research-stage June amount: RMB36,222 million of liquidity above the RMB8,000 million operating minimum plus RMB22,844 million of identified investments.
- No speculative adjustment was made for post-June operating cash, repurchases, refinancing uses or asset-price changes.
- September’s notes are nevertheless contractual debt by the valuation date. Their prospectus as-adjusted carrying values increase the opening debt used for interest from RMB16,529 million to RMB23,259 million. Their proceeds are not also added to excess assets because the prospectus permitted refinancing and repurchases and the actual valuation-date use is unavailable. This is conservative but leaves an unavoidable balance-sheet-date mismatch.
- Interest income, equity-method profit and investment gains are absent from forecast earnings, preventing double counting of the added excess assets.

Sources were retrieved November 15, 2026 between approximately 2:24 and 3:05 a.m. CST:

- TME [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), Item 5 pp.111–115 and financial statements F-2–F-59.
- TME [H1 2026 interim financial information](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), F-2–F-5, F-22–F-26.
- TME [Q2 2026 results](https://www.sec.gov/Archives/edgar/data/1744676/000095010326012141/dp251620_ex9901.htm), financial highlights, financial review and financial tables.
- TME [September 2026 notes prospectus](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm), pp.S-7–S-9, S-21 and S-24–S-25.
- TME [Q1 2026 results](https://ir.tencentmusic.com/2026-05-12-Tencent-Music-Entertainment-Group-Announces-First-Quarter-2026-Unaudited-Financial-Results), financial review.
- TME [Q3 2025 results](https://ir.tencentmusic.com/2025-11-12-Tencent-Music-Entertainment-Group-Announces-Third-Quarter-2025-Unaudited-Financial-Results), financial highlights.
- TME [Q4 and FY2025 results](https://ir.tencentmusic.com/2026-03-17-Tencent-Music-Entertainment-Group-Announces-Fourth-Quarter-and-Full-Year-2025-Unaudited-Financial-Results), financial review.

## Common operating and financing mechanics

TME has one reportable segment, but revenue is modeled through the disclosed operating categories:

1. membership services;
2. marketing and consumption services, principally advertising, offline performances and merchandise; and
3. social entertainment and other services.

Q2 annualized revenue is RMB35,720 million:

| Category | Q2 2026 | Annualized run rate |
|---|---:|---:|
| Membership services | 4,792 | 19,168 |
| Marketing and consumption | 2,813 | 11,252 |
| Social and other | 1,325 | 5,300 |
| **Total** | **8,930** | **35,720** |

TME stopped disclosing comparable payer and ARPPU counts after consolidating Ximalaya. Membership revenue is therefore modeled with volume and price/mix **indices**, each starting from 100 at the Q2 run rate, instead of unsupported absolute subscriber estimates. The product of the two indices reproduces membership revenue.

Period 1 is built from the future half of Q4 2026, full Q1–Q3 2027 and the first half of Q4 2027. Allocation uses filed 2025 quarterly seasonality—RMB7,358/RMB8,440/RMB8,460/RMB8,644 million—and assumes revenue is earned evenly within each Q4 stub.

Opening invested capital is:

```text
Common equity                         78,272
Non-controlling interests              2,801
June debt                             16,529
Less excess assets                   (59,066)
Opening operating invested capital    38,536
```

Therefore:

```text
L = 16,529 / 38,536
  = 0.428923603902844...
```

Every period uses:

```text
Net investment =
    capex
  - D&A
  + working-capital investment
  + other identified reinvestment

Net borrowing = L × net investment
```

No evidence supports a different lender-provided share for any outcome. June borrowings complied with their financial covenants; the 2030 notes had no financial covenants, and the September notes provide additional demonstrated market access. The same `L` is therefore retained in O4 despite its impairment mechanism.

Opening debt for interest is RMB23,259 million after the September notes. The interest-rate path rises from 3.0% in P1 to 4.5% in P9–P10 as low-cost bank borrowing and 2% notes are gradually refinanced toward the 5.05%/5.65% September-note economics. June bank debt carried rates of 1.70%–3.10% or LPR-linked rates; maturities extend beyond five years. [H1 2026, Notes 21–22, F-22–F-23; notes prospectus pp.S-7–S-9]

## O1 — Ecosystem flywheel

**Value:** RMB121.79/ADS or **US$18.24/ADS**. With net borrowing set to zero: **US$16.87/ADS**.

Membership volume expands through Tencent/Weixin acquisition and Ximalaya cross-sell, while SVIP raises price/mix. Marketing and consumption revenue grows faster through advertising, concerts and merchandise. The Tencent agreement’s 2028 end prevents permanent excess-return treatment: growth, margins and capital efficiency fade after P5.

### Period 1

| Line | O1 assumption | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 38,100 | No quantified revenue guidance | 35,720 | Tencent cooperation remains in force through P1; Ximalaya fully consolidated, but no revenue target |
| Core EBIT margin | 30.0% | H2 gross margin “slightly” down YoY; FY net margin slightly down and EBITDA slightly up | 29.72% | No quantified target |
| Capex | 1,600 | None | Q2 unavailable; H1 annualized 864 | None |
| D&A | 1,829 | None | Q2 annualized 1,696 | Ximalaya purchase-accounting amortization continues |
| Tax rate | 17.0% | None | Q2 effective rate 16.76% | Preferential rates remain subject to qualification |

Period-1 revenue components:

| Component | Revenue |
|---|---:|
| November 16–December 31, 2026 | 5,005 |
| Q1 2027 | 8,520 |
| Q2 2027 | 9,773 |
| Q3 2027 | 9,797 |
| October 1–November 15, 2027 | 5,005 |
| **Total** | **38,100** |

### Revenue drivers and income schedule

| P | End date | Membership | Volume index | Price/mix index | Marketing | Social | Revenue | Gross profit | Core opex | Core EBIT | Interest | PBT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 20,600 | 104.00 | 103.34 | 12,500 | 5,000 | 38,100 | 16,954 | 5,524 | 11,430 | 698 | 10,732 | 1,824 | 8,667 |
| 2 | 2028-11-15 | 22,454 | 109.20 | 107.27 | 14,000 | 4,800 | 41,254 | 18,564 | 5,858 | 12,706 | 747 | 11,959 | 2,093 | 9,600 |
| 3 | 2029-11-15 | 24,250 | 114.11 | 110.87 | 15,540 | 4,656 | 44,446 | 20,223 | 6,222 | 14,001 | 800 | 13,201 | 2,376 | 10,533 |
| 4 | 2030-11-15 | 25,948 | 118.68 | 114.06 | 17,094 | 4,563 | 47,605 | 21,898 | 6,569 | 15,329 | 857 | 14,472 | 2,677 | 11,476 |
| 5 | 2031-11-15 | 27,505 | 122.24 | 117.39 | 18,462 | 4,517 | 50,483 | 23,475 | 6,815 | 16,660 | 920 | 15,740 | 2,991 | 12,405 |
| 6 | 2032-11-15 | 29,017 | 125.29 | 120.82 | 19,754 | 4,517 | 53,289 | 24,779 | 7,194 | 17,585 | 990 | 16,596 | 3,186 | 13,047 |
| 7 | 2033-11-15 | 30,468 | 127.80 | 124.38 | 20,939 | 4,562 | 55,970 | 25,746 | 7,724 | 18,022 | 1,071 | 16,952 | 3,289 | 13,294 |
| 8 | 2034-11-15 | 31,839 | 129.72 | 128.05 | 21,986 | 4,631 | 58,456 | 26,598 | 8,184 | 18,414 | 1,164 | 17,249 | 3,381 | 13,494 |
| 9 | 2035-11-15 | 32,954 | 131.01 | 131.22 | 22,865 | 4,723 | 60,543 | 27,244 | 8,597 | 18,647 | 1,247 | 17,400 | 3,445 | 13,578 |
| 10 | 2036-11-15 | 33,942 | 132.06 | 134.09 | 23,551 | 4,842 | 62,335 | 27,739 | 9,039 | 18,701 | 1,316 | 17,385 | 3,477 | 13,532 |

### Owner cash and operating balance sheet

The P1 bridge is:

```text
Common net income            8,667
+ D&A                        1,829
- capex                     (1,600)
- working-capital investment (238)
- other reinvestment          (191)
+ net borrowing                 86
= owner cash                 8,553
```

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Long-term operating capital | NWC | Operating cash | Invested capital | Debt | Operating equity + NCI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,829 | 1,600 | 238 | 191 | 86 | 8,553 | 37,085 | (6,349) | 8,000 | 38,736 | 23,345 | 15,391 |
| 2 | 1,939 | 1,774 | 315 | 248 | 171 | 9,373 | 37,167 | (6,034) | 8,000 | 39,134 | 23,515 | 15,618 |
| 3 | 2,000 | 2,000 | 319 | 356 | 289 | 10,147 | 37,523 | (5,714) | 8,000 | 39,809 | 23,805 | 16,004 |
| 4 | 2,047 | 2,190 | 316 | 476 | 401 | 10,942 | 38,142 | (5,399) | 8,000 | 40,743 | 24,206 | 16,538 |
| 5 | 2,070 | 2,423 | 288 | 606 | 535 | 11,693 | 39,101 | (5,111) | 8,000 | 41,990 | 24,741 | 17,250 |
| 6 | 2,132 | 2,664 | 281 | 930 | 748 | 12,052 | 40,564 | (4,830) | 8,000 | 43,733 | 25,488 | 18,245 |
| 7 | 2,183 | 2,910 | 268 | 1,281 | 977 | 11,994 | 42,572 | (4,562) | 8,000 | 46,010 | 26,465 | 19,545 |
| 8 | 2,221 | 3,215 | 249 | 1,656 | 1,243 | 11,839 | 45,223 | (4,313) | 8,000 | 48,909 | 27,708 | 21,201 |
| 9 | 2,180 | 3,511 | 209 | 2,045 | 1,538 | 11,530 | 48,600 | (4,105) | 8,000 | 52,495 | 29,246 | 23,249 |
| 10 | 2,182 | 3,740 | 179 | 2,445 | 1,794 | 11,143 | 52,603 | (3,925) | 8,000 | 56,678 | 31,041 | 25,637 |

### Terminal and valuation

| Terminal line, 2037-11-15 | Amount |
|---|---:|
| Revenue | 63,894 |
| Growth | 2.50% |
| Core EBIT / margin | 19,168 / 30.0% |
| NOPAT | 15,335 |
| D&A | 2,236 |
| Capex | 3,834 |
| Working-capital investment | 156 |
| Other reinvestment | 2,506 |
| Total net investment | 4,260 |
| Net borrowing | 1,827 |
| Owner cash | 11,401 |
| Terminal owner-cash margin | 17.84% |
| Reinvestment rate | 27.78% |
| `g / reinvestment rate` | 9.00% |
| Balance-sheet incremental return | 8.78% |

The terminal return is below `r = 9.56%`. No structural post-P10 moat is assumed.

| Valuation component | RMBm |
|---|---:|
| PV of P1–P10 owner cash | 66,876 |
| PV of terminal value | 64,804 |
| Excess assets | 59,066 |
| **Equity value** | **190,746** |
| **RMB/ADS** | **121.79** |
| **US$/ADS** | **18.24** |

## O2 — Premium defense

**Value:** RMB94.17/ADS or **US$14.11/ADS**. With net borrowing set to zero: **US$13.36/ADS**.

Membership price/mix continues increasing, but payer-equivalent volume grows only modestly. Marketing and consumption services slow, while social revenue continues declining before stabilizing. Acquisition spending and content costs prevent further margin expansion.

### Period 1

| Line | O2 assumption | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 36,400 | No quantified guidance | 35,720 | No quantified target; Tencent agreement and Ximalaya consolidation remain active |
| Core EBIT margin | 29.2% | H2 gross margin slightly down YoY; FY net margin slightly down | 29.72% | No quantified target |
| Capex | 1,383 | None | H1 annualized 864 | None |
| D&A | 1,747 | None | 1,696 | Ximalaya amortization continues |
| Tax rate | 17.0% | None | 16.76% | Preferential qualifications remain uncertain |

Period-1 revenue components are RMB4,782/RMB8,140/RMB9,337/RMB9,359/RMB4,782 million, totaling RMB36,400 million.

### Revenue drivers and income schedule

| P | End date | Membership | Volume index | Price/mix index | Marketing | Social | Revenue | Gross profit | Core opex | Core EBIT | Interest | PBT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 20,000 | 101.00 | 103.31 | 11,600 | 4,800 | 36,400 | 16,016 | 5,387 | 10,629 | 698 | 9,931 | 1,688 | 8,020 |
| 2 | 2028-11-15 | 21,000 | 102.52 | 106.87 | 12,064 | 4,416 | 37,480 | 16,491 | 5,622 | 10,869 | 742 | 10,127 | 1,772 | 8,130 |
| 3 | 2029-11-15 | 21,945 | 103.75 | 110.35 | 12,486 | 4,151 | 38,582 | 16,899 | 5,787 | 11,112 | 788 | 10,324 | 1,858 | 8,237 |
| 4 | 2030-11-15 | 22,823 | 104.78 | 113.63 | 12,861 | 3,985 | 39,669 | 17,256 | 5,950 | 11,306 | 837 | 10,468 | 1,937 | 8,301 |
| 5 | 2031-11-15 | 23,622 | 105.62 | 116.68 | 13,182 | 3,905 | 40,709 | 17,586 | 6,106 | 11,480 | 891 | 10,589 | 2,012 | 8,346 |
| 6 | 2032-11-15 | 24,330 | 106.15 | 119.58 | 13,446 | 3,905 | 41,682 | 17,923 | 6,252 | 11,671 | 951 | 10,720 | 2,058 | 8,428 |
| 7 | 2033-11-15 | 25,011 | 106.68 | 122.32 | 13,715 | 3,944 | 42,671 | 18,263 | 6,401 | 11,862 | 1,017 | 10,845 | 2,104 | 8,505 |
| 8 | 2034-11-15 | 25,637 | 107.21 | 124.75 | 13,989 | 4,004 | 43,630 | 18,543 | 6,544 | 11,998 | 1,092 | 10,906 | 2,138 | 8,532 |
| 9 | 2035-11-15 | 26,226 | 107.53 | 127.24 | 14,269 | 4,084 | 44,579 | 18,857 | 6,687 | 12,170 | 1,150 | 11,020 | 2,182 | 8,600 |
| 10 | 2036-11-15 | 26,777 | 107.75 | 129.65 | 14,554 | 4,165 | 45,497 | 19,109 | 6,825 | 12,284 | 1,191 | 11,093 | 2,219 | 8,635 |

### Owner cash and operating balance sheet

P1 bridge:

```text
8,020 + 1,747 - 1,383 - 68 - 109 - 80 = 8,127
```

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Long-term operating capital | NWC | Operating cash | Invested capital | Debt | Operating equity + NCI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,747 | 1,383 | 68 | 109 | (80) | 8,127 | 36,868 | (6,519) | 8,000 | 38,349 | 23,179 | 15,170 |
| 2 | 1,762 | 1,499 | 108 | 150 | (2) | 8,132 | 36,756 | (6,411) | 8,000 | 38,345 | 23,177 | 15,168 |
| 3 | 1,736 | 1,620 | 110 | 193 | 80 | 8,130 | 36,833 | (6,301) | 8,000 | 38,532 | 23,257 | 15,275 |
| 4 | 1,706 | 1,745 | 109 | 278 | 183 | 8,058 | 37,150 | (6,192) | 8,000 | 38,958 | 23,440 | 15,518 |
| 5 | 1,669 | 1,913 | 104 | 407 | 324 | 7,914 | 37,802 | (6,088) | 8,000 | 39,714 | 23,764 | 15,949 |
| 6 | 1,667 | 2,084 | 97 | 559 | 460 | 7,815 | 38,777 | (5,991) | 8,000 | 40,786 | 24,224 | 16,562 |
| 7 | 1,664 | 2,219 | 99 | 718 | 588 | 7,722 | 40,050 | (5,892) | 8,000 | 42,158 | 24,812 | 17,345 |
| 8 | 1,658 | 2,400 | 96 | 882 | 738 | 7,550 | 41,674 | (5,796) | 8,000 | 43,878 | 25,550 | 18,327 |
| 9 | 1,605 | 2,586 | 95 | 1,053 | 913 | 7,384 | 43,708 | (5,701) | 8,000 | 46,007 | 26,463 | 19,543 |
| 10 | 1,592 | 2,730 | 92 | 1,230 | 1,055 | 7,231 | 46,075 | (5,609) | 8,000 | 48,466 | 27,518 | 20,948 |

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / growth | 46,407 / 2.00% |
| Core EBIT / margin | 12,530 / 27.0% |
| NOPAT | 10,024 |
| D&A / capex | 1,624 / 2,784 |
| WC / other reinvestment | 91 / 1,255 |
| Net investment / net borrowing | 2,506 / 1,075 |
| Owner cash / margin | 7,358 / 15.86% |
| Reinvestment rate | 25.00% |
| `g / reinvestment rate` | 8.00% |
| Balance-sheet incremental return | 7.84% |

| Valuation component | RMBm |
|---|---:|
| PV of P1–P10 owner cash | 49,360 |
| PV of terminal value | 39,060 |
| Excess assets | 59,066 |
| **Equity value** | **147,486** |
| **RMB/ADS / US$/ADS** | **94.17 / 14.11** |

## O3 — Traffic displacement

**Value:** RMB70.87/ADS or **US$10.62/ADS**. With net borrowing set to zero: **US$10.27/ADS**.

Membership volume falls initially as free socially distributed services capture casual users. Price/mix increases cannot prevent initial membership contraction. Marketing, social revenue and margin fall; stabilization begins only after P4.

### Period 1

| Line | O3 assumption | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 34,650 | No quantified guidance | 35,720 | No target; management acknowledged traffic pressure |
| Core EBIT margin | 25.5% | H2 gross margin slightly down YoY | 29.72% | No quantified target |
| Capex | 1,040 | None | H1 annualized 864 | None |
| D&A | 1,663 | None | 1,696 | Acquisition amortization continues |
| Tax rate | 17.0% | None | 16.76% | None |

Period-1 revenue components are RMB4,552/RMB7,749/RMB8,888/RMB8,909/RMB4,552 million, totaling RMB34,650 million.

### Revenue drivers and income schedule

| P | End date | Membership | Volume index | Price/mix index | Marketing | Social | Revenue | Gross profit | Core opex | Core EBIT | Interest | PBT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 19,000 | 96.00 | 103.25 | 10,900 | 4,750 | 34,650 | 14,726 | 5,890 | 8,836 | 698 | 8,138 | 1,383 | 6,572 |
| 2 | 2028-11-15 | 18,810 | 92.16 | 106.48 | 10,682 | 4,275 | 33,767 | 13,507 | 6,078 | 7,429 | 735 | 6,694 | 1,205 | 5,340 |
| 3 | 2029-11-15 | 18,810 | 90.32 | 108.65 | 10,575 | 3,933 | 33,318 | 12,994 | 6,164 | 6,830 | 772 | 6,059 | 1,151 | 4,775 |
| 4 | 2030-11-15 | 18,998 | 89.41 | 110.85 | 10,575 | 3,736 | 33,310 | 12,824 | 6,162 | 6,662 | 810 | 5,852 | 1,170 | 4,555 |
| 5 | 2031-11-15 | 19,283 | 89.41 | 112.51 | 10,681 | 3,624 | 33,588 | 12,764 | 6,046 | 6,718 | 852 | 5,865 | 1,232 | 4,509 |
| 6 | 2032-11-15 | 19,669 | 89.86 | 114.19 | 10,841 | 3,588 | 34,098 | 12,889 | 5,967 | 6,922 | 901 | 6,021 | 1,325 | 4,570 |
| 7 | 2033-11-15 | 20,062 | 90.58 | 115.55 | 11,058 | 3,588 | 34,708 | 13,016 | 5,900 | 7,115 | 955 | 6,160 | 1,355 | 4,675 |
| 8 | 2034-11-15 | 20,423 | 91.30 | 116.70 | 11,257 | 3,606 | 35,286 | 13,162 | 5,822 | 7,340 | 1,017 | 6,323 | 1,391 | 4,799 |
| 9 | 2035-11-15 | 20,750 | 91.85 | 117.86 | 11,437 | 3,642 | 35,829 | 13,257 | 5,733 | 7,524 | 1,060 | 6,464 | 1,422 | 4,906 |
| 10 | 2036-11-15 | 21,061 | 92.31 | 119.03 | 11,609 | 3,697 | 36,367 | 13,383 | 5,746 | 7,637 | 1,085 | 6,552 | 1,442 | 4,973 |

### Owner cash and operating balance sheet

P1 bridge:

```text
6,572 + 1,663 - 1,040 - (-107) - 69 - 284 = 6,950
```

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Long-term operating capital | NWC | Operating cash | Invested capital | Debt | Operating equity + NCI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,663 | 1,040 | (107) | 69 | (284) | 6,950 | 36,569 | (6,694) | 8,000 | 37,875 | 22,975 | 14,899 |
| 2 | 1,587 | 945 | (88) | 68 | (284) | 5,719 | 35,995 | (6,782) | 8,000 | 37,212 | 22,691 | 14,521 |
| 3 | 1,499 | 1,000 | (45) | 100 | (191) | 5,029 | 35,595 | (6,827) | 8,000 | 36,768 | 22,500 | 14,267 |
| 4 | 1,399 | 1,066 | (1) | 167 | (72) | 4,651 | 35,428 | (6,828) | 8,000 | 36,600 | 22,429 | 14,171 |
| 5 | 1,276 | 1,176 | 28 | 269 | 84 | 4,397 | 35,596 | (6,800) | 8,000 | 36,796 | 22,513 | 14,283 |
| 6 | 1,193 | 1,364 | 51 | 317 | 231 | 4,262 | 36,084 | (6,749) | 8,000 | 37,334 | 22,744 | 14,591 |
| 7 | 1,145 | 1,562 | 61 | 368 | 362 | 4,192 | 36,868 | (6,688) | 8,000 | 38,179 | 23,106 | 15,073 |
| 8 | 1,129 | 1,694 | 58 | 419 | 447 | 4,204 | 37,851 | (6,630) | 8,000 | 39,221 | 23,553 | 15,668 |
| 9 | 1,111 | 1,863 | 54 | 472 | 549 | 4,176 | 39,076 | (6,576) | 8,000 | 40,500 | 24,101 | 16,399 |
| 10 | 1,091 | 2,000 | 54 | 526 | 639 | 4,122 | 40,511 | (6,522) | 8,000 | 41,989 | 24,740 | 17,249 |

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / growth | 36,912 / 1.50% |
| Core EBIT / margin | 7,752 / 21.0% |
| NOPAT | 6,046 |
| D&A / capex | 1,107 / 2,030 |
| WC / other reinvestment | 55 / 534 |
| Net investment / net borrowing | 1,512 / 648 |
| Owner cash / margin | 4,175 / 11.31% |
| Reinvestment rate | 25.00% |
| `g / reinvestment rate` | 6.00% |
| Balance-sheet incremental return | 5.91% |

| Valuation component | RMBm |
|---|---:|
| PV of P1–P10 owner cash | 31,137 |
| PV of terminal value | 20,786 |
| Excess assets | 59,066 |
| **Equity value** | **110,990** |
| **RMB/ADS / US$/ADS** | **70.87 / 10.62** |

## O4 — Operating restriction

**Value:** RMB63.04/ADS or **US$9.44/ADS**. With net borrowing set to zero: **US$8.94/ADS**.

The representative outcome assumes a material restriction becomes effective during P2. Revenue contracts, core EBIT reaches zero and remediation requires RMB1,229 million of other reinvestment in P2. Restrictions ease gradually rather than producing default or liquidation.

### Period 1

| Line | O4 assumption | Company guidance | Latest-quarter annualized run rate | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 36,300 | No quantified guidance | 35,720 | No quantitative restriction or court timetable |
| Core EBIT margin | 29.0% | H2 gross margin slightly down YoY | 29.72% | Existing SAMR remedies remain effective |
| Capex | 1,379 | None | H1 annualized 864 | None |
| D&A | 1,742 | None | 1,696 | Acquisition amortization continues |
| Tax rate | 17.0% | None | 16.76% | No tax target |

Period-1 revenue components are RMB4,768/RMB8,118/RMB9,312/RMB9,334/RMB4,768 million, totaling RMB36,300 million.

### Revenue drivers and income schedule

| P | End date | Membership | Volume index | Price/mix index | Marketing | Social | Revenue | Gross profit | Core opex | Core EBIT | Interest | PBT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 19,900 | 100.50 | 103.30 | 11,600 | 4,800 | 36,300 | 15,972 | 5,445 | 10,527 | 698 | 9,829 | 1,671 | 7,938 |
| 2 | 2028-11-15 | 17,512 | 90.45 | 101.01 | 9,280 | 3,936 | 30,728 | 9,218 | 9,218 | 0 | 742 | (742) | 0 | (722) |
| 3 | 2029-11-15 | 16,636 | 86.83 | 99.95 | 8,352 | 3,621 | 28,610 | 9,155 | 7,152 | 2,003 | 785 | 1,217 | 231 | 960 |
| 4 | 2030-11-15 | 16,969 | 87.27 | 101.45 | 8,519 | 3,694 | 29,182 | 9,922 | 6,420 | 3,502 | 830 | 2,672 | 534 | 2,080 |
| 5 | 2031-11-15 | 17,478 | 88.14 | 103.46 | 8,775 | 3,804 | 30,057 | 10,520 | 6,011 | 4,509 | 880 | 3,629 | 762 | 2,789 |
| 6 | 2032-11-15 | 18,090 | 89.02 | 106.02 | 9,126 | 3,918 | 31,134 | 11,208 | 5,760 | 5,448 | 932 | 4,517 | 994 | 3,428 |
| 7 | 2033-11-15 | 18,633 | 89.91 | 108.12 | 9,445 | 4,036 | 32,114 | 11,882 | 5,620 | 6,262 | 991 | 5,272 | 1,160 | 4,001 |
| 8 | 2034-11-15 | 19,098 | 90.63 | 109.94 | 9,728 | 4,137 | 32,964 | 12,526 | 5,604 | 6,922 | 1,057 | 5,865 | 1,290 | 4,451 |
| 9 | 2035-11-15 | 19,480 | 91.08 | 111.58 | 9,923 | 4,220 | 33,623 | 12,945 | 5,548 | 7,397 | 1,106 | 6,291 | 1,384 | 4,775 |
| 10 | 2036-11-15 | 19,773 | 91.27 | 113.03 | 10,072 | 4,283 | 34,127 | 13,310 | 5,460 | 7,849 | 1,136 | 6,713 | 1,477 | 5,095 |

No tax benefit is recognized during the P2 loss because realization is not sufficiently supported.

### Owner cash and operating balance sheet

P1 bridge:

```text
7,938 + 1,742 - 1,379 - 58 - 109 - 84 = 8,050
```

P2 owner cash is negative RMB614 million. Owners fund that shortfall at `r`, with no change in the diluted share count.

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Long-term operating capital | NWC | Operating cash | Invested capital | Debt | Operating equity + NCI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,742 | 1,379 | 58 | 109 | (84) | 8,050 | 36,869 | (6,529) | 8,000 | 38,340 | 23,175 | 15,165 |
| 2 | 1,475 | 615 | (557) | 1,229 | (81) | (614) | 37,238 | (7,086) | 8,000 | 38,151 | 23,094 | 15,057 |
| 3 | 1,316 | 715 | (212) | 715 | (42) | 1,015 | 37,352 | (7,298) | 8,000 | 38,054 | 23,052 | 15,002 |
| 4 | 1,284 | 1,021 | 57 | 438 | 100 | 1,947 | 37,527 | (7,241) | 8,000 | 38,286 | 23,152 | 15,134 |
| 5 | 1,262 | 1,202 | 88 | 301 | 141 | 2,602 | 37,768 | (7,153) | 8,000 | 38,614 | 23,293 | 15,322 |
| 6 | 1,245 | 1,401 | 108 | 419 | 293 | 3,038 | 38,343 | (7,046) | 8,000 | 39,297 | 23,585 | 15,712 |
| 7 | 1,220 | 1,606 | 98 | 544 | 441 | 3,414 | 39,272 | (6,948) | 8,000 | 40,324 | 24,026 | 16,298 |
| 8 | 1,220 | 1,747 | 85 | 673 | 551 | 3,718 | 40,472 | (6,863) | 8,000 | 41,609 | 24,577 | 17,032 |
| 9 | 1,210 | 1,917 | 66 | 803 | 675 | 3,875 | 41,981 | (6,797) | 8,000 | 43,184 | 25,253 | 17,931 |
| 10 | 1,194 | 2,048 | 50 | 933 | 788 | 4,046 | 43,767 | (6,746) | 8,000 | 45,021 | 26,040 | 18,980 |

### Terminal and valuation

| Terminal line | Amount |
|---|---:|
| Revenue / growth | 34,639 / 1.50% |
| Core EBIT / margin | 7,967 / 23.0% |
| NOPAT | 6,214 |
| D&A / capex | 1,212 / 2,078 |
| WC / other reinvestment | 51 / 947 |
| Net investment / net borrowing | 1,864 / 800 |
| Owner cash / margin | 4,093 / 11.81% |
| Reinvestment rate | 30.00% |
| `g / reinvestment rate` | 5.00% |
| Balance-sheet incremental return | 4.93% |

| Valuation component | RMBm |
|---|---:|
| PV of P1–P10 owner cash | 19,285 |
| PV of terminal value | 20,377 |
| Excess assets | 59,066 |
| **Equity value** | **98,727** |
| **RMB/ADS / US$/ADS** | **63.04 / 9.44** |

## Assumption register and justifications

| ID | Assumption | Value and period | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.56% throughout | All | Exact required sum of Treasury 5.15% and Damodaran ERP 4.41%. |
| A2 | Revenue base | Q2 annualized RMB35,720m | All | Q2 release, revenue table and financial review. Ximalaya was consolidated only from May 18, so the run rate includes a full quarter only prospectively. |
| A3 | Period-1 seasonality | 2025 quarterly proportions | All | Q1–Q4 company releases. Within-quarter stub recognition is a judgment. |
| A4 | Membership drivers | Volume and price/mix indices | All | 2025 payer and ARPPU history shows both can drive revenue, but no comparable post-Ximalaya counts exist. Index decomposition is therefore judgment, not a sourced user forecast. |
| A5 | Gross and core operating margins | O1 44.5%/30.0% initially; O2 44.0%/29.2%; O3 42.5%/25.5%; O4 restriction-year 30%/0% | Outcome-specific | Q2 gross margin was 44.2% and core EBIT margin 29.72%. TME cited subscription mix and lower social sharing as supports, but offline and long-form audio costs as offsets. |
| A6 | D&A | P1 4.8% of revenue, fading to 3.0%–3.5% | All | Q2 annualized D&A was RMB1,696m; Ximalaya increased acquired-intangible amortization. Fade assumes finite-lived acquisition assets run off. |
| A7 | Capex | P1 3.0%–4.2%, rising toward 5.5%–6.0% terminally | All | FY2022–FY2025 capex was approximately 3.6%–4.2% of revenue; H1 2026 annualized spending was lower. Terminal increases prevent unsupported intangible growth without investment. |
| A8 | Working capital | 10% of each revenue change | All | Filed annual cash movements were volatile: releases in 2021–2024 followed by investment in 2025/TTM. The rule dampens acquisition and timing noise; it is a judgment. |
| A9 | Other reinvestment | Explicit outcome paths plus terminal balancing amount | All | TME has historically invested in content companies, Ximalaya, platform assets and equity interests. No specific future acquisition is assumed. Terminal amounts represent competitive-content/platform renewal not captured by ordinary capex. |
| A10 | Tax | 17% initially, fading to 20% in O1/O2 and 22% in O3/O4 | All | Effective tax was 13.65%/18.40%/14.49% in FY2023–2025 and 17.15% in H1 2026. PRC statutory rate is 25%, while qualifying subsidiaries receive 15%, 10% or lower concessions. [20-F, Taxation Note, F-52–F-54] |
| A11 | NCI | 2.7% of post-tax consolidated income | All | NCI represented approximately 2.6% of FY2025 profit and 2.7% of H1 2026 profit. |
| A12 | SBC | 2% of revenue, already inside operating expense | All | Historical SBC was 2.0%–2.9% of revenue. It is not added back to owner cash. |
| A13 | Opening invested capital | RMB38,536m | All | June equity + NCI + debt less research-stage excess assets. Operating cash of RMB8,000m remains inside invested capital. |
| A14 | Financing share `L` | 42.89236039% | All | June debt divided by operating invested capital. No outcome-specific lender evidence supports another share. |
| A15 | Opening debt for interest | RMB23,259m | All | September prospectus as-adjusted capitalization: RMB13,139m borrowings plus RMB10,120m notes. |
| A16 | Interest rate | 3.0% P1, rising to 4.5% | All | Existing bank debt was approximately 1.7%–3.1%, 2030 notes 2%, and new notes 5.05%/5.65%. |
| A17 | Excess assets | RMB59,066m | All | Research-stage amount added without haircut as required. RMB36,222m is explicitly an upper-bound excess-liquidity judgment and may not all be distributable offshore. |
| A18 | Shares | 1,566.196198m ADS | All | H1 2026 diluted denominator. Held constant; no buyback accretion. |
| A19 | Terminal growth | O1 2.5%; O2 2.0%; O3/O4 1.5% | Outcome-specific | Judgment reflecting mature competition and the absence of a structural post-P10 moat. |
| A20 | Terminal return on new capital | 9%/8%/6%/5% | O1/O2/O3/O4 | Each is below `r`. Research identified no structural moat supporting terminal excess returns. |
| A21 | O4 action timing | Restriction effective in P2 | O4 | Judgment. The NetEase action and licence/VIE exposure establish the mechanism but not timing or remedy size. |
| A22 | FX | RMB6.6760/US$ | Display only | Latest Federal Reserve H.10 observation published before valuation date. It does not affect RMB DCF cash flows or `r`. |

### Period-1 deviations requiring explanation

O1–O4 capex exceeds the H1 annualized RMB864 million run rate by approximately 20%–85%. Q2 stand-alone capex was not disclosed, and the H1 comparison is affected by expenditure timing. Each P1 assumption is 3.0%–4.2% of revenue, within or close to TME’s FY2022–FY2025 range of approximately 3.6%–4.2%, except O3’s deliberately reduced 3.0%.

O3’s 25.5% P1 core EBIT margin is approximately 14% below the 29.72% Q2 run-rate margin. This is caused by the outcome mechanism: higher acquisition/content spending and adverse mix as casual traffic and marketing revenue contract. TME has already disclosed higher channel spending and competitive traffic pressure.

No numerical revenue, capex, D&A, tax or core-margin guidance midpoint exists, so the “more than 2% above guidance midpoint” test cannot be calculated.

## Sensitivities

| Outcome | `r − 100 bp` | Main `r=9.56%` | `r + 100 bp` | Net borrowing zero | P5 ratios held through terminal |
|---|---:|---:|---:|---:|---:|
| O1 | 20.26 | 18.24 | 16.72 | 16.87 | 30.70 |
| O2 | 15.30 | 14.11 | 13.19 | 13.36 | 15.71 |
| O3 | 11.24 | 10.62 | 10.13 | 10.27 | 10.73 |
| O4 | 10.01 | 9.44 | 9.00 | 8.94 | 9.14 |
| **Probability-weighted** | **15.38** | **14.14** | **13.20** | **13.35** | **17.95** |

The P5 sensitivity holds P5 total-revenue growth and P5 owner-cash margin—which incorporates the P5 margin, D&A, capex, working-capital and other-reinvestment ratios—through P10 and the terminal year. Its large O1 value results from holding 6.05% growth and a 23.16% owner-cash margin indefinitely. The main valuation rejects that perpetuity because the Tencent protection is time-boxed and no research-stage moat remains structural beyond P10.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — Ten-year DCF using the ecosystem-distribution and Ximalaya-integration path | O1 | 0.24 → 0.24 | Not modeled → **US$18.24/ADS** |
| M2 — Ten-year DCF using continued premium monetization with casual-user leakage | O2 | 0.50 → 0.50 | Not modeled → **US$14.11/ADS** |
| M3 — Ten-year DCF using traffic displacement, margin compression and later stabilization | O3 | 0.22 → 0.22 | Not modeled → **US$10.62/ADS** |
| M4 — Ten-year DCF with a P2 material operating restriction and gradual remediation | O4 | 0.04 → 0.04 | Not modeled → **US$9.44/ADS** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem flywheel | 0.24 | **US$18.24 per ADS** |
| O2 | Premium defense | 0.50 | **US$14.11 per ADS** |
| O3 | Traffic displacement | 0.22 | **US$10.62 per ADS** |
| O4 | Operating restriction | 0.04 | **US$9.44 per ADS** |
| **Probability-weighted scenario value** |  | **1.00** | **US$14.14 per ADS** |