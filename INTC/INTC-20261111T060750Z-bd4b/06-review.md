No review-stage errors were found. All prior corrections reproduce, the partition remains exclusive and exhaustive, and the final weighted fair value is unchanged at **$20.84 per share**.

Figures are labeled **S** sourced fact, **D** derived calculation, or **J** judgment. Sources were re-opened on 2026-11-11 at 01:36 CST.

## Applied-finding verification

| Finding | Verification | Result |
|---|---|---|
| R1—share count | **S:** Intel expects a Q4 fully diluted share count of 5.44 billion, including a full quarter of the August equity issuance. [Intel, Q3 2026 prepared remarks, p. 6](https://d1io3yog0oux5.cloudfront.net/_47986fe477a6ac84fe34efbcbf38dd13/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf). | Confirmed. Dividing each outcome’s unchanged equity value by 5,440 million instead of 5,378 million reproduces every corrected value and the weighted **−$0.24** effect. |
| R2—finance-lease cash outflow | **S:** Finance-lease payments were $105 million in FY2025 and $951 million/$103 million for 9M2026/9M2025. [Intel 2025 Form 10-K, MD&A adjusted-free-cash-flow reconciliation, pp. 29–30](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm); [Intel Q3 2026 Form 10-Q, cash-flow statement, p. 6](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). | Confirmed. **D:** TTM payments = 105 + 951 − 103 = **$953 million**; mechanical TTM owner cash changes from −$12,896 million to **−$13,849 million**. No outcome value was changed because the future lease schedule remains unavailable. |
| R3—period dates | **D:** Period ends were recalculated directly from the 2026-11-11 valuation date. | Confirmed. P1 is 2027-11-11 and P10 is 2036-11-11. Discount exponents were already correct, so the value effect remains $0. |
| R4—generic IP moat | **S:** Intel says products are often obsolete before related patents expire, protection can be difficult, and the business is not significantly dependent on any single IP right. [Intel 2025 Form 10-K, Business—Intellectual Property, p. 14](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm). | Confirmed. No modeled excess return relied on a generic aggregate-IP moat; value effect remains $0. |
| C2—substrate commitments | **S:** Two substrate agreements require an estimated $5.3–$6.1 billion, with approximately $3.3 billion expected by the end of 2027. [Intel Q3 2026 Form 10-Q, Note 14, p. 24 and MD&A—Funding Requirements, p. 43](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). | Confirmed as an assumption-register limitation. Timing, accounting classification and release against future supply remain insufficient to compute a defensible outcome effect. |

## Recomputed changed valuation schedules

R1 changed only the per-share denominator. The operating cash-flow, terminal-value and equity schedules did not change. USD millions except shares and per-share values.

| ID | PV owner cash | PV terminal | Excess assets | Equity value | Shares before | Shares after | Value before | Value after | Effect |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 11,877.98 | 84,205.58 | 52,803.00 | 148,886.56 | 5,378 | 5,440 | $27.68 | $27.37 | −$0.32 |
| O2 | 22,415.91 | 41,145.84 | 52,803.00 | 116,364.74 | 5,378 | 5,440 | $21.64 | $21.39 | −$0.25 |
| O3 | 27,891.87 | 59,743.15 | 52,803.00 | 140,438.02 | 5,378 | 5,440 | $26.11 | $25.82 | −$0.30 |
| O4 | −23,563.40 | −2,580.07 | 52,803.00 | 26,659.53 | 5,378 | 5,440 | $4.96 | $4.90 | −$0.06 |
| O5 | −25,520.09 | — | 52,803.00 | 27,282.91 | 5,378 | 5,440 | $5.07 | $5.02 | −$0.06 |

Each operating balance sheet balances to the calculation precision used. The recomputation is preserved in [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/INTC/INTC-20261111T060750Z-bd4b/workings/06-review-check.ps1).

## Partition and final-data checks

The ordered assignment remains:

1. A qualifying restructuring or recovery process assigns the path to O5.
2. Otherwise, qualifying deconsolidation or capital-risk transfer assigns it to O3.
3. Otherwise, satisfaction of the external-foundry scale and profitability tests assigns it to O1.
4. Otherwise, satisfaction of the product-led IDM tests assigns it to O2.
5. Every remaining future assigns to residual O4.

First-match ordering eliminates pairwise overlap; O4 makes the set exhaustive. Cross-cutting shocks are assigned according to the operating condition they ultimately produce. The representative schedules map O1→O1, O2→O2, O3→O3, O4→O4 and O5→O5.

**D:** Probabilities sum to exactly 1.00. The full-precision calculation is:

\[
\sum p_iV_i=20.8377620581743397
\]

Using the displayed two-decimal outcome values gives 20.8386. Both round to **$20.84**.

The final JSON was parsed with PowerShell. It contains five unique IDs, numeric probabilities and values, probabilities totaling 1.00, and entries matching the outcome table. No Review change log is required because no outcome, probability or value changed in this stage.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Foundry platform | 0.32 | $27.37 |
| O2 | Product-led IDM | 0.34 | $21.39 |
| O3 | Strategic separation | 0.15 | $25.82 |
| O4 | Integrated erosion | 0.16 | $4.90 |
| O5 | Financial restructuring | 0.03 | $5.02 |

**Weighted fair value: $20.84 per share**

**Ledger:** No rows. No arithmetic, transcription, formula, source-support, partition, or data-contract error required a Review-stage correction, and no larger unsupported problem was identified for deferral.

```json
[
  {"id":"O1","name":"Foundry platform","description":"Intel retains control while external designs on Intel 18A-P and Intel 14A reach volume, absorb fabrication costs, and make Foundry profitable.","probability":0.32,"fair_value":27.37},
  {"id":"O2","name":"Product-led IDM","description":"Intel keeps manufacturing mainly for its own products, limits unsupported nodes, and restores owner cash through product profit and lower capital intensity.","probability":0.34,"fair_value":21.39},
  {"id":"O3","name":"Strategic separation","description":"Intel deconsolidates manufacturing assets or transfers their capital risk to a joint venture, leaving the retained products business fab-light after transition.","probability":0.15,"fair_value":25.82},
  {"id":"O4","name":"Integrated erosion","description":"Intel retains Foundry but fails to achieve external scale while product volume and margin erode, with asset sales and capital raising avoiding formal restructuring.","probability":0.16,"fair_value":4.90},
  {"id":"O5","name":"Financial restructuring","description":"Operating losses and capital needs exhaust ordinary funding and trigger restructuring, liquidation, or another qualifying common-equity recovery process.","probability":0.03,"fair_value":5.02}
]
```