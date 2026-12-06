# NTLA — Refute stage

## Conclusion

The completed model materially overstated terminal value. The corrected probability-weighted scenario value is **$10.04 per diluted share**, down from **$19.04**. Probabilities and outcome definitions remain unchanged.

The decisive error was the terminal-return calculation: the model manufactured a 9.27% “balance-sheet return” by defining economic invested capital as `terminal NOPAT / r`, rather than measuring return against the operating balance sheet it had actually rolled forward. That balance sheet implied terminal returns of 81%–228% in O1–O3 despite research finding no structural moat beyond P10.

Four corrections are applied:

- Valuation-date excess assets increase from $372.682 million to **$388.466 million** because actual Q3 operating cash use, not accounting operating loss, is the proper cash-depletion run rate.
- Terminal excess returns are removed where terminal NOPAT exceeds `r × P10 operating invested capital`.
- Diluted shares increase from 146.656668 million to **146.913840 million** for 257,172 RSUs granted after September 30 but before the valuation date.
- O6’s debt-settlement factor is corrected from an asserted 7% exit fee to the filed principal-plus-4.75%-fee obligation. The common-equity floor makes its reported effect zero.

All sources were retrieved or re-opened November 9, 2026, through approximately 14:45 CST. Figures are sourced facts, derived amounts, or labeled judgments as indicated.

## Findings

### R1 — The valuation-date cash burn used the wrong filing measure

**Confirmed calculation error; applied.**

The model deducted $53.622 million from September 30 excess assets using annualized Q3 operating loss:

`$122.325m × 4 × 40 / 365 = $53.622m`

Operating loss is not cash depletion. The filings report:

- Nine-month operating cash use: $285.889 million.
- Six-month operating cash use: $200.459 million.
- Therefore Q3 operating cash use: **$85.430 million**.
- Nine-month capex: $2.776 million.
- Six-month capex: $1.888 million.
- Therefore Q3 capex: **$0.888 million**.

These are facts from Intellia’s [Q3 2026 Form 10-Q, cash-flow statement, p. 6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) and [Q2 2026 Form 10-Q, cash-flow statement, p. 6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm).

The corrected cash-depletion estimate is:

`($85.430m operating cash use + $0.888m capex) × 4 × 40 / 365 = $37.838m`

Therefore:

`$426.304m September 30 excess assets − $37.838m = $388.466m`

The correction adds $15.784 million, or $0.108 per original diluted share, before equity floors.

Sequential reported effects:

- O1: **+$0.11**
- O2: **+$0.11**
- O3: **+$0.11**
- O4–O6: $0.00 reported because their floors continue to bind; unfloored value rises approximately $0.11 each.
- Weighted value: **+$0.07**

### R2 — Terminal returns did not reconcile to the operating balance sheet

**Confirmed assumption error; applied.**

The model stated that terminal RONIC and “economic-balance-sheet return” both equal 9.27%. The first equality was produced mechanically by setting reinvestment to `NOPAT × g / r`. The second was circular: it defined an unrolled terminal asset as `NOPAT / r`.

The actual P10 operating balance sheet contains no such asset. Other reinvestment was zero throughout P1–P10, and the scheduled invested-capital balances were only $281 million–$447 million.

| Outcome | Original terminal NOPAT | P10 operating invested capital | Actual terminal NOPAT / IC | Original “economic IC” | Original PV terminal |
|---|---:|---:|---:|---:|---:|
| O1 | 1,018.899 | 447.086 | **227.90%** | 10,991.357 | 4,935.252 |
| O2 | 271.586 | 337.349 | **80.51%** | 2,929.727 | 1,282.523 |
| O3 | 362.255 | 377.621 | **95.93%** | 3,907.820 | 1,721.625 |
| O4 | 11.033 | 279.732 | 3.94% | 119.017 | 11.913 |
| O5 | 45.751 | 281.484 | **16.25%** | 493.537 | 182.114 |

Research classified only a limited, outcome-dependent patent position as a present moat and explicitly found no structural moat beyond P10. That remains supported by the filing: the licensed CRISPR portfolio is co-owned and separately licensed, the PTAB again awarded U.S. priority to the Broad family in March 2026, pending product claims may not issue, and issued claims remain exposed to invalidation, design-around and expiry. [Intellia Q3 2026 Form 10-Q, Risk Factors, pp. 44–50](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).

The correction preserves P1–P10 cash flows and outcome-dependent advantages but limits terminal NOPAT to the return the rolled operating balance sheet can support without a structural moat:

`corrected terminal NOPAT = min(original terminal NOPAT, r × P10 invested capital)`

Then:

- `terminal EBIT = corrected NOPAT / 79%`
- `terminal NI = (EBIT − 11.1% × opening terminal debt) × 79%`
- `terminal net investment = NOPAT × g / r`
- `terminal net borrowing = L × terminal net investment`
- `terminal owner cash = NI − net investment + net borrowing`
- `terminal value = owner cash / (r − g)`

| Outcome | Competitive terminal NOPAT | Corrected terminal owner cash | Corrected PV terminal | Sequential value effect |
|---|---:|---:|---:|---:|
| O1 | 41.445 | 22.335 | 135.955 | **−$32.72/share** |
| O2 | 31.272 | 16.853 | 102.585 | **−$8.05/share** |
| O3 | 35.005 | 18.865 | 114.831 | **−$7.39 reported**; −$10.96 unfloored |
| O4 | 11.033 | 1.957 | 11.913 | No change; original return was below `r` |
| O5 | 26.094 | 14.062 | 85.597 | $0.00 reported; **−$0.66 unfloored** |

Weighted effect: **−$9.05 per share**.

This correction does not infer that the products disappear at P10. It removes only the unsupported perpetual return above the common equity hurdle.

### R3 — Post–September 30 RSU grants were omitted from diluted shares

**Confirmed calculation error; applied.**

The original 146.656668 million count used October 30 cover-page common shares plus September 30 unvested RSUs. It consequently omitted awards granted after September 30:

- 44,450 RSUs granted October 1. [Intellia, October 2 inducement-grant release, paragraphs 1–3](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-23)
- 199,822 RSUs granted October 26. [Intellia, October 28 inducement-grant release, paragraphs 1–4](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-24)
- 12,900 RSUs granted November 1. [Intellia, November 6 inducement-grant release, paragraphs 1–3](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-25)

These unvested awards are not included in October 30 issued and outstanding common shares.

Corrected count:

`146.656668m + 0.044450m + 0.199822m + 0.012900m = 146.913840m`

Sequential effects after R1 and R2:

- O1: **−$0.04**
- O2: **−$0.03**
- O3–O7: $0.00 reported because their equity floors bind.
- Weighted value: **−$0.02**

### R4 — O6 used an incorrect debt exit-fee description and factor

**Confirmed calculation error; applied.**

The filing states:

- $75 million principal.
- $73.731 million carrying amount.
- Maturity September 4, 2031.
- Exit fee at maturity of up to 4.75%, not 7%.

[Intellia Q3 2026 Form 10-Q, Debt Note 10, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).

The maturity cash obligation is:

`$75m × 1.0475 = $78.5625m`

The correct carrying-to-cash factor is:

`$78.5625m / $73.731m = 1.0655287464`

Replacing 1.07 with this factor reduces O6’s debt-settlement PV from $34.154 million to **$34.011 million**. O6 remains below zero, so:

- O6 reported effect: **$0.00**
- O6 unfloored effect: **+$0.001/share**
- Weighted effect: **$0.00**

### R5 — Broad HAE adoption remains weakly supported

**Unresolved assumption; not applied.**

O1 and O2 assume 5,145 cumulative HAE treatments, 73.5% of the stated 7,000 treated U.S. population. The company-sponsored physician study instead reported willingness to prescribe the blinded product profile to 54% of approximately 4,000 patients under surveyed physicians’ care—about 2,160 patients. [Intellia 2025 Form 10-K, Business, p. 8](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm).

That survey is not a hard market cap: it does not encompass every treated patient, access was hypothetical, and incident patients enter over time. It therefore does not prove the broad-outcome path wrong.

A standalone proportional sensitivity reducing cumulative starts from 5,145 to 2,160 still passes the partition’s H test but produces:

| Outcome | Corrected base | Survey-scaled sensitivity | Standalone effect |
|---|---:|---:|---:|
| O1 | $24.26 | $9.94 | **−$14.32 estimate** |
| O2 | $15.41 | $0.00 | **−$15.41 estimate** |
| Weighted | $10.04 | — | **−$8.45 estimate** |

This sensitivity is not combined with the corrected weighted value.

### R6 — Refinancing after September 2031 lacks lender evidence

**Unresolved assumption; not applied.**

The model refinances the existing loan at 11.1% through P10. The filed facility instead matures in September 2031, and all outstanding principal is then due. The delayed-draw commitments do not constitute a post-maturity refinancing commitment, and access depends on approval, revenue or equity milestones. The facility also imposes liquidity, revenue, market-capitalization or cash-collateral tests. [Intellia Q3 2026 Form 10-Q, Debt Note 10, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).

This proves that same-rate refinancing is uncontracted, but not that it will be unavailable in O1–O3. A signed replacement facility, lender term sheet, repayment path or outcome-specific credit spread is missing. The signed per-share effect therefore cannot be established without inventing lender terms. No value change is applied.

### R7 — Newly granted options create a small unresolved dilution bound

**Unresolved assumption; not applied.**

The October 26 award also included 275,061 options at an $11.26 exercise price. The base share methodology excluded existing options, so applying these new options gross while continuing to exclude the older option pool would be inconsistent. Gross inclusion would also ignore exercise proceeds.

As an upper dilution estimate, adding all 275,061 shares without exercise proceeds would produce:

- O1: −$0.05
- O2: −$0.03
- Weighted: **−$0.02**

This bound is not combined with the corrected value.

### R8 — Baseline, hurdle rate, bridges and discounting withstand challenge

**Calculation-error objection rejected; no change.**

The following were independently reproduced:

- `r = 4.86% + 4.41% = 9.27%`.
- Treasury’s newest published observation available on the valuation date was the November 6, 2026 10-year par yield of 4.86%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41%. [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Probabilities sum to exactly 1.00.
- All owner-cash bridges recompute with zero difference.
- End-year discounting and P10 terminal discounting reproduce the reported pre-correction values.
- Every invested-capital roll has zero arithmetic difference.
- The P7-ratio sensitivity values reproduce exactly: O1 $59.37, O2 $25.20 and O3 $7.47.

The model does not contain a complete accounting balance sheet with total assets, liabilities and equity. It contains an operating invested-capital roll. That roll balances, but a full accounting equation cannot be independently tested from the presented schedules.

### R9 — The outcome partition and moat classification withstand challenge

**Assumption objection rejected; no probability change.**

The ordered tests remain mutually exclusive and exhaustive:

1. D overrides every operating result.
2. The four H/N combinations uniquely assign O1–O3 and the remaining not-H/not-N branch.
3. A assigns O4.
4. R assigns O5.
5. The residual assigns O6.

All 21 pairs remain non-overlapping under that order. The modeled schedules satisfy their intended tests, and the terminal correction does not alter any test variable.

No omitted complete business mechanism was identified. Approval, payer restrictions, patent loss, manufacturing failure, cyber events, regulation and macro shocks all map to their consequences under H, N, A, R or D.

The competitive-advantage classification also remains correct. Approved-product efficacy, one-time dosing, launch readiness and market size are product merit, capability or opportunity—not present barriers. The limited patent position remains outcome-dependent rather than structural. R2 corrects the model’s terminal use of that classification; it does not reclassify the moat itself.

## Corrections

### Corrected constants

- Valuation date: **November 9, 2026**
- Security: **Intellia Therapeutics, Inc. common stock, Nasdaq Global Market, ticker NTLA**
- Equity hurdle: **9.27%**
- Terminal growth: **2.50%**
- Corrected diluted shares: **146.913840 million**
- Corrected excess assets: **$388.465973 million**
- Invested-capital debt share: **28.30190852%**
- Schedule units: **USD millions**, except shares, prices, treatments, ratios and per-share amounts

### TTM baseline recheck

| Line | FY 2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 67.671 | 29.870 | 44.654 | **52.887** |
| Net income attributable to common | (412.694) | (330.350) | (316.908) | **(426.136)** |
| D&A | 9.767 | 6.207 | 7.387 | **8.587** |
| Capex | 1.129 | 2.776 | 1.003 | **2.902** |
| Working-capital investment | 54.698 | 28.769 | 49.596 | **33.871** |
| SBC | 80.219 | 45.950 | 63.480 | **62.689** |

Sources are Intellia’s [2025 Form 10-K, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm) and [Q3 2026 Form 10-Q, pp. 4 and 6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).

The policy bridge also reproduces:

`−$426.136m + $8.587m − $2.902m − $33.871m + $75.000m = −$379.322m`

SBC remains expensed and is not added back.

### Period-1 and timing checks

The latest-quarter annualized run rates rederive as:

| Metric | Q3 annualized run rate | Model comparison | Finding |
|---|---:|---|---|
| Revenue | 28.652 | O1/O2 210; O3/O5 35; O4 63; O6/O7 30 | No quantitative guidance; product-launch differences follow the named outcomes |
| Operating margin | (1,707.73%) | Outcome-specific | Reproduces from Q3 operating loss; no numerical management target |
| Capex | 3.552 | Product paths 6.42–8.52; runoff 2.00 | Launch or cessation mechanism explains the difference |
| D&A | 7.692 | 7.50–10.10 | No numerical guidance |
| Tax | 0 | 0 | Matches |

The company’s observable P1 target is launch readiness before the March 10, 2027 PDUFA date, not numerical sales or margin guidance. [Intellia Q3 2026 earnings release](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial).

The corrected September 30–November 9 cash adjustment is outside P1. P1 therefore still begins on November 9, 2026 and ends November 9, 2027, with cash received or spent at period end.

Every P1 owner-cash bridge reproduces exactly. For example, O1 is:

`−355.434 NI + 10.100 D&A − 8.520 capex − 37.587 WC − 0 other reinvestment + 10.191 net borrowing = −381.250`

### Corrected valuation reconciliation

| Outcome | PV P1–P10 owner cash | Corrected PV terminal | Excess assets | Debt settlement PV | Unfloored equity | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 Dual franchise | 3,039.05 | 135.95 | 388.47 | — | 3,563.47 | 24.26 | **24.26** |
| O2 HAE franchise | 1,772.74 | 102.58 | 388.47 | — | 2,263.79 | 15.41 | **15.41** |
| O3 ATTR rescue | (1,025.60) | 114.83 | 388.47 | — | (522.30) | (3.56) | **0.00** |
| O4 Niche HAE | (440.67) | 11.91 | 388.47 | — | (40.29) | (0.27) | **0.00** |
| O5 Platform renewal | (1,270.64) | 85.60 | 388.47 | — | (796.58) | (5.42) | **0.00** |
| O6 Asset runoff | (786.56) | — | 388.47 | (34.01) | (432.10) | (2.94) | **0.00** |
| O7 Capital break | (555.76) | — | — | — | (555.76) | (3.78) | **0.00** |

The reproducible decimal calculations are in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261109T192344Z-a3d9/workings/04-refute-recompute.ps1), SHA-256 `1A41B9BF1118318864C07913CA490181B59434DB92684995A46956A0B6CEF9D3`.

### Evidence available through the valuation date

No SEC filing later than the November 5 Q3 10-Q was found by the retrieval time. The November 6 inducement-grant release is incorporated in corrected shares.

A nex-z AHA Phase 1 poster was scheduled for November 9 at 11:13 a.m. CST, but its result was not retrievable from the company’s publications page or another primary record by the review cutoff. The only accessible primary announcement described the planned presentation, not its data. [Intellia, November 3 presentation announcement](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-upcoming-nexiguran-ziclumeran). Consequently, no probability or N-path assumption changes.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Valuation-date burn used operating loss rather than filed Q3 operating cash use plus capex. Correct excess assets are $388.466m, not $372.682m. | Confirmed | Yes | O1/O2/O3 +$0.11 each; O4/O5/O6 $0 reported, +$0.11 unfloored; weighted **+$0.07** |
| R2 | Assumption | Terminal “economic IC” was defined as `NOPAT/r` and never rolled through the balance sheet. Actual terminal returns were 81%–228% in O1–O3 without a structural moat. Cap terminal NOPAT at `r × P10 IC`. | Confirmed | Yes | O1 **−$32.72**; O2 **−$8.05**; O3 **−$7.39 reported**; O5 $0 reported/−$0.66 unfloored; weighted **−$9.05** |
| R3 | Calculation error | 257,172 RSUs granted after September 30 and before valuation were absent from diluted shares. Correct count is 146.913840m. | Confirmed | Yes | O1 **−$0.04**; O2 **−$0.03**; other reported values $0; weighted **−$0.02** |
| R4 | Calculation error | O6 described and applied a 7% exit fee; filing supports a 4.75% fee and a 1.0655287464 carrying-to-cash factor. | Confirmed | Yes | O6 $0 reported, **+$0.001 unfloored**; weighted $0.00 |
| R5 | Assumption | Broad HAE path assumes 5,145 starts versus 2,160 implied by the company-sponsored physician survey. Survey is not a hard cap; retain assumption but disclose sensitivity. | Unresolved | No | O1 **−$14.32 estimate**; O2 **−$15.41 estimate**; weighted **−$8.45 estimate**, standalone |
| R6 | Assumption | Same-rate refinancing after the September 2031 maturity is uncontracted. | Unresolved | No | Cannot compute for O1–O6 without replacement terms or a repayment path; O7 unaffected |
| R7 | Assumption | October options for 275,061 shares at $11.26 may dilute positive outcomes, but gross inclusion would ignore proceeds and conflict with treatment of existing options. | Unresolved | No | O1 **−$0.05 upper dilution estimate**; O2 **−$0.03**; weighted **−$0.02**, standalone |
| R8 | Calculation error | Rechecked TTM baseline, `r`, probability total, owner-cash bridges, invested-capital rolls, discounting, terminal timing and pre-fade sensitivity. No further arithmetic error reproduced. | Rejected | No | $0.00 for every outcome and weighted value |
| R9 | Assumption | Tested all outcome pairs, coverage and competitive-advantage classifications. Partition remains exclusive/exhaustive; moat classification holds. | Rejected | No | $0.00 for every outcome and weighted value |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Dual franchise | $56.92 | **$24.26** |
| O2 HAE franchise | $23.37 | **$15.41** |
| O3 ATTR rescue | $7.29 | **$0.00** |
| O4 Niche HAE | $0.00 | **$0.00** |
| O5 Platform renewal | $0.00 | **$0.00** |
| O6 Asset runoff | $0.00 | **$0.00** |
| O7 Capital break | $0.00 | **$0.00** |
| **Probability-weighted** | **$19.04** | **$10.04** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 16% → 16% | $56.92 → $57.02 |
| R1 | O2 | 40% → 40% | $23.37 → $23.48 |
| R1 | O3 | 8% → 8% | $7.29 → $7.39 |
| R1 | O4/O5/O6 | Unchanged | $0.00 → $0.00; unfloored value increased |
| R2 | O1 | 16% → 16% | $57.02 → $24.30 |
| R2 | O2 | 40% → 40% | $23.48 → $15.44 |
| R2 | O3 | 8% → 8% | $7.39 → $0.00 |
| R2 | O5 | 5% → 5% | $0.00 → $0.00; unfloored value decreased |
| R3 | O1 | 16% → 16% | $24.30 → $24.26 |
| R3 | O2 | 40% → 40% | $15.44 → $15.41 |
| R4 | O6 | 7% → 7% | $0.00 → $0.00 |
| **Applied total** | **Weighted** | **100% → 100%** | **$19.04 → $10.04** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 16% | **$24.26** |
| O2 | HAE franchise | 40% | **$15.41** |
| O3 | ATTR rescue | 8% | **$0.00** |
| O4 | Niche HAE | 18% | **$0.00** |
| O5 | Platform renewal | 5% | **$0.00** |
| O6 | Asset runoff | 7% | **$0.00** |
| O7 | Capital break | 6% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$10.04** |