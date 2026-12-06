# Intel model results | 2026-12-04

Rate 0.0970, 5.439bn diluted shares, $56.2123bn excess assets, leverage 0.37129602, g 0.0275. Probability-weighted equity value **$14.14201 per share**.

| ID | Outcome | Probability | Raw USD/share | Floored | r minus 100 bp | r plus 100 bp | No new borrowing | Hold P8 ratios |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| A | Merchant Breakthrough | 0.25 | 24.01009 | 24.01009 | 27.87787 | 21.18232 | 21.11661 | 24.52522 |
| B | Captive Recovery | 0.30 | 13.82788 | 13.82788 | 15.13248 | 12.87417 | 12.33891 | 14.23175 |
| C | Outsourced Transition | 0.25 | 13.94529 | 13.94529 | 15.23290 | 13.00029 | 12.84242 | 13.81136 |
| D | Platform Erosion | 0.15 | 2.23214 | 2.23214 | 1.12766 | 3.05857 | 2.09504 | 3.07186 |
| E | Foundry Pivot | 0.03 | 5.66602 | 5.66602 | 5.65066 | 5.71104 | 4.70855 | 5.84778 |
| F | Financial Restructuring | 0.02 | -1.98587 | 0 | 0 | 0 | 0 | 0 |
| | Weighted | 1.00 | | 14.14201 | 15.65610 | 13.03802 | 12.64694 | 14.48988 |

| Evidence ID | Input | Base and range | Weighted USD/share at low and high input | Decision and primary evidence |
|---|---|---|---|---|
| N1 | Fab capex budget factor | 1.00 [0.85, 1.20] | 17.4047, 9.7579 | Keep. Scale and infrastructure costs from TSMC's July Q2 2026 call and 2026 GlobalFoundries Q3 6-K. Intel's Q2 cash spending decline and ASML actual existing-tool throughput supply offsetting evidence. Intel public data does not establish a mature multi-node budget. |
| N2 | Server ASP factor | 1.00 [0.90, 1.09] | 11.8039, 16.2171 | Keep. Intel Q1/Q2 2026 10-Q revenue bridges, AWS Xeon and Arm product performance and Intel list prices cannot establish recurring volume-weighted OEM net price. |
| N3 | Incremental client packaged unit cost | $0 [−$11,+$12] | 16.2006, 11.8686 | Keep. Intel Q1/Q2 2026 10-Qs identify launch mix and higher realized unit cost. Existing-fleet utilization in ASML's July/September releases supports efficiency but provides no unit cost. |
| N4 | Incremental server packaged unit cost | $0 [−$125,+$125] | 16.2179, 12.0380 | Keep. Intel Q1/Q2 2026 10-Q server mix cost drag, Intel $934m of 1H supply prepayments, and AWS Xeon efficiency support both directions. Customer costs do not reveal Intel's per-unit manufacturing cost. |
| N5 | Client ASP factor | 1.00 [0.94, 1.07] | 12.2079, 16.3723 | Keep. Lenovo Q2 FY27 presentation and HP FY26 Q4 system mix up, AMD Q2 2026 10-Q client ASP down 6%. OEM system pricing and Intel listed SKU pricing cannot establish mature realized Intel ASP. |
| N6 | Server physical units factor | 1.00 → 0.96 [0.83, 1.20] | 12.8077, 16.5818 | Recent Cobalt 200 production deployments and 14-region launch plus AWS Graviton5 regional expansion support a 4% haircut by P10. New Xeon availability provides opposing evidence. Same corrected model with 1.00 yields $14.55208. |
| N7 | Classiq consideration | 1.9 [0, 2.25] USD bn | 14.4053, 14.0935 | Add $1.9bn in P1. Intel Q3 2026 Form 10-Q Note 9 gives H1 2027 expected close, initial terms and $350m contingent. No new shares and no assumed performance milestone payment. |

Bases, complete schedules and endpoint runs are reproducible in 02-model-dcf.ps1, 02-model-schedules.md and 02-model-inputs.ps1. The evidence criteria were saved before searching.
