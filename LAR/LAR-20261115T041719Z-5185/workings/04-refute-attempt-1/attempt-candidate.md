# LAR — Refute stage

The corrected probability-weighted value is **$4.57 per share**, down from **$4.75**. Two calculation errors and one unsupported terminal-life assumption change value. Outcome definitions and probabilities remain unchanged.

Prominent corrections:

- The terminal reinvestment formula incorrectly used common net income instead of NOPAT.
- The model extended finite-life mining cash flows perpetually.
- PPG sustaining capex was misstated as $0.35 million gross annually instead of $324/t, or $16.2 million at 50,000 tpa.
- Stage 2 RIGI approval is an economic benefit but not a moat because qualifying rivals can seek the same statutory regime.
- The reported “pre-fade” sensitivity changed only terminal cash flow, not periods 9–10 as its label claimed.

All online sources were retrieved November 14, 2026 at approximately 23:19 CST. `SF` means sourced fact, `D` derived amount and `J` judgment.

## Findings

### R1 — Terminal return used the wrong earnings numerator

The model calculated required terminal investment as:

`common net income × g ÷ [r × (1 − L)]`

and called the resulting ratio a return on new invested capital. That is an equity-income calculation, not the required NOPAT return on total new capital. The error appears in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/LAR/LAR-20261115T041719Z-5185/workings/03-model-dcf.ps1:229>) and again in its terminal formula at line 321.

The corrected formula is:

`total net investment = NOPAT × g ÷ r`

`owner cash = common net income − (1 − L) × total net investment`

This makes `NOPAT growth ÷ total net investment = r = 9.56%`. Because corrected NOPAT-based investment is lower than the original common-income calculation, this correction increases the weighted value by **$0.30 per share D** before the mine-life correction.

### R2 — A perpetual terminal value exceeded the documented project lives

The model capitalized period-11 owner cash as a growing perpetuity, even though the primary technical evidence specifies finite operating periods:

- Stage 1 reserves support production through 2060. [Lithium Argentina, “2026 Cauchari-Olaroz S-K 1300 Technical Report,” Section 12.12, p. 326](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm).
- Full Stage 2 has a 40-year operating life. [Lithium Argentina, Q3 2026 MD&A, “Stage 2 Scoping Study Results,” pp. 4–5](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm).
- PPG has a 30-year operating life. [Lithium Argentina, Q3 2026 MD&A, “PPG Scoping Study Results,” pp. 6–7](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm).

I replaced the perpetuity with growing finite annuities using the model’s existing 2% nominal growth:

| Asset | First modeled production | Last supported year | Payments after period 10 |
|---|---:|---:|---:|
| Stage 1 | Existing | 2060 | 24 |
| 10kt module | 2028 | 2067, using the 40-year Stage 2 life J | 31 |
| Full Stage 2 | 2030 | 2069 | 33 |
| PPG Stage 1 | 2032 | 2061 | 25 |

Parent costs were allocated by revenue and terminal reinvestment by positive project NOPAT. No closure cost or salvage value was included. Resource conversion or future reserve extensions could lengthen these lives, while closure obligations could shorten value; therefore the **$0.47 weighted reduction is an estimate**, not a demonstrated lower bound.

### R3 — PPG sustaining capex was transcribed incorrectly

The model used **$0.350 million gross annually**, apparently subtracting the Stage 1 operating-cost figure of $5,344/t from the full-project AISC of $5,351/t. Those figures are not comparable.

The filing separately reports **$324/t of sustaining capex SF**. At 50,000 tpa:

`$324/t × 50,000 t ÷ 1,000,000 = $16.200m gross D`

`$16.200m × 33% = $5.346m attributable D`

The model had used only `$0.350m × 33% = $0.1155m`. The full-production understatement was therefore **$5.2305 million annually D** before the terminal fade. [Lithium Argentina, Q3 2026 MD&A, PPG summary, pp. 6–7](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm).

Correcting it reduces O4 and O5 by approximately **$0.03 per share each**, and weighted value by **$0.01**.

### R4 — RIGI is not a competitive moat

The research stage classified Cauchari Stage 2’s RIGI approval as “regulatory and reimbursement standing.” Its tax, customs and foreign-exchange benefits are real and remain in the outcome economics. But RIGI is a statutory regime available to any qualifying project vehicle meeting its investment and compliance requirements; it does not stop another qualifying lithium developer from receiving comparable benefits.

[Argentina Law 27,742, Article 173](https://www.boletinoficial.gob.ar/detalleAviso/primera/310189/20240708) establishes generally applicable investment thresholds, while Article 201 grants the 30-year stabilization period to adhering project vehicles.

RIGI is therefore reclassified as **support rivals can obtain**, entering tax, funding and regulatory-risk assumptions rather than the moat table. The per-share effect is **$0.00** because the model did not use it to support a return above `r`, and its statutory tax benefits remain modeled.

### R5 — The pre-fade sensitivity did not hold periods 9–10 at pre-fade ratios

The model used period-8 ratios only to replace terminal cash flow, while retaining the faded periods 9–10 in explicit value. A true hold of period-8 NI, D&A, capex and NWC ratios through periods 9–10 and the terminal year produces:

| Outcome | Reported sensitivity | Corrected hold | Difference |
|---|---:|---:|---:|
| O1 | $2.89 | $2.93 | +$0.05 |
| O2 | $4.31 | $4.39 | +$0.08 |
| O3 | $8.10 | $8.28 | +$0.18 |
| O4 | $6.68 | $6.81 | +$0.13 |
| O5 | $11.95 | $12.22 | +$0.27 |
| Weighted | $5.84 | $5.96 | +$0.12 |

This corrects only the sensitivity; principal outcome values are unaffected.

### R6 — Module capex remains unsupported

O2 scales the full 45kt Stage 2 capital estimate mechanically to a 10kt module. Management states that the module uses adsorption DLE, remains subject to Argentine and Chinese approvals, and that its accelerated schedule is not reflected in the Stage 2 scoping-study economics. [Lithium Argentina, Q3 2026 MD&A, pp. 2 and 4–5](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm).

No primary source provides module-specific capital. The assumption is unresolved and not changed; its value effect cannot be calculated without a vendor budget or approved capital plan.

### R7 — Expansion depreciation remains judgmental

The $50 million gross Stage 2 and $55 million gross PPG annual D&A assumptions are model judgments. The reviewed primary disclosures provide capital, operating lives and sustaining capex but not book-depreciation schedules supporting those amounts. No evidence establishes a different figure, so the assumptions remain unresolved and unapplied. Their value effect cannot be isolated without asset-class and tax-depreciation schedules.

## Reverification of inputs

### Rate

| Input | Observation | Result |
|---|---|---:|
| Nominal 10-year Treasury par yield SF | November 13, 2026 | 5.15% |
| Damodaran adjusted-payout TTM implied ERP SF | November 1, 2026 | 4.41% |
| `r = 5.15% + 4.41%` D | No intermediate rounding | **9.56%** |

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, implied ERP homepage, November 1, 2026 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The cited rate was correct.

### TTM baseline

| $ millions | FY 2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 0.000 | 0.000 | 0.000 | **0.000 D** |
| Net income attributable to common | (75.449) | 23.268 | (75.711) | **23.530 D** |
| D&A | 0.489 | 0.260 | 0.262 | **0.487 D** |
| PP&E capex | 0.875 | 0.000 | 0.273 | **0.602 D** |
| Working-capital investment/(release) | 1.270 | 0.832 | 4.980 | **(2.878) D** |

Sources: [Lithium Argentina 2025 Form 20-F, Item 18, consolidated statements](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm); [Q3 2026 interim statements, statements of comprehensive income and cash flows, pp. 2–4](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm).

All five TTM calculations were reproduced. No correction was required.

### Financing, shares and excess assets

The following were also reproduced:

- Latest debt: **$588.50036 million D**.
- Opening invested capital: **$1,317.37636 million D**.
- `L = $588.50036m ÷ $1,317.37636m = 44.672151% D`.
- Diluted shares: **173.1 million**.
- Pro-forma excess assets: **$76.681 million D/J**.
- Probabilities sum to exactly **1.00**.

The October note repurchase and January repayment were retained. Every corrected balance sheet satisfied `invested capital = debt + operating equity`, and every owner-cash bridge satisfied `NI − net investment + net borrowing`, with maximum residuals below $0.000001 million.

### Period-1 check

| Outcome | Revenue | EBITDA margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 293.530 | 46.37% | 12.113 | 29.022 | 54.895 |
| O2 | 293.530 | 46.37% | 28.670 | 29.022 | 54.895 |
| O3 | 293.530 | 46.37% | 36.948 | 29.022 | 54.895 |
| O4 | 293.530 | 46.37% | 23.003 | 29.022 | 54.895 |
| O5 | 293.530 | 46.37% | 47.838 | 29.022 | 54.895 |
| O6 | 243.855 | 34.57% | 9.320 | 29.022 | 34.165 |
| O7 | 204.718 | 21.62% | 6.500 | 24.350 | 20.021 |

The healthy-path revenue remains 11.2% below the annualized Q3 run rate. Its 39kt production is 4% above the 2026 guidance midpoint, but period 1 consists predominantly of 2027. The primary evidence does not contradict that timing assumption. O6 and O7 differences follow their defined impairment and distress mechanisms.

The latest listed company release before the November 14 valuation date remained the November 10 Q3 report; no post-valuation filing exists because the valuation and review dates are the same. [Lithium Argentina news-release index](https://investors.lithium-argentina.com/news-events/news-releases).

## Corrected valuation

### Sequential correction path

| Outcome | Modeled | NOPAT correction | Finite lives | PPG sustaining correction |
|---|---:|---:|---:|---:|
| O1 | 2.4633 | 2.5065 | 2.3484 | **2.3484** |
| O2 | 3.6326 | 3.7663 | 3.4941 | **3.4941** |
| O3 | 6.5480 | 6.9909 | 6.4050 | **6.4050** |
| O4 | 5.4056 | 5.7881 | 5.0881 | **5.0611** |
| O5 | 9.4899 | 10.2723 | 9.1690 | **9.1421** |
| O6 | 0.0000 | 0.0000 | 0.0000 | **0.0000** |
| O7 | 0.0000 | 0.0000 | 0.0000 | **0.0000** |
| **Weighted** | **4.7518** | **5.0483** | **4.5747** | **4.5663** |

### Corrected terminal economics and value

| Outcome | Terminal NOPAT | Net investment | Implied RONIC | Terminal owner cash | Explicit PV | Finite terminal PV | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 51.858 | 10.849 | 9.56% | 28.674 | 204.977 | 124.847 | 406.506 | **$2.35** |
| O2 | 86.543 | 18.105 | 9.56% | 56.344 | 276.179 | 251.960 | 604.820 | **$3.49** |
| O3 | 207.940 | 43.502 | 9.56% | 152.066 | 326.225 | 705.799 | 1,108.706 | **$6.41** |
| O4 | 182.097 | 38.096 | 9.56% | 132.147 | 218.831 | 580.573 | 876.085 | **$5.06** |
| O5 | 338.180 | 70.749 | 9.56% | 255.534 | 340.078 | 1,165.737 | 1,582.496 | **$9.14** |
| O6 | — | — | — | — | (93.593) | — | (16.912) | **$0.00 floor** |
| O7 | — | — | — | — | — | — | — | **$0.00** |

O1–O6 include the same $76.681 million excess-asset addition as the model. O7 excludes it because its restructuring mechanism leaves liquidity behind creditor claims.

The full reproducible calculation is in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/LAR/LAR-20261115T041719Z-5185/workings/04-refute-recompute.ps1>).

## Outcome and probability challenge

No outcome or probability defect was found:

- O7 retains precedence whenever restructuring or default occurs.
- O6 covers operating impairment without default.
- O1–O5 are mutually exclusive asset-development mechanisms.
- The cross-cutting price, permitting, financing and execution risks remain conditions within those outcomes.
- No primary evidence through the valuation date establishes another distinct mechanism that must be added.
- The 18%/27%/14%/13%/18%/8%/2% probabilities retain their original evidence and sum exactly to one.

Values did not influence these probability judgments.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal investment used common NI rather than NOPAT. Correct formula is `NOPAT × g/r`; recommend replacing periods 9–10 and terminal fade. | Confirmed | Yes | O1 +$0.04; O2 +$0.13; O3 +$0.44; O4 +$0.38; O5 +$0.78; O6/O7 $0.00; weighted **+$0.30 exact** |
| R2 | Assumption | Growing perpetuity exceeded documented Stage 1, Stage 2 and PPG lives. Use asset-specific finite annuities until further reserves/extensions are established. | Partly confirmed | Yes | O1 −$0.16; O2 −$0.27; O3 −$0.59; O4 −$0.70; O5 −$1.10; O6/O7 $0.00; weighted **−$0.47 estimate** |
| R3 | Calculation error | PPG sustaining capex was $0.350m gross rather than the disclosed $324/t, or $16.2m at 50kt. | Confirmed | Yes | O4 −$0.03; O5 −$0.03; other outcomes $0.00; weighted **−$0.01 exact relative to disclosed input** |
| R4 | Assumption | RIGI is generally available to qualifying projects and therefore is not a moat. Retain its tax and regulatory economics but reclassify it as support rivals can obtain. | Confirmed | Yes | O1–O7 and weighted **$0.00 exact** |
| R5 | Calculation error | “Pre-fade” sensitivity retained faded periods 9–10. Holding period-8 ratios throughout raises the sensitivity, but not principal values. | Confirmed | Yes | Principal: $0.00 all outcomes/weighted. Sensitivity: O1 +$0.05; O2 +$0.08; O3 +$0.18; O4 +$0.13; O5 +$0.27; weighted **+$0.12 exact** |
| R6 | Assumption | O2 module capex is mechanically scaled from a different technology study; no module-specific budget is disclosed. | Unresolved | No | Cannot compute without approved module capital, timing and vendor terms |
| R7 | Assumption | Stage 2 and PPG D&A are judgments without disclosed depreciation schedules. | Unresolved | No | Cannot compute without book and tax depreciation by asset class |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Steady Harvest | $2.46 | **$2.35** |
| O2 — Modular Growth | $3.63 | **$3.49** |
| O3 — Cauchari Buildout | $6.55 | **$6.41** |
| O4 — PPG First | $5.41 | **$5.06** |
| O5 — Dual Buildout | $9.49 | **$9.14** |
| O6 — Operating Impairment | $0.00 | **$0.00** |
| O7 — Financial Restructuring | $0.00 | **$0.00** |
| **Weighted** | **$4.75** | **$4.57** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 18% → 18% | $2.46 → $2.51 |
| R1 | O2 | 27% → 27% | $3.63 → $3.77 |
| R1 | O3 | 14% → 14% | $6.55 → $6.99 |
| R1 | O4 | 13% → 13% | $5.41 → $5.79 |
| R1 | O5 | 18% → 18% | $9.49 → $10.27 |
| R2 | O1 | 18% → 18% | $2.51 → $2.35 |
| R2 | O2 | 27% → 27% | $3.77 → $3.49 |
| R2 | O3 | 14% → 14% | $6.99 → $6.41 |
| R2 | O4 | 13% → 13% | $5.79 → $5.09 |
| R2 | O5 | 18% → 18% | $10.27 → $9.17 |
| R3 | O4 | 13% → 13% | $5.09 → $5.06 |
| R3 | O5 | 18% → 18% | $9.17 → $9.14 |
| R4 | O2/O3/O5 | Unchanged | Values unchanged; moat classification corrected |
| R5 | O1–O5 | Unchanged | Principal values unchanged; sensitivity corrected |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Steady Harvest | 18% | **$2.35** |
| O2 | Modular Growth | 27% | **$3.49** |
| O3 | Cauchari Buildout | 14% | **$6.41** |
| O4 | PPG First | 13% | **$5.06** |
| O5 | Dual Buildout | 18% | **$9.14** |
| O6 | Operating Impairment | 8% | **$0.00** |
| O7 | Financial Restructuring | 2% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$4.57** |