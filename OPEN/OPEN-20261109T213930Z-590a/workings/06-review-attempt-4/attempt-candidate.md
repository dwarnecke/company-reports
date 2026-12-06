# OPEN — Review

The corrected model passes the final arithmetic, timing, partition, and JSON checks. No probability or fair value changes.

One documentation error was fixed: the refute-stage change log omitted O4’s R3 and R4 schedule corrections because its reported equity value remained floored at zero. The missing `$0.00 → $0.00` entries are added below.

Valuation date: **November 9, 2026**. Units are USD millions except per-share amounts.

## Evidence recheck

The source locators were recorded as retrieved November 9, 2026 at 16:44 CST. No new evidence was introduced.

- **R1:** FY2025 and 9M26 cash-flow statements support separating inventory-backed funding from parent borrowing. [Opendoor FY2025 Form 10-K, pp. 80–81](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [3Q26 Form 10-Q, p. 8](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- **R2:** The $3.0 billion federal NOL and 80% taxable-income limitation support explicitly carrying the NOL beyond Period 10. [FY2025 Form 10-K, Note 14, pp. 109–110, lines 4098–4139](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).
- **R3:** Other income consists primarily of interest on cash, restricted cash, and money-market funds; Q3 other income was $8 million. The resulting 3.248731% yield and $16.2437 million annual operating-cash income remain estimates. [3Q26 Form 10-Q, MD&A pp. 39–43, lines 2039–2045 and 2170–2173](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- **R4:** The $62 million 2030-A notes mature May 15, 2030, and the $650 million 2030-B notes mature August 15, 2030. This supports the Period-4 timing correction. [3Q26 Form 10-Q, Note 5, pp. 19–20, lines 1040–1070](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- **R5:** Internally developed software is already represented in capex/D&A, while employees, contractors, hosting, and related technology costs are operating expenses. No separate terminal “competitive-capacity” asset supported the removed plug. [3Q26 Form 10-Q, Note 7 p. 23 and MD&A p. 39, lines 1294–1311 and 2024–2026](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).
- **R8:** The removed O5 contributions were not tied to a recorded operating schedule, covenant, or restructuring term sheet. Direct zero common recovery remains a labeled outcome judgment.

The common rate also rechecks: `4.88% Treasury + 4.41% ERP = 9.29%`. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 9, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Damodaran, monthly implied U.S. ERP, November 1, 2026 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

## Touched baseline

| Line | Recomputed amount | Classification |
|---|---:|---|
| TTM revenue | 3,361 | Sourced filings; FY2025 + 9M26 − 9M25 |
| TTM net income | (1,649) | Same |
| TTM D&A | 35 | Same |
| TTM capex | 16 | Same |
| Originally reported working-capital investment | 1,588 | Derived |
| Inventory-backed net borrowing | 1,019 | Derived from cash-flow statements |
| Recast operating working-capital investment | 569 | `1,588 − 1,019` |
| Total net borrowing | 358 | Derived |
| Recast parent net borrowing | (661) | `358 − 1,019` |
| Other reinvestment | 10 | Prior model input |
| Owner cash | **(2,870)** | `−1,649 + 35 − 16 − 569 − 10 − 661` |

Opening invested capital is $832 million, parent debt is $698 million, and `L = 698 / 832 = 0.838942307692`. The diluted share count remains 961.776919 million and excess assets remain $458 million.

## Applied-effect reconciliation

| Finding | O1 | O2 | O3 | O4 | O5 | Weighted effect |
|---|---:|---:|---:|---:|---:|---:|
| R2: finite NOL tail | +0.038982 | +0.037059 | 0.000000 | 0.000000 | 0.000000 | +0.014390 |
| R3: operating-cash income | +0.169627 | +0.158430 | +0.152239 | 0.000000 | 0.000000 | +0.106144 |
| R4: P4 refinancing timing | +0.016735 | +0.019384 | +0.015609 | 0.000000 | 0.000000 | +0.011469 |
| R5: remove unsupported terminal plug | −0.231312 | 0.000000 | −0.167848 | 0.000000 | 0.000000 | −0.085686 |
| R8: direct O5 recovery | — | — | — | — | 0.000000 | 0.000000 |

The sequence reconciles without error:

`$0.744397452327 + $0.014390049164 + $0.106144188749 + $0.011468858488 − $0.085685904206 = $0.790714644522`.

## Recomputed changed schedules

Owner cash is net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing. Every displayed balance-sheet check is zero before rounding.

### O1 — Transaction Platform

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 4,980.0 | (382.2) | 34.9 | 19.9 | (17.8) | (23.1) | (46.8) | (373.2) | 651.2 | 776.2 |
| 2 | 2028-11-09 | 4,934.0 | (177.8) | 34.5 | 22.2 | 5.5 | (39.3) | (38.7) | (170.3) | 612.4 | 730.0 |
| 3 | 2029-11-09 | 4,940.0 | 70.0 | 32.1 | 24.7 | 4.9 | (43.5) | (38.6) | 77.4 | 573.8 | 684.0 |
| 4 | 2030-11-09 | 4,991.0 | 295.0 | 29.9 | 27.5 | 4.5 | (31.4) | (24.6) | 299.8 | 549.2 | 654.6 |
| 5 | 2031-11-09 | 5,056.0 | 400.0 | 27.8 | 30.3 | 4.5 | (30.2) | (19.5) | 403.8 | 529.7 | 631.4 |
| 6 | 2032-11-09 | 5,123.0 | 482.5 | 25.6 | 30.7 | 4.6 | (18.8) | (7.6) | 484.0 | 522.1 | 622.3 |
| 7 | 2033-11-09 | 5,202.0 | 540.3 | 26.0 | 31.2 | 4.6 | (12.9) | (2.6) | 540.8 | 519.5 | 619.2 |
| 8 | 2034-11-09 | 5,282.0 | 448.5 | 26.4 | 31.7 | 4.8 | (12.7) | (2.2) | 448.9 | 517.3 | 616.6 |
| 9 | 2035-11-09 | 5,363.0 | 277.1 | 26.8 | 32.2 | (0.4) | (7.5) | (2.1) | 277.5 | 515.2 | 614.1 |
| 10 | 2036-11-09 | 5,453.5 | 126.5 | 27.3 | 32.7 | (0.5) | (7.3) | (1.9) | 126.9 | 513.3 | 611.8 |

### O2 — Scaled Hybrid

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 5,534.0 | (361.2) | 38.7 | 22.1 | (24.4) | 9.0 | (26.8) | (356.1) | 671.2 | 800.0 |
| 2 | 2028-11-09 | 7,026.0 | (115.7) | 49.2 | 31.6 | (10.9) | 42.1 | 11.5 | (117.9) | 682.7 | 813.7 |
| 3 | 2029-11-09 | 8,795.6 | 186.9 | 57.2 | 44.0 | (10.7) | 37.1 | 11.1 | 184.8 | 693.8 | 827.0 |
| 4 | 2030-11-09 | 10,232.8 | 406.5 | 61.4 | 56.3 | (14.4) | 15.5 | (3.3) | 407.1 | 690.5 | 823.0 |
| 5 | 2031-11-09 | 11,337.6 | 536.1 | 62.4 | 68.0 | (11.0) | 3.6 | (1.5) | 536.4 | 689.0 | 821.3 |
| 6 | 2032-11-09 | 12,266.0 | 646.8 | 61.3 | 73.6 | (9.3) | 4.6 | 6.3 | 645.6 | 695.4 | 828.9 |
| 7 | 2033-11-09 | 13,031.9 | 688.7 | 65.2 | 78.2 | (7.7) | 10.4 | 13.3 | 686.1 | 708.6 | 844.7 |
| 8 | 2034-11-09 | 13,591.2 | 524.6 | 68.0 | 81.5 | (5.6) | 10.2 | 15.2 | 521.7 | 723.9 | 862.8 |
| 9 | 2035-11-09 | 14,070.1 | 342.3 | 70.4 | 84.4 | (4.8) | 6.9 | 13.6 | 339.7 | 737.5 | 879.1 |
| 10 | 2036-11-09 | 14,539.5 | 215.5 | 72.7 | 87.2 | (4.7) | 14.5 | 20.5 | 211.5 | 757.9 | 903.4 |

### O3 — Disciplined Niche

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 4,128.0 | (392.7) | 28.9 | 16.5 | (7.5) | (99.3) | (100.0) | (373.5) | 598.0 | 712.8 |
| 2 | 2028-11-09 | 3,715.4 | (230.1) | 26.0 | 14.9 | 8.7 | (46.7) | (41.2) | (222.2) | 556.8 | 663.7 |
| 3 | 2029-11-09 | 3,409.7 | (77.6) | 22.2 | 15.3 | 6.8 | (33.0) | (27.7) | (72.3) | 529.0 | 630.6 |
| 4 | 2030-11-09 | 3,208.2 | 44.4 | 19.2 | 16.0 | 5.2 | (22.5) | (17.2) | 47.7 | 511.9 | 610.1 |
| 5 | 2031-11-09 | 3,126.4 | 37.9 | 18.8 | 17.2 | 3.9 | (13.7) | (9.5) | 39.7 | 502.3 | 598.8 |
| 6 | 2032-11-09 | 3,119.2 | 38.4 | 18.7 | 18.7 | 3.2 | (7.5) | (3.7) | 39.1 | 498.7 | 594.4 |
| 7 | 2033-11-09 | 3,158.9 | 39.4 | 19.0 | 19.0 | 2.9 | (2.7) | 0.1 | 39.3 | 498.8 | 594.6 |
| 8 | 2034-11-09 | 3,217.8 | 32.8 | 19.3 | 19.3 | 2.9 | (2.3) | 0.4 | 32.7 | 499.2 | 595.1 |
| 9 | 2035-11-09 | 3,275.7 | 29.0 | 19.7 | 19.7 | (0.3) | 1.3 | 0.8 | 28.8 | 500.1 | 596.1 |
| 10 | 2036-11-09 | 3,363.1 | 27.0 | 20.2 | 20.2 | (0.4) | 2.0 | 1.3 | 26.7 | 501.4 | 597.6 |

### O4 — Dilutive Churn

| P | End | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 5,276.0 | (517.7) | 36.9 | 26.4 | (21.3) | 18.7 | (11.1) | (515.6) | 686.9 | 818.8 |
| 2 | 2028-11-09 | 5,862.0 | (459.9) | 41.0 | 29.3 | (1.2) | 35.2 | 18.7 | (463.5) | 705.7 | 841.2 |
| 3 | 2029-11-09 | 6,409.2 | (382.4) | 41.7 | 35.3 | 0.4 | 17.6 | 9.7 | (384.3) | 715.4 | 852.7 |
| 4 | 2030-11-09 | 6,975.6 | (299.6) | 41.9 | 41.9 | (5.7) | 32.3 | 22.4 | (303.9) | 737.8 | 879.4 |
| 5 | 2031-11-09 | 7,579.2 | (386.7) | 45.5 | 45.5 | (6.0) | 34.5 | 23.8 | (391.3) | 761.6 | 907.8 |
| 6 | 2032-11-09 | 7,991.0 | (406.6) | 47.9 | 51.9 | (4.1) | 23.1 | 19.3 | (410.3) | 780.9 | 930.8 |
| 7 | 2033-11-09 | 8,433.0 | (469.3) | 50.6 | 54.8 | (4.4) | 24.8 | 20.6 | (473.2) | 801.5 | 955.4 |
| 8 | 2034-11-09 | 8,752.8 | (530.3) | 52.5 | 61.3 | (3.2) | 17.6 | 19.4 | (534.1) | 820.9 | 978.5 |
| 9 | 2035-11-09 | 9,072.6 | (594.4) | 54.4 | 63.5 | (3.2) | 17.8 | 19.9 | (598.3) | 840.8 | 1,002.2 |
| 10 | 2036-11-09 | 9,370.1 | (660.4) | 56.2 | 65.6 | (3.0) | 16.5 | 19.2 | (664.1) | 860.0 | 1,025.1 |

O5 has no annual going-concern schedule after the qualifying event. It is valued directly at zero common recovery.

## Terminal and valuation recheck

| Outcome | Terminal revenue | Terminal NOPAT | Net investment | RONIC | Terminal owner cash | TV at P10 | PV P1–P10 | PV terminal | Excess assets | Unfloored equity | Recomputed/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 5,589.8 | 24.4 | 6.8 | 9.00% | 8.4 | 77.4 | 1,016.1 | 31.9 | 458.0 | 1,506.0 | **1.565813** |
| O2 | 14,903.0 | 81.3 | 22.7 | 8.97% | 49.7 | 762.9 | 1,589.7 | 313.8 | 458.0 | 2,361.5 | **2.455385** |
| O3 | 3,430.4 | 3.9 | 1.2 | 6.50% | (13.9) | (226.5) | (440.1) | (93.2) | 458.0 | (75.3) | **0.000000** |
| O4 | 9,510.7 | (440.9) | 16.2 | (40.81)% | (674.0) | (8,677.9) | (2,917.6) | (3,569.5) | 458.0 | (6,029.1) | **0.000000** |
| O5 | — | — | — | — | — | — | — | — | Not separately added | Zero recovery | **0.000000** |

O1’s finite NOL tail lasts 60 modeled years after Period 10; O2’s lasts nine years. O3 and O4 have negative terminal pretax income, so no finite exhaustion tail applies. All cash flows were discounted through repeated decimal multiplication at 9.29%.

The recomputed values match the prior corrected values exactly; every delta is zero.

## Partition check

The ordered rule remains:

1. Assign a qualifying restructuring to absorbing O5.
2. Otherwise test O1.
3. If O1 fails, test O2.
4. If O2 fails, test O3.
5. Assign the remaining surviving path to O4.

| Forecast | O1 pass | O2 pass | O3 pass | P8–P10 pre-financing cash | P10 owner cash | Ordered assignment |
|---|---:|---:|---:|---:|---:|---|
| O1 | 1 | 0 | 0 | 859.5 | 126.9 | O1 |
| O2 | 0 | 1 | 0 | 1,023.6 | 211.5 | O2 |
| O3 | 0 | 0 | 1 | 85.6 | 26.7 | O3 |
| O4 | 0 | 0 | 0 | (1,854.9) | (664.1) | O4 |
| O5 | — | — | — | — | — | O5, absorbing |

The ordering prevents pairwise overlap. O4’s residual definition and O5’s first-priority event test make the set exhaustive, including cross-cutting regulatory, housing, financing, cyber, and legal shocks.

## Change-log correction

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R3 | O4 | 21% → 21% | $0.00 → $0.00; schedule corrected, equity floor still binds |
| R4 | O4 | 21% → 21% | $0.00 → $0.00; schedule corrected, equity floor still binds |

R3 improved O4’s unfloored value by $0.185256 per share and R4 by another $0.043386, but neither overcame its negative equity value. The omission therefore had no fair-value effect.

The probability sum is exactly 1.00. The JSON parses, contains five unique IDs, uses numeric probabilities and fair values, and matches the rounded outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Transaction Platform | 16% | **$1.57** |
| O2 | Scaled Hybrid | 22% | **$2.46** |
| O3 | Disciplined Niche | 29% | **$0.00** |
| O4 | Dilutive Churn | 21% | **$0.00** |
| O5 | Formal Restructuring | 12% | **$0.00** |

**Weighted fair value: $0.79 per share**  
Exact calculation before rounding: **$0.790714644522**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The refute change log omitted O4’s applied R3 and R4 schedule corrections because its reported value remained floored at zero. The recalculation shows unfloored effects of +$0.185256 and +$0.043386, respectively. Added the missing `21% → 21%, $0.00 → $0.00` rows; probabilities and valuations are unchanged. | Confirmed | Yes | O4 $0.00; weighted $0.00 |

```json
[
  {
    "id": "O1",
    "name": "Transaction Platform",
    "description": "Asset-light listing, marketplace, mortgage, title and escrow transactions become the majority while owned-home inventory becomes a minority use of capital.",
    "probability": 0.16,
    "fair_value": 1.57
  },
  {
    "id": "O2",
    "name": "Scaled Hybrid",
    "description": "Owned-risk transactions remain the majority, volume at least doubles, and repeatable underwriting and cost economics make the hybrid business self-funding.",
    "probability": 0.22,
    "fair_value": 2.46
  },
  {
    "id": "O3",
    "name": "Disciplined Niche",
    "description": "Opendoor narrows risk and volume, releases inventory, and operates selected owned-risk and fee products around self-funding without proving platform or scaled-market-maker economics.",
    "probability": 0.29,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Dilutive Churn",
    "description": "The company remains a going concern but keeps expanding or churning capital at inadequate margins and depends on recurring securities issuance.",
    "probability": 0.21,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Formal Restructuring",
    "description": "A bankruptcy, liquidation, distressed exchange, or other qualifying restructuring impairs common equity and leaves common holders with zero recovery.",
    "probability": 0.12,
    "fair_value": 0.00
  }
]
```