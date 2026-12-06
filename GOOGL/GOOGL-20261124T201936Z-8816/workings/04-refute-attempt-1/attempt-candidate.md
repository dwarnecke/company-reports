# Alphabet Inc. (GOOGL) — Refute

**Corrected probability-weighted fair value: $171.62 per share**, down from $179.72. Probabilities and outcome definitions are unchanged.

All monetary figures are USD billions unless stated otherwise. `S` means sourced, `D` derived, and `J` judgment. Sources were retrieved November 24, 2026. Calculations use decimal arithmetic and repeated-multiplication discount factors in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261124T201936Z-8816/workings/04-refute-recompute.ps1).

## Findings

Three objections were confirmed.

### R1 — Invested capital and debt share

The model calculated invested capital as:

`126.118 debt + 677.549 equity − 400.328 gross cash and investments = 403.339`

That is inconsistent with its own classification of minimum operating cash and the deferred-tax, tax-payable and legal claims. Those amounts were deducted from excess assets but not reflected when non-operating assets were removed from invested capital.

Using the classifications already adopted by the model:

- Gross cash and investments: `400.328 S`
- Minimum operating cash: `11.777 J`
- Deferred-tax liability treated as investment-related: `27.833 S/J`
- Long-term tax payable: `12.219 S`
- Legal accrual: `13.800 S`
- Net non-operating assets before the preferred equity claim: `334.699 D`
- Corrected invested capital: `126.118 + 677.549 − 334.699 = 468.968 D`
- Corrected `L = 126.118 / 468.968 = 26.892641% D`, versus `31.268486%`

Preferred stock remains a capital source in this denominator; its liquidation/conversion claim is deducted separately when moving from total equity value to common value. The balance-sheet inputs are reported in Alphabet’s Q3 balance sheet, Notes 3, 6 and 11, and MD&A liquidity disclosures. [Alphabet, *Q3 2026 Form 10-Q*, pp. 4, 15–19, 26–27, 35–37 and 56](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

The correction reduces the weighted value by **$3.09 per share**. Corrected historical normalized ROIC becomes `27.54% D`, rather than `32.03%`, and remains above every moat-supported terminal `R`.

### R2 — Reinvestment fade did not meet terminal economics

Every branch’s original period-10 ratios produced materially less net investment than the branch’s own terminal relationship required. For example, O4 fell to `15.175` of period-10 net investment and then jumped to `80.768` in period 11.

The corrected period-10 requirement is:

`period-10 net investment = (g / R) × period-10 NOPAT`

The period-10 capex ratio is the balancing ratio after retaining the modeled D&A, working-capital and other-reinvestment ratios. The adjustment begins after period 3 and reaches the required ratio in seven equal steps by period 10. Capex is the balancing item because it is Alphabet’s dominant reinvestment flow: TTM capex was `159.804`, and management reported `131.953` for nine months 2026 while expecting substantial further investment. [Alphabet Q3 2026 Form 10-Q, cash flows p. 9 and MD&A pp. 55–57](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

| ID | Original P10 net investment | Required P10 net investment | Corrected P10 capex ratio |
|---|---:|---:|---:|
| O1 | 40.620 | 86.650 | 13.8528% |
| O2 | 14.915 | 37.054 | 11.5626% |
| O3 | 66.325 | 87.764 | 13.6161% |
| O4 | 15.175 | 77.661 | 14.1767% |
| O5 | 15.024 | 51.487 | 12.6111% |
| O6 | 50.984 | 77.672 | 13.3555% |

This is an internally required fade correction, not management guidance. It reduces the weighted value by **$4.99 per share**.

### R3 — Preferred dividend paid before valuation

Alphabet declared a quarterly preferred cash dividend payable November 15, 2026. That date falls after the September balance sheet but before the November 24 valuation date. The prior excess-asset bridge omitted the payment.

The exact contractual quarterly amount is:

`19.250 liquidation preference × 6.25% / 4 = 0.300781 D`

Alphabet’s announcement rounded this to `$15.63` per preferred share, or about `$0.78` per depositary share. [Alphabet, *Alphabet Announces Dividend on Series A and Series B Mandatory Convertible Preferred Stock*, October 22, 2026](https://abc.xyz/investor/news/news-details/2026/Alphabet-Announces-Dividend-on-Series-A-and-Series-B-Mandatory-Convertible-Preferred-Stock-2026-FUVJcWKE7H/default.aspx).

Corrected excess assets are therefore `326.736`, versus `327.037`. The forecast’s future preferred-dividend schedule remains unchanged because it begins after the valuation date. Weighted value falls another **$0.02 per share**.

## Checks that did not produce changes

### Baseline and owner cash flow

The filing bridge reproduced the research baseline.

| Baseline item | Recomputed amount | Classification |
|---|---:|---|
| TTM revenue | 471.098 | D |
| TTM reported operating income | 156.976 | D |
| Legal-adjusted operating income | 159.476 | D/J |
| TTM interest expense | 3.076 | D |
| TTM preferred dividends through September | 0.384 | S |
| Normalized net income to common at 19% tax | 126.300 | D/J |
| Minimum TTM D&A | 28.915 plus undisclosed Q4-2025 amortization | D |
| Capex | 159.804 | D |
| Working-capital investment | 30.491 | D |
| Acquisitions and purchased intangibles | 34.270 | D |
| Net investment using the D&A floor | 195.650 | D |
| Owner cash flow without borrowing | (69.350) | D/J |
| Borrowing at corrected `L` | 52.615 | D/J |
| Owner cash flow at corrected `L` | (16.735) | D/J |

The D&A and owner-cash-flow amounts remain floors because Alphabet does not separately disclose Q4-2025 intangible amortization. Inputs were re-derived from Alphabet’s annual and quarterly statements. [Alphabet, *2025 Form 10-K*, statements and cash flows pp. 48–52 and Note 7](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Alphabet, *Q3 2026 Form 10-Q*, statements pp. 4–9 and Notes 7–14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

### Discounting and arithmetic

`r=9.33% D` remains correct:

- `4.92% S` nominal ten-year Treasury par yield on November 23, 2026. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 23 row, ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- `4.41% S` Damodaran trailing-12-month adjusted-payout implied US equity premium on November 1, 2026. [Aswath Damodaran, *Equity Risk Premiums*, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The known calculation `1/(1+10%)² = 0.826446` passed using repeated decimal multiplication. Before applying R1–R3, the independent engine reproduced every modeled per-share value to less than one cent. Probabilities sum exactly to `1.00`.

Rate sensitivities continue to move terminal `R` with `r`: O2 must retain `R=r`, while moat outcomes preserve their supported `R−r` spread.

### Period 1

The 38/365 Q4-2026 plus 327/365 2027 bridge was reproduced. It uses Q3’s `127.577` quarterly revenue, Q4 Services comparison pressure, the expected TPU ramp, near-term third-party-compute margin pressure, unchanged FY2026 capex guidance of `195–205`, and management’s expectation that 2027 capex would increase significantly. [Alphabet, *Q3 2026 Earnings Call*, CFO outlook and segment discussion](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/).

Only disclosed balance-sheet movements are recognized: the November euro notes, the Waymo loan and the now-corrected preferred dividend. Undisclosed October–November operating cash generation and spending cannot be established and remain neutral.

### Outcomes and probabilities

No outcome or probability was changed.

- O2 and O5 are not duplicates: O2 requires displacement by independent agents; O5 assumes consumer demand remains but legal remedies remove distribution and integrated-advertising rents.
- O3 and O4 resolve different economic mechanisms: a durable Cloud/TPU platform versus capital misallocation despite demand.
- O6 is retained because its neutral core path differs from O1 and it is the only branch requiring a material, profitable autonomous-transport network.
- O7 is a structural remedy or separation, distinct from O5’s behavioral remedy.
- Current liquidity, profitable Services operations and market access do not support a separate default branch.

The legal distinction is supported by the current search judgment’s behavioral remedies and rejection of forced Chrome divestiture. [U.S. District Court/DOJ, *Final Judgment: U.S. and Plaintiff States v. Google LLC*, Sections III–VI](https://www.justice.gov/atr/media/1421546/dl).

### Moats, margins and terminal `R`

The moat gates were retained.

- O1 and O4 are carried by Search quality/scale and YouTube’s creator-audience network.
- O2 has no company-wide terminal moat and retains `R=r`.
- O3’s Cloud/TPU moat is outcome-dependent, but Cloud supplies most period-10 revenue in that branch.
- O5’s reduced `R=11%` rests on YouTube plus residual Search quality, not on the distribution or integrated-ad-stack barriers assumed lost.
- O6’s `R=14%` is carried principally by core Search/YouTube economics; the Waymo moat remains outcome-dependent.

Alphabet reports Search paid-click and CPC growth, more than 150 million YouTube Music and Premium subscribers, and strong Cloud growth, but does not disclose YouTube operating income, TPU product margins or Waymo unit economics. [Alphabet Q3 2026 Form 10-Q, revenue and monetization pp. 48–53](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm); [Alphabet Q3 call, Search, YouTube, Cloud and Waymo remarks](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/).

The period-10 margins remain below or reasonably near observable platform benchmarks. AWS generated `48.555` of nine-month operating income on `125.803` of revenue, or `38.60% D`; Microsoft Intelligent Cloud generated `56.972` on `137.791`, or `41.35% D`. [Amazon, *Q3 2026 Form 10-Q*, Note 8 and MD&A pp. 24 and 30–33](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm); [Microsoft, *FY2026 Form 10-K*, Item 7 and Note 19](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm).

### Excess assets, SBC and funding

The remaining excess-asset treatment is not provably wrong:

`326.736 = 265.098 cash/marketable + 135.230 nonmarketable + 11.589 post-quarter proceeds − 11.777 operating cash − 27.833 deferred tax − 12.219 tax payable − 13.800 legal accrual − 19.250 preferred claim − 0.301 paid preferred dividend`

The portfolio remains concentrated and partly restricted: `90.4` of marketable equity securities included `75.2` of SpaceX subject to short-term sale restrictions, while the nonmarketable portfolio primarily comprised one private company. Carrying value may differ from realizable value, but no primary evidence establishes a defensible additional haircut. [Alphabet Q3 2026 Form 10-Q, Note 3, pp. 15–19](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

SBC remains expensed in margins and is not added back. The constant `12.368bn` share count and preferred-claim proxy are policy conventions. Actual preferred conversion and capped-call settlement remain unknowable from current filings.

### Corrected cash-flow and terminal reconstruction

Corrected owner cash flow for periods 1–10:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (17.209) | 23.603 | 66.680 | 108.248 | 141.755 | 168.405 | 188.580 | 208.310 | 215.588 | 224.084 |
| O2 | (18.903) | 12.804 | 43.786 | 56.700 | 54.608 | 50.254 | 46.990 | 44.714 | 47.031 | 50.217 |
| O3 | (62.601) | (41.934) | 0.672 | 42.436 | 80.590 | 117.663 | 154.554 | 182.729 | 205.440 | 223.553 |
| O4 | (64.300) | (68.127) | (39.160) | 15.659 | 97.998 | 135.612 | 154.270 | 155.293 | 160.071 | 162.375 |
| O5 | (21.924) | 1.804 | 26.218 | 47.088 | 57.334 | 67.165 | 73.509 | 83.544 | 88.368 | 91.525 |
| O6 | (27.715) | (0.856) | 30.910 | 62.839 | 94.189 | 115.554 | 140.062 | 158.849 | 179.002 | 197.239 |

Terminal reconstruction:

| ID | P11 NOPAT | P11 NI common | P11 net investment | P11 borrowing | P11 owner CF | Terminal value | PV P1–P10 | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 315.405 | 298.713 | 90.116 | 24.234 | 232.832 | 4,368.326 | 711.635 | 1,790.282 |
| O2 | 89.885 | 80.400 | 38.536 | 10.363 | 52.228 | 979.880 | 219.723 | 401.587 |
| O3 | 319.461 | 299.142 | 91.274 | 24.546 | 232.414 | 4,360.479 | 414.325 | 1,787.067 |
| O4 | 242.303 | 227.709 | 80.768 | 21.721 | 168.662 | 3,164.392 | 304.298 | 1,296.871 |
| O5 | 147.252 | 134.324 | 53.546 | 14.400 | 95.178 | 1,785.710 | 267.909 | 731.842 |
| O6 | 282.725 | 264.136 | 80.778 | 21.723 | 205.081 | 3,847.667 | 483.400 | 1,576.899 |

Every operating balance sheet balances to zero error. No equity floor binds.

O7 uses corrected O1 operating PV of `2,501.918`, multiplied by `85%`, plus corrected excess assets of `326.736`, producing equity recovery of `2,453.366` and `$198.36` per share.

No filing or company release after the valuation date was incorporated because the valuation and retrieval dates are both November 24, 2026. Alphabet’s latest current report before the cutoff was the November 5 euro-note Form 8-K. [SEC, Alphabet EDGAR filing history](https://www.sec.gov/edgar/browse/?CIK=1652044).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Invested capital removed gross cash and investments despite classifying minimum cash and three claims differently in excess assets; Alphabet Q3 10-Q balance sheet, Notes 3 and 6, and MD&A. | Confirmed — applied | **−$3.09** |
| R2 | Assumption | Every period-10 net-investment ratio contradicted its own `g/R` terminal requirement, producing an unsupported period-11 jump; prior model schedules and Alphabet Q3 10-Q cash-flow and capex disclosures. | Confirmed — applied | **−$4.99** |
| R3 | Calculation error | The November 15 preferred cash dividend was paid before valuation but omitted from post-balance-sheet cash movements; Alphabet October 22 dividend announcement. | Confirmed — applied | **−$0.02** |
| R4 | Calculation error | Base owner cash flow, discounting, terminal formulas and additions may contain arithmetic errors; independent decimal recomputation in `04-refute-recompute.ps1`. | Rejected — the original engine was reproduced before R1–R3 | $0.00 |
| R5 | Assumption | Outcomes may overlap or omit default; weigh-stage causes, search judgment and Q3 liquidity evidence distinguish the branches and do not support a default branch. | Rejected | $0.00 |
| R6 | Assumption | Period-10 margins or moat-supported `R` may exceed observable economics; Alphabet, AWS and Microsoft segment results and corrected 27.54% historical ROIC support the stated levels. | Rejected | $0.00 |
| R7 | Assumption | Period 1, SBC, preferred conversion and remaining excess-asset treatments may be unsupported; Q3 filing and call support the bridge, while unresolved conversion and portfolio realization remain disclosed limitations rather than proven errors. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Embedded AI | $238.27 | **$228.71** |
| O2 Agent Displacement | $81.23 | **$76.65** |
| O3 Compute Platform | $211.26 | **$204.41** |
| O4 Capacity Trap | $167.38 | **$155.88** |
| O5 Court Unbundling | $114.37 | **$107.25** |
| O6 Autonomy Network | $200.06 | **$193.00** |
| O7 Structural Split | $206.49 | **$198.36** |
| Probability-weighted | $179.72 | **$171.62** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $278.75 | $193.89 | $205.92 | $197.34 |
| O2 | $86.21 | $69.48 | $66.89 | $74.90 |
| O3 | $253.45 | $170.49 | $178.91 | $141.56 |
| O4 | $190.38 | $131.62 | $135.21 | $61.89 |
| O5 | $126.13 | $93.75 | $92.77 | $92.31 |
| O6 | $236.52 | $162.84 | $170.56 | $147.92 |
| O7 | $240.90 | $168.77 | $178.99 | $171.70 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Embedded AI | 0.35 | **$228.71** |
| O2 | Agent Displacement | 0.20 | **$76.65** |
| O3 | Compute Platform | 0.15 | **$204.41** |
| O4 | Capacity Trap | 0.15 | **$155.88** |
| O5 | Court Unbundling | 0.08 | **$107.25** |
| O6 | Autonomy Network | 0.05 | **$193.00** |
| O7 | Structural Split | 0.02 | **$198.36** |
| Total / probability-weighted |  | **1.00** | **$171.62** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---:|
| R1 | O1 | 0.35 -> 0.35 | $238.27 -> $234.66 |
| R1 | O2 | 0.20 -> 0.20 | $81.23 -> $79.69 |
| R1 | O3 | 0.15 -> 0.15 | $211.26 -> $207.16 |
| R1 | O4 | 0.15 -> 0.15 | $167.38 -> $164.16 |
| R1 | O5 | 0.08 -> 0.08 | $114.37 -> $112.10 |
| R1 | O6 | 0.05 -> 0.05 | $200.06 -> $196.47 |
| R1 | O7 | 0.02 -> 0.02 | $206.49 -> $203.43 |
| R2 | O1 | 0.35 -> 0.35 | $234.66 -> $228.73 |
| R2 | O2 | 0.20 -> 0.20 | $79.69 -> $76.68 |
| R2 | O3 | 0.15 -> 0.15 | $207.16 -> $204.43 |
| R2 | O4 | 0.15 -> 0.15 | $164.16 -> $155.90 |
| R2 | O5 | 0.08 -> 0.08 | $112.10 -> $107.28 |
| R2 | O6 | 0.05 -> 0.05 | $196.47 -> $193.03 |
| R2 | O7 | 0.02 -> 0.02 | $203.43 -> $198.39 |
| R3 | O1 | 0.35 -> 0.35 | $228.73 -> $228.71 |
| R3 | O2 | 0.20 -> 0.20 | $76.68 -> $76.65 |
| R3 | O3 | 0.15 -> 0.15 | $204.43 -> $204.41 |
| R3 | O4 | 0.15 -> 0.15 | $155.90 -> $155.88 |
| R3 | O5 | 0.08 -> 0.08 | $107.28 -> $107.25 |
| R3 | O6 | 0.05 -> 0.05 | $193.03 -> $193.00 |
| R3 | O7 | 0.02 -> 0.02 | $198.39 -> $198.36 |