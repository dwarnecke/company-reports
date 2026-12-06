# Refute — Nicolet Bankshares, Inc. (NYSE: NIC)

The refutation reduces the probability-weighted scenario value from **$103.50 to $100.91 per share**. Two findings change value:

1. Opening earning assets included non-interest-bearing cash and omitted loans held for sale.
2. O1’s terminal excess return relied on a “structural” moat that the primary evidence does not support.

The trailing baseline, hurdle rate, five outcomes, partition rule, and probabilities survive the review. No market quote, consensus estimate, rating, or reverse DCF entered the correction.

`S` = sourced fact; `D` = derived amount; `J` = judgment.

## Findings and corrections

### R1 — Opening earning assets were overstated

The model used `$13,282.435m`, including the entire `$301.296m` minimum operating-cash balance as earning assets. The filing separately reports:

- `$103.443m` of cash and due from banks;
- `$407.088m` of interest-earning deposits;
- `$9.080m` of loans held for sale, which the filing says are included in average loan balances used for NIM.

The model therefore counted non-interest-bearing cash while excluding an earning loan asset. Because the filing does not identify which cash line contains `$10m` of restricted cash, the minimum certain correction assumes all restricted cash was in cash and due from banks:

\[
13{,}282.435-(103.443-10.000)+9.080
=\mathbf{13{,}198.072}
\]

If restricted cash was instead interest-earning, opening earning assets would be `$13,188.072m`. The final values use `$13,198.072m`, the conservative high-valuation case. `D/J`.

Risk-weighted assets remain the filed amount:

\[
1{,}391.815 / 11.3\% = 12{,}316.946903
\]

Thus RWA/earning assets rises from `92.731091%` to `93.323835%`; the correction does not quietly reduce required regulatory capital.

Evidence: [Nicolet 3Q26 Form 10-Q, consolidated balance sheet p. 3 and MD&A average-balance footnotes pp. 36–37](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), retrieved 2026-11-11 01:11 CST.

### R2 — The structural-moat classification was unsupported

The earlier research was wrong to call Nicolet’s charter and FDIC-insured deposit access a Nicolet-specific structural moat, and it overstated the evidence for local efficient scale.

Primary contrary evidence is unusually direct:

- Nicolet calls financial services “highly competitive” and lists incumbent banks, credit unions, internet banks and nonbanks as competitors.
- Nicolet states that customer loyalty can be readily influenced by competitor products.
- Nicolet states that digital delivery has weakened traditional geographic and relationship ties and lets remote banks enter without local physical presence.
- The OCC is actively encouraging new charters; it reported 40 de novo applications over 18 months and decisions on complete applications in as little as 120 days.

The proper classifications are:

| Former moat | Corrected classification | Analytical treatment |
|---|---|---|
| National-bank charter and FDIC access | Support rivals can obtain | Regulatory permission and an industry entry cost, not demonstrated NIC-specific protection |
| Local market density | Result mistaken for cause | Share, branches and density enter operating outcomes; no evidence that entry is uneconomic |
| Acquired customer relationships | Contingent or unproven | Retention remains an O1 probability condition, not structural terminal support |

Nicolet’s lower cost of core deposits relative to brokered deposits demonstrates a funding benefit, but it does not demonstrate that competing insured banks cannot obtain the same benefit.

Evidence: [Nicolet 2025 Form 10-K, Item 1 “Competition,” p. 6, and Item 1A competition and technology risks, approximately pp. 11–14](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [OCC, “OCC Commends FDIC Reform, Advances Priority to Reinvigorate De Novo Chartering,” August 11, 2026](https://occ.treas.gov/news-issuances/news-releases/2026/nr-occ-2026-67.html), retrieved 2026-11-11 01:11 CST.

After R1, O1’s terminal return on new capital measured on NOPAT was `11.5507%`, above `r = 9.39%`. With no structural moat supporting perpetual excess returns, I cap terminal RONC at `r`:

| O1 terminal item | Before correction | After correction |
|---|---:|---:|
| Revenue | 988.965 | 988.965 |
| NOPAT | 337.403 | 337.403 |
| Total net investment | 87.632 | 107.796 |
| RONC | 11.5507% | 9.3900% |
| Owner cash | 247.676 | 228.391 |
| Terminal value | 3,875.43 | 3,574.19 |
| PV of terminal value | 1,579.82 | 1,456.81 |

Required terminal investment is:

\[
3.0\%\times337.403/9.39\%=\mathbf{107.796}
\]

The `$20.164m` additional total reinvestment lowers owner cash by `$19.285m` after policy financing. This reduces O1 by `$5.75` per share and the weighted value by `$1.90`. `D/J`.

O2–O4 need no terminal cap: their corrected NOPAT RONCs are below `r`.

### R3 — Terminal returns were reported on the wrong basis

The model reported:

\[
g / (\text{owner reinvestment}/\text{net income})
\]

That is a leveraged common-equity return. The requested test is NOPAT divided by total reinvestment:

\[
\text{RONC}=g\times\text{NOPAT}/\text{total net investment}
\]

Correct uncapped terminal measures are:

| Outcome | Published RONC | Correct NOPAT RONC | Period-10 NOPAT / average invested capital |
|---|---:|---:|---:|
| O1 | 11.92% | 11.5507% | 10.6277% |
| O2 | 9.40% | 9.1524% | 8.1809% |
| O3 | 7.06% | 6.9255% | 6.3428% |
| O4 | 7.07% | 6.9338% | 6.3760% |

This disclosure error has no independent per-share effect. R2 uses the corrected O1 measure.

### Findings not applied

Period 1 was described as a 50-day current run rate plus 315 days of outcome drivers, but the script directly applies annual outcome drivers to average earning assets; the 50-day amount is printed but is not a distinct schedule component. Management gave no numerical 2027 guidance, and no November 11 balance sheet exists, so a superior component forecast cannot be established. This remains an unapplied timing limitation.

The operating balance sheet can be made to balance through:

\[
\text{net other operating assets}
=\text{invested capital}-\text{earning assets}+\text{deposits}
\]

Opening corrected net other operating assets are `$1,526.318m`. The forecasted ranges remain positive—O1 `$1,488.61m–$1,744.96m`, O2 `$1,472.54m–$1,656.21m`, O3 `$71.70m–$1,266.54m`, and O4 `$1,609.19m–$2,223.70m`. Thus there is no reproduced arithmetic imbalance, but the plug’s composition between non-earning assets, wholesale funding and other operating liabilities is not forecast from filing components. No unique valuation correction is supportable.

The `$199.235m` excess-cash estimate also remains a judgment. It comes from a 2% minimum cash ratio selected from historical cash levels, not a filing-disclosed distributable amount. Bank liquidity, regulatory capital and parent-company dividend restrictions could make less immediately distributable. The model charges replacement CET1, but primary evidence does not establish a better operating-cash minimum, so I did not change it.

## Reverification of the baseline and constants

### Trailing twelve months

All amounts are USD millions. These independently reproduce the research-stage figures.

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 392.040 | 487.033 | 288.054 | **591.019** |
| Net income attributable to common | 150.686 | 135.825 | 110.362 | **176.149** |
| D&A/amortization/accretion, net | 14.988 | 4.501 | 10.981 | **8.508** |
| Net capex | 1.768 | 10.987 | 1.003 | **11.752** |
| SBC expense | 7.340 | 12.989 | 5.278 | **15.051** |
| Net borrowing | (27.400) | (141.106) | (27.400) | **(141.106)** |

The D&A line remains a filed cash-flow bundle rather than pure depreciation. Conventional working-capital investment is not separately meaningful for a bank because loans and deposits are operating balances. A reported TTM owner-cash amount cannot be normalized without identifying regulatory-capital and other reinvestment; the forward schedules explicitly model those items.

Evidence: [Nicolet 2025 Form 10-K, consolidated statements pp. 49–53](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm); [Nicolet 3Q26 Form 10-Q, statements pp. 3–7](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), retrieved 2026-11-11 01:11 CST. The 2021–2025 history was also rerun from the [2022 Form 10-K, consolidated statements pp. 50–54](https://www.sec.gov/Archives/edgar/data/1174850/000117485023000008/nic-20221231.htm) and the 2025 10-K; no historical ratio correction was reproduced.

### Rate, shares and probability

- Treasury 10-year par yield: `4.9800%`, November 10, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved 2026-11-11 01:11 CST.
- Implied ERP: `4.4100%`, November 1, 2026, trailing 12 months with adjusted payout. [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved 2026-11-11 01:11 CST.
- `r = 4.9800% + 4.4100% = 9.3900%`. `D`.
- Diluted shares remain `21.397055m`.
- Outcome probabilities total exactly `1.000000`.

No later operating or financial filing was available through the retrieval time. The intervening Form 4 does not change the operating evidence or the already estimated diluted share count.

## Corrected period-1 bridge

The corrected central earning-asset case produces:

| Outcome | Revenue | NI margin | Common NI | D&A | Capex | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 673.794 | 36.7761% | 247.795 | 34.470 | 16.845 | 260.320 | 10.579 | 15.680 |
| O2 | 645.856 | 33.3162% | 215.174 | 34.247 | 15.501 | 226.661 | 9.063 | 16.323 |
| O3 | 588.667 | 26.2564% | 154.563 | 33.789 | 11.773 | 128.109 | 4.625 | 53.095 |
| O4 | 615.773 | 21.0471% | 129.603 | 34.006 | 11.084 | 105.797 | 3.613 | 50.340 |

Each row follows:

\[
\text{Owner cash}=\text{common NI}+\text{D\&A}-\text{capex}-\text{other reinvestment}+\text{net borrowing}
\]

The normalized current revenue run rate is `$661.188m`. O3 is `10.97%` below that run rate, supported by its explicit attrition mechanism: declining relationships, loans and fees plus NIM compression. There is no numerical management guidance against which to establish a different figure.

## Fade and partition tests

Holding period-5 ratios through periods 6–10 produces:

| Outcome | Corrected faded value | Corrected no-fade value | No-fade minus faded |
|---|---:|---:|---:|
| O1 | 135.46 | 155.30 | +19.84 |
| O2 | 97.83 | 103.07 | +5.23 |
| O3 | 66.16 | 55.45 | (10.70) |
| O4 | 53.12 | 32.05 | (21.07) |

The fade reduces O1/O2 profitability and permits recovery in O3/O4. No formula defect was reproduced.

The ordered partition remains mutually exclusive and exhaustive:

| Path | Corrected schedule test |
|---|---|
| O5 | Tested first and overrides every operating outcome |
| O4 | First passes in period 2; no O3 condition is met |
| O3 | First passes in period 3; no O4 or O5 test is met |
| O1 | No adverse test; sustained operating streak is met, and period-10 ROA is 1.426%, NIM 3.80%, efficiency 54.5% |
| O2 | Meets no higher-priority test and remains the residual |

O4’s priority over O3 prevents overlap where credit and funding stress coexist. O2 captures every residual future. No outcome or probability changes.

## Corrected valuation bridge

USD millions except per-share amounts.

| Outcome | PV explicit owner cash | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 1,242.314 | 1,456.806 | 199.235 | 2,898.355 | **135.46** |
| O2 | 941.644 | 952.468 | 199.235 | 2,093.347 | **97.83** |
| O3 | 645.374 | 570.973 | 199.235 | 1,415.582 | **66.16** |
| O4 | 371.120 | 566.304 | 199.235 | 1,136.659 | **53.12** |
| O5 | — | — | — | 0 | **0.00** |

The complete calculation is reproducible in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/NIC/NIC-20261111T060748Z-e56e/workings/04-refute-recompute.ps1>) (`SHA-256 4CCB921A54A82C94ABE54D707B14BD8209FCA65BED19C3A09E53C0BC70946F78`).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Opening earning assets counted non-interest-bearing cash and omitted loans held for sale. The 3Q26 balance sheet separates `$103.443m` cash due from banks from interest-earning deposits and reports `$9.080m` loans held for sale; the NIM footnote includes loans held for sale in average loans. Correct opening earning assets to no more than `$13,198.072m`. | Confirmed | Yes | O1 **−$0.96 to −$1.07**; O2 **−$0.65 to −$0.73**; O3 **−$0.38 to −$0.42**; O4 **−$0.39 to −$0.44**; O5 `$0`; weighted **−$0.69 to −$0.77**, bounds. Final values use the minimum certain correction. |
| R2 | Assumption | The charter/FDIC position is obtainable by bank rivals, and the company says loyalty is readily influenced and digital delivery weakens geographic ties. OCC’s 2026 de novo policy further reduces the entry barrier. Reclassify the charter as support rivals can obtain, local density as a result rather than cause, and acquired relationships as contingent; cap unsupported O1 terminal NOPAT RONC at `r`. | Confirmed | Yes | O1 **−$5.75 estimate**; O2–O5 `$0`; weighted **−$1.90 estimate**. |
| R3 | Calculation error | Terminal RONC used common NI and owner reinvestment rather than NOPAT and total investment. Correct measures are O1 11.5507%, O2 9.1524%, O3 6.9255%, O4 6.9338% before R2. | Confirmed | Yes | `$0` for every outcome and weighted value; disclosure/formula correction only. |
| R4 | Assumption | Period 1 is described as a 50/315-day component build, but the script applies annual outcome drivers directly; the printed stub is not a separate schedule component. No numerical 2027 guidance or valuation-date balance sheet establishes a superior replacement. | Partly confirmed | No | Cannot compute from available evidence; the missing inputs are November 11 balances and quarterly 2027 guidance. |
| R5 | Assumption | The operating balance sheet balances only after deriving an undisclosed net-other-operating-assets plug. The plug stays positive, so no arithmetic imbalance is reproduced, but its asset and wholesale-funding composition lacks filing support. | Partly confirmed | No | Cannot compute without component forecasts for non-earning assets, other operating liabilities and wholesale funding. |
| R6 | Assumption | The `$199.235m` excess asset is based on a 2% operating-cash judgment, not a filed distributable amount. Regulatory capital, liquidity and bank-to-parent dividend restrictions may reduce availability. | Unresolved | No | Cannot compute because no primary source discloses the distributable amount or an alternative minimum cash balance. |
| R7 | Assumption | The challenge that outcomes overlap or omit futures does not survive the ordered O5→O4→O3→O1→O2 rule; corrected schedules trigger only their assigned conditions and O2 remains exhaustive. | Rejected | No | `$0` for every outcome and weighted value. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform Compounding | 142.16 | **135.46** |
| O2 Mature Regional | 98.49 | **97.83** |
| O3 Franchise Erosion | 66.54 | **66.16** |
| O4 Credit Impairment | 53.51 | **53.12** |
| O5 Recap/Resolution | 0.00 | **0.00** |
| Probability-weighted total | 103.50 | **100.91** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | 0.33 | **$135.46** |
| O2 | Mature Regional | 0.45 | **$97.83** |
| O3 | Franchise Erosion | 0.12 | **$66.16** |
| O4 | Credit Impairment | 0.08 | **$53.12** |
| O5 | Recap/Resolution | 0.02 | **$0.00** |
| **Total / weighted value** |  | **1.00** | **$100.91** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.33 → 0.33 | $142.16 → $141.20 |
| R1 | O2 | 0.45 → 0.45 | $98.49 → $97.83 |
| R1 | O3 | 0.12 → 0.12 | $66.54 → $66.16 |
| R1 | O4 | 0.08 → 0.08 | $53.51 → $53.12 |
| R2 | O1 | 0.33 → 0.33 | $141.20 → $135.46 |
| R3 | O1–O4 | Unchanged | Unchanged; terminal-return disclosure corrected |