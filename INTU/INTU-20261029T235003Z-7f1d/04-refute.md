# INTU — Refute

The corrected probability-weighted value is **$363.70 per diluted share**, down from $368.53. Three material corrections were applied; outcomes and probabilities remain unchanged.

Full workings are saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/INTU-20261029T235003Z-7f1d/refute.md), with reproducible calculations in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/INTU-20261029T235003Z-7f1d/refute_calc.ps1). Evidence was retrieved October 29, 2026, 20:42 CDT.

## Findings first

1. **The discount rate was wrong.** The October 29 Treasury 10-year par yield was 4.98%, while Damodaran’s newest published trailing-twelve-month adjusted-payout ERP was 4.14%, not 4.20%. The corrected rate is:

   `r = 0.0498 + 0.0414 = 0.0912`

   Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, October 29 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran, Equity Risk Premiums, September 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

2. **The terminal model extended QuickBooks’ moat to non-moat businesses.** The evidence supports present QuickBooks switching costs and accountant coordination—83% U.S. QBO retention and more than 65% of QBO customers using an accountant—but does not establish structural moats for Mailchimp, TurboTax, Credit Karma or ProTax. [Intuit Investor Day presentation, slides 65 and 73](https://investors.intuit.com/_assets/_fa7265d705ec84a3fce05c07cf47b9c0/intuit/db/923/10406/pdf/ID_FY27_PRINT_FINAL-rev2.pdf).

   Allocating all existing terminal “other reinvestment” to non-QuickBooks operations—most favorable to the old model—still leaves minimum reinvestment shortfalls of $639.7m in PF and $200.0m in CC. Correcting them reduces PF by $17.73 and CC by $5.09 per share.

3. **Excess assets were measured before two known valuation-date cash uses.** The $4.198bn estimate incorporated the August $750m debt repayment but omitted the $1.38-per-share dividend paid October 16 and a $31m late-July repurchase settled in August. Using 267.236m cover-page shares gives known uses of $399.8m and corrected excess assets of $3.798bn. [Intuit FY2026 Form 10-K, cover p. 2, liquidity pp. 46–48 and equity note](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm).

4. **The pre-fade sensitivity was incomplete but did not affect base values.** It held P5 operating ratios constant but retained the already-faded growth schedule. Because no unique pre-fade date was established, this is relabeled rather than applied.

## Corrections and checks

The filing-based TTM baseline was independently re-derived and holds:

| Line | Recomputed amount |
|---|---:|
| Revenue | $21,448m |
| Net income attributable to common | $4,566m |
| D&A | $846m |
| Capex | $221m |
| Working-capital investment | $4m |
| Net lending reinvestment | $292m |
| Owner cash flow | **$4,895m** |

Owner cash equals `4,566 + 846 − 221 − 4 − 292`. Inputs come from the [FY2026 10-K, statements of operations and cash flows, pp. 55 and 59](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm).

The independent rebuild also found:

- Original per-share values reproduced to less than $0.000001 before corrections.
- All 50 operating-balance-sheet checks closed; maximum residual was `3×10^-24` million.
- Period-one timing and all revenue, margin, capex and D&A inputs reproduced.
- Partition assignments remained PF `(B=1,C=1)`, CC `(1,0)`, CO `(0,1)`, CE `(0,0)`, with FD assigned by the prior distress gate.
- Probabilities sum exactly to 1.00.
- CO terminal RONIC remains 8.95% and CE 6.86%, both below the corrected 9.12% hurdle.
- Corrected consolidated RONIC is 16.17% for PF and 16.87% for CC; the remaining excess return is confined to the structurally protected QuickBooks business.
- The 268.236m diluted count remains supported by 267.236m cover-page shares plus approximately 1m dilutive equivalents.

## Formal deliverable

### Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | All; FD unchanged after floor | Treasury 4.98%; Damodaran ERP 4.14% | ERP was 6 bp too high | Use `r=9.12%` | Source error corrected | PF +$5.62; CC +$3.76; CO +$2.33; CE +$0.82; FD $0; weighted +$3.57, exact | Yes |
| F2 | Material | Assumption | PF, CC | QBO retention and accountant-coordination evidence | Consolidated RONIC let non-moat businesses inherit QuickBooks’ barrier | Cap non-QuickBooks terminal RONIC at `r` | Consolidated assumption rejected; BP-only excess return supported | PF -$17.73; CC -$5.09; weighted -$6.93, downside bound | Yes |
| F3 | Material | Calculation error | PF, CC, CO, CE | 10-K dividend and settlement disclosures | Known pre-valuation cash uses were omitted | Reduce excess assets by $399.8m | Timing corrected; remaining stub unresolved | -$1.49 each solvent outcome; weighted -$1.48, estimate | Yes |
| F4 | Minor | Calculation error | PF, CC, CO, CE | Prior pre-fade calculation | P5 ratios were held while growth continued fading | Relabel until a pre-fade date is established | No unique correction | Cannot compute uniquely without selecting a different path | No |

### Workings

| Outcome | Modeled value | Independent value at old inputs | Corrected recomputed value |
|---|---:|---:|---:|
| PF | $517.07 | $517.07 | **$503.46** |
| CC | $392.60 | $392.60 | **$389.79** |
| CO | $289.14 | $289.14 | **$289.98** |
| CE | $139.75 | $139.75 | **$139.08** |
| FD | $0.00 | $0.00 | **$0.00** |
| Probability weighted | $368.53 | $368.53 | **$363.70** |

### Sensitivity

The only joint unapplied sensitivity repeats FY2026 Q1’s still-unreported owner cash, repurchases and employee-plan cash uses in FY2027 Q1. Prior Q1 owner cash was approximately `446 + 209 − 38 − 636 − 208 = -227`; repurchases were $854m and net employee-plan cash use was $182m. [Intuit Q1 FY2026 Form 10-Q, cash-flow statement p. 8](https://www.sec.gov/Archives/edgar/data/896878/000089687825000048/intu-20251031.htm).

| Joint sensitivity | PF | CC | CO | CE | FD | Weighted value | Weighted change |
|---|---:|---:|---:|---:|---:|---:|---:|
| Repeat prior-Q1 owner cash, repurchases and employee-plan cash | -$4.71 | -$4.71 | -$4.71 | -$4.71 | $0 | **$359.04** | -$4.66 |

This is not applied because FY2027 Q1 remains unfiled and repurchases partly overlap the August 31 share count. It should not be added to another excess-cash or buyback sensitivity.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Correct latest published ERP and `r` | PF | 0.25 → 0.25 | $517.07 → $522.68 |
| Correct latest published ERP and `r` | CC | 0.49 → 0.49 | $392.60 → $396.37 |
| Correct latest published ERP and `r` | CO | 0.08 → 0.08 | $289.14 → $291.47 |
| Correct latest published ERP and `r` | CE | 0.17 → 0.17 | $139.75 → $140.57 |
| Correct latest published ERP and `r` | FD | 0.01 → 0.01 | $0.00 → $0.00 |
| Restrict structural excess return to QuickBooks | PF | 0.25 → 0.25 | $522.68 → $504.95 |
| Restrict structural excess return to QuickBooks | CC | 0.49 → 0.49 | $396.37 → $391.28 |
| Recognize known post-balance-sheet cash uses | PF | 0.25 → 0.25 | $504.95 → $503.46 |
| Recognize known post-balance-sheet cash uses | CC | 0.49 → 0.49 | $391.28 → $389.79 |
| Recognize known post-balance-sheet cash uses | CO | 0.08 → 0.08 | $291.47 → $289.98 |
| Recognize known post-balance-sheet cash uses | CE | 0.17 → 0.17 | $140.57 → $139.08 |
| Recognize known post-balance-sheet cash uses | FD | 0.01 → 0.01 | $0.00 → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| PF | Platform Flywheel | 0.25 | **$503.46** |
| CC | Core Carries | 0.49 | **$389.79** |
| CO | Consumer Offset | 0.08 | **$289.98** |
| CE | Core Erosion | 0.17 | **$139.08** |
| FD | Franchise Distress | 0.01 | **$0.00** |