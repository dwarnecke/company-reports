# Fiserv, Inc. (Nasdaq: FISV) — Refute

**Valuation date:** November 24, 2026.  
**Units:** USD millions except per-share amounts, percentages and share counts.  
**Conclusion:** Two calculation errors are confirmed. Correcting the treatment of non-operating investments and accrued interest increases the probability-weighted value from **$80.33 to $82.39 per share**. The four outcomes, their probabilities, operating forecasts, terminal margins and terminal returns remain unchanged.

All cited sources were read directly and retrieved November 24, 2026. “Sourced” means reported by the cited source, “derived” means calculated from sourced inputs, and “judgment” identifies a forecast or classification not established by the source.

## Re-derived baseline and constants

The trailing baseline was independently rebuilt as FY2025 plus the first nine months of 2026 less the first nine months of 2025. It reproduces Research:

| Baseline item | Re-derived trailing value | Status |
|---|---:|---|
| Revenue | $20,799 | Derived |
| Operating income | $(2,270) | Derived |
| Net income, consolidated | $(3,923) | Derived |
| Net income attributable to Fiserv | $(3,932) | Derived |
| D&A, including financing-cost amortization | $3,369 | Derived |
| Cash from operations | $5,038 | Derived |
| Capex, including capitalized software and intangibles | $1,880 | Derived |
| Working-capital and other investment | $270 | Derived |
| SBC | $400 | Derived |
| Cash acquisitions | $451 | Derived |
| Merchant and settlement advance investment | $(205), a release | Derived |

The inputs come from Fiserv’s FY2025 financial statements and the comparable nine-month cash-flow and income statements. The TTM operating loss includes the $6.452 billion goodwill impairment and therefore is not an appropriate unadjusted forecast base. The model instead built period 1 from segment revenue and operating margins, kept SBC in expense, and never added SBC back to owner cash flow; that treatment holds. [Fiserv, 2025 Form 10-K, financial statements pp. 47–50 and MD&A](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Fiserv, Q3 2026 Form 10-Q, financial statements pp. 1–5, segment Note 18 and cash-flow MD&A pp. 46–47](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The discount rate also holds:

- Treasury’s November 24, 2026 nominal ten-year par yield is **4.91%**, sourced from the `11/24/2026` row and `10 Yr` column. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, table header and November 24 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran’s November 1, 2026 trailing-twelve-month implied U.S. ERP with adjusted payout is **4.41%**. [Damodaran, Equity Risk Premiums, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Therefore `r = 0.0491 + 0.0441 = 0.0932`, with no intermediate rounding.
- The probabilities recompute to `0.35 + 0.40 + 0.20 + 0.05 = 1.00`.
- The retained diluted count of **533.6 million** is Fiserv’s Q3 adjusted diluted count; the 531.8 million GAAP count excluded potentially dilutive shares because the quarter had a GAAP loss. Constant shares are required by the stage policy. [Fiserv, Q3 results, diluted-share table, lines titled “Diluted shares used in computing…”](https://investors.fiserv.com/news-releases/news-release-details/fiserv-reports-third-quarter-2026-results).

Period 1 also survives review. Estimated FY2026 adjusted segment revenue of **$19,509** is 1.49% below FY2025’s $19,804, at the lower boundary of management’s revised **(1.5)% to (0.5)% adjusted-revenue outlook**. Q3 adjusted revenue was $4.852 billion, organic revenue was flat, and management expected Q4 acceleration. O1 and O2 use that starting point; O3’s deliberate shortfall is part of its erosion cause. [Fiserv, Q3 results, “Outlook for 2026,” operating highlights and full-year non-GAAP reconciliation](https://investors.fiserv.com/news-releases/news-release-details/fiserv-reports-third-quarter-2026-results).

Because the valuation and retrieval dates are both November 24, there is no elapsed post-valuation reporting period. The latest non-insider SEC filing shown was the November 4 Q3 10-Q, while Fiserv’s latest investor-site release was dated November 10. No later filing or release changed an outcome. [SEC, Fiserv EDGAR filing history, “Latest Filings”](https://www.sec.gov/edgar/browse/?CIK=798354&owner=include); [Fiserv, News Releases, dated list](https://investors.fiserv.com/news-events/news-releases).

## Confirmed correction R1: investments

The model set excess assets to zero while excluding the earnings of the underlying investments from forecast net income. That is inconsistent with the required treatment of non-operating investments.

At September 30, 2026, Fiserv reported:

- Investments in unconsolidated affiliates: **$1,122**.
- Other equity investments without readily determinable fair values: **$109**, primarily within other long-term assets.
- Total non-operating investments: **$1,231**.

Fiserv reports equity-method income below income tax and outside operating income. Gains or losses on the other equity securities are reported in other income or expense. The model forecast neither income stream, so the assets must be added separately rather than left embedded in operating capital. Merchant-alliance processing fees remain in revenue because they are contractual fees for services, distinct from the equity return. [Fiserv, Q3 2026 Form 10-Q, Consolidated Balance Sheet p. 3; Note 6 “Investments in Unconsolidated Affiliates,” including “Merchant Alliances” and “Other Equity Investments”; MD&A “Income (Loss) from Investments in Unconsolidated Affiliates”](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

After R1:

- Excess assets become **$1,231**.
- Operating invested capital becomes `26,422 debt + 21,084 equity − 1,231 investments = $46,275`.
- `L` becomes `26,422 / 46,275 = 57.097785%`, versus 55.618238%.
- The correction increases weighted value by **$2.2476**, reported as **+$2.25 per share**.

The use of carrying value is a limitation: no current fair value is disclosed for the $109 million securities, and equity-method carrying values need not equal sale proceeds. Carrying value is nevertheless the directly reported amount and avoids inventing a transaction value.

## Confirmed correction R2: accrued interest and working capital

The model calculated opening operating working capital by subtracting all $4,435 of accounts payable and other current liabilities. That balance includes **$184 of accrued interest**, a financing rather than operating liability. [Fiserv, Q3 2026 Form 10-Q, Note 9 “Accounts Payable and Other Current Liabilities,” accrued-interest row](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The corrected classifications are:

- Operating working capital:  
  `3,826 receivables + 3,030 prepaids − (4,435 − 184) operating current liabilities − 751 contract liabilities = $1,854`.
- Financing debt and debt-like accrued interest:  
  `$26,422 + $184 = $26,606`.
- Corrected invested capital after R1 and R2:  
  `26,606 + 21,084 − 1,231 = $46,459`.
- Corrected `L`:  
  `26,606 / 46,459 = 57.267698%`.

The model explicitly said its forecast working-capital ratios were anchored to opening working capital. The original anchor was `1,670 / 19,390 = 8.612687%`; the corrected anchor is `1,854 / 19,390 = 9.561630%`. I therefore raised every forecast working-capital ratio by the same **0.948943 percentage point**:

- O1: 9.748943% in period 1, 9.848943% in period 2 and 9.948943% thereafter.
- O2: 9.548943% throughout.
- O3: 9.448943% throughout.

This preserves each outcome’s original difference from its historical anchor. Merely changing opening working capital without changing its explicitly anchored forecast ratios would have manufactured a $184 period-1 cash release. After propagating the correction, R2 reduces weighted value by **$0.1861**, reported as **−$0.19 per share**.

The same classifications restate FY2025 historical ROIC:

- FY2025 NOPAT: `5,818 × (1−19%) = $4,712.58`.
- Corrected 2024 invested capital: **$50,321**.
- Corrected 2025 invested capital: **$53,289**.
- Average capital: **$51,805**.
- Corrected FY2025 ROIC: **9.096767%**, rather than 8.909648%.

This ROIC correction does not itself change value; it is only the historical comparison for terminal `R`. The inputs are from Fiserv’s 2025–2024 balance sheets, investment note and accrued-interest table. [Fiserv, 2025 Form 10-K, Consolidated Balance Sheets; Note 6 investment balances; accounts-payable table; debt table](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).

## Independent owner-cash-flow and valuation recomputation

Before making either correction, the independent PowerShell calculation reproduced the model’s unrounded values:

- O1: **$116.0073**.
- O2: **$80.3746**.
- O3: **$37.8656**.
- O4: **$0**, with an unfloored value of **$(48.3186)**.
- Weighted: **$80.3255**.

This establishes that the differences below arise from R1 and R2, rather than a different interpretation of the operating drivers.

The corrected owner-cash-flow checkpoints are:

| ID | Period-1 revenue | Period-1 owner CF | Period-10 revenue | Period-10 EBIT margin | Period-10 owner CF |
|---|---:|---:|---:|---:|---:|
| O1 | $20,216.3 | $3,033.8 | $27,446.9 | 30.65% | $6,026.0 |
| O2 | $19,729.7 | $2,879.0 | $23,357.9 | 25.77% | $4,193.7 |
| O3 | $18,892.4 | $2,513.3 | $18,686.5 | 15.89% | $1,795.9 |

For every period, owner cash flow was recomputed as:

`net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC remains in operating expense. Net borrowing is `L × net investment`; debt interest is charged on opening financing debt. Each operating balance sheet balances to zero after rounding-free calculation.

Terminal calculations are:

| ID | `g` | `R` | Period-11 NOPAT | Reinvestment/NOPAT | Period-11 net investment | Net borrowing | Period-11 owner CF | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.50% | 15.07% | $6,983.4 | 16.5893% | $1,158.5 | $663.4 | $5,562.6 | $81,562.5 |
| O2 | 2.00% | 10.08% | $4,972.6 | 19.8413% | $986.6 | $565.0 | $3,674.6 | $50,199.5 |
| O3 | 1.00% | 9.32% | $2,429.2 | 10.7296% | $260.6 | $149.3 | $1,490.7 | $17,917.2 |

The terminal investment in every row is exactly `(g/R) × period-11 NOPAT`; none uses historical balance-sheet ROIC. The period-10 discount factor is 0.410208, built by repeated decimal division.

Corrected value bridges are:

- **O1:** $28,391.5 PV of periods 1–10 + $33,457.5 PV of terminal value + $1,231 excess investments = **$63,080.0**, or **$118.22 per share**.
- **O2:** $22,230.1 + $20,592.2 + $1,231 = **$44,053.3**, or **$82.56 per share**.
- **O3:** $12,731.3 + $7,349.8 + $1,231 = **$21,312.0**, or **$39.94 per share**.
- **O4:** recovered assets of $9,381.2 less $8,742.0 of non-settlement operating claims and $26,422 of financing debt leave **$(25,782.8)** for common, or **$(48.32) per share unfloored** and zero after the required floor. Reclassification between operating and financing claims does not alter total claims or the zero recovery.

The repeatable decimal calculation, including all schedules and balance checks, is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261124T201934Z-9dc0/workings/04-refute-recompute.ps1).

## Outcomes and probability challenge

No outcome or probability requires correction.

O1 and O2 are not merely higher and lower numerical versions of one cause:

- O1 requires improved core retention and wins to reach revenue, Clover processing growth to broaden into reported revenue, and Project Elevate savings to exceed continuing remediation costs.
- O2 is caused by persistent partner payments, product mix, service expense and maintenance investment absorbing those savings even though the installed base remains captive.
- O3 is the separate moat-failure path in which service, pricing or platform shortcomings overcome conversion costs.
- O4 requires a discontinuity in refinancing or capital access rather than merely worse operating erosion.

Fiserv’s Q3 filing separately identifies lower high-margin data and licence sales, personnel and professional costs, transformation expense and partner payments. The same release identifies improving banking attrition and wins, continuing Clover processing activity and a larger gross savings target. These facts support distinct causal forks; they do not establish which will occur. [Fiserv, Q3 2026 Form 10-Q, segment MD&A pp. 42–46](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm); [Fiserv, Q3 results, operating highlights and outlook](https://investors.fiserv.com/news-releases/news-release-details/fiserv-reports-third-quarter-2026-results).

Asset sales remain an overlay because no binding terms or proceeds are disclosed. The litigation and investigations remain conditions within the outcomes because the filing reports no charge, proposed remedy or predictable liability. Recession, bank consolidation and payment-volume shocks similarly change the paths without supplying a separate company-specific cause.

The probability rationales remain two-sided and do not rely on the share price, analyst targets or consensus. No evidence establishes a superior replacement probability set.

## Moat, persistence and terminal-return challenge

The moat test does not justify a correction, although the evidence is conditional:

- Fiserv describes its core, issuing and processing services as necessary for clients to operate, while its account-processing products maintain deposit, loan, general-ledger and other system-of-record information. This supports present customer captivity.
- Its filed Investor Day material reports $4.6 trillion in merchant GPV, more than 300 billion processed transactions, thousands of financial-institution clients and partners, and mission-critical integration. These figures support present scale, while remaining management-sourced.
- More than 60% of North American issuer-processing clients were reported as contracted through 2030 or later, supporting only time-boxed contract protection.
- The 10-K simultaneously describes intense competition, client insourcing, bank consolidation, partner bargaining and alliance dependence. The Investor Day presentation acknowledged approximately 1.5% annual core-related revenue attrition in 2023–2025. These facts prevent treating the barriers as unconditional.

[Fiserv, 2025 Form 10-K, Business pp. 1–7 and Risk Factors addressing competition, client consolidation, alliances and insourcing](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm); [Fiserv, 2026 Investor Day DEFA14A, “Unmatched Scale,” “Durable Competitive Advantages,” “Restabilizing Core Banking” and “Issuing at a Glance” slides](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm).

The valuation correctly makes this uncertainty outcome-specific. O1 and O2 assume the core/processing barriers survive and cover sufficiently large parts of both segments; O3 assumes their economic protection fails and therefore sets `R=r`. Regulatory permissions alone are too replicable to support excess returns, and no extra return is attributed to the unproven AI, product-adjacency or data claims.

Terminal `R` remains:

- O1: **15.07%**, Damodaran total market excluding financials, lease-and-R&D-adjusted after-tax ROIC.
- O2: **10.08%**, Damodaran total-market unadjusted after-tax ROIC.
- O3: **9.32%**, equal to `r`.

The benchmark page’s header says the data are as of January 2026, while its footer says “Last updated January 2025.” That metadata disagreement is a limitation, but the model copied the published 15.07% and 10.08% rows correctly. The same table reports higher after-tax ROICs for Computer Services and Information Services, so the selected figures are not aggressive relative to those imperfect sector analogues. [Damodaran, Return on Capital by Sector, heading and total-market rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

Corrected FY2025 ROIC of 9.10% remains below O1 and O2 terminal `R`. That gap is not a calculation error: O1 and O2 explicitly require surviving moats and restored economics, while O3 does not. The moat gates `R` only; no terminal margin was altered because of it.

Period-10 margins also survive:

- O1’s 30.65% is above FY2025 GAAP’s 27.45% but belongs to the recovery outcome and remains below management’s non-GAAP long-term aspiration.
- O2’s 25.77% is below FY2025.
- O3’s 15.89% is a severe competitive-response outcome.
- The ratios-held sensitivity shows how much each result depends on the fade rather than treating the margin as moat-derived.

## Remaining limitations

- The $1,231 investment correction uses carrying values, not independently established realizable values.
- Fiserv has not disclosed maintenance versus growth capex, so the D&A and capex fades remain judgments.
- The 19% forecast tax rate is supported by FY2025’s effective rate but future cash taxes may differ because of credits, valuation allowances and jurisdictional mix.
- Management announced an expected $500 million Q4 repurchase but supplied no primary evidence that it had been completed by November 24. No cash or share adjustment is made for an unverified transaction.
- The 533.6 million count is a quarterly weighted-average diluted figure rather than an exact point-in-time fully diluted capitalization; the constant-count convention is policy.
- The pre-fade sensitivities confirm that the fade is material: holding period-3 margins and reinvestment ratios lowers O1 and O2 but raises O3 because the later O3 forecast assumes still lower capex and D&A.
- The O4 recovery remains a haircut judgment. Its unfloored deficit is sufficiently large that the confirmed classification corrections cannot produce common recovery.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model excluded investment income but left $1,122 of affiliate investments and $109 of other equity investments inside operating capital instead of adding their $1,231 carrying value as excess assets; Fiserv Q3 2026 10-Q, Balance Sheet and Note 6. | Confirmed—applied | **+$2.25** |
| R2 | Calculation error | The model treated $184 of accrued interest as operating working capital rather than financing and consequently anchored its forecast WC ratios to an understated balance; Fiserv Q3 2026 10-Q, Note 9. | Confirmed—applied | **−$0.19** |
| R3 | Assumption | The objection that period 1 contradicts guidance is unsupported because estimated FY2026 adjusted revenue is down 1.49%, within Fiserv’s revised (1.5)% to (0.5)% adjusted-revenue outlook; Q3 2026 results, full-year reconciliation. | Rejected | $0.00 |
| R4 | Assumption | The objection that O1 and O2 are duplicate tails is unsupported because the filing identifies separate recovery and persistent-cost/mix mechanisms, while O3 and O4 require moat failure and financing discontinuity respectively; Q3 10-Q MD&A and Q3 results. | Rejected | $0.00 |
| R5 | Assumption | The objection to `R>r` is not established because only O1/O2 assume the presently evidenced core/processing barriers survive, O3 uses `R=r`, and the published benchmark values were copied correctly; 2025 10-K Business/Risk Factors, 2026 Investor Day and Damodaran ROC table. | Rejected | $0.00 |
| R6 | Calculation error | Independent decimal recomputation reproduced the model’s original values and verified `r`, probability sum, discounting, terminal investment formula, annual totals and zero balance-sheet checks before R1–R2. | Rejected | $0.00 |
| R7 | Assumption | No primary evidence establishes completion by the valuation date of the announced $500 million Q4 repurchase, so changing cash, debt or shares for it would be unsupported; Fiserv Q3 2026 results. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Service Recovery | $116.01 | **$118.22** |
| O2 Durable Plateau | $80.37 | **$82.56** |
| O3 Franchise Erosion | $37.87 | **$39.94** |
| O4 Debt Restructuring | $0.00 | **$0.00** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $138.77 | $102.92 | $113.27 | $104.96 |
| O2 | $94.98 | $73.08 | $79.94 | $77.43 |
| O3 | $44.18 | $36.53 | $42.93 | $44.66 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Service Recovery | 0.35 | **$118.22** |
| O2 | Durable Plateau | 0.40 | **$82.56** |
| O3 | Franchise Erosion | 0.20 | **$39.94** |
| O4 | Debt Restructuring | 0.05 | **$0.00** |
| **Probability-weighted** | **Corrected fair value** | **1.00** | **$82.39** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.35 → 0.35 | $116.01 → $118.44 |
| R1 | O2 | 0.40 → 0.40 | $80.37 → $82.75 |
| R1 | O3 | 0.20 → 0.20 | $37.87 → $40.10 |
| R2 | O1 | 0.35 → 0.35 | $118.44 → $118.22 |
| R2 | O2 | 0.40 → 0.40 | $82.75 → $82.56 |
| R2 | O3 | 0.20 → 0.20 | $40.10 → $39.94 |