# Broadcom Inc. (NASDAQ: AVGO) — Refute

## Conclusion

The probability-weighted value remains **$255.41 per share**. I reproduced every outcome valuation, terminal value, discount factor, probability, financing roll-forward, and P5-ratio sensitivity independently to more than nine decimal places.

One calculation error was confirmed in the Research-stage baseline: Broadcom’s cash-flow statement combines intangible and right-of-use asset amortization, but the analysis treated the whole amount as D&A. Correct TTM D&A is **$8.626 billion**, not $8.764 billion, and reported-basis TTM owner cash is **$29.414 billion**, not $29.552 billion. This does not change the DCF because the forecast uses the separate filed intangible-amortization schedule and a separately modeled depreciation formula.

A material presentation weakness was also confirmed: O1–O9 are direct owner-cash-margin scenarios, not independently built income-statement forecasts. EBIT is back-solved from the selected owner-cash margin; consequently, the stated gross-margin, SBC, and O9 loss inputs are consistency or accounting-allocation inputs rather than independent valuation drivers. Correctly characterizing the model does not change its arithmetic values.

No outcome or probability changed. No filing or financial result was published after the November 9, 2026 valuation date. Same-day company announcements concerned a future December 9 earnings release and a VMware open-source contribution, not new financial results. Sources were rechecked November 9, 2026 at approximately 4:45 p.m. CST.

Calculations reproduce in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261109T213918Z-f846/workings/04-refute-recompute.ps1>).

## Findings and corrections

### R1 — D&A included operating-lease ROU amortization

Confirmed and corrected.

The original baseline used Broadcom’s cash-flow line labeled “amortization of intangible and right-of-use assets”: $8.201 billion in FY2025, $6.047 billion in 9M26, and $6.116 billion in 9M25. Those amounts include ROU amortization and therefore are not entirely the D&A add-back specified by the owner-cash policy.

Acquisition-intangible amortization is separately reported in the income statements:

- FY2025: `6,031 + 2,031 = 8,062`.
- 9M26: `4,422 + 1,520 = 5,942`.
- 9M25: `4,486 + 1,524 = 6,010`.

These are sourced facts from Broadcom’s cost-of-revenue and operating-expense lines. [Broadcom, FY2025 Form 10-K, consolidated operations and cash flows, pp. 48–50](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm); [Broadcom, Q3 FY2026 Form 10-Q, statements of operations and cash flows, pp. 3–5 and MD&A pp. 26–27](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

Corrected baseline:

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 63,887 | 71,089 | 45,872 | **89,104** |
| Common net income | 23,126 | 29,747 | 14,608 | **38,265** |
| Acquisition-intangible amortization | 8,062 | 5,942 | 6,010 | **7,994** |
| Depreciation | 574 | 484 | 426 | **632** |
| Corrected D&A | 8,636 | 6,426 | 6,436 | **8,626** |
| Capex | 623 | 1,013 | 386 | **1,250** |
| Working-capital investment | 4,882 | 9,996 | 3,860 | **11,018** |
| Net borrowing | −2,812 | −6,054 | −3,657 | **−5,209** |

Corrected owner-cash bridge, derived:

\[
38{,}265+8{,}626-1{,}250-11{,}018-5{,}209
=\mathbf{29{,}414}.
\]

The previous $29.552 billion was overstated by **$138 million**.

Corrected historical D&A:

| Fiscal year | Corrected D&A | D&A/revenue |
|---|---:|---:|
| 2021 | 5,942 | 21.65% |
| 2022 | 4,888 | 14.72% |
| 2023 | 3,749 | 10.47% |
| 2024 | 9,860 | 19.12% |
| 2025 | 8,636 | 13.52% |
| TTM | 8,626 | 9.68% |

The corresponding filed acquisition-amortization and depreciation lines appear in Broadcom’s [FY2023 Form 10-K, consolidated statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1730168/000173016823000096/avgo-20231029.htm).

This correction has **no DCF effect**: forecast amortization comes from the Q3 filing’s separate schedule—$6.980 billion, $5.833 billion, $4.686 billion, $3.479 billion, and $3.339 billion thereafter—and depreciation is modeled separately. [Broadcom Q3 FY2026 10-Q, Note 4, expected amortization table, p. 12](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

### R2 — The income statements are back-solved from owner cash

Confirmed; the model description is corrected, while the values are retained.

For O1–O9, the calculation proceeds as follows:

1. Select the Weigh-stage owner-cash margin.
2. Calculate target owner cash as revenue times that margin.
3. Forecast D&A, capex, working capital, and policy-required net borrowing.
4. Solve backward for common net income, pretax income, and EBIT.

Accordingly:

- Gross margin does not independently determine EBIT or owner cash; it serves as an upper-bound check.
- Changing forecast SBC does not change EBIT or owner cash; SBC is implicitly contained in the selected owner-cash margin.
- Changing O9’s stated special loss while re-solving EBIT also does not change owner cash.
- The schedules are internally arithmetically correct, but they are **direct owner-cash-margin scenario DCFs**, not bottom-up income-statement forecasts.

I tested the unused direct EBIT-margin arrays in the calculation file. They would produce a weighted value of **$292.72**, but this is not a valid correction because the resulting owner-cash margins violate the outcome economics already fixed in Weigh. For example:

| Outcome | Direct-EBIT P1 owner margin | Weigh-stage P1–P2 range |
|---|---:|---:|
| O1 | 37.94% | 27%–34% |
| O2 | 37.13% | 25%–32% |
| O3 | 33.54% | 20%–28% |
| O5 | 37.10% | 26%–33% |

The Weigh-stage owner-cash ranges control; the dormant EBIT arrays do not. The correction is therefore to relabel gross margin, SBC, and the O9 loss as feasibility/accounting-allocation checks rather than causal DCF drivers. The numerical values remain unchanged.

Broadcom’s filings confirm that SBC and acquisition amortization are real GAAP expenses excluded from its segment measures but included in consolidated operating income. [Broadcom Q3 FY2026 10-Q, Note 9, segment reconciliation, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

### R3 — O9’s $53 billion loss is unresolved, not sourced

Confirmed as unresolved and left unapplied.

Primary sources establish two disclosed maximum backstops:

- Approximately **$29 billion**, with liability based on 85% of outstanding lease amounts less rack-sale value. [Broadcom Q3 FY2026 10-Q, commitments and financial-guarantee disclosure](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).
- Approximately **$43 billion**, with liability based on 72.5% of outstanding amounts less rack value. [Broadcom, October 26, 2026 Form 8-K, Item 2.03](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm).

The October financing announcement describes a $63 billion Anthropic SPV and Broadcom residual-value support for its first-lien financing, but it does not reconcile that support with the earlier $29 billion disclosure. [Broadcom and financing partners, “$63 Billion Financing Structure,” October 26, 2026](https://investors.broadcom.com/news-releases/news-release-details/bank-america-blackstone-citi-and-morgan-stanley-announce).

Thus, `$29b + $43b − $19b recovery = $53b` remains a labeled judgment. Holding the published P3 operating EBIT fixed produces these bounds:

| Alternative loss | Interpretation | O9 value effect | Weighted effect |
|---:|---|---:|---:|
| 72,000 | Both maximums additive; zero recovery | **−$2.98** | **−$0.21** |
| 24,000 | Only $43b exposure, less $19b recovery | **+$3.92** | **+$0.27** |
| 10,000 | Only $29b exposure, less $19b recovery | **+$5.74** | **+$0.40** |

These are bounds, not alternative selected values. They use the independently calculated P3 discount factor `1.0927³ = 1.304676467983`. No primary evidence selects one of these alternatives, so the $53 billion judgment and O9’s value remain unchanged.

### R4 — Two software-test variables were asserted but not separately scheduled

Confirmed but minor and unapplied.

The partition rule requires Broadcom to:

- Own and strategically support VCF; and
- Avoid a divestiture or final remedy removing its economics.

The schedules report only ownership flags. They do not separately forecast strategic support and regulatory-remedy flags. This is a disclosure defect under the requirement to forecast every tested variable.

It does not change the representative-path assignments:

- O1, O3, O5, and O7 pass the real-software revenue tests and their narratives assume ownership, support, and no remedy.
- O2, O4, O6, and O8 already fail on real software revenue.
- O9 and O10 are assigned by higher-priority events.

The additional variables should be shown explicitly in later schedules, but no value or probability change is supported.

## Challenges that did not overturn the analysis

### Rate, shares and excess assets

The common rate independently reproduces:

\[
r=0.0486+0.0441=\mathbf{0.0927}.
\]

The Treasury’s latest available observation before valuation was **4.86% on November 6, 2026**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP was **4.41%**. [NYU Stern, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The probability total is exactly `1.000000000000`.

The diluted count remains **4,894.629865 million**, derived from 4,773.629865 million cover-page shares plus the Q3 diluted-award increment of 121 million. The estimate remains imperfect because the award dilution is a quarterly weighted-average amount, but no better valuation-date treasury-stock calculation is disclosed. [Broadcom Q3 FY2026 10-Q, cover page and EPS Note 5, pp. 1 and 14](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

Excess assets remain the judgmental `23,975 − 10,000 = $13,975 million`. The unfiled November 1 balance sheet remains a limitation; no sourced valuation-date cash balance is available.

### Period 1

Common references, derived from the latest filing and guidance:

- Q3 annualized revenue: **$118.364 billion**.
- Q4 guidance annualized: **$139.200 billion**.
- Q3 adjusted GAAP operating margin excluding $115 million restructuring: **54.31%**.
- Q3 annualized capex: **$2.128 billion**.
- Q3 annualized D&A: **$8.852 billion**.
- Q3 GAAP tax rate: **14.32%**.
- Q4 non-GAAP margin and tax indications: **66%** and approximately **16%**.

[Broadcom, Q3 FY2026 earnings release, Business Outlook](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial); [Broadcom Q2 and Q3 FY2026 Forms 10-Q, cash-flow statements](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000054/avgo-20260503.htm).

| ID | P1 revenue | Implied GAAP EBIT margin | Owner-cash margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 172,000 | 41.73% | 31% | 2,580 | 7,738 | 16% |
| O2 | 171,000 | 38.13% | 28% | 2,565 | 7,737 | 16% |
| O3 | 142,000 | 31.64% | 24% | 2,272 | 7,722 | 16% |
| O4 | 134,000 | 27.62% | 21% | 2,010 | 7,709 | 16% |
| O5 | 172,000 | 39.35% | 29% | 2,580 | 7,738 | 16% |
| O6 | 167,000 | 36.75% | 27% | 2,338 | 7,726 | 16% |
| O7 | 134,000 | 31.06% | 24% | 1,742 | 7,696 | 16% |
| O8 | 120,000 | 23.05% | 18% | 1,440 | 7,681 | 16% |
| O9 | 163,000 | 40.25% | 30% | 2,445 | 7,731 | 16% |
| O10 | 110,000 | 20.00% | 16.13% pre-trigger | 1,100 | 7,664 | 16% |

The departures from current guidance and run rates are tied to each outcome’s AI deployment, software-retention, or distress mechanism. D&A is lower than the Q3 annualized rate because filed acquisition amortization declines. No arithmetic error was found.

### Financing and balance sheets

`L` reproduces as:

\[
L=\frac{59{,}419}{145{,}134}
=0.409407857566.
\]

Every O1–O9 period passed these identities:

\[
PPE_t=PPE_{t-1}+capex_t-depreciation_t,
\]

\[
intangibles_t=intangibles_{t-1}-amortization_t,
\]

\[
debt_t=debt_{t-1}+L(capex-D\&A+\Delta WC),
\]

and invested capital equaled the sum of operating cash, NWC, PP&E, intangibles, goodwill, and other net operating assets. Interest is charged on opening debt. No balance or addition failure was reproduced.

The earlier Weigh-stage descriptions of declining debt in O1 and some other paths remain inconsistent with the mandatory financing rule, but the Model stage disclosed and correctly followed the rule.

### Partition and probabilities

The partition remains mutually exclusive and exhaustive:

1. Test O10 restructuring first.
2. Test O9 qualifying customer/SPV default while Broadcom remains solvent.
3. Allocate the residual among the eight Boolean combinations of early AI pass/fail, AI durability pass/fail, and software retention pass/fail.

O9 cannot overlap O10 because O10 has priority. O1–O8 cannot overlap because every Boolean combination appears once. Missing disclosure is assigned as a failed test. All ten modeled paths map to their intended cell.

No probability rationale was contradicted by new primary evidence, so subjective probabilities remain unchanged.

### Moats and terminal economics

No competitive-advantage reclassification is supported.

- The protected-IP barrier exists now: Broadcom reported approximately 19,000 issued patents, expirations through 2044, copyrights, proprietary source code and trade secrets. It remains structural under the policy because it operates beyond P10, although expiry, design-around, cross-licensing and technical displacement remain explicit end conditions. [Broadcom FY2025 10-K, Business—Intellectual Property, pp. 8–9 and Risk Factors p. 24](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm).
- Custom-design qualification remains time-boxed to each platform generation.
- VMware switching costs remain outcome-dependent and support only software-pass paths.
- Efficient scale in legacy access products remains time-boxed and is not used as a perpetual terminal barrier.

The high balance-sheet incremental returns remain a limitation, not an arithmetic error. Broadcom expenses R&D, including engineering and SBC, as incurred; it is already deducted from net income and cannot also be subtracted as separate reinvestment without double counting. The protected-IP portfolio is the named structural barrier supporting returns above `r`, while patent expiry and customer design-around remain erosion channels.

The pre-fade sensitivity was reproduced exactly:

| ID | Base value | P5 ratios held through P10 | Difference |
|---|---:|---:|---:|
| O1 | 421.97 | 459.43 | +37.46 |
| O2 | 295.26 | 310.71 | +15.45 |
| O3 | 367.49 | 378.95 | +11.46 |
| O4 | 248.31 | 263.03 | +14.72 |
| O5 | 224.62 | 244.84 | +20.22 |
| O6 | 119.86 | 126.44 | +6.58 |
| O7 | 127.64 | 139.59 | +11.95 |
| O8 | 61.66 | 65.15 | +3.49 |
| O9 | 138.71 | 124.81 | −13.89 |
| O10 | 6.17 | 6.17 | 0.00 |

O9’s sensitivity is lower because its post-workout owner-cash margin rises after P5 in the base path. For the other outcomes, holding P5 ratios generally removes the modeled margin or reinvestment fade.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The TTM baseline treated Broadcom’s combined “intangible and ROU asset amortization” cash-flow line as D&A. Separate operating-statement figures give TTM acquisition-intangible amortization of $7.994b and corrected D&A of $8.626b; owner cash is $29.414b, not $29.552b. Correct the baseline and five-year D&A ratios. | Confirmed | Yes | O1–O10 **+$0.00 exact**; weighted **+$0.00** because forecast D&A used separate filed amortization and depreciation schedules |
| R2 | Assumption | O1–O9 back-solve EBIT from selected owner-cash margins; gross margin, SBC and special loss therefore do not independently drive value. Correct description: direct owner-cash-margin scenario DCF with accounting feasibility checks, not a bottom-up income-statement forecast. Direct use of dormant EBIT arrays contradicts the fixed Weigh-stage margins and is rejected. | Confirmed | Yes | O1–O10 **+$0.00 exact**; weighted **+$0.00** because the correction changes characterization, not the selected owner-cash paths |
| R3 | Assumption | The $53b O9 loss assumes the $29b and $43b maximum backstops are additive and assumes $19b recovery; primary sources do not establish either. Retain as a labeled judgment pending a company reconciliation. | Unresolved | No | O9 **−$2.98 to +$5.74 bound**; weighted **−$0.21 to +$0.40**; other outcomes $0.00 |
| R4 | Assumption | The software partition test requires strategic support and absence of a divestiture/final remedy, but the schedules only show ownership. Add explicit support and no-remedy flags in later schedules. | Confirmed | No | Cannot compute from omitted variables; under the representative paths stated in the model, O1–O10 and weighted value are **$0.00** different |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Integrated Platform | $421.97 | **$421.97** |
| O2 Silicon Platform | $295.26 | **$295.26** |
| O3 Delayed Integration | $367.49 | **$367.49** |
| O4 Delayed Silicon | $248.31 | **$248.31** |
| O5 Transient Platform | $224.62 | **$224.62** |
| O6 Concentration Fade | $119.86 | **$119.86** |
| O7 Software Ballast | $127.64 | **$127.64** |
| O8 Dual Erosion | $61.66 | **$61.66** |
| O9 Financing Loss | $138.71 | **$138.71** |
| O10 Corporate Restructuring | $6.17 | **$6.17** |
| **Probability-weighted** | **$255.41** | **$255.41** |

Unrounded modeled and recomputed values agreed to at least nine decimal places. All operating-capital and debt roll-forwards passed.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 30% | $421.97 |
| O2 | Silicon Platform | 16% | $295.26 |
| O3 | Delayed Integration | 4% | $367.49 |
| O4 | Delayed Silicon | 2% | $248.31 |
| O5 | Transient Platform | 9% | $224.62 |
| O6 | Concentration Fade | 5% | $119.86 |
| O7 | Software Ballast | 15% | $127.64 |
| O8 | Dual Erosion | 11% | $61.66 |
| O9 | Financing Loss | 7% | $138.71 |
| O10 | Corporate Restructuring | 1% | $6.17 |
| **Weighted** | **Scenario value** | **100%** | **$255.41** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1–O10 | Unchanged | Per-outcome values unchanged; weighted **$255.41 → $255.41** |
| R2 | O1–O10 | Unchanged | Per-outcome values unchanged; weighted **$255.41 → $255.41** |