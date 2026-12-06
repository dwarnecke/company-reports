# Aurora Innovation, Inc. — Refute stage

## Conclusion

Four findings are applied. The corrected probability-weighted value is **$8.4833 per share**, down **$0.5576** from $9.0409.

The four outcomes and their probabilities survive review. The material correction is to O1’s terminal return: Aurora has potentially valuable know-how and integration work, but the evidence does not yet establish a present barrier protecting returns on new capital, so `R` falls from 15% to `r = 9.32%`. Three smaller corrections address developed-technology amortization, double-counting of the earnout claim, and omitted federal R&D credits.

All sources were retrieved November 24, 2026. No post-valuation-date operating filing or release was found: Aurora’s latest operating filing remains the October 28 Q3 10-Q; a November 24 Form 4 contains no new operating evidence. ([SEC company filings](https://www.sec.gov/edgar/browse/?CIK=1828108&owner=exclude), [Aurora investor-relations releases](https://ir.aurora.tech/news-events/press-releases))

The audit is reproducible in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261125T035122Z-8c99/workings/04-refute-audit.ps1).

## Independent baseline and arithmetic audit

The trailing baseline was rebuilt as FY2025 plus nine months 2026 minus nine months 2025.

| Line | Recomputed TTM | Model/research baseline | Result |
|---|---:|---:|---|
| Revenue | $7m | $7m | Matches |
| Operating income | $(1,005)m | $(1,005)m | Matches |
| Net income | $(933)m | $(933)m | Matches |
| D&A | $31m | $31m | Matches |
| Capex | $100m | $100m | Matches |
| Working-capital investment | $(18)m | $(18)m | Matches |
| SBC | $208m | $208m | Matches |
| Cash from operations | $(700)m | $(700)m | Matches |

TTM derivative income is $13m and other income is $59m. Removing both gives normalized net income of $(1,005)m. Historical owner cash flow, with SBC kept as an expense, is therefore:

`$(1,005)m + $31m − $100m − $(18)m = $(1,056)m`.

The source inputs reconcile to Aurora’s Q3 statements of operations and cash flows. ([Aurora, Q3 2026 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm))

The following checks passed without correction:

- `r = 4.91% + 4.41% = 9.32%`; Treasury’s November 24 ten-year par yield and Damodaran’s November 1 trailing-12-month adjusted-payout ERP are copied correctly. ([Treasury daily curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm))
- Probabilities sum to `0.25 + 0.35 + 0.25 + 0.15 = 1.00`.
- Independent discounting reproduced O1 at $27.836675, O2 at $5.947869 and the zero floors for O3 and O4 before corrections.
- Each original and corrected balance sheet balances exactly.
- Original period-11 net investment uses `(g/R) × NOPAT`; it is not derived from balance-sheet invested capital.
- Period-10 growth remains within two percentage points of `g`.
- The model’s period-7 pre-fade sensitivity was reproduced. The corrected sensitivity uses corrected period-7 D&A.
- With `L=0`, the no-new-borrowing sensitivity necessarily equals the base value.
- O4’s undiscounted $(200)m recovery discounted two periods at 9.32% is $(167.3519)m and remains worth zero after the common-equity floor.

## Outcome and probability challenge

The outcome set remains exhaustive enough for the evidence:

- O1 and O2 differ on whether successful industrialization produces a durable installed-base position or a competitively supplied platform.
- O3 is not merely a lower-growth O2: its cause is recurring deployment bottlenecks and retrenchment rather than commercially scaled adoption.
- O4 is distinct because capital and partner support fail before viability.
- Freight recession, regulatory tightening and safety incidents remain conditions within these paths rather than independent outcomes.

O3 and O4 do not overlap: O3 assumes owners continue funding retrenchment under the model’s fixed-share policy; O4 assumes funding access ends. That fixed-share treatment is a required modeling convention even though Aurora’s filing says it expects opportunistic capital raises. ([Aurora Q3 10-Q, Note 2 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm))

Period 1 also survives. O1’s $227.5m is close to the earlier greater-than-$200m FY2027 target; O2 and O3 explicitly reflect slower conversion. The Q3 update reduced FY2026 revenue to approximately $9m and delayed the 200-truck milestone but retained the greater-than-1,000 exit-2027 objective. That evidence widens outcome uncertainty but does not prove any one period-1 path wrong. ([Aurora Q3 shareholder letter, p. 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm))

## Corrections

### R1 — Developed-technology amortization

The model amortized the $617m acquired developed-technology asset straight-line at $61.7m annually. Aurora instead states that:

- the asset entered service during Q2 2025;
- it has a ten-year useful life; and
- amortization is recognized in proportion to economic benefits received through revenue.

Aurora’s carrying balance still rounded to $617m at September 30, 2026, consistent with insignificant amortization at current revenue. ([2025 10-K, Note 2, “Acquired Intangible Assets and Long-Lived Assets”](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [Q3 10-Q balance sheet](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm))

The correction allocates the remaining $617m in proportion to each outcome’s forecast revenue through the assumed June 30, 2035 end of the useful life. It preserves the PP&E-depreciation component implicit in the original D&A schedule. This is closer to the filed policy, although Aurora’s undisclosed accounting revenue forecast could produce different timing.

The correction moves amortization later in O1 and O2, reducing its present-value addback. Weighted value falls $0.0130.

### R2 — Earnout claim counted twice

At September 30, the entire $23m derivative liability was the fair value of five million earnout shares; warrant liabilities were zero. The diluted denominator already includes those same five million shares. ([Q3 10-Q, Note 7, derivative-liability table and earnout discussion](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm))

Subtracting the $23m liability from excess assets while also treating the shares as issued counts the same claim twice. Keeping the research-stage diluted denominator means the liability must not also be deducted.

Corrected excess assets are:

`$1,034m − $149.456522m post-quarter use − $250m operating cash = $634.543478m`.

Weighted value rises $0.0064. An alternative internally consistent treatment would exclude the contingent shares and retain the liability; the fixed diluted-share policy favors the first treatment.

### R3 — O1 terminal moat does not pass the present-barrier test

Aurora has patents, data, safety-case work and partner integration, but the claimed customer-captivity and scale barriers are not established today:

- the 500-truck Charger arrangement is a nonbinding MOU;
- Aurora discloses no retention, renewal, binding backlog or route-level profitability;
- current gross profit is negative;
- the filing identifies material supplier dependence; and
- management describes scaling, customer conversion, competitive position and validation efficiency as forward-looking uncertainties.

([Q3 shareholder letter, p. 13, Charger MOU and forward-looking cautions](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm); [Q3 10-Q, Note 2 supplier dependence](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm))

The 15% benchmark also compares `R`, a marginal return on new terminal capital, with aggregate historical industry ROIC. Damodaran’s software and trucking figures show that such returns have existed, but do not establish that Aurora can earn them on incremental capital.

O1’s operating margin is unchanged because the moat test gates `R`, not margin. Its terminal `R` falls from 15% to 9.32%. Consequently:

- period-11 net investment rises from $1,397.3313m to `$8,383.9875m × 2.5% / 9.32% = $2,248.9237m`;
- terminal owner cash flow falls to $6,135.0638m;
- terminal value falls from $102,443.6400m to $89,956.9474m; and
- its PV falls from $42,023.1662m to $36,901.0292m.

This does not change O1’s probability or merge it with O2. O1 remains the successful scale and installed-base path, but the terminal marginal dollar does not receive an unproved excess-return assumption. Weighted value falls $0.5915.

### R4 — Federal R&D credits were omitted

Aurora disclosed $248m of federal R&D credits, beginning to expire in 2037, but the tax schedule modeled only NOLs. ([2025 10-K, Note 11, deferred-tax table and carryforward discussion](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm))

The correction applies the credits only against the 21% federal component of modeled cash tax. The 4% assumed state component remains payable. The credits are used before expiration in O1 and O2 and do not alter terminal NOPAT because they are finite.

The additional $63m of disclosed state credits and $3.142bn of state NOLs remain excluded: Aurora does not disclose jurisdictional apportionment, state utilization limits or how much survives the stated expirations beginning in 2029 and 2032. This is conservative but not reliably correctable. Weighted value rises $0.0406.

## Corrected owner cash flow

USD millions. Other reinvestment and net borrowing remain zero.

| Outcome | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (1,349.8) | (1,109.2) | (119.3) | 2,079.6 | 3,786.4 | 4,377.8 | 5,888.5 | 7,105.9 | 7,926.7 | 8,189.6 |
| O2 | (1,323.3) | (1,217.6) | (881.3) | (152.7) | 544.2 | 1,340.2 | 2,062.8 | 2,580.2 | 2,382.5 | 2,251.4 |
| O3 | (1,179.3) | (879.8) | (626.2) | (412.0) | (223.0) | (90.9) | 11.1 | 62.1 | 42.9 | (0.0) |

O3’s changed D&A and credit timing alter its unfloored value from $(0.9389) to $(0.9401) per share, but its reported outcome value remains zero after the equity floor.

## Corrected valuation bridge

| Outcome | PV explicit owner CF | P11 NOPAT | P11 net investment | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share after floor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $17,745.2349m | $8,383.9875m | $2,248.9237m | $89,956.9474m | $36,901.0292m | $634.5435m | $55,280.8076m | $25.5348 |
| O2 | 2,485.2607 | 2,241.8672 | 601.3592 | 24,054.3690 | 9,867.2865 | 634.5435 | 12,987.0907 | 5.9989 |
| O3 | (2,723.0952) | 12.1318 | 3.2542 | 130.1699 | 53.3967 | 634.5435 | (2,035.1550) | 0.0000 |
| O4 | — | — | — | — | — | — | (167.3519) | 0.0000 |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model used straight-line $61.7m annual amortization although Aurora says the $617m developed-technology asset is amortized in proportion to revenue over its ten-year life; [2025 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). | Confirmed—applied | $(0.0130) |
| R2 | Calculation error | The model subtracted the $23m earnout liability and included the same five million earnout shares in diluted shares; [Q3 10-Q, Notes 7 and 10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). | Confirmed—applied | $0.0064 |
| R3 | Assumption | O1’s 15% terminal `R` rests partly on future customer captivity and scale barriers not established by current binding demand, retention or profitability; [Q3 letter, p. 13](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm). | Partly confirmed—applied | $(0.5915) |
| R4 | Calculation error | The tax schedule omitted Aurora’s disclosed $248m federal R&D credit carryforward; [2025 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). | Confirmed—applied | $0.0406 |
| R5 | Assumption | Period 1 was challenged against the Q3 delay, but the retained greater-than-1,000 exit-2027 target and outcome-specific paths do not prove any modeled period-1 revenue wrong; [Q3 letter, p. 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm). | Rejected | $0.0000 |
| R6 | Assumption | The four outcomes were challenged for overlap or omission, but durable scale, competitive supply, retrenched survival and funding failure remain cause-distinct and their probability rationales are present. | Rejected | $0.0000 |
| R7 | Calculation error | Independent recomputation reproduced `r`, probabilities, timing, original owner cash flows, discounting, terminal formulas, ratio fades, O4 recovery and every balance-sheet total. | Rejected | $0.0000 |
| R8 | Assumption | Working capital, minimum cash, fixed shares and owner-funded losses remain uncertain, but filings provide no sourced replacement precise enough to prove the stated conventions wrong. | Rejected | $0.0000 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $27.8367 | $25.5348 |
| O2 | $5.9479 | $5.9989 |
| O3 | $0.0000 | $0.0000 |
| O4 | $0.0000 | $0.0000 |
| **Probability-weighted** | **$9.0409** | **$8.4833** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $30.0624 | $21.9532 | $25.5348 | $24.8217 |
| O2 | $7.2039 | $5.0477 | $5.9989 | $5.3728 |
| O3 | $0.0000 | $0.0000 | $0.0000 | $0.0000 |
| O4 | $0.0000 | $0.0000 | $0.0000 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.25 | $25.5348 |
| O2 | Competitive supplier | 0.35 | $5.9989 |
| O3 | Stalled niche | 0.25 | $0.0000 |
| O4 | Funding failure | 0.15 | $0.0000 |
| **Probability-weighted** | **Corrected fair value** | **1.00** | **$8.4833** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.25 → 0.25 | $27.84 → $27.81 |
| R1 | O2 | 0.35 → 0.35 | $5.95 → $5.93 |
| R2 | O1 | 0.25 → 0.25 | $27.81 → $27.82 |
| R2 | O2 | 0.35 → 0.35 | $5.93 → $5.94 |
| R3 | O1 | 0.25 → 0.25 | $27.82 → $25.46 |
| R4 | O1 | 0.25 → 0.25 | $25.46 → $25.53 |
| R4 | O2 | 0.35 → 0.35 | $5.94 → $6.00 |