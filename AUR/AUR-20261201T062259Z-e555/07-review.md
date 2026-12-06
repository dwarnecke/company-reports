# 07 Review — Aurora Innovation (NASDAQ: AUR)

The driver-based recomputation reproduced Refute and Compare’s values for all four outcomes. A recomputed to **$7.299274** per share. B, C and D recomputed to **−$0.695883, −$0.529799 and −$0.009976** before the zero floor. No forecast schedule, probability or underlying outcome value required a fix. The review corrected one exhibit link and reconciled the published weighted value to the cent-rounded outcome table.

## Verification

I rebuilt the operating schedules from the annual truck, mileage and cost drivers, then separately recomputed cash taxes, owner cash flows, discounting, terminal reinvestment and the distress recovery. All 30 annual balance sheets passed. The filed history reproduced **$7 million** trailing revenue and a **$933 million** trailing net loss. The November 30 Treasury yield of **4.93%** and December 1 implied equity premium of **4.62%** reproduced the **9.55%** discount rate. All four going-concern sensitivities for each of A, B and C matched Refute. The earlier change log entries also matched their before and after values. [Review check script](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/07-review-check.ps1) · [Aurora FY2025 Form 10-K, financial statements](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000016/aur-20251231.htm) · [Aurora Q3 2026 Form 10-Q, financial statements](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/aur-20260930.htm) · [U.S. Treasury, November 30 daily par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, December 1 equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I reopened the recorded sources on December 1, 2026 and checked the applied findings.

- **N4** reproduced a **−$0.093061** weighted effect. The carrier mileage and detention evidence supports making an allowance for lower fleet-wide paid utilization. The exact 210,000 and 190,000 annual mileage inputs remain judgments. [Aurora Q1 2026 Shareholder Letter, Werner example](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000050/aurora26q1shareholderlet.htm) · [Covenant FY2025 Form 10-K, Item 1, Expedited metrics](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm) · [ATRI, detention research findings](https://truckingresearch.org/2024/09/new-research-documents-substantial-financial-and-safety-impacts-from-truck-driver-detention/)
- **R1** reproduced a **+$0.013696** weighted effect. The state income-tax deduction supports the **24.16%** combined terminal tax rate. **R2** reproduced a **−$0.140413** effect. The agreement discloses a March 2031 term subject to its extension provisions, Volvo’s second integration was operating with an observer, and PACCAR’s benchmark measures consolidated return on beginning equity. These sources support removing A’s terminal return premium while retaining its operating forecast. [26 U.S.C. §164(a)(3)](https://uscode.house.gov/us/usc/t26/s164/) · [IRS Form 4626 instructions, Part III](https://www.irs.gov/instructions/i4626) · [Aurora partnership agreement, §20.1](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm) · [Volvo/Waabi Warp announcement, operating scope](https://waabi.ai/insights/volvo-and-waabi-kick-off-customer-operations-in-texas-starting-with-warp) · [PACCAR FY2025 Form 10-K, MD&A and Note U](https://www.sec.gov/Archives/edgar/data/75362/000119312526057025/pcar-20251231.htm)
- **R3, C5 and C8** carried zero value effects. C’s owner cash flow recomputed to **−$225.04 million in P5** and **+$15.75 million in P8**, supporting the revised resolution milestone. Aurora’s filed Investor Day definitions confirm the SBC exclusion in the management benchmark. Humble’s product disclosure supports including purpose-built regional competition as a condition in C. [Aurora Detmar agreement, initial program](https://ir.aurora.tech/news-events/press-releases/detail/129/detmar-selects-aurora-to-deploy-expanded-fleet-of-autonomous-trucks-for-major-energy-producer) · [Kodiak November 2026 Form 424B3, Atlas MSA](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071727/kodiakai424b3290832.htm) · [Aurora Investor Day, non-GAAP definitions and slides 43–45](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Humble Robotics, regional freight use cases](https://humblerobotics.ai/)

The probabilities total **1.00** exactly and are in **0.05** steps. The full-precision DCF total is **$1.094891089**. The required cent-rounded outcome values give \(0.15\times \$7.30=\$1.095\), which rounds to **$1.10**. The final JSON passed parsing and reproduces that calculation.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Preferred Platform | 0.15 | $7.30 |
| B | Competitive Licensing | 0.35 | $0.00 |
| C | Dedicated Freight | 0.20 | $0.00 |
| D | Forced Restructuring | 0.30 | $0.00 |

**Weighted fair value: $1.10 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Rounding the full-precision total to $1.09 would fail to reconcile with the required cent-rounded outcome table, which gives $1.095 before rounding. [Review arithmetic check](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T062259Z-e555/workings/07-review-check.ps1) | Confirmed, corrected at publication precision | +$0.01 displayed |
| V2 | Calculation error | Refute’s R2 discussion used an incorrect exhibit URL for the agreement whose §20.1 states the disclosed March 2031 term. [Aurora partnership agreement, Exhibit 10.2, §20.1](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm) | Confirmed, citation corrected | $0.00 |

## Change log

No Review fix changed an outcome probability or underlying per-share value.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

The existing sensitivities reproduced. No Review fix required a revised row.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Preferred Platform", "probability": 0.15, "fair_value": 7.30},
  {"name": "Competitive Licensing", "probability": 0.35, "fair_value": 0.00},
  {"name": "Dedicated Freight", "probability": 0.20, "fair_value": 0.00},
  {"name": "Forced Restructuring", "probability": 0.30, "fair_value": 0.00}
]
```