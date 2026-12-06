# CRWV — CoreWeave, Inc. Equity Valuation Report

| Metadata | Detail |
|---|---|
| Company | CoreWeave, Inc. |
| Security | Class A common stock, par value \$0.000005; ticker CRWV |
| Listing | Nasdaq Global Select Market |
| Valuation date | October 29, 2026 |
| Quote date | October 29, 2026 regular session |
| Currency | U.S. dollars |
| Share basis | 608.536602 million gross-diluted shares, with convertible debt treated as debt and share count held constant |
| Financial-statement cutoff | June 30, 2026; subsequent financing disclosures through September 22, 2026 |
| Valuation horizon | Ten annual periods ending October 29, 2036 |

## 1. Valuation Summary

The probability-weighted fair value is **\$22 per Class A share**.

| Outcome | Probability | Per-share fair value |
|---|---:|---:|
| Platform scale | 0.30 | \$73 |
| Contract runoff | 0.27 | \$0 |
| Capital treadmill | 0.24 | \$0 |
| Delivery reset | 0.12 | \$0 |
| Restructuring | 0.07 | \$0 |

The full-precision calculation is:

$$
V_{\mathrm{weighted}}=\sum_i p_iV_i
=0.30\times73.488234
=22.046470
$$

The latest completed regular-session close was **\$61 USD on October 29, 2026**, at 4:00 p.m. EDT, according to the historical-price table published by [StockAnalysis](https://stockanalysis.com/stocks/crwv/history/). The quote is inside the modeled **\$0 to \$73** range, below the Platform scale value but materially above the \$22 weighted value. It did not affect any outcome, assumption, probability, or cash flow.

The difference between the quote and weighted value can be understood through the analysis’s structural conventions:

- Only Platform scale produces positive common-equity value; the other four representative paths bind at the zero floor.
- The hurdle is 9.18%, the forecast spans ten years, and terminal returns on new capital are limited to the hurdle because no structural moat was established.
- The gross-diluted share count is held constant.
- Zero net borrowing is assumed; owners fund modeled shortfalls at the hurdle without receiving additional shares.
- O1 requires approximately \$55.84 billion of cumulative owner funding before becoming self-funding.
- O5 assigns no recovery to current common because no appraised liquidation value or complete priority waterfall was available.

A copied review sensitivity combines zero excess assets at the valuation date with full use of the disclosed \$4.3 billion federal NOL. It lowers the weighted value from **\$22 to \$20** and O1 from \$73 to about \$68. It is not the headline because both inputs remain unresolved.

The central drivers are energized capacity, revenue per average active GW, contract conversion and renewal, customer diversification, GAAP margin after SBC and D&A, cash capex, working-capital prepayments, interest expense, and the ability to finance deployments without trapping common owners in a permanent capital treadmill.

A reasonable price-recognition horizon is **three to seven years**, a judgment based on when delivery, renewal, and owner-cash evidence becomes observable. O1 does not reach positive annual owner cash until P6, ending October 2032, and reaches a roughly 10% owner-cash margin only in P9–P10. Earlier catalysts would be delivery of contracted power, backlog conversion, legacy-GPU renewals, lower concentration, material higher-layer revenue, and internally funded capex. O2 could take through the contract-expiry cycle around 2032 to become clear; O3–O5 could resolve sooner through funding stress, delivery failures, or creditor action. Material acquisitions, a demonstrable structural moat, a different funding structure, or an early credit/reset event would invalidate the horizon. Market convergence is not guaranteed.

## 2. Business Overview

CoreWeave operates one reportable segment: AI-focused cloud infrastructure. Its platform provides GPU compute, storage, networking, orchestration, and managed products. Because management reports a single consolidated segment, the forecast models revenue from average energized power capacity and revenue yield rather than from disclosed product segments.

The operating record shows a rapid infrastructure build:

| Period | Active data centers | Active power | Contracted power | Revenue related to commitments | RPO or backlog |
|---|---:|---:|---:|---:|---:|
| FY2022 | 3 | About 10 MW | Not disclosed | 20% | Not disclosed |
| FY2023 | 10 | More than 70 MW | Not disclosed | 88% | \$9.9bn RPO |
| FY2024 | 32 | More than 360 MW | About 1.3 GW | 96% | \$15.1bn RPO |
| FY2025 | 43 | More than 850 MW | About 3.1 GW | More than 98% | \$60.7bn RPO |
| June/August 2026 | 51 | More than 1.5 GW | 3.7 GW at June; about 4.2 GW at August 11 | 98% of H1 revenue | \$103.7bn RPO; \$104.2bn company-defined backlog |

These are sourced facts from the filings and company presentations. More than \$25 billion of early-Q3 commitments was announced but was not included in June RPO and therefore was not substituted into the filed balance.

The principal operating drivers are:

1. Energized power and deployment timing, because contracted but unenergized capacity does not generate revenue.
2. Committed MW, contract price, commencement date, service credits, and cancellation rights.
3. Utilization and re-contracting when contracts expire.
4. Customer concentration: Microsoft represented 67% of FY2025 revenue, while two customers represented 63% of H1 2026 revenue.
5. Capital intensity and financing cost. TTM cash capex was \$20.57 billion and TTM interest expense was approximately \$1.87 billion.
6. Hardware refresh and supplier concentration. All deployed GPUs were NVIDIA as of year-end 2025.

Management’s latest guidance at the valuation date was:

| Metric | Q3 2026 guidance | FY2026 guidance |
|---|---:|---:|
| Revenue | \$3.45–\$3.60bn | \$12.4–\$13.2bn |
| Adjusted operating income | \$0.20–\$0.26bn | \$0.96–\$1.15bn |
| Interest expense | \$0.86–\$0.94bn | Not provided |
| Management-defined capex | \$11.5–\$13.5bn | \$35–\$39bn |
| Exit annualized revenue run rate | Not applicable | \$18.5–\$19.5bn |

Management’s capex definition includes PP&E additions and finance-lease assets and adjusts construction in progress. It is not interchangeable with cash paid for PP&E.

## 3. Competitive Moat

No structural moat is established. Two present barriers qualify, but neither supports terminal returns above the 9.18% hurdle.

| Moat | Bucket | Benefit | Barrier | Durability class | End condition | Forecast effect |
|---|---|---|---|---|---|---|
| Executed take-or-pay commitments | Switching costs and lock-in | Captive demand, more predictable collections, and customer prepayments during each contract | Signed contracts generally run one to six years and require payment regardless of utilization, subject to delivery and service terms | Time-boxed | Delivery, expiry, valid termination, default, service-credit reduction, or non-renewal; June RPO extended through about December 2032 | Supports near-term conversion in O1–O3 and the initial harvest in O2; provides no terminal excess return |
| Executed site and power access | Cornered resource | Ability to deliver capacity while suitable powered sites are constrained | Installed or contracted rights to specific sites, power, and interconnections unavailable to a rival while those rights remain effective | Outcome-dependent | Lease or interconnection expiry, cancellation, failed energization, grid expansion, rival supply, or technology making a site uneconomic | Raises O1 delivery potential but also creates O3 capital requirements and O4 execution risk |

Evidence against durability is substantial:

- Rival entry and imitation attack the site and performance position. SemiAnalysis placed Nebius alongside CoreWeave in its top rating category, while hyperscalers possess greater resources.
- Customer bargaining power attacks renewal economics. Large customers can self-build, use alternative clouds, or bundle workloads with broader vendors.
- Supplier power and technology change attack the power/site position. NVIDIA concentration, rapid GPU obsolescence, and changing cooling or power requirements can shorten asset lives.
- Execution failure attacks the prospective benefit: only about 1.5 GW was active against roughly 4.2 GW contracted.
- Contract expiry and demand depletion attack the take-or-pay barrier directly.

Reported growth, RPO, fleet size, technical performance, the NVIDIA relationship, specialized software, management expertise, financing access, and AI market growth were not classified as moats. They affect outcome probabilities, pricing, utilization, funding, or execution, but not terminal excess returns.

Accordingly:

- O1 can earn improving margins during the contract and scarcity window, but terminal return on new capital is limited to the hurdle.
- O2 releases capital as contracts and capacity run off; its economics do not assume renewed scarcity.
- O3 retains growth but cannot convert it into positive owner cash.
- O4 retains the burden of long-lived assets and financing after a material delivery failure.
- O5 is valued through the current common claim’s recovery rather than a continuing-business terminal value.

## 4. Financial Analysis

### Filing-based baseline

Amounts are USD millions. The three filed columns are sourced facts except the working-capital calculations; TTM is derived as FY2025 plus H1 2026 less H1 2025.

| Line | FY2025 | H1 2026 | H1 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,131 | 4,653 | 2,194 | **7,590** |
| Common net income | (1,196) | (1,366) | (634) | **(1,928)** |
| D&A | 2,454 | 2,540 | 1,003 | **3,991** |
| Cash capex | 10,309 | 14,117 | 3,860 | **20,566** |
| Working-capital investment | (894) | (1,665) | 1,121 | **(3,680)** |

The historical ratios demonstrate that the business has not completed a normal economic cycle:

| Period | Operating margin | Common net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| FY2022 | (144.54)% | (196.18)% | 457.38% | 73.88% | (49.94)% | 9.41% |
| FY2023 | (6.31)% | (259.34)% | 1,285.53% | 45.08% | (746.91)% | 6.62% |
| FY2024 | 16.93% | (48.96)% | 454.32% | 45.08% | (92.17)% | 1.64% |
| FY2025 | (0.90)% | (23.31)% | 200.92% | 47.83% | (17.42)% | 12.28% |
| TTM June 2026 | (3.04)% | (25.40)% | 270.96% | 52.58% | (48.48)% | 8.16% |

FY2024 was the only positive GAAP operating-margin year. Negative working-capital investment represents a cash source, principally customer prepayments and deferred revenue; it is not evidence that future deployments require no reinvestment.

### Owner cash and earnings quality

The cash-flow basis is:

$$
OCF=NI_{\mathrm{common}}+D\&A-\mathrm{capex}
-\mathrm{working\ capital\ investment}
-\mathrm{other\ identified\ reinvestment}
$$

The TTM bridge is:

- Common net loss: \$(1.93) billion
- Plus D&A: \$3.99 billion
- Less cash capex: \$20.57 billion
- Less working-capital investment: a \$(3.68) billion investment, meaning a \$3.68 billion cash source
- Less other identified reinvestment: \$0.84 billion
- Unnormalized owner cash: **\$(15.67) billion**

SBC remains expensed in net income and is not added back. The model therefore does not use CFO less SBC less capex as a substitute.

Earnings quality is constrained by:

- D&A equal to 52.58% of TTM revenue.
- Cash capex equal to 270.96% of TTM revenue.
- Significant operating cash support from customer prepayments.
- High interest expense and recurring external financing.
- A \$1.7 billion unrecognized stock-award expense balance expected to be recognized over roughly three years.

### Debt and funding

At June 30, gross debt principal was \$35.55 billion. Disclosed subsequent activity added \$1.2 billion under DDTL 5.5, \$1.2 billion under the revolver, and \$4.2 billion of 2.875% convertible notes due April 2033. The resulting \$42.15 billion is a disclosed pro-forma principal amount, not a measured October 29 balance.

| Contractual principal maturity at June 30 | Amount |
|---|---:|
| Remainder of 2026 | \$4.41bn |
| 2027 | \$6.18bn |
| 2028 | \$4.42bn |
| 2029 | \$2.42bn |
| 2030 | \$3.22bn |
| Thereafter | \$14.90bn |
| Total | **\$35.55bn** |

Operating-lease liabilities were another \$16.32 billion at June 30, with \$29.14 billion of undiscounted payments. They are not separately deducted as debt because lease expense is already included in net income and operating leases are excluded from cash capex; deducting them again would double count the claim.

The financing convention assumes sustainable refinancing of existing debt but zero net borrowing. This is deliberately demanding. The filings show that CoreWeave’s growth currently relies on debt, delayed-draw facilities, OEM financing, equity, and customer prepayments. O1 nevertheless requires \$55.84 billion of modeled owner funding before becoming self-funding; O3 requires \$132.50 billion through P10. These requirements expose a tension between the valuation convention and the company’s evidenced funding model.

### Excess assets and shares

The June balance sheet contained \$5.52 billion cash, \$15 million marketable securities, \$1.38 billion restricted cash, and \$315 million of non-marketable strategic investments.

A \$2.0 billion minimum operating cash balance is a labeled judgment based on quarterly cash operating expense, contractual interest, and construction-flow volatility:

$$
\mathrm{candidate\ excess\ assets}
=5.524-2.000+0.015+0.315
=3.854\ \mathrm{billion}
$$

Restricted cash is excluded. The \$315 million strategic-investment carrying value is not proven realizable value. Because no September balance sheet was available, the \$3.85 billion amount is a material limitation.

The gross-diluted share count is:

| Component | Shares, millions |
|---|---:|
| Class A and B outstanding at July 31 | 551.536602 |
| Unvested RSUs at June 30 | 29.000000 |
| Options outstanding at June 30 | 24.000000 |
| Warrants outstanding at June 30 | 4.000000 |
| Gross diluted shares | **608.536602** |

The associated option and warrant exercise proceeds are \$50.358 million and are included in equity value. Existing and September convert shares are excluded because the related debt is counted. The September ATM authorization permits up to 35 million Class A shares but does not establish that any were sold.

## 5. Outcome Formation

The outcomes were defined from distinct business mechanisms before valuation:

- A platform can convert its contracted build into repeatable, internally funded economics.
- Contracts can be honored but subsequently run off without durable differentiation.
- Capacity can keep growing while reinvestment and financing prevent positive owner cash.
- A material operational failure can force a reset without creditor control.
- A credit event can transfer control away from current common owners.

Software licensing, inference, international expansion, local regulation, cyber events, GPU life, and customer concentration were investigated as conditions within these outcomes rather than separate outcomes.

### Partition rule

Periods are twelve months from October 29, with P1 ending October 29, 2027 and P10 ending October 29, 2036. At every period end, futures are assigned in this priority order:

1. **O5 Restructuring:** an uncured payment default, distressed exchange, foreclosure, court restructuring, liquidation, or equivalent creditor-control event. Once triggered, O5 is absorbing.
2. **O4 Delivery reset:** absent O5, a material reset is triggered by a qualifying RPO removal, asset impairment or abandonment, or repeated power-delivery misses. The quantitative threshold is 15% for the RPO-removal and impairment tests. The alternative power test requires misses greater than 30% at two dated endpoints together with a revenue decline. O4 remains absorbing even if operations later recover.
3. **O3 Capital treadmill:** absent O5 and O4, P10 must show all three of:
   - cumulative P6–P10 owner cash no greater than zero;
   - external ordinary-capex funding in at least three periods; and
   - active-GW growth from P5 to P10 of at least 25%.
4. **O1 Platform scale:** absent the earlier outcomes:
   - cumulative P6–P10 owner cash must be positive;
   - average P9–P10 owner-cash margin must be at least 10%; and
   - at least two of four repeatability tests must pass: renewal of at least 50%, higher-layer mix of at least 10%, top-customer concentration no more than 25%, and internally funded capex in both P9 and P10.
5. **O2 Contract runoff:** every remaining future.

Cross-cutting cyber, regulatory, macroeconomic, international, and technology shocks are assigned according to the operating or credit condition they cause. Priority eliminates overlap; the O2 residual makes the set exhaustive. O1 and O3 cannot overlap because their cumulative-owner-cash tests are contradictory.

### Representative-path tests

| Outcome | Key modeled test result | Assignment |
|---|---|---|
| O1 | P6–P10 owner cash \$34.51bn; P9–P10 margin 10.7%; four repeatability tests pass | O1 |
| O2 | P6–P10 owner cash \$3.56bn but margin 2.9%; only one repeatability test passes | Residual O2 |
| O3 | P6–P10 owner cash \$(42.67)bn; five external-funding periods; active GW grows 35.7% from P5 | O3 |
| O4 | P2 removes 20% of then-current RPO, equal to 19.14% of opening RPO, exceeding 15%; repeated power-miss alternative also passes | O4 |
| O5 | Credit event occurs at P2 | O5 |

The probabilities reflect both supporting and contrary evidence:

- **O1, 30%:** large RPO, additional commitments, improved contract pricing, older-GPU renewal evidence, and rising inference activity support it. Concentration, immature software economics, funding needs, and absence of a structural moat limit it.
- **O2, 27%:** contract lock-in supports harvesting, while weaker renewal, hyperscaler competition, self-build, and long lease obligations prevent compounding.
- **O3, 24%:** the TTM owner-cash deficit, capex intensity, interest burden, new debt, and ATM authorization support it. Customer prepayments, matched financing, and reportedly improving contracts are contrary evidence.
- **O4, 12%:** historical credits, delivery-conditioned RPO, supplier concentration, and the active-to-contracted power gap support it. Recent capacity delivery is contrary evidence.
- **O5, 7%:** debt, leases, covenants, and refinancing dependence support a separate credit branch. Cash, collateral, take-or-pay contracts, and recent financing access are meaningful contrary evidence.

The review and external comparison found no primary evidence supporting a probability or outcome change.

## 6. Valuation Approach

### Cash-flow and timing conventions

Each operating outcome forecasts consolidated income through common net income, then applies the owner-cash bridge. P1 covers October 30, 2026 through October 29, 2027. The company’s FY2026 guidance midpoint implies \$4.62 billion of Q4 revenue; the October 30–December 31 portion is approximately \$3.17 billion. No company guidance existed for the other ten months of P1.

| Outcome | P1 revenue | GAAP EBIT margin | Cash capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| Platform scale | \$21.38bn | 12.0% | \$30.00bn | \$8.98bn | \$0.21bn |
| Contract runoff | \$20.02bn | 9.0% | \$22.00bn | \$8.41bn | \$0.20bn |
| Capital treadmill | \$20.61bn | 5.0% | \$33.00bn | \$8.86bn | \$0.31bn |
| Delivery reset | \$15.41bn | (8.0)% | \$18.00bn | \$6.78bn | \$0.23bn |
| Restructuring | \$17.22bn | (3.0)% | \$25.00bn | \$7.41bn | \$0.26bn |
| Latest-quarter annualized comparator | \$10.30bn | (1.9)% | \$37.60bn management metric | \$5.57bn | \$0.25bn |

Every P1 revenue forecast exceeds the Q2 annualized run rate by more than 10% because average active power is assumed to rise from the 1.75 GW opening estimate and management targeted a \$19 billion December exit run rate. O4 and O5 fall short of that target because their failure mechanisms begin within P1–P2.

The margin comparison is not like-for-like: company guidance is adjusted operating income, while the forecasts are GAAP after SBC and D&A. Cash capex is also not comparable to management’s additions-based capex measure.

The opening operating balance sheet uses:

- \$2.0 billion operating cash;
- \$(20.0) billion net operating working capital;
- \$60.00 billion estimated net PP&E;
- \$3.40 billion other invested assets;
- \$0.28 billion net lease assets; and
- \$42.15 billion debt.

Post-June spending and financing are reflected through disclosed Q3 capex, depreciation, debt draws, and the September convert when constructing these opening balances. Undisclosed repayments, further draws, ATM sales, and September operating cash flows remain limitations. The \$3.85 billion excess-asset amount remains June-dated.

### Hurdle

The newest Treasury observation was the October 29, 2026 nominal ten-year par yield of 4.98%. Damodaran’s October 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout was 4.20%.

$$
r=0.0498+0.0420=0.0918=9.18\%
$$

This rate is used throughout the explicit forecast and terminal value.

### Financing and ownership

Existing debt is assumed refinanced sustainably, but net borrowing is zero. Acquisitions, debt issuance, repayments, dividends, and buybacks are not separate forecast items. A shortfall is funded by owners at the 9.18% hurdle with no share-count change. Common equity is floored at zero.

Excess assets and option/warrant exercise proceeds are added once. Income earned on excess assets is excluded. The share count remains 608.536602 million.

### Terminal economics

Terminal value is calculated from P10:

$$
TV_{10}=\frac{OCF_{11}}{r-g}
$$

No structural moat supports terminal returns above the hurdle. For O1, required terminal reinvestment is therefore:

$$
\mathrm{reinvestment\ rate}=\frac{g}{r}
=\frac{0.03}{0.0918}
=32.6797\%
$$

This produces terminal net reinvestment of \$6.04 billion and owner cash of \$10.61 billion. The resulting return measure is 9.18%; the balance-sheet incremental return is 8.91%.

| Outcome | Terminal growth | Terminal revenue | Terminal owner cash | Terminal mechanism |
|---|---:|---:|---:|---|
| O1 | 3.00% | \$93.59bn | \$10.61bn | No-moat return capped at hurdle |
| O2 | (2.00)% | \$31.08bn | \$1.16bn | Runoff and capital release |
| O3 | 2.00% | \$101.32bn | \$(5.06)bn | Growth remains reinvestment-destructive |
| O4 | 1.25% | \$13.82bn | \$(0.73)bn | Persistent reset burden |
| O5 | Not applicable | Not applicable | Not applicable | Current-common recovery |

## 7. Outcome Distribution

| ID | Name | Meaning | Probability | Per-share value |
|---|---|---|---:|---:|
| O1 | Platform scale | Contracted capacity is delivered, customer and product mix broadens, legacy capacity renews, and capex becomes internally funded | 0.30 | \$73 |
| O2 | Contract runoff | Existing contracts monetize, but weak renewal and fading scarcity produce gradual runoff | 0.27 | \$0 |
| O3 | Capital treadmill | Revenue and capacity expand, but refresh capex and financing prevent positive cumulative owner cash | 0.24 | \$0 |
| O4 | Delivery reset | A material delivery, customer, site, or impairment trigger forces a prolonged operating reset without creditor control | 0.12 | \$0 |
| O5 | Restructuring | A default, restructuring, liquidation, or equivalent creditor-control event leaves current common with no modeled recovery | 0.07 | \$0 |

### O1 — Platform scale

Active power rises to 12.0 GW, revenue reaches \$90.86 billion in P10, and GAAP EBIT margin reaches 25%. Owner cash becomes positive in P6 and reaches \$9.83 billion in P10. The path consumes \$55.84 billion of cumulative owner funding before becoming self-funding.

After the review corrections, O1 equity is \$44.72 billion, or \$73.49 per share before report rounding.

### O2 — Contract runoff

Revenue peaks around \$39.53 billion in P5 before declining to \$31.71 billion in P10. Capex falls materially, but early-period owner funding and the discounted runoff value leave unfloored common equity at approximately \$(19.05) billion. The common-equity floor binds.

### O3 — Capital treadmill

Revenue reaches \$99.33 billion and active capacity 15.6 GW, but P10 capex remains \$31.00 billion and owner cash remains negative at \$(9.40) billion. Unfloored common equity is approximately \$(118.24) billion. The floor binds.

### O4 — Delivery reset

The path crosses the contract-removal and repeated-power-miss tests. Revenue falls to \$11.40 billion by P5 before partially recovering, but owner cash remains negative through P10. Unfloored common equity is approximately \$(61.16) billion. The floor binds.

### O5 — Restructuring

The representative credit event occurs in P2. Pre-event distributions to current common and current-common recovery are both zero. This is a judgment, not an appraised liquidation fact.

## 8. Risks and Sensitivities

The dominant risks are capital requirements, contract-delivery timing, customer and supplier concentration, contract renewal after scarcity fades, financing/refinancing availability, hardware obsolescence, the difference between additions-based and cash capex, and the incomplete current balance sheet.

### Review findings

Every refutation and final-review finding is carried below. Applied effects are already included in the \$22 headline.

| Finding | Disposition | Applied or not | Signed per-share effect |
|---|---|---|---|
| Terminal reinvestment was measured against net income rather than NOPAT, allowing O1 terminal return to exceed the hurdle despite no structural moat | Corrected by increasing terminal reinvestment to \$6.04bn | Applied | O1 \$(1.94); weighted \$(0.58) |
| Gross-diluted shares included options and warrants without their exercise proceeds | Added \$50.358m proceeds once | Applied | O1 +\$0.08; weighted +\$0.02 |
| \$3.854bn excess assets are dated June 30, not October 29 | Retained with unresolved label and zero-value bound | Not applied | O1 approximately \$(6); weighted \$(1.90), bound |
| Federal and state NOLs were not used; Section 382 limitations are unavailable | Full federal-NOL use shown only as sensitivity | Not applied | O1 +\$0.66; weighted +\$0.20, estimate |
| Share count combines July cover shares with June award data; ATM usage is unknown | Retained as best-supported count | Not applied | Direction and amount unavailable |
| O4’s RPO removal was labeled as 20% of opening RPO | Relabeled as 20% of then-current RPO, equal to 19.14% of opening RPO | Applied | \$0 |
| Repeated-power-miss test lacked P2–P3 targets | Straight-line 3.0/4.667/6.333/8.0 GW interpolation used for the procedural check | Applied | \$0 |
| Terminal-return heading said “g / rate” | Relabeled “g / NOPAT reinvestment rate” | Applied | \$0 |
| TTM gross PP&E balance-increase proxy exceeds cash capex by \$13.47bn | Left unresolved because PP&E payables, OEM debt creation, and settlement timing cannot be rolled without double counting | Not applied | O1 approximately \$(20); weighted approximately \$(6), conditional estimate |
| Secondary Oppenheimer account suggested a \$4bn liquidation residual | Left unresolved without appraisal, priority waterfall, costs, or original report | Not applied | O5 approximately +\$7; weighted +\$0.46, estimate |
| Rebuild of O1 and final probability arithmetic | Reproduced \$73.49 and exact weighted value \$22.046470 | No correction needed | \$0 |

The applied findings change O1 from \$75.34 to \$73.49 and weighted value from \$22.60 to \$22.05.

### Joint unapplied sensitivity

The copied joint sensitivity applies only:

- zero excess assets: weighted effect \$(1.90); and
- full use of the \$4.3 billion federal NOL: weighted effect +\$0.20.

The net direction is downward, producing a review-adjusted sensitivity of **\$20 per share** from the **\$22** base.

It excludes:

- share-count uncertainty, whose sign and amount are unavailable;
- the PP&E financing/capex-timing issue, a conditional weighted downside of approximately \$6;
- the Oppenheimer recovery, a weighted upside of \$0.46; and
- changes to the hurdle or outcome probabilities.

### Rate and fade sensitivities

The recorded pre-correction ±100-basis-point sensitivity placed O1 at about \$113 using 8.18% and \$49 using 10.18%; O2–O4 remained at zero. Because this sensitivity predates the terminal NOPAT correction, it shows direction and magnitude but is not an exact sensitivity around the corrected \$73 value.

Holding P5 ratios instead of applying the modeled fade produced approximately \$74 per share for O1 before the terminal correction; the other common-equity floors remained binding. The small O1 difference indicates that the terminal reinvestment correction, rather than the explicit fade alone, is the more important reviewed terminal adjustment.

## 9. External Comparisons

Outside targets and fair values were used only to identify disagreements. None was imported into the DCF.

### Consensus comparison

| Basis | FY2027 revenue | FY2027 NI | FY2027 EPS | FY2028 revenue | FY2028 NI | FY2028 EPS |
|---|---:|---:|---:|---:|---:|---:|
| Calendarized weighted model | \$21.21bn | \$(2.09)bn | \$(3.44) | \$29.33bn | \$(0.13)bn | \$(0.22) |
| Reported consensus | \$26.47bn | \$(2.79)bn | \$(4.68) | \$43.55bn | \$(1.09)bn | \$(1.98) |
| Consensus NI on analysis shares | \$26.47bn | \$(2.79)bn | \$(4.59) | \$43.55bn | \$(1.09)bn | \$(1.80) |

Consensus was more optimistic on revenue but more pessimistic on net income and EPS. The disagreement therefore concerns margins, financing cost, and operating leverage as well as scale.

### Discrepancies and decisions

| Source and quality | Disagreement | Decision | Primary-evidence assessment and effect | Applied |
|---|---|---|---|---|
| Morningstar, professional equity research | Approximately \$106 fair value; no moat; five-year detailed forecast plus fade and perpetuity | Unresolved diagnostic | Terminal marginal ROIC equals the hurdle in both methods, but exact WACC, interim fade, reinvestment, and share inputs were unavailable | No |
| S&P Global Ratings, high-quality credit research | Higher revenue/capex and materially higher debt/lease burden in its credit base case | Reject as direct equity adjustment | Useful for funding risk, but definitions and financing conventions do not reconcile to owner cash | No |
| MarketScreener/S&P Global Market Intelligence consensus aggregator | Higher FY2027–28 revenue and worse NI/EPS | Unresolved | Indicates materially different operating leverage; consensus estimates are not primary evidence | No |
| JT Capital, detailed practitioner DCF | Approximately \$119 value, 12.1% rate, 2% terminal growth, capex approaching D&A | Reject; convention bridge only | Rate-only bridge lowers weighted value by about \$17; terminal-capex-equals-D&A bridge raises it by about \$19 but does not fund retained growth | No |
| Sonde Markets, practitioner DCF | Approximately \$124 at 9%/3%, using 546m shares | Reject; convention bridge only | A 9.0% rate adds \$1.69 weighted; the smaller share count adds \$2.52 weighted | No |
| Kerrisdale, positioned short-seller report | Roughly \$10 midpoint using multiples and 548m shares | Reject | Stale and methodologically different; share-only bridge adds \$2.43 weighted, but its operating method is not owner cash | No |
| Oppenheimer account reported by StreetInsider, inaccessible original | \$4bn liquidation residual after stated recoverable assets and liabilities | Unresolved | No primary appraisal, lien waterfall, wind-down costs, or original report; would add \$0.46 weighted if fully available to common | No |
| SEC PP&E tables versus model cash capex | \$13.47bn gap between gross PP&E balance-increase proxy and cash paid | Unresolved | Filings show PP&E payables and OEM-financed additions, preventing a clean substitution without double counting | No |
| Galaxy Digital shareholder update, primary counterparty document | Helios delivery and long-duration lease commitments reinforce large delivery and financing exposure | Map to existing outcomes | Conditions O1/O3/O4 and accelerates O5 if financing fails; not a distinct mechanism | No |

External topics—backlog conversion, power delivery, pricing, GPU useful life, customer concentration, software, financing, internal controls, cybersecurity, international buildout, and Galaxy/Helios commitments—fit the existing partition. No outside discrepancy met the primary-evidence standard for changing an outcome, probability, or value.

## 10. Sources and Calculations

### Source register

Core primary sources were initially retrieved October 29, 2026 at 6:56 p.m. CDT and reverified where material at 8:41:52 p.m. CDT. External-comparison sources were retrieved by 8:53:36 p.m. CDT. The quote was retrieved at 9:04:47 p.m. CDT.

| Ref. | Publisher and document | Precise locator and use |
|---|---|---|
| S1 | SEC/CoreWeave, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), filed March 2, 2026 | Cover; Business pp. 4–12; Risk Factors pp. 14–42; MD&A pp. 67–78; statements pp. 85 and 89; Notes 1, 2, 10, and 11 |
| S2 | SEC/CoreWeave, [Amendment No. 2 to Form S-1](https://www.sec.gov/Archives/edgar/data/1769628/000119312525052207/d899798ds1a.htm), filed March 20, 2025 | Summary Financial Data pp. 22–23; MD&A pp. 95–112; Business pp. 129 and 154–155; audited statements F-6 and F-10; Note 2 F-24 |
| S3 | SEC/CoreWeave, [June 30, 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), filed August 12, 2026 | Cover; pp. 6, 7, and 11; Notes 2, 3, 8, 10, 11, and 13; subsequent events p. 40; MD&A pp. 41–47; cash-flow lines 428–480; award and NOL disclosures |
| S4 | CoreWeave, [Q2 2026 Earnings Presentation](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CoreWeave-Q2-26-Earnings-Presentation.pdf), August 11, 2026 | pp. 5–8 capacity/results; pp. 13–16 backlog/capex; pp. 20–22 GAAP reconciliations |
| S5 | CoreWeave, [Q2 and FY2026 Outlook Presentation](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CoreWeave-Q2-26-Earnings-Outlook-Presentation.pdf), August 11, 2026 | p. 3 guidance |
| S6 | SEC/CoreWeave, [September 17, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm), filed September 22, 2026 | Item 1.01, lines 65–105; \$4.2bn convert and \$566.2m capped-call cost |
| S7 | SEC/CoreWeave, [September 17, 2026 Form 424B5](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm) | Cover and “The Offering,” p. S-7; 35m-share ATM authorization |
| S8 | CoreWeave, [“Continues to Contract New Compute Capacity at Higher Prices”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Continues-to-Contract-New-Compute-Capacity-at-Higher-Prices/default.aspx), September 17, 2026 | Opening two paragraphs; short-duration contract pricing |
| S9 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | October 29, 2026 row, line 776; methodology lines 789–791 |
| S10 | NYU Stern/Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Implied ERP on October 1, 2026,” trailing 12 month with adjusted payout |
| S11 | SemiAnalysis, [“ClusterMAX 3.0”](https://newsletter.semianalysis.com/p/clustermax-30-the-industry-standard), September 23, 2026 | Executive Summary and Testing Methodology; contrary moat evidence |
| S12 | CoreWeave, [Q3 2026 results-date announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Announces-Date-of-Third-Quarter-2026-Financial-Results-and-Conference-Call/default.aspx), October 27, 2026 | Opening paragraph; establishes absence of Q3 statements at valuation date |
| S13 | CoreWeave, [Denmark and global network announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Expands-Global-AI-Cloud-Platform-With-New-Capacity-in-Denmark-and-First-Global-AI-Network-Backbone/default.aspx), October 27, 2026 | Opening capacity paragraphs; majority of planned 22.5 MW online |
| E1 | Galaxy Digital, [Q3 shareholder update](https://investor.galaxy.com/static-files/040b6ab8-8c2b-42d9-8355-c073517953e1) | pp. 4 and 26; Helios MW delivery, lease capacity, and duration |
| E2 | S&P Global Ratings, [CoreWeave Outlook Revised to Positive](https://www.spglobal.com/ratings/en/regulatory/article/-/view/type/HTML/id/3543327) | “Our Base-Case Scenario” and upside scenario |
| E3 | Morningstar, [CoreWeave valuation article](https://www.morningstar.com/stocks/debt-fueled-coreweave-surges-ai-boom-is-stock-buy), June 3, 2026 | Fair value, no-moat rating, uncertainty, revenue and cash-flow discussion |
| E4 | Morningstar, [Fair Value methodology](https://admainnew.morningstar.com/webhelp/glossary_definitions/stocks/stocksglossary_Morningstar_Fair_Value.html) | Five-year forecast, interim fade, and perpetuity methodology |
| E5 | MarketScreener/S&P Global Market Intelligence, [CRWV financial estimates](https://www.marketscreener.com/quote/stock/COREWEAVE-INC-185380761/finances/) | Projected income statement, cash flow, and EPS panels |
| E6 | JT Capital, [CoreWeave Update](https://jmtcapitalresearch.com/coreweave-crwv-update), September 22, 2026 | Revenue/backlog, capex, and valuation sections |
| E7 | Sonde Markets, [CRWV research](https://sondemarkets.com/research/crwv/), August 12, 2026 | DCF assumptions, discount-rate sensitivities, shares, and net debt |
| E8 | Kerrisdale Capital, [CoreWeave report](https://www.kerrisdalecap.com/wp-content/uploads/2025/09/Kerrisdale-CoreWeave.pdf), September 2025 | p. 24 and disclaimer; valuation midpoint and share basis |
| E9 | StreetInsider, [secondary account of Oppenheimer work](https://www.streetinsider.com/Investing/Oppenheimer%2Bholds%2B%24150%2BCoreWeave%2Btarget%2C%2Bsees%2Bbond%2Bselloff%2Bas%2Boverdone/27237488.html), October 27, 2026 | Lines 188–192; reported recoverable assets, debt, liabilities, and residual |
| Q1 | StockAnalysis, [CRWV historical prices](https://stockanalysis.com/stocks/crwv/history/) | October 29, 2026 row; completed regular-session close |

### Annual schedules

Amounts are USD billions except active GW and margins. These schedules are representative paths, not probability-weighted forecasts. Negative working-capital investment is a cash source.

#### O1 — Platform scale

| P | End | Active GW | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC investment | Other reinvestment | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 3.0 | 21.38 | 2.57 | 3.29 | 0.21 | (0.94) | 8.98 | 30.00 | (1.00) | 0.43 | (21.39) |
| 2 | 2028-10-29 | 4.5 | 33.00 | 5.94 | 3.03 | 0.29 | 2.61 | 11.55 | 32.00 | (1.00) | 0.50 | (17.33) |
| 3 | 2029-10-29 | 6.2 | 46.01 | 10.12 | 2.78 | 1.10 | 6.24 | 13.80 | 30.00 | 1.00 | 0.46 | (11.42) |
| 4 | 2030-10-29 | 8.0 | 59.64 | 14.91 | 2.61 | 2.21 | 10.08 | 14.91 | 28.00 | 2.00 | 0.48 | (5.48) |
| 5 | 2031-10-29 | 9.0 | 69.70 | 18.82 | 2.44 | 3.44 | 12.94 | 15.33 | 25.00 | 3.00 | 0.49 | (0.22) |
| 6 | 2032-10-29 | 9.8 | 75.20 | 21.06 | 2.32 | 3.93 | 14.80 | 15.04 | 23.00 | 4.00 | 0.45 | 2.39 |
| 7 | 2033-10-29 | 10.5 | 80.19 | 22.45 | 2.32 | 4.23 | 15.91 | 14.43 | 21.00 | 4.00 | 0.40 | 4.94 |
| 8 | 2034-10-29 | 11.1 | 84.24 | 22.74 | 2.32 | 4.29 | 16.14 | 14.32 | 20.00 | 2.00 | 0.42 | 8.04 |
| 9 | 2035-10-29 | 11.6 | 87.96 | 22.17 | 2.32 | 4.17 | 15.68 | 14.07 | 19.00 | 1.00 | 0.44 | 9.31 |
| 10 | 2036-10-29 | 12.0 | 90.86 | 22.72 | 2.32 | 4.28 | 16.11 | 13.63 | 19.00 | 0.46 | 0.45 | 9.83 |

#### O2 — Contract runoff

| P | End | Active GW | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC investment | Other reinvestment | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 2.8 | 20.02 | 1.80 | 3.37 | 0.20 | (1.77) | 8.41 | 22.00 | 0.00 | 0.20 | (15.56) |
| 2 | 2028-10-29 | 4.0 | 28.22 | 3.95 | 3.29 | 0.07 | 0.60 | 10.16 | 20.00 | 0.00 | 0.23 | (9.47) |
| 3 | 2029-10-29 | 5.0 | 35.10 | 5.62 | 3.16 | 0.37 | 2.09 | 11.23 | 17.00 | 2.00 | 0.18 | (5.86) |
| 4 | 2030-10-29 | 5.8 | 38.88 | 6.61 | 3.03 | 0.64 | 2.93 | 11.28 | 14.00 | 3.00 | 0.16 | (2.95) |
| 5 | 2031-10-29 | 6.0 | 39.53 | 6.72 | 2.95 | 0.79 | 2.98 | 10.67 | 10.00 | 4.00 | 0.12 | (0.47) |
| 6 | 2032-10-29 | 5.9 | 38.08 | 6.09 | 2.87 | 0.68 | 2.55 | 9.90 | 8.00 | 3.00 | 0.11 | 1.34 |
| 7 | 2033-10-29 | 5.75 | 36.12 | 5.42 | 2.74 | 0.56 | 2.12 | 9.03 | 7.50 | 3.00 | 0.11 | 0.54 |
| 8 | 2034-10-29 | 5.6 | 34.33 | 4.81 | 2.66 | 0.45 | 1.70 | 8.24 | 7.00 | 3.00 | 0.10 | (0.16) |
| 9 | 2035-10-29 | 5.45 | 32.87 | 4.27 | 2.61 | 0.35 | 1.31 | 7.56 | 6.80 | 1.00 | 0.10 | 0.97 |
| 10 | 2036-10-29 | 5.3 | 31.71 | 3.81 | 2.53 | 0.27 | 1.01 | 6.98 | 6.65 | 0.37 | 0.10 | 0.87 |

#### O3 — Capital treadmill

| P | End | Active GW | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC investment | Other reinvestment | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 3.1 | 20.61 | 1.03 | 3.58 | 0.31 | (2.86) | 8.86 | 33.00 | (3.00) | 0.41 | (24.41) |
| 2 | 2028-10-29 | 5.0 | 32.81 | 2.95 | 3.67 | 0.33 | (1.04) | 12.47 | 35.00 | (4.00) | 0.49 | (20.07) |
| 3 | 2029-10-29 | 7.2 | 46.97 | 5.64 | 3.71 | 0.19 | 1.73 | 15.97 | 38.00 | (3.00) | 0.47 | (17.77) |
| 4 | 2030-10-29 | 9.5 | 60.96 | 8.53 | 3.71 | 0.72 | 4.10 | 18.90 | 40.00 | (2.00) | 0.49 | (15.49) |
| 5 | 2031-10-29 | 11.5 | 73.50 | 11.03 | 3.58 | 1.34 | 6.10 | 21.32 | 40.00 | (1.00) | 0.51 | (12.10) |
| 6 | 2032-10-29 | 13.0 | 83.30 | 12.50 | 3.46 | 1.90 | 7.14 | 22.49 | 38.00 | 1.00 | 0.50 | (9.87) |
| 7 | 2033-10-29 | 14.0 | 89.78 | 12.57 | 3.37 | 1.93 | 7.27 | 22.44 | 35.00 | 2.00 | 0.45 | (7.74) |
| 8 | 2034-10-29 | 14.7 | 93.99 | 12.22 | 3.29 | 1.88 | 7.06 | 21.62 | 33.00 | 3.00 | 0.47 | (7.80) |
| 9 | 2035-10-29 | 15.2 | 97.18 | 11.66 | 3.16 | 1.79 | 6.72 | 20.41 | 31.50 | 3.00 | 0.49 | (7.86) |
| 10 | 2036-10-29 | 15.6 | 99.33 | 10.93 | 3.03 | 1.66 | 6.23 | 19.87 | 31.00 | 4.00 | 0.50 | (9.40) |

#### O4 — Delivery reset

| P | End | Active GW | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC investment | Other reinvestment | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 2.2 | 15.41 | (1.23) | 3.79 | 0.23 | (5.26) | 6.78 | 18.00 | 2.00 | 0.46 | (18.94) |
| 2 | 2028-10-29 | 2.4 | 16.10 | (1.93) | 4.00 | 0.24 | (6.18) | 6.76 | 12.00 | 4.00 | 0.32 | (15.74) |
| 3 | 2029-10-29 | 2.2 | 14.26 | (2.57) | 4.22 | 0.21 | (7.00) | 5.70 | 8.00 | 6.00 | 0.14 | (15.43) |
| 4 | 2030-10-29 | 2.0 | 12.18 | (1.83) | 4.22 | 0.18 | (6.23) | 4.51 | 5.00 | 4.00 | 0.06 | (10.78) |
| 5 | 2031-10-29 | 2.0 | 11.40 | (0.91) | 4.00 | 0.17 | (5.09) | 3.88 | 3.50 | 2.00 | 0.03 | (6.75) |
| 6 | 2032-10-29 | 2.1 | 11.89 | (0.24) | 3.79 | 0.12 | (4.15) | 3.57 | 3.00 | 1.00 | 0.04 | (4.62) |
| 7 | 2033-10-29 | 2.15 | 12.43 | 0.25 | 3.58 | 0.12 | (3.46) | 3.36 | 2.70 | 0.50 | 0.04 | (3.34) |
| 8 | 2034-10-29 | 2.2 | 12.83 | 0.64 | 3.37 | 0.13 | (2.86) | 3.08 | 2.50 | 0.30 | 0.04 | (2.62) |
| 9 | 2035-10-29 | 2.25 | 13.24 | 1.19 | 3.16 | 0.13 | (2.10) | 2.91 | 2.20 | 0.20 | 0.04 | (1.63) |
| 10 | 2036-10-29 | 2.3 | 13.65 | 1.64 | 2.95 | 0.14 | (1.45) | 2.73 | 2.00 | 0.00 | 0.04 | (0.76) |

#### O5 — Restructuring

| P | End | Active GW | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC investment | Other reinvestment | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 2.4 | 17.22 | (0.52) | 4.00 | 0.26 | (4.78) | 7.41 | 25.00 | 4.00 | 0.34 | (26.72) |
| 2 | 2028-10-29 | 1.5 | 8.00 | (2.40) | 5.06 | 0.12 | (7.58) | 2.80 | 5.00 | 16.00 | 0.08 | (25.86) |
| 3 | 2029-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 4 | 2030-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 5 | 2031-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 6 | 2032-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 7 | 2033-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 8 | 2034-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 9 | 2035-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| 10 | 2036-10-29 | 0.0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |

Rows after P2 are not used to value O5; they only show that the current common claim ceases to receive modeled operating cash.

### Operating-balance-sheet endpoints

| Outcome | P10 invested capital | Constant debt | Peak or ending cumulative owner funding |
|---|---:|---:|---:|
| O1 | \$176.57bn | \$42.15bn | \$55.84bn |
| O2 | \$91.92bn | \$42.15bn | \$34.47bn |
| O3 | \$220.61bn | \$42.15bn | \$132.50bn |
| O4 | \$82.51bn | \$42.15bn | \$80.60bn |
| O5 | \$62.61bn at P2 | \$42.15bn | \$52.58bn at P2 |

### Discount and terminal workings

| Item | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| PV of P1–P10 owner cash | \$(30.53)bn | \$(27.27)bn | \$(92.89)bn | \$(61.23)bn |
| Terminal growth | 3.00% | (2.00)% | 2.00% | 1.25% |
| Terminal owner cash | \$10.61bn | \$1.16bn | \$(5.06)bn | \$(0.73)bn |
| Terminal value | \$171.71bn | \$10.40bn | \$(70.42)bn | \$(9.24)bn |
| PV of terminal value | \$71.34bn | \$4.32bn | \$(29.26)bn | \$(3.84)bn |
| Excess assets | \$3.85bn | \$3.85bn | \$3.85bn | \$3.85bn |
| Exercise proceeds | \$0.05bn | \$0.05bn | \$0.05bn | \$0.05bn |
| Unfloored equity | \$44.72bn | \$(19.05)bn | \$(118.24)bn | \$(61.16)bn |
| Floored value per share | \$73 | \$0 | \$0 | \$0 |

For O1:

$$
TV_{10}=\frac{10.611475}{0.0918-0.03}
=171.706708\ \mathrm{billion}
$$

The P10 discount factor is 2.406750, producing \$71.34 billion of terminal present value. Adding explicit-period cash, excess assets, and exercise proceeds gives \$44.72 billion of common equity and \$73.49 per diluted share.

### Checks

- TTM revenue, net income, D&A, capex, working capital, other reinvestment, and owner cash all reproduce from filed inputs.
- Every operating balance sheet balances; maximum reproduced difference was \$0.000 million.
- Probability sum: $0.30+0.27+0.24+0.12+0.07=1.00$.
- Exact weighted value: \$22.046470 per share.
- Every representative schedule satisfies its assigned partition outcome.
- O1 terminal return is limited to the 9.18% hurdle on the required NOPAT basis.
- Gross-dilution exercise proceeds are included once.
- Debt, leases, excess assets, and separately valued assets are not double counted.
- The four negative unfloored outcomes are reported at the required \$0 common-equity floor.
- No outside target, market quote, analyst probability, consensus estimate, or reverse DCF entered the outcome selection or valuation.