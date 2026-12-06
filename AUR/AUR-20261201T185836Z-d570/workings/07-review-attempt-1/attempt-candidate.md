# 07 Review — Aurora Innovation, Inc.

**No valuation fixes were needed.** The independent rebuild reproduced Refute and Compare, including the unfloored values for the three outcomes that floor at zero. The final weighted fair value is **$0.74 per Class A share** as of December 1, 2026.

## Recalculation and source checks

The rebuild in `07-review-audit.ps1` used the stated operating drivers and filed inputs. It reproduced the **$7 million** trailing revenue, **−$1,005 million** operating income, **−$933 million** net income, **$31 million** D&A, **$100 million** capex, **$18 million** working-capital release and **$208 million** SBC expense. The valuation-date bridge reproduced **$868.2391 million** in unrestricted liquidity, **$768.2391 million** in excess assets and **2,164.616126 million** diluted shares. The rebuild applied the December stub once, discounted cash at period end at the recorded **9.55%**, recomputed terminal reinvestment as `g / R × P11 NOPAT`, and verified the operating balance sheets. All sources cited here were reopened December 1, 2026. [Aurora, FY2025 Form 10-K, audited operations and cash flows](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Aurora, Q3 2026 Form 10-Q, cover, financial statements and Notes 4, 6 and 10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [Aurora, Q3 2026 Shareholder Letter, Q4 cash-use outlook](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm).

| Outcome | Refute and Compare value | Independently recomputed |
|---|---:|---:|
| A · Preferred Platform | $2.9793 | $2.9793 |
| B · Competitive DaaS | $0.0000, unfloored −$0.9532 | $0.0000, unfloored −$0.9532 |
| C · Regional Carrier | $0.0000, unfloored −$0.0254 | $0.0000, unfloored −$0.0254 |
| D · Distressed Exit | $0.0000, unfloored −$0.0041 | $0.0000, unfloored −$0.0041 |

- **N4 and R1.** The carrier filings and Atlas license agreement support the range of billing practices behind N4’s modeled 88% and 86% billable shares. N4’s weighted effect reproduced at **−$0.103485**. Aurora’s AUMOVIO agreement ends in March 2031 and Volvo has demonstrated rival operation on the same truck platform. The 12.17% sector benchmark does not establish persistent returns for Aurora. R1’s weighted effect reproduced at **−$0.057961**. [Werner, Q3 2026 Form 10-Q, One-Way Truckload statistics](https://www.sec.gov/Archives/edgar/data/793074/000079307426000172/wern-20260930.htm), [Knight-Swift, Q3 2026 Form 10-Q, Truckload statistics](https://www.sec.gov/Archives/edgar/data/1492691/000149269126000069/knx-20260930.htm), [Kodiak, Atlas Master Services Agreement, §16](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [Aurora, FY2025 Form 10-K, Item 1A, AUMOVIO agreement](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Volvo, October 5 Waabi launch, VNL platform](https://www.volvoautonomoussolutions.com/en-en/news-and-insights/press-releases/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-.html), [Damodaran, January 2026 U.S. Margins and ROC, Auto Parts row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html).
- **R2 and R3.** The federal carryforward rules support valuing the modeled tax benefit separately from perpetual cash flow, subject to the filed expiry and usability limits. R2’s weighted effect reproduced at **+$0.001859**. Texas’s service and compensation provisions support replacing C’s book freight-cost deduction. The compensation estimate remains a forecast judgment. R3 moved C’s unfloored value from **−$0.0214 to −$0.0254** and had **$0.000000** weighted effect. [26 U.S.C. §172(a)–(b)](https://www.govinfo.gov/link/uscode/26/172), [IRS, Form 4626 instructions, FSNOL reduction](https://www.irs.gov/instructions/i4626), [Aurora, FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [Texas Tax Code, §§171.101–171.1013](https://tcss.legis.texas.gov/resources/TX/htm/TX.171.htm).
- **R4 and C9.** The April termination and September replacement agreement are documented in the transaction parties’ filings. The November S-4/A exceeded the retrieval limit. The signed agreement and closing conditions were verified in the 10-Q. Humble’s prototype, target freight lanes and financing support including it as a competitive condition in C. Both findings leave the numerical outcomes and probabilities intact. [Churchill Capital IX, April 20 Form 8-K, Item 1.02](https://www.sec.gov/Archives/edgar/data/2086744/000119312526167376/ck0002086744-20260420.htm), [Texas Ventures III, Q3 Form 10-Q, merger terms and Exhibit 2.1](https://www.sec.gov/Archives/edgar/data/2033991/000110465926129771/tva-20260930x10q.htm), [Humble Robotics, prototype release and freight use cases](https://humblerobotics.ai/), [Goodwin, November 11 Series A announcement](https://www.goodwinlaw.com/en/news-and-events/news/2026/11/announcements-technology-goodwin-advises-humble-robotics-51-million-series-a).

All eight applicable earlier change-log entries reconcile to their before and after values. The four probabilities are in 0.05 steps and sum to exactly **1.00**. The unrounded weighted result is **$0.744821**. The printed outcome values give `0.25 × $2.98 = $0.7450`, which rounds to **$0.74** under the model’s decimal midpoint-to-even rule. The JSON parsed as a bare four-object array and matched the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Preferred Platform | 0.25 | $2.98 |
| B | Competitive DaaS | 0.35 | $0.00 |
| C | Regional Carrier | 0.20 | $0.00 |
| D | Distressed Exit | 0.20 | $0.00 |

**Weighted fair value per share — $0.74**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Preferred Platform", "probability": 0.25, "fair_value": 2.98},
  {"name": "Competitive DaaS", "probability": 0.35, "fair_value": 0.00},
  {"name": "Regional Carrier", "probability": 0.20, "fair_value": 0.00},
  {"name": "Distressed Exit", "probability": 0.20, "fair_value": 0.00}
]
```