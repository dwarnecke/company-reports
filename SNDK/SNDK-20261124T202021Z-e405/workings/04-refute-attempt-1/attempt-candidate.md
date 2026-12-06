# SNDK — Refute stage

## Conclusion

The independent rebuild reproduced the model’s original outcome values, discounting, owner cash flows, terminal formulas, and balance-sheet checks. Three findings require correction:

1. A $70 million short-term time deposit was omitted from excess assets.
2. W3’s 15% terminal return relied on an HBF moat that research had expressly found was not yet established.
3. The rate sensitivities failed to re-discount the locked Nanya investment at the changed discount rate.

Probabilities and outcome definitions remain unchanged. The probability-weighted value falls from **$147.27 to $145.11 per share**, a net correction of **$(2.17)**.

All external sources were retrieved November 24, 2026. The independent calculation is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/04-refute-recompute.ps1).

## Findings

### R1 — $70 million excess investment omitted

Sandisk’s cash-flow statement reports a $70 million purchase of short-term investments during Q1 FY2027. Note 6 identifies these instruments as time deposits with original maturities longer than 90 days and presents them in Other current assets. ([Sandisk, FY2027 Q1 Form 10-Q, cash-flow statement p. 8 and Note 6 p. 17](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm))

The model included the $70 million within operating current assets but:

- forecast no income from it;
- did not include it in working capital separately;
- did not add it to excess assets; and
- used a balancing owner-capital account, so the opening asset did not otherwise enter value.

It is therefore omitted value, not required operating cash. Adding it increases each going-concern value by:

`$70m / 1,208m shares = $0.057947 per share`.

It also increases W5 realizable assets from $11,681.5 million to $11,751.5 million. After the 5% administration charge, W5 unfloored equity improves from $(3,094.6) million to $(3,028.1) million, or $(2.51) per share, but the common-equity floor remains zero.

Weighted effect: `95% × $0.057947 = +$0.05505`, rounded to **+$0.06 per share**.

### R2 — W3 has no evidenced terminal moat

The research stage explicitly concluded that HBF’s production yield, qualification, adoption and economics were unproved and therefore did not count HBF as a present moat. The weigh stage nevertheless described a “proposed outcome-dependent” moat, and the model used that proposal to assign W3 `R = 15%`.

The primary evidence does not pass the moat test:

- The August 2026 announcement concerned the first HBF technical specification, released six months after the consortium began.
- Sandisk described the HBF ecosystem as “early-stage.”
- The specification is openly available.
- SK hynix is a co-contributor and prospective competitor.
- No qualified production product, committed volume, customer contract, recognized revenue, switching cost or exclusive implementation barrier was disclosed. ([Sandisk, “Sandisk and SK hynix Advance Global Standardization of High Bandwidth Flash,” paragraphs describing the specification and early-stage ecosystem](https://investor.sandisk.com/news-releases/news-release-details/sandisk-and-sk-hynix-advance-global-standardization-high); [Open Compute Project, HBF Base Die Specification V0.7.0, contributor record](https://www.opencompute.org/contribution-family/storage/))

The error is in the weigh/model moat treatment, not in research. HBF remains a legitimate separate outcome because creating a new near-compute memory category is a distinct cause, but commercial success is not itself proof that rivals cannot take the economics. The moat test only gates `R`, so W3’s revenue path, margin, reinvestment schedule and 10% probability remain unchanged.

Correction:

- W3 `R`: `15.00% → 9.33%`
- Period-11 reinvestment/NOPAT: `20.00% → 32.1543%`
- Period-11 reinvestment: `$6,817.9m → $10,961.3m`
- Period-11 owner cash flow: `$27,271.6m → $23,128.3m`
- Terminal value: `$430,831.3m → $365,375.4m`
- PV of terminal value: `$176,568.7m → $149,742.8m`
- W3 value after R1: `$275.06 → $252.85`

Weighted effect: `10% × $(22.2069) = $(2.2207)`, rounded to **$(2.22) per share**.

### R3 — Nanya was not re-discounted in rate sensitivities

The model calculated Nanya’s locked-share present value once using the base 9.33% rate and reused that amount in the `r ± 100 bp` valuations. The model-stage instruction requires the outcome to be valued again at the changed `r`; because Nanya was explicitly discounted due to its lock-up, its discount must also change.

The corrected after-tax Nanya values are:

| Rate | Nanya present value |
|---:|---:|
| 8.33% | $1,582.6464m |
| 9.33% | $1,539.6148m |
| 10.33% | $1,498.1292m |

Relative to the base asset value, this adds $0.035622 per share to the `r−100 bp` sensitivity and subtracts $0.034342 from the `r+100 bp` sensitivity. Base values do not change, so the weighted base-value effect is **$0.00**.

### Outcome structure and probabilities — no correction

The outcome set survives challenge:

- W1 and W2 are not merely different numerical severities. W1 requires repeated NBM renewal and a post-2034 continuation of customer captivity and manufacturing access; W2 assumes those protections cease to preserve excess returns.
- W3 has a separate product/category cause even after removing its terminal moat.
- W4 requires company-specific qualification, cost, customer or Kioxia failure rather than ordinary industry cyclicality.
- W5 has a different default/restructuring cause and recovery valuation.
- Recession, AI-capex weakness, oversupply, earthquakes and trade restrictions remain conditions within the outcomes rather than separate outcomes.

Each probability rationale contains evidence both for and against. No probability rests only on valuation or analyst targets, and the probabilities sum exactly to one. No probability correction is supported.

### W1 moat challenge — rejected

W1’s moat treatment is conditional but not internally contradictory. Present NBM contracts, collateral, qualification requirements, co-owned process technology and Flash Ventures access are observable barriers today. Current contracts and the joint ventures are time-boxed, but W1 is specifically the outcome in which customers renew and the manufacturing relationship extends; W2 and W4 cover failure.

That does not prove W1 will occur, but its 25% probability already expresses that uncertainty. The evidence does not prove the conditional outcome wrong, so W1 retains `R = 15%`.

### Period-10 margins — no evidenced correction

The comparables are imperfect, especially TSMC, but the selected margins are not contradicted by the primary evidence:

- W1’s 35% and W3’s 40% are below TSMC’s 45.7%–50.8% 2024–2025 operating margins and within the broad range demonstrated by current scaled semiconductor producers. ([TSMC, 2025 Annual Report, Financial Performance](https://investor.tsmc.com/static/annualReports/2025/english/index.html))
- W2’s 20% is below Micron’s FY2025 26.1% operating margin.
- W4’s 8% is near Sandisk FY2025’s approximately 7% operating margin after reversing the $1.830 billion goodwill impairment and related unusual operating items. ([Sandisk, FY2026 Form 10-K, MD&A and Note 5](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); [Micron, FY2026 Form 10-K, financial statements pp. 67–68](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm))

These comparisons do not establish that the margins will occur, but scenario assumptions are changed only when evidence shows they are wrong. The moat test gates `R`, not margin. No margin correction is applied.

### New information check

No post-valuation-date filing or release exists because the review and valuation dates are both November 24, 2026. The latest financial filing remains the October 30 Q1 Form 10-Q. The November filings concerned the annual-meeting vote and implementation of the already-modeled stock split; the November 16 release only announced conference participation. ([SEC, Sandisk EDGAR filings](https://www.sec.gov/edgar/browse/?CIK=2023554); [Sandisk, November 19, 2026 Form 8-K filing index](https://www.sec.gov/Archives/edgar/data/2023554/000162828026075127/0001628280-26-075127-index.htm); [Sandisk investor news releases](https://investor.sandisk.com/news-events/news-releases))

## Corrections and independent recomputation

### Trailing baseline and owner cash flow

The reported 53-week baseline recomputes as FY2026 plus Q1 FY2027 less Q1 FY2026:

| Line | Independent result |
|---|---:|
| Revenue | $28,971.0m |
| Operating income | $20,993.0m |
| Net income | $19,422.0m |
| D&A | $156.0m |
| Capex | $181.0m |
| Working-capital investment | $1,385.0m |
| Flash Ventures net equipment-loan investment | $433.0m |
| Net borrowing | $(1,400.0)m |

Reported-net-income owner cash flow is:

`$19,422 + $156 − $181 − $1,385 − $433 − $1,400 = $16,179.0m`.

Using normalized net income based on operating income and the 13% trailing tax rate:

`normalized NI = $20,993 × (1−13%) = $18,263.9m`

`normalized owner cash flow = $18,263.9 + $156 − $181 − $1,385 − $433 − $1,400 = $15,020.9m`.

The $1.4 billion net borrowing outflow is derived from $1.9 billion FY2026 debt repayment less the $0.5 billion repayment already included in the prior-year comparison quarter. It is a historical owner-cash-flow item, not a forecast funding assumption. ([Sandisk, FY2026 Form 10-K, cash-flow statement pp. 60–61](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); [Sandisk, FY2027 Q1 Form 10-Q, cash-flow statement p. 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm))

### Discount rate and probability checks

The cited Treasury table reports 4.92% for the nominal 10-year par yield on November 23, 2026, and Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP. Therefore:

`r = 0.0492 + 0.0441 = 0.0933`, with no rounding. ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/23/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm))

Probabilities recompute as:

`0.25 + 0.45 + 0.10 + 0.15 + 0.05 = 1.00`.

### Period 1 against guidance

Q2 FY2027 guidance midpoint is $12.4 billion, or $49.6 billion annualized. Period 1 is a forward year crossing five fiscal quarters, so annualized guidance is an anchor rather than an exact forecast.

| Outcome | Period-1 revenue | Difference from $49.6bn annualized guide |
|---|---:|---:|
| W1 | $52.0bn | +4.84% |
| W2 | $50.0bn | +0.81% |
| W3 | $50.0bn | +0.81% |
| W4 | $40.0bn | −19.35% |

W1’s modest premium and W2/W3’s near-guidance starts are consistent with their causes. W4 requires deterioration after the guided quarter; it does not contradict guidance already expected during the opening fraction of period 1. ([Sandisk, Q1 FY2027 earnings release, Business Outlook pp. 2–3](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm))

### Terminal and balance-sheet checks

| ID | PV periods 1–10 | P11 NOPAT | R | P11 reinvestment | Reinvestment/NOPAT | P11 owner cash flow | Terminal value | PV terminal | Corrected excess assets | Corrected per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 182,342.2 | 27,802.2 | 15.00% | 5,560.4 | 20.0000% | 22,241.7 | 351,370.4 | 144,003.0 | 4,265.6 | $273.68 |
| W2 | 80,702.7 | 9,760.6 | 9.33% | 3,138.5 | 32.1543% | 6,622.2 | 104,615.7 | 42,874.9 | 4,265.6 | $105.83 |
| W3 | 151,438.1 | 34,089.5 | 9.33% | 10,961.3 | 32.1543% | 23,128.3 | 365,375.4 | 149,742.8 | 4,265.6 | $252.85 |
| W4 | 17,411.3 | 1,988.6 | 9.33% | 639.4 | 32.1543% | 1,349.2 | 21,313.9 | 8,735.1 | 4,265.6 | $25.18 |

Every terminal reinvestment independently equals `(g/R) × P11 NOPAT`. For example, corrected W3 is:

`(3.00% / 9.33%) × $34,089.5279m = $10,961.2630m`.

Each discount factor was rebuilt by repeated division. Every annual operating balance sheet has a maximum balance error of zero. Segment revenues reconcile to total revenue in all 40 forecast periods. The recomputation also reproduces every original model value to the displayed cent before corrections.

Period-10 growth is approximately 3.3% in W1, 3.0% in W2, 3.7% in W3 and 3.0% in W4, each within two percentage points of terminal `g = 3%`.

### Fade checks

Holding period-3 operating margin, capex/revenue, D&A/revenue and NWC/revenue through period 10 produces the independently recomputed values in the final sensitivity table. Other reinvestment remains on its original path, consistent with the model-stage instruction naming only those four ratios.

The large W1 and W2 increases are mechanically consistent with holding exceptionally high period-3 margins. W4 falls because period 3 has only a 0.5% operating margin, below its base-case recovery to 8%. These are informative stress tests, not alternative base outcomes.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model omitted the $70m Q1 time deposit from excess assets even though the 10-Q identifies it as a short-term investment and forecast income excludes it. ([Sandisk Q1 Form 10-Q, pp. 8 and 17](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)) | Confirmed; applied | +$0.06 |
| R2 | Assumption | W3’s `R=15%` relied on an HBF moat contradicted by research and unsupported by an openly available, rival-coauthored, explicitly early-stage specification with no qualified product or committed revenue. ([Sandisk HBF release](https://investor.sandisk.com/news-releases/news-release-details/sandisk-and-sk-hynix-advance-global-standardization-high)) | Confirmed; applied | $(2.22) |
| R3 | Calculation error | The `r±100 bp` runs reused Nanya’s 9.33%-discounted value rather than re-discounting the locked asset at the sensitivity rate. ([03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/03-model-dcf.ps1:45)) | Confirmed; applied | $0.00 |
| R4 | Assumption | W1/W2/W3/W4 were challenged as numerical tails, but their causes differ by contract-moat survival, new HBF category creation, and company-specific failure; W5 has a distinct recovery basis. | Rejected | $0.00 |
| R5 | Assumption | W1’s terminal moat was challenged because contracts and Flash Ventures are time-boxed, but W1 expressly conditions value on renewal and extension while W2/W4 capture failure. | Rejected | $0.00 |
| R6 | Assumption | The period-10 margins were challenged as unsupported; the comparables are imperfect but primary evidence does not establish that the conditional margins are wrong. | Rejected | $0.00 |
| R7 | Assumption | Period-1 revenue was challenged against guidance, but W1 is only 4.84% above the annualized midpoint, W2/W3 are within 0.81%, and W4’s later decline is part of its distinct cause. | Rejected | $0.00 |
| R8 | Calculation error | The schedules, owner-cash-flow formula, probability sum, terminal formula, discount timing and balance-sheet totals were independently recalculated and no further arithmetic error was reproduced. ([04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/04-refute-recompute.ps1)) | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 | $273.63 | $273.68 |
| W2 | $105.77 | $105.83 |
| W3 | $275.00 | $252.85 |
| W4 | $25.12 | $25.18 |
| W5 | $0.00 | $0.00 |
| **Probability-weighted** | **$147.27** | **$145.11** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $316.11 | $242.43 | $273.68 | $436.99 |
| W2 | $116.01 | $97.63 | $105.83 | $177.07 |
| W3 | $287.00 | $225.61 | $252.85 | $322.15 |
| W4 | $27.18 | $23.57 | $25.18 | $12.76 |
| W5 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Contracted Platform | 0.25 | $273.68 |
| W2 | Cycle Normalizes | 0.45 | $105.83 |
| W3 | HBF Platform | 0.10 | $252.85 |
| W4 | Moat Erosion | 0.15 | $25.18 |
| W5 | Financial Distress | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$145.11** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | W1 | 0.25 → 0.25 | $273.63 → $273.68 |
| R1 | W2 | 0.45 → 0.45 | $105.77 → $105.83 |
| R1 | W3 | 0.10 → 0.10 | $275.00 → $275.06 |
| R1 | W4 | 0.15 → 0.15 | $25.12 → $25.18 |
| R1 | W5 | 0.05 → 0.05 | $0.00 → $0.00; unfloored $(2.56) → $(2.51) |
| R2 | W3 | 0.10 → 0.10 | $275.06 → $252.85 |
| R3 | W1 | 0.25 → 0.25 | Base unchanged; `r−/r+` $316.08/$242.47 → $316.11/$242.43 |
| R3 | W2 | 0.45 → 0.45 | Base unchanged; `r−/r+` $115.97/$97.67 → $116.01/$97.63 |
| R3 | W3 | 0.10 → 0.10 | Base unchanged; `r−/r+` $286.97/$225.64 → $287.00/$225.61 |
| R3 | W4 | 0.15 → 0.15 | Base unchanged; `r−/r+` $27.15/$23.60 → $27.18/$23.57 |