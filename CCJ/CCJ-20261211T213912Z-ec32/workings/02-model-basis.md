# Cameco valuation basis

| Item | Input | Basis |
|---|---|---|
| Valuation date | December 11, 2026 | Workspace PowerShell date |
| Security | NYSE CCJ common stock | Cameco 2025 Form 40-F cover and November 2026 supplement Description of Common Shares |
| USD FX | CAD 1.4371 per USD | Bank of Canada daily exchange rate December 11, U.S. dollar row |
| Treasury | 0.0493 | Treasury Daily Treasury Par Yield Curve Rates December 2026, December 10, 10 Yr column, most recent available on retrieval December 11 |
| Equity risk premium | 0.0462 | Damodaran NYU Stern December 1 implied trailing 12 months, adjusted payout, retrieved December 11 |
| Discount rate | 0.0955 | Direct decimal addition |
| Diluted shares | 435.572041m | 435.532978m November 4 shares plus 0.039063m gross options |
| Opening invested capital and debt share | $4,962.848m and 13.978362% | Latest reported debt and equity less excess cash and CRA receivables, debt $693.725m rounded, model keeps unrounded inputs |
| Cash and net excess assets | $414.633m cash excess and option proceeds, $91.9m PV separate contingent claim | September cash $598.302m plus $108.651m through December 11 less $220m operating cash and $72.735m detached dividend, plus $0.415m option proceeds. Claim $145m judgment at P5. |
| Long-term rate and reinvestment | 2.25% growth, 19.5652% of NOPAT A–E and 23.5602% F | Fed 2% inflation objective, mature industry judgment and terminal ROIC 11.50% with McArthur moat, 9.55% without. |

| ID | Research P5/P10 revenue | Modeled P5/P10 revenue | P10 growth and operating margin | Terminal return on new capital |
|---|---:|---:|---:|---:|
| A | 3,096 / 3,703 | 3,121 / 3,634 | 1.37% / 21.21% | 11.50% |
| B | 3,625 / 4,562 | 3,663 / 4,547 | 1.58% / 27.73% | 11.50% |
| C | 3,240 / 3,916 | 3,256 / 3,820 | 1.35% / 21.66% | 11.50% |
| D | 2,276 / 2,650 | 2,341 / 2,596 | 0.63% / 8.32% | 11.50% |
| E | 3,096 / 3,703 | 3,121 / 3,634 | 1.37% / 21.21% | 11.50% |
| F | 2,384 / 2,930 | 2,428 / 2,898 | 1.49% / 2.83% | 9.55% |

Balances, operating schedules and scenario value sensitivities are in 02-model-schedules.md. The complete evidence endpoint runs, treatment of operating assets and all annual inputs are reproducible in 02-model-dcf.ps1.

The final version includes the separate Westinghouse US$425m midpoint fabrication investment for calendar 2027–30. It produced $17.3263 per share with all seven original probabilities. All 60 annual opening-to-closing balance sheet checks and the five leading evidence endpoint pairs were rerun.
