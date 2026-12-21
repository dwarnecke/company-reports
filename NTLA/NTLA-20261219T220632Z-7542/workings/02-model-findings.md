# Model findings as of December 19, 2026

Discount rate 0.0960 = 0.0498 Treasury 10-year December 18 + 0.0462 Damodaran December 1 adjusted payout. 146.638568 million diluted shares. USD millions except per share. Excess assets $478.223783 million, after modeled September-to-December net cash use and $50 million operating reserve, including $7.982 million Kyverna value. September invested capital $110.516 million and debt share 0.6671522675449708639473017482. P10 mature growth 2.0% and R 12.0% in all going concerns with M2 beyond P10.

| ID | Outcome | Probability | Unfloored value/share | Final value/share | r - 100bp | r + 100bp | No incremental debt | Freeze pre-fade ratios |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| A | HAE franchise | 0.30 | 11.13 | 11.13 | 12.35 | 10.16 | 10.68 | 12.32 |
| B | Dual franchise | 0.25 | 32.24 | 32.24 | 37.96 | 27.87 | 29.67 | 33.00 |
| C | Neuropathy approval | 0.20 | 14.43 | 14.43 | 16.29 | 12.97 | 13.69 | 15.95 |
| D | Licensed HAE | 0.10 | 0.23 | 0.23 | 0.22 | 0.25 | 0.22 | 0.34 |
| E | Cardiac rescue | 0.06 | 17.16 | 17.16 | 21.05 | 14.21 | 15.39 | 16.54 |
| F | Neuropathy rescue | 0.04 | 1.43 | 1.43 | 1.79 | 1.17 | 1.28 | 1.83 |
| G | Creditor wind-down | 0.05 | -0.40 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| | Weighted | 1.00 | | 15.40 | | | | |

| ID | Assumption | Final figure and range | Weighted value at low/high input | Evidence and conclusion |
|---|---|---|---|---|
| N1 | Direct HAE P5 net price | $0.90m, $0.55m–$1.20m | $7.06/$22.24 | HAE claims $395,845 mean LTP pharmacy cost annually, with broad variation. ICER hemophilia modeled capped offsets. Keep, contracts unavailable. |
| N2 | Direct HAE completed starts P5 | 900, 480–1,200 | $6.56/$21.64 | Sponsor stated preferences support demand. Independent choice experiment favors efficacy and convenient oral dosing. Keep, paid starts unsettled. |
| N3 | Cardiac paid infusions P5 | 2,500, 1,000–4,200 | $9.73/$21.72 | Attruby's 5,259 early prescriptions support reach. Payer controls and single-infusion trade-offs justify fewer paid starts. Keep. |
| N4 | Cardiac net price P5 | $0.30m, $0.16m–$0.40m | $9.64/$19.47 | ICER reviewed $194,291 annual stabilizer FSS cost and much lower value thresholds. German G-BA could not establish vutrisiran added benefit against its comparator. Keep, pending actual comparative benefit and negotiated price. |
| N5 | Fixed field expense per annual direct HAE reference and analogous ATTR footprint | $90m, $55m–$125m | $18.52/$12.17 | BioCryst $114.6m nine-month ex-SBC commercial spend, Catalyst $122.2m FY2025 selling, KalVista $48.8m quarterly all-in SG&A, Krystal $146.7m FY2025 SG&A. Raised from $75m with associated field costs across A–F. Same model at old figure yields $16.74. |

Final cash flow, terminal tax assets and annual operating balance sheets are reproducible with 02-model-dcf.ps1. Full parameter range output and unrounded schedules are in the corresponding CSVs. A/F/E etc. can carry finite tax attributes after 2036, shown separately from the ordinary perpetuity. Funding is through owner cash flow and share count is constant. Creditor wind-down zero recovery includes a $70.3m modeled senior-claim deficiency before discounting. Neither prices nor probabilities were changed from research. Period-5 and period-10 differences from research come only from incremental contract R&D reimbursements.
