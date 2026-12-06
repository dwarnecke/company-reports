# Review

The corrected model recomputes without arithmetic, timing, discounting, terminal-value, balance-sheet, or table/JSON errors. No schedules or reported fair values require correction. One larger assumption issue remains unchanged: the loss-tax evidence supports 2026, not its extrapolation through all ten forecast periods.

Valuation date: **2026-11-09**. Schedule units are USD billions except ratios and per-share values. Constants retained were `r = 9.29%`, diluted shares of **616,370,916**, excess assets of **$3.539 billion**, and corrected financing share `L = 95.9374060%`.

## Independent recomputation

All four model states reproduced from the driver arrays:

| State | O1 | O2 | O3 | O4 | O5 | Weighted value |
|---|---:|---:|---:|---:|---:|---:|
| Before refute | $56.943485 | $9.817900 | $0.00 | $0.00 | $0.00 | $12.468683 |
| After R1 | $57.756295 | $10.630711 | $0.00 | $0.00 | $0.00 | $12.915729 |
| After R2 | $60.945630 | $17.646057 | $0.00 | $0.00 | $0.00 | $16.200267 |
| Final after R3 | $60.205214 | $16.895020 | $0.00 | $0.00 | $0.00 | $15.788790 |

The sequential weighted effects reproduce as:

- R1: **+$0.447046**
- R2: **+$3.284539**
- R3: **−$0.411477**

The previous change log therefore contains every changed outcome and reproduces from its before-and-after values.

### Final DCF recomputation

| Outcome | PV explicit owner cash | Terminal value at P10 | PV terminal | Excess assets | Unfloored per share | Reported per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $18.306795 | $37.105874 | $15.262947 | $3.539 | $60.205214 | **$60.21** |
| O2 | 5.258292 | 3.929418 | 1.616307 | 3.539 | 16.895020 | **16.90** |
| O3 | (19.646172) | (26.793549) | (11.021126) | 3.539 | (44.012944) | **0.00** |
| O4 | (40.135207) | (81.531246) | (33.536661) | 3.539 | (113.783545) | **0.00** |
| O5 | (17.359109) | — | — | 3.539 | (22.421741) | **0.00** |

These are derived amounts. Discount factors were rebuilt through repeated decimal multiplication at 9.29%; terminal values were recomputed as terminal owner cash divided by `r − g`.

Period-end dates run from **2027-11-09 through 2036-11-09**. The maximum independently reproduced difference from the corrected schedules was below `1×10⁻¹²`; owner-cash bridge and operating-balance-sheet residuals were zero at twelve displayed decimal places. Because nothing changed, no schedules are reprinted.

## Applied-finding source audit

**R1—leases:** The filing reports total assets of $77.070 billion, debt of $35.068 billion, operating-lease liabilities of $16.319 billion, and finance-lease liabilities of $0.221 billion. Using the prior $3.539 billion excess-assets judgment and $20.438 billion of other operating liabilities:

```text
Corrected invested capital
= 77.070 − 3.539 − 20.438 − 16.319 − 0.221
= 36.553

L = 35.068 / 36.553
  = 95.9374060%
```

The source supports R1, and its effect reproduces. [CoreWeave, Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), balance sheet p.6 and lease note p.23; retrieved 2026-11-09 17:57 CST.

**R2—financing share:** The 80% loan-to-cost figure appears in an explicitly illustrative five-year contract example whose disclaimer says its figures are not indications of actual terms. The executed DDTL 5.5 disclosure instead specifies a $2.6 billion commitment and SOFR plus 5.50%, but no company-wide 80% loan-to-cost ratio. Replacing 80% with policy-defined balance-sheet `L` therefore meets the change rule. [CoreWeave, March 2026 Investor Presentation](https://s205.q4cdn.com/133937190/files/doc_presentations/2026/Mar/02/March-2026-Investor-Presentation.pdf), disclaimers pp.1–2 and “Unit Economics of an Illustrative 5-Year Customer Contract,” p.5; [CoreWeave, Form 8-K dated August 7, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm), Item 1.01; retrieved 2026-11-09 17:57 CST.

**R3—loss-period taxes:** CoreWeave reported a $146 million tax provision on a $1.220 billion six-month pretax loss, producing the derived rate `0.146 / 1.220 = 11.9672%`. The filing attributes the provision to increased losses and inability to record deferred-tax benefits. That supports rejecting zero tax for the reported period. [CoreWeave, Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), statement of operations p.7 and income-tax discussion p.45; retrieved 2026-11-09 17:57 CST.

However, management limited its forward statement to the rate remaining broadly consistent **over 2026** absent changed circumstances. Applying 11.9672% to every later loss through P10 and the terminal period exceeds that evidence. The correct later-period rate cannot be established from the recorded sources, so this is not a small arithmetic correction and remains unchanged under the Review rules. [CoreWeave, Q2 2026 Earnings Call Corrected Transcript](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf), p.8; retrieved 2026-11-09 17:57 CST.

## Partition and JSON checks

The ordered partition remains exclusive and exhaustive:

1. O5 takes first priority upon restructuring.
2. Otherwise O4 captures a material impairment.
3. Otherwise O1 captures a qualifying platform breakout.
4. Otherwise O2 captures the capacity-compounder test.
5. O3 receives every residual future.

Thus O5’s concurrent impairment condition cannot overlap O4, and each lower-priority pair is separated by the preceding tests. The schedules assign O1→O1, O2→O2, O3→O3, O4→O4, and O5→O5.

The final JSON:

- Parses successfully.
- Contains five unique IDs.
- Uses numeric probabilities and fair values.
- Sums to probability `1.000000000000`.
- Matches the table.
- Produces $15.79 when its cent-rounded fair values are probability-weighted.

The reproducible review calculation is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261109T213923Z-f6f9/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform breakout | 15% | **$60.21** |
| O2 | Capacity compounder | 40% | **$16.90** |
| O3 | Contract harvest | 23% | **$0.00** |
| O4 | Contract impairment | 14% | **$0.00** |
| O5 | Capital restructuring | 8% | **$0.00** |

**Weighted fair value: $15.79 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | R3 extrapolates the 11.9672% loss-period tax rate through P10 and terminal value, while management’s recorded forward statement supports consistency only over 2026. Current-period positive tax expense is supported, but later loss-year rates remain unestablished. Retain the model because replacing the assumption requires evidence not in the recorded sources. | Partly confirmed | No | **Bound:** O1 **+$0.00 to +$0.74**; O2 **+$0.00 to +$0.75**; O3/O4/O5 reported values **$0.00** because the equity floors continue to bind—full removal would improve unfloored values by up to **+$5.38/+$15.13/+$3.37**; weighted **+$0.00 to +$0.41**. |

```json
[
  {
    "id": "O1",
    "name": "Platform breakout",
    "description": "Platform products reach repeatable scale while capital spending slows and owner-cash margins become sustainably positive.",
    "probability": 0.15,
    "fair_value": 60.21
  },
  {
    "id": "O2",
    "name": "Capacity compounder",
    "description": "Core AI-cloud capacity continues compounding through renewals and reusable assets, but platform products do not independently break out.",
    "probability": 0.40,
    "fair_value": 16.90
  },
  {
    "id": "O3",
    "name": "Contract harvest",
    "description": "The company harvests existing contracts and reusable capacity without sustained expansion, impairment, or restructuring.",
    "probability": 0.23,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Contract impairment",
    "description": "Contract losses or underutilization impair assets and operating economics, but the company avoids a capital restructuring.",
    "probability": 0.14,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Capital restructuring",
    "description": "Funding or covenant pressure causes a restructuring by the end of period 10, with no modeled recovery for common equity.",
    "probability": 0.08,
    "fair_value": 0.00
  }
]
```