# Deere & Company — Review

The final probability-weighted fair value is **$294.19 per NYSE common share** as of November 30, 2026. The independent rebuild reproduced all six corrected values, the four sensitivities for each going concern, and every before-and-after entry in the Refute and Compare change logs. No valuation fixes were needed. [Review calculation](C:/Users/Dylan/projects/company-reports/DE/DE-20261201T022936Z-0e17/workings/06-review-recompute.ps1)

I rebuilt the opening balance sheet and ten annual owner cash flows from the filed baseline and forecast drivers. The starting inputs reconcile to **$81,136 million** of filed invested capital, **$2,321.248 million** of excess assets after the November adjustments, and **270.6 million** diluted shares. Discounting used the November 30 Treasury yield of **4.93%** plus the November implied equity risk premium of **4.41%**, for **9.34%**. The annual balance sheets reconcile and each terminal investment equals `(g / R) × NOPAT`. Sources were reopened November 30, 2026, Central time. [Deere, FY2026 Exhibit 99.1, consolidated and supplemental balance sheets and share data](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [U.S. Treasury, November 30 daily par yield, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, preceding monthly adjusted-payout observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text)

- **R1 and R2.** Published fiscal dates reproduce the November timing correction and its **+$0.35** weighted effect. The FY2037 realignment remains a calendar judgment. CLAAS’s operational data exchange and AGCO’s cross-brand retrofits support removing B’s incremental precision return premium while retaining its paid-adoption path. B’s dealer-supported **11.00%** terminal return reproduces the **−$0.55** weighted effect. [John Deere Owner Trust 2026-B, prospectus, The Trust, fiscal dates](https://www.sec.gov/Archives/edgar/data/1762590/000110465926084190/tmb-20260716x424b5.htm), [Deere, FY2025 Form 10-K, Note 2, Fiscal Year](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), [CLAAS, DataConnect, supported mixed-fleet functions](https://www.claas.com/en-ae/digital-solutions/data-management/data-connect), [AGCO, Q3 2026 release, PTx discussion](https://www.sec.gov/Archives/edgar/data/880266/000088026626000075/a2026earningsreleaseq3.htm)
- **R3 and R4.** The limited-recourse indenture and distribution exhibits reproduce **$113.12 million** of group claim relief and **$5.22 million** of additional reserve recovery. F’s unfloored value moves from **−$52.65 to −$52.21**, with common recovery at **$0.00**. The separate repair stipulation expressly provides for compliance pending court entry. That finding corrects the timing description and has zero valuation effect. [John Deere Owner Trust 2026-B, Indenture §11.16](https://www.sec.gov/Archives/edgar/data/1762590/000110465926085709/tmb-20260722xex4d1.htm), [November distribution, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2141933/000110465926130866/tmb-ex99d1.htm), [Servicer’s certificate, Exhibit 99.3](https://www.sec.gov/Archives/edgar/data/2141933/000110465926130866/tmb-ex99d3.htm), [FTC joint motion, Stipulations ¶3](https://www.ftc.gov/system/files/ftc_gov/pdf/Deere-JointMotion-StipOrd.pdf)
- **C1 and C2.** Deere management confirmed a late-FY2027 inventory build. The **$300 million** modeled balance and release by P2 are Compare’s judgments and reproduce **−$0.05** per weighted share. The FTC–USDA inquiry covers dealer territories, pricing and tying in addition to repair access. It supports including that route in C. The **0.05** transfer from A to C is a probability judgment and reproduces **−$3.67** per weighted share. [Deere management, November 25 earnings-call Q&A, transcript published by The Motley Fool](https://www.fool.com/earnings/call-transcripts/2026/11/25/deere-de-q4-2026-earnings-call-transcript/), [FTC–USDA, Agricultural Equipment Sector RFI, Dealer Network Structure and Retaliation](https://www.ftc.gov/system/files/ftc_gov/pdf/RFI-AgEquipment.pdf)

The six probabilities sum to **1.00** exactly and follow Weigh’s permitted increments. The printed values yield **$294.1874** before rounding, and the full-precision values yield **$294.189238234**. Both round to **$294.19**. The JSON below was parsed and checked against the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Dealer Continuity | 0.40 | $307.14 |
| B | Precision Platform | 0.20 | $324.01 |
| C | Aftermarket Competition | 0.20 | $233.80 |
| D | Roadbuilding Integration | 0.10 | $327.10 |
| E | Finance Partnership | 0.09 | $300.66 |
| F | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value per share $294.19**

```json
[
  {"name": "Dealer Continuity", "probability": 0.40, "fair_value": 307.14},
  {"name": "Precision Platform", "probability": 0.20, "fair_value": 324.01},
  {"name": "Aftermarket Competition", "probability": 0.20, "fair_value": 233.80},
  {"name": "Roadbuilding Integration", "probability": 0.10, "fair_value": 327.10},
  {"name": "Finance Partnership", "probability": 0.09, "fair_value": 300.66},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```