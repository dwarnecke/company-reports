# AMD — Refute stage

The corrected probability-weighted scenario value is **$157.46 per share [D/J]**, down **$22.44** from $179.90. Two corrections offset partially:

- Unsupported terminal excess returns reduce the weighted value by **$22.85 per share [D/J]**.
- Restoring $699.0 million of omitted valuation-date stub owner cash adds **$0.41 per share [D/J]**.

The independent rebuild otherwise reproduces every original outcome value, the no-fade sensitivity, the trailing baseline, owner-cash bridges, and discounting to the cent. Outcome definitions and probabilities remain unchanged.

Notation: **[F]** sourced fact; **[D]** calculation from disclosed inputs; **[J]** judgment.

## Findings

### R1 — Terminal excess returns were not sufficiently supported

AMD’s approximately 12,600 issued patents establish an existing legal barrier, but the filing does not demonstrate a measurable price, cost, retention or funding benefit from the portfolio. AMD also states that no individual patent or its expiry is material and that semiconductor cross-licensing is customary. Meanwhile, AMD identifies aggressive pricing, NVIDIA’s proprietary ecosystem, customer-developed accelerators and rapid substitution as continuing competitive threats. [AMD 2025 Form 10-K, Intellectual Property and Licensing, pp. 10–11](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, Risk Factors, pp. 44–61](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). [F]

Thus, the protected-IP barrier exists, but its classification as structurally durable quantitative support for terminal incremental returns of **45.3%, 22.1% and 11.5%** in O1–O3 was unsupported. The corrected classification is:

| Item | Bucket | Benefit | Barrier | End condition | Corrected durability |
|---|---|---|---|---|---|
| Issued patent and trade-secret portfolio | Protected IP | Prospective protection of differentiation or pricing; economic benefit remains unquantified | Issued rights, contracts and existing trade secrets | Expiry, invalidation, design-around, disclosure, cross-licensing, customer substitution or technology displacement | **Outcome-dependent**, not demonstrated structural support for perpetual excess returns |

The explicit ten-year operating paths remain because O1–O3 contain observable product and adoption conditions. For the perpetuity, incremental return on new capital is capped at `r = 9.39% [J]`. Existing operating margins are not independently reduced, making this a narrower correction than a full competitive-margin fade.

Corrected terminal calculation:

\[
\text{Terminal net investment}
=\frac{g}{r}\times\text{terminal NOPAT}
\]

\[
\text{Terminal owner cash}
=\text{terminal net income}-(1-L)\times\text{terminal net investment}
\]

| Outcome | Original terminal RONIC | Original net investment | Corrected net investment | Original owner cash | Corrected owner cash | Value before stub correction |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 45.3% | 3,914.8 | 18,869.1 | 54,979.7 | 41,677.5 | 286.51 |
| O2 | 22.1% | 4,177.5 | 9,819.5 | 26,325.2 | 21,306.5 | 149.96 |
| O3 | 11.5% | 2,950.7 | 3,622.5 | 10,393.5 | 9,795.8 | 69.03 |
| O4 | 4.7% | 1,259.7 | 1,259.7 | 1,411.3 | 1,411.3 | 11.15 |
| O5 | n/a | — | — | — | — | 0.00 |

O4’s terminal return is already below the hurdle and was not raised. O5 has no terminal value.

### R2 — Valuation-date stub owner cash was discarded

The model rolled operating invested capital and debt from September 26 through November 10, 2026, but assumed the resulting $699.0 million of owner cash was “absorbed” without recording a corresponding asset, distribution or additional reinvestment:

\[
1{,}532.5\ NI+485.8\ D\&A-407.2\ capex-770.4\ WC-245.2\ other
+103.5\ borrowing
=698.9863
\]

That assumption is unsupported. The $1.0 billion public-company investment disclosed for October changes the composition of AMD’s assets but does not, at transaction cost, destroy shareholder value. The owner-cash calculation already deducts modeled operating and other reinvestment. [AMD Q3 2026 Form 10-Q, Notes 8 and 11, pp. 15–16 and 20](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). [F/D]

The correction raises valuation-date excess assets from **$11,024.0 million to $11,722.986 million [D/J]**. `L` remains based on the latest filed balance sheet, as required. The correction adds **$0.41979 per share** to O1–O4. O5 remains zero because its unfloored value stays negative.

### R3 — The O4/O5 partition wording conflicted

The partition called O4 “irrevocable,” while its pairwise test said a later O5 balance-sheet break supersedes O4. The operational testing order already gives O5 priority, so this was a drafting inconsistency rather than an overlap in the modeled schedules.

Corrected rule: **O4 persists unless a later O5 trigger occurs; that later capital-structure break supersedes O4 and assigns the complete future to O5.**

With that correction:

- O5 is always tested first.
- O4 is tested next and persists only while no O5 event occurs.
- O1 is tested before O2.
- O3 remains the exhaustive residual.

Each representative schedule assigns to its intended outcome. O1 also satisfies O2’s raw scale condition, but cannot overlap because O2 is tested only after O1 fails.

### Rejected challenges

The period-one ramp is aggressive but not contradicted by the cited evidence. O1 and O2 are respectively 71.94% and 63.53% above the Q3 annualized revenue run rate, but management indicated more than 80% company revenue growth in fiscal 2027 and the initial OpenAI, Meta and Anthropic deployment timing falls mainly within P1. P1 is not coterminous with fiscal 2027. [AMD Q3 2026 earnings-call transcript, management discussion lines 151–160 and 196–204](https://stockanalysis.com/stocks/amd/transcripts/724028-q3-2026/); [filed AMD/OpenAI release](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189dex991.htm); [AMD Meta Form 8-K, Item 1.01](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm); [AMD/Anthropic announcement](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/). [F/J]

| Outcome | P1 revenue | Versus Q3 run rate | Operating margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 92,000.0 | +71.94% | 20.26% | 5,060.0 | 4,600.0 | 13% |
| O2 | 87,500.0 | +63.53% | 18.02% | 4,812.5 | 4,637.5 | 13% |
| O3 | 69,500.0 | +29.89% | 17.06% | 3,127.5 | 4,031.0 | 13% |
| O4 | 49,000.0 | −8.42% | 6.16% | 1,470.0 | 3,430.0 | 0% |
| O5 | 45,000.0 | −15.90% | −7.00% | 900.0 | 3,375.0 | 0% |

The latest official product announcement before valuation, dated November 10, says 6th Gen EPYC processors were generally available and shipping through OEMs, ODMs and cloud providers. It corroborates the existing CPU-fallback evidence but supplies no units, prices or incremental cash economics sufficient to change an outcome or probability. [AMD, “AMD Showcases 6th Gen AMD EPYC Processors,” News Highlights](https://ir.amd.com/news-events/press-releases/detail/1305/amd-showcases-6th-gen-amd-epyc-processors-to-lead-next-era-of-ai-and-enterprise-computing). [F]

No filing or company release published after the November 11 valuation date was available as of the retrieval time below.

## Independent recalculation

### Constants

The rate is confirmed without correction:

\[
r=0.0498+0.0441=0.0939
\]

- Treasury nominal ten-year par yield: **4.98% on November 10, 2026 [F]**, [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Implied ERP: **4.41% on November 1, 2026 [F]**, trailing 12-month adjusted-payout measure, [Aswath Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Diluted shares: **1,665.087251 million [D/J]**.
- Latest-balance-sheet excess assets: **$11,024 million [D/J]**; corrected valuation-date amount **$11,722.986 million [D/J]**.
- Debt financing share:

\[
L=\frac{7{,}125}{68{,}389+7{,}125-11{,}024}=11.0482\%
\]

### TTM baseline

The required `FY2025 + current YTD − prior YTD` reconstruction is unchanged:

| Line | FY2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 34,639 | 35,166 | 24,369 | **45,436** |
| Net income attributable to common | 4,335 | 6,108 | 2,824 | **7,619** |
| D&A | 3,004 | 2,295 | 2,253 | **3,046** |
| Capex | 1,012 | 1,845 | 782 | **2,075** |
| Working-capital investment | 2,378 | 3,631 | 1,845 | **4,164** |
| Acquisitions | 1,760 | 129 | 1,716 | **173** |
| Long-term investments | 502 | 1,082 | 432 | **1,152** |
| Debt proceeds | 2,441 | 4,726 | 2,441 | **4,726** |
| Debt repayments | 950 | 875 | 950 | **875** |

Sources: [AMD 2025 Form 10-K, statements of operations and cash flows, pp. 58 and 62–63](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 3 and 6–7](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). [F/D]

The policy owner-cash bridge is:

\[
7{,}619+3{,}046-2{,}075-4{,}164-1{,}325+3{,}851
=\mathbf{6{,}952}
\]

### Outcome bridges and balance sheets

The independently rebuilt P1 bridges are:

| Outcome | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 15,914.9 | 4,600.0 | 5,060.0 | 5,200.6 | 3,680.0 | 1,032.0 | **7,606.3** |
| O2 | 13,402.4 | 4,637.5 | 4,812.5 | 5,770.6 | 3,500.0 | 1,043.6 | **5,000.4** |
| O3 | 9,999.4 | 4,031.0 | 3,127.5 | 3,920.6 | 3,475.0 | 717.3 | **4,224.6** |
| O4 | 2,586.3 | 3,430.0 | 1,470.0 | 2,270.6 | 4,460.0 | 527.1 | **−1,657.2** |
| O5 | −3,728.3 | 3,375.0 | 900.0 | 1,270.6 | 7,600.0 | 706.6 | **−9,417.3** |

For every pre-event row:

\[
\text{Owner cash}
=NI+D\&A-capex-\Delta WC-other+net\ borrowing
\]

and

\[
IC_t=IC_{t-1}+capex-D\&A+\Delta WC+other
\]

The maximum reproduced bridge difference was below $0.000000000000000001 million, and the maximum operating-balance-sheet difference was below $0.000000000000000001 million. Net borrowing equals `L × net investment`, interest is charged on opening debt, and terminal borrowing uses the same share. No additional funding, SBC, debt or ownership correction was supported.

The original no-fade sensitivity was also reproduced exactly:

| Outcome | Reported no-fade value | Recomputed |
|---|---:|---:|
| O1 | 407.79 | 407.79 |
| O2 | 195.33 | 195.33 |
| O3 | 82.21 | 82.21 |
| O4 | 0.00 | 0.00 |
| O5 | 0.00 | 0.00 |
| Weighted | **211.87** | **211.87** |

### Outcome and probability review

The probabilities total exactly **1.00 [D]**. No supported distinct mechanism was omitted:

- Default, coercive restructuring and liquidation remain O5.
- Commitment or operating impairment without a claim break remains O4.
- Broad independent adoption, concentrated supported scale and the solvent residual remain O1, O2 and O3.
- Export controls, recessions, customer ASICs, infrastructure shortages, cyber events and regulation are cross-cutting conditions assigned by their consequences.

The O4 representative path crosses its damage-and-negative-cumulative-owner-cash trigger during the early loss period. O5 triggers its capital-structure condition in P2. O1, O2 and O3 respectively pass the prioritized O1 test, the O2-after-O1-failure test and the residual test.

## Limitations retained

- Product-level accelerator units, ASPs, gross profit, customer incentives and capital employed remain undisclosed.
- Patent expiry distribution and the economic contribution of particular protected inventions are unavailable.
- The $699.0 million stub correction assumes the estimated owner cash remains an asset at cost; a valuation-date balance sheet is unavailable.
- Capitalized internally generated R&D is absent from reported invested capital, so accounting ROIC is not an independent measure of economic RONIC. This does not change owner cash because R&D is already expensed.
- O5 common recovery remains a zero judgment; asset realizability under an actual restructuring cannot presently be established.
- Probabilities remain subjective judgments and were not changed merely because corrected values changed.

All cited web and filing sources were retrieved **November 11, 2026 at 01:15 CST**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | AMD’s issued IP establishes a barrier, but no sourced evidence maps it to the benefit necessary to support O1–O3 terminal RONIC of 45.3%, 22.1% and 11.5%. AMD says no individual patent is material and identifies cross-licensing, aggressive pricing, NVIDIA’s ecosystem and customer ASICs as erosion channels. Reclassify durability as outcome-dependent and cap stable incremental RONIC at `r`. | Partly confirmed | Yes | O1 **−$50.96**, O2 **−$19.23**, O3 **−$2.12**, O4 **$0.00**, O5 **$0.00**; weighted **−$22.85** — estimates |
| R2 | Assumption | The model rolled operating capital and debt through the pre-valuation stub but discarded $698.986 million of owner cash without a balancing asset, distribution or reinvestment. Restore it to valuation-date excess assets; the disclosed October investment changes asset composition, not value at transaction cost. | Confirmed | Yes | O1–O4 **+$0.42 each**; O5 **$0.00** because the floor still binds; weighted **+$0.41** — estimates |
| R3 | Assumption | O4 was called irrevocable although the pairwise rule said a later O5 supersedes it. Amend O4 to persist only until a later O5 event. Priority makes the partition exclusive and the O3 residual makes it exhaustive. | Confirmed | Yes | O1–O5 and weighted value **$0.00**; text-only correction |
| R4 | Assumption | Challenge to the P1 revenue ramp: O1/O2 are 71.94%/63.53% above the Q3 run rate, but management’s >80% FY2027 statement and signed initial deployments support retaining the conditional paths. P1 and fiscal 2027 are not coterminous. | Rejected | No | O1–O5 and weighted value **$0.00**; no correction supported |
| R5 | Calculation error | Independent decimal reconstruction of the TTM baseline, owner-cash bridges, operating balance sheets, discount factors, terminal values, equity floors and no-fade sensitivity matches the model to the cent. No additional arithmetic error was reproduced. | Rejected | No | O1–O5 and weighted value **$0.00** |

## Workings

Values below recompute the original model on its original assumptions, before R1 and R2.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Broad platform | 337.47 | **337.47** |
| O2 Concentrated scale | 169.19 | **169.19** |
| O3 Core fallback | 71.15 | **71.15** |
| O4 Operating retrenchment | 11.15 | **11.15** |
| O5 Balance-sheet break | 0.00 | **0.00** |
| Probability-weighted | 179.90 | **179.90** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad platform | 30% | **$286.93** |
| O2 | Concentrated scale | 37% | **$150.38** |
| O3 | Core fallback | 21% | **$69.45** |
| O4 | Operating retrenchment | 10% | **$11.57** |
| O5 | Balance-sheet break | 2% | **$0.00** |
| W | Probability-weighted scenario value | 100% | **$157.46** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 30% → 30% | $337.47 → **$286.51** |
| R1 | O2 | 37% → 37% | $169.19 → **$149.96** |
| R1 | O3 | 21% → 21% | $71.15 → **$69.03** |
| R1 | W | 100% → 100% | $179.90 → **$157.05** |
| R2 | O1 | 30% → 30% | $286.51 → **$286.93** |
| R2 | O2 | 37% → 37% | $149.96 → **$150.38** |
| R2 | O3 | 21% → 21% | $69.03 → **$69.45** |
| R2 | O4 | 10% → 10% | $11.15 → **$11.57** |
| R2 | O5 | 2% → 2% | $0.00 → **$0.00** |
| R2 | W | 100% → 100% | $157.05 → **$157.46** |
| R3 | All | Unchanged | Unchanged; partition wording only |