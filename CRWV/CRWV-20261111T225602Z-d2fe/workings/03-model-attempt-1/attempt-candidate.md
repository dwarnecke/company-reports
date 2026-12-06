Constants — `r = 9.39% [D] = 4.98%` U.S. Treasury nominal 10-year par yield observed November 10, 2026 `[F]` + `4.41%` Damodaran implied U.S. ERP observed November 1, 2026, trailing 12 months with adjusted payout `[F]`; valuation date November 11, 2026; security CoreWeave, Inc. Nasdaq Class A common stock, ticker CRWV; diluted shares `616.370916 million [D]`; excess assets `$2.184 billion [D]`; `L = $46.873bn debt / $48.714bn operating invested capital = 96.2208% [D]`; schedules are USD billions except percentages and per-share values. [Treasury Daily Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

`[F]` denotes a sourced fact, `[D]` a derived amount, and `[J]` a judgment. Unless noted otherwise, every schedule figure is derived in decimal arithmetic from the stated assumptions.

## Result

The probability-weighted scenario value is **$75.79 per share [D]**:

\[
0.17(240.21)+0.30(112.18)+0.28(4.23)+0.17(0.66)+0.08(0)=75.79
\]

No Weigh-stage outcome or probability changed. The completed financing schedules materially widen the outcomes: Platform Flywheel and Fleet Harvest retain substantial value, Capital Treadmill has only $4.23 per share, Capacity Mismatch has $0.66, and Debt Restructuring reaches the equity floor.

The model is reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261111T225602Z-d2fe/workings/03-model-dcf.ps1). It tests decimal arithmetic, verifies each revenue split and owner-cash bridge, and confirms that probabilities sum to one within `1e-9`.

## Evidence status

CoreWeave furnished its September-quarter results on November 10, but the referenced Form 10-Q was still absent from EDGAR at retrieval. The filing index contained only an 8-K and Exhibit 99.1. Consequently, the model uses the release’s September balance sheet and cash flows, while exact September debt maturities, covenants, share count, customer concentration, and commitments remain unavailable. [SEC filing index, Form 8-K, documents table](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/0001769628-26-000461-index.htm).

## Rate

The hurdle was set before the schedules:

| Component | Observation | Decimal |
|---|---:|---:|
| Treasury nominal 10-year par yield `[F]` | 4.98%, November 10, 2026 | 0.0498 |
| Damodaran implied U.S. ERP, TTM adjusted payout `[F]` | 4.41%, November 1, 2026 | 0.0441 |
| Common equity hurdle `[D]` | **9.39%** | **0.0939** |

Exact calculation: `0.0498 + 0.0441 = 0.0939`. No company-specific premium, beta, debt spread, market quote, or reverse DCF enters `r`.

## Opening operating balance sheet and financing share

| September 30, 2026 component | $bn |
|---|---:|
| Minimum operating cash `[J]` | 2.000 |
| Restricted cash | 2.282 |
| Accounts receivable | 4.280 |
| Prepaids and other current assets | 0.937 |
| Net PP&E | 56.778 |
| Right-of-use assets | 18.922 |
| Intangibles, goodwill, and other non-current assets | 4.098 |
| **Operating assets `[D]`** | **89.297** |
| Accounts payable | (2.928) |
| Accrued expenses | (5.641) |
| Deferred revenue | (10.002) |
| Other current operating liabilities | (2.015) |
| Operating and finance lease liabilities | (19.346) |
| Deferred tax and other non-current liabilities | (0.651) |
| **Operating liabilities `[D]`** | **(40.583)** |
| **Operating invested capital `[D]`** | **48.714** |
| Recourse and non-recourse debt `[D]` | **46.873** |
| **`L` `[D]`** | **96.2208%** |

Lease assets are netted against lease liabilities because lease expense remains in operating margin; leases are not also included in the `$46.873bn` debt numerator. Excess cash and securities are excluded from invested capital and added once to equity value. Balance-sheet inputs come from the [Q3 release, consolidated balance sheets](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

For P1–P4, every period’s net borrowing is exactly:

\[
96.2208\%\times(\text{capex}-\text{D\&A}+\text{WC investment}+\text{other reinvestment})
\]

The residual 3.7792% is funded by owners through the owner-cash bridge. P5 instead uses the restructuring mechanism and scheduled/forced debt reduction described below.

## Period 1 construction

Period 1 ends November 11, 2027. It consists of 51/92 of Q4 2026 plus 315/365 of calendar 2027. From the FY2026 guidance midpoint:

- Remaining future Q4 revenue: `$4.836bn × 51/92 = $2.681bn [D]`.
- Remaining future Q4 capex: `$7.350bn × 51/92 = $4.074bn [D]`.
- Q3 annualized run rates: revenue `$14.644bn`, GAAP operating margin `5.65%`, adjusted operating margin `10.35%`, cash capex `$37.764bn`, company-defined capex `$58.044bn`, and D&A `$7.556bn [D]`.

The period after September 30 but before November 11 is not counted as a future receipt. Because no November 11 balance sheet exists, September 30 invested capital and debt remain the opening proxies; unreported October 1–November 10 balance changes are a limitation.

| Outcome | Line | Selected period 1 | Guidance | Latest-quarter annualized run rate | Management target or signed-contract evidence |
|---|---|---:|---|---:|---|
| P1 | Revenue | 27.700 | 2.681 future FY26 portion; no 2027 guide | 14.644 | Exit ARR midpoint 20.5; first-24-month RPO averages 25.838/year |
| P1 | GAAP operating margin | 12.0% | 10.08% adjusted FY26 midpoint | 5.65% GAAP; 10.35% adjusted | Platform and managed-inference scaling `[J]` |
| P1 | Capex | 36.870 | 4.074 future FY26 plus 2027 “in line” with 2026 | 37.764 cash; 58.044 company-defined | Implied CY2027 capex 38.001 |
| P1 | D&A | 10.500 | None | 7.556 | Capacity ramp and $56.778bn net PP&E |
| P1 | Normalized tax | 0% | None | 0.332 provision; rate not meaningful on a loss | NOL use `[J]` |
| P2 | Revenue | 26.840 | Same | 14.644 | Same RPO plus older-GPU renewals |
| P2 | GAAP operating margin | 10.0% | 10.08% adjusted | 5.65% GAAP | Paid-off fleet contribution `[J]` |
| P2 | Capex | 36.870 | Same | 37.764 / 58.044 | Implied CY2027 capex 38.001 |
| P2 | D&A | 10.199 | None | 7.556 | Capacity ramp |
| P2 | Normalized tax | 0% | None | 0.332 provision | NOL use `[J]` |
| P3 | Revenue | 25.980 | Same | 14.644 | Backlog substantially delivered |
| P3 | GAAP operating margin | 8.0% | 10.08% adjusted | 5.65% GAAP | Competition restrains margin |
| P3 | Capex | 36.870 | Same | 37.764 / 58.044 | Implied CY2027 capex 38.001 |
| P3 | D&A | 10.002 | None | 7.556 | Continuing hardware deployment |
| P3 | Normalized tax | 0% | None | 0.332 provision | Losses and NOLs |
| P4 | Revenue | 21.670 | Same | 14.644 | Implied CY2027 revenue 22.003 |
| P4 | GAAP operating margin | 14.0% | 10.08% adjusted | 5.65% GAAP | Contracted assets still operate; debt and capacity mismatch drive common losses |
| P4 | Capex | 25.650 | Backlog-only target would imply 36.870 | 37.764 / 58.044 | Construction curtailment is part of P4 |
| P4 | D&A | 8.993 | None | 7.556 | Existing fleet depreciation |
| P4 | Normalized tax | 0% | None | 0.332 provision | Losses and NOLs |
| P5 | Revenue | 19.930 | Same | 14.644 | Implied CY2027 revenue 19.987 before filing |
| P5 | GAAP operating margin | 16.0% | 10.08% adjusted | 5.65% GAAP | Default is caused by debt service and refinancing, not immediate loss of all operating demand |
| P5 | Capex | 6.663 | Backlog-only target would imply 36.870 | 37.764 / 58.044 | Includes 4.074 future FY26 guide plus approximately 15% of CY2027 revenue |
| P5 | D&A | 7.972 | None | 7.556 | Existing fleet depreciation |
| P5 | Normalized tax | 0% | None | 0.332 provision | Pre-filing loss |

All five revenue selections are more than 10% above the Q3 run rate. That is justified by the `$20–$21bn` exit ARR target, `$51.675bn` of RPO expected within 24 months, and conversion of inactive contracted capacity. P1–P3 imply calendar-2027 revenue of `$28.990bn`, `$27.994bn`, and `$26.997bn`; P4 and P5 imply `$22.003bn` and `$19.987bn`.

P4 and P5 capex differ materially from the run rate because their mechanisms explicitly curtail construction. P4’s selected margin and P5’s 16% margin are above guidance, but neither produces strong common earnings after interest: period-1 normalized net margins are `(5.0)%` and `(12.2)%`, respectively.

D&A exceeds the Q3 annualized run rate in P1–P4 because September net PP&E had reached `$56.778bn` and deployment continues. The zero period-1 normalized tax assumption removes the anomalous book provision recorded on a loss and reflects `$4.3bn` of federal NOLs, subject to realization and Section 382 limitations. [2025 Form 10-K, Note “Income Taxes”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm).

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| Revenue decomposition | Infrastructure plus platform/services, $bn | Exact schedules below | P1–P4 | CoreWeave reports one segment; September backlog was $132.5bn and active/contracted power exceeded 1.7/4.6 GW | Component split is `[J]`; company does not disclose platform revenue |
| Platform mix | Platform/services share of revenue | P1 6%→25%; P2 3%→5%; P3/P4 2% | P1–P4 | Managed inference had >$250m booked ARR; one Omni customer; W&B/Forge adoption | No separate revenue or margin disclosure |
| Operating margin | GAAP EBIT/revenue, after SBC | Exact paths below; terminal 25%, 21%, 18.5%, 18.5% | P1–P4 | Q3 GAAP 5.65%, adjusted 10.35%; filed presentation showed illustrative stabilized contribution margin in the mid-20s | Contribution margin is not operating margin; long-run paths are `[J]` |
| D&A | D&A/revenue | P1 ends 18%; P2 28%; P3 34%; P4 25% | P1–P4 | Historical D&A/revenue: 45.08% in 2024, 47.83% in 2025, 53.11% TTM | Six-year accounting life may exceed economic GPU life |
| Economic capex | Cash and noncash investment needed for service | Period 1: 36.870 in P1–P3; 25.650 P4; 6.663 P5 | All | FY2026 guide $37–$39bn; 2027 expected broadly in line under backlog-only build | Noncash additions and timing differ from cash-flow capex |
| Working capital | Increase in operating working capital; negative is a source | Early customer deposits produce negative investment; fades to 0%–0.5% revenue | P1–P4 | Deferred revenue was $10.002bn; management expected about $9bn of deposits | Refundability and contract matching are undisclosed |
| Other reinvestment | Software, implementation, and other identified investment | 2%→0.5% revenue | P1–P4 | Platform investment is required but not separately quantified | `[J]` |
| Financing share | Net borrowing/net investment | 96.2208% | P1–P4 | Required policy calculation from September debt and operating invested capital | Continued lender capacity is the model’s largest financing uncertainty |
| Interest rate | Interest/opening debt | P1 8.8%→7.0%; P2 8.8%→7.5%; P3 8.8%→8.5%; P4 peaks at 11% then 8%; P5 12%→14% | All | Q2 facilities ranged roughly 7%–15%; DDTL 5.5 is SOFR+5.5%; management discussed prospective 7%–7.5% facilities | Prospective lower-rate facility had not closed |
| Tax | Normalized tax on positive pretax income | NOL shield initially; terminal 25% | P1–P4 | $4.3bn federal NOL at December 2025 | Taxable income, limitations, and foreign mix are unknown |
| Shares | Constant diluted denominator | 616.370916m | All | July 31 basic count plus gross disclosed dilutive securities | May omit ATM sales and convertible dilution |
| Excess assets | Cash and securities above $2bn minimum operating cash | 2.184 | All | September cash 4.122 plus securities 0.062 | Minimum balance is `[J]` |
| Terminal growth | Nominal perpetual growth | P1/P2 3.0%; P3 2.5%; P4 2.0% | P1–P4 | Mature nominal growth judgments | No structural moat was identified beyond period 10 |
| Terminal new-capital return | `g / reinvestment rate` | P1 9.39%; P2 8.5%; P3 7.0%; P4 6.0% | P1–P4 | No structural research-stage moat supports excess perpetual returns | `[J]`, deliberately no greater than `r` |
| P5 recovery | Existing common recovery after restructuring | Zero | P5 | Debt, leases, parent guarantees, and priority claims exceed book equity | Asset realization and court outcome are unknown |

SBC remains an expense inside operating margin and is never added back.

## P1 — Platform Flywheel

P1 assumes platform/services increase from 6% to 25% of revenue, while capital intensity falls as software and customer-owned deployments become material. Value is **$240.21 per share**, or **$163.60 with net borrowing set to zero**.

### Operating schedule

| End date | Infrastructure | Platform | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 26.038 | 1.662 | 27.700 | — | 12.0% | 3.324 | 4.125 | 0.000 | (0.801) |
| 2028-11-11 | 38.220 | 3.780 | 42.000 | 51.6% | 16.0% | 6.720 | 5.890 | 0.000 | 0.830 |
| 2029-11-11 | 48.400 | 6.600 | 55.000 | 31.0% | 20.0% | 11.000 | 6.480 | 0.000 | 4.520 |
| 2030-11-11 | 56.100 | 9.900 | 66.000 | 20.0% | 23.0% | 15.180 | 6.295 | 0.000 | 8.885 |
| 2031-11-11 | 61.500 | 13.500 | 75.000 | 13.6% | 25.0% | 18.750 | 6.006 | 1.274 | 11.470 |
| 2032-11-11 | 66.000 | 16.500 | 82.500 | 10.0% | 26.0% | 21.450 | 5.712 | 2.833 | 12.905 |
| 2033-11-11 | 69.498 | 19.602 | 89.100 | 8.0% | 26.0% | 23.166 | 5.544 | 3.877 | 13.745 |
| 2034-11-11 | 72.727 | 21.724 | 94.450 | 6.0% | 26.0% | 24.557 | 5.604 | 4.359 | 14.594 |
| 2035-11-11 | 75.369 | 23.801 | 99.170 | 5.0% | 26.0% | 25.784 | 5.795 | 4.797 | 15.192 |
| 2036-11-11 | 77.355 | 25.785 | 103.140 | 4.0% | 26.0% | 26.816 | 6.062 | 5.189 | 15.566 |

### Owner-cash bridge and operating balance sheet

| End date | D&A | Capex | WC inv. | Other inv. | Net investment | Net borrowing | Owner cash | End IC | End debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 10.500 | 36.870 | (2.770) | 0.554 | 24.154 | 23.241 | (1.714) | 72.868 | 70.114 | (1.567) |
| 2028-11-11 | 16.800 | 30.000 | (2.520) | 0.630 | 11.310 | 10.883 | 0.403 | 84.178 | 80.997 | 0.337 |
| 2029-11-11 | 22.000 | 25.000 | (1.650) | 0.550 | 1.900 | 1.828 | 4.448 | 86.078 | 82.825 | 3.398 |
| 2030-11-11 | 23.100 | 22.000 | 0.000 | 0.528 | (0.572) | (0.550) | 8.907 | 85.506 | 82.275 | 6.220 |
| 2031-11-11 | 22.500 | 20.000 | 0.150 | 0.450 | (1.900) | (1.828) | 11.541 | 83.606 | 80.446 | 7.368 |
| 2032-11-11 | 21.038 | 19.000 | 0.330 | 0.413 | (1.295) | (1.246) | 12.954 | 82.311 | 79.200 | 7.560 |
| 2033-11-11 | 19.602 | 19.602 | 0.446 | 0.446 | 0.891 | 0.857 | 13.711 | 83.202 | 80.058 | 7.315 |
| 2034-11-11 | 18.890 | 20.779 | 0.472 | 0.472 | 2.834 | 2.726 | 14.487 | 86.035 | 82.784 | 7.066 |
| 2035-11-11 | 18.842 | 21.817 | 0.496 | 0.496 | 3.967 | 3.817 | 15.042 | 90.002 | 86.601 | 6.707 |
| 2036-11-11 | 18.565 | 21.659 | 0.516 | 0.516 | 4.126 | 3.970 | 15.410 | 94.128 | 90.571 | 6.281 |

Owner-cash bridge, period 10:

\[
15.566+18.565-21.659-0.516-0.516+3.970=15.410
\]

## P2 — Fleet Harvest

P2 assumes platform software remains ancillary, but paid-down A100/Hopper fleets recontract at economic prices. D&A remains high, but capex need not fully replace each depreciating cohort. Value is **$112.18 per share**, or **$50.05 without net borrowing**.

### Operating schedule

| End date | Infrastructure | Platform | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 26.035 | 0.805 | 26.840 | — | 10.0% | 2.684 | 4.125 | 0.000 | (1.441) |
| 2028-11-11 | 37.635 | 1.365 | 39.000 | 45.3% | 14.0% | 5.460 | 5.990 | 0.000 | (0.530) |
| 2029-11-11 | 48.000 | 2.000 | 50.000 | 28.2% | 17.0% | 8.500 | 6.745 | 0.000 | 1.755 |
| 2030-11-11 | 55.390 | 2.610 | 58.000 | 16.0% | 19.0% | 11.020 | 7.158 | 0.000 | 3.862 |
| 2031-11-11 | 60.800 | 3.200 | 64.000 | 10.3% | 20.0% | 12.800 | 7.319 | 0.274 | 5.207 |
| 2032-11-11 | 65.550 | 3.450 | 69.000 | 7.8% | 21.0% | 14.490 | 7.443 | 0.846 | 6.201 |
| 2033-11-11 | 69.483 | 3.657 | 73.140 | 6.0% | 21.5% | 15.725 | 7.523 | 1.476 | 6.726 |
| 2034-11-11 | 72.960 | 3.840 | 76.800 | 5.0% | 22.0% | 16.896 | 7.609 | 1.950 | 7.337 |
| 2035-11-11 | 76.247 | 4.013 | 80.260 | 4.5% | 22.0% | 17.657 | 7.803 | 2.267 | 7.588 |
| 2036-11-11 | 79.297 | 4.174 | 83.470 | 4.0% | 22.0% | 18.363 | 8.006 | 2.589 | 7.768 |

### Owner-cash bridge and operating balance sheet

| End date | D&A | Capex | WC inv. | Other inv. | Net investment | Net borrowing | Owner cash | End IC | End debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 10.199 | 36.870 | (2.684) | 0.537 | 24.524 | 23.597 | (2.368) | 73.238 | 70.470 | (2.164) |
| 2028-11-11 | 16.380 | 30.000 | (1.950) | 0.585 | 12.255 | 11.792 | (0.993) | 85.493 | 82.262 | (0.830) |
| 2029-11-11 | 21.000 | 29.000 | (1.000) | 0.500 | 7.500 | 7.217 | 1.471 | 92.993 | 89.478 | 1.124 |
| 2030-11-11 | 22.040 | 26.100 | 0.000 | 0.464 | 4.524 | 4.353 | 3.691 | 97.517 | 93.831 | 2.578 |
| 2031-11-11 | 21.760 | 24.320 | 0.000 | 0.384 | 2.944 | 2.833 | 5.096 | 100.461 | 96.664 | 3.253 |
| 2032-11-11 | 21.390 | 23.460 | 0.000 | 0.345 | 2.415 | 2.324 | 6.110 | 102.876 | 98.988 | 3.566 |
| 2033-11-11 | 21.211 | 23.405 | 0.000 | 0.366 | 2.560 | 2.463 | 6.629 | 105.436 | 101.451 | 3.537 |
| 2034-11-11 | 21.504 | 23.808 | 0.000 | 0.384 | 2.688 | 2.586 | 7.235 | 108.124 | 104.037 | 3.529 |
| 2035-11-11 | 22.473 | 24.881 | 0.000 | 0.401 | 2.809 | 2.703 | 7.482 | 110.933 | 106.740 | 3.336 |
| 2036-11-11 | 23.372 | 25.876 | 0.000 | 0.417 | 2.921 | 2.811 | 7.658 | 113.854 | 109.551 | 3.121 |

Period-10 bridge:

\[
7.768+23.372-25.876-0-0.417+2.811=7.658
\]

## P3 — Capital Treadmill

P3 substantially converts backlog, but continual refresh keeps capex above D&A, debt reaches `$134.740bn`, and interest consumes most EBIT. Value is **$4.23 per share**. With net borrowing set to zero, the common-equity floor binds at **$0**.

### Operating schedule

| End date | Infrastructure | Platform | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 25.460 | 0.520 | 25.980 | — | 8.0% | 2.078 | 4.125 | 0.000 | (2.046) |
| 2028-11-11 | 36.260 | 0.740 | 37.000 | 42.4% | 11.0% | 4.070 | 6.153 | 0.000 | (2.083) |
| 2029-11-11 | 45.080 | 0.920 | 46.000 | 24.3% | 13.0% | 5.980 | 7.607 | 0.000 | (1.627) |
| 2030-11-11 | 50.960 | 1.040 | 52.000 | 13.0% | 14.0% | 7.280 | 8.647 | 0.000 | (1.367) |
| 2031-11-11 | 54.880 | 1.120 | 56.000 | 7.7% | 15.0% | 8.400 | 9.447 | 0.000 | (1.047) |
| 2032-11-11 | 57.820 | 1.180 | 59.000 | 5.4% | 17.0% | 10.030 | 9.978 | 0.000 | 0.052 |
| 2033-11-11 | 60.711 | 1.239 | 61.950 | 5.0% | 18.5% | 11.461 | 10.388 | 0.000 | 1.072 |
| 2034-11-11 | 63.141 | 1.289 | 64.430 | 4.0% | 19.5% | 12.564 | 10.718 | 0.000 | 1.846 |
| 2035-11-11 | 65.346 | 1.334 | 66.680 | 3.5% | 19.5% | 13.003 | 10.955 | 0.000 | 2.048 |
| 2036-11-11 | 67.306 | 1.374 | 68.680 | 3.0% | 19.5% | 13.393 | 11.200 | 0.000 | 2.192 |

### Owner-cash bridge and operating balance sheet

| End date | D&A | Capex | WC inv. | Other inv. | Net investment | Net borrowing | Owner cash | End IC | End debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 10.002 | 36.870 | (2.598) | 0.520 | 24.789 | 23.852 | (2.983) | 73.503 | 70.725 | (2.727) |
| 2028-11-11 | 16.650 | 36.000 | (1.480) | 0.555 | 18.425 | 17.729 | (2.779) | 91.928 | 88.454 | (2.323) |
| 2029-11-11 | 20.700 | 34.500 | (0.460) | 0.460 | 13.800 | 13.278 | (2.149) | 105.728 | 101.733 | (1.641) |
| 2030-11-11 | 21.840 | 31.200 | 0.000 | 0.416 | 9.776 | 9.407 | (1.737) | 115.504 | 111.139 | (1.213) |
| 2031-11-11 | 21.840 | 28.000 | 0.000 | 0.336 | 6.496 | 6.251 | (1.292) | 122.000 | 117.390 | (0.825) |
| 2032-11-11 | 21.240 | 25.960 | 0.000 | 0.295 | 5.015 | 4.825 | (0.138) | 127.015 | 122.215 | (0.080) |
| 2033-11-11 | 21.063 | 24.780 | 0.000 | 0.310 | 4.027 | 3.875 | 0.920 | 131.042 | 126.090 | 0.491 |
| 2034-11-11 | 21.906 | 24.483 | 0.000 | 0.322 | 2.899 | 2.790 | 1.737 | 133.941 | 128.879 | 0.847 |
| 2035-11-11 | 22.671 | 25.338 | 0.000 | 0.333 | 3.001 | 2.887 | 1.934 | 136.942 | 131.767 | 0.862 |
| 2036-11-11 | 23.351 | 26.098 | 0.000 | 0.343 | 3.091 | 2.974 | 2.076 | 140.033 | 134.740 | 0.846 |

Period-10 bridge:

\[
2.192+23.351-26.098-0-0.343+2.974=2.076
\]

## P4 — Capacity Mismatch

P4 cuts construction, writes down and harvests the installed asset base, and uses disinvestment to repay debt while avoiding formal restructuring. Periods 1–4 still consume owner cash. Value is **$0.66 per share**; zero net borrowing produces **$0**.

### Operating schedule

| End date | Infrastructure | Platform | Revenue | Growth | Op. margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 21.237 | 0.433 | 21.670 | — | 14.0% | 3.034 | 4.125 | 0.000 | (1.091) |
| 2028-11-11 | 24.500 | 0.500 | 25.000 | 15.4% | 17.0% | 4.250 | 5.511 | 0.000 | (1.261) |
| 2029-11-11 | 23.520 | 0.480 | 24.000 | (4.0)% | 20.5% | 4.920 | 6.123 | 0.000 | (1.203) |
| 2030-11-11 | 21.560 | 0.440 | 22.000 | (8.3)% | 24.0% | 5.280 | 6.393 | 0.000 | (1.113) |
| 2031-11-11 | 20.580 | 0.420 | 21.000 | (4.5)% | 28.0% | 5.880 | 5.483 | 0.000 | 0.397 |
| 2032-11-11 | 20.580 | 0.420 | 21.000 | 0.0% | 24.5% | 5.145 | 4.726 | 0.000 | 0.419 |
| 2033-11-11 | 20.992 | 0.428 | 21.420 | 2.0% | 22.3% | 4.777 | 4.352 | 0.000 | 0.425 |
| 2034-11-11 | 21.413 | 0.437 | 21.850 | 2.0% | 20.6% | 4.501 | 4.055 | 0.000 | 0.447 |
| 2035-11-11 | 21.844 | 0.446 | 22.290 | 2.0% | 20.2% | 4.503 | 4.046 | 0.000 | 0.456 |
| 2036-11-11 | 22.285 | 0.455 | 22.740 | 2.0% | 19.8% | 4.503 | 4.038 | 0.000 | 0.465 |

The rising margin through the reset is not a demand-growth assumption: revenue falls while capex and D&A contract, leaving a smaller utilized fleet. Whether impairment and asset sales can produce this cost reset is a major P4 uncertainty.

### Owner-cash bridge and operating balance sheet

| End date | D&A | Capex | WC inv. | Other inv. | Net investment | Net borrowing | Owner cash | End IC | End debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 8.993 | 25.650 | (2.167) | 0.433 | 14.923 | 14.359 | (1.655) | 63.637 | 61.232 | (1.513) |
| 2028-11-11 | 10.750 | 10.000 | 0.500 | 0.250 | 0.000 | 0.000 | (1.261) | 63.637 | 61.232 | (1.054) |
| 2029-11-11 | 10.080 | 6.000 | 0.720 | 0.120 | (3.240) | (3.118) | (1.081) | 60.397 | 58.115 | (0.826) |
| 2030-11-11 | 8.800 | 4.840 | 0.440 | 0.110 | (3.410) | (3.281) | (0.984) | 56.987 | 54.834 | (0.687) |
| 2031-11-11 | 7.350 | 4.620 | 0.210 | 0.105 | (2.415) | (2.324) | 0.488 | 54.572 | 52.510 | 0.311 |
| 2032-11-11 | 6.300 | 4.830 | 0.000 | 0.105 | (1.365) | (1.313) | 0.471 | 53.207 | 51.197 | 0.275 |
| 2033-11-11 | 5.783 | 5.141 | 0.000 | 0.107 | (0.536) | (0.515) | 0.445 | 52.672 | 50.681 | 0.238 |
| 2034-11-11 | 5.463 | 5.244 | 0.000 | 0.109 | (0.109) | (0.105) | 0.451 | 52.563 | 50.576 | 0.220 |
| 2035-11-11 | 5.573 | 5.350 | 0.000 | 0.111 | (0.111) | (0.107) | 0.461 | 52.451 | 50.469 | 0.205 |
| 2036-11-11 | 5.685 | 5.458 | 0.000 | 0.114 | (0.114) | (0.109) | 0.469 | 52.337 | 50.360 | 0.191 |

Period-10 bridge:

\[
0.465+5.685-5.458-0-0.114-0.109=0.469
\]

## P5 — Debt Restructuring

P5 assumes operating demand initially persists, but required capex, debt service, repayments, covenants, and refinancing cannot be met. It models two pre-event years and zero recovery to existing common stock. Years 3–10 are not applicable after creditor control.

| End date | Revenue | Op. margin | EBIT | Opening debt | Interest | Common NI | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash | End debt | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 19.930 | 16.0% | 3.189 | 46.873 | 5.625 | (2.436) | 7.972 | 6.663 | 0.997 | 0.100 | (3.986) | (6.209) | 42.887 | (5.676) |
| 2028-11-11 | 15.000 | 28.0% | 4.200 | 42.887 | 6.004 | (1.804) | 6.000 | 2.250 | 0.750 | 0.075 | (3.000) | (1.879) | 39.887 | (1.570) |

The second-year margin reflects harvesting operating assets while investment stops; it does not cure the maturity and refinancing failure. Pre-event PV is `(7.247)`, common recovery is zero `[J]`, and excess assets add `2.184`, producing unfloored equity of `(5.063)`, or **`($8.21)` per share**. The reported value is therefore **$0**. The mechanical zero-net-borrowing sensitivity is `$1.01` per share, but that sensitivity removes the very repayments and refinancing pressure defining P5.

## Terminal economics

Terminal year is the twelve months immediately following period 10. Terminal capex is solved from:

\[
\text{net investment}=\text{NOPAT}\times\frac{g}{\text{RONIC}}
\]

and:

\[
\text{capex}=\text{net investment}+\text{D\&A}-\text{WC investment}-\text{other investment}
\]

| Terminal item | P1 | P2 | P3 | P4 |
|---|---:|---:|---:|---:|
| Revenue | 106.234 | 85.974 | 70.397 | 23.195 |
| Growth `g` | 3.0% | 3.0% | 2.5% | 2.0% |
| Operating margin | 25.0% | 21.0% | 18.5% | 18.5% |
| Common NI | 15.164 | 7.379 | 1.178 | 0.197 |
| D&A | 19.122 | 24.073 | 23.935 | 5.799 |
| Capex | 24.424 | 28.422 | 27.071 | 6.755 |
| WC investment | 0.531 | 0.000 | 0.000 | 0.000 |
| Other reinvestment | 0.531 | 0.430 | 0.352 | 0.116 |
| Net investment | 6.364 | 4.779 | 3.488 | 1.073 |
| Reinvestment rate | 31.9% | 35.3% | 35.7% | 33.3% |
| Return on new capital | **9.39%** | **8.5%** | **7.0%** | **6.0%** |
| Operating-BS stock ROIC | 19.8% | 11.4% | 6.8% | 6.0% |
| Net borrowing | 6.123 | 4.599 | 3.357 | 1.032 |
| Owner cash | 14.923 | 7.198 | 1.046 | 0.156 |
| Terminal value | 233.544 | 112.645 | 15.182 | 2.113 |
| PV of terminal value | 95.190 | 45.913 | 6.188 | 0.861 |

No terminal new-capital return exceeds `r`; P1 is capped at `r`. P1 and P2’s higher aggregate stock ROIC comes from returns on the already-installed and partly paid-down asset base, not an assumed perpetual return on new investment. As those assets turn over, new investment earns no more than the stated terminal RONIC. This avoids relying on any time-boxed contract, site-right, or NVIDIA protection after its end condition.

Period-10 growth has faded to within one percentage point of terminal growth in every operating outcome. The “pre-fade” sensitivity holds period-10 margin, D&A, capex, WC, and other-investment ratios instead of imposing the terminal reinvestment discipline.

## Valuation and sensitivities

| Outcome | PV explicit owner cash | PV terminal/recovery | Excess assets | Unfloored equity | Unfloored/share | Reported/share | Net borrowing = 0 | Pre-fade terminal | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 Platform Flywheel | 50.686 | 95.190 | 2.184 | 148.061 | 240.21 | **240.21** | 163.60 | 249.29 | 291.83 | 202.74 |
| P2 Fleet Harvest | 21.049 | 45.913 | 2.184 | 69.146 | 112.18 | **112.18** | 50.05 | 119.55 | 136.99 | 94.19 |
| P3 Capital Treadmill | (5.763) | 6.188 | 2.184 | 2.609 | 4.23 | **4.23** | 0.00 | 14.87 | 7.15 | 2.14 |
| P4 Capacity Mismatch | (2.639) | 0.861 | 2.184 | 0.406 | 0.66 | **0.66** | 0.00 | 4.35 | 1.06 | 0.37 |
| P5 Debt Restructuring | (7.247) | 0.000 | 2.184 | (5.063) | (8.21) | **0.00** | 1.01 | N/A | 0.00 | 0.00 |
| **Probability-weighted** |  |  |  |  |  | **75.79** |  |  | **92.89** | **63.39** |

The P3 pre-fade sensitivity is especially large: `$14.87` versus `$4.23`. That difference shows how dependent even a successful backlog-conversion path is on terminal replacement economics. P4 is similarly close to the common-equity floor.

## Source register

All sources were retrieved or rechecked November 11, 2026 at approximately 17:41 Central Time.

| Publisher and document | Precise locator | Use |
|---|---|---|
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 10, 2026 row; 10-year column | 4.98% risk-free term |
| Aswath Damodaran/NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Implied ERP on November 1, 2026,” trailing-12-month adjusted payout | 4.41% ERP |
| SEC/CoreWeave, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm) | “Business Outlook”; financial highlights; consolidated operations, balance sheets, and cash flows; backlog footnote | Guidance, Q3 run rates, backlog, September balances |
| SEC, [November 10 filing index](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/0001769628-26-000461-index.htm) | Documents table | Confirms only 8-K and Exhibit 99.1 were available |
| CoreWeave, [Q3 2026 earnings-call transcript](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf) | pp. 2, 5–8, and 11–12 | Deposits, undrawn DDTLs, financing expectations, 2027 capex, renewal cohorts and pricing |
| SEC/CoreWeave, [September 2026 investor presentation](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm) | slides 10–11 and 27–29 | Signed older-GPU renewals, illustrative contribution margins, financing |
| SEC/CoreWeave, [June 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Note 2; Note 8 pp. 23–24; Note 10 pp. 26–28; Liquidity p. 46; risk factors pp. 57–61, 70–71, and 92–94 | RPO, leases, debt terms and maturities, liquidity, contract and financing risks |
| SEC/CoreWeave, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | MD&A and financial statements pp. 68–89; Income Taxes note | Historical margins, capex, D&A, NOLs |
| SEC/CoreWeave, [DDTL 5.5 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm) | Item 1.01, “Interest Rate and Fees,” “Guarantees and Security,” and “Covenants” | SOFR+5.5%, collateral, parent guarantee, 1.35x DSCR |
| SEC/CoreWeave, [September 2026 Form 424B5](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm) | pp. S-7 and S-11 | July share count, dilutive securities, and ATM uncertainty |

## Limitations

- The September Form 10-Q was unavailable. The debt maturity schedule therefore begins from June and cannot be fully reconciled to September’s `$46.873bn`.
- The company reports one segment. Infrastructure and platform revenue are analytical driver splits, not reported segments.
- CoreWeave does not disclose capex, utilization, operating cost, residual value, or return by GPU/MW cohort. D&A and capex paths remain outcome-specific judgments.
- The diluted count may be low because actual ATM issuance, later awards, option exercises, and convertible-note dilution were unavailable.
- Applying `L = 96.2208%` assumes lenders continue financing the same proportion of net investment. P1–P3 values therefore depend on refinancing capacity even though the zero-borrowing sensitivities are also shown.
- Existing maturities are assumed refinanced at the outcome interest-rate paths. P5 captures failure of that assumption separately.
- Acquisitions and dividends are not separately forecast. Shares are constant, with owner funding valued through negative owner cash at `r`.
- The model removes income on excess assets and adds those assets once to equity value.
- No market quote, sell-side estimate, price target, or reverse DCF entered any assumption.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Completed P1 operating, financing, and terminal schedule | P1 | 17% → 17% | Not modeled → $240.21 |
| M2 — Completed P2 operating, financing, and terminal schedule | P2 | 30% → 30% | Not modeled → $112.18 |
| M3 — Continuing refresh and interest leave only thin common value | P3 | 28% → 28% | Not modeled → $4.23 |
| M4 — Solvent capacity reset remains close to the equity floor | P4 | 17% → 17% | Not modeled → $0.66 |
| M5 — Zero common recovery and negative pre-event owner cash bind the floor | P5 | 8% → 8% | Not modeled → $0.00 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| P1 | Platform Flywheel | 17% | $240.21 |
| P2 | Fleet Harvest | 30% | $112.18 |
| P3 | Capital Treadmill | 28% | $4.23 |
| P4 | Capacity Mismatch | 17% | $0.66 |
| P5 | Debt Restructuring | 8% | $0.00 |