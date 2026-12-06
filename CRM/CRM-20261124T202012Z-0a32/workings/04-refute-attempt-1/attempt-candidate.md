# Salesforce (NYSE: CRM) — Refutation

**Valuation date:** November 24, 2026.  
**Units:** USD millions except per-share figures.  
**Result:** The probability-weighted value falls from **$218.45 to $210.17 per share**. Three findings are applied: the missing terminal reinvestment fade, the latest Treasury yield, and O4’s internally inconsistent return on new capital. Outcomes and probabilities remain unchanged.

Figures are marked **[S] sourced**, **[D] derived**, or **[J] judgment**. The independent decimal calculation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261124T202012Z-0a32/workings/04-refute-recompute.ps1).

## Evidence cut-off

Salesforce’s next quarterly results are scheduled for December 2, 2026, after market close. No later operating report was available by the valuation date. EDGAR’s latest non-insider Salesforce filing was the October 20 Braze 8-K; November 23 filings were insider ownership reports, not new operating evidence. ([Salesforce, “Third Quarter Fiscal 2027 Earnings Release and Webcast,” dated November 10, 2026](https://investor.salesforce.com/news/news-details/2026/Salesforce-Announces-Date-of-Third-Quarter-Fiscal-2027-Earnings-Release-and-Webcast/), release-date section; [SEC, Salesforce entity filing history](https://www.sec.gov/edgar/browse/?CIK=CIK0001108524), latest filings; retrieved 2026-11-24.)

## Independent re-derivation

### Trailing baseline

I rebuilt TTM as FY2026 plus the six months ended July 2026 less the comparable prior-year six months. Every reported baseline line reproduced exactly.

| Line | Research/model baseline | Recomputed | Status |
|---|---:|---:|---|
| Revenue | $43,938 | $43,938 [D] | Matches |
| Operating income | 8,735 | 8,735 [D] | Matches |
| Net income | 9,662 | 9,662 [D] | Matches |
| D&A | 3,922 | 3,922 [D] | Matches |
| Property capex | 596 | 596 [D] | Matches |
| Working-capital investment | (4,136) | (4,136) [D] | Matches |
| SBC | 3,665 | 3,665 [D] | Matches |
| Business combinations, net cash | 10,718 | 10,718 [D] | Matches |
| Capitalized contract costs | 3,097 | 3,097 [D] | Matches |

The inputs come from Salesforce’s audited FY2026 statements and July 2026 interim statements. The annual statements report FY2026/FY2025/FY2024 revenue of $41,525/$37,895/$34,857 and operating income of $8,331/$7,205/$5,011; the interim statements report six-month FY2027/FY2026 revenue of $22,478/$20,065 and operating income of $4,678/$4,274. The cash-flow statements support D&A, SBC, capex, acquisitions and working-capital movements. ([Salesforce FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), Item 8, Consolidated Statements of Operations and Cash Flows, pp. 58 and 61; [Salesforce FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), Condensed Statements of Operations and Cash Flows, pp. 2 and 7; retrieved 2026-11-24.)

The balance-sheet inputs also reproduce:

- Financing debt, including finance leases: **$39,921 [D]**.
- Latest invested capital: **$58,648.3 [D/J]**.
- Debt share `L`: **68.07% [D]**.
- Pro-forma opening operating capital after Contentful and Fin: **$63,748.3 [D/J]**.
- Excess assets: **$14,550.7 [D/J]**.
- Provisional diluted shares: **789.637 million [J]**.

The July filing reports $8,310 cash, $3,093 marketable securities, $11,324 strategic investments, $39,288 debt carrying value, $633 finance-lease liabilities and $38,378 equity. ([Salesforce FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), balance sheet p. 3 and Notes 3, 5, 8 and 9; retrieved 2026-11-24.)

### Forecast replay

Before applying corrections, the independent engine reproduced every published outcome value to the cent:

- O1: $371.11.
- O2: $219.61.
- O3: $91.30.
- O4: $187.54.
- O5: $0.00.

The probability sum is exactly **1.00**. Every annual operating balance sheet balances to less than $0.000001 million. Discount factors were built by repeated decimal division; the control calculation, $100 discounted twice at 10%, returned $82.644628.

Period 1 also reproduced without change:

| ID | Revenue [D/J] | Operating margin [J] | Owner cash flow [D/J] |
|---|---:|---:|---:|
| O1 | $50,841.7 | 21.5% | $6,900.4 |
| O2 | 48,768.8 | 20.5% | 5,950.8 |
| O3 | 46,256.5 | 17.5% | 4,132.0 |
| O4 | 49,713.9 | 18.5% | 5,598.4 |

These are consistent with their outcome-specific FY2028 assumptions. The common starting point—FY2027 revenue guidance of $46.1–$46.4 billion, Q3 guidance of $11.42–$11.50 billion, 20.1% FY2027 GAAP margin and capex near 1.5% of revenue—is correctly used. ([Salesforce Q2 FY2027 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), “Guidance” and guidance tables; retrieved 2026-11-24.)

SBC remains an expense, is not added back, and the constant-share convention is preserved.

## Applied corrections

### R1 — Reinvestment did not fade into the terminal state

This is the material error. Each original schedule ended period 10 with negative net investment, then imposed substantial positive terminal reinvestment in period 11:

| ID | Period-5 net investment | Original period-10 | Corrected period-10 | Period-11 terminal requirement |
|---|---:|---:|---:|---:|
| O1 | $(6,648.6) | $(3,702.9) | $8,126.2 | $8,410.6 |
| O2 | (3,665.0) | (1,826.1) | 4,503.6 | 4,661.2 |
| O3 | (1,177.3) | (277.6) | 2,140.4 | 2,215.3 |
| O4 | (2,405.1) | (914.6) | 4,833.1 | 5,002.3 |

The terminal formula itself was correct. The error was failing to make the ten-year forecast approach it. Negative period-10 investment followed by a $2.2–$8.4 billion positive requirement one year later is not a fade.

The correction retains periods 1–5 and linearly moves total net investment in periods 6–10 from period 5 to:

`period-10 net investment = (g / R) × period-10 NOPAT`.

The residual is classified as other reinvestment because the filings show that Salesforce’s economic investment extends beyond property capex: it capitalizes contract-acquisition costs over a four-year benefit period and regularly purchases technology and customer relationships. The precise mix among replacement intangibles, contract assets, acquisitions and property capex is not observable and remains a judgment; total reinvestment, which drives value, is now continuous. ([Salesforce FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), Note 2 “Costs Capitalized to Obtain Revenue Contracts” and Notes 6–7 “Business Combinations” and “Intangible Assets”; retrieved 2026-11-24.)

This correction reduces weighted value by **$8.26 per share [D]**.

### R2 — Discount rate used the prior day’s Treasury yield

Treasury’s official November 24 curve now reports a **4.91% [S]** 10-year par yield. The model used the November 23 value of 4.92%. Damodaran’s newest monthly trailing-twelve-month adjusted-payout U.S. ERP remains **4.41% [S]** as of November 1.

Therefore:

`r = 4.91% + 4.41% = 9.32% [D]`, not 9.33%.

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row, 10-year column; [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”; retrieved 2026-11-24.

The one-basis-point reduction increases weighted value by **$0.35 per share [D]**.

### R3 — O4’s `R = 12%` contradicted the outcome’s cause

O4 assumes recurring acquisition spending fails to earn adequate returns and continues absorbing cash. Its original terminal calculation nevertheless assigned a 12% return to all new capital solely because the legacy workflow moat survives.

The moat can support O4’s operating margin, but it cannot transform the scenario’s failed acquisition reinvestment into excess-return capital. Salesforce’s filings establish that acquisitions are an ongoing strategic use of capital and document Qualified, Contentful and Fin, while the Braze agreement adds another all-cash transaction. ([Salesforce FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), Item 1, “Mergers and Acquisitions and Strategic Investments”; [Salesforce FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), Note 6; [Salesforce/Braze Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm), transaction terms; retrieved 2026-11-24.)

O4’s `R` is therefore changed to **`r = 9.32% [D/J]`**. Its legacy moat and 18% period-10 margin are unchanged. The correction reduces weighted value by **$0.37 per share [D]**.

### Terminal persistence after correction

| ID | Period-10 margin | Terminal moat treatment | `R` | Period-11 NOPAT reinvested |
|---|---:|---|---:|---:|
| O1 | 30.0% | Strengthened customer-data/workflow and ecosystem moat | 12.00% | 29.17% |
| O2 | 25.0% | Existing workflow/customer-captivity moat survives | 12.00% | 29.17% |
| O3 | 15.0% | No moat protecting excess returns | 9.32% | 37.55% |
| O4 | 18.0% | Legacy moat supports operations, not failed acquisition reinvestment | 9.32% | 37.55% |

O1 and O2’s 12% `R` remains modest relative to Salesforce’s 11.40% trailing reported ROIC and the U.S. system/application-software sector’s 22.95% normalized ROIC. ([Damodaran, “Return on Capital by Sector,”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) Software (System & Application) row, data as of January 2026; retrieved 2026-11-24.)

### Corrected value bridges

| ID | Explicit PV | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $90,496.9 | $428,972.7 | $175,967.9 | $14,550.7 | $281,015.5 | $355.88 |
| O2 | 59,851.9 | 226,586.9 | 92,947.7 | 14,550.7 | 167,350.2 | 211.93 |
| O3 | 29,511.1 | 63,518.2 | 26,055.7 | 14,550.7 | 70,117.4 | 88.80 |
| O4 | 53,817.9 | 175,766.4 | 72,100.7 | 14,550.7 | 140,469.3 | 177.89 |

O5 remains zero: its $30,487.8 million recovery assets remain below $39,921 million financing debt, producing **$(9,433.2) million**, or **$(11.95) per share**, before the zero floor.

## Challenges rejected

### Outcomes and probabilities

The outcome set remains distinct:

- O1 requires Agentforce/data/workflow control-plane success.
- O2 requires persistence without a new control-plane moat.
- O3 requires interface and customer-captivity erosion.
- O4 requires capital-allocation failure while the core workflow moat survives.
- O5 requires a trust-destroying event and distress.

O4 can coexist economically with ordinary product performance, but its defining acquisition failure excludes O1’s successful reinvestment and O2’s adequate integration. It is therefore a separate cause, not merely a lower numerical tail. The 0.25/0.40/0.25/0.08/0.02 rationales contain evidence for and against and sum to 1.00. No new filing contradicts them.

### Moats

The embedded workflow/customer-captivity barrier is present today: Salesforce states that customers invest substantial personnel and financial resources in implementing enterprise systems and may be reluctant to migrate. Against that, the company describes the wider market as rapidly evolving, highly competitive and subject to low entry barriers, including AI-native competitors and bundled alternatives. This supports outcome-dependent excess returns in O1/O2 and no excess return in O3; it does not establish an unqualified companywide monopoly. ([Salesforce FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), Item 1 “Competition” and Item 1A “Strategic and Industry Risks”; retrieved 2026-11-24.)

The moat is large enough to affect O1 and O2 because subscription and support produces approximately 95% of revenue. O4’s treatment is corrected through `R`, not through its margin.

### Period-10 margins

No cited margin is disproved. O1’s 30% is below Adobe’s recent 34.82% GAAP operating margin; O2’s 25% is below both that peer result and Salesforce’s own long-term operating leverage ambition. O3 and O4 remain judgments below Salesforce’s present margin. ([Adobe FY2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm), Condensed Consolidated Statements of Income: $2,354 operating income on $6,760 revenue; retrieved 2026-11-24.)

### Shares and valuation-date cash

The 789.637 million share count remains provisional. The August earnings release expected final ASR settlement in October but explicitly excluded final-settlement shares from guidance. No company settlement filing disclosed the final number by the evidence cut-off. A different number cannot be established without inventing the final ASR price and intervening issuance.

Likewise, the July cash balance predates Contentful and Fin and subsequent operating cash generation. The model’s policy—deducting the known $5.1 billion transaction consideration but not estimating unreported cash movement—is uncertain but not disproved. Both limitations remain material for the next reporting stage.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Every going concern moved from negative period-10 net investment to large positive period-11 reinvestment; independent decimal replay and Salesforce Q2 10-Q Notes 2, 6 and 7 show the forecast omitted the required fade. | Confirmed; applied | **−$8.26/share [D]** |
| R2 | Calculation error | Treasury’s November 24 10-year par yield is 4.91%, not the November 23 rate of 4.92%; Treasury daily curve and Damodaran’s November 1 ERP produce `r=9.32%`. | Confirmed; applied | **+$0.35/share [D]** |
| R3 | Assumption | O4 assigned `R=12%` to recurring acquisition capital that the outcome itself says fails to earn adequate returns; Salesforce 10-K Item 1 and Q2 10-Q Note 6 establish acquisition capital as a recurring use. | Confirmed; applied | **−$0.37/share [D]** |
| R4 | Assumption | The outcome set might contain overlapping bull/bear tails, but each outcome has a separate dominant cause and no current filing contradicts the probabilities; Salesforce EDGAR filing history through 2026-11-24. | Rejected | $0.00 |
| R5 | Assumption | The workflow moat might not exist today, but Salesforce’s 10-K Item 1A confirms material implementation and migration costs while also disclosing low entry barriers, supporting the existing outcome-dependent treatment. | Rejected | $0.00 |
| R6 | Calculation error | The trailing baseline and period-1 schedules might be misstated, but they reproduce from the FY2026 10-K, Q2 10-Q and Q2 guidance without an arithmetic difference. | Rejected | $0.00 |
| R7 | Assumption | The valuation-date shares and cash may differ from the provisional estimates, but no primary source supplies final ASR settlement shares or a post-July balance sheet, so no evidentiary correction is available. | Rejected | $0.00 |
| R8 | Calculation error | Debt, excess assets, SBC treatment, borrowing, owner-cash-flow identities and annual balance-sheet totals might be inconsistent, but the independent replay reproduces the inputs and all balance checks are zero. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Agentic control plane | $371.11 | **$355.88** |
| O2 Durable incumbent | 219.61 | **211.93** |
| O3 Interface erosion | 91.30 | **88.80** |
| O4 Acquisition drag | 187.54 | **177.89** |
| O5 Severe impairment | 0.00 | **0.00** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $434.36 | $300.76 | $302.47 | $279.91 |
| O2 | 253.91 | 182.32 | 182.02 | 185.05 |
| O3 | 99.71 | 80.68 | 73.87 | 97.70 |
| O4 | 207.69 | 156.13 | 145.89 | 181.22 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic control plane | 0.25 | $355.88 |
| O2 | Durable incumbent | 0.40 | 211.93 |
| O3 | Interface erosion | 0.25 | 88.80 |
| O4 | Acquisition drag | 0.08 | 177.89 |
| O5 | Severe impairment | 0.02 | 0.00 |
| **Probability-weighted** |  | **1.00** | **$210.17** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.25 → 0.25 | $371.11 → $355.23 |
| R1 | O2 | 0.40 → 0.40 | 219.61 → 211.59 |
| R1 | O3 | 0.25 → 0.25 | 91.30 → 88.70 |
| R1 | O4 | 0.08 → 0.08 | 187.54 → 182.18 |
| R2 | O1 | 0.25 → 0.25 | 355.23 → 355.88 |
| R2 | O2 | 0.40 → 0.40 | 211.59 → 211.93 |
| R2 | O3 | 0.25 → 0.25 | 88.70 → 88.80 |
| R2 | O4 | 0.08 → 0.08 | 182.18 → 182.46 |
| R3 | O4 | 0.08 → 0.08 | 182.46 → 177.89 |