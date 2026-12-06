# Adobe Inc. (ADBE) — Refute stage

All monetary amounts are USD millions except per-share values. `S` denotes a sourced fact, `D` a derived amount, and `J` a judgment. The valuation date remains **November 12, 2026**. No market quote, consensus estimate, price target, or reverse DCF was used.

## Findings

The independent reconstruction reproduced all four modeled values to the cent before corrections. Two confirmed errors affect value and largely offset:

- **R1, downward:** Terminal debt interest does not initially grow at `g`, although the Gordon calculation treated all terminal owner cash as growing at `g`. Correcting the financing transient reduces the weighted value by **$1.63 per share**.
- **R2, upward:** The model retained $2,000 of operating cash in invested capital but removed all interest income. Restoring only the estimated income earned by that operating balance adds **$1.55 per share**.
- The corrected probability-weighted value is therefore **$367.49**, versus **$367.57** modeled.

Other confirmed errors alter return metrics, moat classifications, or sensitivities rather than the base values:

- Terminal return on new capital was measured with net income and equity reinvestment rather than NOPAT and total reinvestment.
- Adobe currently has one reportable segment, so moat assignments to the former Digital Media and Digital Experience segments were wrong. The workflow moats are also outcome-dependent, not unconditionally structural.
- The W2 and W4 “period-5 ratios held forever” sensitivities generate perpetually increasing debt repayments and ultimately negative debt. Those two sensitivities are withdrawn.

Three material limitations remain unresolved: W3 does not disclose enough enterprise economics to prove that its named moat carries the modeled excess return; the valuation-date balance sheet is estimated from an August 28 filing; and the exact $2,000 minimum operating-cash requirement is not disclosed.

## Corrections

### R1 — Terminal financing transient

The terminal operating ratios make operating cash components and net borrowing grow at `g`, but interest is charged on opening debt. Unless terminal net borrowing equals `g × period-10 debt`, after-tax interest does not immediately grow at `g`.

For `n ≥ 1`, terminal opening debt is:

```text
D10 + N11 × ((1 + g)^(n−1) − 1) / g
= (D10 − N11/g) + (N11/g) × (1 + g)^(n−1)
```

Let:

```text
h = terminal interest rate × (1 − terminal tax rate)
G11 = NOPAT + D&A − capex − WC investment − other reinvestment + net borrowing
```

Then terminal owner cash comprises a growing component and a level component:

```text
OCFn = [G11 − h × N11/g] × (1 + g)^(n−1)
       − h × (D10 − N11/g)

Correct TV10 =
    [G11 − h × N11/g] / (r − g)
  + [−h × (D10 − N11/g)] / r
```

The original model instead used `OCF11/(r−g)`. The corrected formula was also verified by rolling 500 terminal years individually.

| Outcome | Period-10 debt | Terminal net borrowing | Level OCF component | Modeled PV terminal | Corrected PV terminal | Per-share effect |
|---|---:|---:|---:|---:|---:|---:|
| W1 | $8,254.88 | $569.00 | $437.15 | $115,164.49 | $114,310.51 | **$(2.19)** |
| W2 | 7,062.32 | 504.76 | 535.75 | 76,009.54 | 75,199.58 | **(2.08)** |
| W3 | 6,947.77 | 260.89 | 248.81 | 45,304.30 | 45,023.41 | **(0.72)** |
| W4 | 5,228.11 | — | Not applicable | 14,067.73 | 14,067.73 | **—** |

W4 has zero terminal growth and zero terminal net investment, so its original terminal formula remains valid.

### R2 — Operating-cash interest income

Adobe reported $171 of interest income for nine months FY2026 and stated that other income consists primarily of interest on cash, cash equivalents, and short-term fixed-income investments. Cash and investments were $6,595 at FY2025 and $5,639 at Q3 FY2026. ([Adobe Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), Note 15 p. 25 and MD&A pp. 33–35; retrieved November 12, 2026, 19:09 CT.)

The latest filed blended yield is estimated as:

```text
Annualized interest income = $171 × 4/3 = $228.00
Average cash and investments = ($6,595 + $5,639) / 2 = $6,117.00
Derived yield = $228 / $6,117 = 3.73%

Income on $2,000 operating cash = $2,000 × 3.73% = $74.55 pretax
PV of years 1–10 after-tax income = $360.75
PV of level terminal income = $243.33
Equity-value addition = $604.08
Per-share addition = $604.08 / 389.7 = $1.55
```

The terminal income is capitalized as a level perpetuity because the modeled $2,000 operating-cash balance is fixed. No income on the separately valued $3,299 of excess assets was restored.

This is a sourced-input estimate rather than an exact security-by-security yield. It adds **$1.55 per share to every outcome**.

### R3 — Return on new capital

The model reported return on new equity using net income and equity reinvestment. The required measure is total reinvestment against NOPAT:

```text
NOPAT = operating income × (1 − tax rate)
Cash-flow RONIC = g / (terminal net investment / terminal NOPAT)
Balance-sheet RONIC = (NOPAT11 − NOPAT10) / terminal net investment
```

| Outcome | Previously reported equity measures | Correct cash-flow RONIC | Correct balance-sheet RONIC | `r` |
|---|---:|---:|---:|---:|
| W1 | 76.70% / 72.79% | **44.55%** | **43.25%** | 9.51% |
| W2 | 51.71% / 48.50% | **30.13%** | **29.40%** | 9.51% |
| W3 | 50.63% / 48.23% | **29.84%** | **29.25%** | 9.51% |
| W4 | 0% / 0% | **0%** | **0%** | 9.51% |

The historical comparison also mixed invested-capital definitions. The model’s terminal capital retained $2,000 of operating cash, while the stated 61.57% historical ROIC excluded all cash.

Using FY2025 operating income, tax expense, debt, equity, and cash from Adobe’s statements:

```text
FY2025 tax rate = $1,604 / $8,734
FY2025 NOPAT = $8,706 × (1 − $1,604/$8,734) = $7,107.14

FY2024 invested capital excluding all cash = $11,847
FY2025 invested capital excluding all cash = $11,238

Consistent average invested capital
= [($11,847 + $2,000) + ($11,238 + $2,000)] / 2
= $13,542.50

Consistent FY2025 ROIC = $7,107.14 / $13,542.50 = 52.48%
```

The correct terminal RONICs for W1–W3 remain above `r`, requiring moat support, but are below the consistently measured historical ROIC. Source: [Adobe FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), consolidated balance sheets and income statements pp. 47–48, Note 18 p. 83; retrieved November 12, 2026, 19:09 CT.

### R4 — Moat reclassification

Adobe combined Digital Media, Digital Experience, and Publishing & Advertising into **one operating and reportable segment** in Q1 FY2026. Therefore, under the policy’s rule for a one-segment company, the current segment assignment is “Whole company.” ([Adobe Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), Note 15 pp. 24–25; retrieved November 12, 2026, 19:09 CT.)

The workflow advantages are also outcome-dependent: W1–W3 preserve selected barriers, while W4 explicitly extinguishes them. Calling them structural across the entire outcome distribution contradicted the outcome definitions.

| Item | Correct segment | Correct durability | End condition |
|---|---|---|---|
| Professional creative workflow captivity | Whole company | Outcome-dependent: credited beyond year 10 in W1 and W2 | AI/browser substitution, low-cost migration, open-format interoperability, or multihoming removes workflow friction |
| Installed enterprise Experience workflows | Whole company | Outcome-dependent: credited beyond year 10 in W1–W3 | Portable data/connectors and competing implementation ecosystems reduce migration costs |
| Narrow professional creation scale barrier | Whole company | Outcome-dependent: principally W1 and W2 | General-purpose AI or adjacent tools reproduce professional workflows |
| Issued IP, source code, and trade secrets | Whole company | Outcome-dependent; unchanged | Expiry, invalidation, leakage, design-around, or functional substitution |

The CMA’s evidence still supports historical professional switching friction and technical entry barriers, but it also documents possible multihoming and adjacent entry. ([UK CMA, Adobe/Figma provisional findings](https://assets.publishing.service.gov.uk/media/656f3c941104cf000dfa7563/Provisional_findings_report_3.pdf), ¶¶8.22–8.33, 9.21–9.31 and Chapter 11; retrieved November 12, 2026, 19:09 CT.)

No value changes: the DCF outcome branches already applied the moats conditionally.

### R5 — W3 moat carrier remains unresolved

W3’s corrected 29.84% cash-flow RONIC is supported in the model solely by enterprise Experience workflow captivity. Adobe no longer discloses separate Experience revenue, operating profit, NOPAT, or invested capital. The FY2025 former-segment disclosure provides revenue and gross profit, but not enough to test whether that business is large and profitable enough to carry W3’s company-wide excess return.

This is unresolved rather than disproved. It was not applied because no primary evidence supplies a defensible substitute return or a signed value adjustment. Separate Experience/Acrobat NOPAT and invested capital would settle it.

### R6 — Fade sensitivities

The independently reconstructed uncorrected sensitivities matched the model:

| Outcome | Modeled period-5-ratios-held value | Result after R1/R2 | Terminal financing test |
|---|---:|---:|---|
| W1 | $603.51 | **$605.09** | Sustainable under its stated financing path |
| W2 | 443.36 | Withdrawn | Period-10 debt $5,638.66; terminal net borrowing **$(50.87)** that grows at 2.5% |
| W3 | 284.12 | **286.36** | Sustainable under its stated financing path |
| W4 | 140.55 | Withdrawn | Period-10 debt $4,828.77; perpetual annual net borrowing **$(163.09)** at 0% growth |

W2 and W4 eventually produce negative debt while continuing to apply `L × net investment`. They are not valid perpetual sensitivities. Their base outcomes are unaffected because the actual W2 terminal net investment is positive and W4’s is zero.

## Independent checks that held

### Rate and constants

- Treasury’s November 12, 2026 nominal 10-year par yield was **5.10%**. ([U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 12 row; retrieved November 12, 2026, 19:09 CT.)
- Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP was **4.41%**. ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”; retrieved November 12, 2026, 19:09 CT.)
- `r = 0.0510 + 0.0441 = 0.0951`, with no intermediate rounding.
- Diluted shares remain **389.7 million**, comprising the September 18 cover-page count of 389.2 million plus the latest 0.5 million diluted weighted-average effect. The filing reports 389.2 million outstanding on September 18. ([Adobe Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), cover and Note 12.)
- Excess assets remain `5,639 − 340 − 2,000 = $3,299`.
- Opening invested capital remains `6,363 debt + 11,764 equity − 3,299 excess assets = $14,828`.
- `L = 6,363 / 14,828 = 42.9121%`.
- The operating balance sheet reconciles: `$2,000 operating cash − $6,683 NWC + $19,511 long-term operating assets = $14,828`.
- Every annual operating balance sheet and debt balance recomputed as `debt = L × invested capital`.

### TTM baseline

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $23,769 | $19,776 | $17,575 | **$25,970** |
| Net income | 7,130 | 5,428 | 5,274 | **7,284** |
| D&A | 818 | 582 | 634 | **766** |
| Capex | 179 | 180 | 145 | **214** |
| Working-capital investment | (605) | 274 | 136 | **(467)** |
| SBC expense | 1,942 | 1,584 | 1,453 | **2,073** |

The owner-cash bridge also held:

```text
Net income                                             $7,284
+ D&A                                                     766
− capex                                                  (214)
− working-capital investment                             +467
+ net borrowing                                           243
= owner cash before acquisition reinvestment           $8,546
− acquisition cash, net                               (1,560)
= owner cash after acquisition reinvestment            $6,986
```

Sources: [Adobe FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm), statements pp. 47–51; [Adobe Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), statements pp. 3–8; retrieved November 12, 2026, 19:09 CT.

### Period 1

The latest-quarter annualized benchmarks were revenue $27,040, adjusted GAAP operating margin 35.09%, D&A $860, capex $340, and tax 22.49%.

| Outcome | Revenue | Versus run rate | Operating margin | D&A | Capex | Tax |
|---|---:|---:|---:|---:|---:|---:|
| W1 | $30,165.99 | +11.56% | 38.00% | $904.98 | $361.99 | 22.50% |
| W2 | 29,353.22 | +8.55% | 37.00% | 880.60 | 352.24 | 22.50% |
| W3 | 28,616.78 | +5.83% | 35.50% | 915.74 | 343.40 | 22.50% |
| W4 | 27,254.75 | +0.79% | 33.00% | 817.64 | 327.06 | 22.50% |

W1 is the only period-1 revenue figure more than 10% from the run rate. Its 12%–14% customer-group growth inputs are consistent with the latest reported 13% Creative & Marketing Professionals growth and 16% Business Professionals & Consumers growth. The company’s Q4 guidance midpoint is $6,825, but only 15 days of that quarter fall after the valuation date; the other 350 days are FY2027. ([Adobe Q3 earnings release](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm), customer-group highlights and Financial Targets pp. 1–2; retrieved November 12, 2026, 19:09 CT.)

No period-1 input required correction.

### Outcomes and probabilities

The outcome boundaries remain distinct:

- W1 requires Adobe to capture economics as the execution platform across agent surfaces.
- W2 preserves core professional and document renewal economics without platform-level conversion.
- W3 loses low-end creation but preserves enterprise and document workflows.
- W4 loses interface control and pricing while remaining solvent.

Partner-controlled interfaces are alternative causal branches in W1 and W4, not overlapping tails. W2 and W3 differ on whether creator commoditization occurs. Default remains unsupported given positive cash generation, the undrawn revolving facility, and Adobe’s stated expectation that existing liquidity and cash flow will cover foreseeable requirements. ([Adobe Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), Liquidity and Capital Resources pp. 35–36.)

Adobe’s November 10 MAX announcements—agents, local MCP support, and third-party distribution—were already incorporated in W1/W4. They provide no contract values or conversion economics that require a probability change. ([Adobe, “Adobe Powers a New Era of Creativity”](https://news.adobe.com/news/2026/11/adobe-powers-new-era-of-creativity), announcement bullets and product sections; retrieved November 12, 2026, 19:09 CT.)

Probabilities therefore remain **28% / 42% / 20% / 10%**, summing exactly to 1. No post-valuation evidence was used.

### Unresolved valuation-date balance-sheet limitations

- The latest filed balance sheet is August 28, while the valuation date is November 12. The model accounts for the subsequent Topaz closing but cannot establish operating cash generation, repurchases, debt activity, or other cash uses through the valuation date from a public filing. Adobe confirmed that Topaz closed on September 23. ([Adobe, Topaz completion announcement](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs), opening section; retrieved November 12, 2026, 19:09 CT.)
- The $2,000 minimum operating-cash balance remains a labeled judgment. Adobe discloses total liquidity, not the minimum cash required to operate. Each $1 billion reclassified directly between operating and excess cash changes the asset addition by $2.57 per share before the accompanying changes in `L` and interest income. The complete effect cannot be computed without the true operating-cash requirement.

Calculations reproduce from [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261113T000648Z-66b8/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The Gordon terminal calculation treated all owner cash as growing at `g`, although interest on opening debt follows the debt roll-forward and contains a level component. Exact decomposition and a 500-year roll produce lower terminal PVs. Correct the terminal formula while preserving every operating and financing assumption. | Confirmed | Yes | W1 **−$2.19**; W2 **−$2.08**; W3 **−$0.72**; W4 **$0.00**; weighted **−$1.63**, exact |
| R2 | Calculation error | The model retained $2,000 of operating cash in invested capital but omitted all interest income. Adobe reported $171 of nine-month interest income on cash and investments. Restore income only on operating cash using the derived 3.73% filed blended yield. | Confirmed | Yes | W1–W4 **+$1.55 each**; weighted **+$1.55**, estimate |
| R3 | Calculation error | Terminal returns used net income and equity reinvestment rather than NOPAT and total reinvestment, and the 61.57% historical comparator excluded all cash while the forecast retained $2,000. Correct RONICs are W1 44.55%, W2 30.13%, W3 29.84%; consistent historical ROIC is 52.48%. | Confirmed | Yes | Every outcome **$0.00**; weighted **$0.00** because the error affected justification metrics, not forecast cash |
| R4 | Assumption | Moats were assigned to former segments despite Adobe having one reportable segment, and workflow moats were called structural although W4 explicitly erodes them. Reclassify relevant items to Whole company and outcome-dependent durability. | Confirmed | Yes | W1–W4 **$0.00**; weighted **$0.00** because the outcome branches already applied the barriers conditionally |
| R5 | Assumption | W3’s 29.84% terminal RONIC relies on enterprise Experience captivity, but Adobe discloses no separate Experience NOPAT or invested capital with which to prove that the moat-bearing business can carry the company return. | Unresolved | No | Cannot compute: separate Experience/Acrobat revenue, NOPAT and capital are missing |
| R6 | Calculation error | W2 and W4 pre-fade sensitivities perpetuate negative net borrowing, eventually creating negative debt. Withdraw the $443.36 and $140.55 sensitivities; W1 and W3 corrected sensitivities are $605.09 and $286.36. | Confirmed | Yes | W2 and W4 base values **$0.00**; weighted base **$0.00**. Invalid sensitivities have no defensible signed replacement |
| R7 | Assumption | The opening balance sheet is dated August 28, 76 days before valuation. Topaz was adjusted, but other cash generation, repurchases and financing through November 12 cannot be established from a filing. | Unresolved | No | Cannot compute without a valuation-date balance sheet or subsequent cash-flow disclosure |
| R8 | Assumption | The exact $2,000 operating-cash requirement is not disclosed. Historical liquidity supports a reserve but not that amount. | Unresolved | No | Cannot compute the total effect because changing the reserve changes excess assets, `L`, financing and interest income; direct asset-only effect is $2.57 per share per $1 billion |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 — Agent Platform | $517.59 | **$516.95** |
| W2 — Core Compounding | 378.03 | **377.50** |
| W3 — Enterprise Refuge | 256.59 | **257.42** |
| W4 — Interface Displacement | 125.58 | **127.13** |
| Probability-weighted | **$367.57** | **$367.49** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agent Platform | 28% | **$516.95** |
| W2 | Core Compounding | 42% | **$377.50** |
| W3 | Enterprise Refuge | 20% | **$257.42** |
| W4 | Interface Displacement | 10% | **$127.13** |
| Σ | Probability-weighted scenario value | **100%** | **$367.49** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | W1 | 28% → 28% | $517.59 → **$515.40** |
| R1 | W2 | 42% → 42% | 378.03 → **375.95** |
| R1 | W3 | 20% → 20% | 256.59 → **255.87** |
| R1 | W4 | 10% → 10% | 125.58 → **125.58** |
| R1 | Σ | 100% → 100% | $367.57 → **$365.94** |
| R2 | W1 | 28% → 28% | $515.40 → **$516.95** |
| R2 | W2 | 42% → 42% | 375.95 → **377.50** |
| R2 | W3 | 20% → 20% | 255.87 → **257.42** |
| R2 | W4 | 10% → 10% | 125.58 → **127.13** |
| R2 | Σ | 100% → 100% | $365.94 → **$367.49** |
| R3 | W1–W4 | Unchanged | Values unchanged; terminal and historical return metrics corrected |
| R4 | W1–W4 | Unchanged | Values unchanged; moat segment and durability classifications corrected |
| R6 | W2 | 42% → 42% | $377.50 → **$377.50**; $443.36 pre-fade sensitivity withdrawn |
| R6 | W4 | 10% → 10% | $127.13 → **$127.13**; $140.55 pre-fade sensitivity withdrawn |