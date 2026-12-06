# Shift4 Payments — Refute stage

**Valuation date:** November 15, 2026  
**Security:** Shift4 Payments, Inc. Class A common stock, NYSE: FOUR  
**Units:** USD millions except per-share amounts, rates and payment volume.

All web sources were retrieved November 15, 2026, between 10:10 and 10:20 CST. `[S]` denotes a sourced fact, `[D]` a derived amount and `[J]` a judgment. The independent calculations reproduce in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261115T151639Z-696f/workings/04-refute-recompute.ps1), SHA-256 `1261959A2FF976FBEF74DCE00D0DD8639ED27E519782BE7478D89479F7E021B6`.

## Findings

The model’s operating arithmetic, discounting, terminal calculations and probability total reproduce. The material correction is its treatment of the mandatory convertible preferred stock. Correcting that treatment changes the probability-weighted scenario value from **$85.05 to $85.44 per share** using the contractual conversion-range midpoint. The contractual endpoints produce a weighted range of **$84.26–$86.66**.

No outcome or probability changes. No post-valuation-date filing exists because the valuation and review dates are both November 15, 2026; the latest financial filing reviewed was the November 5 Q3 filing.

### R1 — Mandatory preferred was incorrectly treated as a fixed claim

The model deducted the preferred’s `$1,025.3296m` liquidation preference from every going-concern outcome and divided by only `77.841368m` common/RSU shares.

That representation is not consistent with the instrument’s contractual mechanism:

- The `$100` amount is a liquidation preference, not a cash redemption due at ordinary conversion.
- Unless previously converted or redeemed, each preferred share automatically converts on May 1, 2028 into `0.9780–1.2224` Class A shares, with the exact rate determined from the specified 20-day VWAP period. [Shift4, “Series A Mandatory Convertible Preferred Stock Prospectus Supplement,” Mandatory Conversion, pp. S-72–S-74](https://www.sec.gov/Archives/edgar/data/1794669/000119312525111674/d914743d424b5.htm).
- `10.253296m` preferred shares were outstanding at September 30, 2026. [Shift4 Q3 2026 Form 10-Q, balance sheet p. 4 and Note 6 p. 14](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm).
- Historical diluted EPS excluded the preferred because it was then antidilutive. That accounting result does not eliminate its mandatory future conversion in a long-term DCF. [Q3 10-Q, Note 14, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm).

The correction removes the fixed `$1,025.3296m` claim and adds conversion shares. Because the future VWAP cannot be established without using a market quote or the valuation result itself, the central calculation uses the contractual midpoint:

`(0.9780 + 1.2224) / 2 = 1.1002` shares per preferred `[D/J]`.

Corrected constant diluted shares are:

`77.841368 + 10.253296 × 1.1002 = 89.122044m`.

The contractual endpoints are `87.869091m–90.374997m`. Preferred dividends of `$61m` and `$29m` remain in periods 1 and 2 because those are actual pre-conversion cash costs. The Q3 filing estimates `$61m` over the next twelve months. [Q3 10-Q, liquidity and cash requirements, p. 35](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm).

Effects at the midpoint:

| Outcome | Modeled value | Corrected value | Effect |
|---|---:|---:|---:|
| O1 Integrated Flywheel | 168.18 | **158.39** | **(9.78)** |
| O2 Federated Durability | 92.34 | **92.16** | **(0.18)** |
| O3 TFS Reset | 38.81 | **45.40** | **+6.59** |
| O4 Core Erosion | 9.29 | **19.62** | **+10.33** |
| O5 Capital Restructuring | 0.00 | **0.00** | 0.00 |
| **Weighted** | **85.05** | **85.44** | **+0.39** |

The direction varies because a fixed claim overstates the preferred’s burden in low-value operating outcomes and understates its participation in high-value outcomes.

### R2 — Regulatory access is not independently a moat; TFS ecosystem durability was overstated

The research classified “Global Blue regulated access” as a structural regulatory moat. The licenses demonstrate current permission to operate, but the evidence does not establish an exclusive or scarce right that rivals cannot obtain.

Global Blue’s filing identifies licenses and government agreements in numerous countries, but also states that:

- Planet, Global Tax-Free, mobile entrants, merchant insourcing and government insourcing compete in TFS.
- Merchant contracts are nonexclusive and average approximately three years.
- Airport concessions also generally last three years and lack exclusivity.
- Competitors can obtain merchant relationships by offering a higher revenue share. [Global Blue FY2025 Form 20-F, Risk Factors, pp. 17–20](https://www.sec.gov/Archives/edgar/data/1799983/000162828025029217/gb-20250331.htm).

Corrections:

- **Global Blue regulated access** moves from Moats to Not moats: it is a necessary regulatory position and operating risk, but the filing does not show a rivalry-blocking scarcity.
- **Global Blue TFS distribution and ecosystem control** remains a moat because its existing POS, acquirer, customs-validation and refund integrations impose replication costs. Its durability changes from **structural** to **outcome-dependent**, however, because the principal commercial contracts and concessions are nonexclusive and renew well inside ten years.
- The whole-company segment assignment remains correct because Shift4 reports one operating and reportable segment. [Shift4 2025 Form 10-K, Note 21, pp. 123–124](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm).

This classification correction has no direct per-share effect: O1 and O2 already expressly assume the ecosystem persists, and the model assigned no separate numerical premium to the license classification.

### R3 — O3’s stated impairment is missing from its operating balance sheet

The TFS Reset outcome says Global Blue goodwill and intangibles are impaired, but the model holds goodwill at `$2,739m` in every period and reports an O3 terminal balance-sheet ROIC of `10.42%`.

Global Blue contributed `$1,083m` of goodwill and `$2,098m` of acquired intangibles in the purchase allocation. [Shift4 2025 Form 10-K, Note 3, Global Blue purchase-price allocation, pp. 98–99](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm). No outcome-specific impairment amount was provided, so the correct impaired invested-capital balance cannot be calculated.

The O3 balance-sheet ROIC is therefore withdrawn as unestablished. Its marginal return on new investment remains reproducible because it is measured from terminal NOPAT and incremental reinvestment. An impairment would be normalized out of owner cash as nonrecurring and noncash, so the per-share effect is `$0.00`.

### R4 — Terminal excess-return attribution remains unresolved

The arithmetic confirms terminal marginal returns of:

- O1: `17.95%`
- O2: `12.85%`
- O3: `8.79%`
- O4: `6.73%`

against the `9.56%` hurdle.

O1 and O2 relied partly on the now-reclassified regulatory-access item. The remaining TFS ecosystem barrier is real, but current TFS represents only `$483m / $2,431m = 19.87%` of starting GRLNF, while no segment-level NOPAT, invested capital or terminal reinvestment is disclosed. It is therefore not possible to establish how much of O1’s and O2’s whole-company excess return is carried by the protected activity.

This does not prove the terminal assumptions wrong: O1 and O2 expressly retain the ecosystem and installed-workflow mechanisms. The finding remains unapplied. As a standalone sensitivity under the original capital treatment, limiting terminal marginal return to `r` would reduce O1 by **$4.79**, O2 by **$1.68**, and the weighted value by **$1.84**. It is not combined with the corrected value.

## Corrections

### Corrected capital structure

| Item | Treatment |
|---|---:|
| Legacy common plus full unvested RSUs/PRSUs | 77.841368m shares |
| Preferred outstanding | 10.253296m shares |
| Contractual conversion range | 0.9780–1.2224 common per preferred |
| Central conversion rate `[J]` | 1.1002 |
| Corrected constant diluted count | **89.122044m** |
| Contractual diluted-count range | 87.869091m–90.374997m |
| Excess assets | +742 |
| TRA claim | (227) |
| Contingent cash liability | (15) |
| Fixed preferred claim | **Removed** |
| Preferred dividends | Retained in P1/P2 |

The reported Class A count was `74.943944m` at October 31, while `2.897424m` RSUs/PRSUs were unvested at September 30. [Q3 10-Q, cover page and Note 13, pp. 1 and 18](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm).

### Corrected valuations

| Outcome | PV operations | Corrected equity numerator | Central value | Contractual conversion-range value | Central value, zero net borrowing |
|---|---:|---:|---:|---:|---:|
| O1 | 13,616.43 | 14,116.43 | **158.39** | 156.20–160.65 | 130.87 |
| O2 | 7,713.25 | 8,213.25 | **92.16** | 90.88–93.47 | 67.90 |
| O3 | 3,546.48 | 4,046.48 | **45.40** | 44.77–46.05 | 25.73 |
| O4 | 1,248.74 | 1,748.74 | **19.62** | 19.35–19.90 | 5.16 |
| O5 | (1,961.57) | (1,461.57) | **0.00 floor** | 0.00 | 0.00 |
| **Probability-weighted** |  |  | **85.44** | **84.26–86.66** | **63.58** |

The contractual range is not a rate or operating sensitivity; it reflects only the unresolved conversion rate.

## Independent reconstruction

### Rate and probability

The rate is correct:

`r = 5.15% + 4.41% = 9.56%`.

The `5.15%` term is the November 13, 2026 nominal 10-year par yield. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 13 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The `4.41%` term is the November 1, 2026 trailing-12-month implied ERP with adjusted payout. [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

`23% + 44% + 10% + 20% + 3% = 100%` exactly. No rescaling was required.

### TTM baseline

The baseline reproduces from FY2025 plus 9M2026 less 9M2025:

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Gross revenue | 4,180 | 3,735 | 2,991 | **4,924** |
| Net income attributable to common | 79 | 28 | 54 | **53** |
| D&A | 432 | 403 | 298 | **537** |
| Capex | 234 | 203 | 166 | **271** |
| Operating working-capital investment | 6 | 40 | 18 | **28** |
| SBC expense, no add-back | 82 | 66 | 57 | **91** |

Sources: [Shift4 2025 Form 10-K, statements of operations and cash flows, pp. 82 and 85; Note 5, p. 101](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm); [Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 5 and 7–8](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm).

### Owner-cash bridge checks

Period 1 independently reproduces:

| Outcome | Common NI | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 125.3 | 521.2 | (301.3) | (18.9) | (100.4) | (85.0) | **140.8** |
| O2 | 72.4 | 515.7 | (285.4) | (12.9) | (96.9) | (102.1) | **91.0** |
| O3 | (224.7) | 498.9 | (245.1) | +7.4 | (87.5) | (146.9) | **(198.0)** |
| O4 | (292.7) | 499.8 | (259.4) | (0.3) | (94.3) | (123.4) | **(270.2)** |

The terminal bridge also reproduces:

| Outcome | Common NI | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,368.2 | 425.4 | (623.9) | (13.4) | (170.1) | 323.2 | **1,309.3** |
| O2 | 775.7 | 357.0 | (516.2) | (10.3) | (172.1) | 288.9 | **723.0** |
| O3 | 476.1 | 299.8 | (433.0) | (8.5) | (166.5) | 260.8 | **428.6** |
| O4 | 266.1 | 268.3 | (367.1) | (5.3) | (141.2) | 207.5 | **228.3** |

Every operating-balance-sheet row satisfies `debt + other owner funding = invested capital`; the maximum reproduced balancing difference was zero at PowerShell decimal precision.

### Period-1 tests

Company guidance was FY2026 GRLNF of `$2.45–$2.46bn`, adjusted EBITDA of `$1.11–$1.13bn`, and Q4 GRLNF of `$625–$640m`. Q3 produced `$648m` GRLNF, `$1,319m` gross revenue and `$310m` adjusted EBITDA. [Shift4, “Q3 2026 Shareholder Letter,” slides 5, 12 and 18–20](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm).

| Outcome | P1 GRLNF | Versus Q3 annualized 2,592 | EBITDA margin | Capex versus 252 run rate | D&A versus 516 run rate | Result |
|---|---:|---:|---:|---:|---:|---|
| O1 | 2,714.5 | +4.7% | 40.5% | +19.6% | +1.0% | Supported by integrated-cross-sell mechanism; capex remains inside historical GRLNF range |
| O2 | 2,618.0 | +1.0% | 39.0% | +13.3% | (0.1)% | Consistent with current run rate |
| O3 | 2,188.0 | (15.6)% | 30.0% | (2.7)% | (3.3)% | Difference is the stated half-TFS reset |
| O4 | 2,357.8 | (9.0)% | 25.0% | +2.9% | (3.1)% | Revenue is within 10%; margin reflects the stated core-pricing mechanism |
| O5 | 1,823.3 | (29.7)% | 12.0% | (27.7)% | (22.3)% | Difference is the defining restructuring shock |

No unsupported contribution from pending Paramount was included. The deviations are conditions of the named outcomes rather than unexplained forecast errors.

### Discounting, terminal value and fade

The independent reconstruction produced:

| Outcome | PV periods 1–10 | PV terminal | PV operations | Model-stage value before correction |
|---|---:|---:|---:|---:|
| O1 | 4,166.21 | 9,450.22 | 13,616.43 | 168.18 |
| O2 | 2,494.57 | 5,218.68 | 7,713.25 | 92.34 |
| O3 | 708.44 | 2,838.04 | 3,546.48 | 38.81 |
| O4 | (147.61) | 1,396.35 | 1,248.74 | 9.29 |
| O5 | (1,961.57) | — | (1,961.57) | 0.00 |

Holding periods 6–10 at period-5 growth, EBITDA, D&A, capex and other-reinvestment ratios reproduces the reported fade sensitivity:

| Outcome | Base | Ratios held at period 5 |
|---|---:|---:|
| O1 | 168.18 | 157.76 |
| O2 | 92.34 | 85.76 |
| O3 | 38.81 | 22.09 |
| O4 | 9.29 | 0.00 floor |
| O5 | 0.00 | 0.00 |

The large terminal share and financing sensitivity remain limitations, but no arithmetic error was found.

### Outcomes and outside evidence

The five outcomes remain mutually distinguishable:

- O1 requires successful integration and cross-selling.
- O2 retains the businesses as durable but mostly federated franchises.
- O3 impairs TFS while retaining the core.
- O4 impairs core merchant economics without restructuring.
- O5 is separately resolved by financing failure, exchange or restructuring.

O3/O4 explicitly exclude restructuring, while O5 requires it, preventing overlapping default tails.

Outside merchant reviews and practitioner discussions continue to allege unexpected fees, difficult support and restrictive cancellation terms. These are individual, unverified reports rather than population-level churn evidence. [BBB, “Shift4 Complaints”](https://www.bbb.org/us/pa/center-valley/profile/credit-card-processing-services/shift4-0241-235983222/complaints); [Trustpilot, “Shift4 Reviews”](https://www.trustpilot.com/review/shift4.com). The primary evidence confirms that subscription/other revenue fell 10% in Q3 and that management uses merchant incentives, so the topic is already represented in O4. It does not supply a defensible probability change.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | The model deducted the preferred’s `$1,025.3296m` liquidation preference as a fixed claim even though 10.253296m shares mandatorily convert into 0.9780–1.2224 Class A shares on May 1, 2028. Remove the fixed claim and include conversion dilution; retain pre-conversion dividends. | **Confirmed** | **Yes** | Midpoint estimate: O1 **(9.78)**; O2 **(0.18)**; O3 **+6.59**; O4 **+10.33**; O5 **0.00**; weighted **+0.39**. Contractual weighted bound: **(0.79) to +1.61** |
| **R2** | Assumption | Current licenses establish operating permission but not scarcity: Global Blue identifies active rivals, nonexclusive merchant contracts averaging three years and nonexclusive airport concessions. Reclassify regulated access as not a moat and TFS ecosystem durability from structural to outcome-dependent. | **Confirmed** | **Yes** | O1–O5 and weighted **$0.00**; classification correction only because no numerical model input was assigned exclusively to the item |
| **R3** | Assumption | O3 states that Global Blue goodwill/intangibles are impaired, but the operating balance sheet holds goodwill constant. Withdraw O3’s 10.42% balance-sheet ROIC because the impairment amount is not established. | **Confirmed** | **Yes** | O1 **0.00**; O2 **0.00**; O3 **0.00**; O4 **0.00**; O5 **0.00**; weighted **0.00**. Noncash normalized impairment does not alter owner cash |
| **R4** | Assumption | O1/O2 terminal marginal returns exceed `r`, but the model does not allocate terminal NOPAT and reinvestment between the protected TFS ecosystem and the larger payments business. The remaining ecosystem moat may support the returns in O1/O2, so the assumption is not shown wrong. | **Partly confirmed** | **No** | Standalone estimate if marginal ROC is capped at `r`: O1 **(4.79)**; O2 **(1.68)**; O3/O4/O5 **0.00**; weighted **(1.84)**. Not included in corrected value |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated Flywheel | 168.18 | **168.18** |
| O2 Federated Durability | 92.34 | **92.34** |
| O3 TFS Reset | 38.81 | **38.81** |
| O4 Core Erosion | 9.29 | **9.29** |
| O5 Capital Restructuring | 0.00 | **0.00** |
| **Probability-weighted** | **85.05** | **85.05** |

These recomputed values use the old preferred treatment solely to isolate arithmetic from the R1 assumption correction.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 23% | **$158.39** |
| O2 | Federated Durability | 44% | **$92.16** |
| O3 | TFS Reset | 10% | **$45.40** |
| O4 | Core Erosion | 20% | **$19.62** |
| O5 | Capital Restructuring | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$85.44** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| **R1** — replace fixed preferred claim with midpoint mandatory-conversion dilution | O1 | 23% → 23% | **$168.18 → $158.39** |
| **R1** — replace fixed preferred claim with midpoint mandatory-conversion dilution | O2 | 44% → 44% | **$92.34 → $92.16** |
| **R1** — replace fixed preferred claim with midpoint mandatory-conversion dilution | O3 | 10% → 10% | **$38.81 → $45.40** |
| **R1** — replace fixed preferred claim with midpoint mandatory-conversion dilution | O4 | 20% → 20% | **$9.29 → $19.62** |
| **R1** — common-equity floor still binds | O5 | 3% → 3% | **$0.00 → $0.00** |
| **R2** — regulatory access moved to Not moats; TFS ecosystem changed to outcome-dependent | O1/O2 | 23%/44% → 23%/44% | **$158.39/$92.16 → unchanged** |
| **R3** — O3 balance-sheet ROIC withdrawn pending an impairment amount | O3 | 10% → 10% | **$45.40 → $45.40** |