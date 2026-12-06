# CrowdStrike valuation review

The December 1, 2026 probability-weighted fair value is **$29.21 per Nasdaq CRWD Class A share**. The independent rebuild reproduced each of the four outcomes changed in Refute to the cent. Compare adopted no changes. No review fixes were needed.

The rebuild started from the recorded drivers and filing inputs. It recomputed the affected trailing baseline, each annual owner cash flow and debt balance, the operating balance sheets, and all four sensitivities. It valued the terminal cash flows by rolling debt and taxes forward annually and discounting each year. The rate was **9.68%**, the exact sum of the December 1 Treasury 10-year par yield of **5.06%** and Damodaran’s adjusted-payout implied U.S. equity risk premium of **4.62%**. Forced Restructuring reproduced an unfloored recovery of **−$0.76 per share**, which floors to zero. [U.S. Treasury, December 1 Daily Treasury Par Yield Curve, 10 Year](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block) · [Aswath Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Review calculation script](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/07-review-recompute.ps1)

The recorded sources were rechecked on December 1, 2026. Each applied Refute finding reproduced its reported effect on weighted value.

- **R1 and R2.** The filings support **$71.322 million** in derived trailing CrowdStrike capitalized stock compensation and **$39.851 million** as filed for Zscaler FY26. Including the omitted cost reduced weighted value by **$1.41 per share**. Rolling terminal borrowing and interest forward from actual period-10 debt reproduced the separate **$0.66** reduction. [CrowdStrike FY26 Form 10-K, Item 8, supplemental cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm) · [CrowdStrike October 2026 Form 10-Q, supplemental cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [Zscaler FY26 Form 10-K, Note 5](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm)
- **R3 and R4.** The filed indefinite federal loss carryforward and the applicable **80%** limit support a finite tax benefit in Bundle Displacement. Its derived present value at period 10 was **$0.316 billion**, adding **$0.01 per share** to weighted value. The filed maturities and CrowdStrike’s contractual day count reproduced the refinancing correction of **+$0.00016 per share**. Zscaler’s disclosed swaps leave projected net interest subject to the modeled refinancing assumptions. [CrowdStrike FY26 Form 10-K, Note 7](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm) · [IRS, Instructions for Form 1120, line 29a](https://www.irs.gov/instructions/i1120) · [CrowdStrike 2021 prospectus supplement, Description of Notes, Interest](https://www.sec.gov/Archives/edgar/data/1535527/000110465921003919/tm2039203-5_424b5.htm) · [Zscaler FY26 Form 10-K, Notes 8 and 10](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm)
- **R5 and R6.** The documented opt-in integration and open API commitments support limiting Integrated Platform’s terminal premium to the established Falcon workflow barrier. The **15%** return on new capital remains a judgment, and its application reproduced the **$0.29 per-share** reduction. CrowdStrike’s description of Fiddler consideration as predominantly cash with some vesting stock supports the wording correction, with a **$0.00** valuation effect. [Zscaler and CrowdStrike Deployment Guide, p. 14](https://help.zscaler.com/downloads/zscaler-technology-partners/c-e/zscaler-and-crowdstrike-deployment-guide/Zscaler-CrowdStrike-Deployment-Guide-FINAL.pdf#page=14) · [Zscaler Rule 425 Customer and Partner FAQ, Technology & Alliance Partners](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000230/customerpartnerenablementg.htm) · [CrowdStrike Fiddler acquisition release, Transaction Details](https://www.crowdstrike.com/en-us/press-releases/crowdstrike-to-acquire-fiddler-to-deliver-agent-observability/)

All 14 Refute change-log rows matched their recomputed before-and-after values and probabilities. Probabilities sum to **1.00** exactly and use the required increments. The printed inputs give **$29.2089** before rounding, and full precision gives **$29.21210904**. The JSON parses and matches all five rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.40 | $42.19 |
| B | Parallel Platforms | 0.30 | $23.18 |
| C | Independent Falcon | 0.20 | $24.55 |
| D | Bundle Displacement | 0.09 | $5.21 |
| E | Forced Restructuring | 0.01 | $0.00 |

**Weighted fair value — $29.21 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Integrated Platform", "probability": 0.40, "fair_value": 42.19},
  {"name": "Parallel Platforms", "probability": 0.30, "fair_value": 23.18},
  {"name": "Independent Falcon", "probability": 0.20, "fair_value": 24.55},
  {"name": "Bundle Displacement", "probability": 0.09, "fair_value": 5.21},
  {"name": "Forced Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```