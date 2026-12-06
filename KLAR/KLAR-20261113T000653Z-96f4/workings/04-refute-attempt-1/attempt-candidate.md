# KLAR — Refute

**Result:** I reproduced the original valuation exactly, then found two valuation calculation errors and one diagnostic error. Correcting them reduces the probability-weighted scenario value from **$10.79 to $10.71 per share**. Outcome definitions and probabilities remain unchanged.

Figures are USD millions except per-share amounts. **S** means sourced fact, **D** derived calculation, and **J** judgment. Sources were retrieved through **November 12, 2026, 19:10 CT**.

## Findings

### R1 — Leverage omitted non-controlling equity

The model calculated:

\[
L=\frac{735}{735+2{,}441}=23.142317\%
\]

This omitted **$225 million of non-controlling equity** from invested capital. Klarna reported $2.441 billion of equity excluding NCI, $225 million of NCI and $2.666 billion of total equity. It also states that subsidiary AT1 securities are classified as NCI. [SEC/Klarna, H1 2026 interim report, statement of financial position p. 4 and statement of changes in equity pp. 5–6](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

Because the DCF uses consolidated operating assets and common income after NCI claims, all consolidated equity financing belongs in the invested-capital denominator:

\[
L=\frac{735}{735+2{,}441+225}
=\frac{735}{3{,}401}
=21.611291\%
\]

General debt remains $735 million: $399 million senior notes + $179 million subordinated notes + $92 million commercial paper + $65 million lease liabilities. Warehouse and financial-institution asset funding remains operating funding. [SEC/Klarna, H1 report, Notes 8–9, pp. 15–16](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

This reduces net borrowing, partly offset by lower general-debt interest:

| Outcome | Original | After R1 | Effect |
|---|---:|---:|---:|
| O1 | $20.6299 | $20.5412 | **$(0.0887)** |
| O2 | 14.2346 | 14.1231 | **(0.1115)** |
| O3 | 2.0741 | 2.0495 | **(0.0247)** |
| O4 | 0.0000 | 0.0000 | **0.0000** |
| Weighted | 10.7942 | 10.7244 | **(0.0698)** |

O4’s unfloored value falls from $(3.2320) to $(3.2411) per share, but the common-equity floor keeps its reported value at zero.

### R2 — Terminal receipt was not calculated from terminal-year components

The model set the first terminal receipt equal to period-10 owner cash multiplied by \(1+g\). That assumes every component, including general-debt interest, grows exactly at \(g\). It conflicts with the model’s explicit rules requiring interest on opening debt and terminal borrowing equal to \(L\) times terminal net investment.

I instead calculated period 11 from:

- period-10 revenue grown at \(g\);
- terminal operating ratios;
- interest on period-10 closing debt;
- terminal capex, D&A, working capital and other reinvestment;
- corrected \(L\) applied to terminal net investment.

The resulting first terminal receipts are:

| Outcome | Shortcut receipt | Recomputed receipt | Difference |
|---|---:|---:|---:|
| O1 | $983.482 | $982.024 | $(1.458) |
| O2 | 702.164 | 699.925 | (2.240) |
| O3 | 142.138 | 142.364 | 0.225 |
| O4 | (21.928) | (22.258) | (0.331) |

Per-share effects after R1:

| Outcome | After R1 | After R2 | Effect |
|---|---:|---:|---:|
| O1 | $20.5412 | $20.5211 | **$(0.0201)** |
| O2 | 14.1231 | 14.0923 | **(0.0309)** |
| O3 | 2.0495 | 2.0523 | **0.0029** |
| O4 | 0.0000 | 0.0000 | **0.0000** |
| Weighted | 10.7244 | 10.7084 | **(0.0160)** |

O4’s unfloored value declines another $0.0037 per share to $(3.2448); its reported value remains zero.

### R3 — Terminal return was measured on common income, not NOPAT

The model’s reported “return on new capital” used common income and equity reinvestment. That is an ROE-like measure, not the requested operating return.

The corrected calculation is:

\[
NOPAT=(operating\ profit+general\ debt\ interest)(1-tax)
\]

\[
reinvestment\ rate=\frac{capex-D\&A+WC+other\ reinvestment}{NOPAT}
\]

\[
RONC=\frac{g}{reinvestment\ rate}
\]

| Outcome | Terminal NOPAT | Net investment | Implied RONC | P9–P10 marginal NOPAT return |
|---|---:|---:|---:|---:|
| O1 | $1,329.724 | $323.248 | **12.3409%** | **11.9815%** |
| O2 | 1,128.554 | 413.065 | **8.1964%** | **7.9577%** |
| O3 | 284.401 | 90.556 | **7.8516%** | **7.6601%** |
| O4 | 82.973 | 69.540 | **1.7898%** | **1.7633%** |

This changes no cash flow or valuation. Only O1 exceeds the 9.51% hurdle rate.

### R4 — The 88% opening asset-funding allocation is not a sourced fact

Klarna said deposits represented **88% of funding** at June 2026. It did not say 88% of each credit or partner asset was deposit-funded. [Klarna, Q2 2026 earnings release, “Our Capital light approach,” p. 8](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm).

The model used 88% as an allocation across gross credit/partner assets. That allocation should be labeled a modeling convention, not a filing fact. It does not change total invested capital, cash flow or valuation because “other operating net assets” was the balancing residual. The correct asset-specific allocation cannot be recovered from public disclosure.

### R5 — The diluted share count remains conservative but unresolved

The retained **449.226682 million** denominator is a gross potential count. It includes options without treasury-stock proceeds and 24.738360 million subsidiary-warrant equivalents whose exchange amount depends on Klarna’s value at the exchange date. Klarna’s accounting policy instead applies treasury-stock treatment where instruments are dilutive. [SEC/Klarna, H1 report, Notes 13–14 and 17, pp. 23–28](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm); [2025 Form 20-F, Note 25, p. F-63](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

No valuation-date treasury-stock denominator can be established without valuation-dependent exchange terms and instrument-level proceeds. Consistent with the modeling rule, I did not change it.

If only the 24.738360 million valuation-dependent subsidiary equivalents were excluded, the effects would be upper bounds of:

| Outcome | Upper-bound effect |
|---|---:|
| O1 | +$1.196 |
| O2 | +0.821 |
| O3 | +0.120 |
| O4 | 0.000 |
| Weighted | **+$0.624** |

This bound is not applied.

### R6 — PriceRunner’s zero value remains unresolved, not disproved

The first-instance award was approximately $2.1 billion, but both parties appealed. Any recovery is subject to litigation-funder, insurer, former-owner and tax sharing, and Klarna recognized no asset. [SEC/Klarna, H1 report, Note 18, pp. 28–29](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

The evidence does not prove zero ultimate recovery, but it also does not establish a positive net amount or receipt date. The zero valuation remains an unresolved judgment. A signed effect cannot be computed from disclosed data.

### R7 — The SBC fade is weakly evidenced but not shown to be wrong

TTM SBC was $139 million, or **3.44% of revenue**, and FY2025 SBC was $157 million, or **4.47%**. Terminal assumptions fall to 1.5% in O1, 1.8% in O2 and 2.5% in O3–O4. Klarna supplied no long-term SBC target and said Q3 2026 would contain 2026’s highest SBC level. [SEC/Klarna, FY2025 cash-flow statement, p. F-8](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm); [Q2 release, outlook p. 9](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm).

A decline with scale is possible, so the assumption is not contradicted. No alternative path is applied because selecting one would be an unsupported judgment; its correct signed effect therefore cannot be established.

### R8 — Outcome structure, probabilities and moat classification withstand challenge

The probabilities sum exactly to one. O1 and O2 are distinct funding mechanisms; O3 is competitive commoditization; O4 explicitly excludes restructuring; O5 covers a nonviable common-equity structure. I found no overlapping tail requiring a probability change.

The outcome-dependent network and data classifications also survive:

- Klarna describes the cross-side mechanism whereby additional consumers attract merchants and additional merchants increase selection and frequency. [Klarna 2025 Form 20-F, “Compounding Network Effects,” pp. 79–80 and 153](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).
- Its first-party dataset contains SKU-level activity and transaction histories used for underwriting, personalization and advertising. [Form 20-F, “Proprietary Data, Technology Platform and AI Strategy,” pp. 97–98](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

Multihoming, rival histories and open-banking data remain explicit erosion channels, which is why these are outcome-dependent rather than structural moats. O1 is the only outcome with terminal RONC above \(r\), and O1 itself requires the network mechanism to remain effective. O2’s corrected RONC is below \(r\), so its value does not require the deposit franchise to support permanent excess returns.

No post-valuation financial result changes the evidence: Klarna scheduled Q3 2026 results for November 17, five days after the valuation date. [Klarna investor relations, “Klarna to Publish Q3 2026 Earnings on November 17, 2026,” October 22, 2026](https://investors.klarna.com/News--Events/news/news-details/2026/Klarna-to-Publish-Q3-2026-Earnings-on-November-17-2026/default.aspx).

## Corrections and independent checks

### Constants

**\(r=9.5100\%=5.10\%+4.41\%\); valuation date November 12, 2026; diluted shares 449.226682 million; excess assets $0; corrected \(L=21.611291\%\); schedules in USD millions.**

The 5.10% term is Treasury’s November 12, 2026 nominal 10-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% term is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP. [NYU Stern/Damodaran, Equity Risk Premium update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). The sum was independently reproduced with decimal arithmetic.

### Trailing baseline

| Line | FY2025 | H1 2026 | H1 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $3,509 | $2,054 | $1,524 | **$4,039** |
| Common net income | (294) | (1) | (153) | **(142)** |
| D&A and impairments | 125 | 44 | 77 | **92** |
| Capex | 30 | 16 | 14 | **32** |
| Working-capital investment | 172 | (12) | (165) | **325** |
| SBC expense | 157 | 67 | 85 | **139** |

Each TTM result is FY2025 + H1 2026 − H1 2025. The annual inputs come from Klarna’s audited statements; the interim inputs come from the H1 profit-and-loss and cash-flow statements. [2025 Form 20-F, consolidated cash flows p. F-8 and EPS Note 25 p. F-63](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm); [H1 report, statements pp. 2 and 7](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

Core TTM owner cash before consumer-receivable investment and its operating funding is unchanged:

\[
-142+92-32-325=\boxed{-407}
\]

This is **(10.08)% of TTM revenue**. A complete historical bridge cannot be established without allocating deposits, warehouse funding, receivable sales and liquidity securities consistently; summing their gross cash-flow lines would double-count the bank funding cycle.

### Valuation-date roll-forward

Cash generated or spent after June 30 and before November 12 remains excluded from DCF receipts. The retained estimated roll-forward is:

| Component | Amount |
|---|---:|
| Revenue | $1,476.935 |
| D&A | 31.606 |
| Capex | 11.520 |
| Working-capital investment | 7.385 |
| Other reinvestment | 39.877 |
| Net investment | **27.176** |

Corrected valuation-date invested capital is $3,428.176 million and opening general debt is $740.873 million.

### Period-1 tests

FY2026 revenue guidance was $4.08–4.16 billion and Q3 guidance was $940–980 million. [Klarna Q2 release, financial outlook pp. 9–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm). The FY2026 guide is only a benchmark because period 1 ends November 12, 2027.

| Outcome | P1 revenue | Vs. FY26 midpoint | Vs. Q2 annualized | Margin after general interest | Capex | D&A | Tax assumption |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $4,866.81 | +18.13% | +16.77% | 11.93% | $38.93 | $102.20 | 30% |
| O2 | 4,876.32 | +18.36% | +16.99% | 10.44% | 39.01 | 102.40 | 30% |
| O3 | 4,268.26 | +3.60% | +2.41% | 5.70% | 42.68 | 93.90 | 30% |
| O4 | 3,655.07 | (11.28)% | (12.31)% | (4.82)% | 25.59 | 84.07 | 0% |

O1 and O2 exceed the run rate because their retained mechanisms assume FY2027 GMV growth of 18% and 15%, respectively, plus higher product mix/take rates. O4’s decline follows its credit-retrenchment mechanism. O1/O2 capex and D&A are higher in dollars but approximately preserve their opening revenue ratios. O3’s 1.0% capex ratio is above the H1 0.78% rate and remains an explicit competitive-investment assumption rather than a calculation error.

### Corrected valuations

| Outcome | Explicit PV | Terminal PV | Unfloored equity | Per share | Zero-net-borrowing sensitivity |
|---|---:|---:|---:|---:|---:|
| O1 | $3,137.21 | $6,081.40 | $9,218.60 | **$20.52** | $19.30 |
| O2 | 1,996.18 | 4,334.44 | 6,330.62 | **14.09** | 12.56 |
| O3 | 103.23 | 818.73 | 921.97 | **2.05** | 1.70 |
| O4 | (1,345.63) | (112.03) | (1,457.66) | **0.00** | 0.00 |
| O5 | — | — | 0.00 | **0.00** | — |

Corrected rate sensitivities:

| Outcome | \(r-100\) bp | \(r\) | \(r+100\) bp |
|---|---:|---:|---:|
| O1 | $24.95 | $20.52 | $17.30 |
| O2 | 17.23 | 14.09 | 11.81 |
| O3 | 2.60 | 2.05 | 1.65 |
| O4 | 0.00 | 0.00 | 0.00 |

### Corrected owner-cash schedules

The operating assumptions remain unchanged; these schedules apply corrected \(L\) and interest. Period \(t\) ends on November 12 of the stated year.

#### O1 — Capital-light network

| P | End | Revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | $4,866.81 | $191.46 | $102.20 | $38.93 | $48.67 | $219.01 | $44.17 | $31.23 | $28.52 |
| 2 | 2028 | 5,642.48 | 340.74 | 112.85 | 50.78 | 45.14 | 242.63 | 48.78 | 163.81 | 136.60 |
| 3 | 2029 | 6,364.08 | 507.32 | 120.92 | 63.64 | 44.55 | 254.56 | 52.26 | 317.75 | 241.95 |
| 4 | 2030 | 7,024.96 | 666.15 | 126.45 | 77.27 | 42.15 | 266.95 | 56.17 | 462.40 | 321.52 |
| 5 | 2031 | 7,586.96 | 807.27 | 128.98 | 91.04 | 37.93 | 273.13 | 59.03 | 593.17 | 376.62 |
| 6 | 2032 | 8,089.76 | 923.98 | 129.44 | 105.17 | 40.45 | 275.05 | 62.94 | 695.69 | 403.36 |
| 7 | 2033 | 8,545.16 | 1,028.65 | 128.18 | 119.63 | 42.73 | 273.45 | 66.48 | 787.51 | 416.95 |
| 8 | 2034 | 8,909.46 | 1,106.67 | 133.64 | 133.64 | 44.55 | 267.28 | 67.39 | 862.23 | 416.86 |
| 9 | 2035 | 9,233.09 | 1,167.29 | 138.50 | 138.50 | 46.17 | 258.53 | 65.85 | 928.44 | 409.89 |
| 10 | 2036 | 9,510.09 | 1,200.85 | 142.65 | 142.65 | 47.55 | 266.28 | 67.82 | 954.84 | 384.94 |

First terminal receipt: revenue $9,795.39; NOPAT $1,329.72; net investment $323.25; net borrowing $69.86; owner cash **$982.02**.

#### O2 — Deposit-bank expansion

| P | End | Revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | $4,876.32 | $140.71 | $102.40 | $39.01 | $48.76 | $219.43 | $44.26 | $(19.84) | $(18.11) |
| 2 | 2028 | 5,632.62 | 254.34 | 112.65 | 50.69 | 45.06 | 259.10 | 52.34 | 64.48 | 53.77 |
| 3 | 2029 | 6,358.18 | 379.40 | 120.81 | 63.58 | 44.51 | 292.48 | 60.46 | 160.10 | 121.91 |
| 4 | 2030 | 6,999.72 | 504.82 | 125.99 | 77.00 | 42.00 | 314.99 | 66.56 | 263.39 | 183.14 |
| 5 | 2031 | 7,559.69 | 629.23 | 128.51 | 90.72 | 37.80 | 325.07 | 70.25 | 374.41 | 237.73 |
| 6 | 2032 | 8,062.17 | 739.65 | 128.99 | 104.81 | 40.31 | 330.55 | 74.92 | 467.90 | 271.29 |
| 7 | 2033 | 8,517.61 | 833.44 | 127.76 | 119.25 | 42.59 | 340.70 | 80.99 | 539.66 | 285.72 |
| 8 | 2034 | 8,913.78 | 905.98 | 133.71 | 133.71 | 44.57 | 338.72 | 82.83 | 605.52 | 292.75 |
| 9 | 2035 | 9,270.33 | 969.24 | 139.05 | 139.05 | 46.35 | 343.00 | 84.14 | 664.03 | 293.16 |
| 10 | 2036 | 9,548.44 | 996.08 | 143.23 | 143.23 | 47.74 | 353.29 | 86.67 | 681.71 | 274.83 |

First terminal receipt: revenue $9,834.89; NOPAT $1,128.55; net investment $413.07; net borrowing $89.27; owner cash **$699.92**.

#### O3 — Checkout commoditization

| P | End | Revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | $4,268.26 | $(35.08) | $93.90 | $42.68 | $21.34 | $128.05 | $21.22 | $(112.03) | $(102.30) |
| 2 | 2028 | 4,476.76 | 7.38 | 98.49 | 53.72 | 22.38 | 125.35 | 22.25 | (73.34) | (61.15) |
| 3 | 2029 | 4,647.98 | 57.47 | 97.61 | 65.07 | 23.24 | 116.20 | 23.10 | (26.33) | (20.05) |
| 4 | 2030 | 4,779.18 | 90.01 | 100.36 | 76.47 | 23.90 | 105.14 | 22.72 | 7.59 | 5.28 |
| 5 | 2031 | 4,908.69 | 121.33 | 98.17 | 88.36 | 24.54 | 93.27 | 23.34 | 36.68 | 23.29 |
| 6 | 2032 | 5,017.06 | 147.96 | 100.34 | 100.34 | 25.09 | 80.27 | 22.77 | 65.37 | 37.90 |
| 7 | 2033 | 5,147.54 | 168.91 | 102.95 | 102.95 | 25.74 | 72.07 | 21.14 | 92.24 | 48.84 |
| 8 | 2034 | 5,271.08 | 185.87 | 105.42 | 105.42 | 26.36 | 63.25 | 19.37 | 115.62 | 55.90 |
| 9 | 2035 | 5,387.00 | 202.63 | 107.74 | 107.74 | 26.94 | 59.26 | 18.63 | 135.07 | 59.63 |
| 10 | 2036 | 5,521.68 | 207.93 | 110.43 | 110.43 | 27.61 | 60.74 | 19.09 | 138.67 | 55.90 |

First terminal receipt: revenue $5,659.72; NOPAT $284.40; net investment $90.56; net borrowing $19.57; owner cash **$142.36**.

#### O4 — Credit retrenchment

| P | End | Revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027 | $3,655.07 | $(446.81) | $84.07 | $25.59 | $(36.55) | $(182.75) | $(60.03) | $(229.05) | $(209.16) |
| 2 | 2028 | 3,285.49 | (528.05) | 78.85 | 26.28 | (26.28) | (131.42) | (45.44) | (363.22) | (302.88) |
| 3 | 2029 | 3,061.19 | (461.49) | 73.47 | 30.61 | (15.31) | (91.84) | (32.42) | (343.91) | (261.87) |
| 4 | 2030 | 2,941.15 | (342.57) | 67.65 | 38.23 | (5.88) | (29.41) | (13.98) | (291.85) | (202.93) |
| 5 | 2031 | 2,905.85 | (253.51) | 66.83 | 46.49 | 0.00 | 0.00 | (4.40) | (237.57) | (150.84) |
| 6 | 2032 | 2,911.15 | (164.68) | 64.05 | 55.31 | 2.91 | 14.56 | 1.89 | (171.53) | (99.45) |
| 7 | 2033 | 2,954.81 | (97.15) | 65.01 | 65.01 | 5.91 | 29.55 | 7.66 | (124.95) | (66.15) |
| 8 | 2034 | 3,013.91 | (30.96) | 66.31 | 66.31 | 6.03 | 45.21 | 11.07 | (71.12) | (34.38) |
| 9 | 2035 | 3,068.16 | 31.95 | 67.50 | 67.50 | 6.14 | 61.36 | 14.59 | (20.96) | (9.25) |
| 10 | 2036 | 3,114.18 | 32.10 | 68.51 | 68.51 | 6.23 | 62.28 | 14.81 | (21.60) | (8.71) |

First terminal receipt: revenue $3,160.90; NOPAT $82.97; net investment $69.54; net borrowing $15.03; owner cash **$(22.26)**. The resulting negative equity value is floored at zero under the accepted owner-funding convention.

### Fade and balance-sheet tests

| Outcome | Corrected value | Terminal using period-5 ratios | Difference |
|---|---:|---:|---:|
| O1 | $20.52 | $17.46 | $(3.06) |
| O2 | 14.09 | 11.03 | (3.06) |
| O3 | 2.05 | 0.77 | (1.28) |
| O4 | 0.00 | 0.00 | 0.00 |

The fade is favorable to O1–O3, but the sensitivity was already disclosed and does not establish that the outcome-specific fade is wrong.

Each corrected operating balance sheet rolls forward by net investment, and debt rolls by corrected net borrowing. Maximum reproduced balance error was below \(2\times10^{-24}\) million, effectively zero.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model excluded $225m of NCI/AT1 equity from consolidated invested capital. Correct \(L=735/(735+2,441+225)=21.611291\%\), not 23.142317%. | Confirmed | Yes | Exact: O1 $(0.0887); O2 $(0.1115); O3 $(0.0247); O4 $0 reported, $(0.0091) unfloored; O5 $0; weighted **$(0.0698)**. |
| **R2** | Calculation error | Terminal owner cash was multiplied by \(1+g\) rather than rebuilding the first terminal year with interest on period-10 closing debt and terminal borrowing on terminal investment. | Confirmed | Yes | Exact after R1: O1 $(0.0201); O2 $(0.0309); O3 +$0.0029; O4 $0 reported, $(0.0037) unfloored; O5 $0; weighted **$(0.0160)**. |
| **R3** | Calculation error | Terminal returns used common income and equity reinvestment rather than NOPAT and total operating reinvestment. Correct terminal RONCs are 12.34%, 8.20%, 7.85% and 1.79%. | Confirmed | Yes | **$0** for every outcome and weighted value; diagnostic only. |
| **R4** | Assumption | “Deposits are 88% of funding” does not establish an 88% allocation to every gross credit/partner asset. Relabel it as an allocation judgment. | Partly confirmed | Yes, disclosure only | **$0** for every outcome and weighted value; total invested capital and cash flows are unchanged. |
| **R5** | Assumption | Gross 449.226682m share count includes valuation-dependent subsidiary equivalents and ignores treasury-stock proceeds. Correct current dilution cannot be established. | Unresolved | No | Upper bound from excluding only 24.738360m subsidiary equivalents: O1 +$1.196; O2 +$0.821; O3 +$0.120; O4 $0; weighted **+$0.624**. |
| **R6** | Assumption | PriceRunner was valued at zero despite a $2.1bn first-instance award, but appeal, sharing, tax and timing prevent a supported net value. | Unresolved | No | Cannot compute: net entitlement and timing are undisclosed. |
| **R7** | Assumption | Terminal SBC ratios fall below the 3.44% TTM rate without a company long-term target. Evidence does not establish that the fade is wrong. | Unresolved | No | Cannot compute a correct effect without inventing an alternative SBC path. |
| **R8** | Assumption | Challenge to outcome exclusivity, probabilities and moat support. Outcomes remain distinct; probability rationales contain supporting and contrary evidence; only O1 earns above \(r\), conditional on its named whole-company network/data moats. | Rejected | No | **$0** for every outcome and weighted value. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 — Capital-light network | $20.63 | **$20.52** |
| O2 — Deposit-bank expansion | 14.23 | **14.09** |
| O3 — Checkout commoditization | 2.07 | **2.05** |
| O4 — Credit retrenchment | 0.00 | **0.00** |
| O5 — Resolution event | 0.00 | **0.00** |
| **Probability-weighted** | **$10.79** | **$10.71** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital-light network | 23% | **$20.52** |
| O2 | Deposit-bank expansion | 39% | **14.09** |
| O3 | Checkout commoditization | 24% | **2.05** |
| O4 | Credit retrenchment | 11% | **0.00** |
| O5 | Resolution event | 3% | **0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$10.71** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 23% → 23% | $20.63 → $20.54 |
| R1 | O2 | 39% → 39% | $14.23 → $14.12 |
| R1 | O3 | 24% → 24% | $2.07 → $2.05 |
| R1 | O4 | 11% → 11% | $0.00 → $0.00 |
| R1 | Weighted | 100% → 100% | $10.79 → $10.72 |
| R2 | O1 | 23% → 23% | $20.54 → $20.52 |
| R2 | O2 | 39% → 39% | $14.12 → $14.09 |
| R2 | O3 | 24% → 24% | $2.05 → $2.05 |
| R2 | O4 | 11% → 11% | $0.00 → $0.00 |
| R2 | Weighted | 100% → 100% | $10.72 → **$10.71** |
| R3 | O1–O4 | Unchanged | Valuations unchanged; terminal-return diagnostics corrected |
| R4 | O1–O4 | Unchanged | Valuations unchanged; funding allocation relabeled as judgment |