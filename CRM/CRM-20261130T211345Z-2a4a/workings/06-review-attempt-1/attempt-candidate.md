# Salesforce valuation review

**Final probability-weighted fair value on November 30, 2026 is $222.12 per NYSE common share.** I reversed Refute’s R2 terminal-interest adjustment because it replaced the valuation’s specified formula. The reversal adds **$5.68 per share** on unrounded values. All four probabilities passed review.

## Recalculation and source checks

I rebuilt the cash flows from the original drivers and reproduced all five earlier changes, including their change-log amounts. Their weighted effects at the stages where they were applied were R1 **+$0.03**, R2 **−$5.44**, R3 **−$0.06**, C1 **+$8.95**, and C2 **+$1.94**. The rebuild also matched trailing revenue of **$43,938 million**, operating income of **$8,735 million**, and GAAP net income of **$9,662 million**. The dated Treasury yield of **4.93%** and adjusted-payout premium of **4.41%** give `r = 0.0934` and a year-10 discount factor of **0.4094579469**. Sources were reopened November 30, 2026. [PowerShell review workings](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261130T211345Z-2a4a/workings/06-review-outcomes.ps1), [Salesforce FY26 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), [Salesforce July 2026 Form 10-Q, consolidated statements](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), [U.S. Treasury daily par curve, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, November 1 adjusted-payout premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

- **R1 and R3.** The August guidance incorporated Fin and Contentful. The November 2 Listen Labs close and expected fiscal Q4 Rune close support the first-year timing correction. The existing revenue and closing assumptions add **$7.917 million** of stub revenue and **$11.285 million** of incremental amortization. Salesforce separately confirms that Loops closed November 2. The **$50 million** Loops cash input remains a judgment anchored to the filed **$48.799 million** m3ter acquisition and the lead investor’s disclosure of Loops’ **$14 million** seed round. Rune’s modeled January close and Loops’ consideration remain estimates. [Salesforce Q2 FY27 Guidance](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm), [Listen Labs closing notice](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-listen-labs/), [Rune expected close](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-rune-technologies/), [Loops closing notice](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-loops/), [Salesforce UK FY26 accounts, Note 26, p. 51](https://find-and-update.company-information.service.gov.uk/company/05094083/filing-history), [Scale Venture Partners, Loops seed announcement](https://www.scalevp.com/blog/loops-turning-data-into-actionable-opportunities)
- **C1 and C2.** The filed **$25 billion** ASR, approximately **103 million** initial shares, and management’s **$182** expected average price reproduce the **789.637 million** diluted-share proxy. The exact settlement count remains unverified. Salesforce’s July concentration disclosure, Anthropic’s Series H terms and the completed **$83** IPO reproduce the **$1,563.692 million** excess-asset uplift at the existing 75% recovery factor. The inferred Anthropic holding size and recoverable proceeds remain estimates. Total excess assets are **$15,881.086 million**. [Salesforce July 10-Q, cover, concentration disclosure and Note 9](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), [Salesforce September Investor Day exhibit, slide 25](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm), [Anthropic final prospectus, Series H financings and preferred conversion](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), [Anthropic IPO closing Form 8-K, Items 3.02 and 8.01](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm)
- **R2 and V1.** The filed maturities support the opening-debt coupon schedule. Refute’s separate discounting of post-year-10 interest reproduced arithmetically. The valuation instructions specify `TV₁₀ = owner cash flow₁₁ / (r − g)`, so I restored that calculation using the rebuilt period-11 cash flow. The explicit cash flows and balance sheets reconciled in all three going concerns. D’s independently reproduced recovery was **−$9.07 per share** before the equity floor. [Salesforce July 10-Q, Note 8 and Item 3](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm), [Stage 03 terminal formula](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261130T211345Z-2a4a/workings/03-model-dcf.ps1:434), [PowerShell review workings](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261130T211345Z-2a4a/workings/06-review-outcomes.ps1)

## Revised terminal schedule

Amounts are in USD millions. Period-11 net investment uses `(g / R) × NOPAT`, and net borrowing uses **68.743973%** of that investment in the base cases.

| ID | P11 net investment | P11 net borrowing | P11 owner cash flow | Terminal value at P10 | Present value of terminal value | Present value of periods 1–10 |
|---|---:|---:|---:|---:|---:|---:|
| A | 5,670.899 | 3,898.401 | 21,390.210 | 337,385.009 | 138,144.973 | 91,553.826 |
| B | 3,381.022 | 2,324.249 | 12,255.620 | 179,175.730 | 73,364.927 | 63,157.712 |
| C | 773.262 | 531.571 | 4,925.660 | 59,060.668 | 24,182.860 | 30,220.231 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Paid Workflow Expansion | 0.35 | $311.00 |
| B | External Agent Layer | 0.55 | $193.00 |
| C | Enterprise Replatforming | 0.08 | $89.01 |
| D | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value: $222.12.** The printed values yield **$222.1208** and the full-precision values yield **$222.1244**. The probabilities sum to exactly **1.00** and meet the prescribed increments. The JSON parsed and matched all four rows.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute R2 replaced the specified period-11 owner cash flow perpetuity with a separately discounted interest schedule, so Review restored the prescribed formula. [Stage 03 terminal formula](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261130T211345Z-2a4a/workings/03-model-dcf.ps1:434), [Review workings](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261130T211345Z-2a4a/workings/06-review-outcomes.ps1) | Confirmed, applied | **+$5.68** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | A | 0.35 → 0.35 | $301.83 → $311.00 |
| V1 | B | 0.55 → 0.55 | $188.62 → $193.00 |
| V1 | C | 0.08 → 0.08 | $88.37 → $89.01 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $370.05 | $268.17 | $276.93 | $306.94 |
| B | $223.45 | $170.31 | $173.43 | $202.17 |
| C | $97.98 | $81.90 | $84.13 | $79.21 |

```json
[
  {"name": "Paid Workflow Expansion", "probability": 0.35, "fair_value": 311.00},
  {"name": "External Agent Layer", "probability": 0.55, "fair_value": 193.00},
  {"name": "Enterprise Replatforming", "probability": 0.08, "fair_value": 89.01},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```