# Adobe Inc. (ADBE) | Review

**Final weighted fair value is $374.34 per diluted share as of November 30, 2026.** The driver rebuild reproduced all five outcomes. The two cases affected by Compare’s qualitative finding recomputed to **$385.023812** for Workflow Retention and **$205.639959** for Workflow Displacement, matching their published values to the cent. Both before-and-after entries in Compare’s change log reconcile. The probabilities meet the required increments and sum to **1.00**. The printed per-share values produce a weighted sum of **$374.3386**, which rounds to **$374.34**. The final JSON parses and matches the outcome table. [06-review-validation.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/06-review-validation.ps1)

I reopened the sources for the applied findings on November 30. The credit facility expiry, settlement benefit timing and tax disclosures support Refute’s qualifications. The debt-tail check reproduced Refute’s terminal interest limitation under the prescribed Gordon formula. Adobe’s MAX release supports Compare’s distinction between starting work in a third-party agent and retaining paid Adobe tools for native editing. [Adobe, Q3 FY2026 Form 10-Q, Item 2, Revolving Credit Agreement and Provision for Income Taxes](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) · [U.S. District Court, April 10 order, § V](https://docs.justia.com/cases/federal/district-courts/california/candce/5%3A2024cv03630/431152/126) · [Adobe, Settlement Benefit FAQ, renewals and redemption](https://helpx.adobe.com/x-productkb/policy-pricing/adobe-settlement-benefit-faq.html) · [Adobe, November 10 Creative Cloud release, local integrations and Availability](https://news.adobe.com/news/2026/11/adobe-transforms-creative-cloud-tools) · [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261130T210908Z-30ad/workings/04-refute-recompute.ps1)

One source-copy correction applies. Refute described Adobe XD’s 2016 launch as a general release. Adobe released a preview in March 2016 and version 1.0 in October 2017. The corrected chronology still supports the finding that Figma gained the lead in purpose-built product design. The correction changes the evidence note only. [UK CMA, Adobe/Figma provisional findings, paragraph 5.25](https://assets.publishing.service.gov.uk/media/656f3c941104cf000dfa7563/Provisional_findings_report_3.pdf#page=40) · [Adobe, March 2016 XD preview](https://blog.adobe.com/en/publish/2016/03/14/introducing-adobe-experience-design-cc-preview) · [Adobe, October 2017 XD 1.0 release](https://blog.adobe.com/en/publish/2017/10/18/welcome-adobe-xd-cc)

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Retention | 0.55 | $385.02 |
| B | Paid AI Platform | 0.20 | $547.57 |
| C | Workflow Displacement | 0.20 | $205.64 |
| D | Supplier Squeeze | 0.04 | $298.39 |
| E | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value is $374.34 per diluted share.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R1 discussion described Adobe XD’s 2016 preview as a general release, while Adobe dates version 1.0 to October 2017. [Adobe, XD preview](https://blog.adobe.com/en/publish/2016/03/14/introducing-adobe-experience-design-cc-preview) · [Adobe, XD 1.0 release](https://blog.adobe.com/en/publish/2017/10/18/welcome-adobe-xd-cc) | Confirmed, applied | +$0.00 |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---|---|---|---|

```json
[
  {"name": "Workflow Retention", "probability": 0.55, "fair_value": 385.02},
  {"name": "Paid AI Platform", "probability": 0.20, "fair_value": 547.57},
  {"name": "Workflow Displacement", "probability": 0.20, "fair_value": 205.64},
  {"name": "Supplier Squeeze", "probability": 0.04, "fair_value": 298.39},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```