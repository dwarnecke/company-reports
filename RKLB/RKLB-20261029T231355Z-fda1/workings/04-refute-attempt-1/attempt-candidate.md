# RKLB refutation — 29 October 2026

The corrected model and calculations are saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/refute.md) and [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/refute_calc.ps1).

Security: Rocket Lab Corporation common stock, $0.0001 par value, Nasdaq Global Select Market, ticker RKLB. Valuation date remains 2026-10-29. Dollar amounts are millions except per-share values.

## Findings

Two findings change value:

1. The close paths recognize only about four months of Iridium in P1 but give the combined business $221–266 million of EBITDA. That cannot be reconciled with either the model’s Rocket-only P1 EBITDA or Iridium’s reported economics without $140–195 million of immediate, unidentified improvement.
2. The no-close cash bridge adds the $1.944 billion gross ATM proceeds but, unlike the close bridge, omits the model’s $18 million issuance cost.

Correcting both reduces the exact weighted value from $4.439431 to **$4.295351 per share**.

The remaining arithmetic largely holds. Independent PowerShell calculations reproduced the TTM baseline, segment additions, owner-cash bridges, discount factors, terminal values, equity floors and probability sum. The original outcome values reproduced within $0.00005 per share.

### F1 — P1 close-path EBITDA is not component-consistent

Rocket’s latest guidance was Q3 revenue of $250–265 million, GAAP gross margin of 29–31% and adjusted EBITDA loss of $17–23 million. The model itself gives the same $1.150 billion Rocket P1 revenue negative EBITDA of $115 million in C4 and $92 million in C5. [Rocket Lab Q2 release, “Third Quarter 2026 Guidance”](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-announces-second-quarter-2026-financial-results-posts).

Iridium’s latest quarter reported $245.733 million of revenue. Its primary release advertises approximately 57% OEBITDA, while the filing-derived nine-month normalized owner cash was $137.348 million on $690.027 million revenue, or 19.9047284%. [Iridium Q3 2026 Form 10-Q, statements and MD&A pp.4–6 and 24–34](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm); [Iridium Q3 results, Summary Revenue and OEBITDA Highlights](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000053/pressreleaseq32026.htm).

The model consolidates $325 million of Iridium revenue in P1. Even crediting the full 57% OEBITDA gives only `$325 × 57% = $185.250` of target EBITDA.

| Outcome | Rocket component | Iridium component | Corrected EBITDA | Modeled EBITDA | Unsupported difference |
|---|---:|---:|---:|---:|---:|
| C1 | C4 matching path: -115.000 | 185.250 | **70.250** | 265.500 | 195.250 |
| C2 | C5 matching path: -92.000 | 185.250 | **93.250** | 265.500 | 172.250 |
| C3 | Rocket midpoint: -103.500 | 185.250 | **81.750** | 221.250 | 139.500 |
| C6 | Rocket midpoint: -103.500 | 185.250 | **81.750** | 118.000 | 36.250 |

This correction remains favorable to value: OEBITDA is not stricter than the model’s EBITDA including SBC, no integration cost is imposed, and C1’s corrected owner cash remains $32.602 million above the direct standalone-plus-Iridium check of `-$360.085 + $64.690 = -$295.395`.

Corrected P1 bridges:

| Outcome | EBITDA | D&A | EBIT | Interest | Tax | NI common | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| C1 | 70.250 | 147.500 | -77.250 | 47.000 | 0 | -124.250 | 250.750 | 35.293 | **-262.793** |
| C2 | 93.250 | 147.500 | -54.250 | 47.000 | 0 | -101.250 | 236.000 | 35.293 | **-225.043** |
| C3 | 81.750 | 147.500 | -65.750 | 47.000 | 0 | -112.750 | 280.250 | 42.351 | **-287.851** |
| C6 | 81.750 | 147.500 | -65.750 | 47.000 | 0 | -112.750 | 280.250 | 42.351 | **-287.851** |

Revenue, gross margin, D&A, capex and working-capital assumptions remain unchanged.

C1 falls $0.249120 per share and C2 $0.218667. C3 and C6 remain at zero after their equity floors; their unfloored values decline $0.181163 and $0.047997. The weighted effect is **-$0.140295 per share**.

The original assumption is rejected and the component build is applied.

### F2 — No-close cash omits the ATM issuance cost

Rocket reported $1.944 billion of gross ATM proceeds. The close bridge deducts a separately identified $18 million issuance cost, but the no-close bridge uses:

`$2,387.590 + $1,944 - $120 - $400 = $3,811.590`

without that cost. [Rocket Lab 15 September 2026 financing announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-fully-funds-iridium-acquisition-including-completion).

Failure of the acquisition does not reverse the completed ATM issuance. Corrected C4/C5 excess assets are therefore **$3,793.590 million**, reducing each value by `$18 / 691.756197 = $0.0260207` and weighted value by **$0.0037860**.

The omission is corrected.

### F3 — Late capital-event wording conflicts

Weigh defines C6 as a capital event at any P1–P10 end and constructs its 3% probability before conditioning the remaining tree on solvency through P10. Model then says capital events are tested at every period end, but also says later events do not reassign a path after P4/P5.

A path passing C1 at P5 and defaulting in P7 would therefore satisfy both C1 and C6 under different sentences.

The corrected partition tests every P1–P10 end for a capital event first. If one occurs, the path is C6. Only paths with no capital event through P10 proceed through the close, strain and dependable-Neutron tests. P4 and P5 remain the operating-mechanism observation dates but do not override a later C6 event.

This restores exclusivity and coverage without changing probabilities or values.

### F4 — Rounded inputs were used for the headline weighted value

The original headline multiplies the displayed four-decimal outcome values. Using exact values produces $4.439431256326 rather than $4.439441.

The effect is **-$0.000009744 per share**, or $0.00 at cent precision. It is mechanically corrected before applying the substantive findings.

### F5 — Working-capital history uses inconsistent definitions

The research TTM bridge uses 2025, H1 2026 and H1 2025 working-capital investments of $63.327, $89.205 and $17.897 million:

`$63.327 + $89.205 - $17.897 = $134.635`

The model’s annual history instead includes a broader group of operating-asset and liability lines, producing 2021–25 values of $7.402, $47.686, $7.293, -$45.790 and $58.777 million. The earlier research series was $1.423, $37.596, -$9.026, -$62.908 and $63.327 million.

The inconsistency does not change the reproduced TTM bridge, and forecast ratios of 4–10% remain inside either history’s wide range. It nevertheless weakens the claim that one consistent definition generated the forecasts.

The definition should be standardized, with noncurrent operating changes classified as other reinvestment where appropriate. No valuation change is applied because the evidence does not determine different forecast ratios.

### F6 — Long-range Space Systems growth is not tied to a named barrier

Space Systems grows from $910 million in P1 to $1.675–2.580 billion in P10. Primary evidence supports near-term conversion through $1.416 billion of June backlog, subsequent awards and program options, but also identifies termination rights and 42% H1 customer concentration. [Rocket Lab Q2 2026 Form 10-Q, backlog/customer concentration p.12 and MD&A pp.32–43](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000062/rklb-20260630.htm).

Flight trust, process learning, licenses/sites and issued IP were classified as time-boxed or outcome-dependent. None demonstrates a decade of Space Systems share gains. Backlog and market size are demand evidence, not moats.

The model avoids a terminal error by forcing incremental RONIC to `r`, but P4–P10 Space Systems revenue remains a judgment rather than a moat-supported fact. The assumption is weakened, but no correction is applied because primary evidence does not establish a superior central path.

### F7 — Transaction-cost timing remains unresolved

Close residual cash deducts the full $229.236 million preliminary transaction-cost estimate from balances dated after portions of those costs. Rocket’s June cash is adjusted through a generic $120 million post-June estimate, while Iridium’s September cash already reflects target expenses through Q3. Conversely, C4/C5 assume no incremental failed-deal or termination cost beyond that $120 million. [S-4 pp.47–49 and termination provisions pp.129–130](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001452/g085840_s4.htm); [Iridium Q3 Form 10-Q, acquisitions pp.22–23](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).

The paid-versus-remaining schedule is unavailable. The full $229.236 million is therefore only a bound:

- Removing it as a complete close-path double count would add $0.331383 to C1/C2 and $0.196722 weighted.
- Charging it as an incremental no-close cost would subtract $0.331383 from C4/C5 and $0.048216 weighted.

These directions cannot both be facts and overlap with the $120 million spending estimate. Nothing is applied.

### F8 — The operating balance sheets are invested-capital roll-forwards

For C1–C5:

`NWC_t = NWC_(t-1) + WC investment`

`depreciable assets_t = assets_(t-1) + capex - D&A`

`invested capital = NWC + depreciable assets + goodwill`

All reproduce to display precision. Segment revenue and owner-cash bridges also add exactly. However, the schedules omit the liability and equity sides, so they are not full accounting balance sheets.

This is a presentation limitation rather than a valuation error. Debt, operating cash and cumulative owner funding are separately disclosed.

## Independent checks

### Baseline, rate and probability

```text
Revenue = 601.799 + 434.414 - 267.067 = 769.146
NI      = -198.209 + -94.280 - (-127.030) = -165.459
D&A     = 43.935 + 35.933 - 17.465 = 62.403
Capex   = 156.285 + 53.112 - 60.719 = 148.678
WC      = 63.327 + 89.205 - 17.897 = 134.635
Owner cash = -165.459 + 62.403 - 148.678 - 134.635 = -386.369
```

The hurdle remains `4.98% + 4.20% = 9.18%`, using the 2026-10-29 nominal ten-year Treasury par yield and Damodaran’s 2026-10-01 trailing-12-month adjusted-payout ERP. [U.S. Treasury October 2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202610&type=daily_treasury_yield_curve); [Damodaran implied ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Probability check:

`0.34431120 + 0.24932880 + 0.23086000 + 0.09166500 + 0.05383500 + 0.03000000 = 1.00000000`

No probabilities change.

### DCF and terminal checks

The independent schedule rebuilt revenue from the segment drivers, calculated income through NI common and owner cash, and constructed discount factors through repeated multiplication by `1.0918`.

Original values reproduced as:

- C1: $6.731259904
- C2: $3.677024602
- C3: $0, with -$1.232901726 unfloored
- C4: $8.960906734
- C5: $7.125354024
- C6: $0, with -$3.569819828 unfloored

Terminal net reinvestment remains `NOPAT × 3% / 9.18%`, making incremental cash-flow and balance-sheet RONIC equal 9.18% algebraically. This is appropriately conservative because no structural moat was established beyond P10.

### Fade checks

Holding P7 EBITDA, D&A, capex and WC ratios through P10, while retaining the applied corrections, produces:

| Outcome | Corrected base | P7-ratio hold | Difference |
|---|---:|---:|---:|
| C1 | 6.4821 | 8.6990 | +2.2169 |
| C2 | 3.4584 | 5.4172 | +1.9588 |
| C3 | 0 | 0 | 0 |
| C4 | 8.9349 | 9.4363 | +0.5014 |
| C5 | 7.0993 | 7.1818 | +0.0825 |
| C6 | 0 | not applicable | not applicable |

The C1/C2 differences confirm that terminal fading—not an arithmetic error—is a major value control.

## Required ending tables

### Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect | Applied? |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Assumption | C1/C2/C3/C6 | Rocket guidance and standalone P1 EBITDA; Iridium revenue, OEBITDA and owner cash | P1 contains $140–195m of unidentified improvement | Build from Rocket plus four Iridium months | Rejected | C1 -$0.249120; C2 -$0.218667; C3 $0 floored (-$0.181163 unfloored); C6 $0 floored (-$0.047997 unfloored); weighted **-$0.140295 estimate** | Yes |
| F2 | Material | Calculation error | C4/C5 | ATM proceeds are gross; $18m cost appears only in close bridge | Issuance cost remains if deal fails | Reduce excess assets to $3,793.590m | Rejected | C4/C5 -$0.026021; weighted **-$0.003786 exact** | Yes |
| F3 | Material | Assumption | All | Weigh C6 definition versus no-reassignment sentence | A later default could overlap an operating outcome | Give C6 precedence through P10 | Rejected wording; tree supported | $0 | Yes |
| F4 | Minor | Calculation error | Weighted total | Exact DCF values | Display-rounded values used | Use exact values | Corrected | Weighted **-$0.000009744 exact** | Yes |
| F5 | Minor | Assumption | All | Filing cash-flow reconciliations | WC history uses two line scopes | Standardize definition | Unresolved | Cannot compute without different forecast ratios | No |
| F6 | Material | Assumption | C1–C5 | Backlog, termination and concentration disclosures | Long-range Space growth lacks a named existing moat | Obtain contract evidence or test faster fade | Weakened/unresolved | Cannot compute without inventing a path | No |
| F7 | Material | Assumption | C1–C5 | S-4 costs and dated cash balances | Paid versus remaining costs are unreconciled | Reconcile after next filing | Unresolved | Close upper bound +$0.331383 C1/C2; no-close adverse bound -$0.331383 C4/C5 | No |
| F8 | Minor | Assumption | C1–C5 | Independent roll-forward | Schedule is not a full balance sheet | Relabel or add financing sides | Supported mechanically | $0 | No |

### Workings

| Outcome | Modeled value | Reproduced before findings | Corrected value |
|---|---:|---:|---:|
| C1 | $6.7313 | $6.731259904 | **$6.482140203** |
| C2 | $3.6770 | $3.677024602 | **$3.458358013** |
| C3 | $0 | $0; -$1.232901726 unfloored | **$0; -$1.414064644 unfloored** |
| C4 | $8.9609 | $8.960906734 | **$8.934886006** |
| C5 | $7.1254 | $7.125354024 | **$7.099333296** |
| C6 | $0 | $0; -$3.569819828 unfloored | **$0; -$3.617816581 unfloored** |
| **Weighted** | **$4.439441** | **$4.439431256** | **$4.295350659** |

### Sensitivity

One joint unresolved-cash sensitivity around the corrected $4.295351 value is **$4.138812–$4.492073**.

The adverse endpoint adds $100 million of post-June spending, charges the full $229.236 million as an incremental no-close cost, and includes the omitted $1.716 million Rocket debt in close paths. Its weighted effect is -$0.156539.

The favorable endpoint treats all $229.236 million of close transaction costs as already reflected in dated balances. Its weighted effect is +$0.196722.

These are bounds, not findings. The $120 million spending estimate and transaction costs overlap. F6’s unquantifiable Space Systems weakness is excluded rather than assigned an invented haircut.

Outcome table:  ID | Name | Probability | Per-share value
---|---|---:|---:
C1 | Full-stack network | 0.34431120 | $6.4821
C2 | Network-led prime | 0.24932880 | $3.4584
C3 | Acquisition strain | 0.23086000 | $0.0000
C4 | Independent medium-lift | 0.09166500 | $8.9349
C5 | Electron-space core | 0.05383500 | $7.0993
C6 | Capital impairment | 0.03000000 | $0.0000
**Total / scenario value** |  | **1.00000000** | **$4.295351**

Change log: Finding | ID | Probability before → after | Value before → after
---|---|---|---
Exact rather than displayed-value weighting | All | unchanged → unchanged | $4.439441 weighted → $4.439431
Component-consistent P1 close EBITDA | C1/C2/C3/C6 | unchanged → unchanged | $6.7313 / $3.6770 / $0 / $0 → $6.4821 / $3.4584 / $0 / $0
Deduct $18m ATM issuance cost in no-close cash | C4/C5 | unchanged → unchanged | $8.9609 / $7.1254 → $8.9349 / $7.0993
Capital-event precedence through P10 | All | unchanged → unchanged | unchanged → unchanged
**Combined applied findings** | **All** | **1.00000000 → 1.00000000** | **$4.439441 weighted → $4.295351**