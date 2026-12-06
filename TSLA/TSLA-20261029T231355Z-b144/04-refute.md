# TSLA refutation and corrected model

Valuation date: **2026-10-29**. Security: **Tesla, Inc. common stock (TSLA), Nasdaq Global Select Market**. Monetary figures are USD millions except per-share amounts.

## Findings first

One material value correction was found: the prior work treated Tesla’s 3,952,757,946 legal shares outstanding as its diluted economic denominator. That count includes the 423,743,904-share 2025 CEO performance award even though every tranche remained unearned, unearned shares are forfeitable, vested shares bear a $334.09-per-share offset, and Tesla excludes restricted shares from diluted EPS until earned.

The latest filing reports Q3 diluted shares of **3.541 billion**, comprising 3.240 billion basic shares plus 301 million stock awards. I use 3.541 billion as the best primary-evidence estimate of valuation-date diluted shares under the required constant-share convention. It is rounded to the nearest million and remains a judgment, but it is better supported than treating all unearned restricted shares as unconditional dilution. [Tesla Q3 2026 Form 10-Q, cover p. 1, Note 1 pp. 12–13 and Note 9 pp. 21–23](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

This leaves each outcome’s total equity unchanged but raises the probability-weighted per-share value from **$32.85 to $36.67**, a **+$3.82 estimate**. Probabilities do not change.

Other findings:

- The terminal reinvestment table divided reinvestment by common net income rather than NOPAT. Correct terminal RONICs are M 7.263%, S 9.168%, B 3.956%, E 6.110%, and P/C 5.590%. All remain below `r = 9.18%`.
- The published pre-fade sensitivity changed terminal cash only. It did not hold every P8 cash-flow ratio through P9 and P10. The corrected sensitivity produces a weighted value of $35.63 before considering the unresolved C transaction value.
- The model rolled invested capital but did not present a complete operating-balance-sheet check. A reconstructed roll balances exactly, but it holds operating-liability lines constant because separate account drivers were not supplied.
- The SpaceX Combination value remains unsupported by transaction terms. SpaceX disclosed special committees but no agreement, determination, consideration, exchange ratio, financing, or successor rights. C remains a stand-alone-equivalent representative value solely because every outcome requires a value. [SpaceX Q3 2026 Form 10-Q, p. 38](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

The full report is saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/TSLA-20261029T231355Z-b144/refute.md), with full-precision reproduction in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/TSLA-20261029T231355Z-b144/refute_calc.ps1).

## Baseline recomputation

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 94,827 | 78,669 | 69,926 | **103,570** |
| Common net income | 3,794 | 2,378 | 2,954 | **3,218** |
| D&A | 6,148 | 5,061 | 4,505 | **6,704** |
| Capex | 8,527 | 13,014 | 6,134 | **15,407** |
| Working-capital investment | -642 | -4,368 | -856 | **-4,154** |
| SBC | 2,825 | 3,346 | 1,871 | **4,300** |

`TTM owner cash = 3,218 + 6,704 - 15,407 - (-4,154) = -1,331`.

SBC remains expensed in common net income and is not added back. Working-capital investment is the negative of the cash-flow-statement source.

Sources: [Tesla 2025 Form 10-K, consolidated financial statements](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm) and [Tesla Q3 2026 Form 10-Q, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

## Rate and non-operating assets

The original rate is correct:

`r = 0.0498 + 0.0420 = 0.0918`, or **9.18%**.

The inputs are Treasury’s 4.98% nominal ten-year par yield on 2026-10-29 and Damodaran’s 4.20% October 1, 2026 trailing-12-month adjusted-payout implied ERP. [Treasury yield table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Non-operating value at 2026-09-30:

`17,853 cash + 27,594 investments - 15,000 operating minimum - 231 restricted insurance investments + 2,865 SpaceX + 962 digital assets - 9,284 debt - 256 finance leases = 24,503`.

The $15 billion minimum is a judgment. The post-balance-sheet stub is:

`-1,331 × 29 / 365 = -105.750685`.

Thus valuation-date net non-operating value is **$24,397.249315 million**.

## Period-1 test

Q3 annualized run rates are revenue $112,184, capex $18,928, and D&A $7,408. Normalized common income is:

`787 - 224 digital gain + 108 SpaceX loss + 44 tax item = 715`, or a 2.549% margin.

| ID | P1 revenue (run-rate deviation) | Common-NI margin | Capex (deviation) | D&A (deviation) |
|---|---:|---:|---:|---:|
| R | 88,770 (-20.9%) | -4.0% | 16,866 (-10.9%) | 5,770 (-22.1%) |
| C | 109,350 (-2.5%) | 3.5% | 18,043 (-4.7%) | 7,436 (+0.4%) |
| M | 111,740 (-0.4%) | 3.5% | 23,465 (+24.0%) | 7,598 (+2.6%) |
| S | 111,590 (-0.5%) | 3.5% | 21,425 (+13.2%) | 7,588 (+2.4%) |
| B | 109,420 (-2.5%) | 2.8% | 24,291 (+28.3%) | 7,441 (+0.4%) |
| E | 110,470 (-1.5%) | 3.8% | 19,885 (+5.1%) | 7,512 (+1.4%) |
| D | 97,650 (-13.0%) | 1.5% | 15,136 (-20.0%) | 6,347 (-14.3%) |
| P | 109,350 (-2.5%) | 3.5% | 18,043 (-4.7%) | 7,436 (+0.4%) |

Tesla gives no numerical P1 revenue or margin guidance. It guides to more than $20 billion of calendar-2026 capex, says current SI/software/fleet investment depresses profitability, and says capex can be slowed if ramps slow. Thus the deviations are conditional outcome assumptions rather than contradictions. [Tesla Q3 2026 Form 10-Q, MD&A pp. 34–38](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

## Recomputed schedules and valuation

Annual owner cash, P1 through P10:

| ID | Owner cash |
|---|---|
| R | -14,647; -15,246; -13,004; -8,176; restructuring event |
| C | -7,326; P2 consideration 88,824; transaction closes |
| M | -13,074; -10,327; -5,261; 2,767; 11,623; 19,644; 27,347; 33,628; 35,961; 37,545 |
| S | -10,489; -6,655; -2,157; 1,760; 5,570; 8,981; 12,366; 14,433; 15,281; 16,266 |
| B | -15,428; -12,494; -8,647; -4,762; 459; 4,962; 8,556; 11,145; 13,647; 14,358 |
| E | -9,279; -6,043; -2,368; 571; 4,024; 7,134; 10,463; 12,842; 13,718; 14,591 |
| D | -6,347; -4,957; -3,712; -2,587; -1,589; -1,070; -817; -725; -640; -622 |
| P | -7,326; -4,572; -1,995; 264; 2,514; 4,109; 5,214; 5,923; 6,349; 6,934 |

Every line uses `common NI + D&A - capex - WC investment - other reinvestment`.

| ID | PV operating cash | Terminal value | PV terminal | Net non-operating | Total equity | Corrected/share |
|---|---:|---:|---:|---:|---:|---:|
| R | -41,950.87 | 0 | 0 | 24,397.25 | -17,553.62 unfloored | **$0.00** |
| C | n/a | Transaction | n/a | Included | 67,804.82 | **$19.15** |
| M | 59,712.85 | 517,900.47 | 215,186.69 | 24,397.25 | 299,296.79 | **$84.52** |
| S | 20,809.73 | 224,373.82 | 93,226.91 | 24,397.25 | 138,433.89 | **$39.09** |
| B | -9,079.26 | 198,059.35 | 82,293.29 | 24,397.25 | 97,611.28 | **$27.57** |
| E | 16,123.09 | 201,270.88 | 83,627.68 | 24,397.25 | 124,148.02 | **$35.06** |
| D | -17,649.73 | 0 | 0 | 24,397.25 | 6,747.52 | **$1.91** |
| P | 3,667.21 | 95,645.10 | 39,740.36 | 24,397.25 | 67,804.82 | **$19.15** |

The P10 discount factor is `1 / 1.0918^10 = 0.4154981556`. Terminal cash is P10 owner cash × 1.018, divided by `0.0918 - 0.0180`.

### Rate sensitivity

| ID | 8.18% | 9.18% | 10.18% |
|---|---:|---:|---:|
| R | $0.00 | $0.00 | $0.00 |
| C | $22.44 | $19.15 | $16.70 |
| M | $102.48 | $84.52 | $71.09 |
| S | $46.87 | $39.09 | $33.28 |
| B | $34.19 | $27.57 | $22.66 |
| E | $42.00 | $35.06 | $29.88 |
| D | $1.77 | $1.91 | $2.03 |
| P | $22.44 | $19.15 | $16.70 |
| Weighted | **$44.04** | **$36.67** | **$31.17** |

D rises with `r` because its future receipts are negative and it has no terminal value.

## Balance-sheet and terminal checks

Opening operating assets are $123,243 and operating liabilities are $58,105, giving invested capital of $65,138.

| ID | End point | Operating assets | Operating liabilities | Invested capital | Error |
|---|---|---:|---:|---:|---:|
| R | P4 event | 153,594.05 | 58,105 | 95,489.05 | 0 |
| M | P10 | 256,884.26 | 58,105 | 198,779.26 | 0 |
| S | P10 | 196,317.72 | 58,105 | 138,212.72 | 0 |
| B | P10 | 255,838.62 | 58,105 | 197,733.62 | 0 |
| E | P10 | 206,483.90 | 58,105 | 148,378.90 | 0 |
| D | P10 | 133,458.67 | 58,105 | 75,353.67 | 0 |
| P | P10 | 181,984.42 | 58,105 | 123,879.42 | 0 |

| ID | P10 revenue | Owner-cash margin | NOPAT | Reinvestment/NOPAT | Terminal RONIC | NOPAT/P10 IC |
|---|---:|---:|---:|---:|---:|---:|
| M | 312,877 | 12.0% | 50,495.16 | 24.785% | **7.263%** | 25.403% |
| S | 203,325 | 8.0% | 20,712.56 | 19.633% | **9.168%** | 14.986% |
| B | 205,119 | 7.0% | 27,046.43 | 45.504% | **3.956%** | 13.678% |
| E | 208,445 | 7.0% | 21,227.12 | 29.459% | **6.110%** | 14.306% |
| P | 173,345 | 4.0% | 10,765.77 | 32.203% | **5.590%** | 8.691% |

Incremental balance-sheet RONIC agrees with `g / (reinvestment/NOPAT)`. No terminal outcome exceeds 9.18%, so the absence of a structural moat does not conflict with the terminal new-capital return.

## Partition audit

The order remains R → C → M → S → B → E → D → P.

| ID | Forecast condition | Pass |
|---|---|---:|
| R | Restructuring at P4 | 1 |
| C | Combination closes at P2 | 1 |
| M | Paid unsupervised robotaxis are 1.00m/1.35m at P5/P6 | 1 |
| S | M fails; paid FSD access is 10.2m/11.0m at P7/P8 | 1 |
| B | Earlier tests fail; external bots reach 1.10m at P8 | 1 |
| E | Energy GP share is 40.8%/40.9% at P9/P10; unaffiliated share 93% | 1 |
| D | Deliveries are 0.92m/0.82m at P6/P7; closures reach two and owner cash remains negative | 1 |
| P | No earlier condition passes | 1 |

The ordered priority resolves overlaps and P covers every residual future. Probability sum is exactly 1.00; no outcome or probability changed.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Material-assumption disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Assumption | All | Tesla 10-Q cover, EPS and award notes | 3.953bn legal shares include 423.744m unearned restricted shares; diluted EPS count is 3.541bn. | Use 3.541bn, held constant. | **Rejected**: cover count is not the best-supported diluted denominator. | R $0.00; C +$1.99; M +$8.80; S +$4.07; B +$2.87; E +$3.65; D +$0.20; P +$1.99; weighted **+$3.82 estimates**. | **Yes** |
| F2 | Material | Assumption | C | SpaceX 10-Q p. 38 | No transaction terms support C’s consideration. | Replace only when signed terms exist. | **Unresolved** | Zero-consideration lower bound: C -$19.15, weighted -$0.96; upside unbounded. | No |
| F3 | Material | Assumption | Operating outcomes | Tesla balance sheet and modeled IC roll | No separate operating-account forecasts were supplied. | Reconstruct and disclose constant-liability simplification. | **Weakened/unresolved** | Cannot compute without alternative account drivers; arithmetic effect $0.00. | Check only |
| F4 | Minor | Calculation error | C/M/S/B/E/P | Independent decimal recomputation | Reinvestment rate used common NI instead of NOPAT. | Use operating income × (1-tax). | n/a | Core value $0.00; corrected RONIC 5.590%–9.168%. | **Yes** |
| F5 | Minor | Calculation error | C/M/S/B/E/P | P8-ratio recomputation | Pre-fade test changed terminal cash only. | Hold all P8 owner-cash ratios through P9/P10/terminal. | n/a | C/P -$0.92; M -$1.12; S -$1.08; B -$2.64; E -$1.11; weighted -$1.04 sensitivity. | Sensitivity only |
| F6 | Minor | Calculation error | R | Schedule identity | Generic post-event rows retained $348m operating income at zero revenue. | End R statements at P4. | n/a | $0.00. | **Yes** |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| R | $0.00 | **$0.00** |
| C | $17.15 | **$19.15** |
| M | $75.72 | **$84.52** |
| S | $35.02 | **$39.09** |
| B | $24.69 | **$27.57** |
| E | $31.41 | **$35.06** |
| D | $1.71 | **$1.91** |
| P | $17.15 | **$19.15** |
| Probability-weighted | $32.85 | **$36.67** |

At the original 3.952757946-billion denominator, the independent recomputation matches every modeled value before rounding. The differences above are entirely F1.

## Sensitivity

| Joint sensitivity of effects not applied | Weighted value | Change | Overlap |
|---|---:|---:|---|
| Hold every P8 owner-cash ratio through P9/P10/terminal and set C consideration to its $0 lower bound | **$34.72** | **-$1.95** | C inherits P’s fade but is then zeroed; that overlap is removed rather than double-counted. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R | Financial Restructuring | 1% | **$0.00** |
| C | SpaceX Combination | 5% | **$19.15** |
| M | Mobility Network | 21% | **$84.52** |
| S | Driver Software | 10% | **$39.09** |
| B | Robotics Platform | 6% | **$27.57** |
| E | Energy Infrastructure | 18% | **$35.06** |
| D | Operating Erosion | 8% | **$1.91** |
| P | Industrial Portfolio | 31% | **$19.15** |
|  | Probability-weighted scenario value | **100%** | **$36.67** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| F1: replace legal cover count with filing’s diluted denominator | R | 1% -> 1% | $0.00 -> **$0.00** |
| F1: replace legal cover count with filing’s diluted denominator | C | 5% -> 5% | $17.15 -> **$19.15** |
| F1: replace legal cover count with filing’s diluted denominator | M | 21% -> 21% | $75.72 -> **$84.52** |
| F1: replace legal cover count with filing’s diluted denominator | S | 10% -> 10% | $35.02 -> **$39.09** |
| F1: replace legal cover count with filing’s diluted denominator | B | 6% -> 6% | $24.69 -> **$27.57** |
| F1: replace legal cover count with filing’s diluted denominator | E | 18% -> 18% | $31.41 -> **$35.06** |
| F1: replace legal cover count with filing’s diluted denominator | D | 8% -> 8% | $1.71 -> **$1.91** |
| F1: replace legal cover count with filing’s diluted denominator | P | 31% -> 31% | $17.15 -> **$19.15** |
| F4/F6: correct terminal-return disclosure and post-event schedule | All affected | Unchanged | **No per-share change** |
| Net change | Weighted | 100% -> 100% | $32.85 -> **$36.67** |