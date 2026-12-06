No Review-stage model error was found. The applied Refute and Compare changes reproduce, probabilities total exactly 1.000000000000, and the final weighted value remains $98.06 per share.

Figures marked **[S]** are sourced facts and **[D]** are reproduced calculations. Calculations are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261115T151639Z-01a5/workings/06-review-final.ps1).

## Recalculation results

| Outcome | Applied findings checked | Earlier value | Independent recalculation | Result |
|---|---|---:|---:|---|
| O1 Rate repair | R4 | $110.89 | $110.88826369 [D] | Pass |
| O2 Backlog compounding | R4, C6 | $141.02 | $141.01525179 [D] | Pass |
| O5 Capital break | R1 | $0.00 | $(41.45863129) unfloored; $0.00 floored [D] | Pass |

O1 and O2 retained their existing numerical drivers. Their wording and operating conditions changed, so their schedules are not reprinted. Their timing, annual discounting, balance-sheet identities, terminal calculations and per-share divisions were rerun:

- O1: explicit-period PV $3,486.600888m + terminal PV $2,127.032955m + $208m excess assets, divided by 52.5m shares = $110.88826369 [D]. Terminal revenue is $71,453.456m and terminal owner cash is $347.695m.
- O2: explicit-period PV $4,437.309293m + terminal PV $2,757.991426m + $208m excess assets, divided by 52.5m shares = $141.01525179 [D]. Terminal revenue is $90,753.816m and terminal owner cash is $450.834m.
- No applied finding touched the baseline, so no baseline schedule required reprinting.

### Changed O5 schedule

USD millions except per-share amounts.

| Receipt | Date | Net income | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Period 1 | 2027-11-15 | $(965.520) | $160.000 | $130.000 | $300.000 | $500.000 | $0 | $(1,735.520) | 1.0956000000 | $(1,584.082) |
| Pre-event stub | 2028-06-15 | $(745.000) | $70.000 | $50.000 | $(200.000) | $400.000 | $0 | $(925.000) | 1.1555330479 | $(800.496) |
| Excess assets | Valuation date | — | — | — | — | — | — | $208.000 | 1.0000000000 | $208.000 |

The second receipt is discounted for 19/12 years. The prior two-year timing produced $(40.88947019) per share; the corrected date produces $(41.45863129), an unfloored effect of **−$0.56916110 per share [D]**. The reported value remains $0.00 because the common-equity floor binds.

## Applied-finding source check

- **R1 confirmed.** Molina’s latest 10-Q identifies $800m of 4.375% notes due June 15, 2028. That date supports the corrected event timing. [Molina Healthcare, Form 10-Q for September 30, 2026, Note 7 “Debt,” pp. 14–15, debt table](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), retrieved 2026-11-15 10:42 CST. **[S]**
- **R4 confirmed as applied.** CMS says affected plans may newly enroll only aligned members beginning in 2027, may retain existing unaligned members until 2030, and operate with exclusively aligned enrollment beginning in 2030 unless an exception applies. Thus, 2030 is a transition milestone, not the advantage’s automatic expiry. [CMS, *Frequently Asked Questions and Enrollment Scenarios for §422.514(h)*, question 4, pp. 1–2](https://www.cms.gov/files/document/cy-2027-updates-514hfaqs.pdf), retrieved 2026-11-15 10:42 CST. **[S]**
- **C6 confirmed as applied.** CMS records increasing dual-eligible enrollment in C-SNPs and I-SNPs, their current exemption from D-SNP look-alike limitations, and defers possible restrictions to future rulemaking. It also finalized limited additional-D-SNP configurations for Medicaid fee-for-service members where the state contract permits them. [CMS, *CY 2027 Medicare Advantage and Part D Final Rule*, C-SNP/I-SNP discussion, PDF pp. 538–542, and §§422.107(d)(1)(i)/422.514(h)(3)(iii) discussion, pp. 493–514](https://public-inspection.federalregister.gov/2026-06600.pdf), retrieved 2026-11-15 10:42 CST. Molina’s CFO separately described C-SNPs as a potential workaround, although the hosted transcript is secondary evidence. [StockAnalysis, *Molina Healthcare UBS Global Healthcare Conference Transcript*, C-SNP discussion](https://stockanalysis.com/stocks/moh/transcripts/796809-ubs-global-healthcare-conference/), retrieved 2026-11-15 10:42 CST.

R4 and C6 altered wording and conditions but no numerical driver. Their reproduced per-share effects are therefore $0.00. The sources do not quantify Molina-specific displacement that would support a further probability or valuation change.

## Final checks

- Probability total: **1.000000000000 [D]**
- Weighted value from the reported outcome values:  
  `0.44×110.89 + 0.20×141.02 + 0.22×88.19 + 0.12×13.85 + 0.02×0.00 = 98.0594`, rounded to **$98.06 [D]**
- All applied changed outcomes appear in the earlier change logs with before-and-after values.
- The final JSON parses as a five-element bare array, contains exactly `name`, `probability`, and `fair_value`, and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate repair | 44% | $110.89 |
| O2 | Backlog compounding | 20% | $141.02 |
| O3 | Policy downsizing | 22% | $88.19 |
| O4 | Cost squeeze | 12% | $13.85 |
| O5 | Capital break | 2% | $0.00 |

**Weighted fair value: $98.06**

## Ledger

No rows. No Review-stage error required correction, and no larger unsupported applied change was identified.

```json
[
  {"name": "Rate repair", "probability": 0.44, "fair_value": 110.89},
  {"name": "Backlog compounding", "probability": 0.20, "fair_value": 141.02},
  {"name": "Policy downsizing", "probability": 0.22, "fair_value": 88.19},
  {"name": "Cost squeeze", "probability": 0.12, "fair_value": 13.85},
  {"name": "Capital break", "probability": 0.02, "fair_value": 0.00}
]
```