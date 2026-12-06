# DraftKings Inc. (DKNG) — Refute stage

**Valuation and evidence date:** November 24, 2026  
**Units:** USD millions except per-share figures.  
**Conventions:** **S** = sourced, **D** = derived, **J** = judgment.

The corrected probability-weighted value is **$22.965 per share D**, versus **$22.891** in the model. The **+$0.074** change comes entirely from an omitted finite NOL tax shield in outcome C. Outcomes and probabilities are unchanged. Two additional errors affected sensitivities but not the base valuation.

## Findings

### R1 — unused NOL omitted after period 10

The model correctly rolled federal NOLs through period 10, but then taxed period-11 income at the full 27% rate and assigned no value to any remaining NOL. Outcome C still had **$2,306.829m D** of post-2017 federal NOL after period 10.

DraftKings disclosed **$4.3bn S** of federal NOLs at December 31, 2025, comprising **$0.6bn expiring in 2032–37 and $3.7bn without expiry**. The IRS limits post-2017 NOL deductions to 80% of otherwise taxable income. [DraftKings 2025 Form 10-K, Note 12, F-35](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [IRS 2025 Form 1120 instructions, lines 29a and 30](https://www.irs.gov/instructions/i1120).

I retained the model’s taxable-income proxy, combined 27% tax rate, and 3% terminal growth, but valued the temporary tax saving separately from the full-tax perpetuity:

| Period | Terminal EBT D | NOL used D | Cash-tax saving D | Discount factor D | PV D | Ending NOL D |
|---:|---:|---:|---:|---:|---:|---:|
| 11 | 626.405 | 501.124 | 135.303 | 0.37523570 | 50.771 | 1,805.705 |
| 12 | 645.197 | 516.157 | 139.363 | 0.34324524 | 47.836 | 1,289.547 |
| 13 | 664.553 | 531.642 | 143.543 | 0.31398211 | 45.070 | 757.905 |
| 14 | 684.489 | 547.591 | 147.850 | 0.28721378 | 42.464 | 210.314 |
| 15 | 705.024 | 210.314 | 56.785 | 0.26272757 | 14.919 | — |
| **Total** |  |  |  |  | **201.060** |  |

The correction adds **$201.060m**, or **$0.368661 per outcome-C share**. Weighted at 0.20, it adds **$0.073732 per DKNG share**.

The exact tax benefit remains uncertain because book EBT is only a taxable-income proxy, the 27% combined rate is applied to a federal NOL, and Section 382, interest-deduction rules, tax-basis differences and state-by-state NOLs are not separately modeled. The correction is nevertheless required under the model’s own stated tax conventions.

### R2 — pre-fade sensitivity restored the faded terminal margin

The model held period-3 margins from periods 4–10 but calculated period-11 EBIT using the base period-10 margin. That created an unsupported one-year jump at the terminal boundary. The error is visible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261124T210032Z-62eb/workings/03-model-dcf.ps1:238): the explicit sensitivity changes the ratio index, while terminal EBIT always uses margin index 9.

The corrected sensitivity uses the period-3 margin in both the explicit forecast and perpetuity:

| ID | Held terminal margin | Sensitivity before R2 | Corrected sensitivity | R2 effect |
|---|---:|---:|---:|---:|
| A | 13.0% | $27.884 | $23.016 | $(4.868) |
| B | 13.0% | $34.656 | $25.549 | $(9.107) |
| C | 3.0% | $8.108 after R1 | $3.738 | $(4.370) |
| D | 7.0% | $16.632 after R1 | $10.651 | $(5.981) |

This changes only a diagnostic sensitivity, so its effect on the probability-weighted base value is zero.

### R3 — outcome C’s `R` did not follow sensitivity `r`

Outcome C has no terminal moat, so the model rule requires `R = r`. The base model correctly used 9.32% for both, but its ±100-basis-point sensitivities changed `r` while leaving `R` fixed at 9.32%; see [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261124T210032Z-62eb/workings/03-model-dcf.ps1:244).

After the NOL correction but before fixing this error, outcome C was $10.894 at `r − 100 bp` and $7.767 at `r + 100 bp`. Linking `R` to the changed discount rate produces **$10.868** and **$7.780**, respectively. The base value is unchanged.

### Outcome challenge

The outcome set remains valid:

- A is caused by established sportsbook/iGaming scale converting into cash while Predictions stays ancillary.
- B requires an exchange-liquidity network to emerge.
- C assumes similar broad legal availability but no customer or liquidity captivity.
- D is caused by material legal or regulatory restriction.
- E is the required default/restructuring outcome.

B and C are properly separate because they represent the moat holding versus failing, not merely different numerical tails. D has a distinct legal cause, while E is a different common-equity recovery mechanism.

The evidence remains genuinely two-sided. The CFTC’s proposal is favorable to objectively settled aggregate sports contracts, but adverse circuit decisions and pending Supreme Court proceedings preserve material state-enforcement risk. [CFTC event-contract proposal, pp. 112, 183 and 256–263](https://www.cftc.gov/media/14151/NPRM_PredictionMarkets060926/download); [Ninth Circuit, *KalshiEX v. Assad*, No. 25-7516](https://cdn.ca9.uscourts.gov/datastore/opinions/2026/08/28/25-7516.pdf); [Supreme Court docket 26-299](https://www.supremecourt.gov/docket/docketfiles/html/public/26-299.html).

No outcome has a missing rationale, duplicated cause or sourced contradiction requiring probability changes. The probabilities still sum to exactly 1.00 D.

### Moat and terminal-return challenge

The above-`r` terminal returns survive the challenge:

- **A:** Sportsbook/iGaming comprise nearly all operating revenue, so national marketing scale, licenses, integrated customer data and operating know-how are large enough to carry terminal NOPAT. Management reported four consecutive quarters of sportsbook share improvement and declining adjusted core operating expense, although these are company-defined measures. **`R = 15.84% J/D` remains.**
- **B:** DKeX liquidity is not treated as an existing whole-company moat. It is confined to the outcome in which the network forms. DraftKings reported 1.6m engaged customers, $56.8bn annualized October total volume, an approximately 11.1% take rate and broader market depth, but Robinhood’s **$173m Q3 event-contract revenue S** demonstrates credible rival entry. That uncertainty is housed in B’s 0.20 probability and the separate C outcome. **`R = 20% J` remains**, below the 46.02% Software (Entertainment) benchmark.
- **C:** Scale permits survival but does not protect excess returns. **`R = r`**, including in discount-rate sensitivities.
- **D:** Core scale and state licenses remain in a segment large enough to carry the company even if the DKeX position fails. **`R = 14.27% J/D` remains.**

The January 2026 Damodaran dataset reports after-tax operating margins/ROIC of **15.23%/15.84% for Hotel/Gaming**, **10.26%/14.27% for Entertainment**, and **34.22%/46.02% for Software (Entertainment)**. These are broad benchmarks, not directly comparable operator forecasts. [Damodaran, “Margins and ROC,” relevant industry rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html).

The period-10 margins of 18%, 21%, 8% and 14% remain judgments, but none is contradicted by the cited benchmarks. Flutter’s nine-month U.S. results also illustrate both attainable structural sportsbook economics and competitive leakage: 13.6% structural sportsbook revenue margin but only 4.9% adjusted EBITDA margin during an investment period. [Flutter 2026 Q3 Form 10-Q, U.S. segment KPIs and MD&A](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000059/flut-20260930.htm).

## Corrections and recomputation

The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261124T210032Z-62eb/workings/04-refute-recompute.ps1). It restates the inputs rather than invoking the model script, uses `[decimal]` throughout, and constructs discount factors by repeated division. A known `$100/1.10 = $90.909090909091` calculation passed before the valuations were accepted.

### Trailing baseline

TTM equals FY2025 plus nine months 2026 less nine months 2025. Financial-statement inputs come from DraftKings’ 2025 Form 10-K and September 2026 Form 10-Q. The latter reports nine-month revenue, operating loss and net loss at statement lines 160–173 and D&A, SBC, working-capital movements and investment spending at cash-flow lines 273–300. [DraftKings September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

| Line | Calculation | Recomputed TTM |
|---|---|---:|
| Revenue | 6,054.525 + 4,418.374 − 4,065.332 | **6,407.567 D** |
| Operating income | (15.817) + (555.456) − (167.577) | **(403.696) D** |
| Net income to common | 3.710 − 515.260 + 132.716 | **(378.834) D** |
| D&A | 275.488 + 229.383 − 201.486 | **303.385 D** |
| PPE capex | 15.352 + 55.431 − 11.396 | **59.387 D** |
| Working-capital investment | −(74.300 + 166.109 − 55.117) | **(185.292) D** |
| SBC expense | 339.311 + 233.794 − 236.020 | **337.085 D** |
| Other reinvestment | 155.491 + 115.528 − 97.775 | **173.244 D** |

The negative working-capital investment is a cash release, not recurring owner cash flow. The forecast reverses part of the unusually negative operating balance over time.

The forecast excludes the 2026 convertible-note repurchase gain, investment remeasurements and equity-method gains. It does not automatically normalize away ongoing promotion, advocacy or legal expenses. That treatment held up.

### Constants and market inputs

- **Discount rate:** `r = 4.9100% + 4.4100% = 9.3200% D`. Treasury’s November 24, 2026 nominal 10-year par yield is 4.91%; Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP is 4.41%. [U.S. Treasury daily yield curve, November 24 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran ERP page, November 1, 2026 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **Shares:** `498.291090 + 47.087 = 545.378090m D`. The first figure is current Class A shares at November 4; the second is gross options and RSUs. [Form 10-Q cover and Notes 8/11](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).
- **Excess assets:** `1,100.921 − 300.000 + 46.572 + 16.186 = 863.679 D/J`. The $300m operating minimum remains a judgment. The $16.186m comprises $9.127m equity securities and $7.059m non-current derivatives. The separate $12.908m prediction-market trading assets were correctly left in operations. Form 10-Q Note 6, lines 539–575.
- **Debt share:** `L = 2,236.000 / (2,236.000 + 179.636) = 92.563615% D`. The leverage measure is book-value distorted but follows the model policy. Debt principal and maturities reconcile to $2.236bn in Form 10-Q Note 5, lines 502–516.
- **Cash since the balance sheet:** management reported maintaining cash at approximately $1.1bn through the investment cycle, so there is no sourced post-quarter cash adjustment. [Q3 business update, p. 2](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

### Period 1 and forecast run rate

Period 1 contains 37/365 of FY2026 and 328/365 of FY2027. The FY2026 consolidated starting point is the $6.45bn guidance midpoint. Management’s FY2027 guidance was $7.35–7.75bn total, including $6.7–7.0bn core and $0.65–0.75bn Predictions; departures implement the outcome definitions rather than silently replacing guidance. [Q3 business update, pp. 1–3](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

| ID | FY2027 outcome revenue input J | Period-1 revenue D | Period-1 EBIT margin J | Period-1 owner CF D | Period-10 revenue D | Period-10 margin J |
|---|---:|---:|---:|---:|---:|---:|
| A | 7,100 | 7,034.110 | 6.0% | 320.982 | 11,035.606 | 18.0% |
| B | 7,550 | 7,438.493 | 3.0% | 123.246 | 12,865.391 | 21.0% |
| C | 7,000 | 6,944.247 | (3.0%) | (322.017) | 9,483.311 | 8.0% |
| D | 7,100 | 7,034.110 | 0.0% | (116.757) | 9,682.008 | 14.0% |

### Independently recomputed owner cash flow

SBC remains inside EBIT and is never added back. Each amount below is discounted as period-end cash using repeated division by 1.0932.

| Period ending November 24 | A owner CF | A PV | B owner CF | B PV | C owner CF | C PV | D owner CF | D PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 320.982 | 293.617 | 123.246 | 112.739 | (322.017) | (294.564) | (116.757) | (106.803) |
| 2028 | 602.060 | 503.780 | 509.786 | 426.569 | (151.308) | (126.608) | 137.469 | 115.028 |
| 2029 | 872.420 | 667.770 | 965.132 | 738.734 | 77.068 | 58.989 | 383.716 | 293.705 |
| 2030 | 1,016.244 | 711.540 | 1,233.446 | 863.618 | 164.703 | 115.320 | 503.901 | 352.815 |
| 2031 | 1,165.287 | 746.337 | 1,520.146 | 973.615 | 257.666 | 165.028 | 642.765 | 411.675 |
| 2032 | 1,241.946 | 727.620 | 1,497.542 | 877.367 | 341.379 | 200.004 | 751.950 | 440.546 |
| 2033 | 1,099.748 | 589.380 | 1,519.549 | 814.361 | 390.687 | 209.378 | 864.677 | 463.400 |
| 2034 | 1,183.195 | 580.042 | 1,632.750 | 800.429 | 448.012 | 219.631 | 955.876 | 468.602 |
| 2035 | 1,265.980 | 567.715 | 1,742.629 | 781.463 | 507.864 | 227.746 | 1,000.412 | 448.624 |
| 2036 | 1,348.671 | 553.235 | 1,848.050 | 758.084 | 570.569 | 234.052 | 879.232 | 360.668 |
| **Explicit PV** |  | **5,941.037** |  | **7,146.978** |  | **1,008.977** |  | **3,248.260** |

### Terminal calculations

The period-10 discount factor is **0.410207663685 D**. Every period-11 net investment recomputes as `(g/R) × NOPAT`, not from balance-sheet ROIC.

| ID | `R` | `g/R` | P11 NOPAT | P11 net investment | P11 owner CF | Terminal value | PV terminal | Finite NOL PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 15.84% | 18.9394% | 1,493.581 | 282.875 | 1,372.893 | 21,722.997 | 8,910.940 | — |
| B | 20.00% | 15.0000% | 2,031.432 | 304.715 | 1,886.462 | 29,849.084 | 12,244.323 | — |
| C | 9.32% | 32.1888% | 570.440 | 183.618 | 443.621 | 7,019.317 | 2,879.378 | 201.060 |
| D | 14.27% | 21.0231% | 1,019.186 | 214.265 | 893.689 | 14,140.654 | 5,800.605 | — |

The corrected equity bridges are:

- **A:** 5,941.037 + 8,910.940 + 863.679 = **15,715.656**, or **$28.816/share D**.
- **B:** 7,146.978 + 12,244.323 + 863.679 = **20,254.980**, or **$37.139/share D**.
- **C:** 1,008.977 + 2,879.378 + 201.060 + 863.679 = **4,953.093**, or **$9.082/share D**.
- **D:** 3,248.260 + 5,800.605 + 863.679 = **9,912.544**, or **$18.176/share D**.

### Operating balance sheets

Every annual balance sheet and investment roll closes with a maximum absolute error below $0.000001m. Period-10 balances are:

| ID | Operating NWC | Long-lived assets | Other net operating assets | Operating IC | Debt | Owner operating capital |
|---|---:|---:|---:|---:|---:|---:|
| A | (110.356) | 1,684.639 | 190.621 | 1,764.904 | 2,433.111 | (668.207) |
| B | (257.308) | 2,429.271 | 190.621 | 2,362.584 | 2,986.345 | (623.762) |
| C | 94.833 | 1,835.887 | 190.621 | 2,121.341 | 2,763.043 | (641.701) |
| D | 96.820 | 1,738.903 | 190.621 | 2,026.344 | 2,675.110 | (648.766) |

The negative owner operating-capital residual follows from the required book-leverage convention. It is not an independent claim about market equity value.

### Restructuring recovery

The independent recovery calculation reproduced the model:

- Asset recovery: `1,100.921 cash + 557.020 reserved cash + 11.402 restricted cash + 80% of receivables + 10% of prepaids + 40% of PPE + 20% of intangibles + 5% of goodwill + 70% of equity-method investments + 30% of other assets = $2,102.183m D/J`.
- Claims: `$2,236.000m debt + $2,238.280m other recorded claims = $4,474.280m D`.
- Unfloored common recovery: **$(2,372.097)m**, or **$(4.349) per share D**.
- Floored recovery: **$0.000 per share**.

Professional and administrative costs remain omitted, so the calculation is favorable to common equity.

### Unchanged limitations

- The 92.56% debt share is policy, not evidence that lenders would supply that proportion. The corrected no-borrowing sensitivity remains the relevant countercheck.
- The $300m minimum operating cash, book value of equity-method investments and absence of trapped-cash data remain judgments not disproved by available evidence.
- State NOLs and federal/state tax credits are not valued because DraftKings does not publish the jurisdictional income, expiry and limitation schedule necessary to establish utilization. This may understate value, but an evidence-based correction cannot be calculated.
- The share count is intentionally held constant despite future awards, repurchases or forfeitures.
- Outcome margins, segment splits and mature working-capital ratios remain judgments because DraftKings reports one operating segment and blends Predictions into Sports revenue.
- The valuation date and evidence cutoff are the same day. There is therefore no post-valuation-date interval to incorporate; DraftKings’ latest financial filing through the cutoff is its November 6, 2026 Form 10-Q.

## Source register

All sources were retrieved November 24, 2026.

- **SEC / DraftKings Inc.,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), accession 0001883685-26-000041. Exact locations: cover; financial statements pp. 2–5; Notes 5–8 and 11–13; MD&A pp. 38–50.
- **SEC / DraftKings Inc.,** [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), accession 0001883685-26-000013. Exact locations: financial statements F-1–F-5; Note 12, F-34–F-35.
- **DraftKings Inc.,** [Q3 2026 Business Update](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf), November 5, 2026. Exact locations: pp. 1–3, Predictions economics, liquidity, core performance and FY2026/FY2027 guidance.
- **U.S. Department of the Treasury,** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). Exact location: November 24, 2026 row, 10-year column.
- **Aswath Damodaran / NYU Stern,** [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Exact location: November 1, 2026 trailing-12-month adjusted-payout implied ERP.
- **Aswath Damodaran / NYU Stern,** [Margins and ROC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html), January 2026. Exact locations: Entertainment, Hotel/Gaming and Software (Entertainment) rows.
- **Internal Revenue Service,** [2025 Instructions for Form 1120](https://www.irs.gov/instructions/i1120). Exact locations: line 29a NOL deduction and line 30, post-2017 80% limitation.
- **Commodity Futures Trading Commission,** [Event Contracts NPRM](https://www.cftc.gov/media/14151/NPRM_PredictionMarkets060926/download), June 10, 2026. Exact locations: pp. 112, 183 and 256–263.
- **SEC / Robinhood Markets Inc.,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1783879/000178387926000167/hood-20260930.htm). Exact locations: event-contract revenue table and event-contract litigation/risk disclosures.
- **SEC / Flutter Entertainment plc,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000059/flut-20260930.htm). Exact location: U.S. segment KPIs and MD&A.
- **U.S. Court of Appeals for the Ninth Circuit,** [*KalshiEX LLC v. Assad*, No. 25-7516](https://cdn.ca9.uscourts.gov/datastore/opinions/2026/08/28/25-7516.pdf), August 28, 2026. Exact location: opinion summary and conclusion.
- **Supreme Court of the United States,** [docket 26-299](https://www.supremecourt.gov/docket/docketfiles/html/public/26-299.html). Exact location: entries through October 30, 2026.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Outcome C retained $2,306.829m of post-2017 NOL at P10, but terminal tax ignored it; DraftKings 2025 Form 10-K Note 12 and IRS Form 1120 instructions establish the carryforward and 80% limit. | Confirmed — applied | **+$0.074/share** |
| R2 | Calculation error | The ratios-held sensitivity used the P3 margin through P10 but restored the base P10 margin in P11; model script lines 166 and 238. | Confirmed — applied | $0.000 |
| R3 | Calculation error | C has no terminal moat and therefore `R = r`, but the ±100 bp sensitivities changed `r` without changing `R`; model script lines 244 and 277–278. | Confirmed — applied | $0.000 |
| R4 | Assumption | The objection that outcomes overlap or omit a supported alternative fails: A–D have distinct causes, B/C separate moat success from failure, and E is the required recovery outcome; CFTC proposal, court record and issuer filings. | Rejected | — |
| R5 | Assumption | The objection that above-`r` terminal returns lack qualifying moats fails: A/D rely on current core scale and licenses, B confines an emerging network to that outcome, and C uses `R = r`; DKNG update, Robinhood 10-Q and Damodaran benchmarks. | Rejected | — |
| R6 | Assumption | The objection that period-10 margins contradict available benchmarks fails; the margins remain judgments but fall at or below the cited broad pre-tax-equivalent benchmarks, and the sensitivity error is separately corrected. | Rejected | — |
| R7 | Assumption | The objection that financing or excess assets are demonstrably misstated is unsupported; the leverage convention is policy, cash was maintained near $1.1bn, and prediction-market trading assets were correctly retained in operations, though the $300m minimum remains a judgment. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Core compounding | $28.816 | **$28.816** |
| B — Exchange breakout | $37.139 | **$37.139** |
| C — Promotional treadmill | $8.713 | **$9.082** |
| D — Regulatory reset | $18.176 | **$18.176** |
| E — Balance-sheet restructuring | $0.000 | **$0.000** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $34.341 | $24.811 | $25.548 | **$23.016** |
| B | $44.684 | $31.682 | $33.350 | **$25.549** |
| C | **$10.868** | **$7.780** | **$6.709** | **$3.738** |
| D | $21.770 | $15.572 | $15.470 | **$10.651** |
| E | $0.000 | $0.000 | $0.000 | $0.000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core compounding | 0.35 J | $28.816 D |
| B | Exchange breakout | 0.20 J | $37.139 D |
| C | Promotional treadmill | 0.20 J | **$9.082 D** |
| D | Regulatory reset | 0.20 J | $18.176 D |
| E | Balance-sheet restructuring | 0.05 J | $0.000 D |
| — | **Corrected probability-weighted fair value** | **1.00** | **$22.965 D** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | C | 0.20 → 0.20 | Base value **$8.71 → $9.08** |
| R2 | A | 0.35 → 0.35 | Ratios-held sensitivity **$27.88 → $23.02**; base unchanged |
| R2 | B | 0.20 → 0.20 | Ratios-held sensitivity **$34.66 → $25.55**; base unchanged |
| R2 | C | 0.20 → 0.20 | Ratios-held sensitivity after R1 **$8.11 → $3.74**; base unchanged |
| R2 | D | 0.20 → 0.20 | Ratios-held sensitivity after R1 **$16.63 → $10.65**; base unchanged |
| R3 | C | 0.20 → 0.20 | `r−100 bp` **$10.89 → $10.87**; `r+100 bp` **$7.77 → $7.78**; base unchanged |