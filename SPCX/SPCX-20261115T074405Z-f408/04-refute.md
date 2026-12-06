# SPCX refute: corrected model

## Conclusion

Two findings require correction:

1. The terminal-value formula incorrectly capitalized interest as though the entire opening debt balance grew at terminal growth. Correctly rolling debt from forecast net borrowing reduces the probability-weighted value from **$25.05 to $24.84 per share**.
2. O1’s 12.10% terminal return on new capital exceeded the 9.56% hurdle even though SI compute—98.3% of terminal SI revenue—has no present structural moat. Capping O1’s marginal return at the hurdle reduces O1 from **$57.26 to $52.18** and weighted value from **$24.84 to $24.08**.

The TTM baseline, explicit-period cash flows, discount factors, outcome boundaries, probability total, diluted shares, and operating balance-sheet arithmetic otherwise reproduce. Probabilities remain unchanged.

All calculations use decimal arithmetic in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261115T074405Z-f408/workings/04-refute-recompute.ps1).

## Findings

### R1 — Terminal debt was capitalized incorrectly

The model used:

`TV = P11 owner cash / (r − g)`

That assumes every component of P11 owner cash, including interest on the P10 debt balance, grows at `g`. But the modeled financing policy says debt changes through `L × net investment`; it does not say the entire debt balance automatically grows at `g`.

If `B11` is P11 owner cash before after-tax interest, `D10` is P10 debt, `NB11` is P11 net borrowing, and future net borrowing grows at `g`, the internally consistent terminal value is:

`TV = B11/(r−g) − i(1−T) × [D10/r + NB11/(r(r−g))]`

The first interest term values interest on the opening debt perpetuity; the second values interest on cumulative future borrowing. A direct long-run roll-forward gives the same expression.

| Outcome | Reported terminal value at P10 | Corrected terminal value | Per-share effect |
|---|---:|---:|---:|
| O1 | $1,551.205bn | $1,520.678bn | $(0.87) |
| O2 | 578.923 | 572.619 | (0.18) |
| O3 | 440.100 | 437.755 | (0.07) |
| O4 | Same as O2 | Same as O2 | (0.18) |
| O5 | 8.456 | 14.427 | **+0.17** |
| O6 | No terminal value | No change | $0.00 |

O5 increases because its modeled P11 borrowing grows more slowly than the opening debt balance; the original Gordon formula overstated future interest there.

### R2 — O1’s excess terminal return lacks a moat in the segment carrying the economics

O1’s terminal SI economics are:

- SI revenue: $230bn, or **51.1%** of consolidated revenue.
- SI EBIT: $69bn, or **44.9%** of consolidated EBIT.
- Terrestrial compute plus orbital compute: $226bn, or **98.3%** of SI revenue.
- Consolidated marginal return on new capital: **12.10%**, above `r = 9.56%`.

The research stage correctly treated orbital compute and Terafab as contingent, not moats. The prospectus says Terafab is only a general framework; project terms remain subject to separate agreements, the partners are not obligated to remain, and success or required timing is not assured. The latest 10-Q still describes Terafab and commercialization at scale as forward-looking. [SEC prospectus, risk factors and Terafab discussion, pp. 46, 145, 154 and 170](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SEC Q3 2026 10-Q, Forward-Looking Statements, p. 3](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

The X network effect can protect X-related demand, but only $4bn of O1 terminal SI revenue is residual software/data/advertising after modeled terrestrial and orbital compute. Space and Connectivity moats cannot by themselves substantiate an above-hurdle return on capital principally deployed in SI. That matters because SI received **$39.995bn, or 83.2%, of nine-month 2026 capex**. [SEC 10-Q, Note 18, pp. 32–33](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

With no terminal segment-capital allocation, I apply the policy-compliant consolidated correction:

`terminal net investment = terminal NOPAT × g / r`

This changes O1 P11 net investment from $42.136bn to $53.351bn, capex from $103.000bn to $114.214bn, net borrowing from $10.654bn to $13.490bn, and owner cash from $85.627bn to $77.247bn. Using R1’s corrected debt formula:

- O1 terminal value at P10: $1,342.139bn.
- PV of terminal value: $538.614bn.
- Equity value: $736.540bn.
- Corrected O1 value: **$52.18 per share**.
- Incremental effect after R1: **$(5.08) per O1 share**, an estimate.
- Weighted effect: **$(0.76) per share**, an estimate.

O3’s above-hurdle marginal return survives this test: approximately 89.5% of its P10 EBIT comes from Connectivity, where the existing constellation, ground network, spectrum standing and internal-launch cost advantage were classified as present barriers. No other moat reclassification is required.

### R3 — O4 still cannot be valued independently of transaction terms

O4’s $21.54 modeled value was set equal to O2 under a “fair intrinsic-value exchange, no synergy” judgment. This is algebraically neutral, but it is not a sourced transaction term.

The filings establish only that special committees exist and that no definitive agreement or exchange ratio has been approved. Until an exchange ratio, post-transaction share count and allocation of financing are disclosed, current SPCX holders’ value under O4 cannot be independently established. The neutral assumption remains unapplied rather than replacing it with an equally unsupported transfer of value.

### R4 — Material revenue remains a residual rather than a modeled driver

The terminal driver schedules leave the following revenue amounts as residuals:

| Outcome | Connectivity enterprise/mobile/hardware residual | SI software/data/advertising residual |
|---|---:|---:|
| O1 | $153.2bn | $4.0bn |
| O2 | 73.6 | 28.0 |
| O3 | 70.3 | 11.0 |
| O5 | 37.0 | 12.6 |

For comparison, Q3 2026 Connectivity enterprise and government revenue was $2.127bn, or $8.508bn annualized. The filing establishes an existing business but does not provide a terminal mobile, enterprise or hardware target. [SpaceX, Q3 2026 earnings release, Connectivity table, p. 6](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm).

The residuals are outcome judgments, not calculation errors. Setting them to zero would be just as unsupported as accepting them. No correction is applied; the missing evidence is contract volume, subscribers or installed endpoints, price, renewal, churn and capacity utilization sufficient to reproduce these revenues.

### R5 — Valuation-date excess assets remain provisional

The $62.378bn excess-asset figure is measured from the September 30 balance sheet, while the valuation date is November 15. The model assumes cash generation from October 1 through November 15 offset spending during that interval.

That assumption cannot be verified before the next balance sheet. Management’s $35–$40bn Q4 capex guidance makes the interval material. Half the midpoint is $18.75bn, equivalent to $1.33 per share, but treating that amount as pure cash depletion would ignore revenue collections, operating cash, new borrowing and working-capital changes. Therefore it is not a correction.

The mechanical effect is **$(0.071) per share for each $1bn by which valuation-date excess assets are below $62.378bn**, identically across the weighted value. Cash, current securities and debt at September 30 are filing facts; the $30bn operating-cash minimum and continued availability of the resulting excess are judgments. [SEC 10-Q, balance sheet pp. 4–5 and cash disclosure Note 4](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

### R6 — Flight 15 is mixed outside evidence, not a probability-changing primary finding

Associated Press reported that the upper stage returned from orbit and was caught, while the booster recovery was aborted and the booster was destroyed. [Associated Press, “SpaceX’s Starship returns from orbit and is captured by launch pad arms in a dramatic first,” November 14, 2026](https://apnews.com/article/df394c1b5a0f85e11194f9ff7db9ee6b).

The company’s accessible Flight 15 page continued to describe the planned double catch and timeline rather than provide a postflight technical closeout, while the FAA advisory confirms the re-entry window but not the engineering result. [SpaceX, “Starship Flight 15”](https://www.spacex.com/launches/starship-flight-15); [FAA ATCSCC Advisory 072, lines 68–75](https://www.fly.faa.gov/adv/adv_otherdis?adv_date=11142026&advn=72).

The result is directionally favorable for upper-stage recovery and unfavorable for complete reuse. Without a primary postflight report, refurbishment evidence or reuse, it remains a condition inside O1–O3 and does not change their probabilities.

## Independent baseline reconstruction

TTM is FY2025 plus nine months 2026 less nine months 2025. Filing amounts are sourced facts; TTM and owner cash are derived.

| Line, USD bn | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $18.674 | $27.083 | $13.714 | **$32.043** |
| Net income attributable to common | (4.937) | (1.084) | (2.590) | **(3.431)** |
| D&A | 6.701 | 8.934 | 4.784 | **10.851** |
| Capex | 20.737 | 48.069 | 13.846 | **54.960** |
| Working-capital investment | (2.089) | (0.375) | (0.455) | **(2.009)** |
| Other reinvestment | — | 0.866 | — | **0.866** |
| Net borrowing | 8.902 | 11.719 | 4.720 | **15.901** |

Owner-cash bridge:

`−3.431 + 10.851 − 54.960 − (−2.009) − 0.866 + 15.901 = −$30.496bn`

This exactly matches the research stage. Sources are the [SEC prospectus, audited financial statements pp. F-5 and F-8](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm) and [Q3 2026 10-Q, statements of operations and cash flows pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

## Rate, shares and financing checks

- `r = 5.15% + 4.41% = 9.5600%`, reproduced without intermediate rounding. Treasury’s November 13 row reports a 5.15% nominal 10-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran’s November 1 update reports a 4.41% trailing-12-month adjusted-payout ERP. [Aswath Damodaran, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Probabilities sum to exactly `1.000000000`.
- Opening operating invested capital reconciles: `$30.000 − $18.533 + $96.877 + $48.423 − $3.146 = $153.621bn`.
- `L = $38.844bn / $153.621bn = 25.2856%`.
- The 6.3% debt rate is supported by the disclosed equipment-financing rate and is close to the 6.072% effective rate on the unsecured notes. Apollo’s final rate remains unavailable.
- The diluted share proxy reproduces: `13.581063709bn` October 15 cover shares plus `0.533bn` Q3 treasury-stock equivalents equals **14.114063709bn**. The 533 million consists of 457 million option, 75 million RSU and 1 million ESPP equivalents. [SEC 10-Q, cover and Note 13, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

No correction is warranted to these constants.

## Period-1 challenge

The run rates are derived from Q3: revenue $14.575bn × 4 = $58.300bn; capex $19.593bn × 4 = $78.372bn; D&A $3.644bn × 4 = $14.576bn. Reported Q3 EBIT margin was 19.2%; the model used an 18.1% normalized run rate. [SpaceX Q3 earnings release, pp. 3 and 10](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm).

| Outcome | P1 revenue | Difference from run rate | P1 EBIT margin | P1 capex | P1 D&A | P1 tax |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $160.0bn | +174.4% | 18.4% | $110.0bn | $30.0bn | $5.66bn |
| O2/O4 | 150.0 | +157.3% | 15.9% | 110.0 | 30.0 | 4.51 |
| O3 | 125.0 | +114.4% | 11.6% | 65.0 | 25.0 | 2.54 |
| O5 | 105.0 | +80.1% | (7.4%) | 55.0 | 25.0 | — |
| O6 | 105.0 | +80.1% | (8.7%) | 100.0 | 25.0 | — |

These are large deviations, but they are disclosed and tied to the $33–$37bn Q1 revenue guide, the $100bn December annualized aspiration and outcome-specific customer termination timing. D&A above run rate is supported directionally by $23.745bn of construction in progress awaiting placement in service. [SEC 10-Q, Note 5, p. 14](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm). No full-year revenue or D&A guidance exists to demonstrate that these inputs are wrong.

The 21% positive-pretax tax rate reproduces; zero benefit on modeled losses is conservative given the continuing U.S. valuation allowance.

## DCF and schedule checks

| Outcome | Explicit P1–P10 PV | R1-corrected PV of terminal | Excess assets | Equity after R1 | Value after R1 |
|---|---:|---:|---:|---:|---:|
| O1 | $135.548bn | $610.263bn | $62.378bn | $808.189bn | $57.26 |
| O2/O4 | 9.365 | 229.798 | 62.378 | 301.540 | 21.36 |
| O3 | 76.120 | 175.675 | 62.378 | 314.173 | 22.26 |
| O5 | (12.817) | 5.790 | 62.378 | 55.351 | 3.92 |
| O6 | (80.916) pre-event | No recovery | 62.378 | (18.538) unfloored | $0.00 |

After R2, O1 becomes $52.18. All other R1-corrected values remain unchanged.

Every period’s operating balance sheet reconciles debt plus equity funding to invested capital. Every explicit owner-cash bridge reproduces from net income attributable to common plus D&A less capex, working-capital investment and other reinvestment plus net borrowing. O5’s impairments reduce productive assets and goodwill but do not enter owner cash.

The independently reproduced P5-ratios-held sensitivities are:

| Outcome | Published sensitivity | Recomputed |
|---|---:|---:|
| O1 | $42.22 | $42.22 |
| O2/O4 | 18.80 | 18.80 |
| O3 | 30.10 | 30.10 |
| O5 | 10.36 | 10.36 |

The calculations match. Their wide divergence from the terminal cases remains a valuation-risk warning, not an arithmetic defect.

## Outcomes and probability review

The six outcomes remain mutually exclusive:

- O1–O3, O5 and O6 exclude a Tesla combination; O4 requires one.
- O5 preserves common equity and explicitly excludes default.
- O6 requires default, restructuring or equivalent creditor transfer.
- Starship execution, regulation, cyber incidents and macro conditions remain conditions inside the operating outcomes rather than overlapping standalone tails.

No omitted mechanism supported by primary evidence is distinct enough to require another outcome. The probability rationales remain evidence-linked, and the mixed Flight 15 evidence does not support a primary-evidence probability change.

## Source and limitation register

All sources were retrieved November 15, 2026 at approximately 02:45 CST.

- **SEC, Space Exploration Technologies Corp., Q3 2026 Form 10-Q:** cover; financial statements pp. 4–9; Notes 3, 5, 9, 13, 16 and 18. Primary source for shares, financial statements, customer concentration, assets, debt, commitments and segment capex. [Filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).
- **SEC, Space Exploration Technologies Corp. prospectus:** risk factors, business discussion and audited statements pp. F-5–F-59. Primary source for annual history and the contingent status of orbital compute and Terafab. [Filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).
- **SEC, Q3 2026 earnings release:** pp. 3–12. Primary company source for Q3 segment results and operating metrics. [Release](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm).
- **U.S. Treasury, Daily Treasury Par Yield Curve Rates:** November 13, 2026 row. Primary government source for the 5.15% 10-year yield. [Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **Aswath Damodaran, ERP update:** November 1, 2026 update. Required practitioner source for the 4.41% ERP. [Update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **SEC, November 13 Schedule 13G/A:** latest filing located before the valuation date; it contains ownership rather than new operating results. [Filing index](https://www.sec.gov/Archives/edgar/data/1181412/000142601226000007/0001426012-26-000007-index.htm).
- **Associated Press, Flight 15 report:** outside lead only; not used to set an assumption or probability. [Article](https://apnews.com/article/df394c1b5a0f85e11194f9ff7db9ee6b).

No later operating filing was available. The principal unresolved inputs remain the valuation-date cash balance, O4 exchange terms, terminal enterprise/mobile demand, terminal segment capital allocation, customer renewal economics and GPU replacement capex.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The Gordon formula made interest on P10 debt grow at `g`, contradicting the modeled debt roll-forward through `L × net investment`. Correct terminal debt-interest capitalization is reproduced above. | Confirmed | Yes | **Exact:** O1 $(0.87); O2 $(0.18); O3 $(0.07); O4 $(0.18); O5 +$0.17; O6 $0.00; weighted **$(0.21)** |
| R2 | Assumption | O1 earns a 12.10% terminal marginal return although 98.3% of SI revenue is unmoated compute and SI is 44.9% of EBIT. Filing evidence calls Terafab contingent and shows SI receiving 83.2% of 9M capex. Cap terminal marginal return at `r`. | Confirmed | Yes | **Estimate:** O1 $(5.08); O2–O6 $0.00; weighted **$(0.76)** |
| R3 | Assumption | O4 equals O2 only under an assumed fair intrinsic-value exchange. No exchange ratio, post-deal share count or definitive agreement exists. Retain as unresolved rather than inventing a transfer between holder groups. | Unresolved | No | Cannot be computed until definitive transaction terms establish current-SPCX-holder participation |
| R4 | Assumption | Terminal segment schedules force $37.0–$153.2bn of Connectivity revenue and $4.0–$28.0bn of SI revenue through residual lines rather than observable drivers. The current businesses exist, but primary evidence does not establish a replacement terminal amount. | Unresolved | No | Cannot be computed without an evidence-supported replacement; zeroing the residuals would not be a valid bound |
| R5 | Assumption | $62.378bn of September 30 excess assets is carried unchanged to November 15 despite guided Q4 capex and no intervening balance sheet. | Unresolved | No | **Mechanical sensitivity:** $(0.071) for each $1bn lower excess assets in every outcome and weighted value; actual signed amount cannot be established |
| R6 | Outside discrepancy | AP reports a successful upper-stage catch but booster loss on Flight 15; no retrieved primary postflight technical closeout establishes reuse or refurbishment economics. Keep as an outcome condition. | Unresolved | No | Probability and value effects cannot be computed from the available primary evidence |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $58.13 | **$52.18** |
| O2 | 21.54 | **21.36** |
| O3 | 22.33 | **22.26** |
| O4 | 21.54 | **21.36** |
| O5 | 3.75 | **3.92** |
| O6 | 0.00 | **0.00** |
| Probability-weighted | $25.05 | **$24.08** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 15% | **$52.18** |
| O2 | Terrestrial platform | 38% | **$21.36** |
| O3 | Connectivity refuge | 29% | **$22.26** |
| O4 | Tesla combination | 6% | **$21.36** |
| O5 | Capital impairment | 10% | **$3.92** |
| O6 | Financing reorganization | 2% | **$0.00** |
| **Probability-weighted** |  | **100%** | **$24.08** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 15% → 15% | $58.13 → **$57.26** |
| R1 | O2 | 38% → 38% | $21.54 → **$21.36** |
| R1 | O3 | 29% → 29% | $22.33 → **$22.26** |
| R1 | O4 | 6% → 6% | $21.54 → **$21.36** |
| R1 | O5 | 10% → 10% | $3.75 → **$3.92** |
| R1 | Weighted | 100% → 100% | $25.05 → **$24.84** |
| R2 | O1 | 15% → 15% | $57.26 → **$52.18** |
| R2 | Weighted | 100% → 100% | $24.84 → **$24.08** |