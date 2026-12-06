Constants — `r = 0.0488 + 0.0420 = 0.0908` (Treasury nominal 10-year par yield 4.88%, November 9, 2026, [Daily Treasury Par Yield Curve Rates, 11/09/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); Damodaran implied US ERP 4.20%, October 1, 2026, trailing-12-month adjusted payout, [Damodaran Online, ERP section](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 9, 2026; diluted shares 442.621 million; excess assets $5.976 billion; `L = $3.549bn debt / $4.410bn invested capital = 80.4762%`; schedules are USD billions except shares and per-share values.

# Moderna model

## Conclusion

The probability-weighted scenario value is **$33.00 per diluted share**. This is not a statistical expectation or a market-price comparison; it is the probability-weighted value of the six representative business paths fixed in the weigh stage.

| ID | Outcome | Probability | Per share | Net borrowing = zero | `r − 100bp` | `r + 100bp` | P6 ratios held through P10 |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Broad oncology | 30% | **$66.95** | $54.42 | $80.90 | $56.95 | $52.46 |
| O2 | Melanoma franchise | 36% | **$23.71** | $20.79 | $26.85 | $21.45 | $23.63 |
| O3 | Alternative therapy | 6% | **$25.88** | $21.40 | $30.63 | $22.50 | $17.66 |
| O4 | Seasonal self-funding | 13% | **$16.46** | $14.53 | $18.42 | $15.07 | $13.89 |
| O5 | Controlled runoff | 12% | **$5.72** | $5.91 | $5.58 | $5.85 | $4.81 |
| O6 | Financial distress | 3% | **$0.00** | $0.40 | $0.00 | $0.23 | $0.00 |
| **Weighted** |  | **100%** | **$33.00** |  |  |  |  |

No model-stage evidence contradicted the six outcomes or their probabilities. The values changed materially during model construction when the mature operating-cost assumptions were reconciled to the owner-cash-margin ranges fixed in the weigh stage. The final P10 owner-cash margins with net borrowing set to zero are 18.5%, 11.4%, 14.8%, 9.2%, and −1.1% for O1–O5, respectively, all within those ranges.

The model, its full-precision inputs, and 60-row revenue, cash-bridge and balance-sheet validation are reproducible in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261109T213928Z-2637/workings/03-model-dcf.ps1). The decimal test returned 1.21; probabilities summed to exactly 1; all 60 revenue sums, owner-cash bridges and balance-sheet identities passed to $0.000000001 billion.

## Period 1 construction

Period 1 ends November 9, 2027. The revenue construction is:

- 2026 guidance midpoint: `(2.236 + 2.430) / 2 = $2.333bn`.
- Implied Q4 2026 revenue: `$2.333bn − $1.847bn reported through September = $0.486bn`.
- Future Q4 portion after the valuation date: `$0.486bn × 52/92 = $0.275bn`.
- Plus 313/365 of each outcome’s implied 2027 revenue.

The latest-quarter comparable run rate is Q3 2026 annualized: revenue $5.252 billion; capex $0.188 billion; D&A $0.272 billion; tax $0.036 billion. Comparable net margin is approximately 5.1%, derived from Q3 net income of $162 million less $62 million of interest income on separately valued financial assets and the $33 million favorable R&D estimate revision. Q3 is the peak seasonal vaccine quarter, so its annualized revenue and margin are not a full-year run rate. [Moderna Q3 2026 Form 10-Q, statements of operations and cash flows and MD&A](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Company guidance is fiscal-2026 revenue of $2.236–$2.430 billion, approximately $0.8 billion cost of sales excluding the $0.9 billion litigation settlement, $2.7 billion R&D, $1.0 billion SG&A, negligible tax and $0.2 billion capex. The company has also targeted 2027 cash costs of $3.5–$3.9 billion and GAAP operating expenses of $4.2–$4.6 billion, but has not supplied a quantified 2027 revenue target or contractual minimum purchase amount. [Q3 2026 earnings release, “2026 Financial Framework”](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm); [2025 Analyst Day, financial updates](https://www.sec.gov/Archives/edgar/data/1682852/000162828025053318/exhibit9912025analystday.htm).

| Outcome | Line | P1 forecast | Company guidance | Q3 annualized comparable | P1 target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 3.250 | 2026: 2.236–2.430 | 5.252 | No quantified 2027 target; implied FY2027 path 3.470 |
| O1 | Net margin | (43.7%) | No net-margin guide; implied 2026 ex-settlement operating margin about (92.9%) | 5.1% | 2027 cash-cost target 3.5–3.9 |
| O1 | Capex | 0.250 | 0.200 | 0.188 | None |
| O1 | D&A | 0.250 | None | 0.272 | None |
| O1 | Tax | 0.016 | Negligible | 0.036 | None |
| O2 | Revenue | 3.100 | 2.236–2.430 | 5.252 | Implied FY2027 path 3.295 |
| O2 | Net margin | (46.5%) | As above | 5.1% | 2027 cash-cost target |
| O2 | Capex | 0.220 | 0.200 | 0.188 | None |
| O2 | D&A | 0.250 | None | 0.272 | None |
| O2 | Tax | 0.016 | Negligible | 0.036 | None |
| O3 | Revenue | 2.950 | 2.236–2.430 | 5.252 | Implied FY2027 path 3.120 |
| O3 | Net margin | (56.2%) | As above | 5.1% | Recordati terms are milestones/royalties, not guaranteed revenue |
| O3 | Capex | 0.220 | 0.200 | 0.188 | None |
| O3 | D&A | 0.250 | None | 0.272 | None |
| O3 | Tax | 0.015 | Negligible | 0.036 | None |
| O4 | Revenue | 3.000 | 2.236–2.430 | 5.252 | Implied FY2027 path 3.178; government contract minimums undisclosed |
| O4 | Net margin | (49.3%) | As above | 5.1% | 2027 cash-cost target |
| O4 | Capex | 0.200 | 0.200 | 0.188 | None |
| O4 | D&A | 0.250 | None | 0.272 | None |
| O4 | Tax | 0.015 | Negligible | 0.036 | None |
| O5 | Revenue | 2.680 | 2.236–2.430 | 5.252 | Implied FY2027 path 2.805 |
| O5 | Net margin | (62.5%) | As above | 5.1% | Cost reduction, not a revenue target |
| O5 | Capex | 0.120 | 0.200 | 0.188 | Below maintenance history as facilities are harvested |
| O5 | D&A | 0.240 | None | 0.272 | None |
| O5 | Tax | 0.013 | Negligible | 0.036 | None |
| O6 | Revenue | 2.650 | 2.236–2.430 | 5.252 | Implied FY2027 path 2.770 |
| O6 | Net margin | (77.1%) | As above | 5.1% | No distress-period management target |
| O6 | Capex | 0.150 | 0.200 | 0.188 | Liquidity-preservation judgment |
| O6 | D&A | 0.250 | None | 0.272 | None |
| O6 | Tax | 0.013 | Negligible | 0.036 | None |

All P1 revenue figures exceed the 2026 guidance midpoint by more than 2%, but the comparison spans different periods: P1 contains only 52 days of guided 2026 revenue and 313 days of 2027. All are more than 10% below the Q3 annualized rate because Q3 contains most annual respiratory-vaccine shipments. The negative P1 margins include a full twelve months of R&D and SG&A rather than annualizing the peak sales quarter. Capex differences reflect the operating mechanism: oncology expansion preserves investment, while runoff and distress harvest existing facilities.

The latest balance sheet is September 30, 2026, forty days before valuation. Receipts and spending from October 1 through November 9 are excluded from P1. The $5.976 billion excess-asset addition remains the research-stage September 30 amount because no intervening balance sheet exists. This is a limitation: the $1.367 billion seasonal receivable balance and the $8.1–$8.3 billion year-end cash guidance suggest substantial post-quarter collections, but the net forty-day cash movement cannot be established without speculation.

# Outcome schedules

COGS, R&D and SG&A include their allocated D&A and SBC. D&A and SBC are shown separately for the owner-cash bridge and transparency; SBC is never added back. “Other” revenue includes grants, licensing, stand-ready manufacturing and partnerships. INT is Moderna-recognized intismeran collaboration economics, not gross regimen sales.

## O1 — Broad oncology

Intismeran launches in melanoma during P1 and expands into a second tumor by P5. Revenue grows from $3.250 billion to $14.470 billion, including $8.800 billion of Moderna-recognized intismeran economics at P10. Ongoing R&D and commercialization keep P10 EBIT margin at 27.0% and zero-borrowing owner-cash margin at 18.5%.

### Income schedule

| P | End | COVID | RSV | Flu | INT | Alt. | Other | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 2.350 | .100 | .250 | .250 | .050 | .250 | 3.250 | 1.300 | 2.400 | .900 | (1.350) | .055 | .016 | (1.421) | .450 |
| 2 | 2028-11-09 | 2.300 | .140 | .550 | 1.000 | .100 | .300 | 4.390 | 1.712 | 2.400 | .950 | (.672) | .067 | .022 | (.761) | .430 |
| 3 | 2029-11-09 | 2.250 | .180 | .800 | 2.200 | .150 | .350 | 5.930 | 2.253 | 2.500 | 1.050 | .127 | .089 | .031 | .006 | .400 |
| 4 | 2030-11-09 | 2.200 | .210 | 1.000 | 3.000 | .250 | .400 | 7.060 | 2.612 | 2.700 | 1.150 | .598 | .118 | .055 | .425 | .380 |
| 5 | 2031-11-09 | 2.150 | .230 | 1.200 | 4.000 | .400 | .450 | 8.430 | 3.035 | 2.900 | 1.250 | 1.245 | .144 | .088 | 1.013 | .360 |
| 6 | 2032-11-09 | 2.100 | .250 | 1.350 | 5.400 | .550 | .500 | 10.150 | 3.603 | 3.100 | 1.400 | 2.047 | .170 | .130 | 1.747 | .340 |
| 7 | 2033-11-09 | 2.050 | .260 | 1.450 | 6.700 | .700 | .550 | 11.710 | 4.099 | 3.300 | 1.550 | 2.762 | .195 | .166 | 2.400 | .320 |
| 8 | 2034-11-09 | 2.000 | .270 | 1.550 | 7.800 | .850 | .600 | 13.070 | 4.575 | 3.500 | 1.700 | 3.296 | .217 | .419 | 2.659 | .300 |
| 9 | 2035-11-09 | 1.950 | .280 | 1.620 | 8.450 | 1.000 | .650 | 13.950 | 4.883 | 3.650 | 1.850 | 3.568 | .240 | .768 | 2.559 | .290 |
| 10 | 2036-11-09 | 1.900 | .290 | 1.680 | 8.800 | 1.100 | .700 | 14.470 | 5.065 | 3.650 | 1.850 | 3.906 | .262 | .837 | 2.806 | .280 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash | PV owner cash | Operating cash | NWC | Fixed assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.421) | .250 | .250 | .018 | .150 | .135 | **(1.454)** | (1.333) | 2.000 | .163 | 2.415 | 4.578 | 3.684 |
| 2 | (.761) | .240 | .280 | .057 | .200 | .239 | **(.819)** | (.688) | 2.000 | .220 | 2.655 | 4.875 | 3.923 |
| 3 | .006 | .240 | .350 | .077 | .200 | .311 | **(.069)** | (.053) | 2.000 | .297 | 2.965 | 5.262 | 4.234 |
| 4 | .425 | .250 | .400 | .057 | .150 | .287 | **.355** | .251 | 2.000 | .353 | 3.265 | 5.618 | 4.521 |
| 5 | 1.013 | .270 | .450 | .069 | .100 | .280 | **.944** | .612 | 2.000 | .422 | 3.545 | 5.967 | 4.802 |
| 6 | 1.747 | .300 | .500 | .086 | .050 | .270 | **1.681** | .998 | 2.000 | .508 | 3.795 | 6.303 | 2.114 |
| 7 | 2.400 | .330 | .550 | .078 | — | .240 | **2.342** | 1.275 | 2.000 | .586 | 4.015 | 6.601 | 2.354 |
| 8 | 2.659 | .360 | .600 | .068 | — | .248 | **2.599** | 1.297 | 2.000 | .654 | 4.255 | 6.909 | 2.602 |
| 9 | 2.559 | .390 | .640 | .044 | — | .237 | **2.501** | 1.144 | 2.000 | .698 | 4.505 | 7.203 | 2.838 |
| 10 | 2.806 | .420 | .680 | .026 | — | .230 | **2.750** | 1.153 | 2.000 | .724 | 4.765 | 7.489 | 3.068 |

### Partition tests

`D` distress; `M` melanoma approval/launch; `2T` second-tumor qualification; `AA/AR` alternative approval/recurring revenue; `2+` two consecutive positive-owner-cash periods; `V` marketed vaccine franchises; `EF` external-financing dependence; `Pass` complete outcome test under precedence.

| P | D | M | 2T | AA | AR | 2+ | V | EF | Pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 1 | 0 | 0 | 0 | 0 | 5 | 1 | 0 |
| 2 | 0 | 1 | 0 | 0 | 0 | 0 | 5 | 1 | 0 |
| 3 | 0 | 1 | 0 | 0 | 0 | 0 | 5 | 0 | 0 |
| 4 | 0 | 1 | 0 | 0 | 0 | 0 | 5 | 0 | 0 |
| 5 | 0 | 1 | 1 | 0 | 0 | 1 | 5 | 0 | 1 |
| 6–10 | 0 | 1 | 1 | 0 | 0 | 1 | 5 | 0 | 1 |

Terminal revenue is $14.904 billion; EBIT margin 27.0%; D&A $0.433 billion; capex $1.430 billion; working-capital investment $0.022 billion; net reinvestment $1.019 billion; terminal net borrowing $0.820 billion; terminal owner cash $2.755 billion. The terminal reinvestment rate is 33.04%, and both `g / reinvestment rate` and `ΔNOPAT / Δinvested capital` equal 9.08%.

| Valuation bridge | Amount |
|---|---:|
| PV P1–P10 owner cash | 4.655 |
| PV terminal value | 19.002 |
| Excess assets | 5.976 |
| Equity value | **29.633** |
| Per share | **$66.95** |
| Per share, net borrowing zero | **$54.42** |

## O2 — Melanoma franchise

Intismeran becomes a sustained melanoma product but fails the P8 second-tumor test. P10 revenue is $6.440 billion, including $2.750 billion of INT economics. P10 zero-borrowing owner-cash margin is 11.4%.

### Income schedule

| P | End | COVID | RSV | Flu | INT | Other | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 2.300 | .100 | .250 | .200 | .250 | 3.100 | 1.240 | 2.350 | .880 | (1.370) | .055 | .016 | (1.440) | .440 |
| 2 | 2028-11-09 | 2.250 | .130 | .500 | .800 | .280 | 3.960 | 1.544 | 2.250 | .850 | (.684) | .060 | .020 | (.765) | .420 |
| 3 | 2029-11-09 | 2.200 | .150 | .700 | 1.500 | .300 | 4.850 | 1.843 | 2.150 | .840 | .017 | .073 | .024 | (.080) | .390 |
| 4 | 2030-11-09 | 2.150 | .160 | .820 | 2.000 | .320 | 5.450 | 2.017 | 2.100 | .870 | .464 | .086 | .043 | .334 | .360 |
| 5 | 2031-11-09 | 2.100 | .170 | .920 | 2.300 | .340 | 5.830 | 2.099 | 2.050 | .920 | .761 | .100 | .057 | .605 | .340 |
| 6 | 2032-11-09 | 2.050 | .180 | 1.000 | 2.500 | .360 | 6.090 | 2.162 | 2.050 | .980 | .898 | .111 | .064 | .724 | .320 |
| 7 | 2033-11-09 | 2.000 | .180 | 1.080 | 2.600 | .380 | 6.240 | 2.184 | 2.050 | 1.030 | .976 | .118 | .067 | .790 | .300 |
| 8 | 2034-11-09 | 1.950 | .180 | 1.120 | 2.650 | .400 | 6.300 | 2.205 | 2.070 | 1.070 | .955 | .126 | .066 | .763 | .290 |
| 9 | 2035-11-09 | 1.900 | .180 | 1.150 | 2.700 | .420 | 6.350 | 2.223 | 2.080 | 1.100 | .948 | .133 | .066 | .749 | .280 |
| 10 | 2036-11-09 | 1.850 | .180 | 1.180 | 2.750 | .480 | 6.440 | 2.254 | 2.100 | 1.140 | .946 | .139 | .066 | .741 | .280 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash | PV owner cash | Operating cash | NWC | Fixed assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.440) | .250 | .220 | .010 | .100 | .064 | **(1.456)** | (1.334) | 2.000 | .155 | 2.335 | 4.490 | 3.613 |
| 2 | (.765) | .240 | .240 | .043 | .120 | .131 | **(.797)** | (.669) | 2.000 | .198 | 2.455 | 4.653 | 3.745 |
| 3 | (.080) | .230 | .270 | .045 | .100 | .148 | **(.116)** | (.089) | 2.000 | .243 | 2.595 | 4.838 | 3.893 |
| 4 | .334 | .230 | .300 | .030 | .080 | .145 | **.299** | .211 | 2.000 | .273 | 2.745 | 5.018 | 4.038 |
| 5 | .605 | .240 | .320 | .019 | .050 | .120 | **.576** | .373 | 2.000 | .292 | 2.875 | 5.167 | 4.158 |
| 6 | .724 | .250 | .340 | .013 | — | .083 | **.704** | .418 | 2.000 | .305 | 2.965 | 5.270 | 1.283 |
| 7 | .790 | .260 | .350 | .008 | — | .078 | **.771** | .420 | 2.000 | .312 | 3.055 | 5.367 | 1.361 |
| 8 | .763 | .270 | .360 | .003 | — | .075 | **.745** | .372 | 2.000 | .315 | 3.145 | 5.460 | 1.436 |
| 9 | .749 | .280 | .370 | .003 | — | .074 | **.731** | .334 | 2.000 | .318 | 3.235 | 5.553 | 1.510 |
| 10 | .741 | .300 | .380 | .005 | — | .068 | **.724** | .304 | 2.000 | .322 | 3.315 | 5.637 | 1.578 |

### Partition tests

| P | D | M | 2T | AA | AR | 2+ | V | EF | Pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1–4 | 0 | 1 | 0 | 0 | 0 | 0 | 5 | 1 through P2 | 0 |
| 5–7 | 0 | 1 | 0 | 0 | 0 | 1 | 5 | 0 | 0 |
| 8–10 | 0 | 1 | 0 | 0 | 0 | 1 | 5 | 0 | 1 |

Terminal revenue is $6.633 billion; EBIT margin 14.7%; D&A $0.309 billion; capex $0.546 billion; working-capital investment $0.010 billion; net reinvestment $0.247 billion; terminal owner cash $0.606 billion. Terminal reinvestment is 33.04% and terminal return on new capital is 9.08%.

| Valuation bridge | Amount |
|---|---:|
| PV P1–P10 owner cash | .338 |
| PV terminal value | 4.183 |
| Excess assets | 5.976 |
| Equity value | **10.496** |
| Per share | **$23.71** |
| Per share, net borrowing zero | **$20.79** |

## O3 — Alternative therapy

No qualifying intismeran franchise emerges. Another therapy is approved in P4, generates recurring revenue from P5 and reaches $4.250 billion of P10 revenue. P10 zero-borrowing owner-cash margin is 14.8%.

### Income schedule

| P | End | COVID | RSV | Flu | Alternative | Other | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 2.300 | .100 | .250 | .050 | .250 | 2.950 | 1.239 | 2.400 | .900 | (1.589) | .055 | .015 | (1.658) | .450 |
| 2 | 2028-11-09 | 2.250 | .130 | .500 | .150 | .270 | 3.300 | 1.320 | 2.300 | .860 | (1.180) | .064 | .017 | (1.260) | .430 |
| 3 | 2029-11-09 | 2.200 | .150 | .700 | .400 | .300 | 3.750 | 1.425 | 2.200 | .850 | (.725) | .077 | .019 | (.821) | .400 |
| 4 | 2030-11-09 | 2.150 | .160 | .820 | 1.000 | .320 | 4.450 | 1.647 | 2.150 | .880 | (.227) | .095 | .022 | (.343) | .380 |
| 5 | 2031-11-09 | 2.100 | .170 | .920 | 1.800 | .340 | 5.330 | 1.919 | 2.200 | .950 | .261 | .114 | .033 | .114 | .360 |
| 6 | 2032-11-09 | 2.050 | .170 | 1.000 | 2.600 | .360 | 6.180 | 2.163 | 2.250 | 1.020 | .747 | .132 | .057 | .558 | .340 |
| 7 | 2033-11-09 | 2.000 | .180 | 1.080 | 3.300 | .380 | 6.940 | 2.360 | 2.300 | 1.080 | 1.200 | .148 | .079 | .974 | .320 |
| 8 | 2034-11-09 | 1.950 | .180 | 1.120 | 3.800 | .400 | 7.450 | 2.533 | 2.350 | 1.140 | 1.427 | .159 | .090 | 1.177 | .310 |
| 9 | 2035-11-09 | 1.900 | .180 | 1.160 | 4.100 | .420 | 7.760 | 2.638 | 2.420 | 1.210 | 1.492 | .170 | .094 | 1.227 | .300 |
| 10 | 2036-11-09 | 1.850 | .180 | 1.200 | 4.250 | .440 | 7.920 | 2.693 | 2.500 | 1.280 | 1.447 | .179 | .093 | 1.175 | .300 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash | PV owner cash | Operating cash | NWC | Fixed assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.658) | .250 | .220 | .032 | .120 | .098 | **(1.682)** | (1.542) | 2.000 | .177 | 2.355 | 4.532 | 3.647 |
| 2 | (1.260) | .240 | .250 | .021 | .150 | .146 | **(1.295)** | (1.089) | 2.000 | .198 | 2.515 | 4.713 | 3.793 |
| 3 | (.821) | .240 | .300 | .027 | .150 | .191 | **(.867)** | (.668) | 2.000 | .225 | 2.725 | 4.950 | 3.984 |
| 4 | (.343) | .250 | .350 | .042 | .120 | .211 | **(.395)** | (.279) | 2.000 | .267 | 2.945 | 5.212 | 4.194 |
| 5 | .114 | .270 | .380 | .053 | .080 | .195 | **.067** | .043 | 2.000 | .320 | 3.135 | 5.455 | 4.390 |
| 6 | .558 | .290 | .400 | .051 | .050 | .170 | **.517** | .307 | 2.000 | .371 | 3.295 | 5.666 | 1.602 |
| 7 | .974 | .310 | .420 | .046 | — | .125 | **.943** | .513 | 2.000 | .416 | 3.405 | 5.821 | 1.727 |
| 8 | 1.177 | .330 | .440 | .031 | — | .113 | **1.150** | .574 | 2.000 | .447 | 3.515 | 5.962 | 1.840 |
| 9 | 1.227 | .340 | .450 | .019 | — | .103 | **1.202** | .550 | 2.000 | .466 | 3.625 | 6.091 | 1.943 |
| 10 | 1.175 | .350 | .460 | .010 | — | .096 | **1.152** | .483 | 2.000 | .475 | 3.735 | 6.210 | 2.040 |

### Partition tests

| P | D | M | 2T | AA | AR | 2+ | V | EF | Pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1–3 | 0 | 0 | 0 | 0 | 0 | 0 | 5 | 1 | 0 |
| 4 | 0 | 0 | 0 | 1 | 0 | 0 | 5 | 0 | 0 |
| 5–7 | 0 | 0 | 0 | 1 | 1 | 0–1 | 5 | 0 | 0 |
| 8–10 | 0 | 0 | 0 | 1 | 1 | 1 | 5 | 0 | 1 |

Terminal revenue is $8.158 billion; EBIT margin 18.3%; D&A $0.361 billion; capex $0.724 billion; working-capital investment $0.014 billion; net reinvestment $0.378 billion; terminal owner cash $0.955 billion. Terminal reinvestment is 33.04% and terminal return on new capital is 9.08%.

| Valuation bridge | Amount |
|---|---:|
| PV P1–P10 owner cash | (1.108) |
| PV terminal value | 6.587 |
| Excess assets | 5.976 |
| Equity value | **11.455** |
| Per share | **$25.88** |
| Per share, net borrowing zero | **$21.40** |

## O4 — Seasonal self-funding

No qualifying therapy emerges. COVID, influenza, RSV, combinations and government preparedness support five vaccine franchises. Owner cash turns positive in P5 and remains positive; the complete O4 test passes at P8. P10 zero-borrowing owner-cash margin is 9.2%.

### Income schedule

| P | End | COVID | RSV | Flu | Other | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 2.350 | .100 | .250 | .300 | 3.000 | 1.260 | 2.300 | .850 | (1.410) | .055 | .015 | (1.480) | .420 |
| 2 | 2028-11-09 | 2.300 | .130 | .550 | .320 | 3.300 | 1.320 | 2.050 | .780 | (.850) | .050 | .017 | (.917) | .400 |
| 3 | 2029-11-09 | 2.250 | .150 | .800 | .350 | 3.550 | 1.385 | 1.850 | .720 | (.405) | .052 | .018 | (.474) | .370 |
| 4 | 2030-11-09 | 2.200 | .170 | 1.000 | .380 | 3.750 | 1.425 | 1.650 | .680 | (.005) | .053 | .019 | (.077) | .340 |
| 5 | 2031-11-09 | 2.150 | .180 | 1.200 | .420 | 3.950 | 1.462 | 1.550 | .680 | .259 | .054 | .028 | .177 | .310 |
| 6 | 2032-11-09 | 2.100 | .190 | 1.350 | .460 | 4.100 | 1.476 | 1.550 | .700 | .374 | .055 | .034 | .285 | .290 |
| 7 | 2033-11-09 | 2.050 | .200 | 1.500 | .500 | 4.250 | 1.488 | 1.560 | .730 | .473 | .057 | .039 | .376 | .270 |
| 8 | 2034-11-09 | 2.000 | .210 | 1.650 | .540 | 4.400 | 1.540 | 1.570 | .760 | .530 | .061 | .042 | .428 | .260 |
| 9 | 2035-11-09 | 1.950 | .220 | 1.780 | .580 | 4.530 | 1.586 | 1.580 | .790 | .575 | .065 | .044 | .466 | .250 |
| 10 | 2036-11-09 | 1.900 | .230 | 1.900 | .620 | 4.650 | 1.628 | 1.600 | .820 | .603 | .069 | .046 | .487 | .250 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash | PV owner cash | Operating cash | NWC | Fixed assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.480) | .250 | .200 | (.055) | .050 | (.044) | **(1.469)** | (1.347) | 2.000 | .090 | 2.265 | 4.355 | 3.505 |
| 2 | (.917) | .240 | .200 | .009 | .050 | .015 | **(.921)** | (.774) | 2.000 | .099 | 2.275 | 4.374 | 3.520 |
| 3 | (.474) | .230 | .210 | .008 | .030 | .014 | **(.478)** | (.368) | 2.000 | .107 | 2.285 | 4.392 | 3.534 |
| 4 | (.077) | .220 | .220 | .006 | — | .005 | **(.078)** | (.055) | 2.000 | .113 | 2.285 | 4.398 | 3.539 |
| 5 | .177 | .220 | .230 | .006 | — | .013 | **.173** | .112 | 2.000 | .119 | 2.295 | 4.414 | 3.552 |
| 6 | .285 | .210 | .240 | .005 | — | .028 | **.279** | .165 | 2.000 | .123 | 2.325 | 4.448 | .622 |
| 7 | .376 | .210 | .250 | .005 | — | .036 | **.368** | .200 | 2.000 | .128 | 2.365 | 4.493 | .657 |
| 8 | .428 | .210 | .260 | .005 | — | .044 | **.417** | .208 | 2.000 | .132 | 2.415 | 4.547 | .701 |
| 9 | .466 | .210 | .270 | .004 | — | .051 | **.453** | .207 | 2.000 | .136 | 2.475 | 4.611 | .753 |
| 10 | .487 | .210 | .280 | .004 | — | .059 | **.473** | .198 | 2.000 | .140 | 2.545 | 4.685 | .812 |

### Partition tests

| P | D | M | 2T | AA | AR | 2+ | V | EF | Pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1–4 | 0 | 0 | 0 | 0 | 0 | 0 | 5 | 1 through P3 | 0 |
| 5 | 0 | 0 | 0 | 0 | 0 | 0 | 5 | 0 | 0 |
| 6–7 | 0 | 0 | 0 | 0 | 0 | 1 | 5 | 0 | 0 |
| 8–10 | 0 | 0 | 0 | 0 | 0 | 1 | 5 | 0 | 1 |

Terminal revenue is $4.790 billion; EBIT margin 13.0%; D&A $0.216 billion; capex $0.369 billion; working-capital investment $0.004 billion; net reinvestment $0.157 billion; terminal owner cash $0.400 billion. Terminal reinvestment is 33.04% and terminal return on new capital is 9.08%.

| Valuation bridge | Amount |
|---|---:|
| PV P1–P10 owner cash | (1.452) |
| PV terminal value | 2.761 |
| Excess assets | 5.976 |
| Equity value | **7.285** |
| Per share | **$16.46** |
| Per share, net borrowing zero | **$14.53** |

## O5 — Controlled runoff

No qualifying therapy or self-funding vaccine mechanism emerges. Revenue contracts to $1.800 billion, facilities and working capital are harvested, and the term debt is repaid through the prescribed negative net-borrowing formula. The P10 zero-borrowing owner-cash margin is −1.1%.

### Income schedule

| P | End | COVID | RSV | Flu | Other | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 2.200 | .080 | .150 | .250 | 2.680 | 1.286 | 2.200 | .800 | (1.606) | .055 | .013 | (1.674) | .380 |
| 2 | 2028-11-09 | 2.000 | .070 | .250 | .250 | 2.570 | 1.208 | 1.800 | .680 | (1.118) | .039 | .013 | (1.170) | .340 |
| 3 | 2029-11-09 | 1.800 | .060 | .320 | .240 | 2.420 | 1.113 | 1.450 | .580 | (.723) | .030 | .012 | (.765) | .300 |
| 4 | 2030-11-09 | 1.600 | .050 | .380 | .230 | 2.260 | 1.017 | 1.150 | .500 | (.407) | .021 | .011 | (.440) | .270 |
| 5 | 2031-11-09 | 1.450 | .050 | .420 | .220 | 2.140 | .942 | .950 | .440 | (.192) | .014 | .011 | (.216) | .240 |
| 6 | 2032-11-09 | 1.300 | .040 | .450 | .210 | 2.000 | .860 | .820 | .420 | (.100) | .007 | .010 | (.117) | .220 |
| 7 | 2033-11-09 | 1.200 | .040 | .450 | .200 | 1.890 | .794 | .740 | .400 | (.044) | .001 | .009 | (.054) | .200 |
| 8 | 2034-11-09 | 1.160 | .040 | .460 | .200 | 1.860 | .781 | .700 | .390 | (.011) | — | .009 | (.021) | .180 |
| 9 | 2035-11-09 | 1.120 | .040 | .470 | .200 | 1.830 | .769 | .680 | .380 | .001 | — | .009 | (.008) | .170 |
| 10 | 2036-11-09 | 1.080 | .040 | .480 | .200 | 1.800 | .756 | .660 | .380 | .004 | — | .009 | (.005) | .160 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | ΔWC | Net borrowing | Owner cash | PV owner cash | Operating cash | NWC | Fixed assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.674) | .240 | .120 | (.091) | (.170) | **(1.633)** | (1.497) | 2.000 | .054 | 2.145 | 4.199 | 3.379 |
| 2 | (1.170) | .230 | .110 | (.002) | (.098) | **(1.146)** | (.963) | 2.000 | .051 | 2.025 | 4.076 | 3.281 |
| 3 | (.765) | .210 | .100 | (.003) | (.091) | **(.743)** | (.572) | 2.000 | .048 | 1.915 | 3.963 | 3.190 |
| 4 | (.440) | .190 | .090 | (.003) | (.083) | **(.420)** | (.296) | 2.000 | .045 | 1.815 | 3.860 | 3.107 |
| 5 | (.216) | .170 | .080 | (.002) | (.074) | **(.198)** | (.128) | 2.000 | .043 | 1.725 | 3.768 | 3.032 |
| 6 | (.117) | .160 | .080 | (.003) | (.067) | **(.101)** | (.060) | 2.000 | .040 | 1.645 | 3.685 | .008 |
| 7 | (.054) | .150 | .080 | (.002) | (.008) | **.011** | .006 | 2.000 | .038 | 1.575 | 3.613 | — |
| 8 | (.021) | .140 | .080 | (.001) | — | **.040** | .020 | 2.000 | .037 | 1.515 | 3.552 | — |
| 9 | (.008) | .130 | .080 | (.001) | — | **.043** | .020 | 2.000 | .037 | 1.465 | 3.502 | — |
| 10 | (.005) | .120 | .080 | (.001) | — | **.035** | .015 | 2.000 | .036 | 1.425 | 3.461 | — |

### Partition tests

O5 produces two positive owner-cash periods by P8 but remains dependent on asset harvesting and outside financing, so it does not satisfy O4’s no-financing-dependence condition.

| P | D | M | 2T | AA | AR | 2+ | V | EF | Pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1–7 | 0 | 0 | 0 | 0 | 0 | 0 through P7 | 5 | 1 | 0 |
| 8–10 | 0 | 0 | 0 | 0 | 0 | 1 | 5 | 1 | 1 |

Terminal revenue is $1.764 billion and EBIT margin 0.2%. With terminal decline of 2%, D&A and capex are each approximately $0.118 billion, working capital releases $0.001 billion and net disinvestment is $0.001 billion. Terminal owner cash is $0.003 billion. The −22.03% reinvestment rate combined with −2% growth implies a 9.08% return on the capital released.

| Valuation bridge | Amount |
|---|---:|
| PV P1–P10 owner cash | (3.457) |
| PV terminal value | .012 |
| Excess assets | 5.976 |
| Equity value | **2.532** |
| Per share | **$5.72** |
| Per share, net borrowing zero | **$5.91** |

## O6 — Financial distress

Vaccine revenue contracts while R&D and the fixed manufacturing base remain too large. Financial distress occurs at P4, before the November 2030 term-loan maturity. P5–P10 operations and common receipts are zero.

### Pre-event schedule

| P | End | Revenue | COGS | R&D | SG&A | EBIT | Interest | Tax | Net income | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash | PV owner cash | Invested capital | Debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 2.650 | 1.325 | 2.400 | .900 | (1.975) | .055 | .013 | (2.043) | .250 | .150 | (.039) | .100 | (.031) | **(2.035)** | (1.866) | 4.371 | 3.518 |
| 2 | 2028-11-09 | 2.300 | 1.150 | 2.200 | .850 | (1.900) | .052 | .012 | (1.963) | .230 | .120 | (.014) | .050 | (.060) | **(1.949)** | (1.638) | 4.297 | 3.458 |
| 3 | 2029-11-09 | 1.900 | .988 | 1.900 | .750 | (1.738) | .046 | .010 | (1.794) | .200 | .100 | (.016) | — | (.093) | **(1.771)** | (1.365) | 4.181 | 3.365 |
| 4 | 2030-11-09 | 1.500 | .825 | 1.600 | .650 | (1.575) | .038 | .008 | (1.620) | .180 | .080 | (.016) | — | (.093) | **(1.597)** | (1.128) | 4.065 | 3.271 |
| 5–10 | 2031–2036 | — | — | — | — | — | — | — | — | — | — | — | — | — | **—** | — | — | — |

### Partition tests and recovery

| P | Distress | Assignment pass |
|---:|---:|---:|
| 1–3 | 0 | 0 |
| 4–10 | 1 | 1 |

Common recovery is **zero**, a judgment supported by the mechanism: the path consumes substantially all excess assets before a creditor-controlled restructuring, while secured and senior claims remain. The model does not assign the pre-event operating assets to common after the distress event.

| Valuation bridge | Amount |
|---|---:|
| PV pre-event owner cash | (5.996) |
| Common recovery | — |
| Excess assets | 5.976 |
| Unfloored equity | **(0.020)** |
| Floored equity | **—** |
| Per share | **$0.00** |
| Per share, net borrowing zero | **$0.40** |

# Assumption register and justifications

| ID | Assumption | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| A1 | Segment revenue | Annual schedules above; J/D | COVID remains the dominant product; 9M 2026 COVID sales were $1.680bn of $1.719bn product sales. mFLUSIVA was newly approved and INT had positive Phase 3 results. [Q3 10-Q, revenue and business update](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | No product-level price, dose, minimum-volume or margin guidance beyond 2026 |
| A2 | INT presentation | Moderna-recognized collaboration economics; O1/O2 | Merck and Moderna share development costs and profits 50/50. [2025 10-K, Note 5 and oncology section](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) | Final commercial accounting presentation, price, reimbursement and per-patient cost are unknown |
| A3 | INT timing | Melanoma launch P1; second tumor P5 only in O1; J | Companies were preparing regulatory filings and targeting possible 2027 approval following the 1,137-patient positive Phase 3 trial. [Merck/Moderna INTerpath-001 results](https://www.merck.com/news/merck-and-moderna-will-present-results-from-landmark-phase-3-interpath-001-trial-for-intismeran-autogene-plus-keytruda-pembrolizumab-at-esmo-2026-presidential-symposium/) | Regulatory timing and cross-tumor replication remain unresolved |
| A4 | Cost of sales | 35% mature ratio in O1/O2/O4; 34% O3; 42% O5; J | Q3 2026 cost of sales was 24% of relevant sales, but included seasonal mix and did not establish a durable unit-cost moat. Historical write-downs and unused capacity argue for higher normalized ratios. [Q3 10-Q, MD&A and inventory note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Product mix, royalties, utilization and INT accounting |
| A5 | R&D and SG&A | Outcome schedules; J | Management targets $4.2–$4.6bn 2027 GAAP operating expenses and $3.5–$3.9bn cash costs, while reallocating toward oncology and rare disease. [2025 Analyst Day](https://www.sec.gov/Archives/edgar/data/1682852/000162828025053318/exhibit9912025analystday.htm) | Management target is not a commitment; oncology breadth requires continuing investment |
| A6 | D&A and capex | Outcome schedules; D/J | Historical 2021–25 D&A was $232m, $348m, $621m, $189m and $215m; capex was $284m, $400m, $707m, $1.051bn and $192m. Q3 2026 annualized D&A/capex were $272m/$188m. [2022, 2023 and 2025 Forms 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q2 and Q3 2026 10-Q cash-flow statements](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Facility closures, asset sales and commercial manufacturing needs |
| A7 | Working capital | NWC/revenue 5% O1/O2, 6% O3, 3% O4, 2% O5, 4% O6; J | Opening operating NWC is approximately $145m, derived from receivables, inventory, prepayments, payables, accruals and deferred revenue. September receivables were unusually seasonal. [Q3 10-Q, balance sheet and Notes 7–9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Shipment timing and government prepayments create substantial quarterly volatility |
| A8 | SBC | Explicit schedules; included in expense and never added back | 2025 SBC was $483m; TTM SBC was approximately $464m; $722m remained unrecognized over 2.6 years at September 30. [Q3 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Future grant levels and forfeitures |
| A9 | Tax | Opening federal NOL $4.1bn; 21% federal rate; 80% NOL-use ceiling; 0.5% revenue foreign-tax floor; terminal normalized at 21% | Moderna disclosed $4.1bn federal NOL carryforwards at year-end 2025 and maintained a valuation allowance. [2025 10-K, income-tax note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). Post-2017 NOL deductions are generally limited to 80% of taxable income. [IRS Form 1120 instructions, NOL deduction](https://www.irs.gov/instructions/i1120) | Jurisdictional allocation and Section 382 limitations are unavailable; the 0.5% foreign floor is a judgment |
| A10 | Invested capital and `L` | Opening IC $4.410bn; `L=80.4762%`; all outcomes until O6 distress | `IC = $13.468bn assets − $5.976bn excess assets − $3.082bn non-debt liabilities`. Debt carrying amount is $3.549bn. [Q3 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Book invested capital is depressed by accumulated losses; the resulting mechanical borrowing share is high |
| A11 | Debt rate and maturity | 9.23% on opening term/new debt; zero coupon on convert; convert becomes equity in P6 | Term loan: $591m carrying amount, SOFR + 5.5%, 9.23%, due November 24, 2030. Convert: $2.958bn carrying amount, zero coupon, due March 1, 2032, initially about 14m shares. [Q3 10-Q, Notes 10–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Refinancing spread could be higher; conversion price and settlement method may change |
| A12 | Net borrowing | `L × (capex − D&A + ΔWC + other reinvestment)` every period and terminal | Required policy formula; no filing evidence supports a different lender-provided share for a solvent outcome | The $0.9bn delayed-draw capacity is smaller than the modeled long-run debt path in O1–O3; additional market access is therefore assumed and remains a risk |
| A13 | Shares | 442.621m constant | 404.621m latest outstanding plus about 24m incremental awards and 14m initial conversion shares; research-stage derivation from Q3 filing | Award exercise prices, forfeitures and capped-call effect |
| A14 | Excess assets | $5.976bn added once; investment income removed | $7.976bn cash/investments less $2.0bn minimum operating balance. [Q3 10-Q, liquidity table](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | The $2bn minimum and valuation-date stub are judgments |
| A15 | Terminal growth | 3% O1–O4; −2% O5 | CBO projects 1.8% real growth and 2.0% inflation late in its 2026–36 baseline; 3% is below projected nominal GDP growth. [CBO, 2026–2036 economic projections](https://www.cbo.gov/publication/61914) | Health spending and product-specific growth can differ materially from GDP |
| A16 | Terminal return | RONIC equals `r = 9.08%` | Research found no structural moat operating beyond P10; historical incremental returns since 2023 were negative | Issued US patents may survive beyond P10, but commercial benefit and enforceability are not established strongly enough to assume excess terminal returns |

P10 revenue growth has faded to within about two percentage points of terminal growth: 3.7% O1, 1.4% O2, 2.1% O3, 2.6% O4 and −1.6% O5. The pre-fade sensitivity holds each outcome’s P6 COGS, R&D, SG&A, D&A, capex, other-reinvestment and SBC ratios through P10 while preserving the segment-revenue paths.

The terminal 9.08% return on new capital is not justified by a structural moat; it is deliberately capped at the equity hurdle. Research identified only time-boxed patents, regulatory standing, government-contract infrastructure and the outcome-dependent Merck collaboration. No excess terminal return survives their erosion or expiry.

Sources were retrieved November 9, 2026 through 16:18 CST. Forecasts and terminal assumptions are judgments; filed balances and terms are sourced facts; arithmetic combinations and DCF values are derived amounts.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — Initial DCF for broad oncology | O1 | 30% → 30% | Not modeled → **$66.95** |
| M2 — Initial DCF for melanoma franchise | O2 | 36% → 36% | Not modeled → **$23.71** |
| M3 — Initial DCF for alternative therapy | O3 | 6% → 6% | Not modeled → **$25.88** |
| M4 — Initial DCF for seasonal self-funding | O4 | 13% → 13% | Not modeled → **$16.46** |
| M5 — Initial DCF for controlled runoff | O5 | 12% → 12% | Not modeled → **$5.72** |
| M6 — Initial recovery valuation for financial distress | O6 | 3% → 3% | Not modeled → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad oncology | 30% | **$66.95** |
| O2 | Melanoma franchise | 36% | **$23.71** |
| O3 | Alternative therapy | 6% | **$25.88** |
| O4 | Seasonal self-funding | 13% | **$16.46** |
| O5 | Controlled runoff | 12% | **$5.72** |
| O6 | Financial distress | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$33.00** |