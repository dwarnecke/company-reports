# RKLB model — 29 October 2026

The complete model and reproducible calculations are saved in [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/model.md) and [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/model_calc.ps1).

Security: Rocket Lab Corporation common stock, $0.0001 par value, traded as RKLB on the Nasdaq Global Select Market.

All dollar figures are $ millions except per-share values. `S` denotes a sourced fact, `D` a derived amount, and `J` a disclosed judgment. Sources were retrieved 2026-10-29 18:33:59 CDT.

## Findings

The probability-weighted scenario value is **$4.439441 per RKLB share**. This is a scenario value, not a statistical expectation:

`0.34431120 × $6.7313 + 0.24932880 × $3.6770 + 0.23086000 × $0 + 0.09166500 × $8.9609 + 0.05383500 × $7.1254 + 0.03000000 × $0`.

The individual representative-path values are:

- C1 Full-stack network: **$6.7313**
- C2 Network-led prime: **$3.6770**
- C3 Acquisition strain: **$0**, after flooring an unfloored **-$1.2329**
- C4 Independent medium-lift: **$8.9609**
- C5 Electron-space core: **$7.1254**
- C6 Capital impairment: **$0**, after flooring an unfloored **-$3.5698**

C4 exceeds C1 mainly because Rocket retains the modeled excess cash and avoids acquired debt when Iridium does not close, not because C4 has superior operating scale.

A material policy contradiction remains: the S-4 estimates 41.259372 million Rocket Lab shares issued to Iridium holders, but the model instruction requires the research diluted count of 691.756197 million to remain fixed. I obeyed the fixed-share rule. Close-path per-share values are consequently higher than they would be on the estimated post-closing share count. Outcomes and probabilities remain unchanged.

No research moat was structural beyond P10. Every going-concern path therefore uses terminal growth `g=3.00%`, reinvestment rate `g/r=32.67973856%`, and incremental return on new capital of **9.18%**, equal to `r`. No terminal excess return is assumed.

## Primary sources

1. [Rocket Lab, Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000062/rklb-20260630.htm), cover, condensed statements, cash-flow statement, Notes 3, 6, 7, 8 and 13, and MD&A (`S`).
2. [Rocket Lab, “Second Quarter 2026 Financial Results”](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-announces-second-quarter-2026-financial-results-posts), lines 31–57 and 91–237: Q3 guidance and Q2 run-rate anchors (`S`).
3. [Rocket Lab, 2025 Form 10-K](https://investors.rocketlabcorp.com/static-files/57a8d0da-27ff-499c-8d85-18907743b7a8), pp.44–53 and F-5–F-42: 2023–25 statements, launch economics, capex, D&A, working capital, SBC and NOLs (`S`).
4. [Rocket Lab, 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000095017023006499/rklb-20221231.htm), F-6–F-42: 2021–22 history (`S`).
5. [Rocket Lab, 14 October 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000067/rklb-20261014.htm), Item 8.01, lines 71–76: first Neutron launch shifted into 2027 (`S`).
6. [Iridium, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm), statements and MD&A, particularly lines 188–215, 847–880 and 940–1182: revenue, debt, subscribers, merger status and competitive erosion (`S`).
7. [Rocket Lab, 13 August 2026 Form S-4](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001452/g085840_s4.htm), pp.46–50: merger terms, cash and stock consideration, preliminary purchase allocation and transaction costs (`S`).
8. [Rocket Lab, “First Quarter 2026 Financial Results”](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-announces-first-quarter-2026-financial-results), lines 36–60: five dedicated Neutron launches and 31 Electron/HASTE awards (`S`).
9. [Rocket Lab, 15 September 2026 financing announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-fully-funds-iridium-acquisition-including-completion): $1.944 billion gross ATM proceeds and retained Iridium term debt (`S`).

## Historical calibration

| Period | Gross margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | -3.0416% | 41.2922% | 17.4350% | 11.8932% | 52.3113% |
| 2022 | 9.0002% | 20.1009% | 14.1932% | 22.6004% | 26.3744% |
| 2023 | 21.0183% | 22.3666% | 12.1607% | 2.9817% | 21.8572% |
| 2024 | 26.6266% | 15.3808% | 7.7152% | -10.4971% | 13.0248% |
| 2025 | 34.4269% | 25.9696% | 7.3006% | 9.7669% | 11.8144% |
| TTM 30 June 2026 | 37.2641% | 19.3290% | 8.1133% | 17.5045% | 10.6103% |

The TTM owner-cash check is:

`-$165.459 NI + $62.403 D&A - $148.678 capex - $134.635 WC = -$386.369`

That is **-50.2335% of $769.146 revenue**. SBC is already expensed in NI and is not added back.

## Common assumptions

| Assumption | Value |
|---|---|
| Valuation date | 2026-10-29 |
| Period ends | 2027-10-28 through 2036-10-28 |
| Discount rate | `r=9.18%` |
| Terminal growth | `g=3.00%` |
| Shares | 691.756197m, constant |
| Standalone excess assets | $3,811.590 |
| Close-path residual excess | $601.388 |
| Standalone debt | $1.716 |
| Close-path debt | $2,159.458 |
| Close-path interest | $47 P1; $140 annually thereafter |
| Operating cash | $400 standalone; $600 combined |
| Net borrowing | Zero; existing debt sustainably refinanced except C6 |
| Other reinvestment | Zero; constellation and launch-site investment is in capex |

Standalone excess assets equal `$2,387.590 June unrestricted cash + $1,944 ATM proceeds - $120 post-June spending - $400 minimum operating cash`. Close-path excess equals `$2,387.590 + $1,944 - $120 + $97.853 target cash - $2,860.819 cash consideration - $229.236 transaction costs - $18 issuance costs - $600 operating cash`.

The $120 million post-June spend and minimum cash balances are judgments. Each $100 million error changes per-share value by approximately $0.1446.

Electron/HASTE starts at 24 missions and $10 million blended revenue per mission in P1, compared with disclosed averages of approximately $8.5 million in 2025 and $9.2 million in H1 2026. Neutron’s opening $55 million revenue per mission is a judgment because signed launch counts are disclosed but contract-level prices are not.

Cash tax rates range from zero to 21%, reflecting the $840.916 million federal NOL reported at 2025 year-end, the 80% annual limitation and possible Section 382 restrictions. SBC fades from 6.5–7.5% of revenue toward 2.5%; it remains an expense and is never added back.

## Period 1

P1 begins 29 October 2026 and ends 28 October 2027. It includes the remainder of Q4 2026, Q1–Q3 2027 and 28 days of Q4 2027. The central close judgment is 1 July 2027, giving close paths approximately four consolidated months of Iridium.

| Component | Standalone Rocket | Close-path Rocket | Close-path Iridium |
|---|---:|---:|---:|
| 29 Oct–31 Dec 2026 | 180 | 180 | 0 |
| Q1 2027 | 270 | 270 | 0 |
| Q2 2027 | 280 | 280 | 0 |
| Q3 2027 | 300 | 300 | 245 |
| 1–28 Oct 2027 | 120 | 120 | 80 |
| **P1 total** | **1,150** | **1,150** | **325** |

Common anchors are Q3 revenue guidance of $250–265 million, or $1,030 million at its annualized midpoint; Q3 GAAP gross-margin guidance of 29–31%; Q2 annualized revenue of $936.264 million; Q2 gross margin of 36.1325%; capex of $104.188 million; D&A of $83.772 million; and tax provision of $21.308 million.

| Outcome | Revenue | Gross margin | Capex | D&A | Cash tax |
|---|---:|---:|---:|---:|---:|
| C1 | 1,475 | 38% | 250.750 | 147.500 | 7.100 |
| C2 | 1,475 | 38% | 236.000 | 147.500 | 7.100 |
| C3 | 1,475 | 37% | 280.250 | 147.500 | 2.675 |
| C4 | 1,150 | 37% | 207.000 | 92.000 | 0 |
| C5 | 1,150 | 37% | 161.000 | 92.000 | 0 |
| C6 | 1,475 | 35% | 280.250 | 147.500 | 0 |

Standalone P1 revenue is 11.65% above the annualized guidance midpoint and 22.83% above the Q2 run rate. This reflects the $1.416 billion June backlog, approximately 45% then expected inside twelve months, and more than $1 billion of subsequent awards. Close-path revenue is 43.20% above the annualized midpoint and 57.54% above the Q2 run rate because it includes four months of Iridium.

Capex exceeds the Q2 run rate by more than 10% in every path because the run rate does not cover the modeled Neutron/LC-3 build and, after closing, network capital needs. Close-path D&A similarly includes acquired satellite and intangible assets. The $120 million post-June spending estimate is deducted from excess assets and is not repeated in P1 owner cash.

## Calculation convention

For each going concern:

`EBIT = EBITDA - D&A`

`pretax income = EBIT - interest`

`NI common = pretax income - cash tax`

`owner cash = NI common + D&A - capex - WC investment`

`equity = PV(owner cash P1–P10) + PV(TV) + excess assets - debt`

`TV10 = owner cash11 / (r-g)`

Negative owner cash is funded by owners at the hurdle rate without extra borrowing or share issuance. Negative common-equity values are reported unfloored and then floored at zero.

## C1 — Full-stack network

Iridium closes without a P4 strain trigger. Neutron reaches successful orbit and at least five trailing revenue missions by P5. Space Systems scales on government programs, while Network grows from subscribers, Aireon and integrated launch/spacecraft supply.

### Drivers

| Driver | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Small-launch missions | 24 | 26 | 28 | 30 | 32 | 34 | 35 | 35 | 35 | 35 |
| Small-launch revenue | 240 | 275 | 310 | 345 | 380 | 410 | 435 | 455 | 470 | 480 |
| Neutron missions | 0 | 1 | 2 | 3 | 5 | 7 | 9 | 10 | 11 | 12 |
| Neutron revenue | 0 | 55 | 112 | 174 | 300 | 427 | 558 | 640 | 715 | 790 |
| Space Systems | 910 | 1,100 | 1,320 | 1,540 | 1,770 | 1,980 | 2,170 | 2,340 | 2,470 | 2,580 |
| Network | 325 | 1,010 | 1,070 | 1,140 | 1,210 | 1,280 | 1,350 | 1,415 | 1,475 | 1,530 |
| **Revenue** | **1,475** | **2,440** | **2,812** | **3,199** | **3,660** | **4,097** | **4,513** | **4,850** | **5,130** | **5,380** |

### Financial schedule

| P | GM | EBITDA | D&A | EBIT | Interest | Tax | NI common | SBC | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38.0% | 265.500 | 147.500 | 118.000 | 47 | 7.100 | 63.900 | 95.875 | 250.750 | 35.293 | -74.643 |
| 2 | 44.0% | 658.800 | 292.800 | 366.000 | 140 | 22.600 | 203.400 | 134.200 | 317.200 | 77.200 | 101.800 |
| 3 | 45.0% | 815.480 | 323.380 | 492.100 | 140 | 42.252 | 309.848 | 140.600 | 365.560 | 26.040 | 241.628 |
| 4 | 46.0% | 991.690 | 351.890 | 639.800 | 140 | 74.970 | 424.830 | 143.955 | 399.875 | 27.090 | 349.755 |
| 5 | 47.0% | 1,171.200 | 384.300 | 786.900 | 140 | 109.973 | 536.927 | 146.400 | 439.200 | 27.660 | 454.367 |
| 6 | 47.0% | 1,331.525 | 409.700 | 921.825 | 140 | 148.547 | 633.278 | 143.395 | 471.155 | 26.220 | 545.603 |
| 7 | 47.0% | 1,466.725 | 428.735 | 1,037.990 | 140 | 188.578 | 709.412 | 135.390 | 496.430 | 20.800 | 620.917 |
| 8 | 46.5% | 1,552.000 | 436.500 | 1,115.500 | 140 | 204.855 | 770.645 | 135.800 | 509.250 | 16.850 | 681.045 |
| 9 | 46.0% | 1,615.950 | 436.050 | 1,179.900 | 140 | 218.379 | 821.521 | 133.380 | 513.000 | 14.000 | 730.571 |
| 10 | 45.5% | 1,694.700 | 430.400 | 1,264.300 | 140 | 236.103 | 888.197 | 134.500 | 744.304 | 12.500 | 561.793 |

### Operating balance sheet

| Item | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| NWC | 128.561 | 205.761 | 231.801 | 258.891 | 286.551 | 312.771 | 333.571 | 350.421 | 364.421 | 376.921 |
| Depreciable assets | 7,073.967 | 7,098.367 | 7,140.547 | 7,188.532 | 7,243.432 | 7,304.887 | 7,372.582 | 7,445.332 | 7,522.282 | 7,836.186 |
| Goodwill/other | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 | 2,500.856 |
| Invested capital | 9,703.384 | 9,804.984 | 9,873.204 | 9,948.279 | 10,030.839 | 10,118.514 | 10,207.009 | 10,296.609 | 10,387.559 | 10,713.963 |
| Cumulative owner cash | -74.643 | 27.157 | 268.785 | 618.540 | 1,072.907 | 1,618.511 | 2,239.428 | 2,920.473 | 3,651.044 | 4,212.836 |

Operating cash remains $600 and debt $2,159.458 throughout.

### Partition tests

Capital event and strain remain zero. Close is observed at P2. Orbit is successful; trailing revenue missions are `0,1,2,3,5,7,9,10,11,12`; stand-down months remain zero. The dependable test and C1 outcome pass at P5.

P11 revenue is $5,541.400, EBIT $1,302.229, NOPAT $1,028.761, D&A $443.312, WC investment $8.070, net reinvestment $336.196, capex $771.438 and owner cash $581.965. Both cash-flow and balance-sheet incremental RONIC equal 9.18%.

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 2,301.755 |
| PV of terminal value | 3,912.705 |
| Excess assets | 601.388 |
| Debt | (2,159.458) |
| **Common equity** | **4,656.391** |
| **Per share** | **$6.7313** |

Rate sensitivity is $8.6856 at 8.18%, $6.7313 at 9.18% and $5.3228 at 10.18%. Holding P7 ratios instead of fading gives $8.9481.

## C2 — Network-led prime

Iridium closes without a strain event, but Neutron fails the three-revenue-mission P5 test. Rocket remains a spacecraft/network prime with Electron/HASTE and sporadic Neutron service.

### Drivers

| Driver | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Small-launch revenue | 240 | 275 | 310 | 340 | 365 | 390 | 410 | 425 | 440 | 450 |
| Neutron revenue | 0 | 55 | 56 | 58 | 60 | 61 | 62 | 64 | 65 | 66 |
| Space Systems | 910 | 1,080 | 1,270 | 1,440 | 1,600 | 1,740 | 1,870 | 1,980 | 2,070 | 2,140 |
| Network | 325 | 1,010 | 1,060 | 1,110 | 1,160 | 1,210 | 1,260 | 1,305 | 1,350 | 1,390 |
| **Revenue** | **1,475** | **2,420** | **2,696** | **2,948** | **3,185** | **3,401** | **3,602** | **3,774** | **3,925** | **4,046** |

### Financial schedule

| P | GM | EBITDA | D&A | EBIT | Interest | Tax | NI common | SBC | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38.0% | 265.500 | 147.500 | 118.000 | 47 | 7.100 | 63.900 | 95.875 | 236.000 | 35.293 | -59.893 |
| 2 | 44.0% | 653.400 | 290.400 | 363.000 | 140 | 22.300 | 200.700 | 133.100 | 302.500 | 66.150 | 122.450 |
| 3 | 45.0% | 768.360 | 310.040 | 458.320 | 140 | 38.198 | 280.122 | 134.800 | 323.520 | 16.560 | 250.082 |
| 4 | 45.5% | 869.660 | 324.280 | 545.380 | 140 | 60.807 | 344.573 | 132.660 | 339.020 | 15.120 | 314.713 |
| 5 | 46.0% | 955.500 | 334.425 | 621.075 | 140 | 81.783 | 399.292 | 127.400 | 350.350 | 11.850 | 371.517 |
| 6 | 46.0% | 1,037.305 | 340.100 | 697.205 | 140 | 105.869 | 451.336 | 119.035 | 357.105 | 10.800 | 423.531 |
| 7 | 45.5% | 1,080.600 | 342.190 | 738.410 | 140 | 125.666 | 472.744 | 108.060 | 360.200 | 10.050 | 444.684 |
| 8 | 45.0% | 1,113.330 | 339.660 | 773.670 | 140 | 133.071 | 500.599 | 105.672 | 358.530 | 6.880 | 474.849 |
| 9 | 44.5% | 1,138.250 | 333.625 | 804.625 | 140 | 139.571 | 525.054 | 102.050 | 353.250 | 6.040 | 499.389 |
| 10 | 44.0% | 1,153.110 | 323.680 | 829.430 | 140 | 144.780 | 544.650 | 101.150 | 532.974 | 4.840 | 330.516 |

### Operating balance sheet

| Item | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| NWC | 128.561 | 194.711 | 211.271 | 226.391 | 238.241 | 249.041 | 259.091 | 265.971 | 272.011 | 276.851 |
| Depreciable assets | 7,059.217 | 7,071.317 | 7,084.797 | 7,099.537 | 7,115.462 | 7,132.467 | 7,150.477 | 7,169.347 | 7,188.972 | 7,398.266 |
| Invested capital | 9,688.634 | 9,766.884 | 9,796.924 | 9,826.784 | 9,854.559 | 9,882.364 | 9,910.424 | 9,936.174 | 9,961.839 | 10,175.973 |
| Cumulative owner cash | -59.893 | 62.557 | 312.639 | 627.352 | 998.869 | 1,422.400 | 1,867.084 | 2,341.933 | 2,841.322 | 3,171.838 |

Goodwill remains $2,500.856, operating cash $600 and debt $2,159.458.

### Partition tests

Capital event and strain remain zero; close is observed at P2. Orbit occurs, but trailing revenue missions remain one in P2–P10. The P5 dependable test fails and assigns C2.

P11 revenue is $4,167.380, EBIT $854.313, NOPAT $674.907, D&A $333.390, WC investment $4.855, net reinvestment $220.558, capex $549.093 and owner cash $343.749.

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 1,790.555 |
| PV of terminal value | 2,311.120 |
| Excess assets | 601.388 |
| Debt | (2,159.458) |
| **Common equity** | **2,543.605** |
| **Per share** | **$3.6770** |

Rate sensitivity is $4.8613 at 8.18%, $3.6770 at 9.18% and $2.8170 at 10.18%. Holding P7 ratios gives $5.6359.

## C3 — Acquisition strain

The transaction closes, but current EMSS economics are lost or not renewed by P4 while P3 and P4 owner cash are negative. Network revenue stalls and the combined company fails to earn enough for common equity after retained debt. There is no default or creditor transfer, distinguishing C3 from C6.

### Drivers

| Driver | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Small-launch revenue | 240 | 265 | 285 | 300 | 320 | 340 | 360 | 380 | 400 | 420 |
| Neutron revenue | 0 | 0 | 0 | 55 | 56 | 58 | 60 | 61 | 62 | 64 |
| Space Systems | 910 | 1,050 | 1,160 | 1,220 | 1,280 | 1,350 | 1,430 | 1,515 | 1,600 | 1,675 |
| Network | 325 | 1,000 | 1,050 | 1,025 | 1,014 | 1,012 | 1,020 | 1,030 | 1,043 | 1,065 |
| **Revenue** | **1,475** | **2,315** | **2,495** | **2,600** | **2,670** | **2,760** | **2,870** | **2,986** | **3,105** | **3,224** |

### Financial schedule

| P | GM | EBITDA | D&A | EBIT | Interest | Tax | NI common | SBC | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37.0% | 221.250 | 147.500 | 73.750 | 47 | 2.675 | 24.075 | 95.875 | 280.250 | 42.351 | -151.026 |
| 2 | 40.0% | 463.000 | 277.800 | 185.200 | 140 | 4.520 | 40.680 | 127.325 | 416.700 | 67.200 | -165.420 |
| 3 | 39.0% | 449.100 | 286.925 | 162.175 | 140 | 2.661 | 19.514 | 124.750 | 424.150 | 14.400 | -132.111 |
| 4 | 38.0% | 416.000 | 286.000 | 130.000 | 140 | 0 | -10.000 | 117.000 | 416.000 | 8.400 | -148.400 |
| 5 | 39.0% | 480.600 | 280.350 | 200.250 | 140 | 10.243 | 50.008 | 106.800 | 373.800 | 4.900 | -48.343 |
| 6 | 40.0% | 552.000 | 276.000 | 276.000 | 140 | 25.840 | 110.160 | 96.600 | 331.200 | 5.400 | 49.560 |
| 7 | 40.5% | 602.700 | 272.650 | 330.050 | 140 | 39.911 | 150.140 | 86.100 | 315.700 | 5.500 | 101.590 |
| 8 | 41.0% | 656.920 | 268.740 | 388.180 | 140 | 52.118 | 196.062 | 83.608 | 298.600 | 5.800 | 160.402 |
| 9 | 41.0% | 683.100 | 263.925 | 419.175 | 140 | 58.627 | 220.548 | 80.730 | 294.975 | 5.950 | 183.548 |
| 10 | 40.5% | 709.280 | 257.920 | 451.360 | 140 | 65.386 | 245.974 | 80.600 | 368.498 | 5.950 | 129.447 |

### Operating balance sheet

| Item | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| NWC | 135.619 | 202.819 | 217.219 | 225.619 | 230.519 | 235.919 | 241.419 | 247.219 | 253.169 | 259.119 |
| Depreciable assets | 7,103.467 | 7,242.367 | 7,379.592 | 7,509.592 | 7,603.042 | 7,658.242 | 7,701.292 | 7,731.152 | 7,762.202 | 7,872.780 |
| Invested capital | 9,739.942 | 9,946.042 | 10,097.667 | 10,236.067 | 10,334.417 | 10,395.017 | 10,443.567 | 10,479.227 | 10,516.227 | 10,632.755 |
| Cumulative owner cash | -151.026 | -316.446 | -448.557 | -596.957 | -645.300 | -595.740 | -494.150 | -333.748 | -150.200 | -20.753 |

Goodwill remains $2,500.856, operating cash $600 and debt $2,159.458.

### Partition tests

No capital event occurs. Close is observed at P2. Owner cash is negative in P3 and P4, and EMSS retention changes from one to zero at P4; the strain test therefore assigns C3 before the Neutron test.

P11 revenue is $3,320.720, EBIT $464.901, NOPAT $367.272, D&A $265.658, WC investment $4.836, capex $380.845 and owner cash $136.648.

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | -213.520 |
| PV of terminal value | 918.723 |
| Excess assets | 601.388 |
| Debt | (2,159.458) |
| **Unfloored equity/share** | **-$852.867 / -$1.2329** |
| **Floored value/share** | **$0** |

The floor binds at all three tested discount rates and under the pre-fade sensitivity.

## C4 — Independent medium-lift

Iridium does not close by P2. Rocket retains the ATM proceeds, while Neutron becomes dependable by P5. Cumulative owner funding remains negative through P8.

### Drivers

| Driver | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Small-launch revenue | 240 | 275 | 310 | 345 | 380 | 410 | 435 | 455 | 470 | 480 |
| Neutron revenue | 0 | 55 | 112 | 174 | 300 | 427 | 558 | 640 | 715 | 780 |
| Space Systems | 910 | 1,100 | 1,320 | 1,540 | 1,770 | 1,980 | 2,170 | 2,340 | 2,470 | 2,510 |
| **Revenue** | **1,150** | **1,430** | **1,742** | **2,059** | **2,450** | **2,817** | **3,163** | **3,435** | **3,655** | **3,770** |

### Financial schedule

| P | GM | EBITDA | D&A | EBIT | Tax | NI common | SBC | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37.0% | -115.000 | 92.000 | -207.000 | 0 | -207.000 | 86.250 | 207.000 | 38.085 | -360.085 |
| 2 | 39.0% | -71.500 | 114.400 | -185.900 | 0 | -185.900 | 100.100 | 214.500 | 28.000 | -314.000 |
| 3 | 41.0% | 34.840 | 139.360 | -104.520 | 0 | -104.520 | 104.520 | 226.460 | 28.080 | -219.700 |
| 4 | 43.0% | 164.720 | 154.425 | 10.295 | 0.515 | 9.780 | 102.950 | 226.490 | 25.360 | -87.645 |
| 5 | 44.0% | 343.000 | 171.500 | 171.500 | 17.150 | 154.350 | 110.250 | 245.000 | 27.370 | 53.480 |
| 6 | 45.0% | 507.060 | 183.105 | 323.955 | 38.875 | 285.080 | 112.680 | 253.530 | 22.020 | 192.635 |
| 7 | 46.0% | 664.230 | 189.780 | 474.450 | 71.168 | 403.283 | 110.705 | 256.203 | 20.760 | 316.100 |
| 8 | 46.0% | 790.050 | 188.925 | 601.125 | 108.203 | 492.923 | 103.050 | 343.500 | 13.600 | 324.748 |
| 9 | 45.5% | 840.650 | 191.888 | 648.763 | 136.240 | 512.522 | 102.340 | 347.225 | 11.000 | 346.185 |
| 10 | 45.0% | 848.250 | 188.500 | 659.750 | 138.548 | 521.203 | 94.250 | 353.078 | 5.750 | 350.875 |

### Operating balance sheet

| Item | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| NWC | 103.463 | 131.463 | 159.543 | 184.903 | 212.273 | 234.293 | 255.053 | 268.653 | 279.653 | 285.403 |
| Depreciable assets | 829.361 | 929.461 | 1,016.561 | 1,088.626 | 1,162.126 | 1,232.551 | 1,298.974 | 1,453.549 | 1,608.887 | 1,773.464 |
| Invested capital | 1,231.896 | 1,359.996 | 1,475.176 | 1,572.601 | 1,673.471 | 1,765.916 | 1,853.099 | 2,021.274 | 2,187.612 | 2,357.940 |
| Cumulative owner cash | -360.085 | -674.085 | -893.785 | -981.430 | -927.950 | -735.315 | -419.215 | -94.468 | 251.717 | 602.592 |

Goodwill remains $299.072, operating cash $400 and debt $1.716.

### Partition tests

No capital event or transaction close occurs. Orbit succeeds, and trailing revenue missions are `0,1,2,3,5,7,9,10,11,12`. The P5 dependable test passes and assigns C4.

P11 revenue is $3,883.100, EBIT $679.543, NOPAT $536.839, D&A $194.155, WC investment $5.655, capex $363.937 and owner cash $361.401.

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | -40.909 |
| PV of terminal value | 2,429.798 |
| Excess assets | 3,811.590 |
| Debt | (1.716) |
| **Common equity** | **6,198.763** |
| **Per share** | **$8.9609** |

Rate sensitivity is $10.1070 at 8.18%, $8.9609 at 9.18% and $8.1504 at 10.18%. Holding P7 ratios gives $9.4623.

## C5 — Electron-space core

Iridium does not close and Neutron does not become dependable. Management curtails medium-lift capital intensity, while Electron/HASTE and Space Systems remain the operating core.

### Drivers

| Driver | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Small-launch revenue | 240 | 275 | 305 | 330 | 350 | 370 | 390 | 405 | 420 | 430 |
| Neutron revenue | 0 | 0 | 0 | 55 | 56 | 58 | 60 | 61 | 62 | 64 |
| Space Systems | 910 | 1,080 | 1,250 | 1,400 | 1,500 | 1,600 | 1,680 | 1,750 | 1,810 | 1,860 |
| **Revenue** | **1,150** | **1,355** | **1,555** | **1,785** | **1,906** | **2,028** | **2,130** | **2,216** | **2,292** | **2,354** |

### Financial schedule

| P | GM | EBITDA | D&A | EBIT | Tax | NI common | SBC | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 37.0% | -92.000 | 92.000 | -184.000 | 0 | -184.000 | 86.250 | 161.000 | 38.085 | -291.085 |
| 2 | 39.0% | -40.650 | 108.400 | -149.050 | 0 | -149.050 | 94.850 | 149.050 | 18.450 | -208.150 |
| 3 | 40.0% | 46.650 | 116.625 | -69.975 | 0 | -69.975 | 93.300 | 139.950 | 16.000 | -109.300 |
| 4 | 41.0% | 160.650 | 124.950 | 35.700 | 1.785 | 33.915 | 89.250 | 133.875 | 16.100 | 8.890 |
| 5 | 42.0% | 247.780 | 123.890 | 123.890 | 12.389 | 111.501 | 85.770 | 133.420 | 7.260 | 94.711 |
| 6 | 43.0% | 324.480 | 121.680 | 202.800 | 24.336 | 178.464 | 81.120 | 131.820 | 7.320 | 161.004 |
| 7 | 43.0% | 383.400 | 117.150 | 266.250 | 39.938 | 226.313 | 74.550 | 181.050 | 5.100 | 157.313 |
| 8 | 43.0% | 421.040 | 110.800 | 310.240 | 55.843 | 254.397 | 66.480 | 199.440 | 4.300 | 161.457 |
| 9 | 42.5% | 435.480 | 108.870 | 326.610 | 68.588 | 258.022 | 64.176 | 194.820 | 3.800 | 168.272 |
| 10 | 42.0% | 423.720 | 105.930 | 317.790 | 66.736 | 251.054 | 58.850 | 184.874 | 3.100 | 169.010 |

### Operating balance sheet

| Item | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| NWC | 103.463 | 121.913 | 137.913 | 154.013 | 161.273 | 168.593 | 173.693 | 177.993 | 181.793 | 184.893 |
| Depreciable assets | 783.361 | 824.011 | 847.336 | 856.261 | 865.791 | 875.931 | 939.831 | 1,028.471 | 1,114.421 | 1,193.365 |
| Invested capital | 1,185.896 | 1,244.996 | 1,284.321 | 1,309.346 | 1,326.136 | 1,343.596 | 1,412.596 | 1,505.536 | 1,595.286 | 1,677.330 |
| Cumulative owner cash | -291.085 | -499.235 | -608.535 | -599.645 | -504.934 | -343.930 | -186.618 | -25.161 | 143.111 | 312.121 |

Goodwill remains $299.072, operating cash $400 and debt $1.716.

### Partition tests

No capital event or close occurs. Orbit is not achieved until P4, and trailing revenue missions remain one thereafter. The P5 dependable test fails and assigns C5.

P11 revenue is $2,424.620, EBIT $327.324, NOPAT $258.586, D&A $109.108, WC investment $3.531, capex $190.082 and owner cash $174.081.

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | -51.257 |
| PV of terminal value | 1,170.391 |
| Excess assets | 3,811.590 |
| Debt | (1.716) |
| **Common equity** | **4,929.008** |
| **Per share** | **$7.1254** |

Rate sensitivity is $7.6835 at 8.18%, $7.1254 at 9.18% and $6.7293 at 10.18%. Holding P7 ratios gives $7.2078.

## C6 — Capital impairment

The transaction closes, development and integration burn continue, and a default, distressed restructuring or creditor transfer occurs in P4. C6 is valued using pre-event owner funding and common recovery rather than a terminal value.

| P | Small | Neutron | Space | Network | Revenue | EBITDA | D&A | EBIT | Interest | NI common | Capex | WC | Owner cash | Capital event |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 240 | 0 | 910 | 325 | 1,475 | 118.000 | 147.500 | -29.500 | 47 | -76.500 | 280.250 | 42.351 | -251.601 | 0 |
| 2 | 260 | 0 | 1,000 | 990 | 2,250 | 225.000 | 270.000 | -45.000 | 140 | -185.000 | 450.000 | 62.000 | -427.000 | 0 |
| 3 | 270 | 0 | 1,020 | 1,010 | 2,300 | 138.000 | 264.500 | -126.500 | 140 | -266.500 | 414.000 | 4.000 | -420.000 | 0 |
| 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 5–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

The strain condition exists by P3, but the capital-event test takes precedence when triggered in P4. Operations and the pre-event balance sheet transfer to creditors. Common recovery is zero as a judgment because retained secured debt ranks ahead of common and no primary evidence supports a central positive recovery.

| Valuation component | Amount |
|---|---:|
| PV of P1–P3 owner funding | -911.375 |
| Residual excess assets | 601.388 |
| Debt claim | (2,159.458) |
| Common recovery | 0 |
| **Unfloored equity/share** | **-$2,469.445 / -$3.5698** |
| **Floored value/share** | **$0** |

The equity floor binds at `r±100 bp`. There is no terminal or pre-fade sensitivity.

## Partition rule

At each twelve-month period end:

1. A bankruptcy, liquidation, payment default, distressed restructuring, creditor transfer or delisting assigns C6 immediately.
2. At P2, the current Iridium transaction is classified as closed or not closed.
3. In the close branch at P4, C3 is assigned if there is a material Iridium impairment or disposal, distressed refinancing, covenant or equity action used to service debt, or nonpositive owner cash in P3 and P4 combined with two-year service deterioration or lost/currently non-renewed EMSS economics.
4. If the close branch avoids strain, successful orbit, at least three trailing successful revenue missions and no unresolved stand-down longer than twelve months at P5 assign C1; failure assigns C2.
5. In the no-close branch, the same dependable-Neutron test assigns C4 if passed and C5 if failed.
6. Macro, regulatory, cyber, war, customer, supplier and technology shocks affect the applicable branch’s economics. They assign C6 only when they cause a capital event.

C6 cannot overlap another outcome because it is tested first. C3 is tested before Neutron and therefore cannot overlap C1 or C2. C1/C2 and C4/C5 differ on a binary dependable test, while the close/no-close test separates those pairs. Every future is consequently assigned exactly once.

## Principal limitations

The last filed Rocket balance sheet predates the valuation date by four months, making the $120 million post-June spending adjustment a judgment. Final Iridium purchase accounting can materially change D&A and the goodwill/intangible split. Contract options and government termination rights make Space Systems conversion lumpy. Iridium reported subscriber growth, but also Q3 declines in voice/data, broadband and equipment and identified direct-to-device competition. Neutron’s contract-level pricing remains undisclosed.

These uncertainties are reflected in the representative paths and probabilities. No analyst target, consensus estimate, current market quotation or reverse DCF entered the choices.

Outcome table:  ID | Name | Probability | Per-share value
---|---|---:|---:
C1 | Full-stack network | 0.34431120 | $6.7313
C2 | Network-led prime | 0.24932880 | $3.6770
C3 | Acquisition strain | 0.23086000 | $0.0000
C4 | Independent medium-lift | 0.09166500 | $8.9609
C5 | Electron-space core | 0.05383500 | $7.1254
C6 | Capital impairment | 0.03000000 | $0.0000
**Total / scenario value** |  | **1.00000000** | **$4.439441**

Change log: Finding | ID | Probability before → after | Value before → after
---|---|---|---
Initial forward DCFs; outcomes and probabilities retained | C1–C6 | unchanged → unchanged | not modeled → $6.7313 / $3.6770 / $0 / $8.9609 / $7.1254 / $0
Fixed-share rule conflicts with S-4’s estimated 41.259372m deal shares; disclosed but not incorporated | C1/C2/C3/C6 | unchanged → unchanged | unchanged → unchanged