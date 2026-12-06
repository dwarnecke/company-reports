# NBIS — Stage 6: Review

## Result

The final audit found and fixed one small calculation error: Refute’s corrected opening debt of **$13,377.0 million** omitted the H1 balance sheet’s **$46.7 million current-debt line** while including the $8,499.0 million noncurrent-debt line. Correct opening debt is therefore **$13,423.7 million**.

This reduces the probability-weighted value from **$74.86 to $74.77 per share**. Probabilities, outcome definitions and the partition rule are unchanged.

No other arithmetic, formula, table, change-log or JSON error was found.

## Applied-findings review

### R1 — Debt exchange and invested capital

The finding remains supported:

- The June 2025 notes were issued as two **$500 million original-principal** series. [Nebius 2025 Form 20-F, Note 12, F-47](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1).
- Their June 30, 2026 carrying amounts were **$504.1 million** and **$498.4 million**. [Nebius H1 2026 financial statements, Note 12, F-28](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).
- Nebius exchanged **$400 million original principal of each series**, or 80% of each original issue. [Nebius August 19 pricing release, exchange paragraph](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm).
- The August offering closed at **$5.75 billion original principal** after full exercise of the options; the pricing release estimated approximately **$5.68 billion net proceeds** under that condition. [Nebius August 24 closing release, paragraphs 7–14](https://www.sec.gov/Archives/edgar/data/1513845/000110465926100347/tm2623863d1_ex99-1.htm?output=1).

The exchanged carrying amount reproduces as:

```text
80% × ($504.1m + $498.4m) = $802.0m
```

Post-exchange original principal also reproduces:

```text
June 2025                         $1,000.0m
September 2025                    3,162.5m
March 2026                        4,337.5m
Exchanged original principal       (800.0m)
August 2026                       5,750.0m
                                ----------
Post-August original principal  $13,450.0m
```

R1’s previously reported valuation effects reproduce exactly from its stated $13,377.0 million debt input:

| Outcome | Reproduced R1 effect |
|---|---:|
| O1 | +$1.734248 |
| O2 | +$1.734248 |
| O3 | +$1.395636 |
| O4 | +$0.251830 |
| O5 | $0 after floor |
| Weighted | +$1.281267 |

The source evidence supports R1’s exchange correction. V1 below fixes only its omission of current debt.

### R2 — O3 lender share

The July facility discloses a $775 million facility, SOFR plus 2.50%, October 2030 maturity, 1.15× debt-service coverage, minimum liquidity and collateral. It does not commit lenders to funding 60% of O3 investment. [Nebius July 17 Form 6-K, “Asset Backed Facility,” lines describing amount, pricing, covenants and security](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_6k.htm).

The policy therefore requires the latest-balance-sheet share:

```text
L = $8,545.7m debt / $10,222.6m invested capital
  = 83.596150%
```

The O3 effect reproduces as **+$2.890401 per share**, with a **+$0.404656** weighted effect. R2 remains supported and applied.

## Corrected capital bridge

| Input | Amount | Status |
|---|---:|---|
| June current debt | $46.7m | Sourced fact |
| June noncurrent debt | 8,499.0m | Sourced fact |
| Total latest debt | **$8,545.7m** | Derived |
| Carrying debt exchanged | (802.0m) | Derived |
| August net debt proceeds | 5,680.0m | Sourced approximation |
| **Correct valuation-date opening debt** | **$13,423.7m** | Derived |
| Corrected opening invested capital | **$15,902.6m** | Derived; unchanged from Refute |
| Common lender share `L` | **83.596150%** | Derived |

The trailing baseline was not touched. The correction affects opening interest, net income, owner cash, debt roll-forwards and terminal equity value. It does not affect revenue, operating margins, capex, D&A, working capital, probabilities or partition tests.

## Changed schedules

Amounts are USD millions. Parentheses indicate negative amounts. All cash remains period-end cash, discounted at 9.39%.

### O1 — Platform scale

| P | End date | Revenue | EBIT | Interest | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV | End debt | End IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 8,013.5 | 160.3 | 738.3 | (578.0) | 4,000.0 | 15,000.0 | (2,238.3) | 7,324.4 | (2,015.3) | (1,842.3) | 20,748.1 | 24,664.3 |
| 2 | 2028-11-11 | 13,415.4 | 1,073.2 | 1,193.0 | (119.8) | 6,500.0 | 14,000.0 | — | 6,269.7 | (1,350.1) | (1,128.2) | 27,017.9 | 32,164.3 |
| 3 | 2029-11-11 | 18,986.2 | 2,847.9 | 1,621.1 | 910.3 | 9,000.0 | 13,000.0 | 1,000.0 | 4,179.8 | 90.1 | 68.9 | 31,197.7 | 37,164.3 |
| 4 | 2030-11-11 | 25,177.5 | 6,797.9 | 2,027.8 | 3,539.4 | 11,000.0 | 11,000.0 | 2,000.0 | 1,671.9 | 3,211.3 | 2,242.7 | 32,869.6 | 39,164.3 |
| 5 | 2031-11-11 | 29,432.5 | 9,418.4 | 2,136.5 | 5,403.2 | 12,000.0 | 10,000.0 | 2,000.0 | — | 5,403.2 | 3,449.5 | 32,869.6 | 39,164.3 |
| 6 | 2032-11-11 | 32,098.7 | 11,555.5 | 2,136.5 | 6,988.9 | 12,000.0 | 8,000.0 | 2,000.0 | (1,671.9) | 7,317.0 | 4,270.4 | 31,197.7 | 37,164.3 |
| 7 | 2033-11-11 | 34,889.1 | 12,560.1 | 2,027.8 | 7,814.9 | 11,500.0 | 7,500.0 | 1,000.0 | (2,507.9) | 8,307.0 | 4,432.0 | 28,689.8 | 34,164.3 |
| 8 | 2034-11-11 | 37,133.2 | 12,996.6 | 1,864.8 | 8,259.8 | 10,500.0 | 7,000.0 | 1,000.0 | (2,089.9) | 8,669.9 | 4,228.6 | 26,599.9 | 31,664.3 |
| 9 | 2035-11-11 | 38,831.3 | 12,814.3 | 1,729.0 | 8,225.3 | 9,500.0 | 7,000.0 | 1,000.0 | (1,253.9) | 8,471.4 | 3,777.1 | 25,345.9 | 30,164.3 |
| 10 | 2036-11-11 | 40,479.6 | 12,548.7 | 1,647.5 | 8,088.7 | 9,000.0 | 7,000.0 | 1,000.0 | (836.0) | 8,252.7 | 3,363.7 | 24,510.0 | 29,164.3 |

| Explicit PV | Terminal RONIC | Terminal investment | Terminal borrowing | Terminal owner cash | Terminal PV | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $22,862.3 | 9.39% | $1,108.2 | $926.4 | $1,374.6 | $10,022.9 | $8,662.6 | $41,547.8 | **$131.92** |

### O2 — Contracted scale

| P | End date | Revenue | EBIT | Interest | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV | End debt | End IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 8,376.0 | 335.0 | 738.3 | (403.3) | 4,000.0 | 16,000.0 | (3,238.3) | 7,324.4 | (1,840.5) | (1,682.5) | 20,748.1 | 24,664.3 |
| 2 | 2028-11-11 | 14,383.6 | 1,150.7 | 1,193.0 | (42.3) | 7,000.0 | 15,000.0 | (1,000.0) | 5,851.7 | (1,190.6) | (995.0) | 26,599.9 | 31,664.3 |
| 3 | 2029-11-11 | 20,128.1 | 2,415.4 | 1,596.0 | 608.0 | 10,000.0 | 14,000.0 | 1,000.0 | 4,179.8 | (212.2) | (162.1) | 30,779.7 | 36,664.3 |
| 4 | 2030-11-11 | 25,674.0 | 4,107.8 | 2,000.7 | 1,563.5 | 12,000.0 | 13,000.0 | 2,000.0 | 2,507.9 | 1,071.4 | 748.2 | 33,287.6 | 39,664.3 |
| 5 | 2031-11-11 | 30,917.1 | 5,565.1 | 2,163.7 | 2,523.8 | 13,000.0 | 12,000.0 | 2,000.0 | 836.0 | 2,359.8 | 1,506.6 | 34,123.5 | 40,664.3 |
| 6 | 2032-11-11 | 33,161.2 | 6,632.2 | 2,218.0 | 3,275.4 | 14,000.0 | 11,000.0 | 2,000.0 | (836.0) | 3,439.4 | 2,007.3 | 33,287.6 | 39,664.3 |
| 7 | 2033-11-11 | 34,184.0 | 6,836.8 | 2,163.7 | 3,467.4 | 14,000.0 | 11,000.0 | 2,000.0 | (836.0) | 3,631.5 | 1,937.5 | 32,451.6 | 38,664.3 |
| 8 | 2034-11-11 | 34,616.0 | 6,923.2 | 2,109.4 | 3,571.9 | 13,000.0 | 11,000.0 | 1,000.0 | (836.0) | 3,735.9 | 1,822.1 | 31,615.6 | 37,664.3 |
| 9 | 2035-11-11 | 34,665.6 | 6,933.1 | 2,055.0 | 3,619.6 | 12,000.0 | 11,000.0 | 1,000.0 | — | 3,619.6 | 1,613.8 | 31,615.6 | 37,664.3 |
| 10 | 2036-11-11 | 35,430.2 | 7,086.0 | 2,055.0 | 3,733.0 | 11,500.0 | 11,000.0 | 1,000.0 | 418.0 | 3,651.0 | 1,488.1 | 32,033.6 | 38,164.3 |

| Explicit PV | Terminal RONIC | Terminal investment | Terminal borrowing | Terminal owner cash | Terminal PV | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $8,284.0 | 9.39% | $1,450.2 | $1,212.3 | $1,800.8 | $13,130.0 | $8,662.6 | $30,076.7 | **$95.50** |

### O3 — Delivery drag

| P | End date | Revenue | EBIT | Interest | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV | End debt | End IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 6,077.2 | (243.1) | 939.7 | (1,182.7) | 3,500.0 | 10,000.0 | (2,238.3) | 3,562.6 | (1,881.8) | (1,720.3) | 16,986.3 | 20,164.3 |
| 2 | 2028-11-11 | 9,939.9 | (198.8) | 1,274.0 | (1,472.8) | 5,500.0 | 8,500.0 | 1,000.0 | 3,343.8 | (2,128.9) | (1,779.1) | 20,330.2 | 24,164.3 |
| 3 | 2029-11-11 | 13,872.2 | 277.4 | 1,626.4 | (1,349.0) | 7,500.0 | 8,000.0 | 2,000.0 | 2,089.9 | (1,759.1) | (1,343.8) | 22,420.1 | 26,664.3 |
| 4 | 2030-11-11 | 18,325.8 | 1,466.1 | 1,793.6 | (327.5) | 9,000.0 | 7,500.0 | 2,000.0 | 418.0 | (409.6) | (286.0) | 22,838.0 | 27,164.3 |
| 5 | 2031-11-11 | 26,801.1 | 2,680.1 | 1,827.0 | 633.0 | 10,000.0 | 7,500.0 | 2,000.0 | (418.0) | 715.0 | 456.5 | 22,420.1 | 26,664.3 |
| 6 | 2032-11-11 | 29,914.1 | 2,991.4 | 1,793.6 | 888.8 | 10,500.0 | 8,000.0 | 1,000.0 | (1,253.9) | 1,134.8 | 662.3 | 21,166.1 | 25,164.3 |
| 7 | 2033-11-11 | 32,133.5 | 3,534.7 | 1,693.3 | 1,366.3 | 10,500.0 | 8,000.0 | 1,000.0 | (1,253.9) | 1,612.4 | 860.2 | 19,912.2 | 23,664.3 |
| 8 | 2034-11-11 | 33,061.9 | 3,636.8 | 1,593.0 | 1,516.5 | 10,500.0 | 8,000.0 | 1,000.0 | (1,253.9) | 1,762.6 | 859.7 | 18,658.2 | 22,164.3 |
| 9 | 2035-11-11 | 33,295.3 | 3,662.5 | 1,492.7 | 1,610.0 | 10,000.0 | 8,000.0 | 1,000.0 | (836.0) | 1,774.0 | 791.0 | 17,822.3 | 21,164.3 |
| 10 | 2036-11-11 | 33,330.0 | 3,666.3 | 1,425.8 | 1,662.5 | 9,500.0 | 8,000.0 | 1,000.0 | (418.0) | 1,744.5 | 711.0 | 17,404.3 | 20,664.3 |

| Explicit PV | Terminal RONIC | Terminal investment | Terminal borrowing | Terminal owner cash | Terminal PV | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $(788.6) | 9.39% | $413.3 | $345.5 | $839.5 | $4,630.0 | $8,662.6 | $12,504.0 | **$39.70** |

### O4 — Competitive squeeze

| P | End date | Revenue | EBIT | Interest | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV | End debt | End IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 7,904.3 | 632.3 | 805.4 | (173.1) | 4,000.0 | 15,000.0 | (1,738.3) | 7,742.4 | (1,692.4) | (1,547.1) | 21,166.1 | 25,164.3 |
| 2 | 2028-11-11 | 12,482.0 | 1,248.2 | 1,375.8 | (127.6) | 6,500.0 | 13,000.0 | 500.0 | 5,851.7 | (1,275.9) | (1,066.2) | 27,017.9 | 32,164.3 |
| 3 | 2029-11-11 | 16,205.8 | 1,782.6 | 1,891.2 | (108.6) | 8,500.0 | 11,000.0 | 1,000.0 | 2,925.9 | (682.8) | (521.6) | 29,943.7 | 35,664.3 |
| 4 | 2030-11-11 | 19,865.0 | 2,383.8 | 2,245.8 | 102.4 | 10,000.0 | 10,000.0 | 2,000.0 | 1,671.9 | (225.7) | (157.6) | 31,615.6 | 37,664.3 |
| 5 | 2031-11-11 | 24,914.4 | 2,989.7 | 2,371.2 | 459.0 | 11,000.0 | 9,000.0 | 2,000.0 | — | 459.0 | 293.0 | 31,615.6 | 37,664.3 |
| 6 | 2032-11-11 | 25,346.3 | 3,041.6 | 2,371.2 | 497.4 | 11,000.0 | 8,500.0 | 2,000.0 | (418.0) | 579.4 | 338.2 | 31,197.7 | 37,164.3 |
| 7 | 2033-11-11 | 25,758.4 | 3,091.0 | 2,339.8 | 557.4 | 10,500.0 | 8,500.0 | 1,000.0 | (836.0) | 721.4 | 384.9 | 30,361.7 | 36,164.3 |
| 8 | 2034-11-11 | 25,257.0 | 3,030.8 | 2,277.1 | 559.3 | 10,000.0 | 8,500.0 | 1,000.0 | (418.0) | 641.3 | 312.8 | 29,943.7 | 35,664.3 |
| 9 | 2035-11-11 | 24,477.4 | 2,937.3 | 2,245.8 | 513.1 | 9,500.0 | 8,500.0 | 1,000.0 | — | 513.1 | 228.8 | 29,943.7 | 35,664.3 |
| 10 | 2036-11-11 | 24,492.3 | 2,939.1 | 2,245.8 | 514.4 | 9,000.0 | 8,500.0 | 1,000.0 | 418.0 | 432.4 | 176.2 | 30,361.7 | 36,164.3 |

| Explicit PV | Terminal RONIC | Terminal investment | Terminal borrowing | Terminal owner cash | Terminal PV | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $(1,558.6) | 6.1148% | $0 | $0 | $521.7 | $2,264.7 | $8,662.6 | $9,368.7 | **$29.75** |

### O5 — Financing break

| P | End date | Revenue | Interest | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 6,000.0 | 1,141.0 | (1,741.0) | 3,000.0 | 10,000.0 | 2,500.0 | 1,000.0 | (10,241.0) |
| 2 | 2028-11-11 | 3,500.0 | 1,442.4 | (2,142.4) | 2,500.0 | 5,000.0 | 3,000.0 | — | (7,642.4) |

| Pre-event PV | Excess assets | Unfloored equity | Reported equity | Per share |
|---:|---:|---:|---:|---:|
| $(15,748.6) | $8,662.6 | $(7,086.0) | $0 after floor | **$0.00** |

All owner-cash, debt and invested-capital identities reconcile with a maximum residual below $0.000000000001 million.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 18% → 18% | $132.02 → **$131.92** |
| V1 | O2 | 42% → 42% | $95.59 → **$95.50** |
| V1 | O3 | 14% → 14% | $39.81 → **$39.70** |
| V1 | O4 | 18% → 18% | $29.84 → **$29.75** |
| V1 | O5 | 8% → 8% | $0.00 → **$0.00** |
| V1 | Weighted | 100% → 100% | $74.86 → **$74.77** |

## Final checks

- Probability sum: **1.000000000000**.
- Every outcome has a unique ID, name, probability and value.
- All outcomes changed by R1, R2 or V1 appear in their respective change logs.
- Exact-value weighted calculation: **$74.765342**, rounding to **$74.77**.
- Weighted calculation using the cent-rounded table and JSON values: **$74.768600**, also rounding to **$74.77**.
- Final JSON parses as an array of five objects.
- JSON IDs are unique.
- JSON probabilities and fair values are numeric.
- JSON probabilities sum to 1 within 1e-9.
- JSON values match the final table.
- The outcome definitions and ordered partition are unchanged: O5 first, then O3, O1, O2 and residual O4. Pairwise exclusivity and joint coverage therefore remain intact.
- No new larger unresolved problem was identified. Prior unapplied R3–R6 and C1–C6 findings remain unchanged and are not duplicated in the Review ledger.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform scale | 18% | **$131.92** |
| O2 | Contracted scale | 42% | **$95.50** |
| O3 | Delivery drag | 14% | **$39.70** |
| O4 | Competitive squeeze | 18% | **$29.75** |
| O5 | Financing break | 8% | **$0.00** |

**Weighted fair value: $74.77 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R1’s $13,377.0m corrected opening debt began with the $8,499.0m noncurrent-debt line and omitted $46.7m of current debt reported separately on the H1 balance sheet. Invested capital already included both lines. Correct opening debt is therefore $8,545.7m − $802.0m + $5,680.0m = **$13,423.7m**. Corrected every affected interest, income, owner-cash, debt and terminal calculation. | Confirmed | Yes | O1 **−$0.10**; O2 **−$0.10**; O3 **−$0.11**; O4 **−$0.09**; O5 **$0.00 after floor**; weighted **−$0.09**. |

```json
[
  {
    "id": "O1",
    "name": "Platform scale",
    "description": "Nebius delivers contracted capacity and builds a material multi-tenant software, inference and partner-financed platform with sustained owner-cash margins.",
    "probability": 0.18,
    "fair_value": 131.92
  },
  {
    "id": "O2",
    "name": "Contracted scale",
    "description": "Nebius remains an owned and colocated GPU-infrastructure operator whose accepted long-term commitments are renewed or replaced at positive owner-cash margins.",
    "probability": 0.42,
    "fair_value": 95.50
  },
  {
    "id": "O3",
    "name": "Delivery drag",
    "description": "Material site, power, hardware or commissioning delays cause credits, refunds or terminations, but Nebius survives and later recovers.",
    "probability": 0.14,
    "fair_value": 39.70
  },
  {
    "id": "O4",
    "name": "Competitive squeeze",
    "description": "Capacity is largely delivered, but competition, customer power and hardware refresh absorb the economics without causing formal distress.",
    "probability": 0.18,
    "fair_value": 29.75
  },
  {
    "id": "O5",
    "name": "Financing break",
    "description": "Delivery or renewal failures and capital-market closure prevent Nebius from funding or refinancing obligations, leading to restructuring or liquidation.",
    "probability": 0.08,
    "fair_value": 0.00
  }
]
```