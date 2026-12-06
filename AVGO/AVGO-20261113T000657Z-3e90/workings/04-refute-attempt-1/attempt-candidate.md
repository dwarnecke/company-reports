# Broadcom Inc. (AVGO) — Refute Stage

**Valuation and evidence cutoff: November 12, 2026.** Amounts are USD millions unless stated otherwise. **S** = sourced fact, **D** = derived amount, **J** = judgment.

Two corrections are applied:

1. The “P3 ratios held” sensitivity was calculated incorrectly. This changes sensitivity values but not the representative outcome values.
2. The diluted-share count credited a treasury-stock-method repurchase funded by future, unrecognized SBC. Removing that accretion increases diluted shares from **4,894.629865m to 4,944.629865m D**, reducing the probability-weighted value from **$229.34 to $227.02 per share D**.

No outcome or probability changes.

## Findings

### R1 — The pre-fade sensitivity did not hold P3 ratios through the fade

The model-stage script left P4–P10 unchanged and substituted P3 only at the terminal date. The same terminal index also changed tax and interest rates, although the report described the sensitivity as holding only operating margin, D&A, capex, NWC and other-reinvestment ratios. See [03-model-dcf.ps1, terminal calculation](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/03-model-dcf.ps1:151).

The corrected calculation holds P3 operating ratios from P4 through P10 and at the terminal date, while retaining the stated tax, interest and revenue paths.

| ID | Reported P3 sensitivity | Correct fade, original shares | Isolated correction |
|---|---:|---:|---:|
| O1 | $398.78 | $390.02 | $(8.76) |
| O2 | $196.28 | $195.59 | $(0.69) |
| O3 | $195.52 | $189.09 | $(6.43) |
| O4 | $51.40 | $44.07 | $(7.33) |
| O5 | Not applicable | Not applicable | — |
| **Probability-weighted** | **$236.50** | **$231.53** | **$(4.96)** |

This error does not affect the base outcome values.

### R2 — Dilution was understated by 50 million shares

The latest 10-Q reports:

- Cover-page shares outstanding at August 28, 2026: **4,773.629865m S**.
- Q3 basic weighted-average shares: **4,766m S**.
- GAAP dilutive equity-award effect: **121m S**.
- GAAP diluted weighted-average shares: **4,887m S**.
- Unvested RSUs outstanding at August 2: **165m S**.

Broadcom explains that the GAAP treasury-stock method assumes future, unrecognized SBC expense can be used to repurchase shares. Its Q3 non-GAAP reconciliation removes that assumed repurchase and adds **50m shares S** to the diluted denominator. [Broadcom Q3 FY2026 Form 10-Q, Note 5, filing pp. 13–14](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [Broadcom Q3 FY2026 results, diluted-share reconciliation and footnote 1](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial).

Because this model expenses SBC and explicitly prohibits buyback accretion, that noncash assumed repurchase should not reduce dilution:

\[
4{,}773.629865+121+50
=\mathbf{4{,}944.629865\ million\ shares}.
\]

| ID | Modeled value | Corrected value | Effect |
|---|---:|---:|---:|
| O1 | $397.62 | $393.60 | $(4.02) |
| O2 | $179.49 | $177.67 | $(1.81) |
| O3 | $185.32 | $183.44 | $(1.87) |
| O4 | $65.24 | $64.58 | $(0.66) |
| O5 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$229.34** | **$227.02** | **$(2.32)** |

### R3 — Terminal excess-return support is not fully demonstrated, but the evidence does not justify a valuation correction

The modeled terminal returns on new capital are **22.8% in O1, 18.6% in O2 and 19.1% in O3**, above the 9.51% hurdle.

The current barrier is real: Broadcom reports approximately 19,000 issued patents, existing trade-secret protections, IP licensing revenue and semiconductor patents expiring through 2044. Thus issued IP remains in force after P10 ends in 2036. The infrastructure-software source code is separately protected by copyrights and trade secrets. [Broadcom FY2025 Form 10-K, “Intellectual Property,” filing pp. 8–9](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm).

Evidence against indefinite durability is also explicit. Each semiconductor generation requires another competitive design win; customers may cancel, use internally designed products or select rivals, and Broadcom may be unable to resell custom products. [Broadcom FY2025 Form 10-K, “Winning business in the semiconductor solutions industry,” filing pp. 15–16](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm).

The research classification therefore holds through and beyond P10, but the model does not demonstrate what portion of terminal invested capital is protected by patents expiring by 2044, longer-lived trade secrets or the software moat. Segment invested capital is not disclosed. An immediate whole-company cap of terminal RONIC at `r` would reduce O1 by $41.81, O2 by $6.89 and O3 by $8.42, for a $16.79 weighted reduction, but that is an overly broad downside bound: it would remove excess returns even while issued IP remains in force and would also remove the software moat. It is not applied.

### R4 — AI-rack “other reinvestment” cannot be verified separately from working capital and SPV funding

The 10-Q’s **$126.821bn S** of purchase commitments is described as primarily inventory, which is already represented in the modeled NWC balances. The subsequent 8-K says financing partners take on only “a portion” of rack purchase and lease agreements; it does not disclose that portion. Broadcom retains residual-value support of as much as **$43bn S**. [Broadcom Q3 Form 10-Q, Note 10, filing pp. 20–21](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [Broadcom October 27, 2026 Form 8-K, Item 2.03](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm).

Accordingly, the model cannot establish how much of its separate “other reinvestment” is:

- Supplier advances outside NWC;
- AVGO-funded rack equipment;
- Residual-value support; or
- Inventory already captured in NWC.

The model labeled these amounts as judgments and disclosed the missing funded percentage. The evidence does not establish a corrected amount or even a definite direction, so no change is applied. A future model should roll supplier advances and AVGO rack assets separately rather than using a revenue percentage.

### Outcomes and probabilities

The outcome partition survives challenge:

1. O5 first captures an uncured default that forces restructuring.
2. O4 captures impairment/default while Broadcom remains solvent.
3. O3 requires surviving contracts but delayed deployment.
4. O1 and O2 then divide timely delivery by whether subsequent design generations renew.

O1 and O2 can have overlapping FY2028 revenue without overlapping causal tails because their distinction becomes observable in later design awards. O3 excludes impairment; O4 excludes restructuring; O5 is separately valued through the creditor mechanism. The probabilities total **1.000000000000 D** and their rationales do not contradict primary evidence.

No Broadcom filing later than the October 27 Form 8-K was available by the November 12 valuation cutoff; Q4/FY2026 results were scheduled for December 9. [Broadcom SEC filings list](https://investors.broadcom.com/financial-information/broadcom-inc-sec-filings).

## Corrections and independent recomputation

The calculations are reproducible in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/04-refute-audit.ps1). Decimal test: `7 / 4 = 1.75`. Script SHA-256: `B0337E1ECDAE5793B87F27D1BB108B09A73BF18C0CB47ED7E8DFCA322703FC71`.

### TTM baseline

The FY2025 inputs come from Broadcom’s consolidated statements of operations and cash flows; YTD figures come from the Q3 FY2026 statements. [Broadcom FY2025 Form 10-K, financial statements, filing pp. 47–50](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm); [Broadcom Q3 FY2026 Form 10-Q, financial statements, filing pp. 2–5](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

| Line | FY2025 | YTD FY2026 | YTD FY2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 63,887 | 71,089 | 45,872 | **89,104** |
| Common net income | 23,126 | 29,747 | 14,608 | **38,265** |
| D&A | 8,775 | 6,531 | 6,542 | **8,764** |
| Capex | 623 | 1,013 | 386 | **1,250** |
| Working-capital investment | 4,882 | 9,996 | 3,860 | **11,018** |
| Other long-term reinvestment | 3,618 | (1,036) | 2,295 | **287** |
| Net borrowing | (2,812) | (6,054) | (4,145) | **(4,721)** |

Owner cash recomputes as:

\[
38{,}265+8{,}764-1{,}250-11{,}018-287-4{,}721
=\mathbf{29{,}753}.
\]

The research-stage baseline is confirmed with no correction.

### Rate, leverage and excess assets

The Treasury’s November 12 nominal 10-year par yield was **5.10% S**. Damodaran’s November 1 trailing-12-month adjusted-payout implied ERP was **4.41% S**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

\[
r=0.0510+0.0441=\mathbf{0.0951}.
\]

Other confirmed constants:

\[
IC=59{,}419+99{,}690-13{,}975=145{,}134
\]

\[
L=59{,}419/145{,}134
=\mathbf{40.9407857566\%}.
\]

Excess assets remain **$13,975m J**. No excess-asset income is forecast, so the amount is added once.

### Period-1 tests

Benchmarks are annualized Q3 revenue of **$118.364bn D**, normalized GAAP operating margin of **54.31% D**, capex of **$2.128bn D**, D&A of **$8.852bn D** and tax of **14.32% D**. Q4 guidance annualizes to **$139.2bn revenue D**, **$5.6bn capex D**, 66% non-GAAP operating margin and 16% non-GAAP tax. [Broadcom Q3 FY2026 results, highlights and Q4 outlook](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial).

| ID | Revenue | Op. margin | Capex | D&A | Tax rate | Test |
|---|---:|---:|---:|---:|---:|---|
| O1 | 167.5bn | 50% | 6.700bn | 9.213bn | 17% | Above Q4 revenue guidance because it uses the FY2027 AI target; margin is below normalized Q3 |
| O2 | 157.5bn | 50% | 5.985bn | 9.135bn | 17% | Above Q4 guidance but below the model-stated FY2027 target |
| O3 | 132.5bn | 35% | 4.638bn | 8.878bn | 17% | Below guidance; depressed margin and delayed capex are consistent with deployment deferral |
| O4 | 106.5bn | (5)% | 2.130bn | 8.840bn | 0% | The impairment mechanism, not an ordinary forecast, explains the large departure |
| O5 | 90.0bn | (20)% | 0.900bn | 7.200bn | 0% | Workout mechanism; guidance comparison is not economically meaningful |

The 66% margin and 16% tax guidance are non-GAAP and cannot be substituted directly into GAAP owner cash. The departures exceeding the policy thresholds were already tied to each outcome’s mechanism. No additional P1 correction is supported.

### Independent DCF recomputation

All P1–P10 schedule lines were recalculated from the segment revenue arrays and operating assumptions. The maximum difference from any modeled schedule field was `0.000000000000`; every owner-cash identity, invested-capital roll-forward, debt roll-forward and segment-revenue addition also balanced to `0.000000000000`.

| ID | PV of P1–P10 | PV of terminal | Excess assets | Equity PV | Value on modeled shares | Corrected value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 725,305.4 | 1,206,913.4 | 13,975.0 | 1,946,193.8 | $397.62 | **$393.60** |
| O2 | 478,457.9 | 386,103.1 | 13,975.0 | 878,536.0 | $179.49 | **$177.67** |
| O3 | 434,509.5 | 458,579.4 | 13,975.0 | 907,063.8 | $185.32 | **$183.44** |
| O4 | 109,155.2 | 196,206.1 | 13,975.0 | 319,336.3 | $65.24 | **$64.58** |

O5 owner cash independently recomputes to **$(66,547.7)m D**. Discounting it one year and adding excess assets gives **$(46,793.6)m D**, or **$(9.46) per corrected diluted share D**. The $0 common-equity floor still binds.

The no-borrowing and rate sensitivities also reproduced exactly on the modeled denominator:

| ID | Net borrowing = 0 | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|
| O1 | $371.37 | $489.06 | $334.32 |
| O2 | $172.45 | $205.85 | $159.53 |
| O3 | $175.68 | $216.01 | $162.20 |
| O4 | $58.67 | $77.46 | $55.96 |

### Terminal economics

| ID | Terminal NOPAT | Terminal net investment | `g / reinvestment rate` | Compared with `r` |
|---|---:|---:|---:|---|
| O1 | 193,273.6 | 33,936.0 | 22.78% | Above |
| O2 | 77,080.0 | 10,340.0 | 18.64% | Above |
| O3 | 91,950.7 | 12,034.0 | 19.10% | Above |
| O4 | 46,695.6 | 10,398.6 | 8.98% | Below |

The arithmetic is correct. R3 records the unresolved evidentiary weakness in assigning the excess return across segments and beyond current issued-IP lives.

### Corrected P3-ratio sensitivity

This table applies both R1’s corrected fade and R2’s corrected diluted-share denominator.

| ID | Corrected base | Corrected P3-ratios-held sensitivity |
|---|---:|---:|
| O1 | $393.60 | $386.08 |
| O2 | $177.67 | $193.61 |
| O3 | $183.44 | $187.18 |
| O4 | $64.58 | $43.63 |
| O5 | $0.00 | Not applicable |
| **Probability-weighted** | **$227.02** | **$229.19** |

## Source register

All online sources were retrieved or reopened on **November 12, 2026 at approximately 19:12 CST**.

| Publisher and source | Precise locator | Use |
|---|---|---|
| Broadcom Inc., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm), filed December 18, 2025 | Business/IP pp. 8–9; risks pp. 15–16; statements pp. 47–50 | FY2025 baseline, IP barriers and design-win erosion |
| Broadcom Inc., [Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), filed September 10, 2026 | Cover; statements pp. 2–5; EPS pp. 13–14; SBC p. 18; commitments pp. 20–21 | YTD baseline, balance sheet, dilution, commitments |
| Broadcom Inc., [Q3 FY2026 results](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial), September 2, 2026 | Financial highlights; Q4 outlook; diluted-share reconciliation and footnote 1 | Run rate, guidance and 50m dilution adjustment |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 12, 2026 row; 10-year column | 5.10% risk-free term |
| Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 adjusted-payout trailing-12-month ERP | 4.41% ERP |
| Broadcom Inc., [October 27, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm) | Item 2.03 | Partial SPV funding, 72.5% support formula and $43bn maximum |
| Broadcom Inc., [SEC filings list](https://investors.broadcom.com/financial-information/broadcom-inc-sec-filings) | Latest listed filing, October 27, 2026 | Post-cutoff filing check |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The reported pre-fade sensitivity changed only the terminal index and unintentionally changed terminal tax and interest. Correct calculation holds P3 operating margin, D&A, capex, NWC and other-reinvestment ratios from P4 onward while preserving tax and financing paths. | Confirmed | Yes | Base O1–O5 and weighted value: **$0.00**. Isolated P3-sensitivity effects: O1 **−$8.76**, O2 **−$0.69**, O3 **−$6.43**, O4 **−$7.33**, weighted **−$4.96** |
| **R2** | Assumption | The 4,894.629865m share count used a GAAP treasury-stock effect that assumes future unrecognized SBC can repurchase shares. The policy permits no buyback accretion; Broadcom quantifies this offset at 50m shares. Corrected count is 4,944.629865m. | Confirmed | Yes | O1 **−$4.02**, O2 **−$1.81**, O3 **−$1.87**, O4 **−$0.66**, O5 **$0.00**, weighted **−$2.32**, all estimates |
| **R3** | Assumption | Current issued IP remains in force after P10, but current patents expire by 2044 and semiconductor design wins must be renewed. The model does not allocate invested capital or terminal returns between semiconductor IP, software IP and unprotected activity. Recommend a segment-capital bridge and explicit post-IP fade when data permit. | Partly confirmed | No | Immediate whole-company RONIC cap at `r`, an intentionally conservative downside bound: O1 **−$41.81**, O2 **−$6.89**, O3 **−$8.42**, O4/O5 **$0.00**, weighted **−$16.79**. Not a supported central correction |
| **R4** | Assumption | The $126.821bn commitments are primarily inventory while the model separately forecasts NWC; SPVs take only an undisclosed portion of rack obligations. Supplier advances, inventory and AVGO rack assets cannot be separated from the disclosed data. Recommend separate operating-asset schedules. | Unresolved | No | Cannot compute: the missing funded share and asset classification can make value either higher through double-count removal or lower through additional AVGO funding |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Platform renewal | $397.62 | **$393.60** |
| O2 — Contract harvest | $179.49 | **$177.67** |
| O3 — Deployment deferral | $185.32 | **$183.44** |
| O4 — Contract impairment | $65.24 | **$64.58** |
| O5 — Capital workout | $0.00 | **$0.00** |
| **Probability-weighted scenario value** | **$229.34** | **$227.02** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform renewal | 0.30 | **$393.60** |
| O2 | Contract harvest | 0.36 | **$177.67** |
| O3 | Deployment deferral | 0.21 | **$183.44** |
| O4 | Contract impairment | 0.10 | **$64.58** |
| O5 | Capital workout | 0.03 | **$0.00** |
| **Total / probability-weighted scenario value** |  | **1.00** | **$227.02** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | All | 1.00 → 1.00 | $229.34 → $229.34; isolated weighted P3 sensitivity corrected from $236.50 → $231.53 |
| R2 | O1 | 0.30 → 0.30 | $397.62 → **$393.60** |
| R2 | O2 | 0.36 → 0.36 | $179.49 → **$177.67** |
| R2 | O3 | 0.21 → 0.21 | $185.32 → **$183.44** |
| R2 | O4 | 0.10 → 0.10 | $65.24 → **$64.58** |
| R2 | O5 | 0.03 → 0.03 | $0.00 → **$0.00** |
| R2 | All | 1.00 → 1.00 | **$229.34 → $227.02** |