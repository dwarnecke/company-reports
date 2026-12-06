# NIC — Stage 04 Refute

## Findings

The independent rebuild found one calculation error that changes representative value, one calculation error confined to the pre-fade sensitivity, one unsupported description of period-one construction, and two unresolved assumptions. The corrected probability-weighted scenario value is **$92.14 per share**, down **$0.08** from $92.22.

The principal correction is that terminal return on invested capital must use NOPAT. The model instead used net income after subordinated-debt interest. Correcting that raises O1 terminal reinvestment from $59.074 million to $60.255 million and reduces O1 from $120.08 to **$119.80**. O2–O4 already reinvested more than their NOPAT-based floors, so their representative values do not change.

A second error made the pre-fade sensitivity internally inconsistent: O1’s terminal fee synergy jumped from the period-five $12 million assumption to period ten’s $17 million, while O4’s terminal provision fell from a fixed $25 million to zero. Correcting those jumps materially changes the sensitivity but not the representative values.

No evidence supports changing an outcome or probability. No later operating filing was published after the November 15, 2026 valuation date; the latest substantive filing remained the September 2026 Form 10-Q filed October 30. November Forms 4 contained no material operating evidence. [SEC company filings](https://www.sec.gov/edgar/browse/?CIK=1174850&owner=exclude), retrieved November 15, 2026, 02:45 CST.

## Corrections and audit evidence

### Rate and probability check

The rate inputs are confirmed:

- Treasury’s latest available nominal 10-year par yield before the Sunday valuation date was **5.15% on November 13, 2026**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13 row and 10-year column, retrieved November 15, 2026, 02:42 CST.
- Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP was **4.41%**. [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), ERP update line, retrieved November 15, 2026, 02:42 CST.
- Recomputed `r = 0.0515 + 0.0441 = 0.0956`.
- Recomputed probabilities total exactly `1.000000000`.

No rate or probability correction is required.

### TTM baseline and owner-cash bridge

The TTM baseline was independently re-entered from the 2025 Form 10-K and September 2026 Form 10-Q rather than taken from the modeled schedule.

| Line | FY2025 | 9M26 | 9M25 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Net interest income | 306.473 | 393.260 | 225.579 | **474.154** |
| Noninterest income | 85.567 | 93.773 | 62.475 | **116.865** |
| Revenue | 392.040 | 487.033 | 288.054 | **591.019** |
| Net income attributable to common | 150.686 | 135.825 | 110.362 | **176.149** |
| D&A/accretion cash-flow proxy | 14.988 | 4.501 | 10.981 | **8.508** |
| Net capex | 1.768 | 10.987 | 1.003 | **11.752** |
| Working-capital investment/(release) | 2.157 | (19.765) | (7.575) | **(10.033)** |
| SBC expense | 7.340 | 12.989 | 5.278 | **15.051** |
| Net borrowing/(repayment) | (27.400) | (141.106) | (27.400) | **(141.106)** |

The filing reports 9M26 net income of $135.825 million, the $4.501 million combined depreciation/amortization/accretion adjustment, $10.987 million net premises investment, the other-asset and liability cash-flow movements, and $141.106 million of debt repayments. [Nicolet September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), Consolidated Cash Flows, HTML lines 339–402, retrieved November 15, 2026, 02:42 CST.

The bridge remains:

| Component | Amount |
|---|---:|
| Net income | 176.149 |
| Less net capex | (11.752) |
| Less working-capital investment / plus release | 10.033 |
| Plus net borrowing | (141.106) |
| Owner cash before D&A | **33.324** |
| Plus combined D&A/accretion proxy | 8.508 |
| Proxy owner cash | **41.832** |

The $41.832 million remains only a proxy. The filing separately discloses 9M26 core-deposit-intangible amortization of $15.556 million, customer-list amortization of $0.655 million, and servicing-right amortization of $4.365 million, but does not disclose interim premises depreciation or all purchase-accounting accretion needed to isolate TTM D&A. [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), Note 7, HTML lines 1117–1193.

### Opening balance sheet and roll-forward

The opening balance sheet independently reconciles:

| Item | Amount |
|---|---:|
| Earning assets | 13,500.750 |
| Other operating assets | 1,564.058 |
| Total assets | **15,064.808** |
| Deposits | 12,596.635 |
| Other operating liabilities | 141.183 |
| Debt | 92.750 |
| Common equity | 2,234.240 |
| Liabilities and equity | **15,064.808** |

The balance-sheet facts come from the September 2026 filing’s Consolidated Balance Sheets. [Form 10-Q](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), HTML lines 111–161.

Every annual O1–O4 balance sheet was rebuilt from the stated drivers. The maximum balance error was exactly **$0.000000000000 million** in each outcome. Thus the deposit treatment, capital roll, and debt/equity roll are internally consistent.

The following challenged items also held:

- `L = $92.750m / $2,326.990m = 3.985835779%`.
- The owner-funded share of tangible-asset growth is 9.693843%; deposits fund the remaining 90.306157%.
- The 6.12% debt rate and 2031 maturity are correctly sourced. The company’s intention to redeem the notes does not establish a different sustainable lender-provided debt share under the modeling policy. [Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), HTML lines 1194–1243.
- SBC remains inside total noninterest expense and is not added back.
- Excess assets remain $0 because no primary evidence establishes a distributable cash or securities balance after liquidity, collateral, and capital requirements.
- Shares remain 21.397385 million. No arithmetic error was found in the cover-share plus Q3 dilutive-increment estimate.

### Independent DCF rebuild

Before correcting the NOPAT test, the independent implementation reproduced the model to full precision:

| Outcome | Reported model | Independent rebuild before correction |
|---|---:|---:|
| O1 | 120.084373 | 120.084373 |
| O2 | 90.147471 | 90.147471 |
| O3 | 73.670076 | 73.670076 |
| O4 | 60.760166 | 60.760166 |
| O5 | 0.357309 | 0.357309 |
| Weighted | 92.221562 | 92.221562 |

This confirms that the annual owner-cash bridges, discount factors, terminal timing, per-share division, and probability weighting were arithmetically reproduced from the disclosed drivers. The correction is to the terminal economic test, not to the ordinary annual arithmetic.

### R1 correction: terminal returns must use NOPAT

Because invested capital includes debt and equity, return on new invested capital must use income before the financing cost of that debt. For this bank, deposit interest remains an operating cost, but subordinated-debt interest is added back after tax:

`NOPAT = net income + subordinated-debt interest × (1 − tax rate)`.

| Outcome | Terminal net income | Terminal NOPAT | Corrected terminal net investment | `g / (investment/NOPAT)` | Incremental NOPAT return | `r` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 282.375 | 288.020 | **60.255** | **9.560%** | 9.358% | 9.560% |
| O2 | 211.782 | 217.111 | 46.606 | 9.317% | 9.108% | 9.560% |
| O3 | 173.589 | 178.254 | 38.989 | 9.144% | 8.922% | 9.560% |
| O4 | 155.167 | 159.634 | 34.453 | 9.267% | 9.023% | 9.560% |

The original O1 terminal floor was:

`2% / 9.56% × $282.375m net income = $59.074m`.

The corrected floor is:

`2% / 9.56% × $288.020m NOPAT = $60.255m`.

This reduces O1 terminal owner cash from $225.656 million to $224.522 million. The discounted equity-value reduction is $0.281276 per share. O2–O4 already had base reinvestment above their NOPAT-derived floors, so no value changes there.

No corrected terminal return exceeds `r`, so no terminal excess return relies on the charter classification or another claimed moat.

### R2 correction: pre-fade sensitivity

The sensitivity was described as holding period-five assumptions through the fade, but its terminal calculation did not do so:

- O1 used the period-five $12 million synergy during periods 6–10, then switched to period ten’s $17 million in the terminal year.
- O4 used a fixed $25 million period-five provision in periods 6–10, then set the terminal provision to zero because period five’s percentage provision array happened to be zero.

Those terminal jumps also interacted with the no-excess-return reinvestment floor: a sudden terminal earnings increase forced a large incremental reinvestment amount, which explains O4’s implausibly low reported $10.67 sensitivity.

Correcting both the NOPAT test and the terminal period-five assumptions gives:

| Outcome | Reported pre-fade sensitivity | After NOPAT correction only | Fully corrected sensitivity |
|---|---:|---:|---:|
| O1 | 127.04 | 126.59 | **130.99** |
| O2 | 95.97 | **95.64** | **95.64** |
| O3 | 68.13 | **68.13** | **68.13** |
| O4 | 10.67 | 10.62 | **52.94** |

Isolating R2 from R1, the terminal-assumption error changes O1’s sensitivity by **+$4.40** and O4’s by **+$42.32**. It does not change any representative outcome value or the corrected $92.14 weighted value.

### R3 correction: period-one timing description

The prior report said period one was built from a 46-day Q4 stub and a 319-day 2027 component. The code instead:

1. Calculated the full-year result from annual asset, spread, fee, expense, and provision drivers.
2. Assigned 46 days of Q3 annualized revenue to the stub.
3. Defined the 319-day component as the residual needed to equal the already-calculated annual result.

That is an algebraic presentation of the total, not an independently forecast quarterly build.

No numerical company revenue or margin guidance exists with which to replace it. Management supplied only a qualitative expectation for a “cleaner fourth quarter.” [Q3 earnings release](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm), management comments and income review, HTML lines 20–46, retrieved November 15, 2026, 02:42 CST.

Correction: period one should be described as an annual driver-based forecast using the latest balance sheet and Q3 run rate as comparators. The 46/319 presentation is only a timing allocation. No signed value effect can be established because no quantitative Q4 or 2027 quarterly guidance, October–November balance sheet, or signed revenue contract exists.

### R4 unresolved: O1 fee synergy

O1 adds fee synergy of $2 million in period one, rising to $17 million in period ten. The merger presentation states that wealth and retirement-plan revenue synergies were “identified but not modeled”; it supplies no amount or realization schedule. [MidWestOne transaction presentation](https://www.sec.gov/Archives/edgar/data/1174850/000117485025000056/exhibit992nicmofgmergerp.htm), slide 16, HTML line 128, retrieved November 15, 2026, 02:42 CST.

The assumption was labeled as a judgment, and no evidence establishes that it is wrong. It therefore remains unresolved and is not removed. Setting it to zero while retaining every other corrected O1 assumption lowers O1 from $119.80 to $117.54, an **estimated −$2.26 per-share effect on O1 and −$0.63 on the probability-weighted value**. That sensitivity is not applied or combined into another weighted value.

### D&A challenge

The filed amortization schedule supports approximately $29.069 million of period-one intangible and servicing-right amortization over November 15, 2026–November 15, 2027. The model adds $13 million of depreciation to reach $42.069 million.

The $13 million amount is plausible relative to 2025 depreciation and the enlarged premises base, but it is not separately disclosed for the combined company. No primary evidence establishes a better figure. The assumption remains unresolved but already correctly labeled as a judgment. Its signed effect cannot be computed without the missing depreciation amount and a corresponding decomposition of modeled noninterest expense.

### Competitive-advantage test

The classification survives, narrowly:

- The OCC charter, FDIC insurance, and regulatory approvals are issued and operating now.
- They protect access to insured deposit funding from unlicensed entrants.
- Nicolet reports one banking segment, so whole-company assignment is consistent with the filing.
- Revocation, capital/compliance failure, or legal change are valid end conditions.
- Licensed banks and credit unions possess comparable standing, so the barrier does not protect Nicolet from incumbent competition.

The model does not use this narrow regulatory barrier to support terminal returns above `r`; after the NOPAT correction, every terminal return remains at or below 9.56%. Consequently, reclassifying the item as “not a moat” would have no modeled value effect, but the evidence does not require reclassification.

No omitted protected IP, contractual lock-in, network effect, proprietary data, exclusive distribution, unmatchable cost advantage, or structural funding advantage was found. The prior “not moat” classifications remain appropriate.

### Outcomes and probabilities

The outcomes remain sufficiently distinct:

- O1 requires realized integration savings and relationship compounding.
- O2 assumes franchise retention but economic normalization and operating-cost offsets.
- O3 requires customer, banker, deposit, or fee leakage while credit remains manageable.
- O4 requires credit migration and capital restoration while the bank remains solvent.
- O5 overrides the operating paths if restructuring, default, forced recapitalization, or regulatory resolution occurs.

O3 expressly excludes the credit mechanism defining O4; O5 expressly overrides O3 or O4 upon resolution. The tails therefore do not overlap operationally.

No sourced post-valuation event, contradictory probability rationale, or omitted signed transaction supports changing the probabilities. Future acquisitions are possible given Nicolet’s history, but no signed transaction or sufficiently specified mechanism existed at the valuation date, and acquisition spending is not a separate forecast item under the accepted modeling policy.

## Source register

- **U.S. Treasury, “Daily Treasury Par Yield Curve Rates.”** [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Locator: November 13, 2026 row, nominal 10-year column. Retrieved November 15, 2026, 02:42 CST.
- **Aswath Damodaran / NYU Stern, “Equity Risk Premiums.”** [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Locator: November 1, 2026 implied ERP, trailing 12-month adjusted payout. Retrieved November 15, 2026, 02:42 CST.
- **SEC / Nicolet Bankshares, September 30, 2026 Form 10-Q.** [Filing](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm). Locators: balance sheet, HTML lines 111–161; cash flows, 339–402; share dilution, 502–517; intangibles and servicing rights, 1117–1193; borrowings, 1194–1243; segment reporting, 422–425; credit and deposits, 2014–2073. Retrieved November 15, 2026, 02:42–02:48 CST.
- **SEC / Nicolet Bankshares, Q3 2026 earnings release.** [Release](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm). Locators: management comments and latest run rate, HTML lines 10–46; declared dividend, 47–53; financial tables and core reconciliation, 123–216 and 338–352. Retrieved November 15, 2026, 02:42 CST.
- **SEC / Nicolet and MidWestOne, “Acquisition of MidWestOne.”** [Presentation](https://www.sec.gov/Archives/edgar/data/1174850/000117485025000056/exhibit992nicmofgmergerp.htm). Locator: slide 16, cost savings, unmodeled revenue synergies, marks, Durbin cost, and debt-redemption assumption. Retrieved November 15, 2026, 02:42 CST.

The independent calculations and audit checks are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261115T074402Z-6873/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal return and reinvestment were tested against net income after debt interest although invested capital includes debt. Recompute on NOPAT raises O1 terminal investment from $59.074m to $60.255m. Recommend using NOPAT for both terminal return tests. | Confirmed | Yes | Exact reproduced effect: O1 **−$0.28**; O2 $0.00; O3 $0.00; O4 $0.00; O5 $0.00; weighted **−$0.08**. |
| R2 | Calculation error | The pre-fade terminal calculation switched O1 synergy from period five’s $12m to period ten’s $17m and dropped O4’s period-five fixed $25m provision to zero. Recommend holding the actual period-five assumptions into the terminal-year calculation. | Confirmed | Yes | Representative values: all outcomes $0.00; weighted $0.00. Exact sensitivity effect after R1: O1 **+$4.40**, O2 $0.00, O3 $0.00, O4 **+$42.32**; probability-weighted sensitivity +$5.46. |
| R3 | Assumption | The 46-day/319-day period-one bridge was backsolved from the annual output rather than independently built from quarterly guidance. Recommend describing it as a timing allocation and retaining the annual driver model until quarterly evidence exists. | Confirmed | Yes | O1–O5 and weighted value $0.00; an alternative value cannot be computed because numerical quarterly guidance and an October–November balance sheet are absent. |
| R4 | Assumption | O1 fee synergy rises from $2m to $17m although management identified revenue synergies but explicitly did not quantify or model them. Recommend retaining it only as a labeled judgment and tracking realized wealth/retirement-plan fees. | Unresolved | No | Zero-synergy estimate: O1 **−$2.26**; O2–O5 $0.00; weighted **−$0.63**. Not incorporated into corrected value. |
| R5 | Assumption | Period-one D&A includes $13m of estimated depreciation. Filed amortization supports approximately $29.069m, but combined-company depreciation is not disclosed. Recommend replacing the estimate when the 2026 Form 10-K supplies the missing detail. | Unresolved | No | Cannot be computed from primary evidence because the missing depreciation amount and expense decomposition determine the effect. |
| R6 | Assumption | The issued charter and deposit-insurance standing were challenged as a possible moat misclassification. The barrier exists, is assigned to the filing’s sole banking segment, and has explicit end conditions; it remains narrow because incumbent rivals share it. No terminal excess return relies on it. | Rejected | No | O1–O5 $0.00; weighted $0.00. |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| O1 Integration compounds | $120.08 | **$119.80** |
| O2 Accretion normalizes | $90.15 | **$90.15** |
| O3 Franchise leakage | $73.67 | **$73.67** |
| O4 Credit retrenchment | $60.76 | **$60.76** |
| O5 Resolution event | $0.3573 | **$0.3573** |
| Probability-weighted scenario value | $92.22 | **$92.14** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integration compounds | 28% | **$119.80** |
| O2 | Accretion normalizes | 46% | **$90.15** |
| O3 | Franchise leakage | 15% | **$73.67** |
| O4 | Credit retrenchment | 10% | **$60.76** |
| O5 | Resolution event | 1% | **$0.3573** |
| **Total / weighted scenario value** |  | **100%** | **$92.14** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 28% → 28% | **$120.08 → $119.80** |
| R2 | O1–O4 | Unchanged | Representative values unchanged; pre-fade sensitivities corrected to O1 $130.99, O2 $95.64, O3 $68.13, O4 $52.94 |
| R3 | O1–O5 | Unchanged | Values unchanged; period-one timing characterization corrected |