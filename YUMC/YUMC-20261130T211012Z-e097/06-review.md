# 06 Review — Yum China Holdings, Inc. (NYSE YUMC)

**Final weighted fair value is $53.04 per diluted common share as of November 30, 2026.** The independent rebuild reproduced all five scenario values, all 16 going-concern sensitivities and all 14 prior change-log entries. The only correction is to the reported weighted total. Compare’s full-precision result of **$53.032818509** rounds to $53.03. Review requires weighting the outcome values exactly as printed, which gives **$53.0354**, rounded to **$53.04**. [Independent PowerShell rebuild and JSON validation](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261130T211012Z-e097/workings/06-review-recompute.ps1)

## Verification

I rebuilt the opening cash and operating balances, the December and January–November forecast bridge, annual owner cash flow, terminal reinvestment and terminal value from the driver inputs. The November 30 Treasury yield of **4.93%** and November 1 adjusted-payout equity risk premium of **4.41%** reproduce the **9.34%** discount rate. Period-end discounting, operating balance sheets, the P10 growth fade and D’s license-trigger checks passed. E’s updated recovery is **−$1.42 per share** before the equity floor and **$0.00** after it. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Yum China, Q3 2026 Form 10-Q, balance sheet and Notes 9–11](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm), [Yum China, Master License, §§ 2.1.3 and 15.4.4](https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm)

- **R1** reproduced **+$0.080467** per share. The HKEX returns support **3,976,559** repurchased shares and consideration of **US$141,412,612.70** and **HK$357,678,778.08**, equivalent to **US$187.085441 million** at the recorded SAFE cross. The opening cash bridge reproduces **$956.846 million** of estimated excess assets. [HKEX, Yum China Next Day Disclosure Returns, § II](https://www1.hkexnews.hk/search/titlesearch.xhtml?category=0&lang=EN&market=SEHK&stockId=1000055939), [SAFE, RMB Central Parity Rate List, November 30 USD and HKD columns](https://www.safe.gov.cn/AppStructured/hlw/RMBQuery.do?COLLCC=546877760)
- **R2** reproduced **+$0.287429** per share. Reported fourth-quarter seasonality supports the revised first-period bridge. The FY2027 December exclusions of **4.97% of EBIT, 8.47% of D&A, 11.95% of capex and 5.83% of minority income** are estimates, derived from the modeled FY2026 seasonal inputs. [Yum China, Q4 2025 Results, consolidated results](https://ir.yumchina.com/news-releases/news-release-details/yum-china-reports-fourth-quarter-2025-results), [Yum China, Q3 2026 Call, pp. 5–6](https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8#page=5)
- **C1 and C2** reproduced **+$0.299932** and **+$0.190539** per share. The company confirmed the **800 annual Pizza Hut opening** plan for FY2027 and FY2028 and the approximately **17% restaurant-margin** outlook by FY2028. The applied margin levels and fade remain conditional judgments tied to the company’s discussion of rollout costs and store mix. [Yum China, Q3 2026 Call, pp. 13–14](https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8#page=13), [UOB Kay Hian, November 4 report, p. 2](https://www.uobkh.com.hk/strapi-uploads/2_Yum_China_Holdings_Inc_9987_HK_YUMC_US_a6957bd0c5.pdf#page=2)

Sources were reopened November 30, 2026. The probabilities sum to **1.000000000** and satisfy Weigh’s increment rules. Review changed no scenario value, probability or sensitivity. The JSON parses and matches the final table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Hybrid Expansion | 0.60 | $57.20 |
| B | Franchise Acceleration | 0.20 | $66.10 |
| C | Platform Dependence | 0.15 | $29.80 |
| D | KFC Exclusivity Loss | 0.03 | $34.18 |
| E | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value — $53.04**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s displayed total used unrounded values, and the printed outcome rows required for Review sum to $53.0354 before rounding. [Compare outcome table](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261130T211012Z-e097/05-compare.md:117) | Confirmed, applied | +$0.01 reported |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Hybrid Expansion", "probability": 0.60, "fair_value": 57.20},
  {"name": "Franchise Acceleration", "probability": 0.20, "fair_value": 66.10},
  {"name": "Platform Dependence", "probability": 0.15, "fair_value": 29.80},
  {"name": "KFC Exclusivity Loss", "probability": 0.03, "fair_value": 34.18},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```