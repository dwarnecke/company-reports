**Constants —** `r = 0.0488 + 0.0441 = 0.0929` (**9.29%**): Treasury 10-year nominal par yield **4.88% on 2026-11-09** ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/09/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) plus Damodaran implied U.S. ERP **4.41% on 2026-11-01**, trailing 12 months with adjusted payout ([Damodaran Online, “Equity Risk Premiums,” current monthly observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **2026-11-09**; diluted shares **616,370,916**; excess assets **$3.539bn**; `L = $35.068bn debt / $53.093bn invested capital = 66.0501%`; schedules are **USD billions**, except per-share amounts, GW and percentages.

# CoreWeave, Inc. — model stage

## Evidence convention and sources

“Fact” is directly reported; “derived” is reproduced from stated inputs; “judgment” is a model assumption. Sources were retrieved November 9, 2026 at approximately 4:30 p.m. CST.

- **S1 — SEC, CoreWeave Form 10-Q for June 30, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm). Locators: cover p.1; balance sheet p.6; operations p.7; cash flow pp.11–12; RPO Note 2 p.15; PP&E Note 5 p.21; debt Note 10 pp.27–33; equity/SBC Notes 11–13 pp.34–39; controls p.50; liquidity and indebtedness risk factors pp.92–94.
- **S2 — SEC, CoreWeave 2025 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm). Locators: statements pp.85–90; Note 1 accounting policies, including the six-year computing-equipment life; PP&E, debt, SBC and tax notes.
- **S3 — CoreWeave/SEC, Q2 2026 results.** [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000362/coreweave2q26earningspress.htm). Locators: Q2 highlights; consolidated operations; cash-flow reconciliation; GAAP/non-GAAP reconciliation.
- **S4 — CoreWeave, Q2 2026 outlook.** [Presentation](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CoreWeave-Q2-26-Earnings-Outlook-Presentation.pdf), p.3 guidance table.
- **S5 — CoreWeave, Q2 2026 call.** [Corrected transcript](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf), pp.8–10 for capex, interest, power and guidance; pp.13–14 for contracted-power targets.
- **S6 — CoreWeave, March 2026 investor presentation.** [Presentation](https://s205.q4cdn.com/133937190/files/doc_presentations/2026/Mar/02/March-2026-Investor-Presentation.pdf), pp.5–9, particularly the illustrative 80% loan-to-cost financing and deployment economics.
- **S7 — SEC, DDTL 5.5 Form 8-K.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm), Item 1.01, including contract-linked use, 1.35× DSCR covenant and material-contract default provisions.
- **S8 — SEC, September 2033 convertible-note Form 8-K.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm), Item 1.01.
- **S9 — SEC, September ATM prospectus.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm), pp. S-7–S-8 for outstanding shares, options, RSUs and warrants; offering section for the authorized 35 million shares.

## Prominent model-stage finding

The weigh-stage owner-cash-margin ranges were too optimistic under the policy’s financing rule. The error is not in the outcome definitions or probabilities; it is in failing to charge common owners for the portion of deployment investment not financed by lenders.

For example:

| Outcome | Weigh-stage P1 range | Reproduced P1 margin |
|---|---:|---:|
| O1 Platform breakout | 0%–5% | **−30.6%** |
| O2 Capacity compounder | −2%–4% | **−32.2%** |
| O3 Contract harvest | 0%–8% | **−36.2%** |
| O4 Contract impairment | −30% to −10% | **−65.5%** |
| O5 Capital restructuring | No greater than zero | **−79.9%** |

This follows mechanically from net borrowing equal to 80% or 66.0501% of net investment, interest on opening debt and no equity issuance. The five probabilities remain unchanged.

## Starting point

### Research baseline

| TTM line | Amount | Classification |
|---|---:|---|
| Revenue | 7.590 | Derived |
| Net income attributable to common | −1.928 | Derived |
| D&A | 3.991 | Derived |
| Cash capex | 20.566 | Derived |
| Working-capital investment | −3.346 | Derived; cash source |
| SBC | 0.619 | Derived; remains expensed |
| Net borrowing | 17.137 | Derived |
| Owner cash before net borrowing | −15.157 | Derived |

Source: S1 statements and S2 statements; TTM equals FY2025 plus 6M2026 less 6M2025.

### Invested capital and valuation-date bridge

June 30 operating invested capital is derived as:

`$77.070 assets − $3.539 excess assets − $20.438 non-debt operating liabilities = $53.093`.

Debt is $35.068 carrying value, giving `L = 66.0501%`. Lease liabilities remain operating-capital funding rather than debt in the numerator.

The June 30-to-November 9 stub is not valued as a future receipt:

| Stub item | Amount |
|---|---:|
| Revenue | 5.535 |
| Capex | 17.014 |
| D&A | 2.670 |
| Working-capital investment | −1.400 |
| Other reinvestment | 0.600 |
| Net investment | 13.545 |

Valuation-date opening balances are therefore:

| Balance | Amount |
|---|---:|
| Net PP&E | 61.081 |
| Operating NWC | −8.232 |
| Other operating capital | 13.789 |
| Invested capital | 66.638 |
| Debt principal used for interest | 42.151 |

The $42.151 debt figure is June principal of $35.551 plus disclosed $1.2 DDTL, $1.2 revolver and $4.2 convertible issuance, before unknown repayments. It is intentionally a mixed-date, conservative opening estimate. S1 Note 10 and subsequent events; S7; S8.

The diluted count is:

`458,871,690 Class A + 92,664,912 Class B + 23,641,274 options + 14,221,812 2019-plan RSUs + 15,106,561 2025-plan RSUs + 11,864,667 warrants = 616,370,916`.

Converts are retained as debt and excluded from shares. Unknown ATM issuance is a limitation. S1 cover; S9 pp. S-7–S-8.

---

# O1 — Platform breakout

The analytical segments are core capacity and non-GPU/platform products. Core revenue equals average active GW times revenue per GW; the split is a judgment because CoreWeave reports one segment.

## Revenue and income schedule

| P / end date | Avg/end GW | $bn/GW | Core rev. | Platform | Revenue / growth | Op. margin | EBIT | SBC | Opening debt @ rate | Interest | Tax @ rate | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 2.425 / 3.000 | 8.800 | 21.340 | 3.000 | 24.340 / n.a. | 3.0% | 0.730 | 1.460 | 42.151 @ 8.5% | 3.583 | 0.000 @ 0% | −2.853 |
| 2 / 2028-11-09 | 3.500 / 4.000 | 9.000 | 31.500 | 5.500 | 37.000 / 52.0% | 10.0% | 3.700 | 1.850 | 60.551 @ 8.0% | 4.844 | 0.000 @ 10% | −1.144 |
| 3 / 2029-11-09 | 4.500 / 5.000 | 9.100 | 40.950 | 8.500 | 49.450 / 33.6% | 15.0% | 7.418 | 1.978 | 71.591 @ 7.5% | 5.369 | 0.369 @ 18% | 1.680 |
| 4 / 2030-11-09 | 5.400 / 5.800 | 9.100 | 49.140 | 12.000 | 61.140 / 23.6% | 18.0% | 11.005 | 1.834 | 76.071 @ 7.0% | 5.325 | 1.420 @ 25% | 4.260 |
| 5 / 2031-11-09 | 6.150 / 6.500 | 9.000 | 55.350 | 16.000 | 71.350 / 16.7% | 20.0% | 14.270 | 1.784 | 74.871 @ 6.8% | 5.091 | 2.295 @ 25% | 6.884 |
| 6 / 2032-11-09 | 6.550 / 6.600 | 8.900 | 58.295 | 20.000 | 78.295 / 9.7% | 21.0% | 16.442 | 1.566 | 69.191 @ 6.5% | 4.497 | 2.986 @ 25% | 8.958 |
| 7 / 2033-11-09 | 6.600 / 6.600 | 8.800 | 58.080 | 23.500 | 81.580 / 4.2% | 18.0% | 14.684 | 1.632 | 62.071 @ 6.3% | 3.910 | 2.693 @ 25% | 8.080 |
| 8 / 2034-11-09 | 6.600 / 6.600 | 8.700 | 57.420 | 26.500 | 83.920 / 2.9% | 14.0% | 11.749 | 1.678 | 55.031 @ 6.2% | 3.412 | 2.084 @ 25% | 6.253 |
| 9 / 2035-11-09 | 6.600 / 6.600 | 8.600 | 56.760 | 29.000 | 85.760 / 2.2% | 10.0% | 8.576 | 1.715 | 48.791 @ 6.1% | 2.976 | 1.400 @ 25% | 4.200 |
| 10 / 2036-11-09 | 6.600 / 6.600 | 8.500 | 56.100 | 31.000 | 87.100 / 1.6% | 6.5% | 5.662 | 1.742 | 43.751 @ 6.0% | 2.625 | 0.759 @ 25% | 2.277 |

## Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Other reinv. | Net investment | Finance share | Net borrowing | Owner cash / margin | PP&E | NWC | Other capital | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −2.853 | 10.000 | 35.000 | −3.000 | 1.000 | 23.000 | 80% | 18.400 | −7.453 / −30.6% | 86.081 | −11.232 | 14.789 | 89.638 | 60.551 |
| 2 | −1.144 | 15.000 | 30.000 | −2.000 | 0.800 | 13.800 | 80% | 11.040 | −3.904 / −10.6% | 101.081 | −13.232 | 15.589 | 103.438 | 71.591 |
| 3 | 1.680 | 19.000 | 25.000 | −1.000 | 0.600 | 5.600 | 80% | 4.480 | 0.560 / 1.1% | 107.081 | −14.232 | 16.189 | 109.038 | 76.071 |
| 4 | 4.260 | 22.000 | 20.000 | 0.000 | 0.500 | −1.500 | 80% | −1.200 | 4.560 / 7.5% | 105.081 | −14.232 | 16.689 | 107.538 | 74.871 |
| 5 | 6.884 | 23.000 | 15.000 | 0.500 | 0.400 | −7.100 | 80% | −5.680 | 8.304 / 11.6% | 97.081 | −13.732 | 17.089 | 100.438 | 69.191 |
| 6 | 8.958 | 22.000 | 12.000 | 0.800 | 0.300 | −8.900 | 80% | −7.120 | 10.738 / 13.7% | 87.081 | −12.932 | 17.389 | 91.538 | 62.071 |
| 7 | 8.080 | 20.000 | 10.000 | 1.000 | 0.200 | −8.800 | 80% | −7.040 | 9.840 / 12.1% | 77.081 | −11.932 | 17.589 | 82.738 | 55.031 |
| 8 | 6.253 | 18.000 | 9.000 | 1.000 | 0.200 | −7.800 | 80% | −6.240 | 7.813 / 9.3% | 68.081 | −10.932 | 17.789 | 74.938 | 48.791 |
| 9 | 4.200 | 16.000 | 8.500 | 1.000 | 0.200 | −6.300 | 80% | −5.040 | 5.460 / 6.4% | 60.581 | −9.932 | 17.989 | 68.638 | 43.751 |
| 10 | 2.277 | 14.000 | 8.200 | 1.000 | 0.200 | −4.600 | 80% | −3.680 | 3.197 / 3.7% | 54.781 | −8.932 | 18.189 | 64.038 | 40.071 |

Owner cash is always `NI + D&A − capex − ΔWC − other reinvestment + net borrowing`. SBC is already expensed and is not added back.

## Period-1 component bridge

| Component | Revenue | Operating margin | EBIT | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| Q4 2026 remaining 52/92 | 2.612 | −2.0% | −0.052 | 5.869 | 1.130 | 0 |
| Q1 2027 | 4.700 | 0.0% | 0.000 | 8.000 | 2.100 | 0 |
| Q2 2027 | 5.600 | 2.0% | 0.112 | 8.000 | 2.300 | 0 |
| Q3 2027 | 6.500 | 4.0% | 0.260 | 8.000 | 2.600 | 0 |
| Q4 2027 first 40/91 | 4.928 | 8.3% | 0.410 | 5.131 | 1.870 | 0 |
| **P1** | **24.340** | **3.0%** | **0.730** | **35.000** | **10.000** | **0** |

## Partition tests

Thresholds: O4 loss is a qualifying contract loss of at least 10%; O1 requires platform revenue ≥15% or platform gross profit ≥20%, repeat adoption, owner-cash margin ≥10% and non-positive borrowing for two consecutive periods. O2 requires ≥3 GW by P5, post-P3 renewal, three capacity-growth observations in P6–P10 and reusable old fleets.

| P | O5 | Loss% / O4-ever | Platform rev./GP | Repeat | OCF margin | NB≤0 | O1 resolved | End GW | P5 test | Renew | Growth count | Reuse | O2 | O3 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0% / 0 | 12.3% / 20.7% | 0 | −30.6% | 0 | 0 | 3.0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 2 | 0 | 0% / 0 | 14.9% / 24.5% | 0 | −10.6% | 0 | 0 | 4.0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 3 | 0 | 0% / 0 | 17.2% / 27.8% | 0 | 1.1% | 0 | 0 | 5.0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 4 | 0 | 0% / 0 | 19.6% / 31.2% | 1 | 7.5% | 1 | 0 | 5.8 | 0 | 1 | 0 | 1 | 0 | 0 |
| 5 | 0 | 0% / 0 | 22.4% / 34.9% | 1 | 11.6% | 1 | 0 | 6.5 | 1 | 1 | 0 | 1 | 0 | 0 |
| 6 | 0 | 0% / 0 | 25.5% / 38.9% | 1 | 13.7% | 1 | **1** | 6.6 | 1 | 1 | 1 | 1 | 0 | 0 |
| 7 | 0 | 0% / 0 | 28.8% / 42.9% | 1 | 12.1% | 1 | 1 | 6.6 | 1 | 1 | 1 | 1 | 0 | 0 |
| 8 | 0 | 0% / 0 | 31.6% / 46.2% | 1 | 9.3% | 1 | 1 | 6.6 | 1 | 1 | 1 | 1 | 0 | 0 |
| 9 | 0 | 0% / 0 | 33.8% / 48.7% | 1 | 6.4% | 1 | 1 | 6.6 | 1 | 1 | 1 | 1 | 0 | 0 |
| 10 | 0 | 0% / 0 | 35.6% / 50.6% | 1 | 3.7% | 1 | 1 | 6.6 | 1 | 1 | 1 | 1 | 0 | 0 |

The O1 test resolves at P6. O2 fails because capacity grows in only one of P6–P10.

## Terminal and valuation

| Terminal P11 item | Amount |
|---|---:|
| Revenue / growth | 89.278 / 2.50% |
| Operating margin / EBIT | 6.5% / 5.803 |
| Interest / tax / net income | 2.404 / 0.850 / 2.549 |
| D&A / capex / ΔWC / other | 14.350 / 15.721 / 0.025 / 0.205 |
| Net investment / net borrowing | 1.601 / 1.281 |
| Owner cash | 2.229 |
| Reinvestment rate | 36.78% |
| `g / reinvestment rate` | 6.80% |
| Balance-sheet ROC | 6.63% |

Both return measures are below `r = 9.29%`; no structural terminal moat is assumed.

| Valuation item | Amount |
|---|---:|
| PV P1–P10 owner cash | 18.057 |
| Terminal value at P10 | 32.826 |
| PV terminal value | 13.503 |
| Excess assets | 3.539 |
| Equity value | 35.098 |
| **Per share** | **$56.94** |
| Per share with net borrowing zero | $37.64 |
| `r − 100 bp` / `r + 100 bp` | $65.79 / $50.07 |
| P7 ratios held through terminal | $170.06 |

The no-fade sensitivity holds the P7 18.0% operating margin, 24.5% D&A/revenue, 12.3% capex/revenue, 1.2% working-capital-investment/revenue and 0.2% other-reinvestment/revenue ratios. Its very large value shows why the base fade is essential.

---

# O2 — Capacity compounder

## Revenue and income schedule

| P / end date | Avg/end GW | $bn/GW | Core rev. | Platform | Revenue / growth | Op. margin | EBIT | SBC | Opening debt @ rate | Interest | Tax @ rate | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 2.475 / 3.100 | 9.200 | 22.770 | 1.500 | 24.270 / n.a. | 4.0% | 0.971 | 1.456 | 42.151 @ 8.5% | 3.583 | 0.000 @ 0% | −2.612 |
| 2 / 2028-11-09 | 3.800 / 4.500 | 9.400 | 35.720 | 2.500 | 38.220 / 57.5% | 10.0% | 3.822 | 1.911 | 62.951 @ 8.2% | 5.162 | 0.000 @ 10% | −1.340 |
| 3 / 2029-11-09 | 5.400 / 6.300 | 9.500 | 51.300 | 3.500 | 54.800 / 43.4% | 14.0% | 7.672 | 2.192 | 82.791 @ 8.0% | 6.623 | 0.189 @ 18% | 0.860 |
| 4 / 2030-11-09 | 7.150 / 8.000 | 9.400 | 67.210 | 4.500 | 71.710 / 30.9% | 16.0% | 11.474 | 2.151 | 96.951 @ 7.8% | 7.562 | 0.978 @ 25% | 2.934 |
| 5 / 2031-11-09 | 8.600 / 9.200 | 9.200 | 79.120 | 5.500 | 84.620 / 18.0% | 17.0% | 14.385 | 2.116 | 103.831 @ 7.5% | 7.787 | 1.650 @ 25% | 4.949 |
| 6 / 2032-11-09 | 9.700 / 10.200 | 9.000 | 87.300 | 6.500 | 93.800 / 10.8% | 16.0% | 15.008 | 1.876 | 104.631 @ 7.3% | 7.638 | 1.842 @ 25% | 5.527 |
| 7 / 2033-11-09 | 10.600 / 11.000 | 8.800 | 93.280 | 7.500 | 100.780 / 7.4% | 13.0% | 13.101 | 2.016 | 99.991 @ 7.1% | 7.099 | 1.501 @ 25% | 4.502 |
| 8 / 2034-11-09 | 11.300 / 11.600 | 8.600 | 97.180 | 8.000 | 105.180 / 4.4% | 10.0% | 10.518 | 2.104 | 92.231 @ 7.0% | 6.456 | 1.015 @ 25% | 3.046 |
| 9 / 2035-11-09 | 11.800 / 12.000 | 8.400 | 99.120 | 8.500 | 107.620 / 2.3% | 7.5% | 8.072 | 2.152 | 83.591 @ 6.9% | 5.768 | 0.576 @ 25% | 1.728 |
| 10 / 2036-11-09 | 12.150 / 12.300 | 8.200 | 99.630 | 9.000 | 108.630 / 0.9% | 5.0% | 5.432 | 2.173 | 75.751 @ 6.8% | 5.151 | 0.070 @ 25% | 0.210 |

## Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Other reinv. | Net investment | Finance share | Net borrowing | Owner cash / margin | PP&E | NWC | Other capital | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −2.612 | 10.000 | 38.000 | −3.000 | 1.000 | 26.000 | 80% | 20.800 | −7.812 / −32.2% | 89.081 | −11.232 | 14.789 | 92.638 | 62.951 |
| 2 | −1.340 | 16.000 | 42.000 | −2.000 | 0.800 | 24.800 | 80% | 19.840 | −6.300 / −16.5% | 115.081 | −13.232 | 15.589 | 117.438 | 82.791 |
| 3 | 0.860 | 22.000 | 40.000 | −1.000 | 0.700 | 17.700 | 80% | 14.160 | −2.680 / −4.9% | 133.081 | −14.232 | 16.289 | 135.138 | 96.951 |
| 4 | 2.934 | 27.000 | 35.000 | 0.000 | 0.600 | 8.600 | 80% | 6.880 | 1.214 / 1.7% | 141.081 | −14.232 | 16.889 | 143.738 | 103.831 |
| 5 | 4.949 | 30.000 | 30.000 | 0.500 | 0.500 | 1.000 | 80% | 0.800 | 4.749 / 5.6% | 141.081 | −13.732 | 17.389 | 144.738 | 104.631 |
| 6 | 5.527 | 31.000 | 24.000 | 0.800 | 0.400 | −5.800 | 80% | −4.640 | 6.687 / 7.1% | 134.081 | −12.932 | 17.789 | 138.938 | 99.991 |
| 7 | 4.502 | 30.000 | 19.000 | 1.000 | 0.300 | −9.700 | 80% | −7.760 | 6.442 / 6.4% | 123.081 | −11.932 | 18.089 | 129.238 | 92.231 |
| 8 | 3.046 | 27.000 | 15.000 | 1.000 | 0.200 | −10.800 | 80% | −8.640 | 5.206 / 4.9% | 111.081 | −10.932 | 18.289 | 118.438 | 83.591 |
| 9 | 1.728 | 23.000 | 12.000 | 1.000 | 0.200 | −9.800 | 80% | −7.840 | 3.688 / 3.4% | 100.081 | −9.932 | 18.489 | 108.638 | 75.751 |
| 10 | 0.210 | 19.000 | 10.000 | 1.000 | 0.200 | −7.800 | 80% | −6.240 | 1.770 / 1.6% | 91.081 | −8.932 | 18.689 | 100.838 | 69.511 |

## Period-1 component bridge

| Component | Revenue | Operating margin | EBIT | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| Q4 2026 remaining 52/92 | 2.612 | −2.0% | −0.052 | 5.869 | 1.130 | 0 |
| Q1 2027 | 4.600 | 1.0% | 0.046 | 9.000 | 2.100 | 0 |
| Q2 2027 | 5.600 | 3.0% | 0.168 | 9.000 | 2.300 | 0 |
| Q3 2027 | 6.600 | 5.0% | 0.330 | 8.500 | 2.600 | 0 |
| Q4 2027 first 40/91 | 4.858 | 9.9% | 0.479 | 5.631 | 1.870 | 0 |
| **P1** | **24.270** | **4.0%** | **0.971** | **38.000** | **10.000** | **0** |

## Partition tests

| P | O5 | Loss% / O4-ever | Platform rev./GP | Repeat | OCF margin | NB≤0 | O1 | End GW | P5 test | Renew | Growth count | Reuse | O2 resolved | O3 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0% / 0 | 6.2% / 9.4% | 0 | −32.2% | 0 | 0 | 3.1 | 0 | 0 | 0 | 1 | 0 | 0 |
| 2 | 0 | 0% / 0 | 6.5% / 9.9% | 0 | −16.5% | 0 | 0 | 4.5 | 0 | 0 | 0 | 1 | 0 | 0 |
| 3 | 0 | 0% / 0 | 6.4% / 9.7% | 0 | −4.9% | 0 | 0 | 6.3 | 0 | 0 | 0 | 1 | 0 | 0 |
| 4 | 0 | 0% / 0 | 6.3% / 9.5% | 0 | 1.7% | 0 | 0 | 8.0 | 0 | 1 | 0 | 1 | 0 | 0 |
| 5 | 0 | 0% / 0 | 6.5% / 9.8% | 0 | 5.6% | 0 | 0 | 9.2 | 1 | 1 | 0 | 1 | 0 | 0 |
| 6 | 0 | 0% / 0 | 6.9% / 10.5% | 0 | 7.1% | 1 | 0 | 10.2 | 1 | 1 | 1 | 1 | 0 | 0 |
| 7 | 0 | 0% / 0 | 7.4% / 11.2% | 0 | 6.4% | 1 | 0 | 11.0 | 1 | 1 | 2 | 1 | 0 | 0 |
| 8 | 0 | 0% / 0 | 7.6% / 11.5% | 0 | 4.9% | 1 | 0 | 11.6 | 1 | 1 | 3 | 1 | 0 | 0 |
| 9 | 0 | 0% / 0 | 7.9% / 11.9% | 0 | 3.4% | 1 | 0 | 12.0 | 1 | 1 | 4 | 1 | 0 | 0 |
| 10 | 0 | 0% / 0 | 8.3% / 12.4% | 0 | 1.6% | 1 | 0 | 12.3 | 1 | 1 | 5 | 1 | **1** | 0 |

O2 resolves at P10. It never approaches the O1 platform threshold.

## Terminal and valuation

| Terminal P11 item | Amount |
|---|---:|
| Revenue / growth | 111.346 / 2.50% |
| Operating margin / EBIT | 5.0% / 5.567 |
| Interest / tax / net income | 4.727 / 0.210 / 0.630 |
| D&A / capex / ΔWC / other | 19.475 / 21.766 / 0.025 / 0.205 |
| Net investment / net borrowing | 2.521 / 2.017 |
| Owner cash | 0.126 |
| Reinvestment rate | 60.38% |
| `g / reinvestment rate` | 4.14% |
| Balance-sheet ROC | 4.04% |

| Valuation item | Amount |
|---|---:|
| PV P1–P10 owner cash | 1.748 |
| Terminal value at P10 | 1.859 |
| PV terminal value | 0.765 |
| Excess assets | 3.539 |
| Equity value | 6.051 |
| **Per share** | **$9.82** |
| Per share with net borrowing zero | **$0.00** |
| Unfloored zero-borrowing value | Negative |
| `r − 100 bp` / `r + 100 bp` | $11.49 / $8.35 |
| P7 ratios held through terminal | $112.30 |

The no-fade case holds P7 ratios of 13.0% operating margin, 29.8% D&A/revenue, 18.9% capex/revenue, 1.0% working-capital investment/revenue and 0.3% other reinvestment/revenue. The $112.30 sensitivity versus $9.82 base is the principal model risk.

---

# O3 — Contract harvest

## Revenue and income schedule

| P / end date | Avg/end GW | $bn/GW | Core | Platform | Revenue / growth | Op. margin | EBIT | SBC | Opening debt @ rate | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 2.275 / 2.700 | 8.800 | 20.020 | 0.800 | 20.820 / n.a. | 3.0% | 0.625 | 1.249 | 42.151 @ 8.5% | 3.583 | 0 | −2.958 |
| 2 / 2028-11-09 | 2.850 / 3.000 | 8.800 | 25.080 | 1.000 | 26.080 / 25.3% | 9.0% | 2.347 | 1.304 | 51.068 @ 8.7% | 4.443 | 0 | −2.096 |
| 3 / 2029-11-09 | 3.050 / 3.100 | 8.500 | 25.925 | 1.200 | 27.125 / 4.0% | 12.0% | 3.255 | 1.085 | 53.313 @ 9.0% | 4.798 | 0 | −1.543 |
| 4 / 2030-11-09 | 3.050 / 3.000 | 8.000 | 24.400 | 1.300 | 25.700 / −5.3% | 10.0% | 2.570 | 0.771 | 50.870 @ 9.2% | 4.680 | 0 | −2.110 |
| 5 / 2031-11-09 | 2.850 / 2.700 | 7.300 | 20.805 | 1.200 | 22.005 / −14.4% | 7.0% | 1.540 | 0.660 | 46.378 @ 9.4% | 4.360 | 0 | −2.819 |
| 6 / 2032-11-09 | 2.500 / 2.300 | 6.700 | 16.750 | 1.000 | 17.750 / −19.3% | 4.0% | 0.710 | 0.533 | 41.821 @ 9.5% | 3.973 | 0 | −3.263 |
| 7 / 2033-11-09 | 2.100 / 1.900 | 6.200 | 13.020 | 0.800 | 13.820 / −22.1% | 1.0% | 0.138 | 0.415 | 37.924 @ 9.5% | 3.603 | 0 | −3.465 |
| 8 / 2034-11-09 | 1.750 / 1.600 | 5.800 | 10.150 | 0.600 | 10.750 / −22.2% | −2.0% | −0.215 | 0.323 | 35.018 @ 9.5% | 3.327 | 0 | −3.542 |
| 9 / 2035-11-09 | 1.500 / 1.400 | 5.500 | 8.250 | 0.500 | 8.750 / −18.6% | −4.0% | −0.350 | 0.263 | 32.772 @ 9.5% | 3.113 | 0 | −3.463 |
| 10 / 2036-11-09 | 1.350 / 1.300 | 5.300 | 7.155 | 0.400 | 7.555 / −13.7% | −5.0% | −0.378 | 0.227 | 31.319 @ 9.5% | 2.975 | 0 | −3.353 |

## Owner cash and operating balance sheet

| P | NI | D&A | Capex | ΔWC | Other | Net investment | Finance share | Net borrowing | Owner cash / margin | PP&E | NWC | Other cap. | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −2.958 | 10.000 | 25.000 | −2.000 | 0.500 | 13.500 | 66.05% | 8.917 | −7.541 / −36.2% | 76.081 | −10.232 | 14.289 | 80.138 | 51.068 |
| 2 | −2.096 | 14.000 | 18.000 | −1.000 | 0.400 | 3.400 | 66.05% | 2.246 | −3.250 / −12.5% | 80.081 | −11.232 | 14.689 | 83.538 | 53.313 |
| 3 | −1.543 | 16.000 | 12.000 | 0.000 | 0.300 | −3.700 | 66.05% | −2.444 | −0.287 / −1.1% | 76.081 | −11.232 | 14.989 | 79.838 | 50.870 |
| 4 | −2.110 | 16.000 | 8.000 | 1.000 | 0.200 | −6.800 | 66.05% | −4.491 | 0.199 / 0.8% | 68.081 | −10.232 | 15.189 | 73.038 | 46.378 |
| 5 | −2.819 | 14.000 | 5.000 | 2.000 | 0.100 | −6.900 | 66.05% | −4.557 | −0.477 / −2.2% | 59.081 | −8.232 | 15.289 | 66.138 | 41.821 |
| 6 | −3.263 | 11.000 | 3.000 | 2.000 | 0.100 | −5.900 | 66.05% | −3.897 | −1.260 / −7.1% | 51.081 | −6.232 | 15.389 | 60.238 | 37.924 |
| 7 | −3.465 | 8.000 | 2.000 | 1.500 | 0.100 | −4.400 | 66.05% | −2.906 | −1.971 / −14.3% | 45.081 | −4.732 | 15.489 | 55.838 | 35.018 |
| 8 | −3.542 | 6.000 | 1.500 | 1.000 | 0.100 | −3.400 | 66.05% | −2.246 | −2.387 / −22.2% | 40.581 | −3.732 | 15.589 | 52.438 | 32.772 |
| 9 | −3.463 | 4.000 | 1.200 | 0.500 | 0.100 | −2.200 | 66.05% | −1.453 | −2.716 / −31.0% | 37.781 | −3.232 | 15.689 | 50.238 | 31.319 |
| 10 | −3.353 | 3.000 | 1.000 | 0.200 | 0.100 | −1.700 | 66.05% | −1.123 | −2.776 / −36.7% | 35.781 | −3.032 | 15.789 | 48.538 | 30.196 |

## Period-1 component bridge

| Component | Revenue | Operating margin | EBIT | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| Q4 2026 remaining | 2.612 | −2.0% | −0.052 | 5.869 | 1.130 | 0 |
| Q1 2027 | 4.500 | 0.0% | 0.000 | 6.000 | 2.100 | 0 |
| Q2 2027 | 4.800 | 2.0% | 0.096 | 5.000 | 2.300 | 0 |
| Q3 2027 | 5.000 | 4.0% | 0.200 | 4.500 | 2.600 | 0 |
| Q4 2027 first 40/91 | 3.908 | 9.7% | 0.381 | 3.631 | 1.870 | 0 |
| **P1** | **20.820** | **3.0%** | **0.625** | **25.000** | **10.000** | **0** |

## Partition tests

| P | O5 | Loss/O4 | Platform rev./GP | Repeat | OCF margin | NB≤0 | O1 | End GW | P5 | Renew | Growth count | Reuse | O2 | O3 residual |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0% / 0 | 3.8% / 5.9% | 0 | −36.2% | 0 | 0 | 2.7 | 0 | 0 | 0 | 1 | 0 | 0 |
| 2 | 0 | 0% / 0 | 3.8% / 5.9% | 0 | −12.5% | 0 | 0 | 3.0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 3 | 0 | 0% / 0 | 4.4% / 6.7% | 0 | −1.1% | 1 | 0 | 3.1 | 0 | 0 | 0 | 1 | 0 | 0 |
| 4 | 0 | 0% / 0 | 5.1% / 7.7% | 0 | 0.8% | 1 | 0 | 3.0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 5 | 0 | 0% / 0 | 5.5% / 8.3% | 0 | −2.2% | 1 | 0 | 2.7 | 0 | 0 | 0 | 1 | 0 | 0 |
| 6 | 0 | 0% / 0 | 5.6% / 8.5% | 0 | −7.1% | 1 | 0 | 2.3 | 0 | 0 | 0 | 1 | 0 | 0 |
| 7 | 0 | 0% / 0 | 5.8% / 8.8% | 0 | −14.3% | 1 | 0 | 1.9 | 0 | 0 | 0 | 1 | 0 | 0 |
| 8 | 0 | 0% / 0 | 5.6% / 8.5% | 0 | −22.2% | 1 | 0 | 1.6 | 0 | 0 | 0 | 1 | 0 | 0 |
| 9 | 0 | 0% / 0 | 5.7% / 8.7% | 0 | −31.0% | 1 | 0 | 1.4 | 0 | 0 | 0 | 1 | 0 | 0 |
| 10 | 0 | 0% / 0 | 5.3% / 8.0% | 0 | −36.7% | 1 | 0 | 1.3 | 0 | 0 | 0 | 1 | 0 | **1** |

## Terminal and valuation

| Terminal P11 item | Amount |
|---|---:|
| Revenue / growth | 7.404 / −2.00% |
| Operating margin / EBIT | −5.0% / −0.370 |
| Interest / net income | 2.869 / −3.239 |
| D&A / capex / ΔWC / other | 2.940 / 1.875 / −0.004 / 0.098 |
| Net investment / net borrowing | −0.971 / −0.641 |
| Owner cash | −2.909 |

Return-on-new-capital measures are not economically meaningful because both operating profit and terminal reinvestment are negative.

| Valuation item | Amount |
|---|---:|
| PV P1–P10 | −15.341 |
| Terminal value at P10 / PV | −25.768 / −10.599 |
| Excess assets | 3.539 |
| Unfloored equity / per share | −22.402 / −$36.34 |
| **Floored per share** | **$0.00** |
| Net borrowing zero | $0.00 |
| `r ± 100 bp` | $0.00 / $0.00 |
| P7 ratios held | $0.00 |

---

# O4 — Contract impairment

## Revenue and income schedule

| P / end date | Avg/end GW | $bn/GW | Core | Platform | Revenue / growth | Op. margin | EBIT | SBC | Opening debt @ rate | Interest | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 2.125 / 2.400 | 7.500 | 15.938 | 0.500 | 16.438 / n.a. | −12% | −1.973 | 1.151 | 42.151 @ 10% | 4.215 | −6.188 |
| 2 / 2028-11-09 | 2.450 / 2.500 | 7.000 | 17.150 | 0.600 | 17.750 / 8.0% | −20% | −3.550 | 1.243 | 51.068 @ 11% | 5.617 | −9.167 |
| 3 / 2029-11-09 | 2.400 / 2.300 | 6.500 | 15.600 | 0.600 | 16.200 / −8.7% | −15% | −2.430 | 0.972 | 51.068 @ 12% | 6.128 | −8.558 |
| 4 / 2030-11-09 | 2.150 / 2.000 | 6.000 | 12.900 | 0.500 | 13.400 / −17.3% | −10% | −1.340 | 0.804 | 51.068 @ 12% | 6.128 | −7.468 |
| 5 / 2031-11-09 | 1.900 / 1.800 | 5.800 | 11.020 | 0.400 | 11.420 / −14.8% | −7% | −0.799 | 0.571 | 51.068 @ 12% | 6.128 | −6.928 |
| 6 / 2032-11-09 | 1.700 / 1.600 | 5.700 | 9.690 | 0.300 | 9.990 / −12.5% | −5% | −0.500 | 0.500 | 51.068 @ 12% | 6.128 | −6.628 |
| 7 / 2033-11-09 | 1.550 / 1.500 | 5.600 | 8.680 | 0.300 | 8.980 / −10.1% | −3% | −0.269 | 0.449 | 51.068 @ 12% | 6.128 | −6.398 |
| 8 / 2034-11-09 | 1.450 / 1.400 | 5.500 | 7.975 | 0.200 | 8.175 / −9.0% | −2% | −0.164 | 0.409 | 51.068 @ 12% | 6.128 | −6.292 |
| 9 / 2035-11-09 | 1.400 / 1.400 | 5.400 | 7.560 | 0.200 | 7.760 / −5.1% | −2% | −0.155 | 0.388 | 51.068 @ 12% | 6.128 | −6.283 |
| 10 / 2036-11-09 | 1.400 / 1.400 | 5.300 | 7.420 | 0.200 | 7.620 / −1.8% | −2% | −0.152 | 0.381 | 51.068 @ 12% | 6.128 | −6.281 |

Tax is zero because pretax income is negative and no tax benefit is recognized.

## Owner cash and operating balance sheet

| P | NI | D&A | Capex | ΔWC | Other | Net inv. | Finance share | Net borrowing | Owner cash / margin | PP&E | NWC | Other cap. | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | −6.188 | 10.000 | 22.000 | 1.000 | 0.500 | 13.500 | 66.05% | 8.917 | −10.771 / −65.5% | 73.081 | −7.232 | 14.289 | 80.138 | 51.068 |
| 2 | −9.167 | 13.000 | 12.000 | 3.000 | 0.500 | 2.500 | 0% | 0 | −11.667 / −65.7% | 72.081 | −4.232 | 14.789 | 82.638 | 51.068 |
| 3 | −8.558 | 13.000 | 6.000 | 3.000 | 0.400 | −3.600 | 0% | 0 | −4.958 / −30.6% | 65.081 | −1.232 | 15.189 | 79.038 | 51.068 |
| 4 | −7.468 | 11.000 | 4.000 | 2.000 | 0.300 | −4.700 | 0% | 0 | −2.768 / −20.7% | 58.081 | 0.768 | 15.489 | 74.338 | 51.068 |
| 5 | −6.928 | 9.000 | 3.000 | 1.000 | 0.200 | −4.800 | 0% | 0 | −2.128 / −18.6% | 52.081 | 1.768 | 15.689 | 69.538 | 51.068 |
| 6 | −6.628 | 7.000 | 2.000 | 0.500 | 0.100 | −4.400 | 0% | 0 | −2.228 / −22.3% | 47.081 | 2.268 | 15.789 | 65.138 | 51.068 |
| 7 | −6.398 | 5.000 | 1.500 | 0.200 | 0.100 | −3.200 | 0% | 0 | −3.198 / −35.6% | 43.581 | 2.468 | 15.889 | 61.938 | 51.068 |
| 8 | −6.292 | 4.000 | 1.200 | 0.000 | 0.100 | −2.700 | 0% | 0 | −3.592 / −43.9% | 40.781 | 2.468 | 15.989 | 59.238 | 51.068 |
| 9 | −6.283 | 3.000 | 1.000 | 0.000 | 0.100 | −1.900 | 0% | 0 | −4.383 / −56.5% | 38.781 | 2.468 | 16.089 | 57.338 | 51.068 |
| 10 | −6.281 | 2.500 | 1.000 | 0.000 | 0.100 | −1.400 | 0% | 0 | −4.881 / −64.0% | 37.281 | 2.468 | 16.189 | 55.938 | 51.068 |

## Period-1 component bridge

| Component | Revenue | Operating margin | EBIT | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| Q4 2026 remaining | 2.200 | −5.0% | −0.110 | 4.000 | 1.130 | 0 |
| Q1 2027 | 3.800 | −8.0% | −0.304 | 5.000 | 2.100 | 0 |
| Q2 2027 | 3.800 | −12.0% | −0.456 | 5.000 | 2.300 | 0 |
| Q3 2027 | 3.800 | −15.0% | −0.570 | 4.500 | 2.600 | 0 |
| Q4 2027 first 40/91 | 2.838 | −18.8% | −0.533 | 3.500 | 1.870 | 0 |
| **P1** | **16.438** | **−12.0%** | **−1.973** | **22.000** | **10.000** | **0** |

## Partition tests

| P | O5 | Contract loss | O4-ever | Platform rev./GP | O1 | End GW | P5 | Renew | Growth count | Reuse | O2 | O3 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0% | 0 | 3.0% / 4.8% | 0 | 2.4 | 0 | 0 | 0 | 1 | 0 | 0 |
| 2 | 0 | **15%** | **1** | 3.4% / 5.3% | 0 | 2.5 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 0 | 12% | 1 | 3.7% / 5.8% | 0 | 2.3 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 0 | 10% | 1 | 3.7% / 5.8% | 0 | 2.0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 0 | 8% | 1 | 3.5% / 5.5% | 0 | 1.8 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 0 | 5% | 1 | 3.0% / 4.7% | 0 | 1.6 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 0 | 3% | 1 | 3.3% / 5.2% | 0 | 1.5 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 0 | 2% | 1 | 2.4% / 3.9% | 0 | 1.4 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 0 | 2% | 1 | 2.6% / 4.1% | 0 | 1.4 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 0 | 2% | 1 | 2.6% / 4.1% | 0 | 1.4 | 0 | 0 | 0 | 0 | 0 | 0 |

O4 resolves in P2 and remains assigned even after the annual loss percentage falls below 10%.

## Terminal and valuation

Terminal revenue is $7.620, growth 0%, operating margin −2%, net income and owner cash −$6.281. Terminal net investment and borrowing are zero.

| Valuation item | Amount |
|---|---:|
| PV P1–P10 | −35.493 |
| Terminal value at P10 / PV | −67.605 / −27.808 |
| Excess assets | 3.539 |
| Unfloored equity / per share | −59.763 / −$96.96 |
| **Floored per share** | **$0.00** |
| Net borrowing zero | $0.00 |
| `r ± 100 bp` | $0.00 / $0.00 |
| P7 ratios held | $0.00 |

---

# O5 — Capital restructuring

The representative path enters restructuring at P2. Common recovery is a **zero judgment**: secured debt, unsecured debt and leases rank ahead of common, and the trigger assumes impaired asset realizations. The model includes pre-event owner funding, adds the policy-required excess assets once, and floors common equity at zero.

## Schedule

| P / end date | Avg/end GW | Core / platform revenue | Total revenue | Op. margin | EBIT | Opening debt @ rate | Interest | NI | D&A | Capex | ΔWC | Other | Net inv. | Net borrow | Owner cash | IC / debt close |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 2.025 / 2.200 | 14.175 / 0.500 | 14.675 | −20% | −2.935 | 42.151 @ 12% | 5.058 | −7.993 | 10.000 | 18.000 | 2.000 | 1.000 | 11.000 | 7.266 | −11.728 | 77.638 / 49.417 |
| 2 / 2028-11-09 | 2.000 / 1.800 | 10.000 / 0.300 | 10.300 | −40% | −4.120 | 49.417 @ 15% | 7.412 | −11.532 | 11.000 | 4.000 | 3.000 | 1.000 | −3.000 | 0 | −8.532 | 74.638 / 49.417 |
| 3 / 2029-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 4 / 2030-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 5 / 2031-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 6 / 2032-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 7 / 2033-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 8 / 2034-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 9 / 2035-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |
| 10 / 2036-11-09 | 0 / 0 | 0 / 0 | 0 | 0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 / 0 |

## Period-1 component bridge

| Component | Revenue | Operating margin | EBIT | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| Q4 2026 remaining | 2.000 | −8.0% | −0.160 | 3.500 | 1.130 | 0 |
| Q1 2027 | 3.500 | −12.0% | −0.420 | 4.000 | 2.100 | 0 |
| Q2 2027 | 3.300 | −20.0% | −0.660 | 4.000 | 2.300 | 0 |
| Q3 2027 | 3.300 | −25.0% | −0.825 | 3.500 | 2.600 | 0 |
| Q4 2027 first 40/91 | 2.575 | −33.8% | −0.870 | 3.000 | 1.870 | 0 |
| **P1** | **14.675** | **−20.0%** | **−2.935** | **18.000** | **10.000** | **0** |

## Partition tests and value

The P2 20% contract-loss condition also satisfies O4, but the partition’s first-priority restructuring test assigns the future to O5.

| P | Restructuring | Contract loss / O4-ever | Assigned outcome |
|---|---:|---:|---|
| 1 | 0 | 0% / 0 | Not resolved |
| 2 | **1** | 20% / 1 | **O5** |
| 3–10 | 1 | historical O4 condition remains | O5 by priority |

| Valuation item | Amount |
|---|---:|
| PV pre-event owner cash | −17.874 |
| Common recovery | 0 |
| Excess assets | 3.539 |
| Unfloored equity / per share | −14.335 / −$23.26 |
| **Floored per share** | **$0.00** |
| Net borrowing zero | $0.00 |
| `r ± 100 bp` | $0.00 / $0.00 |

---

# Period-1 comparisons and justifications

The common actual and guidance anchors are:

- Q2 annualized revenue: `4 × $2.575bn = $10.300bn`.
- Q2 GAAP operating margin excluding the $1m acquisition cost: approximately **−1.9%**.
- Q2 annualized capex: `4 × $9.4bn = $37.600bn`.
- Q2 annualized D&A: `4 × $1.393bn = $5.572bn`.
- Q2 annualized tax provision: `4 × $0.062bn = $0.248bn`.
- Q3 guidance: revenue $3.45–$3.60bn, adjusted operating income $0.200–$0.260bn, interest $0.860–$0.940bn and capex $11.5–$13.5bn.
- FY2026 guidance: revenue $12.4–$13.2bn, adjusted operating income $0.960–$1.150bn and capex $35–$39bn; exit ARR $18.5–$19.5bn. S3–S5.

### O1 P1 comparison

| Line | Outcome | Guidance | Q2 annualized run rate | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 24.340 | FY26 12.4–13.2; no comparable P1 guide | 10.300 | Exit ARR 18.5–19.5; >$128bn backlog/commitments |
| Margin | 3.0% GAAP | Q3 adjusted 5.6%–7.5%; Q4 low teens | −1.9% GAAP | Platform scale test |
| Capex | 35.000 | FY26 35–39 | 37.600 | More than 3 GW by end-2027 |
| D&A | 10.000 | None | 5.572 | $11.918bn June CIP |
| Tax | 0 | None | 0.248 provision | Pretax loss |

### O2 P1 comparison

| Line | Outcome | Guidance | Q2 annualized run rate | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 24.270 | FY26 12.4–13.2 | 10.300 | Exit ARR 18.5–19.5; 8 GW by 2030 |
| Margin | 4.0% GAAP | Q3 adjusted 5.6%–7.5% | −1.9% GAAP | New-contract contribution margins said to be 5–10 points higher |
| Capex | 38.000 | FY26 35–39 | 37.600 | 3.1 GW P1, 8 GW P4 |
| D&A | 10.000 | None | 5.572 | $11.918bn June CIP |
| Tax | 0 | None | 0.248 | Pretax loss |

### O3 P1 comparison

| Line | Outcome | Guidance | Q2 annualized run rate | P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | 20.820 | FY26 12.4–13.2 | 10.300 | Within 9.6% of $19bn exit-ARR midpoint |
| Margin | 3.0% | Q3 adjusted 5.6%–7.5% | −1.9% | Existing contract harvest |
| Capex | 25.000 | FY26 35–39 | 37.600 | Expansion slows |
| D&A | 10.000 | None | 5.572 | Existing/CIP assets enter service |
| Tax | 0 | None | 0.248 | Pretax loss |

### O4 P1 comparison

| Line | Outcome | Guidance | Q2 annualized run rate | P1 condition |
|---|---:|---:|---:|---|
| Revenue | 16.438 | FY26 12.4–13.2 | 10.300 | Delivery failure before P2 trigger |
| Margin | −12.0% | Q3 adjusted 5.6%–7.5% | −1.9% | Credits, stranded cost and impairment |
| Capex | 22.000 | FY26 35–39 | 37.600 | Defensive completion only |
| D&A | 10.000 | None | 5.572 | Assets already deployed/CIP |
| Tax | 0 | None | 0.248 | Pretax loss |

### O5 P1 comparison

| Line | Outcome | Guidance | Q2 annualized run rate | P1 condition |
|---|---:|---:|---:|---|
| Revenue | 14.675 | FY26 12.4–13.2 | 10.300 | Deterioration before restructuring |
| Margin | −20.0% | Q3 adjusted 5.6%–7.5% | −1.9% | Default preparation and lost utilization |
| Capex | 18.000 | FY26 35–39 | 37.600 | Liquidity-constrained |
| D&A | 10.000 | None | 5.572 | Existing assets continue depreciating |
| Tax | 0 | None | 0.248 | Pretax loss |

The revenue comparisons exceed the FY2026 midpoint because P1 begins November 10, 2026, rather than January 1, 2026. O1 and O2 also exceed exit ARR by about 28% because their average P1 power rises to 2.425–2.475 GW and ends around 3 GW. O4 and O5 fall 13.5% and 22.8% below exit ARR because their mechanisms begin before or during P1.

D&A is 79.5% above the Q2 annualized rate in every outcome because the June balance sheet contained $11.918bn of CIP and the pre-valuation stub adds $17.014bn of capex. S1 Note 5; S5 pp.8–10.

The zero P1 tax differs from the annualized provision because every outcome has a pretax loss. CoreWeave itself reported a tax provision despite its Q2 loss because of the valuation allowance on deferred tax assets; the DCF does not perpetuate a tax expense disconnected from positive pretax income. S5 pp.8–9.

# Assumption register

| ID | Definition and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| A1 | Core revenue = average active GW × $bn/GW; platform revenue modeled separately | All | Active power, contracted power and product disclosures in S3 and S5 | High: company reports one segment and no product revenue split |
| A2 | Opening active power 1.85 GW; P1 ends 3.0, 3.1, 2.7, 2.4 and 2.2 GW | O1–O5 | Management’s >1.85 GW 2026 target, >3 GW 2027 question and 8 GW 2030 target; 4.2 GW contracted, S5 | High execution uncertainty |
| A3 | O2 reaches 8.0 GW in P4; O1 plateaus at 6.6 GW and shifts growth to platform products | O1, O2 | Management’s 8 GW target, backlog and power pipeline, S3 and S5 | O2 target is management guidance, not delivered capacity |
| A4 | Core revenue/GW fades as capacity matures and mix changes; platform revenue is the residual shown in schedules | All | Q2 annualized revenue/1.5 GW and $19bn exit ARR/1.85 GW provide observable anchors | Utilization and contract prices are not disclosed by cohort |
| A5 | GAAP operating margin includes SBC and D&A; SBC starts at 6%–8% and fades to 2%–5% | All | TTM SBC 8.16%; $1.7bn unrecognized RSU/RSA expense over three years, S1 Note 13 | Grant activity and future dilution unknown |
| A6 | Capex and D&A paths shown in schedules; computing equipment has approximately six-year life | All | TTM capex and D&A, June CIP and PP&E; S1 Note 5 and S2 Note 1 | Actual chip obsolescence could be faster |
| A7 | Early negative ΔWC reflects customer prepayments; harvest/impairment paths later unwind them | All | $9.7bn June deferred revenue and RPO mechanics, S1 Note 2 | Contract billing schedules undisclosed |
| A8 | Other reinvestment covers sites, software and committed development; acquisitions and dividends are not separately forecast | All | June JV and site commitments, S1 Note 3 | Exact future contributions unavailable |
| A9 | Tax rates: zero while pretax losses persist, then 10%, 18% and 25% | O1, O2 | Q2 valuation-allowance disclosure and U.S./state exposure, S5 | NOL utilization and jurisdiction mix uncertain |
| A10 | O1/O2 lender share = 80% of net investment | O1, O2 | Management’s illustrative 80% loan-to-cost DDTL, S6 p.5 | Illustration is not a commitment for every deployment |
| A11 | O3 lender share = `L = 66.0501%` | O3 | Required default rule using June debt/invested capital | Future facility availability could differ |
| A12 | O4/O5 use `L` before trigger and zero new debt after trigger | O4, O5 | DDTL material-contract default and DSCR terms, S7 Item 1.01 | Zero availability is a judgment; waivers could provide some funding |
| A13 | Interest starts at 8.5% in O1/O2/O3, 10% O4 and 12% O5, then follows the schedules | All | June debt effective rates of roughly 2%–15%, Q3 interest guidance and almost 300 bp reported cost reduction, S1 Note 10 and S5 | Refinancing rates and debt mix are highly uncertain |
| A14 | Owner shortfalls are negative cash flows funded at `r`, with no share-count change | All | Required policy treatment | Contradicts the real possibility of ATM issuance or dilution |
| A15 | O1/O2 terminal growth 2.5%; O3 −2%; O4 0%; no structural moat and terminal ROC ≤9.29% | O1–O4 | Research found only time-boxed/outcome-dependent barriers | Long-run nominal growth is a judgment |
| A16 | O5 common recovery zero | O5 | Priority of $42bn-plus debt and $16.3bn lease liabilities over common, S1 and S7–S8 | Asset realization values are unavailable |

The DCF was reproduced with decimal arithmetic in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261109T213923Z-f6f9/workings/03-model-dcf.ps1). Its checks confirm the segment, income, owner-cash, invested-capital and debt identities, the terminal ROC ceilings and probability sum.

## Sensitivity summary

| Measure | Per-share scenario value |
|---|---:|
| Base probability-weighted value | **$12.47** |
| Net borrowing set to zero | $5.65 |
| `r = 8.29%` | $14.47 |
| `r = 10.29%` | $10.85 |
| P7 operating/reinvestment ratios held without fade | $70.43 |

The large no-fade sensitivity is not an alternative outcome or a probability input. It demonstrates that almost all value beyond the contracted period depends on assuming excess margins and favorable capex ratios persist despite the absence of a structural moat.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 15% → 15% | Not modeled → $56.94 |
| M2 | O2 | 40% → 40% | Not modeled → $9.82 |
| M3 | O3 | 23% → 23% | Not modeled → $0.00 |
| M4 | O4 | 14% → 14% | Not modeled → $0.00 |
| M5 | O5 | 8% → 8% | Not modeled → $0.00 |
| M6 | Weighted scenario | 100% → 100% | Not modeled → **$12.47** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform breakout | 15% | **$56.94** |
| O2 | Capacity compounder | 40% | **$9.82** |
| O3 | Contract harvest | 23% | **$0.00** |
| O4 | Contract impairment | 14% | **$0.00** |
| O5 | Capital restructuring | 8% | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$12.47** |