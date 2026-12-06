# JFrog Ltd. (NASDAQ: FROG) — refute stage

**Valuation date:** November 24, 2026.  
**Units:** USD millions except rates and per-share values.  
**Status:** One calculation error is confirmed and applied. Outcomes and probabilities survive review. Corrected probability-weighted fair value is **$25.55 per share**, up **$0.01** from $25.54.

## Findings

### Independent numerical rebuild

The model was rebuilt in a separate PowerShell calculation without importing its schedules.

The TTM bridge `FY2025 + 9M 2026 − 9M 2025` reproduces every material baseline figure:

| TTM item | Research/model | Recomputed |
|---|---:|---:|
| Revenue | $642.225 | $642.225 |
| Operating income | $(49.351) | $(49.351) |
| Net income | $(21.089) | $(21.089) |
| D&A | $20.714 | $20.714 |
| Capex | $8.040 | $8.040 |
| SBC | $161.940 | $161.940 |
| Cash from operations | $215.421 | $215.421 |
| CFO less capex | $207.381 | $207.381 |

Inputs were re-read from JFrog’s [2025 Form 10-K, consolidated statements of operations and cash flows, pp. 71 and 74](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm) and [Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 4 and 8](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), retrieved 2026-11-24.

The remaining core checks also pass:

- The November 24, 2026 nominal 10-year Treasury par yield is **4.91%**, and Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP is **4.41%**; decimal addition reproduces `r = 9.32%`. [U.S. Treasury, 11/24/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); retrieved 2026-11-24.
- Probabilities recompute to **1.00** without rescaling.
- Management’s FY2026 revenue midpoint is $681 million. Nine-month revenue of $496.919 million implies fourth-quarter revenue of $184.081 million, independently corroborating the model’s $184 million Q4 midpoint. [JFrog Q3 results, outlook](https://investors.jfrog.com/news/news-details/2026/JFrog-Announces-Third-Quarter-2026-Results/default.aspx), retrieved 2026-11-24.
- November 25 through December 31 is 37 of 92 Q4 days, and January 1 through November 24, 2027 is 328 of 365 days. The period-1 formula reproduces $820.599890 million, $783.881863 million, $716.565479 million and $624.770411 million for IDs 1–4.
- Repeated decimal discounting reproduces period-1 and period-10 discount factors of 0.914746 and 0.410208.
- Every modeled operating balance sheet balances to zero. Because operating equity is the residual, that check alone did not establish that every operating balance-sheet movement was included in owner cash flow; this distinction led to R1.

### Confirmed error: operating-lease cash-flow adjustment

The model classified leases as operating and rolled both the ROU asset and operating lease liability, but owner cash flow omitted the change in their net operating asset.

JFrog’s own cash-flow statement establishes the needed treatment. During the first nine months of 2026 it added back **$7.409 million of non-cash operating lease expense** and recorded a **$5.063 million reduction in operating lease liabilities**, a net positive cash-flow reconciliation of $2.346 million. The filing also reports $6.715 million cash paid for operating leases and $107.288 million of ROU assets received for new lease liabilities. [JFrog Q3 2026 10-Q, cash-flow statement p. 8 and Note 9 pp. 16–17](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), retrieved 2026-11-24.

The balance-sheet cross-check gives substantially the same result:

- December 2025 net lease operating asset: `$12.063m ROU − $12.456m liability = $(0.393)m`.
- September 2026 net lease operating asset: `$109.291m ROU − $112.014m liability = $(2.723)m`.
- Change: $(2.330) million, implying a positive $2.330 million cash-flow adjustment. The $0.016 million difference from the cash-flow reconciliation is immaterial filing-rounding or other lease-accounting detail.

The correction applied to each explicit period is:

> `lease net investment = Δ(ROU asset − operating lease liability)`  
> `corrected owner cash flow = modeled owner cash flow − lease net investment`

The terminal value is unchanged because the prescribed terminal reinvestment formula, `(g / R) × NOPAT`, already represents total net investment rather than a sum of individual balance-sheet lines.

| ID | Modeled PV of explicit owner CF | Corrected PV | Change |
|---|---:|---:|---:|
| 1 | $1,523.592 | $1,526.018 | $2.426 |
| 2 | $797.795 | $799.008 | $1.213 |
| 3 | $(43.903) | $(44.195) | $(0.292) |
| 4 | $(275.000) | $(275.655) | $(0.655) |

The signed effect on probability-weighted value is **+$0.009464 per share**, which rounds to **+$0.01**.

### Terminal arithmetic

Terminal calculations independently reproduce the model:

| ID | Period-11 NOPAT | `R` | NOPAT reinvested | Period-11 net investment | Period-11 owner CF | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | $552.516686 | 18.00% | 16.67% | $92.086114 | $460.430572 | $7,285.293855 | $2,988.483371 |
| 2 | $293.576571 | 14.00% | 21.43% | $62.909265 | $230.667306 | $3,649.799138 | $1,497.175577 |
| 3 | $77.853657 | 9.32% | 32.19% | $25.060190 | $52.793467 | $835.339672 | $342.662735 |
| 4 | $56.930902 | 9.32% | 32.19% | $18.325398 | $38.605504 | $610.846584 | $250.573950 |

Each net-investment figure equals `(3% / R) × period-11 NOPAT`. No outcome incorrectly uses historical or balance-sheet ROIC.

### Outcome challenge

The five-outcome set remains compliant:

- Platform Control Plane and Durable Specialist are not numerical tails. Their different causes are formation versus non-formation of an adjacent-product control-plane moat.
- Suite Displacement and Trust Fracture both reduce retention, but through distinct causes: competitor substitution versus loss of security/reliability trust.
- Capital Reset is the separately required restructuring or liquidation outcome.
- Acquisition of JFrog is not an independent operating cause and could occur under several paths. Its prior rejection remains appropriate.
- Macroeconomic or geopolitical shocks are conditions within outcomes, not company-specific outcomes.

No operating disclosure after the valuation date can exist because the review date is the valuation date. As of November 24, the SEC company page showed the November 6 10-Q and November 5 earnings 8-K as the latest financial filings; subsequent filings were ownership disclosures. JFrog’s investor-relations news page likewise showed November 5 earnings as its latest financial release. [SEC EDGAR company page](https://www.sec.gov/edgar/browse/?CIK=0001800667); [JFrog news archive](https://investors.jfrog.com/news/); retrieved 2026-11-24. Nothing supports changing an outcome or probability.

### Moat challenge

The current core customer-captivity barrier survives review, but the broader control-plane moat remains conditional as originally modeled.

JFrog’s migration documentation says an Artifactory instance consists of an application server, a database containing users, permissions, repository configurations and artifact metadata, and a binary filestore. A complete migration must preserve both the database and filestore, with testing and data-delta management. This is company-authored evidence and describes Artifactory-to-Artifactory migration rather than competitive replacement, but it supports the claimed operational complexity. [JFrog, “Comprehensive Guide to Migrating JFrog Artifactory,” core components and migration considerations](https://jfrog.com/help/r/comprehensive-guide-to-migrating-jfrog-artifactory), retrieved 2026-11-24.

Management’s reported 97% gross retention and 124% NDR are consistent with captivity but do not prove durability beyond ten years. Conversely, JFrog’s 10-K identifies GitHub, GitLab, cloud providers, bundling, free products and open-source replication as threats. [JFrog Q3 2026 call transcript, prepared remarks pp. 7–9](https://s21.q4cdn.com/528621000/files/content_files/JFrog-Third-Quarter-2026-Financial-Results-Conference-Call_Transcript_Corrected.pdf); [JFrog 2025 10-K, competition and related risks pp. 15–27](https://www.sec.gov/Archives/edgar/data/1800667/000119312526051382/frog-20251231.htm); retrieved 2026-11-24.

That uncertainty is already separated correctly:

- IDs 1 and 2 assume the whole-company repository barrier survives beyond period 10.
- ID 1 additionally requires the broader artifact-policy and governance barrier to form.
- IDs 3 and 4 remove the terminal moat and set `R = r`.

Because the barrier applies to Artifactory, the platform’s core and reported single segment, it is large enough to gate `R`. No `R > r` rests on the smaller unproven Qwak or security products alone.

### Economics challenge

The terminal economics are demanding but do not contradict the cited benchmarks:

- ID 1’s 28% and ID 2’s 22% period-10 operating margins are below the 32.98% unadjusted operating margin for Damodaran’s U.S. system/application software group.
- IDs 3 and 4 use only 12% and 10%.
- ID 1’s 18% and ID 2’s 14% returns on new capital are below the group’s 22.95% normalized ten-year ROIC.
- IDs 3 and 4 receive no excess return.

[Damodaran, “Margins by Sector (US),” January 2026, Software (System & Application) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html); [“Return on Capital by Sector (US),” same row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html); retrieved 2026-11-24.

The explicit growth paths expense R&D and SBC, while capex, working capital and contract-cost investment are separately deducted. There is no reproduced growth-without-reinvestment error.

Opening operating ratios also agree with the latest balance sheet: contract costs are 12.6% of TTM revenue, AR 21.3%, prepaids and other assets 6.5%, AP 2.4%, accrued liabilities 13.8%, deferred revenue 65.8%, and other operating liabilities 1.5%. The forecast ratios begin close to those values before outcome-specific fades.

The remaining challenged assumptions cannot be proved wrong:

- The 10%-of-revenue operating-cash reserve is unsupported by a disclosed company minimum, but no primary source supplies a better amount.
- Q4 guidance assumes approximately 131 million diluted weighted-average shares, but that is a forecast quarterly average rather than a point-in-time count. It does not disprove the instructed use of the latest reported 129.461337 million diluted count.
- The SBC fade is judgmental, but period-10 SBC ratios of 8–10% are near or above the cited 7.83% sector benchmark; evidence does not establish they are too low.
- The tax allocation is simplified, but the 12% PTE rate, foreign tax burden and $239.7 million Israeli NOL are correctly sourced. No jurisdictional forecast exists that proves the modeled cash taxes wrong.
- Capital Reset’s zero recovery remains unverified rather than contradicted. Current liquidity argues for its low probability, while the outcome definition assumes that liquidity has already been consumed.

## Corrections

R1 is applied to IDs 1–4. Revenue, margins, taxes, terminal values, excess assets, shares, probabilities and Capital Reset are unchanged. Only explicit-period owner cash flows change through the net operating-lease adjustment.

The corrected probability-weighted value is:

> `0.40 × $41.134208 + 0.30 × $23.999226 + 0.15 × $8.568237 + 0.10 × $6.069048 + 0.05 × $0 = $25.545592`

Rounded corrected fair value: **$25.55 per share**.

| Findings: ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model rolled operating ROU assets and lease liabilities but omitted `Δ(ROU asset − lease liability)` from owner cash flow; JFrog’s Q3 10-Q cash-flow statement p. 8 and Note 9 pp. 16–17 separately reconcile non-cash lease expense and liability payments. | **Confirmed — applied** | **+$0.01/share** |
| R2 | Assumption | The outcome set could overlap, but platform formation, specialist persistence, competitive substitution, trust loss and restructuring have distinct causes and satisfy the weigh-stage rules; JFrog 2025 10-K pp. 15–27 and Q3 10-Q pp. 46–48. | Rejected | $0.00 |
| R3 | Assumption | `R > r` could rest on an unproven moat, but current repository switching complexity and retention support a company-wide core barrier, while IDs 3–4 separately model its failure; JFrog migration guide and Q3 call pp. 7–9. | Rejected | $0.00 |
| R4 | Assumption | Period-10 margins and returns could be too high, but all modeled margins and excess returns are below the cited U.S. system/application software benchmarks; Damodaran January 2026 margin and ROIC datasets. | Rejected | $0.00 |
| R5 | Assumption | The 10%-of-revenue operating-cash reserve lacks a disclosed company minimum, but the Q3 10-Q provides no evidence that another amount is correct. | Rejected | $0.00 |
| R6 | Assumption | The 129.461337 million share count could be stale relative to management’s approximately 131 million Q4 guidance, but the latter is a forecast weighted average and not a valuation-date diluted count; Q3 10-Q Note 11 and Q3 results outlook. | Rejected | $0.00 |
| R7 | Assumption | The SBC fade could be too optimistic, but terminal SBC/revenue of 8–10% is not below the cited 7.83% software benchmark and no primary forecast proves the path wrong. | Rejected | $0.00 |

| Workings: Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| 1 — Platform Control Plane | $41.115468 | **$41.134208** |
| 2 — Durable Specialist | $23.989854 | **$23.999226** |
| 3 — Suite Displacement | $8.570492 | **$8.568237** |
| 4 — Trust Fracture | $6.074106 | **$6.069048** |
| 5 — Capital Reset | $0.000000 | **$0.000000** |
| **Probability-weighted** | **$25.536128** | **$25.545592** |

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| 1 | $48.83 | $35.58 | $41.13 | $31.86 |
| 2 | $27.87 | $21.20 | $24.00 | $17.77 |
| 3 | $9.20 | $8.08 | $8.57 | $5.92 |
| 4 | $6.48 | $5.76 | $6.07 | $3.26 |

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Platform Control Plane | 0.40 | $41.13 |
| 2 | Durable Specialist | 0.30 | $24.00 |
| 3 | Suite Displacement | 0.15 | $8.57 |
| 4 | Trust Fracture | 0.10 | $6.07 |
| 5 | Capital Reset | 0.05 | $0.00 |
|  | **Probability-weighted fair value** | **1.00** | **$25.55** |

| Change log: Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|
| R1 | 1 | 0.40 → 0.40 | $41.12 → $41.13 |
| R1 | 2 | 0.30 → 0.30 | $23.99 → $24.00 |
| R1 | 3 | 0.15 → 0.15 | $8.57 → $8.57 |
| R1 | 4 | 0.10 → 0.10 | $6.07 → $6.07 |
| R1 | Total | 1.00 → 1.00 | $25.54 → $25.55 |