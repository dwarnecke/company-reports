Constants — `r = 9.56% = 5.15%` U.S. 10-year nominal par yield dated November 13, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 4.41%` November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-15`; diluted shares `206.3m`; excess assets at valuation date `$2,570.265m = $2,433.432m` at September 30 plus `$136.833m` estimated subsequent owner cash; `L = $0 debt / $1,148.276m operating invested capital = 0%`; schedules are nominal USD millions except per-share amounts.

# Reddit, Inc. — Model stage

The probability-weighted scenario value is **$112.42 per diluted share**. This is a scenario value, not a market-price comparison or statistical expectation. The four outcome definitions and probabilities remain unchanged.

All primary sources used here were retrieved November 15, 2026, by 02:28 CST. Sourced facts, derived arithmetic and forecast judgments are distinguished below. The calculations were performed with unrounded PowerShell decimal arithmetic; the reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/workings/03-model-dcf.ps1).

## Common inputs and normalization

The newest published observations before the Sunday valuation date were Treasury’s Friday, November 13 yield and Damodaran’s November 1 monthly ERP:

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

No company beta, debt spread, market quote, analyst estimate or outcome-specific rate enters `r`. Discount factors were built by repeated decimal multiplication.

### Opening operating balance sheet

The September 30 balance sheet reported $730.083m of receivables, $93.009m of prepaid and other current assets, $110.246m of payables, $238.598m of accrued/current liabilities and the noncurrent operating balances below. These are filing facts; the combinations are derived. ([Reddit Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), balance sheet pp. 6–7 and Note 6.)

| Opening item | Amount |
|---|---:|
| Accounts receivable + prepaid/current operating assets − payables − accrued liabilities | 474.248 |
| PPE + ROU assets + intangibles + goodwill + other noncurrent assets − lease/other liabilities | 74.028 |
| Minimum operating cash, research-stage judgment | 600.000 |
| Operating invested capital | **1,148.276** |
| Funded debt | **0.000** |
| `L` | **0.0000%** |

Reddit also had a $500m secured revolver through July 1, 2030, with $494.3m available and leverage covenants, but no borrowings. Accordingly, lender-provided debt is 0% of operating invested capital in every outcome. Each period’s net borrowing is therefore zero, and interest on opening debt is zero. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), Note 8, pp. 16–17.)

### Cash between September 30 and November 15

The filing does not disclose October 1–November 15 cash generation or subsequent repurchases. I estimated common operating cash from the Q4 guidance midpoint and added the elapsed half-quarter to excess assets:

| Pre-valuation calculation | Amount |
|---|---:|
| Q4 revenue guidance midpoint | 1,015.000 |
| Q4 adjusted EBITDA guidance midpoint | 495.000 |
| Less SBC and related payroll taxes at Q3’s 15.243% rate | (154.717) |
| Less D&A proxy | (5.075) |
| Operating-income proxy | 335.208 |
| Cash tax at 5% | (16.760) |
| Normalized net income excluding excess-cash interest | 318.447 |
| Plus D&A | 5.075 |
| Less capex | (3.553) |
| Less working-capital investment | (46.303) |
| Estimated full-quarter owner cash | **273.667** |
| 46 of 92 Q4 days elapsed | **136.833** |
| September 30 excess assets | 2,433.432 |
| Valuation-date excess assets | **2,570.265** |

The Q4 revenue and adjusted EBITDA ranges are company estimates; Reddit did not provide a forward GAAP reconciliation. ([Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), p. 11.) The bridge above is therefore a judgment, not a subsequently reported fact. No post-September 30 acquisition, dividend or repurchase amount was identified, so none is deducted. The diluted count is nevertheless held at 206.3m with no buyback accretion.

### Period 1 construction

Period 1 runs from November 16, 2026 through November 15, 2027. Revenue includes half of Q4 2026 at the exact guidance midpoint, Q1–Q3 2027 and half of Q4 2027.

| Component | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| Remaining half of Q4 2026 | 507.500 | 507.500 | 507.500 | 507.500 |
| Q1 2027 | 895.605 | 796.093 | 928.775 | 696.582 |
| Q2 2027 | 1,046.377 | 933.690 | 1,086.622 | 804.905 |
| Q3 2027 | 1,127.646 | 1,002.352 | 1,163.444 | 850.209 |
| First half of Q4 2027 | 619.150 | 558.250 | 649.600 | 466.900 |
| Period 1 revenue | **4,196.277** | **3,797.885** | **4,335.941** | **3,326.096** |

### Required period-1 comparisons

Q3 annualized figures exclude excess-cash income and use GAAP operating results. Q3 revenue was $894.957m, operating income $261.586m, D&A $4.260m, capex $1.229m and tax expense $5.785m. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), statements pp. 5–11 and adjusted-EBITDA reconciliation p. 27.)

| Outcome | Line | Model outcome | Guidance | Latest quarter annualized | Management target or signed contract |
|---|---|---:|---|---|---|
| O1 | Revenue | 4,196.277 | Q4 $1,000–$1,030m; future half $500–$515m | 3,579.828 | $31.9m licensing RPO for remainder 2026 and $30.5m for 2027; not a total-revenue target |
| O1 | Operating margin | 30.00% | Adjusted EBITDA midpoint margin 48.77%; not GAAP-comparable | 29.23%; adjusted EBITDA 44.95% | None |
| O1 | Capex | 14.687 / 0.35% | None | 4.916 / 0.137% | None |
| O1 | D&A | 23.080 / 0.55% | None | 17.040 / 0.476% | None |
| O1 | Cash tax | 62.944 / 5% | None | 23.140 / approximately 2.00% | None |
| O2 | Revenue | 3,797.885 | Same Q4 range | 3,579.828 | Same RPO |
| O2 | Operating margin | 29.00% | Same non-GAAP guidance | 29.23% | None |
| O2 | Capex | 13.293 / 0.35% | None | 4.916 / 0.137% | None |
| O2 | D&A | 20.888 / 0.55% | None | 17.040 / 0.476% | None |
| O2 | Cash tax | 55.069 / 5% | None | 23.140 / approximately 2.00% | None |
| O3 | Revenue | 4,335.941 | Same Q4 range | 3,579.828 | Same RPO |
| O3 | Operating margin | 31.00% | Same non-GAAP guidance | 29.23% | None |
| O3 | Capex | 17.344 / 0.40% | None | 4.916 / 0.137% | None |
| O3 | D&A | 26.016 / 0.60% | None | 17.040 / 0.476% | None |
| O3 | Cash tax | 107.531 / 8% | None | 23.140 / approximately 2.00% | None |
| O4 | Revenue | 3,326.096 | Same Q4 range | 3,579.828 | Same RPO |
| O4 | Operating margin | 23.00% | Same non-GAAP guidance | 29.23% | None |
| O4 | Capex | 6.652 / 0.20% | None | 4.916 / 0.137% | None |
| O4 | D&A | 18.294 / 0.55% | None | 17.040 / 0.476% | None |
| O4 | Cash tax | 0 / 0% | None | 23.140 / approximately 2.00% | None |

The RPO facts are from Note 3: $62.4m in total, with $31.9m expected during the remainder of 2026 and $30.5m in 2027. The filing does not disclose how much of the remainder-2026 amount was earned by November 15. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), Note 3, pp. 13–14.)

Period-1 exceptions requiring justification:

- O1 and O3 revenue is respectively 17.2% and 21.1% above the Q3 annualized run rate. The remaining Q4 amount is exactly the guidance midpoint; the difference comes from the outcome-specific 2027 quarterly paths. O1 assumes successful identity/app conversion and O3 adds rapid non-ad revenue. Q3 ad price and impressions had already risen 34% and 15%, but continuation is a judgment, not guidance.
- O4 operating margin is 21.3% below Q3’s rate because its mechanism combines traffic extraction, weaker licenses and login friction while sales and infrastructure costs adjust with a lag.
- O1–O3 capex and D&A are more than 10% above Q3 annualized amounts because they apply modestly normalized ratios to a larger revenue base. The ratios remain below several earlier fiscal-year observations. O4 D&A is within 10%; its capex is higher than the unusually low Q3 run rate but only 0.20% of revenue.
- Early tax rates are scenario judgments reflecting the $1.7bn federal and $806.1m state NOLs at year-end 2025. Federal NOL use is generally limited to 80% of taxable income, and state carryforwards began expiring in 2026. ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), Note 15, p. 94.)

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Revenue drivers | Advertising impressions × price plus other revenue | Annual paths shown below | Each separately | Q3 ad price +34%, impressions +15%; outcome-specific continuation is judgment |
| Gross margin | Revenue less hosting, delivery and revenue-share costs | O1 91.5%→92.5%; O2 91.2%→91.5%; O3 92.0%→94.0%; O4 90.0%→88.0% | As stated | Q3 fact 91.5%; cloud cost and licensing mix create outcome uncertainty |
| Operating margin | GAAP operating income/revenue, including SBC and cloud costs | O1 30.0%→38.5%; O2 29.0%→30.0%; O3 31.0%→43.5%; O4 23.0%→13.5% | As stated | Q3 fact 29.23%; later figures are judgments sized to the weigh-stage owner-cash endpoints |
| SBC | Expense embedded in operating expenses; never added back | O1 15%→9%; O2 15%→10%; O3 15%→8%; O4 15%→9% | As stated | Q3 SBC was $131.306m, 14.67% of revenue; constant diluted shares make the expense, rather than modeled issuance, the owner cost |
| Cash tax | Tax on positive operating income after debt interest | Outcome paths below; terminal 24% | All | Early NOL benefit; ordinary combined rate is judgment |
| D&A/revenue | Noncash depreciation and amortization | 0.35%–0.70% terminal range by outcome | All | TTM 0.546%; FY2021–25 range 0.580%–1.704% |
| Capex/revenue | Purchases of PPE | 0.20%–0.70% | All | TTM 0.214%; FY2021–25 range 0.304%–1.209% |
| Working-capital investment | Coefficient × annual revenue change | O1/O3 16%; O2 15%; O4 10% | As stated | Incremental-revenue absorption was approximately 17.6%, 13.1% and 18.8% in 2023–25; O4’s lower rate is a judgment reflecting contraction and smaller licensing receivables |
| Other reinvestment | Separately capitalized cash outlay | 0 | All | R&D, marketing and cloud services are already expensed. AWS/Google commitments total $1.46bn through 2029 and are not double-counted as capex ([10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), Note 9) |
| Financing | `L × (capex − D&A + WC investment + other reinvestment)` | `L=0%`; net borrowing 0 | All | No funded debt; revolver availability does not establish that lenders fund forecast investment |
| Interest | Opening debt × supported rate path | 0 | All | Opening debt is zero; interest income on separately valued excess assets is removed |
| Terminal growth | Nominal perpetual growth | O1/O3 4%; O2 3%; O4 2.5% | As stated | Judgment; year-10 revenue growth has faded to 6.02%, 4.48%, 6.07% and 3.00% |
| Shares | Diluted shares held constant | 206.3m | All | Company’s September 30 fully diluted count; no buyback accretion |
| Operating cash | Minimum cash retained in invested capital | 600.0 | All | Research-stage judgment; excess assets are valued separately |
| Owner shortfalls | Equity contribution discounted at `r`, without new shares | None in modeled paths | All | Every path remains owner-cash positive; no funding injection occurs |

## O1 — Direct Destination, 34%

Successful conversion of search visitors into logged-in/app users supports ad-volume growth, personalization and pricing. Revenue reaches $6.192bn in period 5 and $9.108bn in period 10, closely matching the weigh-stage endpoints. Owner-cash margin reaches 27.82% and 28.30%.

| End date | Ad revenue | Other | Revenue | Growth | Ad volume | Ad price | Gross margin | Operating income | Op. margin | SBC | Tax | Net income | D&A | Capex | WC investment | Owner cash | Owner margin | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 4,006.277 | 190.000 | 4,196.277 | 35.85% | 14.00% | 20.23% | 91.50% | 1,258.883 | 30.00% | 629.442 | 62.944 | 1,195.939 | 23.080 | 14.687 | 177.184 | 1,027.148 | 24.48% | 1.095600 | 937.521 |
| 2028-11-15 | 4,543.118 | 209.000 | 4,752.118 | 13.25% | 8.00% | 5.00% | 91.70% | 1,568.199 | 33.00% | 617.775 | 188.184 | 1,380.015 | 25.661 | 18.058 | 88.935 | 1,298.684 | 27.33% | 1.200339 | 1,081.931 |
| 2029-11-15 | 5,055.582 | 225.720 | 5,281.302 | 11.14% | 7.00% | 4.00% | 91.90% | 1,848.456 | 35.00% | 633.756 | 332.722 | 1,515.734 | 27.991 | 21.125 | 84.669 | 1,437.930 | 27.23% | 1.315092 | 1,093.407 |
| 2030-11-15 | 5,519.684 | 239.263 | 5,758.948 | 9.04% | 6.00% | 3.00% | 92.00% | 2,130.811 | 37.00% | 633.484 | 468.778 | 1,662.032 | 29.947 | 24.188 | 76.423 | 1,591.368 | 27.63% | 1.440815 | 1,104.492 |
| 2031-11-15 | 5,940.560 | 251.226 | 6,191.787 | 7.52% | 5.00% | 2.50% | 92.10% | 2,352.879 | 38.00% | 619.179 | 564.691 | 1,788.188 | 31.578 | 27.863 | 69.254 | 1,722.649 | 27.82% | 1.578556 | 1,091.281 |
| 2032-11-15 | 6,548.874 | 266.300 | 6,815.174 | 10.07% | 6.00% | 4.00% | 92.20% | 2,589.766 | 38.00% | 681.517 | 621.544 | 1,968.222 | 34.076 | 32.031 | 99.742 | 1,870.525 | 27.45% | 1.729466 | 1,081.562 |
| 2033-11-15 | 7,151.370 | 279.615 | 7,430.985 | 9.04% | 5.00% | 4.00% | 92.30% | 2,838.636 | 38.20% | 705.944 | 681.273 | 2,157.364 | 37.155 | 36.412 | 98.530 | 2,059.577 | 27.72% | 1.894803 | 1,086.961 |
| 2034-11-15 | 7,734.922 | 293.596 | 8,028.518 | 8.04% | 4.00% | 4.00% | 92.40% | 3,082.951 | 38.40% | 762.709 | 739.908 | 2,343.043 | 40.143 | 40.945 | 95.605 | 2,246.635 | 27.98% | 2.075947 | 1,082.222 |
| 2035-11-15 | 8,285.842 | 305.340 | 8,591.181 | 7.01% | 3.50% | 3.50% | 92.50% | 3,307.605 | 38.50% | 773.206 | 793.825 | 2,513.780 | 42.956 | 45.533 | 90.026 | 2,421.176 | 28.18% | 2.274407 | 1,064.531 |
| 2036-11-15 | 8,790.450 | 317.553 | 9,108.003 | 6.02% | 3.00% | 3.00% | 92.50% | 3,506.581 | 38.50% | 819.720 | 841.579 | 2,665.002 | 45.540 | 50.094 | 82.691 | 2,577.756 | 28.30% | 2.491840 | 1,034.479 |

Period-1 owner-cash bridge:

\[
1{,}195.939+23.080-14.687-177.184-0+0
=\mathbf{1{,}027.148}
\]

| End date | Operating cash | Operating NWC | Net fixed/other | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-15 | 600.000 | 651.432 | 65.635 | 1,317.067 | 0 |
| 2028-11-15 | 600.000 | 740.366 | 58.032 | 1,398.398 | 0 |
| 2029-11-15 | 600.000 | 825.036 | 51.166 | 1,476.202 | 0 |
| 2030-11-15 | 600.000 | 901.459 | 45.407 | 1,546.866 | 0 |
| 2031-11-15 | 600.000 | 970.713 | 41.692 | 1,612.405 | 0 |
| 2032-11-15 | 600.000 | 1,070.455 | 39.648 | 1,710.103 | 0 |
| 2033-11-15 | 600.000 | 1,168.985 | 38.905 | 1,807.890 | 0 |
| 2034-11-15 | 600.000 | 1,264.590 | 39.708 | 1,904.298 | 0 |
| 2035-11-15 | 600.000 | 1,354.616 | 42.285 | 1,996.901 | 0 |
| 2036-11-15 | 600.000 | 1,437.308 | 46.839 | 2,084.147 | 0 |

Terminal and value:

| Item | O1 |
|---|---:|
| Terminal revenue | 9,472.323 |
| Terminal growth / operating margin | 4.00% / 38.50% |
| Terminal net income | 2,771.602 |
| D&A / capex / WC investment | 47.362 / 52.098 / 58.291 |
| Net investment / reinvestment rate | 63.027 / 2.27% |
| Implied `g ÷ reinvestment rate` | 175.90% |
| Balance-sheet incremental return | 169.13% |
| Terminal owner cash | 2,708.574 |
| Terminal value / PV | 48,715.365 / 19,549.953 |
| Explicit owner-cash PV | 10,658.385 |
| Operating value | 30,208.338 |
| Equity value including excess assets | 32,778.604 |
| Unfloored / reported per share | **$158.89 / $158.89** |
| Per share with net borrowing zero | **$158.89** |
| `r − 100 bp` / `r + 100 bp` | $193.47 / $134.95 |
| No-fade sensitivity | $167.63 |

The no-fade sensitivity holds period-6 growth of 10.07%, operating margin of 38.0% and the period-6 capex/D&A ratios through period 10, while retaining 4% terminal growth.

## O2 — Search Symbiosis, 31%

External search remains the main discovery channel while ad pricing and international monetization mature more slowly. Revenue reaches $4.880bn in period 5 and $6.131bn in period 10; owner-cash margins are 21.70% and 22.16%.

| End date | Ad revenue | Other | Revenue | Growth | Ad volume | Ad price | Gross margin | Operating income | Op. margin | SBC | Tax | Net income | D&A | Capex | WC investment | Owner cash | Owner margin | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 3,622.885 | 175.000 | 3,797.885 | 22.95% | 5.00% | 18.04% | 91.20% | 1,101.387 | 29.00% | 569.683 | 55.069 | 1,046.317 | 20.888 | 13.293 | 106.351 | 947.562 | 24.95% | 1.095600 | 864.880 |
| 2028-11-15 | 3,918.150 | 183.750 | 4,101.900 | 8.00% | 3.00% | 5.00% | 91.20% | 1,189.551 | 29.00% | 574.266 | 118.955 | 1,070.596 | 22.150 | 15.177 | 45.602 | 1,031.967 | 25.16% | 1.200339 | 859.729 |
| 2029-11-15 | 4,196.828 | 191.100 | 4,387.928 | 6.97% | 2.50% | 4.50% | 91.30% | 1,272.499 | 29.00% | 570.431 | 190.875 | 1,081.624 | 23.256 | 17.113 | 42.904 | 1,044.863 | 23.81% | 1.315092 | 794.517 |
| 2030-11-15 | 4,451.996 | 196.833 | 4,648.829 | 5.95% | 2.00% | 4.00% | 91.30% | 1,348.160 | 29.00% | 557.859 | 269.632 | 1,078.528 | 24.174 | 19.060 | 39.135 | 1,044.507 | 22.47% | 1.440815 | 724.942 |
| 2031-11-15 | 4,676.933 | 202.738 | 4,879.671 | 4.97% | 1.50% | 3.50% | 91.40% | 1,415.104 | 29.00% | 561.162 | 325.474 | 1,089.630 | 24.886 | 20.983 | 34.626 | 1,058.908 | 21.70% | 1.578556 | 670.808 |
| 2032-11-15 | 4,913.235 | 208.820 | 5,122.055 | 4.97% | 1.50% | 3.50% | 91.40% | 1,495.640 | 29.20% | 563.426 | 358.954 | 1,136.686 | 25.610 | 23.049 | 36.358 | 1,102.890 | 21.53% | 1.729466 | 637.705 |
| 2033-11-15 | 5,161.476 | 215.085 | 5,376.561 | 4.97% | 1.50% | 3.50% | 91.40% | 1,580.709 | 29.40% | 564.539 | 379.370 | 1,201.339 | 26.883 | 25.270 | 38.176 | 1,164.776 | 21.66% | 1.894803 | 614.721 |
| 2034-11-15 | 5,395.549 | 221.537 | 5,617.086 | 4.47% | 1.00% | 3.50% | 91.50% | 1,662.657 | 29.60% | 589.794 | 399.038 | 1,263.620 | 28.085 | 26.962 | 36.079 | 1,228.664 | 21.87% | 2.075947 | 591.857 |
| 2035-11-15 | 5,640.237 | 228.183 | 5,868.420 | 4.47% | 1.00% | 3.50% | 91.50% | 1,748.789 | 29.80% | 586.842 | 419.709 | 1,329.080 | 29.342 | 28.755 | 37.700 | 1,291.967 | 22.02% | 2.274407 | 568.045 |
| 2036-11-15 | 5,896.022 | 235.029 | 6,131.051 | 4.48% | 1.00% | 3.50% | 91.50% | 1,839.315 | 30.00% | 613.105 | 441.436 | 1,397.880 | 30.655 | 30.655 | 39.395 | 1,358.485 | 22.16% | 2.491840 | 545.173 |

Period-1 owner-cash bridge:

\[
1{,}046.317+20.888-13.293-106.351-0+0
=\mathbf{947.562}
\]

| End date | Operating cash | Operating NWC | Net fixed/other | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-15 | 600.000 | 580.599 | 66.432 | 1,247.031 | 0 |
| 2028-11-15 | 600.000 | 626.201 | 59.459 | 1,285.660 | 0 |
| 2029-11-15 | 600.000 | 669.105 | 53.316 | 1,322.421 | 0 |
| 2030-11-15 | 600.000 | 708.240 | 48.202 | 1,356.442 | 0 |
| 2031-11-15 | 600.000 | 742.867 | 44.298 | 1,387.165 | 0 |
| 2032-11-15 | 600.000 | 779.224 | 41.737 | 1,420.962 | 0 |
| 2033-11-15 | 600.000 | 817.400 | 40.124 | 1,457.525 | 0 |
| 2034-11-15 | 600.000 | 853.479 | 39.001 | 1,492.480 | 0 |
| 2035-11-15 | 600.000 | 891.179 | 38.414 | 1,529.593 | 0 |
| 2036-11-15 | 600.000 | 930.574 | 38.414 | 1,568.988 | 0 |

| Terminal/value item | O2 |
|---|---:|
| Terminal revenue | 6,314.982 |
| Terminal growth / operating margin | 3.00% / 30.00% |
| Terminal net income | 1,439.816 |
| D&A / capex / WC investment | 31.575 / 31.575 / 27.590 |
| Net investment / reinvestment rate | 27.590 / 1.92% |
| Implied return / balance-sheet return | 156.56% / 152.00% |
| Terminal owner cash | 1,412.226 |
| Terminal value / PV | 21,527.838 / 8,639.332 |
| Explicit PV / operating value | 6,872.378 / 15,511.711 |
| Equity value | 18,081.976 |
| Unfloored / reported per share | **$87.65 / $87.65** |
| Per share with net borrowing zero | **$87.65** |
| `r − 100 bp` / `r + 100 bp` | $101.51 / $77.47 |
| No-fade sensitivity | $86.75 |

The no-fade sensitivity holds period-5 growth of 4.97%, 29% operating margin and period-5 capex/D&A ratios through period 10.

## O3 — Data Utility, 11%

Authorized data access, native search and commercial utility become material. Other revenue is 15.76% of period-5 revenue and 20.35% of period-10 revenue, satisfying the outcome’s 15% resolution condition. Owner-cash margin reaches 30.29% and 31.99%.

| End date | Ad revenue | Other | Revenue | Growth | Ad volume | Ad price | Gross margin | Operating income | Op. margin | SBC | Tax | Net income | D&A | Capex | WC investment | Owner cash | Owner margin | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 4,055.941 | 280.000 | 4,335.941 | 40.37% | 12.00% | 23.89% | 92.00% | 1,344.142 | 31.00% | 650.391 | 107.531 | 1,236.610 | 26.016 | 17.344 | 199.530 | 1,045.753 | 24.12% | 1.095600 | 954.502 |
| 2028-11-15 | 4,623.968 | 420.000 | 5,043.968 | 16.33% | 8.00% | 5.56% | 92.30% | 1,714.949 | 34.00% | 655.716 | 257.242 | 1,457.707 | 29.759 | 21.689 | 113.284 | 1,352.493 | 26.81% | 1.200339 | 1,126.759 |
| 2029-11-15 | 5,178.700 | 609.000 | 5,787.700 | 14.74% | 7.00% | 4.67% | 92.70% | 2,141.449 | 37.00% | 636.647 | 428.290 | 1,713.159 | 33.569 | 26.623 | 118.997 | 1,601.107 | 27.66% | 1.315092 | 1,217.487 |
| 2030-11-15 | 5,696.374 | 852.600 | 6,548.974 | 13.15% | 6.00% | 3.77% | 93.00% | 2,619.590 | 40.00% | 654.897 | 628.701 | 1,990.888 | 37.329 | 32.745 | 121.804 | 1,873.669 | 28.61% | 1.440815 | 1,300.423 |
| 2031-11-15 | 6,152.255 | 1,151.010 | 7,303.265 | 11.52% | 5.00% | 2.86% | 93.20% | 3,067.371 | 42.00% | 657.294 | 736.169 | 2,331.202 | 40.898 | 39.438 | 120.687 | 2,211.976 | 30.29% | 1.578556 | 1,401.265 |
| 2032-11-15 | 6,782.861 | 1,438.763 | 8,221.623 | 12.57% | 5.00% | 5.00% | 93.40% | 3,535.298 | 43.00% | 698.838 | 848.472 | 2,686.826 | 45.219 | 47.685 | 146.937 | 2,537.423 | 30.86% | 1.729466 | 1,467.171 |
| 2033-11-15 | 7,406.884 | 1,726.515 | 9,133.399 | 11.09% | 4.00% | 5.00% | 93.60% | 3,973.028 | 43.50% | 730.672 | 953.527 | 3,019.502 | 50.234 | 56.627 | 145.884 | 2,867.224 | 31.39% | 1.894803 | 1,513.204 |
| 2034-11-15 | 8,011.100 | 1,985.492 | 9,996.593 | 9.45% | 3.50% | 4.50% | 93.80% | 4,348.518 | 43.50% | 799.727 | 1,043.644 | 3,304.874 | 54.981 | 64.978 | 138.111 | 3,156.766 | 31.58% | 2.075947 | 1,520.639 |
| 2035-11-15 | 8,540.234 | 2,184.041 | 10,724.275 | 7.28% | 3.00% | 3.50% | 94.00% | 4,665.060 | 43.50% | 857.942 | 1,119.614 | 3,545.445 | 58.984 | 72.925 | 116.429 | 3,415.075 | 31.84% | 2.274407 | 1,501.523 |
| 2036-11-15 | 9,060.120 | 2,315.084 | 11,375.204 | 6.07% | 2.50% | 3.50% | 94.00% | 4,948.214 | 43.50% | 910.016 | 1,187.571 | 3,760.643 | 62.564 | 79.626 | 104.149 | 3,639.431 | 31.99% | 2.491840 | 1,460.539 |

Period-1 owner-cash bridge:

\[
1{,}236.610+26.016-17.344-199.530-0+0
=\mathbf{1{,}045.753}
\]

| End date | Operating cash | Operating NWC | Net fixed/other | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-15 | 600.000 | 673.778 | 65.356 | 1,339.134 | 0 |
| 2028-11-15 | 600.000 | 787.062 | 57.286 | 1,444.348 | 0 |
| 2029-11-15 | 600.000 | 906.059 | 50.341 | 1,556.400 | 0 |
| 2030-11-15 | 600.000 | 1,027.863 | 45.756 | 1,673.619 | 0 |
| 2031-11-15 | 600.000 | 1,148.550 | 44.296 | 1,792.845 | 0 |
| 2032-11-15 | 600.000 | 1,295.487 | 46.762 | 1,942.249 | 0 |
| 2033-11-15 | 600.000 | 1,441.371 | 53.155 | 2,094.526 | 0 |
| 2034-11-15 | 600.000 | 1,579.482 | 63.152 | 2,242.634 | 0 |
| 2035-11-15 | 600.000 | 1,695.911 | 77.094 | 2,373.005 | 0 |
| 2036-11-15 | 600.000 | 1,800.060 | 94.156 | 2,494.216 | 0 |

| Terminal/value item | O3 |
|---|---:|
| Terminal revenue | 11,830.212 |
| Terminal growth / operating margin | 4.00% / 43.50% |
| Terminal net income | 3,911.068 |
| D&A / capex / WC investment | 65.066 / 82.811 / 72.801 |
| Net investment / reinvestment rate | 90.547 / 2.32% |
| Implied return / balance-sheet return | 172.78% / 166.13% |
| Terminal owner cash | 3,820.522 |
| Terminal value / PV | 68,714.417 / 27,575.769 |
| Explicit PV / operating value | 13,463.512 / 41,039.281 |
| Equity value | 43,609.547 |
| Unfloored / reported per share | **$211.39 / $211.39** |
| Per share with net borrowing zero | **$211.39** |
| `r − 100 bp` / `r + 100 bp` | $259.97 / $177.81 |
| No-fade sensitivity | $220.94 |

The no-fade sensitivity holds period-5 growth of 11.52%, 42% operating margin and period-5 capex/D&A ratios through period 10.

## O4 — Extracted Forum, 24%

The first period still benefits from the guided Q4 run rate; the extraction mechanism appears in periods 2–4. Revenue falls to $2.890bn before stabilizing, reaching $3.336bn in period 10. Owner-cash margin recovers from approximately 7% to 9.97%.

| End date | Ad revenue | Other | Revenue | Growth | Ad volume | Ad price | Gross margin | Operating income | Op. margin | SBC | Tax | Net income | D&A | Capex | WC investment | Owner cash | Owner margin | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 3,226.096 | 100.000 | 3,326.096 | 7.68% | (5.00%) | 16.18% | 90.00% | 765.002 | 23.00% | 498.914 | 0 | 765.002 | 18.294 | 6.652 | 23.722 | 752.922 | 22.64% | 1.095600 | 687.223 |
| 2028-11-15 | 3,027.368 | 60.000 | 3,087.368 | (7.18%) | (8.00%) | 2.00% | 89.50% | 463.105 | 15.00% | 432.232 | 0 | 463.105 | 16.054 | 5.557 | (23.873) | 497.475 | 16.11% | 1.200339 | 414.445 |
| 2029-11-15 | 2,902.641 | 48.000 | 2,950.641 | (4.43%) | (6.00%) | 2.00% | 89.00% | 295.064 | 10.00% | 383.583 | 0 | 295.064 | 14.458 | 5.311 | (13.673) | 317.884 | 10.77% | 1.315092 | 241.720 |
| 2030-11-15 | 2,842.266 | 48.000 | 2,890.266 | (2.05%) | (4.00%) | 2.00% | 88.00% | 202.319 | 7.00% | 346.832 | 10.116 | 192.203 | 13.295 | 5.781 | (6.037) | 205.755 | 7.12% | 1.440815 | 142.805 |
| 2031-11-15 | 2,870.688 | 48.960 | 2,919.648 | 1.02% | 0.00% | 1.00% | 87.00% | 248.170 | 8.50% | 321.161 | 24.817 | 223.353 | 12.554 | 7.007 | 2.938 | 225.962 | 7.74% | 1.578556 | 143.145 |
| 2032-11-15 | 2,928.389 | 49.939 | 2,978.328 | 2.01% | 1.00% | 1.00% | 87.00% | 297.833 | 10.00% | 297.833 | 44.675 | 253.158 | 11.913 | 8.041 | 5.868 | 251.162 | 8.43% | 1.729466 | 145.225 |
| 2033-11-15 | 3,002.038 | 50.938 | 3,052.976 | 2.51% | 1.50% | 1.00% | 87.20% | 351.092 | 11.50% | 274.768 | 70.218 | 280.874 | 11.601 | 9.159 | 7.465 | 275.851 | 9.04% | 1.894803 | 145.583 |
| 2034-11-15 | 3,092.700 | 51.957 | 3,144.656 | 3.00% | 2.00% | 1.00% | 87.50% | 393.082 | 12.50% | 283.019 | 86.478 | 306.604 | 11.321 | 10.063 | 9.168 | 298.694 | 9.50% | 2.075947 | 143.883 |
| 2035-11-15 | 3,186.099 | 52.996 | 3,239.095 | 3.00% | 2.00% | 1.00% | 88.00% | 427.561 | 13.20% | 291.519 | 98.339 | 329.222 | 11.337 | 11.013 | 9.444 | 320.102 | 9.88% | 2.274407 | 140.741 |
| 2036-11-15 | 3,282.319 | 54.056 | 3,336.375 | 3.00% | 2.00% | 1.00% | 88.00% | 450.411 | 13.50% | 300.274 | 108.099 | 342.312 | 11.677 | 11.677 | 9.728 | 332.584 | 9.97% | 2.491840 | 133.469 |

Period-1 owner-cash bridge:

\[
765.002+18.294-6.652-23.722-0+0
=\mathbf{752.922}
\]

| End date | Operating cash | Operating NWC | Net fixed/other | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-15 | 600.000 | 497.970 | 62.387 | 1,160.356 | 0 |
| 2028-11-15 | 600.000 | 474.097 | 51.890 | 1,125.986 | 0 |
| 2029-11-15 | 600.000 | 460.424 | 42.743 | 1,103.167 | 0 |
| 2030-11-15 | 600.000 | 454.387 | 35.228 | 1,089.615 | 0 |
| 2031-11-15 | 600.000 | 457.325 | 29.681 | 1,087.005 | 0 |
| 2032-11-15 | 600.000 | 463.193 | 25.809 | 1,089.002 | 0 |
| 2033-11-15 | 600.000 | 470.658 | 23.366 | 1,094.024 | 0 |
| 2034-11-15 | 600.000 | 479.826 | 22.109 | 1,101.934 | 0 |
| 2035-11-15 | 600.000 | 489.270 | 21.785 | 1,111.054 | 0 |
| 2036-11-15 | 600.000 | 498.998 | 21.785 | 1,120.782 | 0 |

| Terminal/value item | O4 |
|---|---:|
| Terminal revenue | 3,419.785 |
| Terminal growth / operating margin | 2.50% / 13.50% |
| Terminal net income | 350.870 |
| D&A / capex / WC investment | 11.969 / 11.969 / 8.341 |
| Net investment / reinvestment rate | 8.341 / 2.38% |
| Implied return / balance-sheet return | 105.17% / 102.60% |
| Terminal owner cash | 342.529 |
| Terminal value / PV | 4,851.685 / 1,947.029 |
| Explicit PV / operating value | 2,338.239 / 4,285.268 |
| Equity value | 6,855.533 |
| Unfloored / reported per share | **$33.23 / $33.23** |
| Per share with net borrowing zero | **$33.23** |
| `r − 100 bp` / `r + 100 bp` | $36.26 / $30.95 |
| No-fade sensitivity | $28.34 |

The no-fade sensitivity holds period-5 growth of 1.02%, 8.5% operating margin and period-5 capex/D&A ratios through period 10; it removes the modeled recovery.

## Terminal-return interpretation and moat requirement

All four mechanical terminal returns exceed `r`. The filing-based invested-capital denominator is unusually small because cloud hosting, R&D, sales and marketing, and the economic cost of user/moderator content are expensed rather than capitalized. As a cross-check, similarly constructed point-in-time return proxies are already 31.92% for FY2025 and 60.10% for the TTM period. These are accounting proxies, not reliable all-in economic returns.

The excess returns are supportable only under the research-stage moat classifications:

- **O1:** the structural community-content-participation network effect must continue beyond period 10, preserving recurring user demand and differentiated contextual ad inventory.
- **O2:** the same community network effect must remain intact. The Google relationship itself is not treated as a moat and does not justify the excess return.
- **O3:** both the structural community network effect and the outcome-dependent structured-corpus/live-access barrier must continue. If scraping substitutes for authorized access or the major licenses do not renew, O3 is not the applicable outcome.
- **O4:** the network effect is eroded but not destroyed; a smaller self-reinforcing community forum survives. If contributor or moderator density breaks the loop, the terminal return and positive-growth terminal assumption are unsupported.

No research-stage moat was time-boxed, so there is no contractual expiry date whose excess return needed to be ended mechanically. The corpus/access moat is outcome-dependent and is used only in O3.

The largest unresolved modeling limitation is therefore terminal reinvestment: Reddit does not disclose enough to capitalize maintenance R&D, community supply, user acquisition and cloud capacity reliably. The terminal values should be read together with the rate and no-fade sensitivities.

## Sensitivity summary

| Outcome | `r − 100 bp` | Base `r=9.56%` | `r + 100 bp` | No-fade |
|---|---:|---:|---:|---:|
| O1 Direct Destination | $193.47 | **$158.89** | $134.95 | $167.63 |
| O2 Search Symbiosis | $101.51 | **$87.65** | $77.47 | $86.75 |
| O3 Data Utility | $259.97 | **$211.39** | $177.81 | $220.94 |
| O4 Extracted Forum | $36.26 | **$33.23** | $30.95 | $28.34 |
| Probability-weighted | **$134.55** | **$112.42** | **$96.89** | — |

No common-equity floor binds, and all unfloored values are positive.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Destination | 34% | **$158.89** |
| O2 | Search Symbiosis | 31% | **$87.65** |
| O3 | Data Utility | 11% | **$211.39** |
| O4 | Extracted Forum | 24% | **$33.23** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$112.42** |