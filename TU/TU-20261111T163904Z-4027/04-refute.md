# TELUS Corporation — Refute stage

The corrected scenario value is **C$15.08 per diluted share, not C$15.16**. I reproduced the original five valuations independently before changing anything. Two formula errors are applied:

1. The September 30–November 11 bridge used 42 operating days although the future period begins November 11, leaving 41 post-balance-sheet days, and the period-end labels should be November 11 rather than November 10.
2. Terminal reinvestment was insufficient to grow the modeled operating capital base at the stated perpetual growth rate. Correcting the terminal owner-cash flow lowers O1, O2 and O3.

No outcome or probability changes. The partition remains mutually exclusive and exhaustive, and the moat classifications withstand the challenge.

All amounts are Canadian dollars; schedules are C$ millions except per-share values. Security: TELUS Corporation common shares, NYSE `TU`, the same common class traded as `T` on the TSX. Valuation date: **November 11, 2026**.

## Findings

### 1. Terminal growth lacked the capital required by the operating balance sheet — applied

The model grew P10 owner cash at `g` in perpetuity without explicitly constructing P11. However, its own balance sheet rolls invested capital dollar-for-dollar with net investment. With operating ratios and capital intensity stabilized, terminal net investment must equal:

`P11 required net investment = g × P10 invested capital`.

The modeled P11 investment obtained by merely growing P10 capital-flow ratios was lower in O1–O3. That would make revenue and NOPAT grow faster than invested capital indefinitely, implying perpetually rising capital turnover despite Research finding no protected process-power or proprietary-data moat.

I corrected P11 explicitly: operating lines grow at `g`, interest is charged on P10 closing debt, required reinvestment equals `g × P10 invested capital`, and net borrowing equals `L × required reinvestment`.

| ID | Ratio-derived P11 investment | Required P11 investment | Missing investment | Corrected terminal owner cash |
|---|---:|---:|---:|---:|
| O1 | 1,233.026 | 1,351.731 | **118.705** | 3,356.366 |
| O2 | 1,005.499 | 1,062.639 | **57.140** | 2,666.345 |
| O3 | 733.859 | 856.797 | **122.939** | 2,054.452 |
| O4 | — | — | — | 372.999 |

This correction reconciles both terminal-return methods:

| ID | Corrected reinvestment rate | `g / rate` | P10 NOPAT / invested capital | Versus `r=9.39%` |
|---|---:|---:|---:|---|
| O1 | 28.019% | 10.707% | 10.707% | Above by 1.317 points |
| O2 | 26.746% | 9.347% | 9.347% | Approximately equal |
| O3 | 24.980% | 8.006% | 8.006% | Below |
| O4 | 0% | Not meaningful | 4.490% | Below |

Only O1 retains an above-hurdle terminal return. Its support remains the Research-classified licensed spectrum and efficient-scale installed network, not Digital, AI, brand or Health product breadth.

### 2. Balance-sheet bridge and period dates were off by one day — applied

The model described October 1–November 10 cash flows as past but used 42 days. Those dates contain **41 days**. The corrected bridge is:

| Line | Modeled 42 days | Corrected 41 days |
|---|---:|---:|
| Opening invested capital | 45,045.871 | 45,048.422 |
| Opening gross debt | 31,285.596 | 31,287.368 |

Period `t` must end `t` years after November 11, 2026, so corrected end dates are November 11, 2027 through November 11, 2036. Discounting remains annual, so the label change has no separate value effect; the bridge correction changes values by less than C$0.001 per share.

### 3. Period 1 was not built from quarterly components — confirmed, not applied

The original model applied one full year of outcome growth to Q3 annualized segment revenue. It did not separately model the remainder of Q4 2026, guided 2027 quarters and the first part of Q4 2027 as required.

TELUS has provided calendar-2026 guidance but no primary-source quarterly 2027 guidance or signed revenue schedule covering the entire P1. Consequently, the shortcut is confirmed, but there is insufficient evidence to replace it without introducing a new unsupported forecast. The P1 figures themselves remain close to the latest run rate except where the outcome mechanism deliberately assumes erosion or financing stress.

### 4. “Capitalized software” may be counted twice — partly confirmed, not applied

The assumption register says other reinvestment includes capitalized software. TELUS states that reported capex supports systems, product and digital development and discusses software-license investment within segment capex. Therefore software cannot also enter “other reinvestment” unless it is demonstrably excluded from reported capex.

The forecast does not disaggregate its other-reinvestment line among spectrum, contract assets, acquisitions, portfolio investment and software. The potential double count is real, but no amount can be removed reliably. Applying an arbitrary adjustment would violate the evidence rule. [TELUS, Q3 2026 MD&A, §7.3, pp.34–35](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm)

### 5. The moat classifications hold

I did not reproduce a moat error:

- ISED-granted spectrum licences are current legal rights with a high expectation of renewal, generally subject to compliance, reallocation and overriding policy need. That supports a structural legal barrier while preserving the stated regulatory and technological end conditions. [ISED, *Renewal Process for Cellular and PCS Spectrum Licences*, §§3.1 and 3.3.1](https://ised-isde.canada.ca/site/spectrum-management-telecommunications/en/spectrum-allocation/personal-communications-services/renewal-process-cellular-and-personal-communications-services-pcs-spectrum-licences)
- The installed fibre/mobile network remains an existing sunk-cost and density barrier. CRTC-mandated wholesale access attacks the economic rent but does not erase TELUS’s installed infrastructure. The CRTC finalized TELUS wholesale FTTP rates and retained the five-year exemption for qualifying new facilities; that erosion channel was already assigned to O4. [CRTC, *Telecom Order 2026-77*, ¶¶35–38 and Appendix 1](https://web.crtc.gc.ca/eng/archive/2026/2026-77.htm)
- Device/bundle switching costs remain time-boxed.
- Health workflow switching costs remain outcome-dependent.
- Brand, AI, Digital capability, recurring revenue and market size were not used as terminal moats.

After the terminal correction, O2–O4 earn no terminal return above `r`; only O1 depends on structural core-network advantages.

### 6. The ordered partition still works

The assignment order—O5 financing break, O4 durable erosion, O2 qualifying separation, O1 complete renewal and O3 residual—remains exclusive and exhaustive. Cross-cutting shocks are assigned by their consequence.

The code used strictly positive Health and Digital growth for O1, while the partition says non-negative. O1’s modeled P3–P4 growth is positive, so changing the operator from `>` to `≥` does not alter assignment, probability or value.

No omitted mechanism supported by primary evidence was found:

- Default or rescue dilution remains O5.
- Durable competitive/regulatory impairment remains O4.
- A material Health/Digital separation remains O2.
- Complete operational renewal remains O1.
- Every delayed, partial or otherwise unmatched future remains O3.

The probabilities still total exactly `1.000000000`.

### 7. The NCI forecast remains unresolved

The model deducts 0.1% of revenue for non-controlling interests. Actual NCI income was C$7 million in Q3 and C$25 million in 9M2026, or approximately 0.139% and 0.167% of consolidated revenue. Most current NCI relates to the 49.9% outside interest in Terrion, whose economics do not necessarily scale with consolidated revenue. [TELUS, Q3 2026 financial statements, income statement p.3 and Note 28(b), pp.53–54](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm)

The 0.1% assumption is weakly supported, but replacing it with a consolidated revenue ratio would be equally arbitrary after an O2 disposal. A defensible correction requires Terrion-specific revenue, capital and distribution forecasts, which TELUS does not provide.

## Source verification

Sources were retrieved November 11, 2026, approximately 12:00–12:25 p.m. CST.

- Latest financial evidence: TELUS’s [September 30, 2026 interim financial statements](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm), statements pp.1–9 and Notes 9, 18, 19, 20, 26, 28 and 31; and [Q3 2026 MD&A](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm), §§5, 7 and 11.1.
- Guidance: TELUS, [*Q3 2026 Results*](https://www.sec.gov/Archives/edgar/data/868675/000110465926123586/tm2624784d2_ex99-1.htm), “2026 Financial Outlook” and “Transformation Strategy.”
- Annual history: TELUS audited filings for [2025](https://www.sec.gov/Archives/edgar/data/868675/000110465926013854/tu-20251231xex99d4.htm), [2024](https://www.sec.gov/Archives/edgar/data/868675/000110465925012533/tu-20241231xex99d4.htm), [2023](https://www.sec.gov/Archives/edgar/data/868675/000110465924012582/tu-20231231xex99d4.htm), [2022](https://www.sec.gov/Archives/edgar/data/868675/000110465923014893/tu-20221231xex99d4.htm) and [2021](https://www.sec.gov/Archives/edgar/data/868675/000110465922041831/tm2210317d2_ex99-1.htm), consolidated statements and adjusted-income reconciliations.
- Rate: U.S. Treasury, [*Daily Treasury Par Yield Curve Rates*](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row, 10-year column; Damodaran Online, [ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1 line.
- Subsequent-event check: the latest official SEC result located was the [November 6 Form 6-K](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/0001104659-26-123585-index.htm), and TELUS’s [official newsroom](https://www.telus.com/en/about/newsroom) also showed November 6 as its latest company release. As of retrieval, neither source showed a filing or release after the November 11 valuation date.

No market quote, price target, consensus forecast or reverse DCF entered the conclusions.

## Recomputed baseline

Each TTM result is `FY2025 + 9M2026 − 9M2025`.

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 20,346 fact | 14,929 fact | 15,116 fact | **20,159 derived** |
| Common net income | 1,113 fact | (2,371) fact | 821 fact | **(2,079) derived** |
| D&A | 4,059 fact | 3,010 fact | 3,007 fact | **4,062 derived** |
| Capex | 2,566 fact | 2,030 fact | 1,917 fact | **2,679 derived** |
| Working-capital investment | 105 derived | (507) derived | (68) derived | **(334) derived** |
| SBC | 176 fact | 138 fact | 144 fact | **170 derived** |
| Net borrowing | 1,155 derived | (1,380) derived | (423) derived | **198 derived** |
| Other identified reinvestment | 525 derived | 531 derived | 469 derived | **587 derived** |

Owner cash rechecks to:

`−2,079 + 4,062 − 2,679 − (−334) − 587 + 198 = −751`.

The result exactly matches Research. Sources are the 2025 annual cash-flow statement and adjusted-income tables and the Q3 2026 statements and Notes 18/31 cited above.

### TTM one-offs

| Item inside TTM | Amount |
|---|---:|
| Restructuring and other costs | 800 |
| Related tax | (175) |
| Real-estate rationalization impairments | 26 |
| Related tax | (6) |
| Debt-prepayment premiums | 51 |
| Related tax | (14) |
| Intangible and goodwill impairment | 2,935 |
| Related tax | (234) |
| Gain on debt purchases | (81) |
| Related tax | 11 |
| Income-tax adjustments | (62) |
| Total management adjustments | **3,251** |

Reported common NI plus those adjustments is C$1,172 million, but I agree with Research that it is not normalized owner earnings: restructuring has recurred in every reviewed year and acquisition impairments represent real capital-allocation losses.

### Five-year ratio check

| Fiscal year | Operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 18.26% | 19.10% | 20.77% | 0.49% | 1.45% |
| 2022 | 16.15% | 18.87% | 18.98% | 1.06% | 1.10% |
| 2023 | 11.81% | 20.34% | 14.11% | 1.63% | 0.85% |
| 2024 | 13.92% | 20.04% | 13.08% | (0.10)% | 0.99% |
| 2025 | 11.61% | 19.95% | 12.61% | 0.52% | 0.87% |

These derived ratios also reproduce Research. They continue to support lower forward capex than the 2021–22 build cycle but do not independently establish the modeled D&A fade or terminal margins.

## Rate, capital and ownership checks

The common hurdle remains correct:

`r = 0.0498 + 0.0441 = 0.0939`.

- Treasury 10-year nominal par yield: **4.98%**, November 10, 2026 fact.
- Damodaran adjusted-payout TTM implied ERP: **4.41%**, November 1, 2026 fact.
- `r`: **9.39% derived**, with no intermediate rounding.

Other reproduced constants:

- Gross debt: C$31,360 million fact.
- Operating invested capital: `31,360 + 13,443 + 808 − 458 = C$45,153 million` derived.
- `L = 31,360 / 45,153 = 69.452750%` derived.
- Diluted shares: `1,592 + 3 + 23 = 1,618 million` derived from October 31 outstanding shares, options and equity-settled units. [TELUS Q3 MD&A, §7.10, p.39](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm)
- Excess assets: C$458 million remains a judgment—C$1,308 million cash less the C$850 million operating floor. I found no primary evidence supporting a different floor.

## Period 1 and schedule tests

TELUS’s Q3 annualized run rates are C$20,080 million revenue, 35.06% adjusted EBITDA margin, C$2,804 million capex and C$3,988 million D&A. Calendar-2026 capex guidance is C$2.6 billion; service-revenue and EBITDA guidance are not directly comparable with a November-to-November total-revenue period. [TELUS Q3 results, “2026 Financial Outlook”](https://www.sec.gov/Archives/edgar/data/868675/000110465926123586/tm2624784d2_ex99-1.htm)

| ID | P1 revenue | P1 EBITDA margin | P1 capex | P1 D&A | Test result |
|---|---:|---:|---:|---:|---|
| O1 | 20,313 | 35.16% | 2,681 | 4,022 | Close to run rate and guidance |
| O2 | 20,173 | 34.90% | 2,622 | 3,994 | Close to run rate and guidance |
| O3 | 20,030 | 35.02% | 2,564 | 3,966 | Close to run rate and guidance |
| O4 | 19,590 | 32.68% | 2,253 | 3,820 | Capex below guidance/run rate, consistent with the erosion mechanism |
| O5 | 19,301 | 30.62% | 2,027 | 3,764 | Capex and margin materially below run rate, consistent with financing stress |

Every corrected operating balance sheet adds exactly within C$0.0000001 million; debt rolls by net borrowing; scenario totals add; and the partition tests pass.

### Fade test

Holding P7 ratios through P10 produces:

| ID | Modeled value | P7-ratios-held value | Difference |
|---|---:|---:|---:|
| O1 | 22.78 | 22.89 | +0.11 |
| O2 | 18.06 | 18.23 | +0.17 |
| O3 | 14.04 | 13.76 | −0.29 |
| O4 | 3.29 | 3.15 | −0.14 |

The fades are material but do not uniformly increase value. No separate correction is supported.

The complete reproducible recalculation is in [04-refute-recalculation.ps1](/C:/Users/Dylan/projects/company-reports/TU/TU-20261111T163904Z-4027/workings/04-refute-recalculation.ps1).

## Corrections

The independent rebuild first reproduced the original unrounded values exactly:

- O1: 22.781812
- O2: 18.056752
- O3: 14.043324
- O4: 3.288178
- O5: 0.000000
- Weighted: 15.162332

The combined bridge and terminal corrections produce:

- O1: **22.650522**
- O2: **17.994710**
- O3: **13.926156**
- O4: **3.287644**
- O5: **0.000000**
- Weighted: **15.079938**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model used 42 post-balance-sheet operating days while stating that October 1–November 10 cash was past; that interval contains 41 days. Period ends were also labeled one day before the required anniversary. Correct the stub to 41 days and label period ends November 11. | Confirmed | Yes | Exact: O1 −C$0.000527; O2 −0.000502; O3 −0.000503; O4 −0.000534; O5 C$0; weighted −0.000498. All round to C$0.00 at cents. |
| R2 | Calculation error | Terminal owner cash was grown directly at `g` although ratio-derived investment grew operating capital more slowly than `g`. Under the model’s own balance-sheet roll, this causes unbounded capital-turnover expansion. Construct P11 explicitly and set net investment to `g × P10 invested capital`, with `L` financing and interest on opening debt. | Confirmed | Yes | Exact at the modeled stub: O1 −C$0.130678; O2 −0.061475; O3 −0.116616; O4 C$0; O5 C$0; weighted −C$0.081843. |
| R3 | Assumption | P1 was grown from a Q3 annualized base rather than built from the remainder of Q4 2026, guided quarters and early Q4 2027. TELUS has no primary-source 2027 quarterly guidance sufficient to replace the shortcut. | Confirmed | No | Cannot compute for O1–O5 or weighted value without inventing quarterly 2027 inputs; the published P1 run-rate comparisons are retained. |
| R4 | Assumption | Challenge that spectrum and network scale were misclassified as structural moats. ISED licences are granted and renewable subject to stated end conditions; the installed network is current sunk infrastructure. CRTC wholesale access is an erosion channel already assigned to O4. | Rejected | No | C$0 for every outcome and weighted value. |
| R5 | Outside discrepancy | The model’s other-reinvestment description includes capitalized software, while TELUS says systems, product/digital development and software-license investment enter capex. This may double-count reinvestment, but the forecast line is not disaggregated. | Partly confirmed | No | Cannot compute for any outcome or weighted value because no sourced software amount can be separated from forecast other reinvestment. |
| R6 | Calculation error | The O1 code tested positive Health/Digital organic growth, while the partition requires non-negative growth. The modeled P3–P4 values are positive under either operator. | Confirmed | No | C$0 for every outcome and weighted value. |
| R7 | Assumption | The 0.1%-of-revenue NCI claim is below recent reported ratios, but Terrion-specific earnings and reinvestment are unavailable and do not necessarily scale with consolidated revenue. | Unresolved | No | Cannot compute reliably for O1–O5 or weighted value without a Terrion forecast; substituting a consolidated historical ratio would not resolve the attribution problem. |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Integrated renewal | C$22.78 | **C$22.65** |
| O2 Focused core | C$18.06 | **C$17.99** |
| O3 Managed stagnation | C$14.04 | **C$13.93** |
| O4 Competitive erosion | C$3.29 | **C$3.29** |
| O5 Financing break | C$0.00 | **C$0.00** |
| Probability-weighted | C$15.16 | **C$15.08** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated renewal | 24% | **C$22.65** |
| O2 | Focused core | 29% | **C$17.99** |
| O3 | Managed stagnation | 28% | **C$13.93** |
| O4 | Competitive erosion | 16% | **C$3.29** |
| O5 | Financing break | 3% | **C$0.00** |
|  | **Scenario value** | **100%** | **C$15.08** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 24% → 24% | C$22.781812 → C$22.781285 |
| R1 | O2 | 29% → 29% | C$18.056752 → C$18.056250 |
| R1 | O3 | 28% → 28% | C$14.043324 → C$14.042821 |
| R1 | O4 | 16% → 16% | C$3.288178 → C$3.287644 |
| R2 | O1 | 24% → 24% | C$22.781285 → C$22.650522 |
| R2 | O2 | 29% → 29% | C$18.056250 → C$17.994710 |
| R2 | O3 | 28% → 28% | C$14.042821 → C$13.926156 |