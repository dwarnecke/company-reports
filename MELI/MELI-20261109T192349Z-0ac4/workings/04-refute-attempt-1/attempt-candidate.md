# MercadoLibre, Inc. (MELI) — Refute stage

The earlier model contains one material cash-flow error. It deducted credit write-offs as fresh reinvestment even though net income already includes the credit-loss provision and the modeled loan asset was already net of its allowance. Correcting that error raises the probability-weighted scenario value from **$1,893.13 to $2,799.93 per share**.

The correction does not change any operating outcome, partition assignment, or probability. It changes every outcome’s owner-cash bridge, financing path, terminal value, and per-share value.

All amounts are USD millions except per-share figures. Sourced facts, derived amounts, and judgments are identified below.

## Findings

### R1 — Credit losses were deducted twice

This is a confirmed calculation error.

The reported model used:

\[
\text{owner credit reinvestment}
=
\Delta\text{net loans}
+\text{write-offs}
-\Delta\text{linked funding}.
\]

But net loans already equal gross loans less the loss allowance, and net income already includes the provision for doubtful accounts. Deducting write-offs again counts the expected credit loss twice.

The corrected forecast bridge is:

\[
\boxed{
\text{owner credit reinvestment}
=
\Delta\text{net loans}
-\Delta\text{linked funding}
}
\]

This is equivalent to adding the noncash provision back and deducting gross loan cash deployment when the allowance roll-forward reconciles.

The filing’s cash-flow statement confirms the required treatment: it adds back the $3.862 billion 9M 2026 provision before deducting $6.212 billion of loan cash deployment. The allowance note separately rolls provision, currency translation, and write-offs. [Q3 2026 10-Q, cash-flow statement pp. 5–6 and Note 4 pp. 13–15](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm). FY2025 reports the same structure, including $3.091 billion of provision and $6.659 billion of loan cash deployment. [2025 10-K, cash-flow statement, MD&A and loan note](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).

This error also caused the earlier analysis to state incorrectly that TTM owner cash was negative $3.220 billion.

### Corrected TTM baseline

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 28,893 | 29,764 | 20,134 | **38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Ordinary WC investment | 602 | 1,472 | 550 | **1,524** |
| Loan cash deployment | 6,659 | 6,212 | 4,586 | **8,285** |
| Provision already expensed in NI | 3,091 | 3,862 | 2,108 | **4,845** |
| **Net loan reinvestment** | — | — | — | **3,440** |
| Net borrowing | 2,962 | 3,860 | 1,563 | **5,259** |

Derived corrected owner cash:

\[
1{,}890+1{,}082-1{,}642-1{,}524-3{,}440+5{,}259
=\boxed{1{,}625}.
\]

Thus TTM owner cash was **positive $1.625 billion**, not negative $3.220 billion. Revenue, NI, D&A, capex, WC, loan cash deployment, provision, and borrowing inputs are sourced facts; TTM figures and the bridge are derived.

The five-year revenue and margin history otherwise re-sums to the filed statements. The recast FY2023 revenue of $15.107 billion is supported by the FY2024 comparative presentation; the originally filed FY2023 figure was $14.473 billion. [2024 10-K, consolidated statements and recast comparative table](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000007/meli-20241231.htm). FY2021–22 figures also reconcile to their filed statements. [2022 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959023000007/meli-20221231.htm), [2021 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000156276222000049/meli-20211231x10k.htm).

### R2 — The elapsed 39-day stub omitted owner cash

The model rolled capex, D&A, WC, loans, funding, and debt from September 30 through November 8, but it did not roll the owner cash generated over those 39 days into excess assets.

Using the latest-quarter annualized run rate is an estimate, not a reported post-quarter result:

| Stub item | Earlier model | Corrected estimate |
|---|---:|---:|
| Net investment | 994.107 | 554.601 |
| Core borrowing | 738.277 | 411.877 |
| Owner cash rolled into valuation date | 0 | **48.749** |
| Valuation-date excess assets | 5,126.000 | **5,174.749** |
| Opening core financial debt | 6,645.277 | **6,318.877** |

The estimate uses Q3 net income of $448 million, D&A of $306 million, capex of $503 million, and the corrected net-loan bridge over 39/365 of a year. [Q3 shareholder letter, financial and operating table p. 6](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm).

Its effect is only **+$0.96 per share**, but it corrects the timing treatment.

### R3 — Provision, allowance, and stated write-off paths did not reconcile

The model independently specified:

- provision as a percentage of credit revenue;
- ending allowance as a percentage of gross loans; and
- write-offs as a percentage of opening gross loans.

Those three inputs require an unmodeled allowance adjustment:

\[
\text{other allowance movement}
=
A_t-A_{t-1}-P_t+W_t.
\]

In the terminal year, that unexplained movement was negative $3.306 billion in O2, $1.618 billion in O3, $1.974 billion in O4, and $6.813 billion in O5. This is much larger than the actual 9M 2026 $92 million currency-translation adjustment in the filed allowance roll-forward.

The corrected valuation therefore no longer treats the independently assumed write-off rate as an additional cash-flow deduction. Write-offs become an allowance-reconciliation diagnostic. With no separate FX or loan-sale adjustment, terminal implied write-off rates are:

| Outcome | Stated rate | Reconciliation-implied rate |
|---|---:|---:|
| O2 | 20.00% | 59.40% |
| O3 | 18.00% | 24.26% |
| O4 | 15.00% | 17.99% |
| O5 | 8.00% | 14.31% |

This changes assumption A7 but has no additional value effect after R1.

### R4 — Proprietary credit data is outcome-dependent, not presently structural

The filing confirms MELI has proprietary repayment and transaction observations, but it also says ecosystem transaction volume receives a lower weight in the credit models than payment history and external indicators. At the same time, the allowance ratio and provision burden rose during 9M 2026. [Q3 2026 10-Q, Note 4, credit-risk model discussion pp. 14–16](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

Therefore:

- the data asset and access barrier exist now;
- the claimed benefit—durably superior credit selection—is not established across outcomes;
- its durability class changes from **structural** to **outcome-dependent**, applying in O4/O5 only if underwriting outcomes substantiate the benefit.

This reclassification does not change a forecast because the favorable benefit was already confined to the adaptive/flywheel paths. The remaining marketplace-network, installed-logistics, brand, and issued-regulatory-position classifications withstand review.

### R5 — Excess-asset income may be counted twice

The filing says Fintech “financial services and income” includes interest earned on cash and investments, including investments required for Mercado Pago activities. It separately reports $111 million of 9M 2026 government-security fair-value changes and interest inside operating revenue. [Q3 2026 10-Q, revenue Note and fair-value disclosure](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

The model adds $5.126 billion of excess assets but does not explicitly remove any operating income earned by those assets. The filing does not allocate investment income between:

- excess assets;
- regulatory and customer-fund balances;
- securitization balances; and
- operating liquidity.

Consequently, this remains unresolved and is not applied. A screening calculation assuming every excess dollar earns the 4.86% Treasury yield gives an estimated downside of:

| O1 | O2 | O3 | O4 | O5 | Weighted |
|---:|---:|---:|---:|---:|---:|
| $(6.42) | $(39.23) | $(38.70) | $(39.49) | $(39.49) | **$(38.66)** |

This is an estimate, not a bound, because the necessary income allocation is unavailable.

### R6 — The partition remains valid, but one overlap explanation was wrong

O2 is irreversible once its two-consecutive-endpoint test passes. It can therefore remain O2 even if credit later recovers enough to satisfy an O5 mechanism. The earlier statement that O2 inherently precludes O5’s healthy-credit condition was too strong.

The ordered rule nevertheless resolves the overlap: O2 is tested before O5. The partition remains mutually exclusive and jointly exhaustive.

Corrected assignments remain:

| Outcome | First decisive test | Final assignment |
|---|---|---|
| O1 | Distress event at P3 | O1 |
| O2 | Two consecutive credit endpoints completed at P3 | O2 |
| O3 | Two erosion endpoints completed at P2 | O3 |
| O4 | No earlier condition and O5 not completed | O4 residual at P10 |
| O5 | Positive test completed at P7, no override through P10 | O5 |

No omitted future was found because O4 retains every residual future.

## Checks that held

### Rate and probability

The common hurdle remains correct:

\[
r=4.86\%+4.41\%=\boxed{9.2700\%}.
\]

The 4.86% input is the November 6, 2026 nominal 10-year Treasury par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 6 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

The 4.41% ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [Damodaran, Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The probabilities sum exactly to 1.000000000000. No probability changes:

- O1 2%
- O2 14%
- O3 17%
- O4 43%
- O5 24%

O1’s rationale must no longer cite negative TTM owner cash. Its 2% tail weight remains a subjective judgment supported instead by the large credit book, short-duration local financing, refinancing exposure, and the severity of a qualifying default path; eligible liquidity, secured funding, and recent bond access remain contrary evidence.

### Period 1

There is still no quantitative company revenue or earnings guidance. The operating inputs and run-rate comparisons remain unchanged by the correction:

| Outcome | Revenue | Operating margin | Capex | D&A | Tax assumption |
|---|---:|---:|---:|---:|---:|
| Q3 annualized run rate | 43,000.0 | 6.29% | 2,012.0 | 1,224.0 | 25.46% |
| O1 | 38,186.8 | 0.00% | 1,718.4 | 1,069.2 | 25.5% |
| O2 | 44,275.6 | 2.50% | 1,992.4 | 1,239.7 | 26.0% |
| O3 | 41,945.4 | 5.00% | 1,761.7 | 1,174.5 | 27.0% |
| O4 | 46,537.6 | 6.50% | 2,233.8 | 1,303.1 | 25.5% |
| O5 | 51,005.3 | 6.50% | 2,703.3 | 1,428.1 | 25.5% |

The earlier explanations for the greater-than-10% deviations still apply. The correction affects credit reinvestment, debt, interest, NI, and owner cash—not revenue, EBIT, capex, D&A, or tax rates.

### Arithmetic and balance checks

The independent rebuild reproduced all five earlier per-share values to six decimals before applying corrections. It also confirmed:

- repeated-decimal discount factors;
- period lengths of 53/365 plus 312/365 = 365/365;
- every operating-IC identity;
- every `net borrowing = L × net investment` calculation;
- the terminal discounting convention;
- the common share count of 50.696921 million;
- the probability total.

The “operating balance sheet” balances to its stated IC identity. It is not a full consolidated balance sheet, so it cannot independently demonstrate assets equal liabilities plus equity for omitted cash, customer funds, settlement balances, taxes, and other liabilities.

## Corrected annual owner-cash schedules

Revenue, EBIT, capex, D&A, WC, loan-growth, allowance, funding-share, and partition inputs remain those in the Model stage. The rows below contain the changed bridge items.

### O1 — Financial distress

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | (631.9) | 1,650.2 | 0.0 | **(2,209.3)** | 6,318.9 |
| 2 | (3,780.0) | (751.7) | 0.0 | **(2,104.9)** | 6,318.9 |

The P3 common recovery remains zero. Current excess assets less discounted pre-event owner contributions produce $27.42 per share under the policy’s separate excess-asset treatment.

### O2 — Credit fracture

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 468.4 | 1,572.0 | 1,840.1 | (169.2) | 8,159.0 |
| 2 | (1,677.0) | (1,790.5) | (907.5) | (1,362.5) | 7,251.5 |
| 3 | (2,688.3) | (1,723.4) | (1,346.5) | (2,221.7) | 5,905.0 |
| 4 | 705.1 | (995.1) | (789.5) | 978.7 | 5,115.5 |
| 5 | 894.7 | (244.0) | 27.1 | 885.3 | 5,142.6 |
| 6 | 2,396.1 | 11.7 | 406.5 | 2,255.2 | 5,549.2 |
| 7 | 3,599.7 | 92.9 | 454.0 | 3,442.4 | 6,003.1 |
| 8 | 4,375.2 | 119.5 | 452.3 | 4,218.4 | 6,455.4 |
| 9 | 5,169.3 | 68.9 | 380.5 | 5,037.4 | 6,835.9 |
| 10 | 5,627.0 | 145.6 | 370.0 | **5,498.9** | 7,205.8 |

### O3 — Ecosystem erosion

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 1,231.2 | 948.2 | 1,022.8 | 876.7 | 7,341.7 |
| 2 | 1,063.0 | 473.5 | 867.5 | 762.4 | 8,209.2 |
| 3 | 897.0 | 432.7 | 648.2 | 672.3 | 8,857.4 |
| 4 | 1,082.9 | 316.8 | 397.4 | 945.2 | 9,254.8 |
| 5 | 1,260.2 | 117.7 | 183.1 | 1,196.7 | 9,437.9 |
| 6 | 1,477.1 | 287.1 | 321.9 | 1,365.6 | 9,759.8 |
| 7 | 2,391.3 | 382.8 | 394.1 | 2,254.7 | 10,153.9 |
| 8 | 2,655.4 | 270.7 | 364.1 | 2,529.2 | 10,518.1 |
| 9 | 2,920.4 | 278.8 | 356.9 | 2,796.7 | 10,874.9 |
| 10 | 3,208.9 | 239.3 | 341.9 | **3,090.4** | 11,216.8 |

### O4 — Adaptive platform

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 1,978.2 | 1,278.3 | 1,955.8 | 1,300.5 | 8,274.7 |
| 2 | 2,851.4 | 1,268.9 | 2,450.4 | 2,002.3 | 10,725.1 |
| 3 | 3,327.8 | 1,273.8 | 2,289.2 | 2,534.5 | 13,014.3 |
| 4 | 5,563.9 | 1,356.9 | 2,158.0 | 4,816.1 | 15,172.3 |
| 5 | 6,827.2 | 1,176.6 | 1,783.0 | 6,209.4 | 16,955.3 |
| 6 | 8,224.1 | 952.2 | 1,500.3 | 7,704.2 | 18,455.6 |
| 7 | 10,170.6 | 1,166.6 | 1,512.6 | 9,646.4 | 19,968.2 |
| 8 | 10,802.7 | 1,121.4 | 1,338.3 | 10,339.0 | 21,306.6 |
| 9 | 11,800.1 | 1,049.5 | 1,211.3 | 11,380.4 | 22,517.8 |
| 10 | 12,323.2 | 835.4 | 1,015.0 | **11,971.5** | 23,532.9 |

### O5 — Flywheel compounding

| P | Net income | Net credit reinvestment | Net borrowing | Owner cash | Ending core debt |
|---:|---:|---:|---:|---:|---:|
| 1 | 2,194.5 | 2,137.6 | 3,247.9 | 1,069.1 | 9,566.8 |
| 2 | 3,420.8 | 2,022.1 | 3,603.3 | 2,172.2 | 13,170.1 |
| 3 | 4,163.6 | 2,072.3 | 3,598.8 | 2,916.5 | 16,768.8 |
| 4 | 9,229.6 | 1,599.8 | 2,944.4 | 8,209.3 | 19,713.3 |
| 5 | 15,137.6 | 1,676.1 | 2,751.9 | 14,184.0 | 22,465.2 |
| 6 | 17,131.7 | 1,249.1 | 2,170.0 | 16,379.8 | 24,635.2 |
| 7 | 19,327.5 | 1,461.4 | 2,260.7 | 18,544.1 | 26,895.9 |
| 8 | 21,466.2 | 1,206.0 | 1,735.6 | 20,864.8 | 28,631.5 |
| 9 | 22,810.3 | 876.9 | 1,282.3 | 22,366.0 | 29,913.7 |
| 10 | 23,971.7 | 1,222.0 | 1,472.3 | **23,461.6** | 31,386.0 |

Corrected P1/P7/P10 owner-cash margins are:

| Outcome | P1 | P7 | P10 |
|---|---:|---:|---:|
| O1 | (5.79%) | N/A | N/A |
| O2 | (0.38%) | 5.24% | 7.21% |
| O3 | 2.09% | 4.69% | 5.83% |
| O4 | 2.79% | 9.56% | 10.06% |
| O5 | 2.10% | 12.87% | 13.48% |

## Corrected terminal schedules

| Outcome | Revenue | NI | D&A | Capex | WC | Credit reinvest. | Net borrow. | Owner cash | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O2 | 78,515.6 | 5,788.7 | 2,198.4 | 2,355.5 | 182.9 | 99.7 | 326.5 | **5,675.6** | 37,302.1 |
| O3 | 54,291.7 | 3,286.1 | 1,683.0 | 1,737.3 | 132.4 | 245.3 | 320.8 | **3,174.9** | 19,325.8 |
| O4 | 123,819.0 | 12,811.2 | 4,333.7 | 4,457.5 | 381.0 | 701.8 | 896.1 | **12,500.7** | 97,749.1 |
| O5 | 181,812.8 | 25,045.0 | 6,727.1 | 6,908.9 | 548.0 | 971.5 | 1,263.5 | **24,607.1** | 212,585.4 |

| Outcome | \(g\) | Reinvestment/NOPAT | Cash RONIC | BS RONIC | \(r\) |
|---|---:|---:|---:|---:|---:|
| O2 | 3.00% | 7.21% | 41.63% | 40.42% | 9.27% |
| O3 | 2.50% | 11.47% | 21.79% | 21.26% | 9.27% |
| O4 | 4.00% | 8.72% | 45.87% | 44.11% | 9.27% |
| O5 | 4.50% | 6.44% | 69.86% | 66.85% | 9.27% |

These terminal returns are derived, not company guidance or measured business-line ROICs. O2 retains the commerce network and logistics barrier despite credit failure. O4/O5 retain the marketplace, logistics, brand, and—in those outcomes—data benefits. O3’s excess return relies on a residual, weakened network/brand/regulatory position; primary evidence cannot quantify that return, so it remains an unresolved terminal assumption rather than a sourced fact.

## Corrected valuation and sensitivities

| Outcome | PV P1–P10/pre-event | PV terminal | Excess assets | Corrected value | Net borrowing = 0 | \(r-100\) bp | \(r+100\) bp | P8 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (3,784.7) | — | 5,174.7 | **$27.42** | $27.42 | $26.40 | $28.41 | N/M |
| O2 | 8,041.5 | 37,302.1 | 5,174.7 | **996.48** | 953.10 | 1,235.24 | 826.43 | 1,777.17 |
| O3 | 9,179.2 | 19,325.8 | 5,174.7 | **664.34** | 596.71 | 784.26 | 576.38 | 677.76 |
| O4 | 37,031.3 | 97,749.1 | 5,174.7 | **2,760.62** | 2,551.40 | 3,487.03 | 2,269.72 | 5,411.73 |
| O5 | 69,495.2 | 212,585.4 | 5,174.7 | **5,666.13** | 5,362.38 | 7,378.88 | 4,554.76 | 19,048.54 |

The corrected values are materially less dependent on core net borrowing. Earlier P10 core debt of $36.8–84.9 billion was largely an artifact of financing the duplicated write-off reinvestment. Corrected P10 core debt is $7.2 billion in O2, $11.2 billion in O3, $23.5 billion in O4, and $31.4 billion in O5.

The P8-ratio sensitivities remain mechanical, not proposed values. O5 remains exceptionally sensitive because 8.12% P8 growth approaches the 9.27% hurdle.

## Unresolved limitations

- The $3.0 billion minimum operating-liquidity reserve remains a judgment.
- The filing reports $4.162 billion of cash and $6.902 billion of available cash plus unrestricted short-term investments. The Research-stage component presentation of $4.010 billion cash, $2.740 billion short-term investments, and $1.376 billion long-term investments cannot be reproduced exactly from Note 3, although its $8.126 billion total is close to a reasonable exclusion-based reconstruction. [Q3 2026 10-Q, Note 3 pp. 11–13 and liquidity MD&A](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).
- Evidence supports current access to an $800 million revolver, the new facility, securitizations, deposit certificates, and public notes, but does not establish lender appetite for every absolute debt balance generated by constant \(L\). The prescribed policy nevertheless requires current \(L\) absent outcome-specific contrary evidence.
- Fintech revenue includes investment income that cannot be allocated between operating and excess assets.
- Full allowance reconciliation would require future FX, loan-sale, off-balance-sheet commitment, and provision data not disclosed today.
- There was no filing published after the November 9, 2026 valuation date because the refute review occurred on that date.

The complete independent calculation is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261109T192349Z-0ac4/workings/04-refute-audit.ps1). Calculations use PowerShell decimal arithmetic and repeated decimal discount factors. Sources were retrieved or rechecked November 9, 2026 at 14:53 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | NI already included CECL provision and net loans already included the allowance, but write-offs were deducted again as reinvestment. Filing cash flows add provision before deducting loan deployment. Replace \(\Delta NL+W-\Delta F\) with \(\Delta NL-\Delta F\). | Confirmed | Yes | O1 **+$26.46**; O2 **+$498.38**; O3 **+$581.69**; O4 **+$1,099.52**; O5 **+$1,099.41**; weighted **+$905.84**, exact within model |
| R2 | Calculation error | The 39-day balance-sheet stub rolled investment and borrowing but omitted estimated owner cash. Q3 annualized inputs imply $48.749m. | Confirmed | Yes | **+$0.96** each outcome and weighted, estimate |
| R3 | Assumption | Provision, allowance, and stated write-off paths require unexplained multi-billion-dollar allowance movements. Remove write-offs as a separate valuation deduction and use them only as reconciliation diagnostics. | Confirmed | Yes | $0 incremental after R1 for every outcome and weighted |
| R4 | Assumption | Proprietary transaction/repayment data exists, but the filing says ecosystem transaction volume has lower model weight and current credit quality deteriorated. Reclassify structural to outcome-dependent in O4/O5. | Partly confirmed | Yes | $0 for every outcome and weighted; classification change only |
| R5 | Assumption | Fintech revenue includes interest on cash/investments, while excess assets are also added. Allocation to excess assets is unavailable. | Unresolved | No | Screening estimate: O1 **−$6.42**; O2 **−$39.23**; O3 **−$38.70**; O4/O5 **−$39.49**; weighted **−$38.66** |
| R6 | Assumption | O2 can recover enough to meet later O5 metrics; its precedence, rather than logical incompatibility, resolves the overlap. | Confirmed | Yes | $0 for all outcomes and weighted |
| R7 | Outside discrepancy | Research’s eligible-liquidity components do not match Note 3’s $4.162bn cash and $6.902bn available cash plus short-term investments; eligibility of some long-term balances remains unclear. | Unresolved | No | Cannot compute without jurisdictional and restriction data |
| R8 | Assumption | Constant \(L\) is policy-compliant, but existing facilities and notes do not prove lender support for every future absolute debt balance. | Unresolved | No | Cannot compute without a sourced alternative lender-share path |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Financial distress | $0.00 | **$27.42** |
| O2 Credit fracture | 497.13 | **996.48** |
| O3 Ecosystem erosion | 81.68 | **664.34** |
| O4 Adaptive platform | 1,660.14 | **2,760.62** |
| O5 Flywheel compounding | 4,565.76 | **5,666.13** |
| **Probability-weighted** | **$1,893.13** | **$2,799.93** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Financial distress | 2% | **$27.42** |
| O2 | Credit fracture | 14% | **$996.48** |
| O3 | Ecosystem erosion | 17% | **$664.34** |
| O4 | Adaptive platform | 43% | **$2,760.62** |
| O5 | Flywheel compounding | 24% | **$5,666.13** |
|  | **Probability-weighted scenario value** | **100%** | **$2,799.93** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 2% → 2% | $0.00 → $26.46 |
| R1 | O2 | 14% → 14% | $497.13 → $995.52 |
| R1 | O3 | 17% → 17% | $81.68 → $663.37 |
| R1 | O4 | 43% → 43% | $1,660.14 → $2,759.66 |
| R1 | O5 | 24% → 24% | $4,565.76 → $5,665.17 |
| R1 | Weighted | 100% → 100% | $1,893.13 → $2,798.97 |
| R2 | O1 | 2% → 2% | $26.46 → $27.42 |
| R2 | O2 | 14% → 14% | $995.52 → $996.48 |
| R2 | O3 | 17% → 17% | $663.37 → $664.34 |
| R2 | O4 | 43% → 43% | $2,759.66 → $2,760.62 |
| R2 | O5 | 24% → 24% | $5,665.17 → $5,666.13 |
| R2 | Weighted | 100% → 100% | $2,798.97 → **$2,799.93** |