# AUR refutation

Full report: [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AUR-20261029T235003Z-3a4d/refute.md)  
Reproducible calculations: [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AUR-20261029T235003Z-3a4d/refute_calc.ps1)

Valuation date: October 29, 2026. Security: Aurora Innovation, Inc. Class A common stock, Nasdaq, AUR. Dollar amounts are millions except per-share figures.

## Findings first

The historical baseline, 9.18% hurdle, discounting, terminal-value arithmetic, probability sum, and representative operating paths reproduce.

The corrected central values are:

- O1: **$5.7485**, versus $5.6698 modeled.
- O2–O4: **$0**, unchanged after their equity floors.
- Probability-weighted value: **$2.5293**, versus $2.4947 modeled.

The principal applied adjustment is the option-dilution convention. The model included all 77 million options in diluted shares while omitting their $2.26 weighted-average exercise proceeds. Retaining the gross option count and applying a treasury-stock-equivalent treatment adds a derived $174.02 million to O1 equity. This is an estimate from rounded filing data; a full option valuation would require grant-level exercise timing.

The model also used $194 million opening PP&E despite the filed September balance sheet directly reporting $189 million. Correcting this reduces O3 recovery from $657.30 million to $656.05 million. O3’s unfloored value falls by $0.000434 per share, but its $0 floor still binds.

Three competitive-advantage claims require correction:

- AUMOVIO is a time-boxed cornered resource ending March 31, 2031 absent renewal—not an undated outcome-dependent moat.
- Volvo/PACCAR integration is partner support and a head start, not ecosystem control. Volvo concurrently supports Waabi on the same autonomous VNL platform.
- Uber data access is a useful data input, but exclusivity and rival inability to obtain comparable data were not evidenced.

These findings weaken O1 materially, but filed evidence does not supply replacement contract pricing, margins, patent economics, or renewal terms. Their DCF effect therefore remains unapplied and is shown jointly as a sensitivity.

The ordered outcome partition is exclusive and exhaustive. I added one clarification: an O1 mechanism that first qualifies in P5/P6 must remain economically active at P10; otherwise the future is assigned to O2, O3, or O4 under the existing order. Current representative paths and probabilities are unchanged.

## Primary-evidence rechecks

- Aurora’s [Q3 2026 Form 10-Q](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm), cover page and pp. 4–16, reports the security, $189 million PP&E, 109 million RSUs, 77 million options at a $2.26 weighted exercise price, 60 million exercisable options at $2.03, and five million earnout shares. Retrieved October 29, 2026, 20:30–20:55 CDT.
- Aurora’s [Q3 shareholder letter](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/db/956/10062/shareholder_letter/26Q3_Shareholder_Letter.pdf), pp. 7–15, reports production constraints, the revised $9 million FY2026 revenue outlook, $250 million Q4 cash use, more than 200 trucks by end-February 2027, and more than 1,000 trucks exiting 2027. Retrieved October 29, 2026, 20:30–20:55 CDT.
- Aurora’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), Business and Risk Factors p. 28, states that the AUMOVIO agreement runs through March 31, 2031 with limited exclusivity periods, exclusions, and early-termination triggers. Its patent disclosures combine awarded and pending assets and do not identify protected claims or expiries. Retrieved October 29, 2026, 20:30–20:55 CDT.
- Aurora’s [2026 Investor Day exhibit](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm), slides 39–45, supports the 2027 revenue, fleet, pricing, utilization and margin targets. The filed slides do not contain the model’s cited $185 million 2027 capex target; that figure remains an unverified event-transcript claim.
- Volvo’s [October 2026 Volvo-Waabi release](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html) and [May 2026 DSV release](https://www.volvogroup.com/en/news-and-media/news/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-operations.html) confirm that Volvo supports both Aurora and Waabi. Retrieved October 29, 2026, 20:50 CDT.
- Treasury’s [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), October 29 row, reports 4.98% at ten years. Damodaran’s [current implied-ERP table](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), October 1 trailing-12-month adjusted-payout observation, reports 4.20%.

## Independent recomputation

The required known-value decimal test returned `1 / 4 = 0.25`.

```text
Revenue    = 3 + 6 - 2          = 7
Net loss   = -816 - 727 + 610   = -933
D&A        = 30 + 18 - 17       = 31
Capex      = 31 + 92 - 23       = 100
WC use     = -58 + 0 - (-40)    = -18
Owner cash = -933 + 31 - 100 - (-18)
           = -984

r = 0.0498 + 0.0420 = 0.0918
Probability sum = 0.44 + 0.23 + 0.23 + 0.10 = 1.00
```

The TTM baseline and hurdle are unchanged.

### Timing and corrected diluted value

```text
Elapsed Q4 cash use = 250 × 29 / 92
                    = 78.8043478261

Adjusted excess assets
  = 141 + 893 - 500 - 78.8043478261
  = 455.1956521739

Option proceeds = 77 × 2.26
                = 174.02

Corrected O1 equity
  = 2,333.1057278503 PV explicit cash flow
  + 9,750.2053761157 PV terminal value
  +   455.1956521739 excess assets
  +   174.0200000000 option proceeds
  = 12,712.5267561399

Per share
  = 12,712.5267561399 / 2,211.447857
  = $5.7485084787

Weighted value
  = 44% × $5.7485084787
  = $2.5293437306
```

### Balance-sheet and terminal checks

Corrected opening PP&E is $189 million. Period-end PP&E becomes:

- O1/O2 P1: $327 million.
- O3 P1–P3: $264 million, $264 million and $254 million.
- O4 P1: $244 million.

The maximum operating-balance-sheet roll-forward error is zero.

Corrected O3 recovery is:

```text
$500 cash + 25% × $254 PP&E + 15% × $617 intangible
= $656.05
```

O3’s corrected unfloored value is negative $0.2132967 per share. O4 recomputes to negative $0.2062646. Both remain $0 after the equity floor.

O1’s terminal revenue of $9,673.125 million, owner cash of $2,036.8751 million, terminal value of $23,466.302 million, terminal PV of $9,750.2054 million, and 9.18% terminal RONIC all reproduce.

Holding P6 ratios through P10 and terminal gives:

- O1: $5.4525268 before the option adjustment and **$5.5312174 after it**.
- O2: $0, with an unfloored value of negative $1.0245974.

Thus the original terminal fade is arithmetically sound, although explicit post-2031 competitive assumptions remain weak.

## Corrected moat treatment

| Item | Correct treatment | End or erosion | Model implication |
|---|---|---|---|
| Issued IP and trade secrets | Protected IP, outcome-dependent; exact claims and expiries unresolved | Expiry, invalidation, design-around, substitution or leakage | May support an O1 explicit-period advantage; cannot support terminal RONIC above `r` |
| AUMOVIO agreement | Cornered resource, **time-boxed** | March 31, 2031 absent renewal; limited exclusivity may end earlier | Excess returns attributed to this contract must fade by its end |
| Volvo/PACCAR integration | **Not a moat:** partner support/head start | Multi-sourcing, rival integration, termination or execution failure | Enters O1 probability and integration cost/timing |
| Uber data access | **Not a moat:** data input/capability | Partnership end, staleness or comparable rival data | Enters route-selection execution and O1 probability |

Modeled O1 incremental NOPAT returns are 51.1%, 135.6%, 170.3%, 218.7%, 295.7%, 267.7% and 31.2% in P2–P8 versus the 9.18% hurdle. Because patent protection and post-2031 partner economics cannot be sized from filings, no central margin correction is imposed.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence and explanation | Recommended correction | Disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|
| F1 | Material | Assumption | O1; weighted | 77 million options at $2.26 were included gross in shares without exercise proceeds | Add $174.02 million in O1 under the stated gross-dilution convention | Rejected original convention | O1 **+$0.078691**; weighted **+$0.034624**; others $0. Estimate | **Yes** |
| F2 | Minor | Calculation error | All balances; O3 recovery | Filed PP&E is $189, not the derived $194 | Start PP&E at $189 | N/A | O3 unfloored **-$0.000434**; reported and weighted values $0. Estimate | **Yes** |
| F3 | Material | Assumption | O1 | AUMOVIO term ends March 31, 2031 and exclusivity is limited | Reclassify as time-boxed; do not assume renewal | Weakened | Negative but not separately computable; included in overlapping joint sensitivity | Classification only |
| F4 | Material | Assumption | O1 | Volvo supports both Aurora and Waabi; exclusive ecosystem access is absent | Reclassify as partner support/head start | Rejected as moat | Negative but inseparable from F3/F5 | Classification only |
| F5 | Material | Assumption | O1 | Uber access is evidenced; exclusivity and rival data disadvantage are not | Reclassify as data input/capability | Rejected as moat | Negative but inseparable from F3/F4 | Classification only |
| F6 | Material | Assumption | O1/O2 | Model uses the December 2025 NOL without a 2026 tax roll-forward | Obtain tax NOL and Section 382 details | Unresolved | Positive to O1 if usable; not separately computable | No |
| F7 | Material | Assumption | O3 | No filed bids or appraisals support 25% PP&E and 15% intangible recoveries | Retain as judgment with bounds | Unresolved | O3 $0 to **+$0.035114**; weighted $0 to **+$0.008076**. Bound | No |
| F8 | Minor | Assumption | O1/O2 | Early O1 qualification can survive a later mechanism change under the literal rule | Require the platform mechanism to remain active at P10 | N/A | Representative paths $0; probability effect cannot be computed | Rule only |
| F9 | Minor | Calculation error | O3 disclosure | Script uses SBC 180/80/20; prose says 180/100/20 | Correct P2 memo SBC to $80 | N/A | $0 | **Yes** |
| F10 | Minor | Assumption | O1/O2 P1 | Filed Investor Day slides do not contain the cited $185 million capex target | Label the figure unverified and retain $178 million as judgment | Unresolved | Direction and amount cannot be established | No |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 OEM Platform | $5.6698 | **$5.7485** |
| O2 Corridor Hybrid | $0.0000; unfloored -$0.9636 | **$0.0000**; unfloored -$0.9636 |
| O3 Solvent Retreat | $0.0000; unfloored -$0.2129 | **$0.0000**; unfloored -$0.2133 |
| O4 Funding Failure | $0.0000; unfloored -$0.2063 | **$0.0000**; unfloored -$0.2063 |
| Probability-weighted | $2.4947 | **$2.5293** |

## Sensitivity

| One joint sensitivity of unapplied effects | O1 | O2 | O3 | O4 | Weighted |
|---|---:|---:|---:|---:|---:|
| After applied corrections, reduce P6–P10 gross margins to 50%/45%/40%/35%/32% for the overlapping moat findings, while adding $727 million to opening NOL solely as a book-loss proxy | **$1.9768** | $0 | $0 | $0 | **$0.8698** |
| Change from corrected central value | **-$3.7717** | $0 | $0 | $0 | **-$1.6595** |

The moat findings overlap and are not additive; the NOL proxy offsets part of their downside. This sensitivity is not applied because neither post-expiry contract economics nor the 2026 tax NOL is filed.

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| Include exercise proceeds consistently with 77 million gross option shares | O1 | 44% -> 44% | $5.6698 -> **$5.7485** |
| Direct September PP&E replaces incomplete roll-forward | O3 | 23% -> 23% | $0 -> **$0**; unfloored -$0.2129 -> -$0.2133 |
| AUMOVIO reclassified as time-boxed; cash-flow effect unresolved | O1 | 44% -> 44% | $5.7485 -> **$5.7485** |
| Volvo/PACCAR and Uber access reclassified as non-moat inputs | O1 | 44% -> 44% | $5.7485 -> **$5.7485** |
| O1 mechanism must remain active at P10 | O1/O2 | 44%/23% -> 44%/23% | $5.7485/$0 -> **$5.7485/$0** |
| O3 P2 SBC memo corrected to $80 million | O3 | 23% -> 23% | $0 -> **$0** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | OEM Platform | 44% | **$5.7485** |
| O2 | Corridor Hybrid | 23% | **$0.0000** |
| O3 | Solvent Retreat | 23% | **$0.0000** |
| O4 | Funding Failure | 10% | **$0.0000** |