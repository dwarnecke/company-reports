# JPMorgan Chase & Co. — Refute stage

Evidence and official sources were retrieved November 15, 2026, 02:35–02:50 CST. “Fact” means filed or otherwise reported by a primary source; “derived” means reproduced arithmetic; “judgment” means an explicit modeling assumption. Calculations are reproduced in [04-refute-audit.ps1](</C:/Users/Dylan/projects/company-reports/JPM/JPM-20261115T074402Z-1e6b/workings/04-refute-audit.ps1>).

## Findings

The original model reproduces exactly before corrections: $357.442947, $295.779080, $215.400026, $192.963595, $171.634754 and $203.200545 for O1–O6, with a $283.770423 weighted value. Its discounting, period-11 terminal-value timing, probability sum and accounting identities are arithmetically sound.

Seven findings remain:

1. **Common-income/share-count mismatch.** The model forecast income applicable to common equity but divided it by a share count that excludes dividend-participating RSUs. JPM allocates earnings to those securities under the two-class method and excludes them from incremental diluted shares. TTM common-equity income was $64,810m, but income applicable to common stockholders was $64,527m. I apply the resulting 99.56333899% stockholder share to forecast common income. [JPMorgan Chase, 3Q26 Form 10-Q, Note 18, p. 174](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [2025 Form 10-K, Note 23, p. 286](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Calculation error; corrected.**

2. **Period 1 was not built from dated components.** The original schedule applied a full annual outcome growth rate to the TTM base despite period 1 containing 46 days of guided 4Q26 and 319 days of the subsequent outcome run rate. The correction uses 4Q NII guidance, adjusted-expense guidance, normalized 3Q noninterest revenue, the latest provision/D&A/tax information, and then the outcome path for the remaining 319 days. [3Q26 Form 10-Q, Outlook, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Calculation error; corrected.**

3. **$168,999m of client-driven structured notes was misclassified as valuation debt.** At September 30, 2026, structured notes included $154,004m in long-term debt and $14,995m in short-term borrowings. JPM says they are issued in client-driven activity, contain embedded derivatives and are actively risk-managed; their economics belong inside operating revenue and funding under the policy’s customer-funds rule. [3Q26 Form 10-Q, Note 3, pp. 113–116 and Liquidity Risk Management, pp. 56–58](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [2025 Form 10-K, Notes 3 and 7, pp. 196–199 and 221–222](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). FHLB advances remain valuation debt because collateralization alone does not demonstrate one-for-one asset-linked funding. Corrected valuation debt is $362,500m and `L` is 49.32858690%, not 58.802788%. **Assumption error; corrected.**

   JPM does not separately disclose the TTM interest attributed to reclassified notes. I therefore scale the filed $20,129m debt-interest amount by the remaining valuation-debt share, producing an estimated $13,728.648m and a 6.91313053% normalized-revenue addback. The associated value effect is accordingly an estimate.

4. **Terminal return on new capital used the wrong numerator and denominator.** The model divided common income by equity-funded investment, producing reported returns of 12%–18%. The required measure is NOPAT divided by total investment. Correct terminal `g/reinvestment` returns are 8.65%–11.45%. **Calculation error; corrected; no cash-flow effect.**

5. **The pre-fade sensitivity changed only period 11.** It did not hold period-5 ratios during periods 6–10, so it did not test the ten-period fade. The corrected sensitivity holds period-5 operating and reinvestment ratios through period 10 and then converges to the stated terminal growth. **Calculation error; corrected; no base-value effect.**

6. **Capex equal to D&A remains unsupported.** JPM discloses neither aggregate purchases nor maintenance capex. Premises and equipment rose from $32,223m at year-end 2024 to $36,244m at year-end 2025 and $38,678m at September 2026; the filing also capitalizes internal-use software. Auto operating-lease assets and related depreciation further mix operating-asset investment into D&A. [2025 Form 10-K, Notes 16 and 18, pp. 277–279](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q26 Form 10-Q, balance sheet p. 94 and Note 16 p. 172](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). The equality could be high or low, while some capitalized growth already enters other reinvestment. **Unresolved and not applied because the missing purchases, disposals and maintenance/growth split prevent a defensible effect calculation.**

7. **CCB branch-plus-digital distribution is outcome-dependent, not unconditionally structural.** It remains a moat in O1, O2, O3, O5 and surviving O6, but O4 expressly assumes third-party agents and open rails erode that channel. The model had already excluded it from O4 terminal support, so reclassification has no value effect. **Assumption finding; classification corrected.**

The three value corrections move the probability-weighted value from **$283.77 to $291.04 per share**, a net **+$7.27**. No outcome or probability changes.

## Corrected constants and baseline

`r = 5.15% Treasury 10-year on 2026-11-13 + 4.41% implied ERP on 2026-11-01 = 9.56%`; valuation date `2026-11-15`; diluted shares `2,660.009509m`; excess assets `$0`; corrected `L = $362,500m / $734,868m = 49.32858690%`; schedules are USD millions except per-share figures.

The 5.15% Treasury yield remains the newest observation available on the valuation date. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP remains 4.41%. [Aswath Damodaran, *Equity Risk Premiums*, November 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). **Facts; `r` derived without intermediate rounding.**

The security remains **JPMorgan Chase & Co. common stock, ticker JPM, New York Stock Exchange**. [3Q26 Form 10-Q cover page](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). The share count remains the September 30 cover-page 2,655.609509m shares plus 4.4m of latest-quarter dilutive PSUs, non-dividend RSUs and SARs. The two-class earnings allocation, rather than adding participating awards to this denominator, corrects the numerator. **Facts plus valuation-date judgment.**

### TTM recheck

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 182,447 F | 157,355 F | 136,649 F | **203,153 D** |
| Consolidated net income | 57,048 F | 52,954 F | 44,023 F | **65,979 D** |
| Net income applicable to common equity | 55,949 F | 52,065 F | 43,204 F | **64,810 D** |
| Participating-security allocation | 268 F | 228 F | 213 F | **283 D** |
| Net income applicable to common stockholders | 55,681 F | 51,837 F | 42,991 F | **64,527 D** |
| D&A | 8,821 F | 7,584 F | 6,509 F | **9,896 D** |
| SBC expense | 3,614 F | 3,446 F | 2,922 F | **4,138 D** |
| Capex | Not disclosed | Not disclosed | Not disclosed | **Not established** |

Sources: [2025 Form 10-K, consolidated statements and Note 23](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm); [3Q26 Form 10-Q, consolidated statements, cash flows and Note 18](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

The other normalization calculations hold:

- Reported revenue $203,153m less $4,565m net revenue gains = **$198,588m normalized revenue**.
- Normalized expense = **$105,770m**.
- Normalized provision = **$10,220m**.
- Estimated valuation-debt interest after the structured-note reclassification = **$13,728.648m**, or 6.91313053% of normalized revenue.
- Owner-cash baseline remains incomplete because capex is not disclosed.

### Corrected financing position

| Balance | September 30, 2026 | November 15, 2026 opening |
|---|---:|---:|
| Assets | 5,091,545 | 5,117,212.0 |
| Operating liabilities, including structured notes | 4,356,677 | 4,378,639.4 |
| Valuation debt | 362,500 | 364,327.4 |
| Equity | 372,368 | 374,245.1 |
| Invested capital | 734,868 | 738,572.5 |

The valuation-date roll retains the original 4% annualized 46-day balance-sheet assumption. October 1–November 15 earnings and spending are before the valuation date and are not counted as future receipts.

## Corrected period 1

The normalized 4Q26 annualized revenue component is:

`4 × ($28,000m NII guidance + $23,136m 3Q noninterest revenue + $658m securities-loss normalization) = $207,176m`.

Its period-1 weight is `46 / 365 = 12.60273973%`; the outcome run rate receives the remaining `319 / 365`.

| ID | Revenue | Common margin | Capex | D&A | Effective tax |
|---|---:|---:|---:|---:|---:|
| O1 | 210,021.7 | 31.33% | 10,286.1 J | 10,286.1 | 23.56% |
| O2 | 206,615.9 | 30.11% | 10,119.2 J | 10,119.2 | 23.57% |
| O3 | 204,216.9 | 27.85% | 10,001.6 J | 10,001.6 | 23.57% |
| O4 | 201,679.1 | 25.12% | 9,877.3 J | 9,877.3 | 23.58% |
| O5 | 193,039.8 | 17.55% | 9,454.0 J | 9,454.0 | 24.00% |
| O6 | 194,585.0 | 6.60% | 9,529.7 J | 9,529.7 | 22.39% |

O1 remains more than 2% above the unnormalized $204,544m guidance comparator because its share-gain mechanism begins during the subsequent 319 days; it is only 3.3% above the normalized latest-quarter run rate. O4–O6 margins remain materially below the run rate because distribution erosion, controls restrictions and credit stress are their defining mechanisms. Blending the remaining guided quarter tempers rather than removes those adverse paths.

### Owner-cash bridge, period 1

| ID | Common-stockholder NI | + D&A | − Capex | − WC | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 65,810.1 | 10,286.1 | (10,286.1) | 0 | (32,770.4) | 16,165.2 | **49,204.9** |
| O2 | 62,204.0 | 10,119.2 | (10,119.2) | 0 | (26,315.4) | 12,981.0 | **48,869.6** |
| O3 | 56,864.6 | 10,001.6 | (10,001.6) | 0 | (35,997.8) | 17,757.2 | **38,624.0** |
| O4 | 50,666.9 | 9,877.3 | (9,877.3) | 0 | (13,405.6) | 6,612.8 | **43,874.1** |
| O5 | 33,877.8 | 9,454.0 | (9,454.0) | 0 | (23,088.0) | 11,389.0 | **22,178.8** |
| O6 | 12,836.0 | 9,529.7 | (9,529.7) | 0 | (25,331.9) | 12,495.9 | **0.0** |

O6 retains all positive common-stockholder income in periods 1–2, so its base-financing owner cash remains zero.

## Corrected schedules and valuation

### Annual checkpoints

| ID | Revenue P1 | Owner cash P1 | Revenue P5 | Owner cash P5 | Revenue P10 | Owner cash P10 |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 210,021.7 | 49,204.9 | 262,536.1 | 62,114.6 | 323,971.3 | 80,647.6 |
| O2 | 206,615.9 | 48,869.6 | 239,052.1 | 57,342.3 | 282,713.4 | 65,898.1 |
| O3 | 204,216.9 | 38,624.0 | 225,440.8 | 42,535.5 | 260,638.7 | 51,906.7 |
| O4 | 201,679.1 | 43,874.1 | 203,929.3 | 42,821.4 | 224,300.2 | 45,089.5 |
| O5 | 193,039.8 | 22,178.8 | 192,363.0 | 38,298.1 | 223,786.8 | 47,328.4 |
| O6 | 194,585.0 | 0.0 | 202,975.3 | 47,689.2 | 240,190.1 | 56,017.8 |

### Valuation

| ID | Explicit PV | Terminal PV | Per share | Net borrowing = 0 | `r−100bp` | `r+100bp` | Corrected pre-fade |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 385,510.0 | 578,242.3 | **$362.31** | $263.31 | $439.91 | $307.59 | $375.77 |
| O2 | 352,984.8 | 451,938.6 | **$302.60** | $225.60 | $362.03 | $259.98 | $308.05 |
| O3 | 266,005.7 | 341,090.9 | **$228.23** | $144.03 | $271.81 | $196.60 | $218.16 |
| O4 | 271,548.0 | 262,874.3 | **$200.91** | $165.84 | $232.89 | $176.82 | $184.92 |
| O5 | 199,668.6 | 298,432.1 | **$187.26** | $129.01 | $224.19 | $160.20 | $164.10 |
| O6 | 208,052.3 | 353,184.5 | **$210.99** | $159.04 | $254.68 | $179.00 | $208.36 |
| O7 | 0 | 0 | **$0.00** | $0.00 | $0.00 | $0.00 | $0.00 |

### Terminal economics

| ID | Revenue 11 | Common margin | NOPAT | D&A = capex | Total investment | Net borrowing | Owner cash | Reinvestment/NOPAT | `g/reinvestment` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 336,120.2 | 31.28% | 129,114.0 | 13,780.9 | 42,287.3 | 20,859.7 | 83,715.6 | 32.75% | **11.45%** |
| O2 | 292,608.4 | 29.55% | 108,370.6 | 11,996.9 | 35,960.6 | 17,738.9 | 68,245.2 | 33.18% | **10.55%** |
| O3 | 269,109.4 | 26.65% | 94,932.5 | 11,033.5 | 35,669.2 | 17,595.1 | 53,631.5 | 37.57% | **8.65%** |
| O4 | 229,907.7 | 24.83% | 75,475.4 | 9,426.2 | 21,405.9 | 10,559.2 | 46,245.9 | 28.36% | **8.81%** |
| O5 | 230,500.4 | 27.52% | 83,957.6 | 9,450.5 | 28,898.3 | 14,255.1 | 48,783.1 | 34.42% | **8.72%** |
| O6 | 247,395.8 | 29.02% | 91,625.6 | 10,143.2 | 27,768.4 | 13,697.7 | 57,733.2 | 30.31% | **9.90%** |

The same returns result from terminal NOPAT divided by opening terminal invested capital. O1, O2 and O6 exceed the 9.56% hurdle. O1 and O2 retain the whole-company funding/regulatory infrastructure moats and segment switching-cost barriers. O6’s 9.90% return is supported only if stress leaves those franchises intact; the 34-basis-point premium is fragile. O3–O5 are below the hurdle and therefore require no moat-based excess-return claim.

## Checks that held

- The Treasury and ERP inputs and their addition are correct.
- The raw TTM revenue, consolidated income, common-equity income, D&A and SBC bridges reproduce.
- Discount factors use repeated decimal multiplication and reproduce all original values.
- Period-11 cash is correctly capitalized at period 10 and discounted ten periods.
- Every corrected period balances: assets equal operating liabilities plus valuation debt plus equity.
- Probabilities sum to exactly `1.000000000000`.
- The outcome dominance rules separate resolution, credit, controls, distribution and capital tails. No primary evidence supports a missing distinct whole-company outcome or a probability change.
- Excess assets at zero remains a conservative judgment but is not contradicted: the filing does not identify cash separable from regulatory and operating liquidity.
- No post-valuation interval exists because the review and valuation dates are both November 15, 2026.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Forecast common-equity income included earnings allocated to dividend-participating RSUs, while the denominator excluded those securities. JPM’s EPS notes require common-stockholder income. Correct forecast income by the TTM 99.56333899% allocation. | Confirmed | Yes | Exact: O1 −$2.01; O2 −$1.64; O3 −$1.32; O4 −$1.00; O5 −$1.01; O6 −$1.07; weighted −$1.58. |
| R2 | Calculation error | Period 1 used a full annual outcome rate instead of 46 days of the guided 4Q26 component plus 319 days of the next-year outcome run rate. Rebuild revenue, expense, provision, tax, D&A and capital from those components. | Confirmed | Yes | Exact within stated inputs: O1 −$1.01; O2 +$0.06; O3 +$1.60; O4 +$1.07; O5 +$4.69; O6 +$0.60; weighted +$0.17. |
| R3 | Assumption | $168,999m of structured notes classified in debt are client-driven hybrid instruments whose cost and hedge economics belong inside operations. Reclassify them as operating funding; debt becomes $362,500m, IC $734,868m and `L` 49.32858690%. Exact category interest is unavailable, so the model uses a disclosed pro-rata estimate. | Confirmed | Yes | Estimate: O1 +$7.89; O2 +$8.40; O3 +$12.55; O4 +$7.88; O5 +$11.94; O6 +$8.26; weighted +$8.68. |
| R4 | Calculation error | Terminal return was common income/equity-funded investment rather than NOPAT/total investment. Correct returns are 8.65%–11.45%, not 12%–18%. | Confirmed | Yes | O1–O7 $0.00; weighted $0.00. Diagnostic correction only. |
| R5 | Calculation error | Published pre-fade sensitivity changed period-11 ratios only. Correct sensitivity holds period-5 ratios through periods 6–10 before terminal convergence. | Confirmed | Yes | O1–O7 $0.00 base effect; weighted $0.00. Corrected sensitivity values are reported separately. |
| R6 | Assumption | Capex equal to D&A is not established by the filings; premises, software and operating-lease investment are not disclosed as a complete purchase/disposal bridge. Retain only as an unresolved judgment. | Unresolved | No | Cannot compute: purchases, disposals and maintenance/growth classification are missing, and an adjustment could overlap other reinvestment. |
| R7 | Assumption | CCB branch-plus-digital distribution cannot be “structural” in O4, whose mechanism expressly erodes it. Reclassify it as outcome-dependent and exclude it in O4. The model already did the latter. | Confirmed | Yes | O1–O7 $0.00; weighted $0.00. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Scale Compounding | $357.44 | **$362.31** |
| O2 Franchise Durability | $295.78 | **$302.60** |
| O3 Capital Constraint | $215.40 | **$228.23** |
| O4 Distribution Erosion | $192.96 | **$200.91** |
| O5 Controls Constraint | $171.63 | **$187.26** |
| O6 Credit Impairment | $203.20 | **$210.99** |
| O7 Resolution Event | $0.00 | **$0.00** |
| **Weighted scenario value** | **$283.77** | **$291.04** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Compounding | 23.0% | **$362.31** |
| O2 | Franchise Durability | 50.0% | **$302.60** |
| O3 | Capital Constraint | 10.0% | **$228.23** |
| O4 | Distribution Erosion | 7.5% | **$200.91** |
| O5 | Controls Constraint | 2.0% | **$187.26** |
| O6 | Credit Impairment | 7.0% | **$210.99** |
| O7 | Resolution Event | 0.5% | **$0.00** |
| **Weighted scenario value** |  | **100.0%** | **$291.04** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 23.0% → 23.0% | $357.44 → $355.44 |
| R1 | O2 | 50.0% → 50.0% | $295.78 → $294.14 |
| R1 | O3 | 10.0% → 10.0% | $215.40 → $214.08 |
| R1 | O4 | 7.5% → 7.5% | $192.96 → $191.97 |
| R1 | O5 | 2.0% → 2.0% | $171.63 → $170.63 |
| R1 | O6 | 7.0% → 7.0% | $203.20 → $202.13 |
| R2 | O1 | 23.0% → 23.0% | $355.44 → $354.42 |
| R2 | O2 | 50.0% → 50.0% | $294.14 → $294.20 |
| R2 | O3 | 10.0% → 10.0% | $214.08 → $215.69 |
| R2 | O4 | 7.5% → 7.5% | $191.97 → $193.03 |
| R2 | O5 | 2.0% → 2.0% | $170.63 → $175.31 |
| R2 | O6 | 7.0% → 7.0% | $202.13 → $202.73 |
| R3 | O1 | 23.0% → 23.0% | $354.42 → $362.31 |
| R3 | O2 | 50.0% → 50.0% | $294.20 → $302.60 |
| R3 | O3 | 10.0% → 10.0% | $215.69 → $228.23 |
| R3 | O4 | 7.5% → 7.5% | $193.03 → $200.91 |
| R3 | O5 | 2.0% → 2.0% | $175.31 → $187.26 |
| R3 | O6 | 7.0% → 7.0% | $202.73 → $210.99 |
| R4 | O1–O6 | Unchanged → unchanged | Corrected return diagnostic; values unchanged |
| R5 | O1–O6 | Unchanged → unchanged | Corrected sensitivity; base values unchanged |
| R7 | O1–O7 | Unchanged → unchanged | Moat durability reclassified; values unchanged |