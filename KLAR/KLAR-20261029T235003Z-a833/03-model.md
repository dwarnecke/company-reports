Completed the KLAR model stage. The probability-weighted scenario value is **$11.98 per diluted share**.

The full deliverable—with source locators, assumption register, annual income/owner-cash schedules, operating-balance-sheet roll-forwards, partition tests, and sensitivities—is in [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/KLAR-20261029T235003Z-a833/model.md:1). The reproducible `[decimal]` calculation workbook is [model.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/KLAR-20261029T235003Z-a833/model.ps1:1).

All amounts below are USD millions except per-share figures. The schedules use the unchanged valuation date, 2026-10-29, and 379.360221 million diluted shares.

### Annual outcome schedules

Each sequence runs from P1 ending 2027-10-29 through P10 ending 2036-10-29. Figures are derived.

| Outcome | Annual revenue, P1→P10 | Annual common NI, P1→P10 | Annual owner cash, P1→P10 |
|---|---|---|---|
| O1 Network compounds | 4,822; 5,536; 6,301; 7,057; 7,707; 8,235; 8,707; 9,075; 9,369; 9,626 | 116; 255; 428; 595; 708; 803; 910; 1,006; 1,099; 1,192 | −5; 117; 264; 418; 508; 597; 675; 743; 808; 847 |
| O2 Payment utility | 4,549; 4,940; 5,296; 5,666; 5,939; 6,213; 6,388; 6,587; 6,758; 6,944 | −27; 71; 159; 268; 317; 367; 383; 423; 438; 460 | −109; −18; 63; 172; 216; 261; 281; 311; 323; 335 |
| O3 Credit retreat | 3,931; 3,384; 3,119; 3,095; 3,145; 3,227; 3,311; 3,381; 3,448; 3,495 | −768; −1,014; −589; −254; −116; −18; 18; 45; 69; 66 | −788; −1,065; −623; −275; −132; −31; 11; 35; 62; 55 |
| O4 Trust fracture | 3,541; 3,038; 2,713; 2,483; 2,337; 2,240; 2,169; 2,110; 2,072; 2,042 | −333; −442; −367; −294; −215; −175; −129; −98; −86; −89 | −287; −394; −329; −264; −192; −154; −110; −81; −69; −68 |
| O5 Resolution loss | 3,048; 1,769; 637; then 0 | −1,830; −2,987; −2,991; then 0 | −1,997; −3,173; −3,109; then 0 |

The policy owner-cash bridges for P1 are:

| Outcome | P1 bridge |
|---|---|
| O1 | `116 + 106 D&A − 58 capex − 72 WC − 96 other = −4`; −5 unrounded |
| O2 | `−27 + 100 − 45 − 36 − 100 = −108`; −109 unrounded |
| O3 | `−768 + 90 − 31 − (−39) − 118 = −788` |
| O4 | `−333 + 78 − 25 − (−35) − 42 = −287` |
| O5 | `−1,830 + 61 − 15 − 91 − 122 = −1,997` |

SBC remains an expense and is never added back.

### Partition-rule results

The ordered rule tests O5 resolution, O4 trust failure, O3 credit retreat, and O1 compounding before assigning the residual to O2.

- O1 remains O2 through P8 and passes O1 in P9–P10, after two consecutive periods with TMD growing faster than GMV, TMD margin above 45%, owner-cash margin above 8%, and the required channel/engagement evidence.
- O2 remains the residual in every period.
- O3 passes in P2 when PCL/GMV reaches 1.55% while credit is retrenched and funding capacity fails.
- O4 passes in P2 when the trust cause is joined by a material restriction and two adverse major-partner terms.
- O5 provisionally meets O3 in P1–P2, then the formal-resolution condition supersedes it in P3.

Every tested annual variable and pass flag appears in the full report. The five outcomes remain mutually exclusive and exhaustive.

### Period-1 construction

P1 combines 64/92 of guided Q4 with 302/365 of the outcome’s 2027 economics. The operating revenue run rate is approximately $4.118 billion after removing Q2’s $69 million forward-flow gain and income attributed to excess assets. FY2026 guidance midpoint is $4.120 billion revenue and $290 million AOI.

| Outcome | P1 revenue | AOI margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 4,822 | 9.2% | 58 | 106 | 42 |
| O2 | 4,549 | 5.7% | 45 | 100 | 18 |
| O3 | 3,931 | −12.1% | 31 | 90 | 16 |
| O4 | 3,541 | −1.3% | 25 | 78 | 14 |
| O5 | 3,048 | −51.4% | 15 | 61 | 12 |

O1 and O2 exceed guidance/run rate because most of P1 is a subsequent-year channel rollout period. No undisclosed contract minimum is assumed. O4 and O5 fall more than 10% below the run rate because partner/trust contraction and resolution are their defining mechanisms. O1/O2 increase capex for channel and product investment; O4/O5 cut capex and experience D&A runoff. Tax uses 25% of positive pre-tax income with a 0.4%-of-revenue floor because Q2’s 66.7% ETR was distorted by jurisdictional losses without recognized tax benefits.

Cash generated or spent between the 2026-06-30 balance sheet and valuation date is excluded from future receipts and represented by a $20 million operating-invested-capital catch-up.

### Terminal economics and valuation

| Outcome | P10 owner-cash margin | `g` | Terminal RONIC | Reinvestment rate | PV explicit | PV terminal | Excess assets | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8.8% | 2.75% | 9.50% | 28.95% | 2,722 | 5,622 | 1,260 | **$25.32** |
| O2 | 4.8% | 2.50% | 9.18% | 27.23% | 941 | 2,136 | 1,260 | **$11.43** |
| O3 | 1.6% | 1.50% | 9.18% | 16.34% | −2,317 | 303 | 1,260 | **$0.00** |
| O4 | −3.4% | −1.00% | Not meaningful | Not meaningful | −1,406 | −277 | 1,260 | **$0.00** |
| O5 | Resolution | None | None | None | −6,880 | 0 | 0 | **$0.00** |

O3, O4 and O5 have unfloored per-share values of −$1.99, −$1.11 and −$18.14 respectively. O5 receives no excess-asset addition because resolution consumes the operating and financial cushions before common recovery.

O1’s 32-basis-point terminal return premium over the 9.18% hurdle is supported only by the research-classified structural regulatory/funding position. Outcome-dependent network and data advantages fade by P10. O2 and O3 earn no terminal return premium.

| Outcome | `r−100 bp` | Central | `r+100 bp` | P5-ratios/no-fade |
|---|---:|---:|---:|---:|
| O1 | $30.19 | $25.32 | $21.79 | $24.46 |
| O2 | $13.24 | $11.43 | $10.11 | $10.37 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

The unfloored rate sensitivities for O3/O4/O5 are disclosed in the report.

The model assumes sustainable refinancing of the existing $1.687 billion debt but zero net borrowing. Owners supply modeled shortfalls at 9.18% without additional shares. That support is required in O1 P1, O2 P1–P2, O3 P1–P6, every O4 period, and O5 through resolution.

Primary evidence includes Klarna’s [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), [Q2 2026 interim statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), [Q2 earnings release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm), and [Form F-1](https://www.sec.gov/Archives/edgar/data/2003292/000162828025012824/klarnagroupplcf-1.htm), retrieved 2026-10-29 20:42 CDT. Precise page, section, and note locators are in the report.

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Initial forward DCF | O1 | 0.27 → 0.27 | Not modeled → $25.32 |
| Initial forward DCF | O2 | 0.45 → 0.45 | Not modeled → $11.43 |
| Common floor binds | O3 | 0.17 → 0.17 | Not modeled → −$1.99 unfloored / $0.00 reported |
| Common floor binds | O4 | 0.08 → 0.08 | Not modeled → −$1.11 unfloored / $0.00 reported |
| Resolution recovery zero | O5 | 0.03 → 0.03 | Not modeled → −$18.14 unfloored / $0.00 reported |

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Network compounds | 0.27 | $25.32 |
| O2 | Payment utility | 0.45 | $11.43 |
| O3 | Credit retreat | 0.17 | $0.00 |
| O4 | Trust fracture | 0.08 | $0.00 |
| O5 | Resolution loss | 0.03 | $0.00 |
| **Total / scenario value** |  | **1.00** | **$11.98** |