# RKLB refutation — November 15, 2026

The earlier model is materially overstated. Five applied corrections reduce the probability-weighted value from **$3.5758 to $3.3794 per share**, a **$0.1965** reduction. Probabilities and outcome definitions remain unchanged.

All linked sources were retrieved November 15, 2026, between approximately 02:38 and 03:04 CST. Figures are USD millions unless identified otherwise.

## Findings

### R1 — Period-1 acquisition D&A was understated

The acquisition cases used period-1 D&A of $113–120 million while claiming to consolidate Iridium for 4.5 months. Iridium’s latest quarter alone reported $62.094 million of D&A. A consistent period-1 construction is:

\[
90.000 + 62.094(4)(4.5/12)=\mathbf{183.141}
\]

Here $90 million is the model’s standalone Rocket Lab period-1 D&A and $93.141 million is 4.5 months of Iridium’s annualized latest-quarter amount. This does not add prospective purchase-accounting amortization, so it is not aggressive. [Rocket Lab Q3 2026 Form 10-Q, cash-flow statement and PP&E/intangible notes](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [Iridium Q3 2026 Form 10-Q, statement of operations, D&A row](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).

Correcting D&A raises I1 and I2 by $0.0800 each and the weighted value by $0.0480. I3 and I4 remain at the equity floor.

### R2 — Exactly $3.0 billion was not enough transaction cash, and the deal debt was overstated

The latest Rocket Lab filing says the transaction requires **over $3.0 billion** for cash consideration, repayment of acquisition debt, and transaction expenses. The model nevertheless deducted exactly $3.0 billion and called the remaining $941.849 million an acquisition-path excess asset. [Rocket Lab Q3 2026 Form 10-Q, MD&A “Liquidity and Capital Resources” and Note 1 “Iridium Transaction”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).

The reconstructed central closing requirement is:

| Component | Amount | Status |
|---|---:|---|
| 106.158479m Iridium shares × $27 | $2,866.278933 | Derived from latest shares and signed consideration |
| Aireon term loan remaining at modeled June 30, 2027 close | 155.312500 | Derived from $175m original principal and contractual amortization |
| Aireon seller loan | 183.400000 | Sourced fact |
| Equity issuance costs | 18.000000 | S-4/A estimate |
| Transaction costs paid at closing | 229.236000 | S-4/A estimate |
| **Reconstructed cash requirement** | **$3,452.227433** | Derived estimate |

The S-4/A says the remaining additional Aireon indebtedness is expected to be repaid at closing. Its pro-forma cash adjustment separately identifies cash consideration, issuance costs and closing transaction costs. [Rocket Lab/Iridium S-4/A, Note 2 at pp. 41–42 and Note 5 at pp. 46–48](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm). Iridium’s filing identifies the $175 million Aireon term loan, its amortization schedule, and the $183.4 million seller loan. [Iridium Q3 2026 Form 10-Q, Note 5 “Debt,” Aireon loans](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).

Consequently:

- Deal excess assets fall from **$941.849 million to $489.621567 million**.
- Opening deal debt falls from **$2,126.879 million to $1,771.760250 million** because the Aireon loans are repaid.
- Deal \(L\) falls from **22.399329% to 18.659379%**.

This correction lowers I1 by $0.4277, I2 by $0.3899 and weighted value by $0.2460. Because final transaction costs and closing balances can change, these effects are estimates, not sourced future facts.

### R3 — Period-1 interest omitted 7.5 months on Rocket Lab’s existing debt

The model charged only 4.5 months of interest on the entire combined opening debt. Only acquired debt should receive partial-year treatment; Rocket Lab’s own $17.379 million debt is outstanding for the full period.

The corrected calculation is:

\[
\text{Rocket debt}\times r_d+
\text{retained Iridium debt}\times r_d\times4.5/12
\]

This lowers I1 and I2 by approximately $0.0010 each and weighted value by $0.0006. It is small but reproducible.

### R4 — Terminal owner cash was grown wholesale instead of rebuilding period 11

The model used:

\[
TV=\frac{OCF_{10}(1+g)}{r-g}
\]

That incorrectly grows period-10 interest and taxes in the same proportion as operating items. The corrected calculation rebuilds period 11:

- revenue, EBIT, D&A, capex and working capital at terminal growth;
- interest on period-11 opening debt;
- taxes on corrected pretax income;
- net borrowing equal to terminal \(L\) times terminal net investment.

Then:

\[
TV=\frac{OCF_{11}}{r-g}
\]

The weighted correction is **+$0.0055 per share**. Corrected terminal owner cash is $521.743 million for I1, $237.476 million for I2, $12.306 million for I3, $308.365 million for I5 and $154.740 million for I6. I3 still has no common value after the equity floor.

### R5 — Deal dilution improperly depended on a market quotation

The model used 41.259372 million merger shares, derived in the S-4/A using a 0.3894 exchange ratio based on an August market quotation. The policy prohibits the market quote from choosing an assumption.

The signed agreement instead establishes a contractual exchange-ratio range of 0.24–0.40. Using the contractual maximum provides a transparent dilution bound:

\[
106.158479\times0.40=\mathbf{42.463392\ shares}
\]

Existing owners’ combined-company share therefore falls from 94.371994% to **94.217256%**. [Rocket Lab Q3 2026 Form 10-Q, Note 1, exchange-ratio definition](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).

This reduces weighted value by $0.0033. The exact closing dilution remains unresolved because it depends on the future ten-day VWAP; the corrected values use the maximum-share bound.

### R6 — Electron learning was not established as a moat

The research classified Electron production and launch learning as “process power and learning curve.” The filing supports the favorable result—cost per launch declined from $7.0 million in 2023 to $4.8 million in 2025—but attributes the decline to **efficiencies of scale**. It supplies no comparable rival cost, exclusive process, or evidence that a rival at similar volume could not reproduce it. [Rocket Lab 2025 Form 10-K, MD&A “Revenue and Cost Per Launch” and “Cost of Revenues”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm).

It is therefore reclassified to **Not moat — result mistaken for cause/capability claim**. It remains relevant to launch margins and outcome probabilities. The Mahia site remains a time-boxed cornered resource.

The valuation effect is zero: no terminal RONIC or balance-sheet ROIC above the 9.56% hurdle depended on Electron learning.

### R7 — A full operating balance sheet was not built

The model rolls a single invested-capital total:

\[
IC_t=IC_{t-1}+\text{net investment}_t
\]

It does not separately forecast receivables, inventory, contract assets, payables, contract liabilities, PP&E, intangibles and other operating balances. The scalar IC and debt rolls reconcile by construction, but a full balance-sheet balancing test cannot be performed.

This is confirmed but not applied because the missing schedules do not establish a direction or magnitude for a valuation correction. It remains a model-completeness limitation.

## Corrections and checks

### Rate and baseline

The hurdle remains correct:

\[
r=5.1500\%+4.4100\%=\mathbf{9.5600\%}
\]

The Treasury component is the November 13, 2026 nominal 10-year par yield from the [Treasury Daily Par Yield Curve table, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). The ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP from the [Damodaran ERP page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The independently re-entered TTM baseline exactly reproduces the research stage:

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $601.799 | $702.248 | $422.147 | **$881.900** |
| Net income | (198.209) | (173.957) | (145.287) | **(226.879)** |
| D&A | 43.935 | 57.651 | 29.191 | **72.395** |
| Capex | 156.285 | 84.185 | 106.631 | **133.839** |
| Working-capital investment | 63.327 | 60.638 | 15.947 | **108.018** |
| SBC | 71.099 | 66.001 | 52.894 | **84.206** |

Each result is FY2025 + 9M26 − 9M25, derived from the [Rocket Lab 2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm) and [Q3 2026 Form 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).

The owner-cash bridge also reproduces:

\[
-226.879+72.395-133.839-108.018-73.120
=\mathbf{-469.461}
\]

After $44.271 million of acquisition reinvestment, unnormalized TTM owner cash is **negative $513.732 million**. SBC remains expensed and is not added back.

### Corrected valuation components

| Outcome | PV explicit owner cash | Terminal value at t10 | PV terminal value | Excess assets | Current-owner allocation | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| I1 | $(176.380) | $7,390.134 | $2,965.733 | $489.622 | 94.2173% | $4.4654 | **$4.4654** |
| I2 | (329.572) | 3,363.688 | 1,349.881 | 489.622 | 94.2173% | 2.0563 | **2.0563** |
| I3 | (1,970.719) | 174.310 | 69.952 | 489.622 | 94.2173% | (1.9217) | **0.0000** |
| I4 | (2,482.632) | — | — | 489.622 | 94.2173% | (2.7141) | **0.0000** |
| I5 | (1,277.564) | 4,367.775 | 1,752.831 | 3,941.849 | 100% | 6.3845 | **6.3845** |
| I6 | (339.199) | 2,191.787 | 879.585 | 3,941.849 | 100% | 6.4786 | **6.4786** |
| I7 | (819.412) | — | — | 3,941.849 | 100% | 4.5132 | **4.5132** |

### Tests that did not produce a correction

- The independently reconstructed original DCF values matched the model to less than $0.0001 per share: I1 $4.814550, I2 $2.359345, I3 $0, I4 $0, I5 $6.383374, I6 $6.478657 and I7 $4.513179.
- Probabilities sum to exactly **1.000000000000**. The close/no-close partition is exhaustive, I3 solvent impairment remains distinct from I4 restructuring, and no overlapping tail justified changing an outcome or probability.
- Period-1 revenue, EBIT-margin and capex deviations were disclosed and tied to backlog, partial Iridium consolidation, Neutron investment or the particular outcome mechanism. D&A was the reproduced contradiction.
- The independently reproduced pre-fade values are I1 $0, I2 $0, I3 $0, I5 $1.721537, I6 $4.912334 and I7 $4.290983. This confirms the original conclusion that integrated value depends heavily on replacement capex fading after the disclosed cycle.
- Working-capital and SBC arithmetic, the owner-cash convention, constant standalone share count, and equity floor were applied consistently.
- No primary evidence disproved the zero common-recovery judgment in I4, although asset-level collateral and priority evidence remains insufficient to affirmatively estimate a recovery.

The reproducible audit is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261115T074403Z-5399/workings/04-refute-audit.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Deal-case period-1 D&A of $113–120m did not represent 4.5 months of Iridium. Latest-quarter Iridium D&A supports derived period-1 D&A of $183.141m. Correct all deal cases to that amount. | Confirmed | Yes | I1 +$0.0800; I2 +$0.0800; I3/I4 $0 reported because the floor binds, with unfloored effects +$0.0752/+0.0648; weighted **+$0.0480 exact**. |
| R2 | Assumption | Treating “over $3.0bn” as exactly $3.0bn overstated deal excess cash and retained debt that the S-4/A says will be repaid. Reconstructed closing cash is $3,452.227m; excess becomes $489.622m and deal \(L\) becomes 18.6594%. | Partly confirmed because final costs remain estimates | Yes | I1 −$0.4277; I2 −$0.3899; I3/I4 $0 reported, unfloored −$0.3627/−$0.5650; weighted **−$0.2460 estimate**. |
| R3 | Calculation error | Period-1 interest applied 4.5/12 to Rocket Lab’s own opening debt as well as acquired debt. Charge Rocket debt for the full year and retained Iridium debt for 4.5 months. | Confirmed | Yes | I1 −$0.0010; I2 −$0.0010; I3/I4 $0 reported, unfloored −$0.0011/−$0.0012; weighted **−$0.0006 exact**. |
| R4 | Calculation error | Terminal value scaled period-10 owner cash wholesale. Rebuild period 11 with terminal operating ratios, opening-debt interest, tax and terminal net borrowing. | Confirmed | Yes | I1 +$0.0068; I2 +$0.0112; I3 $0 reported, unfloored +$0.0140; I5 +$0.0011; I6 −$0.000023; weighted **+$0.0055 exact**. |
| R5 | Assumption | The 0.3894 merger exchange ratio was selected using an August market quotation, contrary to policy. Use the signed agreement’s maximum 0.40 ratio as a dilution bound: 42.463392m shares. | Confirmed | Yes | I1 −$0.0073; I2 −$0.0034; I3/I4 $0 reported; weighted **−$0.0033 bound**. |
| R6 | Assumption | Electron’s cost decline is attributed by the filing to scale efficiencies; no exclusive process or rival cost comparison demonstrates process power. Reclassify it as not a moat and retain it only in margin/outcome analysis. | Confirmed | Yes | **$0 exact** for every outcome and weighted value because no above-hurdle terminal return depended on it. |
| R7 | Assumption | The model rolls only aggregate invested capital and therefore does not provide a balanceable operating balance sheet by account. Add operating-asset and operating-liability schedules in any subsequent rebuild. | Confirmed | No | Cannot be computed: missing account-level forecasts prevent establishing direction or magnitude. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| I1 Integrated Network | $4.8145 | **$4.4654** |
| I2 Network Anchor | 2.3593 | **2.0563** |
| I3 Merger Overreach | 0.0000 | **0.0000** |
| I4 Capital Restructuring | 0.0000 | **0.0000** |
| I5 Launch Prime | 6.3834 | **6.3845** |
| I6 Standalone Platform | 6.4787 | **6.4786** |
| I7 Standalone Retrenchment | 4.5132 | **4.5132** |
| **Probability-weighted** | **$3.5758** | **$3.3794** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| I1 | Integrated Network | 32% | **$4.4654** |
| I2 | Network Anchor | 28% | **$2.0563** |
| I3 | Merger Overreach | 15% | **$0.0000** |
| I4 | Capital Restructuring | 3% | **$0.0000** |
| I5 | Launch Prime | 12% | **$6.3845** |
| I6 | Standalone Platform | 8% | **$6.4786** |
| I7 | Standalone Retrenchment | 2% | **$4.5132** |
| **Probability-weighted scenario value** |  | **100%** | **$3.3794** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | I1 | 32% → 32% | $4.8145 → $4.8946 |
| R1 | I2 | 28% → 28% | 2.3593 → 2.4394 |
| R1 | I3 | 15% → 15% | 0.0000 → 0.0000 |
| R1 | I4 | 3% → 3% | 0.0000 → 0.0000 |
| R1 | Weighted | 100% → 100% | $3.5758 → $3.6238 |
| R2 | I1 | 32% → 32% | $4.8946 → $4.4668 |
| R2 | I2 | 28% → 28% | 2.4394 → 2.0494 |
| R2 | I3 | 15% → 15% | 0.0000 → 0.0000 |
| R2 | I4 | 3% → 3% | 0.0000 → 0.0000 |
| R2 | Weighted | 100% → 100% | $3.6238 → $3.3778 |
| R3 | I1 | 32% → 32% | $4.4668 → $4.4659 |
| R3 | I2 | 28% → 28% | 2.0494 → 2.0484 |
| R3 | I3 | 15% → 15% | 0.0000 → 0.0000 |
| R3 | I4 | 3% → 3% | 0.0000 → 0.0000 |
| R3 | Weighted | 100% → 100% | $3.3778 → $3.3772 |
| R4 | I1 | 32% → 32% | $4.4659 → $4.4727 |
| R4 | I2 | 28% → 28% | 2.0484 → 2.0596 |
| R4 | I3 | 15% → 15% | 0.0000 → 0.0000 |
| R4 | I5 | 12% → 12% | 6.3834 → 6.3845 |
| R4 | I6 | 8% → 8% | 6.4787 → 6.4786 |
| R4 | Weighted | 100% → 100% | $3.3772 → $3.3827 |
| R5 | I1 | 32% → 32% | $4.4727 → $4.4654 |
| R5 | I2 | 28% → 28% | 2.0596 → 2.0563 |
| R5 | I3 | 15% → 15% | 0.0000 → 0.0000 |
| R5 | I4 | 3% → 3% | 0.0000 → 0.0000 |
| R5 | Weighted | 100% → 100% | $3.3827 → **$3.3794** |
| R6 | All | Unchanged | **$3.3794 → $3.3794** |