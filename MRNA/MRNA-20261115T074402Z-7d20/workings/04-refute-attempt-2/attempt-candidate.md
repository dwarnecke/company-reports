# Moderna, Inc. (NASDAQ: MRNA) — Refute stage

The independent rebuild finds four applied errors: three debt/interest formula errors and one double-counting of convertible-note dilution. It also corrects the terminal-moat rationale. The corrected probability-weighted scenario value is **$23.18 per share**, versus **$22.39** modeled. Outcomes and probabilities remain unchanged.

**Evidence labels:** Fact = directly reported; Derived = reproduced calculation; Judgment = analytical assumption. USD millions except shares and per-share amounts.

## Findings

### R1 — Leverage used principal debt instead of balance-sheet debt

**Confirmed calculation error; applied.** The model used $3,627 million of contractual principal and finance leases to calculate \(L\). The policy specifically requires the latest balance sheet’s debt. Moderna reported carrying debt of $591 million for the term loan, $2,958 million for the convertible notes and $27 million of current finance-lease liabilities:

\[
\text{Debt}=591+2{,}958+27=3{,}576
\]

\[
\text{Invested capital}=3{,}576+6{,}837-3{,}976=6{,}437
\]

\[
L=3{,}576/6{,}437=\mathbf{55.5538294\%}
\]

rather than 55.9032059%. Source: [Moderna Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Balance Sheets, page 6; Notes 10–11, pages 24–27.

This slightly reduces modeled net borrowing. Weighted effect: **−$0.0179 per share**.

### R2 — One blended interest rate was incorrectly applied to every debt dollar

**Confirmed calculation error; applied.** The model applied 1.4028% to all opening debt and new borrowing through period 5. That rate is merely \(600/3{,}627\times8.48\%\). It cannot be applied to debt additions or reductions because the instruments differ:

- The $3.0 billion convertible carries 0% regular interest.
- The $600 million secured facility bore 9.23% at September 30, subsequently reduced 75 basis points to a derived 8.48%.
- New borrowing under the facility therefore costs 8.48%; debt reduction first repays the expensive facility tranche.

Sources: [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Note 11, pages 25–27; [Moderna, “Outlines Next Phase of Growth at Analyst Day”](https://earnings-documents-prod.s3.amazonaws.com/company-events/6c5632ad-8713-4dd7-8c00-899c5a3ceb8e/press%20release.pdf), “Financial Updates,” paragraphs 57–65.

The correction reduces O1 and O2 because their incremental investment attracts expensive borrowing, but increases O3 because disinvestment repays expensive debt. Weighted effect: **−$0.0085 per share**.

### R3 — Period 6 charged a full year of refinancing interest on the convertible

**Confirmed calculation error; applied.** The convertible bears 0% and matures March 1, 2032. Period 6 runs November 16, 2031–November 15, 2032. Refinancing interest should therefore apply to the convertible for only 259 of the period’s 366 days, not the full year. Source: [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Note 11, pages 25–27.

Weighted effect: **+$0.0867 per share**.

### R4 — Intismeran’s current regulatory standing was incorrectly called a moat

**Confirmed assumption error; applied to the rationale, with no value change.** Intismeran remains investigational. Moderna and Merck are preparing submissions and a potential launch “subject to regulatory approval”; no current approval or reimbursement standing protects it. The research-stage “Not moats” table was right and the model-stage terminal explanation was wrong. Source: [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm), “Oncology Therapeutics,” paragraphs 61–64.

The corrected terminal rationale for O1 and O2 is:

- Issued intismeran patent claims: protected IP, ending at expiry, invalidation or design-around.
- The exercised, asset-specific Merck collaboration: outcome-dependent cornered resource, ending at termination, renegotiation or displacement of the combination economics.

Moderna reports one segment, so both remain assigned to the whole company. Sources: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), Item 1, “Intismeran,” pages 29–30, and “Third-Party Strategic Alliances,” pages 25–26.

### R5 — The specifically identified U.S. patent expires before the five-year fade ends

**Partly confirmed; not applied.** U.S. Patent 12,582,609 has an adjusted expiration of March 13, 2040, approximately 3.326 years after period 10 rather than the five years used in the model. A mechanical fade shortened to that date would reduce final corrected values by:

- O1: **−$0.1068**
- O2: **−$0.0981**
- Weighted: **−$0.0766**

However, patent expiry alone does not establish that all intismeran excess returns end then. The signed Merck collaboration remains an existing outcome-dependent barrier, and Moderna reports another allowed U.S. patent, trade secrets and foreign rights. The five-year duration remains uncertain, but the evidence does not justify applying the patent-only sensitivity. Sources: [USPTO Patent Center, application 15/769,710](https://patentcenter.uspto.gov/applications/15769710), bibliographic and patent-term records; readable [U.S. Patent 12,582,609](https://patents.google.com/patent/US12582609B2/en), front page and claim 1; [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), “Intismeran.”

### R6 — The convertible was counted as both debt and 14 million shares

**Confirmed calculation error; applied.** This is the largest error. The model retained and refinanced the full $3.0 billion convertible as debt while also adding approximately 14 million conversion shares to the denominator.

The filing says the notes:

- are accounted for entirely as a liability;
- may settle in cash, shares or a combination;
- were not convertible at September 30; and
- are accompanied by capped calls covering approximately 14 million shares, intended to reduce dilution.

Under the model’s constant-share policy, the debt-form representation is internally consistent: retain the liability and exclude its conversion shares. Sources: [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Note 11, pages 26–27; Note 15, pages 31–32.

Corrected diluted shares are:

\[
404.620975\text{ cover-page shares}+24.000\text{ equity-award dilution}
=\mathbf{428.620975\ million}
\]

rounded to **428.621 million**, instead of 442.621 million. The 24 million is the latest profitable quarter’s treasury-stock-method effect and remains an estimate. Weighted effect: **+$0.7332 per share**.

### R7 — Period-1 revenue lacks disclosed 2027 price and volume inputs

**Unresolved assumption; not applied.** O1–O3 period-1 revenue is materially above the 2026 guidance midpoint, but Moderna has not published quantitative 2027 revenue, intismeran price, eligible treated patients, government-contract minimum quantities or respiratory net prices. The figures are outcome judgments rather than source-derived forecasts.

No correction can be computed without those missing inputs. Source: [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm), “2026 Financial Framework”; [Analyst Day release](https://earnings-documents-prod.s3.amazonaws.com/company-events/6c5632ad-8713-4dd7-8c00-899c5a3ceb8e/press%20release.pdf), paragraphs 17–31 and 55–65.

### R8 — Terminal margins and the period 5–10 fade remain weakly evidenced

**Unresolved assumption; not applied.** No disclosed commercial intismeran price, per-patient manufacturing cost or mature commercial expense supports O1’s 29% or O2’s 16% period-10 net margin. Holding period-5 EBIT, D&A, capex and working-capital ratios through periods 6–10 reproduces the prior model’s sensitivity:

| Outcome | Modeled value | Period-5 ratios held | Signed effect |
|---|---:|---:|---:|
| O1 | $45.62 | $22.52 | **−$23.10 estimate** |
| O2 | $14.70 | $2.62 | **−$12.08 estimate** |
| O3 | $4.98 | $0.00 | **−$4.98 estimate** |
| Weighted | $22.39 | $8.73 | **−$13.66 estimate** |

This is a sensitivity, not evidence that the modeled path is wrong, and is not combined with the corrected value.

### R9 — The November 13 officer-retirement filing was omitted

**Confirmed outside discrepancy; not applied.** A November 13 Form 8-K reports Chief Legal Officer Shannon Klinger’s March 31, 2027 retirement, $1.6283 million severance and litigation-contingent bonuses of $2.5 million and up to $5.5 million. Source: [Moderna November 13, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000205/mrna-20261113.htm), Item 5.02.

The quantified payments total $9.6283 million, or $0.0225 per corrected share if immediate and wholly incremental. Their actual effect cannot be established because bonus outcomes and timing are uncertain, COBRA cost is undisclosed, and the aggregate SG&A schedules may already absorb the compensation. No outcome or probability changes.

No filing published after the November 15 valuation date was available. Primary sources were retrieved or rechecked November 15, 2026, through 03:03 CST.

## Corrections

**Constants —** \(r=5.15\%\) Treasury 10-year par yield observed November 13, 2026 + 4.41% Damodaran trailing-12-month adjusted-payout implied ERP dated November 1, 2026 = **9.56%**; valuation date **November 15, 2026**; security **Moderna, Inc. common stock, Nasdaq: MRNA**; diluted shares **428.621 million**; excess assets **$3,976 million**; corrected \(L=55.5538294\%\); schedules in USD millions.

The rate sources confirm the original model: [U.S. Treasury Daily Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13 row and 10-year column; [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.” The decimal recomputation is \(0.0515+0.0441=0.0956\), with no intermediate rounding.

### TTM baseline recheck

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM ended Sep. 30, 2026 |
|---|---:|---:|---:|---:|
| Revenue | 1,944 | 1,847 | 1,266 | **2,525** |
| Net income attributable to common | (2,822) | (1,963) | (1,996) | **(2,789)** |
| D&A | 215 | 190 | 148 | **257** |
| Capex | 192 | 146 | 153 | **185** |
| Working-capital investment | (216) | 1,287 | 1,339 | **(268)** |

Each TTM amount is derived as FY2025 + current YTD − prior YTD. The required owner-cash bridge before borrowing is:

\[
-2{,}789+257-185-(-268)=\mathbf{-2{,}449}
\]

The baseline, one-offs, five-year history and SBC treatment reproduce without error. Sources: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), Statements of Operations and Cash Flows; [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), Statements of Operations and Cash Flows.

### Outcome and probability challenge

The five mechanisms remain mutually exclusive:

- O1 requires melanoma plus a material additional oncology franchise.
- O2 limits oncology success to melanoma.
- O3 makes oncology commercially immaterial but reaches self-funding through vaccines and licensed economics.
- O4 remains a going concern requiring continuing owner funding.
- O5 is the separate restructuring/default mechanism with zero common recovery.

O4 and O5 therefore do not overlap, and O1’s additional-tumor condition separates it from O2. Each probability rationale has supporting and contrary primary evidence. The total independently recomputes to exactly:

\[
0.34+0.41+0.17+0.06+0.02=\mathbf{1.00}
\]

No sourced finding warrants changing an outcome or probability.

### Period-1 test

Period 1 ends November 15, 2027. FY2026 guidance is 15%–25% revenue growth, implying $2,235.6–$2,430.0 million and a $2,332.8 million midpoint. Nine-month revenue of $1,847 million leaves midpoint Q4 revenue of $485.8 million; 46 of Q4’s 92 days remain after the valuation date, producing a $242.9 million timing allocation.

| Outcome | Revenue | Net margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 3,100 | (55.6%) | 200 | 250 | 25 |
| O2 | 3,000 | (57.7%) | 200 | 250 | 25 |
| O3 | 2,700 | (62.3%) | 160 | 250 | 20 |
| O4 | 2,300 | (121.4%) | 125 | 250 | 20 |
| O5 | 2,000 | (135.0%) | 100 | 250 | 20 |
| FY2026 guidance | 2,235.6–2,430.0 | No NI guide | ~200 | None | Negligible |
| Q3 annualized, settlement-adjusted | 5,252 | 12.8% | 188 | 272 | 36 |

O1–O3 are 32.9%, 28.6% and 15.7% above the FY2026 midpoint because period 1 is predominantly 2027 and assumes outcome-specific product ramps. R7 records that the exact ramp lacks quantitative company inputs. Every outcome is more than 10% below the annualized Q3 revenue rate because Q3 is Moderna’s respiratory seasonal peak; the full-year guidance contradicts using that quarter as a twelve-month run rate.

The September 30 balance sheet remains the valuation-date proxy. No filed data establish cash generated or spent between September 30 and November 15, so no unreported pre-valuation movement is inserted into period 1.

### Corrected annual owner-cash schedules

`t` ends each November 15 from 2027 through 2036. Net borrowing uses corrected \(L\). Each row follows:

\[
FCFE=NI+D\&A-Capex-WC+Net\ borrowing
\]

| Outcome | t | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | FCFE |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1 | 3,100.0 | (1,724.0) | 250.0 | 200.0 | 62.0 | 6.7 | (1,729.3) |
| O1 | 2 | 3,700.0 | (1,055.0) | 277.5 | 259.0 | 74.0 | 30.8 | (1,079.6) |
| O1 | 3 | 4,600.0 | (347.7) | 322.0 | 345.0 | 92.0 | 63.9 | (398.8) |
| O1 | 4 | 5,600.0 | 440.8 | 364.0 | 420.0 | 112.0 | 93.3 | 366.2 |
| O1 | 5 | 6,400.0 | 946.9 | 384.0 | 448.0 | 128.0 | 106.7 | 861.6 |
| O1 | 6 | 7,100.0 | 1,432.3 | 411.8 | 511.2 | 127.8 | 126.2 | 1,331.4 |
| O1 | 7 | 7,700.0 | 1,794.3 | 431.2 | 569.8 | 115.5 | 141.2 | 1,681.4 |
| O1 | 8 | 8,200.0 | 2,083.0 | 442.8 | 623.2 | 98.4 | 154.9 | 1,959.1 |
| O1 | 9 | 8,650.0 | 2,387.7 | 449.8 | 674.7 | 86.5 | 173.0 | 2,249.3 |
| O1 | 10 | 9,000.0 | 2,610.4 | 450.0 | 720.0 | 90.0 | 200.0 | 2,450.4 |
| O2 | 1 | 3,000.0 | (1,730.0) | 250.0 | 200.0 | 60.0 | 5.6 | (1,734.4) |
| O2 | 2 | 3,400.0 | (1,292.4) | 255.0 | 204.0 | 51.0 | 0.0 | (1,292.4) |
| O2 | 3 | 3,900.0 | (760.9) | 253.5 | 214.5 | 58.5 | 10.8 | (769.6) |
| O2 | 4 | 4,200.0 | (181.8) | 231.0 | 210.0 | 50.4 | 16.3 | (194.8) |
| O2 | 5 | 4,300.0 | 255.7 | 215.0 | 215.0 | 43.0 | 23.9 | 236.6 |
| O2 | 6 | 4,450.0 | 482.3 | 213.6 | 222.5 | 44.5 | 29.7 | 458.5 |
| O2 | 7 | 4,600.0 | 524.4 | 211.6 | 230.0 | 46.0 | 35.8 | 495.8 |
| O2 | 8 | 4,750.0 | 646.1 | 209.0 | 237.5 | 47.5 | 42.2 | 612.3 |
| O2 | 9 | 5,050.0 | 747.5 | 212.1 | 252.5 | 50.5 | 50.5 | 707.1 |
| O2 | 10 | 5,200.0 | 832.1 | 208.0 | 260.0 | 52.0 | 57.8 | 785.9 |
| O3 | 1 | 2,700.0 | (1,683.0) | 250.0 | 160.0 | 27.0 | (35.0) | (1,655.0) |
| O3 | 2 | 2,850.0 | (1,194.5) | 228.0 | 142.5 | 28.5 | (31.7) | (1,169.2) |
| O3 | 3 | 3,000.0 | (805.3) | 210.0 | 120.0 | 30.0 | (33.3) | (778.6) |
| O3 | 4 | 3,100.0 | (349.4) | 186.0 | 108.5 | 31.0 | (25.8) | (328.8) |
| O3 | 5 | 3,100.0 | (22.1) | 155.0 | 93.0 | 31.0 | (17.2) | (8.3) |
| O3 | 6 | 3,200.0 | 131.0 | 153.6 | 112.0 | 32.0 | (5.3) | 135.3 |
| O3 | 7 | 3,250.0 | 110.4 | 149.5 | 130.0 | 32.5 | 7.2 | 104.6 |
| O3 | 8 | 3,275.0 | 167.0 | 144.1 | 147.4 | 32.8 | 20.0 | 150.9 |
| O3 | 9 | 3,300.0 | 232.6 | 138.6 | 189.8 | 33.0 | 46.7 | 195.2 |
| O3 | 10 | 3,300.0 | 272.5 | 132.0 | 206.6 | 33.0 | 59.8 | 224.7 |
| O4 | 1 | 2,300.0 | (2,793.0) | 250.0 | 125.0 | (23.0) | (82.2) | (2,727.2) |
| O4 | 2 | 2,150.0 | (2,079.7) | 215.0 | 86.0 | (21.5) | (83.6) | (2,012.8) |
| O4 | 3 | 2,050.0 | (1,464.3) | 184.5 | 61.5 | (20.5) | (79.7) | (1,400.5) |
| O4 | 4 | 1,950.0 | (889.4) | 156.0 | 39.0 | (9.8) | (70.4) | (833.1) |
| O4 | 5 | 1,900.0 | (547.7) | 133.0 | 38.0 | 0.0 | (52.8) | (505.4) |
| O4 | 6 | 1,850.0 | (339.8) | 111.0 | 27.8 | 0.0 | (46.2) | (302.8) |
| O4 | 7 | 1,800.0 | (284.6) | 90.0 | 21.6 | 0.0 | (38.0) | (254.2) |
| O4 | 8 | 1,780.0 | (204.9) | 80.1 | 17.8 | 0.0 | (34.6) | (177.3) |
| O4 | 9 | 1,780.0 | (164.0) | 74.8 | 17.8 | 0.0 | (31.6) | (138.7) |
| O4 | 10 | 1,800.0 | (144.3) | 72.0 | 18.0 | 0.0 | (30.0) | (120.3) |

O5’s restructuring schedule remains:

| t | Revenue | NI | D&A | Capex | WC | Borrowing | FCFE |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,000 | (2,700) | 250 | 100 | (50) | 900 | (1,600) |
| 2 | 1,700 | (2,550) | 220 | 70 | (100) | 0 | (2,300) |
| 3 | 1,200 | (1,950) | 180 | 40 | (10) | 0 | (1,800) |

### Operating-balance-sheet checks

Opening invested capital is $6,437 million: $4,000 operating cash + $127 NWC + $2,036 net PP&E + $274 other operating capital. Every one of the 40 annual balance sheets and owner-cash bridges has a zero arithmetic residual.

| Outcome | t | Invested capital | Debt | Net operating equity | Balance residual |
|---|---:|---:|---:|---:|---:|
| O1 | 1 / 5 / 10 | 6,449.0 / 6,979.5 / 8,411.0 | 3,633.7 / 3,928.4 / 4,723.6 | 2,815.3 / 3,051.1 / 3,687.4 | 0 / 0 / 0 |
| O2 | 1 / 5 / 10 | 6,447.0 / 6,538.9 / 6,927.6 | 3,632.6 / 3,683.6 / 3,899.5 | 2,814.4 / 2,855.3 / 3,028.1 | 0 / 0 / 0 |
| O3 | 1 / 5 / 10 | 6,374.0 / 6,179.5 / 6,410.7 | 3,592.0 / 3,483.9 / 3,612.4 | 2,782.0 / 2,695.6 / 2,798.3 | 0 / 0 / 0 |
| O4 | 1 / 5 / 10 | 6,289.0 / 5,773.3 / 5,448.3 | 3,544.8 / 3,258.3 / 3,077.8 | 2,744.2 / 2,515.0 / 2,370.6 | 0 / 0 / 0 |

### Terminal and valuation recomputation

RONIC is measured on NOPAT, not net income.

| Outcome | Revenue 10 | NOPAT 10 | Net investment | Reinvestment rate | RONIC | Terminal treatment |
|---|---:|---:|---:|---:|---:|---|
| O1 | 9,000 | 2,917.3 | 360.0 | 12.34% | 24.31% | Five-year fade; corrected moat rationale |
| O2 | 5,200 | 1,092.7 | 104.0 | 9.52% | 31.52% | Five-year fade; corrected moat rationale |
| O3 | 3,300 | 513.6 | 107.6 | 20.95% | 9.55% | No return above \(r\) |
| O4 | 1,800 | 129.3 | (54.0) | (41.78%) | Not economically meaningful | Negative owner-funding perpetuity |

| Outcome | Explicit/pre-event PV | Terminal PV | Excess assets | Unfloored equity | Per share | Net borrowing zero |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2,592.1 | 13,634.8 | 3,976.0 | 20,202.9 | **$47.13** | $41.45 |
| O2 | (1,782.3) | 4,346.2 | 3,976.0 | 6,539.9 | **$15.26** | $13.16 |
| O3 | (2,928.0) | 1,216.8 | 3,976.0 | 2,264.8 | **$5.28** | $4.50 |
| O4 | (6,633.3) | (569.5) | 3,976.0 | (3,226.8) | **$0.00**; unfloored $(7.53) | $0.00 |
| O5 | (4,745.2) | 0 | 3,976.0 | (769.2) | **$0.00**; unfloored $(1.79) | $0.00 |

The independent decimal-arithmetic rebuild is in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261115T074402Z-7d20/workings/04-refute-recompute.ps1>).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | \(L\) used $3,627 million principal debt instead of $3,576 million balance-sheet debt. Correct \(L=55.5538294\%\). | Confirmed | Yes | O1 −$0.0348; O2 −$0.0128; O3 −$0.0046; O4 $0 reported, +$0.0030 unfloored; weighted **−$0.0179** |
| R2 | Calculation error | Blended interest was applied to debt additions and repayments. Track the 8.48% facility and 0% convertible separately. | Confirmed | Yes | O1 −$0.0354; O2 −$0.0065; O3 +$0.0366; O4 $0 reported, +$0.0904 unfloored; weighted **−$0.0085** |
| R3 | Calculation error | Period 6 charged a full year of refinancing interest on the March 1, 2032 convertible maturity; correct fraction is 259/366. | Confirmed | Yes | O1 +$0.0901; O2 +$0.0951; O3 +$0.1001; O4 $0 reported, +$0.1001 unfloored; weighted **+$0.0867** |
| R4 | Assumption | Intismeran is investigational, so current regulatory standing is not a moat. Replace it with issued IP and the exercised Merck collaboration in the terminal rationale. | Confirmed | Yes | O1, O2 and weighted **$0.00 exact**; rationale-only correction |
| R5 | Assumption | Identified U.S. patent expires March 13, 2040, before the modeled fade ends, but the Merck contract and other rights prevent attributing the entire fade to this patent. Do not apply the patent-only fade. | Partly confirmed | No | Mechanical final-model sensitivity: O1 −$0.1068; O2 −$0.0981; weighted **−$0.0766 estimate** |
| R6 | Calculation error | The model retained/refinanced $3 billion of convertible debt and also counted 14 million conversion shares. Retain the debt representation and remove those shares; corrected count 428.621 million. | Confirmed | Yes | O1 +$1.4909; O2 +$0.4826; O3 +$0.1671; O4 $0 reported, −$0.2381 unfloored; O5 $0 reported, −$0.0568 unfloored; weighted **+$0.7332** |
| R7 | Assumption | Period-1 revenue lacks disclosed 2027 prices, volumes and contract minimums. Keep as outcome judgments until those inputs become observable. | Unresolved | No | Cannot compute without disclosed 2027 product and contract inputs |
| R8 | Assumption | Mature intismeran margins and the period 5–10 operating fade lack direct unit-economic evidence. | Unresolved | No | Pre-fade-ratio sensitivity: O1 −$23.10; O2 −$12.08; O3 −$4.98; weighted **−$13.66 estimate**; not combined |
| R9 | Outside discrepancy | November 13 officer-retirement 8-K was omitted. Quantified severance and contingent bonuses total $9.6283 million. | Confirmed | No | Cannot compute because probability, timing, COBRA and overlap with forecast SG&A are unknown; $0.0225/share is the undiscounted quantified amount |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Oncology Platform | $45.62 | **$47.13** |
| O2 — Melanoma Franchise | $14.70 | **$15.26** |
| O3 — Vaccine Pivot | $4.98 | **$5.28** |
| O4 — Funded Retrenchment | $0.00; unfloored $(7.48) | **$0.00**; unfloored $(7.53) |
| O5 — Capital Restructuring | $0.00; unfloored $(1.74) | **$0.00**; unfloored $(1.79) |
| **Weighted scenario value** | **$22.39** | **$23.18** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Oncology Platform | 0.34 | **$47.13** |
| O2 | Melanoma Franchise | 0.41 | **$15.26** |
| O3 | Vaccine Pivot | 0.17 | **$5.28** |
| O4 | Funded Retrenchment | 0.06 | **$0.00** |
| O5 | Capital Restructuring | 0.02 | **$0.00** |
| **Weighted** | **Scenario value** | **1.00** | **$23.18** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.34 → 0.34 | $45.62 → $45.59 |
| R1 | O2 | 0.41 → 0.41 | $14.70 → $14.69 |
| R1 | O3 | 0.17 → 0.17 | $4.98 → $4.98 |
| R1 | O4 | 0.06 → 0.06 | $0.00 → $0.00 |
| R1 | Weighted | 1.00 → 1.00 | $22.39 → $22.37 |
| R2 | O1 | 0.34 → 0.34 | $45.59 → $45.55 |
| R2 | O2 | 0.41 → 0.41 | $14.69 → $14.68 |
| R2 | O3 | 0.17 → 0.17 | $4.98 → $5.02 |
| R2 | O4 | 0.06 → 0.06 | $0.00 → $0.00 |
| R2 | Weighted | 1.00 → 1.00 | $22.37 → $22.36 |
| R3 | O1 | 0.34 → 0.34 | $45.55 → $45.64 |
| R3 | O2 | 0.41 → 0.41 | $14.68 → $14.78 |
| R3 | O3 | 0.17 → 0.17 | $5.02 → $5.12 |
| R3 | O4 | 0.06 → 0.06 | $0.00 → $0.00 |
| R3 | Weighted | 1.00 → 1.00 | $22.36 → $22.45 |
| R4 | O1 | 0.34 → 0.34 | $45.64 → $45.64 |
| R4 | O2 | 0.41 → 0.41 | $14.78 → $14.78 |
| R4 | Weighted | 1.00 → 1.00 | $22.45 → $22.45 |
| R6 | O1 | 0.34 → 0.34 | $45.64 → $47.13 |
| R6 | O2 | 0.41 → 0.41 | $14.78 → $15.26 |
| R6 | O3 | 0.17 → 0.17 | $5.12 → $5.28 |
| R6 | O4 | 0.06 → 0.06 | $0.00 → $0.00 |
| R6 | O5 | 0.02 → 0.02 | $0.00 → $0.00 |
| R6 | Weighted | 1.00 → 1.00 | $22.45 → **$23.18** |