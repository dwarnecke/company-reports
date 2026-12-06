# ServiceNow (NOW) — refute stage

**Valuation date:** 2026-10-29  
**Units:** USD millions except per-share values. **[S]** sourced fact, **[D]** derived amount, **[J]** judgment.  
**Source retrieval:** 2026-10-29, 20:36–20:43 CDT.

## Findings first

The reported TTM lines and DCF arithmetic reproduce, but two valuation corrections are required.

1. **The $2,386 / 15.46% TTM owner-cash baseline was not normalized operating owner cash.** TTM net income includes $332 of interest income and $355 of other income, principally strategic-investment gains, even though those assets are valued separately and their income is excluded from the forecasts. Rebuilding earnings from operating income less interest at the model’s 21% normalized tax rate produces net income of $1,054.65 and owner cash of **$1,995.65 / 12.93%**. Acquisition-inclusive owner cash becomes **$(8,040.35)**. This changes the historical baseline but not outcome values because the forecasts already exclude this income. [ServiceNow Q3 2026 results, Statements of Operations and Cash Flows](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx); [FY2025 Form 10-K, pp. 60, 71 and 73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm). [S/D]

2. **Terminal return on new capital was calculated using net income rather than NOPAT.** On the required NOPAT basis, terminal RONIC is 34.97% in O1, 26.24% in O2, 10.86% in O3 and 10.22% in O4. O3 and O4 have no structural terminal moat, so their returns must not exceed the 9.18% hurdle. Adding $27.95 and $15.88 of P11 reinvestment lowers O3 from **$19.69 to $19.55**, O4 from **$13.42 to $13.34**, and weighted value from **$71.44 to $71.42**. [D]

3. **The partition misclassified late competitive displacement and could lock O1 in after only transient P5 success.** O3’s original low-growth observations were restricted to P3–P6, sending later displacement into O2. O1 lacked a P10 persistence requirement for its ecosystem barrier. The corrected partition below fixes both defects. Existing schedules retain their assigned outcomes, so probabilities do not change. [D/J]

4. **The switching-cost moat exists, but its structural durability is conditional.** Complex configuration, integrations and implementation effort support a current barrier, as does the 98% ACV renewal measure. Against that, contracts typically last three years, renewal generally excludes downsells, and ServiceNow describes low entry barriers and significant AI/platform competition. The barrier remains classified as switching costs, with rival migration tools, open agents and contract renewal as erosion channels. Because no sourced expiry is established, O1/O2 terminal excess returns remain, subject to sensitivity. [FY2025 Form 10-K, “Competition,” “Renewal rate” and implementation Risk Factors](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm). [S/J]

5. **O4 does not distinguish noncash impairment from cash remediation.** Its mechanism includes impairment or abandonment, but its bridge contains neither an impairment addback nor an explicit cash-remediation or other-reinvestment line. The direction is upward if operating losses include noncash impairment, but the amount cannot be established. This remains unresolved. [FY2025 Form 10-K, acquisition and implementation Risk Factors](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [Q3 2026 Form 10-Q, Note 5 and MD&A](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). [S/J]

6. **The “operating balance sheet” is only an invested-capital roll-forward.** Its arithmetic identities balance, but it omits other liabilities and equity, includes the $779 right-of-use asset without $891 of associated lease liabilities, and does not roll those accounts. Its balance-sheet RONIC is therefore not an independent check. The corrected NOPAT/reinvestment test replaces it without changing DCF values. [ServiceNow Q3 2026 results, Condensed Balance Sheets](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx). [S/D]

7. **The $2,050 strategic-investment carrying value is fragile but remains the only sourced amount.** These investments are predominantly private and nonmarketable, and ServiceNow says they face partial or total loss. A complete write-off would reduce each operating outcome by $1.95 per share and weighted value by $1.93, but no unsupported haircut is applied. [FY2025 Form 10-K, p. 65 and Note 3, pp. 81–82](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm). [S/D]

8. **The P1 comparison slightly misstated the latest-quarter operating run rate.** Q3 GAAP operating margin was 9.38%; adding only disclosed business-combination costs and severance produces 12.35%, not 12.5%. Official Q4 GAAP guidance is independently 12%, so O1/O2 P1 margins need no value correction. [ServiceNow Q3 2026 results, GAAP reconciliation and guidance reconciliation](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx). [S/D]

No evidence supports changing the five probability judgments.

## Corrections

### Reconstructed TTM bridge

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 13,278 | 11,863 | 9,710 | **15,431** |
| Subscription revenue | 12,883 | 11,536 | 9,417 | **15,002** |
| Reported net income | 1,748 | 1,044 | 1,347 | **1,445** |
| D&A | 738 | 1,055 | 526 | **1,267** |
| Capex | 868 | 346 | 630 | **584** |
| Working-capital investment | (787) | 665 | 335 | **(457)** |
| Deferred-commission investment | 137 | 70 | 8 | **199** |
| SBC | 1,955 | 1,829 | 1,461 | **2,323** |

```text
TTM operating income       = 1,824 + 1,050 - 1,381 = 1,493
TTM interest expense       =    23 +   153 -    18 =   158
Normalized pretax income   = 1,493 - 158            = 1,335
Normalized net income      = 1,335 × (1 - 0.21)     = 1,054.65
Normalized owner cash      = 1,054.65 + 1,267 - 584 - (-457) - 199
                           = 1,995.65, or 12.93%
Acquisition-inclusive cash = 1,995.65 - 10,036      = (8,040.35)
```

The prior $2,386 bridge is arithmetically correct only when described as beginning with reported, unnormalized net income.

### Terminal correction

| Outcome | Prior NI-based RONIC | NOPAT RONIC | Added P11 reinvestment | Per-share effect |
|---|---:|---:|---:|---:|
| O1 | 34.0% | **34.97%** | —; structural moat retained | $0.00 |
| O2 | 25.1% | **26.24%** | —; structural moat retained | $0.00 |
| O3 | 8.7% | **10.86%** | **$27.95** | **$(0.14)** |
| O4 | 7.9% | **10.22%** | **$15.88** | **$(0.08)** |

The added reinvestment changes P11 and terminal cash, not the already forecast P10 receipt.

### Corrected partition rule

Apply these tests to the complete P1–P10 history at P10. The first satisfied test assigns the future exactly once.

1. **O5 Capital reset:** bankruptcy, missed debt payment beyond grace, distressed exchange, court restructuring, equity-wiping recapitalization or liquidation.
2. **O4 Integration fracture:** a named acquisition, implementation, security or compliance failure causes the defined impairment, abandonment, authorization/customer loss or sub-90% renewal, with owner-cash margin below 8% for two consecutive periods.
3. **O3 Open-agent squeeze:** primary evidence shows external-vendor displacement, acquisition-adjusted subscription or consumption growth is below 7% at two consecutive endpoints anywhere from P3 through P10, and growth remains below 5% at P10.
4. **O1 AI execution standard:** all original P5 gates pass and, at P10, third-party agents still generate at least 20% of metered actions, renewal remains at least 97%, and owner-cash margin remains at least 18%.
5. **O2 Workflow compounder:** every remaining future.

O1 passes its P5 and P10 tests; O3 passes at P3/P4 and P10; O4 and O5 trigger earlier; O2 remains the residual. Exclusivity and coverage therefore hold.

## Independent checks

- **Rate:** 4.98% Treasury on 2026-10-29 plus 4.20% ERP on 2026-10-01 equals 9.18%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, implied ERP panel](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). [S/D]
- **Probability:** `0.30 + 0.49 + 0.12 + 0.08 + 0.01 = 1.00`; residual zero.
- **Timing:** October 30–December 31 is 63/92 of Q4. The Q4 annualized reference is $17,472 and the remaining Q4 contribution is $2,991.13.
- **P1 run rates:** annualized revenue $16,424, capex $364, D&A $1,560, GAAP tax 25.14%, GAAP operating margin 9.38%, and operating margin excluding disclosed combination/severance costs 12.35%.
- **DCF arithmetic:** independent reconstruction reproduces every original outcome to less than $0.000001 per share before the terminal correction. O5’s unfloored value reproduces at $(2.458442).
- **Pre-fade sensitivity:** independently reproduced at O1 $110.18, O2 $67.23, O3 $17.38 and O4 $11.34.
- **Roll-forward:** `ending IC − beginning IC − net reinvestment` and `NI − owner cash − net reinvestment` have zero residual, subject to the omitted balance-sheet accounts above.

The calculations are preserved in [refute.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NOW-20261029T235003Z-86af/refute.ps1).

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect by outcome and weighted | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | Baseline; O1–O4 comparison | Q3 statements; FY2025 10-K | Separately valued asset income remained in “normalized” NI. | Use $1,995.65 / 12.93%; acquisition-inclusive $(8,040.35). | **Rejected** original normalization | O1–O5 $0; weighted $0 because forecasts already excluded it. | **Yes** |
| F2 | Material | Calculation error | O1–O4 | Reproduced NOPAT calculation | RONIC used NI; O3/O4 exceeded `r` without structural moats. | Use NOPAT and add terminal reinvestment. | **Rejected** NI-based test | O1 $0; O2 $0; O3 **$(0.14)**; O4 **$(0.08)**; O5 $0; weighted **$(0.02)**. | **Yes** |
| F3 | Material | Assumption | O1–O3 partition | Original rule and mechanisms | Late O3 displacement fell to O2; O1 lacked persistence. | Apply corrected partition above. | **Rejected** original timing lock | $0 each and weighted; existing schedules retain their IDs. | **Yes** |
| F4 | Material | Assumption | O1, O2 | Competition, renewal and implementation disclosures | Current switching costs are evidenced; beyond-P10 durability remains conditional. | Retain with erosion channel and sensitivity. | **Weakened** | If rejected: O1 **$(17.77)**; O2 **$(7.81)**; weighted **$(9.16)** estimate. | No |
| F5 | Material | Assumption | O4 | Acquisition and implementation risks | Noncash impairment and cash remediation are not separated. | Add distinct bridge lines. | **Unresolved** | Direction may be positive; amount cannot be computed. | No |
| F6 | Material | Assumption | O1–O4 | Q3 balance sheet and roll-forward | The schedule is not a complete balancing operating balance sheet. | Discard its RONIC or rebuild the balance sheet. | **Rejected** as an independent check | Direct effect $0; F2 captures the supported terminal correction. | **Yes, interpretation only** |
| F7 | Minor | Assumption | O1–O4 | 10-K Note 3 | Private strategic investments can suffer total loss. | Retain carrying value; show full-loss bound. | Supported with risk | O1–O4 **$(1.95)** each; weighted **$(1.93)** bound. | No |
| F8 | Minor | Calculation error | P1 comparison | Q3 results and reconciliation | Latest-quarter margin was mislabeled. | State 9.38% GAAP and 12.35% adjusted. | Not material | $0 each and weighted. | **Yes** |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 AI execution standard | $110.856510 | **$110.856510** |
| O2 Workflow compounder | $70.914895 | **$70.914895** |
| O3 Open-agent squeeze | $19.686446 | **$19.686446** |
| O4 Integration fracture | $13.420896 | **$13.420896** |
| O5 Capital reset | $0.000000; unfloored $(2.458442) | **$0.000000; unfloored $(2.458442)** |
| Probability-weighted | $71.441297 | **$71.441297 before correction** |

## Sensitivity

The joint sensitivity includes only unapplied effects: no structural O1/O2 switching-cost moat, so terminal RONIC is capped at `r`, plus zero recovery on the private strategic-investment portfolio. O3/O4’s applied NOPAT correction is not counted twice. The operating and excess-asset effects do not overlap.

| Outcome | Corrected value | Joint sensitivity | Effect |
|---|---:|---:|---:|
| O1 | $110.86 | $91.14 | $(19.72) |
| O2 | $70.91 | $61.15 | $(9.77) |
| O3 | $19.55 | $17.60 | $(1.95) |
| O4 | $13.34 | $11.39 | $(1.95) |
| O5 | $0.00 | $0.00 | $0.00 |
| **Weighted** | **$71.42** | **$60.33** | **$(11.09)** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI execution standard | 0.30 | **$110.86** |
| O2 | Workflow compounder | 0.49 | **$70.91** |
| O3 | Open-agent squeeze | 0.12 | **$19.55** |
| O4 | Integration fracture | 0.08 | **$13.34** |
| O5 | Capital reset | 0.01 | **$0.00** |
|  | Probability-weighted scenario value | **1.00** | **$71.42** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Normalize owner cash after excluding separately valued asset income | O1–O5 | Unchanged | Values unchanged; baseline margin **15.46% → 12.93%** |
| Calculate terminal RONIC on NOPAT and require reinvestment at `r` | O3 | 0.12 → 0.12 | **$19.69 → $19.55** |
| Calculate terminal RONIC on NOPAT and require reinvestment at `r` | O4 | 0.08 → 0.08 | **$13.42 → $13.34** |
| Repair late-displacement and O1-persistence tests | O1–O3 | Unchanged | Values unchanged |
| Correct P1 latest-quarter margin labels | O1–O5 | Unchanged | Values unchanged |
| **Probability-weighted total** |  | **1.00 → 1.00** | **$71.44 → $71.42** |