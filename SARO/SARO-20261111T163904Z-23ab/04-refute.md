# StandardAero, Inc. — Refute

Valuation date: **November 11, 2026**. Security: **StandardAero, Inc. common stock, NYSE: SARO**. All amounts are USD millions except shares, per-share values, ratios and flags.

## Findings

### R1 — O1’s borrowing test contradicted the required financing policy

The weigh stage required cumulative P2–P5 net borrowing of no more than zero for O1. The model then correctly applied the policy formula:

\[
\text{net borrowing}=L\times(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

Independent recomputation gives:

- O1 P2–P5 total net borrowing: **$35.642533**
- Required policy borrowing on the same investment: **$35.642533**
- Borrowing beyond policy financing: **$0.000000**

Thus the schedule did not contradict O1’s operating mechanism; the weigh-stage test was wrong. The model’s earlier mechanical reassignment of its representative O1 schedule to O2 arose solely from testing total borrowing rather than borrowing beyond the policy share.

Correction: replace the O1 gate with:

> Cumulative P2–P5 borrowing beyond policy financing—actual net borrowing less `L × net investment`—must be no greater than zero.

The test is resolved using the first filed information covering P5. O1 now passes its own partition conditions. No probability or valuation changes.

### R2 — The LEAP authorization itself is a moat; the first-mover label is not

Research correctly rejected “first independent LEAP provider” as a durable advantage, but it omitted the underlying issued authorization from the moat table. CFM states that StandardAero signed a CBSA covering LEAP-1A and LEAP-1B, permitting full-scope MRO and providing enhanced CFM training, support and access to proprietary overhaul and repair technology. That is a current in-licence and therefore a **Cornered resource**, not merely a head start. [CFM, “CFM and StandardAero expand LEAP open MRO network,” paragraphs 7–10](https://www.cfmaeroengines.com/press-articles/cfm-and-standardaero-expand-leap-open-mro-network).

It is not structural or exclusive. CFM calls the network open, added Iberia for operations beginning in 2027, and says Premier providers and third-party shops compete. [CFM, “IAG and CFM signed an agreement for a new LEAP Premier MRO license,” paragraphs 7–17](https://www.cfmaeroengines.com/press-articles/iag-and-cfm-reach-an-agreement-for-a-new-leap-premier).

Corrected classification:

| Item | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|
| Issued LEAP-1A/-1B CBSA | Cornered resource | Access to full-scope LEAP MRO work and proprietary CFM technology; any cash benefit remains outcome-dependent | OEM-granted agreement, training and proprietary-technology access unavailable without CFM authorization | Expiry, revocation, economic narrowing, technology displacement or rival authorizations eroding returns | Outcome-dependent |

The model already assumed the authorization and forced terminal RONIC below `r`; therefore the classification correction has no valuation effect.

### R3 — O4’s recovery was not a true upper bound and was measured at the wrong date

The model applied judgmental haircuts to the September 30, 2026 balance sheet even though creditor control was forecast for P3. It therefore did not project the balance sheet at the restructuring date.

Its calculation is arithmetically correct:

- Gross haircut recovery: **$1,859.673**
- Debt, lease and assumed restructuring claims: **$2,817.932**
- Unfloored common recovery: **$(958.259)**
- Unfloored recovery per share: **$(2.917084)**

But “optimistic upper bound” was too strong. The calculation omits possible value from goodwill, right-of-use assets and other assets, while also omitting accounts payable, accrued compensation, contract liabilities, taxes and other operating claims. The haircuts themselves are judgments. The filed balance sheet shows both the omitted assets and liabilities. [SEC, StandardAero Q3 2026 Form 10-Q, balance sheet, pp. 5–6](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

Correction: treat it as a **latest-balance-sheet liquidation diagnostic**, not a formal upper bound or a forecast P3 recovery. A defensible P3 recovery cannot be computed without a projected claim and asset schedule. The reported O4 value remains a labeled **$0 judgment**, supported by the large diagnostic deficit but not established as a sourced recovery amount.

### R4 — The $100 million minimum operating-cash balance remains unverified

The company reports $191.329 million of cash and $657.1 million of liquidity but does not disclose a minimum operating-cash requirement. Historical year-end cash ranged from $57.982 million in 2023 to $289.717 million in 2025. [SEC 2025 Form 10-K, cash-flow statement, pp. 78–79](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm); [SEC Q3 2026 Form 10-Q, Liquidity and Capital Resources, pp. 39–40](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

The $100 million minimum is plausible but remains a judgment:

- Minimum cash of zero would add **$0.304415** to O1–O3 and **$0.295283** to weighted value.
- Treating all $191.329 million as operating cash would remove the $91.329 million excess asset, subtracting **$0.278019** from O1–O3 and **$0.269679** from weighted value.

This finding is unresolved and not applied.

### R5 — The terminal reinvestment total is conservative, but its asset-category split is unsupported

The solvent terminal schedules use D&A that includes substantial intangible amortization while separately forecasting “other reinvestment” for licences, tooling and repair development. Reported amortization alone was $102.8 million for 9M 2026, with $148.092 million estimated for 2027. [SEC Q3 2026 Form 10-Q, Note 6, pp. 13–14](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

The model’s aggregate reinvestment is internally constrained so that terminal RONIC does not exceed `r`; therefore double counting cannot be established merely from the labels. However, the filing does not provide maintenance capex, licence-renewal cost or platform-level invested capital needed to support the allocation between capex and other reinvestment. The component split remains unresolved; no signed effect can be calculated without inventing the missing asset economics.

### R6 — O3 refinancing availability is a condition, not supported lender evidence

Current facilities provide $465.8 million of revolver availability; the revolver matures in October 2029 and the term facilities in October 2031. The revolver also has a utilization-dependent springing leverage covenant. [SEC Q3 2026 Form 10-Q, Note 8 and “Credit Agreement Covenant Compliance,” pp. 15–16 and 40](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

Those current facilities do not establish that lenders would refinance the O3 path at the modeled 7%–8% rates when leverage is approximately 3.8–4.4 times. The model disclosed refinancing as a judgment, and the partition already sends a failed refinancing to O4. The assumption therefore remains unresolved rather than disproved. Its effect cannot be computed without future lender terms or a recovery schedule.

## Corrections

### Corrected partition rule

Periods remain consecutive twelve-month periods ending November 10 of 2027 through 2036.

1. Test O4 first at every P1–P10 end and immediately upon bankruptcy, uncured payment default, coercive restructuring, liquidation or transfer of economic control to creditors.

2. If O4 has not occurred, test O3 using the original specified OEM/licence/customer event and rolling cash-margin/leverage conditions.

3. If neither O4 nor O3 applies, assign O1 only when all original platform, accretion, owner-cash-margin and leverage tests pass, with the financing test corrected to:

   \[
   \sum_{P2}^{P5}\left(\text{actual net borrowing}-
   L\times\text{net investment}\right)\leq0
   \]

4. Assign every remaining solvent future to O2.

The ordered tests eliminate pairwise overlap: O4 overrides all operating outcomes; O3 overrides O1; O1 is tested only after both are excluded; O2 is residual. The residual covers every future. Macroeconomic, regulatory, cyber, geopolitical and other cross-cutting shocks remain assigned according to their resulting business mechanism.

The modeled paths now map to themselves:

| Schedule | O4 test | O3 test | O1 test | Assignment |
|---|---:|---:|---:|---|
| O1 | 0 | 0 | 1 | O1 |
| O2 | 0 | 0 | 0 | O2 residual |
| O3 | 0 | 1 from P4 | Not reached | O3 |
| O4 | 1 from P3 | Not reached | Not reached | O4 |

No outcome was omitted by the evidence, and probabilities remain **0.33 + 0.47 + 0.17 + 0.03 = 1.0000000000**. StandardAero’s public filing and release indexes showed no later filing or release through the retrieval time that required a probability revision. [StandardAero SEC-filings index](https://ir.standardaero.com/sec-filings); [StandardAero press-release index](https://ir.standardaero.com/news-events/press-releases).

## Independent recomputation

### Rate, shares and capital

The latest available Treasury observation before the valuation date was the November 10, 2026 nominal ten-year par yield of **4.98%**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1, 2026 trailing-twelve-month adjusted-payout implied ERP was **4.41%**. [Damodaran, Equity Risk Premium update dated November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

\[
r=0.0498+0.0441=\mathbf{0.0939}
\]

Diluted shares are:

\[
328.231433+(6.091000-5.823554)
=\mathbf{328.498879\ million}
\]

The first term is October 30 cover-page shares; the adjustment adds the Q3 dilutive effect not already represented by the RSAs included in outstanding shares. [SEC Q3 2026 Form 10-Q, cover page and Note 4, p. 12](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

\[
\begin{aligned}
\text{Excess assets}&=191.329-100.000=91.329\\
\text{Invested capital}&=2,470.833+2,801.163-91.329=5,180.667\\
L&=2,470.833/5,180.667=\mathbf{47.693337557\%}
\end{aligned}
\]

### Trailing baseline

Each TTM amount was independently recomputed as FY2025 + 9M2026 − 9M2025. The source figures are reported facts; totals are derived amounts. Operations and cash-flow inputs come from the [2025 Form 10-K, statements of operations and cash flows, pp. 76–79](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm) and [Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 6 and 9](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 6,062.513 | 4,783.999 | 4,462.493 | **6,384.019** |
| Net income attributable to common | 277.417 | 270.007 | 198.776 | **348.648** |
| D&A | 193.664 | 147.193 | 145.329 | **195.528** |
| Capex | 82.408 | 67.343 | 66.733 | **83.018** |
| Working-capital investment | 162.500 | 348.087 | 367.931 | **142.656** |
| Intangible investment | 30.403 | 180.595 | 30.000 | **180.998** |
| Acquisition reinvestment | (1.285) | 33.142 | (1.285) | **33.142** |
| Net borrowing | (25.507) | 251.047 | 90.924 | **134.616** |

Owner cash, with SBC retained in net income:

\[
348.648+195.528-83.018-142.656-180.998-33.142+134.616
=\mathbf{238.978}
\]

The prior baseline is correct.

### Period-1 tests

The latest FY2026 revenue guidance was $6,525–$6,645 million; Q3 revenue was $1,557.449 million, implying a $6,229.796 million annualized run rate. [StandardAero, Q3 2026 earnings release, “Full Year 2026 Guidance” and consolidated results](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm).

| Outcome | P1 revenue | GAAP margin | Capex | D&A | Result |
|---|---:|---:|---:|---:|---|
| O1 | 7,105.933 | 10.800% | 127.907 | 213.178 | Recomputed exactly |
| O2 | 6,920.197 | 10.300% | 110.723 | 207.606 | Recomputed exactly |
| O3 | 6,739.538 | 8.800% | 94.354 | 202.186 | Recomputed exactly |
| O4 | 6,025.172 | 7.000% | 60.252 | 180.755 | Recomputed exactly |

O1 and O2 remain more than 2% above the FY2026 guidance midpoint and more than 10% above the Q3 run rate. The original justification holds because P1 extends to November 10, 2027 rather than representing FY2026. O3 and O4 deviations follow their specified adverse mechanisms. No correction is warranted.

The independently rebuilt O4 operating diagnostics also match:

| Period | Revenue | Margin | Interest | Net income | Owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | 6,025.172 | 7.000% | 172.958 | 199.043 | 210.209 |
| P2 | 5,281.496 | 3.000% | 196.852 | (38.407) | 20.784 |
| P3 | 4,460.010 | (2.000%) | 240.668 | (329.868) | (243.322) |

These are operating diagnostics retained in the creditor process, not distributions to common.

### Discounting, terminal values and balance sheets

For O1–O3, each period used repeated decimal multiplication for the discount factor, the policy owner-cash bridge, and:

\[
TV_{10}=\frac{OCF_{11}}{r-g}
\]

| Outcome | PV P1–P10 cash | PV terminal | Excess assets | Equity value | Recomputed per share |
|---|---:|---:|---:|---:|---:|
| O1 | 4,245.433005 | 5,611.217513 | 91.329 | 9,947.979518 | **30.283146** |
| O2 | 3,149.716555 | 3,501.032855 | 91.329 | 6,742.078410 | **20.523901** |
| O3 | 1,293.535276 | 1,286.477427 | 91.329 | 2,671.341703 | **8.131966** |

Terminal economics also reproduce:

| Outcome | Terminal revenue | Terminal owner cash | Net investment | Reinvestment rate | Flow RONIC | Balance-sheet RONIC | `r` |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 12,613.894 | 879.699 | 401.440 | 32.212% | 9.313% | 9.042% | 9.390% |
| O2 | 10,048.385 | 591.823 | 229.642 | 26.849% | 9.311% | 9.084% | 9.390% |
| O3 | 7,305.497 | 233.251 | 89.055 | 21.386% | 9.352% | 9.168% | 9.390% |

No terminal outcome assumes marginal returns above `r`. Holding P5 ratios through the terminal period gives **$35.330140**, **$22.527619** and **$5.947371** for O1–O3, reproducing the fade sensitivity. O3 falls because the sensitivity also removes its post-P5 operational recovery.

For each solvent schedule, the balance-sheet identity:

\[
OE_t=OE_{t-1}+NI_t-OCF_t
\]

balances to a maximum absolute residual of approximately **1×10⁻²⁵ million**. No balance-sheet, discounting or terminal-value arithmetic error was found.

The probability-weighted value independently recomputes to:

\[
0.33(30.283146)+0.47(20.523901)+0.17(8.131966)+0.03(0)
=\mathbf{\$21.022106}
\]

## Source record

All sources were retrieved **November 11, 2026 at approximately 11:45 CST (UTC−6)**.

- **SEC, StandardAero Q3 2026 Form 10-Q.** Cover page; financial statements pp. 5–9; Notes 4, 6 and 8; MD&A pp. 36–40. [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).
- **SEC, StandardAero 2025 Form 10-K.** Statements of operations and cash flows, pp. 76–79. [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm).
- **StandardAero, “Third Quarter 2026 Results.”** Consolidated results, full-year guidance and non-GAAP definitions. [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm).
- **U.S. Treasury, Daily Treasury Par Yield Curve Rates.** November 10, 2026 row, ten-year column. [Table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **Aswath Damodaran, Equity Risk Premium update.** November 1, 2026 trailing-twelve-month adjusted-payout ERP. [Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **CFM International, “CFM and StandardAero expand LEAP open MRO network.”** Paragraphs 7–18. [Announcement](https://www.cfmaeroengines.com/press-articles/cfm-and-standardaero-expand-leap-open-mro-network).
- **CFM International, “IAG and CFM signed an agreement for a new LEAP Premier MRO license.”** Paragraphs 7–17. [Announcement](https://www.cfmaeroengines.com/press-articles/iag-and-cfm-reach-an-agreement-for-a-new-leap-premier).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | O1’s total-borrowing gate contradicted policy financing. Recomputed P2–P5 borrowing of $35.642533 exactly equals `L × net investment`; borrowing beyond policy is zero. Replace total borrowing with borrowing beyond policy financing. | Confirmed | Yes | O1 **$0.000 exact**; weighted **$0.000 exact** |
| R2 | Assumption | The issued LEAP CBSA is a current in-licence with proprietary-technology access and should be classified as an outcome-dependent Cornered resource. First-mover status remains not a moat because CFM is adding competing providers. | Confirmed | Yes | O1–O3 **$0.000 estimate** because the model already assumed authorization and terminal RONIC≤`r`; weighted **$0.000** |
| R3 | Assumption | O4 used the current balance sheet for a P3 event and called judgmental haircuts an upper bound despite omitted assets and claims. Relabel as a latest-balance-sheet diagnostic; retain $0 only as a judgment. | Confirmed | Yes | True O4 and weighted effects **cannot be computed** without a projected P3 liquidation balance sheet; reported values remain unchanged |
| R4 | Assumption | The $100 million operating-cash minimum is not disclosed. Historical cash and current liquidity do not establish a unique minimum. | Unresolved | No | O1–O3 bound **−$0.278019 to +$0.304415**; weighted bound **−$0.269679 to +$0.295283**; O4 $0 |
| R5 | Assumption | Terminal capex, D&A and other-reinvestment categories cannot be tied to PP&E replacement versus licence/intangible renewal from filed data. Aggregate reinvestment is conservative, but the split is unsupported. | Unresolved | No | Cannot compute without maintenance-capex and licence-renewal economics |
| R6 | Assumption | Existing 2029/2031 facilities do not establish lender willingness to refinance O3 at 7%–8% under its modeled leverage. Failure would instead trigger O4. | Unresolved | No | Cannot compute without future lender terms and a dated recovery schedule |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Platform flywheel | $30.283146 | **$30.283146** |
| O2 Mixed-fleet carry | $20.523901 | **$20.523901** |
| O3 OEM squeeze | $8.131966 | **$8.131966** |
| O4 Creditor control | $0.000000 | **$0.000000** |
| Probability-weighted | $21.022106 | **$21.022106** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.33 → 0.33 | $30.283 → $30.283 |
| R2 | O1 | 0.33 → 0.33 | $30.283 → $30.283 |
| R2 | O2 | 0.47 → 0.47 | $20.524 → $20.524 |
| R2 | O3 | 0.17 → 0.17 | $8.132 → $8.132 |
| R3 | O4 | 0.03 → 0.03 | $0.000 → $0.000 judgment retained |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 0.33 | **$30.283** |
| O2 | Mixed-fleet carry | 0.47 | **$20.524** |
| O3 | OEM squeeze | 0.17 | **$8.132** |
| O4 | Creditor control | 0.03 | **$0.000** |