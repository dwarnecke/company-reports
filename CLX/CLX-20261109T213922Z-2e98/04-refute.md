# CLX — Refute

**Valuation date:** November 9, 2026  
**Security:** The Clorox Company common stock, $1 par value, ticker CLX, New York Stock Exchange.  
**Units:** USD millions except ratios and per-share values.

## Conclusion

One calculation error and one partition defect require correction:

- The model used the November 6 Treasury yield of 4.86%, although Treasury had published a November 9 yield of 4.88%. The corrected hurdle is **9.29%**, reducing probability-weighted scenario value from **$71.287431 to $71.090629 per share**.
- HYG’s representative path failed its own P3 leverage test and therefore belonged to RES under the original rule. The leverage target was a management aspiration, not a platform-success mechanism or lender restriction. Removing it from the affirmative HYG test repairs the partition without changing any probability or value.

No outcome probability changes. Independent recomputation reproduced every original valuation exactly at the original 9.27% rate. The bridges, debt and invested-capital rolls, terminal values, discounting and pre-fade sensitivities also reproduced.

A prior research statement was wrong: measured brand-specific preference evidence was described as unavailable. Current independent consumer studies do provide measured evidence for the Clorox brand. They support retaining—but do not precisely quantify—the brand-preference moat.

## Findings

### R1 — The hurdle rate used the wrong Treasury observation

Treasury’s November 9 row reports **4.88%** for the nominal 10-year par yield; November 6 was 4.86%. Treasury says these rates are derived around 3:30 p.m. ET each trading day. The model was completed after that time but retained November 6. Damodaran’s November 1 trailing-12-month adjusted-payout ERP remains **4.41%**. These are sourced facts. The corrected rate is the derived amount:

```text
r = 0.0488 + 0.0441 = 0.0929 = 9.29%
```

Sources: U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 9, 2026 row and 10-year column; methodology below the table. Aswath Damodaran, [Implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 trailing-12-month adjusted-payout estimate.

This is applied as a calculation correction.

### R2 — HYG failed its own partition rule

The original HYG definition required net leverage of no more than 2.5× by P3. Its modeled P3 leverage was **2.86×**, so the representative path was RES under the stated ordered assignment even though the path satisfied the actual platform-growth conditions.

Clorox described approximately 2.5× leverage by calendar 2027 as an **expected** deleveraging target. The enforceable revolving-credit restriction is instead a minimum 4.0× defined interest-coverage ratio. Thus, the leverage target is evidence about financial flexibility, not a causal test of whether ProCare became a growth platform. Sources: Clorox, [GOJO acquisition presentation](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf), p.3; Clorox Q1 FY2027 [Form 10-Q](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), MD&A, “Credit Arrangements.”

The HYG leverage condition is removed. Leverage remains observed in every period and can still trigger:

- FIN through an actual qualifying financing event; or
- GOJ when P5 leverage exceeds 3.5× and management attributes the failure principally to GOJO.

This fixes classification without changing economics or probabilities.

### R3 — The structural brand-barrier challenge is rejected

Earlier research said brand-specific measured preference evidence was missing. That was wrong for the Clorox brand:

- Lifestory Research’s independent 2026 study ranked Clorox first among nine all-purpose-cleaner brands, with a 121.3 Net Trust Quotient based on 4,666 active shoppers. [Lifestory Research, 2026 America’s Most Trusted All-Purpose Cleaner, study results and methodology](https://www.lifestoryresearch.com/2026-americas-most-trusted-all-purpose-cleaner-brands).
- YouGov reported 88% awareness, 44% consideration and a 50% awareness-to-consideration conversion rate for Clorox, versus a 26% home-and-personal-industry average. Each brand had more than 19,000 observations. [YouGov, *US Most Persuasive Brands 2025*, p.31](https://commercial.yougov.com/rs/464-VHH-988/images/WP-2025-03-US-most-persuasive-brands-rankings.pdf).

These are original survey results and establish measured preference, though not a precise price premium or elasticity. Accordingly, removing the brand moat or forcing terminal returns to the hurdle would not be evidence-based. No valuation change is applied.

### R4 — Terminal returns are aggressive, but not shown to be wrong

The model’s terminal returns on new capital were:

| Outcome | Terminal RONC |
|---|---:|
| HYG | 25.20% |
| RES | 20.41% |
| GOJ | 12.24% |
| ERO | 6.79% |

Clorox’s FY2026 company-defined adjusted ROIC is a derived **18.443598%**:

```text
$775 adjusted after-tax profit attributable to Clorox
÷ $4,202 average capital employed
= 18.443598%
```

Source: SEC/Clorox, [FY2026 Reconciliation of Economic Profit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm), Exhibit 99.2, adjusted after-tax profit and average capital employed table.

HYG and RES exceed this benchmark. However, historical enterprise ROIC is not identical to marginal terminal RONC, and FY2026 average capital included GOJO for only part of the year. The evidence therefore establishes a useful sensitivity, not an error.

Capping terminal RONC at 18.443598% would reduce HYG by $0.043362, RES by $0.008923 and weighted value by $0.013988. This is reported as an unapplied downside bound.

### R5 — The $4 segment/consolidated baseline difference is not a reproduced error

Consolidated TTM revenue is $7,196, while the four segment starting amounts total $7,200. The difference comes from the prior-year quarter’s $4 Corporate and Other revenue:

```text
FY2026 segments                     $6,720
+ Q1 FY2027 segments                $1,905
- Q1 FY2026 segments                $1,425
= segment starting total            $7,200

FY2026 consolidated                 $6,720
+ Q1 FY2027 consolidated            $1,905
- Q1 FY2026 consolidated            $1,429
= consolidated TTM                  $7,196
```

The current quarter reports zero Corporate and Other sales. Consequently, retaining the current operating segments at $7,200 is defensible; scaling them down would import a prior-period corporate/divested-business reconciliation into the continuing segment base. Source: Q1 Form 10-Q, Note 11, net sales by segment.

Proportionally scaling all segments to $7,196 would reduce weighted value by $0.051425. This is an unapplied bound, not a correction.

### R6 — Downside covenant capacity is unresolved

The revolvers require a minimum 4.0× ratio of contract-defined Consolidated EBITDA to trailing-four-quarter interest expense. They were undrawn, and Clorox was compliant at September 30, 2026. Source: Q1 Form 10-Q, MD&A, “Credit Arrangements,” including $1.964 billion of revolvers and the covenant definition.

A simple modeled EBITDA/interest proxy falls below 4.0× in:

- GOJ at P3: 3.895×; and
- ERO from P2 onward: 3.422× at P2, declining to 1.923× at P10.

This proxy is not the contractual ratio because the agreement permits noncash and other adjustments not forecast separately. A sub-4× proxy also does not establish lender acceleration, failed refinancing or FIN’s formal event. The finding is unresolved and unapplied; a value effect cannot be computed without the agreement-defined adjustments and assumed lender response.

### R7 — Period 1 was not literally assembled from quarterly components

The model correctly excluded cash before November 10, 2026 and checked P1 against FY2027 guidance and Q1 annualized results. It did not, however, separately show the remainder of Q2 FY2027, Q3–Q4 FY2027, Q1 FY2028 and the opening portion of Q2 FY2028.

This is a confirmed presentation and construction shortcoming, but not evidence that the P1 totals are wrong. Clorox provides full-year guidance rather than the undisclosed FY2028 quarterly components needed to produce a sourced replacement. No effect can be computed.

## Independent baseline recomputation

The filing formula is FY2026 plus Q1 FY2027 less Q1 FY2026. Working-capital investment is the negative of the cash-flow-statement contribution from receivables, inventories, prepaid assets and accounts payable/accruals.

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 6,720 | 1,905 | 1,429 | **7,196** |
| Net income attributable to common | 587 | 170 | 80 | **677** |
| D&A | 247 | 74 | 56 | **265** |
| Capex | 207 | 38 | 36 | **209** |
| Working-capital investment | (120) | 74 | 18 | **(64)** |
| SBC expense | 48 | 9 | 10 | **47** |

Sources:

- SEC/Clorox, [FY2026 audited statements](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), consolidated earnings statement and cash-flow statement, pp.27–31; Note 18 for SBC.
- SEC/Clorox, [Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm), statements of earnings and cash flows, pp.3 and 6.

## Other reproduced checks

### Balance sheet, shares and financing

The latest filing supports:

```text
Debt = $1,175 notes/loans payable
     + $1 current maturity
     + $3,982 long-term debt
     = $5,158

L = $5,158 debt / $5,245 invested capital
  = 98.341277407%

Excess cash = $184 cash - $150 minimum operating balance
            = $34
```

The $150 operating balance remains a judgment; no contrary evidence establishes a different minimum.

Diluted shares remain **121.555396 million**, derived from 121.147396 million shares outstanding on October 19 plus the Q1 diluted-over-basic increment of 0.408 million. The filing reports both figures on its cover and earnings statement.

Source: Q1 Form 10-Q, cover, pp.3 and 5. Debt, cash, shares and diluted increment are sourced facts; `L`, excess cash and the valuation-date diluted estimate are derived amounts.

### Schedule arithmetic

At the original 9.27% rate, independent reconstruction from the stated annual drivers matched all modeled per-share values to six decimals. It did not reuse the prior cash flows, discount factors or valuation outputs.

For every outcome:

- owner-cash bridge residual: **0**;
- debt-roll residual: **0**;
- `net borrowing − L × net investment`: **0**;
- invested-capital roll residual: zero apart from at most \(10^{-25}\) decimal representation noise;
- probabilities: **1.00 exactly**.

The pre-fade sensitivity also matched exactly:

| Outcome | Model pre-fade | Independent pre-fade |
|---|---:|---:|
| HYG | 133.720293 | 133.720293 |
| RES | 85.534431 | 85.534431 |
| GOJ | 50.686459 | 50.686459 |
| ERO | 17.874562 | 17.874562 |
| FIN | 0.000000 | 0.000000 |

The reproducible calculation is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261109T213922Z-2e98/workings/04-refute-recompute.ps1).

### Period-1 tests

Clorox’s FY2027 revenue guidance is 13%–14% growth and gross-margin guidance is approximately 41.5%. Applied to FY2026 revenue, the revenue range is $7,593.6–$7,660.8; Q1 annualized revenue is $7,620. Source: Clorox, [Q1 FY2027 results and outlook](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Reports-Q1-Fiscal-Year-2027-Results-Updates-Outlook/default.aspx), “Fiscal Year 2027 Outlook.”

HYG, RES and GOJ P1 revenue remain near this evidence. ERO and FIN are below it because their outcome mechanisms begin during P1. Capex is above the Q1 annualized outlay but within Clorox’s five-year annual capex history; D&A remains within 10% of the latest-quarter annualized rate. No additional numerical correction is supported.

## Corrections

### Corrected valuation

The only valuation input changed is `r`, from 9.27% to 9.29%. Shares, excess assets, financing share, operating assumptions and probabilities remain unchanged.

| Outcome | Original value | Corrected value | Effect |
|---|---:|---:|---:|
| HYG | 110.413740 | **110.082134** | **(0.331606)** |
| RES | 79.883844 | **79.666053** | **(0.217791)** |
| GOJ | 51.357460 | **51.226596** | **(0.130864)** |
| ERO | 14.939478 | **14.920167** | **(0.019311)** |
| FIN | 0.000000 | **0.000000** | **0.000000** |
| Probability weighted | 71.287431 | **71.090629** | **(0.196802)** |

### Corrected partition rule

Ordered assignment remains:

1. FIN if a qualifying financing event occurs.
2. GOJ if, absent FIN, any GOJO failure test occurs.
3. ERO if neither applies and the P10 core-erosion test is met.
4. HYG if no prior trigger occurs and all corrected ProCare success tests are met.
5. RES for every remaining future.

Corrected HYG tests are:

- no FIN, GOJ or ERO trigger;
- at least $50 million of run-rate GOJO synergies by P5;
- at least 3% trailing three-year ProCare/Professional Products organic CAGR at P5 and P10;
- GOJO/ProCare remains owned and operational without material impairment; and
- the platform conditions remain present at P10.

Leverage is monitored in every period but is not itself an affirmative HYG test. This makes the HYG representative schedule pass its own rule. The outcomes remain mutually exclusive through ordered assignment and jointly exhaustive through RES.

**Redefined HYG resolved by:** initial platform evidence during P2–P3, first complete synergy/growth test at P5, and confirmation at P10.

All online sources were retrieved or rechecked November 9, 2026, approximately 16:35–16:38 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model used the 11/6/2026 10-year Treasury yield of 4.86%; Treasury’s valuation-date row reports 4.88%. With Damodaran ERP unchanged at 4.41%, `r` is 9.29%, not 9.27%. Correct the rate and recompute every discount factor and terminal value. | Confirmed | Yes | Exact to cent: HYG **−$0.33**; RES **−$0.22**; GOJ **−$0.13**; ERO **−$0.02**; FIN **$0.00**; weighted **−$0.20** |
| R2 | Assumption | HYG’s modeled P3 leverage was 2.86× against its own 2.50× success test, assigning the representative path to RES. The 2.5× figure is management’s expected deleveraging target, while the lender restriction is a defined interest-coverage covenant. Remove leverage from the HYG affirmative test but retain it in GOJ and FIN consequences. | Confirmed | Yes | Exact: HYG **$0.00**; RES **$0.00**; GOJ/ERO/FIN **$0.00**; weighted **$0.00** |
| R3 | Outside discrepancy | Earlier research said measured brand-specific preference evidence was missing. Lifestory ranks Clorox first in trust among nine cleaner brands, and YouGov reports 50% awareness-to-consideration conversion versus 26% for the industry. This supports the current brand-preference barrier, though not a precise price premium. Do not remove the moat. | Rejected as a valuation objection; earlier evidence statement corrected | No | HYG/RES/GOJ/ERO/FIN and weighted **$0.00** |
| R4 | Assumption | HYG 25.20% and RES 20.41% terminal RONC exceed derived FY2026 adjusted ROIC of 18.443598%. Historical enterprise ROIC is not directly equivalent to marginal terminal RONC, so the evidence does not prove the assumptions wrong. Retain them but report an 18.443598% cap sensitivity. | Unresolved | No | Downside bound: HYG **−$0.04**; RES **−$0.01**; GOJ/ERO/FIN **$0.00**; weighted **−$0.01** |
| R5 | Outside discrepancy | Starting segment revenue is $7,200 versus consolidated TTM revenue of $7,196 because prior-year Corporate and Other contributed $4 while the current quarter contributed zero. Scaling continuing segments down is not supported, but the proportional sensitivity is reported. | Partly confirmed | No | Downside bound: HYG **−$0.07**; RES **−$0.06**; GOJ **−$0.04**; ERO **−$0.02**; FIN **$0.00**; weighted **−$0.05** |
| R6 | Assumption | Simple EBITDA/interest falls below 4.0× in GOJ P3 and ERO P2–P10, but the revolver uses contract-defined Consolidated EBITDA with undisclosed adjustments. Compliance, lender remedies and refinancing availability cannot be inferred from the simple proxy. Reconcile future paths to the contract definition when disclosure permits. | Unresolved | No | Cannot compute: agreement-defined EBITDA adjustments and lender response are unavailable |
| R7 | Assumption | P1 correctly excludes pre-valuation cash and is checked against guidance, but it was not displayed as the required quarter-component build. No public FY2028 quarterly components permit a sourced replacement. | Confirmed process shortcoming; numerical error unresolved | No | Cannot compute without unsupported quarterly assumptions |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| HYG | 110.413740 | **110.082134** |
| RES | 79.883844 | **79.666053** |
| GOJ | 51.357460 | **51.226596** |
| ERO | 14.939478 | **14.920167** |
| FIN | 0.000000 | **0.000000** |
| Probability weighted | 71.287431 | **71.090629** |

“Modeled value” is the prior 9.27% result. Each value reproduced exactly at that rate before applying R1.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 — Correct valuation-date Treasury yield and `r` | HYG | 23% → 23% | $110.413740 → **$110.082134** |
| R1 — Correct valuation-date Treasury yield and `r` | RES | 45% → 45% | $79.883844 → **$79.666053** |
| R1 — Correct valuation-date Treasury yield and `r` | GOJ | 15% → 15% | $51.357460 → **$51.226596** |
| R1 — Correct valuation-date Treasury yield and `r` | ERO | 15% → 15% | $14.939478 → **$14.920167** |
| R1 — Correct valuation-date Treasury yield and `r` | FIN | 2% → 2% | $0.000000 → **$0.000000** |
| R2 — Remove noncausal leverage target from HYG success test | HYG | 23% → 23% | $110.082134 → **$110.082134** |
| R2 — RES remains the residual after the corrected HYG test | RES | 45% → 45% | $79.666053 → **$79.666053** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| HYG | ProCare platform | 23% | **$110.08** |
| RES | Branded resilience | 45% | **$79.67** |
| GOJ | GOJO overhang | 15% | **$51.23** |
| ERO | Brand erosion | 15% | **$14.92** |
| FIN | Financing break | 2% | **$0.00** |