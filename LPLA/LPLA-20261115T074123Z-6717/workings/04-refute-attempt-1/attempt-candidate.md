# LPLA — Refute

One material model inconsistency is confirmed and corrected. The schedules assumed Commonwealth retained approximately 83% of assets, but the opening client-asset balance retained 100% of its approximately $340 billion. Correcting this lowers the scenario value from **$378.31 to $368.52 per share**, a **$9.80** reduction.

The independent rebuild otherwise reproduced the reported TTM baseline, discounting, terminal values and original outcome values to the cent. Outcomes and probabilities remain unchanged.

Evidence cutoff is November 15, 2026 at 02:46 CST. No filing or company release published after the valuation date was available by that time.

## Findings

### R1 — Commonwealth attrition was omitted from the opening balance

The September 30 client-asset total of $2.5646 trillion included Commonwealth assets held by its third-party custodian. LPL’s presentation identifies approximately $340 billion of Commonwealth assets at September 30 on a 100%-retention basis, while management expected approximately 83% retention. [S1, S3]

The model instead calculated:

```text
Reported assets                                  $2,564,600.000m
× [1 + (4.5% NNA + 3.0% market) × 46/365]
Modeled valuation-date opening assets            $2,588,840.740m

Commonwealth loss = $340,000m × (1 − 83%)           $57,800.000m
Corrected valuation-date opening assets          $2,531,040.740m
```

This is an assumption inconsistency, not an arithmetic error: the 83% figure is management guidance rather than an observed conversion result, but the outcomes explicitly adopted that guidance while their schedules did not. Because period 1 begins November 16—after the November 14 conversion—O4 and O5’s future outflows cannot substitute for the omitted pre-valuation retention adjustment.

The signed effects are O1 **−$13.41**, O2 **−$9.96**, O3 **−$8.06**, O4 **−$4.60**, O5 **$0.00**, and weighted value **−$9.80 per share**.

### R2 — Terminal excess returns remain insufficiently evidenced

After R1, terminal NOPAT/opening invested-capital returns are:

| Outcome | Terminal return | Hurdle |
|---|---:|---:|
| O1 | 21.53% | 9.56% |
| O2 | 15.68% | 9.56% |
| O3 | 12.34% | 9.56% |
| O4 | 10.22% | 9.56% |

Operational migration costs remain a valid switching-cost barrier: Commonwealth required approximately $485 million of onboarding/integration costs and $215 million of technology spending, and transition loans impose additional contractual costs. The separate advisor-loan moat also remains correctly classified as time-boxed. [S2, S3]

But the filings also say advisors generally own their relationships, may terminate on short notice, competitors can have greater resources, industry entry barriers are few, and competitive payouts may reduce LPL’s income. Those facts do not disprove switching costs, but they do not establish that the barrier can support O1’s 21.53% terminal return. [S2]

I therefore leave the existing values unchanged but mark terminal return durability unresolved. A non-applied sensitivity that forces terminal NOPAT/invested capital to equal `r` produces effects of O1 **−$208.97**, O2 **−$109.48**, O3 **−$55.79**, O4 **−$9.34**, O5 **$0.00**, and weighted value **−$112.35 per share**. This is an estimate, not a corrected value.

### R3 — O5’s zero recovery cannot be verified

No restructuring waterfall, collateral appraisal or advisor-loan recovery evidence supports a particular common recovery. The corrected O5 path has an unfloored value of **−$1,279.39 million**, or **−$16.37 per share**. Consequently, common recovery must exceed $1,279.39 million before the equity floor ceases to bind:

```text
O5 effect if recovery ≤ $1,279.39m = $0
O5 effect above that threshold
    = (recovery − $1,279.39m) / 78.178413m shares
Weighted effect = 2% × O5 effect
```

Because no primary evidence establishes that recovery, the zero value remains an unresolved judgment and is not changed.

## Checks that held

- The five outcomes remain causally distinct. O4 explicitly assumes continued solvency and normal refinancing; O5 separately requires funding failure or restructuring. No overlapping default tail was found.
- Probabilities total exactly **1.00**. Their rationales remain consistent with the primary evidence, so none changed.
- The operational switching-cost and contractual-loan classifications remain supportable. No additional moat was established.
- Debt, shares, excess assets and `L` were counted once. Every O1–O4 balance sheet reconciled to less than $0.000001 million.
- The 46-day stub, end-period discounting, owner-cash bridge and terminal-value formulas reproduced the original values to the cent.
- SBC remains expensed in net income and is not added back.
- O1–O4 use `L = 58.106601%`; O5 uses zero new borrowing as part of its funding-break mechanism. September covenants—1.93× leverage against 4.0× and 9.34× coverage against 3.0×—do not contradict the O1–O4 refinancing assumption. [S1]
- No later official filing displaced the September 30 financial baseline. EDGAR’s latest company filing was the October 29 Form 10-Q; October monthly metrics were scheduled for November 19. [S6]

## Corrected constants

**Security:** LPL Financial Holdings Inc. common stock, Nasdaq Global Select Market, ticker LPLA. **Valuation date:** November 15, 2026. [S1]

```text
Treasury 10-year par yield, 2026-11-13                 5.15%
Damodaran implied U.S. ERP, 2026-11-01                 4.41%
r = 0.0515 + 0.0441                                   9.56%

Diluted shares = 77.868413m outstanding + 0.310000m   78.178413m
Excess assets = $562.759m corporate cash
                − $400.000m operating minimum          $162.759m

Invested capital = $7,836.000m debt
                   + $5,812.318m equity
                   − $162.759m excess assets         $13,485.559m
L = $7,836.000m / $13,485.559m                       58.106601%
```

The $400 million operating-cash minimum remains a labeled judgment. Shares, cash, debt and equity are sourced from the latest Form 10-Q. [S1]

## TTM recomputation

USD millions. Every line is FY2025 + 9M2026 − 9M2025. [S1, S2]

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 16,989.479 | 15,469.087 | 12,057.009 | **20,401.557** |
| Net income attributable to common | 863.024 | 1,092.226 | 562.305 | **1,392.945** |
| Total D&A | 630.012 | 543.803 | 442.639 | **731.176** |
| Capex | 570.376 | 594.897 | 398.695 | **766.578** |
| Ordinary working-capital investment | 846.340 | 447.595 | 1,031.270 | **262.665** |
| SBC retained in net income | 79.362 | 68.693 | 58.979 | **89.076** |
| Advisor-loan cash deployment | 1,751.748 | 761.403 | 1,565.992 | **947.159** |
| Advisor-loan amortization/forgiveness | 430.787 | 435.975 | 295.429 | **571.333** |
| Net borrowing | 1,776.930 | 537.000 | 2,041.930 | **272.000** |

The owner-cash bridge also reproduces:

```text
Net income                                             $1,392.945
+ D&A                                                     731.176
− capex                                                  (766.578)
− working-capital investment                             (262.665)
− advisor-loan cash                                      (947.159)
+ advisor-loan amortization                               571.333
+ net borrowing                                           272.000
Owner cash before acquisition cash                       $991.052

− acquisition cash                                       (393.810)
Owner cash after acquisition cash                        $597.242
```

## Corrected period-1 and valuation results

USD millions except per-share values.

| ID | P1 revenue | P1 pretax/GP | P1 capex | P1 D&A | PV explicit cash | PV terminal | Corrected value/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 23,217.43 | 34.22% | 941.70 | 869.26 | 16,460.55 | 24,660.08 | **$528.07** |
| O2 | 22,460.95 | 32.37% | 905.18 | 835.55 | 12,231.07 | 17,023.84 | **$376.29** |
| O3 | 22,393.49 | 29.91% | 887.90 | 819.60 | 8,905.77 | 13,377.78 | **$287.12** |
| O4 | 19,960.90 | 19.55% | 588.85 | 794.94 | 3,119.65 | 7,087.15 | **$132.64** |
| O5 | 16,090.19 | (9.03%) | 360.42 | 792.92 | (1,442.15), P1–P2 | — | **$0.00** |

The corrected O1 revenue is 8.6% above the $21,376 million Q3 annualized run rate, versus 11.1% before correction. O4 and O5 remain 6.6% and 24.7% below that run rate because asset attrition and funding impairment define those paths. O1–O4 margins remain materially below the 38.6% adjusted Q3 run rate because the model retains SBC, interest and outcome-specific recruiting or remediation costs. O4 and O5 capex remains 35.9% and 60.8% below the Q3 run rate because expansion spending stops in those mechanisms. The corrected D&A amounts remain within approximately 7% of the derived $812 million guidance run rate. [S8]

Terminal calculations after R1 are:

| ID | Terminal GP | Terminal EBIT | Terminal NI | Net investment | Terminal owner cash | Terminal value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 17,196.73 | 6,448.77 | 4,311.57 | 669.59 | 4,031.05 | 61,448.98 |
| O2 | 13,366.20 | 4,811.83 | 3,070.15 | 685.90 | 2,782.80 | 42,420.70 |
| O3 | 13,066.45 | 4,246.60 | 2,508.98 | 769.05 | 2,186.79 | 33,335.28 |
| O4 | 7,998.86 | 2,479.65 | 1,385.67 | 542.27 | 1,158.50 | 17,660.06 |

Holding period-five ratios through periods 6–10 produces $662.84, $437.43, $331.69 and $67.09 for O1–O4, respectively, and a weighted $433.59. This confirms the model’s stated fade sensitivity and is not applied.

The complete decimal recomputation is preserved in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261115T074123Z-6717/workings/04-refute-recompute.ps1).

## Sources

All sources were retrieved November 15, 2026 by 02:46 CST.

- **S1 — SEC/LPL Financial Holdings Inc., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm):** cover page for security and October 27 shares; MD&A “Key Performance Metrics,” pp. 2–4, including $2.5646 trillion assets and the Commonwealth-custodian footnote; “Capital Resources,” pp. 13–16, including corporate cash, debt and covenants; condensed statements, pp. 19–22; EPS table; cash-flow statement. Sourced facts.
- **S2 — SEC/LPL Financial Holdings Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397911/000162828026010705/lpla-20251231.htm):** Item 1 “Advisor Relationships,” pp. 1–5; Item 1A competition, advisor-termination and client-withdrawal risks, pp. 12–21; Item 8 income and cash-flow statements, pp. 65–70; advisor-loan disclosures and commitments. Sourced facts.
- **S3 — LPL Financial, [Q3 2026 Investor Presentation](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d):** pp. 31–32; approximately $340 billion Commonwealth assets at September 30 on a 100%-retention basis, approximately 83% expected retention, $415 million run-rate EBITDA, $485 million integration costs and $215 million technology spending. Management forward statements where applicable.
- **S4 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve):** November 13, 2026 row, nominal 10-year par yield 5.15%. Sourced fact.
- **S5 — Aswath Damodaran/NYU Stern, [Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm):** “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout value 4.41%. Sourced fact.
- **S6 — SEC, [LPL EDGAR entity page](https://www.sec.gov/edgar/browse/index.html?cik=1397911), and LPL Financial, [Investor Relations](https://investor.lpl.com/):** latest-filings list and November 19 monthly-metrics schedule. Sourced publication dates.
- **S7 — SEC/LPL annual filings:** [2024](https://www.sec.gov/Archives/edgar/data/1397911/000139791125000018/lpla-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1397911/000139791124000011/lpla-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1397911/000139791123000024/lpla-20221231.htm), and [2021](https://www.sec.gov/Archives/edgar/data/1397911/000139791122000014/lpla-20211231.htm), Item 8 consolidated statements and related notes. Used to recheck the historical ratio ranges; no contradiction found.
- **S8 — LPL Financial, [Q4 2026 Outlook Summary](https://investor.lpl.com/static-files/2ad480af-7da2-435e-a920-22c100c1653b), p. 1, and [Q3 2026 Prepared Remarks](https://investor.lpl.com/static-files/4cd249c9-a4ec-400f-8d01-40c4a498a97f), pp. 7–8:** D&A and expense guidance. Management forward statements.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | The $2.5646T opening base included approximately $340B of Commonwealth assets at 100% retention, although the outcomes adopted management’s approximately 83% retention expectation. Remove $57.8B before forecasting. [S1, S3] | Confirmed | Yes | O1 −$13.41; O2 −$9.96; O3 −$8.06; O4 −$4.60; O5 $0.00; weighted **−$9.80**, estimate because 83% was guidance |
| R2 | Assumption | Migration friction supports a switching-cost barrier, but advisor ownership, short-notice termination, rival resources and few industry entry barriers do not establish terminal returns of 21.53%–10.22%. Retain values pending evidence; use hurdle-return terminal fade as sensitivity. [S2, S3] | Unresolved | No | O1 −$208.97; O2 −$109.48; O3 −$55.79; O4 −$9.34; O5 $0.00; weighted **−$112.35**, estimate |
| R3 | Assumption | O5’s zero common recovery lacks a sourced restructuring waterfall. The equity floor is unaffected by recovery up to $1,279.39M; no evidence supports an amount above that threshold. | Unresolved | No | Cannot compute without recovery evidence; O5 effect is $0 through the $1,279.39M threshold and positive only above it; weighted effect is 2% of O5 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Scaled flywheel | $541.47 | **$528.07** |
| O2 — Competitive balance | $386.25 | **$376.29** |
| O3 — Recruiting treadmill | $295.18 | **$287.12** |
| O4 — Service fracture | $137.24 | **$132.64** |
| O5 — Funding break | $0.00 | **$0.00** |
| Probability-weighted | $378.31 | **$368.52** |

Before applying R1, the independent reconstruction produced $541.473713, $386.251448, $295.176824, $137.235280 and $0.00, confirming the original arithmetic to the cent.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 24% → 24% | $541.47 → **$528.07** |
| R1 | O2 | 45% → 45% | $386.25 → **$376.29** |
| R1 | O3 | 22% → 22% | $295.18 → **$287.12** |
| R1 | O4 | 7% → 7% | $137.24 → **$132.64** |
| R1 | O5 | 2% → 2% | $0.00 → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled flywheel | 24% | **$528.07** |
| O2 | Competitive balance | 45% | **$376.29** |
| O3 | Recruiting treadmill | 22% | **$287.12** |
| O4 | Service fracture | 7% | **$132.64** |
| O5 | Funding break | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$368.52** |