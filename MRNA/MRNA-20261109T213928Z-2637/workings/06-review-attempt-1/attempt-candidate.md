# Moderna, Inc. (MRNA) — Review stage

## Review conclusion

No further error required correction. The independently rebuilt model reproduces every Refute-stage outcome exactly, and Compare made no applied changes.

The final probability-weighted value remains **$28.21 per share**. No schedules are reprinted because none changed in this review.

## Independent recomputation

The review rebuilt all six outcomes from the original commercial driver arrays without reusing Refute’s schedules or valuation outputs.

| Constant | Rechecked value |
|---|---:|
| Valuation date | November 9, 2026 |
| Treasury 10-year yield | 4.88% |
| Implied ERP | 4.41% |
| Equity hurdle | 9.29% |
| Diluted shares | 428.620975 million |
| Excess assets | $5.976 billion |
| Debt | $3.549 billion |
| Opening invested capital | $4.410 billion |
| Debt share, `L` | 80.47619048% |

The Treasury’s November 9 row continues to show 4.88% in the 10-year column. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 9, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1 observation continues to show a 4.41% trailing-12-month implied ERP with adjusted payout and identifies 4.20% as the previous month. [Damodaran Online, Equity Risk Premiums, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### Valuation recomputation

USD billions except per-share values.

| ID | PV explicit cash | PV terminal | Excess assets | Equity value | Earlier value | Independent value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2.603871 | 17.372877 | 5.976 | 25.952748 | $60.549412 | **$60.549412** |
| O2 | (1.496495) | 3.822594 | 5.976 | 8.302098 | $19.369324 | **$19.369324** |
| O3 | (2.964180) | 6.025048 | 5.976 | 9.036868 | $21.083589 | **$21.083589** |
| O4 | (3.244298) | 2.545775 | 5.976 | 5.277478 | $12.312692 | **$12.312692** |
| O5 | (5.249086) | 0.011767 | 5.976 | 0.738681 | $1.723389 | **$1.723389** |
| O6 | (5.970036) | — | 5.976 | 0.005964 | $0.013915 | **$0.013915** |

All differences are zero at the calculation precision used.

The review also verified:

- all 60 owner-cash bridges;
- all 60 operating-balance-sheet identities;
- period ends from November 9, 2027 through November 9, 2036;
- annual discount-factor construction;
- P6 treatment of the $3.000 billion convertible principal;
- P7–P10 capex fades and terminal reinvestment;
- terminal-value discounting;
- the common-equity floor;
- constant diluted shares and one-time addition of excess assets.

## Applied-finding review

### R1 — Rate correction

The 9.29% hurdle recomputes as `4.88% + 4.41%`. Sequentially changing the rate from 9.08% to 9.29% produces:

| O1 | O2 | O3 | O4 | O5 | O6 | Weighted |
|---:|---:|---:|---:|---:|---:|---:|
| (2.3655) | (0.5347) | (0.8029) | (0.3311) | +0.0284 | +0.0135 | **(0.9895)** |

This reproduces R1’s rounded effects.

### R2 — Terminal-capex fade

Fading capex during P7–P10 rather than introducing terminal-year jumps produces a weighted effect of **−$0.8343**, matching the reported −$0.83. The recomputed P10 capex is:

| O1 | O2 | O3 | O4 | O5 |
|---:|---:|---:|---:|---:|
| 1.390344 | 0.536837 | 0.709600 | 0.360106 | 0.119920 |

The terminal reinvestment formulas and capex fades reproduce without correction.

### R3 — Convertible and shares

The filing confirms:

- $3.000 billion principal due March 1, 2032 absent earlier conversion, redemption or repurchase;
- settlement may be cash, shares or a combination;
- approximately 14 million initial conversion shares;
- capped calls covering approximately 14 million shares and intended to reduce conversion dilution;
- 404.620975 million common shares outstanding on October 30;
- 24 million incremental Q3 equity-award shares.  
  [Moderna Q3 2026 Form 10-Q, cover, EPS note and Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The representative cash-settlement treatment therefore remains internally consistent: 428.620975 million shares, a $3.000 billion P6 repayment and no convertible liability afterward.

Its independently recomputed weighted effect is **−$2.9658**, matching the reported −$2.97.

### R4 — Rate sensitivities

Holding terminal return and reinvestment at the 9.29% base economics gives:

| Sensitivity | Correct value | Prior flawed formula | Correction |
|---|---:|---:|---:|
| 8.29% | $33.56499 | $33.17638 | **+$0.38861** |
| 10.29% | $24.43724 | $24.63381 | **−$0.19656** |

These reproduce the rounded +$0.39 and −$0.20 corrections. Base values remain unaffected.

### R6 — Patent classification

The 2025 Form 10-K identifies projected US approved-product patent expirations in 2041 and European expirations in 2036 for Spikevax, mNEXSPIKE and mRESVIA. [Moderna 2025 Form 10-K, patent table, lines 786–792](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

The classification correction remains supported and has no valuation effect because the model does not assign patent-specific excess terminal returns.

Compare applied no discrepancies, so there were no additional changes to recheck.

## Partition, change-log and JSON checks

The representative paths still assign to their own outcomes under the existing precedence rule:

1. O6 distress;
2. O1 melanoma plus second-tumor validation;
3. O2 melanoma without qualifying second-tumor validation;
4. O3 another approved recurring therapy;
5. O4 self-funding vaccines;
6. O5 solvent residual.

The ordered tests are mutually exclusive, and O5 covers every solvent residual future.

Additional checks passed:

- six unique outcome IDs;
- every outcome has a name, probability and value;
- probabilities total exactly **1.00**;
- all R1–R3 value changes appear in the sequential change log;
- R4 and R6 correctly record no base-value change;
- exact weighted value: **$28.2106696420**;
- weighted value from rounded table/JSON inputs: **$28.2100**;
- both round to **$28.21**;
- JSON parses successfully;
- JSON IDs are unique;
- probabilities and fair values are numeric;
- JSON probabilities total exactly 1.00;
- JSON matches the final table.

Calculations and JSON validation are reproducible in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261109T213928Z-2637/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad oncology | 30% | **$60.55** |
| O2 | Melanoma franchise | 36% | **$19.37** |
| O3 | Alternative therapy | 6% | **$21.08** |
| O4 | Seasonal self-funding | 13% | **$12.31** |
| O5 | Controlled runoff | 12% | **$1.72** |
| O6 | Financial distress | 3% | **$0.01** |

**Weighted fair value: $28.21 per share**

**Ledger:** No Review-stage rows. Nothing required a fix, and no larger problem was left unresolved by this review.

```json
[
  {
    "id": "O1",
    "name": "Broad oncology",
    "description": "Melanoma intismeran succeeds and validates in at least one additional tumor, while vaccines and scale support a broad oncology franchise.",
    "probability": 0.30,
    "fair_value": 60.55
  },
  {
    "id": "O2",
    "name": "Melanoma franchise",
    "description": "Intismeran becomes a sustained melanoma franchise but does not achieve qualifying second-tumor validation within the decision window.",
    "probability": 0.36,
    "fair_value": 19.37
  },
  {
    "id": "O3",
    "name": "Alternative therapy",
    "description": "Intismeran does not create a qualifying franchise, but another nonseasonal Moderna therapy reaches approval and recurring revenue.",
    "probability": 0.06,
    "fair_value": 21.08
  },
  {
    "id": "O4",
    "name": "Seasonal self-funding",
    "description": "No qualifying therapy emerges, but respiratory vaccines and government partnerships make the business self-funding.",
    "probability": 0.13,
    "fair_value": 12.31
  },
  {
    "id": "O5",
    "name": "Controlled runoff",
    "description": "No qualifying therapy or self-funding vaccine mechanism emerges, but the company remains solvent while shrinking and harvesting assets.",
    "probability": 0.12,
    "fair_value": 1.72
  },
  {
    "id": "O6",
    "name": "Financial distress",
    "description": "Operating losses exhaust available funding and produce creditor-controlled distress by Period 4 with no common recovery.",
    "probability": 0.03,
    "fair_value": 0.01
  }
]
```