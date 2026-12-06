# BRK.B refute

Valuation date: **2026-10-27**. Dollars are millions except per-share amounts. **S** = sourced fact, **D** = derived, **J** = judgment. Primary sources were retrieved 2026-10-27, 21:27–22:00 CDT.

The corrected probability-weighted scenario value is **$369.47 per Class B share**, down **$7.55** from $377.02. One material valuation assumption is rejected: O6 raised manufacturing and service/retail margins after the model’s own P7 cutoff for PCC’s time-boxed advantage even though Research identified no structural moat for those groups or hypothetical acquired businesses. Reverting those terminal margins toward the latest filed group margins reduces O6 from **$453.06 to $421.62**. Every other outcome’s DCF arithmetic reproduces exactly.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition of a material assumption | Signed per-share effect by outcome and weighted | Applied or not |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Assumption | O6 | Berkshire says most PCC sales are under long-term agreements but customers may terminate; competing and alternative processes can make many of the same parts. The filing gives no contract-expiry schedule. Latest H1 after-tax margins derive to **12.80%** for Manufacturing and **3.02%** for Service/Retail/McLane/Pilot, not O6’s terminal 17.0% and 4.7%. [2025 Form 10-K, Business pp. K-12–13; Note 26 pp. K-108–110](https://www.berkshirehathaway.com/2025ar/2025ar.pdf); [Q2 2026 Form 10-Q, Note 24 pp. 30–32](https://www.berkshirehathaway.com/qtrly/2ndqtr26.pdf). | PCC has a present switching/qualification barrier—700 fire-affected parts were sole-sourced—but its durability was wrongly labeled time-boxed through P7 without a disclosed end date. O6 then increased broader Manufacturing margin from 15.0% at P7 to 17.0% at P10 and Service/Retail from 3.9% to 4.7%. Neither uplift rests on a named structural moat. | Keep the current barrier but treat durability as unresolved and give it no terminal uplift. Fade O6 Manufacturing from 15.0% at P7 to 13.0% at P10 and Service/Retail from 3.9% to 3.2%, near filed history; leave the three identified structural moats unchanged. | **Rejected** for post-P7/terminal uplift; current PCC barrier remains supported, durability unresolved. | O1–O5 $0.00; **O6 −$31.44**; O7 $0.00; **weighted −$7.55 (estimate)**. | **Applied** |
| F2 | Material | Assumption | O2–O7 | The $30 billion threshold is a repurchase restriction, not a regulatory or operating-capital requirement. Berkshire says liquidity is paramount and some cash supports insurance and extreme scenarios; U.S. insurer statutory surplus was approximately **$333 billion**. State regulators set minimum capital, but Berkshire does not disclose the cash/T-bills actually distributable. [Q2 2026 10-Q, Note 18 p. 22 and MD&A p. 48](https://www.berkshirehathaway.com/qtrly/2ndqtr26.pdf); [2025 Form 10-K, CEO letter p. 8 and Business/insurance pp. K-26–27](https://www.berkshirehathaway.com/2025ar/2025ar.pdf). | Treating $322,430 as a precisely separable excess asset is unsupported by the cited $30 billion floor. The model labeled the floor J but added the result dollar-for-dollar. | Keep $322,430 only as a provisional base because no primary source supplies a better point estimate; show additional operating reserve explicitly as a sensitivity. | **Unresolved.** | Removing the full claimed excess gives a maximum direct-asset downside bound: O1 $0; O2–O7 **−$150.62 each**; **weighted −$149.11**. A full operating-reserve model would restore the reserve’s interest income, making the net effect less negative. | **Not applied** |
| F3 | Material | Calculation error | O2–O7 | Consolidated interest expense is **$5,195 TTM = $5,069 FY2025 + $2,636 H1 2026 − $2,510 H1 2025**. [2025 Form 10-K, Note 26 p. K-110](https://www.berkshirehathaway.com/2025ar/2025ar.pdf); [Q2 2026 10-Q, Note 24 p. 32](https://www.berkshirehathaway.com/qtrly/2ndqtr26.pdf). | The model called `g/(reinvestment/net income)` RONIC. Net income is after interest; RONIC must use NOPAT. | With constant nominal debt, use `NOPAT = NI + 5,195 × (1−tax)` and `RONIC = g / (net reinvestment/NOPAT)`. | n/a | **$0.00 for every outcome and weighted**; this corrects the terminal-economics test, not cash flows or TV. | **Applied** |
| F4 | Material | Calculation error | O5 | O5’s only terminal pass condition is a stated **12.1%** cumulative impairment/disposal share, yet its P8–P10 operating assets remain unchanged. Berkshire reduces impaired carrying values and records the loss. [2025 Form 10-K, Note 1(k)–(m), pp. K-74–76](https://www.berkshirehathaway.com/2025ar/2025ar.pdf). | The partition variable was shown beside, but not rolled into, the balance sheet. Without the impairment line, the schedule did not fully forecast the test assigning O5. | Reduce other operating assets, invested capital and operating equity by cumulative economic impairments of $3,029 at P8, $5,005 at P9 and $7,968 at P10. Do not deduct them from owner cash again: deployment cash was deducted in P1–P7 and lower continuing earnings already capture the economic loss. | n/a | **O5 $0.00; weighted $0.00**. | **Applied** |
| F5 | Minor | Calculation error | O2–O7 | The calculation set P7 other reinvestment to zero in the “P7 ratios” terminal sensitivity while holding the other P7 ratios. | The stated sensitivity did not hold all pre-fade reinvestment ratios. | Hold P7 other reinvestment/revenue as well. | n/a | **$0.00 base value for every outcome and weighted**; sensitivity-only correction. | **Applied** |
| F6 | Minor | Assumption | O2–O7 | Filed working-capital investment/revenue ranged from **−6.77% to +4.96%** in 2021–2025 and was −1.55% TTM; the model normalized the opening amount to zero, then used a 5% marginal rate without a fitted historical bridge. [2025 Form 10-K, cash-flow statement p. K-71](https://www.berkshirehathaway.com/2025ar/2025ar.pdf); [Q2 2026 10-Q, cash-flow statement p. 7](https://www.berkshirehathaway.com/qtrly/2ndqtr26.pdf). | Five percent is a disclosed J and plausible, but not established by the volatile history. No sourced alternative is superior. | Retain 5% and show 0%/10% alternatives jointly with cash-reserve uncertainty. | **Unresolved, immaterial to the central conclusion.** | At 0%/10%: O2 **+$3.35/−$3.35**; O3 **+$3.16/−$3.16**; O4 **+$3.45/−$3.45**; O5 **+$4.39/−$4.39**; O6 **+$5.70/−$5.70**; O7 **+$4.63/−$4.63**; weighted **+$4.53/−$4.53**. | **Not applied** |
| F7 | Minor | Assumption/disclosure | O1, O5 | Versus the 10.55% Q2 normalized run-rate margin, O1 is **10.015%** lower and O5 **10.215%** lower. The model explicitly justified O2’s >10% difference but omitted these two. | This violated the model-stage disclosure test, not an arithmetic or evidence test. | State that O1 includes pre-event correlated stress before the P2 fracture and O5 starts the acquisition-underperformance mechanism in P1. | **Supported as outcome-conditional judgments.** | **$0.00 for O1, O5 and weighted.** | **Applied as disclosure; no value change** |

## Corrections and independent checks

### Filed baseline, hurdle, security and denominator

The filed TTM bridge reproduces without change:

| Line | FY2025 | H1 2026 | H1 2025 | TTM calculation and result |
|---|---:|---:|---:|---:|
| Revenue | 371,444 | 195,483 | 182,240 | **371,444 + 195,483 − 182,240 = 384,687** |
| Net income attributable to Berkshire shareholders | 66,968 | 35,773 | 16,973 | **66,968 + 35,773 − 16,973 = 85,768** |
| D&A | 13,476 | 7,116 | 6,594 | **13,476 + 7,116 − 6,594 = 13,998** |
| Capex | 20,927 | 10,631 | 9,139 | **20,927 + 10,631 − 9,139 = 22,419** |
| Working-capital investment | (2,355) | 886 | 4,463 | **−2,355 + 886 − 4,463 = −5,932**, a release |

Sources: Berkshire’s [2025 Form 10-K, statements pp. K-69–71 and Note 26 pp. K-108–110](https://www.berkshirehathaway.com/2025ar/2025ar.pdf), and [Q2 2026 Form 10-Q, statements pp. 4–7 and Note 24 pp. 27–32](https://www.berkshirehathaway.com/qtrly/2ndqtr26.pdf). All results are D from S inputs.

The discount rate also survives: Treasury’s 2026-10-27 daily table reports the **4.99%** nominal ten-year par yield, and Damodaran’s 2026-10-01 update reports a **4.20%** trailing-12-month adjusted-payout U.S. ERP.

```text
r = 0.0499 + 0.0420 = 0.0919
```

[U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-10-27 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, 2026-10-01 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

The security remains **Berkshire Hathaway Inc. Class B common stock (NYSE: BRK.B)**. The 2026-07-29 cover page reports 488,450 Class A and 1,408,035,161 Class B shares. At 1,500 B shares per A share, the constant denominator is **2,140,710,161 B-equivalent shares** (D). [Q2 2026 10-Q, cover and Note 18 pp. 21–22](https://www.berkshirehathaway.com/qtrly/2ndqtr26.pdf).

### O6 corrected schedule and value

Only P8–P10 margins change. Revenue, D&A, capex, working capital, deployment cash, debt, shares and excess assets remain as modeled.

The moat recheck leaves insurance funding, BNSF efficient scale and BHE’s installed regulated territories structural, with the modeled erosion channels of ratings/regulatory capital, truck or rail substitution, and regulatory disallowance. PCC is corrected as follows:

| Item | Correct bucket | Benefit | Present barrier | End/erosion condition | Durability used here |
|---|---|---|---|---|---|
| PCC sole-source/long-term aerospace positions | Switching costs and lock-in | Retained demand and potential pricing/volume stability | Qualified sole-source production for hundreds of critical parts; long-term orders and compensation on some customer terminations | Customer termination, qualification of alternatives, competing processes or aircraft-program end | **Outcome-dependent—O6 only while the barrier remains evidenced; no terminal credit because O6 does not test its persistence** |

This rejects the invented P7 expiry date without promoting the position to structural. Product quality, aerospace demand, management execution and hypothetical future acquisitions remain product merit, market opportunity or capability—not moats.

| O6 line | P8 (2034-10-27) | P9 (2035-10-27) | P10 (2036-10-27) |
|---|---:|---:|---:|
| Manufacturing after-tax margin | 14.333% | 13.667% | 13.000% |
| Service/Retail after-tax margin | 3.667% | 3.433% | 3.200% |
| Revenue | 539,002.9 | 555,189.3 | 571,861.6 |
| Net income attributable to common | 61,484.2 | 62,561.2 | 63,463.2 |
| + D&A | 20,482.1 | 20,986.2 | 21,502.0 |
| − capex | (31,262.2) | (31,923.4) | (32,596.1) |
| − working-capital investment | (912.5) | (809.3) | (833.6) |
| − other reinvestment | — | — | — |
| **Owner cash flow** | **49,791.6** | **50,814.6** | **51,535.5** |
| PV owner cash at 9.19% | 24,643.0 | 23,032.6 | 21,393.3 |

The corrected P10 owner-cash margin is **9.012%**, below Weigh’s unsupported 10.5%–13% sizing range but still 180 on the opening owner-cash/share index of 100. The O6 partition test continues to pass: $65,851 is deployed by P7; the outcome-conditional seasoned-cohort cash needed for the stated 12%, 13% and 14% returns is $7,902, $8,561 and $9,219 in P8–P10; and all three insurance/BNSF/BHE validations remain above threshold. The mechanism and 24% probability therefore remain unchanged; only its central economics change.

```text
PV P1–P10 corrected owner cash                         224,161.467
P10 terminal value = 51,535.482896×1.03/(.0919−.03) 857,537.114
PV terminal value                                     355,978.907
+ provisional excess assets                           322,430.000
= corrected O6 equity value                           902,570.375
/ 2,140.710161m B-equivalent shares                       $421.62
```

At `r−100 bp`, O6 is **$478.31**; at `r+100 bp`, it is **$380.88**.

### Corrected terminal economics

Using TTM interest of $5,195 and the constant-debt policy, the corrected NOPAT check is:

| ID | P10 NI | P10 NOPAT | Net reinvestment | Reinvestment/NOPAT | Corrected RONIC | Previously reported |
|---|---:|---:|---:|---:|---:|---:|
| O2 | 38,914.0 | 43,018.1 | 8,640.1 | 20.08% | **12.45%** | 11.3% |
| O3 | 45,771.0 | 49,875.1 | 6,162.7 | 12.36% | **16.19%** | 14.9% |
| O4 | 46,776.8 | 50,880.9 | 8,819.3 | 17.33% | **12.98%** | 11.9% |
| O5 | 41,821.9 | 45,926.0 | 10,258.1 | 22.34% | **12.31%** | 11.2% |
| O6 corrected | 63,463.2 | 67,567.3 | 11,927.7 | 17.65% | **16.99%** | 18.1% |
| O7 | 51,215.6 | 55,319.6 | 9,633.2 | 17.41% | **17.23%** | 15.9% |

O6 would have been 19.16% on NOPAT before F1; its final 16.99% reflects both the formula repair and corrected margins. Every final RONIC remains above 9.19%. That is supportable at group level only through the structural insurance, BNSF and BHE moats; no PCC or generic acquisition uplift is credited in terminal margins.

### Balance sheet, fade, period 1 and partition

The opening operating-capital identity is correct:

```text
747,910 equity + 128,599 debt − 329,230 June excess
+ 6,800 Taylor payment = 554,079
```

For O2–O7, every annual identity `invested capital = operating equity + debt` and every roll `ICt = ICt−1 + capex − D&A + WC investment + other reinvestment` recomputes with zero difference before the O5 presentation repair.

O5’s corrected impairment linkage is:

| O5 line | P8 | P9 | P10 |
|---|---:|---:|---:|
| Cumulative impairment/disposal loss | 3,029.1 | 5,004.7 | 7,968.0 |
| Other operating assets, net | 307,526.9 | 305,551.3 | 302,588.0 |
| Invested capital | 684,307.2 | 692,705.6 | 700,000.5 |
| Operating common equity | 555,708.2 | 564,106.6 | 571,401.5 |

The corrected values when all P7 ratios—including other reinvestment/revenue—are held into terminal are **O2 $293.78, O3 $349.88, O4 $347.64, O5 $293.66, O6 $402.18 and O7 $373.39**. These replace $297.00, $352.85, $350.73, $317.44, $430.99 and $380.44. They are sensitivities, not corrected central values.

Period 1 passes the numerical checks after F7’s missing explanations are supplied. Revenue is within 1.30% of the $396,025 run rate in every outcome; capex and D&A are within 6.93% and 4.27%. Margin deviations over 10% are O1 −10.015%, O2 −18.183% and O5 −10.215%. O2 was already explained by insurance erosion; O1 reflects pre-fracture stress and O5 reflects acquisition drag beginning in P1. The $6,800 Taylor payment is taken from excess cash before valuation and Taylor receives a full forward twelve months in P1; unfiled July–October cash generation is not counted twice.

The ordered partition remains mutually exclusive and exhaustive. O1 is tested first; O2, O3 and O4 are priority-ordered three-period mechanisms; O5 and O6 use disjoint below/above-hurdle deployment returns; equality, missing data and every residual go to O7. The corrected O6 schedule still passes O6, and the repaired O5 balance sheet now contains the impairment variable that makes O5 pass.

Probabilities remain:

```text
1% + 9% + 7% + 5% + 13% + 24% + 41% = 100.0000000000%
```

No sourced finding changes a probability.

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Capital fracture | $0.00 | **$0.00** |
| O2 Insurance erosion | $306.50 | **$306.50** |
| O3 Utility compact break | $354.53 | **$354.53** |
| O4 Rail displacement | $352.64 | **$352.64** |
| O5 Deployment drag | $317.41 | **$317.41** |
| O6 Productive renewal | $453.06 | **$453.06 arithmetic; $421.62 after F1** |
| O7 Disciplined continuity | $382.90 | **$382.90** |
| **Probability-weighted** | **$377.02** | **$377.02 arithmetic; $369.47 corrected** |

The independent repeated-multiplication DCF reproduced the unrounded modeled values to less than $0.00000001 per share: O2 306.49859941; O3 354.53224877; O4 352.64201971; O5 317.40652982; O6 453.06043029; O7 382.89862494. The complete Decimal reproduction, including the known test `100/1.10 = 90.909090909091`, is in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BRK-B-20261028T021547Z-e946/refute_calc.ps1).

## Sensitivity

One joint sensitivity for the **not-applied** findings follows. Columns add an operating/insurance reserve above the $30 billion base and reduce provisional excess assets dollar-for-dollar; rows replace the 5% marginal working-capital rate. Values are corrected probability-weighted dollars per B share.

| Marginal WC rate \ additional reserve | $0bn | $50bn | $100bn | $150bn |
|---|---:|---:|---:|---:|
| 0% | $374.01 | $350.89 | $327.76 | $304.64 |
| **5% central** | **$369.47** | **$346.35** | **$323.23** | **$300.11** |
| 10% | $364.94 | $341.82 | $318.69 | $295.57 |

The reserve columns are nested bounds and the WC rows are mutually exclusive; they must not be added to one another or to F1. The table deducts reserve from the separately added asset without restoring its interest income, so it deliberately overstates the downside. Even $150 billion is not asserted as the correct reserve: Berkshire does not disclose the required amount.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital fracture | 1% | $0.00 |
| O2 | Insurance erosion | 9% | $306.50 |
| O3 | Utility compact break | 7% | $354.53 |
| O4 | Rail displacement | 5% | $352.64 |
| O5 | Deployment drag | 13% | $317.41 |
| O6 | Productive renewal | 24% | **$421.62** |
| O7 | Disciplined continuity | 41% | $382.90 |
| **Probability-weighted scenario value** |  | **100%** | **$369.47** |

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1: remove unsupported post-P7 Manufacturing and Service/Retail margin expansion | O6 | 24% → 24% | **$453.06 → $421.62** |
| F3: measure terminal return on new capital with NOPAT | O2–O7 | unchanged | Per-share values unchanged; RONIC corrected as shown |
| F4: link the O5 impairment test to operating assets and equity | O5 | 13% → 13% | $317.41 → $317.41 |
| F5: include P7 other-reinvestment ratio in the pre-fade sensitivity | O2–O7 | unchanged | Central values unchanged; sensitivity values corrected |
| F7: supply missing period-1 margin explanations | O1, O5 | unchanged | $0.00 → $0.00; $317.41 → $317.41 |