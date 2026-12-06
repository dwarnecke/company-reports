# Humana Inc. (NYSE: HUM) — Refute stage

Valuation date: **November 15, 2026**. All external sources were retrieved on November 15, 2026, between 02:31 and 02:46 CST. `S` denotes a sourced fact, `D` a derived amount, and `J` a judgment. Dollar amounts are USD millions unless stated otherwise.

## Conclusion

The model contained four value-affecting errors or unsupported normalizations. Correcting them reduces the probability-weighted scenario value from **$351.67 to $340.58 per share D**, a decline of **$11.10 or 3.16% D**.

The corrected values are:

- O1 Care flywheel: **$554.99**, formerly $567.19.
- O2 Bid recovery: **$367.64**, formerly $378.98.
- O3 Profitable retreat: **$276.30**, formerly $287.47.
- O4 Claims outrun bids: **$139.49**, formerly $150.65.
- O5 Capital intervention: **$0.00** after the common-equity floor; unfloored value falls from $(70.15) to **$(73.27)**.

The five outcome probabilities remain **18%, 44%, 22%, 13% and 3% J**. I found no sourced defect in their rationales or overlap severe enough to change them.

The independent and rerunnable calculations are in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261115T074401Z-6999/workings/04-refute-audit.ps1:1). It uses decimal arithmetic, verifies `7 / 4 = 1.75`, and independently recreates the model rather than importing its schedules.

## Findings and corrections

### R1 — Period 1 used the wrong part of FY2026 and ignored guided Q4 segment earnings

Period 1 begins on November 15, 2026. Only **46 of Q4’s 92 days** remain, followed by 319 days of 2027. The original model instead used `46/365` of full-year 2026 segment revenue and applied each outcome’s annual margin to the entire period. That did not represent the unelapsed quarter and omitted management’s available segment guidance.

Humana’s November 6 guidance was at least $160.0 billion consolidated revenue, $155.0 billion Insurance revenue, $25.0 billion CenterWell revenue, approximately breakeven FY2026 Insurance operating income, $1.3–$1.8 billion CenterWell operating income, and approximately $650 million capex. Nine-month actuals were $121.670 billion, $116.282 billion, $20.047 billion, $1.952 billion, $998 million and $390 million, respectively. [Humana, Q3 2026 detailed earnings release, “FY 2026 Guidance,” p. 13 and schedules S-3–S-6](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm).

The derived Q4 inputs are therefore:

| Q4 input | Calculation | Amount D |
|---|---|---:|
| Consolidated revenue floor | 160,000 − 121,670 | 38,330 |
| Insurance revenue floor | 155,000 − 116,282 | 38,718 |
| CenterWell revenue floor | 25,000 − 20,047 | 4,953 |
| Eliminations | 38,718 + 4,953 − 38,330 | 5,341 |
| Insurance operating income | 0 − 1,952 | (1,952) |
| CenterWell operating income, midpoint | (1,300 + 1,800) / 2 − 998 | 552 |
| Capex | 650 − 390 | 260 |
| Quarterly cash-flow D&A run rate | 569 − six-month 382 | 187 |

The correction uses half of those Q4 amounts plus `319/365` of each outcome’s FY2027 segment path. Because consolidated and segment revenue guidance are floors and CenterWell guidance is a range, the resulting value effect is an estimate, not a uniquely sourced point.

Corrected period-1 results are:

| Outcome | Revenue D | NI-common margin D/J | D&A D | Capex D | Owner cash D |
|---|---:|---:|---:|---:|---:|
| O1 | 164,649 | 0.428% | 792 | 785 | 217 |
| O2 | 160,355 | (0.073)% | 757 | 695 | (415) |
| O3 | 150,779 | (0.425)% | 699 | 551 | (371) |
| O4 | 161,889 | (1.156)% | 750 | 630 | (2,380) |
| O5 | 142,216 | (3.506)% | 610 | 376 | (4,183) |

At the CenterWell guidance midpoint, R1 reduces the weighted value by **$5.90/share D**. Using the low and high ends of the CenterWell range bounds that effect between **$(6.77) and $(5.11) per weighted share D**.

### R2 — Equity-method losses were understated

The model assumed equity-method losses equal to 0.030% of revenue and described that ratio as normalized from 9M2026. The reported ratio was materially higher:

- FY2025 equity-method losses: $102 million S.
- 9M2026: $52 million S.
- 9M2025: $88 million S.
- TTM: `102 + 52 − 88 = $66 million D`.
- Normalized TTM ratio: `66 / 154,185 = 0.042806% D`.

The FY2025 and interim figures are in [Humana’s 2025 Form 10-K, consolidated statements of income and cash flows, pp. 66 and 69](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) and [Q3 2026 Form 10-Q, statements of income and cash flows, pp. 4 and 8](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Replacing 0.030% with 0.042806% reduces the weighted value by **$2.63/share D/J**. It remains a normalization judgment because the BlackRock transaction may change future equity-method accounting.

### R3 — Forecast net income did not allocate any earnings to noncontrolling interests

The schedules claimed to forecast net income attributable to common but set noncontrolling-interest allocation to zero. Reported results establish a nonzero TTM amount:

- FY2025 income attributable to NCI: $15 million S.
- 9M2026 loss attributable to NCI: $(4) million S.
- 9M2025 loss attributable to NCI: $(5) million S.
- TTM NCI allocation: `15 + (−4) − (−5) = $16 million D`.
- TTM ratio: `16 / 154,185 = 0.010377% D`.

These amounts appear immediately below consolidated net income in [Humana’s 2025 Form 10-K, p. 66](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) and [Q3 2026 Form 10-Q, p. 4](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Applying the TTM ratio reduces weighted value by **$2.13/share D/J**. This is likely only a baseline correction: the new clinic joint venture could produce a different future allocation, but the required ownership and accounting details are unavailable.

### R4 — The terminal balance-sheet return test matched profit to the wrong year’s investment

The original test calculated:

`(NOPAT10 − NOPAT9) / period-10 net investment`

With end-of-period cash-flow timing, period-9 investment funds the NOPAT increase from period 9 to period 10. The correct test is:

`(NOPAT10 − NOPAT9) / period-9 net investment`

The incorrect test made O2–O4 appear to earn no more than `r`, when the correctly timed returns were 11.59%–13.94%.

| Outcome | Reported wrong-timing return | Correct return before repair | Added P9 reinvestment D/J | Correct return after repair |
|---|---:|---:|---:|---:|
| O1 | 2.645% | 5.282% | 0 | 5.282% |
| O2 | 5.035% | 11.594% | 166 | 9.560% |
| O3 | 3.386% | 13.943% | 148 | 9.560% |
| O4 | 9.191% | 12.831% | 281 | 9.560% |

No research-stage moat was used to support a perpetual return above the 9.56% hurdle. I therefore preserved each operating path and added the minimum period-9 other reinvestment needed to bring the correctly timed incremental return down to `r`. This reduces weighted value by **$0.44/share D**.

O1 required no change.

### R5 — TTM net borrowing omitted commercial-paper repayments

The policy defines net borrowing as new debt less repayments. Prior stages omitted net commercial-paper repayments of $5 million in FY2025, $30 million in 9M2026 and $5 million in 9M2025.

Correct inputs are:

- FY2025: `1,481 senior-note proceeds − 948 senior-note repayment − 5 commercial-paper repayment = $528 million D`.
- 9M2026: `990 − 281 − 30 + 100 FHLB advance = $779 million D`.
- 9M2025: `1,481 − 771 − 5 = $705 million D`.
- TTM: `528 + 779 − 705 = $602 million D`, not $632 million.

The cash-flow lines are in [Humana’s 2025 Form 10-K, p. 69](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) and [Q3 2026 Form 10-Q, p. 8](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Mechanical TTM owner cash is therefore **$3.059 billion D**, not $3.089 billion. The DCF did not use this subtotal, so the per-share effect is zero.

### R6 — The home-health moat combined a genuine CON barrier with ordinary Medicare licences

The previous moat item combined home-health certificates of need with Medicare licences. Humana’s filing says certain states restrict provider entry and expansion through CON laws; that is a current regulatory barrier. The filing establishes no comparable scarcity or rival exclusion for ordinary Medicare licences. It also reports repeated 2023–2025 impairments of the related indefinite-lived assets. [Humana, 2025 Form 10-K, “Government Regulation” and Note 9, pp. 14, 75 and 91](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm).

The corrected classification is:

- **Moat:** issued CONs in states that currently restrict entry; CenterWell; regulatory and reimbursement standing; structural while the CON law and specific approval remain in force; ends through repeal, revocation, reimbursement displacement or demand impairment.
- **Not a demonstrated moat:** Medicare licences by themselves; they enter regulatory standing and operating risk because no evidence shows qualified rivals cannot obtain them.

The exclusive physician-association agreements remain a current contractual barrier because the filing expressly calls them exclusive and says Humana is the primary beneficiary of the associated VIEs. Their undisclosed duration prevents using them to support a terminal excess return. [Humana, 2025 Form 10-K, Note 1, “Basis of Presentation,” p. 70](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm).

The signed value effect is **$0** because the corrected DCF supports no return above `r` with either item.

### R7 — The November debt tender was omitted, but its valuation effect was not knowable

On November 9, Humana commenced offers to repurchase up to **$1.5 billion** of eight note series. Pricing was scheduled for November 16, expiration for November 16 and settlement for November 18—after the valuation date. The offers could be changed or terminated and the announcement did not establish accepted principal or the funding source. [Humana, “Humana Commences Offers to Purchase for Cash Certain of its Outstanding Debt Securities,” November 9, 2026, offer terms and deadlines](https://www.sec.gov/Archives/edgar/data/49071/000004907126000068/pressrelease_20261109.htm).

This was a confirmed omission from the financing discussion, but not an applicable balance-sheet adjustment at November 15. Retiring debt with operating cash would reduce debt and cash simultaneously; refinancing would change coupons and maturities instead. The signed effect cannot be calculated without tender results and funding.

### R8 — BlackRock’s clinic ownership creates unresolved owner-income accounting

The new clinic joint venture is majority owned by BlackRock and minority owned by CenterWell, covers nearly 150 clinics and provides additional committed capital. CenterWell continues to manage the clinics, but the disclosures do not provide CenterWell’s ownership percentage, management fees, profit allocation or post-closing consolidation treatment. [Humana, “New Strategic Joint Venture with BlackRock,” October 13, 2026, transaction structure and ownership](https://humana.gcs-web.com/news-releases/news-release-details/humana-announces-new-strategic-joint-venture-blackrock-manage); [Humana Q3 2026 Form 10-Q, BlackRock joint-venture discussion](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

The CenterWell revenue and margin paths therefore cannot be tied precisely to common owners. R3’s TTM NCI ratio is a baseline correction, not a solution to this prospective issue. No additional adjustment can be computed from the disclosed terms.

### R9 — O5’s zero recovery is not supported across every mechanism included in that outcome

O5 includes forced recapitalization, strategic sale, restructuring and default but assigns zero common recovery to all of them. Zero can be a reasonable central judgment for a severe restructuring or default, but a strategic sale or regulated recapitalization need not produce the same recovery. Humana’s filings disclose debt and operating liabilities but no transaction recovery, liquidation value or conditional probability split.

The issue is unresolved and not applied. Splitting O5 without evidence would merely replace one unsupported judgment with several others. O5 remains a distinct intervention outcome, separate from financeable operating impairment in O4.

## Independent baseline recheck

The reported baseline is unchanged except for net borrowing and owner cash.

| Line | FY2025 S | 9M2026 S | 9M2025 S | Correct TTM D |
|---|---:|---:|---:|---:|
| Revenue | 129,664 | 121,670 | 97,149 | **154,185** |
| Net income attributable to Humana | 1,188 | 2,042 | 1,984 | **1,246** |
| D&A, cash-flow basis | 824 | 569 | 630 | **763** |
| Capex, reported basis | 546 | 390 | 344 | **592** |
| Working-capital investment | 1,797 | (2,477) | 360 | **(1,040)** |
| Net borrowing | **528** | **779** | **705** | **602** |

Sources: [Humana 2025 Form 10-K, consolidated income and cash-flow statements, pp. 65–70](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Humana Q3 2026 Form 10-Q, statements pp. 3–8](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Corrected mechanical owner cash:

`$1,246 NI + $763 D&A − $592 capex − $(1,040) WC investment + $602 net borrowing = $3,059 million D`

The $1.04 billion working-capital release remains abnormal and this subtotal is not normalized owner cash.

## Tests that held

### Rate, shares, leverage and excess assets

The hurdle rate is correct:

`r = 5.1500% + 4.4100% = 9.5600% D`

- Treasury’s latest published nominal 10-year par yield before the valuation date was **5.15% on November 13, 2026 S**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP was **4.41% S**. [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The following also remain supported:

- Diluted shares: **121.0 million S/J**, matching management guidance and close to the 121.205 million 9M diluted average. [Humana Q3 earnings release, p. 13 and schedule S-4](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm).
- Excess assets: **$28 million J/D**, based on $528 million parent cash less the prior $500 million operating-liquidity judgment.
- Opening debt-like liabilities: **$12.604 billion D**, comprising $12.504 billion debt captions plus the $100 million FHLB advance.
- Opening invested capital: `12,604 + 18,825 − 28 = $31,401 million D`.
- Financing share: `12,604 / 31,401 = 40.138849% D`.

The September balance sheet, 40.9% covenant-defined debt-to-capital ratio, $5 billion revolving facility and $1.5 billion P-Caps remain correctly reported. [Humana Q3 2026 Form 10-Q, balance sheet and Note 12, “Debt”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

### DCF arithmetic and balance sheets

Before corrections, the independent script reproduced every modeled per-share value to substantially more precision than the displayed cent. Discount factors, terminal-value formulas, equity floors and probability weighting were arithmetically correct.

After correction:

- Every debt roll satisfies `ending debt = opening debt + net borrowing` with zero decimal error.
- Every invested-capital roll satisfies `ending IC = opening IC + net investment` with zero decimal error.
- Explicit present values sum exactly to their annual discounted cash flows.
- Probabilities sum to **1.000000000**.
- O5’s common-equity floor continues to bind.
- SBC remains expensed and is not added back.
- No excess-asset income is double counted.
- O4’s negative owner cash is financed consistently with the policy: debt supplies `L` of net investment and owners supply the remainder.

### Fade sensitivity

The independent pre-fade reconstruction reproduced the model’s original sensitivities:

| Outcome | Original reported | Independent reproduction |
|---|---:|---:|
| O1 | 756.52 | 756.52 |
| O2 | 471.91 | 471.91 |
| O3 | 352.88 | 352.88 |
| O4 | 85.40 | 85.40 |

With the period-1 and normalization corrections, the same P5-ratio sensitivity becomes:

| Outcome | Corrected base D | P5 ratios/growth held through P10 D |
|---|---:|---:|
| O1 | 554.99 | 744.14 |
| O2 | 367.64 | 461.01 |
| O3 | 276.30 | 342.29 |
| O4 | 139.49 | 75.26 |
| Weighted, including O5 | **340.58** | **421.88** |

The direction of O4 remains unusual but valid: its representative path contains later partial margin recovery, so holding its weaker P5 margin lowers value. The large spread confirms terminal fade is material but does not itself establish that either sensitivity is the correct outcome path.

The 3% terminal growth assumption remains below CMS’s projected 2025–2034 growth of 4.1% for GDP, 5.4% for national health expenditure and 7.7% for Medicare. [CMS, National Health Expenditure Projections 2025–2034, p. 1](https://www.cms.gov/files/document/nhe-projections-infographic.pdf).

## Outcome and probability review

The outcomes remain causally distinct:

- O1 requires demonstrated enterprise claims savings and CenterWell economics.
- O2 restores underwriting mainly through bids, benefits and operating efficiency.
- O3 protects profitability through sustained contraction and capital release.
- O4 retains substantial membership but remains financeable while claims repeatedly outrun bids.
- O5 begins only when external capital, regulatory or creditor intervention is required.

Current primary evidence still supports both favorable and adverse branches. Early 2027 enrollment and recapture were ahead of management’s initial expectations, the final 2028 Star result is known, and operating-cost ratios improved. Conversely, management expects 8%–9% aggregate 2027 trend and 14%–15% Part D trend, while CenterWell disclosed localized primary-care pressure. [Humana Q3 2026 prepared remarks, pp. 1–4](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm); [Humana Q3 2026 call transcript, pp. 3, 7–8 and 15–16](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9).

The October Star disclosure also explicitly says actual 2028 economics depend on membership, contract mix, risk scores and rebates, and that some outperformance is one-time. [Humana Form 8-K dated October 9, 2026, Item 7.01](https://www.sec.gov/Archives/edgar/data/49071/000004907126000057/hum-20261009.htm).

No primary evidence supports adding a separate CenterWell sale, regulatory-only or growth-only outcome. The November debt tender affects financing, not the business mechanism. O5’s recovery weakness is recorded as unresolved rather than used to manufacture a probability change.

## Limitations

- The corrected R1 value uses the floor of revenue guidance and midpoint of CenterWell’s operating-income range; actual Q4 phasing is unavailable.
- The TTM equity-loss and NCI ratios are baseline normalizations, not forecasts of the BlackRock structure.
- The tender results and funding were not observable on the valuation date.
- O5’s zero recovery remains a judgment because no recovery evidence exists.
- The existing segment growth, margin, working-capital, interest-rate and financing paths remain judgments. I found uncertainty around them but no primary evidence proving a different central path.
- No market quotation, analyst price target, consensus estimate or reverse DCF entered any correction.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Period 1 used `46/365` of full-year 2026 amounts and outcome margins rather than the remaining `46/92` of guided Q4 plus 319 days of 2027. Humana’s Q3 release, guidance p. 13 and schedules S-3–S-6, implies Q4 Insurance OI of $(1,952)m and CenterWell OI of $302m–$802m. Correct with the guidance midpoint and correct quarter/year fractions. | Confirmed | Yes | O1 **$(6.46)**, O2 **$(5.77)**, O3 **$(6.53)**, O4 **$(5.84)**, O5 **$0 reported** [$(2.67) unfloored], weighted **$(5.90) estimate**. Weighted guidance-range bound **$(6.77) to $(5.11)**. |
| R2 | Assumption | Model used 0.030% equity-method loss despite FY2025/9M2026/9M2025 reported losses of $102m/$52m/$88m; TTM is $66m or 0.042806% of revenue. Humana 2025 10-K pp. 66, 69 and Q3 2026 10-Q pp. 4, 8. Use the TTM ratio. | Confirmed | Yes | O1 **$(3.17)**, O2 **$(2.79)**, O3 **$(2.31)**, O4 **$(2.46)**, O5 **$0 reported** [$(0.25) unfloored], weighted **$(2.63) estimate**. |
| R3 | Assumption | Net income was labeled attributable to common while forecast NCI was zero. FY2025/9M2026/9M2025 imply $16m TTM allocation, or 0.010377% of revenue. Humana 2025 10-K p. 66 and Q3 2026 10-Q p. 4. Use the TTM ratio pending BlackRock accounting. | Confirmed | Yes | O1 **$(2.57)**, O2 **$(2.26)**, O3 **$(1.87)**, O4 **$(1.99)**, O5 **$0 reported** [$(0.20) unfloored], weighted **$(2.13) estimate**. |
| R4 | Calculation error | Terminal balance-sheet return divided the P9-to-P10 NOPAT increase by P10 rather than P9 investment. Correct returns were 11.59%–13.94% for O2–O4, above `r` without a terminal moat. Add the minimum P9 reinvestment necessary to reduce them to 9.56%. | Confirmed | Yes | O1 **$0.00**, O2 **$(0.51)**, O3 **$(0.46)**, O4 **$(0.87)**, O5 **$0.00**, weighted **$(0.44)**, reproduced calculation under the stated repair. |
| R5 | Calculation error | TTM net borrowing omitted commercial-paper repayments. Correct FY2025/9M2026/9M2025 amounts are $528m/$779m/$705m; TTM is $602m and mechanical owner cash $3,059m. Humana 2025 10-K p. 69 and Q3 2026 10-Q p. 8. | Confirmed | Yes | **$0.00 for every outcome and weighted value**; the DCF did not use the mechanical TTM subtotal. |
| R6 | Assumption | The home-health moat improperly combined scarce state CONs with Medicare licences for which no rival-exclusion barrier was established. Humana 2025 10-K, Government Regulation and Note 9. Narrow the moat to issued CONs in restrictive states; place ordinary licences in regulatory risk. | Partly confirmed | Yes | **$0.00 for every outcome and weighted value**; no terminal excess return relied on the item. |
| R7 | Outside discrepancy | The model omitted Humana’s November 9 cash tender for up to $1.5bn of notes. Pricing, acceptance, settlement and funding were unknown at the valuation date. Humana November 9, 2026 tender announcement, terms and deadlines. | Confirmed | No | Cannot compute: accepted principal and funding source were not observable. |
| R8 | Assumption | BlackRock will majority-own the clinic JV while CenterWell is a minority owner and manager, but the model does not allocate clinic economics between owners. Humana October 13 announcement and Q3 10-Q BlackRock discussion. Ownership percentage, fees and accounting are undisclosed. | Unresolved | No | Cannot compute from disclosed terms; could affect CenterWell revenue presentation, equity-method losses or NCI. |
| R9 | Assumption | O5 assigns zero recovery while including both default/restructuring and strategic-sale or recapitalization mechanisms. Filings disclose no recovery value or conditional split. | Unresolved | No | Cannot compute without splitting O5’s 3% probability and sourcing representative recoveries. |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Care flywheel | $567.19 | **$554.99** |
| O2 Bid recovery | $378.98 | **$367.64** |
| O3 Profitable retreat | $287.47 | **$276.30** |
| O4 Claims outrun bids | $150.65 | **$139.49** |
| O5 Capital intervention | $0.00, unfloored $(70.15) | **$0.00**, unfloored **$(73.27)** |
| **Probability-weighted** | **$351.67** | **$340.58** |

## Corrected outcome table

| ID | Name | Probability J | Per-share value D |
|---|---|---:|---:|
| O1 | Care flywheel | 18% | **$554.99** |
| O2 | Bid recovery | 44% | **$367.64** |
| O3 | Profitable retreat | 22% | **$276.30** |
| O4 | Claims outrun bids | 13% | **$139.49** |
| O5 | Capital intervention | 3% | **$0.00** |
| **Total / weighted value** |  | **100%** | **$340.58** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 18% → 18% | $567.19 → **$560.74** |
| R1 | O2 | 44% → 44% | $378.98 → **$373.21** |
| R1 | O3 | 22% → 22% | $287.47 → **$280.94** |
| R1 | O4 | 13% → 13% | $150.65 → **$144.81** |
| R1 | O5 | 3% → 3% | $0.00 → **$0.00** |
| R1 | Weighted | 100% → 100% | $351.67 → **$345.78** |
| R2 | O1 | 18% → 18% | $560.74 → **$557.56** |
| R2 | O2 | 44% → 44% | $373.21 → **$370.41** |
| R2 | O3 | 22% → 22% | $280.94 → **$278.63** |
| R2 | O4 | 13% → 13% | $144.81 → **$142.35** |
| R2 | O5 | 3% → 3% | $0.00 → **$0.00** |
| R2 | Weighted | 100% → 100% | $345.78 → **$343.15** |
| R3 | O1 | 18% → 18% | $557.56 → **$554.99** |
| R3 | O2 | 44% → 44% | $370.41 → **$368.15** |
| R3 | O3 | 22% → 22% | $278.63 → **$276.76** |
| R3 | O4 | 13% → 13% | $142.35 → **$140.36** |
| R3 | O5 | 3% → 3% | $0.00 → **$0.00** |
| R3 | Weighted | 100% → 100% | $343.15 → **$341.02** |
| R4 | O1 | 18% → 18% | $554.99 → **$554.99** |
| R4 | O2 | 44% → 44% | $368.15 → **$367.64** |
| R4 | O3 | 22% → 22% | $276.76 → **$276.30** |
| R4 | O4 | 13% → 13% | $140.36 → **$139.49** |
| R4 | O5 | 3% → 3% | $0.00 → **$0.00** |
| R4 | Weighted | 100% → 100% | $341.02 → **$340.58** |
| R5 | O1–O5 | Unchanged | **No valuation change; baseline owner cash corrected** |
| R6 | O1–O5 | Unchanged | **No valuation change; moat classification corrected** |