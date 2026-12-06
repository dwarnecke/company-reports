# Aurora Innovation, Inc. (NASDAQ: AUR) — Stage 04: Refute

The refutation produced two material valuation corrections in opposite directions:

- The model used the 7-year Treasury yield instead of the 10-year yield. Correcting `r` from 9.30% to 9.39% reduces O1 by $0.0115 per share.
- The model used Aurora’s federal NOL but omitted its separately disclosed $248 million federal R&D credit. Applying that credit subject to the corporate general-business-credit limit adds an estimated $0.0690 per share to O1.

The corrected O1 value is therefore **$1.7091 per diluted share**, versus $1.6517 modeled. O2–O5 remain at the common-equity floor of zero. The corrected probability-weighted scenario value is **$0.4786 per share**, versus $0.4625.

No outcome or probability changes. `[F]` means sourced fact, `[D]` derived amount, and `[J]` judgment.

## Findings

### R1 — The Treasury yield was taken from the wrong column

The Treasury table places 4.89% under **7 Yr** and 4.98% under **10 Yr** for November 10, 2026. The prior model described 4.89% as the ten-year yield. The table’s heading sequence and November 10 row reproduce the error directly. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, heading and November 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).

Correct rate:

`r = 0.0498 Treasury + 0.0441 ERP = 0.0939`, or **9.3900% [D]**.

Damodaran’s page continues to report 4.41% for the November 1 adjusted-payout ERP, so that component was correct. [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), November 1, 2026 entry.

Holding all other assumptions constant:

- O1: `$1.651660 → $1.640114`, an exact **−$0.011546/share**.
- O2–O5: no reported-value effect because their corrected unfloored values remain negative.
- Weighted value: `$0.462465 → $0.459232`, an exact **−$0.003233/share**.

### R2 — Federal R&D credits were omitted while the NOL was used

Aurora disclosed:

- $2.688 billion of federal NOL carryforwards;
- $248 million of federal R&D credits beginning to expire in 2037;
- an 80% taxable-income limitation on post-2017 NOLs;
- possible Section 382 and Section 383 ownership-change restrictions; and
- a valuation allowance because realization was not yet sufficiently supported for GAAP recognition.

These are in the 2025 10-K, Note 11 and the tax-risk discussion. [Aurora 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), pp. 25 and 74–75.

The model assumed the disclosed federal NOL was fully available subject only to the 80% annual offset, but assigned zero value to the federal credit. That treatment was internally inconsistent in O1, where the modeled path generates tax before the credits begin expiring.

The correction applies the $248 million credit under the same no-ownership-change-haircut convention used for the NOL, while enforcing the corporate general-business-credit limit. Under IRS Form 3800, the credit cannot reduce tax below 25% of net income tax above $25,000, absent other minimum-tax amounts. [IRS, 2026 draft Instructions for Form 3800](https://www.irs.gov/pub/irs-dft/i3800--dft.pdf), Part II, lines 13 and 17; confirmed by the [final 2025 instructions](https://www.irs.gov/instructions/i3800), Part II.

| Period end | Tax before credit | Credit used | Tax after credit | Credit remaining |
|---|---:|---:|---:|---:|
| 2029-11-11 | $0.5880 | $0.4473 | $0.1408 | $247.5528 |
| 2030-11-11 | 52.2144 | 39.1671 | 13.0474 | 208.3857 |
| 2031-11-11 | 80.9928 | 60.7509 | 20.2420 | 147.6349 |
| 2032-11-11 | 431.4933 | 147.6349 | 283.8585 | 0 |

The discounted tax saving is **$152.6435 million [D/J]**, or **$0.069024/share**. Its weighted effect is **+$0.019327/share**.

This remains an estimate because Aurora has not disclosed the ownership-change computation needed to quantify Section 383 limitations. Applying no restriction is consistent with the model’s existing treatment of the NOL; it is not a claim that the tax return will necessarily realize every disclosed credit.

O2 and O3 use small portions of the credit during the explicit period, but their reported values remain zero. Even adding the full undiscounted unused credit would not overcome their negative unfloored equity values.

### R3 — AUMOVIO is not a current cornered-resource moat

The Research stage classified AUMOVIO’s industrialization relationship as a time-boxed cornered resource through March 2031. The filed agreement does not support that classification at the valuation date:

- Section 11.3 restricts **Aurora** from using another Tier-1 supplier for covered hardware.
- Section 11.4 restricted Continental/AUMOVIO from supporting competing Level 4 systems only through December 31, 2025.
- Beginning January 1, 2026, Aurora retained a right of first negotiation, not continuing rival exclusion.

See [Aurora–Continental Amended Strategic Partnership Agreement](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), Sections 11.3–11.6, pp. 26–27.

At November 11, 2026, AUMOVIO could therefore support rival Level 4 systems, subject to the agreement’s confidential provisions. The relationship provides industrialization capacity but does not corner a resource unavailable to rivals. It is reclassified as:

| Item | Correct classification | Where it enters |
|---|---|---|
| AUMOVIO industrialization and HaaS relationship | **Not a moat — support rivals can obtain; also a supplier dependency** | Production execution, capital intensity, supplier power and outcome probabilities |

No valuation changes. The model already fades O1’s returns below `r`, and its terminal return does not depend on AUMOVIO exclusivity. The explanation changes: O1’s margin fade is required by the absence of a demonstrated durable barrier, not by a 2031 exclusivity expiration.

### R4 — The leverage formula was written incorrectly but was numerically dormant

The model calculated:

`debt / (debt + operating invested capital)`.

The policy requires:

`L = debt / operating invested capital`.

Aurora had zero funded debt and $1,079 million of opening operating invested capital, so both expressions returned zero. Correcting the formula has **$0.0000 per-share effect** in every outcome.

### R5 — Gross option dilution remains unresolved

The share count adds all 77 million options to the denominator without exercise proceeds. The September 2026 filing reports:

- 77 million options outstanding;
- $2.26 weighted-average exercise price;
- six-year weighted remaining term; and
- 60 million exercisable at a $2.03 weighted-average exercise price.

See [Aurora Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), Note 6, pp. 13–14.

This confirms that gross addition is conservative, but the filing does not provide the strike distribution or a post-September award roll-forward. A treasury-stock calculation cannot be reproduced without using the prohibited market quote or making unsupported assumptions.

Accordingly, the 2,211.447857 million denominator remains unchanged. Excluding every option would be a zero-option endpoint, not a supported correction:

- O1 would rise from $1.7091 to $1.7708, **+$0.0617/share**.
- Weighted value would rise by **+$0.0173/share**.

That sensitivity is not incorporated.

### R6 — The balance-sheet asset classification is incomplete but value-neutral

The operating balance sheet holds the $617 million acquired intangible asset constant while deducting all modeled D&A from PPE. Aurora states that the acquired technology was placed in service in Q2 2025, has a ten-year life, and is amortized in proportion to recognized revenue. [Aurora 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), Note 2, p. 64.

Future schedules should separate PPE depreciation from acquired-technology amortization. The available filings do not disclose the future revenue-based amortization allocation needed to reconstruct that split.

The aggregate operating balance sheet nevertheless remains correct because the same combined D&A reduces total invested capital. Every annual balance-sheet identity reproduced with zero error, so this classification issue has **$0.0000 per-share effect**.

### R7 — State taxes cannot be established

The model uses a 21% federal rate and no state tax. Aurora reports $3.142 billion of state NOLs beginning to expire in 2029, while noting that state limitations differ. It does not provide attribute-by-jurisdiction schedules, future apportionment, or a usable normalized state rate.

The direction and amount cannot be established: state taxes could reduce O1, while available state NOLs and credits could defer them. No correction is applied.

## Corrected constants and baseline

**Constants — `r = 9.3900% [D] = 4.9800%` Treasury ten-year par yield dated November 10, 2026 `[F]` + `4.4100%` Damodaran adjusted-payout ERP dated November 1, 2026 `[F]`; valuation date November 11, 2026; Aurora Innovation, Inc. Nasdaq Class A common stock, ticker AUR; diluted shares `2,211.447857m [D/J]`; excess assets `$619.8696m [D/J]`; `L = $0 / $1,079m = 0% [D]`; schedules in USD millions except per-mile and per-share amounts.**

The independent trailing-twelve-month calculation reproduced the Research baseline exactly:

| Line | FY2025 | 9M2026 | 9M2025 | TTM calculation | TTM |
|---|---:|---:|---:|---|---:|
| Revenue | $3 | $6 | $2 | `3 + 6 − 2` | **$7** |
| Net income attributable to common | (816) | (727) | (610) | `−816 − 727 + 610` | **$(933)** |
| D&A | 30 | 18 | 17 | `30 + 18 − 17` | **$31** |
| Capex | 31 | 92 | 23 | `31 + 92 − 23` | **$100** |
| Working-capital investment | (58) | 0 | (40) | `−58 + 0 + 40` | **$(18)** |
| SBC expense | 188 | 160 | 140 | `188 + 160 − 140` | **$208** |

Sources: [Aurora 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), financial statements pp. 59–63; [Aurora Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), statements of operations and cash flows pp. 5 and 9.

TTM owner cash flow:

`−$933 net income + $31 D&A − $100 capex − (−$18 working-capital investment) + $0 net borrowing = −$984 million [D]`.

SBC remains expensed and is not added back.

## Independent DCF recomputation

I rebuilt each outcome from its stated truck counts, miles, prices, margins, operating expenses and reinvestment assumptions. Cash is discounted at each annual period-end from November 11, 2026. The corrected federal credit is included only when usable under the annual limitation.

| Outcome | PV explicit owner cash | PV terminal | Excess assets | Unfloored equity | Reported equity/share |
|---|---:|---:|---:|---:|---:|
| O1 DaaS Flywheel | $2,774.9557 | $384.8451 | $619.8696 | $3,779.6704 | **$1.7091** |
| O2 Shared Platform | (2,103.9058) | 120.6334 | 619.8696 | (1,363.4029) | **$0.0000** |
| O3 Corridor Niche | (2,377.5967) | 11.3162 | 619.8696 | (1,746.4110) | **$0.0000** |
| O4 Safety Reset | (2,902.5788) | 0 | 619.8696 | (2,282.7092) | **$0.0000** |
| O5 Funding Failure | (1,279.8225) | 0 | 619.8696 | (659.9529) | **$0.0000** |

For O1:

`($2,774.955719 + $384.845089 + $619.869565) / 2,211.447857 = $1.709138/share [D]`.

The probability-weighted total is:

`0.28 × $1.709138 + 0.24 × $0 + 0.28 × $0 + 0.10 × $0 + 0.10 × $0 = $0.478559/share [D]`.

## Period-1 and bridge tests

The period-1 management comparator remains $174.233 million of revenue, derived from the remaining portion of the revised $9 million 2026 guide plus the time-weighted portion of management’s at-least-$200 million 2027 target. Management also targets positive 2027 gross profit, a gross-margin breakeven run rate in the first half of 2027 and approximately $185 million of 2027 capex. [Aurora Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm), pp. 11–13; [2026 Analyst and Investor Day](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm), slides 40–45.

The latest-quarter annualized comparators remain revenue $12 million, gross margin −166.67%, capex $144 million, D&A $24 million and tax zero. Q3 capex and D&A were independently reproduced as 9M2026 less 6M2026 using the [Q3 filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), p. 9, and [Q2 filing](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000077/aur-20260630.htm), p. 9.

| Outcome | Revenue | Gross margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | $174.238 | 5.0% | $180 | $30 | $0 |
| O2 | 122.550 | −5.0% | 150 | 28 | 0 |
| O3 | 66.338 | −20.0% | 100 | 25 | 0 |
| O4 | 80.250 | −10.0% | 130 | 25 | 0 |
| O5 | 53.488 | −30.0% | 100 | 25 | 0 |

The earlier explanations for departures from guidance and the run rate remain supported by each outcome’s mechanism.

The period-1 owner-cash bridges also reproduced:

| Outcome | Net income | + D&A | − Capex | − WC investment | − Other | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $(951.2881) | $30 | $(180) | $(1.6724) | $0 | $0 | **$(1,102.9605)** |
| O2 | (916.1275) | 28 | (150) | (1.1555) | 0 | 0 | **(1,039.2830)** |
| O3 | (863.2675) | 25 | (100) | (0.5934) | 0 | 0 | **(938.8609)** |
| O4 | (958.0250) | 25 | (130) | (0.7325) | 0 | 0 | **(1,063.7575)** |
| O5 | (816.0463) | 25 | (100) | (0.4649) | 0 | 0 | **(891.5111)** |

## Terminal, reinvestment and balance-sheet tests

| Outcome | Terminal revenue | Terminal NOPAT | Net investment | Reinvestment rate | `g / reinvestment` | Balance-sheet return | Comparison with `r` |
|---|---:|---:|---:|---:|---:|---:|---|
| O1 | $8,047.8 | $91.5 | $5.2 | 5.70% | 4.39% | 7.04% | Both below 9.39% |
| O2 | 1,443.3 | 29.1 | 2.0 | 7.02% | 3.56% | 2.24% | Both below 9.39% |
| O3 | 491.5 | 2.6 | 0 | 0% | NM at zero growth | 0.22% | Below 9.39% |
| O4 | — | — | — | — | — | — | No terminal value |
| O5 | — | — | — | — | — | — | Restructuring recovery |

No terminal return exceeds `r`; consequently no terminal value rests on the reclassified AUMOVIO relationship or another unsupported moat.

Holding O1’s 2030 ratios instead of fading them produces $6.5895 per share. Holding O2’s period-5 ratios produces an unfloored value of −$0.5776 per share. These checks confirm that the O1 fade is highly material and necessary given the lack of a demonstrated structural moat.

Every annual operating-balance-sheet roll-forward satisfied:

`ending invested capital = opening invested capital + capex − D&A + working-capital investment + other reinvestment`

with a maximum reproduced error of **$0.00000000**. O5’s restructuring-period balance extinguishment was separately checked and did not create a synthetic working-capital recovery.

The excess-asset calculation also holds:

`$141 cash + $893 investments − $300 operating minimum − ($250 × 42/92 pre-valuation cash use) = $619.8696 million`.

## Outcomes and probability challenge

The five outcomes remain mutually distinguishable:

- O1 requires broad DaaS contract conversion, industrialization and self-funding.
- O2 assumes a commercially viable but multi-stack market with weak pricing power.
- O3 assumes technical functionality confined to economically limited corridors.
- O4 takes precedence when a safety, cyber, recall or regulatory event causes the impairment.
- O5 applies only when ordinary execution and contract weakness make acceptable funding unavailable, absent an O4 event.

Thus O4 and O5 do not overlap, and O3 expressly assumes continued solvency rather than restructuring. The probability rationales cite evidence and contrary evidence, and sum exactly to 1.000000000. Passenger mobility and adjacent applications remain contingent optionality rather than a separately evidenced ten-year business mechanism.

Aurora’s official investor-relations pages showed no operating filing or announcement after October 30, 2026 through 17:53 CST on the November 11 valuation date. The October 30 filing was a beneficial-ownership amendment and did not alter an outcome mechanism. [Aurora SEC filings](https://ir.aurora.tech/sec-filings/all-sec-filings); [Aurora press releases](https://ir.aurora.tech/news-events/press-releases).

## Sources and reproducibility

Web sources were retrieved or reread November 11, 2026, between 17:43 and 17:53 CST.

- U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), table heading and November 10, 2026 row. Retrieved 17:43 CST.
- Aswath Damodaran/NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), November 1, 2026 adjusted-payout ERP entry. Retrieved 17:43 CST.
- SEC/Aurora Innovation, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), accession 0001828108-26-000094; cover, pp. 4–15 and Item 5 p. 24. Reread 17:45 CST.
- SEC/Aurora Innovation, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), accession 0001828108-26-000016; pp. 25, 59–64 and Note 11 pp. 74–75. Reread 17:46 CST.
- SEC/Aurora and Continental, [Amended and Restated Strategic Partnership Agreement](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), Exhibit 10.2, Sections 11.3–11.6, pp. 26–27. Retrieved 17:43 CST.
- IRS, [2026 draft Instructions for Form 3800](https://www.irs.gov/pub/irs-dft/i3800--dft.pdf), Part II, lines 13 and 17; [final 2025 Instructions](https://www.irs.gov/instructions/i3800), same sections. Retrieved 17:55 CST.
- Aurora, [Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm), pp. 10–16. Reread 17:54 CST.
- Aurora, [2026 Analyst and Investor Day](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm), slides 40–45. Reread 17:54 CST.

The independent decimal-arithmetic calculation and output are preserved in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/04-refute-recompute.ps1) and [04-refute-recompute-output.txt](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/04-refute-recompute-output.txt).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Treasury’s November 10 row reports 4.89% in the 7-year column and 4.98% in the 10-year column. Correct `r` is 9.39%, not 9.30%. | Confirmed | Yes | Exact: O1 −$0.0115; O2–O5 $0; weighted −$0.0032. |
| R2 | Assumption | The model used the disclosed federal NOL but omitted $248m of federal R&D credits expiring from 2037. Apply the credits subject to the Form 3800 annual limit and the same no-ownership-change haircut used for the NOL. | Confirmed | Yes | Estimate: O1 +$0.0690; O2–O5 $0 after floors; weighted +$0.0193. |
| R3 | Assumption | AUMOVIO rival-facing Level 4 exclusivity expired December 31, 2025; only a ROFN remained. Reclassify the relationship from cornered resource to non-moat supplier support/dependency. | Confirmed | Yes | Exact: O1 +$0.0000; weighted +$0.0000. |
| R4 | Calculation error | `L` was coded as debt/(debt+IC), rather than debt/IC. Debt is zero, so the incorrect formula was numerically dormant. | Confirmed | Yes | Exact: O1–O5 +$0.0000; weighted +$0.0000. |
| R5 | Assumption | Gross addition of 77m options ignores exercise proceeds; strike distribution and post-quarter award movement are unavailable. Keep the conservative denominator. | Unresolved | No | Zero-option endpoint: O1 +$0.0617; O2–O5 $0; weighted +$0.0173. Not combined with corrected value. |
| R6 | Assumption | The model holds acquired intangibles constant while rolling combined D&A against PPE. The component classification is wrong, but aggregate invested capital balances. | Partly confirmed | No | Exact aggregate valuation effect: O1–O5 +$0.0000; the future component split cannot be computed. |
| R7 | Assumption | State taxes are omitted, but state NOL availability, apportionment and rates are not disclosed sufficiently to derive a correction. | Unresolved | No | Cannot compute; could reduce O1 or be deferred by state attributes. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 DaaS Flywheel | $1.6517 ($1.65) | **$1.7091 ($1.71)** |
| O2 Shared Platform | $0.0000 | **$0.0000** |
| O3 Corridor Niche | $0.0000 | **$0.0000** |
| O4 Safety Reset | $0.0000 | **$0.0000** |
| O5 Funding Failure | $0.0000 | **$0.0000** |
| Probability-weighted | $0.4625 ($0.46) | **$0.4786 ($0.48)** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Flywheel | 0.28 | **$1.7091** |
| O2 | Shared Platform | 0.24 | **$0.0000** |
| O3 | Corridor Niche | 0.28 | **$0.0000** |
| O4 | Safety Reset | 0.10 | **$0.0000** |
| O5 | Funding Failure | 0.10 | **$0.0000** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.28 → 0.28 | $1.6517 → $1.6401 |
| R2 | O1 | 0.28 → 0.28 | $1.6401 → $1.7091 |
| R2 | O2–O5 | Unchanged | $0.0000 → $0.0000 |
| R3 | O1 | 0.28 → 0.28 | $1.7091 → $1.7091 |
| R4 | O1–O5 | Unchanged | Unchanged |