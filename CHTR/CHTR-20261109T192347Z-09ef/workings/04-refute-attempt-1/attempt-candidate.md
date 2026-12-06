# CHTR refutation

## Findings

The corrected probability-weighted scenario value is **$322.23 per CHTR share**, down from **$344.88**. Probabilities and outcome definitions remain unchanged.

Four errors or unsupported assumptions were confirmed:

1. **Period-one timing was not implemented.** The report described a 52-day Q3 run-rate stub plus 313 days of the 2027 path, but the script immediately applied a full annual outcome. Correcting the cash-flow timing reduces weighted value by **$0.68**.

2. **The Cox preferred was treated as converted in every outcome.** The 177.382160 million denominator includes 12.567840 million shares underlying Cox’s $6.0 billion preferred even though conversion is optional and the securities pay a cumulative 6.875% dividend. Correct outcome-specific treatment adds **$0.53** to O2, reduces O3 by **$20.37**, and reduces weighted value by **$4.22**.

3. **O1’s terminal margin relied on something research had classified as not a moat.** The 44.6% terminal adjusted-EBITDA margin was principally supported by announced savings and integration targets. These are contingent execution benefits, not barriers competitors or customers cannot erode. Fading O1’s margin from 45.5% in P5 to the combined-company LTM margin of 41.07% in P10 reduces O1 by an estimated **$73.96** and weighted value by **$17.75**.

4. **The “P5 ratios held” sensitivity did not hold all terminal ratios at P5.** Its terminal formula used P10 SBC, D&A, capex and working-capital ratios. Correcting it reduces that sensitivity’s weighted value from $360.94 to **$351.52**. Base values are unaffected by this sensitivity-only error.

The independently reconstructed pre-correction DCF reproduced every modeled value to less than $0.000001 per share. Thus, I found no additional arithmetic error in the base discounting, terminal-value formula, owner-cash bridges, probability total or balance-sheet roll-forward.

## Evidence and corrections

All sources were retrieved on **2026-11-09 at approximately 14:33 CST**. No filing or company release after the 2026-11-09 valuation date was available.

### Rate, baseline and owner-cash bridge

The model’s common hurdle is confirmed:

`4.86% Treasury 10-year par yield on 2026-11-06 + 4.41% Damodaran implied ERP on 2026-11-01 = 9.27%`.

These are sourced facts from the [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-11-06 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran/NYU Stern, Equity Risk Premiums, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). The addition is derived using unrounded decimal inputs.

The TTM baseline also reproduces exactly from the [2025 Form 10-K, financial statements pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) and [2026 Q3 Form 10-Q, financial statements pp. 1–5](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm):

| Line, USD millions | FY2025 | 9M 2026 | 9M 2025 | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 54,774 | 42,045 | 41,173 | **55,646** |
| Net income attributable to Charter | 4,987 | 58 | 3,655 | **1,390** |
| D&A | 8,711 | 7,029 | 6,517 | **9,223** |
| Capex | 11,659 | 8,753 | 8,324 | **12,088** |
| SBC expense | 673 | 518 | 530 | **661** |
| Accounts-receivable cash effect | (416) | (216) | (334) | **(298)** |
| Prepaids/other-assets cash effect | (517) | (284) | (355) | **(446)** |
| Payables/accruals cash effect | 280 | 706 | 446 | **540** |
| Long-term debt borrowings | 15,485 | 25,010 | 12,019 | **28,476** |
| EIP-facility borrowings | 375 | 247 | 292 | **330** |
| Debt repayments | 14,797 | 21,149 | 10,921 | **25,025** |

Derived working-capital investment is:

`−[(−298) + (−446) + 540] = $204 million`.

The independently reproduced owner-cash bridge is:

| TTM owner-cash bridge, USD millions | Amount |
|---|---:|
| Net income attributable to common | 1,390 |
| Plus D&A | 9,223 |
| Less capex | (12,088) |
| Less working-capital investment | (204) |
| Plus net borrowing | 3,781 |
| **Owner cash before Cox acquisition reinvestment** | **2,102** |
| Less identified Cox cash acquisition reinvestment | (4,158) |
| **Owner cash after Cox acquisition reinvestment** | **(2,056)** |

SBC remains expensed and is not added back. The $6,326 million franchise impairment and $1,630 million debt-extinguishment gain were correctly excluded from normalized forecast earnings.

The 2021–2025 revenue, operating-margin, D&A, capex, working-capital and SBC histories were also rechecked against the 2025 filing and [2023 Form 10-K, statements of operations and cash flows pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166724000028/chtr-20231231.htm). No historical input was changed.

### R1: period-one timing

P1 runs from 2026-11-10 through 2027-11-09. The model narrative correctly identified 52 days in 2026 and 313 days in 2027, but its script did not perform that blend.

The correction uses:

`P1 line = Q3 annualized run rate × 52/365 + outcome annual line × 313/365`.

The Q3 pro-forma anchors are sourced facts: $16,505 million revenue, $6,587 million adjusted EBITDA, $3,044 million D&A and $3,235 million capex. FY2026 capex guidance was approximately $13 billion excluding transition capex; management said FY2027 capex should be at or below $11 billion. See [Charter, “Third Quarter 2026 Results,” financial and capex tables](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new) and the [Q3 2026 earnings-call transcript, Kevin Howard’s capex remarks](https://finance.yahoo.com/markets/stocks/articles/charter-chtr-q3-2026-earnings-192816199.html).

| Outcome | Corrected P1 revenue | Adjusted-EBITDA margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 64,972.8 | 41.10% | 11,409.6 | 11,903.5 | 2,086.0 |
| O2 | 64,587.8 | 40.67% | 11,398.6 | 11,833.0 | 1,995.9 |
| O3 | 63,924.5 | 39.56% | 11,665.5 | 11,820.7 | 1,715.1 |
| O4 | 63,630.8 | 38.28% | 11,883.7 | 11,766.3 | 1,497.1 |

The time-weighted capex target is $11,284.9 million. O3 and O4 exceed it by 3.37% and 5.31%, respectively. The retained justification is that network evolution, customer-equipment commitments and remediation cannot be stopped immediately in the erosion and credit-stress paths. O1 and O2 are about 1% above the target.

### R2: Cox preferred claim

The previous research was wrong to treat the preferred as converted in every outcome.

Charter’s capitalization schedule shows that 177.382160 million fully diluted claims include **12.567840 million** as-converted shares underlying Cox’s preferred. It also cautions that the financial statements include those units in diluted shares only when dilutive. [Charter, 3Q26 Debt Schedules, p. 9 and footnotes 4–5](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318).

The contractual facts are:

- $6.0 billion aggregate liquidation preference;
- 6.875% cumulative annual distribution, or **$412.5 million**;
- $477.41 initial conversion price;
- voluntary conversion at the holder’s option;
- forced conversion only after August 19, 2031 and only after the common price satisfies the 130%-of-conversion-price test.

See the [2026 Q3 Form 10-Q, Note 9, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) and [Charter Holdings LLC Agreement, §§3.3(a), 3.4(a), 5.4(a)(i)(A), and the liquidation waterfall](https://www.sec.gov/Archives/edgar/data/1091667/000114036126033909/ef20080687_ex10-4.htm).

The corrected representative-path judgments are:

| Outcomes | Preferred treatment | Fixed diluted denominator |
|---|---|---:|
| O1 | As converted; corrected common value remains above $477.41 | 177.382160m |
| O2, O3 | Unconverted; subtract $412.5m annual preferred distribution | 164.814320m |
| O4 | Unconverted and senior, but common recovery remains zero | 164.814320m |

Because O2 and O3 are going-concern outcomes rather than liquidations, I deduct the contractual distributions rather than the $6.0 billion liquidation preference. The level preferred perpetuity has a derived value of:

`$412.5 / 9.27% = $4,449.838 million`.

It is deducted as a fixed perpetuity, not grown at O2’s 1% terminal growth or contracted at O3’s negative growth. The correction is self-consistent: corrected O2 and O3 common values of $361.55 and $66.54 remain below the $477.41 conversion price.

O1 conversion timing remains uncertain. Cox can defer voluntary conversion and retain the coupon until Charter’s forced-conversion conditions are met. A proper option valuation would require a stock-price and volatility path not supplied by the operating DCF. I therefore retain the policy’s fixed as-converted treatment for O1 and record the timing issue as unresolved.

### R3: unsupported O1 terminal margin

Charter’s current evidence supports a pro-forma LTM adjusted-EBITDA margin of:

`$27,299 / $66,464 = 41.0732%`.

Its $2 billion operating program and more than $1 billion of Cox synergies are management targets, not demonstrated barriers. Charter describes them as savings expected over the following 18 months, while current Q3 pro-forma margin was 39.9%. [Charter Q3 results, operating-model and pro-forma financial sections](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).

Research correctly classified the targets as contingent rather than moats, but the model then allowed them to sustain a 44.6% terminal margin. The corrected O1 fade is a judgment:

| Period | Corrected O1 margin |
|---|---:|
| P5 | 45.50% |
| P6 | 44.61% |
| P7 | 43.73% |
| P8 | 42.84% |
| P9 | 41.96% |
| P10 and terminal | **41.07%** |

This preserves O1’s customer-revival and revenue path but does not capitalize an unprotected cost-savings premium forever.

No moat itself was reclassified. The dense local HFC/fiber plant remains an efficient-scale barrier, although fiber, fixed wireless and satellite are erosion channels. The FCC found very little cable-footprint overlap while also documenting expanding substitution. [FCC, *Applications of Charter Communications and Cox Enterprises*, DA 26-211, ¶¶16–25](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf). Wi-Fi offload remains outcome-dependent, and the installed distribution relationship remains structural but eroding.

After the correction:

| Outcome | Terminal owner cash | `g / reinvestment rate` | Incremental NOPAT / net investment | Book NOPAT / invested capital |
|---|---:|---:|---:|---:|
| O1 | 8,214.3 | 16.43% | 16.11% | 9.41% |
| O2 | 4,908.8 | 11.45% | 11.33% | 7.53% |
| O3 | (283.7) | 32.08% | 32.57% | 3.89% |

O1 and O2’s incremental returns remain above the 9.27% hurdle and rest on the named efficient-scale network barrier. O3’s positive ratio is mechanical—both NOPAT and invested capital contract—and is not evidence of a moat.

### Schedule, balance-sheet and partition checks

The separate reconstruction:

- reproduces all uncorrected modeled values to less than $0.000001 per share;
- uses repeated decimal discount multiplication, with P1 and P10 factors of approximately 0.915164 and 0.412089;
- balances each owner-cash bridge exactly;
- balances debt to opening debt plus cumulative net borrowing;
- balances invested capital to opening invested capital plus cumulative net investment;
- balances fixed assets plus other net operating assets to invested capital;
- produces maximum reported residuals of $0.000000000000 million;
- confirms probabilities sum to `1.000000000`; and
- continues to classify the representative paths O1→O1, O2→O2, O3→O3 and O4→O4.

The partition remains exclusive and exhaustive because it tests credit events first, revival conditions second, erosion conditions third, and assigns every residual future to O2. Cross-cutting shocks enter whichever condition they cause to be met first. The findings alter claim allocation, P1 timing and terminal margin, not the causal evidence behind the outcome probabilities.

The corrected calculation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261109T192347Z-09ef/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model report said P1 blended 52 days of the Q3 annualized run rate with 313 days of the 2027 outcome, but `03-model-dcf.ps1` applied the full annual outcome immediately. Q3 anchors and management capex guidance are in Charter’s Q3 results and call. Correct the stated blend and carry its debt/invested-capital effects forward. | Confirmed | Yes | Exact: O1 **−$1.08**; O2 **−$0.82**; O3 **−$0.08**; O4 **$0.00**; weighted **−$0.68**. |
| **R2** | Assumption | The 177.382160m denominator includes 12.567840m shares underlying Cox’s optional $6bn preferred. The LLC Agreement gives Cox voluntary conversion, a $477.41 conversion price and a cumulative 6.875% distribution; the 10-Q treats the preferred as permanent equity and excludes it from diluted EPS when antidilutive. Use as-converted shares only in O1; in O2–O4 use 164.814320m shares and deduct the preferred distribution while outstanding. | Confirmed | Yes | Estimate: O1 **$0.00**; O2 **+$0.53**; O3 **−$20.37**; O4 **$0.00**; weighted **−$4.22**. |
| **R3** | Assumption | O1’s 44.6% terminal margin was supported by announced savings targets that research classified as contingent, not a moat. Q3 pro-forma margin was 39.9% and pro-forma LTM margin was 41.07%. Fade O1 from 45.5% in P5 to 41.07% by P10 while retaining its revival path. | Confirmed | Yes | Estimate: O1 **−$73.96**; O2/O3/O4 **$0.00**; weighted **−$17.75**. |
| **R4** | Calculation error | The “P5 ratios held” sensitivity froze explicit P6–P10 ratios but used P10 SBC, D&A, capex and working-capital ratios in terminal value. Use P5 ratios in the terminal formula as well. | Confirmed | Yes | Base values: O1/O2/O3/O4 and weighted **$0.00**. Exact sensitivity effect: O1 **−$24.69**; O2 **−$6.16**; O3 **−$2.14**; O4 **$0.00**; weighted **−$9.42**. |
| **R5** | Assumption | O1’s constant as-converted treatment cannot capture Cox’s ability to collect the preferred coupon while retaining its conversion option until voluntary or forced conversion. A defensible effect requires a stock-price, volatility and exercise path absent from the operating evidence. | Unresolved | No | Cannot be computed from the disclosed operating schedules; no base value or weighted value change applied. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Converged Revival | $618.50 | **$543.46** |
| O2 Cash Harvest | $361.84 | **$361.55** |
| O3 Access Erosion | $86.99 | **$66.54** |
| O4 Credit Break | $0.00 | **$0.00** |
| **Probability weighted** | **$344.88** | **$322.23** |

Corrected aggregate valuations are:

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Common equity value |
|---|---:|---:|---:|---:|
| O1 | 49,766.5 | 46,561.2 | 73.0 | 96,400.8 |
| O2 | 34,834.2 | 24,681.8 | 73.0 | 59,589.0 |
| O3 | 12,235.3 | (1,340.9) | 73.0 | 10,967.4 |
| O4 | (14,315.9) | — | 73.0 | $0 after floor |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 24% → 24% | $618.50 → $617.42 |
| R1 | O2 | 49% → 49% | $361.84 → $361.02 |
| R1 | O3 | 22% → 22% | $86.99 → $86.92 |
| R2 | O2 | 49% → 49% | $361.02 → $361.55 |
| R2 | O3 | 22% → 22% | $86.92 → $66.54 |
| R3 | O1 | 24% → 24% | $617.42 → $543.46 |
| R4 | O1–O4 | Unchanged | Base values unchanged; P5-ratios-held sensitivity corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged Revival | 24% | **$543.46** |
| O2 | Cash Harvest | 49% | **$361.55** |
| O3 | Access Erosion | 22% | **$66.54** |
| O4 | Credit Break | 5% | **$0.00** |
| **Probability weighted** |  | **100%** | **$322.23** |