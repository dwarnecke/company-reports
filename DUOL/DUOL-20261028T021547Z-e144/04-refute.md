# DUOL — Refute

**Valuation date retained:** October 27, 2026  
**Retrieval time:** October 27, 2026, 22:04 CDT  
**Units:** USD millions except per-share values and percentages. **F** = sourced fact; **D** = derived; **J** = judgment.

The complete report and reproducible PowerShell calculations are saved in [refute.md](C:\Users\Dylan\AppData\Local\Temp\claude\C--Users-Dylan-projects-agent-targets\88a136bc-2e9e-444b-bb74-7be4b69f0a1c\scratchpad\head\runs\DUOL-20261028T021547Z-e144\refute.md) and [refute_calc.ps1](C:\Users\Dylan\AppData\Local\Temp\claude\C--Users-Dylan-projects-agent-targets\88a136bc-2e9e-444b-bb74-7be4b69f0a1c\scratchpad\head\runs\DUOL-20261028T021547Z-e144\refute_calc.ps1).

One calculation error changes value: P1 working capital was calculated against FY2026 revenue guidance of $1,207.000 million, although the schedules use rolling twelve-month periods ending October 27. The matching preceding period is the twelve months ending October 27, 2026: **$1,184.595 million D/J** under the model’s existing partial-quarter convention.

Correcting it raises the probability-weighted value from **$117.494913 to $117.565130**, or **$117.57/share**. No outcome or probability changes.

## Findings

| Findings: ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition of a material assumption | Signed per-share effect by outcome and weighted | Applied or not |
|---|---|---|---|---|---|---|---|---|---|
| F1 | **Material** | **Calculation error** | O1–O4 | June TTM revenue was $1,145.002; Q3 2025 revenue was $271.713; Q4 2025 was $282.868; Q3 2026 guidance was $302.000; implied Q4 2026 guidance was $314.579. [Q2 2026 10-Q, statements and MD&A](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm); [Q3 2025 shareholder letter](https://www.sec.gov/Archives/edgar/data/1562088/000162828025049514/q3fy25duolingo9-30x25share.htm); [Q4/FY2025 shareholder letter](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012246/q4fy25duolingo12-31x25shar.htm); [Q2 2026 shareholder letter, guidance pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm). | Calendar FY2026 guidance is not the correct prior-period comparator for rolling P1. | Replace $1,207.000 with $1,184.595 in P1 working-capital calculations and carry corrected NWC forward. | — | O1 **+$0.080942**; O2 **+$0.080942**; O3 **+$0.060707**; O4 **+$0.040471**; O5 $0; weighted **+$0.070217**. Exact effects. | **Applied** |
| F2 | **Material** | **Assumption** | Moat classification; O1/O2 terminal support | The 2025 10-K says the industry has **low switching costs**, while separately reporting 15 million DAUs with a 365-day streak and saying brand materially contributes to word-of-mouth virality. [2025 10-K, Business p. 8; Risk Factors pp. 16–17 and 24–25](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm). | Streaks demonstrate habit and product merit, not an evidenced exit barrier. Brand preference remains a separate barrier. | Reclassify streak/progress from structural switching costs to product merit/demonstrated retention. Retain brand/trust as structural. | **Switching-cost claim rejected; brand claim supported but vulnerable to brand damage and substitution.** | Central effect **$0.00**. Removing brand durability too is included in the joint sensitivity and is not added twice. | **Classification applied; no value change** |
| F3 | **Material** | **Assumption** | O1–O4 revenue drivers | The 12.7 million Q2 paid subscribers are period-end, while the 10-Q says revenue growth was driven by the average paid-subscriber count, which is not disclosed. [Q2 shareholder letter, pp. 1 and 8–11](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm); [Q2 10-Q, MD&A pp. 23–31](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm). | The model calculates ARPP using period-end subscribers, then treats forecast subscribers as averages. The driver decomposition is unsupported, although the errors may offset in revenue. | Treat counts as average-equivalent modeling quantities; do not describe $81.271 as actual ARPP. | **Unresolved:** average subscribers and cohort timing are unavailable. | Cannot compute reliably; direction and magnitude are indeterminate. | **Not applied** |
| F4 | **Material** | **Assumption** | O1–O4 | TTM interest income was $47.031 million D. The model removes all of it while retaining $250 million of operating cash. The company says cash is held for working capital and invested in money-market funds, commercial paper and other securities. [2025 10-K, Interest Rate Risk p. 75 and statements pp. 76–87](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm); [Q2 2026 10-Q, balance sheet pp. 5–6](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm). | Policy requires removing income from excess assets, but the model also removes income earned by the operating minimum. | Retain the conservative zero-yield central treatment; show a bound using the observed Treasury rate. | **Unresolved:** the invested portion and future yield of the minimum balance are not disclosed. | O1–O4 **$0 to +$2.035/share**; O5 $0; weighted **$0 to +$2.014**. | **Not applied** |
| F5 | Minor | Assumption | P1 comparison disclosure | Q2 capex was $9.630 million: $2.734 million capitalized software/intangibles and $6.896 million PP&E. The filing does not identify PP&E purchases as one-off. [Q2 10-Q, FCF reconciliation p. 31 and Note 5](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm). | The prior report called the $38.520 million annualization “excluding one-offs,” although it included all reported capex. | Relabel it “reported Q2 annualized.” | — | O1–O5 and weighted **$0.00**. | **Wording corrected** |
| F6 | Minor | Assumption | Shares and excess assets | Through August 1, repurchases totaled approximately $71.9 million and 708 thousand shares, versus $70.278 million and 694.630 thousand at June 30—about $1.622 million and 13,370 incremental shares. [Q2 shareholder letter, pp. 8–11](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm); [Q2 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm). | June balances and the rounded 50.7 million denominator predate this small transaction. Q3 cash generation and Animade consideration are unavailable. | Preserve June values and disclose the transaction. | — | Mechanical estimate: O1 +$0.025; O2 +$0.007; O3 −$0.018; O4 −$0.026; O5 $0; weighted about −$0.001. | **Not applied** |

## Corrections

### P1 comparator and owner cash

Using the model’s straight-line partial-quarter convention:

```text
Implied Q4 2026 revenue
= 1,207.000 - 590.421 - 302.000
= 314.579

LTM revenue at October 27, 2026
= 1,145.002 + 302.000 + 314.579 × 27/92
  - 271.713 - 282.868 × 27/92
= 1,184.595489 D/J
```

| Outcome | P1 revenue | Original WC investment | Corrected WC investment | Original owner cash | Corrected owner cash | Corrected OCF margin |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,407.008 | (40.002) | **(44.483)** | 130.472 | **134.953** | 9.59% |
| O2 | 1,351.835 | (28.967) | **(33.448)** | 118.594 | **123.075** | 9.10% |
| O3 | 1,263.105 | (8.416) | **(11.776)** | 81.550 | **84.910** | 6.72% |
| O4 | 1,150.983 | 5.602 | **3.361** | 7.289 | **9.530** | 0.83% |
| O5 | 934.310 | 12.000 | 12.000 | (120.000) | (120.000) | (12.84%) |

The correction affects P1 cash and the NWC balance carried thereafter. Revenue, operating income, D&A, capex, terminal cash flow, excess assets, shares and probabilities do not change.

### Baseline recheck

| Baseline line | FY2025 | H1 2026 | H1 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,037.589 | 590.421 | 483.008 | **1,145.002** |
| Reported net income attributable to common | 414.065 | 76.618 | 79.916 | **410.767** |
| D&A | 14.391 | 8.438 | 7.030 | **15.799** |
| Capex | 27.399 | 12.615 | 6.970 | **33.044** |
| Working-capital investment | (52.997) | (61.135) | (46.372) | **(67.760)** |

Sources: [2025 10-K, statements pp. 76 and 83–87](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm) and [Q2 2026 10-Q, statements pp. 5–9](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm).

```text
TTM pretax income excluding interest           154.837
× (1 - 24% normalized tax)                     117.676120
+ D&A                                           15.799
- capex                                        (33.044)
- WC investment of -67.760                      67.760
- acquisition reinvestment                     (33.600)
= TTM owner cash                               134.591120
```

The $410.767 million reported TTM net income remains unsuitable as a normalized base because 2025 included a $256.7 million valuation-allowance release.

### Corrected moat classification

| Item | Corrected classification | Benefit | Barrier | End condition/durability | Model use |
|---|---|---|---|---|---|
| Brand and trust | **Brand, trust and reputation—structural** | Organic acquisition, preference and retained demand | Recognition, reputation and third-party word of mouth accumulated over more than a decade | Brand damage, substitution or loss of preference | May support terminal excess returns in O1/O2. |
| Streaks and stored progress | **Not a moat: product merit/demonstrated retention** | Habit and higher retention | No evidenced exit cost sufficient to overcome the filing’s low-switching-cost disclosure | Imitation, substitution, learning completion or indifference | Supports forecast retention and probabilities, not terminal excess return independently. |
| Data/experimentation | Outcome-dependent proprietary data | Faster experimentation and personalization | Proprietary analytics, but a rival access or causality advantage is not established | Rival data accumulation, privacy rules or technology change | No independent terminal support. |
| DET acceptance | Outcome-dependent regulatory standing | Demand where the test is accepted | Institutional acceptance | Removal, visa-rule change or displacement | Conditions outcomes; not a separate path. |

### Partition audit

The ordered rule—O5 first, O1 second, O4 third, O2 fourth and O3 residual—remains mutually exclusive and exhaustive.

| Forecast | O5 event | O1 test | O4 test | O2 test | Ordered assignment |
|---|---:|---:|---:|---:|---|
| O1 | 0 | **1** | 0 | 1 | **O1** |
| O2 | 0 | 0 | 0 | **1** | **O2** |
| O3 | 0 | 0 | 0 | 0 | **O3 residual** |
| O4 | 0 | 0 | **1** | 0 | **O4** |
| O5 | **1** | moot | moot | moot | **O5** |

O1 also satisfies the raw O2 characteristics, but O1 is tested first, preventing assignment overlap. DET, solvent acquisitions and cross-cutting macro, regulatory, platform and cyber events remain assignable through the realized operating tests. Probabilities total **1.000000000 D**.

### Rate, shares and excess assets

```text
r = 0.0499 Treasury + 0.0420 implied ERP
  = 0.0919 = 9.19%
```

The Treasury’s October 27, 2026 nominal ten-year par yield was 4.99%. Damodaran’s October 1, 2026 trailing-12-month adjusted-payout implied ERP was 4.20%. [Treasury, Daily Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve); [Damodaran, monthly implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The 50.7 million diluted denominator reproduces the company’s June estimate. Excess assets reproduce as:

```text
Cash                              1,180.887
+ short-term investments            132.979
+ long-term investments             102.693
- minimum operating cash           (250.000)
= excess assets                   1,166.559
```

Restricted cash is excluded and no funded debt was found. [Q2 shareholder letter, p. 11](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm); [Q2 10-Q, balance sheet pp. 5–6](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm).

### Independent DCF results

Revenue, operating income, NOPAT, owner cash, discount factors and terminal value were reconstructed independently from the stated drivers. Before F1, all four going-concern values reproduced the model to less than $0.000001/share; O5 reproduced exactly.

| Outcome | Corrected PV P1–P10 | PV terminal/recovery | Excess assets | Corrected equity value | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 | **3,065.393** | 6,697.847 | 1,166.559 | 10,929.799 | **$215.578** |
| O2 | **2,167.039** | 4,183.031 | 1,166.559 | 7,516.629 | **$148.257** |
| O3 | **747.331** | 798.448 | 1,166.559 | 2,712.338 | **$53.498** |
| O4 | **(3.472)** | 28.746 | 1,166.559 | 1,191.833 | **$23.508** |
| O5 | (319.589) pre-event | 251.626 recovery | included in recovery | (67.963) unfloored | **$0.000 floor** |

Every operating balance sheet satisfies:

```text
invested capital = $250 operating cash + NWC + other net operating assets
change in invested capital = capex - D&A + WC investment
```

Maximum reproduced identity error was zero at decimal precision.

| Outcome | Terminal growth | NOPAT-based RONIC | `r` | Result |
|---|---:|---:|---:|---|
| O1 | 3.00% | **29.40%** | 9.19% | Above `r`; centrally supported only by structural brand after F2. |
| O2 | 3.00% | **32.21%** | 9.19% | Above `r`; centrally supported only by structural brand after F2. |
| O3 | 2.50% | **9.19%** | 9.19% | Matches `r`. |
| O4 | 1.00% | **9.19%** | 9.19% | Matches `r`. |

The high O1/O2 terminal RONIC remains the largest valuation judgment. It is not an arithmetic error: R&D and SBC remain expensed, negative working capital supplies cash, and brand satisfies the policy’s formal structural-moat condition.

### Fade check

Holding each outcome’s P5 growth, operating margin, D&A/revenue, capex/revenue and working-capital conversion through P10 gives:

| Outcome | Corrected central | P5 ratios held P6–P10 | Signed difference |
|---|---:|---:|---:|
| O1 | 215.578 | 216.216 | +0.638 |
| O2 | 148.257 | 145.634 | (2.623) |
| O3 | 53.498 | 58.314 | +4.816 |
| O4 | 23.508 | 22.697 | (0.811) |

## Workings

| Workings: Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $215.50 | **$215.58** |
| O2 | $148.18 | **$148.26** |
| O3 | $53.44 | **$53.50** |
| O4 | $23.47 | **$23.51** |
| O5 | $0.00 | **$0.00** |
| Probability-weighted | $117.49 from unrounded schedules | **$117.57** |

## Sensitivity

The joint non-applied sensitivity assumes:

1. Brand durability fails, reducing O1/O2 terminal RONIC to `r`.
2. The $250 million operating minimum earns 4.99% pre-tax, taxed at 24%.

F3 is excluded because its sign cannot be established. F6 is excluded because the share denominator is rounded more coarsely than the transaction.

| Sensitivity: joint non-applied case | O1 | O2 | O3 | O4 | O5 | Weighted value |
|---|---:|---:|---:|---:|---:|---:|
| Corrected central | 215.578 | 148.257 | 53.498 | 23.508 | 0.000 | **117.565** |
| Brand RONIC=`r` plus operating-cash yield | **184.273** | **128.883** | **55.533** | **25.542** | **0.000** | **104.731** |
| Joint difference | (31.305) | (19.374) | +2.035 | +2.035 | 0.000 | **(12.834)** |

## Corrected outcome table

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning platform | 0.15 | **$215.578** |
| O2 | Language compounder | 0.46 | **$148.257** |
| O3 | Reach ceiling | 0.27 | **$53.498** |
| O4 | Franchise erosion | 0.11 | **$23.508** |
| O5 | Wind-down | 0.01 | **$0.000** |
| **Probability-weighted scenario value** |  | **1.00** | **$117.565** |

## Change log

| Change log: Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| Correct P1 working-capital comparator to valuation-date LTM | O1 | 0.15 -> 0.15 | $215.497 -> **$215.578** |
| Correct P1 working-capital comparator to valuation-date LTM | O2 | 0.46 -> 0.46 | $148.176 -> **$148.257** |
| Correct P1 working-capital comparator to valuation-date LTM | O3 | 0.27 -> 0.27 | $53.437 -> **$53.498** |
| Correct P1 working-capital comparator to valuation-date LTM | O4 | 0.11 -> 0.11 | $23.467 -> **$23.508** |
| P1 comparator does not affect liquidation cash flows | O5 | 0.01 -> 0.01 | $0.000 -> **$0.000** |
| Reclassify streak/progress from structural switching costs to product merit/retention; structural brand remains | O1–O5 | unchanged | **No additional central value change** |
| **Probability-weighted total** |  | **1.00 -> 1.00** | **$117.495 -> $117.565** |