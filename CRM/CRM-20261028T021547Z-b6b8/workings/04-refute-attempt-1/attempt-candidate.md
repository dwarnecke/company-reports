# CRM refute stage

The corrected probability-weighted scenario value is **$218.34 per share**, up from **$206.43**. Four supported corrections were applied; outcome definitions and probabilities did not change.

`S` = sourced fact, `D` = reproduced calculation, `J` = judgment. Dollar amounts are USD millions unless stated otherwise.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition of material assumption | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| R1 | Material | Calculation error | O1–O5 | Salesforce separately reports amortization of capitalized contract-acquisition costs and cash paid to capitalize those costs. [FY2026 10-K, Cash Flows pp. 60–61](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Q2 FY2027 10-Q, Cash Flows p. 7](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [FY2024 10-K, Cash Flows p. 65](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm). | The model treated gross capitalized commissions as working-capital investment but omitted the related amortization already expensed in net income. TTM WC investment was therefore reported as a $465 release instead of the corrected $2,746 release. The 21.5%–81.3% historical ratios used to set forecast WC were likewise gross, not net. | Net contract-cost amortization against the capitalization cash flow, derive net WC, and use the five-year median corrected incremental-revenue ratio: 5.916%, rounded to 6%. | Baseline and forecast assumption rejected. | Estimate: O1 **+$39.79**; O2 **+$15.17**; O3 **+$19.23**; O4 **+$0.25**; O5 **−$0.82**; weighted **+$20.91**. | Yes |
| R2 | Material | Calculation error | O1, O2, O4 | After R1, the terminal schedules produced net reinvestment of $(538), $(385), and $(870), respectively. [Original terminal formula and schedules](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRM-20261028T021547Z-b6b8/model.md:542). | A perpetuity cannot distribute depreciating assets forever while preserving or growing revenue. | Add enough terminal replacement investment to make net terminal reinvestment at least zero. | — | Conditional on R1: O1 **−$6.47**; O2 **−$3.13**; O4 **−$4.77**; weighted **−$3.72**. | Yes |
| R3 | Material | Assumption | O3 | Research found no structural acquisition moat, and weigh explicitly said purchased growth receives no terminal return above `r`. Yet the model implied a 55% terminal return. [Weigh conclusion](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRM-20261028T021547Z-b6b8/weigh.md:62); [model terminal table](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRM-20261028T021547Z-b6b8/model.md:550). | The DCF contradicted its own moat classification. | Set O3 terminal reinvestment to `(g/r) × NOPAT`, making terminal return on new capital equal to 9.19%. | Rejected. | O3 **−$31.88**; weighted **−$5.10**, estimate. | Yes |
| R4 | Material | Calculation error | O5 | O5 specified zero common recovery but added $14,763 of excess assets to common. Salesforce had $39.5B principal debt; those assets remain in the creditor estate upon default. [Q2 10-Q, Note 8 and Liquidity](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [original O5](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRM-20261028T021547Z-b6b8/model.md:494). | Zero recovery and a separate $14,763 equity distribution cannot both be true. | Value only pre-default receipts; common recovery and separately added excess assets are both zero. | — | O5 **−$17.92**; weighted **−$0.18**, exact from `14,763/824`. | Yes |
| R5 | Material | Assumption | O1, O2 | Original terminal returns were 70% and 84%, versus a derived historical incremental return of 15.58%. O1 also uses 5% perpetual growth, while the Fed’s longer-run real-growth and inflation medians imply about 4% nominal. Salesforce discloses low entry barriers and AI-native workflow bypass risk. [FY2026 10-K, Competition and Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Federal Reserve September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). | Structural switching costs support returns above `r`, but do not establish these magnitudes. Expensed R&D and sales investment prevent a uniquely supported correction. | Retain the point estimate but test O1/O2 at 15.58% terminal RONIC and O1 at 4% growth. | Weakened and unresolved. | Standalone estimate at current rates/shares: O1 **−$100.21**; O2 **−$21.96**; weighted **−$37.72**. | No; included in joint sensitivity |
| R6 | Minor | Assumption | O1–O5 | The P1 quarterly components were allocated from the already-selected annual totals rather than independently forecast from the quarters. | This fails the clean component-build test, although the totals remain consistent with guidance and run rates. | Rebuild from quarters when Q3 results become available. | — | Cannot compute: no filed FY2028 quarterly guidance exists and the annual totals are not contradicted by primary evidence. | No |
| R7 | Minor | Assumption | O1–O5 | Q2 interest expense annualizes to $1,892, versus $1,825 modeled. Q3 guidance uses 827 diluted shares, versus 824 modeled, but excludes unresolved ASR settlement effects. [Q2 10-Q, Statements of Operations](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [Q2 earnings release, guidance footnote 5](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm). | The modeled values are plausible but not uniquely established at the valuation date. | Retain 824/$1,825 and include 827/$1,892 in the joint sensitivity. | — | Included in the joint sensitivity below. | No |

## Corrections

### TTM baseline

| Line | FY2026 | Current six months | Prior-year six months | TTM |
|---|---:|---:|---:|---:|
| Revenue | 41,525 | 22,478 | 20,065 | **43,938** |
| Net income | 7,457 | 5,633 | 3,428 | **9,662** |
| D&A excluding contract-cost amortization | 3,631 | 1,951 | 1,660 | **3,922** |
| Contract-cost amortization | 2,197 | 1,173 | 1,089 | **2,281** |
| Capex | 594 | 316 | 314 | **596** |
| Previously reported WC investment | 781 | (621) | 625 | **(465)** |
| Corrected net WC investment | **(1,416)** | **(1,794)** | **(464)** | **(2,746)** |

The TTM normalization is:

```text
Normalized NI = 9,662 − 4,245 × (1 − 0.235)
              = 6,414.575

Corrected owner cash
= 6,414.575 + 3,922 − 596 − (−2,746)
= 12,486.575

Corrected owner-cash margin
= 12,486.575 / 43,938
= 28.4186%
```

This avoids double counting: contract-cost amortization is not added separately because corrected working capital uses the net contract asset movement.

### Corrected working-capital history

| Fiscal year | Previously reported investment | Contract-cost amortization | Corrected net investment | Corrected WC/incremental revenue |
|---|---:|---:|---:|---:|
| FY2022 | 1,658 | (1,348) | **310** | 5.916% |
| FY2023 | 2,069 | (1,668) | **401** | 8.251% |
| FY2024 | 2,850 | (1,925) | **925** | 26.391% |
| FY2025 | 1,981 | (2,095) | **(114)** | (3.752%) |
| FY2026 | 781 | (2,197) | **(1,416)** | (39.008%) |

The five-year median is **5.916%**. The corrected schedules apply **6% of incremental revenue** to every outcome; using different 30%–50% coefficients by outcome lacked causal support.

### Corrected owner-cash schedules

Revenue, operating margin, net income, D&A, capex and partition variables remain as previously scheduled. Only WC, terminal reinvestment and O5 asset recovery changed.

| Outcome | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,680.3 | 10,380.6 | 11,474.6 | 12,547.2 | 13,652.0 | 14,788.4 | 15,853.2 | 16,959.2 | 18,051.7 | 19,191.7 |
| O2 | 3,359.4 | 9,514.2 | 9,966.7 | 10,387.8 | 10,766.2 | 11,150.9 | 11,564.1 | 12,009.2 | 12,319.2 | 12,541.7 |
| O3 | 3,287.8 | 7,438.7 | 8,219.6 | 8,974.9 | 9,736.1 | 10,558.5 | 11,369.0 | 11,907.3 | 12,415.3 | 12,917.4 |
| O4 | 2,347.8 | 7,888.0 | 7,473.6 | 7,007.5 | 6,424.0 | 5,769.7 | 5,149.9 | 4,529.0 | 3,786.3 | 3,057.6 |
| O5 valued receipts | 1,203.6 | 4,719.8 | 2,184.5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Corrected terminal and valuation

| ID | Terminal `g` | Terminal net reinvestment | Terminal owner cash | PV explicit cash | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 5.0% | 0.0 | 19,798.8 | 80,350.5 | 472,525.3 | 196,153.6 | 14,763 | 291,267.1 | **$353.48** |
| O2 | 3.0% | 0.0 | 12,588.9 | 62,520.3 | 203,375.4 | 84,424.8 | 14,763 | 161,708.0 | **$196.25** |
| O3 | 2.5% | 3,941.3 | 9,123.3 | 57,408.1 | 136,372.1 | 56,610.5 | 14,763 | 128,781.6 | **$156.29** |
| O4 | 0.0% | 0.0 | 2,139.4 | 34,990.5 | 23,280.1 | 9,664.0 | 14,763 | 59,417.5 | **$72.11** |
| O5 | — | — | — | 6,739.1 | 0 | 0 | **0** | 6,739.1 | **$8.18** |

For O3:

```text
Terminal reinvestment
= (g / r) × terminal NOPAT
= (0.025 / 0.0919) × terminal NOPAT
= 3,941.3
```

For O1, O2 and O4, replacement investment of $538.2, $385.1 and $870.1 respectively was inserted to eliminate perpetual asset liquidation. O1/O2 still imply exceptionally high returns; that unresolved issue is captured below.

## Checks that held

- `r = 0.0499 + 0.0420 = 0.091900000`. Treasury’s October 27, 2026 nominal ten-year par yield was 4.99%; Damodaran’s October 1 trailing-12-month adjusted-payout ERP was 4.20%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve); [Damodaran, Implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Probability total: `0.28 + 0.44 + 0.16 + 0.11 + 0.01 = 1.000000000`.
- Independent segment, income, discount-factor and terminal calculations reproduce every original outcome value to at least six decimals.
- The P1 totals remain inside the model’s disclosed guidance/run-rate justifications.
- The partition remains mutually exclusive by ordered precedence and jointly exhaustive through O2 as the residual. Each representative schedule continues to pass its assigned test.
- The switching-cost classification survives. Salesforce reports approximately 8% attrition and states that customers have invested substantial personnel and financial resources that make migration unattractive. The same filing identifies low entry barriers and AI-native workflow bypass as the erosion channel. The moat is therefore structural in O1/O2 but attacked explicitly in O4; no omitted moat was used to raise terminal returns. [FY2026 10-K, Competition and MD&A “Attrition”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm).
- The operating-balance-sheet arithmetic reconciles through `ΔIC = WC + capex + other reinvestment − D&A` and `owner cash = NI − ΔIC`. With debt constant and owner cash treated as distributed, implied equity changes by `ΔIC`. The original presentation omitted this sources-side roll but contained no further valuation arithmetic error.

Primary sources were retrieved **2026-10-27 21:57 CDT**. The reproducible decimal audit is in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRM-20261028T021547Z-b6b8/refute_calc.ps1:1).

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 | $320.16 | **$320.16** |
| O2 | $184.21 | **$184.21** |
| O3 | $168.94 | **$168.94** |
| O4 | $76.63 | **$76.63** |
| O5 | $26.91 | **$26.91** |
| Weighted | $206.43 | **$206.43** |

## Sensitivity

One joint downside sensitivity applies only findings not included in the corrected point estimate:

- O1 perpetual growth falls from 5% to 4%.
- O1/O2 terminal return on new capital is capped at the historical 15.58%.
- Interest becomes the Q2 annualized $1,892.
- Diluted shares become the Q3-guidance 827 million.

|  | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| Corrected point estimate | $353.48 | $196.25 | $156.29 | $72.11 | $8.18 | **$218.34** |
| Joint sensitivity | $251.44 | $172.83 | $154.93 | $71.16 | $7.98 | **$179.14** |
| Signed effect | **−$102.04** | **−$23.42** | **−$1.36** | **−$0.95** | **−$0.20** | **−$39.20** |

The O1/O2 RONIC cap replaces—and therefore overlaps—the applied zero-reinvestment floor. Interest and share-count changes also interact through terminal cash and the per-share denominator.

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
O1 | Agentic Platform | 0.28 | **$353.48**
O2 | Installed Compounder | 0.44 | **$196.25**
O3 | Acquisition Treadmill | 0.16 | **$156.29**
O4 | Workflow Displacement | 0.11 | **$72.11**
O5 | Solvency Break | 0.01 | **$8.18**
**Probability-weighted scenario value** |  | **1.00** | **$218.34**

Change log: Finding | ID | Probability before → after | Value before → after
---|---|---|---:
Correct net working capital and apply 6% coefficient | O1 | 0.28 → 0.28 | $320.16 → $359.95
Correct net working capital and apply 6% coefficient | O2 | 0.44 → 0.44 | $184.21 → $199.38
Correct net working capital and apply 6% coefficient | O3 | 0.16 → 0.16 | $168.94 → $188.17
Correct net working capital and apply 6% coefficient | O4 | 0.11 → 0.11 | $76.63 → $76.88
Correct net working capital and apply 6% coefficient | O5 | 0.01 → 0.01 | $26.91 → $26.09
End perpetual asset run-off | O1 | 0.28 → 0.28 | $359.95 → $353.48
End perpetual asset run-off | O2 | 0.44 → 0.44 | $199.38 → $196.25
End perpetual asset run-off | O4 | 0.11 → 0.11 | $76.88 → $72.11
Set acquisition-treadmill terminal return to `r` | O3 | 0.16 → 0.16 | $188.17 → $156.29
Remove excess assets from zero-recovery default | O5 | 0.01 → 0.01 | $26.09 → $8.18