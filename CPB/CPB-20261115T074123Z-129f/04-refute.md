# The Campbell’s Company (NASDAQ: CPB) — Refute Stage

All monetary amounts are USD millions except per-share amounts. Sourced facts are marked **S**, derived amounts **D**, and judgments **J**. Valuation date remains **November 15, 2026**.

## Findings

The original DCF arithmetic reproduces exactly, but five corrections change the probability-weighted value from **$20.61 to $20.46 per share**. Outcomes and probabilities remain unchanged.

1. **Invested capital understated; `L` overstated.** The model subtracted all $394 million of cash when calculating invested capital even though it separately classified only $177 million as excess. The $125 million minimum operating balance and $92 million restricted La Regina cash remain operating assets. Correct invested capital is therefore $11.116 billion and `L` is **64.204750%**, not 65.483072%. **Applied.**

2. **Probable La Regina redemption omitted.** Campbell deems redemption probable, is accreting the claim to $357 million, and the put first becomes exercisable in May 2030. The model deducted NCI earnings indefinitely without paying the redemption price. I deduct $357 million in period 4 and eliminate NCI earnings from period 5. **Applied.**

3. **Income on operating cash omitted.** The model correctly includes no income from the separately valued $177 million excess asset, but it also excludes income on cash retained inside operating capital. Using FY2026’s observed 3.0418% cash yield adds income on $170.08 million attributable to common before La Regina redemption and $217 million afterward. **Applied as an estimate.**

4. **O4 contained unidentified reinvestment.** Funding Break deducted 1%, 2% and 3% of revenue—$489 million in total—as “other reinvestment,” despite the policy requiring identified reinvestment and despite restructuring already being charged in EBIT. The filing identifies only $3 million of FY2026 net route purchases. I replace the O4 ratios with 0.03% annually. The equity floor still binds. **Applied.**

5. **Terminal balance-sheet RONIC used the wrong denominator.** Period-10 investment, not terminal-year investment, funds the increase from period-10 to terminal NOPAT. Correct cross-checks are 12.07% for O1 and 10.21% for O2, versus 11.76% and 9.47% reported. This was a disclosure calculation error; terminal cash flow and values are unaffected. **Applied.**

Two material limitations remain unapplied:

- The period-1 quarterly bridge reconciles to figures selected elsewhere in the model rather than independently deriving them. No FY2027 interim filing existed to establish a better path, so an alternative value cannot be evidenced.
- Campbell does not maintain segment assets. Consequently, evidence that the named segment moats can carry a consolidated 12% terminal RONIC in O1 remains incomplete. Capping O1 terminal RONIC at `r` would reduce O1 by approximately $0.35 and weighted value by $0.10, but that is an unapplied sensitivity, not a sourced correction.

## Evidence rechecked

Primary evidence was retrieved or rechecked November 15, 2026, between approximately 02:31 and 02:46 CST:

- **P1:** The Campbell’s Company, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), cover page; consolidated statements pp. 42–45; Notes 3, 5, 8, 10, 14 and 20, pp. 50–86.
- **P2–P5:** Campbell’s [FY2025](https://www.sec.gov/Archives/edgar/data/16732/000001673225000112/cpb-20250803.htm), [FY2024](https://www.sec.gov/Archives/edgar/data/16732/000001673224000130/cpb-20240728.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/16732/000001673223000109/cpb-20230730.htm) and [FY2022](https://www.sec.gov/Archives/edgar/data/16732/000001673222000093/cpb-20220731.htm) Forms 10-K, consolidated statements, cash flows and segment notes.
- **P6:** Campbell, [Form 10-Q for the nine months ended May 3, 2026](https://www.sec.gov/Archives/edgar/data/16732/000001673226000012/cpb-20260503.htm), consolidated statements and cash flows. It is already incorporated in the later FY2026 annual report.
- **P7:** Campbell, [FY2026 fourth-quarter earnings release](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm), full-year results, segment tables and FY2027 guidance.
- **P8:** Campbell, [FY2026 prepared remarks](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027), pp. 4–12, particularly FY2027 interest, NCI and share assumptions on p. 12.
- **P9:** Campbell, [FY2026 presentation](https://investor.thecampbellscompany.com/static-files/696e0071-dbef-40a4-85ec-5630006e8a0d), pp. 9–12 and 26–27.
- **P10:** Campbell, [$300 million junior subordinated-note prospectus](https://www.sec.gov/Archives/edgar/data/16732/000119312526412539/d120599d424b2.htm), pp. S-1 and S-11.
- **P11:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column.
- **P12:** Aswath Damodaran, NYU Stern, [Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), November 1, 2026 monthly trailing-12-month adjusted-payout observation.

The current filing list contained no filing or release after the valuation date. The latest listed submissions were November 2 insider filings and the October 7 annual report/proxy materials. [Campbell SEC filing list](https://investor.thecampbellscompany.com/financials/sec-filings).

The reproducible independent reconstruction is [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261115T074123Z-129f/workings/04-refute-recompute.ps1).

## Constants and rate check

**Security (S):** The Campbell’s Company capital stock, par value $0.0375, ticker **CPB**, listed on Nasdaq. [P1, cover.]

**Valuation date (S):** November 15, 2026, read from PowerShell as `2026-11-15T02:46:07-06:00`.

**Equity hurdle (S/D):**

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

The 5.15% Treasury observation was November 13, 2026; the 4.41% ERP observation was November 1, 2026. No intermediate rounding was used. [P11–P12.]

**Other unchanged constants:** 308 million diluted shares; $177 million excess assets; 24% forecast tax rate. Management’s 308 million share guidance reflects the La Regina acquisition and no anti-dilutive repurchases. [P8, p. 12.]

## Baseline re-verification

No post-FY2026 interim filing existed, so the current- and prior-YTD stubs are zero rather than the May 2026 nine-month filing, which is already included in FY2026.

| Line | Latest fiscal year | Current YTD | Prior-year YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue (S/D) | $9,744 | $0 | $0 | **$9,744** |
| Common diluted-income numerator (S/D) | 394 | 0 | 0 | **394** |
| D&A (S/D) | 413 | 0 | 0 | **413** |
| Capital expenditures (S/D) | 361 | 0 | 0 | **361** |
| Working-capital investment (D) | 205 | 0 | 0 | **205** |

The $394 million numerator is $403 million attributable to Campbell less $5 million redeemable-NCI accretion and $4 million deferred-consideration accretion. [P1, Note 10, p. 62.]

Working-capital investment rechecks to $205 million:

\[
-(21-89-3-90-44)=\$205
\]

The signs follow the filing’s cash-flow presentation. [P1, cash flows pp. 45 and 2026 column.]

Reported owner cash flow also rechecks:

\[
394+413-361-205-(56-53)+(1{,}755-1{,}778+577-459)
=\mathbf{333}
\]

SBC of $56 million remains expensed and is not added back. [P1, cash-flow statement.]

The five-year margin, D&A, capex, working-capital and SBC ratios all reproduced the research-stage table. No historical statement transcription error was found.

## Invested capital and financing correction

The filing reports $7.137 billion debt, $3.852 billion total equity, $304 million redeemable NCI and $394 million cash. Of the cash, $92 million belongs to the La Regina VIE and can only settle its obligations. Research separately classified $125 million as minimum operating cash and $177 million as excess. [P1, balance sheet p. 44 and Note 5.]

The model’s original calculation was:

\[
7{,}137+3{,}852+304-394=10{,}899
\]

That subtracts operating and restricted cash despite leaving those assets in the business. Correct operating invested capital is:

\[
7{,}137+3{,}852+304-177=\mathbf{11{,}116}
\]

Therefore:

\[
L=\frac{7{,}137}{11{,}116}
=\mathbf{64.204750\%}
\]

rather than 65.483072%.

The same correction changes the historical reported ROIC comparison. FY2025 invested capital is $6.857 billion debt + $3.904 billion equity − $7 million excess cash = $10.754 billion. Average FY2025–FY2026 operating invested capital is $10.935 billion, giving:

\[
\frac{852(1-23.4\%)}{10{,}935}
=\mathbf{5.97\%}
\]

rather than 6.06%.

## La Regina ownership claim

Campbell acquired 49% and controls La Regina, while the remaining 51% is redeemable. The holders may exercise their put beginning four years after the May 4, 2026 closing. Campbell reports a $357 million redemption value, accretes to that amount over four years, and explicitly says redemption is deemed probable. [P1, Notes 3, 5 and 10, pp. 50–54 and 62.]

The corrected representative treatment is:

- periods 1–4: retain each outcome’s modeled NCI earnings;
- period 4: deduct a $357 million owner claim at November 15, 2030;
- periods 5 onward: no NCI deduction because common owners now possess the remaining interest.

The actual price can vary under the contractual mechanics, making $357 million the best current sourced estimate rather than a guaranteed settlement amount.

The separate $140 million deferred payment is not deducted again. Campbell’s diluted-share method assumes share settlement, and management’s 308 million share guidance reflects La Regina. A separate deduction would therefore double-count the claim under the policy’s constant-share convention. [P1, Note 10; P8, p. 12.]

## Operating-cash income

FY2026 interest income was $8 million, while average reported cash was:

\[
(132+394)/2=263
\]

This implies an observed cash yield of:

\[
8/263=\mathbf{3.041825\%}
\]

The $177 million excess asset remains income-free in the forecast because its principal is added separately to equity value.

Before redemption, common’s economic share of operating cash is:

\[
125+49\%\times92=\mathbf{170.08}
\]

After redemption it is $125 + $92 = **$217 million**. Adding the associated interest income, taxed at 24%, increases O1–O3 by $0.16–$0.18 per share. This is an estimate because future cash balances and yields are not contracted.

## Period-1 test

The original period-1 schedule figures reproduce exactly:

| Outcome | Revenue | EBIT margin | Capex | D&A |
|---|---:|---:|---:|---:|
| O1 Brand Renewal | $9,601.9 | 10.25% | $307.3 | $408.1 |
| O2 Portfolio Reset | 9,457.8 | 9.51% | 302.6 | 406.7 |
| O3 Elasticity Trap | 9,320.2 | 7.41% | 270.3 | 410.1 |
| O4 Funding Break | 9,184.6 | 2.51% | 229.6 | 413.3 |
| FY2027 guidance | $9,354.2–$9,549.1 | 11.31% adjusted midpoint | Approximately $300 | Not guided |
| Q4 annualized run rate | $8,548.0 | 11.32% adjusted | $256.0 | $428.0 |

Sources: FY2027 guidance and Q4 results [P7–P9]; run rates are derived from the 13-week quarter and FY2026 less nine-month figures.

No outcome exceeds the guidance midpoint by more than 2%. O1 and O2 revenue and capex exceed the Q4 annualized run rate by more than 10%; the seasonally weak Q4 run rate and the higher full-year guide support that difference. O2–O4 margins differ by more than 10% from adjusted guidance because the model retains economic restructuring and embeds the outcomes’ volume-deleverage mechanisms.

The weakness is not arithmetic but construction: the bridge apportions selected FY2027 and FY2028 annual values to reconcile to the modeled period rather than forecasting each remaining quarter independently. No FY2027 filed quarter was available to replace that assumption.

## Schedule, balance-sheet and terminal tests

The independent build reproduced the uncorrected model before applying any finding:

| Outcome | Independent uncorrected result | Published model |
|---|---:|---:|
| O1 | $32.383956 | $32.38 |
| O2 | 20.432731 | 20.43 |
| O3 | 9.333760 | 9.33 |
| O4 | 0.000000; unfloored $(1,056.3) | $0.00; unfloored $(1,056.3) |
| Weighted | **$20.613329** | **$20.61** |

The period-10 discount factor independently rechecks to **0.401309799**. Every owner-cash bridge, debt roll-forward and invested-capital identity balanced with zero decimal-arithmetic failures. The probabilities total **1.000000000000**.

Holding period-5 ratios through periods 6–10 also reproduces the earlier sensitivity:

| Outcome | Base | Period-5 ratios held | Effect |
|---|---:|---:|---:|
| O1 | $32.38 | $34.59 | +$2.21 |
| O2 | 20.43 | 21.19 | +0.76 |
| O3 | 9.33 | 7.85 | −1.48 |
| Weighted | **20.61** | **21.24** | **+0.63** |

The corrected balance-sheet RONIC diagnostic is:

| Outcome | Reported cross-check | Correct denominator | Terminal `g/reinvestment` |
|---|---:|---:|---:|
| O1 | 11.76% | **12.07%** | 12.00% |
| O2 | 9.47% | **10.21%** | 9.56% |
| O3 | Not meaningful | Not meaningful | Not meaningful |

O2’s 10.21% transition-year result shows that period-10 investment has not fully converged to the terminal 9.56% return. The terminal cash flow itself uses 9.56%, so no value correction is made without a sourced alternative smoothing path.

## Corrected valuation

| Outcome | PV explicit period | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 Brand Renewal | $4,670.0 | $5,136.6 | $177.0 | $9,983.5 | **$32.41** |
| O2 Portfolio Reset | 3,171.3 | 2,897.9 | 177.0 | 6,246.2 | **20.28** |
| O3 Elasticity Trap | 1,305.8 | 1,275.3 | 177.0 | 2,758.1 | **8.95** |
| O4 Funding Break | (828.2) | — | 177.0 | (651.2) unfloored / 0 floored | **0.00** |

Corrected terminal owner-cash bridges:

| Outcome | Common NI | D&A | Capex | WC | Other | Net borrowing | Owner cash | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $1,048.3 | $479.1 | $(690.0) | $(2.3) | $(12.0) | $144.6 | **$967.6** | $12,799.5 |
| O2 | 653.2 | 423.7 | (510.6) | (1.0) | (10.1) | 62.9 | **618.1** | 7,221.1 |
| O3 | 303.8 | 384.1 | (375.4) | — | (8.7) | — | **303.8** | 3,177.9 |

The corrected terminal owner-cash margins are approximately 8.08%, 6.13% and 3.48% for O1–O3 respectively. These are derived results, not new assumptions.

For O4, replacing unidentified other reinvestment with approximately 0.03% of revenue changes unfloored value by $392.1 million, from negative $1.043 billion after the operating-cash correction to negative $651.2 million. Common recovery remains zero and the equity floor continues to bind.

## Outcome and moat review

The four outcomes remain causally distinct:

- O1 requires broad brand, pricing and execution recovery.
- O2 allows Meals strength but a permanently smaller Snacks business.
- O3 is operating impairment with continued financing access.
- O4 begins only when refinancing or liquidity access fails.

Thus O3 and O4 do not overlap: refinancing access is their explicit dividing condition. Regulatory, cyber, customer and macro shocks remain conditions within the outcomes, not separate overlapping tails. No primary evidence supports adding a sale, breakup or transformative-acquisition outcome.

The probability rationales remain evidence-based and internally consistent; no probability is changed.

The competitive classifications also survive:

- Rao’s and Campbell/Swanson have current brand barriers, with substitution, retailer power and share loss explicitly identified as erosion channels.
- Goldfish/Pepperidge remains correctly outcome-dependent.
- The installed DSD route network is a present distribution barrier, subject to route economics, legal classification and service erosion.
- La Regina is correctly time-boxed to its contractual ownership and supply arrangements and is not used to justify post-period-10 excess returns.
- No ordinary patent, regulatory approval, savings target, product merit or market opportunity was incorrectly promoted to a moat.

What remains unresolved is whether these segment barriers can support a consolidated 12% return on new capital. Campbell states that segment assets are not maintained, preventing a segment-capital test. [P1, Note 8.] Setting O1 terminal RONIC equal to `r` produces **$32.06**, $0.35 below the corrected O1 value and $0.10 below the corrected weighted value. This sensitivity is not applied because the evidence does not establish that 12% is wrong.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Operating invested capital deducted all $394 cash although only $177 was separately valued as excess. Correct IC is $11,116 and `L` is 64.204750%; historical reported ROIC becomes 5.97%. [P1, balance sheet and Note 5.] | Confirmed | Yes | O1 **−$0.06**; O2 **−$0.02**; O3 **+$0.01**; O4 $0.00; weighted **−$0.02**, exact calculation. |
| **R2** | Calculation error | The model deducted La Regina NCI earnings indefinitely but omitted the probable $357 redemption. Campbell deems redemption probable and the put first becomes exercisable in May 2030. Deduct $357 in period 4 and end NCI deductions thereafter. [P1, Notes 5 and 10.] | Confirmed | Yes | O1 **−$0.09**; O2 **−$0.30**; O3 **−$0.55**; O4 $0.00; weighted **−$0.29**, calculated at the current $357 redemption estimate. |
| **R3** | Calculation error | The model contains gross debt interest and no cash interest income. That correctly removes income from excess cash but also omits income on operating/restricted cash retained in invested capital. FY2026 interest income and average cash imply a 3.0418% observed yield. [P1, earnings statement and balance sheet.] | Confirmed | Yes | O1 **+$0.18**; O2 **+$0.17**; O3 **+$0.16**; O4 $0.00 after floor, +$0.04 unfloored; weighted **+$0.16**, estimate. |
| **R4** | Assumption | O4 deducted 1%–3% of revenue as unidentified “other reinvestment” despite already charging restructuring through EBIT. The filing identifies only $3 million FY2026 net route investment. Replace with 0.03% of revenue. [P1, cash-flow statement and restructuring note.] | Confirmed | Yes | O4 **+$0.00** after floor, **+$1.27 unfloored**; all other outcomes and weighted value $0.00, estimate. |
| **R5** | Calculation error | Terminal balance-sheet RONIC divided terminal ΔNOPAT by terminal investment rather than period-10 investment. Correct figures are 12.07% for O1 and 10.21% for O2. | Confirmed | Yes | O1–O4 and weighted value **$0.00**; diagnostic correction only. |
| **R6** | Assumption | Period-1 quarterly components reconcile to selected annual values rather than being independently forecast from quarterly drivers. | Confirmed | No | Cannot compute without inventing quarterly inputs; no FY2027 interim filing existed at the valuation date. |
| **R7** | Assumption | Segment assets are undisclosed, so the named moats cannot be shown to carry a consolidated 12% terminal RONIC. The current moat classifications remain valid, but their exact capital-carrying capacity is unverified. [P1, Note 8.] | Unresolved | No | If O1 terminal RONIC is capped at `r`: O1 **−$0.35**; O2–O4 $0.00; weighted **−$0.10**, estimate. |
| **R8** | Outside discrepancy | The October $300 million hybrid was issued after the latest balance sheet. Its proceeds were designated for debt repayment, commercial paper or general purposes, but valuation-date allocation was not disclosed. [P10, pp. S-1 and S-11.] | Unresolved | No | Cannot compute because the split among cash retained, commercial-paper repayment and note repurchase is not disclosed. |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Brand Renewal | $32.38 | **$32.41** |
| O2 Portfolio Reset | 20.43 | **20.28** |
| O3 Elasticity Trap | 9.33 | **8.95** |
| O4 Funding Break | 0.00 | **0.00** |
| **Probability-weighted** | **$20.61** | **$20.46** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 — Corrected operating invested capital and financing share. | O1 / O2 / O3 / O4 | 28% / 46% / 23% / 3% → unchanged | O1 $32.38→$32.32; O2 $20.43→$20.41; O3 $9.33→$9.35; O4 $0.00→$0.00; weighted $20.61→$20.59. |
| R2 — Added probable La Regina redemption and ended subsequent NCI deductions. | O1 / O2 / O3 | Unchanged | O1 $32.32→$32.24; O2 $20.41→$20.11; O3 $9.35→$8.80; weighted $20.59→$20.30. |
| R3 — Added income attributable to common from operating cash. | O1 / O2 / O3 / O4 | Unchanged | O1 $32.24→$32.41; O2 $20.11→$20.28; O3 $8.80→$8.95; O4 $0.00→$0.00; weighted $20.30→$20.46. |
| R4 — Replaced unidentified O4 reinvestment with the reported route-investment rate. | O4 | 3%→3% | $0.00→$0.00; unfloored value $(1,043.3)m→$(651.2)m; weighted unchanged at $20.46. |
| R5 — Corrected terminal balance-sheet RONIC cross-check. | O1 / O2 / O3 | Unchanged | Per-share values unchanged; O1 cross-check 11.76%→12.07%, O2 9.47%→10.21%. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand Renewal | 28% | **$32.41** |
| O2 | Portfolio Reset | 46% | **$20.28** |
| O3 | Elasticity Trap | 23% | **$8.95** |
| O4 | Funding Break | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$20.46** |