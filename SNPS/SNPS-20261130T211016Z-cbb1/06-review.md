# Synopsys (SNPS) | Review | November 30, 2026

The review reproduced all six outcome values from the operating drivers, cash-flow timing, discounting and terminal formulas. The probabilities match Weigh, follow its required increments and sum to **1.0000000000**. The printed table produces **$270.7727** per share before rounding, and the unrounded model produces **$270.77077168**. Both round to **$270.77**. The final JSON parsed and matched the table exactly. [PowerShell review checks](C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261130T211016Z-cbb1/workings/06-review-checks.ps1)

The sources, retrieved November 30, support all six applied findings. Each reproduces a **$0.00** effect on weighted value.

- **R1.** The four published quarters sum to **$4,679.1 million** in EDA revenue and **$2,916.8 million** in Ansys revenue. These refine the trailing baseline. The forecast uses a separate fiscal-year starting point. [Synopsys Q3 FY2026 Financial Supplement, §III, Revenue by Product Group](https://docs.publicnow.com/viewDoc?filename=45954%5CEXT%5C54539355DA691C76E0C90E3F86B2572C2C44D5B9_58C3B87B1EAB492C7798DF2E20EEFE524342166D.PDF#page=1)
- **R2–R4.** Investor Day management remarks confirm the **$1 billion** Amazon license fee and the exclusion of the discussed royalties from FY2027, the transfer of about **10%** of Ansys revenue into the EDA product presentation, and the move of the **$400 million** annual cost-synergy objective to FY2027. The forecast already accommodates the royalty timing, uses consistent product definitions and carries its own cost path. [Synopsys September 30 Investor Day transcript, CEO Amazon remarks, CFO reporting and synergy remarks, and royalty Q&A](https://stockanalysis.com/stocks/snps/transcripts/682621-investor-day-2026/)
- **C1–C2.** The Ansys reseller gross-up added **$12.5 million** to both quarterly revenue and expense. The signed GPT-Synopsys agreement establishes revenue sharing, with the retained economics left to A and B’s existing adoption paths. The review corrects C1’s source page. [Synopsys May 27 earnings call prepared remarks, pp. 5–6](https://s201.q4cdn.com/778493406/files/doc_earnings/2026/q2/transcript/SNPS_Q226_Prepared_Remarks.pdf#page=5), [Synopsys–OpenAI September 30 joint release, agreement terms](https://investor.synopsys.com/news/news-details/2026/OpenAI-and-Synopsys-Announce-GPT-Synopsys-Frontier-Intelligence-to-Revolutionize-Chip-Design/)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Workflows | 0.40 | $267.32 |
| B | Co-Design Standard | 0.20 | $377.41 |
| C | Custom IP Royalties | 0.15 | $315.12 |
| D | IP Socket Loss | 0.15 | $214.29 |
| E | Signoff Substitution | 0.08 | $111.89 |
| F | Creditor Restructuring | 0.02 | $0.00 |

**Weighted fair value per share** **$270.77**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Corrected Compare finding C1’s citation for the $12.5 million quarterly reseller gross-up from page 4 to page 5 of the issuer’s prepared remarks. [Synopsys May 27 earnings call, p. 5](https://s201.q4cdn.com/778493406/files/doc_earnings/2026/q2/transcript/SNPS_Q226_Prepared_Remarks.pdf#page=5) | Confirmed | +$0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Durable Workflows", "probability": 0.40, "fair_value": 267.32},
  {"name": "Co-Design Standard", "probability": 0.20, "fair_value": 377.41},
  {"name": "Custom IP Royalties", "probability": 0.15, "fair_value": 315.12},
  {"name": "IP Socket Loss", "probability": 0.15, "fair_value": 214.29},
  {"name": "Signoff Substitution", "probability": 0.08, "fair_value": 111.89},
  {"name": "Creditor Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```