# Findings

Two findings change value.

1. **The financing share used the wrong invested-capital denominator.** The model’s displayed operating balance sheet starts with `$2,001m` of invested capital, but `L` was calculated using `$4,597m` of gross assets. The policy requires the invested capital from that operating balance sheet. Correcting:

\[
L=\frac{3{,}366}{350-57+1{,}106+602}
=\frac{3{,}366}{2{,}001}
=\mathbf{168.2158921\%}
\]

instead of 73.2216663%. This raises the weighted value by **$2.51 per share**. The ratio exceeds 100% because BBWI’s operating equity is negative; the policy does not provide a cap.

2. **Income on minimum operating cash was omitted.** The model retains `$350m` of operating cash but sets all other income to zero. BBWI states that its cash portfolio is primarily interest-bearing and reports recurring interest income. Only income on separately valued excess cash should be removed. Applying the latest 1-month Treasury yield, `4.04%`, to minimum operating cash adds `$14.14m` of annual pretax income. Capitalizing this as a level—not growing—cash flow raises the weighted value another **$0.54 per share, estimate**.

The corrected weighted scenario value is therefore **$26.24 per share**, versus `$23.19`.

No outcome or probability changes. The TTM baseline, rate, share count, discounting, outcome partition, terminal reinvestment calculations and common-recovery floor were independently reproduced. No post-valuation operating filing was available: BBWI scheduled Q3 results for November 19, 2026, after the November 10 valuation date.

## Primary evidence

| ID | Publisher, title and URL | Locator | Retrieved |
|---|---|---|---|
| S1 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | 11/09/2026 row: 1-month 4.04%; 10-year 4.88% | 2026-11-10 19:38 CST |
| S2 | Aswath Damodaran/NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) | November 1, 2026 trailing-12-month adjusted-payout ERP: 4.41% | 2026-11-10 19:38 CST |
| S3 | SEC/Bath & Body Works, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Statements pp. 3–7; Notes 1–3 and 7; MD&A pp. 15–25; balance sheet, interest income, debt, ABL and cash portfolio | 2026-11-10 19:38 CST |
| S4 | SEC/Bath & Body Works, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Statements pp. 44–47; cash flows; Results of Operations; market risk; Notes 1–14 | 2026-11-10 19:38 CST |
| S5 | Bath & Body Works, [Q2 FY2026 results and guidance](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-reports-second-quarter-results-exceeding/) | Q2 results; FY2026 guidance; cash-flow and adjustment reconciliations | 2026-11-10 19:38 CST |
| S6 | Bath & Body Works, [Q3 reporting announcement](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-report-third-quarter-results-november-19-2026) | November 19, 2026 reporting date | 2026-11-10 19:38 CST |

Calculations are reproducible in [04-refute-bbwi-audit.ps1](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261110T211343Z-380a/workings/04-refute-bbwi-audit.ps1). The decimal control calculation `10 / 4 = 2.5` passed.

# Independent recomputation

## TTM baseline

The filing inputs reproduce the research-stage baseline exactly.

| Line | FY2025 | YTD FY2026 | YTD FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 7,291 | 2,892 | 2,974 | **7,209** |
| Net income attributable to common | 649 | 301 | 169 | **781** |
| D&A | 254 | 120 | 128 | **246** |
| Capex | 237 | 98 | 93 | **242** |
| Working-capital investment | (170) | 5 | 31 | **(196)** |
| SBC, already expensed | 31 | 10 | 18 | **23** |
| Net borrowing | — | (289) | — | **(289)** |

\[
781+246-242-(-196)-289=\mathbf{692}
\]

The `$692m` reported owner-cash figure is correct but remains unnormalized because of settlements, tariff refunds, tax benefits and supplier-finance growth. [S3, S4]

## Rate and probability checks

| Check | Recomputed |
|---|---:|
| Treasury 10-year | 4.88% |
| Damodaran ERP | 4.41% |
| `r` | **9.29%** |
| Probability sum | **1.000000000** |

The rate and probability total were correct.

## R1 correction: financing share

The displayed operating balance sheet’s opening invested capital is:

| Component | Amount |
|---|---:|
| Minimum operating cash | 350 |
| Reported operating NWC | (57) |
| Net PPE | 1,106 |
| Other net operating capital | 602 |
| **Operating invested capital** | **2,001** |

The model instead used gross assets of `$4,597m`. That was inconsistent with both its displayed balance-sheet schedule and the denominator specified by the policy.

Independent recomputation using the original 73.2216663% share reproduced the published values to within rounding:

| Outcome | Published | Independently recomputed with old `L` |
|---|---:|---:|
| O1 | $38.30 | $38.300691 |
| O2 | 27.78 | 27.783168 |
| O3 | 20.52 | 20.516913 |
| O4 | 2.88 | 2.881982 |
| O5 | 0.00 | 0.000000 |

Using `L = 168.2158921%` produces:

| Outcome | PV P1–P10 | PV terminal | P10 debt | P10 invested capital | P10 owner capital | Value after R1 |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 4,377.9 | 4,377.3 | 5,026.2 | 2,987.9 | (2,038.3) | **$44.32** |
| O2 | 2,918.8 | 3,014.3 | 3,335.0 | 1,982.6 | (1,352.4) | **30.39** |
| O3 | 2,294.8 | 1,886.2 | 3,206.2 | 1,906.0 | (1,300.2) | **21.75** |
| O4 | 143.7 | 183.3 | 2,976.8 | 1,769.6 | (1,207.1) | **2.73** |
| O5 | — | — | — | — | — | **0.00** |

Every owner-cash bridge and balance identity recomputed with zero arithmetic difference.

The correction also exposes a limitation of the prescribed convention: O1’s debt rises to `$5.026bn`, while current evidence only establishes `$623m` of ABL availability and below-investment-grade capital-market access. [S3] There is no lender commitment supporting that exact path. The convention is nevertheless retained because the policy requires `L` absent outcome-specific lending evidence.

## R2 correction: operating-cash income

BBWI’s portfolio primarily consists of government obligations, Treasury/AAA money-market funds, commercial paper and bank deposits. FY2025 other income was `$32m`, including an `$8m` asset-sale gain, with the balance primarily reflecting interest income. YTD FY2026 also included interest income on invested cash. [S3, S4]

The model retained `$350m` as operating cash but removed all income from it. The correction is:

\[
350\times4.04\%=\$14.14m\text{ pretax annually}
\]

For profitable periods, the after-tax increment is approximately:

\[
14.14(1-0.268)=\$10.350m
\]

The amount is discounted at `r`. Its terminal contribution is capitalized as a level perpetuity because the cash balance and yield are held constant. This is an estimate: some cash may be non-interest-bearing and the future short-term yield is uncertain.

| Outcome | R2 effect/share | Value after R1 and R2 |
|---|---:|---:|
| O1 | +$0.55 estimate | **$44.87** |
| O2 | +0.55 estimate | **30.94** |
| O3 | +0.55 estimate | **22.30** |
| O4 | +0.58 estimate | **3.31** |
| O5 | 0.00 | **0.00** |
| **Weighted** | **+$0.54 estimate** | **$26.24** |

O4 benefits slightly more because interest income reduces modeled losses during periods in which the original model recognized no tax benefit.

# Other challenges

## Period 1

The original P1 operational amounts remain assumptions rather than calculation errors.

| Outcome | P1 revenue | Versus guidance midpoint | Versus Q2 annualized | Operating margin | Capex | D&A |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 7,083.4 | +0.42% | +16.96% | 12.5% | 247.9 | 244.4 |
| O2 | 7,067.1 | +0.19% | +16.70% | 11.5% | 226.1 | 240.3 |
| O3 | 6,936.3 | −1.67% | +14.54% | 11.0% | 222.0 | 235.8 |
| O4 | 6,585.6 | −6.64% | +8.74% | 8.0% | 184.4 | 223.9 |
| O5 | 6,056.7 | −14.14% | +0.01% | 2.0% | 121.1 | 181.7 |

The 34%/19%/21%/22%/4% seasonal bridge was applied after calculating each annual total; it was not an independent construction from quarterly revenue, margin, capex and D&A drivers. That procedural weakness is confirmed. It is not applied because no FY2027 quarterly guidance or contract data exist from which to establish a different total. Holiday concentration explains why annualized Q2 is not a reliable full-year revenue or margin base. [S4]

## Excess assets

Two valuation-date amounts remain unresolved:

- The `$110.671m` excess-cash proxy subtracts known debt and dividend outflows from August cash but omits unknown Q3 operations and seasonal inventory investment. If actual excess cash were zero, O1–O4 would each fall `$0.55` per share and the weighted value would fall `$0.53`; this is a conditional bound, not an applied correction.
- Easton’s `$115m` is carrying value, not contracted proceeds or appraised fair value. If realizable value were zero, O1–O4 would each fall `$0.57`, with a weighted effect of `−$0.55`. The filing states that `$81m` is held for sale at carrying value and `$34m` is no longer classified as held for sale. [S3] No supported alternative realizable value exists.

Neither unresolved effect is included in `$26.24`.

## Terminal fade and returns

After both applied corrections:

| Outcome | Main value | Value with P5 ratios held in terminal |
|---|---:|---:|
| O1 | $44.87 | $46.80 |
| O2 | 30.94 | 29.59 |
| O3 | 22.30 | 21.67 |
| O4 | 3.31 | 0.22 |

The original terminal marginal-return calculations remain unchanged because R1 changes financing and R2 adds nonoperating cash income rather than NOPAT:

| Outcome | Flow RONIC | Balance-sheet RONIC | `r` |
|---|---:|---:|---:|
| O1 | 9.231% | 9.050% | 9.290% |
| O2 | 9.202% | 9.066% | 9.290% |
| O3 | 8.827% | 8.740% | 9.290% |
| O4 | 0.000% | 0.000% | 9.290% |

No outcome capitalizes a terminal return above the hurdle. The earlier comparison of these net-invested-capital marginal returns with a 17.038% historical return measured on gross assets was not like-for-like, but that narrative error did not enter valuation.

## Outcomes and competitive advantages

The ordered partition remains mutually exclusive and exhaustive:

- O5 has first priority and is absorbing.
- O2 explicitly requires O1 to fail.
- O4 requires O1 and O2 to fail.
- O3 receives every remaining solvent future.

The corrected financing changes owner cash but does not alter any assignment:

- O1 still passes its renewal persistence and customer-evidence conditions.
- O2 still fails O1’s customer/product condition and passes channel replacement.
- O3 still has only one O4 impairment indicator and remains the residual.
- O4 continues to satisfy multiple impairment conditions.
- O5 remains the defined distress event.

The moat classification also survives challenge. Brand/scent associations and proprietary first-party data were classified as outcome-dependent, not structural. The data benefit remains unproven today, but the rules permit a prospective benefit where the existing barrier—proprietary transaction history—already exists. No terminal return exceeds `r`, so neither item supports permanent excess returns. Amazon, Ulta, scale, store count, savings and category growth remain outside the moat table.

## Common-recovery check

O5 independently reproduces:

| Item | Amount |
|---|---:|
| P1 revenue | 6,056.7 |
| P1 owner cash/common funding | (354.2) |
| Optimistic liquidation assets | 1,464.6 |
| Debt plus lease claims | (4,496.0) |
| Common residual | (3,031.4) |
| Unfloored value/share | **−$14.123172** |
| Floored value/share | **$0.00** |

Adding operating-cash interest does not overcome the deeply negative residual, so O5 remains zero.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | `L` used `$3,366m / $4,597m` gross assets even though the model’s operating balance sheet reports `$2,001m` invested capital. Policy requires the latter denominator. Correct `L` is 168.2158921%. | Confirmed | Yes | O1 **+$6.02**; O2 **+$2.61**; O3 **+$1.23**; O4 **−$0.15**; O5 $0.00; weighted **+$2.51**, exact to displayed cents |
| R2 | Assumption | The model retained `$350m` operating cash but omitted all interest income. BBWI identifies recurring interest income and an interest-bearing portfolio; 1-month Treasury was 4.04%. Recommendation: include `$14.14m` annual pretax operating-cash income as a level flow. | Confirmed | Yes | O1 +$0.55; O2 +$0.55; O3 +$0.55; O4 +$0.58; O5 $0.00; weighted **+$0.54**, estimates |
| R3 | Outside discrepancy | `$110.671m` excess cash is a known-outflow proxy, not a valuation-date balance; Q3 operations and seasonal investment are unavailable. Recommendation: replace when the Q3 balance sheet becomes available. | Unresolved | No | Conditional zero-excess bound: O1–O4 −$0.55 each; O5 $0.00; weighted −$0.53. Not included elsewhere |
| R4 | Outside discrepancy | Easton’s `$115m` is carrying value without sale agreement or current appraisal. Recommendation: replace with net proceeds or appraised after-tax value when available. | Unresolved | No | Conditional zero-recovery bound: O1–O4 −$0.57 each; O5 $0.00; weighted −$0.55. Not included elsewhere |
| R5 | Assumption | P1’s seasonal percentages were a pro-rata presentation of an annual result, not a construction from separately forecast quarters. No FY2027 quarterly primary evidence establishes a replacement total. | Partly confirmed | No | Cannot compute without future-quarter revenue, margin, capex and D&A inputs; potentially affects O1–O5 and weighted value |
| R6 | Assumption | Historical 17.038% return used gross assets while terminal RONIC used changes in net invested capital. Recommendation: do not treat them as directly comparable. | Confirmed | No | O1–O5 and weighted value: **$0.00**; narrative comparison only |
| R7 | Assumption | Challenge that proprietary data is not a moat. Existing first-party history is proprietary and the research classified its economic benefit as outcome-dependent, as the rules permit. | Rejected | No | O1 and weighted value: **$0.00** |
| R8 | Assumption | Challenge that outcomes overlap or omit futures. The ordered assignment and O3 residual prevent overlap and cover acquisitions, shocks and all solvent/non-solvent paths. | Rejected | No | All outcomes and weighted value: **$0.00** |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Brand Renewal | $38.30 | **$44.87** |
| O2 Channel Migration | 27.78 | **30.94** |
| O3 Managed Plateau | 20.52 | **22.30** |
| O4 Brand Impairment | 2.88 | **3.31** |
| O5 Financial Restructuring | 0.00 | **0.00** |
| **Probability-weighted scenario value** | **$23.19** | **$26.24** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 27% → 27% | $38.30 → $44.32 |
| R1 | O2 | 18% → 18% | $27.78 → $30.39 |
| R1 | O3 | 36% → 36% | $20.52 → $21.75 |
| R1 | O4 | 16% → 16% | $2.88 → $2.73 |
| R1 | O5 | 3% → 3% | $0.00 → $0.00 |
| R1 | Weighted | 100% → 100% | $23.19 → $25.70 |
| R2 | O1 | 27% → 27% | $44.32 → $44.87 |
| R2 | O2 | 18% → 18% | $30.39 → $30.94 |
| R2 | O3 | 36% → 36% | $21.75 → $22.30 |
| R2 | O4 | 16% → 16% | $2.73 → $3.31 |
| R2 | O5 | 3% → 3% | $0.00 → $0.00 |
| R2 | Weighted | 100% → 100% | $25.70 → $26.24 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand Renewal | 27% | **$44.87** |
| O2 | Channel Migration | 18% | **$30.94** |
| O3 | Managed Plateau | 36% | **$22.30** |
| O4 | Brand Impairment | 16% | **$3.31** |
| O5 | Financial Restructuring | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$26.24** |