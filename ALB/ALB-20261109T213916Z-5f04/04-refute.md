# ALB refutation and corrections

The completed model contained five applied valuation errors. Correcting them raises the probability-weighted value from **$77.09 to $77.96 per share**. Outcomes and probabilities remain unchanged.

## Findings

1. **The hurdle rate used a Treasury observation that was not published.** On November 9, the newest Treasury table ended at November 6, whose 10-year yield was **4.86%**, not the modeled 4.88% “November 9” observation. With Damodaran’s October 1 ERP of 4.20%, corrected `r` is **9.0600%**. [Treasury, *Daily Treasury Par Yield Curve Rates*, November 6 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, homepage, October 1 ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

2. **The opening equity balance came from the prior quarter.** The model used $10,533.854, the June total-equity figure. September Albemarle shareholders’ equity was **$10,541.570**, excluding $278.459 of noncontrolling interests consistently with owner cash after minority claims. Correct invested capital is therefore **$11,076.923**, and `L` is **16.984428%**, not 16.996267%. [SEC, *Q3 2026 10-Q*, balance sheet and equity roll-forward, pp. 6–7](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

3. **Current deferred revenue was subtracted twice from working capital.** The model’s $502.603 opening NWC subtracted all accrued expenses and then separately subtracted $96.373 of current deferred revenue. The filing says that deferred revenue is already reported inside accrued expenses. Correct NWC is:

   `606.375 AR + 145.065 other receivables + 1,392.595 inventory − 684.046 third-party AP − 330.110 related-party AP − 530.903 accrued expenses = 598.976`.

   [SEC, *Q3 2026 10-Q*, balance sheet and Note 7, pp. 6 and 14–15](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

4. **The preferred dividend deduction was too small.** Two quarterly dividends remain after November 9: December 1, 2026 and March 1, 2027. The correct amount is:

   `2.299769 million preferred shares × $18.125 × 2 = $83.367 million`

   rather than $51 million. [SEC, *Q3 2026 10-Q*, Note 9, pp. 16–17](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

5. **O4 sold Specialties but retained its assets in the operating balance sheet.** Revenue disappeared after P3, yet all PP&E and other invested capital continued generating D&A and terminal reinvestment. The correction removes an estimated **$2,455.332 million** of P3 assets, based on 2025 Specialties assets of $2,067.191 scaled by modeled Specialties revenue. The allocation is $1,604.850 PP&E, $131.463 NWC, and $719.019 other assets. This is an estimate because segment operating liabilities are not fully disclosed. [SEC, *2025 10-K*, Note 25, segment assets and D&A tables, pp. 143–146](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

6. **O1’s project owner-cash test was asserted, not forecast explicitly.** Comparing O1 with the otherwise comparable O2 path produces incremental owner cash of $(36.318) in P4, then $306.818 in P5 and positive amounts in every later period. Thus the representative path does meet twelve positive months beginning in P5, but the missing calculation is now supplied.

7. **Greenbushes was misclassified as a structural moat.** Several principal mining tenements, including operating-area leases, expire December 27, 2026 unless renewed. Partner evidence says renewal is expected, but renewal was not issued or demonstrated by the valuation date. Under the policy, Greenbushes must be **time-boxed to the current tenement expiry, with renewal contingent**, rather than structural. [SEC, *Greenbushes 2025 Technical Report Summary*, §3, land-tenure table](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex961greenbushes2025trs.htm); [IGO, *Greenbushes CY25 Resources and Reserves*, tenement table and renewal statement](https://www.igo.com.au/site/pdf/d540636a-0924-4769-8efa-8616529286d2/Greenbushes-CY25-Resources-and-Reserves.pdf).

The Salar contract through January 1, 2044, JBC concession through 2058, and Magnolia leases remain valid moat classifications. The Greenbushes correction does not change the central DCF because the operating schedules already condition on continued resource access, and primary partner evidence says renewal is expected. Its downside cannot be isolated without owner cash by individual mine and tenement.

## Checks that held

### TTM baseline

The filing figures independently reproduce the earlier baseline:

| Line | Recalculation | Result |
|---|---:|---:|
| Revenue | 5,142.733 + 4,725.141 − 3,714.702 | **6,153.172** |
| Common net income | (677.378) + 970.747 − (221.512) | **514.881** |
| D&A | 658.678 + 482.010 − 494.968 | **645.720** |
| Capex | 589.801 + 250.781 − 434.416 | **406.166** |
| WC investment | (355.085) + 135.859 − (46.478) | **(172.748)** |
| SBC | 40.271 + 24.220 − 28.048 | **36.443** |
| Net borrowing | (454.665) + (1,291.593) − (13.309) | **(1,732.949)** |

Owner cash before unidentified reinvestment and borrowing remains:

`514.881 + 645.720 − 406.166 − (−172.748) = 927.183`.

After reported net borrowing it remains **$(805.766)**. Sources: [SEC, *2025 10-K*, consolidated statements, pp. 68–72](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm); [SEC, *Q3 2026 10-Q*, statements, pp. 4–8](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

### Outcomes and partition

- O5 also satisfies O3’s retreat test, but O5 is tested first; exclusivity holds.
- Selling control of Specialties qualifies O4 independently of the 25% asset/revenue threshold.
- O1’s corrected incremental owner cash is negative in P4 and positive from P5 through P10, so its success test holds.
- O2 remains the exhaustive residual.
- No omitted operating mechanism was found that cannot be assigned through the ordered tests.
- Probabilities still total **1.0000000000**. The Greenbushes renewal issue weakens an evidentiary description but does not show that renewal is unlikely, so it does not support changing a subjective probability.

### Arithmetic and balance sheets

The independent calculation reproduced the original values before corrections to within one cent. For every outcome and period it then rechecked:

- segment revenue addition;
- EBITDA less D&A equals EBIT;
- interest on opening debt;
- tax and common net income;
- the full owner-cash bridge;
- debt roll-forward;
- PP&E, NWC, other operating capital and total invested capital;
- repeated decimal discount factors;
- terminal reinvestment and net borrowing;
- terminal value and diluted per-share value.

No other arithmetic, timing, discount-factor, terminal-value, or probability-total error was reproduced.

## Corrected valuation

| Outcome | PV P1–P10 | PV terminal | Equity including excess assets | Corrected value |
|---|---:|---:|---:|---:|
| O1 Resource expansion | 6,600.823 | 8,837.633 | 16,784.454 | **$122.39** |
| O2 Core harvest | 4,676.525 | 4,194.885 | 10,217.409 | **$74.51** |
| O3 Conversion retreat | 919.624 | 1,306.797 | 3,572.421 | **$26.05** |
| O4 Portfolio transaction | 4,860.883 | 3,640.632 | 9,847.514 | **$71.81** |
| O5 Financial restructuring | (1,402.437) | — | (56.438) unfloored | **$0.00** |

O5’s unfloored value improves from $(0.8364) to approximately **$(0.4115) per share**, but the common-equity floor still binds.

## Unapplied challenges

- **Energy Storage’s 0.90 mix factor:** Q3 revenue divided by reported price and volume was approximately 99.8%, but management’s full-year price scenarios imply a lower aggregate realization after contracts and product mix. Because the modeled “price” is explicitly a reference price rather than realized price, the objection is unresolved and no correction is applied.
- **O4’s $2.6 billion receipt:** no core-segment sale has been announced, so the 15.211% transaction haircut is necessarily a judgment. Each $100 million change in the P3 receipt changes O4 by approximately **$0.56 per share** and weighted value by **$0.05**. Evidence does not establish a different central receipt.
- **Post-balance-sheet stub:** holding September 30 cash and debt unchanged through November 9 is imprecise but disclosed. No filed data establish the intervening cash flows, so no replacement amount is supportable.
- **Finite resource rights in the perpetuity:** Salar ends in 2044 and JBC in 2058. Magnolia and potentially renewed Greenbushes remain, but the model does not disclose enough segment-level owner cash to calculate a defensible post-expiry step-down.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The newest Treasury observation published by the valuation time was November 6 at 4.86%, not an unpublished November 9 value of 4.88%. Correct `r` is 9.06%. | Confirmed | Yes | O1 **+$0.36**; O2 **+$0.18**; O3 **+$0.05**; O4 **+$0.13**; O5 $0 after floor; weighted **+$0.20**, exact |
| R2 | Calculation error | Opening equity used the June $10,533.854 balance instead of September Albemarle equity of $10,541.570. Correct `L` is 16.984428%. | Confirmed | Yes | O1 **−$0.01**; O2 **−$0.01**; O3 **−$0.01**; O4 **−$0.01**; O5 $0; weighted **−$0.01**, exact after rounding |
| R3 | Calculation error | $96.373 of current deferred revenue was subtracted separately despite already being included in accrued expenses. Correct NWC is $598.976. | Confirmed | Yes | O1 **+$0.70**; O2 **+$0.70**; O3 **+$0.65**; O4 **+$0.71**; O5 $0 reported, +$0.64 unfloored; weighted **+$0.68**, exact after rounding |
| R4 | Calculation error | P1 deducted $51 of preferred dividends, but two $41.683 quarterly payments remain, totaling $83.367. | Confirmed | Yes | O1–O4 **−$0.22 each**; O5 $0 reported, −$0.22 unfloored; weighted **−$0.21**, exact after rounding |
| R5 | Calculation error | O4 removed Specialties revenue but retained the sold segment’s PP&E and other invested capital. Corrected using disclosed segment assets, revenue and D&A. | Confirmed | Yes | O4 **+$2.75 estimate**; other outcomes $0; weighted **+$0.22 estimate** |
| R6 | Calculation error | O1 set its positive-project-cash flag without forecasting project cash. Incremental O1 less O2 cash is negative in P4 and positive from P5 onward. Add the observable calculation. | Confirmed | Yes | O1 **$0.00**; weighted **$0.00**, exact |
| R7 | Assumption | Greenbushes was called structural although principal issued tenements expire in December 2026. Reclassify as time-boxed pending renewal. | Confirmed | Yes, classification | Cannot compute from disclosed data; cash flow is not separated by tenement. Central value unchanged conditional on renewal |
| R8 | Assumption | The 0.90 Energy Storage mix factor is below Q3’s approximately 99.8% realization but may reflect a benchmark rather than realized-price definition. | Unresolved | No | Cannot isolate without redefining the price paths; no weighted value computed |
| R9 | Assumption | O4’s $2.6 billion receipt and 15.211% haircut lack a signed transaction or primary bid evidence. | Unresolved | No | ±$0.56 for O4 and ±$0.05 weighted per ±$100 million receipt; not included in corrected value |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Resource expansion | $121.56 | **$122.39** |
| O2 Core harvest | $73.86 | **$74.51** |
| O3 Conversion retreat | $25.57 | **$26.05** |
| O4 Portfolio transaction | $68.44 | **$71.81** |
| O5 Financial restructuring | $0.00 | **$0.00** |
| **Probability-weighted** | **$77.09** | **$77.96** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Resource expansion | 29% | **$122.39** |
| O2 | Core harvest | 43% | **$74.51** |
| O3 | Conversion retreat | 18% | **$26.05** |
| O4 | Portfolio transaction | 8% | **$71.81** |
| O5 | Financial restructuring | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$77.96** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 29% → 29% | $121.56 → $121.92 |
| R1 | O2 | 43% → 43% | $73.86 → $74.03 |
| R1 | O3 | 18% → 18% | $25.57 → $25.62 |
| R1 | O4 | 8% → 8% | $68.44 → $68.57 |
| R1 | O5 | 2% → 2% | $0.00 → $0.00 |
| R2 | O1 | 29% → 29% | $121.92 → $121.91 |
| R2 | O2 | 43% → 43% | $74.03 → $74.02 |
| R2 | O3 | 18% → 18% | $25.62 → $25.62 |
| R2 | O4 | 8% → 8% | $68.57 → $68.56 |
| R2 | O5 | 2% → 2% | $0.00 → $0.00 |
| R3 | O1 | 29% → 29% | $121.91 → $122.61 |
| R3 | O2 | 43% → 43% | $74.02 → $74.72 |
| R3 | O3 | 18% → 18% | $25.62 → $26.27 |
| R3 | O4 | 8% → 8% | $68.56 → $69.27 |
| R3 | O5 | 2% → 2% | $0.00 → $0.00 |
| R4 | O1 | 29% → 29% | $122.61 → $122.39 |
| R4 | O2 | 43% → 43% | $74.72 → $74.51 |
| R4 | O3 | 18% → 18% | $26.27 → $26.05 |
| R4 | O4 | 8% → 8% | $69.27 → $69.05 |
| R4 | O5 | 2% → 2% | $0.00 → $0.00 |
| R5 | O4 | 8% → 8% | $69.05 → $71.81 |
| R6 | O1 | 29% → 29% | $122.39 → $122.39 |
| R7 | O1 | 29% → 29% | $122.39 → $122.39 central; renewal downside unresolved |