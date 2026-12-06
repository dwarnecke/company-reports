# 07 Review | Quantinuum Inc. (Nasdaq QNT)

**The reviewed fair value is $3.52 per Class A share as of December 1, 2026.** The independent recomputation matched Refute and Compare. No fixes were needed.

## Recomputed values

I rebuilt the four going-concern outcomes from the product, cost and reinvestment drivers. The shared first period combines December 2026 with January through November 2027. It yields $75.488 million of revenue, −$565.792 million of normalized net income and −$640.570 million of owner cash flow. The rebuild also reproduced trailing revenue of $29.308 million, trailing operating income of −$830.446 million, trailing consolidated net income of −$904.083 million, and $1,751.877 million of estimated opening excess assets. These are derived values. The forecast uses the prior stages’ 269.343500 million diluted Class A equivalents and a 9.68% annual rate, comprising the December 1 Treasury yield of 5.06% and Damodaran’s December 1 adjusted-payout premium of 4.62%. External sources were retrieved December 1, 2026. [Quantinuum Form 424B4, pp. F-7–F-11](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), [Quantinuum Q3 Form 10-Q, cover, pp. 3–6 and Notes 11, 13 and 16](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), [Quantinuum November 5 earnings release, Financial Outlook](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), [U.S. Treasury, December 1 Daily Treasury Par Yield Curve CMT Rates, 10 Year](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block#data-center), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I discounted each annual cash flow at period end and checked every operating balance sheet. I verified terminal reinvestment against \((g/R)\times\mathrm{NOPAT}\), then independently summed the terminal cash flows with actual modeled opening debt and finite tax-loss use. The four sensitivity results also reproduced to the cent. Financial Failure’s period-five recovery waterfall gave a −$17 million residual before the common equity floor. [Review calculation script](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/workings/07-review-recompute.ps1), [Model, Financial Failure recovery waterfall](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md)

| ID | Refute and Compare, unfloored $/share | Review recomputation, unfloored $/share |
|---|---:|---:|
| R | 2.6401 | 2.6401 |
| C | −1.9762 | −1.9762 |
| U | 13.3365 | 13.3365 |
| P | 3.2779 | 3.2779 |
| F | −0.0398 | −0.0398 |

The earlier change logs account for all eight numerical changes in Refute, including sub-cent and unfloored changes, and Compare’s qualitative change to P. The five probabilities match Weigh, are all multiples of 0.05, and sum exactly to 1.00. Weighting the cent-rounded values below gives $3.5170 before rounding. Weighting the full-precision values gives $3.516288, which also rounds to $3.52. The final JSON parsed as a five-object array with exactly `name`, `probability` and `fair_value`, and each object matches its table row. [Weigh, Outcomes](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/02-weigh.md), [Refute, Change log](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/05-refute.md), [Compare, Change log](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/06-compare.md)

## Applied findings checked

- **R1.** The original formula drove P’s productive asset balance below zero in period 105. Holding the fixed portion of the reserve flat leaves $2.126 million of positive productive reinvestment in the first terminal year. The correction reproduced at **−$0.002179** per weighted share. [Model, working-capital and terminal investment rules](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md), [Review calculation script](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/workings/07-review-recompute.ps1)
- **R2.** Quantinuum’s filed patent expiries run from 2033 through 2044, the perpetual DRS license covers specified IP, and RIKEN operates systems from both Quantinuum and IBM. The recorded evidence supports protection during U’s operating path and supports using the 9.68% base return on new capital after period 20. Replacing the 14% terminal return reproduced **−$0.448666** per weighted share. [Quantinuum Form 424B4, pp. 75–76 and 160](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), [RIKEN, *Quantum computer and supercomputer powers combine*, Developing software](https://www.riken.jp/en/news_pubs/research_news/rr/20260106_1/index.html)
- **R3.** The U.K. statutory accounts report **£165.838 million** of trading losses. HMRC allows up to **£5 million** per group annually and limits relief above the allocated allowance to 50%. The recorded December 1 ECB cross of $1.0907 per euro divided by £0.83543 per euro gives **$216.511 million** of opening losses and a **$6.528 million** allowance. Allocation of the full allowance to the modeled U.K. entity remains a judgment. The recalculated effect was **+$0.007392** per weighted share. [Quantinuum Ltd FY2025 statutory accounts, Note 10, printed p. 24](https://find-and-update.company-information.service.gov.uk/company/09109848/filing-history/MzU0MDczNDQ1NGFkaXF6a2N4/document#page=26), [HMRC CTM05010, relief limits](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05010), [HMRC CTM05140, group allocation](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05140), [ECB December 1 reference rates, USD and GBP rows](https://www.ecb.europa.eu/stats/shared/pdf/eurofxref.pdf?18201383c7211f26633c164c009ba750=#page=1)
- **R4 and R5.** The cash-flow statements give $44.920 million of Q3 net financing cash use, including $38.796 million of withholding payments. The prospectus gives a $55.676 million gross deferred tax asset, including $54.546 million related to losses. Both disclosure corrections have zero valuation effect. [Quantinuum Q3 Form 10-Q, p. 6](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), [Quantinuum Q2 Form 10-Q, p. 4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026056743/qnt-20260630.htm), [Quantinuum Form 424B4, Note 15, p. F-32](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm)
- **C9.** NIST validates the Quantum Origin entropy source, and Thales confirms its inclusion in a launched starter kit for customer testing. Those primary records support the equipment-vendor licensing prospect in Software Pivot. The evidence establishes the distribution route. Pricing, paid volumes and renewals remain undisclosed. The change log correctly records a zero numerical effect. [Mirae Asset Securities, *Quantum Industry*, p. 40](https://img.securities.miraeasset.com/ezrlink/report/154/20260929085004357_ko.pdf#page=40), [NIST CMVP, Certificate E214 and Public Use Document, §§1–2](https://csrc.nist.gov/projects/cryptographic-module-validation-program/entropy-validations/certificate/214), [Thales, January 23, 2024 starter kit launch](https://cpl.thalesgroup.com/about-us/newsroom/thales-quantinuum-pqc-starter-kit-press-release)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R | Research Supplier | 0.45 | $2.64 |
| C | Competitive Utility | 0.20 | $0.00 |
| U | Protected Platform | 0.15 | $13.34 |
| P | Software Pivot | 0.10 | $3.28 |
| F | Financial Failure | 0.10 | $0.00 |

**Weighted fair value is $3.52 per Class A share.**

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
  {"name": "Research Supplier", "probability": 0.45, "fair_value": 2.64},
  {"name": "Competitive Utility", "probability": 0.20, "fair_value": 0.00},
  {"name": "Protected Platform", "probability": 0.15, "fair_value": 13.34},
  {"name": "Software Pivot", "probability": 0.10, "fair_value": 3.28},
  {"name": "Financial Failure", "probability": 0.10, "fair_value": 0.00}
]
```