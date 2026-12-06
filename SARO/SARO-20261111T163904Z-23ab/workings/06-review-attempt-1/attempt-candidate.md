# StandardAero, Inc. — Review

## Conclusion

The corrected valuation passes the final review. All four outcomes reproduce to six decimals, no schedule changed, probabilities total exactly 1.0000000000, and the weighted fair value remains **$21.02 per share**.

One comparison-only evidence gap remains: the live QDD consensus page no longer reproduces the figures recorded during Compare or explicitly labels forecast EPS as adjusted. This does not affect the DCF because consensus was never a model input.

## Constants and baseline check

`r = 4.98% Treasury + 4.41% implied ERP = 9.39%`; valuation date November 11, 2026; diluted shares 328.498879 million; excess assets $91.329 million; `L = $2,470.833m / $5,180.667m = 47.693337557%`; schedules in USD millions.

The Treasury and ERP observations remain the November 10, 2026 ten-year par yield and November 1, 2026 adjusted-payout implied ERP recorded in Model and Refute. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premium update dated 11/1/2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The independent decimal rerun again produced the TTM baseline of $6,384.019 million revenue, $348.648 million net income, $195.528 million D&A, $83.018 million capex, $142.656 million working-capital investment, $180.998 million intangible investment, $33.142 million acquisition reinvestment and $134.616 million net borrowing, yielding $238.978 million of policy owner cash. These are derived amounts from the 2025 Form 10-K and 9M2026/9M2025 filing figures.

## Valuation recomputation

Periods remain the ten twelve-month periods ending November 10, 2027 through November 10, 2036. Discount factors were rebuilt by repeated decimal multiplication at 9.39%.

| Outcome | PV of P1–P10 owner cash | PV of terminal value | Excess assets | Review value | Prior-stage value |
|---|---:|---:|---:|---:|---:|
| O1 Platform flywheel | 4,245.433005 | 5,611.217513 | 91.329 | **30.283146** | 30.283146 |
| O2 Mixed-fleet carry | 3,149.716555 | 3,501.032855 | 91.329 | **20.523901** | 20.523901 |
| O3 OEM squeeze | 1,293.535276 | 1,286.477427 | 91.329 | **8.131966** | 8.131966 |
| O4 Creditor control | — | — | — | **0.000000** | 0.000000 |

Differences from the previously displayed six-decimal values were below $0.0000002 per share and result solely from comparing full-precision calculations with six-decimal presentation.

For O4, the latest-balance-sheet diagnostic reproduced $1,859.673 million of judgmentally haircut assets against $2,817.932 million of claims, or **−$2.917084 per share unfloored**. The common-equity floor therefore remains $0. This remains a current-balance-sheet diagnostic and a recovery judgment, not a sourced P3 liquidation bound. The underlying balance-sheet amounts are reported facts from [SEC, StandardAero Q3 2026 Form 10-Q, condensed consolidated balance sheets, p. 4; debt Note 8](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm).

No schedule changed, so no schedule is reprinted.

## Review of applied findings

- **R1:** O1’s P2–P5 actual net borrowing recomputed to **$35.642533 million**, exactly matching `L × net investment` of **$35.642533 million**. Borrowing beyond policy financing is zero, so the corrected O1 gate passes without affecting value.

- **R2:** CFM’s signed CBSA gives StandardAero full LEAP MRO scope and expanded access to proprietary overhaul and repair technology, supporting the outcome-dependent Cornered-resource classification. First-mover status alone remains unprotected. [CFM International, “CFM and StandardAero expand LEAP open MRO network,” paragraphs describing the signed CBSA and license-holder access](https://www.cfmaeroengines.com/press-articles/cfm-and-standardaero-expand-leap-open-mro-network). The zero valuation effect reproduces because no schedule assumption changed and terminal flow RONIC remains below `r` in O1–O3.

- **R3:** The filing confirms the September 30, 2026 assets and debt used in the O4 diagnostic. Relabeling it as a current-balance-sheet diagnostic was required and did not change the equity floor.

- **C1:** StandardAero explicitly defines Adjusted Net Income and Adjusted EPS as non-GAAP measures excluding amortization and selected items. [StandardAero, Q3 2026 earnings release, “Non-GAAP Financial Measures” and net-income-to-adjusted-net-income reconciliation](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm). The company evidence supports distinguishing adjusted from GAAP earnings, but the live QDD page no longer confirms the specific consensus basis or amounts used in Compare; this is recorded as V1 below.

- **C5:** GE/CFM identifies MTU Maintenance Fort Worth, Iberia Maintenance and SSAMC as new LEAP Premier shops. This supports the added competitive-erosion evidence but changes no modeled exclusivity assumption. [GE Aerospace/CFM, “CFM Expands, Strengthens Open MRO Ecosystem,” licensed-shop paragraphs](https://www.geaerospace.com/news/press-releases/cfm-expands-strengthens-open-mro-ecosystem).

- **C6:** The same primary announcement confirms the HPT durability kit, reverse-bleed system and repair/manual initiatives intended to extend time on wing or lower maintenance burden. Their effect remains unquantifiable because no visit-cadence, work-scope, induction or pricing effect is disclosed.

Sources were reopened or retrieved November 11, 2026 at approximately 12:05–12:07 CST. Treasury and Damodaran observations retain the Refute-stage retrieval record of approximately 11:45 CST.

## Partition and consistency checks

The revised partition remains mutually exclusive and exhaustive:

1. O4 overrides every operating outcome.
2. If O4 does not apply, O3 is tested and overrides O1 and O2.
3. If neither applies, O1 is tested using the corrected financing condition.
4. Every remaining solvent future is assigned to residual O2.

This ordering eliminates all six pairwise overlaps, while O2’s residual status covers every future. Cross-cutting shocks are assigned according to the first resulting condition they satisfy.

The modeled paths continue to assign to O1, O2, O3 and O4 respectively. Refute and Compare change logs include every outcome affected by their classification, partition or topic edits; none changed a probability or per-share value.

The final JSON parsed successfully, contains four unique IDs, uses numeric probabilities and fair values, sums to 1.0000000000, and matches the cent-rounded table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 0.33 | **$30.28** |
| O2 | Mixed-fleet carry | 0.47 | **$20.52** |
| O3 | OEM squeeze | 0.17 | **$8.13** |
| O4 | Creditor control | 0.03 | **$0.00** |

**Weighted fair value: $21.02 per share**

Full-precision calculation:

\[
0.33(30.283146)+0.47(20.523901)+0.17(8.131966)+0.03(0)
=\$21.022106
\]

The displayed cent-rounded outcome values independently produce $21.018900, also rounding to **$21.02**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Outside discrepancy | The reopened [QDD StandardAero report](https://www.qddresearch.com/us/saro/) is dated November 5 and now presents FY2026–FY2028 revenue of $6,454m/$7,059m/$7,732m and EPS of $1.51/$1.75/$2.07, rather than the $6,534m/$7,129m/$7,773m and $1.55/$1.81/$2.12 recorded in Compare. It also does not explicitly label forecast EPS as adjusted. C1’s company-level adjusted-versus-GAAP distinction is supported, but the QDD-specific basis and consensus-gap diagnostic cannot be reproduced without a dated snapshot or direct consensus feed. | Unresolved | No | O1–O4 and weighted value **$0.000 exact**; affects comparison diagnostics only |

```json
[
  {
    "id": "O1",
    "name": "Platform flywheel",
    "description": "LEAP reaches scale, LEAP and CFM56 stop diluting Engine Services, repair and CRS content compound, and owner-cash margins strengthen without borrowing beyond policy financing.",
    "probability": 0.33,
    "fair_value": 30.28
  },
  {
    "id": "O2",
    "name": "Mixed-fleet carry",
    "description": "Mature and mid-life platforms carry the portfolio while LEAP, CRS and new licences improve gradually and owner-cash margins remain moderate.",
    "probability": 0.47,
    "fair_value": 20.52
  },
  {
    "id": "O3",
    "name": "OEM squeeze",
    "description": "OEMs, suppliers and customers capture more value, holding down revenue and owner cash while the company continues servicing or refinancing debt without creditor control.",
    "probability": 0.17,
    "fair_value": 8.13
  },
  {
    "id": "O4",
    "name": "Creditor control",
    "description": "Operating cash and financing deteriorate into bankruptcy, coercive restructuring, liquidation or creditor ownership, leaving common equity with no modeled recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```