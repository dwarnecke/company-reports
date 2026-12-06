# ServiceNow — Refute

**Conclusion:** The corrected probability-weighted fair value is **$88.95 per share**, down **$3.64** from the modeled $92.59. Two cash-flow corrections reduce value: unsupported recurring working-capital releases and amortization addbacks that continue after the related finite-lived assets are exhausted. The outcomes, probabilities, revenue paths, operating margins, terminal growth, moat treatment, and terminal returns remain unchanged.

Valuation date: **November 24, 2026**. Currency and monetary units are U.S. dollars; financial schedules use USD millions except per-share values. `[S]` denotes sourced, `[D]` derived, and `[J]` judgment. All external sources were retrieved November 24, 2026.

## Findings

### Baseline and independent reproduction

The trailing baseline was reproduced from FY2025 plus 9M2026 less 9M2025:

| Line | Recalculation | Result |
|---|---:|---:|
| Revenue | $13,278 + $11,863 − $9,710 | $15,431 `[D]` |
| Operating income | $1,824 + $1,050 − $1,381 | $1,493 `[D]` |
| Net income | $1,748 + $1,044 − $1,347 | $1,445 `[D]` |
| D&A | $738 + $1,055 − $526 | $1,267 `[D]` |
| Capex | $868 + $346 − $630 | $584 `[D]` |
| Working-capital investment | Prior-stage cash-flow derivation | $428 `[D]` |
| SBC expense | $1,955 + $1,846 − $1,461 | $2,340 `[D]` |

Sources are ServiceNow’s [2025 Form 10-K, consolidated cash-flow statement, lines 2150–2173](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) and [Q3 2026 Form 10-Q, income statement lines 200–219 and cash-flow statement lines 338–373](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The independent PowerShell calculation reproduces the model’s uncorrected per-share results to the cent: W1 $148.38, W2 $92.43, W3 $22.78, and W4 $43.75. This establishes that the original valuation was transcribed and discounted consistently; the value changes below arise from identified assumptions and formulas, not a different reconstruction of the outcomes.

The calculation uses `[decimal]` arithmetic and repeated multiplication. Its known-value test gives `1/(1.10)^2 = 0.82644628`. Full inputs and calculations are in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/04-refute-audit.ps1).

### R1 — Working-capital releases are not supported by reported history

The model forecasts unusually large working-capital cash releases, including W1 releases of $1,164 million in P1 and $633 million in P10 and W2 releases of $1,030 million in P1 and $206 million in P10. These arise from applying period-end balance-sheet ratios to revenue and treating the resulting movement as annual cash investment.

Reported full-year working-capital investment was much smaller:

| Fiscal year | Revenue | WC investment | Revenue ratio |
|---|---:|---:|---:|
| 2023 | $8,971 `[S]` | $101 `[D]` | 1.1258% `[D]` |
| 2024 | $10,984 `[S]` | $65 `[D]` | 0.5918% `[D]` |
| 2025 | $13,278 `[S]` | $(29) `[D]` | (0.2184)% `[D]` |
| **Equal-weight mean** |  |  | **0.4997378072% `[D/J]`** |

The cash-flow inputs are reported at lines 2160–2167 of the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm). ServiceNow does generally collect subscriptions in advance, but that does not establish the model’s projected scale of net cash release because receivables, deferred commissions, prepaids, payables and accruals absorb most of deferred-revenue growth. The advance-billing description is at lines 1543–1545 of the [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The objection is partly confirmed because the original releases lack historical support, while no primary source establishes the correct future outcome-specific rate. The correction uses the equal-weight FY2023–FY2025 full-year average—excluding the overlapping and seasonally mismatched TTM observation—for every forecast year and outcome. This is a normalization judgment, not a sourced forecast.

Sequential per-share effects are W1 −$5.21, W2 −$3.07, W3 +$0.22, and W4 −$0.82. The probability-weighted effect is **−$2.97 per share**.

### R2 — Amortization exceeds the finite-lived asset available to amortize

At September 30, 2026, ServiceNow reported $3.594 billion of net acquired intangibles. Its disclosed future amortization—$197 million for the remainder of 2026, $783 million in 2027, $730 million in 2028, $702 million in 2029, $649 million in 2030, and $533 million thereafter—also totals exactly $3.594 billion. See [Q3 2026 Form 10-Q, Note 6, lines 731–753](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The model calculates amortization as a percentage of forecast D&A and floors the resulting intangible balance at zero, but it does not stop subsequent amortization addbacks. Under the model’s own assumptions, finite intangibles reach zero in P5 for W1 and W2, P6 for W3, and P7 for W4. The original formula is visible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/03-model-dcf.ps1:247).

The correction retains the model’s depreciation share and its assumption that 25% of other reinvestment creates finite-lived intangibles, but caps amortization at:

`opening finite intangibles + 25% × current-period other reinvestment`.

Because each outcome’s operating-margin path is fixed, the correction does not introduce an unstated EBIT improvement when the unsupported noncash charge disappears. It instead removes the unsupported owner-cash-flow addback.

Sequential per-share effects after R1 are W1 −$0.95, W2 −$0.69, W3 −$0.34, and W4 −$0.30. The probability-weighted effect is **−$0.67 per share**.

### R3 — The operating balance sheets balance through a plug but do not roll through cash flow

The model defines owner capital as ending invested capital less debt, so the displayed balance check must equal zero regardless of whether invested capital agrees with cumulative net investment. The relevant formulas are at lines 262–279 of [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/03-model-dcf.ps1:262).

Reconciling:

`P10 invested capital − opening invested capital − cumulative P1–P10 net investment`

produces unexplained positive gaps of:

| Outcome | Original roll-forward gap |
|---|---:|
| W1 | $2,922.69 million |
| W2 | $1,990.01 million |
| W3 | $730.52 million |
| W4 | $743.80 million |

The correction rolls aggregate invested capital as opening invested capital plus cumulative net investment and then derives owner capital as invested capital less debt. Corrected residuals are below $0.000000000000000000000002 million.

This changes the operating-balance-sheet presentation but not valuation because owner cash flow already used the separate net-investment calculation. A detailed allocation of corrected capital among receivables, deferred commissions, deferred revenue and other lines cannot be established without outcome-specific billing and collection evidence.

### R4 — Historical average-capital ROIC used the wrong opening date

The model’s 15.69% TTM average-capital ROIC used December 31, 2025 invested capital as the opening balance for a TTM period ending September 30, 2026. The correct opening date is September 30, 2025.

September 2025 invested capital was:

`$1,491 debt + $11,301 equity − $2,725 cash − $2,686 current securities − $4,266 long-term securities − $1,508 strategic investments = $1,607 million [D]`.

Those inputs are in the [Q3 2025 Form 10-Q, lines 119–159](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000309/now-20250930.htm). September 2026 invested capital remains $11,609 million `[D]`, from the [Q3 2026 balance sheet, lines 143–183](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Therefore:

- TTM NOPAT = `$1,493 × (1 − 24%) = $1,134.68 million [D]`.
- Average invested capital = `($1,607 + $11,609) / 2 = $6,608 million [D]`.
- Correct average-capital ROIC = `$1,134.68 / $6,608 = 17.17% [D]`.
- Ending-capital ROIC remains 9.77% `[D]`.

The corrected benchmark does not require changing terminal `R`: W1’s 18% remains below the 22.95% ten-year normalized system/application-software benchmark, while W2 and W4 use 14%. Damodaran’s dataset identifies 309 firms, a 29.32% lease-and-R&D-adjusted after-tax ROIC and 22.95% normalized ROIC in [Return on Capital by Sector, header lines 0–13 and row 97](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

### Rejected challenges

**Outcome construction and probabilities.** W1, W2 and W3 are not numerical tails of one cause. They differ over whether ServiceNow wins a cross-enterprise control position, remains an embedded application incumbent, or is bypassed as rival suites and agents weaken customer captivity. Microsoft explicitly describes its applications as an “operating system for work” and Agent 365 as an agent control plane in its [2026 Annual Report, lines 83–100](https://www.microsoft.com/investor/reports/ar26/). Salesforce says MuleSoft Agent Fabric governs agents regardless of origin in its [2026 Form 10-K, lines 242–245](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), while Atlassian describes Rovo and its platform as an orchestration layer and has made Rovo available without additional charge in several editions in its [2026 Form 10-K, lines 174–240 and 448–467](https://www.sec.gov/Archives/edgar/data/1650372/000165037226000036/team-20260630.htm). These primary sources support distinct strategic mechanisms but do not prove which will prevail.

W4 has a separate legal cause. ServiceNow disclosed DOJ, DoD Inspector General and Army Suspension and Debarment Office involvement, could not predict the outcome, and derived 12% of revenue from one federal channel partner; see [Q3 2026 Form 10-Q, lines 471–473 and 1131–1137](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). FAR 9.405 generally blocks new awards to listed contractors but permits existing contracts to continue, while FAR 9.406-1 requires consideration of seriousness and remediation; see [FAR 9.405, lines 128–152](https://www.acquisition.gov/far/subpart-9.4) and [FAR 9.406-1(a), lines 21–59](https://www.acquisition.gov/far/9.406-1). The 0.07 probability remains a judgment consistent with an established investigation but unestablished adverse outcome.

W5 is separately caused by refinancing failure after severe operating deterioration. It is not merely a worse W3 because W3 remains a financed going concern. ServiceNow had $7.524 billion of balance-sheet debt but also positive operating cash flow, $6.961 billion of cash and marketable securities, and long-dated notes; the filing reports $2.1 billion of commercial paper with a 62-day weighted remaining term and $5.5 billion of notes maturing from 2028 through 2056 at [lines 1117–1127](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). The 0.03 restructuring probability remains a remote compound-failure judgment. Probabilities still sum exactly to 1.00.

**Moats and terminal returns.** The present captivity evidence is real but incomplete. Subscriptions are typically three years, and the reported renewal rate is 98%, but the metric excludes most downsells; see [Q3 2026 Form 10-Q, lines 1275–1276 and 1543–1545](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). W2 explicitly assumes that configured workflows, integrations and operating history preserve this barrier; W3 separately assumes it fails. W1’s terminal return rests on whole-company captivity plus the outcome-dependent orchestration position. W4 loses the public qualification moat but retains commercial captivity in the approximately 88% of revenue outside the concentrated federal channel. No excess-return assumption rests only on market size, product quality, cash or current market share.

The exact terminal returns remain judgments rather than observable marginal returns. Nevertheless, W1’s 18% and W2/W4’s 14% are below the cited 22.95% normalized sector benchmark, and W3 correctly uses `R = r`. The moat gate therefore passes; the benchmark’s breadth is a limitation, not evidence that the assumptions are wrong.

**Discount rate and timing.** Treasury’s November 24, 2026 nominal 10-year par yield is 4.91% in the [official daily curve, header lines 562–568 and row 793](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1, 2026 trailing-12-month adjusted-payout U.S. implied ERP is 4.41% at [line 13 of the ERP page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Added as decimals without rounding, `r = 9.32%`. No correction is needed.

**Period 1.** The model correctly anchors FY2026 subscription revenue at `$11.536 billion nine-month actual + $4.250 billion Q4 guidance midpoint = $15.786 billion`. ServiceNow’s Q4 guidance was $4.245–$4.255 billion and full-year guidance $15.780–$15.790 billion; see the [Q3 2026 earnings exhibit, lines 98–130 and 142–194](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm). P1 correctly blends 37 days of the Q4 exit run rate with 328 days of the outcome’s FY2027 path. The resulting P1 revenue is reproduced exactly in every outcome.

**Margins, SBC and taxes.** Q3 subscription gross margin was 74%, services gross margin was negative 33%, GAAP operating margin was about 9.5%, and SBC was 15% of revenue. See [Q3 2026 Form 10-Q, lines 1366–1386 and 1458–1474](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). The forecast margin paths are aggressive in W1 and W2 but are explicit scenario judgments tied to fading amortization, cloud utilization and operating-expense leverage. The evidence does not establish that they are wrong. SBC remains an expense and is never added back. Loss-period taxes remain zero, and the 24% normalized tax rate is not contradicted by the filing.

**Terminal calculation and fades.** Every corrected terminal period satisfies:

`P11 net investment = (g / R) × P11 NOPAT`

with a residual of zero at retained decimal precision. Growth in P10 remains within 1.23 percentage points of `g = 3.75%`. The pre-fade sensitivity holds the model’s P5 margin, capex, target D&A and working-capital ratios through P10, while still enforcing the finite-intangible cap. No terminal or fade arithmetic error was reproduced.

**Debt, excess assets and shares.** Debt remains `$2.086 billion short term + $5.438 billion long term = $7.524 billion [D]`. Excess assets remain:

`$9.011 billion cash, marketable securities and strategic investments − $1.055917 billion minimum operating cash = $7.955083 billion [D/J]`.

The minimum is one month of TTM cash operating cost. No source identified trapped cash. Strategic investments are included at carrying value, which remains a material market-value limitation. The fixed 1,043.011 million diluted-share count is the required policy convention and is sourced from [Q3 2026 Form 10-Q, lines 1067–1078](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

**Subsequent evidence.** The refutation date is the valuation date, so there is no post-valuation interval. SEC’s [ServiceNow filing page](https://www.sec.gov/edgar/browse/?CIK=1373715&owner=exclude) showed a November 9 Form 144 as the latest filing and the October 28 Q3 10-Q as the latest financial filing. No later filing existed to change an outcome.

## Corrections

### Corrected cash-flow treatment

Revenue, margins, SBC, capex, other reinvestment, taxes, `g`, `R`, shares and probabilities remain as modeled. The two value corrections are:

1. Working-capital investment equals 0.4997378072% of annual revenue in P1–P10.
2. Amortization cannot exceed opening finite intangibles plus 25% of current other reinvestment.

Owner cash flow remains:

`normalized net income + D&A − capex − WC investment − other reinvestment + net borrowing`.

Net borrowing remains `L × net investment`, subject to debt not falling below zero. Interest is charged on opening debt.

### Corrected forecast and balance checks

| ID | P1 revenue | P1 owner CF | P10 margin | P10 owner CF | P10 debt | P10 invested capital |
|---|---:|---:|---:|---:|---:|---:|
| W1 | $19,244.77 | $2,264.73 | 34.79% | $13,311.42 | $9,319.63 | $14,379.53 |
| W2 | $18,803.13 | $2,012.28 | 28.03% | $7,800.93 | $7,841.37 | $12,098.68 |
| W3 | $17,777.99 | $1,132.69 | 12.87% | $1,707.68 | $5,019.71 | $7,745.06 |
| W4 | $16,886.67 | $(1,181.49) | 23.59% | $4,296.38 | $6,090.98 | $9,397.95 |

All figures are derived. Aggregate invested capital now equals opening invested capital plus cumulative net investment in every period. Higher corrected debt in W1 and W2 is a consequence of applying the required constant debt share to positive rather than strongly negative net investment.

### Corrected DCF components

| ID | PV of P1–P10 owner CF | P11 NOPAT | R | P11 NOPAT reinvested | P11 net investment | P11 owner CF | Terminal value | PV of terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | $44,507.45 | $14,377.81 | 18.00% | 20.83% | $2,995.38 | $13,017.91 | $233,714.66 | $95,871.54 | $7,955.08 | $148,334.07 | **$142.22** |
| W2 | $29,430.34 | $8,544.75 | 14.00% | 26.79% | $2,288.77 | $7,482.01 | $134,326.89 | $55,101.92 | $7,955.08 | $92,487.35 | **$88.67** |
| W3 | $4,414.74 | $1,973.31 | 9.32% | 40.24% | $793.98 | $1,529.17 | $27,453.69 | $11,261.71 | $7,955.08 | $23,631.54 | **$22.66** |
| W4 | $6,367.13 | $4,739.62 | 14.00% | 26.79% | $1,269.54 | $4,092.97 | $73,482.49 | $30,143.08 | $7,955.08 | $44,465.30 | **$42.63** |

W5’s stated recovery calculation was independently reproduced: gross recovery $11,245.2 million less $18,734.0 million of debt and operating liabilities and $562.3 million of administration costs gives negative $8,051.1 million, or negative $7.72 per share unfloored and **$0.00 floored**. The balance-sheet amounts are at lines 143–183 of the [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

### Remaining limitations

- The 0.4997378072% working-capital rate is a historical normalization `[J]`; ServiceNow does not disclose future billing, collection or commission behavior by outcome.
- Corrected aggregate invested capital balances, but evidence is insufficient to allocate it reliably among every forecast balance-sheet line.
- Depreciation versus amortization retains the model’s original allocation, and 25% of future other reinvestment remains the model’s judgment for finite-lived intangibles.
- The outcome margins remain judgments rather than consequences of a fully disclosed product cost model.
- Damodaran’s sector benchmark is broad historical ROIC, not a direct observation of ServiceNow’s future marginal return.
- The 1,043.011 million share count is a quarterly weighted average rather than an exact valuation-date fully diluted count.
- Strategic investments are included at carrying value, not independently observed market value.
- W4 legal charges, W5 recovery haircuts and every outcome probability remain judgments because no final legal decision or outcome-specific future evidence exists.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The model’s recurring working-capital releases are unsupported by FY2023–FY2025 investment of $101m, $65m and $(29)m in ServiceNow’s 2025 Form 10-K, lines 2160–2167. | Partly confirmed; applied | **−$2.97** |
| R2 | Calculation error | The model continues amortization addbacks after its finite-intangible balance reaches zero, although reported future amortization is limited to the $3.594bn asset in the Q3 2026 Form 10-Q, lines 731–753. | Confirmed; applied | **−$0.67** |
| R3 | Calculation error | Modeled invested capital does not equal opening capital plus cumulative net investment, with P10 gaps of $0.731bn–$2.923bn because owner capital is used as a plug in the model script, lines 262–279. | Confirmed; applied | $0.00 |
| R4 | Calculation error | TTM average-capital ROIC used December 2025 rather than September 2025 opening capital, while the Q3 2025 Form 10-Q, lines 119–159, gives the correct $1.607bn opening invested capital. | Confirmed; applied | $0.00 |
| R5 | Assumption | The proposed challenge that the outcomes overlap or omit a supported alternative is rejected because competitive control, continued incumbency, legal exclusion and refinancing failure have separate primary-source mechanisms. | Rejected | $0.00 |
| R6 | Assumption | The proposed challenge that terminal excess returns lack a qualifying moat is rejected because W1/W2 use whole-company captivity, W4 retains commercial captivity, and W3 uses `R = r`. | Rejected | $0.00 |
| R7 | Calculation error | The proposed challenge to `r`, probabilities, P1 timing, discounting, terminal reinvestment, recovery arithmetic and totals was not reproduced in the decimal audit. | Rejected | $0.00 |
| R8 | Assumption | The proposed challenge that the margin, tax, debt, excess-asset and fixed-share assumptions contradict reported evidence is rejected, although each retains the limitations stated above. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 | $148.38 | $148.38 |
| W2 | $92.43 | $92.43 |
| W3 | $22.78 | $22.78 |
| W4 | $43.75 | $43.75 |
| W5 | $0.00 | $0.00 |
| **Probability-weighted** | **$92.59** | **$92.59** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $175.06 | $119.40 | $128.15 | $123.17 |
| W2 | $107.44 | $75.55 | $78.35 | $76.72 |
| W3 | $26.16 | $20.19 | $19.95 | $6.75 |
| W4 | $52.62 | $35.71 | $37.41 | $21.87 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Control-layer winner | 0.30 | $142.22 |
| W2 | Embedded incumbent | 0.45 | $88.67 |
| W3 | Bundled bypass | 0.15 | $22.66 |
| W4 | Public-trust break | 0.07 | $42.63 |
| W5 | Financial restructuring | 0.03 | $0.00 |
| **Finding** | **Corrected probability-weighted fair value** | **1.00** | **$88.95** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | W1 | 0.30 → 0.30 | $148.38 → $143.17 |
| R1 | W2 | 0.45 → 0.45 | $92.43 → $89.37 |
| R1 | W3 | 0.15 → 0.15 | $22.78 → $23.00 |
| R1 | W4 | 0.07 → 0.07 | $43.75 → $42.93 |
| R2 | W1 | 0.30 → 0.30 | $143.17 → $142.22 |
| R2 | W2 | 0.45 → 0.45 | $89.37 → $88.67 |
| R2 | W3 | 0.15 → 0.15 | $23.00 → $22.66 |
| R2 | W4 | 0.07 → 0.07 | $42.93 → $42.63 |