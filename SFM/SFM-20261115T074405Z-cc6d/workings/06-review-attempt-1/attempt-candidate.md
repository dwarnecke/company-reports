# SFM — Final Review

The corrected model passes the final review. All four values independently reproduce from the operating drivers, the probability total is exactly 1, and the weighted value remains **$50.52 per share**.

Two small non-value errors were fixed:

- Compare’s Shipt citation contained an incomplete URL slug; the underlying fact was correct.
- Refute’s generic NOL function did not explicitly enforce the 80% taxable-income limit. The review calculation now does. O4’s $49.739 million NOL is below its approximately $66.976 million period-two limit, so the correction has no tax or valuation effect.

No schedule changed, so no schedules are reprinted.

All sources were reopened November 15, 2026, at approximately 03:18 CST.

## Independent recomputation

The review rebuilt each outcome’s cohort revenue, income statement, owner-cash bridge, debt roll, terminal reinvestment, discount factors and terminal value independently from the recorded drivers.

| Outcome | Refute value | Review value | PV periods 1–10 | Terminal value at P10 | PV terminal | Equity value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 — Engagement Flywheel | 68.124172 | 68.124172 | 2,459.682 | 9,435.546 | 3,786.577 | 6,319.923 | <0.000000001 |
| O2 — Store Resilience | 53.568137 | 53.568137 | 1,976.390 | 7,274.917 | 2,919.496 | 4,969.550 | <0.000000001 |
| O3 — Margin Repair | 42.584511 | 42.584511 | 1,815.505 | 5,136.738 | 2,061.423 | 3,950.592 | <0.000000001 |
| O4 — Format Retrenchment | 26.948018 | 26.948018 | 1,085.159 | 3,341.962 | 1,341.162 | 2,499.985 | <0.000000001 |

Each equity value includes **$73.664 million** of corrected excess assets and uses **92.770635 million** diluted shares.

The touched trailing owner-cash baseline also reproduces:

\[
496.165+179.390-356.396-48.016-0.822+14.493+2.342
=\mathbf{287.156}
\]

## Applied-finding verification

- **R1:** Management’s July presentation states approximately **$13 million** first-year sales and **20%–25%** growth over the next four years for a target new store. This supports replacing immediate mature-chain productivity with store vintages. [Sprouts, July 2026 Investor Presentation, slide 14](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm).
- **R2:** The period-one timing correction uses the company’s 52-week revenue-growth guide and separate approximately **$190 million** 53rd-week sales estimate. [Sprouts, Q3 2026 Earnings Presentation, slide 10](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-ex992.htm).
- **R3:** The 10-Q cover reports **92,232,635** shares on October 26; Note 7 reports a post-quarter **$30 million** repurchase, excluding excise tax; the September 27 balance sheet reports **$228.664 million** cash. The corrected date convention remains supported. [Sprouts, Q3 2026 Form 10-Q, cover, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).
- **R4:** Section 172 limits post-2017 NOL use to 80% of taxable income and allows indefinite carryforward. O4’s modeled loss is below that limit in period 2. [26 U.S.C. §172(a)(2) and (b)(1)(A)](https://www.govinfo.gov/content/pkg/USCODE-2024-title26/pdf/USCODE-2024-title26-subtitleA-chap1-subchapB-partVI-sec172.pdf).
- **R5:** The annual and interim cash-flow statements support the **$14.493 million** lease-timing and **$2.342 million** other-operating adjustments. [Sprouts FY2025 Form 10-K, Consolidated Statements of Cash Flows](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [Sprouts Q3 2026 Form 10-Q, Consolidated Statements of Cash Flows](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).
- **R6:** Terminal NOPAT returns independently reproduce at **8.675%, 8.691%, 8.702% and 8.671%** for O1–O4, respectively. All remain below the 9.56% hurdle.
- **R7:** Inspection confirms that the schedules roll net PP&E, operating working capital, other operating capital and debt—not a complete balance sheet. The revised description remains correct.
- **C7:** Shipt confirms the partnership and access to more than 500 Sprouts locations; Sprouts confirms more than 130 Real Root products. Neither announcement quantifies incremental economics. [Shipt, October 13, 2026 partnership announcement](https://corporate.shipt.com/news/shipt-and-sprouts-farmers-market-partner-to-bring-the-flavors-of-fall-and-fresh%2C-specialty-groceries); [Sprouts, October 9, 2026 Real Root announcement](https://about.sprouts.com/press-release/real-root-by-sprouts-to-debut-in-sprouts-farmers-market-stores-this-october/).
- **C8:** Item 5.02 expressly states that the CTO’s departure did not result from a disagreement and that he would advise through March 31, 2027. [Sprouts, October 12, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000051/sfm-20261012.htm).

All applied findings continue to meet the change rule. No unsupported outcome or probability change was found.

## Final controls

\[
\begin{aligned}
&0.20(68.1241723985)+0.40(53.5681373899)\\
&+0.30(42.5845108297)+0.10(26.9480175367)\\
&=\mathbf{50.5222444382}
\end{aligned}
\]

- Probability sum: **1.000000000**
- Weighted value from unrounded outcomes: **$50.522244**, or **$50.52**
- Weighted value from displayed two-decimal outcomes: **$50.5210**, also **$50.52**
- Every outcome has an ID, name, probability and value.
- Every Refute-changed outcome appears in the Refute change log.
- Compare changed topic coverage but did not change an outcome, probability or value.
- The final JSON parses, contains four objects, has exactly `name`, `probability` and `fair_value`, and matches the table.

Reproducible workings: [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/SFM/SFM-20261115T074405Z-cc6d/workings/06-review-final.ps1), SHA-256 `B8324212310BC7539A6684383E562ED3C09095B0090DC21BE4A07F1628B2955F`. Final result: `ALL_CONTROLS=PASS`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Engagement Flywheel | 20% | **$68.12** |
| O2 | Store Resilience | 40% | **$53.57** |
| O3 | Margin Repair | 30% | **$42.58** |
| O4 | Format Retrenchment | 10% | **$26.95** |

**Weighted fair value: $50.52 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Compare’s C7 Shipt citation omitted part of the article’s URL slug. The live partner announcement confirms the stated partnership and more than 500 locations. Citation corrected from the incomplete URL to the live source above. | Confirmed | Yes | O1–O4 and weighted **$0.00** |
| V2 | Calculation error | Refute’s generic NOL routine permitted a 100% offset rather than explicitly applying §172’s 80% taxable-income ceiling. The review routine now applies `min(NOL, 80% × taxable income)`. O4’s $49.739m NOL is below its approximately $66.976m P2 ceiling, so the schedule and value are unchanged. | Confirmed | Yes | O1–O4 and weighted **$0.00** |

```json
[
  {"name": "Engagement Flywheel", "probability": 0.20, "fair_value": 68.12},
  {"name": "Store Resilience", "probability": 0.40, "fair_value": 53.57},
  {"name": "Margin Repair", "probability": 0.30, "fair_value": 42.58},
  {"name": "Format Retrenchment", "probability": 0.10, "fair_value": 26.95}
]
```