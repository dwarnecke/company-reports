`r = 9.2700% = 4.8600% U.S. Treasury nominal 10-year par yield (observed 2026-11-06, newest published at the 2026-11-09 valuation date) + 4.4100% Damodaran implied U.S. ERP (2026-11-01, trailing 12-month adjusted payout); valuation date 2026-11-09; security Adobe Inc. common stock, Nasdaq: ADBE; diluted shares 389.7m; excess assets $2,299m; L = $6,363m debt / $15,488m invested capital = 41.083419%; schedules in USD millions except per-share amounts, percentages, and shares.`

# Adobe model stage

## Principal result

The probability-weighted scenario value is **$354.24 per share**. Individual outcome values range from $0 in Solvency Failure to $496.58 in AI Platform.

Two corrections and one model reconciliation are important:

- A preliminary rate check suggested 4.88%, but the Treasury’s newest published official row available at the valuation date was November 6, 2026, with a **4.86%** 10-year par yield. The model therefore uses **9.27%, not 9.29%**.
- Research-stage excess assets of $2,639m are reduced by the approximately $340m cash-funded Topaz acquisition completed after the latest balance-sheet date, producing model excess assets of **$2,299m**.
- The filing-based owner-cash bridge produces lower favorable-outcome margins than the weigh-stage anchors: A reaches 30.7%/30.9% in P5/P10 versus 33%/34%, and B reaches 29.2%/28.4% versus 30%/31%. I did not force the bridge to the earlier targets. No outcome or probability was changed.

The reproducible decimal-arithmetic model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/workings/03-model-dcf.ps1), SHA-256 `7AB401FB46BE1545D1AF8B80BF963A0240186F536278ED4AEA489CF633F73CEF`.

## Sources and evidence status

All online sources were retrieved November 9, 2026, between 16:10 and 16:25 CST.

| Publisher and source | Precise locator | Use and status |
|---|---|---|
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | Table row 11/06/2026, “10 Yr” column | 4.86%; sourced fact |
| Aswath Damodaran, [Damodaran Online—Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) | “Implied ERP on November 1, 2026,” trailing 12-month adjusted payout | 4.41%; sourced fact |
| Adobe, [Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Cover; pp. 3–4 and 8; Notes 2, 12–14; MD&A pp. 26–36 | Security, financial statements, revenue groups, shares, debt, cash flows and financing; sourced facts |
| Adobe, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) | Item 8, consolidated statements and Notes 2, 11 and 15 | FY2023–25 history, revenue and capital structure; sourced facts |
| Adobe, [FY2023 annual report](https://www.sec.gov/Archives/edgar/data/796343/000079634323000040/adbe2023annualreport.pdf) | Consolidated statements and cash-flow statements | FY2021–23 history; sourced facts |
| Adobe, [Q3 FY2026 earnings release](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/au56y4ter.pdf) | pp. 1–2 and 7–8 | Q3 results and Q4/FY2026 guidance; sourced facts |
| Adobe, [Q3 FY2026 earnings script and slides](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf) | pp. 4, 6–7, 12 and 15–18 | AI-first ARR, customer-group growth, ARR, margins and adoption evidence; sourced facts |
| Adobe, [Topaz acquisition completion](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs) | Announcement dated 09/23/2026 | Completion; sourced fact |
| Adobe Q3 10-Q | Note 13 and MD&A “Liquidity and Capital Resources” | Approximately $340m, primarily cash, expected to be financed from cash; sourced fact |

The Q3 filing reports $6.76bn revenue, $2.354bn operating income, $1.827bn net income, $5.639bn cash and short-term investments, $6.363bn carrying debt, and $11.764bn equity. It also reports an undrawn $1.5bn revolver, $250m of commercial paper at 3.77%, and no financial covenants in the senior notes. [Q3 10-Q, balance sheet, income statement, Note 14 and liquidity section](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

Adobe reported $27.50bn total ARR, AI-first ARR above $650m and growing over 150%, C&MP subscription growth of 12% in constant currency, and BP&C growth of 15%. These are the principal current operating facts behind the segment paths; the future paths remain judgments. [Adobe Q3 script, pp. 4 and 15–18](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf).

## Baseline and opening balance sheet

### TTM bridge

| Line | FY2025 | 9M FY2026 | 9M FY2025 | TTM through 2026-08-28 |
|---|---:|---:|---:|---:|
| Revenue | 23,769 | 19,776 | 17,575 | **25,970** |
| Net income attributable to common | 7,130 | 5,428 | 5,274 | **7,284** |
| D&A | 818 | 582 | 634 | **766** |
| Capex | 179 | 180 | 145 | **214** |
| Working-capital investment | (605) | 274 | 136 | **(467)** |
| SBC expense | 1,942 | 1,584 | 1,453 | **2,073** |
| Net borrowing | 497 | 243 | 497 | **243** |
| Acquisition cash reinvestment | 17 | 1,560 | 17 | **1,560** |

TTM owner cash before acquisition cash was:

`7,284 + 766 − 214 − (−467) + 243 = $8,546m`, or 32.9% of revenue.

After acquisition cash reinvestment it was:

`$8,546m − $1,560m = $6,986m`, or 26.9%.

Both are derived amounts. SBC is already in net income and is not added back.

### Historical assumption evidence

| Fiscal year | GAAP operating margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 36.76% | 2.20% | 4.99% | (1.85%) | 6.91% |
| 2022 | 34.64% | 2.51% | 4.86% | (1.91%) | 8.18% |
| 2023 | 34.26% | 1.85% | 4.49% | 1.83% | 8.85% |
| 2024 | 31.35% | 0.85% | 3.99% | (0.67%) | 8.52% |
| 2025 | 36.63% | 0.75% | 3.44% | (2.55%) | 8.17% |
| TTM | 35.70% | 0.82% | 2.95% | (1.80%) | 7.98% |

The FY2021–25 working-capital investment divided by incremental revenue was −10.01%, −18.45%, 19.69%, −6.87% and −26.72%; the calculated median was −10.01%. The forecast therefore uses working-capital investment equal to **−10% of annual incremental revenue**. When revenue falls, this reverses and becomes a cash use.

### Capital structure

- Reported excess assets: `$5,639m liquid assets − $3,000m minimum operating balance = $2,639m`. The minimum is a judgment based on Adobe’s scale, historical balance and quarterly operating outlays.
- Valuation-date excess assets: `$2,639m − $340m Topaz cash consideration = $2,299m`.
- Opening invested capital: `$11,764m book equity + $6,363m debt − $2,639m reported excess assets = $15,488m`.
- `L = $6,363m / $15,488m = 41.083419%`.
- Diluted shares: `389.2m` cover-page shares on September 18 plus `0.5m` Q3 dilutive securities = `389.7m`. Anti-dilutive securities are excluded and the count is held constant.
- Excess-asset investment income is excluded from forecast earnings.

The unknown net cash generated, repurchased or otherwise spent between August 28 and November 9 is not invented. The known Topaz payment is reflected; other unreported movements are assumed to offset within operating cash, working capital and repurchases. This is a limitation.

## Assumption register

| ID | Definition and units | Value and outcomes | Evidence and uncertainty |
|---|---|---|---|
| H1 | Equity hurdle | 9.27%, all outcomes | 4.86% Treasury + 4.41% ERP; sourced and derived |
| R1 | Opening revenue, $m | C&MP 17,822; BP&C 7,258; other 890 | FY2025 plus 9M FY2026 less 9M FY2025; derived from filings |
| R2 | Segment growth | Annual values in schedules | Outcome-specific judgments anchored to current 12%/15% constant-currency growth and weigh-stage mechanisms |
| M1 | GAAP operating margin, including SBC | A 35.5%→39.8%; B 35.2%→36.3%; C 33.0%→29.0%; D 34.0%→31.0%; E 28.0%→18.0% | History and FY2026 35% target; future margins are judgments |
| S1 | SBC/revenue, already expensed | A 8.0%→7.0%; B 8.1%→7.5%; C 8.3%→8.6%; D 8.2%→8.2%; E 8.5%→9.8% | Five-year 6.9%–8.9% history; judgment |
| D1 | D&A/revenue | Generally 3.0% fading to 2.5%–3.7% | Five-year decline from 4.99% to 3.44%, TTM 2.95% |
| C1 | Capex/revenue | 0.8%–1.5% | Five-year 0.75%–2.51%, TTM 0.82%; A allows higher AI infrastructure investment |
| W1 | Working-capital investment | −10% of change in revenue | Historical median −10.01% of incremental revenue; derived |
| O1 | Other reinvestment | A 0.6%–1.2%–0.7%; B 0.4%–0.7%–0.5%; C/D 0.3%; E 0.2% | Judgment for normalized acquisitions, technology rights and other reinvestment; lumpy Semrush cash is not extrapolated |
| T1 | Tax rate | 22.5% P1, fading to 23.0% P6 onward | FY2026 target 22.5%; tax-law uncertainty |
| F1 | Debt share of net investment | L = 41.083419%, A–E | Latest balance sheet; no outcome-specific lender evidence supports a different share |
| F2 | Interest rate on opening debt | 4.2%, 4.5%, 4.8%, then 5.0% | Existing coupons/effective rates and refinancing maturities; judgment after P3 |
| G1 | Terminal growth | A/B 3.0%; C/D 2.5%; E 1.0% | Mature nominal-growth judgments; all below `r` |
| G2 | Terminal return on new capital | A–D 9.27%; E 7.0% | Research identified no structural moat supporting terminal returns above `r`; E is below `r` |
| X1 | Excess assets | $2,299m, A–E | Derived as above; F consumes them before common recovery |
| F3 | Solvency Failure funding/recovery | P1 owner contribution $2,000m; P2 $1,000m; zero common recovery | Labeled tail judgment; current liquidity is strong contrary evidence |

Acquisitions are not a separate forecast line: normalized acquisition and technology-rights spending is included in other reinvestment. Dividends are not forecast. No buyback accretion is included.

## Periods and period 1

| Period | End date | Period | End date |
|---|---|---|---|
| P1 | 2027-11-09 | P6 | 2032-11-09 |
| P2 | 2028-11-09 | P7 | 2033-11-09 |
| P3 | 2029-11-09 | P8 | 2034-11-09 |
| P4 | 2030-11-09 | P9 | 2035-11-09 |
| P5 | 2031-11-09 | P10 | 2036-11-09 |

Adobe’s Q4 midpoint is $6,825m. Period 1 begins 18 days before the November 27 fiscal year-end, so the guided-quarter stub is:

`$6,825m × 18 / 91 = $1,350m`.

The balance of each P1 revenue forecast is the following 347 days, built from the customer-group paths. FY2027 guidance did not yet exist.

Adobe’s Q4 guidance was $6.80bn–$6.85bn revenue, 34% GAAP operating margin and a 22% GAAP tax rate; FY2026 guidance was $26.576bn–$26.626bn revenue, 35% operating margin and 22.5% tax. [Q3 earnings release, pp. 1–2 and 7–8](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/au56y4ter.pdf).

### Period-1 comparison

“Run rate” means Q3 annualized, excluding identified one-offs: $27,040m revenue, 34.8% margin, $340m capex, $860m D&A and a 22.5% tax rate.

| Outcome | Line | Outcome P1 | Guidance | Q3 annualized run rate | Management target or signed contract |
|---|---|---:|---:|---:|---|
| A | Revenue, $m | 29,197 | FY2026 26,601 midpoint; Q4 6,825 | 27,040 | No comparable P1 target; current AI-first ARR >$650m |
| A | Operating margin | 35.5% | FY2026 35%; Q4 34% | 34.8% | None |
| A | Capex, $m | 350 | None | 340 | None |
| A | D&A, $m | 876 | None | 860 | None |
| A | Tax rate | 22.5% | FY2026 22.5%; Q4 22% | 22.5% | None |
| B | Revenue, $m | 28,355 | 26,601; 6,825 Q4 | 27,040 | No comparable quantified target |
| B | Operating margin | 35.2% | 35%; 34% Q4 | 34.8% | None |
| B | Capex, $m | 284 | None | 340 | None |
| B | D&A, $m | 851 | None | 860 | None |
| B | Tax rate | 22.5% | 22.5%; 22% Q4 | 22.5% | None |
| C | Revenue, $m | 27,349 | 26,601; 6,825 Q4 | 27,040 | No comparable quantified target |
| C | Operating margin | 33.0% | 35%; 34% Q4 | 34.8% | None |
| C | Capex, $m | 273 | None | 340 | None |
| C | D&A, $m | 820 | None | 860 | None |
| C | Tax rate | 22.5% | 22.5%; 22% Q4 | 22.5% | None |
| D | Revenue, $m | 27,230 | 26,601; 6,825 Q4 | 27,040 | No comparable quantified target |
| D | Operating margin | 34.0% | 35%; 34% Q4 | 34.8% | None |
| D | Capex, $m | 272 | None | 340 | None |
| D | D&A, $m | 817 | None | 860 | None |
| D | Tax rate | 22.5% | 22.5%; 22% Q4 | 22.5% | None |
| E | Revenue, $m | 25,926 | 26,601; 6,825 Q4 | 27,040 | No comparable quantified target |
| E | Operating margin | 28.0% | 35%; 34% Q4 | 34.8% | None |
| E | Capex, $m | 233 | None | 340 | None |
| E | D&A, $m | 830 | None | 860 | None |
| E | Tax rate | 22.5% | 22.5%; 22% Q4 | 22.5% | None |
| F | Revenue indicator, $m | 18,000 | 26,601; 6,825 Q4 | 27,040 | None; catastrophe judgment |
| F | Operating-margin indicator | (10.0%) | 35%; 34% Q4 | 34.8% | None |
| F | Capex indicator, $m | 180 | None | 340 | None |
| F | D&A indicator, $m | 800 | None | 860 | None |
| F | Tax rate | 0.0% | 22.5%; 22% Q4 | 22.5% | None |

A–D exceed the FY2026 revenue-guidance midpoint by more than 2% because P1 contains only an 18-day FY2026 stub and 347 days beyond the guidance period. The A forecast is still only 8.0% above the Q3 annualized run rate. B–E capex is more than 10% below Q3 annualized capex because the model uses their 0.8%–1.0% revenue ratios, close to FY2025/TTM history, rather than extrapolating one quarter.

E’s margin is about 20% below the run rate because dual displacement includes price pressure and retention costs. F differs by much more than 10% on revenue, margin and capex because it is an extraordinary insolvency mechanism, not a continuation of current guidance.

# Outcome A — AI Platform

The representative path requires paid AI monetization to become material while Adobe retains the customer relationship. Revenue grows from $25,970m to $63,415m, AI-first share reaches 17% by P5 and 28% by P10, and GAAP operating margin reaches 39.8%. The owner-cash margin is 30.7% in P5 and 30.9% in P10.

### Operating schedule

| P | C&MP | BP&C | Other | Revenue | Growth | Op. margin | Op. income | SBC | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19,961 | 8,347 | 890 | 29,197 | 12.4% | 35.5% | 10,365 | 2,336 | 267 | 2,272 | 7,826 |
| 2 | 22,556 | 9,515 | 890 | 32,961 | 12.9% | 37.0% | 12,195 | 2,604 | 274 | 2,694 | 9,227 |
| 3 | 25,488 | 10,752 | 881 | 37,121 | 12.6% | 38.2% | 14,180 | 2,895 | 280 | 3,155 | 10,745 |
| 4 | 28,546 | 12,042 | 872 | 41,461 | 11.7% | 39.0% | 16,170 | 3,193 | 280 | 3,623 | 12,267 |
| 5 | 31,401 | 13,247 | 864 | 45,511 | 9.8% | 39.8% | 18,113 | 3,459 | 271 | 4,086 | 13,757 |
| 6 | 34,227 | 14,439 | 855 | 49,521 | 8.8% | 40.2% | 19,907 | 3,714 | 263 | 4,518 | 15,126 |
| 7 | 36,965 | 15,594 | 846 | 53,406 | 7.8% | 40.4% | 21,576 | 3,952 | 255 | 4,904 | 16,417 |
| 8 | 39,553 | 16,686 | 838 | 57,076 | 6.9% | 40.2% | 22,945 | 4,167 | 246 | 5,221 | 17,478 |
| 9 | 41,926 | 17,687 | 830 | 60,442 | 5.9% | 40.0% | 24,177 | 4,352 | 236 | 5,506 | 18,434 |
| 10 | 44,022 | 18,571 | 821 | 63,415 | 4.9% | 39.8% | 25,239 | 4,439 | 224 | 5,753 | 19,261 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | Invested capital | Debt | Op. equity | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,826 | 876 | 350 | (323) | 175 | (673) | (277) | 8,222 | 14,815 | 6,086 | 8,728 | .915164 | 7,525 |
| 2 | 9,227 | 956 | 428 | (376) | 264 | (640) | (263) | 9,604 | 14,175 | 5,824 | 8,351 | .837526 | 8,044 |
| 3 | 10,745 | 1,039 | 520 | (416) | 371 | (565) | (232) | 11,078 | 13,610 | 5,592 | 8,019 | .766474 | 8,491 |
| 4 | 12,267 | 1,119 | 622 | (434) | 498 | (434) | (178) | 12,523 | 13,176 | 5,413 | 7,763 | .701449 | 8,784 |
| 5 | 13,757 | 1,183 | 683 | (405) | 546 | (360) | (148) | 13,969 | 12,817 | 5,266 | 7,551 | .641941 | 8,967 |
| 6 | 15,126 | 1,288 | 743 | (401) | 545 | (401) | (165) | 15,362 | 12,416 | 5,101 | 7,315 | .587482 | 9,025 |
| 7 | 16,417 | 1,335 | 748 | (388) | 534 | (442) | (182) | 16,677 | 11,974 | 4,919 | 7,055 | .537642 | 8,966 |
| 8 | 17,478 | 1,427 | 799 | (367) | 514 | (481) | (198) | 17,762 | 11,493 | 4,722 | 6,771 | .492031 | 8,739 |
| 9 | 18,434 | 1,511 | 786 | (337) | 484 | (578) | (238) | 18,775 | 10,914 | 4,484 | 6,430 | .450289 | 8,454 |
| 10 | 19,261 | 1,585 | 824 | (297) | 444 | (614) | (252) | 19,623 | 10,300 | 4,232 | 6,068 | .412089 | 8,087 |

Owner cash is always `net income + D&A − capex − WC investment − other reinvestment + net borrowing`.

### Partition tests

`P` and `D` show whether professional/document structural-decline triggers have occurred and revenue remains below its prior peak so far. `A` requires AI share ≥15%, both groups growing, owner-cash margin ≥30%, incremental paid monetization and Adobe retaining the paid relationship. Final assignment is tested again at P10.

| P | C&MP growth | BP&C growth | AI-first share | Owner-cash margin | P | D | A | Solvency |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12.0% | 15.0% | 5.0% | 28.2% | 0 | 0 | 0 | 0 |
| 2 | 13.0% | 14.0% | 8.0% | 29.1% | 0 | 0 | 0 | 0 |
| 3 | 13.0% | 13.0% | 11.0% | 29.8% | 0 | 0 | 0 | 0 |
| 4 | 12.0% | 12.0% | 14.0% | 30.2% | 0 | 0 | 0 | 0 |
| 5 | 10.0% | 10.0% | 17.0% | 30.7% | 0 | 0 | 1 | 0 |
| 6 | 9.0% | 9.0% | 20.0% | 31.0% | 0 | 0 | 1 | 0 |
| 7 | 8.0% | 8.0% | 23.0% | 31.2% | 0 | 0 | 1 | 0 |
| 8 | 7.0% | 7.0% | 25.0% | 31.1% | 0 | 0 | 1 | 0 |
| 9 | 6.0% | 6.0% | 27.0% | 31.1% | 0 | 0 | 1 | 0 |
| 10 | 5.0% | 5.0% | 28.0% | 30.9% | 0 | 0 | 1 | 0 |

# Outcome B — Workflow Franchise

AI improves the existing franchise but does not create a ≥15% incremental AI-first revenue engine. Revenue reaches $48,696m, while margin fades from 37.5% in P5 to 36.3% in P10 as competition absorbs part of the productivity benefit.

### Operating schedule

| P | C&MP | BP&C | Other | Revenue | Growth | Op. margin | Op. income | SBC | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19,426 | 8,056 | 872 | 28,355 | 9.2% | 35.2% | 9,981 | 2,297 | 267 | 2,186 | 7,528 |
| 2 | 21,174 | 8,862 | 855 | 30,891 | 8.9% | 36.0% | 11,121 | 2,471 | 274 | 2,451 | 8,396 |
| 3 | 22,868 | 9,660 | 838 | 33,366 | 8.0% | 36.7% | 12,245 | 2,636 | 279 | 2,716 | 9,250 |
| 4 | 24,698 | 10,432 | 821 | 35,951 | 7.7% | 37.2% | 13,374 | 2,804 | 279 | 2,986 | 10,110 |
| 5 | 26,427 | 11,163 | 804 | 38,394 | 6.8% | 37.5% | 14,398 | 2,956 | 267 | 3,236 | 10,894 |
| 6 | 28,012 | 11,832 | 788 | 40,633 | 5.8% | 37.5% | 15,237 | 3,088 | 256 | 3,446 | 11,536 |
| 7 | 29,553 | 12,483 | 773 | 42,809 | 5.4% | 37.2% | 15,925 | 3,211 | 245 | 3,606 | 12,074 |
| 8 | 31,030 | 13,107 | 757 | 44,895 | 4.9% | 36.9% | 16,566 | 3,367 | 232 | 3,757 | 12,577 |
| 9 | 32,427 | 13,697 | 742 | 46,866 | 4.4% | 36.6% | 17,153 | 3,515 | 220 | 3,895 | 13,039 |
| 10 | 33,724 | 14,245 | 727 | 48,696 | 3.9% | 36.3% | 17,677 | 3,652 | 206 | 4,018 | 13,452 |

### Owner-cash bridge and balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | Invested capital | Debt | Op. equity | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,528 | 851 | 284 | (238) | 113 | (692) | (284) | 7,936 | 14,796 | 6,079 | 8,717 | .915164 | 7,263 |
| 2 | 8,396 | 896 | 340 | (254) | 154 | (655) | (269) | 8,782 | 14,141 | 5,809 | 8,331 | .837526 | 7,355 |
| 3 | 9,250 | 934 | 400 | (247) | 200 | (581) | (239) | 9,592 | 13,560 | 5,571 | 7,989 | .766474 | 7,352 |
| 4 | 10,110 | 971 | 431 | (259) | 252 | (546) | (224) | 10,431 | 13,013 | 5,346 | 7,667 | .701449 | 7,317 |
| 5 | 10,894 | 1,037 | 461 | (244) | 269 | (551) | (227) | 11,219 | 12,462 | 5,120 | 7,342 | .641941 | 7,202 |
| 6 | 11,536 | 1,097 | 488 | (224) | 284 | (549) | (226) | 11,859 | 11,913 | 4,894 | 7,019 | .587482 | 6,967 |
| 7 | 12,074 | 1,156 | 514 | (218) | 257 | (603) | (248) | 12,429 | 11,310 | 4,647 | 6,664 | .537642 | 6,682 |
| 8 | 12,577 | 1,212 | 539 | (209) | 269 | (613) | (252) | 12,938 | 10,697 | 4,395 | 6,303 | .492031 | 6,366 |
| 9 | 13,039 | 1,265 | 562 | (197) | 234 | (666) | (274) | 13,431 | 10,032 | 4,121 | 5,910 | .450289 | 6,048 |
| 10 | 13,452 | 1,315 | 584 | (183) | 243 | (670) | (275) | 13,847 | 9,362 | 3,846 | 5,516 | .412089 | 5,706 |

### Partition tests

| P | C&MP growth | BP&C growth | AI-first share | Owner-cash margin | P | D | A | Solvency |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.0% | 11.0% | 4.0% | 28.0% | 0 | 0 | 0 | 0 |
| 2 | 9.0% | 10.0% | 5.0% | 28.4% | 0 | 0 | 0 | 0 |
| 3 | 8.0% | 9.0% | 6.0% | 28.7% | 0 | 0 | 0 | 0 |
| 4 | 8.0% | 8.0% | 7.0% | 29.0% | 0 | 0 | 0 | 0 |
| 5 | 7.0% | 7.0% | 8.0% | 29.2% | 0 | 0 | 0 | 0 |
| 6 | 6.0% | 6.0% | 9.0% | 29.2% | 0 | 0 | 0 | 0 |
| 7 | 5.5% | 5.5% | 10.0% | 29.0% | 0 | 0 | 0 | 0 |
| 8 | 5.0% | 5.0% | 10.0% | 28.8% | 0 | 0 | 0 | 0 |
| 9 | 4.5% | 4.5% | 11.0% | 28.7% | 0 | 0 | 0 | 0 |
| 10 | 4.0% | 4.0% | 11.0% | 28.4% | 0 | 0 | 0 | 0 |

B is the residual because neither structural decline flag occurs and the AI Platform test fails.

# Outcome C — Professional Erosion

Professional creative seats enter a structural decline while document and consumer workflows continue growing. C&MP peaks at $18,357m and ends P10 at $16,713m. Revenue reaches $31,606m and owner cash reaches $7,248m.

### Operating schedule

| P | C&MP | BP&C | Other | Revenue | Growth | Op. margin | Op. income | SBC | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18,357 | 8,129 | 863 | 27,349 | 5.3% | 33.0% | 9,025 | 2,270 | 267 | 1,971 | 6,787 |
| 2 | 18,357 | 8,942 | 837 | 28,136 | 2.9% | 31.5% | 8,863 | 2,392 | 275 | 1,941 | 6,647 |
| 3 | 17,622 | 9,747 | 812 | 28,181 | 0.2% | 29.5% | 8,313 | 2,452 | 283 | 1,823 | 6,208 |
| 4 | 16,741 | 10,526 | 788 | 28,056 | (0.4%) | 27.5% | 7,715 | 2,525 | 284 | 1,694 | 5,737 |
| 5 | 16,072 | 11,263 | 764 | 28,099 | 0.2% | 27.0% | 7,587 | 2,529 | 274 | 1,675 | 5,638 |
| 6 | 15,750 | 11,939 | 741 | 28,431 | 1.2% | 27.0% | 7,676 | 2,559 | 264 | 1,705 | 5,708 |
| 7 | 15,750 | 12,536 | 719 | 29,005 | 2.0% | 27.5% | 7,976 | 2,581 | 253 | 1,776 | 5,947 |
| 8 | 15,908 | 13,163 | 698 | 29,768 | 2.6% | 28.0% | 8,335 | 2,620 | 241 | 1,862 | 6,232 |
| 9 | 16,226 | 13,689 | 677 | 30,592 | 2.8% | 28.5% | 8,719 | 2,661 | 229 | 1,953 | 6,537 |
| 10 | 16,713 | 14,237 | 656 | 31,606 | 3.3% | 29.0% | 9,166 | 2,718 | 218 | 2,058 | 6,890 |

### Owner-cash bridge and balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | Invested capital | Debt | Op. equity | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,787 | 820 | 273 | (138) | 82 | (603) | (248) | 7,143 | 14,885 | 6,115 | 8,770 | .915164 | 6,537 |
| 2 | 6,647 | 844 | 281 | (79) | 84 | (557) | (229) | 6,975 | 14,328 | 5,887 | 8,442 | .837526 | 5,842 |
| 3 | 6,208 | 874 | 310 | (5) | 85 | (484) | (199) | 6,493 | 13,845 | 5,688 | 8,157 | .766474 | 4,977 |
| 4 | 5,737 | 898 | 309 | 13 | 84 | (492) | (202) | 6,027 | 13,352 | 5,486 | 7,867 | .701449 | 4,227 |
| 5 | 5,638 | 899 | 309 | (4) | 84 | (510) | (210) | 5,938 | 12,842 | 5,276 | 7,566 | .641941 | 3,812 |
| 6 | 5,708 | 910 | 313 | (33) | 85 | (545) | (224) | 6,029 | 12,297 | 5,052 | 7,245 | .587482 | 3,542 |
| 7 | 5,947 | 899 | 319 | (57) | 87 | (551) | (226) | 6,272 | 11,747 | 4,826 | 6,921 | .537642 | 3,372 |
| 8 | 6,232 | 923 | 327 | (76) | 89 | (582) | (239) | 6,575 | 11,164 | 4,587 | 6,578 | .492031 | 3,235 |
| 9 | 6,537 | 918 | 337 | (82) | 92 | (572) | (235) | 6,874 | 10,592 | 4,352 | 6,241 | .450289 | 3,095 |
| 10 | 6,890 | 948 | 348 | (101) | 95 | (607) | (249) | 7,248 | 9,985 | 4,102 | 5,883 | .412089 | 2,987 |

### Partition tests

| P | C&MP growth | BP&C growth | AI-first share | Owner-cash margin | P | D | A | Solvency |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.0% | 12.0% | 4.0% | 26.1% | 0 | 0 | 0 | 0 |
| 2 | 0.0% | 10.0% | 5.0% | 24.8% | 0 | 0 | 0 | 0 |
| 3 | (4.0%) | 9.0% | 5.0% | 23.0% | 0 | 0 | 0 | 0 |
| 4 | (5.0%) | 8.0% | 5.0% | 21.5% | 1 | 0 | 0 | 0 |
| 5 | (4.0%) | 7.0% | 5.0% | 21.1% | 1 | 0 | 0 | 0 |
| 6 | (2.0%) | 6.0% | 5.0% | 21.2% | 1 | 0 | 0 | 0 |
| 7 | 0.0% | 5.0% | 5.0% | 21.6% | 1 | 0 | 0 | 0 |
| 8 | 1.0% | 5.0% | 5.0% | 22.1% | 1 | 0 | 0 | 0 |
| 9 | 2.0% | 4.0% | 5.0% | 22.5% | 1 | 0 | 0 | 0 |
| 10 | 3.0% | 4.0% | 5.0% | 22.9% | 1 | 0 | 0 | 0 |

The professional trigger becomes observable after two consecutive declines at P4. At P10, C&MP remains 9.0% below its prior peak, while BP&C has no structural-decline trigger.

# Outcome D — Document Displacement

Document workflows decline structurally while professional creative and marketing workflows continue growing. BP&C peaks at $7,476m and ends P10 at $6,595m.

### Operating schedule

| P | C&MP | BP&C | Other | Revenue | Growth | Op. margin | Op. income | SBC | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18,891 | 7,476 | 863 | 27,230 | 4.9% | 34.0% | 9,258 | 2,233 | 267 | 2,023 | 6,968 |
| 2 | 19,930 | 7,476 | 837 | 28,243 | 3.7% | 32.5% | 9,179 | 2,344 | 275 | 2,012 | 6,891 |
| 3 | 20,927 | 7,102 | 812 | 28,841 | 2.1% | 31.0% | 8,941 | 2,423 | 282 | 1,965 | 6,693 |
| 4 | 21,869 | 6,676 | 788 | 29,332 | 1.7% | 29.5% | 8,653 | 2,493 | 283 | 1,908 | 6,462 |
| 5 | 22,743 | 6,342 | 764 | 29,850 | 1.8% | 29.0% | 8,656 | 2,567 | 272 | 1,920 | 6,465 |
| 6 | 23,653 | 6,215 | 741 | 30,610 | 2.5% | 29.2% | 8,938 | 2,632 | 260 | 1,996 | 6,682 |
| 7 | 24,599 | 6,215 | 719 | 31,533 | 3.0% | 29.6% | 9,334 | 2,680 | 248 | 2,090 | 6,996 |
| 8 | 25,583 | 6,277 | 698 | 32,558 | 3.2% | 30.0% | 9,767 | 2,735 | 236 | 2,192 | 7,340 |
| 9 | 26,479 | 6,403 | 677 | 33,558 | 3.1% | 30.5% | 10,235 | 2,785 | 223 | 2,303 | 7,710 |
| 10 | 27,405 | 6,595 | 656 | 34,657 | 3.3% | 31.0% | 10,744 | 2,842 | 210 | 2,423 | 8,111 |

### Owner-cash bridge and balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | Invested capital | Debt | Op. equity | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,968 | 817 | 272 | (126) | 82 | (589) | (242) | 7,315 | 14,899 | 6,121 | 8,778 | .915164 | 6,694 |
| 2 | 6,891 | 847 | 282 | (101) | 85 | (581) | (239) | 7,234 | 14,318 | 5,882 | 8,435 | .837526 | 6,059 |
| 3 | 6,693 | 865 | 288 | (60) | 87 | (550) | (226) | 7,017 | 13,768 | 5,656 | 8,111 | .766474 | 5,378 |
| 4 | 6,462 | 909 | 323 | (49) | 88 | (548) | (225) | 6,785 | 13,220 | 5,431 | 7,789 | .701449 | 4,759 |
| 5 | 6,465 | 925 | 328 | (52) | 90 | (559) | (230) | 6,794 | 12,661 | 5,201 | 7,459 | .641941 | 4,361 |
| 6 | 6,682 | 949 | 337 | (76) | 92 | (596) | (245) | 7,033 | 12,064 | 4,956 | 7,108 | .587482 | 4,132 |
| 7 | 6,996 | 946 | 347 | (92) | 95 | (597) | (245) | 7,348 | 11,467 | 4,711 | 6,756 | .537642 | 3,951 |
| 8 | 7,340 | 977 | 358 | (102) | 98 | (623) | (256) | 7,707 | 10,844 | 4,455 | 6,389 | .492031 | 3,792 |
| 9 | 7,710 | 1,007 | 369 | (100) | 101 | (637) | (262) | 8,085 | 10,207 | 4,193 | 6,014 | .450289 | 3,641 |
| 10 | 8,111 | 1,040 | 381 | (110) | 104 | (664) | (273) | 8,503 | 9,543 | 3,920 | 5,622 | .412089 | 3,504 |

### Partition tests

| P | C&MP growth | BP&C growth | AI-first share | Owner-cash margin | P | D | A | Solvency |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6.0% | 3.0% | 4.0% | 26.9% | 0 | 0 | 0 | 0 |
| 2 | 5.5% | 0.0% | 5.0% | 25.6% | 0 | 0 | 0 | 0 |
| 3 | 5.0% | (5.0%) | 6.0% | 24.3% | 0 | 0 | 0 | 0 |
| 4 | 4.5% | (6.0%) | 6.0% | 23.1% | 0 | 1 | 0 | 0 |
| 5 | 4.0% | (5.0%) | 7.0% | 22.8% | 0 | 1 | 0 | 0 |
| 6 | 4.0% | (2.0%) | 7.0% | 23.0% | 0 | 1 | 0 | 0 |
| 7 | 4.0% | 0.0% | 8.0% | 23.3% | 0 | 1 | 0 | 0 |
| 8 | 4.0% | 1.0% | 8.0% | 23.7% | 0 | 1 | 0 | 0 |
| 9 | 3.5% | 2.0% | 8.0% | 24.1% | 0 | 1 | 0 | 0 |
| 10 | 3.5% | 3.0% | 8.0% | 24.5% | 0 | 1 | 0 | 0 |

At P10, BP&C remains 11.8% below its prior peak, while C&MP has no decline trigger.

# Outcome E — Dual Displacement

Both customer groups enter structural decline before stabilizing at lower revenue and margins. Revenue falls to $20,386m by P10 and the owner-cash margin recovers only to 14.7%.

### Operating schedule

| P | C&MP | BP&C | Other | Revenue | Growth | Op. margin | Op. income | SBC | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17,822 | 7,258 | 846 | 25,926 | (0.2%) | 28.0% | 7,259 | 2,204 | 267 | 1,573 | 5,419 |
| 2 | 17,109 | 6,895 | 803 | 24,807 | (4.3%) | 24.0% | 5,954 | 2,233 | 276 | 1,283 | 4,394 |
| 3 | 16,083 | 6,343 | 763 | 23,189 | (6.5%) | 20.0% | 4,638 | 2,203 | 285 | 988 | 3,365 |
| 4 | 15,118 | 5,899 | 725 | 21,742 | (6.2%) | 17.0% | 3,696 | 2,174 | 288 | 777 | 2,631 |
| 5 | 14,513 | 5,604 | 689 | 20,806 | (4.3%) | 15.0% | 3,121 | 2,185 | 279 | 651 | 2,191 |
| 6 | 14,223 | 5,436 | 654 | 20,313 | (2.4%) | 15.0% | 3,047 | 2,133 | 268 | 639 | 2,140 |
| 7 | 14,080 | 5,382 | 622 | 20,084 | (1.1%) | 15.5% | 3,113 | 2,089 | 256 | 657 | 2,200 |
| 8 | 14,080 | 5,382 | 590 | 20,053 | (0.2%) | 16.0% | 3,208 | 2,045 | 244 | 682 | 2,282 |
| 9 | 14,221 | 5,436 | 561 | 20,218 | 0.8% | 17.0% | 3,437 | 2,022 | 232 | 737 | 2,468 |
| 10 | 14,363 | 5,490 | 533 | 20,386 | 0.8% | 18.0% | 3,670 | 1,998 | 220 | 793 | 2,656 |

### Owner-cash bridge and balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | Invested capital | Debt | Op. equity | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,419 | 830 | 233 | 4 | 52 | (540) | (222) | 5,737 | 14,948 | 6,141 | 8,807 | .915164 | 5,250 |
| 2 | 4,394 | 843 | 198 | 112 | 50 | (484) | (199) | 4,679 | 14,464 | 5,942 | 8,522 | .837526 | 3,919 |
| 3 | 3,365 | 835 | 186 | 162 | 46 | (441) | (181) | 3,624 | 14,023 | 5,761 | 8,262 | .766474 | 2,778 |
| 4 | 2,631 | 826 | 174 | 145 | 43 | (464) | (191) | 2,904 | 13,559 | 5,571 | 7,989 | .701449 | 2,037 |
| 5 | 2,191 | 832 | 166 | 94 | 42 | (531) | (218) | 2,504 | 13,029 | 5,353 | 7,676 | .641941 | 1,607 |
| 6 | 2,140 | 813 | 163 | 49 | 41 | (560) | (230) | 2,470 | 12,469 | 5,123 | 7,346 | .587482 | 1,451 |
| 7 | 2,200 | 803 | 161 | 23 | 40 | (580) | (238) | 2,541 | 11,889 | 4,884 | 7,005 | .537642 | 1,366 |
| 8 | 2,282 | 782 | 160 | 3 | 40 | (578) | (238) | 2,623 | 11,311 | 4,647 | 6,664 | .492031 | 1,291 |
| 9 | 2,468 | 768 | 162 | (17) | 40 | (583) | (239) | 2,811 | 10,728 | 4,407 | 6,321 | .450289 | 1,266 |
| 10 | 2,656 | 754 | 163 | (17) | 41 | (567) | (233) | 2,990 | 10,161 | 4,174 | 5,986 | .412089 | 1,232 |

### Partition tests

| P | C&MP growth | BP&C growth | AI-first share | Owner-cash margin | P | D | A | Solvency |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.0% | 0.0% | 3.0% | 22.1% | 0 | 0 | 0 | 0 |
| 2 | (4.0%) | (5.0%) | 3.0% | 18.9% | 0 | 0 | 0 | 0 |
| 3 | (6.0%) | (8.0%) | 3.0% | 15.6% | 1 | 1 | 0 | 0 |
| 4 | (6.0%) | (7.0%) | 3.0% | 13.4% | 1 | 1 | 0 | 0 |
| 5 | (4.0%) | (5.0%) | 3.0% | 12.0% | 1 | 1 | 0 | 0 |
| 6 | (2.0%) | (3.0%) | 3.0% | 12.2% | 1 | 1 | 0 | 0 |
| 7 | (1.0%) | (1.0%) | 3.0% | 12.7% | 1 | 1 | 0 | 0 |
| 8 | 0.0% | 0.0% | 3.0% | 13.1% | 1 | 1 | 0 | 0 |
| 9 | 1.0% | 1.0% | 3.0% | 13.9% | 1 | 1 | 0 | 0 |
| 10 | 1.0% | 1.0% | 3.0% | 14.7% | 1 | 1 | 0 | 0 |

At P10, C&MP is 19.4% and BP&C is 24.4% below their prior peaks, satisfying both final flags.

# Outcome F — Solvency Failure

This path is valued on restructuring rather than as a continuing DCF.

| Period | End date | Revenue indicator | Margin indicator | Owner receipt/(contribution) | Discount factor | PV | Solvency pass |
|---|---|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 18,000 | (10.0%) | (2,000) | .915164 | (1,830) | 0 |
| P2 | 2028-11-09 | 9,000 judgment | (25.0%) judgment | (1,000) | .837526 | (838) | 1 |
| P3–P10 | — | Operations terminate/restructure | — | 0 | — | 0 | 1 |

Common recovery is zero, a labeled judgment. The unfloored equity value is `−$2,667.85m`, or `−$6.85/share`; the common-equity floor produces **$0/share**. Net borrowing, terminal value and excess assets are unavailable to common under this mechanism.

This is strongly contradicted by current evidence: Adobe generated $7.646bn of operating cash in the first nine months of FY2026, had $5.639bn of liquid assets, an undrawn $1.5bn revolver, and senior notes without financial covenants. It remains a 0.5% tail retained from the weigh stage, not a forecast of ordinary deterioration. [Q3 10-Q, cash flows, Note 14 and liquidity section](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

# Terminal economics and valuations

## Terminal schedules

The terminal investment is calculated from P10:

`terminal reinvestment = P10 NOPAT × g / terminal RONIC`.

The terminal balance-sheet incremental return is independently reproduced as change in NOPAT divided by terminal net investment. For A–D both methods produce 9.27%; E produces 7.00%.

| Outcome | Terminal revenue | Margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Terminal owner cash | g | Reinvestment rate | g / rate | Balance-sheet RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 65,317 | 39.8% | 1,633 | 849 | (190) | 7,263 | 6,289 | 2,584 | 16,149 | 3.0% | 32.36% | 9.27% | 9.27% |
| B | 50,157 | 36.3% | 1,354 | 602 | (146) | 5,303 | 4,405 | 1,810 | 11,276 | 3.0% | 32.36% | 9.27% | 9.27% |
| C | 32,396 | 29.0% | 972 | 356 | (79) | 2,598 | 1,903 | 782 | 5,955 | 2.5% | 26.97% | 9.27% | 9.27% |
| D | 35,523 | 31.0% | 1,066 | 391 | (87) | 2,993 | 2,231 | 917 | 7,014 | 2.5% | 26.97% | 9.27% | 9.27% |
| E | 20,590 | 18.0% | 762 | 165 | (20) | 1,021 | 404 | 166 | 2,455 | 1.0% | 14.29% | 7.00% | 7.00% |

The large terminal other-reinvestment amounts are deliberate. Research did not identify a structural moat supporting returns above `r` beyond P10, so the model does not perpetuate Adobe’s historically high accounting return on invested capital. These amounts represent the competitive, acquisition, data/model-right and ecosystem investment necessary to support terminal growth once excess returns have ended. Their size and step-up from P10 are an important model uncertainty.

P10 growth is within two percentage points of terminal growth in every case: A 4.92% versus 3.0%, B 3.91% versus 3.0%, C 3.31% versus 2.5%, D 3.27% versus 2.5%, and E 0.83% versus 1.0%.

## Valuation build and sensitivities

| Outcome | Explicit-period PV | Terminal value | PV terminal | Excess assets | Equity value | Per share | Net borrowing = 0 | r − 100 bp | r + 100 bp | P5 ratios held through P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 85,082 | 257,554 | 106,135 | 2,299 | 193,517 | **496.58** | 454.62 | 590.98 | 427.95 | 543.09 |
| B | 68,258 | 179,842 | 74,111 | 2,299 | 144,668 | **371.23** | 342.58 | 437.88 | 322.62 | 402.32 |
| C | 41,625 | 87,957 | 36,246 | 2,299 | 80,170 | **205.72** | 195.29 | 237.16 | 182.21 | 190.57 |
| D | 46,271 | 103,604 | 42,694 | 2,299 | 91,264 | **234.19** | 221.78 | 271.06 | 206.64 | 219.92 |
| E | 22,198 | 29,689 | 12,235 | 2,299 | 36,732 | **94.26** | 94.07 | 104.20 | 86.39 | 80.65 |
| F | (2,668) | 0 | 0 | 0 | (2,668) unfloored | **0.00 floored** | 0.00 | 0.00 floored | 0.00 floored | Not applicable |

The zero-borrowing sensitivity keeps opening debt and its interest expense but sets every future net-borrowing flow to zero. It is lower in A–D because the base model’s terminal borrowing contribution and declining interest burden outweigh explicit-period debt repayments.

The pre-fade sensitivity holds each outcome’s P5 segment-growth, margin, capex, D&A, SBC and routine-reinvestment ratios through P10; the terminal return constraint remains in force. It raises A and B but lowers C–E because their base paths include post-P5 stabilization or recovery.

## Partition audit

Conditions are tested in this order:

1. Solvency Failure first.
2. Professional and document structural-decline flags.
3. AI Platform if neither decline flag is present and all AI conditions pass at P5 and P10.
4. Workflow Franchise as the residual.

The modeled paths produce:

| Outcome | Solvency | Professional final flag | Document final flag | AI final flag | Assignment |
|---|---:|---:|---:|---:|---|
| A | 0 | 0 | 0 | 1 | A |
| B | 0 | 0 | 0 | 0 | B residual |
| C | 0 | 1 | 0 | 0 | C |
| D | 0 | 0 | 1 | 0 | D |
| E | 0 | 1 | 1 | 0 | E |
| F | 1 | Not reached | Not reached | Not reached | F |

Every pair differs on at least one first-tested condition. Because B captures all non-solvency futures without a structural decline or the complete A test, the outcomes remain jointly exhaustive. No modeled path satisfies another outcome’s complete final tests.

## Remaining limitations

- There was no FY2027 guidance, so most of P1 is an outcome-specific judgment despite being anchored to Q4 guidance and current segment run rates.
- Adobe states that cross-product entitlements can cause revenue to be recognized in either customer group. The C&MP/BP&C distinction is therefore operationally useful but not perfectly fixed.
- The terminal reinvestment required to eliminate unsupported excess returns is much larger than explicit-period routine reinvestment. This is the most consequential terminal judgment.
- The exact Topaz closing consideration and unreported post-Q3 cash flows could change excess assets.
- The model assumes Adobe does not require acquisitions larger than the normalized other-reinvestment allowance during P1–P10. If acquisitions are necessary to produce the forecast growth, owner cash is overstated.
- Constant shares deliberately exclude buyback accretion, even though Adobe continued substantial repurchases.
- No market quote, sell-side estimate, price target or reverse DCF entered any assumption or probability.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | AI Platform | 0.270 | $496.58 |
| B | Workflow Franchise | 0.460 | $371.23 |
| C | Professional Erosion | 0.150 | $205.72 |
| D | Document Displacement | 0.055 | $234.19 |
| E | Dual Displacement | 0.060 | $94.26 |
| F | Solvency Failure | 0.005 | $0.00 |
|  | **Probability-weighted scenario value** | **1.000000000** | **$354.24** |