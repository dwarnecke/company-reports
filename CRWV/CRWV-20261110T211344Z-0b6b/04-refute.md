# CoreWeave, Inc. (Nasdaq: CRWV) — refute stage

The corrected scenario-weighted value is **$34.06 per share**, down **$9.59** from the modeled $43.65. O1 falls from $208.21 to $185.58 and O2 from $49.99 to $29.94; O3–O5 remain at the $0 common-equity floor.

Legend: **S** = sourced fact; **D** = derived amount; **J** = judgment. Dollar amounts are USD millions unless stated otherwise.

## Findings

### R1 — The model missed an available Q3 filing

EDGAR records CoreWeave’s Q3 earnings 8-K as accepted at 4:05:53 p.m. ET on November 10—before the research-stage cutoff and hours before the model was completed. The earlier claim that no filing was available was wrong. ([SEC EDGAR, accession 0001769628-26-000461, directory timestamp](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/), retrieved November 10, 2026, 7:51 p.m. CT.)

Although the statements were furnished rather than deemed filed under Exchange Act Section 18, the exhibit supplied complete unaudited September balance sheets and nine-month income and cash-flow statements. ([SEC, CoreWeave November 10 Form 8-K, Item 2.02](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/crwv-20261110.htm); [Exhibit 99.1, financial statements](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).)

This changes:

- TTM revenue from $7.590 billion to **$9.886 billion**.
- Opening debt from $35.068 billion to **$46.873 billion**.
- Excess assets from $3.539 billion to **$2.184 billion**.
- `L` from 95.9374% to **96.2208%**.
- O1 by **−$14.52 per share**, O2 by **−$14.91**, and the weighted value by **−$6.36**. O3–O5 remain floored at zero, though their unfloored values decline by $23.78, $26.51, and $4.30 per share respectively.

It also corrects the period-one comparison: exact Q3 annualized D&A was $7.556 billion, not the earlier Q2-based $5.6 billion. The modeled P1 D&A is therefore close to, rather than materially above, the latest run rate.

**Disposition:** confirmed and applied.

### R2 — The hurdle rate used a stale Treasury observation

The model used the November 9 ten-year par yield of 4.88%. Treasury’s newest published valuation-date row is November 10 at **4.98%**. Damodaran’s November 1 trailing-twelve-month adjusted-payout ERP remains **4.41%**. The corrected hurdle is therefore:

`r = 0.0498 + 0.0441 = 0.0939`, or **9.39%**.

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Implied ERP, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 10, 2026, 7:51 p.m. CT.

Effect: O1 **−$3.15**, O2 **−$0.67**, weighted **−$0.63**. O3–O5 remain at zero; higher discounting makes their unfloored negative values less negative by $0.66, $0.34, and $0.01 per share.

**Disposition:** confirmed and applied.

### R3 — Other reinvestment was materially understated

The model used other reinvestment equal to 0.5% of revenue in O1–O3. Yet CoreWeave invested:

- $960 million in unconsolidated JVs and VIEs during 9M26.
- $173 million in strategic investments during 9M26.
- $445 million during Q3 alone, an annualized $1.780 billion.

These are identified reinvestment under the owner-cash policy, not capex or acquisitions. ([CoreWeave Q3 Exhibit 99.1, cash-flow statement, “Investments related to unconsolidated joint venture and variable interest entities” and “Purchases of strategic investments”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).)

For O1–O3 I replaced 0.5% with a **J** run-rate-anchored fade of 8%, 6%, 4%, 2%, 1%, then 0.5% in P6–P10. O4 and O5 retain their outcome-specific cutbacks because reduced investment is part of those stress mechanisms.

Effect: O1 **−$4.96**, O2 **−$4.48**, weighted **−$1.99**. O3’s unfloored value declines by another $8.86 per share but remains floored.

**Disposition:** confirmed and applied. The fade after P1 remains a disclosed judgment because contract-level JV requirements are unavailable.

### R4 — Terminal taxes ignored remaining NOLs

The model’s explicit periods tracked the $4.3 billion federal NOL, but its terminal formula taxed all positive terminal pretax income at 23%, even where NOLs remained. On the original inputs this affected O4: correctly carrying the NOL into the terminal calculation increased its unfloored value by **$0.19 per share**.

O4 still reports $0 because the equity floor binds. With the corrected September debt, O4’s terminal pretax result is negative, so this formula correction has no effect on the final corrected value.

**Disposition:** calculation error confirmed and applied; weighted reported effect **$0.00**.

### R5 — O5 omitted the P2 pre-default owner shortfall

O5 specified a default at the end of P2 but set the entire P2 receipt to zero. Under the policy, pre-event receipts—and owner-funded shortfalls—must be included through the event date. Including P2’s negative owner cash reduces O5’s original unfloored value by **$9.76 per share**.

Reported O5 remains $0 because the common-equity floor already bound.

**Disposition:** calculation error confirmed and applied; weighted reported effect **$0.00**.

### R6 — Q3 evidence changes the probability rationale

During Q3, CoreWeave generated $1.975 billion of operating cash but spent $9.441 billion on PPE and $445 million on JV and strategic investments. It issued $10.301 billion and repaid $2.344 billion of debt, for $7.957 billion of net borrowing; cash plus restricted cash nevertheless declined $500 million. Those figures strengthen the capital-treadmill and financing-break mechanisms. ([CoreWeave Q3 Exhibit 99.1, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).)

Contrary evidence is meaningful: Q3 revenue was $3.661 billion, GAAP operating income was $207 million, backlog was $132.5 billion, and active and contracted power exceeded 1.7 GW and 4.6 GW. Backlog remains conditional on satisfying delivery and availability requirements. ([CoreWeave Q3 Exhibit 99.1, “Financial Highlights,” “Additional Third Quarter Financial Highlights,” and “Continued Rapid Scaling”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).)

The sourced evidence warrants a modest two-point transfer from O2: O2 29%→27%, O3 33%→34%, and O5 10%→11%. O1 and O4 remain unchanged. The probabilities sum to exactly 1.

Effect on the weighted value: **−$0.60**, an estimate arising from the disclosed probability judgment.

**Disposition:** confirmed and applied.

### R7 — The diluted denominator cannot yet be refreshed

The Q3 release reports 559 million Q3 weighted-average shares and confirms an ATM program for up to 35 million Class A shares, but it does not disclose an exact September or valuation-date share count, ATM sales, or updated outstanding awards. Weighted-average shares are not a substitute for the required ending diluted denominator.

The existing 616.370916 million gross diluted count is therefore retained. The effect of actual ATM and award activity cannot be computed from the presently available evidence.

**Disposition:** unresolved and not applied.

### R8 — The opening balance sheet still precedes the valuation date

The corrected starting balance sheet is September 30, 41 days before the November 10 valuation date. No source establishes the intervening cash, debt, customer-prepayment, or capex movements. Those movements are not counted as future P1 receipts, but they also cannot be rolled into the opening balances.

Given CoreWeave’s quarterly capital intensity, this could be material. Its signed effect cannot be calculated without an October 1–November 10 balance roll-forward.

**Disposition:** unresolved and not applied.

## Corrected constants and baseline

**Constants:** valuation date November 10, 2026; CoreWeave, Inc. Class A common stock, Nasdaq ticker CRWV; `r = 4.98% + 4.41% = 9.39%`; diluted shares 616.370916 million; excess assets $2.184 billion; `L = $46.873b debt / $48.714b invested capital = 96.220799%`. CRWV’s security identity is confirmed on the latest 8-K cover. ([SEC, November 10 Form 8-K, cover page](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/crwv-20261110.htm).)

### Recomputed TTM baseline

TTM is FY2025 + 9M26 − 9M25. Inputs are **S** and results **D**.

| Line | FY2025 | 9M26 | 9M25 | Corrected TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,131 | 8,314 | 3,559 | **9,886** |
| Net income attributable to common, basic | (1,196) | (2,075) | (744) | **(2,527)** |
| D&A | 2,454 | 4,429 | 1,633 | **5,250** |
| Cash capex | 10,309 | 23,558 | 6,249 | **27,618** |
| Working-capital investment; negative is a source | (894) | (1,918) | 34 | **(2,846)** |
| SBC expense | 630 | 478 | 473 | **635** |
| Net borrowing | 8,430 | 19,485 | 4,538 | **23,377** |

FY2025 inputs come from [CoreWeave’s 2025 Form 10-K, consolidated statements of operations and cash flows, pp. 85 and 89, and Note 11](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm). Nine-month inputs come from [CoreWeave’s Q3 Exhibit 99.1, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

The corrected TTM owner-cash bridge is:

`−2,527 NI + 5,250 D&A − 27,618 capex − (−2,846 WC investment) + 23,377 net borrowing = 1,328 before other reinvestment`.

Thus **$1.328 billion is not complete owner cash**. The full TTM other-reinvestment deduction cannot be established because FY2025 did not separately present comparable JV and strategic-investment lines. That missing amount matters because 9M26 alone was $1.133 billion.

SBC remains inside net income and is not added back.

### Corrected opening operating balance sheet

| Item | Amount | Status |
|---|---:|---|
| Unrestricted cash | 4,122 | S |
| Marketable securities | 62 | S |
| Minimum operating cash | (2,000) | J, unchanged |
| Excess assets | **2,184** | D |
| Restricted cash, excluded | 2,282 | S |
| Current recourse debt | 9,183 | S |
| Current non-recourse debt | 1,389 | S |
| Non-current recourse debt | 32,417 | S |
| Non-current non-recourse debt | 3,884 | S |
| Total debt | **46,873** | D |
| Stockholders’ equity | 4,025 | S |
| Invested capital | **48,714** | D |
| Net PPE | 56,778 | S |
| Operating NWC | **(13,354)** | D |
| Other net operating assets, balancing amount | **5,290** | D |
| Debt / invested capital, `L` | **96.220799%** | D |

The source is [CoreWeave Q3 Exhibit 99.1, September 30 balance sheet](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm). Operating NWC is AR plus prepaids minus AP, accrued liabilities, and current and non-current deferred revenue.

## Period-one audit

Exact Q3 annualized run rates are revenue $14.644 billion, cash capex $37.764 billion, and D&A $7.556 billion. Q3 GAAP operating margin was 5.65%; 9M26 GAAP operating margin was only 0.17%. FY2026 guidance is revenue $13.0–$13.3 billion, adjusted operating income $1.275–$1.375 billion, company-defined capex $37–$39 billion, and exit annualized revenue $20–$21 billion. ([CoreWeave Q3 Exhibit 99.1, financial highlights and Business Outlook](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).)

| ID | P1 revenue | EBIT margin | D&A | Capex | Other reinvestment | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 22,093.8 | 3.0% | 7,732.8 | 35,350.0 | 1,767.5 | (5,523.4) | 22,959.5 | **(4,678.5)** |
| O2 | 20,927.1 | 1.0% | 7,533.8 | 31,390.6 | 1,674.2 | (5,231.8) | 19,532.1 | **(5,220.1)** |
| O3 | 21,500.0 | 0.0% | 7,740.0 | 38,700.0 | 1,720.0 | (4,300.0) | 27,307.5 | **(5,974.8)** |
| O4 | 20,286.5 | 0.0% | 7,708.9 | 18,257.8 | 202.9 | (4,057.3) | 6,441.5 | **(5,143.2)** |
| O5 | 17,265.6 | (9.0%) | 6,906.3 | 6,906.3 | 345.3 | 863.3 | 1,162.9 | **(7,397.0)** |

P1 revenues remain more than 10% above the Q3 run rate because the period consists almost entirely of 2027 and begins near management’s $20–$21 billion exit-2026 annualized target. O5 is below that target because deployment and funding failure are intrinsic to the outcome.

O2 capex is more than 10% below the Q3 run rate because its representative path begins the post-2026 commissioning fade. O4 and O5 capex shortfalls are part of their contraction and funding-failure mechanisms. P1 D&A is within approximately 9% of the exact Q3 run rate in every outcome.

The modeled EBIT margins remain below Q3’s 5.65% GAAP margin. I did not revise them because the nine-month GAAP margin was near zero, P1 still includes SBC and deployment costs, and no sourced evidence proves that Q3’s margin must persist.

## Recomputed valuation

The original model was first reproduced from its stated drivers without reading its schedule CSVs. Every reported outcome matched to less than $0.0000001 per share, confirming that the value changes below arise from identified inputs and formulas rather than an unreproduced model.

| ID | Original | Q3 start applied | `r` corrected | Reinvestment corrected | Final unfloored equity | Final per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 208.21 | 193.69 | 190.54 | **185.58** | 114,386.9 | **185.58** |
| O2 | 49.99 | 35.08 | 34.41 | **29.94** | 18,452.0 | **29.94** |
| O3 | 0.00 | 0.00 | 0.00 | **0.00** | (45,408.5) | **0.00** |
| O4 | 0.00 | 0.00 | 0.00 | **0.00** | (31,929.2) | **0.00** |
| O5 | 0.00 | 0.00 | 0.00 | **0.00** | (12,360.9) | **0.00** |

### Valuation components and financing test

| ID | Explicit-period PV | Terminal-value PV | Excess assets | Per share | Per share with forecast net borrowing set to zero |
|---|---:|---:|---:|---:|---:|
| O1 | 36,511.1 | 75,691.8 | 2,184.0 | **185.58** | **104.95** |
| O2 | 985.1 | 15,283.0 | 2,184.0 | **29.94** | **0.00**; unfloored $(7,405.2)m |
| O3 | (29,807.3) | (17,785.2) | 2,184.0 | **0.00** | **0.00**; unfloored $(106,243.2)m |
| O4 | (28,820.1) | (5,293.1) | 2,184.0 | **0.00** | **0.00**; unfloored $(32,418.5)m |
| O5 | (14,544.9) | — | 2,184.0 | **0.00** | **0.00**; unfloored $(13,249.1)m |

O2’s corrected value depends entirely on maintaining the policy-calculated lender share; it falls below zero if forecast net borrowing is removed. That does not prove lenders will withhold financing, but it shows that O2 is not self-funded during most of the explicit period.

### Terminal and fade audit

| ID | Terminal revenue | EBIT margin | D&A | Capex | WC | Other reinvestment | Net investment | Reinvestment / NOPAT | RONIC | BS RONIC | Terminal owner cash | Terminal value | P6-ratio sensitivity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 136,097.5 | 22.0% | 31,302.4 | 31,716.2 | 1,361.0 | 680.5 | 2,455.3 | 10.65% | **9.39%** | 9.30% | 15,580.7 | 185,705.7 | **$227.37/share** |
| O2 | 80,814.0 | 15.0% | 24,244.2 | 23,615.4 | 808.1 | 404.1 | 583.4 | 6.25% | **8.00%** | 7.96% | 3,333.4 | 37,495.9 | **$57.83/share** |
| O3 | 106,167.4 | 19.0% | 37,158.6 | 45,273.8 | 1,061.7 | 530.8 | 9,707.7 | 62.50% | **0.80%** | 0.80% | (3,879.2) | (43,635.0) | **$0.00** |
| O4 | 20,239.1 | 8.5% | 6,476.5 | 6,071.7 | 202.4 | 202.4 | 0 | 0% | **0%** | 0% | (1,219.4) | (12,986.4) | **$0.00** |

O1’s terminal return on new capital is equal to `r`; all other terminal returns are below it. No structural moat is required to support excess terminal returns because none is modeled.

Holding P6 ratios instead of the faded ratios raises O1 and O2 to $227.37 and $57.83. The fade therefore lowers, rather than inflates, their reported values.

## Partition, moats, and model checks

### Partition tests

| ID | Corrected observable tests | Result |
|---|---|---|
| O1 | P7 platform share 20%; top-two share 37%; P8–P10 owner-cash margins 12.39%, 12.07%, 11.46%; P8–P10 net borrowing $(1,215.9)m cumulatively | O1 passes |
| O2 | O1 platform/diversification tests fail; P8–P10 owner-cash margins 5.17%, 4.69%, 4.10%; cumulative net borrowing $(1,520.4)m | O2 passes |
| O3 | P8–P10 owner-cash margins (2.61)%, (2.59)%, (2.95)%; cumulative net borrowing $31,870.2m | O1/O2 fail; residual O3 |
| O4 | P5 impairment assumption is 12%, above the 10% trigger; active power and revenue subsequently remain more than 20% below peak | O4 passes before O1–O3 |
| O5 | Qualifying default at P2 end | O5 passes first and overrides all others |

The pairwise ordering still eliminates overlap: O5 overrides O4 and all operating outcomes; O4 overrides O1–O3; O1 has priority over O2; O2’s self-funding test separates it from O3; O3 remains exhaustive. No outcome definition or partition rule requires correction.

### Competitive advantages

The original moat classification withstands challenge:

- Executed take-or-pay contracts remain a **time-boxed switching-cost/contractual barrier**, principally through the present contract cohort’s expiry around 2032. They do not support terminal excess returns.
- Executed site and power rights remain an **outcome-dependent cornered resource**. The gap between more than 4.6 GW contracted and only more than 1.7 GW active reinforces the execution contingency.
- Backlog, active capacity, financing access, partnerships, software launches, and performance rankings remain results, capabilities, or contingent opportunities—not structural moats.
- No non-moat supports a terminal RONIC above `r`.

### Arithmetic and balance-sheet checks

- All five original reported values were independently reproduced.
- Every corrected operating balance sheet balances with a maximum identity error of zero at displayed decimal precision.
- Discount factors were rebuilt by repeated decimal multiplication.
- The probability total is exactly 1.
- SBC remains expensed and is never added back.
- Debt and excess assets are counted once.
- O3–O5 common equity is correctly floored at zero, while unfloored values remain disclosed.

## Limitations

- The furnished Q3 statements lack the footnotes, debt maturity table, customer concentrations, and exact share roll-forward expected in the eventual 10-Q.
- The $2.0 billion minimum operating-cash balance remains a judgment. Q3 evidence does not establish a better amount.
- The complete TTM other-reinvestment amount remains unavailable.
- Contract-level cash returns, financing availability, collateral priority, and common recovery remain undisclosed.
- O5’s zero common recovery remains a judgment; a reliable recovery requires asset collateral, lease-rejection, contract-assignment, and creditor-priority data.
- The corrected probabilities are subjective judgments based only on the cited primary evidence. No market quote, analyst target, consensus estimate, or reverse DCF was used.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Outside discrepancy | The November 10 Q3 8-K was accepted before the stated cutoff and supplies September financial statements. Replace June opening balances and H1 TTM inputs with September/9M data. | Confirmed | Yes | Exact within model: O1 **−$14.52**; O2 **−$14.91**; O3/O4/O5 reported **$0.00** because floors bind, with unfloored effects **−$23.78/−$26.51/−$4.30**; weighted **−$6.36** |
| R2 | Calculation error | Newest Treasury row was November 10 at 4.98%, not November 9 at 4.88%; `r` is 9.39%. | Confirmed | Yes | Exact: O1 **−$3.15**; O2 **−$0.67**; O3/O4/O5 reported **$0.00** with unfloored **+$0.66/+$0.34/+$0.01**; weighted **−$0.63** |
| R3 | Assumption | Other reinvestment at 0.5% contradicted $1.133b of disclosed 9M26 JV and strategic investment. Use an 8%→0.5% fade for O1–O3. | Confirmed | Yes | Estimate: O1 **−$4.96**; O2 **−$4.48**; O3 reported **$0.00**, unfloored **−$8.86**; O4/O5 $0.00; weighted **−$1.99** |
| R4 | Calculation error | Terminal tax formula failed to carry remaining NOLs into positive terminal pretax income. | Confirmed | Yes | Exact: O4 reported **+$0.00**, unfloored **+$0.19** on original path; weighted **+$0.00** |
| R5 | Calculation error | O5’s P2-end default incorrectly excluded the entire P2 owner shortfall. | Confirmed | Yes | Exact: O5 reported **−$0.00**, unfloored **−$9.76**; weighted **−$0.00** |
| R6 | Assumption | Q3’s $7.957b net borrowing, $9.441b capex, and $445m other reinvestment strengthen O3/O5 despite improved operating results. Transfer two probability points from O2. | Confirmed | Yes | Estimate: per-outcome values unchanged; weighted **−$0.60** |
| R7 | Outside discrepancy | Q3 provides weighted-average shares and ATM authorization but no ending diluted count or ATM sales. | Unresolved | No | Cannot compute without ending shares and updated awards |
| R8 | Assumption | September 30 balances precede the valuation date by 41 days; intervening cash, debt, capex, and prepayments are unavailable. | Unresolved | No | Cannot compute without an October 1–November 10 balance roll-forward |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Platform compounding | $208.21 | **$185.58** |
| O2 — Contracted utility | $49.99 | **$29.94** |
| O3 — Capital treadmill | $0.00 | **$0.00** |
| O4 — Recontracting squeeze | $0.00 | **$0.00** |
| O5 — Balance-sheet break | $0.00 | **$0.00** |
| Probability-weighted scenario value | $43.65 | **$34.06** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 14% → 14% | $208.21 → $193.69 |
| R1 | O2 | 29% → 29% | $49.99 → $35.08 |
| R1 | O3 | 33% → 33% | $0.00 → $0.00 |
| R1 | O4 | 14% → 14% | $0.00 → $0.00 |
| R1 | O5 | 10% → 10% | $0.00 → $0.00 |
| R2 | O1 | 14% → 14% | $193.69 → $190.54 |
| R2 | O2 | 29% → 29% | $35.08 → $34.41 |
| R2 | O3–O5 | unchanged | $0.00 → $0.00 |
| R3 | O1 | 14% → 14% | $190.54 → $185.58 |
| R3 | O2 | 29% → 29% | $34.41 → $29.94 |
| R3 | O3 | 33% → 33% | $0.00 → $0.00 |
| R4 | O4 | 14% → 14% | $0.00 → $0.00; unfloored correction +$0.19/share on original path |
| R5 | O5 | 10% → 10% | $0.00 → $0.00; unfloored correction −$9.76/share |
| R6 | O2 | 29% → **27%** | $29.94 → $29.94 |
| R6 | O3 | 33% → **34%** | $0.00 → $0.00 |
| R6 | O5 | 10% → **11%** | $0.00 → $0.00 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | **14%** | **$185.58** |
| O2 | Contracted utility | **27%** | **$29.94** |
| O3 | Capital treadmill | **34%** | **$0.00** |
| O4 | Recontracting squeeze | **14%** | **$0.00** |
| O5 | Balance-sheet break | **11%** | **$0.00** |