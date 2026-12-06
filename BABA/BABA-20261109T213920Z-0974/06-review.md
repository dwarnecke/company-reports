# BABA — Review stage

The refute-corrected DCFs reproduce exactly. No outcome, probability, operating schedule, terminal value, or per-share value changes.

One small presentation error required correction: weighting the two-decimal values that the final table and JSON actually publish gives **$123.9365**, which rounds to **$123.94**, not $123.93. The prior $123.93 used unrounded DCF values. The final weighted value is therefore $123.94 so that the table, calculation, and JSON reconcile.

All source pages were re-opened on 2026-11-09 between approximately 18:12 and 18:17 CST. Schedule figures are derived amounts; valuation assumptions remain judgments carried forward from the corrected model.

## Baseline recomputation

The TTM calculations use Alibaba’s [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), consolidated statements and cash-flow notes, and [June-quarter results](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), pp. 17–23.

| Line, RMB millions | FY2026 | June 2026 YTD | June 2025 YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,023,670 | 268,953 | (247,652) | **1,044,971** |
| Net income attributable to common | 105,904 | 10,537 | (43,116) | **73,325** |
| D&A-like charges | 47,118 | 12,479 | (7,698) | **51,899** |
| Capex | 126,063 | 67,678 | (38,676) | **155,065** |
| Raw working-capital investment | 14,272 | (8,734) | 10,237 release deducted | **15,775** |
| Net borrowing | 39,032 | 11,005 | (3,287) | **46,750** |

The derived dividend-payable correction is `+RMB16,962.75m − RMB32,952.56m`, changing TTM working-capital investment from RMB15,775m to a **RMB214.81m release**. Alibaba’s sourced fact is the US$2.5 billion FY2026 dividend declaration; its balance sheet reports accrued expenses and other liabilities without separately identifying the dividend payable. The classification and currency conversion therefore remain estimates. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 8 and p. 148; [June-quarter results](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), balance sheet, pp. 19–20.

The corrected policy bridge is:

`73,325 + 51,899 − 155,065 − (−214.81) + 46,750 = RMB17,123.81m`

## Valuation-date bridge

From June 30 through November 9, 2026, 132/365 of the recorded annualized operating run rate is applied. These are derived amounts.

| Line | RMB millions |
|---|---:|
| Revenue | 389,061 |
| EBIT excluding identified one-offs | 34,287 |
| Interest | (3,499) |
| Tax | (7,081) |
| NCI | (973) |
| Common net income | **22,734** |
| D&A | 18,052 |
| Capex | (97,901) |
| Working-capital investment | (11,904) |
| Net investment | **85,554** |
| Net borrowing | 39,734 |
| Owner cash | **(29,285)** |
| Valuation-date debt | **308,107** |
| Invested capital | **707,218** |
| Excess assets | **802,693** |

Correct June invested capital is RMB615,464.75m and `L = 43.3054858%`. The June balance sheet supports debt, equity, NCI, mezzanine equity, liquid assets, investments and equity-method interests; the August placement added cash and equity together. [Alibaba June-quarter results](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), balance sheets, pp. 19–20; [Alibaba placement completion](https://www.sec.gov/Archives/edgar/data/1577552/000119312526365894/baba-ex99_1.htm), paragraphs 1–2.

## Independent value reconciliation

| Outcome | Refute/compare value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 AI Flywheel | $201.830150 | $201.830150 | $0.000000 |
| O2 Cloud Utility | $118.325885 | $118.325885 | $0.000000 |
| O3 Commerce Retrenchment | $119.115419 | $119.115419 | $0.000000 |
| O4 Capital Spiral | $65.881829 | $65.881829 | $0.000000 |
| O5 Claim Failure | $0.000000 | $0.000000 | $0.000000 |
| Unrounded weighted value | $123.934219 | $123.934219 | $0.000000 |

## Reprinted corrected schedules

Only O1–O4 were changed by refute and are therefore reprinted. Amounts are RMB millions. Owner cash is common net income + D&A − capex − working-capital investment + net borrowing. Periods are twelve months ending on the stated date.

### O1 — AI Flywheel

| P | End | Revenue | EBIT | Common NI | D&A | Capex | WC investment | Net borrowing | Owner cash | Debt | Invested capital | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 1,158,598 | 117,895 | 79,322 | 60,247 | 185,376 | (14,075) | 48,092 | 16,361 | 354,356 | 818,272 | 0.914997 | 14,970 |
| 2 | 2028-11-09 | 1,265,652 | 148,556 | 101,128 | 75,939 | 221,489 | 1,403 | 63,639 | 17,814 | 417,995 | 965,225 | 0.837219 | 14,914 |
| 3 | 2029-11-09 | 1,395,107 | 181,098 | 123,727 | 97,657 | 279,021 | 1,608 | 79,237 | 19,992 | 497,232 | 1,148,196 | 0.766053 | 15,315 |
| 4 | 2030-11-09 | 1,546,345 | 226,909 | 155,922 | 120,615 | 247,415 | 2,894 | 56,165 | 82,392 | 553,397 | 1,277,890 | 0.700936 | 57,752 |
| 5 | 2031-11-09 | 1,711,856 | 269,538 | 186,220 | 136,948 | 239,660 | (2,616) | 43,347 | 129,471 | 596,744 | 1,377,986 | 0.641354 | 83,037 |
| 6 | 2032-11-09 | 1,889,377 | 309,343 | 215,091 | 147,371 | 273,960 | (497) | 54,604 | 143,605 | 651,348 | 1,504,077 | 0.586837 | 84,273 |
| 7 | 2033-11-09 | 2,057,894 | 351,467 | 245,423 | 150,226 | 205,789 | (2,317) | 23,058 | 215,236 | 674,406 | 1,557,323 | 0.536954 | 115,572 |
| 8 | 2034-11-09 | 2,214,232 | 395,652 | 278,345 | 150,568 | 210,352 | (1,134) | 25,399 | 245,093 | 699,805 | 1,615,973 | 0.491311 | 120,417 |
| 9 | 2035-11-09 | 2,349,451 | 435,277 | 307,736 | 148,015 | 223,198 | (2,262) | 31,578 | 266,394 | 731,383 | 1,688,893 | 0.449548 | 119,757 |
| 10 | 2036-11-09 | 2,467,829 | 462,370 | 327,329 | 148,070 | 234,444 | (2,331) | 36,395 | 279,681 | 767,779 | 1,772,936 | 0.411335 | 115,043 |

### O2 — Cloud Utility

| P | End | Revenue | EBIT | Common NI | D&A | Capex | WC investment | Net borrowing | Owner cash | Debt | Invested capital | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 1,117,764 | 130,713 | 89,294 | 58,124 | 190,020 | (12,957) | 51,507 | 21,863 | 357,771 | 826,157 | 0.914997 | 20,004 |
| 2 | 2028-11-09 | 1,173,304 | 144,339 | 98,015 | 68,052 | 205,328 | 2,334 | 60,459 | 18,863 | 418,230 | 965,767 | 0.837219 | 15,793 |
| 3 | 2029-11-09 | 1,240,529 | 159,815 | 107,719 | 76,913 | 235,700 | 1,701 | 69,500 | 16,730 | 487,730 | 1,126,256 | 0.766053 | 12,816 |
| 4 | 2030-11-09 | 1,310,539 | 171,710 | 114,293 | 83,874 | 144,159 | 2,658 | 27,258 | 78,609 | 514,988 | 1,189,198 | 0.700936 | 55,100 |
| 5 | 2031-11-09 | 1,380,516 | 182,443 | 121,168 | 86,972 | 158,759 | (2,841) | 29,858 | 82,079 | 544,845 | 1,258,144 | 0.641354 | 52,642 |
| 6 | 2032-11-09 | 1,448,384 | 190,682 | 126,423 | 86,903 | 159,322 | (1,868) | 30,552 | 86,424 | 575,398 | 1,328,695 | 0.586837 | 50,717 |
| 7 | 2033-11-09 | 1,512,240 | 196,201 | 129,572 | 86,198 | 101,320 | (691) | 6,250 | 121,390 | 581,647 | 1,343,127 | 0.536954 | 65,181 |
| 8 | 2034-11-09 | 1,574,973 | 201,025 | 132,937 | 85,049 | 110,248 | (3,068) | 9,584 | 120,390 | 591,231 | 1,365,258 | 0.491311 | 59,149 |
| 9 | 2035-11-09 | 1,635,796 | 205,548 | 135,972 | 85,061 | 122,685 | (4,102) | 14,516 | 116,968 | 605,748 | 1,398,779 | 0.449548 | 52,583 |
| 10 | 2036-11-09 | 1,689,047 | 214,188 | 142,045 | 84,452 | 135,124 | (2,971) | 20,657 | 115,002 | 626,405 | 1,446,479 | 0.411335 | 47,304 |

### O3 — Commerce Retrenchment

| P | End | Revenue | EBIT | Common NI | D&A | Capex | WC investment | Net borrowing | Owner cash | Debt | Invested capital | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 1,075,738 | 126,119 | 85,862 | 53,787 | 141,997 | (16,603) | 31,010 | 45,264 | 337,274 | 778,826 | 0.914997 | 41,417 |
| 2 | 2028-11-09 | 1,071,787 | 140,145 | 95,623 | 55,733 | 152,194 | 708 | 42,079 | 40,534 | 379,354 | 875,995 | 0.837219 | 33,935 |
| 3 | 2029-11-09 | 1,075,361 | 134,699 | 89,930 | 55,919 | 139,797 | 1,510 | 36,978 | 41,519 | 416,332 | 961,383 | 0.766053 | 31,806 |
| 4 | 2030-11-09 | 1,084,697 | 150,662 | 100,795 | 54,235 | 54,235 | 1,599 | 693 | 99,888 | 417,024 | 962,982 | 0.700936 | 70,015 |
| 5 | 2031-11-09 | 1,100,792 | 152,605 | 101,909 | 52,838 | 55,040 | (603) | 692 | 101,003 | 417,717 | 964,581 | 0.641354 | 64,778 |
| 6 | 2032-11-09 | 1,126,213 | 156,891 | 105,125 | 51,806 | 56,311 | (1,000) | 1,518 | 103,137 | 419,235 | 968,087 | 0.586837 | 60,525 |
| 7 | 2033-11-09 | 1,157,058 | 166,144 | 112,126 | 50,911 | 63,638 | (2,906) | 4,253 | 106,558 | 423,488 | 977,908 | 0.536954 | 57,217 |
| 8 | 2034-11-09 | 1,190,681 | 173,120 | 117,283 | 50,009 | 71,441 | (3,241) | 7,878 | 106,969 | 431,366 | 996,099 | 0.491311 | 52,555 |
| 9 | 2035-11-09 | 1,225,294 | 179,161 | 121,605 | 50,237 | 75,968 | (4,494) | 9,197 | 109,564 | 440,562 | 1,017,336 | 0.449548 | 49,254 |
| 10 | 2036-11-09 | 1,260,925 | 185,533 | 126,139 | 50,437 | 81,960 | (5,852) | 11,117 | 111,584 | 451,680 | 1,043,008 | 0.411335 | 45,899 |

### O4 — Capital Spiral

| P | End | Revenue | EBIT | Common NI | D&A | Capex | WC investment | Net borrowing | Owner cash | Debt | Invested capital | DF | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 1,106,910 | 75,245 | 47,718 | 57,559 | 221,382 | (51) | 70,922 | (45,132) | 377,186 | 870,989 | 0.914997 | (41,295) |
| 2 | 2028-11-09 | 1,150,794 | 82,133 | 50,770 | 71,349 | 218,651 | 16,028 | 70,731 | (41,829) | 447,917 | 1,034,319 | 0.837219 | (35,020) |
| 3 | 2029-11-09 | 1,196,768 | 92,938 | 56,661 | 86,167 | 215,418 | 17,534 | 63,566 | (26,558) | 511,483 | 1,181,104 | 0.766053 | (20,345) |
| 4 | 2030-11-09 | 1,243,040 | 102,064 | 61,365 | 101,929 | 198,886 | 19,344 | 50,365 | (4,571) | 561,847 | 1,297,405 | 0.700936 | (3,204) |
| 5 | 2031-11-09 | 1,287,567 | 110,734 | 66,029 | 113,306 | 206,011 | 14,895 | 46,597 | 5,026 | 608,444 | 1,405,005 | 0.641354 | 3,223 |
| 6 | 2032-11-09 | 1,327,246 | 122,587 | 73,661 | 119,452 | 225,632 | 9,930 | 50,282 | 7,833 | 658,726 | 1,521,114 | 0.586837 | 4,597 |
| 7 | 2033-11-09 | 1,360,045 | 131,239 | 78,725 | 119,684 | 163,205 | 4,365 | 20,738 | 51,576 | 679,464 | 1,569,001 | 0.536954 | 27,694 |
| 8 | 2034-11-09 | 1,389,538 | 140,404 | 85,099 | 113,942 | 166,745 | 4,906 | 24,991 | 52,382 | 704,455 | 1,626,710 | 0.491311 | 25,736 |
| 9 | 2035-11-09 | 1,415,512 | 146,121 | 88,693 | 106,163 | 169,861 | 1,163 | 28,088 | 51,920 | 732,543 | 1,691,570 | 0.449548 | 23,341 |
| 10 | 2036-11-09 | 1,437,888 | 151,831 | 92,191 | 100,652 | 172,547 | 2,921 | 32,399 | 49,774 | 764,942 | 1,766,386 | 0.411335 | 20,474 |

## Terminal-value reconciliation

| Outcome | Terminal revenue | EBIT | Common NI | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | RONIC | PV explicit | PV terminal | Equity value | USD/ADS |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,554,204 | 478,553 | 338,453 | 153,252 | 298,923 | (6,844) | 138,827 | 60,120 | 259,745 | 9.2900% | 741,049 | 1,845,292 | 3,389,034 | **$201.830150** |
| O2 | 1,739,719 | 220,614 | 146,230 | 86,986 | 147,783 | (5,940) | 54,857 | 23,756 | 115,129 | 9.2900% | 431,289 | 752,889 | 1,986,871 | **$118.325885** |
| O3 | 1,292,448 | 190,171 | 129,289 | 51,698 | 84,009 | (5,177) | 27,134 | 11,751 | 113,905 | 13.4915% | 507,402 | 690,034 | 2,000,128 | **$119.115419** |
| O4 | 1,466,646 | 154,867 | 93,488 | 102,665 | 175,997 | (1,703) | 71,629 | 31,019 | 52,878 | 3.3296% | 5,201 | 298,362 | 1,106,256 | **$65.881829** |

Equity value equals explicit-period PV + terminal PV + RMB802,692.561m excess assets. Translation uses 2,515,205,947.875 ADS and RMB6.6760/USD. O1 and O2 terminal RONIC remain capped at the 9.29% hurdle.

## Partition recheck

The ordered partition remains `O5 → O3 → O1 → O4 → O2 residual`.

| Path | O3 gate | O1 gate | O4 gate | Decisive observed forecast values | Assignment |
|---|---:|---:|---:|---|---|
| O1 | 0 | 1 | 0 | P10 AI revenue share 47.91%; P7–P10 AI margins 17.11%–20.00%; four positive-application and four owner-cash tests; positive cumulative P6 pre-borrow cash | O1 |
| O2 | 0 | 0 | 0 | AI share reaches 35.43%, but late AI margins remain 13.00%–13.33%; no profitable application or 8% owner-cash tests; cumulative P6 pre-borrow cash positive | O2 residual |
| O3 | 1 | 0 | 0 | Capex equals 5% in P4–P6; commerce supplies at least 70% of positive segment EBITA in all four P7–P10 periods; only three P1–P6 expansion periods | O3 |
| O4 | 0 | 0 | 1 | Six P1–P6 expansion periods; cumulative P6 pre-borrow cash negative RMB457,692m; debt increases RMB352,462m | O4 |
| O5 | Tested first | Tested first | Tested first | Continuous legal, default, restructuring and ADS-claim triggers; representative recovery remains zero | O5 if triggered |

No representative schedule satisfies another earlier outcome’s complete tests. The priority rule makes every pair exclusive, while O2 captures every future not assigned earlier. Cross-cutting shocks remain assigned by their resulting claim failure, retrenchment, profitable flywheel or financing-dependence mechanism.

## Applied-finding audit

| Finding | Source and review result | Reproduced signed per-share effect |
|---|---|---|
| R1 | June balance-sheet funding and assets reproduce RMB615,464.75m invested capital and 43.3055% leverage. The later placement increased cash and equity together. Confirmed calculation correction. | O1 −$3.22; O2 −$2.08; O3 −$1.17; O4 −$2.87; weighted −$2.18 |
| R2 | The US$2.5bn declaration and accrued-liability balance support removing the estimated dividend payable from operating WC. Confirmed as an estimate, not a separately disclosed balance. | O1 −$0.97; O2 −$0.47; O3 −$0.19; O4 −$0.27; weighted −$0.46 |
| R3 | FY2026 total SBC was RMB14,821m, while the adjusted-EBITA reconciliation added back only RMB11,180m of non-cash SBC. The RMB3,641m difference was already expensed. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 5, pp. 130 and 135–136. | O1 +$4.75; O2 +$3.28; O3 +$2.45; O4 +$2.67; weighted +$3.21 |
| R4 | The Federal Reserve’s [November 9 H.10 release](https://www.federalreserve.gov/releases/h10/Current/default.htm), China row, reports RMB6.6760/USD for November 6. Confirmed exact translation correction. | O1 −$0.72; O2 −$0.40; O3 −$0.40; O4 −$0.22; weighted −$0.43 |
| R5 | Treasury’s [November 9 daily yield-curve row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) reports 4.88% for the 10-year par yield; [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) reports a 4.41% November 1 adjusted-payout ERP. Their unrounded sum remains 9.29%. | O1 −$0.71; O2 −$0.27; O3 −$0.23; O4 −$0.09; weighted −$0.31 |
| R6 | Alibaba’s agreement describes preferential payment-processing and escrow economics, not protection for cloud/AI reinvestment. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 7.B, “Alipay Commercial Agreement,” pp. 177–178. The terminal cap continues to meet the change rule. | O1 −$13.50; O2 −$1.90; weighted −$3.40 |
| R7 | Recalculation confirms that terminal WC must be terminal closing NWC less actual P10 NWC. This affects only the disclosed sensitivity, not the base DCF. | Base values $0.00; sensitivity O1 +$11.84, O2 +$4.48, O3 +$1.29, O4 +$4.11; weighted +$5.03 |

The compare stage adopted no discrepancy, so it supplied no further change to audit. Previously disclosed uncertainty over excess-asset realizability and the estimated June-to-November operating bridge remains, but review found no new evidence or calculation defect that permits a correction.

## JSON validation

The final JSON was generated from the final table and parsed successfully. It contains five unique IDs; probabilities and fair values are numeric; probabilities sum to exactly 1.00; and every name, probability and fair value matches the table.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | Weighted | 100% → 100% | **$123.93 → $123.94** |

No outcome-level probability or value changed.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Flywheel | 0.20 | **$201.83** |
| O2 | Cloud Utility | 0.37 | **$118.33** |
| O3 | Commerce Retrenchment | 0.24 | **$119.12** |
| O4 | Capital Spiral | 0.17 | **$65.88** |
| O5 | Claim Failure | 0.02 | **$0.00** |

**Weighted fair value: $123.94**

`0.20×201.83 + 0.37×118.33 + 0.24×119.12 + 0.17×65.88 + 0.02×0.00 = 123.9365 → $123.94`

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The prior weighted value used unrounded DCF values, producing $123.934219 → $123.93, while the required two-decimal final table and JSON produce $123.9365 → $123.94. Correct the published aggregate so it recomputes from the values actually reported. | Confirmed | Yes | Exact presentation effect: O1–O5 $0.00; weighted **+$0.01** |

```json
[
  {
    "id": "O1",
    "name": "AI Flywheel",
    "description": "Commerce data and distribution, cloud switching costs, proprietary compute and profitable Qwen applications reinforce one another while the build becomes self-funding.",
    "probability": 0.20,
    "fair_value": 201.83
  },
  {
    "id": "O2",
    "name": "Cloud Utility",
    "description": "Cloud and AI compute become a profitable utility while applications lack independent high-return economics and commerce remains stable.",
    "probability": 0.37,
    "fair_value": 118.33
  },
  {
    "id": "O3",
    "name": "Commerce Retrenchment",
    "description": "Alibaba durably cuts AI, data-center and quick-commerce expansion and restores commerce-led cash generation.",
    "probability": 0.24,
    "fair_value": 119.12
  },
  {
    "id": "O4",
    "name": "Capital Spiral",
    "description": "Alibaba sustains an AI, cloud and quick-commerce arms race without adequate monetization, forcing external financing or asset depletion.",
    "probability": 0.17,
    "fair_value": 65.88
  },
  {
    "id": "O5",
    "name": "Claim Failure",
    "description": "Default, restructuring, sanctions, or VIE, control, or remittance failure prevents ADS holders from receiving material operating economics.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```