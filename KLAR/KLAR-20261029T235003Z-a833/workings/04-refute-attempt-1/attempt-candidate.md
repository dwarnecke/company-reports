# Findings

The audit reproduces the original $11.98 scenario value before corrections, but finds six applied valuation issues. Correcting them reduces the probability-weighted value to **$9.61 per share**. The largest error was treating $1.260 billion as distributable excess assets without retaining capital required by Klarna’s disclosed Pillar 2 guidance.

Primary sources were re-read through 2026-10-29 20:59:47 CDT. Reproducible calculations are in [refute.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/KLAR-20261029T235003Z-a833/refute.ps1:1).

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O5 | [Q2 earnings release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm), pp. 9–10; `model.ps1`, P1 formula | The report said P1 combined guided Q4 components with 2027 economics. The code combined only GMV, applied 2027 take/cost rates to the whole period, and counted 64/92 Q4 plus 302/365 of 2027—366 days. | Use 63/92 of implied Q4 revenue/AOI and latest-quarter D&A/capex, plus 302/365 of 2027 outcome economics. | N/A | O1 +$0.03; O2 +$0.10; O3 +$0.48 unfloored; O4 +$0.24 unfloored; O5 +$1.14 unfloored; weighted reported **+$0.05**. | Yes |
| F2 | Material | Assumption | O1–O4 | 2025 20-F, Regulatory Capital Requirements, pp. 142–143; [2025 SREP](https://investors.klarna.com/News--Events/news/news-details/2025/The-Swedish-FSAs-Supervisory-Review-and-Evaluation-Process-2025-SREP-2025-Tvs0BT0XEw/default.aspx), requirements and guidance | The $1.260 billion excess-asset add-on ignored CET1 needed to meet supervisory guidance. CET1 was $1.583 billion, RWA $10.062 billion, the disclosed CET1 requirement 8.6%, and CET1-covered Pillar 2 guidance 5.0%. Distributions also require SFSA permission. | Cap excess assets at `1,583 − 13.6% × 10,062 = $214.57m`. This is an upper bound because current RWA and SFSA permission are unavailable. | **Rejected** | O1–O4 −$2.76 unfloored each; O5 $0; weighted reported **−$1.99**. | Yes |
| F3 | Material | Calculation error | O1–O4 | 2025 20-F, Note 3 interest-income table, F-30; Q2 interim, Notes 4–5; model code | The model added excess liquid assets but never removed their income. Reported interest income includes debt-security income, while modeled interest-take rates remained calibrated to reported interest income. | Remove after-tax income on the corrected $214.57 million excess balance. At 4.98% and 25% tax, annual income is $8.01 million and its perpetuity PV is $87.30 million. | N/A | O1–O4 −$0.23 unfloored each; weighted reported **−$0.17**. Estimate. | Yes |
| F4 | Material | Assumption | O1 | 2025 20-F, Liquidity and Capital Resources, pp. 141–143; Q2 release pp. 8–10 | A bank licence and deposits provide funding access, but the filings say deposit rates are competitive and disclose several alternative funding channels. They do not demonstrate a funding cost rivals cannot match. | Reclassify the licence as regulatory/funding capability, not a structural moat, and reduce O1 terminal RONIC from 9.50% to `r=9.18%`. | **Rejected** | O1 −$0.21; weighted **−$0.06**. | Yes |
| F5 | Minor | Calculation error | O1–O3 | Terminal formula in `model.ps1` | Terminal reinvestment used common NI rather than NOPAT, contrary to the required RONIC check. NCI is an ownership claim, not an operating-capital return. | Set terminal reinvestment to `NOPAT × g / RONIC`; retain common NI in owner cash. | N/A | O1 −$0.10; O2 −$0.06; O3 −$0.02 unfloored; weighted reported **−$0.05**. | Yes |
| F6 | Material | Assumption | O1–O5 | 2025 20-F, consolidated income statement F-5; Q2 interim pp. 2 and 5 | The model used NCI equal to 0.2% of revenue. Klarna attributed $21 million to NCI in 2025 and $11 million in H1 2026, approximately the AT1 coupon run rate. The percentage understated the claim in every modeled path. | Use a constant $21 million annual NCI/AT1 claim while operating; stop it at O5 resolution. | **Rejected** | O1 −$0.14; O2 −$0.28; O3 −$0.44; O4 −$0.45; O5 −$0.11 unfloored; weighted reported **−$0.16**. | Yes |
| F7 | Minor | Calculation error | O4 | Stated partition rule and `model.ps1` raw-O4 condition | O4 had trust cause plus simultaneous consumer and merchant declines exceeding 10% in P1, but the code prohibited that decline test until P2. | Mark O4 as passing from P1. | N/A | $0; cash flows and probability unchanged. | Yes |
| F8 | Material | Assumption | O1–O5 | Model balance-sheet schedules | The “operating balance sheet” rolls one common-invested-capital total as prior IC plus modeled investment. Its zero tie is therefore tautological; it does not independently forecast receivables, deposits, liquid assets, debt or regulatory capital. | Build a complete financial-institution balance sheet in a later revision. Until then, do not treat the zero tie as a financing-capacity test. | **Unresolved** | Cannot compute independently because the missing asset, deposit and regulatory-capital schedules are the inputs needed to measure the effect. | No |
| F9 | Material | Assumption | O1–O4 | Q2 interim Note 10, pp. 17–18; Q2 release pp. 6 and 10 | Gain-on-sale revenue continues through P10 although the identified German arrangement is a 24-month contract. However, the company also had U.S. arrangements and stated that offloading is central to its strategy and expected H2 activity to increase. | Do not remove it in the central case; test cessation after P2 as a downside bound. | **Weakened** | Unapplied upper bound: O1 −$6.08, O2 −$4.56; reported downside outcomes remain $0; weighted −$3.69. | No |
| F10 | Material | Assumption | Probabilities | Persisted `weigh.md`; Q2 release pp. 2–10 | The saved Weigh stage listed probabilities without the required supporting and contrary rationale. Re-review supports retaining them: operating momentum and signed channels support O1/O2; controlled 0.52% PCL and improving delinquencies argue against increasing O3/O5; regulatory and conduct exposure supports a non-zero O4. | Restore the rationale; retain probabilities because no sourced contradiction requires a change. | **Supported after correction** | $0. | Yes |

## Corrections

### Baseline, rate and original arithmetic

The independently reconstructed TTM bridge remains correct:

| Line | FY2025 | H1 2026 | H1 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 3,509 | 2,054 | 1,524 | **4,039** |
| Common NI | −294 | −1 | −153 | **−142** |
| D&A | 125 | 44 | 77 | **92** |
| Capex | 30 | 16 | 14 | **32** |
| Working-capital investment | 1,602 | 666 | −1,835 | **4,103** |
| Other reinvestment | 279 | — | — | **279** |

Owner cash is `−142 + 92 − 32 − 4,103 − 279 = −4,464`.

The rate also survives refutation. Treasury’s nominal ten-year yield was 4.98% on 2026-10-29, and Damodaran’s 2026-10-01 trailing-12-month adjusted-payout ERP was 4.20%, so `r = 0.0498 + 0.0420 = 0.0918`. [Treasury rate table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The probability total remains exactly 1.00. Repeated-multiplication discounting gives a P10 accumulation factor of `2.4067495522946326063221543289`.

### Corrected P1

| Outcome | Corrected revenue | Corrected AOI | D&A | Capex | Tax | Corrected owner cash after $21m NCI |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 4,725.15 | 446.52 | 103.04 | 53.09 | 44.13 | −4.03 |
| O2 | 4,470.73 | 294.74 | 97.44 | 42.61 | 17.88 | −78.92 |
| O3 | 3,840.25 | −291.56 | 86.66 | 30.14 | 15.36 | −601.67 |
| O4 | 3,451.76 | 38.33 | 75.12 | 24.32 | 13.81 | −199.78 |
| O5 | 2,960.48 | −1,121.02 | 59.72 | 16.24 | 11.84 | −1,540.20 |

Later operating assumptions are unchanged except for the constant $21 million NCI claim. O4’s P1 partition flag is corrected to pass.

### Corrected terminal treatment

Before the NCI normalization, correcting the moat and NOPAT calculations changes terminal values as follows:

| Outcome | Modeled TV | TV after removing moat premium | TV after NOPAT reinvestment |
|---|---:|---:|---:|
| O1 | 13,531.66 | 13,339.49 | 13,247.33 |
| O2 | 5,141.24 | 5,141.24 | 5,083.20 |
| O3 | 727.94 | 727.94 | 712.84 |

The constant NCI claim then lowers explicit and terminal common cash further. O4 retains a negative continuing value, and O5 remains a zero-recovery resolution valuation.

Existing debt is still not subtracted again because common NI is after funding costs. SBC remains expensed, shares remain fixed, and owner funding follows the accepted policy.

## Workings

The original formulas were first reproduced without corrections: O1 $25.32, O2 $11.43, and O3–O5 $0 after the common floor. Thus the differences below arise from identified findings, not inability to reproduce the model.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Network compounds | $25.32 | **$21.91** |
| O2 Payment utility | $11.43 | **$8.20** |
| O3 Credit retreat | $0.00 (−$1.99 unfloored) | **$0.00 (−$4.95 unfloored)** |
| O4 Trust fracture | $0.00 (−$1.11 unfloored) | **$0.00 (−$4.30 unfloored)** |
| O5 Resolution loss | $0.00 (−$18.14 unfloored) | **$0.00 (−$17.11 unfloored)** |
| Probability-weighted | $11.98 | **$9.61** |

## Sensitivity

One joint sensitivity covers only findings not applied:

- Gain-on-sale revenue ends after P2. Its impact is an upper-bound downside because the calculation assumes 75% of eliminated revenue would otherwise become owner cash; actual variable-cost and reinvestment reductions would soften it.
- Klarna retains an additional 200-basis-point internal CET1 buffer above requirement plus Pillar 2 guidance.
- The extra buffer overlaps the applied excess-asset and excess-income corrections. That overlap is netted: the smaller excess balance also reduces the amount of income removed.

| Joint sensitivity | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| Gain cessation + 200 bp extra CET1 buffer | $15.52 | $3.33 | $0.00 | $0.00 | $0.00 | **$5.69** |

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---|
| P1 component timing and 365-day correction | O1 | 0.27 → 0.27 | $25.32 → $25.35 |
|  | O2 | 0.45 → 0.45 | $11.43 → $11.53 |
|  | O3 | 0.17 → 0.17 | $0.00 → $0.00 |
|  | O4 | 0.08 → 0.08 | $0.00 → $0.00 |
|  | O5 | 0.03 → 0.03 | $0.00 → $0.00 |
| Remove unsupported terminal moat premium | O1 | 0.27 → 0.27 | $25.35 → $25.14 |
| Reinvestment based on NOPAT | O1 | 0.27 → 0.27 | $25.14 → $25.04 |
|  | O2 | 0.45 → 0.45 | $11.53 → $11.47 |
| Regulatory-capital cap on excess assets | O1 | 0.27 → 0.27 | $25.04 → $22.28 |
|  | O2 | 0.45 → 0.45 | $11.47 → $8.71 |
| Remove excess-asset income | O1 | 0.27 → 0.27 | $22.28 → $22.05 |
|  | O2 | 0.45 → 0.45 | $8.71 → $8.48 |
| Normalize NCI/AT1 claim | O1 | 0.27 → 0.27 | $22.05 → $21.91 |
|  | O2 | 0.45 → 0.45 | $8.48 → $8.20 |
| Common floor remains binding after all corrections | O3 | 0.17 → 0.17 | $0.00 → $0.00 |
|  | O4 | 0.08 → 0.08 | $0.00 → $0.00 |
|  | O5 | 0.03 → 0.03 | $0.00 → $0.00 |
| All applied findings | Weighted | 1.00 → 1.00 | **$11.98 → $9.61** |

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Network compounds | 0.27 | $21.91 |
| O2 | Payment utility | 0.45 | $8.20 |
| O3 | Credit retreat | 0.17 | $0.00 |
| O4 | Trust fracture | 0.08 | $0.00 |
| O5 | Resolution loss | 0.03 | $0.00 |
| **Total / scenario value** |  | **1.00** | **$9.61** |