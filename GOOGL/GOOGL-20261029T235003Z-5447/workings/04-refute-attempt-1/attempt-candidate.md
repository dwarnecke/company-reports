# Refute — Alphabet Inc. Class A (GOOGL)

Valuation date: 2026-10-29. The complete stage is saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/GOOGL-20261029T235003Z-5447/refute.md).

## Findings first

The corrected probability-weighted scenario value is **$98.33 per share**, versus **$116.66** previously. Probabilities remain 34% / 37% / 10% / 18% / 1%; they sum to exactly 1.00 and I found no sourced defect sufficient to change them.

Three applied findings change value:

1. The model treated $19.25 billion of mandatory convertible preferred stock as a cash claim while omitting conversion dilution. Correcting that raises weighted value by **$0.75**.
2. O3 margins were increased solely to clear the partition’s 18% owner-cash-margin test, without new evidence. Reversing that adjustment lowers weighted value by **$3.75**.
3. The evidence supports current network and switching benefits but not the prior claim that they necessarily remain structural beyond period 10. Capping terminal return on new capital at the 9.18% hurdle lowers weighted value by **$15.33**.

The restored O3 representative schedule has a 14.21% P8–P10 owner-cash margin and therefore maps to O4 under the partition rule. Policy requires disclosure of that mismatch, not further tuning.

## Corrections and recomputation

### TTM baseline

Each result is `FY2025 + 9M 2026 - 9M 2025`.

| Line | FY2025 | 9M 2026 | 9M 2025 | Correct TTM |
|---|---:|---:|---:|---:|
| Revenue | 402.836 | 357.269 | 289.007 | **471.098** |
| Net income attributable to common | 132.170 | 200.855 | 97.715 | **235.310** |
| Depreciation floor | 21.136 | 21.955 | 15.096 | **27.995** |
| Capex | 91.447 | 131.953 | 63.596 | **159.804** |
| SBC expense | 24.953 | 23.338 | 17.882 | **30.409** |
| Working-capital source sum | 3.844 | -35.132 | -0.797 | **30.491 investment** |
| Other identified reinvestment | 1.592 | 34.103 | 1.425 | **34.270** |

```text
Raw owner cash
= 235.310 + 27.995 - 159.804 - 30.491 - 34.270
= 38.740
```

The raw amount is not a normalized forecast base because reported net income contains substantial non-operating security gains and losses. The DCF correctly forecast from operating income and did not add SBC back. The prior $28.915 depreciation and $33.100 SBC figures were transcription errors with no DCF effect.

### Preferred stock correction

The Q3 2026 10-Q says conversion is automatic on 2029-05-15. Normal operating outcomes therefore should not deduct a $19.25 billion redemption claim.

```text
Base diluted common = 12.294 cover-page shares + 0.112 RSUs
                    = 12.406 billion

Maximum conversion  = 9.625m × 2.8160 + 9.625m × 2.8420
                    = 54.45825 million

Corrected shares     = 12.46045825 billion

P1 dividend          = 1.203125
P2 dividend          = 1.203125
P3 dividend stub     = 1.203125 × 198 / 365 = 0.65265
Cash redemption      = 0
```

Maximum conversion dilution is a conservative judgment. No capped-call benefit is credited.

Before other assumption corrections, this produces O1 $229.79, O2 $63.01, O3 $159.63, O4 $0, and O5 $0.

### Independent DCF check

I independently recomputed segment revenue, operating income, taxes, preferred dividends, owner cash, invested capital, discount factors, terminal value and partition tests. Maximum owner-cash bridge and invested-capital roll-forward residuals were both **0.000**.

| Outcome | PV P1–P10 | PV terminal value | Excess assets | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 461.49 | 2,122.93 | 278.82 | 2,863.24 | 229.79 |
| O2 | -206.30 | 712.61 | 278.82 | 785.13 | 63.01 |
| O3, tuned schedule | 84.69 | 1,625.58 | 278.82 | 1,989.09 | 159.63 |
| O4 | -532.90 | -316.28 | 278.82 | -570.36 | 0.00 |
| O5 | -235.65 pre-event receipts/recovery | — | — | -235.65 | 0.00 |

At 2026-09-30, cash and investments totaled $400.328 billion. Less $75.2 billion of restricted SpaceX shares and the $40.0 billion operating-cash judgment gives $285.128 billion. The estimated 29-day valuation-date stub generated approximately **-$6.3 billion** of owner cash, reducing excess assets to $278.8 billion. The stub is not counted again as a future receipt.

The model’s displayed “operating balance sheet” balances as an invested-capital roll-forward, but it is not a complete balance sheet. I corrected its label.

### O3 threshold tuning

The first recorded O3 path had:

- Value under the old preferred treatment: $121.15
- Terminal RONIC: 12.35%
- P8–P10 owner-cash margin: 14.21%

Platform margins were subsequently raised twice expressly to clear the 18% partition threshold. No new source supported those changes.

Restoring the first path and correcting the preferred treatment gives **$122.17** before the terminal-moat correction. This is an estimate based on the preserved rounded first-path outputs.

### Moat durability and terminal value

Alphabet discloses that competition is formidable; Search users are “one click away”; advertisers use multiple channels; content providers can choose among platforms; and cloud competitors rapidly deploy capacity and compete on price. Its Cloud ecosystem includes third-party and open models, cross-cloud data use, and management-described TPU portability.

These facts support present network and switching benefits but also establish multihoming, portability, imitation and contract-expiry erosion channels. I therefore reclassify YouTube network effects and Cloud/Workspace switching costs from **structural** to **outcome-dependent**. Search was already outcome-dependent.

Terminal RONIC was tested on NOPAT:

```text
NOPAT10 = P10 operating income × (1 - operating tax rate)

Terminal reinvestment
= capex11 - D&A11 + WC investment11 + other reinvestment11

Reinvestment rate = terminal reinvestment / NOPAT10
Return on new capital = g / reinvestment rate
```

O1’s terminal RONIC was 17.18%; restored O3’s was 12.35%. With no demonstrated structural moat supporting returns above `r`, terminal reinvestment was raised until RONIC equaled 9.18%.

Corrected values:

- O1: **$189.00**
- O2: **$63.01**; its 8.01% RONIC was already below `r`
- O3: **$107.59 estimate**
- O4 and O5: **$0**

### Period-one test

Q3 annualized run rates were revenue $510.31, operating margin 31.80%, capex $205.42 and depreciation $33.48.

| Outcome | P1 revenue / deviation | P1 margin / deviation | P1 capex / deviation | P1 D&A / deviation |
|---|---:|---:|---:|---:|
| O1 | 547.96 / +7.38% | 32.26% / +1.42% | 249.87 / +21.64% | 43.84 / +30.95% |
| O2 | 534.74 / +4.79% | 29.09% / -8.53% | 259.89 / +26.51% | 42.78 / +27.79% |
| O3 | 512.84 / +0.50% | 27.80% / -12.58% | 250.78 / +22.08% | 41.03 / +22.56% |
| O4 | 484.86 / -4.99% | 19.84% / -37.63% | 230.31 / +12.11% | 36.36 / +8.63% |
| O5 | 455.80 / -10.68% | 9.47% / -70.22% | 182.32 / -11.25% | 31.91 / -4.69% |

Management’s $195–205 billion FY2026 capex guidance and expected significant 2027 increase directionally support higher capex and depreciation, but not these precise P1 amounts.

The model generated an annual P1 total first, inserted a 63-day Q4 run-rate stub, and treated the 302-day 2027 portion as the residual. It was not independently forecast. Because management supplied no numerical consolidated 2027 revenue, margin or depreciation guidance, the signed correction is unresolved.

### Other checks

- Correct owner-cash diagnostics are O1 P1 -19.75% / P8–P10 19.52%; O2 -25.81% / 8.01%; restored O3 approximately -25.91% / 14.21%; and O4 -28.33% / -8.94%.
- The partition remains mutually exclusive and exhaustive. O5 is tested first; solvent futures then occupy exactly one Search state and one platform-return state.
- O5 asserts P3 distress without forecasting an uncured payment default, bankruptcy, coercive exchange, liquidation or common cancellation. Negative cash flow is insufficient because the policy assumes owner funding. Timing remains unresolved; zero common recovery remains a judgment.
- The original no-fade routine changed terminal ratios but retained faded P6–P10 schedules. Correct diagnostic values on the then-tested schedules are O1 $155.56, O2 $0, O3 $53.53 and O4 $0. Base values are unaffected.

### Hurdle

```text
r = 0.0498 Treasury 10-year par yield, 2026-10-29
  + 0.0420 Damodaran U.S. implied ERP, TTM adjusted payout, 2026-10-01
  = 0.0918, or 9.18%
```

Sources, retrieved 2026-10-29 at approximately 20:53–20:55 CT:

- U.S. SEC, Alphabet Inc. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm): cover page; consolidated balance sheets, income and cash-flow statements; Notes 3, 11, 12 and 13.
- U.S. SEC, Alphabet Inc. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm): Item 1 “Competition,” Item 1A, consolidated cash flows, and “Capital Expenditures and Leases.”
- Alphabet Q3 2026 earnings call, CFO and Google Cloud CEO remarks, [transcript reproduction](https://stockanalysis.com/stocks/googl/transcripts/712854-q3-2026/): Q3 financial results, capex outlook and TPU portability.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): 2026-10-29 row, 10-year column.
- Aswath Damodaran, [Implied Equity Risk Premiums—United States](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm): 2026-10-01 monthly trailing-12-month adjusted-payout ERP.

## Findings

| ID | Severity | Label | Affected | Evidence and explanation | Correction / disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O5 | Mandatory conversion was treated as a cash claim while dilution was omitted. | Remove claim; include dividends and 12.46045825B shares. | O1 +$0.55; O2 +$1.28; O3 +$0.85; O4/O5 $0; weighted **+$0.75**. | Yes |
| F2 | Minor | Calculation error | All | TTM depreciation was $27.995, not $28.915. | Correct baseline. | All $0; weighted $0. | Yes |
| F3 | Minor | Calculation error | All | TTM SBC was $30.409, not $33.100. | Correct baseline; no SBC add-back. | All $0; weighted $0. | Yes |
| F4 | Material | Calculation error | O1–O4 sensitivity | No-fade routine retained faded explicit periods. | Hold P5 ratios through P6–P10 and terminal. | Base all $0; corrected diagnostic levels stated above. | Sensitivity |
| F5 | Material | Assumption | O3 | Margins were raised solely to clear the partition threshold. | Restore original path; **rejected** assumption. | O3 -$37.46 estimate; weighted **-$3.75**. | Yes |
| F6 | Material | Assumption | O1, O3 | Evidence does not support structural durability beyond P10. | Reclassify as outcome-dependent; cap terminal RONIC. | O1 -$40.79; O3 -$14.58 estimate; weighted **-$15.33**. | Yes |
| F7 | Material | Assumption | O1–O4 | Weigh-stage owner-cash margins contradicted schedules. | Correct descriptions; **rejected**. | All $0; weighted $0. | Yes |
| F8 | Material | Assumption | O1–O5 | The 302-day P1 component was a residual. | Rebuild with sourced 2027 drivers; **unresolved**. | Cannot compute from available guidance. | No |
| F9 | Minor | Assumption | O1–O4 | Schedule is an invested-capital roll-forward, not a full balance sheet. | Relabel. | All $0; weighted $0. | Yes |
| F10 | Material | Assumption | O5 | P3 distress lacks a forecast legal or contractual trigger. | Forecast a specific trigger; **unresolved**. | Indeterminate; equity remains floored at $0. | No |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 — Dual Engine | $229.24 | **$189.00** |
| O2 — Search Subsidy | $61.73 | **$63.01** |
| O3 — Platform Pivot | $158.78 | **$107.59 estimate** |
| O4 — Franchise Erosion | $0.00; unfloored about -$589.6B | **$0.00**; unfloored -$570.36B |
| O5 — Financial Distress | $0.00; unfloored about -$235.6B | **$0.00**; unfloored -$235.65B |
| Probability-weighted | $116.66 | **$98.33** |

## Sensitivity

One joint sensitivity of unapplied effects uses the minimum contractual conversion ratio—12.44956275 billion diluted shares—and Q3 annualized interest expense of $3.868 billion rather than the model’s $5.04472 billion sustainable-interest judgment. The conversion-ratio branch is nested in F1 and is not additive to it; interactions are included.

| Joint sensitivity | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| Corrected values | 189.00 | 63.01 | 107.59 | 0.00 | 0.00 | 98.33 |
| Lower dilution + run-rate interest | 190.23 | 64.13 | 108.76 | 0.00 | 0.00 | 99.28 |
| Signed effect | +1.23 | +1.12 | +1.17 | 0.00 | 0.00 | **+0.95** |

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
O1 | Dual Engine | 34% | **$189.00**
O2 | Search Subsidy | 37% | **$63.01**
O3 | Platform Pivot | 10% | **$107.59 estimate**
O4 | Franchise Erosion | 18% | **$0.00**
O5 | Financial Distress | 1% | **$0.00**
Weighted | Scenario value | 100% | **$98.33**

Change log: Finding | ID | Probability before -> after | Value before -> after
---|---|---|---:
F1 preferred conversion | O1 | 34% -> 34% | $229.24 -> $229.79
F1 preferred conversion | O2 | 37% -> 37% | $61.73 -> $63.01
F1 preferred conversion | O3 | 10% -> 10% | $158.78 -> $159.63
F1 preferred conversion | O4 | 18% -> 18% | $0.00 -> $0.00
F1 preferred conversion | O5 | 1% -> 1% | $0.00 -> $0.00
F1 preferred conversion | Weighted | 100% -> 100% | $116.66 -> $117.40
F5 undo threshold tuning | O3 | 10% -> 10% | $159.63 -> $122.17 estimate
F5 undo threshold tuning | Weighted | 100% -> 100% | $117.40 -> $113.66
F6 terminal RONIC cap | O1 | 34% -> 34% | $229.79 -> $189.00
F6 terminal RONIC cap | O3 | 10% -> 10% | $122.17 -> $107.59 estimate
F6 terminal RONIC cap | Weighted | 100% -> 100% | $113.66 -> **$98.33**
F2/F3/F4/F7/F9 non-value corrections | All | unchanged -> unchanged | unchanged -> unchanged