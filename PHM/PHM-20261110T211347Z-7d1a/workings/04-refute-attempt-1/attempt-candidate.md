# PulteGroup, Inc. (NYSE: PHM) — Refute stage

**Conclusion:** One material valuation error was confirmed. The model used the November 9 Treasury yield even though Treasury’s November 10 observation was available. Correcting `r` from **9.29% to 9.39%** lowers the probability-weighted value from **$90.72 to $89.68 per share**. No outcome or probability changes.

Amounts are USD millions except shares and per-share values. “Sourced” means reported by the cited primary source; “derived” means reproduced from those inputs; “judgment” identifies an assumption.

The independent calculations are in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/PHM/PHM-20261110T211347Z-7d1a/workings/04-refute-recompute.ps1>). It imports only the prior model’s input register and independently rebuilds revenue, statements, owner cash, operating balance sheets, terminal values, and discounting.

## Findings

### R1 — The hurdle rate used a stale Treasury observation

**Confirmed calculation error; applied.**

The model used the November 9 nominal ten-year par yield of 4.88%. Treasury’s table contains a newer **November 10, 2026 observation of 4.98%**. The model was completed after that daily observation was available, so its own “newest published value” rule requires 4.98%. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 10 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

Damodaran’s latest qualifying ERP remains **4.41% as of November 1, 2026**, trailing twelve months with adjusted payout. [Aswath Damodaran, *Equity Risk Premiums*, current update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.”

Derived without intermediate rounding:

`r = 0.0498 + 0.0441 = 0.0939`, or **9.39%**.

The corrected rate was applied to every explicit cash flow, terminal reinvestment calculation, terminal value and O5 capital call. Signed per-share effects are:

- O1: **−$1.08**
- O2: **−$1.45**
- O3: **−$0.73**
- O4: **−$0.96**
- O5: **$0.00** after the common-equity floor
- Weighted: **−$1.04**

### R2 — The TTM bridge classified two asset-backed liabilities incorrectly

**Confirmed calculation error; applied to the baseline.**

The prior TTM bridge treated Financial Services warehouse flows as ordinary net borrowing even though the mortgage debt is secured by, and exists with, residential mortgage loans held for sale. It also omitted cash flows for liabilities related to consolidated inventory not owned, which likewise fund an operating asset.

The filings report:

- FY2025 homebuilding note repayments of $24.508, Financial Services net borrowing of $5.432, and a $2.638 net repayment of inventory-not-owned liabilities.
- 9M26 homebuilding debt issuance less repayment of $182.093, Financial Services repayment of $149.093, and a $5.075 inventory-liability repayment.
- 9M25 homebuilding repayment of $9.163, Financial Services repayment of $122.683, and a $7.338 inventory-liability repayment.

Sources: [PulteGroup, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), cash-flow statement, pp.43–44; [PulteGroup, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), cash-flow statement, p.7. The mortgage facility was secured by loans held for sale and had $383.245 outstanding against $433.947 of loans at September 30. [Q3 2026 10-Q, Note 4 and MD&A, pp.16–17 and 35](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

Derived TTM classification:

| Component | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Homebuilding net borrowing | (24.508) | 182.093 | (9.163) | **166.748** |
| Mortgage-warehouse operating funding | 5.432 | (149.093) | (122.683) | **(20.978)** |
| Inventory-not-owned operating funding | (2.638) | (5.075) | (7.338) | **(0.375)** |

Corrected working-capital investment is:

`727.079 − (−20.978) − (−0.375) = 748.432`.

Corrected owner cash is:

`1,796.341 + 113.584 − 109.536 − 748.432 − 12.708 + 166.748 = 1,205.997`.

That is a **7.5487%** TTM owner-cash margin, versus 7.5511% previously. The $0.375 reduction does not change the DCF because the model already netted the mortgage asset and warehouse liability on its opening operating balance sheet and did not mechanically calibrate forecast cash to the TTM total.

### R3 — “Normalized owner cash” was undefined in the partition rule

**Confirmed assumption defect; applied as a definition correction.**

The weigh stage used “normalized owner-cash margin,” while the model tested the policy bridge without defining normalization. That made the assignment rule less observable than claimed.

The corrected partition definition is:

> Partition-test owner cash equals net income attributable to common, adjusted only for separately quantified unrelated one-offs with a supportable tax effect, plus D&A, less capex, working-capital investment and other reinvestment, plus homebuilding net borrowing. Mortgage warehouse and inventory-linked funding are operating liabilities. Outcome-defining land charges and construction claims are not normalized away.

The representative schedules contain no unrelated one-off adjustment, so their test margins remain unchanged. O2 still first passes in P5 and O3 in P2. Probabilities and values are unaffected.

### R4 — O2’s relative-growth flag was asserted rather than forecast

**Confirmed assumption defect; applied.**

The model inserted a binary relative-growth flag. Reconstructing the tested variable from its closing schedules supplies the missing evidence:

| Period | Active-adult closings | Other closings | Active-adult growth | Other growth | Relative test |
|---|---:|---:|---:|---:|---:|
| P4 | 11,507 | 23,363 | 13.91% | 3.90% | 1 |
| P5 | 12,832 | 23,831 | 11.51% | 2.00% | 1 |

Total closings were 34,870 in P4 and 36,663 in P5, both above the 29,572-home 2025 benchmark. Combined with active-adult shares of 33% and 35%, owner-cash margins of 8.11% and 10.81%, and debt/capital of 12.45%, the complete O2 test still passes in P5. Signed effect: **$0.00**.

### R5 — Controlled lots were omitted from the modeled O3 test

**Confirmed schedule omission; applied as a conservative bound.**

The partition allows its land-retrenchment condition to pass if either controlled lots or annual land spending falls 25%. The schedules forecast spending but not controlled lots.

The filing reports 224,275 controlled lots at September 30, 2026, of which 55% were optioned and only 37% developed. The 25% reduction threshold is therefore **168,206 lots**. [Q3 2026 10-Q, MD&A, controlled-lots table, p.27](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

A conservative check treating the omitted lot-count branch as passed does not change a representative assignment:

- O1, O2 and O4 have no second O3 condition, so the O3 count remains below two.
- O3 already passes in P2 through two-period low margin and land spending.
- O5 has priority over O3.

This bounds the valuation effect at **$0.00 for the modeled paths**, although an actual future assignment still requires the filed controlled-lot count.

### R6 — The 93% terminal operating-NWC ratio lacks historical support

**Unresolved assumption; not applied.**

Comparable operating NWC—inventory plus mortgage loans net of warehouse funding plus unconsolidated investments, less accounts payable and customer deposits—was:

| Period | Operating NWC | Revenue | NWC/revenue |
|---|---:|---:|---:|
| 2024 | 11,770.337 | 17,946.950 | 65.58% |
| 2025 | 12,061.360 | 17,311.953 | 69.67% |
| September 2026 / TTM | 13,019.909 | 15,976.123 | 81.50% |
| Model P10 | — | — | **93.00%** |

The historical figures come from the [2025 10-K balance sheets, pp.42–43](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) and [Q3 2026 10-Q balance sheet, p.3](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

The 93% ratio is a labeled judgment intended to fade balance-sheet returns below the hurdle after the time-boxed land position expires. History does not establish that this particular ratio is wrong, but neither does it support it. A valid correction cannot be calculated by changing NWC alone: lower capital intensity would require a correspondingly lower competitive margin or another reinvestment mechanism to maintain the no-structural-moat terminal-return constraint. The signed per-share effect therefore cannot be established without replacing one unsupported joint assumption with another.

### R7 — The weigh-stage owner-cash ranges contradicted the modeled bridges

**Confirmed assumption/documentation defect; applied to the operating-path descriptions.**

The model schedules, rather than the weigh-stage prose, are the correct side of the contradiction because they calculate the required owner-cash bridge explicitly:

| Outcome | Corrected description of modeled owner-cash margins |
|---|---|
| O1 | P2–P10 ranges from 14.71% during inventory release to 3.46% after terminal fade, not 5%–9% throughout |
| O2 | 8.11%–11.52% in P4–P7, fading to 7.97%, 4.79% and 3.07% in P8–P10 |
| O3 | 6.11%–23.05% in P1–P4 because inventory liquidation releases cash despite weak earnings; 2.19%–4.08% in P5–P10 |
| O4 | 10.43%–13.31% during P1–P4 as working-capital release offsets claims expense; 3.05%–8.02% afterward |
| O5 | −3.41% in P1 and −0.30% in P2, consistent with the original description |

This correction changes no schedule, probability or value.

### R8 — The competitive-advantage classification survived challenge

**Objection rejected; not applied.**

The only classified moat remains narrow and time-boxed: ownership or contractual control of particular entitled or developed parcels. The benefit is access to the exact parcel without rebidding; the barrier is the existing ownership, option and entitlement position; and the end condition is sale, construction, expiry, abandonment, adverse approval, uneconomic demand or competing supply.

Evidence against broader durability remains strong: 55% of lots are optioned, only 37% are developed, remaining option purchase commitments are approximately $9.4 billion, and Pulte says competition for well-positioned land is robust. [Q3 2026 10-Q, MD&A p.27](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

No brand, scale, liquidity, backlog or active-adult demand claim was promoted to a structural moat. Margins fade and terminal returns remain below the corrected hurdle. Signed effect: **$0.00**.

## Corrections and independent model checks

### Corrected constants

**Derived:** `r = 4.98% Treasury + 4.41% ERP = 9.39%`.

Unchanged constants:

- Valuation date: **November 10, 2026**
- Diluted shares: **185.291754 million**
- Excess assets: **$369.902 million**
- Homebuilding debt: **$1,808.896 million**
- Opening invested capital: **$14,534.955 million**
- `L`: **12.445143%**

The share count remains the October 15 cover-page count plus Q3’s diluted-over-basic effect. [Q3 2026 10-Q, cover and p.4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

### Recomputed TTM baseline

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 17,311.953 | 11,365.375 | 12,701.205 | **15,976.123** |
| Net income attributable to common | 2,218.730 | 1,294.726 | 1,717.115 | **1,796.341** |
| D&A | 112.507 | 76.626 | 75.549 | **113.584** |
| Capex | 122.716 | 78.221 | 91.401 | **109.536** |
| Reported-component WC investment | 731.072 | 852.490 | 856.483 | **727.079** |
| SBC, already expensed | 54.823 | 44.718 | 43.221 | **56.320** |

All six calculations reproduce. Sources are the [2025 10-K, statements of operations and cash flows, pp.42–44](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) and [Q3 2026 10-Q, pp.4 and 7](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

### Period-one owner-cash bridges

The corrected rate does not change operating schedules or borrowing shares.

| Outcome | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,809.93 | 104.34 | (112.37) | (63.07) | (16.05) | 10.85 | **1,733.62** |
| O2 | 1,928.27 | 116.72 | (141.73) | (819.86) | (33.35) | 109.30 | **1,159.34** |
| O3 | 905.71 | 92.36 | (63.94) | **+1,937.25 release** | (7.10) | (243.75) | **2,620.53** |
| O4 | 1,692.49 | 104.12 | (112.13) | **+45.14 release** | (16.02) | (2.63) | **1,710.97** |
| O5 | 5.27 | 83.63 | (38.60) | (489.31) | — | — | **(439.00)** |

### Period-one guidance and run-rate test

| Outcome | Home revenue vs FY26 guide | Total revenue vs Q3 run rate | GM vs 24.75% midpoint | Capex vs Q3 run rate | D&A vs Q3 run rate |
|---|---:|---:|---:|---:|---:|
| O1 | +2.77% | +0.99% | −0.28% | +22.55% | −2.27% |
| O2 | +6.92% | +4.90% | +0.99% | +54.57% | +9.33% |
| O3 | −9.14% | −10.61% | −21.00% | −30.27% | −13.50% |
| O4 | +2.55% | +0.77% | −0.29% | +22.28% | −2.48% |
| O5 | −17.79% | −19.06% | −42.89% | −57.91% | −21.67% |

The original explanations remain sufficient: P1 is mostly calendar 2027; O2 includes amenity-community development; O3 and O5 encode their defining stresses; and capex is anchored to the outcome mechanisms rather than Q3’s unusually low annualization. Company guidance is from [PulteGroup, Q3 2026 guidance deck, pp.4 and 8–9](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf).

### Corrected valuation mechanics

| Outcome | PV explicit cash | PV terminal | Excess assets | Equity/unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 8,828.590 | 8,034.947 | 369.902 | 17,233.439 | **$93.01** |
| O2 | 10,190.901 | 10,690.596 | 369.902 | 21,251.400 | **$114.69** |
| O3 | 7,298.839 | 5,349.784 | 369.902 | 13,018.526 | **$70.26** |
| O4 | 8,447.584 | 7,130.513 | 369.902 | 15,947.999 | **$86.07** |
| O5 | (423.042) | — | Consumed | **(423.042) unfloored** | **$0.00 floor** |

The independent old-rate reconstruction exactly reproduced the original unrounded values before substituting 9.39%. The probability sum is exactly **1.00**. The operating balance-sheet identity had a maximum absolute error of **$0.000000** in every outcome.

### Terminal and fade checks

| Outcome | Terminal balance-sheet return | Terminal reinvestment rate | Implied return on new capital | Corrected value | P5 ratios held |
|---|---:|---:|---:|---:|---:|
| O1 | 9.04% | 26.67% | 9.38% | $93.01 | $118.94 |
| O2 | 9.15% | 26.64% | 9.39% | $114.69 | $167.51 |
| O3 | 8.83% | 26.75% | 9.35% | $70.26 | $75.15 |
| O4 | 8.96% | 26.66% | 9.38% | $86.07 | $106.17 |

All supported terminal returns remain at or below the corrected 9.39% hurdle. Holding P5 ratios raises every value, confirming that the competitive fade is economically material. The evidence does not support removing that fade because no structural moat was established.

### Corrected partition application

Assignment order remains O5, O4, O3, O2, then residual O1:

1. O5 upon bankruptcy, liquidation, missed or accelerated material debt, distressed exchange, going-concern qualification or lender-driven common-equity impairment through P10.
2. O4 upon qualifying three-period construction claims of at least $654.798, absent O5.
3. O3 upon any two of:

   - Three-period land charges of at least $704.525.
   - Home gross margin at or below 21% for two periods with identified land, pricing or incentive causes.
   - Controlled lots at or below 168,206 or annual land spending at or below $3.975 billion because positions have become uneconomic.
   - Correctly defined policy owner-cash margin at or below 3% for two periods.

4. O2 when active-adult share, relative closing growth, owner-cash margin and debt/capital tests hold for two consecutive P3–P10 periods.
5. O1 receives the complete residual.

Priority eliminates overlap; O1 makes the partition exhaustive. O5’s simultaneous land-reset conditions remain subordinate to O5. The representative assignments remain O1 at P10, O2 in P5, O3 in P2, O4 in P3 and O5 in P2.

No company filing or announcement published after the November 10 valuation date was identified by the November 10, 2026, 19:34 CST recheck. No market quote, consensus estimate, target price or reverse DCF entered the review.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Treasury’s November 10 ten-year par yield was 4.98%, not the November 9 4.88% used. Correct `r` is 9.39%; rerun every DCF and O5 capital call. | Confirmed | Yes | O1 −$1.08; O2 −$1.45; O3 −$0.73; O4 −$0.96; O5 $0.00; weighted **−$1.04**, exact |
| R2 | Calculation error | TTM bridge classified $20.978 of mortgage-warehouse repayment as ordinary borrowing and omitted a $0.375 inventory-linked liability repayment. Correct WCI is $748.432, homebuilding net borrowing $166.748 and owner cash $1,205.997. | Confirmed | Yes | O1–O5 and weighted **$0.00**; baseline-only correction |
| R3 | Assumption | “Normalized owner cash” was undefined while schedules used the policy bridge. Define the observable test bridge and retain outcome-defining land and claims costs. | Confirmed | Yes | O1–O5 and weighted **$0.00** |
| R4 | Assumption | O2’s relative-growth flag was not forecast. Derived P4/P5 active-adult growth of 13.91%/11.51% exceeded other-buyer growth of 3.90%/2.00%; complete O2 test still passes P5. | Confirmed | Yes | O2 and weighted **$0.00** |
| R5 | Assumption | Controlled lots, one branch of the O3 retrenchment test, were not forecast. Treating it as passed cannot give O1, O2 or O4 a second land condition; O3 already passes and O5 has priority. | Confirmed | Yes, as a bound | O1–O5 and weighted **$0.00 bound** |
| R6 | Assumption | Terminal NWC/revenue of 93% exceeds observed 2024, 2025 and September 2026 ratios of 65.58%, 69.67% and 81.50% and lacks direct primary support. | Unresolved | No | O1–O4 and weighted cannot be computed without jointly replacing terminal margin and capital intensity; O5 $0.00 |
| R7 | Assumption | Weigh-stage owner-cash ranges conflict with calculated schedules because inventory releases produce high cash in O3/O4 and competitive fade lowers late O1/O2 cash. Correct the descriptions, not the schedules. | Confirmed | Yes | O1–O5 and weighted **$0.00** |
| R8 | Assumption | Challenge to the land-position moat fails: exact-parcel control is a present barrier, but remains narrow and time-boxed; no structural moat supports terminal excess returns. | Rejected | No | O1–O5 and weighted **$0.00** |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Adaptive through-cycle operation | $94.09 | **$93.01** |
| O2 Active-adult share capture | $116.14 | **$114.69** |
| O3 High-cost land reset | $70.99 | **$70.26** |
| O4 Construction-claims disruption | $87.03 | **$86.07** |
| O5 Capital restructuring | $0.00 | **$0.00** |
| **Weighted** | **$90.72** | **$89.68** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Adaptive through-cycle operation | 49% | **$93.01** |
| O2 | Active-adult share capture | 20% | **$114.69** |
| O3 | High-cost land reset | 24% | **$70.26** |
| O4 | Construction-claims disruption | 5% | **$86.07** |
| O5 | Capital restructuring | 2% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$89.68** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 49% → 49% | $94.09 → **$93.01** |
| R1 | O2 | 20% → 20% | $116.14 → **$114.69** |
| R1 | O3 | 24% → 24% | $70.99 → **$70.26** |
| R1 | O4 | 5% → 5% | $87.03 → **$86.07** |
| R1 | O5 | 2% → 2% | $0.00 → **$0.00** |
| R1 | Weighted | 100% → 100% | $90.72 → **$89.68** |
| R2 | O1–O5 | Unchanged | Unchanged; TTM owner cash $1,206.372 → **$1,205.997** |
| R3 | O1–O5 | Unchanged | Unchanged; partition margin definition corrected |
| R4 | O2 | 20% → 20% | $114.69 → **$114.69** |
| R5 | O1–O5 | Unchanged | Unchanged under conservative controlled-lot bound |
| R7 | O1–O5 | Unchanged | Unchanged; operating-path descriptions corrected |