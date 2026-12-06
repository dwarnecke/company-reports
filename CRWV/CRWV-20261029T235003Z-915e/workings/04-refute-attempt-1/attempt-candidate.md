# CRWV refutation and corrected model

**Valuation date:** October 29, 2026.  
**Refute cutoff:** October 29, 2026, 8:41:52 p.m. CDT.  
**Units:** dollars in millions except per-share values.

## Findings first

Two material calculation errors were reproduced and corrected:

1. Model calculated terminal reinvestment relative to net income rather than NOPAT. On the required basis, O1’s modeled terminal `g / reinvestment rate` was 9.4546%, above the 9.18% hurdle despite Research finding no structural moat.

2. The 608.537 million gross-diluted denominator included options and warrants, but Model omitted their $50.358 million exercise proceeds.

Together, the corrections reduce O1 from **$75.34 to $73.49** and the probability-weighted scenario value from **$22.60 to $22.05**.

No sourced finding supports changing an outcome or probability. O5 remains first and absorbing, O4 second and absorbing, O1 and O3 have contradictory owner-cash tests, and O2 remains the exhaustive residual.

The following checks held:

- TTM revenue $7,590; common net income $(1,928); D&A $3,991; cash capex $20,566; working-capital investment $(3,680); other reinvestment $842; owner cash $(15,665).
- The hurdle remains `4.98% + 4.20% = 9.18%`.
- All annual statement and owner-cash lines independently reproduce.
- Every going-concern operating balance sheet balances with a maximum difference of $0.000 million.
- End-period discounting, common-equity floors and the 1.00 probability sum reproduce.
- Pre-fade unfloored equity reproduces at $45,226 for O1, $(1,577) O2, $(254,991) O3 and $(86,020) O4.
- The moat classification holds: contract lock-in is time-boxed and power/site access remains outcome-dependent. Neither supports above-hurdle terminal returns.

The independent calculations are reproducible in [refute_calc.ps1](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRWV-20261029T235003Z-915e/refute_calc.ps1>).

## Primary evidence re-verified

All sources were retrieved at the refute cutoff.

| Publisher and document | Precise locator | Verification |
|---|---|---|
| SEC, [2025 Form 10-K, accession 0001769628-26-000104](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | Cover; financial statements; MD&A liquidity section; Notes 8, 10 and 13 | Security, FY2023–25 statements, capex, working capital, debt, leases and equity instruments. |
| SEC, [Q2 2026 Form 10-Q, accession 0001769628-26-000366](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Cash flows, lines 428–480; options, 1357–1363; RSUs, 1392–1405; anti-dilutive securities, 1458–1467; NOLs, 2940–2945 | Interim inputs, cash, shares, awards, exercise prices, taxes, debt and NOLs. |
| SEC, [Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000362/coreweave2q26earningspress.htm) | Financial highlights, lines 9–39; non-GAAP reconciliation, 295–337 | Q2 revenue, GAAP and adjusted margins, backlog and adjusted-measure definitions. |
| SEC, [September 22, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm) | Item 1.01, lines 65–105 | $4.2bn convert, proceeds, conversion terms and $566.2m capped-call cost. |
| U.S. Treasury, [2026 Daily Treasury Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | October 29 row, line 776; methodology, 789–791 | Nominal ten-year par yield of 4.98%. |
| NYU Stern, [Damodaran Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Implied ERP on October 1, 2026” | Adjusted-payout trailing-12-month ERP of 4.20%. |
| CoreWeave, [Denmark/global network announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Expands-Global-AI-Cloud-Platform-With-New-Capacity-in-Denmark-and-First-Global-AI-Network-Backbone/default.aspx) | October 27 announcement, opening capacity paragraphs | Majority of planned 22.5 MW online; no new company-wide active-power total or structural barrier. |

## Baseline recomputation

```text
Revenue             = 5,131 + 4,653 - 2,194                         =  7,590
Common net income   = (1,196) + (1,366) - (634)                    = (1,928)
D&A                 = 2,454 + 2,540 - 1,003                         =  3,991
Cash capex          = 10,309 + 14,117 - 3,860                       = 20,566

FY25 WC investment  = -[(2,749) + (784) + 253 + 4,174]             =   (894)
H1-26 WC investment = -[607 - 611 + 304 + 1,365]                    = (1,665)
H1-25 WC investment = -[(1,505) - 70 - 289 + 743]                   =  1,121
TTM WC investment   = (894) + (1,665) - 1,121                       = (3,680)

Other reinvestment  = (108+90+14) + (550+138+87) - (32+73+46-6)   =    842
Owner cash          = (1,928) + 3,991 - 20,566 - (3,680) - 842    = (15,665)

r                   = 0.0498 + 0.0420                               = 0.0918
Probability total   = 0.30 + 0.27 + 0.24 + 0.12 + 0.07             = 1.00
```

These are derived amounts. The calculation-tool test was `[decimal]2 + [decimal]3 = 5`.

## Period-1 and schedule tests

Period 1 remains October 30, 2026 through October 29, 2027.

| Outcome | Revenue | GAAP EBIT margin | Cash capex | D&A | Tax | Result |
|---|---:|---:|---:|---:|---:|---|
| O1 | 21,375 | 12.0% | 30,000 | 8,978 | 214 | Reproduced |
| O2 | 20,020 | 9.0% | 22,000 | 8,408 | 200 | Reproduced |
| O3 | 20,613 | 5.0% | 33,000 | 8,863 | 309 | Reproduced |
| O4 | 15,405 | (8.0)% | 18,000 | 6,778 | 231 | Reproduced |
| O5 | 17,223 | (3.0)% | 25,000 | 7,406 | 258 | Reproduced; not valued as a post-event going concern |

The latest-quarter annualized comparators remain revenue $10,300, GAAP operating margin (1.9)%, D&A $5,572, management capex $37,600 and tax $248. P1 differences are large assumptions, but they were disclosed and belong to the defined outcome mechanisms rather than being arithmetic errors.

One partition-test label was wrong. O4 removes 20% of the then-current $119.595bn RPO in P2, or $23.919bn. That is **19.14% of the $125bn opening RPO**, not 20%. It still exceeds the 15% threshold, so the assignment and probability do not change.

The alternative repeated-power-miss test lacked P2/P3 targets. A labeled straight-line interpolation between 3 GW at P1 and 8 GW at P4 gives 3.000/4.667/6.333/8.000 GW. O4 misses by more than 30% at P2 and P3 while revenue declines at P3, so it would still be assigned O4.

## Applied corrections

### Terminal return

O1’s terminal calculation was:

```text
Terminal revenue                            93,585.800
Terminal EBIT at 25%                        23,396.450
Terminal NOPAT at 21%                       18,483.196
Modeled net reinvestment                     5,864.799
NOPAT reinvestment rate                       31.7304%
g / NOPAT reinvestment rate                    9.4546%
Hurdle                                          9.1800%
```

Because no structural moat was established, reinvestment must support terminal growth without an above-hurdle return:

```text
Required reinvestment rate = g / r            32.6797%
Corrected terminal reinvestment                6,040.260
Corrected terminal capex                      19,746.491
Corrected terminal owner cash                 10,611.475
Corrected terminal value                     171,706.708
PV of terminal value                          71,343.821
```

The corrected `g/reinvestment rate` is 9.18%. Incremental terminal NOPAT divided by the P10-to-terminal capital addition is 8.91%. No P1–P10 schedule changes.

For the other outcomes, NOPAT `g/reinvestment` is 27.50% for O2, 1.54% for O3 and (2.97)% for O4. O2’s positive quotient results from both negative growth and negative reinvestment—it describes capital release during runoff, not a return on new capital.

This correction changes O1 by **-$1.94/share** and weighted value by **-$0.58/share**.

### Exercise proceeds

The gross diluted count is:

```text
Class A and Class B cover shares       551.536602
Unvested RSUs                           29.000000
Options                                 24.000000
Warrants                                 4.000000
Gross diluted shares                   608.536602
```

The gross exercise proceeds are:

```text
24m × $1.84 + 4m × $1.5495 = $50.358m
```

Adding those proceeds raises O1 by **$0.08/share** and weighted value by **$0.02/share**. The other operating outcomes remain below the common-equity floor.

### Corrected O1 bridge

```text
PV P1-P10 owner cash                  (30,527.898)
PV corrected terminal value            71,343.821
June-derived excess assets              3,854.000
Exercise proceeds                          50.358
Corrected equity                       44,720.281
Shares                                    608.537m
Corrected value                            $73.49
```

The net applied effect is **-$1.86/share for O1** and **-$0.56/share weighted**.

## Unapplied material assumptions

The $3.854bn excess-asset amount was measured at June 30, not October 29. Intervening capex, debt draws, convertible proceeds and capped-call payments are disclosed, but no September-quarter balance sheet existed by the cutoff. Setting excess assets to zero is therefore a conservative bound, not a supported point estimate. It would reduce O1 by $6.33/share and weighted value by $1.90.

The filing reports $4.3bn of federal NOLs and $905m of state NOLs, while warning that Sections 382/383 may limit their use. Full use of the federal NOL against modeled positive pretax income would add $404.480m of present value, or $0.66/share to O1 and $0.20 weighted. Exact utilization cannot be established.

The 608.537m denominator combines July 31 cover shares with June 30 award balances. Post-June exercises could therefore overlap, while the September ATM authorization does not establish whether shares were sold. The signed effect cannot be calculated without both the missing share count and proceeds.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1 value; O1–O4 return disclosure | Model used terminal NI; required basis is NOPAT; no structural moat established | O1 terminal return was 9.4546%, not 8.5%, and exceeded r | Raise terminal reinvestment to $6,040.260m | Rejected as modeled; correction supported | O1 -$1.94; others $0; weighted -$0.58 exact | Yes |
| F2 | Material | Calculation error | O1–O4 | 24m options at $1.84 and 4m warrants at $1.5495 | Gross shares included without $50.358m proceeds | Add proceeds once | Supported | O1 +$0.08; others $0 after floors; weighted +$0.02 exact | Yes |
| F3 | Material | Assumption | O1–O4 | June balance sheet and subsequent financing disclosures | June excess assets were carried to October without a current balance sheet | Retain only with unresolved label and zero bound | Unresolved | O1 -$6.33; others $0; weighted -$1.90 bound | No |
| F4 | Material | Assumption | O1 | Disclosed NOLs and ownership-change limitations | Taxes do not use NOLs, but exact utilization is unavailable | Show full-use sensitivity | Unresolved | O1 +$0.66; others $0; weighted +$0.20 estimate | No |
| F5 | Material | Assumption | All | July cover count, June awards and September ATM authorization | Share inputs mix dates | Retain count but flag missing transactions | Unresolved | Cannot compute without shares and proceeds | No |
| F6 | Minor | Calculation error | O4 | RPO roll-forward | Removal was 19.14%, not 20%, of opening RPO | Correct denominator and label | Supported | All $0 | Yes |
| F7 | Minor | Assumption | Partition | Repeated-miss branch lacked P2/P3 targets | Test was not executable as written | Interpolate solely for schedule testing and label judgment | Supported as procedural repair | All $0 | Yes |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Platform scale | $75.34 | **$73.49** |
| O2 Contract runoff | $0.00 | **$0.00**; unfloored $(19,048.149)m |
| O3 Capital treadmill | $0.00 | **$0.00**; unfloored $(118,244.793)m |
| O4 Delivery reset | $0.00 | **$0.00**; unfloored $(61,162.918)m |
| O5 Restructuring | $0.00 | **$0.00**; zero recovery remains a judgment |
| Probability-weighted scenario | $22.60 | **$22.05** |

## Sensitivity

| Joint unapplied sensitivity | O1 | O2 | O3 | O4 | O5 | Weighted value | Overlap warning |
|---|---:|---:|---:|---:|---:|---:|---|
| Zero excess assets plus full use of the disclosed $4.3bn federal NOL | $67.82 | $0.00 | $0.00 | $0.00 | $0.00 | $20.35 | Cash and NOL effects do not mechanically overlap, but only O1 moves because the other floors bind. Unquantifiable share-count uncertainty is excluded. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform scale | 0.30 | **$73.49** |
| O2 | Contract runoff | 0.27 | **$0.00** |
| O3 | Capital treadmill | 0.24 | **$0.00** |
| O4 | Delivery reset | 0.12 | **$0.00** |
| O5 | Restructuring | 0.07 | **$0.00** |

**Corrected probability-weighted scenario value: $22.05 per share.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Correct terminal return to NOPAT and enforce no above-hurdle terminal return | O1 | 0.30 → 0.30 | $75.34 → $73.41 before exercise proceeds |
| Add exercise proceeds required by gross dilution | O1 | 0.30 → 0.30 | $73.41 → **$73.49** |
| Exercise proceeds do not release common-equity floor | O2 | 0.27 → 0.27 | $0.00 → $0.00 |
| Exercise proceeds do not release common-equity floor | O3 | 0.24 → 0.24 | $0.00 → $0.00 |
| Exercise proceeds do not release common-equity floor | O4 | 0.12 → 0.12 | $0.00 → $0.00 |
| No supported recovery correction | O5 | 0.07 → 0.07 | $0.00 → $0.00 |
| Net applied corrections | All | 1.00 → 1.00 | **$22.60 → $22.05 weighted** |