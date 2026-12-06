# The Boeing Company — Refute stage

**Valuation date:** November 14, 2026.  
**Security:** The Boeing Company common stock, $5 par value, NYSE: BA.  
**Result:** Two reproduced calculation errors reduce the probability-weighted value from **$74.77 to $74.65 per share**. Outcomes and probabilities remain unchanged.

`S` = sourced fact; `D` = derived amount; `J` = judgment.

## Findings

### R1 — Preferred conversion was counted twice

The model’s 830.549940 million diluted shares include the 36.9 million potential shares associated with the mandatory convertible preferred and exchangeable notes. It nevertheless deducted $318 million of remaining preferred dividends in period 1.

Boeing’s filing applies the if-converted method to the preferred, under which preferred dividends are added back when the conversion shares enter diluted EPS. The preferred converts mandatorily on October 15, 2027, before period 1 ends. [SEC, Boeing 2026 Q3 Form 10-Q, Note 4 “Loss Per Share,” excluded-securities paragraph; Note 16 “Shareholders’ Equity,” mandatory convertible preferred section](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

Because the model holds the conversion shares in the denominator from the valuation date, the dividend cannot also reduce the numerator:

`$318m / 1.0956 / 830.549940m = $0.349470 per share`

The correction adds **$0.35** to O1–O4. O5’s unfloored value also rises, but its reported value remains zero. Weighted effect: **+$0.335491 per share**, exact before rounding.

### R2 — Terminal reinvestment did not support the stated perpetual growth

Every operating outcome grew terminal revenue and owner cash perpetually at `g`, but the terminal operating balance sheet did not grow at `g`. For a stable terminal year:

`terminal net investment = g × period-10 invested capital`

The original model instead carried terminal capex and other ratios forward independently. Consequently, its `g / reinvestment rate` return differed from its balance-sheet return on invested capital. This is a reproduced terminal formula error, not an alternative assumption.

| Outcome | Modeled terminal net investment | `g × IC10` required | Overstatement |
|---|---:|---:|---:|
| O1 | $2,081.358m | $1,805.768m | $275.590m |
| O2 | 2,223.402 | 1,773.809 | 449.593 |
| O3 | 2,704.897 | 1,469.612 | 1,235.286 |
| O4 | 2,486.353 | 1,121.000 | 1,365.353 |

I corrected capex as the balancing reinvestment item while retaining terminal D&A, working-capital and other-reinvestment assumptions. Because the policy financing share is `L = 109.8276%`, the lower correct reinvestment also reduces net borrowing by more than it reduces investment. The resulting owner cash and values therefore decline.

Effects after R1:

- O1: **−$0.199489**
- O2: **−$0.313496**
- O3: **−$0.775899**
- O4: **−$0.804395**
- O5: **$0**
- Weighted: **−$0.456054**

### R3 — Customer advances are funding, not a separate moat

The Research stage classified Boeing’s $67.502 billion of customer advances as a structural funding advantage while acknowledging that it is not an advantage over Airbus, Boeing’s principal scaled competitor. Contracted deposits are valuable operating funding, but backlog and certified delivery positions are results of the certification, switching-cost and efficient-scale mechanisms already classified elsewhere. The funding itself does not stop Airbus or other qualified incumbents from obtaining comparable support.

I reclassify customer-advance funding as:

- **Not a moat:** support qualified rivals can obtain and a result of contracted backlog.
- **Where it enters:** operating working capital, liquidity and outcome risk.

The numerical effect is **$0 estimate**. The model’s O1 and O2 excess returns do not depend exclusively on this label: period-10 BCA plus BGS operating income represents 86.5% of O1 consolidated EBIT and 100.7% of O2 EBIT, the latter exceeding 100% because BDS and corporate costs are net negative. The remaining BCA certification, fleet-switching, efficient-scale and BGS ecosystem moats apply directly to those segments.

### R4 — Stress-period lender support remains unresolved

The current filing establishes $10 billion of revolving facilities, covenant compliance and investment-grade ratings. It does not establish that lenders would fund `109.8276%` of incremental operating investment after the new FAA/customer interruption assumed in O4. [SEC Q3 10-Q, Notes 13 and 16 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

The policy requires retaining `L` absent evidence for a different financing share, so I did not change it. A no-new-borrowing lower bound reduces corrected O4 from $13.51 to $0, an **O4 effect of −$13.51 and weighted effect of −$1.49**. This is a bound, not an applied valuation.

### R5 — The $10 billion operating-cash minimum cannot be verified

The $10 billion minimum is explicitly a judgment rather than a company designation. Historical cash and short-term investments ranged from approximately $16.0 billion to $29.4 billion over 2021–2025, while September 2026 liquidity was $20.714 billion. Neither the filing nor historical balances identify the amount that is truly excess.

No correction is applied because the evidence does not determine the direction. Each $1 billion change in excess assets changes O1–O4 by **$1.2040 per share** and the probability-weighted value by approximately **$1.1559**, assuming O5 remains floored at zero.

### R6 — Tax timing remains unsupported, but no replacement can be derived

The model uses zero early tax rates and cites management’s expectation of limited cash taxes until the early 2030s. That is not the same as a forecast of GAAP tax expense in a bridge beginning with net income. Boeing also maintains a substantial deferred-tax valuation allowance, making future GAAP provisions and valuation-allowance releases path-dependent. [SEC Q3 10-Q, Income Taxes note](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm); [Boeing Q3 2026 call transcript, tax discussion in analyst Q&A](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf).

The model disclosed this limitation. I leave the assumption unchanged because Boeing does not provide a taxable-income, NOL-utilization and valuation-allowance release schedule from which a replacement can be derived. The signed effect cannot be computed from disclosed evidence.

## Corrections and independent recomputation

### Source and calculation record

Primary sources were initially retrieved November 14, 2026 between 22:17 and 22:58 CST and rechecked during this review through 23:15 CST:

- [SEC, Boeing 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm): cover; financial statements; Notes 4–5, 7–8, 13 and 16; Liquidity and Capital Resources.
- [SEC, Boeing 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/12927/000162828026004357/ba-20251231.htm): consolidated statements, cash flows, debt, EPS, tax and segment notes.
- [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 13, 2026 row, 10-year column.
- [Damodaran Online, implied U.S. equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm): November 1, 2026 trailing-12-month adjusted-payout ERP.
- [Boeing-hosted FactSet Q3 2026 transcript](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf): prepared remarks pp. 5–8 and production, capex and tax Q&A pp. 8–20.
- [SEC Boeing filing index](https://www.sec.gov/edgar/browse/?CIK=12927&owner=exclude): filing-date list. No later-dated primary disclosure was available between the November 14 valuation date and this same-date review.

All calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261115T041736Z-7c06/workings/04-refute-recompute.ps1).

### Baseline recheck

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $89,463m S | $70,965m S | $65,515m S | **$94,913m D** |
| Net income attributable to common | 1,890 S | (823) S | (6,244) S | **7,311 D** |
| D&A | 1,953 S | 1,753 S | 1,417 S | **2,289 D** |
| Capex | 2,942 S | 3,040 S | 1,986 S | **3,996 D** |
| Working-capital investment | 776 D | 42 D | 2,356 D | **(1,538) D** |
| SBC, retained as expense | 426 S | 361 S | 343 S | **444 D** |

The raw owner-cash bridge also reproduces:

`$7,311 NI + $2,289 D&A − $3,996 capex − $(1,538) WC investment − $1,624 other reinvestment − $11,242 net borrowing = $(5,724)m`

This is reported TTM cash flow, not normalized earning power. No baseline correction is required.

### Constants and arithmetic

- `r = 0.0515 Treasury + 0.0441 ERP = 0.0956` exactly.
- Invested capital: `$45,920 debt + $6,562 equity − $10,671 excess assets = $41,811m`.
- `L = $45,920 / $41,811 = 1.0982755734136949606562866231`.
- Diluted shares: 830.549940 million.
- Probability sum: exactly `1.00`.
- Decimal test: `100 / 1.10 / 1.10 = 82.64462809917355371900826446`.
- Maximum operating-balance-sheet identity error: zero.
- Maximum owner-cash bridge difference: less than `$3×10^-25m`, rounding noise.
- Period-end discounting and the 45-day balance-sheet stub reproduce the original values before corrections.

### Outcome and probability challenge

The outcome priority rules keep the tails non-overlapping:

1. A coercive financing or restructuring is O5.
2. Absent O5, a new production-control failure with material regulatory or customer action is O4.
3. Absent O4–O5, chronic production and supplier constraints are O3.
4. If commercial production stabilizes, persistent defense impairment is O2.
5. Commercial and defense improvement together are O1.

Demand, macroeconomic and international shocks remain conditions inside these outcomes rather than separate overlapping outcomes. The filings and management evidence do not establish an omitted mechanism sufficiently distinct to require another outcome.

The probability rationale remains tied to observable certifications, production rates, working-capital conversion, BDS charges, liquidity and financing conditions. Subjective probabilities sum to one and do not contradict the evidence. No probability changes are supported.

### Period-1 test

Latest-quarter annualized benchmarks are revenue of $96.752 billion, ex-HRL EBIT margin of 0.42%, D&A of $2.336 billion and capex of $4.128 billion. Boeing gave no consolidated revenue, margin or D&A guide; its period-relevant capex target was approximately $5 billion. [Boeing Q3 release, Tables 1–6](https://investors.boeing.com/investors/news/press-release-details/2026/Boeing-Reports-Third-Quarter-Results/default.aspx); [Q3 transcript, pp. 15 and 18–19](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf).

| Outcome | P1 revenue | Versus run rate | P1 EBIT margin | P1 D&A | Versus run rate | P1 capex | Versus run rate / $5bn target |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $101,895.5m | +5.3% | 2.51% | $2,394.5m | +2.5% | $5,000m | +21.1% / 0% |
| O2 | 101,215.5 | +4.6% | 1.90% | 2,378.6 | +1.8% | 5,000 | +21.1% / 0% |
| O3 | 96,162.6 | −0.6% | 1.43% | 2,307.9 | −1.2% | 5,000 | +21.1% / 0% |
| O4 | 95,643.3 | −1.1% | 1.29% | 2,295.4 | −1.7% | 4,500 | +9.0% / −10.0% |
| O5 | 92,439.7 | −4.5% | −0.07% | 2,311.0 | −1.1% | 3,500 | −15.2% / −30.0% |

The margin deviations are conditions of the outcomes: O1/O2 assume production improvement, O3/O4 retain weak BCA economics and O5 deteriorates. O1–O3 capex is above the run rate because it uses management’s target. O5’s lower capex is part of liquidity preservation. Tax remains zero versus a latest-quarter annualized $28 million benefit; R6 records the unresolved tax limitation.

### Corrected terminals and valuation components

| Outcome | Corrected terminal capex | Corrected terminal borrowing | Terminal RONC on NOPAT | Balance-sheet return |
|---|---:|---:|---:|---:|
| O1 | $4,668.410m | $1,983.231m | 18.805% | 18.805% |
| O2 | 4,482.407 | 1,948.131 | 14.168% | 14.168% |
| O3 | 3,762.714 | 1,614.039 | 8.211% | 8.211% |
| O4 | 3,405.147 | 1,231.167 | 6.723% | 6.723% |

After correction, `g / reinvestment rate` equals terminal NOPAT divided by invested capital, as a stable terminal balance sheet requires.

| Outcome | Explicit-period PV | Terminal value at T10 | Terminal PV | Excess assets | Unfloored equity |
|---|---:|---:|---:|---:|---:|
| O1 | $38,815.048m | $137,043.241m | $54,996.795m | $10,671m | $104,482.843m |
| O2 | 26,558.626 | 95,663.061 | 38,390.524 | 10,671 | 75,620.150 |
| O3 | 8,336.410 | 32,806.910 | 13,165.734 | 10,671 | 32,173.145 |
| O4 | (4,993.860) | 13,820.886 | 5,546.457 | 10,671 | 11,223.597 |
| O5 | (19,880.014) | 0 | 0 | 10,671 | **(9,209.014)** |

O5’s common equity remains floored at zero.

### Fade test

The original pre-fade sensitivities were independently reproduced:

| Outcome | Original modeled value | Period-5-ratios-held value | Finding |
|---|---:|---:|---|
| O1 | $125.65 | $127.54 | No adverse dependence on the fade |
| O2 | 91.01 | 89.54 | Modest |
| O3 | 39.16 | 31.32 | Material dependence on later operating repair |
| O4 | 13.97 | 2.73 | Very material dependence on later repair |
| O5 | 0 | N/A | No terminal value |

These sensitivities were disclosed in the Model stage and are not calculation errors.

### Competitive-advantage retest

The remaining classifications hold:

- **BCA regulatory standing:** issued type and production certificates; ends with revocation, rule change, safety failure or displacement.
- **BCA switching costs:** installed fleet, training, maintenance, spares and scheduling systems; ends with fleet replacement or sustained delivery failure.
- **BCA efficient scale:** certification, factories, supplier qualification and support infrastructure; eroded by scaled rival certification, state-backed entry or technology change.
- **BGS ecosystem control:** installed fleet, proprietary documentation and certified parts; eroded by fleet retirement, mandated data access or independent-MRO substitution.
- **BDS switching costs:** qualification, classified integration and program infrastructure; ends at retirement, recompete or acquisition of data rights.

O1 and O2 terminal returns above `r` are carried by BCA and BGS, where those barriers operate. O3 and O4 terminal returns are below `r`. No time-boxed defense award is used to support a perpetual excess return.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Conversion shares were included while $318m of preferred dividends was also deducted. SEC Q3 10-Q Notes 4 and 16 require if-converted numerator consistency. Remove the dividend deduction. | **Confirmed** | **Yes** | O1 **+$0.349470**; O2 **+$0.349470**; O3 **+$0.349470**; O4 **+$0.349470**; O5 **$0 reported** because floor binds; weighted **+$0.335491**, exact |
| **R2** | Calculation error | Terminal revenue grew at `g`, but net investment did not equal `g × IC10`, causing the two required RONC measures to disagree. Balance terminal capex to stable invested-capital growth. | **Confirmed** | **Yes** | O1 **−$0.199489**; O2 **−$0.313496**; O3 **−$0.775899**; O4 **−$0.804395**; O5 $0; weighted **−$0.456054**, exact |
| **R3** | Assumption | Customer advances reduce funding needs but are not a barrier versus Boeing’s principal qualified rival. Reclassify from structural funding moat to operating funding/result of contracted backlog. | **Confirmed** | **Yes** | O1–O5 **$0 estimate**; weighted **$0 estimate** because no numerical assumption depended exclusively on this label |
| **R4** | Assumption | Current revolvers and ratings do not establish lender support after the O4 quality event. Policy nevertheless requires `L` absent contrary evidence. Retain `L`; disclose no-borrowing bound. | **Unresolved** | No | O4 **−$13.51 bound**; weighted **−$1.49 bound**; other outcomes not affected by this O4-specific finding |
| **R5** | Assumption | The $10bn minimum operating-cash balance is a disclosed judgment with no company-designated minimum. | **Unresolved** | No | Direction cannot be established; each $1bn changes O1–O4 by **±$1.2040** and weighted value by approximately **±$1.1559** |
| **R6** | Assumption | Cash-tax guidance does not determine GAAP tax expense or valuation-allowance releases in a net-income bridge. No sufficient tax schedule is disclosed. | **Unresolved** | No | Cannot be computed: taxable-income, NOL-use and valuation-allowance release timing are missing |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated recovery | $125.65 | **$125.80** |
| O2 Defense drag | 91.01 | **91.05** |
| O3 Bottleneck plateau | 39.16 | **38.74** |
| O4 Quality relapse | 13.97 | **13.51** |
| O5 Capital reset | 0.00 | **0.00** |
| **Probability-weighted** | **$74.77** | **$74.65** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 33% → 33% | $125.65 → **$126.00** |
| R1 | O2 | 22% → 22% | 91.01 → **91.36** |
| R1 | O3 | 30% → 30% | 39.16 → **39.51** |
| R1 | O4 | 11% → 11% | 13.97 → **14.32** |
| R1 | O5 | 4% → 4% | 0.00 → **0.00** |
| R2 | O1 | 33% → 33% | $126.00 → **$125.80** |
| R2 | O2 | 22% → 22% | 91.36 → **91.05** |
| R2 | O3 | 30% → 30% | 39.51 → **38.74** |
| R2 | O4 | 11% → 11% | 14.32 → **13.51** |
| R3 | O1–O5 | Unchanged | **No numerical change; moat classification corrected** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | Integrated recovery | **33%** | **$125.80** |
| **O2** | Defense drag | **22%** | **$91.05** |
| **O3** | Bottleneck plateau | **30%** | **$38.74** |
| **O4** | Quality relapse | **11%** | **$13.51** |
| **O5** | Capital reset | **4%** | **$0.00** |
|  | **Probability-weighted value** | **100%** | **$74.65** |