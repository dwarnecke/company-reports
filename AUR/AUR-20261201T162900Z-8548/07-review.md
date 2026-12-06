# 07 Review — Aurora Innovation, Inc.

I independently recomputed all four outcomes as of December 1, 2026. The unfloored values reproduce Refute’s and Compare’s results for A, B, C and D, respectively: **$1.968953, −$1.819632, −$0.431642 and −$0.030848 per diluted Class A-equivalent share**. The two fixes below correct source links and have a combined valuation effect of **$0.00**. [Review calculation](<C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T162900Z-8548/workings/07-review-recompute.ps1>)

The rebuild reproduced the affected trailing baseline from FY2025 plus the first nine months of 2026 less the first nine months of 2025. Revenue was **$7 million**, gross loss **$20 million**, reported net loss **$933 million**, and normalized owner cash outflow **$1,056 million**, all derived. The calculation rebuilt owner cash flow at each December 1 period end, reconciled all 30 operating balance sheets, and reproduced terminal reinvestment, discounted values and applicable sensitivities. The discount rate was **9.55%**, derived from the **4.93%** November 30 Treasury 10-year par yield and the **4.62%** December 1 adjusted-payout implied equity risk premium. Sources throughout were retrieved December 1, 2026. [Aurora FY2025 Form 10-K, pp. 60 and 63](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Aurora Q3 2026 Form 10-Q, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [U.S. Treasury, Daily Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Applied findings checked

| Finding | Review result | Reproduced effect on weighted value |
|---|---|---:|
| R1 | Volvo offers the VNL Autonomous with either driver, and Waabi began carrying customer freight on Dallas–Houston with an observer. The evidence supports using **9.55%** for A’s terminal return on new capital. [Volvo Autonomous Solutions, Autona / freight, Virtual Driver](https://www.volvoautonomoussolutions.com/en-en/autona-freight.html), [Volvo and Waabi, Warp customer launch, opening paragraphs](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/press-releases/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-.html) | −$0.14810 |
| R2 | The IRS permits eligible financial-statement losses to offset up to **80%** of adjusted financial-statement income. The modeled offset reproduces A’s tax correction. Aurora’s adjusted tax base and loss carryforward remain modeled estimates. [IRS, Instructions for Form 4626, Reduction for FSNOL](https://www.irs.gov/instructions/i4626), [Aurora Q3 Form 10-Q, p. 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) | +$0.01691 |
| R3 | The filed share and award counts reproduce the **2,201.447857 million** gross diluted denominator. Gross inclusion of the awards is a valuation judgment. [Aurora Q3 Form 10-Q, cover and Note 10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [Aurora FY2022 Form 10-K, Note 3, Sponsor Earnout Shares](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000020/aur-20221231.htm) | −$0.00618 |
| R4 | The delayed fleet milestone, the nonbinding Charger agreement and the stated managed-fleet design capacity support retaining the modeled P5 and P10 revenue paths. [Aurora Q3 shareholder letter, slides 8–12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm), [Aurora Investor Day, slide 41](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm), [Aurora Charger announcement, p. 1](https://ir.aurora.tech/_assets/_6affd6bba55930bbebbd543f8275a4f8/aurora/news/2026-10-26_Charger_Logistics_and_Aurora_to_Begin_Scaling_154.pdf#page=1) | $0.00000 |
| C8 | Aurora’s disclosures support treating OEM sign-off as platform-specific. The qualification fits the existing deployment assumptions in A and B. [Aurora, Updating Our Driverless Operations, PACCAR paragraph](https://aurora.tech/newsroom/updating-our-driverless-operations), [Aurora Q2 shareholder letter, slides 2 and 7](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000075/aurora26q2shareholderlet.htm) | $0.00000 |
| C9 | The law-firm notices establish private inquiries and give no quantified claim. The existing contingent-claims assumption in D covers that risk. [Pomerantz LLP, November 24 investor alert, opening paragraph](https://www.globenewswire.com/news-release/2026/11/24/3409782/1087/en/investor-alert-pomerantz-law-firm-investigates-claims-on-behalf-of-investors-of-aurora-innovation-inc-aur.html), [Kessler Topaz, November 21 investigation notice, opening paragraph](https://www.ktmc.com/aur-aurora-innovation-inc-investigation/) | $0.00000 |

The before-and-after entries reconcile to each applied finding. All four probability judgments use 0.05 increments and sum to exactly **1.00**. The JSON parsed with the requested fields and matched the printed table. Using the printed values gives **0.20 × $1.97 = $0.394** before rounding.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Platform | 0.20 | $1.97 |
| B | Competitive Supply | 0.40 | $0.00 |
| C | Regional Service | 0.25 | $0.00 |
| D | Distressed Exit | 0.15 | $0.00 |

**Weighted fair value per diluted Class A-equivalent share — $0.39**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R4 narrative used a truncated Charger release URL, corrected to [Aurora, Charger Logistics and Aurora to Begin Scaling Autonomous Fleet to 500 Trucks, p. 1](https://ir.aurora.tech/_assets/_6affd6bba55930bbebbd543f8275a4f8/aurora/news/2026-10-26_Charger_Logistics_and_Aurora_to_Begin_Scaling_154.pdf#page=1). | Confirmed, applied | $0.00 |
| V2 | Calculation error | Compare’s C3 citation copied an extra character into the Q3 release URL, corrected to [Aurora, Third Quarter 2026 Results, p. 1, Customer Commitment and Growing Driverless Fleet](https://ir.aurora.tech/_assets/_fa2a8c5b630769cd57096fbc762abf9c/aurora/news/2026-10-28_Aurora_Announces_Third_Quarter_2026_155.pdf#page=1). | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Protected Platform", "probability": 0.20, "fair_value": 1.97},
  {"name": "Competitive Supply", "probability": 0.40, "fair_value": 0.00},
  {"name": "Regional Service", "probability": 0.25, "fair_value": 0.00},
  {"name": "Distressed Exit", "probability": 0.15, "fair_value": 0.00}
]
```