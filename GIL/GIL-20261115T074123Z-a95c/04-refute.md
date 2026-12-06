# GIL — Refutation and corrected model

The original DCF arithmetic reproduces exactly, but three supported corrections reduce the probability-weighted scenario value from **$39.21 to $36.63 per share**:

- Recurring receivables-program costs and lease interest were omitted from forecast net income: **-$2.68 weighted per share**.
- A separately reported $46.712 million asset held for sale was omitted from equity value: **+$0.24 weighted per share**.
- O3 assumes persistent underutilization—the stated end condition of the manufacturing moat—but still earns a 16.46% terminal return on new capital. Capping that return at `r` reduces weighted value by **$0.13 per share**.

Probabilities and outcome definitions remain unchanged.

Valuation date: **November 15, 2026**. Security: **Gildan Activewear Inc. common shares**, listed on the NYSE and TSX as **GIL**.

## Findings

### R1 — Net income omitted two recurring expenses

The forecast subtracts interest on accounting debt but no other financial expense. Gildan’s nine-month financial-expense note separately reports:

- $158.667 million of debt interest;
- $26.887 million of discounts on receivables sold under purchase agreements; and
- $11.593 million of lease-interest accretion.

The model forecast only the first category. The receivables discount was not inside the modeled operating margins, while lease principal—not lease interest—was included in other reinvestment. Both omitted costs therefore overstated net income and owner cash. This is a confirmed formula omission. [Gildan, *Q3 2026 Condensed Interim Consolidated Financial Statements*, Note 9(b), p.61, lines 558–574](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm) (retrieved 2026-11-15 02:45 CST).

Correction inputs:

| Input | Reported 9M 2026 amount | Derived percentage of $4,215.067m revenue |
|---|---:|---:|
| Receivables-sale discount | $26.887m F | 0.6379% D |
| Lease-interest accretion | $11.593m F | 0.2750% D |
| Total omitted recurring cost | $38.480m F | **0.9129% D** |

For O1–O5, the correction reduces operating income by the receivables discount, reduces pretax income by lease interest, and recomputes tax. The estimate excludes $8.999 million of bank and other charges because the filing says those were principally standby fees and the model’s debt-rate assumptions may already capture some facility cost.

### R2 — $46.712 million asset held for sale omitted

The September balance sheet reports **$46.712 million of “assets held for sale – other”**, separately from HAA’s discontinued-operation assets. It was excluded from operating invested capital, but the model also omitted it from separately valued assets and forecast no sale proceeds. The same filing shows $47.1 million transferred out of PP&E into assets held for sale. [Gildan, *Q3 2026 Condensed Interim Consolidated Financial Statements*, statement of financial position, p.49, lines 14–30; MD&A PP&E roll-forward, p.22, lines 773–789](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm) (retrieved 2026-11-15 02:45 CST).

I add its reported amount to O1–O5 equity value. It is not added to O6 because that outcome assumes no residual common recovery; the asset would first be available to creditors.

Corrected separately valued assets are therefore:

- Excess cash: $49.908 million J/D.
- Other asset held for sale: $46.712 million F.
- Total for going-concern outcomes: **$96.620 million**.

### R3 — O3’s terminal moat assumption contradicts its mechanism

The installed manufacturing system remains a present cost-advantage moat: Gildan owns a large vertically integrated production network, says it has invested substantial capital and operating skill in that network, and identifies lower costs, process control and shorter cycles as its benefit. That supports O1 and O2 and can support O4/O5 after their modeled repairs. [Gildan, *2025 Annual Information Form*, Business Overview and Strategy, pp.11–15, lines 249–263 and 358–380](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit993-annualinformati.htm) (retrieved 2026-11-15 02:45 CST).

Its durability should, however, be **outcome-dependent**, not unconditionally structural. Research named persistent underutilization as an end condition. O3 expressly assumes a lasting channel contraction, materially sub-pro-forma revenue and lower utilization. The model nevertheless used the manufacturing moat to support a 16.46% terminal return on new capital in O3.

Correction:

- Corrected O3 terminal NOPAT: $633.029 million D.
- Reinvestment required for `RONIC = g / reinvestment rate = r`:  
  `$633.029m × 2.00% / 9.56% = $132.516m`.
- Previously modeled terminal net investment: $80.317 million.
- Additional terminal reinvestment: **$52.200 million**.
- Debt-funded share at `L = 49.8181%`: $26.005 million.
- Terminal owner cash falls from $400.085 million to **$373.890 million**.
- Present-value effect: **-$139.050 million, or -$0.744 per O3 share**.

This correction does not change O3’s probability or operating path.

### R4 — Receivables funding capacity is unresolved

At September 27, Gildan serviced $875.9 million of sold receivables under programs capped at $975 million and $150 million. The first agreement expires June 15, 2027 subject to extension; the second is terminable on 90 days’ notice. [Gildan, *Q3 2026 Condensed Interim Consolidated Financial Statements*, Note 5, p.57, lines 413–424](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm) (retrieved 2026-11-15 02:45 CST).

Derived current position:

- Gross recognized receivables: $1,023.380 million.
- Sold receivables: $875.900 million.
- Program-funded share of the combined amount: **46.12%**.
- Current capacity utilization: **77.86%**.

The model’s net-working-capital ratios implicitly allow this funding to scale but do not state the funded share. If sold receivables remained proportional to revenue and capacity stayed at $1.125 billion, only O1 would exceed capacity, with a $163.208 million terminal shortfall and an estimated **-$0.65 O1 / -$0.14 weighted** effect. This is not applied because the agreements can be extended or resized and no future capacity is disclosed.

### R5 — Minimum cash remains a judgment

No filing identifies $200 million as Gildan’s minimum operating cash requirement. The research judgment is reasonable relative to operating scale and historical balances, but not verifiable.

If the entire $249.908 million balance were required operationally, the currently added $49.908 million excess would disappear, reducing O1–O5 by **$0.27 each** and weighted value by **$0.26**. This is an unapplied bound, not evidence that the existing judgment is wrong. [Gildan, *Q3 2026 Condensed Interim Consolidated Financial Statements*, statement of financial position, p.49, lines 11–31](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm) (retrieved 2026-11-15 02:45 CST).

### R6 — O6’s zero common recovery is unsupported but not disprovable

Zero recovery is a labeled distress judgment, not a sourced fact. The filing provides book assets and liabilities but no liquidation appraisal, asset-level liens, distressed sale values or priority waterfall sufficient to estimate common recovery. Applying book equity would be inappropriate because goodwill, acquired intangibles, inventory and receivables could suffer large distress discounts.

The finding remains unresolved and is not applied. Its effect cannot be computed from the available evidence.

## Corrections

### Constants and capital structure

The common hurdle remains correct:

`r = 5.15% + 4.41% = 9.56%`.

The 5.15% input is Treasury’s nominal ten-year par yield on November 13, 2026, the latest trading day before valuation. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, table heading and November 13 row, lines 562–568 and 786–800](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) (retrieved 2026-11-15 02:45 CST). The 4.41% input is Damodaran’s November 1, 2026 trailing-twelve-month adjusted-payout implied ERP. [Aswath Damodaran, *Equity Risk Premiums*, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) (retrieved 2026-11-15 02:45 CST).

Other verified constants:

| Constant | Value | Status |
|---|---:|---|
| Diluted shares | 186.837581m | D: 185.203126m common + 0.027999m options + 1.606456m dilutive Treasury RSUs |
| Opening operating NWC | $2,135.656m | D |
| Opening net long operating assets | $4,651.391m | D |
| Minimum operating cash | $200.000m | J |
| Opening invested capital | $6,987.047m | D |
| Debt after October 30 repayment | $3,480.813m | D |
| `L = debt / invested capital` | 49.8181% | D |
| Going-concern separately valued assets | $96.620m | $49.908m excess cash J/D + $46.712m held-for-sale asset F |

The share inputs are reported as of November 2, 2026. [Gildan, *Q3 2026 MD&A*, Outstanding Share Data, p.32, lines 1121–1124](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm) (retrieved 2026-11-15 02:45 CST). Reported September debt was $3,980.813 million, and the company repaid $500 million on October 30. [Gildan, *Q3 2026 MD&A*, debt table and Note 6, pp.28–30, lines 975–1007 and 1047–1060](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm) (retrieved 2026-11-15 02:45 CST).

### Independently rederived trailing baseline

USD millions. TTM equals FY2025 plus 9M2026 less 9M2025.

| Line | FY2025 F | 9M2026 F | 9M2025 F | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 3,619.236 | 4,215.067 | 2,540.743 | **5,293.560** |
| Total net income | 398.879 | 143.626 | 342.766 | **199.739** |
| Continuing net income | 393.935 | 288.474 | 342.766 | **339.643** |
| D&A | 147.566 | 179.007 | 105.072 | **221.501** |
| Capex | 113.807 | 78.495 | 81.885 | **110.417** |
| Working-capital investment | 11.177 | (100.459) | 229.504 | **(318.786)** |

The inputs reproduce from Gildan’s [2025 audited earnings and cash-flow statements, pp.77–80, lines 229–243 and 333–364](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/gil-20251228_d2.htm) and [Q3 2026 cash-flow statement, pp.51–52, lines 186–225](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm) (both retrieved 2026-11-15 02:45 CST).

Mechanical pre-borrowing bridges:

- Total-company:  
  `$199.739 + $221.501 − $110.417 − (−$318.786) = $629.609 million`.
- Continuing-income substitution:  
  `$339.643 + $221.501 − $110.417 − (−$318.786) = $769.513 million`.

Neither is normalized owner cash. Cash flows are not split between continuing and discontinued operations; the period also contains acquisition financing, HAA impairment, restructuring, tariff refunds, purchase-accounting effects and an unusually large working-capital release.

### Period-one and timing tests

The remaining guided fourth-quarter receipt was independently recomputed as:

`($5,450.0m FY2026 midpoint − $4,215.1m nine-month revenue) × 42 / 91 = $569.954m`.

Period one covers November 16, 2026 through November 15, 2027. The 42/91-day convention is correct.

Q3 annualized revenue was $5,866.596 million. Management’s normalized operating run rate was approximately 20.75%, derived from a 37% normalized gross margin less $238.4 million adjusted SG&A; current guidance is $5.4–$5.5 billion revenue, approximately 20% adjusted operating margin, capex near 3% and tax near 16%. [Gildan, *Q3 2026 Earnings Call*, pp.4–5, lines 167–228](https://gildancorp.com/media/uploads/events/event/transcript/bf26q3_transcript.pdf) (retrieved 2026-11-15 02:45 CST).

| Outcome | P1 revenue | Versus Q3 annualized | Versus FY2026 guide midpoint | Operating margin | Capex/revenue | D&A/revenue | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 5,600 | (4.54%) | +2.75% | 20.0% | 4.0% | 4.1% | 16% |
| O2 | 5,400 | (7.95%) | (0.92%) | 18.5% | 3.5% | 4.1% | 16% |
| O3 | 5,050 | (13.92%) | (7.34%) | 15.0% | 3.0% | 4.1% | 16% |
| O4 | 4,900 | (16.48%) | (10.09%) | 10.0% | 3.0% | 4.2% | 16% |
| O5 | 4,650 | (20.74%) | (14.68%) | 5.0% | 2.5% | 4.2% | 18% |
| O6 | 4,400 | (25.00%) | (19.27%) | 0.0% | 1.5% | 4.0% | 0% |

O1 is 2.75% above the FY2026 guide midpoint, but period one contains most of FY2027 and management has issued no FY2027 guidance. O3–O6’s departures exceeding 10% from the run rate are conditions of their distinct contraction, integration, control and restructuring mechanisms. No unsupported arithmetic override was found.

### Schedule, balance-sheet and fade tests

The independent schedule rebuild found:

- Every annual owner-cash bridge adds exactly.
- Every debt roll-forward equals opening debt plus net borrowing.
- Every invested-capital roll-forward equals minimum cash plus operating NWC plus net long assets.
- Maximum residual for all three tests in all periods: **$0.000000 million**.
- Discount factors rebuilt by repeated decimal multiplication reproduce every modeled value.
- Probabilities total exactly **1.000000**.
- O6 reproduces $0 after the equity floor and **-$3.435641** per share before the floor.

The pre-fade sensitivities also reproduce:

| Outcome | Modeled pre-fade value | Independent recomputation |
|---|---:|---:|
| O1 | $70.001425 | $70.001425 |
| O2 | $46.678075 | $46.678075 |
| O3 | $24.174883 | $24.174883 |
| O4 | $13.232884 | $13.232884 |
| O5 | $1.976204 | $1.976204 |

### Corrected terminal owner-cash bridges

USD millions. O3 includes R3’s additional terminal reinvestment.

| Outcome | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Terminal RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,150.398 | 296.572 | (304.587) | (50.293) | (80.154) | 68.980 | **1,080.915** | 19.81% |
| O2 | 734.652 | 240.866 | (240.866) | (43.399) | (65.099) | 54.052 | **680.206** | 17.28% |
| O3 | 440.389 | 202.675 | (192.008) | (37.649) | (105.535) | 66.017 | **373.890** | **9.56%** |
| O4 | 416.386 | 206.259 | (200.831) | (39.379) | (54.279) | 43.954 | **372.111** | 14.31% |
| O5 | 321.429 | 185.643 | (180.757) | (36.401) | (48.853) | 40.038 | **281.098** | 13.15% |

### Corrected valuation reconciliation

| Step | Weighted per-share value |
|---|---:|
| Original model, independently reproduced | $39.207448 |
| R1: recurring financial costs | (2.683849) |
| R2: asset held for sale | +0.242514 |
| R3: O3 terminal moat ends | (0.133962) |
| **Corrected weighted scenario value** | **$36.632151** |

Corrected PV components, USD millions:

| Outcome | Explicit-period PV | Terminal PV | Excess cash and held-for-sale asset | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 5,640.014 | 5,737.853 | 96.620 | 11,474.487 | **$61.41** |
| O2 | 4,096.348 | 3,610.756 | 96.620 | 7,803.724 | **$41.77** |
| O3 | 2,368.933 | 1,984.731 | 96.620 | 4,450.284 | **$23.82** |
| O4 | 1,248.762 | 1,975.288 | 96.620 | 3,320.670 | **$17.77** |
| O5 | (15.949) | 1,492.163 | 96.620 | 1,572.834 | **$8.42** |
| O6 | Event mechanism | — | — | Equity floor binds | **$0.00** |

### Outcome and outside-evidence review

The outcomes remain mutually exclusive:

- O3 excludes integration and control failures.
- O4 and O5 assume financing remains available; otherwise the path transfers to O6.
- O6 is the absorbing financing/restructuring tail.
- O1 and O2 require no material O4–O6 event.

The probability rationales contain both supporting and contrary evidence, and no sourced post-model evidence warrants a probability change. The latest EDGAR filing available at the valuation date was the November 5 Q3 6-K. [SEC, *Gildan Form 6-K Filing Detail*, accession 0001061894-26-000027](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/0001061894-26-000027-index.htm) (retrieved 2026-11-15 02:45 CST). Gildan’s news page likewise showed no company announcement after November 5 through the valuation time. No market quote, analyst target, consensus estimate or reverse DCF entered any judgment.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model subtracts debt interest but omits recurring receivables-sale discounts and lease-interest accretion. Note 9(b) reports $26.887m and $11.593m for 9M2026. Correct by forecasting 0.6379% of revenue in operating expense and 0.2750% below operating income, then recomputing tax. | Confirmed | Yes | Estimate: O1 **-$3.38**; O2 **-$2.84**; O3 **-$2.35**; O4 **-$2.34**; O5 **-$2.17**; O6 $0; weighted **-$2.68**. |
| R2 | Calculation error | The $46.712m “assets held for sale – other” balance was excluded from both operating assets and separately valued assets. Add it at the filing amount to going-concern equity value. | Confirmed | Yes | Estimate at carrying amount: O1–O5 **+$0.25 each**; O6 $0; weighted **+$0.24**. |
| R3 | Assumption | O3’s persistent lower utilization meets the stated end condition of the only moat used to justify terminal excess returns, yet O3 terminal RONIC was 16.46%. Reclassify moat durability as outcome-dependent and cap O3 terminal RONIC at `r = 9.56%`. | Confirmed | Yes | Estimate: O3 **-$0.74**; O1/O2/O4/O5/O6 $0; weighted **-$0.13**. |
| R4 | Assumption | Sold receivables were $875.9m against $1.125bn current program capacity, but the model did not state the funded share or cap. Future extensions and capacity are undisclosed. | Unresolved | No | Fixed-current-capacity estimate: O1 **-$0.65**; other outcomes $0; weighted **-$0.14**. Not combined with corrected value. |
| R5 | Assumption | The $200m minimum operating cash balance is a labeled judgment; no contractual minimum is disclosed. | Unresolved | No | Bound if all cash is operational: O1–O5 **-$0.27 each**; O6 $0; weighted **-$0.26**. Not combined with corrected value. |
| R6 | Assumption | O6’s zero common recovery lacks a liquidation appraisal or claims waterfall. Book amounts cannot establish distress recovery. | Unresolved | No | Cannot be computed: asset-level recovery rates, liens, restructuring costs and claim priorities are missing. |

## Workings

The table compares the original model with an independent rebuild before applying findings.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $64.546556 | $64.546556 |
| O2 | $44.358534 | $44.358534 |
| O3 | $26.661367 | $26.661367 |
| O4 | $19.860557 | $19.860557 |
| O5 | $10.338147 | $10.338147 |
| O6 | $0.000000 | $0.000000 |
| Probability-weighted | $39.207448 | $39.207448 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform conversion | 22% | **$61.41** |
| O2 | Cost-led plateau | 39% | **$41.77** |
| O3 | Channel contraction | 18% | **$23.82** |
| O4 | Integration fracture | 11% | **$17.77** |
| O5 | Control remediation | 7% | **$8.42** |
| O6 | Creditor restructuring | 3% | **$0.00** |
| — | Probability-weighted scenario value | 100% | **$36.63** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 22% → 22% | $64.55 → $61.16 |
| R1 | O2 | 39% → 39% | $44.36 → $41.52 |
| R1 | O3 | 18% → 18% | $26.66 → $24.31 |
| R1 | O4 | 11% → 11% | $19.86 → $17.52 |
| R1 | O5 | 7% → 7% | $10.34 → $8.17 |
| R2 | O1 | 22% → 22% | $61.16 → $61.41 |
| R2 | O2 | 39% → 39% | $41.52 → $41.77 |
| R2 | O3 | 18% → 18% | $24.31 → $24.56 |
| R2 | O4 | 11% → 11% | $17.52 → $17.77 |
| R2 | O5 | 7% → 7% | $8.17 → $8.42 |
| R3 | O3 | 18% → 18% | $24.56 → $23.82 |