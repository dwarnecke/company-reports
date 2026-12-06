# Vertiv Holdings Co — Refute

The corrected probability-weighted scenario value is **$137.14 per share**, down from the modeled **$142.38**. Two findings change value:

1. The newest Treasury observation on the November 10, 2026 valuation date was **4.98%**, not 4.88%, making `r = 9.39%`.
2. The terminal Gordon formula assumed owner cash immediately grew at `g`, but debt and interest do not. Correctly valuing that transition reduces every operating outcome.

The five outcomes and their probabilities remain unchanged. `[S]` means sourced fact, `[D]` derived calculation and `[J]` judgment. Amounts are USD millions except per-share data.

## Findings

### 1. The model used a stale Treasury observation

The model used November 9’s 4.88% yield. Treasury’s November 10 row, now the newest observation on the valuation date, reports a **4.98% nominal 10-year par yield**. Damodaran’s November 1 trailing-12-month adjusted-payout ERP remains 4.41%.

`r = 0.0498 + 0.0441 = 0.0939`, or **9.39%**. `[D]`

Holding the original terminal formula constant, the correction changes:

| Outcome | 9.29% value | 9.39% value | Effect |
|---|---:|---:|---:|
| O1 Architecture leader | 257.60 | 252.90 | **(4.70)** |
| O2 Balanced scaling | 124.87 | 122.98 | **(1.89)** |
| O3 Execution overload | 63.79 | 62.85 | **(0.95)** |
| O4 Buildout reversal | 30.98 | 30.52 | **(0.47)** |
| O5 Financial distress | 0.00 | 0.00 | **0.00** |
| Probability-weighted | 142.38 | 139.98 | **(2.39)** |

### 2. The terminal Gordon formula overvalued all operating outcomes

The model used:

`TV10 = owner cash P11 / (r − g)`

That formula requires owner cash from P12 onward to grow immediately at `g`. It does not, because each period charges interest on opening debt while debt grows through `L × net investment`.

The independently calculated P12/P11 owner-cash growth was:

| Outcome | Terminal `g` | Actual P12/P11 owner-cash growth |
|---|---:|---:|
| O1 | 3.50% | 3.258843% |
| O2 | 3.00% | 2.563847% |
| O3 | 2.50% | 1.942194% |
| O4 | 2.00% | 1.647758% |

With terminal ratios fixed, define:

- `k = capex/revenue − D&A/revenue + other/revenue + (NWC/revenue × g/(1+g))`
- `b = operating margin × (1−tax) − (1−L) × k`
- `q = interest rate × (1−tax)`

The exact value at P10 of cash from P11 onward is:

`TV10 = b×R11/(r−g) − q×[D10/r + L×k×R11/(r×(r−g))]`

At the corrected 9.39% rate:

| Outcome | Original-formula TV10 | Exact TV10 | Per-share effect |
|---|---:|---:|---:|
| O1 | 152,438.0 | 148,523.0 | **(4.06)** |
| O2 | 62,277.2 | 59,384.5 | **(3.00)** |
| O3 | 32,926.0 | 30,970.1 | **(2.03)** |
| O4 | 16,993.1 | 16,355.6 | **(0.66)** |
| Probability-weighted effect |  |  | **(2.84)** |

### 3. Terminal returns were calculated on net income rather than NOPAT

The reported reinvestment rates and incremental returns used net income after interest. Return on operating invested capital should match total net investment with **NOPAT**.

Corrected calculations are:

| Outcome | NOPAT reinvestment rate | `g / reinvestment rate` | Balance-sheet incremental NOPAT return | Corrected `r` |
|---|---:|---:|---:|---:|
| O1 | 17.7184% | 19.7535% | 19.0855% | 9.39% |
| O2 | 27.7054% | 10.8282% | 10.5128% | 9.39% |
| O3 | 31.2737% | 7.9939% | 7.7990% | 9.39% |
| O4 | 23.0739% | 8.6678% | 8.4979% | 9.39% |

This is a disclosure error with no DCF effect. O1 and O2 have terminal returns above `r`. Research’s installed-equipment switching costs and lifecycle-service relationship are named structural moats that can support some excess return. However, Vertiv does not disclose the modeled service mix, attachment rate or segment invested capital needed to establish that these moats support the whole-company O1 return or all of O2’s excess. That remains an unapplied assumption limitation.

### 4. The O3 code did not implement a rolling two-period window

The partition requires at least two execution indicators within any rolling two-period window. The model code summed indicators occurring in the current period only.

The representative O3 path still passes because quality, delivery, impairment and roadmap indicators occur together in P2. Correcting the test therefore changes no current outcome, probability or value, but future applications must test whether each indicator occurred in either of the two periods.

### 5. UIG’s closing date was misstated

The model said the UIG cash payment occurred November 6. Vertiv’s Form 8-K states that the acquisition closed **October 27, 2026**, with approximately $1.45 billion paid at closing plus up to $1.15 billion of contingent cash consideration. The September 10-Q’s subsequent-event note instead says October 26, creating a one-day primary-source discrepancy; the transaction-specific October 27 Form 8-K is used here.

The correction has no value effect because either date precedes the November 10 valuation date and the $1.45 billion cash payment was already deducted.

## Primary-source register

All sources were retrieved or reopened November 10, 2026, approximately 7:31–7:42 p.m. CST.

- **F25:** Vertiv Holdings Co, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), Business pp. 5–10, statements pp. 60–63, debt Note 6 pp. 76–77 and equity Note 12 pp. 88–89.
- **Q326:** Vertiv Holdings Co, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), cover and statements pp. 2–5, acquisitions Note 3 pp. 9–10, revenue Note 4 pp. 11–12, debt Note 6 pp. 13–14, equity Note 12 p. 23 and MD&A pp. 30–35.
- **ER326:** Vertiv, [“Vertiv Reports Strong Third Quarter 2026”](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), guidance pp. 1–2 and statements pp. 5–9.
- **UIG8K:** Vertiv, [Form 8-K dated October 27, 2026](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067393/vrt-20261027.htm), Item 2.01.
- **Treasury:** U.S. Department of the Treasury, [“Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10, 2026 row, 10 Yr column.
- **ERP:** Aswath Damodaran, [“Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 ERP banner.
- **Polar/Vertiv:** Vertiv, [“Vertiv Targets Up to 30% More Cumulative AI Token Output…”](https://investors.vertiv.com/news/news-details/2026/Vertiv-Targets-Up-to-30-More-Cumulative-AI-Token-Output-in-First-12-Months-Using-NVIDIA-DSX-Polar-Deploys-Approach-at-Norway-Site/default.aspx), October 21, 2026, “Field Deployment” section.
- **Polar customer evidence:** Polar Data Centers, [current-locations HER disclosure](https://www.polardc.com/current-locations), HER row; and [“Polar Expands Partnership with Crusoe”](https://www.polardc.com/post/polar-expands-partnership-with-crusoe-in-norway-with-new-40mw-ai-infrastructure-development), October 21, 2026.
- **NVIDIA:** NVIDIA, [“NVIDIA Introduces DSX POD AI Factories…”](https://nvidianews.nvidia.com/news/nvidia-introduces-dsx-pod-ai-factories-to-accelerate-europes-infrastructure-deployment), October 21, 2026, partner list.
- **Infineon:** Vertiv, [“Vertiv and Infineon Deepen Strategic Partnership”](https://investors.vertiv.com/news/news-details/2026/Vertiv-and-Infineon-Deepen-Strategic-Partnership-for-Critical-Power-Infrastructure/default.aspx), November 4, 2026.

The SEC filing index showed no Vertiv filing later than October 28, and Vertiv’s investor-relations page showed no company announcement later than November 4. No post-valuation-date company filing or announcement was therefore available; the Treasury’s November 10 observation was the material same-day update.

## Baseline recheck

The TTM baseline independently re-performs as FY2025 plus 9M26 less 9M25. `[S: F25 statements pp. 60–63; Q326 statements pp. 2–5]`

| Line | FY2025 | 9M26 | 9M25 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 10,229.9 | 10,236.6 | 7,349.9 | **13,116.6** |
| Net income attributable to common | 1,332.8 | 1,652.4 | 887.2 | **2,098.0** |
| D&A | 308.6 | 331.4 | 220.3 | **419.7** |
| Total capex | 226.4 | 430.3 | 131.4 | **525.3** |
| Working-capital investment; negative is release | (339.3) | (540.5) | 166.7 | **(1,046.5)** |
| Net borrowing | (20.9) | 12.0 | (15.7) | **6.8** |

The raw policy bridge is:

`2,098.0 + 419.7 − 525.3 − (−1,046.5) + 6.8 = 3,045.7`

After identified cash acquisitions of 1,267.2 and a 29.0 affiliate investment:

`3,045.7 − 1,267.2 − 29.0 = 1,749.5`

The $1,046.5 working-capital release is not sustainable owner income: 9M26 deferred revenue supplied 2,312.9 of cash while receivables and inventory consumed 3,091.0. `[S: Q326 cash-flow statement p. 5 and Note 4 pp. 11–12]`

SBC remains expensed and is not added back. I found no debt double count or acquisition addback in the forward owner-cash schedules.

## Starting capital and financing

| Item | Amount |
|---|---:|
| September 30 equity | 5,502.0 |
| Less modeled excess assets | (1,511.7) |
| Operating equity | 3,990.3 |
| Debt | 2,928.5 |
| Operating invested capital | 6,918.8 |
| `L = debt / invested capital` | **42.32670405%** |

The 1,511.7 excess-asset amount remains an **upper bound**, not an established valuation-date fact:

`3,512.9 cash + 198.8 investments − 1,450.0 UIG cash − 750.0 operating cash = 1,511.7`

The KES consideration, UIG working-capital adjustment and October 1–November 10 operating cash generation are undisclosed. Consequently, an exact correction cannot be calculated. `[S: Q326 balance sheet and Note 3; UIG8K Item 2.01]`

The debt schedule applies `L` to each period’s net investment. In every independently reconstructed period:

- operating assets equal debt plus owner capital;
- ending debt equals `L × invested capital`; and
- the maximum balance-sheet and debt-share residual is **$0.000000000000**.

The current debt range, $850 million 2028 maturity, $2.5 billion revolver and $2.484 billion availability support continued financing in O1–O3 and constrain—but do not disprove—the O4 path. `[S: Q326 Note 6 pp. 13–14 and MD&A pp. 34–35]`

## Period-1 test

Common comparators are:

- Q4 revenue midpoint annualized: **17,652.0**
- Q3 revenue annualized: **17,251.2**
- Q4 adjusted-margin midpoint: **25.8%**
- Q3 adjusted/GAAP margins: **25.2% / 22.81%**
- FY2026 capex guidance at approximately 4%: **586.0**
- Q3 capex and D&A annualized: **567.2 / 431.6**
- Q3 reported tax rate: **23.15%**

`[S/D: ER326 guidance pp. 1–2 and statements pp. 5–9]`

| Outcome | Revenue; vs guidance/run rate | GAAP / adjusted-margin proxy | Capex; vs guidance/run rate | D&A; vs run rate | Tax |
|---|---|---|---|---|---:|
| O1 | 18,448.7; +4.51% / +6.94% | 23.5% / 25.5% | 737.9; +25.93% / +30.10% | 590.4; +36.78% | 24.0% |
| O2 | 17,617.2; −0.20% / +2.12% | 22.5% / 24.5% | 669.5; +14.24% / +18.03% | 563.8; +30.62% | 24.0% |
| O3 | 15,905.2; −9.90% / −7.80% | 17.0% / 19.5% | 556.7; −5.00% / −1.85% | 524.9; +21.61% | 25.0% |
| O4 | 13,149.3; −25.51% / −23.78% | 8.0% / 10.5% | 328.7; −43.90% / −42.04% | 460.2; +6.63% | 23.0% |

The large O1/O2 capex and D&A differences follow their high revenue and capacity/acquisition paths. O3’s lower margin and O4’s revenue, margin and capex reductions are their defining impairment mechanisms. I found no evidence-supported replacement inputs.

The model properly excludes receipts before November 11. It deducts the known UIG payment but takes no credit for undisclosed October operating cash. The remaining 41-day balance-sheet mismatch is real but unquantifiable.

## Owner-cash bridge check

| Outcome | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | = P1 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,179.2 | 590.4 | (737.9) | (236.4) | (922.4) | 553.0 | **2,425.7** |
| O2 | 2,896.8 | 563.8 | (669.5) | (420.9) | (528.5) | 446.6 | **2,288.3** |
| O3 | 1,913.7 | 524.9 | (556.7) | (1,375.2) | (477.2) | 797.5 | **827.0** |
| O4 | 692.7 | 460.2 | (328.7) | (1,998.8) | (65.7) | 818.2 | **(422.1)** |
| O5 | (474.3) | 480.0 | (240.0) | (2,220.9) | (180.0) | 0.0 | **(2,635.2)** |

## Corrected DCF recomputation

| Outcome | Revenue P1 / P5 / P10 | Owner cash P1 / P5 / P10 | PV explicit cash | Exact TV10 | PV terminal | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 18,448.7 / 35,624.9 / 52,091.1 | 2,425.7 / 6,400.1 / 8,691.9 | 35,682.9 | 148,523.0 | 60,536.5 | 97,731.1 | **248.84** |
| O2 | 17,617.2 / 25,592.6 / 32,015.5 | 2,288.3 / 3,756.9 / 3,874.2 | 21,406.3 | 59,384.5 | 24,204.5 | 47,122.6 | **119.98** |
| O3 | 15,905.2 / 18,555.6 / 22,682.8 | 827.0 / 1,648.6 / 2,219.7 | 9,750.5 | 30,970.1 | 12,623.1 | 23,885.3 | **60.82** |
| O4 | 13,149.3 / 9,947.1 / 11,756.1 | (422.1) / 741.3 / 1,233.9 | 3,548.1 | 16,355.6 | 6,666.4 | 11,726.2 | **29.86** |
| O5 | P1 revenue 12,000.0 | P1 owner cash (2,635.2) | P1 PV plus excess assets produces unfloored equity of (897.3) | — | — | floored at 0 | **0.00** |

All calculations are reproduced in [04-refute-independent-recompute.ps1](/C:/Users/Dylan/projects/company-reports/VRT/VRT-20261110T211347Z-4e38/workings/04-refute-independent-recompute.ps1:1).

## Fade sensitivity

The model’s reported “pre-fade” calculation actually freezes every operating ratio at P5. P5 is not a common pre-fade year: O1’s margin remains at its peak through P6, O2 begins fading after P4, and O3/O4 are recovery paths.

The calculation itself reproduces and is relabeled **P5-ratios-held sensitivity**:

| Outcome | Original P5-held result | Corrected P5-held result | Corrected base |
|---|---:|---:|---:|
| O1 | 271.57 | 262.82 | 248.84 |
| O2 | 143.70 | 139.78 | 119.98 |
| O3 | 57.14 | 55.20 | 60.82 |
| O4 | 23.02 | 23.07 | 29.86 |

The sensitivity highlights how much O1/O2 depend on their margin and reinvestment fades. It does not establish that P5 is economically the correct terminal state.

## Outcome and partition challenge

The probabilities still sum to exactly **1.000000000000**.

| Outcome | Partition test against schedule | Result |
|---|---|---|
| O5 Financial distress | Tested first; P1 owner cash is deeply negative and restructuring occurs in P2 | Passes O5 only |
| O4 Buildout reversal | Two consecutive broad revenue contractions plus cancellation/advance/capacity corroboration | Passes O4 after O5 is false |
| O3 Execution overload | External market remains healthy; multiple company-specific indicators occur together in P2 | Passes corrected rolling-window O3 test |
| O1 Architecture leader | Commercial/service evidence, required margin and owner-cash hits by P5, then persistence through P10 | Passes O1 after O3–O5 are false |
| O2 Balanced scaling | Fails every higher-priority completed test | Residual |

Priority removes overlap, and O2 remains jointly exhaustive. Acquisition failure belongs to O3 unless it creates O5 distress; a broad demand reversal belongs to O4. I found no omitted mechanism requiring a sixth outcome.

## Competitive-advantage challenge

- **Installed equipment and lifecycle service:** classification holds as asset-specific switching costs. Site records, qualification, compatibility and downtime risk can retain service and replacement demand. It erodes through equipment replacement, open architectures, third-party service and competitor qualification.
- **Global service/channel footprint:** classification holds against entrants, but not equally against Schneider, Eaton, Huawei and other global incumbents. It should not be read as exclusive ecosystem control.
- **Issued patents and trade secrets:** time-boxed classification holds. Undisclosed expiry and product/revenue mapping prevent patents from supporting terminal economics alone.
- **800VDC, liquid cooling, NVIDIA participation and Polar deployments:** remain product merit or commercial evidence, not moats. NVIDIA names Eaton, Schneider, Delta and numerous other partners.
- **Infineon agreement:** improves supply continuity, but the announcement discloses no exclusive supply, minimum purchase volume, price advantage or competitor exclusion. It is a condition inside O1–O3, not a cost moat.

The moat labels therefore remain unchanged. The unresolved issue is application: the model does not segment terminal revenue, service attachment or invested capital sufficiently to connect the structural service moat to O1’s roughly 19% terminal return.

## Newly incorporated outside topics

Polar provides favorable evidence omitted from the Weigh table:

- DRA01 is a **live 12 MW** modular AI facility developed with Vertiv.
- DRA02 is a planned additional 40 MW facility expected in late 2027.
- HER01 is a 41 MW first phase, scalable to 100 MW, but Polar describes it as in pre-design/development.

This corrects the overly broad statement that no commercial proof exists. It demonstrates commercial modular deployment but does not establish Vertiv share gain, contract economics, service attachment, 800VDC adoption or leadership-level returns. It therefore strengthens the O1/O2 rationale without requiring a probability change.

The three-year Infineon semiconductor agreement similarly reduces a supply-execution concern but provides no price, committed volume or exclusivity evidence. It conditions O1–O3 without changing the partition.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Outside discrepancy | Treasury’s November 10 row reports 4.98%, replacing November 9’s 4.88%; `r` is 9.39%, not 9.29%. | Confirmed | Yes | O1 **−$4.70**; O2 **−$1.89**; O3 **−$0.95**; O4 **−$0.47**; O5 $0.00; weighted **−$2.39**, exact |
| R2 | Calculation error | `OCF11/(r−g)` assumes cash immediately grows at `g`; debt-funded investment causes P12 cash growth to be lower. Exact continuation formula applied. | Confirmed | Yes | O1 **−$4.06**; O2 **−$3.00**; O3 **−$2.03**; O4 **−$0.66**; O5 $0.00; weighted **−$2.84**, exact |
| R3 | Calculation error | Terminal reinvestment and incremental returns used net income rather than NOPAT. | Confirmed | Yes | O1–O5 and weighted **$0.00**; disclosure-only |
| R4 | Calculation error | O3 code tested current-period indicator count, not a rolling two-period window. O3 still passes because multiple indicators occur in P2. | Confirmed | Yes | O1–O5 and weighted **$0.00** for representative paths |
| R5 | Outside discrepancy | Model stated a November 6 UIG close; transaction-specific Form 8-K reports October 27. | Confirmed | Yes | O1–O5 and weighted **$0.00** |
| R6 | Assumption | The 1,511.7 excess-asset input is only an upper bound because KES consideration, UIG adjustment and interim cash generation are undisclosed. | Confirmed | No | Cannot compute; affected equally across outcomes, but required cash and adjustment signs/amounts are missing |
| R7 | Assumption | Structural service moat exists, but whole-company service mix, attachment and capital are not disclosed sufficiently to support all O1/O2 terminal excess return. | Partly confirmed | No | Cannot compute without service revenue, NOPAT and invested capital by offering |
| R8 | Assumption | “Pre-fade” sensitivity actually froze P5 ratios; P5 is not a common pre-fade point. | Confirmed | Yes | O1–O5 and weighted **$0.00**; sensitivity relabeled |
| R9 | Outside discrepancy | Live Polar DRA01 and named DRA02/HER01 deployments were omitted from outside topics. They demonstrate commercialization but not leadership economics. | Confirmed | Yes, to rationale | O1–O5 and weighted **$0.00**; no probability or representative-path change |
| R10 | Outside discrepancy | Three-year Infineon agreement was omitted; it supports supply continuity but discloses no exclusivity, price or volume commitment. | Confirmed | Yes, to rationale | O1–O5 and weighted **$0.00** |
| R11 | Assumption | O1/O2 unwind negative NWC despite management’s aim to expand customer advances. Persistence could raise value, but advance timing and refund exposure are undisclosed. | Unresolved | No | Cannot compute; direction would be positive if advances persist without equivalent refund risk |
| R12 | Assumption | 392.746774 million shares combine cover-page shares with Q3 average incremental dilution, not an award-by-award valuation-date treasury-stock calculation. | Unresolved | No | Cannot compute without award quantities, exercise prices and valuation-date market inputs |
| R13 | Assumption | September 30 balances proxy November 10 except for UIG; the 41-day operating cash and working-capital change is missing. | Confirmed limitation | No | Cannot compute because no November 10 balance sheet or intervening cash-flow disclosure exists |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Architecture leader | 257.60 | **248.84** |
| O2 Balanced scaling | 124.87 | **119.98** |
| O3 Execution overload | 63.79 | **60.82** |
| O4 Buildout reversal | 30.98 | **29.86** |
| O5 Financial distress | 0.00 | **0.00** |
| Probability-weighted scenario value | 142.38 | **137.14** |

The unrounded weighted movement is `142.376276 → 137.141545`, or **−$5.234731 per share**. The displayed endpoints differ by $5.24 because each endpoint is independently rounded to cents.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 30% → 30% | $257.60 → $252.90 |
| R1 | O2 | 42% → 42% | $124.87 → $122.98 |
| R1 | O3 | 14% → 14% | $63.79 → $62.85 |
| R1 | O4 | 12% → 12% | $30.98 → $30.52 |
| R1 | O5 | 2% → 2% | $0.00 → $0.00 |
| R1 | Weighted | unchanged | $142.38 → $139.98 |
| R2 | O1 | 30% → 30% | $252.90 → $248.84 |
| R2 | O2 | 42% → 42% | $122.98 → $119.98 |
| R2 | O3 | 14% → 14% | $62.85 → $60.82 |
| R2 | O4 | 12% → 12% | $30.52 → $29.86 |
| R2 | O5 | 2% → 2% | $0.00 → $0.00 |
| R2 | Weighted | unchanged | $139.98 → $137.14 |
| R3 | O1–O5 | unchanged | unchanged; NOPAT disclosure corrected |
| R4 | O1–O5 | unchanged | unchanged; rolling-window test corrected |
| R5 | O1–O5 | unchanged | unchanged; UIG date corrected |
| R8 | O1–O5 | unchanged | unchanged; sensitivity relabeled |
| R9 | O1–O5 | unchanged | unchanged; probability rationale corrected |
| R10 | O1–O5 | unchanged | unchanged; outside-topic rationale corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Architecture leader | 30% | **$248.84** |
| O2 | Balanced scaling | 42% | **$119.98** |
| O3 | Execution overload | 14% | **$60.82** |
| O4 | Buildout reversal | 12% | **$29.86** |
| O5 | Financial distress | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$137.14** |