# LEN — Refute

The audit found one material historical cash-flow error, but no reproduced DCF arithmetic error. Correctly treating mortgage-warehouse and land-bank funding as operating liabilities reduces trailing owner cash flow from **$760.666 million to $437.443 million**. The modeled scenario values still independently reproduce to **$178.74, $59.18, $0, and $0 per share**, and the probability-weighted value remains **$77.85 per share**.

The cost-advantage moat is reclassified from structural to outcome-dependent. No probability or modeled value changes are supported. `[F]` means sourced fact, `[D]` derived amount, and `[J]` judgment.

## Findings

### R1 — Owner-cash bridge omitted land-bank funding

The historical bridge counted Financial Services warehouse borrowing as financial debt even though the model policy classifies asset-specific warehouse funding as an operating liability. More consequentially, it omitted cash flows from “liabilities related to consolidated inventory not owned,” even though Lennar says those liabilities primarily represent the option exercise price less Lennar’s deposit and exist because the related land remains recognized as inventory. [Lennar FY2025 Form 10-K, cash-flow statement and Note 2](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), pp. 52 and 57; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), cash-flow statement p. 6 and Note 2.

The corrected calculation is:

- `[D]` TTM warehouse-funding change:  
  `$(140.648) + $(205.861) − $(67.111) = $(279.398)m`.
- `[D]` TTM land-bank-funding change:  
  `$(564.055) + $(238.335) − $(479.167) = $(323.223)m`.
- `[D]` Policy working-capital investment:  
  `$1,148.711 − (−$279.398) − (−$323.223) = $1,751.332m`.
- `[D]` Financial net borrowing excluding warehouse funding:  
  `$497.548 − (−$279.398) = $776.946m`.
- `[D]` Corrected owner cash:  
  `$1,308.268 + $139.594 − $126.034 − $1,751.332 − (−$90.001) + $776.946 = $437.443m`.

Reclassifying warehouse funding changes both working capital and borrowing by equal amounts, so it has no net owner-cash effect. The previously omitted **$323.223 million land-bank repayment** causes the entire correction.

The forward schedules use explicit outcome-specific working-capital ratios, rather than mechanically starting from reported owner cash, so the correction does not by itself change their values. It does, however, make the low terminal working-capital ratios more demanding assumptions.

### R2 — O1’s terminal excess return has incomplete moat support

O1 assumes a **18.975% terminal return on new capital**, almost twice the 9.56% hurdle. Lennar has demonstrated a real operating benefit: construction cost per square foot fell 14% from Q4 2023 and cycle time reached 116 days. But management also said revenue per square foot fell 13%, and recent gross margins remained below large national competitors. [Lennar Q3 2026 call transcript](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q3-2026-len-earnings-call-transcript.pdf), p. 6.

Reverification found FY2025 homebuilding gross margins of 21.5% at D.R. Horton, 26.3% at PulteGroup and 21.2% at NVR, against Lennar’s 17.7%. [D.R. Horton FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm), Item 7, pp. 33 and 37; [PulteGroup FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), Item 7, p. 24; [NVR FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm), Item 7, p. 14.

That evidence supports a cost benefit against smaller builders, but does not establish the magnitude of a company-wide terminal advantage over national competitors. It also does not prove O1 wrong, because O1 is specifically the outcome where the manufacturing mechanism succeeds.

For scale:

- `[D/J]` Capping only terminal RONIC at `r` requires terminal net investment of **$1,569.485 million**, instead of $790.739 million, and reduces O1 to **$162.17 per share**.
- `[D/J]` Fading working-capital investment through years 6–10 to the resulting 2.677249% terminal ratio gives **$161.71 per share**.
- The indicated O1 effect is therefore **−$16.57 to −$17.03**, and the weighted effect **−$4.47 to −$4.60**.

This remains an unapplied sensitivity because the exact competitive return is not established by primary evidence.

### R3 — Cost-moat durability was misclassified

The research labeled Lennar’s purchasing, standardization and even-flow cost advantage “structural, but narrow,” while simultaneously making its existence conditional on sustained volume and stating that it ends if volume falls. Under the required taxonomy, that is **outcome-dependent**, not structural.

Corrected classification:

| Item | Segment | Bucket | Benefit | Barrier | End condition | Corrected durability |
|---|---|---|---|---|---|---|
| National purchasing, standardized product and even-flow trade scheduling | Whole company, principally the four homebuilding segments | Cost advantage | Lower construction, scheduling and overhead cost than smaller/local builders | Current national purchasing arrangements and dependable subcontractor volume that small builders cannot match | Volume loss, supplier or trade repricing, national-rival imitation, purchasing aggregation or execution failure | **Outcome-dependent:** holds in O1 and potentially O2 while volume is maintained; erodes in O3/O4 |

The model already relies on this moat only in O1, so the corrected label has no value effect. The parcel-specific homesite moat remains time-boxed and does not support terminal excess returns.

### R4 — Non-core investments are not proven realizable at carrying value

The model adds **$533.533 million** of Lennar Other investments to equity value. The filing supports the carrying amounts, but only $58.693 million is Level 1 quoted value. Another $72.7 million lacks readily available fair values, $38.804 million is Level 3 available-for-sale value, and $363.379 million consists of equity-method interests. [Lennar Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), segment balance sheet pp. 9–10 and fair-value Note 8 p. 21.

Carrying amount is the only complete sourced amount, so I have not substituted an arbitrary liquidation discount. If none of the $533.533 million were realizable, the bound would be **−$2.24 per share for O1 and O2**, zero for the floored O3/O4 values, and **−$1.73 weighted**.

### R5 — October debt was not established as refinancing

The model characterized the October financing as refinancing evidence. The primary documents do not say that:

- Lennar settled $600 million of new 5.70% and 5.95% notes on October 15. The prospectus says the approximately $594.5 million net proceeds were for general corporate purposes. [October notes 8-K](https://www.sec.gov/Archives/edgar/data/920760/000119312526422909/d11207d8k.htm), Item 8.01; [prospectus supplement](https://www.sec.gov/Archives/edgar/data/920760/000119312526421862/d184105d424b5.htm), pp. S-5 and S-12.
- On October 26, Lennar borrowed another $40 million under its term facility, also for working capital and general corporate purposes. [October 26 Form 8-K](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm), Item 1.01.

The corrected characterization is: **$640 million of gross debt was incurred after August 31; its cash balance and final use at the valuation date are unknown.** The August balance sheet remains the latest complete operating snapshot, but the debt should not be described as known refinancing.

A one-year after-tax interest-only estimate, with no offsetting income or repayment, is approximately **−$0.11 per share for O1/O2 and −$0.08 weighted**. The full effect cannot be computed without the cash balance, debt repayment and operating use of proceeds.

### R6 — O4’s zero recovery remains unsupported

O4 assigns zero common recovery without a liquidation balance sheet, asset haircuts or claim waterfall. That is conservative relative to the August reported common equity of $21.559 billion, although land, deposits, inventory and operating liabilities could lose substantial value during the assumed funding break.

Because O4 already has a **negative $2.425 billion present value before the equity floor**, an event-date common recovery must exceed approximately **$2.911 billion** at the end of period 2 before reported value becomes positive. As an illustration—not a recovery estimate—20% of current book common equity would produce **$4.91 per O4 share** and add only **$0.10** to weighted value. No evidence supports choosing that percentage, so zero recovery remains an unresolved judgment rather than a corrected assumption.

## Corrected baseline

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Corrected TTM |
|---|---:|---:|---:|---:|
| Revenue `[F/D]` | 34,186.934 | 22,605.467 | 24,819.325 | **31,973.076** |
| Net income attributable `[F/D]` | 2,078.179 | 818.031 | 1,587.942 | **1,308.268** |
| D&A `[F/D]` | 134.310 | 104.610 | 99.326 | **139.594** |
| Capex `[F/D]` | 188.629 | 40.829 | 103.424 | **126.034** |
| Policy working-capital investment `[D]` | 3,091.613 | 2,727.152 | 4,067.433 | **1,751.332** |
| Other identified reinvestment `[D]` | (27.823) | (94.761) | (32.583) | **(90.001)** |
| Financial net borrowing `[D]` | 1,852.140 | 216.147 | 1,291.341 | **776.946** |
| **Owner cash flow `[D]`** | **812.210** | **(1,534.432)** | **(1,159.665)** | **437.443** |

The corrected five-year working-capital history is:

| Fiscal year | Previously reported ratio | Correct policy ratio |
|---|---:|---:|
| 2021 | 6.09% | **3.85%** |
| 2022 | 6.89% | **4.24%** |
| 2023 | (1.67%) | **(0.64%)** |
| 2024 | 5.64% | **6.33%** |
| 2025 | 6.98% | **9.04%** |
| TTM August 2026 | 3.59% | **5.48%** |

These corrections derive from the filed cash-flow statements in Lennar’s FY2021–FY2025 Forms 10-K and Q3 2026 Form 10-Q. The FY2021–FY2022 warehouse and land-bank figures were rechecked in the [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm), consolidated cash-flow statement, pp. 51–52.

## Rate, timing and model tests

Security and date: **Lennar Corporation Class A common stock, NYSE: LEN; valuation date November 15, 2026.** `[F]` [Q3 2026 Form 10-Q cover](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

The hurdle independently reproduces:

`[D] r = 5.1500% Treasury + 4.4100% ERP = 9.5600%`.

The Treasury rate is the November 13, 2026 nominal 10-year par yield. [U.S. Treasury daily curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13 row, 10-year column. The ERP is Damodaran’s November 1 trailing-12-month adjusted-payout U.S. ERP. [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), Equity Risk Premiums header.

Other verified constants are 237.900239 million shares, $959.984 million modeled excess assets, $24,896.226 million opening invested capital and `L = 17.26065228%`.

### Period 1

| Outcome | Revenue | Difference from Q3 annualized revenue | EBIT margin vs. 5.7018% adjusted Q3 | Capex | D&A |
|---|---:|---:|---:|---:|---:|
| O1 | 32,628.500 | +1.38% | 8.0% | 163.143 | 130.514 |
| O2 | 30,800.000 | (4.30%) | 6.0% | 154.000 | 123.200 |
| O3 | 24,744.000 | (23.12%) | 2.5% | 98.976 | 98.976 |
| O4 | 18,795.000 | (41.60%) | (5.0%) | 46.988 | 75.180 |

Q3 annualized revenue was $32,184.476 million. The remaining 15/91 of current Q4 guidance contributes approximately $1,390.797 million of guided home-sale revenue. O1 and O2 are close to the run rate; O3 and O4 depart because their mechanisms explicitly include contraction and funding withdrawal. The 25% tax assumption is close to the 25.2% nine-month effective rate and management target.

No new period-1 calculation error was found. The standalone Q3 capex run rate is negative because nine-month net additions were below six-month additions; the model correctly used historical replacement ratios instead of extrapolating that non-sustainable amount.

### Discounting, terminal value and balance sheets

Independent direct calculations reproduced:

| Test | Result |
|---|---:|
| Probability total | **1.000000000000** |
| Weighted value | **$77.84950546/share** |
| Maximum operating-capital roll-forward residual | **$0.000000000000** |
| Maximum debt roll-forward/leverage residual | **$0.000000000000** |
| O1 terminal RONIC | **18.975000%** |
| O2 terminal RONIC | **6.589286%** |
| O3 terminal RONIC | **1.714286%** |

Holding period-5 growth and operating ratios instead of the model’s fade reproduced **$191.19 for O1, $60.03 for O2 and $0 for O3**. These match the model-stage sensitivities.

O3 and O4 remain distinct: O3 assumes continuing owner funding without formal default, while O4 requires lender or counterparty withdrawal and default/restructuring. O3’s negative terminal owner cash and zero equity are economically severe, but do not alone prove overlap under the stated owner-funding convention. No probability change is therefore supported.

No later LEN filing dated after the November 15 valuation date was available at retrieval. No market quote, price target, consensus estimate or reverse DCF entered any conclusion.

## Primary-source register

All sources were last checked on **November 15, 2026 at 02:48 CST**.

| Publisher and document | Precise locator |
|---|---|
| SEC/Lennar, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm) | Cover; cash-flow statement p. 6; segment assets pp. 9–10; Financial Services funding pp. 13–14; debt p. 20; fair-value disclosures p. 21 |
| SEC/Lennar, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm) | Cash-flow statement pp. 51–52; consolidated-inventory and land-option Note 2 pp. 57–58 |
| SEC/Lennar, [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828023001606/len-20221130.htm) | Cash-flow statement pp. 51–52; warehouse and inventory-not-owned funding |
| Lennar, [Q3 2026 call transcript](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q3-2026-len-earnings-call-transcript.pdf) | pp. 6–7, construction cost, cycle time, revenue per square foot and land-cost discussion |
| SEC/Lennar, [October notes prospectus](https://www.sec.gov/Archives/edgar/data/920760/000119312526421862/d184105d424b5.htm) | Cover, pp. S-5 and S-12 |
| SEC/Lennar, [October 26 Form 8-K](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm) | Item 1.01 |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | 2026 table, November 13 row, 10-year column |
| Aswath Damodaran/NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) | Equity Risk Premiums header, November 1, 2026 adjusted-payout figure |
| SEC/D.R. Horton, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/882184/000088218425000081/dhi-20250930.htm) | Item 7, pp. 33 and 37 |
| SEC/PulteGroup, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) | Item 7, pp. 22–25 |
| SEC/NVR, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm) | Item 7, p. 14 |

The decimal recomputation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261115T074402Z-09a3/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The historical bridge classified asset-specific warehouse funding as financial debt and omitted land-bank inventory funding. Correct policy WC is $1,751.332m, financial borrowing $776.946m and TTM owner cash $437.443m, not $760.666m. Correct the TTM bridge and five-year WC history. | **Confirmed** | **Yes** | O1 **$0.00**; O2 **$0.00**; O3 **$0.00**; O4 **$0.00**; weighted **$0.00 exact**. Forward schedules use explicit WC ratios. |
| **R2** | Assumption | O1’s 18.975% terminal RONIC is supported by demonstrated cost improvement against smaller builders, but not quantitatively supported against national rivals whose recent gross margins are higher. Retain only as an outcome-specific judgment; a cap at `r` is the relevant sensitivity. | **Partly confirmed** | No | O1 **−$16.57 to −$17.03 estimate**; O2/O3/O4 **$0.00**; weighted **−$4.47 to −$4.60 estimate**. |
| **R3** | Assumption | The purchasing/even-flow moat ends when volume falls and therefore is outcome-dependent, not structural. Reclassify it as holding in O1 and potentially O2 while scale persists; it erodes in O3/O4. | **Confirmed** | **Yes** | O1/O2/O3/O4 and weighted value: **$0.00 exact**; the model already invokes it only in O1. |
| **R4** | Assumption | The $533.533m Lennar Other carrying amount is not established as net realizable proceeds; only $58.693m is Level 1 quoted value. Retain carrying amount because it is the only complete sourced amount, but flag realization uncertainty. | **Unresolved** | No | Zero-realization bound: O1 **−$2.24**; O2 **−$2.24**; O3/O4 **$0.00** after floors; weighted **−$1.73 bound**. |
| **R5** | Outside discrepancy | The model called the October debt refinancing evidence, while the prospectus and 8-K say $640m was borrowed for general corporate purposes and do not disclose its ultimate use. Correct the characterization; await the FY2026 balance sheet for a numerical adjustment. | **Partly confirmed** | **Yes**, characterization only | Overall effect cannot be computed. One-year interest-only estimate: O1/O2 **−$0.11**; O3/O4 **$0.00** after floors; weighted **−$0.08 estimate**. |
| **R6** | Assumption | O4 assigns zero recovery without an asset-liquidation schedule. Current book equity contradicts certainty of zero, but distress haircuts and claim priority are unavailable. Build a recovery waterfall when evidence exists. | **Unresolved** | No | Not computable from disclosed liquidation data. Illustrative 20%-of-book recovery: O4 **+$4.91**, weighted **+$0.10 estimate**; other outcomes **$0.00**. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 — Manufacturing Flywheel | $178.74 | **$178.74** |
| O2 — Incentive Equilibrium | $59.18 | **$59.18** |
| O3 — Land-Bank Unwind | $0.00 | **$0.00**; unfloored equity $(9,984.574)m |
| O4 — Funding Break | $0.00 | **$0.00**; unfloored equity $(2,425.071)m |
| **Probability-weighted** | **$77.85** | **$77.85** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1–O4 | Unchanged | $178.74 / $59.18 / $0.00 / $0.00 → **unchanged** |
| R3 | O1 | 27% → **27%** | $178.74 → **$178.74** |
| R5 | O1–O4 | Unchanged | **Unchanged pending a reported post-financing balance sheet** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Manufacturing Flywheel | **27%** | **$178.74** |
| O2 | Incentive Equilibrium | **50%** | **$59.18** |
| O3 | Land-Bank Unwind | **21%** | **$0.00** |
| O4 | Funding Break | **2%** | **$0.00** |
|  | **Probability-weighted value** | **100%** | **$77.85** |