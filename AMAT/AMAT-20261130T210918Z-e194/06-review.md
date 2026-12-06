# AMAT valuation review

The final weighted fair value is **$276.30 per share** as of November 30, 2026. All five outcome values reproduce to the cent. The one correction is to the weighted total. The printed outcome values sum to $276.2953 when weighted, which rounds to $276.30. Compare’s $276.29 came from rounding the full-precision weighted value of $276.294463. [Compare outcome table](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261130T210918Z-e194/05-compare.md), [Review calculation](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261130T210918Z-e194/workings/06-review-outcomes.ps1)

I rebuilt the opening balances and all 40 forecast years for A–D from the recorded drivers, including period-end discounting, owner cash flow, terminal reinvestment, and all four sensitivities. The discount rate reproduces at 9.34%, using the November 30 Treasury yield of 4.93% and the November 1 implied premium of 4.41%. The distress recovery reproduces at −$8.15 per share before the equity floor. The earlier change-log entries reconcile, probabilities sum to exactly 1.00 in the required increments, and the JSON parses and matches all five rows. [U.S. Treasury, daily par yield curve, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Applied Materials, FY2026 results, consolidated financial statements](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026)

- **R1.** The filed note coupons and maturities support the revised interest schedule. The independently calculated weighted effect is +$0.089165 per share, which reproduces the reported +$0.09. [Applied Materials, July 2026 Form 10-Q, Notes 5 and 9](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), [Refute, R1 and linked note terms](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261130T210918Z-e194/04-refute.md:29)
- **R2 and R3.** The AFM holding notice and FTC clearance support the Besi ownership update. The disclosed terms leave the consideration and funding unquantified, so the cost-basis treatment carries through. The FY2025 filing supports using reported net receivables for working capital. Both findings reproduce at $0.00 of incremental value. [Dutch AFM, Besi holding notice, transaction and ownership fields](https://www.afm.nl/en/sector/registers/meldingenregisters/substantiele-deelnemingen/details?id=202113), [FTC, early termination notice 20270186](https://www.ftc.gov/legal-library/browse/early-termination-notices/20270186), [Applied Materials, FY2025 Form 10-K, Note 6](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm)
- **C6.** PJM’s filing announcement supports grid access as a condition that can affect data-center build timing. It gives no quantified effect on Applied Materials’ shipments, consistent with C6’s $0.00 effect. [Argus, November 13 report, pp. 2–3](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261113&feedID=1463&versionTag=48864MU#page=2), [PJM, November 16 large-load filing announcement](https://insidelines.pjm.com/pjm-proposes-new-rules-to-protect-grid-reliability-as-data-center-demand-grows/)

Sources retrieved November 30, 2026.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Incumbent Continuity | 0.55 | $267.83 |
| B | Integrated Wins | 0.20 | $444.76 |
| C | Franchise Erosion | 0.15 | $156.92 |
| D | Restricted Access | 0.09 | $183.32 |
| E | Financial Distress | 0.01 | $0.00 |

**Weighted fair value: $276.30 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The Refute and Compare totals used unrounded valuations, while the required sum of the displayed outcome rows rounds to $276.30. [Compare outcome table](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261130T210918Z-e194/05-compare.md), [Review calculation](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261130T210918Z-e194/workings/06-review-outcomes.ps1) | Confirmed, applied | +$0.01 |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Incumbent Continuity", "probability": 0.55, "fair_value": 267.83},
  {"name": "Integrated Wins", "probability": 0.20, "fair_value": 444.76},
  {"name": "Franchise Erosion", "probability": 0.15, "fair_value": 156.92},
  {"name": "Restricted Access", "probability": 0.09, "fair_value": 183.32},
  {"name": "Financial Distress", "probability": 0.01, "fair_value": 0.00}
]
```