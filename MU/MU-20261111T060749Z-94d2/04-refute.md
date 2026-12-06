# Micron Technology, Inc. (NASDAQ: MU) — Refute stage

## Conclusion

The corrected probability-weighted scenario value is **$814.57 per share**, versus **$793.45** modeled, an increase of **$21.13**. The correction is mostly upward because customer deposits were counted twice and terminal margins did not match the P10 segment schedules. A smaller downward correction raises near-term operating expenses to current guidance.

Outcome probabilities remain **18% / 30% / 38% / 12% / 2%**. The rate, diluted share count, probability sum, discounting, owner-cash identities, and balance-sheet identities all recompute correctly.

Five valuation corrections were applied:

1. Restore $12.895 billion of customer-deposit cash to excess assets because the corresponding liability and repayment were already modeled in operating cash flows.
2. Raise P1 O1–O3 operating expense to the $9.240 billion annualized GAAP guidance floor.
3. Raise O3 P1 gross margin from 82.57% to the 85.95% guided floor.
4. Use each schedule’s actual P10 segment-weighted gross margin in terminal value.
5. Charge the disclosed effective rates on existing fixed-rate notes and leases until their maturity periods, refinancing at scenario rates thereafter.

The recomputation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261111T060749Z-94d2/workings/04-refute-recompute.ps1:1). It uses decimal arithmetic, independently rebuilds the schedules from the disclosed drivers, and exits without error.

## Findings

### Customer deposits were handled inconsistently

Micron received **$12.747 billion** of customer deposits in FY2026 and reported **$12.895 billion** of contract liabilities at year-end. The filing says the deposits secure future production capacity, are returned when purchase commitments are met, and do not constitute significant financing components for revenue-accounting purposes. Nearly all are scheduled for repayment during 2029–2031. These are sourced facts from [Micron’s 2026 Form 10-K, Item 7 “Liquidity and Capital Resources,” Consolidated Cash Flows, and Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The research bridge excluded the deposit inflow, yet the model subsequently treated the deposits as an operating liability and charged their runoff through other reinvestment. Under the prescribed owner-cash policy, the FY2026 increase is negative other reinvestment:

> $84,969 + $9,503 − $30,712 − $15,375 − (−$12,747) − $10,043 = **$51,089 million**

The prior bridge reported $38.342 billion. This historical correction does not mechanically alter the forecast.

The valuation did change: it deducted the $12.895 billion deposit liability from liquid assets and also included that liability in opening invested capital and forecast its repayment. Correct excess assets are therefore:

> $73,453 cash and investments − $10,000 minimum operating cash − $9,820 noncurrent tax liability = **$53,633 million**

The deposit remains in the operating balance sheet. This correction adds **$11.21 per share** to every outcome.

### Period-1 expenses and O3 margin contradicted current guidance

Micron’s FQ1 2027 GAAP guidance is $61.5 billion revenue, **85.95% gross margin**, and **$2.31 billion operating expense**. Management also expects FQ1 to be FY2027’s gross-margin floor, higher margins thereafter, and FY2027 operating expense to increase. These are sourced management statements in [Micron’s FY2026 results, Business Outlook table](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/) and [FQ4 prepared remarks, pp. 8–9](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).

The modeled P1 expenses of $7.927 billion, $7.763 billion, and $8.520 billion for O1–O3 were below the **$9.240 billion annualized GAAP guidance floor** despite those outcomes assuming strong demand. They are corrected to $9.240 billion.

O3’s 82.57% P1 gross margin was inconsistent with both the 85.95% guidance and O3’s own mechanism, in which the conventional downturn begins in P3–P4. It is corrected conservatively to 85.95%.

| Outcome | P1 revenue | Gross margin modeled → corrected | Opex modeled → corrected | Capex | D&A |
|---|---:|---:|---:|---:|---:|
| O1 | 264,226 | 86.57% → 86.57% | 7,927 → 9,240 | 55,487 | 13,211 |
| O2 | 258,753 | 85.57% → 85.57% | 7,763 → 9,240 | 56,926 | 12,938 |
| O3 | 243,431 | 82.57% → 85.95% | 8,520 → 9,240 | 58,424 | 14,606 |
| O4 | 221,938 | 70.57% → 70.57% | 11,097 → 11,097 | 57,704 | 15,536 |
| O5 | 198,509 | 55.57% → 55.57% | 13,896 → 13,896 | 59,553 | 15,881 |

Figures are derived USD millions. O1/O2 revenue remains above the annualized guidance midpoint because their mechanisms assume continued scarcity and contract pricing; O4/O5 remain below guidance because their adverse mechanisms begin within P1.

### Terminal gross margins did not come from P10

The segment schedules retained different segment margins through P10, but terminal value reverted to each scenario’s unweighted base margin. The corrected terminal calculation uses the actual consolidated margin produced by the P10 segment schedules:

| Outcome | Margin used before | P10 scheduled margin | Terminal PV modeled | Terminal PV corrected |
|---|---:|---:|---:|---:|
| O1 | 45.00% | 45.4221% | 1,110,309 | 1,128,524 |
| O2 | 36.00% | 36.4177% | 424,149 | 435,788 |
| O3 | 30.00% | 30.4054% | 183,165 | 189,014 |
| O4 | 19.50% | 19.9015% | 28,623 | 32,158 |

These are derived USD millions. O5 has no terminal value.

### Existing fixed-rate debt was incorrectly charged at scenario rates

The filing reports $2.792 billion carrying value of fixed-rate notes with effective rates between 2.77% and 6.14%, plus $2.387 billion of finance leases at 4.71%. Note maturities extend from 2032 through 2051. These are sourced facts from [Micron’s 2026 Form 10-K, Note 9, debt table and maturities table](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The prior model immediately charged scenario rates to all opening debt. The corrected schedules retain each fixed-rate layer through its disclosed maturity period, apply 4.71% to the declining lease balance, and apply scenario rates only to new or refinanced debt. The opening effective rate derived from carrying amounts is **4.2887%**. The correction adds between $0.22 and $0.43 per share across outcomes.

### Two factual descriptions required correction

- The latest quarter’s actual consolidated GAAP gross margin was **86.8%**. The model incorrectly said it was unavailable and used an 87.13% segment proxy. The actual figure appears in [Micron’s FY2026 GAAP results table](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/). This changes the comparison narrative, not a modeled input.
- RPO was approximately **$134 billion at September 3, 2026**, but management reported approximately **$150 billion by September 30**. The later fact is in [Micron’s FQ4 prepared remarks, pp. 5–6](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf). The Weigh stage already recognized the later amount; the Research stage’s current-fact wording was stale. No probability changes because the evidence strengthens an already-considered O2 rationale rather than contradicting it.

The latest subsequent filing before the valuation date was a November 5 Form 8-K concerning a director’s planned retirement; it does not alter an operating outcome or valuation assumption. See [SEC Form 8-K, Item 5.02 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/723125/000110465926123389/0001104659-26-123389-index.htm).

## Corrections and independent checks

### Trailing baseline

The TTM calculations were independently reproduced from the FY2025 filing and the nine-month comparative columns in [Micron’s Q3 2026 Form 10-Q, Statements of Operations and Cash Flows](https://www.sec.gov/Archives/edgar/data/723125/000072312526000015/mu-20260528.htm).

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 37,378 | 78,959 | 26,063 | **90,274** |
| Net income | 8,539 | 47,268 | 5,338 | **50,469** |
| D&A | 8,352 | 6,862 | 6,203 | **9,011** |
| Gross capex | 15,857 | 19,602 | 10,199 | **25,260** |
| Working-capital investment | 666 | 14,697 | 618 | **14,745** |
| Net borrowing | (189) | (9,380) | 826 | **(10,395)** |

All inputs are sourced facts; TTM amounts are derived as FY2025 plus current YTD less prior YTD. The TTM owner-cash bridge is:

> $50,469 + $9,011 − $25,260 − $14,745 − $10,395 = **$9,080 million**

This matches the prior result. No customer-deposit proceeds were reported through Q3, so the deposit correction affects FY2026 rather than this TTM.

### Rate, probability, and discounting

The hurdle rate remains correct:

> **9.3900% = 4.9800% + 4.4100%**

- 4.98% is the nominal 10-year Treasury par yield on November 10, 2026, from the [U.S. Treasury Daily Treasury Par Yield Curve Rates, 11/10/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- 4.41% is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP from [Damodaran, Equity Risk Premiums data update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Derived checks:

- Probability sum: **1.00 exactly**.
- P1 accumulation factor: **1.0939**.
- P10 accumulation factor: **2.4534444163**.
- P10 discount factor: **0.4075902406**.
- Diluted shares: **1,150 million**, unchanged.
- Debt share: **7.2882071489% = $5,179 million / $71,060 million**, unchanged.

### Corrected valuation decomposition

USD millions except per-share amounts:

| Outcome | Explicit-period PV | Terminal PV | Corrected per share | Weighted contribution |
|---|---:|---:|---:|---:|
| O1 | 965,102 | 1,128,524 | **$1,887.97** | $339.83 |
| O2 | 581,924 | 435,788 | **$952.39** | $285.72 |
| O3 | 246,837 | 189,014 | **$446.42** | $169.64 |
| O4 | 66,205 | 32,158 | **$152.96** | $18.35 |
| O5 | (18,547) | — | **$51.30** | $1.03 |
| **Total** |  |  |  | **$814.57** |

The common $53.633 billion excess assets and $23.903 billion valuation-date stub are included. O5 remains an event/recovery valuation with no post-event terminal value.

Every corrected owner-cash row satisfies:

> NI + D&A − capex − working-capital investment − other reinvestment + net borrowing = owner cash

The maximum reproduced bridge residual is **zero**. The maximum operating invested-capital identity residual is also **zero**.

### Fade and terminal-return checks

Holding P7 operating ratios into the terminal year produces:

| Outcome | Corrected base | P7-ratio terminal sensitivity |
|---|---:|---:|
| O1 | $1,887.97 | $2,079.04 |
| O2 | $952.39 | $1,072.53 |
| O3 | $446.42 | $546.39 |
| O4 | $152.96 | $166.99 |
| O5 | $51.30 | $51.30 |

O1’s corrected terminal NOPAT is $239.251 billion, terminal investment is $87.946 billion, the reinvestment rate is 36.76%, and implied return on new capital is **10.34%**, versus the 9.39% hurdle.

I did not reclassify Micron’s efficient-scale barrier. The current barrier—large sunk fabs, high fixed-cost utilization requirements, lengthy yield ramps, and spreading process-development costs over large bit volumes—is present and fits efficient scale. The 10-K nevertheless identifies subsidized entry, aggressive rival investment, oversupply, and rival cost convergence as erosion channels. Capping O1 terminal return at `r` would reduce O1 by an estimated $52.17 and weighted value by $9.39, but the evidence does not establish that the scale barrier has already failed, so that sensitivity is not applied.

### Outcome partition

The ordered rule remains mutually exclusive, and O1’s financial tests overlapping O2 do not create assignment overlap because O1 is tested first.

One coverage defect is corrected: the former O4 rule required a Micron-specific competitive mechanism. That left persistent industrywide oversupply without a relative share or qualification loss to the O3 residual, even if cash returns never recovered. Micron expressly identifies industry investment and DRAM/NAND oversupply as risks in [2026 Form 10-K, Item 1 “Competitive Conditions” and Item 1A](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The corrected O4 condition is:

> If O5 and O1 do not apply, assign O4 when a demonstrated persistent structural-erosion mechanism—rival cost convergence, lost qualification, adverse regulation, sustained customer migration, SCA non-renewal/default, or industrywide capacity/substitution that keeps Micron impaired despite retained share—causes average P7–P10 owner-cash margin of 5% or less.

Temporary oversupply followed by recovery remains O3. Probabilities and representative economics are unchanged because O4’s rationale already incorporated incumbent and Chinese capacity expansion.

Corrected cash tests are:

| Outcome | P7–P10 average owner-cash margin | Two consecutive negative P1–P6 years | Assigned result |
|---|---:|---:|---|
| O1 | 23.31% | No | Passes O1 cash test; platform conditions distinguish it |
| O2 | 14.31% | No | Passes O2 cash test |
| O3 | 14.12% | Yes | Fails O2; residual recovery path |
| O4 | 4.74% | Yes | Passes corrected O4 erosion test |
| O5 | n.m. | No | Assigned first by qualifying solvency event |

### Unresolved assumptions

These are not corrections because primary evidence does not supply replacement inputs:

- The **$23.903 billion valuation-date stub** assumes even accrual of earnings, capex, and working capital across the guided quarter. Micron says capex can vary by quarter, and there is no November 11 balance sheet. Removing the stub would reduce all outcomes and weighted value by $20.79 per share, but zero is not an evidence-supported bound.
- D&A is forecast as a revenue ratio rather than from asset vintages, placed-in-service dates, and useful lives. The filing does not disclose enough project-level information to rebuild that schedule.
- Accounts payable includes significant PP&E and tax balances. Modeling the combined balance as a revenue ratio is a weak simplification, but the filings do not provide a forecastable category-level roll-forward.
- The Weigh-stage P7–P10 owner-cash margins were 18%, 11%, 8%, and 4%, whereas the detailed corrected schedules produce 23.31%, 14.31%, 14.12%, and 4.74%. Neither set is a sourced fact. Forcing the Weigh-stage margins through the late forecast and terminal value would change O1/O2/O3/O4 by approximately −$209.44/−$75.41/−$63.84/+ $8.43 and weighted value by −$83.57. That sensitivity is not applied because choosing either judgment would violate the rule against changing assumptions without a sourced finding.

All online sources were retrieved **2026-11-11 at approximately 01:17 CST**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | FY2026 owner cash omitted the $12.747bn increase in the deposit operating liability. 10-K cash-flow statement and Note 16; correct bridge is $51.089bn, not $38.342bn | Confirmed | Yes | O1–O5 and weighted: **$0.00**; historical baseline only |
| R2 | Calculation error | $12.895bn customer deposits were deducted from excess assets while the same liability and repayment were included in the operating schedules | Confirmed | Yes | O1 **+$11.21**; O2 **+$11.21**; O3 **+$11.21**; O4 **+$11.21**; O5 **+$11.21**; weighted **+$11.21** |
| R3 | Outside discrepancy | Actual FQ4 GAAP gross margin was 86.8%; the report incorrectly said consolidated margin was unavailable and used an 87.13% proxy | Confirmed | Yes | O1–O5 and weighted: **$0.00**; comparison narrative only |
| R4 | Outside discrepancy | RPO was $134bn at September 3 but approximately $150bn by September 30; Research’s current-fact wording was stale | Confirmed | Yes | O1–O5 and weighted: **$0.00**; probability rationale already incorporated later evidence |
| R5 | Assumption | O1–O3 P1 opex was below the $9.240bn annualized GAAP guidance floor despite strong-demand paths | Confirmed | Yes | O1 **−$0.88**; O2 **−$0.99**; O3 **−$0.48**; O4/O5 $0.00; weighted **−$0.64** |
| R6 | Assumption | O3 P1 gross margin of 82.57% contradicted the 85.95% guided FY2027 floor and O3’s P3–P4 downturn timing | Confirmed | Yes | O3 **+$5.53**; other outcomes $0.00; weighted **+$2.10** |
| R7 | Calculation error | Terminal gross margin ignored the P10 segment mix and spreads used in the scheduled income statement | Confirmed | Yes | O1 **+$15.84**; O2 **+$10.12**; O3 **+$5.09**; O4 **+$3.07**; O5 $0.00; weighted **+$8.19** |
| R8 | Calculation error | Opening fixed-rate notes and leases were immediately charged scenario interest rates rather than their disclosed effective rates through maturity/refinancing | Confirmed | Yes | O1 **+$0.22**; O2 **+$0.22**; O3 **+$0.27**; O4 **+$0.43**; O5 **+$0.27**; weighted **+$0.26** |
| R9 | Assumption | O4’s assignment rule omitted persistent industrywide oversupply without relative share loss, leaving a permanently impaired path in the O3 recovery residual | Confirmed | Yes | O1–O5 and weighted: **$0.00**; partition wording only |
| R10 | Assumption | The $23.903bn valuation-date stub assumes even intra-quarter accrual without a valuation-date balance sheet | Unresolved | No | Cannot establish a correction; zero-stub diagnostic is **−$20.79** for every outcome and weighted value, not a bound |
| R11 | Assumption | D&A ratios are not tied to disclosed asset vintages, placed-in-service dates, or depreciation lives | Unresolved | No | Cannot compute from public category-level asset data |
| R12 | Assumption | Forecast working capital uses aggregate payables that include PP&E and taxes; category-level future runoff is unavailable | Unresolved | No | Cannot compute without a forecastable liability roll-forward |
| R13 | Assumption | Detailed P7–P10 owner-cash margins differ materially from the Weigh-stage representative paths without identifying which judgment supersedes the other | Unresolved | No | Estimate: O1 **−$209.44**; O2 **−$75.41**; O3 **−$63.84**; O4 **+$8.43**; O5 $0.00; weighted **−$83.57** |
| R14 | Assumption | Objection that efficient scale cannot support O1’s 10.34% terminal RONIC is not established; the present sunk-capital barrier remains, though contested by subsidized entry and oversupply | Rejected | No | If imposed: O1 **−$52.17**, other outcomes $0.00, weighted **−$9.39**; estimate |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform Lock-in | $1,861.58 | **$1,887.97** |
| O2 Contracted Scarcity | $931.83 | **$952.39** |
| O3 Managed Reversion | $424.81 | **$446.42** |
| O4 Competitive Erosion | $138.24 | **$152.96** |
| O5 Solvency Failure | $39.81 | **$51.30** |
| **Probability-weighted scenario value** | **$793.45** | **$814.57** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Lock-in | 18% | **$1,887.97** |
| O2 | Contracted Scarcity | 30% | **$952.39** |
| O3 | Managed Reversion | 38% | **$446.42** |
| O4 | Competitive Erosion | 12% | **$152.96** |
| O5 | Solvency Failure | 2% | **$51.30** |
|  | **Probability-weighted scenario value** | **100%** | **$814.57** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | Baseline | n/a | FY2026 owner cash **$38,342m → $51,089m** |
| R2 | O1 | 18% → 18% | $1,861.58 → $1,872.79 |
| R2 | O2 | 30% → 30% | $931.83 → $943.04 |
| R2 | O3 | 38% → 38% | $424.81 → $436.02 |
| R2 | O4 | 12% → 12% | $138.24 → $149.46 |
| R2 | O5 | 2% → 2% | $39.81 → $51.02 |
| R3 | O1–O5 | unchanged | No value change; factual comparison corrected |
| R4 | O1–O5 | unchanged | No value change; current RPO fact corrected |
| R5 | O1 | 18% → 18% | $1,872.79 → $1,871.91 |
| R5 | O2 | 30% → 30% | $943.04 → $942.05 |
| R5 | O3 | 38% → 38% | $436.02 → $435.54 |
| R6 | O3 | 38% → 38% | $435.54 → $441.07 |
| R7 | O1 | 18% → 18% | $1,871.91 → $1,887.75 |
| R7 | O2 | 30% → 30% | $942.05 → $952.17 |
| R7 | O3 | 38% → 38% | $441.07 → $446.16 |
| R7 | O4 | 12% → 12% | $149.46 → $152.53 |
| R8 | O1 | 18% → 18% | $1,887.75 → **$1,887.97** |
| R8 | O2 | 30% → 30% | $952.17 → **$952.39** |
| R8 | O3 | 38% → 38% | $446.16 → **$446.42** |
| R8 | O4 | 12% → 12% | $152.53 → **$152.96** |
| R8 | O5 | 2% → 2% | $51.02 → **$51.30** |
| R9 | O4 | 12% → 12% | $152.96 → $152.96; assignment condition broadened |