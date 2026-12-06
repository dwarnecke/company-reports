# INTU refute — 24 November 2026

All sources were retrieved on 24 November 2026. The independent reconstruction is in [04-refute-independent.ps1](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261124T201954Z-6370/workings/04-refute-independent.ps1:1). It imports no results from the model script and uses `[decimal]` arithmetic and repeated-multiplication discount factors.

Two findings are applied:

1. The explicit-forecast reinvestment paths do not converge to the terminal reinvestment requirement. Correcting that lowers the probability-weighted value from $348.52 to **$339.76 per share**.
2. The distress recovery uses debt carrying value rather than creditor principal. Correcting it makes the unfloored recovery more negative but leaves common equity at zero.

The outcome definitions, probabilities, moats, period-1 construction, margins, discount rate, baseline, excess assets and all other arithmetic survive refutation.

## Findings and evidence

### R1 — Reinvestment does not converge to terminal economics

This objection is confirmed. The model correctly calculates period-11 net investment as `(g/R) × NOPAT`, but periods 1–10 use capex, D&A, working-capital and other-reinvestment ratios that leave period-10 net investment far below the steady-state requirement.

| ID | Original P10 net investment | Required P10 steady-state investment¹ | P11 terminal investment | P10 shortfall |
|---|---:|---:|---:|---:|
| A | 248.2 | 2,327.6 | 2,409.0 | 2,079.4 |
| B | 37.1 | 2,119.9 | 2,194.1 | 2,082.8 |
| C | -88.6 | 1,364.0 | 1,411.7 | 1,452.6 |
| D | -228.8 | 732.7 | 758.3 | 961.5 |

¹ `g/R × P10 NOPAT`, using the model’s own `g`, `R`, period-10 margin and tax rate.

The original schedules therefore claim that the operating asset base can shrink or barely grow through period 10 despite continuing revenue, then require a one-year increase of $0.99–$2.16 billion in net investment at the terminal boundary. That conflicts with the instruction to fade capex, working capital and other reinvestment toward where the company can settle and then grow with period-10 ratios.

The minimum correction preserves periods 1–5 and linearly moves total net investment from its period-5 level to `g/R × P10 NOPAT` over periods 6–10. The difference is classified as other reinvestment needed to replace amortizing operating assets and support the modeled growth. Revenue, margins, tax, `R`, `L` and terminal formulas are unchanged. The calculation is implemented at [lines 130–151](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261124T201954Z-6370/workings/04-refute-independent.ps1:130).

The corrected valuations are:

| ID | Forecast PV before | Forecast PV after | Terminal PV after | Excess assets | Corrected equity | Value before | Value after |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 50,656.0 | 48,588.8 | 73,023.5 | 8,159.6 | 129,771.9 | $499.40 | **$489.68** |
| B | 41,310.8 | 39,230.1 | 48,872.1 | 8,159.6 | 96,261.8 | $373.02 | **$363.23** |
| C | 22,524.6 | 21,076.0 | 17,741.1 | 8,159.6 | 46,976.6 | $184.08 | **$177.26** |
| D | 8,034.5 | 6,527.2 | 6,812.4 | 8,159.6 | 21,499.3 | $86.81 | **$81.12** |

A–C terminal values also fall slightly because the incremental debt-funded investment increases period-11 interest. D has no new borrowing, so its terminal PV is unchanged.

### R2 — Recovery claims use debt carrying value rather than principal

This objection is confirmed. Outcome E treats $5,952 million as the senior financing-debt claim: reported carrying debt of $6,922 million less $970 million of SPV debt. In a restructuring, creditors claim the $6,000 million senior-note principal, not principal net of unamortized discounts and issuance costs. Intuit reports $6,000 million of senior-note principal, $970 million of SPV facilities and $6,922 million total carrying debt. [Intuit Q1 FY2027 Form 10-Q, Note 6, pp. 20–21](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm).

Corrected claims are $13,395.0 million rather than $13,347.0 million. Unfloored common recovery changes from negative $8.26 to **negative $8.44 per share**. The floored Outcome E value remains $0.00, so the weighted-value effect is zero.

## Checks that held

### Baseline, rate and arithmetic

The independent baseline reconstruction produced:

| Line | Recomputed |
|---|---:|
| TTM revenue | 21,917 |
| TTM operating income | 6,218 |
| TTM net income | 4,815 |
| D&A | 849 |
| Capex | 212 |
| Working-capital investment | -283 |
| SBC | 2,008 |
| Acquisitions | 126 |
| Net loan-book investment | 53 |

These exactly reproduce FY2026 plus Q1 FY2027 less Q1 FY2026. Sources are Intuit’s [FY2026 Form 10-K, statements of operations and cash flows, pp. 55 and 58–59](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000037/intu-20260731.htm) and [Q1 FY2027 Form 10-Q, statements of operations and cash flows, pp. 4 and 8–9](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000045/intu-20261031.htm).

The following also reproduce exactly:

- `r = 4.92% + 4.41% = 9.33%`. [Treasury, 23 November 2026 daily par-yield row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, 1 November 2026 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Probabilities total 1.00.
- Excess assets equal $8,159.6 million.
- Latest invested capital equals $19,527.4 million and `L=30.4802%`.
- Every annual operating balance sheet balances exactly.
- Every owner-cash-flow line reconciles to `NI − net investment + net borrowing`.
- All period-11 reinvestment amounts equal `(g/R) × NOPAT`.
- Terminal values use period-11 owner cash flow divided by `r−g` and are discounted ten periods.
- The original values and all four original sensitivities reproduce to the cent.

### Period 1

For A–C, the independent bridge uses 249/365 of FY2027 guidance and 116/365 of the relevant FY2028 growth assumption:

`P1 segment revenue = FY2027 guidance midpoint × [249/365 + 116/365 × (1 + FY2028 growth)]`.

Mailchimp contributes $1,261 × 2/12 = $210.2 million before the assumed early-calendar-2027 closing. This reproduces P1 revenue of $23,008.7, $22,701.4 and $22,324.3 for A–C. D directly assumes $11,500 GBS, $7,500 Consumer and $210.2 Mailchimp, reproducing $19,210.2.

FY2027 guidance is $13,068–$13,158 million for GBS, $8,757–$8,941 million for Consumer and $1,256–$1,266 million for Mailchimp. Management states that guidance does not reflect the pending divestiture. [Intuit Q1 FY2027 release, pp. 1–2](https://investors.intuit.com/_assets/_53abfe4db2892907ae9461888a527033/intuit/news/2026-11-19_Intuit_Reports_First_Quarter_Results_and_Enters_1331.pdf).

A and B remain consistent with the guidance run rate after allowing for the sale. C and D intentionally depart because their outcome-defining competitive or trust event begins within period 1. Intuit’s seasonality makes annualizing the $4.354 billion first quarter inappropriate.

### Outcomes and probabilities

No outcome is removed or added:

- A is success of a new action-feedback mechanism.
- B is persistence of existing workflow captivity without a new AI moat.
- C is failure of that captivity through open unbundling.
- D has a separate company-specific trust cause.
- E is the required default/restructuring outcome.

A is not merely a higher-growth B because it assumes an additional moat. C is not merely a lower-growth B because it assumes the customer interface and routing function move outside Intuit. D has a distinct trust or security cause. E is separately resolved by inability to refinance and creditor control. Each therefore remains consistent with the weigh-stage rules.

The probability rationales are present, use evidence on both sides and sum to one. No source proves the assigned probabilities internally contradictory, so probabilities remain 0.30/0.40/0.25/0.04/0.01.

No company filing or press release postdating the valuation date was available. Intuit’s investor-relations and SEC-filing indexes still list the 19 November Q1 release, 10-Q and 8-K as the latest substantive disclosures. [Intuit SEC filings index](https://investors.intuit.com/sec-filings); [Intuit press-release index](https://investors.intuit.com/news-events/press-releases).

### Moats and terminal returns

The moat gates survive:

- **A:** The financial-action feedback barrier is not claimed as an unconditional present moat. It is the defining condition of A, while B and C capture its failure to emerge. Existing QuickBooks and ProTax captivity already exists, and A adds permissioned transaction outcomes, execution rails and exception histories. Xero’s rival architecture is adverse evidence, but it affects A’s probability rather than proving the outcome impossible. `R=18%` remains below the software sector’s 22.95% normalized ROIC.
- **B:** QuickBooks and ProTax are $12,239 million, or about 57.1% of FY2026 revenue, so their existing workflow moat is large enough to carry a terminal return above `r`. The 14% return is below the software benchmark and near the 14.92% normalized nonfinancial-market ROIC.
- **C and D:** Neither receives a moat premium; `R=r`.

Evidence for Intuit’s current workflows and early connectors is in its [Q1 FY2027 earnings script, pp. 2–15](https://investors.intuit.com/_assets/_690fe507d2c156d4f7b81644fe8d51d5/intuit/db/946/10425/webcast_transcript/Q1_FY27_Earnings_Script.pdf). Rival replicability is documented in [Xero’s H1 FY2027 Interim Report, pp. 3–5](https://brandfolder.xero.com/NE531UQB/at/nt6f563sxp6pwtxxt7563f/Interim_Report_H1_FY27.pdf). Benchmark returns come from [Damodaran, “Return on Capital by Sector,” January 2026 data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.htm).

### Other economics

The terminal margins remain defensible rather than proven wrong:

- A’s 34% is below Adobe’s 36.63% FY2025 GAAP margin.
- B’s 30% is close to Intuit’s normalized TTM 29.76%.
- C’s 20% approximates Salesforce’s 20.1% FY2026 GAAP margin.
- D’s 15% remains a labeled judgment below the cited software and tax-service peers.

The 5% normalized operating-WC balance is not directly established by reported working capital, but it is conservative: Intuit’s non-cash operating current liabilities exceed the modeled operating current assets, and TTM working capital released $283 million. The model does not double-count minimum cash because that cash is the modeled operating-WC balance and is excluded from excess assets.

SBC remains expensed and is never added back. Customer funds and non-recourse SPV funding are correctly netted against their related operating assets. Operating leases are correctly classified as operating. Long-term investments and net Mailchimp consideration remain uncertain, but no primary evidence establishes that the model’s carrying values or $180 million transaction haircut are wrong. These assumptions therefore remain unchanged.

## Corrections

R1 changes the owner-cash-flow schedules and all A–D base values and sensitivities. Periods 1–5 are unchanged; periods 6–10 now reach the terminal net-investment ratio smoothly. R2 changes only E’s unfloored recovery.

No outcome, probability, margin, tax rate, discount rate, terminal `R`, share count, `L`, excess-asset amount or period-1 revenue is changed.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | P10 net investment of $248.2/$37.1/−$88.6/−$228.8 million in A–D did not converge to the same outcomes’ $2,409.0/$2,194.1/$1,411.7/$758.3 million P11 requirement; independently reproduced from the model’s stated ratios. | Confirmed—applied | **−$8.76/share** |
| R2 | Calculation error | E used $5,952 million carrying debt as the senior creditor claim instead of $6,000 million face principal; Intuit Q1 FY2027 10-Q, Note 6 pp. 20–21. | Confirmed—applied | $0.00/share after floor |
| R3 | Calculation error | The TTM baseline, `r`, probabilities, P1 bridge, discounting, terminal formulas and balance-sheet totals might not reproduce. | Rejected; every figure reproduced | $0.00 |
| R4 | Assumption | P1 might contradict guidance or the latest run rate; Intuit Q1 release pp. 1–2. | Rejected; A/B track the guidance bridge and C/D deliberately reflect their distinct causes | $0.00 |
| R5 | Assumption | A–E might be overlapping tails or omit a supported alternative. | Rejected; each has a distinct moat state or cause, and sale failure, recession and regulation remain conditions | $0.00 |
| R6 | Assumption | A and B might lack a moat large or durable enough for `R>r`; Intuit Q1 script, Xero H1 report and Damodaran sector data. | Rejected; uncertainty is already separated into A/B/C and B’s protected segments represent about 57% of revenue | $0.00 |
| R7 | Assumption | P10 margins might exceed the cited durable benchmarks. | Rejected; A, C and D are below or near cited peers and B matches Intuit’s normalized margin | $0.00 |
| R8 | Assumption | Working capital, SBC, debt classification or excess assets might contain a supported directional error. | Rejected; conventions reconcile and remaining uncertainties lack evidence supporting a correction | $0.00 |

### Workings

| Outcome | Modeled value | Independent recomputed value |
|---|---:|---:|
| A | $499.40 | $499.40 |
| B | $373.02 | $373.02 |
| C | $184.08 | $184.08 |
| D | $86.81 | $86.81 |
| E | $0.00 | $0.00 |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $588.09 | $420.16 | $468.22 | $494.49 |
| B | $429.91 | $315.93 | $344.26 | $372.37 |
| C | $197.05 | $162.04 | $165.51 | $173.48 |
| D | $86.94 | $76.19 | $81.12 | $75.26 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Agentic control | 0.30 | **$489.68** |
| B | Workflow incumbent | 0.40 | **$363.23** |
| C | Open unbundling | 0.25 | **$177.26** |
| D | Trust rupture | 0.04 | **$81.12** |
| E | Distress reset | 0.01 | **$0.00** |

Corrected probability-weighted value: **$339.76 per share**.

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.30 → 0.30 | $499.40 → **$489.68** |
| R1 | B | 0.40 → 0.40 | $373.02 → **$363.23** |
| R1 | C | 0.25 → 0.25 | $184.08 → **$177.26** |
| R1 | D | 0.04 → 0.04 | $86.81 → **$81.12** |
| R2 | E | 0.01 → 0.01 | $0.00 → **$0.00**; unfloored −$8.26 → −$8.44 |