# Walmart Refutation — November 9, 2026

The corrected probability-weighted scenario value is **$35.89 per share**, up from **$35.14**. Outcomes and probabilities are unchanged.

Two corrections affect reported value:

- The period-one schedule was not actually constructed from its stated quarterly components. Correcting it adds **$0.15 per share** to weighted value.
- The forecast excluded investment gains and losses but also assigned zero value to Walmart’s separately identified $4.867 billion investment portfolio. Adding its disclosed gross fair value contributes **$0.61 per share** on a weighted basis.

All original DCF arithmetic—including discounting, terminal values, financing, balance sheets and fade sensitivities—reproduced exactly before those corrections.

Amounts are USD millions unless indicated. **S** means sourced fact, **D** derived amount, and **J** judgment.

## Findings

### R1 — Period one contained 364, not 365, days

The period-one component table used 82/92 of FY2027 Q4 for November 10, 2026 through January 31, 2027. That interval contains **83 days**: 21 in November plus 31 in December and 31 in January.

The stated components were therefore:

\[
82+89+92+92+9=364\text{ days}
\]

They should be:

\[
83+89+92+92+9=365\text{ days}
\]

This calculation error had no valuation effect because the model subsequently solved a factor backward to force the component total to equal its separately forecast annual sales figure. The display and component arithmetic are corrected.

### R2 — Period one was reverse-engineered, not built from components

The model first forecast full-year segment sales from annual drivers and then set:

\[
\text{next-year factor}
=\frac{\text{already forecast P1 sales}-\text{current-Q4 remainder}}
{\text{next-year component base}}
\]

That makes the component table an allocation of a predetermined total, contrary to the requirement that period one be generated from the remaining current quarter, guided quarters and initial quarters of the following year.

The corrected construction is:

- FY2027 sales-guidance midpoint:  
  \(706{,}413 \times 1.045 = 738{,}201.585\) **D**
- Q3 midpoint:  
  \(177{,}800 \times 1.03375 = 183{,}800.750\) **D**
- Implied full FY2027 Q4:  
  \(738{,}201.585-361{,}784-183{,}800.750=192{,}616.835\) **D**
- Current-Q4 remainder:  
  \(192{,}616.835\times83/92=173{,}773.884\) **D**
- Prospective component base:  
  \(175{,}684+186{,}100+183{,}800.750+192{,}616.835\times9/92=564{,}427.701\) **D**

For outcome \(i\):

\[
P1_i=173{,}773.884+564{,}427.701\times f_i
\]

where \(f_i\) is the outcome’s first-year segment-driver factor.

| ID | Driver factor | Modeled P1 sales | Corrected P1 sales | Per-share effect |
|---|---:|---:|---:|---:|
| O1 | 1.048392967 | 763,718.631 | 765,515.916 | +$0.12 D |
| O2 | 1.042060048 | 759,105.315 | 761,941.441 | +$0.15 D |
| O3 | 1.032997705 | 752,503.706 | 756,826.404 | +$0.19 D |
| O4 | 1.016005105 | 740,125.175 | 747,235.310 | +$0.12 D |

The weighted effect is **+$0.15 per share D**.

The component inputs and guidance are supported by Walmart’s first-half results and guidance: FY2027 sales growth of 4%–5%, Q3 growth of 3%–3.75%, capex near 4% of sales and a 23.5%–24.5% tax rate. [Walmart, Q2 FY2027 earnings release, pp. 1 and 5](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm).

### R3 — The investment portfolio was omitted from both cash flow and asset value

Walmart reported **$4.867 billion S** of investments at July 31, 2026:

- Level 1 equity: $860
- Level 2 equity: $2,781
- Level 3 debt: $1,226

The filing classifies them primarily in other long-term assets and recognizes their fair-value changes in non-operating “other gains and losses.” [Walmart, Q2 FY2027 Form 10-Q, Note 4, pp. 9–10](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).

The model correctly excluded future investment gains and losses from operating cash flow, but then set excess assets to zero. That removes both the investments’ earnings and their asset value. The corrected operating-outcome values therefore include the disclosed $4.867 billion gross fair value:

\[
4{,}867/7{,}957.746241=\$0.611605\text{ per share D}
\]

This is a **gross estimate and upper bound J**, not a fully established common-share realization. Walmart does not disclose the portfolio’s complete identities, tax bases, disposal restrictions or exact NCI attribution. Those missing facts could warrant a haircut, but they do not support assigning the portfolio a value of zero.

O5 retains zero common recovery because its funding-failure mechanism assumes assets are consumed by senior claims.

### R4 — The analysis omitted Walmart’s new Symbotic commitment

An outside-news lead identified an October 29, 2026 agreement that predated the valuation date but was absent from Research, Weigh and Model. Reuters described Walmart’s approximately $6 billion expanded automation commitment; the material terms were verified against Symbotic’s SEC filing. [Reuters, “Walmart commits $6 billion to expand Symbotic deal”](https://www.investing.com/news/stock-market-news/walmart-commits-6-billion-to-expand-symbotic-deal-4985071).

Primary evidence shows:

- Approximately **$6 billion S** of additional system and development spending over several years and multiple locations.
- At least 39.93 system modules plus **$125 million S** of development funding.
- Deployment across 25 U.S. regional distribution centers and selected international markets.
- A restriction on Symbotic selling or licensing to one specified company and related parties.
- Perpetual use rights for software attached to installed systems, together with source-code protections under specified events.
- Termination rights for uncured breach, insolvency and certain changes of control.

[Symbotic, October 29, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210d8k.htm); [Enterprise Master Automation Agreement, §§2.1, 2.2, 2.31, 3.1 and 5.1](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210dex101.htm).

Competitive-advantage correction:

| Item | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|
| Symbotic contracted access and named-rival restriction | Cornered resource | Prospective lower distribution unit cost and earlier access to deployed automation | Signed purchase/development framework, restriction on Symbotic serving a specified rival, installed-system licences and continuity protections | Termination, uncured breach, change of control, unsuccessful deployment, superior rival technology or contractual amendment | Outcome-dependent: O1/O2 only if deployment produces measurable economics |

The broad claim “automation is a moat” remains rejected. Only the contracted access and restriction qualify; the savings are still prospective.

No separate valuation adjustment is made because the contract’s annual payment schedule, detailed pricing, capitalization policy and incremental maintenance costs are redacted or undisclosed. Walmart’s existing annual capex envelope exceeds $30 billion in corrected P1, so inserting an additional $6 billion without knowing which amount is already represented would risk double counting. The agreement conditions O1, O2 and O4 rather than creating a new outcome.

Employee-forum discussion questioning automation execution and store staffing was treated only as an unverified contrary lead. It did not provide a reproducible cost, delay or performance measure. [Reddit practitioner discussion, “Grocery DC turning automated?”](https://www.reddit.com/r/WalmartEmployees/comments/1pic5e8/grocery_dc_turning_automated/).

### R5 — O5’s exact owner contributions were unsupported

O5 assumed common-owner contributions of $5 billion, $10 billion and $15 billion in P1–P3. No filing, facility term or restructuring precedent supported those exact amounts.

Removing them changes O5’s unfloored value from **−$3.07 to $0.00 per share D**. The reported value remains **$0.00** because the original limited-liability floor already bound. The outcome mechanism, probability and zero common recovery remain unchanged.

## Checks that held

### Trailing baseline

The fiscal-year inputs come from Walmart’s FY2026 income and cash-flow statements; current and prior YTD figures come from the July 2026 10-Q. [Walmart, FY2026 Form 10-K, pp. 52 and 56](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Walmart, Q2 FY2027 Form 10-Q, pp. 3 and 7](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).

| Line | FY2026 S | Current YTD S | Prior YTD S | TTM D |
|---|---:|---:|---:|---:|
| Total revenue | 713,163 | 365,688 | 343,011 | 735,840 |
| Net sales | 706,413 | 361,784 | 339,731 | 728,466 |
| Net income attributable to Walmart | 21,893 | 11,696 | 11,513 | 22,076 |
| D&A | 14,203 | 7,746 | 6,856 | 15,093 |
| Capex | 26,642 | 14,181 | 11,409 | 29,414 |
| Working-capital investment | (752) | 2,663 | 1,149 | 762 |
| Net borrowing | 4,881 | 5,850 | 3,867 | 6,864 |

The owner-cash bridge reproduces:

\[
22{,}076+15{,}093-29{,}414-762=6{,}993
\]

before borrowing, and:

\[
6{,}993+6{,}864=13{,}857
\]

after borrowing. SBC remains expensed in net income and is not added back.

### Rate, shares and financing

- Treasury’s November 9, 2026 nominal ten-year par yield is **4.88% S**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP is **4.41% S**. [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).
- Therefore \(r=0.0488+0.0441=0.0929\), or **9.29% D**.
- The 7,957.746 million diluted count remains the best supported count: 7,933.746 million shares outstanding on August 26 plus 24 million Q2 dilutive awards. [Walmart Q2 10-Q, cover page and Note 2](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).
- July debt and finance leases total $57.243 billion, and common equity is $98.238 billion; \(L=36.816\%\) reproduces. The balance-sheet and debt inputs are in the 10-Q’s balance sheet and Note 3.

### DCF mechanics

Before applying R2 and R3, an independently written forecast and DCF reproduced every outcome exactly:

| Outcome | Modeled value | Independent reproduction | Difference |
|---|---:|---:|---:|
| O1 | $46.116814 | $46.116814 | $0.000000 |
| O2 | $37.771815 | $37.771815 | $0.000000 |
| O3 | $29.087149 | $29.087149 | $0.000000 |
| O4 | $9.622407 | $9.622407 | $0.000000 |
| O5 | $0.000000 | $0.000000 | $0.000000 |
| Weighted | $35.137266 | $35.137266 | $0.000000 |

The independent calculation also matched every original terminal owner-cash amount, zero-net-borrowing value and pre-fade sensitivity to the displayed precision. Every annual balance sheet satisfied both:

\[
IC=\text{operating cash}+NWC+\text{net PP\&E}+\text{other NOA}
\]

and:

\[
IC=\text{debt}+\text{common operating capital}
\]

with zero residual.

The reproducible calculation is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261109T234034Z-20e0/workings/04-refute-audit.ps1).

### Period-one comparisons after correction

| ID | Corrected sales D | FY2027 guide midpoint D | Q2 annualized S/D | OI margin D | Capex D | D&A D | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 765,516 | 738,202 | 744,400 | 4.51% | 30,621 / 4.00% | 16,459 / 2.15% | 24.0% |
| O2 | 761,941 | 738,202 | 744,400 | 4.46% | 30,478 / 4.00% | 16,382 / 2.15% | 24.0% |
| O3 | 756,826 | 738,202 | 744,400 | 4.34% | 30,273 / 4.00% | 16,272 / 2.15% | 24.0% |
| O4 | 747,235 | 738,202 | 744,400 | 3.98% | 30,637 / 4.10% | 16,066 / 2.15% | 23.5% |

O1–O3 exceed the FY2027 guide midpoint by 3.70%, 3.22% and 2.52%, respectively. This remains justified because P1 contains only 83 days of FY2027 and then three full FY2028 quarters. All corrected sales forecasts are within 2.84% of the latest reported-quarter annualized run rate.

O4 capex at 4.1% is 2.5% above the 4.0% guidance rate. That is part of the outcome’s mechanism: continued elevated reinvestment despite declining operating economics.

All modeled margins remain more than 10% above the 3.48% refund-stripped Q2 comparator. The comparator is not a clean normalized run rate: it subtracts the entire $2.9 billion refund while leaving in place the price investments funded by that refund. Walmart itself says the reported refund benefit was partially offset by price investment and that remaining refunds would be reinvested. [Walmart Q2 release, pp. 1 and 5](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm).

### Terminal and fade tests

| ID | Corrected terminal OCF D | Terminal reinvestment D | Incremental RONIC D | Original value | P5 ratios held |
|---|---:|---:|---:|---:|---:|
| O1 | 33,904 | 12,511 | 10.79% | $46.12 | $42.68 |
| O2 | 27,844 | 10,680 | 9.96% | $37.77 | $34.11 |
| O3 | 21,202 | 10,794 | 7.33% | $29.09 | $27.12 |
| O4 | 5,352 | 14,315 | 1.31% | $9.62 | $11.01 |

Against \(r=9.29\%\), only O1 and O2 earn terminal incremental returns above the hurdle. Their modest excess returns remain tied to Research’s structural procurement and installed-store/distribution advantages. O3 and O4 assume returns below the hurdle. No unprotected product merit or broad automation claim supports terminal excess returns.

Holding P5 ratios confirms that the terminal fade is economically material but not arithmetically defective. O1–O3 lose value because elevated P5 reinvestment is retained; O4 gains value because holding P5 prevents the modeled later margin erosion.

### Outcomes and partition

The probability sum independently recomputes to exactly **1.000000000000**.

The partition remains exclusive and exhaustive:

1. O5 funding failure is tested first.
2. O1 is then tested on two consecutive platform-profit endpoints.
3. O2 can pass only after O1 fails.
4. O4 can pass only after O1 and O2 fail.
5. O3 receives the residual.

The corrected schedules produce:

- O1: five O1-confirmed periods; no O2 or O4 pass.
- O2: four O2-confirmed periods; no O1 or O4 pass.
- O3: no higher-priority pass and therefore the residual.
- O4: five O4-confirmed periods; no O1 or O2 pass.

No pair overlaps after applying the precedence rule, and every future reaches either O5, O1, O2, O4 or residual O3. The Symbotic agreement adds evidence inside the existing automation and reinvestment mechanisms; it does not create a missing outcome.

### Source register

All sources were retrieved November 9, 2026 at approximately 18:39 CST.

| Publisher and document | Precise locator | Use |
|---|---|---|
| Walmart, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm) | pp. 52 and 56; Consolidated Statements of Income and Cash Flows | FY baseline, working capital, debt flows |
| Walmart, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm) | cover; pp. 3, 5 and 7; Notes 2–4; MD&A pp. 20–21 | YTD baseline, shares, debt, investments, run rate |
| Walmart, [Q2 FY2027 earnings release](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm) | pp. 1–5, especially guidance table on p. 5 | Sales, OI, tax and capex guidance |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | 11/09/2026 row, 10-year column | Equity hurdle |
| Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) | November 1, 2026 TTM adjusted-payout entry | Equity hurdle |
| Symbotic, [October 29, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210d8k.htm) | Item 1.01, paragraphs describing commitment, services, restrictions and termination | Omitted automation agreement |
| Symbotic/Walmart, [Enterprise Master Automation Agreement](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210dex101.htm) | §§2.1, 2.2, 2.31, 3.1 and 5.1 | Commitment, contractual barrier and end conditions |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | P1 used 82 rather than 83 days for Nov. 10–Jan. 31, making the listed components total 364 days. Correct the component table. | Confirmed | Yes | O1–O5 $0.00; weighted $0.00 because the reverse-solved factor had forced the old total |
| R2 | Calculation error | P1 segment sales were forecast annually and the quarterly factor was then solved backward; the components did not generate the forecast. Rebuild from 83/92 of implied Q4 plus prospective components multiplied by each outcome’s driver factor. | Confirmed | Yes | O1 +$0.12; O2 +$0.15; O3 +$0.19; O4 +$0.12; O5 $0.00; weighted +$0.15, exact calculation effects |
| R3 | Assumption | The model excluded investment gains/losses and also valued Walmart’s separately disclosed $4.867bn investment portfolio at zero. Add disclosed gross fair value; exact tax/NCI realization remains unavailable. | Partly confirmed | Yes | O1–O4 +$0.61 each; O5 $0.00; weighted +$0.61, gross estimate/upper bound |
| R4 | Outside discrepancy | The October 29 Symbotic agreement adds approximately $6bn of spending, $125m of development funding and a current named-rival contractual restriction. Add it to outside topics, the reinvestment register and moat classification; do not separately add cost without the redacted schedule. | Confirmed | Yes | Cannot be computed from disclosed timing, pricing and accounting; no numerical value or probability change applied |
| R5 | Assumption | O5’s exact −$5bn/−$10bn/−$15bn owner contributions were unsupported. Remove them while retaining zero common recovery. | Confirmed | Yes | Reported O5 $0.00 and weighted $0.00; unfloored O5 effect +$3.07 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform compounding | $46.12 | $46.84 |
| O2 Automation payoff | $37.77 | $38.54 |
| O3 Retail resilience | $29.09 | $29.88 |
| O4 Price-cost squeeze | $9.62 | $10.35 |
| O5 Funding failure | $0.00 | $0.00 |
| Probability-weighted scenario value | $35.14 | **$35.89** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 35.0% J | $46.84 D |
| O2 | Automation payoff | 24.0% J | $38.54 D |
| O3 | Retail resilience | 31.0% J | $29.88 D |
| O4 | Price-cost squeeze | 9.5% J | $10.35 D |
| O5 | Funding failure | 0.5% J | $0.00 D |
| Total | Scenario value | 100.0% | **$35.89 D** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1–O5 | Unchanged | No reported change |
| R2 | O1 | 35.0% → 35.0% | $46.12 → $46.23 |
| R2 | O2 | 24.0% → 24.0% | $37.77 → $37.93 |
| R2 | O3 | 31.0% → 31.0% | $29.09 → $29.27 |
| R2 | O4 | 9.5% → 9.5% | $9.62 → $9.74 |
| R2 | Weighted | — | $35.14 → $35.28 |
| R3 | O1 | 35.0% → 35.0% | $46.23 → $46.84 |
| R3 | O2 | 24.0% → 24.0% | $37.93 → $38.54 |
| R3 | O3 | 31.0% → 31.0% | $29.27 → $29.88 |
| R3 | O4 | 9.5% → 9.5% | $9.74 → $10.35 |
| R3 | Weighted | — | $35.28 → $35.89 |
| R4 | O1/O2/O4 | Unchanged | No numerical change; effect not computable from disclosed terms |
| R5 | O5 | 0.5% → 0.5% | $0.00 → $0.00 reported; −$3.07 → $0.00 unfloored |