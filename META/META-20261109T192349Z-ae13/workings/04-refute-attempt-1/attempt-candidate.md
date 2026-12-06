# META — Refute Stage

## Findings

The model’s arithmetic through period 10 was reproducible, the probability partition remains mutually exclusive and collectively exhaustive, and the 9.27% hurdle rate was correctly calculated. However, five applied findings reduce the probability-weighted value from **$486.53 to $301.56 per diluted share**.

The largest correction is conceptual: the model capitalized terminal returns above the equity hurdle even though the research stage classified Meta’s relevant network and data advantages as outcome-dependent rather than structural. Applying the stated terminal-value rule reduces weighted value by $202.07 per share.

Notation: **[F]** sourced fact, **[D]** derived calculation, **[J]** judgment. Monetary schedules use USD billions unless stated otherwise. Sources were retrieved November 9, 2026, CST.

### R1 — Terminal reinvestment did not reconcile to invested-capital growth

The model independently projected terminal capex, D&A, working capital and other reinvestment. Their resulting net investment did not equal the investment required for period-10 invested capital to grow at terminal \(g\).

The correct terminal condition is:

\[
\text{Terminal net investment}=g\times \text{period-10 invested capital}
\]

and therefore:

\[
\text{Capex}=\text{D\&A}-\text{working-capital investment}
-\text{other reinvestment}+g\times IC_{10}
\]

The reproduced discrepancies were:

| Outcome | Modeled terminal net investment | Required \(g\times IC_{10}\) | Error |
|---|---:|---:|---:|
| O1 | 55.085 | 56.015 | −0.930 |
| O2 | 51.728 | 38.286 | +13.442 |
| O3 | 67.327 | 30.985 | +36.342 |
| O4 | 0.000 | 0.000 | 0.000 |
| O5 | 31.492 | 18.612 | +12.880 |

[D] Correcting this calculation adds **$23.46** to weighted value. Most of the upward effect comes from O2, O3 and O5, where the original terminal capex substantially exceeded the amount needed to fund terminal invested-capital growth.

### R2 — The multistate legal settlement was accrued but not paid in the forecast

[F] Meta’s September 2026 10-Q says approximately **$12.7 billion** is payable in annual installments over ten years, with an additional **$75 million** for the independent committee. The separate contingent amount of up to $5.3 billion was not accrued because its conditions had not yet been met. [Meta, Q3 2026 Form 10-Q, Note 10, “Commitments and Contingencies—Legal-Related Matters”](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

The model correctly removed the charge as a non-recurring income-statement item but retained the corresponding liability indefinitely. That overstates equity because a fixed accrued liability must eventually be paid.

[J] I modeled $1.27 billion of cash installments in each of periods 1–10 plus the $75 million committee cost in period 1, running the payments through working capital rather than expensing them again. The exact annual installment pattern was not disclosed, so the effect is an estimate.

[D] The correction reduces weighted value by **$3.37 per share**.

### R3 — Data-center venture interests were incorrectly treated as excess assets

[F] Meta reported $32.624 billion of non-marketable securities at September 30, 2026, including **$4.732 billion of investments in data-center ventures**. The associated facilities are intended to provide Meta data-center capacity, leases commence in 2028 and 2029, and Meta has continuing funding and residual-value commitments. These are operating assets, not cash-like surplus investments. [Meta, Q3 2026 Form 10-Q, Note 5, “Fair Value Measurements” and data-center venture disclosures](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

The research stage had already warned that not all non-marketable securities were excess, but the model nevertheless included the entire amount in excess assets.

I removed $4.732 billion from excess assets and added it to operating invested capital:

- Corrected excess assets: **$124.022732 billion**, before the additional offering-cost correction below.
- Corrected operating invested capital: **$270.714 billion**.
- Corrected financing share \(L\): **30.906787%**, calculated as $83.669 billion of debt divided by $270.714 billion of operating invested capital.

[D] This reduces weighted value by **$2.98 per share**, including the resulting change in the debt-funded share of reinvestment.

### R4 — Preferred-stock proceeds were entered gross of known underwriting discounts

[F] The preferred-stock prospectus reported a $12.500 billion offering price, $41.625 million of underwriting discounts and **$12.458375 billion of proceeds before other offering expenses**. [Meta, Form 424B5, cover page](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm).

The model added the gross $12.500 billion to excess assets. I deducted the known $41.625 million discount. Because other offering expenses were not disclosed, corrected excess assets remain an upper bound:

\[
124.022732-0.041625=\mathbf{123.981107\ billion}
\]

[D] The known correction reduces weighted value by **$0.02 per share**. Further undisclosed expenses would reduce it slightly more.

### R5 — Terminal excess returns relied on no structural moat

The research stage classified Meta’s two relevant barriers—its Family of Apps network and proprietary interaction/ad-performance data—as **outcome-dependent**, not structural. It classified future AI agents and models as contingent or unproven. Nevertheless, the model used those advantages to support terminal returns on new invested capital above the 9.27% hurdle.

The research classification is the defensible side of this contradiction:

- [F] Meta continues to face platform substitution, advertiser multihoming, regulatory data restrictions and AI-mediated changes to discovery and engagement. These are active erosion channels rather than evidence that current barriers necessarily survive beyond period 10. [Meta, 2025 Form 10-K, “Risk Factors” and “Business”](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm).
- [F] Management described new AI revenue lines as future opportunities and said material efficiency improvements were still required; it did not establish a presently protected structural advantage lasting beyond year 10. [Meta, Q3 2026 earnings call transcript, pp. 2–5](https://s21.q4cdn.com/399680738/files/content_files/META-Q3-2026-Earnings-Call-Transcript.pdf).
- [J] The evidence can support strong period-1-to-period-10 representative paths inside O1 and O2. It does not establish the structural moat required by the model policy to capitalize an above-hurdle terminal return indefinitely.

I therefore capped terminal NOPAT return on period-10 invested capital at \(r=9.27\%\) wherever the original terminal return exceeded it. This changes the first terminal-year margin, not periods 1–10:

\[
\text{Corrected terminal margin}
=\frac{r\times IC_{10}}
{\text{terminal revenue}\times(1-\text{tax rate})}
\]

| Outcome | Original terminal margin | Corrected terminal margin | Corrected terminal return |
|---|---:|---:|---:|
| O1 | 44.00% | 17.46% | 9.27% |
| O2 | 42.00% | 24.29% | 9.27% |
| O3 | 28.00% | 28.00% | 6.17% |
| O4 | 14.00% | 14.00% | 4.93% |
| O5 | 30.00% | 27.35% | 9.27% |

[D/J] This reduces weighted value by **$202.07 per share**. The effect is an assumption estimate rather than a reproduced arithmetic error.

### R6 — New Mexico judgment cash timing cannot be established

[F] On October 21, 2026, the New Mexico court ordered a **$25 billion civil penalty**, accruing post-judgment interest at 15%. Meta said it had accrued an amount but withheld the amount because disclosure could prejudice the appeal. [Meta, Q3 2026 Form 10-Q, Note 8, legal proceedings](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm); [New Mexico District Court, Findings of Fact and Conclusions of Law, October 21, 2026, p. 20](https://nmcourts.gov/wp-content/uploads/2026/10/Findings-and-Conclusions-21-Oct-26-D101CV202100132.pdf).

The model includes Meta’s aggregate legal accrual in opening operating liabilities, but it does not explicitly forecast payment of this judgment. The finding is unresolved because:

- the amount included in Meta’s aggregate accrual is undisclosed;
- appeal timing and ultimate payment are unknown; and
- applying the gross $25 billion would risk double-counting the already recorded portion.

[D] A mechanical sensitivity that pays the entire $25 billion in period 1 reduces each going-concern outcome by approximately $8.66 per share and weighted value by $8.57, before interest. That is not an applied correction or a reliable bound because it ignores the undisclosed accrual, appeal outcome and payment date.

### R7 — Period-1 componentization was circular

The model’s period-1 totals were not actually assembled from the rest of the current quarter, remaining guided quarters and first quarters of 2027. Its calculation script first selected an annual period-1 total and then allocated that total backward into quarterly amounts using fixed weights of 0.95, 1.00, 1.02 and 1.08.

[F] The primary evidence supplies Q4 2026 revenue guidance of $73–76 billion, 2026 capex guidance of $135–145 billion, a 15%–17% tax-rate outlook and an approximately $15 billion Reality Labs loss expectation for 2027. It does not provide 2027 quarterly guidance from which the full period could be constructed. [Meta, “Meta Reports Third Quarter 2026 Results,” CFO outlook](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/).

I withdraw the implied evidentiary status of the quarterly component table. The annual period-1 totals remain scenario judgments because no primary evidence supplies a better quarter-by-quarter replacement. This is a presentation/procedure correction with **$0 valuation effect**.

## Checks that held

### Hurdle rate

The model’s common equity hurdle was correct:

- [F] U.S. Treasury nominal 10-year par yield: **4.86%**, observed November 6, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 6 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- [F] Damodaran trailing-12-month adjusted-payout implied U.S. ERP: **4.41%**, November 1, 2026. [Aswath Damodaran, “Implied Equity Risk Premiums—United States”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- [D] \(r=0.0486+0.0441=\mathbf{0.0927}\), or **9.27%**.

No intermediate rounding error was found.

### Trailing-twelve-month baseline

The baseline was independently re-entered from Meta’s 2025 10-K and September 2026 10-Q. It reproduces exactly:

| Line, USD millions | FY 2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 200,966 | 181,712 | 141,073 | 241,605 |
| Net income attributable to common | 60,458 | 52,481 | 37,690 | 75,249 |
| D&A | 18,616 | 19,509 | 13,205 | 24,920 |
| Capex, including finance-lease principal | 72,215 | 85,824 | 50,078 | 107,961 |
| Working-capital investment | 885 | 657 | 2,549 | −1,007 |
| SBC | 20,427 | 21,053 | 14,537 | 26,943 |
| Other identified reinvestment | 22,561 | 3,128 | 19,075 | 6,614 |
| Net borrowing | 29,906 | 24,910 | 0 | 54,816 |

[D] TTM owner cash flow under the required bridge is:

\[
75{,}249+24{,}920-107{,}961-(-1{,}007)-6{,}614+54{,}816
=\mathbf{41{,}417\ million}
\]

Sources: [Meta, 2025 Form 10-K, consolidated statements and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm); [Meta, Q3 2026 Form 10-Q, consolidated statements and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

### Period-1 checks

The annual values were reproduced from the model. Their quarterly decomposition is withdrawn under R7.

| Outcome | Revenue | Operating margin | Capex | D&A |
|---|---:|---:|---:|---:|
| O1 | 291.800 | 34.42% | 150.000 | 32.000 |
| O2 | 281.349 | 37.31% | 145.000 | 32.000 |
| O3 | 273.666 | 34.44% | 175.000 | 35.000 |
| O4 | 251.312 | 28.72% | 115.000 | 32.000 |
| O5 | 261.176 | 32.92% | 135.000 | 32.000 |
| O6 | 206.018 | 5.18% | 160.000 | 35.000 |

The latest-quarter annualized comparators were revenue of $258.404 billion, capex of $139.640 billion, depreciation of $27.240 billion and approximately 35.41% operating margin excluding the $9.89 billion legal charge. Differences outside the specified tolerances are tied to the named outcome mechanisms, not arithmetic mistakes.

### Partition and probability checks

The ordered partition still assigns every future exactly once:

1. Test O6 funding failure.
2. If not O6, test O5 forced separation.
3. If neither, test O4 franchise erosion.
4. If none of the above, test O1 agent ecosystem.
5. If none of the above, test O3 capital sink.
6. Assign the residual to O2 core compounding.

All six schedules pass their own specified tests. No schedule also passes an earlier outcome’s ordered test. Cross-cutting legal, regulatory, macroeconomic and cyber shocks remain conditions within the applicable outcomes. The probabilities sum exactly to 1.00.

I found no evidence requiring a new outcome or probability change. A lower corrected valuation is not evidence for changing a probability.

### Balance sheets, discounting and shares

- Every annual operating balance sheet balances; maximum reproduced imbalance was zero at the model’s calculation precision.
- Discount factors, present values and the ±100-basis-point rate sensitivities were arithmetically reproducible.
- The diluted share count remains **2.643241253 billion**: 2.556241253 billion common shares outstanding plus 21 million assumed Q3 dilution, 20 million maximum preferred conversion shares and 46 million forward-sale shares.
- The corrected model continues to hold shares constant and gives no buyback accretion, as required.
- The O6 common-equity floor remains binding at zero.

## Corrected economics

After all applied findings, the terminal schedules are:

| Outcome | Period-10 invested capital | Terminal margin | Terminal net investment | Terminal capex | Terminal NOPAT | NOPAT/IC | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,417.893 | 17.46% | 56.716 | 139.344 | 131.439 | 9.27% | 73.386 |
| O2 | 1,111.403 | 24.29% | 38.899 | 80.282 | 103.027 | 9.27% | 61.363 |
| O3 | 1,566.747 | 28.00% | 31.335 | 165.988 | 96.614 | 6.17% | 49.352 |
| O4 | 476.552 | 14.00% | 0.000 | 24.544 | 23.481 | 4.93% | 15.691 |
| O5 | 762.001 | 27.35% | 19.050 | 44.244 | 70.638 | 9.27% | 45.019 |
| O6 | 0.000 | — | 0.000 | 0.000 | 0.000 | — | 0.000 |

Corrected excess assets are **no more than $123.981107 billion**, comprising the original excess-asset estimate less the operating data-center interests and known preferred-offering discount. Undisclosed offering expenses would lower that amount.

The calculation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261109T192349Z-ae13/workings/04-refute-recompute.ps1). All assertions in that script pass.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal component ratios did not make invested capital grow at \(g\). Replace modeled net investment with \(g\times IC_{10}\) and solve capex as the residual. | Confirmed | Yes | O1 −$1.89; O2 +$24.89; O3 +$53.42; O4 $0.00; O5 +$20.33; O6 $0.00; weighted **+$23.46**, exact to cents. |
| R2 | Assumption | The fixed $12.7 billion multistate settlement and $75 million committee cost were accrued but never paid in the model. Run fixed installments through working capital without re-expensing them. | Confirmed | Yes | O1 −$3.81; O2 −$3.56; O3 −$3.13; O4 −$2.66; O5 −$3.29; O6 $0.00; weighted **−$3.37**, estimate. |
| R3 | Assumption | $4.732 billion of investments tied to Meta data-center capacity are operating assets, not excess assets. Remove them from excess cash and add them to invested capital. | Confirmed | Yes | O1 −$3.60; O2 −$3.10; O3 −$2.91; O4 −$1.94; O5 −$2.44; O6 $0.00; weighted **−$2.98**, estimate including financing interaction. |
| R4 | Calculation error | Preferred proceeds were entered at the $12.500 billion gross price rather than $12.458375 billion after known underwriting discounts. | Confirmed | Yes | Approximately −$0.02 for each O1–O5; O6 $0.00; weighted **−$0.02**, minimum correction/bound because other expenses remain unknown. |
| R5 | Assumption | Terminal returns above \(r\) relied on outcome-dependent network/data barriers and contingent AI advantages; research found no structural moat satisfying the model’s terminal rule. Cap terminal NOPAT/IC at 9.27% where exceeded. | Confirmed | Yes | O1 −$591.09; O2 −$202.98; O3 $0.00; O4 $0.00; O5 −$15.73; O6 $0.00; weighted **−$202.07**, estimate. |
| R6 | Assumption | The $25 billion New Mexico judgment has no explicit payment schedule, but the amount accrued and appeal timing are undisclosed; gross payment would risk double counting. Retain as an unresolved cash-flow risk. | Unresolved | No | Cannot compute from disclosed facts. A non-applied gross-face period-1 sensitivity is approximately −$8.66 for O1–O5 and −$8.57 weighted, before interest; it is not a bound. |
| R7 | Assumption | Period-1 quarterly components were reverse-allocated from annual totals rather than independently forecast. Withdraw the component table’s evidentiary status; retain annual scenario totals because 2027 quarterly guidance is unavailable. | Confirmed | Yes | O1–O6 and weighted value: **$0.00**; disclosure correction only. |

## Workings

| Outcome | Modeled value | Independently reproduced before corrections | Corrected value |
|---|---:|---:|---:|
| O1 Agent ecosystem | $1,085.63 | $1,085.63 | **$485.22** |
| O2 Core compounding | $566.67 | $566.67 | **$381.91** |
| O3 Capital sink | $72.55 | $72.55 | **$119.91** |
| O4 Franchise erosion | $111.61 | $111.61 | **$107.00** |
| O5 Forced separation | $212.54 | $212.54 | **$211.39** |
| O6 Funding failure | $0.00 | $0.00 | **$0.00** |
| Probability-weighted | $486.53 | $486.53 | **$301.56** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 20% → 20% | $1,085.63 → $1,083.75 |
| R1 | O2 | 41% → 41% | $566.67 → $591.56 |
| R1 | O3 | 24% → 24% | $72.55 → $125.96 |
| R1 | O4 | 10% → 10% | $111.61 → $111.61 |
| R1 | O5 | 4% → 4% | $212.54 → $232.87 |
| R1 | O6 | 1% → 1% | $0.00 → $0.00 |
| R2 | O1 | 20% → 20% | $1,083.75 → $1,079.93 |
| R2 | O2 | 41% → 41% | $591.56 → $588.00 |
| R2 | O3 | 24% → 24% | $125.96 → $122.84 |
| R2 | O4 | 10% → 10% | $111.61 → $108.95 |
| R2 | O5 | 4% → 4% | $232.87 → $229.57 |
| R2 | O6 | 1% → 1% | $0.00 → $0.00 |
| R3 | O1 | 20% → 20% | $1,079.93 → $1,076.33 |
| R3 | O2 | 41% → 41% | $588.00 → $584.91 |
| R3 | O3 | 24% → 24% | $122.84 → $119.92 |
| R3 | O4 | 10% → 10% | $108.95 → $107.01 |
| R3 | O5 | 4% → 4% | $229.57 → $227.14 |
| R3 | O6 | 1% → 1% | $0.00 → $0.00 |
| R4 | O1 | 20% → 20% | $1,076.33 → $1,076.31 |
| R4 | O2 | 41% → 41% | $584.91 → $584.89 |
| R4 | O3 | 24% → 24% | $119.92 → $119.91 |
| R4 | O4 | 10% → 10% | $107.01 → $107.00 |
| R4 | O5 | 4% → 4% | $227.14 → $227.12 |
| R4 | O6 | 1% → 1% | $0.00 → $0.00 |
| R5 | O1 | 20% → 20% | $1,076.31 → $485.22 |
| R5 | O2 | 41% → 41% | $584.89 → $381.91 |
| R5 | O3 | 24% → 24% | $119.91 → $119.91 |
| R5 | O4 | 10% → 10% | $107.00 → $107.00 |
| R5 | O5 | 4% → 4% | $227.12 → $211.39 |
| R5 | O6 | 1% → 1% | $0.00 → $0.00 |
| R7 | O1–O6 | Unchanged | Unchanged; disclosure correction only |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agent ecosystem | 20% | **$485.22** |
| O2 | Core compounding | 41% | **$381.91** |
| O3 | Capital sink | 24% | **$119.91** |
| O4 | Franchise erosion | 10% | **$107.00** |
| O5 | Forced separation | 4% | **$211.39** |
| O6 | Funding failure | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$301.56** |