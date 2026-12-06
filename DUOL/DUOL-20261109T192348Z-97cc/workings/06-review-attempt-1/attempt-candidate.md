# Duolingo, Inc. — Review stage

**Valuation date:** November 9, 2026  
**Security:** Duolingo, Inc. Class A common stock, ticker DUOL, Nasdaq

## Review finding and correction

The refute-stage correction was directionally correct: the DCF retained required operating cash but omitted its interest income. However, its interest-allocation denominator included the $1.4 million Level 3 SAFE even though:

- the excess-assets calculation had already excluded that SAFE; and
- Duolingo identifies interest income as arising from cash, money-market funds and marketable securities, while presenting the SAFE separately as an equity security.

The corrected interest-bearing pool is therefore:

`$1,482.597m total fair value − $1.400m SAFE = $1,481.197m`

This leaves exactly the modeled operating balance:

`$1,481.197m − $1,331.197m excess assets = $150.000m operating cash`

Correct annual after-tax operating-cash income:

`$47.664m × ($150.000m / $1,481.197m) × 76% = $3.668449m`

Correct level-perpetuity and per-share value:

`$3.668449m / 9.27% = $39.573347m`

`$39.573347m / 50.778260m shares = $0.779336/share`

The refute stage used $0.785867 per share, so the correction is **−$0.006531 per share for O1–O5**. Weighted across their 99.5% probability, the effect is **−$0.006498 per share**, changing the rounded weighted value from **$118.07 to $118.06**.

Primary evidence: Duolingo, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), statement of operations and “Interest Income,” pp. 7 and 30; fair-value classifications and SAFE, Note 3, pp. 14–15. Retrieved November 9, 2026, approximately 14:10–14:38 CST.

## Outcome recomputation

Every going-concern DCF was rerun from its revenue, margin, reinvestment, working-capital, timing, discounting and terminal drivers. The common period-10 discount factor reproduced as `1.0927^10 = 2.426662790`. Balance-sheet roll errors remained zero.

| Outcome | P1 revenue | P10 owner cash | Explicit PV | Terminal value / PV | DCF before cash interest | Final exact value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $1,417.518m | $695.494m | $2,476.471m | $11,401.023m / $4,698.231m | $167.510640 | **$168.289977** |
| O2 | 1,386.107 | 526.949 | 2,014.428 | 8,637.429 / 3,559.386 | 135.983601 | **136.762937** |
| O3 | 1,333.754 | 274.063 | 1,218.937 | 4,267.856 / 1,758.735 | 84.856572 | **85.635909** |
| O4 | 1,312.813 | 31.755 | 101.280 | 721.085 / 297.151 | 34.062369 | **34.841705** |
| O5 | 1,281.402 | 82.520 | 197.105 | 1,109.684 / 457.288 | 39.103164 | **39.882500** |
| O6 | — | — | — | Common recovery remains zero | $0.000000 | **$0.000000** |

No annual schedule is reprinted because the period-by-period operating schedules did not change. Both R1 and V1 concern the separately added, constant operating-cash interest stream.

The reproducible review calculation and JSON checks are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261109T192348Z-97cc/workings/06-review-final.ps1).

## Baseline and applied-finding checks

The SAFE-denominator correction also slightly changes the excess-interest allocation:

`$47.664m × ($1,331.197m / $1,481.197m) × 76% = $32.556191m`

Thus corrected TTM owner cash remains $195.100 million before excess-asset income, but becomes:

`$195.100m − $32.556191m = $162.543809m`, reported as **$162.544 million** after the excess-interest adjustment.

The other applied findings reproduced:

- **R2:** `−$4.031m + $4.722m − (−$1.513m) = +$2.204m` noncurrent operating cash source. TTM owner cash before excess-interest adjustment remains $195.100 million. Duolingo, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), consolidated cash flows, pp. 84–85; [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), cash flows, p. 10. Retrieved November 9, 2026, approximately 14:10–14:38 CST.

- **R3:** the $11.4 million performance-bonus normalization reproduces as `$11.4m × 76% = $8.664m`. It remains a disclosure correction with no DCF effect because it was already excluded from the modeled comparator. Duolingo, Inc., [Q3 FY2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm), pp. 9–10. Retrieved November 9, 2026, approximately 14:10–14:38 CST.

- **R8:** “Income-tax expense” remains the correct schedule label. The filing distinguishes $32.702 million of tax expense, $23.727 million of deferred tax and $3.552 million of cash taxes paid for nine months of 2026. [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm), statement of operations, cash flows and income-tax disclosure, pp. 7, 10 and related tax note. Retrieved November 9, 2026, approximately 14:10–14:38 CST.

The compare stage applied no changes, so it created no additional schedule or valuation requiring correction.

## Probability, partition and JSON checks

The probabilities total exactly `1.000000000`.

The ordered partition remains:

1. O6 if a solvency-loss condition occurs.
2. O5 if a company-specific trust-fracture condition occurs.
3. O4 if the external-AI substitution condition occurs and the future was not already assigned.
4. O1 if material platform expansion occurs.
5. O2 if the language-compounding tests pass.
6. O3 as the residual.

The schedules reproduce O1’s platform test in period 6, O2’s period 1–5 and period 6–10 compounding tests, and the O4/O5 impairment tests in period 3. The internal-versus-external causal condition and ordered assignment separate O5 from O4. All 15 outcome pairs are therefore exclusive under first-match assignment, while residual O3 makes the set exhaustive.

One previously identified limitation remains: O4’s formal rule requires declining core-language usage, but the schedule substitutes aggregate engagement because Duolingo does not disclose core-language DAU. That limitation does not establish a supported value or probability correction.

The final JSON parses successfully, has six unique IDs, uses numeric probabilities and values, and matches the final table to the cent.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1 | 23.0% → 23.0% | $168.30 ($168.296508 exact) → **$168.29 ($168.289977 exact)** |
| V1 | O2 | 39.0% → 39.0% | $136.77 ($136.769468 exact) → **$136.76 ($136.762937 exact)** |
| V1 | O3 | 25.0% → 25.0% | $85.64 ($85.642440 exact) → **$85.64 ($85.635909 exact)** |
| V1 | O4 | 7.5% → 7.5% | $34.85 ($34.848236 exact) → **$34.84 ($34.841705 exact)** |
| V1 | O5 | 5.0% → 5.0% | $39.89 ($39.889031 exact) → **$39.88 ($39.882500 exact)** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning platform | 23.0% | $168.29 |
| O2 | Language compounder | 39.0% | $136.76 |
| O3 | Mature utility | 25.0% | $85.64 |
| O4 | AI substitution | 7.5% | $34.84 |
| O5 | Trust fracture | 5.0% | $39.88 |
| O6 | Solvency loss | 0.5% | $0.00 |

**Weighted fair value: $118.06 per share.** Exact weighted value is $118.060470; weighting the displayed values gives $118.060100.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The refute-stage interest allocation excluded the $1.4m SAFE from excess assets but retained it in the interest-bearing denominator. The September 2026 Form 10-Q, Note 3, classifies the SAFE separately from the cash, money-market and marketable-securities pool identified as producing interest income. Correct denominator: $1,482.597m − $1.400m = $1,481.197m. | Confirmed | Yes | O1–O5 **−$0.006531 each**; O6 $0. Weighted **−$0.006498**, changing $118.07 to **$118.06** |
| V2 | Assumption | O4’s partition rule requires declining core-language usage, while its schedule tests aggregate engagement. Duolingo’s recorded filings and shareholder letter disclose aggregate DAU but not core-language DAU. The ordered conceptual partition remains exclusive and exhaustive, but O4’s numerical test cannot be fully demonstrated. | Confirmed | No | Cannot compute: the missing subject-level engagement series prevents a supported schedule, probability or value adjustment |

```json
[
  {"id":"O1","name":"Learning platform","description":"Non-language subjects or credentials become material while rapid revenue growth and wider owner-cash margins turn Duolingo into a broader learning platform.","probability":0.23,"fair_value":168.29},
  {"id":"O2","name":"Language compounder","description":"Core language subscriptions remain the economic engine, with sustained bookings and paid-subscriber compounding and expanding owner-cash margins.","probability":0.39,"fair_value":136.76},
  {"id":"O3","name":"Mature utility","description":"Duolingo remains useful and profitable but matures into slower growth without material platform expansion or sustained impairment.","probability":0.25,"fair_value":85.64},
  {"id":"O4","name":"AI substitution","description":"General AI tutoring and translation substitute for specialized language learning, causing a multi-year contraction before partial stabilization.","probability":0.075,"fair_value":34.84},
  {"id":"O5","name":"Trust fracture","description":"A company-specific product, monetization, privacy, security, content-quality, or distribution failure damages trust, causing engagement and subscription declines before partial recovery.","probability":0.05,"fair_value":39.88},
  {"id":"O6","name":"Solvency loss","description":"Bankruptcy, liquidation, coercive restructuring, a going-concern warning, or financing-driven permanent cessation leaves common equity with zero recovery.","probability":0.005,"fair_value":0.00}
]
```