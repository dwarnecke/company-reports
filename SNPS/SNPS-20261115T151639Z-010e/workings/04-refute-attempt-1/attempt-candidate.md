# Refute findings

The corrected probability-weighted scenario value is **$226.71 per share**, up from **$224.33**. Two valuation changes are supported:

1. Restore the research-stage excess-assets input required by the modeling policy: **+$2.18 per share in every outcome**.
2. Delay O5’s margin deterioration to reflect existing contracts and backlog: **+$2.59 in O5**, or **+$0.21 probability-weighted**.

I also corrected overlapping outcome definitions without changing probabilities or values. The TTM baseline, hurdle rate, discounting, terminal-value arithmetic, financing roll-forward, probability sum, moat classification and 350/15-day timing survived the audit.

Classification below: **S** = sourced fact; **D** = derived amount; **J** = judgment. USD amounts are millions unless stated otherwise.

## R1 — Excess assets were changed contrary to policy

Confirmed and applied.

Research established excess assets of:

`$3,606.286 cash + $1.383 short-term investments − $1,500.000 operating minimum = $2,107.669 (D/J)`

The model replaced this with **$1,692.552**, adding estimated fourth-quarter and November cash generation and subtracting the October ASR payment. Those estimates were not reported balances, and the model rule specifically required “those research found” to enter at their amount.

The latest reported balance was $3,607.669 of cash and investments at July 31, while the October ASR involved a $1 billion payment and initial delivery of approximately 1.735 million shares. The actual November 15 cash balance was not disclosed. [Synopsys July 2026 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), pp. 1 and 15–16; [October 5 Form 8-K, Item 8.01 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308d8k.htm).

Correction:

`($2,107.669 − $1,692.552260) / 190.684646 shares = +$2.176980 per share (D)`

This increases every outcome and the weighted value by **$2.18 per share**.

This is a policy-compliant correction, not a claim that $2,107.669 was Synopsys’s actual excess cash on November 15. That valuation-date amount remains unknowable until a later reported balance sheet.

## R2 — The suspected one-day timing error is not an error

Rejected and not applied.

The model used 350 days from November 15, 2026 through October 31, 2027 and 15 days from October 31 through November 15. PowerShell date differences reproduce exactly:

- November 15, 2026 to October 31, 2027: **350 days**.
- October 31, 2027 to November 15, 2027: **15 days**.

The 350/15 allocation therefore correctly totals 365 days under the model’s period-end cash convention. An inclusive 351/14 alternative would lower the weighted value by approximately $0.03, but the evidence does not support adopting it.

## R3 — O5 assumes disruption faster than the contracted revenue base permits

Confirmed and applied as an assumption correction.

O5 originally reduced normalized GAAP operating margin to **12%, 11% and 10%** in periods 1–3. That conflicts with evidence supporting the outcome’s own statement that near-term displacement is unlikely:

- EDA subscription arrangements generally last two to three years.
- Synopsys says changes in customer spending do not immediately affect revenue significantly because current revenue generally results from prior-period selling.
- July backlog was $10.9 billion; about 49% of backlog excluding flexible-spending commitments was expected within twelve months.
- FY2027 guidance was 20.7% reported GAAP operating margin, or 21.4% after removing the guided 0.7% restructuring charge.
- The latest-quarter normalized run rate was **15.443%**, derived as `(357.491 operating income + 2.164 restructuring + 22.850 acquisition/divestiture costs) / 2,476.822 revenue`.

These facts appear in the [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), Note 5, segment reconciliation and MD&A, and the [September 2026 Investor Day FY2027 target and reconciliation tables](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day).

I changed O5 margins to:

| Period | Before | Corrected | Classification |
|---:|---:|---:|---|
| 1 | 12.0% | **15.443%** | D from latest normalized quarter |
| 2 | 11.0% | **13.0%** | J, phased deterioration |
| 3 | 10.0% | **11.0%** | J, phased deterioration |
| 4 onward | Original path | Unchanged | J |

This preserves O5’s structural commoditization mechanism but allows the two-to-three-year contract cycle to transmit it. O5 rises **$2.594 per share**, and the weighted value rises **$0.208 per share**. Revenue, probability and all other O5 assumptions remain unchanged.

## R4 — O2 and O4 had overlapping tails

Confirmed and applied to outcome definitions, with no probability or valuation change.

O2 required a successful IP royalty mechanism and failure of broad platform convergence. O4 required Ansys integration underperformance. Both could occur simultaneously. O3’s residual boundary was consequently ambiguous.

The outcomes now use this classification priority:

| Priority | ID | Corrected boundary | Resolved by |
|---:|---|---|---|
| 1 | O5 | Core commercial EDA structurally commoditizes, regardless of secondary IP or Ansys results | Renewal pricing and consumption through FY2030; foundry qualification; customer in-sourcing and sustained share loss |
| 2 | O1 | Integrated EDA/S&A becomes the decisive mechanism, provided O5 does not occur | Paid integrated-product revenue, >$100m FY2027 exit run rate and the $400m FY2029 synergy target |
| 3 | O2 | IP licensing and royalties become decisive, absent O1/O5; secondary Ansys weakness is allowed only when it does not dominate the path | Customer tape-outs, production royalties, repeat customers and IP-segment economics |
| 4 | O4 | Ansys integration failure is decisive, absent O1/O2/O5 | S&A growth, retention, impairments, continuing restructuring and realized synergies |
| 5 | O3 | Residual path: no transformative convergence, royalty engine, decisive integration failure or core commoditization | Ordinary renewal, pricing, segment-margin and retention evidence through FY2028–30 |

The central modeled paths already represented these dominant mechanisms, so there is no supported reason to change their subjective probabilities or values.

## R5 — The post-FY2027 D&A fade is not fully reconciled to the filing

Unresolved and not applied.

The filing’s acquired-intangible amortization schedule is $1,542.106 in FY2027, $1,383.126 in FY2028, $1,380.166 in FY2029 and $1,374.666 in FY2030. [Synopsys July 2026 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), future-amortization table.

Adding the latest quarter’s annualized $209.672 of non-acquired D&A produces diagnostic benchmarks of:

| Period | Acquired amortization plus ordinary-D&A benchmark | O1 modeled | O2 modeled | O3 modeled |
|---:|---:|---:|---:|---:|
| 2 | 1,592.676 | 1,671.091 | 1,614.748 | **1,575.844** |
| 3 | 1,589.612 | 1,642.873 | **1,537.174** | **1,464.379** |

This demonstrates weak reconciliation in O2/O3, but it does not establish a unique correction. Future ordinary depreciation, impairments, tax deductibility and the corresponding operating-margin expense are undisclosed. Increasing the D&A add-back while leaving operating margin unchanged would overstate cash if the same amortization expense should also reduce income.

The signed valuation effect therefore cannot be computed from available evidence. FY2026 audited depreciation, tax-basis and impairment disclosures are needed. Synopsys scheduled those results for December 8, after the valuation date. [Synopsys, “Earnings Release Date for Fourth Quarter and Fiscal Year 2026,” November 5, 2026](https://investor.synopsys.com/news/news-details/2026/Synopsys-Announces-Earnings-Release-Date-For-Fourth-Quarter-and-Fiscal-Year-2026/default.aspx).

# Corrections and independent recomputation

## TTM baseline

The independent reconstruction confirms every research-stage TTM amount. It uses FY2025 plus nine months FY2026 less nine months FY2025.

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Recomputed TTM | Result |
|---|---:|---:|---:|---:|---|
| Revenue | 7,054.178 | 7,161.605 | 4,799.318 | **9,416.465** | Confirmed |
| Net income attributable | 1,332.220 | 627.863 | 883.524 | **1,076.559** | Confirmed |
| D&A | 660.430 | 1,362.021 | 211.307 | **1,811.144** | Confirmed |
| Capex | 169.454 | 156.089 | 134.908 | **190.635** | Confirmed |
| Narrow WC investment | −92.035 | −167.460 | −69.743 | **−189.752** | Confirmed |
| SBC expense | 893.294 | 712.631 | 655.909 | **950.016** | Confirmed |
| CFO, diagnostic | 1,518.608 | 2,298.603 | 878.870 | **2,938.341** | Confirmed |
| Net borrowing | 13,465.703 | −3,463.726 | 14,326.761 | **−4,324.784** | Confirmed |

The FY2025 figures are from Synopsys’s [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/883241/000088324125000028/snps-20251031.htm), consolidated income and cash-flow statements. The interim figures are from the [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm), consolidated income and cash-flow statements.

Owner-cash bridge:

`1,076.559 + 1,811.144 − 190.635 − (−189.752) − 4,324.784 = −1,437.964 (D)`

SBC remains expensed in net income and is not added back.

## Rate, probabilities and calculation mechanics

The rate is correct:

`r = 0.0515 + 0.0441 = 0.0956`

The 5.15% Treasury input is the November 13, 2026 nominal 10-year par yield from the [Treasury Daily Par Yield Curve, 11/13/26 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP from [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Other checks:

- Decimal control: `0.1 + 0.2 = 0.3`.
- Probabilities sum to exactly `1.000000000`.
- Independent reconstruction of the original DCFs agrees with every disclosed modeled value within $0.005 per share; differences are display rounding.
- Each of 50 forecast-period owner-cash bridges adds exactly.
- Each invested-capital roll-forward equals opening invested capital plus net investment.
- Each debt roll-forward equals opening debt plus `L × net investment`.
- Discount factors were rebuilt by repeated decimal multiplication.
- Terminal value is period-11 owner cash divided by `r − g`, discounted by the period-10 factor.
- No common-equity floor binds.
- No market quote, consensus estimate, price target or reverse DCF was used.

The reproducible calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261115T151639Z-010e/workings/04-refute-recompute.ps1).

## Period-1 checks after correction

Common comparison anchors are $11,150 revenue guidance, 21.4% normalized operating margin, $500 capex, $1,754.672 derived D&A and an 18% tax target. The latest normalized quarterly annualized anchors are $9,907.288 revenue, 15.443% margin, $266.284 capex, $1,819.376 D&A and 20.2% tax.

| ID | Revenue | Margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 11,264.940 | 22.0% | 505.000 | 1,754.672 | 18.0% |
| O2 | 11,200.038 | 21.6% | 500.000 | 1,754.672 | 18.0% |
| O3 | 11,140.389 | 21.4% | 500.000 | 1,754.672 | 18.0% |
| O4 | 10,819.397 | 17.0% | 500.000 | 1,754.672 | 18.0% |
| O5 corrected | 10,450.419 | **15.443%** | 400.000 | 1,754.672 | 15.0% |

O5 revenue and capex remain below guidance because the outcome assumes commercial pressure and curtailed investment. Its margin is now anchored to the latest normalized quarter and declines as contracts renew.

## Corrected owner-cash bridges

| ID | P1 NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | P1 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,595.971 | 1,754.672 | 505.000 | 154.994 | 56.325 | −278.036 | **2,356.289** |
| O2 | 1,547.527 | 1,754.672 | 500.000 | 178.205 | 56.000 | −273.247 | **2,294.748** |
| O3 | 1,518.692 | 1,754.672 | 500.000 | 171.047 | 55.702 | −275.243 | **2,271.372** |
| O4 | 1,072.000 | 1,754.672 | 500.000 | 110.440 | 54.097 | −291.901 | **1,870.234** |
| O5 | 919.630 | 1,754.672 | 400.000 | 73.542 | 104.504 | −315.060 | **1,781.195** |

| ID | Terminal NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 6,298.558 | 786.010 | 917.011 | 88.600 | 131.002 | 93.880 | **6,041.834** |
| O2 | 4,829.078 | 654.315 | 719.747 | 81.155 | 109.053 | 68.452 | **4,641.891** |
| O3 | 3,612.161 | 578.599 | 578.599 | 67.410 | 96.433 | 43.872 | **3,492.190** |
| O4 | 1,936.007 | 384.649 | 430.807 | 37.527 | 76.930 | 43.007 | **1,818.399** |
| O5 | 573.278 | 243.605 | 365.408 | 23.883 | 121.803 | 71.624 | **377.415** |

## Corrected DCF reconstruction

| ID | Explicit-period PV | Terminal owner cash | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 25,584.216 | 6,041.834 | 99,700.235 | 40,010.681 | 2,107.669 | 67,702.566 | **$355.05** |
| O2 | 21,253.898 | 4,641.891 | 72,985.700 | 29,289.877 | 2,107.669 | 52,651.444 | **$276.12** |
| O3 | 18,127.210 | 3,492.190 | 53,234.605 | 21,363.569 | 2,107.669 | 41,598.447 | **$218.15** |
| O4 | 11,423.646 | 1,818.399 | 25,756.361 | 10,336.280 | 2,107.669 | 23,867.595 | **$125.17** |
| O5 | 5,439.627 | 377.415 | 4,992.256 | 2,003.441 | 2,107.669 | 9,550.737 | **$50.09** |

## Terminal-fade test

Holding period-5 segment growth, operating margin and capex ratio through periods 6–10, while retaining the disclosed D&A fade and terminal growth, produces:

| ID | Corrected value | P5 ratios held | Difference |
|---|---:|---:|---:|
| O1 | $355.05 | $399.15 | +$44.10 |
| O2 | $276.12 | $291.71 | +$15.59 |
| O3 | $218.15 | $230.17 | +$12.02 |
| O4 | $125.17 | $127.98 | +$2.81 |
| O5 | $50.09 | $47.75 | −$2.34 |

The fade materially restrains O1–O3. O5’s later margin recovery makes its modeled value higher than the held-period-5 alternative.

## Moat and terminal-return review

No competitive-advantage reclassification is supported:

- Protected IP remains a whole-company moat because the rights and source-code protection are currently issued or in place. The named end conditions—expiry, invalidation, design-around and leakage—remain appropriate. Some patents extend through 2044, beyond the period-10 endpoint in 2036.
- Switching costs remain correctly assigned to Design Automation. Two-to-three-year subscriptions, customer scripts, data, qualification and validation history create present migration costs. They are not treated as an absolute lock-in.
- Efficient scale remains correctly assigned to Design Automation, with open tools, regulatory interoperability, foundry support for multiple vendors and rival qualification retained as erosion channels.
- O1, O3 and O4 rely on Design Automation barriers in a segment that carries most of their terminal economics. O2 relies on whole-company protected IP rather than a Design IP switching-cost claim. O5 assumes no terminal excess-return moat.

The resulting terminal returns remain aggressive in O1–O4, but no primary evidence establishes a different numerical return. Their sensitivity is visible in the held-period-5 test and unresolved D&A reconciliation rather than concealed through a reclassification.

## Evidence after the original work

No filing or quantitative result after the November 15 valuation date exists because it is also the research date. The latest company financial-news item before the valuation date only scheduled FY2026 results for December 8. A November 10 Infineon product announcement documented an extended Virtualizer collaboration but disclosed no contract value, revenue, margin or binding volume, so it does not change an outcome or probability. [Synopsys/Infineon announcement, November 10, 2026](https://news.synopsys.com/2026-11-10-Synopsys-Advances-Virtual-Development-of-Next-Generation-Automotive-and-Physical-AI-Applications-with-Infineon-AURIX-TM-RC1-Microcontroller-Family?asPDF=1), p. 1.

Sources were retrieved November 15, 2026, through approximately 10:20 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | The model replaced the policy-required $2,107.669 research excess-assets input with a $1,692.552 estimated valuation-date roll-forward. Restore the specified amount; actual November cash remains undisclosed. | Confirmed | Yes | O1 **+$2.18**; O2 **+$2.18**; O3 **+$2.18**; O4 **+$2.18**; O5 **+$2.18**; weighted **+$2.18** (D) |
| **R2** | Calculation error | Suspected 350/15 timing error rejected: exact date differences are 350 and 15 days. Retain the original convention. | Rejected | No | O1–O5 and weighted **$0.00** |
| **R3** | Assumption | O5’s 12%/11%/10% initial margin path transmitted commoditization faster than two-to-three-year contracts, backlog and the outcome’s own near-term rationale support. Use 15.443%/13%/11%, then retain the original path. | Confirmed | Yes | O1–O4 **$0.00**; O5 **+$2.59**; weighted **+$0.21** (estimate) |
| **R4** | Assumption | O2 and O4 could occur together, leaving overlapping tails. Apply the stated dominant-mechanism priority and make O3 residual. | Confirmed | Yes | O1–O5 and weighted **$0.00**; definitions only |
| **R5** | Assumption | O2/O3 D&A falls below a filing-reconciled acquired-amortization-plus-ordinary-depreciation benchmark in periods 2–3. Future depreciation, impairment, tax basis and paired operating expense are unavailable. Reconcile after audited FY2026 disclosures. | Unresolved | No | Cannot compute: the income-statement and tax effects needed to avoid double-counting are not disclosed |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Converged platform | $352.87 | **$355.05** |
| O2 IP royalty engine | $273.94 | **$276.12** |
| O3 Durable franchise | $215.98 | **$218.15** |
| O4 Integration overreach | $122.99 | **$125.17** |
| O5 Toolchain commoditization | $45.32 | **$50.09** |
| **Probability-weighted** | **$224.33** | **$226.71** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged platform | 20% | **$355.05** |
| O2 | IP royalty engine | 18% | **$276.12** |
| O3 | Durable franchise | 37% | **$218.15** |
| O4 | Integration overreach | 17% | **$125.17** |
| O5 | Toolchain commoditization | 8% | **$50.09** |
| **Probability-weighted scenario value** |  | **100%** | **$226.71** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| **R1** | O1–O5 | O1 20%→20%; O2 18%→18%; O3 37%→37%; O4 17%→17%; O5 8%→8% | O1 $352.87→$355.05; O2 $273.94→$276.12; O3 $215.98→$218.15; O4 $122.99→$125.17; O5 $45.32→$47.49; weighted $224.33→$226.51 |
| **R3** | O5 | 8%→8% | O5 $47.49→$50.09; weighted $226.51→$226.71 |
| **R4** | O1–O5 | Unchanged; total remains 100% | Values unchanged; outcome boundaries made mutually exclusive |