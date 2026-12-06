# OPEN refute

**Conclusion:** Four calculation errors are confirmed and applied. The outcome structure, moats, probabilities, discount rate and operating assumptions survive review. Corrected probability-weighted value is **$1.132 per share**, versus $0.981 modeled.

All dollar figures are USD millions unless stated otherwise. `S` = sourced, `D` = derived, `J` = judgment. Sources were retrieved November 24, 2026. Recomputations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261124T210030Z-d6bc/workings/04-refute-recompute.ps1).

## Findings and evidence

### R1 — Interest-payable classification

The model stated that the filing did not disaggregate the $6 million interest payable and classified all of it as financing. The filing does disaggregate it: $4 million belongs to inventory-financing VIEs. Therefore:

- Operating NWC changes from `2,568 + 14 + 30 + 98 − 71 − 2,364 = $275` to `… − 4 = $271`.
- Financing interest payable changes from $6 million to $2 million.
- Before correcting convertible principal, financing debt changes from $704 million to $700 million.

This is confirmed by the balance-sheet footnotes and VIE/non-VIE table in the [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), condensed balance sheet footnotes on page 3 and VIE table on pages 47–48. **Confirmed and applied.**

### R2 — Convertible carrying value and noncash interest

The model used the convertibles’ $698 million carrying amount and 1.2139% effective-interest rate but did not:

- Accrete the $14 million debt discount to principal;
- Add the noncash discount amortization back to owner cash flow; or
- Refinance the $712 million principal claim at maturity.

That combination understated the refinancing claim while charging noncash interest as cash.

The filing reports:

- 2030-A: $62 million principal, $59 million carrying amount, 7.00% cash coupon and 9.48% effective rate.
- 2030-B: $650 million principal, $639 million carrying amount, zero cash coupon and 0.45% effective rate.
- Total: $712 million principal, $698 million carrying amount and $14 million unamortized discount and issuance costs.

The correction uses financing debt of `$712 principal + $2 non-VIE interest payable = $714`, a weighted cash coupon of `$4.34 / $714 = 0.607843%` through P3, and the model’s unchanged 7% refinancing rate from P4. Corrected `L = 714 / (714 + 592) = 0.5467075038`. Source: [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), Note 5, pages 19–21. **Confirmed and applied.**

### R3 — Tax benefit in the held-ratios sensitivity

The model correctly gave forecast losses no tax benefit, reflecting Opendoor’s full valuation allowance, but its terminal formula unconditionally multiplied P11 pretax income by 75%. In O2’s held-ratios sensitivity, P11 pretax income is negative, so the formula created a tax benefit.

Setting tax to zero when terminal pretax income is negative changes that sensitivity, before the denominator correction, from an unfloored **$(0.764)** to **$(0.801)** per share. The base outcome is unaffected. The final sensitivity after all corrections is $(0.922). **Confirmed and applied.**

### R4 — Convertible claim counted as both debt and equity

The model assumed the convertibles remain debt and are refinanced in P4, but also included their full conversion shares in the denominator. That counts the same claims as debt in enterprise-to-equity cash flow and again as equity dilution.

The gross denominator included:

- 2030-A shares: `62 × 637.105 / 1,000 = 39.500510 million`.
- 2030-B shares: `650 × 212.2466 / 1,000 = 137.960290 million`.

Because the forecast assumes refinancing rather than conversion, those 177.460800 million shares are removed:

`1,346.426719 − 39.500510 − 137.960290 = 1,168.965919 million shares`.

All other potential RSUs, options, warrants and ESPP shares remain in the constant denominator. This remains conservative and is not represented as a GAAP diluted count. The filing says the 2030-B shares assume full share settlement even though settlement may be in cash, shares or both, and separately describes capped calls covering approximately 138 million shares. Source: [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), Note 5 pages 20–21 and Note 13 pages 26–27. **Confirmed and applied.**

### R5 — ROAD Act probability objection

An initial objection that the resale exception did not exist was rejected after checking the complete primary record. Opendoor’s filing describes a statutory exception for specified homes newly constructed, renovated or converted from rental use for sale. Treasury’s rulemaking is phased and expressly leaves other statutory categories for subsequent rules.

The proposal nevertheless interprets covered business activity broadly enough to include holding homes for resale, while its temporary-holding exclusion requires a different bona fide business and no regular or continuing home-investment strategy. Whether Opendoor’s purchases satisfy the statutory sale exception therefore remains genuinely unresolved, exactly as O3 assumes. Sources: [Treasury’s ROAD Act proposed rule](https://public-inspection.federalregister.gov/2026-21675.pdf), pages 1–3 and 61–68; [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), Part II, Item 1A, pages 54–55. **Rejected; probabilities unchanged.**

### R6 — Outcome structure

No missing alternative or impermissible bull/bear split was established:

- O1 and O2 have different causes: the current data/scale barriers protect returns in O1 and fail in O2.
- O3 is a change in business architecture caused by legal or capital constraints on principal ownership.
- O4 requires funding failure; restructuring, default and liquidation are recovery variants of that cause.
- Housing recovery and recession properly remain conditions rather than outcomes.
- Strategic acquisition does not establish a distinct operating path.

Zillow’s shutdown shows that data and funnel scale do not guarantee stable inventory economics, while Offerpad demonstrates that a comparable cash-offer service can persist without protected returns or consolidated profitability. Sources: [Zillow 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1617640/000161764022000013/z-20211231.htm), Item 7 and Note 22; [Offerpad Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1825024/000119312526443850/opad-20260930.htm), statements of operations, business overview and financing disclosures. **Rejected; outcomes and probabilities unchanged.**

### R7 — Moat and terminal return

The objection that O1 must use `R = r` is rejected. The underlying assets exist today: proprietary transaction, inspection, repair and resale data integrated into national pricing and operating systems, plus national fulfillment and financing relationships. Their ability to protect returns is unproven, which is why research classified them as outcome-dependent and why O2 explicitly models their failure.

O1’s `R = 14%` is below the cited Carvana proxy:

- Nine-month operating margin: `1,975 / 21,848 = 9.04%`.
- Annualized after-tax return proxy: `(1,975 × 4/3 × 79%) / (71 + 283 + 4,874 + 5,653 − 3,049) = 26.56%`.

The proxy uses end-period book capital and is not a clean home-market comparator, but the 14% assumption is labeled judgment and materially haircuts it. Source: [Carvana Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1690820/000169082026000067/cvna-20260930.htm), balance sheet and nine-month statement of operations. Setting O1 to `R = r` would reduce its corrected value from $4.483 to $4.202, but the evidence does not justify removing the explicitly conditional moat-holds outcome. **Rejected.**

### R8 — Period 1 and excess cash

Management’s Q4 floor remains correctly calendarized:

- Q4 revenue floor: `$736 × 1.40 = $1,030.4`.
- P1 Q4 stub: `$1,030.4 × 37/92 = $414.4`.
- P1 revenue: O1 $5,087.28; O2 $4,548.10; O3 $3,829.19.

As an approximate check, the $77.5 million adjusted-EBITDA-loss midpoint, $90 million SBC guide, $36 million property financing and approximately $4 million D&A imply a roughly 20.1% Q4 economic operating loss margin, before other non-GAAP reconciliation items. The P1 margins consequently imply FY2027 economic margins of approximately −11.3%, −13.4% and −15.5%. These are improvements, but no FY2027 guidance disproves them; they remain outcome judgments. Source: [Opendoor Q3 2026 results](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results), Q4 outlook and non-GAAP reconciliation. **Rejected.**

The $537.364 million excess-asset estimate remains uncertain because no November 24 balance sheet exists. The bridge starts with $910 million and deducts $72.636 million of estimated 55-day cash use, then retains $300 million. Post-quarter inventory equity, facility draws and repayments could change actual cash materially. The evidence does not establish a replacement figure, and inventory/funding uncertainty is already represented in O2–O4. No unsupported correction was made.

No material company filing or release after the November 24 valuation date was possible because the review and valuation dates are the same. The latest financial filing remained the November 5 Q3 filing.

## Corrections

### Baseline recheck

The trailing baseline independently reconciles to FY2025 plus nine months 2026 less nine months 2025:

| Line | Recalculation | Result | Status |
|---|---:|---:|---|
| Revenue | `4,371 + 2,625 − 3,635` | $3,361 | D, matches |
| Operating income | `−287 − 490 − (−137)` | $(640) | D, matches |
| Net income | `−1,300 − 553 − (−204)` | $(1,649) | D, matches |
| D&A | `44 + 24 − 33` | $35 | D, matches |
| Capex | `12 + 13 − 9` | $16 | D, matches |
| Working-capital investment | FY2025 release plus 9M26 investment less 9M25 release | $1,587 | D, matches |
| SBC | `159 + 347 − 54` | $452 | D, matches |
| Other reinvestment | acquisitions plus nonmarketable investments | $15 | D, matches |

TTM results contain $934 million of debt-extinguishment loss, $390 million of market-award SBC, $85 million of inventory valuation adjustments and $3 million of restructuring expense. These items explain why reported net loss is not an appropriate recurring run rate. Forecast SBC remains an expense; debt-extinguishment losses are not repeated. Sources: [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), statements and cash flows; [Opendoor 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm), statements, adjusted EBITDA reconciliation and notes.

### Discounting and terminal checks

`r = 4.91% + 4.41% = 9.32%` is correct without intermediate rounding. The 4.91% is Treasury’s November 24, 2026 ten-year par yield; the 4.41% is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied premium. Sources: [U.S. Treasury daily yield curve, November 24 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1 update.

The repeated-division check gives `1 / 1.10 / 1.10 = 0.826446…`. Probabilities sum to 1.00. All annual balance sheets balance after the corrections.

Terminal reinvestment is correctly based on P11 NOPAT:

| ID | P11 NOPAT | R | `g/R` | P11 net investment |
|---|---:|---:|---:|---:|
| O1 | $653.57 | 14.00% | 28.57% | $186.73 |
| O2 | $86.80 | 9.32% | 42.92% | $37.25 |
| O3 | $106.04 | 9.32% | 42.92% | $45.51 |

P10 revenue growth remains 4.03%, 4.03% and 3.28%, respectively, all within two percentage points of `g = 4%`. P10 margins remain 7.0%, 1.5% and 5.0%.

### Corrected valuation components

| ID | P1 revenue / margin / owner cash flow | P10 revenue / margin / owner cash flow | PV P1–P10 | PV terminal | Equity value including $537.36 excess assets |
|---|---|---|---:|---:|---:|
| O1 | $5,087.28 / −12.0% / $(692.60) | $11,970.07 / 7.0% / $701.47 | $778.58 | $3,924.00 | $5,239.94 |
| O2 | $4,548.10 / −14.0% / $(705.84) | $7,419.07 / 1.5% / $39.19 | $(1,227.21) | $177.26 | $(512.58) |
| O3 | $3,829.19 / −16.0% / $(643.44) | $2,718.94 / 5.0% / $80.13 | $(843.66) | $372.57 | $66.27 |
| O4 | Existing assets liquidated | Not applicable | — | — | $(204.64) unfloored recovery |

O1’s terminal value is $9,565.89; O2’s is $432.13; O3’s is $908.25. O4’s asset and claim arithmetic remains `$3,071.76 − $3,276.40 = −$204.64`; only its unfloored per-share result changes because of the corrected denominator.

The exact sequential weighted-value bridge is:

`$0.981059 − $0.000606 + $0.002327 + $0.000000 + $0.149196 = $1.131976`.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | $4 million of the $6 million interest payable belongs to inventory-financing VIEs, contrary to the model’s claimed lack of disaggregation; Opendoor Q3 2026 10-Q, balance-sheet footnotes and VIE table. | Confirmed, applied | −$0.000606 |
| R2 | Calculation error | The model used $698 million carrying debt and effective interest without accreting the $14 million discount, adding back noncash amortization or refinancing the $712 million principal; Opendoor Q3 2026 10-Q, Note 5. | Confirmed, applied | +$0.002327 |
| R3 | Calculation error | O2’s held-ratios terminal formula credited tax on a pretax loss despite the no-loss-benefit convention and valuation allowance; model formula and Opendoor 2025 10-K, income-tax note. | Confirmed, applied | $0.000000; sensitivity only |
| R4 | Calculation error | The convertibles were modeled as refinanced debt and simultaneously as 177.461 million conversion shares; Opendoor Q3 2026 10-Q, Notes 5 and 13. | Confirmed, applied | +$0.149196 |
| R5 | Assumption | The objection that the ROAD Act lacks a sale-related exception is contradicted by the statute description and phased rulemaking; Treasury proposed rule pp. 1–3 and 61–68; Opendoor Q3 2026 10-Q, Item 1A. | Rejected | — |
| R6 | Assumption | The objection that outcomes are tails or omit a distinct alternative fails because moat success, moat failure, model redesign and funding failure have separate causes; Zillow and Offerpad filings. | Rejected | — |
| R7 | Assumption | Setting O1’s `R` to `r` would erase the explicitly conditional moat-holds outcome; current barrier assets and the haircutted Carvana benchmark support keeping 14% within O1. | Rejected | — |
| R8 | Assumption | P1 margins require FY2027 improvement but do not contradict Q4 guidance because management supplied no FY2027 margin guidance; Opendoor Q3 release, Q4 outlook. | Rejected | — |
| R9 | Assumption | The objection that $537.364 million excess assets is demonstrably overstated cannot be established without a valuation-date balance sheet or post-quarter funding data. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $3.886 | $4.483 |
| O2 | $0.000 [$(0.383) unfloored] | $0.000 [$(0.438) unfloored] |
| O3 | $0.048 | $0.057 |
| O4 | $0.000 [$(0.152) unfloored] | $0.000 [$(0.175) unfloored] |
| Probability-weighted | $0.981 | **$1.132** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $5.754 | $3.617 | $3.765 | $3.020 |
| O2 | $0.000 [$(0.418)] | $0.000 [$(0.451)] | $0.000 [$(0.596)] | $0.000 [$(0.922)] |
| O3 | $0.144 | $0.000 [$(0.004)] | $0.000 [$(0.110)] | $0.000 [$(0.429)] |
| O4 | N/A—recovery outcome | N/A—recovery outcome | N/A—recovery outcome | N/A—recovery outcome |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled platform | 0.25 | $4.483 |
| O2 | Cyclical merchant | 0.45 | $0.000 |
| O3 | Asset-light pivot | 0.20 | $0.057 |
| O4 | Capital restructuring | 0.10 | $0.000 |
| **Probability-weighted** |  | **1.00** | **$1.132** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.25 → 0.25 | $3.89 → $3.88 |
| R1 | O2 | 0.45 → 0.45 | $0.00 [$(0.38)] → $0.00 [$(0.38)]; less than one-cent change |
| R1 | O3 | 0.20 → 0.20 | $0.05 → $0.05; less than one-cent decrease |
| R2 | O1 | 0.25 → 0.25 | $3.88 → $3.89 |
| R2 | O2 | 0.45 → 0.45 | $0.00 [$(0.38)] → $0.00 [$(0.38)]; less than one-cent change |
| R2 | O3 | 0.20 → 0.20 | $0.05 → $0.05; less than one-cent increase |
| R3 | O2 | 0.45 → 0.45 | Ratios-held sensitivity: $0.00 [$(0.76)] → $0.00 [$(0.80)] |
| R4 | O1 | 0.25 → 0.25 | $3.89 → $4.48 |
| R4 | O2 | 0.45 → 0.45 | $0.00 [$(0.38)] → $0.00 [$(0.44)] |
| R4 | O3 | 0.20 → 0.20 | $0.05 → $0.06 |
| R4 | O4 | 0.10 → 0.10 | $0.00 [$(0.15)] → $0.00 [$(0.18)] |