# NVIDIA Corporation — Refute stage

**Result:** The independent rebuild reproduces the probability-weighted value of **$250.36 per share**. I found two formula/presentation errors, one moat misclassification, and an outdated Weigh-stage description. All four corrections are valuation-neutral. Two material data gaps remain unresolved, and one sub-cent transcription error remains unapplied.

Valuation date: **November 9, 2026**. Security: NVIDIA Corporation common stock, ticker **NVDA**, Nasdaq Global Select Market. Amounts are USD billions unless stated otherwise. S = sourced fact, D = derived amount, J = judgment. No market quotation, price target, consensus estimate, or reverse DCF entered this review.

## Findings

### R1 — O1 was resolved one period too early

The partition requires O1’s two consecutive tests to begin no earlier than P3, making P4 the earliest resolution. The model instead gated single-period passes with `period >= 2`, produced passes in P2 and P3, and assigned O1 at P3.

Corrected flags are:

| Period | Original O1 flag | Corrected O1 flag |
|---:|---:|---:|
| P1 | 0 | 0 |
| P2 | 1 | **0** |
| P3 | 1 | 1 |
| P4–P10 | 1 | 1 |

O1 now resolves at **P4**, consistent with Weigh. Its representative cash flows, probability, and value do not change.

### R2 — O4’s operating balance sheet retained assets already labeled as realized losses

The model added every O4 “other reinvestment” outlay to other operating assets, but never removed the path’s cumulative $108.5 billion of realized ecosystem losses. The corrected roll-forward is:

\[
\text{Other operating assets}_t
=\text{opening balance}+\text{support outlays}_t-\text{realized losses}_t
\]

| P | Reported other assets | Cumulative realized loss | Corrected other assets | Corrected invested capital | Debt | Corrected operating equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 31.530 | 10.000 | 21.530 | 129.624 | 45.589 | 84.034 |
| 2 | 57.495 | 35.000 | 22.495 | 148.848 | 61.149 | 87.700 |
| 3 | 98.310 | 75.000 | 23.310 | 128.912 | 68.208 | 60.705 |
| 4 | 112.854 | 95.000 | 17.854 | 88.319 | 60.962 | 27.357 |
| 5 | 118.238 | 105.000 | 13.238 | 69.151 | 57.737 | 11.414 |
| 6 | 120.336 | 107.000 | 13.336 | 64.084 | 56.658 | 7.426 |
| 7 | 121.444 | 108.000 | 13.444 | 62.961 | 56.615 | 6.347 |
| 8 | 122.268 | 108.500 | 13.768 | 62.475 | 56.619 | 5.855 |
| 9 | 122.886 | 108.500 | 14.386 | 62.874 | 56.760 | 6.114 |
| 10 | 123.510 | 108.500 | **15.010** | **62.754** | **56.718** | **6.036** |

There is no second owner-cash deduction: the support cash was already deducted when invested, and its later write-off is noncash. Thus O4’s DCF remains $31.29 per share.

[NVIDIA’s Q2 FY2027 10-Q, Note 10, pp. 17–19](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) reports the $108.5 billion maximum guarantee exposure, including the phased $105 billion SB Energy guarantees, and identifies customer default as their payment trigger.

### R3 — Broad channel availability is not distribution control

Research classified “qualified availability across clouds, OEMs, server makers and system integrators” as a structural distribution moat. Availability is a benefit, but the claimed barrier fails the policy test: rival accelerators can reach the same major channels.

- Azure offers both NVIDIA systems and AMD MI300X instances. [Microsoft Azure, “Virtual Machine series,” N-family accelerated instances](https://azure.microsoft.com/en-us/pricing/details/virtual-machines/series/)
- AWS offers its own Trainium and Inferentia systems through EC2. [AWS, “Accelerated computing,” Trainium/Inferentia sections](https://aws.amazon.com/ec2/instance-types/accelerated-computing/)
- Google Cloud offers TPU7x, v6e, and v5p in multiple regions. [Google Cloud, “TPU locations”](https://docs.cloud.google.com/compute/docs/regions-zones/tpu-regions-zones)

The item is reclassified as **result mistaken for cause/head start**. Current qualification and installed complements remain evidence for CUDA switching costs and integrated-scale economics, but are not a separate channel barrier. No standalone revenue, margin, or terminal-return input was assigned solely to this item, so the valuation effect is $0.00.

The other structural moat classifications hold:

- CUDA switching costs: presently supported by customer evidence of porting, validation, and retraining costs.
- CUDA developer/complement network effects.
- Integrated accelerator-networking-software efficient scale.
- Issued patents and trade secrets; the disclosed portfolio extends beyond P10, although individual rights expire or can be designed around.

The European Commission’s customer investigation remains the strongest primary confirmation of current switching friction and full-stack entry barriers. [European Commission, Case M.11766 NVIDIA/Run:ai, Tables 1–2 and recitals 140–158, pp. 20–22 and 35–38](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32024M11766).

### R4 — The Weigh descriptions were not updated to the detailed model

The earlier Weigh descriptions said O1 and O2 were self-funded, O3 assumed no growth borrowing, and gave owner-cash-margin bands that the completed schedules do not follow. The model is the correct side of this contradiction:

- Policy requires \(L\) unless primary evidence supports different outcome-specific lender financing.
- The latest filing shows unsecured notes, covenant compliance, and a $25 billion commercial-paper program, but does not establish outcome-specific leverage. [NVIDIA Q2 FY2027 10-Q, Note 9, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- Consequently, the model correctly uses \(L=35.1825\%\) for O1–O4.

The detailed model also produces the following debt-neutral owner-cash margins:

| Outcome | P1 | P10 |
|---|---:|---:|
| O1 | 43.40% | 48.35% |
| O2 | 44.30% | 39.82% |
| O3 | 42.30% | 23.40% |
| O4 | 40.48% | 35.30% |

Those calculated schedules supersede Weigh’s shorthand bands. Because the DCF already used the detailed schedules and required financing convention, this correction changes text, not value or probability.

### R5 — Post-July excess assets remain unresolved

Q3 FY2027 ended before valuation but had not been reported. The model rolled operating investment from July 26 through November 9 but held excess assets at $133.783 billion, thereby omitting the unknown net effect of:

- Q3 cash generation;
- the known October dividend;
- unknown repurchases;
- financial investments, acquisitions, or other asset purchases.

The Q3 guidance supplies revenue and margin inputs but cannot establish the valuation-date financial-asset balance. [NVIDIA, “Second Quarter Fiscal 2027 Results,” Outlook](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-second-quarter-fiscal-2027).

No correction is supportable. Each additional $1 billion of net retained excess assets would add exactly **$0.04125** to O1–O4 and **$0.04104** to the weighted value; the amount and sign remain unknown.

### R6 — Several partition variables are scenario assertions rather than generated forecasts

The schedules generate segment revenue, margins, and cash flows, but the following partition inputs are independent judgment arrays:

- number of non-NVIDIA-majority demand complexes;
- number of complexes with material NVIDIA deployment;
- non-GPU platform revenue as a percentage of total revenue;
- the margin premium used to approximate Compute & Networking.

NVIDIA discloses Data Center revenue by Hyperscale and ACIE, but not the product-layer revenue or deployment shares needed to verify these tests. The Q2 filing reports $89.023 billion of Data Center revenue but does not split GPU, CPU, networking, software, or usage-linked revenue. [NVIDIA Q2 FY2027 10-Q, MD&A p. 27](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

This is unresolved rather than disproved. The O1 probability rationale already incorporated the absence of disclosure, so probabilities remain unchanged. Future classification must treat O1’s platform test as unmet unless the assumed disclosure actually occurs.

### R7 — Sub-cent display transcription

The final weighted-value equation displayed O3 as $50.1793 rather than $50.1752666 and O4 as $31.2858 rather than $31.2865788. Correcting those displayed inputs changes:

- O3 by **−$0.004033** per share;
- O4 by **+$0.000779**;
- weighted value by **−$0.000564**.

All reported cent-level values remain unchanged. Under the policy for minor findings, this remains unapplied.

## Corrections and audit results

### Filing cut-off

The SEC company page and NVIDIA investor/news pages were rechecked through November 9, 2026. No financial filing after the valuation date exists because the valuation date is today; the latest interim filing remains Q2 FY2027. A same-day nonfinancial 6G blog does not touch an outcome. [SEC, NVIDIA entity page](https://www.sec.gov/edgar/browse/index.html?cik=1045810); [NVIDIA Newsroom](https://nvidianews.nvidia.com/).

### Trailing-twelve-month baseline

All amounts below are $ millions. The independent calculation is FY2026 + H1 FY2027 − H1 FY2026.

| Line | FY2026 | H1 FY2027 | Prior H1 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 215,938 S | 177,837 S | 90,805 S | **302,970 D** |
| Net income attributable to common | 120,067 S | 118,010 S | 45,197 S | **192,880 D** |
| D&A | 2,843 S | 2,124 S | 1,280 S | **3,687 D** |
| Capex purchases | 6,042 S | 4,434 S | 3,122 S | **7,354 D** |
| Financed-asset principal | 101 S | 92 S | 73 S | **120 D** |
| Working-capital investment | 15,949 D | 27,164 D | 2,368 D | **40,745 D** |
| Gross profit | 153,463 S | 133,299 S | 60,521 S | **226,241 D** |
| Operating income | 130,387 S | 117,270 S | 50,078 S | **197,579 D** |
| Equity-security gains | 8,918 S | 23,707 S | 2,073 S | **30,552 D** |

Sources: [NVIDIA FY2026 Form 10-K, financial statements pp. 51–55](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [NVIDIA Q2 FY2027 Form 10-Q, statements pp. 3–8](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

The independently rebuilt owner-cash diagnostic is:

\[
192.880+3.687-7.474-40.745+24.896-15.944
=157.300
\]

After removing net borrowing and the $30.552 billion equity gain at the disclosed 16%–18% tax range:

\[
\text{normalized debt-neutral owner cash}
=\$106.740\text{bn to }\$107.351\text{bn}
\]

That equals **35.23%–35.43% of TTM revenue**. It is a historical normalization, not a forecast change.

### Rate, leverage, probability, and arithmetic

\[
r=0.0488+0.0441=0.0929
\]

- Treasury nominal ten-year par yield: **4.88%**, November 9, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 9 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- Implied ERP: **4.41%**, November 1, 2026, trailing-12-month adjusted payout. [Aswath Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- \(L=33.366/94.837=\) **35.18247098%**.
- Probability total: **1.000000000**.
- Decimal known-answer test: \(100/1.10=90.90909090909090909090909091\).

### Period-1 challenge

Guidance comparison uses annualized Q3 revenue of $432.0 billion, 74.0% gross margin, and 16%–18% tax. The Q2 run rates are $384.884 billion revenue, $10.708 billion capex, $4.508 billion D&A, 75.0% gross margin, and 16.53% tax.

| Outcome | P1 revenue | vs guidance | vs Q2 run rate | Gross margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 616.801 | +42.8% | +60.3% | 72.5% | 21.588 | 8.018 | 17.0% |
| O2 | 529.468 | +22.6% | +37.6% | 72.0% | 18.531 | 6.883 | 17.0% |
| O3 | 471.915 | +9.2% | +22.6% | 70.0% | 16.517 | 6.135 | 17.0% |
| O4 | 453.840 | +5.1% | +17.9% | 69.0% | 22.692 | 5.900 | 17.0% |

O1’s revenue is tied to management’s preliminary approximately 70% FY2028 growth expectation; O2–O4 deliberately condition that target downward. The capex/D&A deviations reflect the higher revenue scale and filed $8 billion capex commitment. These remain aggressive judgments, but the deviations were disclosed and are not calculation errors. [NVIDIA Q2 FY2027 earnings transcript, pp. 3–8](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf).

P1 SBC of $17.270 billion, $14.825 billion, $14.157 billion, and $13.615 billion respectively remains inside operating expense and is not added back.

### Independent DCF rebuild

| Outcome | PV of P1–P10 owner cash | Terminal PV | Excess assets | Equity value | Per share | P5 ratios held through terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 4,372.523 | 7,223.033 | 133.783 | 11,729.338 | **483.8437** | 504.9184 |
| O2 | 2,279.061 | 2,566.539 | 133.783 | 4,979.383 | **205.4032** | 217.6808 |
| O3 | 802.840 | 279.726 | 133.783 | 1,216.349 | **50.1753** | 54.0717 |
| O4 | 440.980 | 183.686 | 133.783 | 758.449 | **31.2866** | 28.4085 |
| O5 | −16.744 unfloored | — | — | $0 after floor | **0.0000** | — |

Terminal checks:

| Outcome | Terminal revenue | Terminal owner cash | Reinvestment rate | \(g/\)reinvestment |
|---|---:|---:|---:|---:|
| O1 | 2,278.984 | 1,104.522 | 3.1927% | 93.96% |
| O2 | 1,077.198 | 423.664 | 3.8737% | 64.54% |
| O3 | 273.742 | 63.176 | 2.0833% | 0% |
| O4 | 124.863 | 41.485 | 0.8523% | 0% |

O1 and O2’s accounting RONIC remains unusually high because R&D is expensed and supplier manufacturing capital is outside NVIDIA’s balance sheet. The CUDA switching, network-effect, integrated-scale, and protected-IP moats can support returns above \(r\), but the precise magnitude remains a judgment because NVIDIA does not disclose product-level unit economics or capital.

Across all operating outcomes:

- Owner-cash bridge residual: less than \(1\times10^{-22}\) million.
- Balance-sheet identity residual: zero.
- Invested-capital roll-forward residual: less than \(1.2\times10^{-23}\) million.
- Discount factors were rebuilt by repeated decimal multiplication.
- No outcome satisfies an earlier-priority complete partition test after the corrected timing rule.

### Partition and probability conclusion

The ordered partition still provides full coverage:

1. O5 overrides all operating outcomes upon default or restructuring.
2. O4 has priority when the loss and utilization/financing decline tests both pass.
3. O3 follows after two consecutive substitution/economic-damage tests.
4. O1 follows after two consecutive platform tests beginning at P3.
5. O2 receives every residual future.

The representative schedules resolve O4 at P3, O3 at P4, corrected O1 at P4, and O2 only as the P10 residual. The outcomes remain mutually exclusive because of their ordered priority and jointly exhaustive because of O2. No primary finding supports changing the probabilities.

Calculations are reproducible in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261109T213929Z-0dbd/workings/04-refute-recompute.ps1), SHA-256 `8C18DC602EB8C8C97008E2DA460B1BD561A29D12FEAC2C581272BBB8D971A588`.

All cited sources were retrieved or rechecked November 9, 2026 at 16:36 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | O1’s code allowed its first qualifying period at P2, contradicting the partition’s “beginning no earlier than P3.” Correct the gate to P3 and resolution from P3 to P4. | Confirmed | Yes | O1 **+$0.00 exact**; weighted **+$0.00** because cash flows and probability do not change. |
| R2 | Calculation error | O4 accumulated $108.5bn of realized ecosystem loss without removing it from other operating assets. Correct P10 other assets from $123.510bn to $15.010bn, invested capital from $171.254bn to $62.754bn, and operating equity from $114.536bn to $6.036bn. | Confirmed | Yes | O4 **+$0.00 exact**; weighted **+$0.00** because initial support cash was already deducted and the write-off is noncash. |
| R3 | Assumption | Broad cloud/OEM availability is not distribution control: Azure offers AMD, AWS offers Trainium/Inferentia, and Google Cloud offers TPUs. Reclassify it as a current result/head start while retaining qualification evidence under switching costs and efficient scale. | Confirmed | Yes | O1, O2, and O4 **+$0.00 exact**; weighted **+$0.00** because no standalone model input depended solely on this label. |
| R4 | Assumption | Weigh’s self-funding statements and owner-cash bands do not match the completed schedules. The model correctly applies policy \(L\) and its calculated margins supersede the shorthand ranges. | Confirmed | Yes | O1–O4 **+$0.00 exact**; weighted **+$0.00** because the DCF already used the corrected schedules. |
| R5 | Assumption | The valuation-date excess-asset balance cannot be established because Q3 cash generation, repurchases, investments, and other allocations were unpublished. Holding $133.783bn is an unresolved stub assumption. | Unresolved | No | Cannot compute amount or sign. Each net additional $1bn would add **+$0.04125** to O1–O4 and **+$0.04104** weighted; O5 remains $0. |
| R6 | Assumption | Deployment counts, non-GPU platform share, and C&N margin premiums are judgment arrays rather than variables generated from disclosed schedules. Future O1 classification requires actual disclosure. | Unresolved | No | Per-path values **$0.00**; weighted effect cannot be computed because any O1/O2 probability reallocation requires future product-layer disclosure. |
| R7 | Calculation error | The displayed weighted-value equation transcribed O3 as $50.1793 and O4 as $31.2858 instead of their exact calculated values. | Confirmed | No | O3 **−$0.004033 exact**; O4 **+$0.000779 exact**; weighted **−$0.000564 exact**. No cent-level change. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform compounds | $483.84367584 | **$483.84367584** |
| O2 Contested standard | $205.40315710 | **$205.40315710** |
| O3 Open-stack displacement | $50.17526662 | **$50.17526662** |
| O4 Financed overbuild | $31.28657879 | **$31.28657879** |
| O5 Solvency break | $0.00000000 | **$0.00000000** |
| Probability-weighted | $250.35840411 | **$250.35840411** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounds | 32.0% | **$483.84** |
| O2 | Contested standard | 41.0% | **$205.40** |
| O3 | Open-stack displacement | 16.0% | **$50.18** |
| O4 | Financed overbuild | 10.5% | **$31.29** |
| O5 | Solvency break | 0.5% | **$0.00** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 32.0% → 32.0% | $483.84 → $483.84 |
| R2 | O4 | 10.5% → 10.5% | $31.29 → $31.29 |
| R3 | O1 | 32.0% → 32.0% | $483.84 → $483.84 |
| R3 | O2 | 41.0% → 41.0% | $205.40 → $205.40 |
| R3 | O4 | 10.5% → 10.5% | $31.29 → $31.29 |
| R4 | O1 | 32.0% → 32.0% | $483.84 → $483.84 |
| R4 | O2 | 41.0% → 41.0% | $205.40 → $205.40 |
| R4 | O3 | 16.0% → 16.0% | $50.18 → $50.18 |
| R4 | O4 | 10.5% → 10.5% | $31.29 → $31.29 |