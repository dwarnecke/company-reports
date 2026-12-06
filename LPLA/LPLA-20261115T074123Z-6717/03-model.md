Constants — **`r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield (November 13, 2026) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout (November 1, 2026); valuation date November 15, 2026; diluted shares 78.178413 million; excess assets $162.759 million; `L = $7,836.000m gross debt / ($7,836.000m debt + $5,812.318m equity − $162.759m excess assets) = 58.10660129%`; schedules are USD millions except per-share values, percentages, basis points, client assets and shares.** Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, implied ERP update, 11/1/2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); [LPL Q3 2026 Form 10-Q, balance sheet and Note 9](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm).

# LPL Financial Holdings Inc. — Model stage

## Result

The unchanged five-outcome distribution produces a probability-weighted scenario value of **$378.31 per LPLA share**. This is a probability-weighted scenario value, not a statistical expectation or market-price comparison.

| ID | Outcome | Probability | Per-share value | Value with net borrowing zero | Pre-fade sensitivity | `r − 100 bp` | `r + 100 bp` |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Scaled flywheel | 24% | **$541.47** | $490.38 | $679.32 | $647.76 | $463.65 |
| O2 | Competitive balance | 45% | **$386.25** | $333.02 | $448.79 | $460.07 | $332.13 |
| O3 | Recruiting treadmill | 22% | **$295.18** | $235.72 | $340.76 | $352.83 | $253.00 |
| O4 | Service fracture | 7% | **$137.24** | $103.70 | $70.27 | $167.18 | $115.49 |
| O5 | Funding break | 2% | **$0.00** | $0.00 | $0.00 | $0.00 | $0.00 |
| **Weighted** |  | **100%** | **$378.31** | **$326.67** | **$444.88** | **$451.82** | **$324.48** |

No outcome or probability changed. The model does expose one reconciliation with the weigh stage: the detailed financing rule requires O1–O4 to borrow 58.1066% of net investment, whereas the weigh-stage midpoint bridges assumed zero borrowing in O1, O2 and O4 and 2% of gross profit in O3. Period-five owner-cash margins with required borrowing are 23.23%, 19.76%, 14.43% and 6.09%; without net borrowing they are 18.58%, 13.37%, 5.72% and 1.44%. Thus the underlying operating economics remain consistent with the weigh ranges; the higher reported model margins are the mechanical financing contribution.

All values are derived using decimal PowerShell arithmetic. Discount factors were built by repeated multiplication rather than `Pow`.

## Timing and opening balance sheet

Period 1 covers November 16, 2026 through November 15, 2027. Subsequent periods end each November 15 through 2036.

The latest filed balance sheet is September 30, 2026, 46 days before valuation. Those 46 days are not future receipts:

- **Derived:** client assets roll from $2,564,600 million to **$2,588,840.740 million**, using Q3’s 4.5% annualized organic NNA rate plus a labeled 3% neutral market-return judgment, prorated 46/365. Commonwealth assets were already included in reported client assets through its third-party custodian, so conversion does not add them again. [Q3 Form 10-Q, MD&A “Key Performance Metrics,” pp. 3–4](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm).
- **Derived:** estimated stub net investment is $108.911 million, producing $63.285 million of debt at `L`.
- **Derived opening balances at valuation:** invested capital $13,594.470 million; gross debt $7,899.285 million; advisor loans $4,030.084 million.
- Cash generated or spent between September 30 and November 15 is absorbed into this operating-balance-sheet bridge and excluded from DCF receipts. It is not also added to excess assets.
- The research-stage $162.759 million excess asset remains the best-supported amount because no later filed balance sheet exists. No income on it is forecast; it is added once to equity value.
- Shares are held constant. Buybacks produce no modeled accretion.

At September 30, client and broker receivables totaled $1,230.388 million while corresponding client and broker payables totaled $2,473.961 million. The resulting $1,243.573 million net funding is treated as an operating liability, not debt; 100% of these customer-linked payables is therefore inside working capital rather than `L`. The filing says client payables and collateral repledging primarily fund margin lending. [Q3 Form 10-Q, balance sheet and MD&A “Capital Resources,” pp. 14–15](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm).

## Period-1 check against guidance and run rate

“Margin” means normalized pretax income divided by gross profit. Total model D&A includes both property/equipment D&A and acquired-intangible amortization. Management’s approximately $130 million Q4 guidance covers the former category; adding Q3’s approximately $73 million quarterly other-intangible amortization gives a derived comparable total run rate of approximately $812 million annually. [LPL Q4 2026 Outlook Summary, p. 1](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b); [Q3 prepared remarks, pp. 7–8](https://investor.lpl.com/static-files/4cd249c9-a4ec-400f-8d01-40c4a498a97f).

| Metric | Q4 guidance | Q3 annualized run rate | Management target/contract | O1 | O2 | O3 | O4 | O5 |
|---|---|---:|---|---:|---:|---:|---:|---:|
| Revenue | No total-revenue guidance | 21,376.0 | None | 23,747.6 | 22,973.9 | 22,904.9 | 20,416.7 | 16,457.6 |
| Pretax margin / GP | No formal total-margin guidance | 38.6% adjusted | Commonwealth approximately $415m run-rate EBITDA by Q4 2027; not directly comparable to total-company pretax margin | 34.35% | 32.51% | 30.05% | 19.74% | (8.71%) |
| Capex | None | 918.8 | Approximately $215m total Commonwealth technology spend, largely already deployed | 963.2 | 925.8 | 908.2 | 602.3 | 368.7 |
| Total D&A | Approximately $130m quarterly property D&A; derived approximately $812m total annualized | 760.5 | New Commonwealth capabilities entered service around conversion | 889.1 | 854.6 | 838.3 | 813.1 | 811.0 |
| Tax rate | None | 26.5% | None | 26.5% | 26.5% | 26.5% | 26.5% | 0% current provision on losses |

Period-1 deviations requiring explanation:

- **O1 revenue is 11.1% above the Q3 run rate.** It reflects a full year of the already-acquired Commonwealth business, 7% organic NNA, a 5% market condition and realization of integration benefits. Management estimated 83% retained Commonwealth assets and $415 million of fully ramped EBITDA. [Q3 investor presentation, pp. 31–32](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d).
- **O5 revenue is 23.0% below run rate.** That is the funding-break mechanism: simultaneous organic outflows, a market decline and compression in gross-profit yield.
- **All modeled pretax margins differ by more than 10% from Q3’s adjusted run rate.** Q3’s 38.6% is a non-GAAP quarterly result that excludes acquisition costs, SBC and specified regulatory items. The model retains SBC, carries interest on approximately $7.9 billion of opening debt, and embeds each outcome’s recruiting, pricing and remediation economics. O4 and O5 additionally model the service and funding impairments defining those outcomes.
- **O1–O3 D&A exceeds the comparable guidance run rate by 3%–10%.** Period 1 is mostly 2027, after Commonwealth capabilities enter service and a full year of acquired-intangible amortization. O4 and O5 preserve approximately the guided absolute D&A despite falling gross profit.
- **O4 and O5 capex is 34% and 60% below Q3’s run rate.** O4 suspends expansion work during remediation; O5 permits only essential spending before restructuring.
- O5 records no current tax benefit on losses. That is a conservative judgment because realization would depend on future taxable income and the restructuring terms.

## Calculation structure

For O1–O4:

```text
End client assets = opening client assets × (1 + organic NNA + market condition)
Gross profit       = average client assets × gross-profit yield
Revenue            = gross profit / gross-profit-to-revenue ratio
EBIT               = gross profit × EBIT margin
Pretax income      = EBIT − interest on opening debt
Net income         = pretax income − tax

Net investment     = capex − D&A + working-capital investment
                     + advisor-loan cash − advisor-loan amortization
                     + other identified reinvestment

Net borrowing      = L × net investment

Owner cash         = net income + D&A − capex − working-capital investment
                     − advisor-loan cash + advisor-loan amortization
                     − other identified reinvestment + net borrowing

End debt           = opening debt + net borrowing
End invested cap.  = opening invested capital + net investment
End advisor loans  = opening advisor loans + cash deployment − amortization
```

SBC remains in operating expense and net income and is never added back. “Other reinvestment” comprises Liquidity & Succession transactions and platform-capability investment; acquisitions and dividends are not separate forecast lines. The company identifies recruiting, advisor capital, institutional growth, technology and opportunistic Liquidity & Succession transactions as capital priorities. [Q3 investor presentation, pp. 21–23](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d).

## Assumption register

Values below are period 1 through period 10. All forecast paths are judgments sized from the stated primary evidence, not analyst estimates or market quotes. O5 lists its two pre-restructuring periods.

| Assumption | O1 | O2 | O3 | O4 | O5 |
|---|---|---|---|---|---|
| Organic NNA, % | 7, 8, 9, 9, 8, 7, 6, 5, 3, 1.5 | 5, 5.5, 5.5, 5, 4.5, 4, 3.5, 3, 2, 1 | 5, 5, 5, 5, 5, 4.5, 4, 3.5, 2, 1 | −5, −4, −2, 0, 1, 2, 2, 2, 1.5, 1 | −12, −20 |
| Market condition, % | 5, 5, 5, 4.5, 4, 3.5, 3, 2.5, 2, 2 | Same as O1 | Same as O1 | 3, 3, 3, 3, 3, 2.5, 2.5, 2, 2, 2 | −10, −10 |
| GP yield, bps of average assets | 27, 27.4, 27.5, 27.4, 27.2, 26.9, 26.6, 26.4, 26.2, 26 | 26.2, 26.4, 26.5, 26.4, 26.2, 26, 25.8, 25.6, 25.4, 25.2 | 25.7, 25.5, 25.3, 25.1, 24.9, 24.8, 24.7, 24.6, 24.5, 24.4 | 23.5, 22.5, 22.5, 23, 23.5, 24, 24.2, 24.3, 24.4, 24.5 | 20, 16 |
| GP / revenue, % | 31.2, 31.4, 31.6, 31.8, then 32 | 31.0 rising to 31.5 | 30.5 fading to 30 | 29.5, 28, 28, then recovering to 30 | 28, 25 |
| EBIT / GP, % | 40, 41, 41.5, 41, 40, 39.5, 39, 38.5, 38, 37.5 | 38.5, 39, 39, 38.5, 38, 37.8, 37.5, 37, 36.5, 36 | 36.5, 36, 35.5, 35, 34.5, 34, 34, 33.5, 33, 32.5 | 28, 18, 15, 18, 22, 25, 27, 29, 30, 31 | 5, −10 |
| D&A / GP, % | 12, 11, 10, 9, then 8 | 12, 11, 10, 9.5, 9, 9, 8.8, 8.5, 8.3, 8 | 12, 11, 10.5, 10, 10, 9.8, 9.5, 9, 8.5, 8 | 13.5, 12, 11, 10, 9, 8.5, then 8 | 17.6, 14 |
| Capex / GP, % | 13, 12, 11, 10, 8, 8, 8.2, 8.3, 8.4, 8.5 | 13, 12, 11, 10, 9, 9, 9, 9, 8.8, 8.5 | Same as O2 | 10, 8, 7, 7, 7, 7.5, 8, 8.3, 8.4, 8.5 | 8, 4 |
| Ordinary WC / GP, % | 3, 3, 3, 3, 3, 2.5, 2, 1.8, 1.4, 1 | Same as O1 | Same as O1 | 0, −1, −1, 0, then 1 | −3, −5 |
| Advisor-loan cash / GP, % | 14, 13, 12, 11, 10, 9, 8.5, 8, 7.5, 7 | 15, 15, 14, 13.5, 13, 12, 11, 10, 9, 8 | 19, 20, 20, 19, 19, 18, 17, 15, 13.5, 12 | 6, 4, 3, 4, 6, then 7 | 2, 0 |
| Advisor-loan amort. / GP, % | 10, 9.5, 9, 8, 7, 6.5, 6, 5.8, 5.6, 5.5 | 9.5, 9, 8.5, 8, 8, 7.8, 7.5, 7.2, 6.8, 6.5 | 9, 9.5, 10, 10, 9, 9, 9, 9, 9.2, 9.5 | 10, 9, 8, 7, 7, 6.5, 6, 5.8, 5.6, 5.5 | 8, 10 |
| Other reinvestment / GP, % | 3, 3, 2.5, 2.5, 2, 2, 1.8, 1.5, 1.2, 1 | 3, 3, 3, 3, 3, 2.8, 2.5, 2, 1.5, 1 | 3, 3, 3, 3, 3, 3, 2.5, 2, 1.5, 1 | 20, 18, 14, 12, 10, 8, 6, 4, 2, 1 | 20, 25 |
| Tax rate, % | 26.5 fading to 25.5 | Same | Same | Same | No current benefit |
| Debt interest, % | 5.3 fading to 5.1 | 5.4 fading to 5.2 | 5.7 rising to 5.9 | 6.3, 6.8, 7, then fading to 5.9 | 8, 12 |
| New-debt share | 58.1066% of net investment | Same | Same | Same | 0% |
| Terminal growth | 3% | 3% | 3% | 3% | No terminal value |

Historical basis:

- Gross profit/revenue was 31.79%, 37.09%, 40.06%, 36.34% and 32.95% in 2021–2025; TTM September 2026 was 31.44%.
- D&A/gross profit was 9.40%, 9.01%, 8.80%, 9.86% and 11.25%; TTM was 11.40%.
- Capex/gross profit was 8.80%, 9.61%, 10.01%, 12.50% and 10.19%; TTM was 11.95%.
- Advisor-loan cash deployment/gross profit ranged from 10.72% to 31.29%; TTM was 14.77%.
- Ordinary working capital was highly volatile, including a 30.73% release in 2022 and investments of 12.04%–15.12% in 2023–2025. The model uses a lower normalized starting ratio because customer settlement balances dominate the reported movements.
- Q3 2026 reported a 26.5% effective tax rate, 4.5% annualized organic NNA, $2.565 trillion of assets and $1.662 billion quarterly gross profit. [Q3 Form 10-Q, MD&A and income statement](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm).
- Historical figures come from the [2025 Form 10-K, Item 7 and financial statements](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397911/000139791125000018/lpla-20241231.htm), [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397911/000139791124000011/lpla-20231231.htm), [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397911/000139791123000024/lpla-20221231.htm), and [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397911/000139791122000014/lpla-20211231.htm), consolidated income and cash-flow statements.

The market-condition paths are explicit judgments, not market forecasts. LPL reports approximately $20 million of annual gross-profit sensitivity per 1% change in market levels and $40 million per 25-basis-point change in short rates, which confirms that market and rate conditions materially affect gross profit. [Q3 investor presentation, p. 18](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d).

## O1 — Scaled flywheel

**Drivers and value:** Commonwealth reaches its approximately $415 million run-rate target, organic NNA accelerates through large-institution onboarding, and advisor-loan cash intensity declines. Client assets reach $6.681 trillion by period 10. Derived equity value:

```text
PV of period 1–10 owner cash     16,879.77
PV of terminal value             25,289.02
Excess assets                       162.759
Equity value                     42,331.56
÷ 78.178413m diluted shares       = $541.47/share
```

With net borrowing set to zero and debt held flat, value is **$490.38 per share**.

| P | End | NNA | Mkt | Assets | Revenue | GP | EBIT | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7.0% | 5.0% | 2,899,502 | 23,748 | 7,409 | 2,964 | 419 | 2,545 | 674 | 1,871 |
| 2 | 2028-11-15 | 8.0% | 5.0% | 3,276,437 | 26,946 | 8,461 | 3,469 | 444 | 3,025 | 796 | 2,230 |
| 3 | 2029-11-15 | 9.0% | 5.0% | 3,735,138 | 30,509 | 9,641 | 4,001 | 462 | 3,539 | 927 | 2,612 |
| 4 | 2030-11-15 | 9.0% | 4.5% | 4,239,382 | 34,356 | 10,925 | 4,479 | 490 | 3,989 | 1,037 | 2,952 |
| 5 | 2031-11-15 | 8.0% | 4.0% | 4,748,107 | 38,197 | 12,223 | 4,889 | 511 | 4,378 | 1,130 | 3,248 |
| 6 | 2032-11-15 | 7.0% | 3.5% | 5,246,659 | 42,009 | 13,443 | 5,310 | 540 | 4,770 | 1,226 | 3,544 |
| 7 | 2033-11-15 | 6.0% | 3.0% | 5,718,858 | 45,575 | 14,584 | 5,688 | 568 | 5,120 | 1,311 | 3,809 |
| 8 | 2034-11-15 | 5.0% | 2.5% | 6,147,772 | 48,950 | 15,664 | 6,031 | 596 | 5,434 | 1,386 | 4,049 |
| 9 | 2035-11-15 | 3.0% | 2.0% | 6,455,161 | 51,593 | 16,510 | 6,274 | 623 | 5,651 | 1,441 | 4,210 |
| 10 | 2036-11-15 | 1.5% | 2.0% | 6,681,092 | 53,366 | 17,077 | 6,404 | 647 | 5,757 | 1,468 | 4,289 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net inv. | Borrow | Owner cash | Debt | IC | TA loans | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 889 | 963 | 222 | 1,037 | 741 | 222 | 815 | 474 | 1,529 | 8,373 | 14,409 | 4,326 | 1,396 |
| 2 | 931 | 1,015 | 254 | 1,100 | 804 | 254 | 888 | 516 | 1,857 | 8,889 | 15,298 | 4,623 | 1,547 |
| 3 | 964 | 1,061 | 289 | 1,157 | 868 | 241 | 916 | 532 | 2,228 | 9,421 | 16,214 | 4,912 | 1,694 |
| 4 | 983 | 1,093 | 328 | 1,202 | 874 | 273 | 1,038 | 603 | 2,517 | 10,024 | 17,252 | 5,240 | 1,747 |
| 5 | 978 | 978 | 367 | 1,222 | 856 | 244 | 978 | 568 | 2,839 | 10,593 | 18,230 | 5,606 | 1,798 |
| 6 | 1,075 | 1,075 | 336 | 1,210 | 874 | 269 | 941 | 547 | 3,150 | 11,139 | 19,171 | 5,942 | 1,821 |
| 7 | 1,167 | 1,196 | 292 | 1,240 | 875 | 263 | 948 | 551 | 3,412 | 11,690 | 20,118 | 6,307 | 1,801 |
| 8 | 1,253 | 1,300 | 282 | 1,253 | 909 | 235 | 909 | 528 | 3,668 | 12,218 | 21,027 | 6,652 | 1,767 |
| 9 | 1,321 | 1,387 | 231 | 1,238 | 925 | 198 | 809 | 470 | 3,871 | 12,688 | 21,836 | 6,965 | 1,702 |
| 10 | 1,366 | 1,452 | 171 | 1,195 | 939 | 171 | 683 | 397 | 4,003 | 13,085 | 22,519 | 7,221 | 1,606 |

## O2 — Competitive balance

**Drivers and value:** Commonwealth produces most of its targeted economics, while organic NNA settles around 4%–6% before terminal fade. Advisor-loan deployment remains meaningful but moderates. Derived equity value:

```text
PV of period 1–10 owner cash     12,554.54
PV of terminal value             17,479.23
Excess assets                       162.759
Equity value                     30,196.53
÷ 78.178413m diluted shares       = $386.25/share
```

With net borrowing zero, value is **$333.02 per share**.

| P | End | NNA | Mkt | Assets | Revenue | GP | EBIT | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5.0% | 5.0% | 2,847,725 | 22,974 | 7,122 | 2,742 | 427 | 2,315 | 614 | 1,702 |
| 2 | 2028-11-15 | 5.5% | 5.0% | 3,146,736 | 25,443 | 7,913 | 3,086 | 454 | 2,631 | 692 | 1,939 |
| 3 | 2029-11-15 | 5.5% | 5.0% | 3,477,143 | 28,130 | 8,777 | 3,423 | 478 | 2,945 | 772 | 2,174 |
| 4 | 2030-11-15 | 5.0% | 4.5% | 3,807,472 | 30,721 | 9,616 | 3,702 | 512 | 3,190 | 830 | 2,361 |
| 5 | 2031-11-15 | 4.5% | 4.0% | 4,131,107 | 33,120 | 10,400 | 3,952 | 537 | 3,415 | 881 | 2,534 |
| 6 | 2032-11-15 | 4.0% | 3.5% | 4,440,940 | 35,377 | 11,144 | 4,212 | 571 | 3,641 | 936 | 2,705 |
| 7 | 2033-11-15 | 3.5% | 3.0% | 4,729,601 | 37,556 | 11,830 | 4,436 | 603 | 3,833 | 981 | 2,852 |
| 8 | 2034-11-15 | 3.0% | 2.5% | 4,989,729 | 39,494 | 12,441 | 4,603 | 633 | 3,970 | 1,012 | 2,958 |
| 9 | 2035-11-15 | 2.0% | 2.0% | 5,189,318 | 41,039 | 12,927 | 4,718 | 659 | 4,059 | 1,035 | 3,024 |
| 10 | 2036-11-15 | 1.0% | 2.0% | 5,344,998 | 42,137 | 13,273 | 4,778 | 681 | 4,097 | 1,045 | 3,052 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net inv. | Borrow | Owner cash | Debt | IC | TA loans | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 855 | 926 | 214 | 1,068 | 677 | 214 | 890 | 517 | 1,329 | 8,417 | 14,485 | 4,422 | 1,213 |
| 2 | 870 | 950 | 237 | 1,187 | 712 | 237 | 1,029 | 598 | 1,508 | 9,014 | 15,513 | 4,897 | 1,257 |
| 3 | 878 | 965 | 263 | 1,229 | 746 | 263 | 1,097 | 637 | 1,714 | 9,652 | 16,610 | 5,379 | 1,303 |
| 4 | 913 | 962 | 288 | 1,298 | 769 | 288 | 1,154 | 670 | 1,878 | 10,322 | 17,764 | 5,908 | 1,303 |
| 5 | 936 | 936 | 312 | 1,352 | 832 | 312 | 1,144 | 665 | 2,055 | 10,987 | 18,908 | 6,428 | 1,302 |
| 6 | 1,003 | 1,003 | 279 | 1,337 | 869 | 312 | 1,059 | 615 | 2,262 | 11,602 | 19,967 | 6,896 | 1,308 |
| 7 | 1,041 | 1,065 | 237 | 1,301 | 887 | 296 | 970 | 564 | 2,445 | 12,166 | 20,937 | 7,310 | 1,291 |
| 8 | 1,057 | 1,120 | 224 | 1,244 | 896 | 249 | 883 | 513 | 2,588 | 12,679 | 21,820 | 7,659 | 1,247 |
| 9 | 1,073 | 1,138 | 181 | 1,163 | 879 | 194 | 724 | 421 | 2,721 | 13,100 | 22,544 | 7,943 | 1,196 |
| 10 | 1,062 | 1,128 | 133 | 1,062 | 863 | 133 | 531 | 309 | 2,830 | 13,408 | 23,075 | 8,142 | 1,136 |

## O3 — Recruiting treadmill

**Drivers and value:** Assets grow, but sustained transition-assistance competition drives materially larger advisor-loan balances. Advisor loans rise from approximately $4.0 billion at valuation to $11.6 billion in period 10. Derived equity value:

```text
PV of period 1–10 owner cash      9,158.04
PV of terminal value             13,755.65
Excess assets                       162.759
Equity value                     23,076.46
÷ 78.178413m diluted shares       = $295.18/share
```

With net borrowing zero, value is **$235.72 per share**.

| P | End | NNA | Mkt | Assets | Revenue | GP | EBIT | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 5.0% | 5.0% | 2,847,725 | 22,905 | 6,986 | 2,550 | 450 | 2,100 | 556 | 1,543 |
| 2 | 2028-11-15 | 5.0% | 5.0% | 3,132,497 | 25,082 | 7,625 | 2,745 | 498 | 2,247 | 591 | 1,656 |
| 3 | 2029-11-15 | 5.0% | 5.0% | 3,445,747 | 27,464 | 8,321 | 2,954 | 543 | 2,411 | 632 | 1,779 |
| 4 | 2030-11-15 | 5.0% | 4.5% | 3,773,093 | 29,999 | 9,060 | 3,171 | 600 | 2,571 | 669 | 1,903 |
| 5 | 2031-11-15 | 5.0% | 4.0% | 4,112,671 | 32,617 | 9,818 | 3,387 | 646 | 2,741 | 707 | 2,034 |
| 6 | 2032-11-15 | 4.5% | 3.5% | 4,441,685 | 35,358 | 10,607 | 3,607 | 697 | 2,910 | 748 | 2,162 |
| 7 | 2033-11-15 | 4.0% | 3.0% | 4,752,603 | 37,850 | 11,355 | 3,861 | 746 | 3,114 | 797 | 2,317 |
| 8 | 2034-11-15 | 3.5% | 2.5% | 5,037,759 | 40,140 | 12,042 | 4,034 | 793 | 3,241 | 826 | 2,414 |
| 9 | 2035-11-15 | 2.0% | 2.0% | 5,239,270 | 41,965 | 12,589 | 4,154 | 834 | 3,321 | 847 | 2,474 |
| 10 | 2036-11-15 | 1.0% | 2.0% | 5,396,448 | 43,252 | 12,976 | 4,217 | 866 | 3,351 | 855 | 2,497 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net inv. | Borrow | Owner cash | Debt | IC | TA loans | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 838 | 908 | 210 | 1,327 | 629 | 210 | 1,188 | 690 | 1,046 | 8,589 | 14,782 | 4,729 | 954 |
| 2 | 839 | 915 | 229 | 1,525 | 724 | 229 | 1,334 | 775 | 1,097 | 9,365 | 16,116 | 5,529 | 914 |
| 3 | 874 | 915 | 250 | 1,664 | 832 | 250 | 1,373 | 798 | 1,204 | 10,163 | 17,489 | 6,361 | 916 |
| 4 | 906 | 906 | 272 | 1,721 | 906 | 272 | 1,359 | 790 | 1,333 | 10,952 | 18,848 | 7,177 | 925 |
| 5 | 982 | 884 | 295 | 1,865 | 884 | 295 | 1,473 | 856 | 1,417 | 11,808 | 20,321 | 8,159 | 898 |
| 6 | 1,040 | 955 | 265 | 1,909 | 955 | 318 | 1,453 | 844 | 1,553 | 12,652 | 21,774 | 9,113 | 898 |
| 7 | 1,079 | 1,022 | 227 | 1,930 | 1,022 | 284 | 1,363 | 792 | 1,746 | 13,444 | 23,137 | 10,022 | 922 |
| 8 | 1,084 | 1,084 | 217 | 1,806 | 1,084 | 241 | 1,180 | 686 | 1,920 | 14,130 | 24,317 | 10,744 | 925 |
| 9 | 1,070 | 1,108 | 176 | 1,700 | 1,158 | 189 | 944 | 549 | 2,078 | 14,678 | 25,261 | 11,286 | 914 |
| 10 | 1,038 | 1,103 | 130 | 1,557 | 1,233 | 130 | 649 | 377 | 2,225 | 15,055 | 25,910 | 11,610 | 893 |

## O4 — Service fracture

**Drivers and value:** Commonwealth/service disruption causes initial outflows, remediation investment and depressed margins. The company remains solvent and gradually repairs service. Derived equity value:

```text
PV of period 1–10 owner cash      3,244.70
PV of terminal value              7,321.38
Excess assets                       162.759
Equity value                     10,728.84
÷ 78.178413m diluted shares       = $137.24/share
```

With net borrowing zero, value is **$103.70 per share**.

| P | End | NNA | Mkt | Assets | Revenue | GP | EBIT | Interest | Pretax | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | −5.0% | 3.0% | 2,537,064 | 20,417 | 6,023 | 1,686 | 498 | 1,189 | 315 | 874 |
| 2 | 2028-11-15 | −4.0% | 3.0% | 2,511,693 | 20,285 | 5,680 | 1,022 | 567 | 455 | 120 | 336 |
| 3 | 2029-11-15 | −2.0% | 3.0% | 2,536,810 | 20,284 | 5,680 | 852 | 602 | 250 | 65 | 184 |
| 4 | 2030-11-15 | 0.0% | 3.0% | 2,612,915 | 20,780 | 5,922 | 1,066 | 594 | 472 | 123 | 349 |
| 5 | 2031-11-15 | 1.0% | 3.0% | 2,717,431 | 21,597 | 6,263 | 1,378 | 581 | 797 | 206 | 591 |
| 6 | 2032-11-15 | 2.0% | 2.5% | 2,839,716 | 22,605 | 6,669 | 1,667 | 582 | 1,086 | 279 | 807 |
| 7 | 2033-11-15 | 2.0% | 2.5% | 2,967,503 | 23,659 | 7,027 | 1,897 | 583 | 1,314 | 336 | 978 |
| 8 | 2034-11-15 | 2.0% | 2.0% | 3,086,203 | 24,682 | 7,355 | 2,133 | 593 | 1,540 | 393 | 1,147 |
| 9 | 2035-11-15 | 1.5% | 2.0% | 3,194,220 | 25,626 | 7,662 | 2,299 | 600 | 1,699 | 433 | 1,266 |
| 10 | 2036-11-15 | 1.0% | 2.0% | 3,290,047 | 26,477 | 7,943 | 2,462 | 612 | 1,850 | 472 | 1,378 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net inv. | Borrow | Owner cash | Debt | IC | TA loans | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 813 | 602 | 0 | 361 | 602 | 1,205 | 753 | 437 | 558 | 8,337 | 14,347 | 3,789 | 510 |
| 2 | 682 | 454 | −57 | 227 | 511 | 1,022 | 454 | 264 | 145 | 8,601 | 14,802 | 3,505 | 121 |
| 3 | 625 | 398 | −57 | 170 | 454 | 795 | 227 | 132 | 89 | 8,733 | 15,029 | 3,221 | 68 |
| 4 | 592 | 415 | 0 | 237 | 415 | 711 | 355 | 206 | 201 | 8,939 | 15,384 | 3,044 | 139 |
| 5 | 564 | 438 | 63 | 376 | 438 | 626 | 501 | 291 | 381 | 9,230 | 15,885 | 2,981 | 242 |
| 6 | 567 | 500 | 67 | 467 | 433 | 533 | 567 | 329 | 569 | 9,560 | 16,452 | 3,014 | 329 |
| 7 | 562 | 562 | 70 | 492 | 422 | 422 | 562 | 327 | 742 | 9,886 | 17,014 | 3,085 | 392 |
| 8 | 588 | 610 | 74 | 515 | 427 | 294 | 478 | 278 | 947 | 10,164 | 17,492 | 3,173 | 456 |
| 9 | 613 | 644 | 77 | 536 | 429 | 153 | 368 | 214 | 1,112 | 10,378 | 17,860 | 3,280 | 489 |
| 10 | 635 | 675 | 79 | 556 | 437 | 79 | 318 | 185 | 1,245 | 10,563 | 18,178 | 3,399 | 500 |

## O5 — Funding break

O5 assumes unsecured funding becomes unavailable, so net borrowing is zero regardless of investment needs. Owners fund negative cash flow at `r`, with no increase in share count. The restructuring occurs after period 2; periods 3–10 produce no common receipts.

Common recovery is **$0**, a judgment based on senior debt priority, the uncertain recovery of advisor loans and platform intangibles, and the outcome’s assumed operating impairment. The $162.759 million excess asset is still added once, but it is insufficient to offset required owner funding:

```text
PV of period 1–2 owner cash      (1,443.88)
Common recovery                        0
Excess assets                       162.759
Unfloored equity value            (1,281.12)
Unfloored per share                 ($16.39)
Reported value after equity floor     $0.00
```

| P | End | Revenue | GP | EBIT | Interest | NI | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net inv. | Borrow | Owner cash | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 16,458 | 4,608 | 230 | 632 | −402 | 811 | 369 | −138 | 92 | 369 | 922 | 65 | 0 | −466 | −425 |
| 2 | 2028-11-15 | 10,985 | 2,746 | −275 | 948 | −1,223 | 384 | 110 | −137 | 0 | 275 | 687 | 0 | 0 | −1,223 | −1,018 |
| 3 | 2029-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 2030-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 2031-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 2032-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 2033-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 2034-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 2035-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 2036-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

## Financing and refinancing justification

O1–O4 use the common `L = 58.1066%` because no primary evidence supports a different lender-provided share within those operating mechanisms. O5 alone assumes zero new borrowing because inability to refinance is part of its defining mechanism.

At September 30, 2026:

- Gross corporate debt plus revolver borrowing was $7.836 billion.
- Stated instrument rates ranged from 4.0% to 6.75%.
- $900 million matures in 2027, $2.270 billion in 2028 and $1.516 billion in 2029 including the revolver.
- The parent revolver had $1.633 billion available and the broker-dealer facility had $1.0 billion available.
- Credit Agreement leverage was 1.93× against a 4.0× maximum; interest coverage was 9.34× against a 3.0× minimum.
- Management states a 1.5×–2.5× long-term leverage target and intends to use the revolver for near-term needs before replacing it with longer-term debt.

These facts support refinancing O1–O4 at approximately the current blended cost with scenario-specific spreads, but do not support new unsecured funding in O5. [Q3 Form 10-Q, Note 9 and MD&A “Debt and Related Covenants,” pp. 16 and 41–43](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm); [Q3 investor presentation, pp. 22–23](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d).

## Terminal value and return on capital

Terminal year is period 11, derived from period 10 using 3% growth. Period-10 growth has faded to approximately 3%–3.5% in every going-concern path. Terminal other reinvestment is the residual Liquidity & Succession/platform investment required to grow invested capital at 3%, rather than an unsupported cash-flow plug.

| Item | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| Terminal revenue | 54,967.01 | 43,401.38 | 44,549.47 | 27,271.74 |
| Gross profit | 17,589.44 | 13,671.44 | 13,364.84 | 8,181.52 |
| GP / revenue | 32.0% | 31.5% | 30.0% | 30.0% |
| EBIT | 6,596.04 | 4,921.72 | 4,343.57 | 2,536.27 |
| Net income | 4,416.88 | 3,147.25 | 2,574.20 | 1,425.25 |
| D&A | 1,407.16 | 1,093.71 | 1,069.19 | 654.52 |
| Capex | 1,495.10 | 1,162.07 | 1,136.01 | 695.43 |
| Working-capital investment | 175.89 | 136.71 | 133.65 | 81.82 |
| Advisor-loan cash | 1,231.26 | 1,093.71 | 1,603.78 | 572.71 |
| Advisor-loan amortization | 967.42 | 888.64 | 1,269.66 | 449.98 |
| Other reinvestment | 147.89 | 282.11 | 242.71 | 299.89 |
| Total net investment | 675.57 | 692.25 | 777.30 | 545.34 |
| Net borrowing | 392.55 | 402.25 | 451.66 | 316.88 |
| Owner cash | 4,133.86 | 2,857.24 | 2,248.56 | 1,196.79 |
| Terminal value | 63,016.21 | 43,555.45 | 34,276.89 | 18,243.70 |
| Reinvestment rate: net investment / NOPAT | 13.75% | 18.88% | 24.02% | 28.86% |
| `g / reinvestment rate` | 21.82% | 15.89% | 12.49% | 10.39% |
| NOPAT / opening terminal IC | 21.82% | 15.89% | 12.49% | 10.39% |
| Common hurdle `r` | 9.56% | 9.56% | 9.56% | 9.56% |

The reproduced TTM balance-sheet return is approximately **12.60%**, using TTM EBIT of $2,296.016 million, a 26.016% effective tax rate and $13,485.559 million of September invested capital.

Terminal returns above `r` rely on the research-stage **operational switching-cost moat**: custody, clearing, account, data, compliance and workflow migration create time, monetary and execution costs that retain demand. Its durability ends if regulation, standardized account/data portability, open architecture or a rival platform makes migration materially easier. The time-boxed contractual retention from advisor loans does **not** support terminal excess returns because individual loans eventually amortize, are forgiven or become repayable.

O1’s 21.82% terminal return is substantially above the 12.60% TTM balance-sheet return and is therefore the most fragile terminal assumption. It requires the structural switching-cost barrier to persist while operating leverage allows gross profit to grow materially faster than invested capital. O2 assumes a smaller version of that benefit. O3 approximates the historical return despite much heavier recruiting capital. O4’s 10.39% is only 83 basis points above `r`; it assumes a residual switching-cost benefit after service repair, not restoration of the scaled-flywheel economics.

The pre-fade sensitivity holds period-five growth, margin, capex and other operating ratios through periods 6–10 before resetting terminal growth to 3%. It is not a second outcome. It raises O1–O3 values because their period-five growth is held longer, while lowering O4 because its period-five remediation cost and depressed margin do not recover.

## Evidence classification and limitations

- **Sourced facts:** all filing balances, historical ratios, Q3 operating results, management guidance, debt terms, Commonwealth retention and run-rate target.
- **Derived amounts:** `r`, `L`, TTM and run-rate ratios, stub balances, every schedule figure, terminal reinvestment, DCF values and weighted value.
- **Judgments:** every future NNA, market condition, yield, margin, reinvestment, interest path, terminal growth and O5 recovery.
- No analyst forecast, consensus estimate, price target, market quote or reverse DCF enters any assumption.
- No post-conversion Commonwealth operating dataset was available by the valuation date. Management’s 83% retention and $415 million run-rate EBITDA remain forward-looking inputs, not observed converted results.
- LPL does not disclose advisor-loan cohort returns, repayments, forfeitures or gross profit by cohort. O1–O3 loan economics consequently remain judgments.
- The gross-profit-yield model simplifies separate advisory, commission, cash and service-fee streams. It preserves their combined historical economics and explicitly varies market, NNA and pricing conditions, but it is not a product-level revenue build.
- O5 recovery cannot be sourced. The zero recovery is deliberately labeled a judgment and the unfloored value is shown.

All linked sources were retrieved November 15, 2026 by approximately 02:32 CST. No reproduced calculation error or new sourced evidence changed an outcome or probability; therefore the change log is **none**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled flywheel | 24% | **$541.47** |
| O2 | Competitive balance | 45% | **$386.25** |
| O3 | Recruiting treadmill | 22% | **$295.18** |
| O4 | Service fracture | 7% | **$137.24** |
| O5 | Funding break | 2% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$378.31** |