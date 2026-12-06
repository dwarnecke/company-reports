# NTLA refutation

## Findings

The model’s operating assumptions remain highly uncertain, but most of its internal arithmetic holds. Two tax assets were omitted despite being usable within the model’s profitable outcomes. Correcting them raises probability-weighted value from **$16.57 to $17.02 per share**. Probabilities and outcome definitions remain unchanged.

Figures are USD millions except per-share amounts. **[S]** denotes sourced, **[D]** derived and **[J]** judgment. Calculations are reproduced in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261124T201938Z-9439/workings/04-refute-recompute.ps1>).

### Outcomes and probabilities

The five outcomes remain causally distinct:

- O1 requires commercially protected success by both lead products.
- O2 requires a protected HAE franchise but no durable nex-z franchise.
- O3 requires lonvo approval without an economically effective moat.
- O4 requires lonvo failure but later nex-z success.
- O5 requires neither lead program to support financeable economics.

O3 and O5 are not merely different severities of the same result: O3 retains an operating product and going concern, while O5 is caused by loss of financeability and is valued as a creditor-constrained exit. O2 and O4 depend on different assets failing. The probabilities sum to exactly 1.00. The latest filing separately identifies lonvo approval and launch risk, nex trial and safety risk, and financing/covenant risk, supporting this separation. [S3]

The valuation and retrieval dates are both November 24, 2026. Consequently, there was no later calendar period in which a post-valuation filing or release could have appeared. The SEC and company filing histories were checked through that cutoff. [S9]

### Moats

One wording correction is necessary. The model’s O1 persistence description included the commercial network as protection. Intellia had deployed a field organization and was engaging treatment centers and payers, but it still had no product customers, switching evidence or recurring installed base. That organization was a launch asset, not demonstrated customer captivity at the valuation date. It is removed as an independent moat. [S3]

This does not change `R`:

- FDA reference-product exclusivity can prevent effectiveness of a biosimilar approval until 12 years after first licensure. A hypothetical lonvo approval in P1 therefore extends into approximately P13, and nex approval in P4 or P5 into approximately P16 or P17. [S5]
- Intellia states that potential product-candidate patents, if issued, would expire no earlier than 2037, just beyond P10. Its foundational freedom to operate remains contested. [S4]
- These barriers protect the product streams that supply substantially all P10 revenue in O1, O2 and O4. They do not block different HAE or ATTR drugs.

Thus, product-specific legal and regulatory protection passes the stage’s “past period 10” test in O1, O2 and O4. It remains outcome-dependent and time-boxed rather than structural. O3 correctly uses `R = r`.

The 16.95% return benchmark is the January 2026 U.S. pharmaceutical sector’s lease-and-R&D-adjusted after-tax ROIC. It is an industry benchmark rather than evidence that Intellia has already earned that return, but it meets the model rule once the outcome-specific moat gate is passed. [S6]

### Baseline and arithmetic reconstruction

The independently rebuilt TTM baseline matched research:

| Line | Recomputed TTM [D] |
|---|---:|
| Revenue | $52.887 |
| Operating income | $(434.327) |
| Net income | $(426.136) |
| D&A | $8.587 |
| Capex | $2.902 |
| Working-capital investment | $31.439 |
| SBC | $62.689 |
| Cash from operations | $(355.174) |

These are FY2025 plus 9M2026 less 9M2025, using the audited 2025 statements and September 2026 interim statements. [S3][S4]

The discount rate also holds:

- November 24, 2026 nominal ten-year Treasury par yield: **4.91% [S]**. [S1]
- November 1, 2026 trailing-twelve-month adjusted-payout implied U.S. ERP: **4.41% [S]**. [S2]
- `r = 0.0491 + 0.0441 = 0.0932`, or **9.32% [D]**, with no rounding between components.

The decimal/repeated-multiplication check returned `100 / 1.10 = 90.9090909091`.

The independent owner-cash-flow and terminal audit was:

| ID | P1 owner cash flow | PV P1–P10 | P11 NOPAT | `g/R` | P11 net investment | P11 owner cash flow | PV terminal | Maximum balance-sheet difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $(463.776) | $1,224.352 | $947.348 | 23.83% | $225.799 | $735.793 | $5,716.439 | $0.000000 |
| O2 | $(463.776) | $48.915 | $127.951 | 23.83% | $30.497 | $93.427 | $725.844 | $0.000000 |
| O3 | $(455.319) | $(862.369) | $12.816 | 43.35% | $5.555 | $1.669 | $12.963 | $0.000000 |
| O4 | $(518.212) | $(988.948) | $661.485 | 23.83% | $157.664 | $512.441 | $3,981.199 | $0.000000 |

Every P11 net-investment figure equals `(4.04% / R) × P11 NOPAT`; none uses balance-sheet ROIC. Discounting is at period end, terminal value is discounted ten periods, SBC remains an expense, and every operating balance sheet balances.

O5 also reproduced: `$154.800` recoverable assets less `$291.097` claims and wind-down costs gives `-$136.297` at P2, `-$114.048` present value and `-$0.78` per share unfloored, hence zero after the equity floor.

### Period 1, fade and persistence

The P1 cost assumptions do not contradict the latest run rate. Q3 annualized collaboration revenue, R&D and G&A were approximately `$28.7m`, `$333.4m` and `$184.6m`; O1/O2 use `$35m`, `$325m` and `$190m`. The company planned a Q1 2027 lonvo launch, so some P1 product activity is temporally possible. The 40 modeled treatments remain a judgment because management supplied no unit guidance. [S3]

The terminal margins remain within their cited benchmarks:

- O1 30.16% and O4 30.26% are close to the 29.54% pharmaceutical benchmark.
- O2 at 25.04% is below that benchmark.
- O3 at 12.00% lies between biotechnology’s 8.97% and pharmaceuticals’ 29.54%.

Holding P7 ratios for O1–O3 and P8 ratios for O4 reproduced the model’s original fade sensitivities. No fade formula error was found. [S6]

## Corrections

### R1 — federal tax credits

The model explicitly excluded **$175.5 million of federal tax-credit carryforwards [S]**, although the 2025 filing says they begin expiring only in 2034 and the later Section 382/383 assessment through December 2025 found no material limitation to the company’s tax attributes. A full GAAP valuation allowance reflects current uncertainty about attaining taxable income; it does not justify ignoring credits inside an outcome that assumes taxable profits. [S3][S4]

The correction is deliberately narrower than the reported asset:

- Only the 21% federal component of the model’s 25% blended tax rate can be offset.
- Credits are used only through P7, ending in 2033, before the first disclosed possible expiration.
- No benefit is assigned to remaining credits after P7 or to credits generated during 2026.
- NOL usage is unchanged because credits apply after the NOL deduction.

| ID | Credits used before 2034 [D] | PV added [D] | Per-share addition [D] |
|---|---:|---:|---:|
| O1 | $65.036 | $38.299 | $0.2611 |
| O2 | $38.751 | $24.217 | $0.1651 |
| O3 | $0.000 | $0.000 | $0.0000 |
| O4 | $1.820 | $0.975 | $0.0067 |

Probability-weighted effect: **+$0.1110 per share [D]**.

### R2 — residual federal NOLs

The original terminal values immediately charged the full 25% mature tax rate while discarding P10 NOL balances of `$1,260.2m` in O2, `$2,693.6m` in O3 and `$2,290.2m` in O4.

Intellia reported `$1,671.3m` of federal NOLs at December 2025. Of that amount, `$1,634.4m` generated after 2017 carries forward indefinitely and is generally limited to 80% of taxable income. The September 2026 filing says the completed Section 382 assessment through December 2025 did not produce a material limitation, although future ownership changes could. [S3][S4]

The sustainable terminal value continues to use the full 25% tax rate. A separate finite federal shield is added:

`annual shield = 21% × min(remaining federal NOL, 80% × terminal pretax income)`

Terminal pretax income grows at 4.04%, and each shield is discounted from its actual period at the applicable sensitivity rate.

For O3, `$36.9m` of pre-2018 NOL that begins expiring in 2034 is removed because O3 does not generate enough taxable income before then. The undisclosed state-NOL vintage schedule begins expiring in 2034, so no post-P10 state shield is counted.

| ID | Corrected residual federal NOL [D] | PV of finite shield [D] | Last modeled use | Per-share addition [D] |
|---|---:|---:|---:|---:|
| O1 | $0.0 | $0.000 | — | $0.0000 |
| O2 | $1,260.2 | $71.461 | P19 | $0.4873 |
| O3 | $2,656.7 | $11.163 | P81 | $0.0761 unfloored; no floored value |
| O4 | $2,290.2 | $163.769 | P14 | $1.1167 |

Probability-weighted effect after the equity floor: **+$0.3380 per share [D]**.

### Value bridge

| Step | Probability-weighted value |
|---|---:|
| Model | $16.5680 |
| Federal credits | +$0.1110 |
| Finite federal NOL shields | +$0.3380 |
| Corrected | **$17.0170** |

### Remaining limitations

These uncertainties did not support further corrections:

- Lonvo and nex prices, gross-to-net deductions, treatment volumes, manufacturing costs and commercial margins remain judgments; no reported commercial history can settle them.
- The `$63.3m` post-quarter burn adjustment is an estimate because no November 24 balance sheet exists.
- The denominator combines the October 30 basic share count with September 30 unvested RSUs. Any RSUs vesting between those dates could create minor overlap, but the amount cannot be established from the filing.
- The model does not add 2026 taxable losses, new tax credits or the `$517.2m` of unamortized domestic Section 174 costs. Their tax timing cannot be reconstructed from public statements, so the corrections use only disclosed 2025 attributes.
- Future Section 382/383 ownership changes could restrict tax attributes. The stage’s constant-share convention reduces but does not eliminate that risk.
- O3 and O4 require owner funding far beyond reported liquidity. Holding shares constant and charging shortfalls at `r` is the required convention, not a forecast of how financing would occur.
- Legal and regulatory moats do not prevent different therapies from competing, and the one-time products deplete prevalent patient pools. These risks remain within the outcome definitions, unit paths and probabilities.
- Terminal value remains dominant, particularly in O1 and O4. The corrections do not reduce sensitivity to adoption, margins or terminal persistence.

## Sources

All sources were retrieved November 24, 2026.

- **[S1] U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: November 24, 2026 row, 10-year column, 4.91%.
- **[S2] Aswath Damodaran, NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Equity Risk Premiums,” November 1, 2026 trailing-twelve-month adjusted-payout ERP, 4.41%.
- **[S3] Intellia Therapeutics, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), filed November 5, 2026.** Exact locations: financial statements pp.3–6; Note 8, investments; Note 10, debt, pp.13–15; Note 11, SBC, pp.15–17; Item 2 pp.23–25, PDUFA, launch and program status; liquidity pp.30–32; Section 382/383 disclosure p.79.
- **[S4] Intellia Therapeutics, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), filed February 26, 2026.** Exact locations: Business—intellectual property, potential product claims expiring no earlier than 2037; Note 7, Income Taxes, pp. F-17–F-19, 21% federal rate, `$175.5m` federal credits, `$1,671.3m` federal NOL, `$1,634.4m` indefinite post-2017 NOL, 80% limit, expirations and valuation allowance.
- **[S5] FDA, [Purple Book background and reference-product exclusivity](https://www.fda.gov/drugs/biosimilars/background-information-list-licensed-biological-products-reference-product-exclusivity-and).** Exact location: “What is reference product exclusivity?”—four-year filing bar and 12-year effective-approval bar under PHS Act §351(k)(7).
- **[S6] Aswath Damodaran, NYU Stern, January 2026 U.S. sector data, [Operating and Net Margins](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html) and [Return on Capital](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).** Exact locations: Drugs (Biotechnology) and Drugs (Pharmaceutical) rows; 8.97%/29.54% unadjusted operating margins and 16.95% pharmaceutical lease-and-R&D-adjusted after-tax ROIC.
- **[S7] Federal Reserve, [September 16, 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).** Exact location: Table 1, longer-run median real GDP growth and PCE inflation, both 2.0%.
- **[S9] SEC, [Intellia EDGAR company filing history](https://www.sec.gov/edgar/browse/?CIK=1652130&owner=exclude).** Exact location: company filing history through the November 24, 2026 cutoff.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The model excluded `$175.5m` of federal tax-credit carryforwards despite profitable outcomes occurring before credits begin expiring in 2034. [S3][S4] | Confirmed—applied | +$0.11 |
| R2 | Assumption | The model discarded residual federal NOLs after P10 even though post-2017 NOLs carry indefinitely and the latest Section 382/383 study found no material limitation through 2025. [S3][S4] | Partly confirmed—applied conservatively | +$0.34 |
| R3 | Assumption | The model’s commercial-network moat wording exceeded the evidence because deployment does not establish customer captivity; product-specific regulatory/IP protection independently passes the `R` gate. [S3][S4][S5] | Partly confirmed—applied | +$0.00 |
| R4 | Calculation error | Independent reconstruction found no error in the TTM bridge, owner cash flows, discounting, terminal formula, recovery arithmetic, probability sum or balance-sheet totals. [S1]–[S4]; refutation script | Rejected | $0.00 |
| R5 | Assumption | The objection that the outcomes double-count tails is not supported: they separate dual success, asset-specific failure, moat failure and loss of financeability. [S3] | Rejected | $0.00 |
| R6 | Assumption | The objection that terminal margins and `R` lack benchmarks is not supported; margins bracket the cited sectors and 16.95% is the cited moat-case pharmaceutical benchmark. [S6] | Rejected | $0.00 |
| R7 | Assumption | The objection that P1 contradicts guidance is not supported; its costs track Q3 run rates and a Q1 2027 launch was planned, though 40 treatments remain a judgment. [S3] | Rejected | $0.00 |

## Workings

This compares the published model with the independent reconstruction before applying R1–R3.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $50.46 | $50.46 |
| O2 | $8.42 | $8.42 |
| O3 | $0.00 (`-$2.66` unfloored) | $0.00 (`-$2.66` unfloored) |
| O4 | $23.54 | $23.54 |
| O5 | $0.00 (`-$0.78` unfloored) | $0.00 (`-$0.78` unfloored) |

## Sensitivities

These include both tax corrections. Values remain floored at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $65.39 | $40.80 | $49.49 | $41.75 |
| O2 | $11.12 | $7.64 | $8.92 | $9.40 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $34.50 | $18.12 | $23.79 | $14.59 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 0.20 | $50.72 |
| O2 | HAE franchise | 0.35 | $9.07 |
| O3 | Unprotected niche | 0.20 | $0.00 |
| O4 | ATTR pivot | 0.15 | $24.66 |
| O5 | Restructuring exit | 0.10 | $0.00 |
| PW | Probability-weighted value | 1.00 | **$17.02** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| R1 | O1 | 0.20 -> 0.20 | $50.46 -> $50.72 |
| R1 | O2 | 0.35 -> 0.35 | $8.42 -> $8.58 |
| R1 | O4 | 0.15 -> 0.15 | $23.54 -> $23.54 (`+$0.0067` unrounded) |
| R2 | O2 | 0.35 -> 0.35 | $8.58 -> $9.07 |
| R2 | O4 | 0.15 -> 0.15 | $23.54 -> $24.66 |