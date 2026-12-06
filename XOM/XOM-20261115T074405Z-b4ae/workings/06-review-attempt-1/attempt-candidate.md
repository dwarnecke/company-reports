# Review — Exxon Mobil (XOM)

No Review-stage correction is required. Independent recomputation exactly reproduced the Refute-stage values, all operating balance sheets balanced, the probabilities sum to one, and the final JSON parses and matches the outcome table.

Labels: **[S]** sourced fact; **[D]** derived or independently recomputed amount; **[J]** judgment retained from an earlier stage.

## Constants and timing

- **[S] Valuation date:** November 15, 2026 CST, from `Get-Date`.
- **[D] Equity hurdle:** `r = 5.15% + 4.41% = 9.56%`.
  - **[S]** 5.15% Treasury 10-year nominal par yield, November 13, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, row 11/13/2026, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
  - **[S]** 4.41% implied U.S. ERP, trailing-12-month adjusted payout, November 1, 2026. [NYU Stern, Damodaran Online, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- **[S] Diluted shares:** 4,079.222444 million, held constant. [ExxonMobil, Q3 2026 Form 10-Q, cover and Note 2, pp. 1 and 8](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm).
- **[S/D/J] Excess assets:** $4,153 million: $12,153 million cash less the retained $8,000 million minimum operating-cash judgment.
- **[D] Debt share:** `L = $34,250m ÷ $302,617m = 11.3179365%`.
- Schedules below are USD millions except per-share values.

Periods end annually from November 15, 2027 through November 15, 2036. Repeated-decimal discount factors for periods 1–10 are:

`1.095600; 1.200339360; 1.315091803; 1.440814579; 1.578556453; 1.729466450; 1.894803442; 2.075946652; 2.274407151; 2.491840475`.

Terminal owner cash is grown from period 10 at the outcome-specific terminal growth rate and capitalized at period 10 using `terminal owner cash ÷ (r − g)`.

## Applied-finding verification

The sources were reopened on November 15, 2026, between 03:34 and 03:37 CST.

### R1 — Cash-capex classification

Confirmed. ExxonMobil defines cash capex as a composite that already includes PP&E additions and investments and advances. Treating cash capex as PP&E capex and then deducting investments separately double-counted reinvestment.

- **[S]** Nine months ended September 30, 2026: PP&E additions $20,175 million, additional investments and advances $1,579 million, other investing activities negative $1,431 million, and excluded advances negative $347 million produce $19,976 million cash capex. [Q3 2026 Form 10-Q, pp. 22–23, “Cash Capital Expenditures”](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm).
- **[S]** The equivalent 2025 reconciliation is $28,358 million PP&E additions plus $4,133 million investments and advances, less $3,406 million other investing activities and $88 million noncontrolling-interest project inflows, producing $28,997 million cash capex. [2025 Form 10-K, p. 35, “Cash Capital Expenditures”](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0000034088-26-000045/xom-20251231.htm).

The independently reproduced per-share effects were:

| Outcome | R1 effect |
|---|---:|
| O1 | +$0.332944 |
| O2 | +$0.911322 |
| O3 | +$0.292230 |
| O4 | +$0.616584 |
| O5 | +$1.026259 |
| **Probability-weighted** | **+$0.455962** |

### R2 — O2 terminal-capital fade

Confirmed. The disclosed recovery technology remains prospective evidence of product merit, not an established structural moat supporting the original terminal capital efficiency.

- **[S]** Management describes “early results” of approximately 20% additional recovery from lightweight proppant and a future objective of doubling resource recovery. [ExxonMobil, “ExxonMobil raises 2030 plan,” December 9, 2025, Upstream section](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation).
- **[S]** ExxonMobil reports more than 8,000 active patents but states that no segment depends materially on an individual patent, trade secret, licence, or concession. [2025 Form 10-K, p. 2, Item 1](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0000034088-26-000045/xom-20251231.htm).

Holding O2 PP&E capex at 8% of revenue through the terminal year reduced O2 by **$7.800599 per share** and the weighted value by **$0.936072 per share**.

### R3 — NCI/RONIC alignment

Confirmed. Consolidated invested capital includes noncontrolling-interest equity, so consolidated NOPAT must not deduct the corresponding NCI earnings before calculating RONIC.

- **[S]** Q3 2026 net income including NCI was $16,022 million, NCI income was $609 million, and net income attributable to ExxonMobil was $15,413 million.
- **[S]** ExxonMobil equity was $265,789 million, NCI equity was $6,731 million, and total equity was $272,520 million. [Q3 2026 Form 10-Q, pp. 3 and 5](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm).

Corrected terminal RONIC is 18.4197% for O1, 19.6564% for O2, 13.4268% for O3, and 8.4658% for O4. R3 remains a diagnostic correction with an exact **$0.00** valuation effect.

## Changed owner-cash schedules

R1 changed every outcome’s owner-cash schedule; R2 additionally changed O2’s late-period and terminal capital schedule. No baseline revenue or income figure was changed.

| Period ending | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| 2027-11-15 | 41,009.547 | 42,947.170 | 32,861.186 | 17,434.996 | 15,803.045 |
| 2028-11-15 | 43,582.041 | 48,937.205 | 32,995.191 | 20,019.396 | 13,442.711 |
| 2029-11-15 | 46,425.115 | 54,499.657 | 34,267.425 | 19,762.646 | 13,182.503 |
| 2030-11-15 | 48,497.561 | 60,274.314 | 35,314.981 | 19,541.429 | 12,936.915 |
| 2031-11-15 | 49,872.576 | 66,181.048 | 36,102.794 | 19,443.624 | 12,810.145 |
| 2032-11-15 | 50,513.741 | 71,638.968 | 36,632.855 | 19,447.743 | 12,809.197 |
| 2033-11-15 | 50,769.827 | 76,821.168 | 36,917.463 | 19,495.381 | 12,924.093 |
| 2034-11-15 | 50,288.139 | 82,733.667 | 35,511.278 | 20,275.141 | 11,749.011 |
| 2035-11-15 | 50,354.780 | 88,333.962 | 34,334.024 | 21,225.073 | 10,657.989 |
| 2036-11-15 | 50,652.500 | 93,506.460 | 33,380.883 | 22,367.720 | 9,638.560 |

### O2 capital schedule changed by R2

| Period | Revenue | PP&E capex | Capex/revenue | Owner cash |
|---|---:|---:|---:|---:|
| 2034-11-15 | 620,186.841 | 49,614.947 | 8.00% | 82,733.667 |
| 2035-11-15 | 641,955.023 | 51,356.402 | 8.00% | 88,333.962 |
| 2036-11-15 | 662,227.873 | 52,978.230 | 8.00% | 93,506.460 |
| Terminal | 680,439.140 | 54,435.131 | 8.00% | 96,120.516 |

## Terminal bridge

| ID | `g` | Revenue | Net income | D&A | PP&E capex | Working capital | Other reinvestment | Net borrowing | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.50% | 555,060.179 | 59,317.454 | 36,078.912 | (43,528.283) | (338.451) | (555.060) | 944.242 | 51,918.813 |
| O2 | 2.75% | 680,439.140 | 110,133.687 | 40,826.348 | (54,435.131) | (491.704) | (1,701.098) | 1,788.413 | 96,120.516 |
| O3 | 2.00% | 479,578.202 | 39,531.829 | 33,570.474 | (39,057.747) | (216.280) | (479.578) | 699.803 | 34,048.501 |
| O4 | 1.00% | 401,384.085 | 25,473.724 | 30,103.806 | (32,632.688) | (119.223) | (602.076) | 367.853 | 22,591.397 |
| O5 | 0.00% | 281,592.027 | 9,638.560 | 22,527.362 | (21,964.178) | — | (563.184) | — | 9,638.560 |

Rounded displayed components can differ from owner cash by $0.001 million; the full-precision script bridges exactly.

## Independent valuation reconciliation

| Outcome | PV periods 1–10 | PV terminal value | Excess assets | Earlier corrected value | Independent value | Difference |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 296,987.870 | 295,120.799 | 4,153 | $146.170423 | $146.170423 | $0.000000 |
| O2 | 403,351.833 | 566,433.259 | 4,153 | $238.755818 | $238.755818 | $0.000000 |
| O3 | 217,183.329 | 180,740.700 | 4,153 | $98.567076 | $98.567076 | $0.000000 |
| O4 | 123,108.473 | 105,912.955 | 4,153 | $57.161489 | $57.161489 | $0.000000 |
| O5 | 81,182.147 | 40,460.758 | 4,153 | $30.838207 | $30.838207 | $0.000000 |

The maximum operating-balance-sheet residual was exactly zero. The probability sum is exactly `1.000000000000`.

The exact-value weighted result is:

`0.44×146.170422740311 + 0.12×238.755818150718 + 0.27×98.567076107187 + 0.13×57.161488936841 + 0.04×30.838206566607 = 128.243316557217`

Using the displayed two-decimal outcome values produces $128.2443. Both round to **$128.24**.

The Refute change log contains O1–O5 for R1, O2 for R2, and the unchanged diagnostic values for R3. Compare adopted no discrepancy and therefore changed no outcome. The final JSON parses as five objects, contains exactly `name`, `probability`, and `fair_value`, and repeats the displayed outcome table.

The reproducible Review calculation is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261115T074405Z-b4ae/workings/06-review-final-check.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core delivery | 44% | $146.17 |
| O2 | Technology breakout | 12% | $238.76 |
| O3 | Mature harvest | 27% | $98.57 |
| O4 | Execution drag | 13% | $57.16 |
| O5 | Demand reset | 4% | $30.84 |

**Weighted fair value: $128.24 per share**

**Ledger:** No V-series findings. No arithmetic, transcription, formula, source-support, table, change-log, or JSON inconsistency was found, so no Review change was applied.

```json
[
  {"name": "Core delivery", "probability": 0.44, "fair_value": 146.17},
  {"name": "Technology breakout", "probability": 0.12, "fair_value": 238.76},
  {"name": "Mature harvest", "probability": 0.27, "fair_value": 98.57},
  {"name": "Execution drag", "probability": 0.13, "fair_value": 57.16},
  {"name": "Demand reset", "probability": 0.04, "fair_value": 30.84}
]
```