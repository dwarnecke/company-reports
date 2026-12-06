# CHTR review — final corrected model

**Valuation date:** October 27, 2026. **Security:** Charter Communications, Inc. Nasdaq Class A common stock (CHTR).

## Conclusion

No outcome probability or per-share value needs another correction. I independently rebuilt all five paths from the segment-driver arrays, re-derived common net income and owner cash, rebuilt the end-year discount factors by repeated decimal multiplication, and recalculated the terminal values. The differences from Refute’s unrounded values are no more than **$0.00000043 per share** and are display precision only. Compare made no numerical outcome change.

The exact probability total is **1.000000000000**. The exact weighted calculation is:

```text
0.18(686.082588601) + 0.37(487.447305570) + 0.27(0)
+ 0.13(196.357428567) + 0.05(0)
= 329.376834723
= $329.38 per share
```

All calculations below are derived amounts. Dollars in the schedules are billions; displayed schedule figures are rounded to three decimals, while the valuation retained full decimal precision. The complete reproducible calculations and unrounded output are in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CHTR-20261028T021547Z-3b73/review_calc.ps1) and [review_calc_output.txt](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CHTR-20261028T021547Z-3b73/review_calc_output.txt).

No new evidence was introduced. This review used the primary evidence already recorded and retrieved **October 27, 2026, 21:32 CDT**: Charter’s 2025 Form 10-K, Statements of Operations and Cash Flows, pp. F-5/F-7; Charter’s Q2 2026 Form 10-Q, financial statements pp. 2/4 and Notes 4–6; and the filed pro-forma combined financial statements, balance-sheet lines 68–109 and statements of operations. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000052/chtr-20260630.htm), [filed combined statements, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1271833/000110465926089522/tm2621789d1_ex99-2.htm).

## Baseline and conventions rechecked

| Baseline | Revenue | Net income / EBITDA | D&A | Capex | Working capital |
|---|---:|---:|---:|---:|---:|
| Legacy TTM | $54.396 | $4.924 net income | $8.762 | $12.112 | $0.314 |
| Combined pro-forma TTM | 66.723 | 27.574 EBITDA; 1.083 net income | 11.984 | 14.185 | — |

The owner-cash bridge is `common net income + 70.8% × (D&A − capex − working-capital investment − other reinvestment)`. Common net income is already after interest, common NCI, Cox preferred distributions, CHTRP dividends, tax and SBC expense. The discount rate is `0.0499 + 0.0420 = 0.0919`; the diluted denominator is **115.569419m** shares. The CHTRP claim includes $12.572m annual dividends, $179.595m mandatory redemption on March 9, 2039 and a **$0.171799bn** P10 present value. These are the same evidence-backed corrections Refute applied, not new assumptions.

## Changed schedules reprinted

All five owner-cash schedules changed in Refute, so all five are reprinted. Period t ends t years after the valuation date. `DF=(1.0919)^t`; `PV=owner cash / DF`.

### O1 — Converged Recovery

| P | End date | Revenue | Common NI | D&A | Capex | WC | Other | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 66.616 | 4.227 | 11.791 | 12.657 | 0.466 | 0.400 | 3.001 | 1.091900 | 2.748 |
| 2 | 2028-10-27 | 67.447 | 4.964 | 11.466 | 11.466 | 0.438 | 0.405 | 4.367 | 1.192246 | 3.663 |
| 3 | 2029-10-27 | 68.884 | 5.798 | 11.228 | 10.333 | 0.413 | 0.379 | 5.871 | 1.301813 | 4.510 |
| 4 | 2030-10-27 | 70.651 | 6.556 | 10.951 | 9.538 | 0.389 | 0.353 | 7.031 | 1.421450 | 4.947 |
| 5 | 2031-10-27 | 72.607 | 7.252 | 10.891 | 9.076 | 0.363 | 0.363 | 8.023 | 1.552081 | 5.169 |
| 6 | 2032-10-27 | 74.554 | 7.660 | 10.959 | 9.394 | 0.335 | 0.373 | 8.267 | 1.694717 | 4.878 |
| 7 | 2033-10-27 | 76.352 | 7.930 | 11.071 | 10.307 | 0.305 | 0.382 | 7.984 | 1.850462 | 4.315 |
| 8 | 2034-10-27 | 77.928 | 8.167 | 11.144 | 11.144 | 0.296 | 0.390 | 7.681 | 2.020519 | 3.802 |
| 9 | 2035-10-27 | 79.392 | 8.345 | 11.274 | 11.988 | 0.278 | 0.397 | 7.361 | 2.206205 | 3.337 |
| 10 | 2036-10-27 | 80.735 | 8.503 | 11.384 | 12.589 | 0.242 | 0.404 | 7.192 | 2.408955 | 2.986 |

### O2 — Managed Harvest

| P | End date | Revenue | Common NI | D&A | Capex | WC | Other | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 66.270 | 3.975 | 11.796 | 12.923 | 0.530 | 0.398 | 2.520 | 1.091900 | 2.308 |
| 2 | 2028-10-27 | 66.212 | 4.425 | 11.389 | 11.720 | 0.497 | 0.397 | 3.558 | 1.192246 | 2.984 |
| 3 | 2029-10-27 | 66.432 | 4.840 | 11.094 | 10.297 | 0.465 | 0.365 | 4.817 | 1.301813 | 3.700 |
| 4 | 2030-10-27 | 66.875 | 5.145 | 10.834 | 9.362 | 0.435 | 0.334 | 5.642 | 1.421450 | 3.969 |
| 5 | 2031-10-27 | 67.503 | 5.378 | 10.665 | 9.450 | 0.405 | 0.338 | 5.712 | 1.552081 | 3.680 |
| 6 | 2032-10-27 | 68.189 | 5.506 | 10.638 | 9.001 | 0.375 | 0.341 | 6.158 | 1.694717 | 3.634 |
| 7 | 2033-10-27 | 68.869 | 5.605 | 10.606 | 9.642 | 0.344 | 0.344 | 5.800 | 1.850462 | 3.134 |
| 8 | 2034-10-27 | 69.537 | 5.695 | 10.639 | 10.431 | 0.334 | 0.348 | 5.361 | 2.020519 | 2.653 |
| 9 | 2035-10-27 | 70.239 | 5.761 | 10.676 | 11.238 | 0.316 | 0.351 | 4.891 | 2.206205 | 2.217 |
| 10 | 2036-10-27 | 71.010 | 5.865 | 10.722 | 11.781 | 0.284 | 0.355 | 4.664 | 2.408955 | 1.936 |

### O3 — Access Displacement

| P | End date | Revenue | Common NI | D&A | Capex | WC | Other | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 64.917 | 3.110 | 11.685 | 13.308 | 0.649 | 0.454 | 1.180 | 1.091900 | 1.080 |
| 2 | 2028-10-27 | 63.014 | 2.415 | 11.216 | 12.603 | 0.630 | 0.441 | 0.675 | 1.192246 | 0.566 |
| 3 | 2029-10-27 | 61.328 | 1.604 | 10.794 | 11.775 | 0.552 | 0.429 | 0.214 | 1.301813 | 0.165 |
| 4 | 2030-10-27 | 59.837 | 0.999 | 10.412 | 11.190 | 0.539 | 0.389 | -0.209 | 1.421450 | -0.147 |
| 5 | 2031-10-27 | 58.727 | 0.599 | 10.101 | 9.279 | 0.470 | 0.352 | 0.599 | 1.552081 | 0.386 |
| 6 | 2032-10-27 | 57.733 | 0.371 | 9.815 | 9.237 | 0.462 | 0.346 | 0.207 | 1.694717 | 0.122 |
| 7 | 2033-10-27 | 56.829 | 0.152 | 9.547 | 9.206 | 0.398 | 0.341 | -0.129 | 1.850462 | -0.070 |
| 8 | 2034-10-27 | 56.014 | -0.072 | 9.298 | 9.186 | 0.392 | 0.336 | -0.508 | 2.020519 | -0.251 |
| 9 | 2035-10-27 | 55.220 | -0.345 | 9.056 | 9.167 | 0.331 | 0.331 | -0.892 | 2.206205 | -0.405 |
| 10 | 2036-10-27 | 54.474 | -0.532 | 8.825 | 7.722 | 0.327 | 0.327 | -0.214 | 2.408955 | -0.089 |

### O4 — Integration Breakdown

| P | End date | Revenue | Common NI | D&A | Capex | WC | Other | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 64.565 | 1.907 | 11.815 | 13.882 | 0.775 | 0.775 | -0.653 | 1.091900 | -0.598 |
| 2 | 2028-10-27 | 61.864 | 0.654 | 11.445 | 12.558 | 0.742 | 0.742 | -1.186 | 1.192246 | -0.995 |
| 3 | 2029-10-27 | 59.617 | 0.899 | 10.731 | 11.625 | 0.656 | 0.596 | -0.620 | 1.301813 | -0.477 |
| 4 | 2030-10-27 | 58.494 | 1.330 | 10.236 | 10.236 | 0.585 | 0.468 | 0.584 | 1.421450 | 0.411 |
| 5 | 2031-10-27 | 58.252 | 1.861 | 9.903 | 9.204 | 0.524 | 0.408 | 1.696 | 1.552081 | 1.093 |
| 6 | 2032-10-27 | 58.469 | 2.376 | 9.706 | 8.653 | 0.468 | 0.351 | 2.542 | 1.694717 | 1.500 |
| 7 | 2033-10-27 | 58.917 | 2.863 | 9.545 | 8.838 | 0.412 | 0.354 | 2.821 | 1.850462 | 1.524 |
| 8 | 2034-10-27 | 59.497 | 3.182 | 9.460 | 9.282 | 0.387 | 0.357 | 2.782 | 2.020519 | 1.377 |
| 9 | 2035-10-27 | 60.086 | 3.476 | 9.433 | 9.734 | 0.361 | 0.361 | 2.753 | 2.206205 | 1.248 |
| 10 | 2036-10-27 | 60.657 | 3.772 | 9.402 | 9.761 | 0.364 | 0.364 | 3.002 | 2.408955 | 1.246 |

### O5 — Capital Restructuring

| P | End date | Revenue | Common NI | D&A | Capex | WC | Other | Owner cash | DF | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-27 | 64.382 | 1.988 | 11.911 | 13.198 | 0.773 | 0.644 | 0.074 | 1.091900 | 0.068 |
| 2 | 2028-10-27 | 60.978 | -1.313 | 11.586 | 12.500 | 0.915 | 0.732 | -3.127 | 1.192246 | -2.622 |
| 3 | 2029-10-27 | 56.961 | -5.425 | 11.107 | 11.392 | 1.025 | 0.854 | -6.958 | 1.301813 | -5.345 |

O5’s P3 creditor event ends the operating DCF; no post-event terminal receipt or common recovery is assumed.

### Valuation reconciliation

| Outcome | PV of explicit cash | P10 terminal value | PV of terminal value | Equity PV | Unfloored per share | Reported per share | Earlier stage |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $40.352532 | $93.799003 | $38.937634 | $79.290166 | $686.082589 | **$686.08** | $686.08 |
| O2 | 30.216133 | 62.916766 | 26.117869 | 56.334002 | 487.447306 | **487.45** | 487.45 |
| O3 | 1.358102 | -5.678590 | -2.357284 | -0.999182 | -8.645730 | **0.00 floor** | 0.00 floor |
| O4 | 6.330034 | 39.417440 | 16.362880 | 22.692914 | 196.357429 | **196.36** | 196.36 |
| O5 | -7.899585 | — | — | -7.899585 | -68.353590 | **0.00 floor** | 0.00 floor |

## Change-log and partition checks

Every applied Refute correction reproduced. Each was either a reproduced formula/transcription error or an evidence-backed input correction; none was induced by the resulting value. Compare’s CPUC, edge-compute and FCC evidence-map changes altered no outcome, probability or cash-flow assumption.

| Applied finding | O1 | O2 | O3 | O4 | O5 | Weighted value |
|---|---:|---:|---:|---:|---:|---:|
| Before Refute | $655.095892 | $455.918581 | $4.788193 | $162.994481 | $0.000000 | $309.089230 |
| F1 parent-common reinvestment attribution | 684.643544 | 485.267814 | 20.358345 | 199.514012 | 0.000000 | 334.218504 |
| F2 recurring other expense | 668.483902 | 469.108172 | 2.816906 | 183.607518 | 0.000000 | 318.526668 |
| F3 variable cash / fixed claims | 685.865380 | 487.471427 | 0.000000 | 196.735208 | 0.000000 | 329.395774 |
| F4 CHTRP redemption | 685.249038 | 486.855085 | 0.000000 | 196.118866 | 0.000000 | 328.976661 |
| F5 diluted shares | **686.082589** | **487.447306** | **0.000000** | **196.357429** | **0.000000** | **329.376835** |

The ordered partition remains **O5 creditor impairment → O4 qualifying P1–P3 integration failure → O3 P8–P10 access displacement → O1 maintained P5/P10 recovery → O2 residual**. Priority makes every pair exclusive: O5 overrides all operating paths; a qualifying O4 is locked unless O5 later occurs; O3 is tested before O1; O2 receives everything left. It is exhaustive because any future either triggers one of those four tests or reaches the residual. Cross-cutting shocks follow the same trace. The representative schedules assign O1/O2/O3/O4/O5 respectively to recovery/residual/substitution/integration/creditor, with all five assignment checks equal to 1.

## Final outcome table

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged Recovery | 18% | **$686.08** |
| O2 | Managed Harvest | 37% | **$487.45** |
| O3 | Access Displacement | 27% | **$0.00** |
| O4 | Integration Breakdown | 13% | **$196.36** |
| O5 | Capital Restructuring | 5% | **$0.00** |

**Weighted fair value: $329.38 per share.**

Fixed:

| Where | Error | Before -> after |
|---|---|---|
| `refute_calc_output.txt` audit artifact | Generated output predated the final all-outcome conversion sensitivity and joint-sensitivity correction; the applied outcome table itself was already correct. | Joint unapplied $337.954719 -> **$338.051271**; O1-only conversion record -> O1–O5 conversion record, weighted **$324.342341**. |

Left as is:

| Problem | Signed per-share effect (estimate or bound) |
|---|---:|
| The unidentified other-investment cash use and Cox terminal-conversion/TRA treatment remain unresolved; the effects overlap, so only the recorded joint sensitivity is valid. | **+$8.67 estimate** to the weighted value ($329.38 -> $338.05); not applied. |
| If the full $275m California commitment were incremental to modeled capex rather than already included, the model would overstate value. | **-$1.42 bound**; not applied. |

```json
[
  {
    "id": "O1",
    "name": "Converged Recovery",
    "description": "Spectrum pricing and product migration, mobile and video bundling, Cox integration and completed network upgrades restore organic fixed-customer stability and lift owner cash.",
    "probability": 0.18,
    "fair_value": 686.08
  },
  {
    "id": "O2",
    "name": "Managed Harvest",
    "description": "Fixed access declines mildly, but mobile, commercial services, cost removal and lower post-build capital spending preserve solvency and owner cash.",
    "probability": 0.37,
    "fair_value": 487.45
  },
  {
    "id": "O3",
    "name": "Access Displacement",
    "description": "Fiber, fixed-wireless, satellite and mobile substitution drive persistent fixed-customer and fixed-revenue declines while defensive reinvestment prevents harvesting.",
    "probability": 0.27,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Integration Breakdown",
    "description": "Cox billing, provisioning, service, control or workforce conversion fails in P1–P3, causing integration-specific losses and delayed synergies without restructuring.",
    "probability": 0.13,
    "fair_value": 196.36
  },
  {
    "id": "O5",
    "name": "Capital Restructuring",
    "description": "Operating cash, liquidity and refinancing cannot cover claims and necessary reinvestment, causing creditor impairment or a control transfer with no common recovery.",
    "probability": 0.05,
    "fair_value": 0.00
  }
]
```