# 06 Review — Sandisk Corporation (NASDAQ: SNDK)

The final fair value is **$99.09 per post-split share** as of November 30, 2026. I reproduced all five outcome values and the published sensitivities. The sole correction is the weighted total. Compare’s full-precision calculation rounds to $99.08, while its printed outcome values sum to **$99.0868** when weighted. The final total uses the printed values, as required.

The [PowerShell recalculation](<C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261201T022936Z-7864/workings/06-review-final-valuation.ps1>) rebuilt the 40 going-concern periods from the original drivers and the applied corrections. The prior reports served as comparison outputs. The November opening estimate reconciles to **$12,500.705m** of operating capital and **$7,494.971m** of excess assets after corrections. Funded debt was zero at the October filing date. The model uses **1,202.314920m** post-split diluted shares, a proxy based on the filed October basic count and quarterly dilution. It discounts annual cash at **9.55%**, the sum of Treasury’s **4.93%** November 30 par yield and Damodaran’s **4.62%** adjusted-payout premium labeled December 1, already posted on November 30 Central time. Periods 1 and 10 end November 30, 2027 and 2036. Sources were rechecked November 30, 2026, Central time. [Sandisk, October 2 Form 10-Q, cover, balance sheet and Notes 8 and 13](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), [Sandisk, November 19 Form 8-K, Item 5.03](https://www.sec.gov/Archives/edgar/data/2023554/000162828026075127/sndk-20261119.htm), [U.S. Treasury, Daily Treasury Par Yield Curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Applied findings rechecked

- **R1.** The jointly licensed HBF specification and Sandisk’s sampling roadmap support keeping commercialization in C without a terminal premium on new capital. Using `R = 9.55%` raises C’s period-11 net investment from **$1,275.17m** to **$1,735.84m**. The weighted effect reproduces at **−$0.2602**. [Open Compute Project, HBF Specification v0.7.0, §1](https://www.opencompute.org/documents/ocp-hbf-architecture-specification-v0-7-0-final-pdf/), [Sandisk, “Memory-Centric AI,” sampling roadmap](https://www.sandisk.com/en-ca/company/newsroom/blogs/2025/memory-centric-ai).
- **R2–R4.** The executed Kioxia agreement supports the four forecast installments of **$200m, $230m, $260m and $300m**. The annual filing supports straight-line amortization, with inventory-sale timing estimated in the model. The revolver agreement supports the actual/360 fee on unused capacity, and the October filing reports the **0.175%** tier and **$1,500m** availability. The SDSS note reconciles to **$113m** nominal from the **$103m** receivable plus **$10m** of remaining discount. The respective weighted effects reproduce at **−$0.0378**, **−$0.0067** and **+$0.0014**. [Sandisk, Kioxia Agreement to Enhance Collaboration, §§2.1 and 2.4](https://www.sec.gov/Archives/edgar/data/2023554/000162828026004407/ex101agreementtoenhancecol.htm), [Sandisk, FY2026 Form 10-K, Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm), [Sandisk, amended loan agreement, pricing grid and §2.13(a)](https://www.sec.gov/Archives/edgar/data/2023554/000119312526389293/d138343dex101.htm), [Sandisk, October 2 Form 10-Q, Notes 8 and 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).
- **R5.** The modeled recovery is **−$0.5082** per share before the equity floor. Removing the assumed **$900m** rescue claim while holding other recoveries and claims fixed gives **$0.0612** per share. That reproduces the mechanical sensitivity and leaves E’s base value at zero. [Model recovery inputs](<C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261201T022936Z-7864/workings/03-model-owner-cash-flow.ps1>).
- **C1–C2.** The municipal project record and the supplier prospectus support treating YMTC’s Phase III expansion as a specific supply prospect. Its **100,000 wafers per month** is planned capacity. The five-point transfer from A to B remains a judgment about repricing risk, with a reproduced weighted effect of **−$4.4996**. Kioxia’s GP2 release supports a competing technology within C and specifies customer evaluation samples by the end of 2027. C2 changes the evidence for C and has zero numerical effect. [Wuhan Development and Reform Commission, performance report, p. 46](https://www.wuhan.gov.cn/ztzl/yjs/2025/drz/whsfzhggwyh_36928/sndjs_36930/202509/P020250929568964219353.pdf#page=49), [Hwatsing offering prospectus, p. 1-1-92](https://static.cninfo.com.cn/finalpage/2026-09-08/1225551215.PDF#page=93), [Kioxia, November 26 GP2 release, product description and Note 4](https://www.kioxia.com/en-jp/business/news/2026/20261126-2.html).

The recalculated values for A–E are **$159.038519, $69.046913, $73.048184, $39.817337 and $0.00**. Each matches its prior displayed value to the cent. The prior change logs reconcile to the recomputed before-and-after values. The five probabilities sum to **1.00 exactly** and meet Weigh’s step rules. The final JSON parses as a bare array, contains the three required fields per outcome and reproduces the table’s weighted value.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Partnerships | 0.35 | $159.04 |
| B | Competitive Repricing | 0.50 | $69.05 |
| C | HBF Adoption | 0.10 | $73.05 |
| D | Wafer Disruption | 0.04 | $39.82 |
| E | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value: $99.09 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s weighted total used full-precision inputs, while the printed outcome rows sum to $99.0868. [Compare outcome table](<C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261201T022936Z-7864/05-compare.md>) | Confirmed, applied | +$0.01 to the reported total |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Durable Partnerships", "probability": 0.35, "fair_value": 159.04},
  {"name": "Competitive Repricing", "probability": 0.50, "fair_value": 69.05},
  {"name": "HBF Adoption", "probability": 0.10, "fair_value": 73.05},
  {"name": "Wafer Disruption", "probability": 0.04, "fair_value": 39.82},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```