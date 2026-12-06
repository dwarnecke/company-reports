# CLX — Review

**Valuation date:** November 9, 2026  
**Security:** The Clorox Company common stock, ticker CLX, NYSE.  
**Units:** USD millions except per-share values and ratios.

## Review conclusion

The corrected model passes the final review. No additional valuation, probability, outcome or partition changes are required.

- All outcomes affected by the 9.27% → 9.29% rate correction were independently regenerated from their drivers.
- Exact probability-weighted value is **$71.090629 per share**, or **$71.09** to the cent.
- Probabilities total exactly **1.00**.
- IDs are unique, every outcome has a probability and value, and the prior change logs cover every applied change.
- The final JSON parses, contains numeric probabilities and values, has unique IDs and matches the rounded outcome table.
- No baseline figure was changed by Refute or Compare, so the baseline is not reprinted.
- Compare adopted no discrepancies.

Source facts are identified below. Schedule and valuation amounts are derived calculations. Outcome probabilities remain disclosed subjective judgments.

## Applied-finding verification

### R1 — Valuation-date hurdle rate

The source supports the correction:

- Treasury’s November 6 row reports a 4.86% nominal 10-year par yield, while the November 9 valuation-date row reports **4.88%** in the 10-year column. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 6 and November 9 rows](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran’s November 1 update reports a **4.41%** trailing-12-month adjusted-payout implied ERP. [Aswath Damodaran, *Equity Risk Premiums*, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Derived rate:

```text
r = 0.0488 + 0.0441
  = 0.0929
  = 9.29%
```

The finding satisfies the policy’s change rule because it corrects a reproduced input-date error. Sources were reopened November 9, 2026 at approximately 16:51 CST.

### R2 — HYG partition correction

The source also supports this correction:

- Clorox called approximately 2.5× leverage by the end of calendar 2027 an **expected** deleveraging level, not an acquisition-success condition or covenant. [Clorox, *Acquisition of GOJO Industries*, p.3, “Capital Structure”](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf).
- The enforceable revolving-credit restriction disclosed in the latest filing is a minimum **4.0× Consolidated EBITDA-to-interest** ratio. The revolvers were undrawn and Clorox was compliant on September 30, 2026. [Clorox Q1 FY2027 Form 10-Q, MD&A, “Credit Arrangements,” p.23](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm).

The HYG representative schedule had P3 leverage of **2.860912×**, so it failed the original 2.5× test despite satisfying the actual platform conditions. Removing leverage from the affirmative HYG test corrects that classification defect without changing cash flows, values or probabilities.

The representative HYG schedule records:

| Test point | Net leverage | Run-rate synergy | Trailing three-year ProCare growth |
|---|---:|---:|---:|
| P3 | 2.860912× | $50 | 4.665603% |
| P5 | 2.551978× | $55 | 4.499203% |
| P10 | 2.518982× | $55 | 3.133258% |

## Recomputed changed schedules

Only the discounting columns changed. The operating forecasts and owner cash flows remained unchanged. Periods end annually from the valuation date.

### HYG — ProCare platform

| Period | End date | Owner cash | Discount factor | Present value |
|---|---|---:|---:|---:|
| P1 | 2027-11-09 | 715.689 | 1.092900 | 654.853 |
| P2 | 2028-11-09 | 808.828 | 1.194430 | 677.166 |
| P3 | 2029-11-09 | 887.478 | 1.305393 | 679.855 |
| P4 | 2030-11-09 | 966.331 | 1.426664 | 677.336 |
| P5 | 2031-11-09 | 1,035.742 | 1.559201 | 664.277 |
| P6 | 2032-11-09 | 1,086.394 | 1.704051 | 637.536 |
| P7 | 2033-11-09 | 1,127.965 | 1.862357 | 605.665 |
| P8 | 2034-11-09 | 1,151.602 | 2.035370 | 565.795 |
| P9 | 2035-11-09 | 1,168.113 | 2.224456 | 525.123 |
| P10 | 2036-11-09 | 1,156.888 | 2.431108 | 475.869 |

### RES — Branded resilience

| Period | End date | Owner cash | Discount factor | Present value |
|---|---|---:|---:|---:|
| P1 | 2027-11-09 | 663.701 | 1.092900 | 607.284 |
| P2 | 2028-11-09 | 702.673 | 1.194430 | 588.292 |
| P3 | 2029-11-09 | 734.130 | 1.305393 | 562.382 |
| P4 | 2030-11-09 | 763.853 | 1.426664 | 535.412 |
| P5 | 2031-11-09 | 790.453 | 1.559201 | 506.960 |
| P6 | 2032-11-09 | 813.265 | 1.704051 | 477.254 |
| P7 | 2033-11-09 | 821.317 | 1.862357 | 441.010 |
| P8 | 2034-11-09 | 827.269 | 2.035370 | 406.447 |
| P9 | 2035-11-09 | 835.380 | 2.224456 | 375.543 |
| P10 | 2036-11-09 | 834.944 | 2.431108 | 343.442 |

### GOJ — GOJO overhang

| Period | End date | Owner cash | Discount factor | Present value |
|---|---|---:|---:|---:|
| P1 | 2027-11-09 | 570.112 | 1.092900 | 521.651 |
| P2 | 2028-11-09 | 488.214 | 1.194430 | 408.742 |
| P3 | 2029-11-09 | 427.790 | 1.305393 | 327.710 |
| P4 | 2030-11-09 | 460.252 | 1.426664 | 322.607 |
| P5 | 2031-11-09 | 494.177 | 1.559201 | 316.943 |
| P6 | 2032-11-09 | 521.040 | 1.704051 | 305.765 |
| P7 | 2033-11-09 | 541.914 | 1.862357 | 290.983 |
| P8 | 2034-11-09 | 550.043 | 2.035370 | 270.242 |
| P9 | 2035-11-09 | 550.535 | 2.224456 | 247.492 |
| P10 | 2036-11-09 | 552.450 | 2.431108 | 227.242 |

### ERO — Brand erosion

| Period | End date | Owner cash | Discount factor | Present value |
|---|---|---:|---:|---:|
| P1 | 2027-11-09 | 456.663 | 1.092900 | 417.845 |
| P2 | 2028-11-09 | 347.715 | 1.194430 | 291.114 |
| P3 | 2029-11-09 | 267.702 | 1.305393 | 205.074 |
| P4 | 2030-11-09 | 208.728 | 1.426664 | 146.305 |
| P5 | 2031-11-09 | 161.828 | 1.559201 | 103.789 |
| P6 | 2032-11-09 | 127.929 | 1.704051 | 75.073 |
| P7 | 2033-11-09 | 109.576 | 1.862357 | 58.837 |
| P8 | 2034-11-09 | 96.530 | 2.035370 | 47.426 |
| P9 | 2035-11-09 | 82.993 | 2.224456 | 37.309 |
| P10 | 2036-11-09 | 77.734 | 2.431108 | 31.975 |

## Terminal values and reconciliation

The calculations use 121.555396 million diluted shares and $34 million of excess assets.

| Outcome | Explicit PV | Terminal owner cash | Terminal value | Terminal PV | Equity value | Prior value | Recomputed value | Effect |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| HYG | 6,163.475 | 1,185.813 | 17,464.114 | 7,183.602 | 13,381.077 | $110.413740 | **$110.082134** | **−$0.331606** |
| RES | 4,844.025 | 851.724 | 11,683.451 | 4,805.813 | 9,683.839 | $79.883844 | **$79.666053** | **−$0.217791** |
| GOJ | 3,239.376 | 559.342 | 7,180.262 | 2,953.493 | 6,226.869 | $51.357460 | **$51.226596** | **−$0.130864** |
| ERO | 1,414.747 | 77.973 | 887.062 | 364.880 | 1,813.627 | $14.939478 | **$14.920167** | **−$0.019311** |

FIN was also recomputed. Its common-equity value remains floored at **$0.00**. Its unfloored value changed from **−$3.862490** to **−$3.859907** per share, so no displayed valuation changed.

Exact weighted reconciliation:

```text
Prior weighted value       $71.287430822359
Corrected weighted value    71.090629149737
Effect                     −$0.196801672622
```

The reproducible calculations and JSON checks are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/CLX/CLX-20261109T213922Z-2e98/workings/06-review-final.ps1:11).

## Partition review

The final ordered assignment remains:

1. FIN if a qualifying default, distressed exchange, restructuring or liquidation event occurs in P1–P10.
2. Otherwise GOJ if any GOJO failure test occurs.
3. Otherwise ERO if the P10 core-erosion test is met.
4. Otherwise HYG if every revised ProCare success test is met.
5. RES receives every remaining future.

HYG requires at least $50 million of run-rate synergies by P5; at least 3% trailing three-year ProCare/Professional Products organic growth at P5 and P10; continued ownership and operation without material impairment; no prior downside trigger; and continued platform conditions at P10. Leverage remains observable and can contribute to GOJ or FIN, but is not an affirmative HYG success test.

Pairwise exclusivity and coverage remain intact:

- FIN is tested first and excludes every other outcome.
- GOJ is tested before ERO, HYG and RES, including simultaneous GOJO/core-brand failures.
- ERO is tested before HYG and RES.
- HYG expressly requires no preceding trigger.
- RES is the residual, making the set jointly exhaustive.

## Final checks

| Check | Result |
|---|---|
| Probability total | **1.00 exactly** |
| Unique outcome IDs | Pass |
| Every outcome represented in prior change logs | Pass |
| Exact weighted value recomputation | **$71.090629149737** |
| Rounded weighted value | **$71.09** |
| JSON parses | Pass |
| JSON probabilities and values numeric | Pass |
| JSON IDs unique | Pass |
| JSON matches final table | Pass |
| New review correction required | **No** |
| Larger unsupported applied change | **None identified** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| HYG | ProCare platform | 23% | **$110.08** |
| RES | Branded resilience | 45% | **$79.67** |
| GOJ | GOJO overhang | 15% | **$51.23** |
| ERO | Brand erosion | 15% | **$14.92** |
| FIN | Financing break | 2% | **$0.00** |

**Weighted fair value: $71.09 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

No review-stage findings or corrections were required.

```json
[
  {
    "id": "HYG",
    "name": "ProCare platform",
    "description": "GOJO installed-base retention, issued IP and unified ProCare distribution produce professional growth and cross-selling while core brands stabilize and margins recover.",
    "probability": 0.23,
    "fair_value": 110.08
  },
  {
    "id": "RES",
    "name": "Branded resilience",
    "description": "Mature brands retain demand and generate cash while ProCare remains useful but does not become a separate growth platform.",
    "probability": 0.45,
    "fair_value": 79.67
  },
  {
    "id": "GOJ",
    "name": "GOJO overhang",
    "description": "GOJO customer growth, cross-selling or synergies fail materially and acquired assets are impaired, curtailed or sold while core brands remain broadly viable.",
    "probability": 0.15,
    "fair_value": 51.23
  },
  {
    "id": "ERO",
    "name": "Brand erosion",
    "description": "Private-label substitution, retailer power and value seeking erode core pricing and share, requiring sustained promotion and brand spending.",
    "probability": 0.15,
    "fair_value": 14.92
  },
  {
    "id": "FIN",
    "name": "Financing break",
    "description": "Operating cash and asset actions cannot meet fixed claims, leading to default, distressed exchange, restructuring or liquidation.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```