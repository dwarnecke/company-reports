# Aurora Innovation, Inc. — Refute

## Conclusion

The independent reconstruction found two valuation errors and one material probability defect:

- The terminal formula discarded O2’s remaining modeled tax-loss shield, understating O2 by **$0.14 per share**.
- The model valued September 30 excess cash without estimating cash consumed before the November 12 valuation date, overstating O1 and O2 by an estimated **$0.05 per share** each.
- The outcome descriptions materially understated the capital required by their own cash-flow schedules. Reflecting the greater financing risk raises O4’s probability from 15% to 22%.

The corrected probability-weighted scenario value is **$2.25 per share**, down from **$2.45**. Values remain highly dependent on O1’s unproved terminal return on new capital.

`[F]` denotes sourced fact, `[D]` a derived amount, and `[J]` a judgment. Dollar schedules are USD millions unless stated otherwise. Sources were retrieved November 12, 2026, 18:54–19:03 CST. Calculations are reproducible in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261113T000704Z-2ea7/workings/04-refute-recompute.ps1).

## Findings

### R1 — The terminal formula dropped a remaining NOL tax shield

The model carried federal NOLs through periods 1–10 but immediately taxed terminal operating income at the full 25% normalized rate. That is correct for O1, whose modeled NOL is exhausted, but inconsistent for:

- O2: **$4,475.134 million** modeled NOL remaining after period 10.
- O3: **$5,691.374 million** remaining.

Under the model’s own 80%-offset convention, the finite post-period-10 tax shield has present value of:

- O2: **$309.811 million**, or **$0.14009 per share**, exhausted over eight modeled years.
- O3: **$20.552 million**, or **$0.00929 per share before the equity floor**. O3 remains worth zero.

Aurora reported $2.688 billion of federal and $3.142 billion of state NOL carryforwards at December 31, 2025; post-2017 federal NOLs generally offset no more than 80% of taxable income. Expiration, state-law differences and possible Section 382 limitations remain material uncertainties. The correction therefore reproduces the model’s stated tax convention rather than asserting that all NOLs will legally be usable. [SEC, *Aurora Innovation, Inc. 2025 Form 10-K*, “Our ability to utilize our net operating loss carryforwards may be limited,” p. 26, and Note 11, pp. 74–75](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). `[F/D]`

Applied result: O2 rises from **$0.47 to $0.61** before the cash-timing correction. Original-probability weighted effect: **+$0.05043 per share**.

### R2 — Excess assets were not rolled to the valuation date

At September 30 Aurora held $141 million cash and $893 million short-term investments, or $1.034 billion unrestricted liquidity. Against the model’s $800 million minimum operating balance, the September excess was $234 million. [SEC, *Q3 2026 Form 10-Q*, balance sheet p. 4 and Liquidity and Capital Resources p. 20](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F/D/J]`

Management then guided to approximately **$250 million of Q4 cash use**, including operating activity, capital investment, capex and working capital. [SEC, *Q3 2026 Shareholder Letter*, slides 12–13](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm). `[F]`

The valuation date is 43 days into the 92-day quarter. An even-spend timing judgment gives:

\[
250 \times 43/92 = 116.8478
\]

of estimated pre-valuation cash use, reducing excess assets to:

\[
234-116.8478=\mathbf{117.1522}.
\]

This reduces O1 and O2 by **$0.05284 per share** each. O3 and O4 remain below the common-equity floor. Original-probability weighted effect: **negative $0.03065 per share**.

This is an estimate, not a reported November 12 balance. The supported bound is zero to $250 million of pre-valuation use, corresponding to zero to **negative $0.11305 per share** for O1 and O2 and zero to **negative $0.06557** on the original weighted value. Undisclosed post-September ATM issuance could offset some cash use while adding shares; neither amount is available.

### R3 — Outcome funding requirements contradicted their schedules

The weigh stage described approximately $0.5–1.0 billion additional funding for O1 and $1–2 billion for O2. Independently summing each schedule’s negative owner cash flows gives:

| Outcome | Cumulative owner funding before self-funding or exit |
|---|---:|
| O1 DaaS Standard | **$2,302.989** |
| O2 Hybrid Network | **$3,799.180** |
| O3 Route-Limited Niche | **$3,203.892** |
| O4 Funding Exit | **$1,290.000** |

These are policy owner contributions at `r`, with no share-count change; they are not management guidance. The valuations already subtract the cash shortfalls, so the per-outcome values require no further funding deduction.

The discrepancy does affect outcome probabilities. Aurora says it expects continued operating losses and additional capital raises, and that its September liquidity covers at least twelve months. Its October ATM authorization permits up to $1 billion of Class A sales, but capital-market access may not remain favorable. [SEC, *Q3 2026 Form 10-Q*, Risks and Uncertainties pp. 10 and 20; ATM disclosure pp. 12 and 23–24](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F]`

The revised unconditional probabilities are `[J]`:

- O1: 22% → **20%**
- O2: 36% → **33%**
- O3: 27% → **25%**
- O4: 15% → **22%**

This preserves the relative operating assessment while recognizing that every continuing path requires materially more funding than the weigh stage stated. The weighted effect after the valuation corrections is **negative $0.22319 per share**.

### R4 — Terminal excess returns remain unsupported, but not disproved

The reconstructed terminal returns on new capital are:

| Outcome | Terminal reinvestment rate | `g / reinvestment rate` | Comparison with `r` |
|---|---:|---:|---:|
| O1 | 0.887% | **394.77%** | Far above 9.51% |
| O2 | 8.356% | **41.88%** | Above 9.51% |
| O3 | 80.030% | **4.37%** | Below 9.51% |

The competitive-advantage classification itself survives:

- Aurora reports one segment, so the whole-company assignment is correct.
- Existing patents and protected trade secrets provide a current legal barrier, although Aurora combines issued and pending items in its disclosure.
- The benefit remains prospective and outcome-dependent, as research originally classified it.
- The AUMOVIO arrangement is correctly time-boxed: its signed term ends March 31, 2031 and it is not used to justify terminal returns.

Aurora reports more than 2,000 patents and pending applications, but does not identify the economically essential issued claims. It also warns that competitors may design around patents and that issued rights may not provide meaningful competitive advantages. [SEC, *2025 Form 10-K*, Intellectual Property pp. 9–10 and IP risk factors pp. 35–36](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). The AUMOVIO agreement has limited exclusivity, exclusions and early-termination triggers and ends March 31, 2031. [SEC, *2025 Form 10-K*, AUMOVIO risk discussion p. 28](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). `[F]`

Thus the evidence supports the existence of a barrier, but not O1’s 395% return or O2’s 42% return. A standalone sensitivity requiring terminal reinvestment equal to `g/r` reduces:

- O1 from $10.33 to **$7.63**, effect **negative $2.70**.
- O2 from $0.56 to **$0.11**, effect **negative $0.44**.
- Corrected-probability weighted value by **$0.69**.

This sensitivity is not applied: primary evidence does not establish that `r`, rather than some higher return, is the correct terminal level.

### R5 — The share count is conservative but supportable

The model used 2,020.447857 million cover-page shares plus 109 million RSUs, 77 million options and 5 million earnout shares, excluding expired warrants, for **2,211.447857 million** diluted-equivalent shares.

Aurora reported 77 million options at a $2.26 weighted exercise price and $245 million aggregate intrinsic value, 109 million unvested RSUs and 5 million earnout shares. These are economically relevant potential claims even though they were antidilutive to reported loss per share. [SEC, *Q3 2026 Form 10-Q*, cover; Note 6 pp. 13–14; Note 10 p. 16](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F]`

Gross option inclusion ignores exercise proceeds, but a treasury-stock adjustment would require a market quote that this policy excludes from assumptions. Excluding all options and earnout shares would raise O1 by at most about $0.40 and O2 by $0.02, with a corrected-probability weighted effect of **+$0.08659**. That bound is not applied.

## Corrections and independent checks

### Corrected constants

`r = 0.0510 + 0.0441 = 0.0951`: Treasury nominal 10-year par yield **5.10% on November 12, 2026** [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/12/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), plus Damodaran trailing-12-month adjusted-payout implied ERP **4.41% on November 1, 2026** [Damodaran, *Equity Risk Premiums*](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Valuation date: **November 12, 2026**; diluted-equivalent shares: **2,211.447857 million**; corrected estimated excess assets: **$117.152 million**; `L = $0 debt / $1,562 million invested capital = 0`. `[F/D/J]`

No later company filing or press release existed through the valuation-date review cutoff. The most recent financial filing remained the October 28 Q3 10-Q; the November 2 Form 25 removed the expired AUROW warrants. [SEC EDGAR, *Aurora filings*](https://www.sec.gov/edgar/browse/?CIK=1828108&owner=exclude); [Aurora Investor Relations, *Press Releases*](https://ir.aurora.tech/news-events/press-releases); [Nasdaq Form 25-NSE, November 2, 2026](https://www.sec.gov/Archives/edgar/data/1828108/000135445726001046/0001354457-26-001046-index.htm).

### Trailing-twelve-month baseline

The filing arithmetic independently reproduces the research baseline:

| Line | FY2025 | 9M2026 | 9M2025 | TTM: FY2025 + 9M2026 − 9M2025 |
|---|---:|---:|---:|---:|
| Revenue | 3 | 6 | 2 | **7** |
| Operating income | (901) | (767) | (663) | **(1,005)** |
| Net income attributable to common | (816) | (727) | (610) | **(933)** |
| D&A | 30 | 18 | 17 | **31** |
| Capex | 31 | 92 | 23 | **100** |
| Working-capital investment | (58) | — | (40) | **(18)** |
| SBC, already expensed | 188 | 160 | 140 | **208** |
| Cost of revenue | 17 | 21 | 11 | **27** |
| Derivative gain | 29 | (4) | 12 | **13** |

Sources: [SEC, *2025 Form 10-K*, statements of operations pp. 60–61 and cash flows p. 63](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [SEC, *Q3 2026 Form 10-Q*, statements of operations p. 5 and cash flows p. 9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F/D]`

Owner-cash bridges:

\[
-933+31-100-(-18)=\mathbf{-984}
\]

\[
(-933-13)+31-100-(-18)=\mathbf{-997}
\]

The first is reported-basis TTM owner cash; the second removes the $13 million TTM derivative gain. No baseline correction is required.

### DCF reconstruction

| Outcome | PV periods 1–10 | PV terminal or recovery | P10 modeled NOL | Added finite NOL shield | Corrected excess assets | Corrected unfloored value/share | Reported value/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 6,242.037 | 16,475.347 | — | — | 117.152 | **10.3256** | **10.33** |
| O2 | (2,339.532) | 3,142.089 | 4,475.134 | 309.811 | 117.152 | **0.5560** | **0.56** |
| O3 | (2,490.012) | 15.538 | 5,691.374 | 20.552 | 117.152 | **(1.0567)** | **0.00** |
| O4 | (1,139.911) | 54.951 recovery | N/A | N/A | 117.152 | **(0.4376)** | **0.00** |

The reconstruction matched the original PVs before corrections to more precision than displayed. O1–O3 operating balance sheets each had a maximum roll-forward difference of **zero**. Debt, interest and net borrowing remain zero.

### Period-1 tests

The model’s $174.749 million “guidance benchmark” is derived from $3 million remaining 2026 revenue guidance plus a linear portion of the $200 million 2027 target. It is not itself company guidance for the valuation-anniversary period. Q3 annualized run rates are $12 million revenue, negative 166.7% gross margin, $144 million capex and $24 million D&A. [SEC, *Q3 2026 Shareholder Letter*, slides 8 and 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm); [SEC, *Q3 2026 Form 10-Q*, pp. 5, 9 and Note 9 p. 15](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F/D]`

| Outcome | P1 revenue | Versus $174.749 benchmark | Versus $12 run rate | Gross margin | Capex vs. $144 run rate | D&A vs. $24 run rate | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 179.925 | +2.96% | 15.00× | 5% | 120 / −16.7% | 40 / +66.7% | — |
| O2 | 129.963 | −25.63% | 10.83× | (10%) | 130 / −9.7% | 38 / +58.3% | — |
| O3 | 45.100 | −74.19% | 3.76× | (50%) | 60 / −58.3% | 32 / +33.3% | — |
| O4 | 20.000 | −88.55% | 1.67× | (75%) | 30 / −79.2% | 28 / +16.7% | — |

O1’s 3% premium depends on its explicit catch-up mechanism: management targeted 20 trucks weekly by early December, more than 200 trucks by February 2027 and more than 1,000 by year-end 2027. O2–O4 are lower because their mechanisms assume slower industrialization, restricted deployment or exit. The materially higher D&A paths remain consistent with net PPE rising from $103 million at year-end 2025 to $189 million at September 2026, including vehicles rising from $42 million to $126 million. No period-1 schedule correction is supported.

### Fade and outcome tests

- Period-10 revenue growth is 5.01% in O1, 5.00% in O2 and 4.01% in O3, each within approximately two percentage points of terminal `g = 3.5%`.
- Independently holding period-7 growth and operating/capital ratios through periods 8–10 reproduced **$12.43** for O1 and zero after the equity floor for O2 and O3.
- O4 remains a distinct funding-failure mechanism; O1–O3 now explicitly condition on successful owner funding. The tails therefore do not overlap.
- O1, O2 and O3 retain distinct causal mechanisms: scaled customer-owned DaaS, a persistent mixed TaaS/DaaS network, and restricted route/customer deployment.
- No primary evidence supports adding passenger mobility, an adequately funded strategic sale, or a nationwide regulatory ban as a separate outcome.
- No outcome was added, removed or redefined, so the weigh-stage “Resolved by” conditions remain unchanged.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The terminal formula discarded O2’s $4.475 billion and O3’s $5.691 billion modeled period-10 NOL balances. Aurora reports substantial federal/state NOLs and an 80% federal offset limit. Correct by separately valuing the finite post-period-10 shield under the model’s stated convention. | Confirmed | Yes | O1 $0; **O2 +$0.14009**; O3 $0 after floor, **+$0.00929 unfloored**; O4 $0; original-probability weighted **+$0.05043**, exact from model inputs. |
| **R2** | Assumption | September 30 excess assets were added without estimating cash use through November 12. Q4 cash-use guidance was $250 million. Corrected estimate uses 43/92 of guidance and reduces excess assets from $234.000 million to $117.152 million. | Confirmed | Yes | **O1 −$0.05284; O2 −$0.05284**; O3/O4 $0 after floor; original-probability weighted **−$0.03065 estimate**. Full-quarter pre-valuation bound: O1/O2 −$0.11305 and weighted −$0.06557. |
| **R3** | Assumption | Weigh-stage financing ranges contradicted the modeled bridges: cumulative owner funding is $2.303 billion O1, $3.799 billion O2, $3.204 billion O3 and $1.290 billion O4. Aurora says additional capital is required; the ATM authorization alone is $1 billion. Correct financing descriptions and increase the funding-exit probability. | Confirmed | Yes | Outcome values unchanged because funding was already deducted. Probability changes reduce weighted value by **$0.22319 estimate**. |
| **R4** | Assumption | O1 and O2 terminal returns of 394.77% and 41.88% rely on protected IP whose economic benefit is not demonstrated. The legal barrier exists, so reclassification is not supported; magnitude remains unresolved. Keep prominent and test `RONIC = r`. | Unresolved | No | Standalone sensitivity: **O1 −$2.69974; O2 −$0.44104; O3/O4 $0; corrected-probability weighted −$0.68549 estimate**. Not combined with corrected value. |
| **R5** | Assumption | The 2,211.448 million denominator includes gross options and earnout shares. The securities exist and options have reported intrinsic value, so exclusion is not supported; gross inclusion is conservative because exercise proceeds are ignored. | Rejected | No | Excluding all 77 million options and 5 million earnout shares gives an upper-bound **O1 +$0.39761; O2 +$0.02141; O3/O4 $0; corrected-probability weighted +$0.08659**. Not combined with corrected value. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 DaaS Standard | **$10.38** | **$10.33** |
| O2 Hybrid Network | **$0.47** | **$0.56** |
| O3 Route-Limited Niche | **$0.00** | **$0.00** |
| O4 Funding Exit | **$0.00** | **$0.00** |
| **Probability-weighted scenario value** | **$2.45** | **$2.25** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Standard | **0.20** | **$10.33** |
| O2 | Hybrid Network | **0.33** | **$0.56** |
| O3 | Route-Limited Niche | **0.25** | **$0.00** |
| O4 | Funding Exit | **0.22** | **$0.00** |
|  | **Probability-weighted scenario value** | **1.00** | **$2.25** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O2 | 0.36 → 0.36 | $0.47 → **$0.61** |
| R1 | O3 | 0.27 → 0.27 | $0.00 → **$0.00**; unfloored −$1.0131 → −$1.0038 |
| R2 | O1 | 0.22 → 0.22 | $10.38 → **$10.33** |
| R2 | O2 | 0.36 → 0.36 | $0.61 → **$0.56** |
| R2 | O3 | 0.27 → 0.27 | $0.00 → **$0.00** |
| R2 | O4 | 0.15 → 0.15 | $0.00 → **$0.00** |
| R3 | O1 | 0.22 → **0.20** | $10.33 → **$10.33** |
| R3 | O2 | 0.36 → **0.33** | $0.56 → **$0.56** |
| R3 | O3 | 0.27 → **0.25** | $0.00 → **$0.00** |
| R3 | O4 | 0.15 → **0.22** | $0.00 → **$0.00** |