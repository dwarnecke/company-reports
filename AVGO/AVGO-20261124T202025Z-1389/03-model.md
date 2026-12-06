Constants — `r = 0.0933 D = 0.0492 S` nominal 10-year Treasury par yield dated November 23, 2026 ([Treasury daily curve, 10-year column and 11/23 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 0.0441 S` Damodaran trailing-12-month adjusted-payout implied U.S. ERP dated November 1, 2026 ([NYU Stern ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; diluted shares `4.887bn J`; excess assets `$27.20555bn D`; debt share `L = 0.4256704673 D`; units are USD billions except per-share amounts.

# AVGO model

`S` means sourced, `D` derived, and `J` judgment. Forecast cells are derived from judgmental scenario assumptions unless identified otherwise. The reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261124T202025Z-1389/workings/03-model-dcf.ps1). It uses `[decimal]` arithmetic and repeated discount-factor multiplication. Its check is `100 / 1.10 = 90.909090909091`.

No stock price, analyst target, consensus estimate or reverse DCF was used.

## Forecast and balance-sheet conventions

- Periods end November 24, 2027 through November 24, 2036. Period 1 therefore starts 23 days into Broadcom’s unreported FY2027 and is built from the estimated FY2026 exit rate and subsequent program ramp, not the TTM baseline.
- Fiscal 2026 revenue is estimated at `$105.889bn D`: filed nine-month revenue of `$71.089bn S` plus Broadcom’s `$34.8bn S` Q4 guidance. The Q4 segment split is estimated as semiconductor `$26.000bn J`—including company-guided AI revenue of `$21.7bn S`—and software `$8.800bn J`. That gives estimated FY2026 semiconductor/software revenue of `$74.363bn/$31.526bn D`.
- Operating margins are consolidated GAAP-like margins including SBC, acquisition-intangible amortization and normal restructuring expense. The SBC column is a memo line demonstrating that SBC remains an expense; it is never added back.
- `Owner CF = net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.
- The net operating balance sheet follows `NWC + net long-term operating assets = operating capital = debt + owner financing`. The schedules show NWC, total operating capital, debt and owner financing; net long-term operating assets equal operating capital less NWC.
- Opening operating capital is `$141.984bn D`: filed invested capital of `$139.589bn D`, plus estimated Q4 capex `$1.400bn J`, less D&A `$2.100bn J`, plus working-capital investment `$3.095bn D`.
- Other income on excess cash and investments is zero in the forecasts, so income belonging to the separately added excess assets is not double-counted.
- Existing debt is refinanced. Base interest is charged on opening debt. There are no forecast share issues, and the diluted denominator is held constant as required.
- Terminal growth is `g = 3.50% J`. Period-11 reinvestment is `g/R × NOPAT`; terminal borrowing is `L × net investment`; and terminal value is period-11 owner CF divided by `r − g`.

## O1 — Open Standard, probability 0.20

The named accelerator, Ethernet, optics and rack programs become a repeatable cross-customer standard. Revenue is the highest path and the strategic-position moat becomes structural. The P1 total is 20% above the annualized Q4 guidance run rate; that departure is a scenario judgment based on the filed Google agreement and announced multigeneration OpenAI platform, not management guidance.

### Operating schedule

| P | End | Semi rev | Software rev | Revenue | Op margin | Op income | SBC memo | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 132.200 | 35.000 | 167.200 | 52.00% | 86.944 | 8.360 | 2.858 | 13.454 | 70.632 |
| 2 | 2028-11-24 | 245.000 | 39.000 | 284.000 | 54.00% | 153.360 | 11.360 | 3.004 | 25.560 | 124.795 |
| 3 | 2029-11-24 | 310.000 | 43.000 | 353.000 | 55.00% | 194.150 | 12.355 | 3.315 | 34.350 | 156.485 |
| 4 | 2030-11-24 | 360.000 | 47.000 | 407.000 | 55.00% | 223.850 | 13.024 | 3.476 | 41.871 | 178.503 |
| 5 | 2031-11-24 | 400.000 | 51.000 | 451.000 | 54.00% | 243.540 | 13.530 | 3.594 | 47.989 | 191.957 |
| 6 | 2032-11-24 | 430.000 | 55.000 | 485.000 | 53.00% | 257.050 | 14.550 | 3.726 | 53.198 | 200.126 |
| 7 | 2033-11-24 | 455.000 | 59.000 | 514.000 | 52.00% | 267.280 | 15.420 | 3.826 | 55.325 | 208.129 |
| 8 | 2034-11-24 | 476.000 | 63.000 | 539.000 | 51.00% | 274.890 | 16.170 | 3.892 | 56.910 | 214.088 |
| 9 | 2035-11-24 | 494.000 | 67.000 | 561.000 | 50.50% | 283.305 | 16.830 | 3.926 | 58.670 | 220.709 |
| 10 | 2036-11-24 | 511.000 | 70.000 | 581.000 | 50.00% | 290.500 | 17.430 | 3.999 | 60.165 | 226.336 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner CF | End NWC | Op capital | End debt | Owner financing | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.026 | 6.688 | 8.193 | 0.000 | 2.918 | 66.695 | 20.900 | 148.840 | 60.085 | 88.754 | 0.914662 | 61.003 |
| 2 | 9.940 | 11.360 | 13.180 | 0.000 | 6.215 | 116.410 | 34.080 | 163.440 | 66.300 | 97.140 | 0.836607 | 97.389 |
| 3 | 10.590 | 13.414 | 4.750 | 0.000 | 3.224 | 152.135 | 38.830 | 171.014 | 69.524 | 101.490 | 0.765212 | 116.415 |
| 4 | 10.989 | 14.652 | 1.870 | 0.000 | 2.355 | 175.325 | 40.700 | 176.547 | 71.879 | 104.667 | 0.699911 | 122.712 |
| 5 | 11.726 | 15.785 | 2.145 | 0.000 | 2.641 | 188.394 | 42.845 | 182.751 | 74.520 | 108.230 | 0.640182 | 120.606 |
| 6 | 12.610 | 16.490 | 0.805 | 0.000 | 1.994 | 197.435 | 43.650 | 187.436 | 76.514 | 110.921 | 0.585550 | 115.608 |
| 7 | 13.878 | 16.962 | 0.040 | 0.000 | 1.330 | 206.335 | 43.690 | 190.560 | 77.844 | 112.715 | 0.535580 | 110.509 |
| 8 | 15.092 | 17.248 | (0.570) | 0.000 | 0.675 | 213.177 | 43.120 | 192.146 | 78.519 | 113.626 | 0.489875 | 104.430 |
| 9 | 16.269 | 17.952 | 1.760 | 0.000 | 1.466 | 218.732 | 44.880 | 195.589 | 79.985 | 115.604 | 0.448070 | 98.007 |
| 10 | 17.430 | 18.592 | 1.600 | 0.000 | 1.176 | 224.749 | 46.480 | 198.351 | 81.161 | 117.190 | 0.409833 | 92.110 |

Period 11 revenue is `$601.335bn D`, EBIT `$300.668bn D`, NOPAT `$237.527bn D`, and net income `$234.321bn D`. With `R = 20.53% J`, reinvestment is `17.05% D` of NOPAT, or `$40.494bn`; period-11 owner CF is `$211.064bn`. The terminal value is `$3,620.317bn`, its present value `$1,483.724bn`, and periods 1–10 contribute `$1,038.790bn`. Adding `$27.206bn` excess assets produces `$2,549.719bn` of equity, or **$521.735 per share**, unfloored and floored.

## O2 — Design-In Harvest, probability 0.45

Existing customer road maps deploy, but programs remain contestable and no open industry standard forms. P1 is close to O1 because the already-announced programs drive the first year; divergence begins principally in P2.

### Operating schedule

| P | End | Semi rev | Software rev | Revenue | Op margin | Op income | SBC memo | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 132.200 | 34.700 | 166.900 | 51.00% | 85.119 | 8.345 | 2.858 | 13.162 | 69.099 |
| 2 | 2028-11-24 | 205.000 | 38.000 | 243.000 | 52.00% | 126.360 | 9.720 | 2.968 | 20.977 | 102.415 |
| 3 | 2029-11-24 | 235.000 | 41.000 | 276.000 | 52.00% | 143.520 | 9.660 | 3.136 | 25.269 | 115.114 |
| 4 | 2030-11-24 | 250.000 | 44.000 | 294.000 | 51.50% | 151.410 | 9.408 | 3.182 | 28.163 | 120.065 |
| 5 | 2031-11-24 | 260.000 | 47.000 | 307.000 | 50.50% | 155.035 | 9.210 | 3.197 | 30.368 | 121.470 |
| 6 | 2032-11-24 | 270.000 | 50.000 | 320.000 | 49.50% | 158.400 | 9.600 | 3.230 | 32.586 | 122.584 |
| 7 | 2033-11-24 | 278.000 | 53.000 | 331.000 | 48.50% | 160.535 | 9.930 | 3.255 | 33.029 | 124.251 |
| 8 | 2034-11-24 | 286.000 | 56.000 | 342.000 | 47.50% | 162.450 | 10.260 | 3.261 | 33.430 | 125.760 |
| 9 | 2035-11-24 | 295.000 | 59.000 | 354.000 | 46.50% | 164.610 | 10.620 | 3.294 | 33.876 | 127.440 |
| 10 | 2036-11-24 | 305.000 | 62.000 | 367.000 | 46.00% | 168.820 | 11.010 | 3.322 | 34.755 | 130.743 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner CF | End NWC | Op capital | End debt | Owner financing | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.011 | 5.842 | 7.321 | 0.000 | 2.193 | 66.140 | 20.028 | 147.136 | 59.360 | 87.776 | 0.914662 | 60.496 |
| 2 | 8.505 | 8.505 | 7.917 | 0.000 | 3.370 | 97.868 | 27.945 | 155.053 | 62.730 | 92.323 | 0.836607 | 81.877 |
| 3 | 8.280 | 9.384 | 1.035 | 0.000 | 0.911 | 113.886 | 28.980 | 157.192 | 63.640 | 93.551 | 0.765212 | 87.147 |
| 4 | 7.938 | 9.702 | (1.050) | 0.000 | 0.304 | 119.655 | 27.930 | 157.906 | 63.944 | 93.961 | 0.699911 | 83.748 |
| 5 | 7.982 | 9.824 | (0.300) | 0.000 | 0.656 | 120.585 | 27.630 | 159.448 | 64.601 | 94.847 | 0.640182 | 77.196 |
| 6 | 8.320 | 9.920 | (0.430) | 0.000 | 0.498 | 121.912 | 27.200 | 160.618 | 65.099 | 95.519 | 0.585550 | 71.386 |
| 7 | 8.937 | 9.930 | (0.720) | 0.000 | 0.116 | 124.094 | 26.480 | 160.891 | 65.215 | 95.676 | 0.535580 | 66.463 |
| 8 | 9.576 | 10.260 | 0.880 | 0.000 | 0.666 | 124.861 | 27.360 | 162.455 | 65.881 | 96.574 | 0.489875 | 61.166 |
| 9 | 10.266 | 10.620 | 0.960 | 0.000 | 0.559 | 126.685 | 28.320 | 163.769 | 66.440 | 97.328 | 0.448070 | 56.764 |
| 10 | 11.010 | 11.010 | 1.040 | 0.000 | 0.443 | 130.146 | 29.360 | 164.809 | 66.883 | 97.926 | 0.409833 | 53.338 |

Period 11 revenue is `$379.845bn`, EBIT `$174.729bn`, NOPAT `$138.036bn`, and net income `$135.394bn`. `R = 16.00% J` requires reinvestment of `21.88% D` of NOPAT, or `$30.195bn`; owner CF is `$118.052bn`. The terminal value is `$2,024.901bn`, PV terminal value `$829.871bn`, and PV of periods 1–10 `$699.580bn`. Equity is `$1,556.657bn`, or **$318.530 per share**, unfloored and floored.

## O3 — Silicon Displacement, probability 0.15

A major accelerator or networking generation is lost. Semiconductor revenue contracts through P4, while infrastructure software remains intact. Committed capacity and engineering expense make the margin decline faster than revenue initially.

### Operating schedule

| P | End | Semi rev | Software rev | Revenue | Op margin | Op income | SBC memo | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 125.000 | 34.700 | 159.700 | 49.00% | 78.253 | 7.985 | 2.858 | 12.063 | 63.332 |
| 2 | 2028-11-24 | 105.000 | 37.000 | 142.000 | 39.00% | 55.380 | 5.680 | 2.935 | 8.916 | 43.530 |
| 3 | 2029-11-24 | 95.000 | 39.500 | 134.500 | 34.00% | 45.730 | 4.708 | 2.873 | 7.714 | 35.143 |
| 4 | 2030-11-24 | 92.000 | 42.000 | 134.000 | 35.00% | 46.900 | 4.288 | 2.833 | 8.373 | 35.695 |
| 5 | 2031-11-24 | 95.000 | 44.500 | 139.500 | 36.00% | 50.220 | 4.185 | 2.812 | 9.482 | 37.927 |
| 6 | 2032-11-24 | 99.000 | 47.000 | 146.000 | 37.00% | 54.020 | 4.380 | 2.816 | 10.753 | 40.451 |
| 7 | 2033-11-24 | 103.000 | 49.500 | 152.500 | 38.00% | 57.950 | 4.575 | 2.819 | 11.578 | 43.554 |
| 8 | 2034-11-24 | 107.000 | 52.000 | 159.000 | 38.00% | 60.420 | 4.770 | 2.817 | 12.097 | 45.507 |
| 9 | 2035-11-24 | 111.000 | 54.500 | 165.500 | 38.00% | 62.890 | 4.965 | 2.810 | 12.617 | 47.463 |
| 10 | 2036-11-24 | 115.000 | 57.000 | 172.000 | 38.00% | 65.360 | 5.160 | 2.816 | 13.134 | 49.409 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner CF | End NWC | Op capital | End debt | Owner financing | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.666 | 5.590 | 5.659 | 0.000 | 1.525 | 61.274 | 18.366 | 145.567 | 58.692 | 86.875 | 0.914662 | 56.045 |
| 2 | 4.970 | 4.828 | (2.746) | 0.000 | (1.229) | 45.188 | 15.620 | 142.679 | 57.463 | 85.216 | 0.836607 | 37.805 |
| 3 | 4.035 | 4.304 | (2.170) | 0.000 | (0.809) | 36.234 | 13.450 | 140.778 | 56.654 | 84.124 | 0.765212 | 27.727 |
| 4 | 3.618 | 4.020 | (1.390) | 0.000 | (0.421) | 36.262 | 12.060 | 139.790 | 56.233 | 83.557 | 0.699911 | 25.380 |
| 5 | 3.627 | 4.046 | (0.203) | 0.000 | 0.092 | 37.803 | 11.858 | 140.006 | 56.325 | 83.681 | 0.640182 | 24.201 |
| 6 | 3.796 | 4.088 | (0.178) | 0.000 | 0.049 | 40.385 | 11.680 | 140.121 | 56.374 | 83.747 | 0.585550 | 23.648 |
| 7 | 4.118 | 4.270 | (0.243) | 0.000 | (0.038) | 43.605 | 11.438 | 140.031 | 56.336 | 83.695 | 0.535580 | 23.354 |
| 8 | 4.452 | 4.452 | (0.308) | 0.000 | (0.131) | 45.683 | 11.130 | 139.723 | 56.205 | 83.518 | 0.489875 | 22.379 |
| 9 | 4.800 | 4.634 | 0.455 | 0.000 | 0.123 | 47.297 | 11.585 | 140.013 | 56.328 | 83.685 | 0.448070 | 21.192 |
| 10 | 5.160 | 4.816 | 0.455 | 0.000 | 0.047 | 49.346 | 12.040 | 140.124 | 56.375 | 83.748 | 0.409833 | 20.223 |

Period 11 revenue is `$178.020bn`, EBIT `$67.648bn`, NOPAT `$53.442bn`, and net income `$51.215bn`. `R = 13.00% J` requires `26.92% D` of NOPAT, or `$14.388bn`, to be reinvested. Period-11 owner CF is `$42.951bn`; terminal value is `$736.728bn`, PV terminal value `$301.935bn`, and PV of periods 1–10 `$281.954bn`. Equity is `$611.095bn`, or **$125.045 per share**, unfloored and floored.

## O4 — Software Escape, probability 0.10

VCF customers migrate, obtain concessions or avoid bundled renewals. Semiconductor revenue follows O2, but software revenue contracts through P4 and never returns to its estimated FY2026 level until P10.

### Operating schedule

| P | End | Semi rev | Software rev | Revenue | Op margin | Op income | SBC memo | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 132.200 | 30.000 | 162.200 | 47.00% | 76.234 | 8.110 | 2.858 | 11.740 | 61.636 |
| 2 | 2028-11-24 | 205.000 | 27.000 | 232.000 | 40.00% | 92.800 | 9.280 | 2.957 | 15.273 | 74.569 |
| 3 | 2029-11-24 | 235.000 | 25.000 | 260.000 | 37.00% | 96.200 | 9.100 | 3.086 | 16.760 | 76.353 |
| 4 | 2030-11-24 | 250.000 | 24.000 | 274.000 | 37.00% | 101.380 | 8.768 | 3.119 | 18.670 | 79.592 |
| 5 | 2031-11-24 | 260.000 | 24.000 | 284.000 | 38.00% | 107.920 | 8.520 | 3.154 | 20.953 | 83.813 |
| 6 | 2032-11-24 | 270.000 | 25.000 | 295.000 | 39.00% | 115.050 | 8.850 | 3.180 | 23.493 | 88.377 |
| 7 | 2033-11-24 | 278.000 | 26.000 | 304.000 | 40.00% | 121.600 | 9.120 | 3.201 | 24.864 | 93.535 |
| 8 | 2034-11-24 | 286.000 | 27.000 | 313.000 | 40.50% | 126.765 | 9.390 | 3.205 | 25.948 | 97.613 |
| 9 | 2035-11-24 | 295.000 | 28.000 | 323.000 | 41.00% | 132.430 | 9.690 | 3.233 | 27.131 | 102.065 |
| 10 | 2036-11-24 | 305.000 | 29.000 | 334.000 | 41.00% | 136.940 | 10.020 | 3.257 | 28.073 | 105.609 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner CF | End NWC | Op capital | End debt | Owner financing | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.786 | 5.677 | 6.757 | 0.000 | 1.979 | 58.966 | 19.464 | 146.633 | 59.146 | 87.487 | 0.914662 | 53.934 |
| 2 | 8.120 | 8.120 | 6.056 | 0.000 | 2.578 | 71.091 | 25.520 | 152.689 | 61.724 | 90.965 | 0.836607 | 59.475 |
| 3 | 7.800 | 8.840 | 0.480 | 0.000 | 0.647 | 75.480 | 26.000 | 154.209 | 62.371 | 91.838 | 0.765212 | 57.758 |
| 4 | 7.398 | 9.042 | 0.030 | 0.000 | 0.713 | 78.630 | 26.030 | 155.883 | 63.083 | 92.799 | 0.699911 | 55.034 |
| 5 | 7.384 | 9.088 | (0.470) | 0.000 | 0.525 | 83.104 | 25.560 | 157.117 | 63.609 | 93.508 | 0.640182 | 53.202 |
| 6 | 7.670 | 9.145 | (0.485) | 0.000 | 0.421 | 87.808 | 25.075 | 158.107 | 64.030 | 94.077 | 0.585550 | 51.416 |
| 7 | 8.208 | 9.120 | (0.755) | 0.000 | 0.067 | 93.445 | 24.320 | 158.264 | 64.097 | 94.167 | 0.535580 | 50.047 |
| 8 | 8.764 | 9.390 | 0.720 | 0.000 | 0.573 | 96.839 | 25.040 | 159.610 | 64.670 | 94.940 | 0.489875 | 47.439 |
| 9 | 9.367 | 9.690 | 0.800 | 0.000 | 0.478 | 101.420 | 25.840 | 160.733 | 65.148 | 95.585 | 0.448070 | 45.443 |
| 10 | 10.020 | 10.020 | 0.880 | 0.000 | 0.375 | 105.104 | 26.720 | 161.613 | 65.522 | 96.090 | 0.409833 | 43.075 |

Period 11 revenue is `$345.690bn`, EBIT `$141.733bn`, NOPAT `$111.969bn`, and net income `$109.381bn`. `R = 15.00% J` requires `23.33% D` of NOPAT, or `$26.126bn`, to be reinvested. Owner CF is `$94.376bn`; terminal value is `$1,618.797bn`, PV terminal value `$663.436bn`, and periods 1–10 contribute `$516.824bn`. Equity is `$1,207.466bn`, or **$247.077 per share**, unfloored and floored.

## O5 — Financing Unwind, probability 0.07

A financing-dependent customer delays or reduces deployment, and Broadcom pays `$5bn` in P1 and `$15bn` in P2 to complete or unwind commitments and acquire/redeploy associated rights or equipment. Lenders fund ordinary investment at `L` but none of this special `$20bn` cash requirement. Interest rises to 6.5% in P2–P3 before fading to 5%.

### Operating schedule

| P | End | Semi rev | Software rev | Revenue | Op margin | Op income | SBC memo | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 100.000 | 34.000 | 134.000 | 42.00% | 56.280 | 6.700 | 2.858 | 8.547 | 44.874 |
| 2 | 2028-11-24 | 82.000 | 37.000 | 119.000 | 30.00% | 35.700 | 4.760 | 3.817 | 5.420 | 26.463 |
| 3 | 2029-11-24 | 90.000 | 40.000 | 130.000 | 32.00% | 41.600 | 4.550 | 3.693 | 6.823 | 31.084 |
| 4 | 2030-11-24 | 105.000 | 43.000 | 148.000 | 34.00% | 50.320 | 4.736 | 3.399 | 8.915 | 38.006 |
| 5 | 2031-11-24 | 120.000 | 46.000 | 166.000 | 36.00% | 59.760 | 4.980 | 3.131 | 11.326 | 45.303 |
| 6 | 2032-11-24 | 135.000 | 49.000 | 184.000 | 37.00% | 68.080 | 5.520 | 3.004 | 13.666 | 51.410 |
| 7 | 2033-11-24 | 148.000 | 52.000 | 200.000 | 38.00% | 76.000 | 6.000 | 2.868 | 15.358 | 57.775 |
| 8 | 2034-11-24 | 158.000 | 55.000 | 213.000 | 38.00% | 80.940 | 6.390 | 2.881 | 16.392 | 61.666 |
| 9 | 2035-11-24 | 165.000 | 58.000 | 223.000 | 38.00% | 84.740 | 6.690 | 2.882 | 17.190 | 64.668 |
| 10 | 2036-11-24 | 171.000 | 61.000 | 232.000 | 38.00% | 88.160 | 6.960 | 2.894 | 17.906 | 67.360 |

### Owner cash flow and balance sheet

| P | D&A | Capex | WC invest | Other reinvest | Net borrowing | Owner CF | End NWC | Op capital | End debt | Owner financing | DF | PV owner CF |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6.432 | 4.020 | 6.053 | 5.000 | 1.550 | 37.783 | 18.760 | 150.625 | 58.717 | 91.908 | 0.914662 | 34.559 |
| 2 | 4.165 | 2.975 | (3.290) | 15.000 | (1.907) | 14.036 | 15.470 | 161.145 | 56.810 | 104.335 | 0.836607 | 11.743 |
| 3 | 3.900 | 3.380 | 0.130 | 0.000 | (0.166) | 31.308 | 15.600 | 160.755 | 56.644 | 104.111 | 0.765212 | 23.957 |
| 4 | 3.996 | 3.996 | 0.680 | 0.000 | 0.289 | 37.616 | 16.280 | 161.435 | 56.933 | 104.502 | 0.699911 | 26.328 |
| 5 | 4.316 | 4.648 | 0.320 | 0.000 | 0.278 | 44.928 | 16.600 | 162.087 | 57.211 | 104.876 | 0.640182 | 28.762 |
| 6 | 4.784 | 5.152 | (0.040) | 0.000 | 0.140 | 51.222 | 16.560 | 162.415 | 57.351 | 105.065 | 0.585550 | 29.993 |
| 7 | 5.400 | 5.600 | 0.440 | 0.000 | 0.272 | 57.407 | 17.000 | 163.055 | 57.623 | 105.432 | 0.535580 | 30.746 |
| 8 | 5.964 | 5.964 | 0.040 | 0.000 | 0.017 | 61.644 | 17.040 | 163.095 | 57.640 | 105.455 | 0.489875 | 30.198 |
| 9 | 6.467 | 6.244 | 0.800 | 0.000 | 0.246 | 64.336 | 17.840 | 163.672 | 57.886 | 105.787 | 0.448070 | 28.827 |
| 10 | 6.960 | 6.496 | 0.720 | 0.000 | 0.109 | 67.213 | 18.560 | 163.928 | 57.995 | 105.934 | 0.409833 | 27.546 |

Period 11 revenue is `$240.120bn`, EBIT `$91.246bn`, NOPAT `$72.084bn`, and net income `$69.793bn`. `R = 12.00% J` requires `29.17% D` of NOPAT, or `$21.025bn`, to be reinvested. Owner CF is `$57.718bn`; terminal value is `$990.021bn`, PV terminal value `$405.743bn`, and periods 1–10 contribute `$272.659bn`. Equity is `$705.607bn`, or **$144.385 per share**, unfloored and floored.

## O6 — Restructuring, probability 0.03

This outcome is valued through an immediate recovery waterfall rather than a going-concern DCF. The AI claim does not add the August `$29bn` and October `$43bn` maxima mechanically. It uses the later `$43bn` maximum plus `$32bn J` of net purchase-commitment, cancellation and related claims.

| Recovery item | Amount | Status and basis |
|---|---:|---|
| Cash and investments | 31.500 | J; valuation-date bridge, with no separate value assigned to strategic equity |
| Receivables and contract assets | 14.000 | J; partial recovery from filed balances |
| Inventory and PP&E | 8.000 | J; stressed recovery after obsolescence |
| Operating businesses and IP sale | 70.000 | J; recognizes that creditors retain valuable semiconductor/software assets |
| **Total recoverable assets** | **123.500 D** | |
| Ordinary debt claims | 57.167 | J bridge from filed debt |
| Operating, employee and tax claims | 25.000 | J |
| AI backstop and commitment claims | 75.000 | J |
| Restructuring and administration | 5.000 | J |
| **Total claims** | **162.167 D** | |
| **Unfloored common residual** | **(38.667) D** | |
| **Unfloored value per share** | **$(7.912) D** | |
| **Floored common value** | **$0.000** | Absolute-priority treatment |

## Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| FY2026 exit revenue | `$105.889bn D`: semiconductor `$74.363bn J`, software `$31.526bn J` | O1–O5 | Filed nine-month revenue and segments plus `$34.8bn` Q4 guidance and `$21.7bn` AI guidance. The non-AI/software Q4 allocation is judgment. S3–S4. |
| P1 construction | Total revenue `$167.2bn`, `$166.9bn`, `$159.7bn`, `$162.2bn`, `$134.0bn` for O1–O5 | Outcome-specific | Mostly FY2027 plus 23 days of FY2028. O1/O2 assume announced programs ramp; O3, O4 and O5 depart because of their inherited causes. Google’s agreement extends to 2031 and OpenAI calls its platform multigeneration, but neither provides annual dollars. S6–S7. |
| Revenue fade | P10 growth approximately 3.4%–4.0%; terminal `g=3.50% J` | O1–O5 | Every P10 growth rate is within two points of `g`. The September 2026 Fed long-run medians are 2.0% real GDP and 2.0% PCE inflation, or `4.04% D` compounded nominal; 3.5% is a conservative scale-adjusted rate. S14. |
| Consolidated operating margins | P10: 50%, 46%, 38%, 41%, 38% for O1–O5 | Outcome-specific | TTM Broadcom GAAP margin was 48.05% D and Q3 was 53.92% D. Damodaran’s January 2026 after-tax margins imply pretax benchmarks of 43.87% for semiconductors and 41.29% for system/application software at a 21% tax rate. O1 retains a platform premium; O2 a smaller moat premium; O3–O5 settle at or below the benchmark. S3, S13. |
| SBC expense | Revenue ratios 5.0%, 4.0%, 3.5%, 3.2%, then 3.0% | O1–O5 | Q3 SBC was `$2.019bn`; nine-month SBC `$6.287bn`; unrecognized compensation was `$18.221bn` over 2.9 years. Absolute SBC does not disappear and remains an operating expense. S3. |
| D&A | Ratios 4.8%, 3.5%, 3.0%, 2.7%, 2.6%, 2.6%, 2.7%, 2.8%, 2.9%, 3.0% | O1–O5 | Filed acquisition-intangible amortization is `$6.980bn` FY2027, `$5.833bn` FY2028, `$4.686bn` FY2029 and `$3.479bn` FY2030, after which depreciation on new capex becomes a larger share. S3. |
| Capex | O1 4.0% fading to 3.2%; O2/O4 3.5% to 3.0%; O3 3.5% to 2.8%; O5 3.0%, 2.5%, then 2.8% | Outcome-specific | TTM capex was only `$1.250bn D`, but Q3 capex was `$0.532bn S` and the AI ramp requires additional specialty capacity, prototypes, optics and facilities. Much wafer and rack investment remains outsourced, limiting ratios. S3–S4. |
| Working capital | Opening `$12.707bn J`; outcome ratios begin at 11.5%–14.0% of revenue and settle at 7%–8% | O1–O5 | Filed operating NWC was `$9.612bn D`; TTM current working-capital investment was `$11.018bn D`. Damodaran’s January 2026 noncash-WC benchmarks are 22.62% semiconductor and 10.05% software, but Broadcom’s contract liabilities and factoring make those unadjusted peer ratios too high. S3, S13. |
| Other reinvestment | Zero except O5’s `$5bn/$15bn` in P1/P2 | O1–O5 | Broadcom expenses R&D; no capitalized book R&D or ordinary acquisition is forecast. O5 represents recovered equipment/rights and settlement cash. No debt funding is assumed for the special loss. S3, S5, S8–S9. |
| Tax | 16%, 17%, 18%, 19%, 20%, then 21% | O1–O5 | Nine-month effective rate was 11.47% D and cash taxes were `$2.228bn S`. Singapore incentives expire through 2030, Malaysia’s holiday in 2028, and global-minimum-tax liabilities have begun. The path converges to the U.S. statutory rate. S3, S5. |
| Interest | 5.0% base; O5 rises to 6.5% in P2–P3 before fading | O1–O5 | Q3 interest of `$0.778bn` on roughly `$60bn` debt implies about a 5.2% annual run rate. O5’s spread is judgment. S3. |
| Debt share `L` | `59.419 / [59.419 + 99.690 − (23.975 − 4.4552)] = 42.5670% D` | O1–O5 | Uses the latest filed carrying debt and book equity, less cash above a 5%-of-revenue operating minimum. S3. |
| Net borrowing | `L × (capex − D&A + WC investment)` plus `L × other reinvestment`, except no debt against O5’s special reinvestment | O1–O5 | Ordinary lenders refinance existing debt and fund their historical capital share. SPV financing tied to customer racks is classified as operating/customer-backed, not Broadcom financing debt. S3, S8. |
| Opening debt | `$57.167bn J` | O1–O5 | Assumes the `$2.252bn` filed current debt matured or was paid after August 2. The December 10-K had not yet confirmed this. S3. |
| Cash bridge | `$23.975 + 14.000 − 3.100 − 2.252 − 1.000 = 31.623bn D`, rounded conservatively to `$31.500bn J` | O1–O6 | Q4 FCF is judgment anchored to Q3 FCF of `$13.665bn` and Q4 guidance; dividend uses the Q3 cash run rate; debt repayment is unconfirmed; the Anthropic investment is sourced. No material Q4 repurchase or acquisition is assumed. S3–S4, S9. |
| Excess assets | `$31.500 − 5.29445 + 1.000 = 27.20555bn D` | O1–O5 | Operating cash is 5% of estimated FY2026 revenue. Anthropic equity is added at its `$1bn` cost after the same payment was deducted in the cash bridge. No liquidity premium, discount or trapped-cash adjustment is available. S9. |
| Diluted shares | `4.887bn J`, held constant | All | Latest Q3 diluted weighted average: 4.887bn; actual shares on August 28 were 4.773630bn and 165m RSUs were outstanding. This is the best filed diluted proxy, not a literal November 24 count. S3. |
| Historical ROIC | `26.34% D` | Benchmark | TTM NOPAT is `$42.814bn × (1−16%) = $35.964bn`; average invested capital is `$136.517bn`, using the same minimum-cash convention. |
| Return on new capital `R` | O1 20.53%; O2 16%; O3 13%; O4 15%; O5 12% | Outcome-specific | All exceed `r` because each surviving company retains at least a structural mainframe or reusable semiconductor-IP moat; O1 uses the semiconductor sector’s 20.53% normalized ten-year ROIC directly. Others are judgmental haircuts. January 2026 normalized ROIC was 20.53% semiconductor and 22.95% system/application software. S12. |
| Liability classification | Ordinary notes/term loans financing; corporate leases, pensions, tax and contract liabilities operating; AI SPV and backstops operating/contingent until called | All | Operating leases and related amortization remain in operating results. No material separately financed pension obligation is disclosed. The customer-specific SPV exists only with the racks and is not added to Broadcom debt; O5/O6 recognize loss only if the support is called. S3, S8. |

## Limitations and disagreements in the evidence

- FY2026 ended November 1 but was not scheduled to be reported until December 9. The cash bridge, year-end debt, repurchases, working capital and segment exit run rate are therefore estimates. Every `$1bn` error in excess assets changes value by about `$0.205` per share.
- The 4.887bn denominator is a quarterly treasury-stock-method weighted average. Holding it fixed follows the stage rule but suppresses later dilution or repurchase effects even though SBC remains an expense.
- Broadcom has not reconciled whether the August `$29bn` and October `$43bn` backstop maxima overlap. Anthropic’s filing indicates that the October assignment modified part of the existing lease structure rather than simply increasing aggregate rent, so the model does not add them. O5’s `$20bn` cash cost and O6’s `$75bn` aggregate AI claim remain judgments.
- Segment revenue may contain changing chip, memory, networking, rack and upfront-license content. The filings do not provide units, ASPs, rack accounting or customer economics, so segment growth is an outcome-level path rather than a bottom-up shipment model.
- The operating balance sheet is a net-invested-capital roll-forward, not a forecast of every GAAP asset and liability caption. It balances each year, but goodwill, deferred taxes and individual contract assets are not separately forecast.
- Damodaran’s ROIC page identifies the data as January 2026 near its header but carries a stale “January 2025” footer. The values are treated as the site’s January 2026 dataset because the downloadable-data header and companion January 2026 margin dataset agree on the observation set; this metadata conflict remains a limitation.
- Present values of terminal value are 58.2%, 53.3%, 49.4%, 54.9% and 57.5% of O1–O5 equity before excess assets. Consequently, terminal margin, `R`, `g` and the durability of the inherited moats remain material.
- No positive recovery is assigned to O6 common equity. That is an absolute-priority judgment, not a claim that Broadcom’s operating assets become worthless.

## Source register

All sources were retrieved November 24, 2026.

- **S1 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: table header “10 Yr” and row November 23, 2026, showing 4.92%.
- **S2 — Aswath Damodaran, NYU Stern, [Damodaran Online Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Equity Risk Premiums,” November 1, 2026 trailing-12-month adjusted-payout ERP, 4.41%.
- **S3 — SEC/Broadcom, [Form 10-Q for the quarter ended August 2, 2026](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), filed September 10, 2026.** Locations: balance sheet p.2; operations and diluted shares p.3; cash flows p.5; debt Note 6 pp.14–17; SBC Note 7 pp.17–18; taxes and segments pp.18–20; intangible amortization p.12; commitments/backstop pp.20–21; MD&A pp.23–31.
- **S4 — Broadcom, [Third Quarter Fiscal Year 2026 Financial Results and Quarterly Dividend](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial), September 2, 2026.** Locations: opening financial highlights, segment table, cash/dividend discussion and “Fourth Quarter Fiscal Year 2026 Business Outlook.”
- **S5 — SEC/Broadcom, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf).** Locations: MD&A pp.33–44, including tax incentives pp.35–36; statements pp.49–51; SBC Note 11 pp.79–81; tax Note 12 pp.81–83; segments pp.84–85.
- **S6 — SEC/Broadcom, [Form 8-K dated April 6, 2026](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm).** Exact location: Item 8.01, Google TPU and rack-component agreement through 2031 and Anthropic deployment conditions.
- **S7 — Broadcom and OpenAI, [OpenAI and Broadcom Unveil LLM-Optimized Intelligence Processor](https://investors.broadcom.com/news-releases/news-release-details/openai-and-broadcom-unveil-llm-optimized-intelligence-processor), June 24, 2026.** Exact locations: opening announcement and “Building a multi-generation platform with partners.”
- **S8 — SEC/Broadcom, [Form 8-K dated October 26, 2026](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm).** Exact location: Item 2.03, lines describing the SPV, 72.5% residual support and approximately `$43bn` maximum.
- **S9 — SEC/Anthropic, [Form 424B4 prospectus](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), November 2026.** Locations: Broadcom’s `$1bn` concurrent investment, lines 1498–1502; Broadcom financing arrangements, lines 4946–5038; equipment leases and October assignment, lines 14585–14628; liquidity and restricted cash, lines 14638–14644.
- **S10 — SEC/Marvell, [Form 10-Q for the quarter ended August 1, 2026](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000025/mrvl-20260801.htm).** Exact location: Item 1A, internal custom-chip development, shorter product cycles, inventory obsolescence and demand-forecast risks.
- **S11 — SEC/Nutanix, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1618732/000119312526394793/ntnx-20260731.htm).** Exact location: Item 1A, lines 826–835, customer evaluation of VMware alternatives and migration costs, contracts and operational barriers.
- **S12 — Aswath Damodaran, NYU Stern, [Return on Capital by Sector (US)](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).** Locations: column definitions and semiconductor/software rows; lease-and-R&D-adjusted after-tax ROIC 27.23%/29.32% and normalized ROIC 20.53%/22.95%.
- **S13 — Aswath Damodaran, NYU Stern, [Margin/ROIC by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) and [Working Capital Ratios](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/wcdata.html).** Locations: January 2026 semiconductor and system/application-software rows.
- **S14 — Federal Reserve, [September 16, 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).** Exact location: Table 1, longer-run medians of 2.0% real GDP growth and 2.0% PCE inflation.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| O1 | 50.00% | Broadcom TTM 48.05%; semiconductor/software pretax sector benchmarks 43.87%/41.29% | Structural open-Ethernet/custom-compute standard plus existing IP and software barriers | 20.53% | Damodaran semiconductor normalized ten-year ROIC, 20.53% |
| O2 | 46.00% | Same sector benchmarks; modest premium for Broadcom’s mix and current scale | Structural reusable semiconductor IP, specialty know-how and mainframe captivity; AI design-ins remain contestable | 16.00% J | Haircut to 20.53% semiconductor and 22.95% software normalized ROIC |
| O3 | 38.00% | Below sector benchmarks following lost programs | Displaced design-in moat fails; remaining IP, specialty processes and mainframe captivity survive | 13.00% J | Severe haircut to sector normalized ROIC |
| O4 | 41.00% | Approximately the 41.29% software pretax benchmark and below semiconductor benchmark | VCF captivity fails; semiconductor IP and mainframe captivity survive | 15.00% J | Haircut to semiconductor/software normalized ROIC |
| O5 | 38.00% | Below both sector benchmarks after financing and customer-credit damage | Technical IP and mainframe barriers survive; financing is not a moat | 12.00% J | Near-r floor plus a reduced surviving-moat premium |

## Sensitivities

Values are floored dollars per share. `Base ±100 bp` changes only `r`; `g` and moat-supported `R` remain fixed. “Without new borrowing” retains/refinances opening debt but sets explicit and terminal net borrowing to zero. “Ratios held” keeps each outcome’s P3 margin, capex, D&A and NWC ratios through P10 and the terminal margin.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $631.130 | $444.245 | $495.449 | $558.366 |
| O2 | $380.460 | $274.482 | $299.394 | $346.621 |
| O3 | $147.562 | $109.031 | $116.274 | $114.763 |
| O4 | $296.212 | $212.218 | $230.526 | $228.361 |
| O5 | $174.232 | $123.263 | $131.476 | $124.526 |
| O6 | $0.000 | $0.000 | $0.000 | $0.000 |

Probability-weighted fair value is **$301.257 per share D**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open Standard | 0.20 | $521.735 |
| O2 | Design-In Harvest | 0.45 | $318.530 |
| O3 | Silicon Displacement | 0.15 | $125.045 |
| O4 | Software Escape | 0.10 | $247.077 |
| O5 | Financing Unwind | 0.07 | $144.385 |
| O6 | Restructuring | 0.03 | $0.000 |
| **Probability-weighted** | **Fair value** | **1.00** | **$301.257** |