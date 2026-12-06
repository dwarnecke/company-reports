**Constants —** `r = 0.0939 = 0.0498` U.S. Treasury nominal 10-year par yield (4.98%, observation November 10, 2026) `+ 0.0441` Damodaran implied U.S. ERP (4.41%, November 1, 2026, trailing 12-month adjusted payout); valuation date November 11, 2026; StandardAero, Inc. common stock, NYSE: SARO; diluted shares `328.498879 million`; excess assets `$91.329 million`; `L = $2,470.833 debt / $5,180.667 invested capital = 0.47693337557`; schedules are USD millions except per-share values, ratios and flags.

# StandardAero model

The probability-weighted scenario value is **$21.022 per share**. This is a representative-path scenario value, not a statistical expectation or market-price comparison.

A material partition inconsistency emerged: O1’s modeled path passes every Platform-flywheel test except cumulative P2–P5 net borrowing. The policy financing formula produces **$35.643 million**, while the partition requires no more than zero. Applied mechanically, the modeled O1 path is therefore assigned to O2. O1 and its 0.33 probability are nevertheless retained, as required; neither a valuation result nor this modeling conflict is evidence that changes the weigh-stage probability.

All calculations are reproduced with decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/SARO/SARO-20261111T163904Z-23ab/workings/03-model-dcf.ps1). Its `100 / 4 = 25` sanity test passed. Discount factors are built by repeated decimal multiplication.

## Sources and evidence convention

Sources were retrieved November 11, 2026, approximately 11:05–11:27 CST.

- **S1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** [Official table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10, 2026 row, 10-year column: 4.98%. Sourced fact.
- **S2 — Aswath Damodaran, NYU Stern, home-page monthly implied ERP update.** [Official page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026,” trailing 12-month adjusted payout: 4.41%. Sourced fact.
- **S3 — SEC, StandardAero Form 10-Q for the quarter ended September 30, 2026, filed November 6, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), cover; financial statements pp. 4–9; Notes 3, 6, 8, 15, 19 and 21; MD&A pp. 32–42; market-risk and liquidity sections.
- **S4 — SEC, StandardAero 2025 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm), Item 1; Risk Factors; MD&A pp. 54–68; financial statements and Notes 2, 3, 6, 8, 13, 15 and 19.
- **S5 — SEC, StandardAero Form S-1/A.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312524223245/d838237ds1a.htm), audited 2021–2023 statements and historical MD&A pp. 72–75.
- **S6 — StandardAero, “Third Quarter 2026 Results,” Exhibit 99.1.** [Release](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm), 2026 guidance, segment results, cash flow and capital-allocation discussion.
- **S7 — StandardAero Q3 2026 earnings call, November 5, 2026.** [Transcript](https://stockanalysis.com/stocks/saro/transcripts/726834-q3-2026/), management remarks lines 117–186; demand and supply lines 189–258; licence and working capital lines 267–309; insourcing and LEAP lines 314–369. Management statements are direct call evidence; analyst questions are outside leads.
- **S8 — StandardAero, November 2026 Investor Presentation.** [Presentation](https://d1io3yog0oux5.cloudfront.net/_3bcc489a8b12291a3ba96f7f1ee554cf/standardaero/db/929/9643/pdf/SARO_-_Nov_2026_Investor_Presentation.pdf), pp. 3–12.
- **S9 — CFM International, “CFM and StandardAero Expand LEAP Open MRO Network.”** [Announcement](https://www.cfmaeroengines.com/press-articles/cfm-and-standardaero-expand-leap-open-mro-network), agreement and Premier-provider terms.
- **S10 — CFM International, “IAG and CFM Reach an Agreement for a New LEAP Premier MRO License.”** [Announcement](https://www.cfmaeroengines.com/press-articles/iag-and-cfm-reach-an-agreement-for-a-new-leap-premier), Iberia entry beginning in 2027.
- **S11 — GE Aerospace, “Recent Events & Your Questions Answered.”** [Investor update](https://www.geaerospace.com/news/investor-relations/ir-updates/recent-events-your-questions-answered), LEAP visit, external-network and margin discussion.
- **S12 — StandardAero, Air Corsica, Avolon and T56 announcements.** [Air Corsica](https://ir.standardaero.com/news-events/press-releases/detail/170/air-corsica-selects-standardaero-for-leap-1a-engines-mro-services), [Avolon](https://ir.standardaero.com/news-events/press-releases/detail/162/standardaero-signs-leap-leaseteam-agreement-with-global-lessor-avolon), [T56](https://ir.standardaero.com/news-events/press-releases/detail/165/standardaero-to-continue-u-s-air-force-t56-engine-depot-maintenance-support-for-c-130-aircraft-globally), agreement descriptions and T56 IDIQ ceiling.

“Fact” below means directly disclosed, “derived” means calculated from disclosed inputs, and “judgment” means a representative-path modeling choice. No market quote, consensus estimate, price target or reverse DCF was used.

## Starting point and historical calibration

The trailing baseline ends September 30, 2026:

| TTM line | Amount | Status |
|---|---:|---|
| Revenue | 6,384.019 | Derived from FY2025 + 9M2026 − 9M2025 |
| Net income attributable to common | 348.648 | Derived |
| D&A | 195.528 | Derived |
| Capex | 83.018 | Derived |
| Working-capital investment | 142.656 | Derived cash use |
| Intangible/licence purchases | 180.998 | Derived |
| Business acquisitions | 33.142 | Derived |
| Net borrowing | 134.616 | Derived |
| Owner cash | **238.978** | Derived |
| Owner-cash margin | **3.743%** | Derived |

The bridge is:

\[
348.648+195.528-83.018-142.656-180.998-33.142+134.616
=238.978
\]

SBC is not added back. Forecast margins also make no addback for TTM transformation costs of $14.915 million, integration costs of $1.771 million, secondary-offering costs of $2.022 million, “other” adjustments of $12.648 million, or SBC of $18.963 million. [S3, Management EBITDA reconciliation; S4, prior-year reconciliation]

| Fiscal year | Revenue | GAAP operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 3,479.886 | 4.531% | 5.643% | 1.051% | (0.117%) | 0.000% |
| 2022 | 4,150.478 | 6.328% | 4.704% | 0.994% | 3.469% | 0.000% |
| 2023 | 4,563.284 | 7.393% | 4.319% | 1.208% | 2.176% | 0.000% |
| 2024 | 5,237.161 | 7.699% | 3.572% | 1.965% | 2.751% | 0.332% |
| 2025 | 6,062.513 | 9.090% | 3.194% | 1.359% | 2.680% | 0.218% |

These are derived from S4–S5. Approximate all-in ROIC was 8.729% in 2025 and 9.550% TTM, both derived.

## Assumption register

| ID | Definition and values | Outcomes | Evidence, status and uncertainty |
|---|---|---|---|
| A1 | Equity hurdle `r=4.98%+4.41%=9.39%`; sensitivities 8.39% and 10.39% | All | S1–S2 facts; exact decimal addition |
| A2 | P1 uses only Nov. 11, 2026–Nov. 10, 2027: 51/92 of guided Q4 2026, nine months of 2027, and 41/92 of Q4 2027 | All | Derived timing convention |
| A3 | ES growth P1–P10: O1 9.5/8.5/8/7.5/6.5/6/5.5/5/4.5/4%; O2 6/5.5/5/4.5/4/3.5/3.5/3.25/3/3%; O3 3/0/(2)/(2)/0/1/1.5/2/2.5/3%; O4 (8)/(12)/(15)% through default | By outcome | Judgments calibrated to S6–S12 and weigh paths. The company does not disclose price/volume separately |
| A4 | CRS growth: O1 8/9/8.5/8/7.5/7/6.5/6/5/4%; O2 6/6/5.5/5/4.5/4/3.5/3.25/3/3%; O3 1/0/(1)/(1)/0/1/1.5/2/2.5/3%; O4 (10)/(15)/(20)% | By outcome | Judgment; military timing and repair-content uncertainty remain |
| A5 | LEAP revenue, included within ES rather than added to it: O1 485/631/807/1,009/1,211/1,392/1,559/1,715/1,852/1,963; O2 420/512/605/695/779/857/925/981/1,030/1,071; O3 350/392/412/412/391/371/371/379/386/394 | O1–O3 | Judgment calibrated to management’s >$1 billion around-2030 target and GE/CFM visit growth; present LEAP revenue and visits are undisclosed [S7, S9–S11] |
| A6 | GAAP operating margins: O1 10.8→13.0%; O2 10.3→11.2%; O3 8.8→5.5% then 7.5%; O4 7/3/(2)% | By outcome | Judgment based on 2021–TTM GAAP history, program dilution and OEM/supplier risk [S3–S7] |
| A7 | D&A/revenue: O1 3.00→2.50%; O2 3.00→2.55%; O3 3.00→2.60%; O4 3.00% through event | By outcome | Judgment based on decline from 5.643% in 2021 to 3.194% in 2025 |
| A8 | Capex/revenue: O1 1.8% P1–P5, fading to 2.5%; O2 1.6–1.7% P1–P5, fading to 2.55%; O3 1.4→1.2%, then fading to 1.77%; O4 1/.8/.5% | By outcome | Judgment based on historical 0.994%–1.965%; terminal fade is deliberately conservative |
| A9 | Operating NWC/revenue: O1 25.5→20%; O2 26→24%; O3 27→30→28%; O4 28/31/35% | By outcome | Opening ratio is 26.286%; balance-sheet-derived from S3. Contract assets and collections create substantial uncertainty |
| A10 | Other identified reinvestment/revenue: O1 1.5/1/.9/.8/.8/1.2/1.5/1.9/2.3/2.6%; O2 1.2/1.2/1.2/1.2/1.25/1.3/1.4/1.5/1.6/1.7%; O3 1.3/1.3/1.2/1.1/1/1/1.1/1.2/1.4/1.5% | O1–O3 | Judgment for licences, repair development, tooling and similar identified reinvestment. Acquisitions are not a separate forecast line |
| A11 | Tax rate 24% in solvent paths; O4 20/10/0% as taxable income disappears | By outcome | TTM effective rate 24.194%; 2025 26.386%, derived from S3–S4 |
| A12 | SBC 0.30% of revenue in O1/O2; O3 fades from .30% to .25%; retained in net income | O1–O3 | Historical fact range; SBC is added only in the partition’s adjusted-EBITDA proxy |
| A13 | Opening-debt rates: O1/O2 6.0→6.25%; O3 6.25→8%, then 7%; O4 7/8/10% | By outcome | Current weighted rate was about 5.7%; SOFR cap expired Dec. 31, 2026; 1 percentage point on fully drawn senior facilities adds about $30 million [S3, Note 8 and market risk] |
| A14 | Net borrowing=`L × (capex−D&A+ΔNWC+other reinvestment)`; terminal year uses the same `L` | O1–O3 | Required policy formula. `L=47.693337557%`, derived from S3 |
| A15 | Revolver refinanced in 2029 and term loan in 2031 at the modeled rate; O3 pays a stress premium; O4 cannot refinance | By outcome | Revolver and term maturities and spreads are S3 facts; refinancing success/rate is judgment |
| A16 | Minimum operating cash $100; excess cash $91.329 added once; no income earned on it | All | Research-stage judgment from historical cash and operating scale |
| A17 | Shares fixed at 328.498879 million; no ASR or buyback accretion | All | Derived from October 30 cover count and incremental dilutive securities [S3, cover and Note 15] |
| A18 | Terminal `g`: O1 3.0%, O2 2.5%, O3 2.0% | By outcome | Long-run nominal-growth judgments; each is below `r` |
| A19 | O4 recovery haircuts: cash 100%, receivables 60%, contract assets 35%, inventory 30%, PP&E 50%, identifiable intangibles 10%, goodwill 0% | O4 | Judgment; common recovery remains negative before deducting AP and several other claims, making the resulting zero an upper-bound conclusion |

The operating balance sheet rolls as:

\[
IC_t=100+NWC_t+\text{long operating capital}_t
\]

\[
\text{long capital}_t=\text{long capital}_{t-1}+\text{capex}+\text{other reinvestment}-D\&A
\]

The opening values are $1,678.269 million of operating NWC and $3,402.398 million of long operating capital.

## Period 1 construction and comparison

Segment inputs are 9M2026 ES revenue of $4,220.985 million, CRS revenue of $563.014 million, and guided Q4 amounts of $1,599.015 million and $201.986 million, respectively. [S3, Note 19; S6, guidance]

The latest-quarter annualized references are revenue $6,229.796 million, GAAP operating margin 10.342%, capex approximately $120.000 million, D&A $214.756 million, and effective tax rate 23.027%.

| Outcome | Line | Outcome P1 | Guidance | Q3 annualized run rate, excluding identified one-offs | P1 target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 7,105.933 | FY2026: 6,525–6,645 | 6,229.796 | Air Corsica/Avolon volumes undisclosed; T56 ceiling not guaranteed |
| O1 | GAAP operating margin | 10.800% | No GAAP-margin guide | 10.342% | New licence expected to contribute about $25 million of 2027 earnings |
| O1 | Capex | 127.907 | None | 120.000 | None |
| O1 | D&A | 213.178 | None | 214.756 | None |
| O1 | Tax rate | 24.000% | None | 23.027% | None |
| O2 | Revenue | 6,920.197 | FY2026: 6,525–6,645 | 6,229.796 | Signed agreements have no disclosed minimum revenue |
| O2 | GAAP operating margin | 10.300% | No GAAP-margin guide | 10.342% | Approximately $25 million of 2027 licence earnings |
| O2 | Capex | 110.723 | None | 120.000 | None |
| O2 | D&A | 207.606 | None | 214.756 | None |
| O2 | Tax rate | 24.000% | None | 23.027% | None |
| O3 | Revenue | 6,739.538 | FY2026: 6,525–6,645 | 6,229.796 | No quantified downside target |
| O3 | GAAP operating margin | 8.800% | No GAAP-margin guide | 10.342% | Licence contribution partly offset by OEM/supplier pressure |
| O3 | Capex | 94.354 | None | 120.000 | None |
| O3 | D&A | 202.186 | None | 214.756 | None |
| O3 | Tax rate | 24.000% | None | 23.027% | None |
| O4 | Revenue | 6,025.172 | FY2026: 6,525–6,645 | 6,229.796 | Existing agreements do not prevent distress |
| O4 | GAAP operating margin | 7.000% | No GAAP-margin guide | 10.342% | Not applicable |
| O4 | Capex | 60.252 | None | 120.000 | Not applicable |
| O4 | D&A | 180.755 | None | 214.756 | Not applicable |
| O4 | Tax rate | 20.000% | None | 23.027% | Not applicable |

## O1 — Platform flywheel

The representative path has LEAP revenue exceed $1 billion in P4, program dilution end in P4–P5, ES/CRS growth and margins improve, and terminal economics converge to the equity hurdle. Value is **$30.283 per share**, or **$26.156 with net borrowing set to zero**.

### Operating schedule

| P | End date | ES revenue | CRS revenue | Total | LEAP within ES | Op. margin | Op. income | Interest | Pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 6,288.691 | 817.242 | 7,105.933 | 485.000 | 10.800% | 767.441 | 148.250 | 619.191 | 148.606 | 470.585 |
| 2 | 2028-11-10 | 6,823.230 | 890.794 | 7,714.024 | 630.500 | 11.300% | 871.685 | 155.232 | 716.453 | 171.949 | 544.504 |
| 3 | 2029-11-10 | 7,369.088 | 966.512 | 8,335.600 | 807.040 | 11.800% | 983.601 | 159.992 | 823.608 | 197.666 | 625.942 |
| 4 | 2030-11-10 | 7,921.770 | 1,043.833 | 8,965.602 | 1,008.800 | 12.200% | 1,093.803 | 160.464 | 933.340 | 224.002 | 709.338 |
| 5 | 2031-11-10 | 8,436.685 | 1,122.120 | 9,558.805 | 1,210.560 | 12.500% | 1,194.851 | 160.413 | 1,034.438 | 248.265 | 786.173 |
| 6 | 2032-11-10 | 8,942.886 | 1,200.668 | 10,143.554 | 1,392.144 | 12.700% | 1,288.231 | 161.277 | 1,126.955 | 270.469 | 856.485 |
| 7 | 2033-11-10 | 9,434.745 | 1,278.712 | 10,713.456 | 1,559.201 | 12.900% | 1,382.036 | 166.728 | 1,215.308 | 291.674 | 923.634 |
| 8 | 2034-11-10 | 9,906.482 | 1,355.435 | 11,261.916 | 1,715.121 | 13.000% | 1,464.049 | 173.958 | 1,290.091 | 309.622 | 980.469 |
| 9 | 2035-11-10 | 10,352.273 | 1,423.206 | 11,775.480 | 1,852.331 | 13.000% | 1,530.812 | 182.935 | 1,347.878 | 323.491 | 1,024.387 |
| 10 | 2036-11-10 | 10,766.364 | 1,480.135 | 12,246.499 | 1,963.471 | 13.000% | 1,592.045 | 193.719 | 1,398.326 | 335.598 | 1,062.728 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 470.585 | 213.178 | 127.907 | 133.744 | 106.589 | 73.954 | 389.477 | 5.481% |
| 2 | 544.504 | 223.707 | 138.852 | 39.353 | 77.140 | 15.090 | 527.955 | 6.844% |
| 3 | 625.942 | 233.397 | 150.041 | 24.144 | 75.020 | 7.540 | 617.673 | 7.410% |
| 4 | 709.338 | 242.071 | 161.381 | 7.267 | 71.725 | (0.810) | 710.227 | 7.922% |
| 5 | 786.173 | 248.529 | 172.058 | 28.984 | 76.470 | 13.824 | 771.012 | 8.066% |
| 6 | 856.485 | 258.661 | 202.871 | 116.950 | 121.723 | 87.223 | 760.825 | 7.501% |
| 7 | 923.634 | 267.836 | 235.696 | 113.980 | 160.702 | 115.676 | 796.768 | 7.437% |
| 8 | 980.469 | 281.548 | 259.024 | 109.692 | 213.976 | 143.626 | 822.951 | 7.307% |
| 9 | 1,024.387 | 294.387 | 282.612 | 102.713 | 270.836 | 172.542 | 835.156 | 7.092% |
| 10 | 1,062.728 | 306.162 | 306.162 | 94.204 | 318.409 | 196.789 | 846.904 | 6.915% |

### Operating balance sheet and discounting

Operating cash is $100 million in every period.

| P | Operating NWC | Long capital | Invested capital | Debt | Adjusted EBITDA proxy | Net debt/EBITDA | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,812.013 | 3,423.716 | 5,335.729 | 2,544.787 | 1,001.937 | 2.440× | 1.094 | 356.045 |
| 2 | 1,851.366 | 3,416.002 | 5,367.368 | 2,559.877 | 1,118.533 | 2.199× | 1.197 | 441.206 |
| 3 | 1,875.510 | 3,407.666 | 5,383.176 | 2,567.416 | 1,242.004 | 1.987× | 1.309 | 471.874 |
| 4 | 1,882.776 | 3,398.701 | 5,381.477 | 2,566.606 | 1,362.772 | 1.810× | 1.432 | 496.006 |
| 5 | 1,911.761 | 3,398.701 | 5,410.462 | 2,580.430 | 1,472.056 | 1.685× | 1.566 | 492.236 |
| 6 | 2,028.711 | 3,464.634 | 5,593.345 | 2,667.653 | 1,577.323 | 1.628× | 1.713 | 444.037 |
| 7 | 2,142.691 | 3,593.195 | 5,835.886 | 2,783.329 | 1,682.013 | 1.595× | 1.874 | 425.098 |
| 8 | 2,252.383 | 3,784.648 | 6,137.031 | 2,926.955 | 1,779.383 | 1.589× | 2.050 | 401.377 |
| 9 | 2,355.096 | 4,043.708 | 6,498.804 | 3,099.497 | 1,860.526 | 1.612× | 2.243 | 372.365 |
| 10 | 2,449.300 | 4,362.117 | 6,911.417 | 3,296.285 | 1,934.947 | 1.652× | 2.453 | 345.190 |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal revenue | 12,613.894 |
| Terminal operating margin | 13.000% |
| Terminal D&A / capex | 315.347 / 315.347 |
| Terminal WC investment | 73.479 |
| Terminal other reinvestment | 327.961 |
| Terminal net investment / net borrowing | 401.440 / 191.460 |
| Terminal owner cash | 879.699 |
| `g` / reinvestment rate | 3.000% / 32.212% |
| Implied RONIC, flow / balance-sheet | 9.313% / 9.042% |
| Terminal value at P10 | 13,766.810 |
| PV P1–P10 owner cash | 4,245.433 |
| PV terminal value | 5,611.218 |
| Excess assets | 91.329 |
| Equity value | 9,947.980 |
| **Per share** | **$30.283** |
| No-net-borrowing value | $26.156 |
| `r−100 bp` / `r+100 bp` | $36.056 / $26.076 |
| Hold P5 growth and operating/reinvestment ratios | $35.330 |

## O2 — Mixed-fleet carry

Mature and mid-life platforms carry the portfolio while LEAP and repair content increase gradually. The representative value is **$20.524 per share**, or **$18.214 with net borrowing set to zero**.

### Operating schedule

| P | End date | ES revenue | CRS revenue | Total | LEAP within ES | Op. margin | Op. income | Interest | Pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 6,116.015 | 804.182 | 6,920.197 | 420.000 | 10.300% | 712.780 | 148.250 | 564.530 | 135.487 | 429.043 |
| 2 | 2028-11-10 | 6,452.396 | 852.433 | 7,304.829 | 512.400 | 10.500% | 767.007 | 153.838 | 613.169 | 147.161 | 466.009 |
| 3 | 2029-11-10 | 6,775.016 | 899.316 | 7,674.333 | 604.632 | 10.700% | 821.154 | 159.186 | 661.967 | 158.872 | 503.095 |
| 4 | 2030-11-10 | 7,079.892 | 944.282 | 8,024.174 | 695.327 | 10.800% | 866.611 | 160.737 | 705.874 | 169.410 | 536.464 |
| 5 | 2031-11-10 | 7,363.087 | 986.775 | 8,349.862 | 778.766 | 10.900% | 910.135 | 162.148 | 747.987 | 179.517 | 568.470 |
| 6 | 2032-11-10 | 7,620.795 | 1,026.246 | 8,647.041 | 856.643 | 11.000% | 951.175 | 163.655 | 787.519 | 189.005 | 598.515 |
| 7 | 2033-11-10 | 7,887.523 | 1,062.165 | 8,949.688 | 925.174 | 11.000% | 984.466 | 166.684 | 817.782 | 196.268 | 621.514 |
| 8 | 2034-11-10 | 8,143.868 | 1,096.685 | 9,240.553 | 980.684 | 11.100% | 1,025.701 | 170.716 | 854.985 | 205.196 | 649.789 |
| 9 | 2035-11-10 | 8,388.184 | 1,129.586 | 9,517.769 | 1,029.719 | 11.200% | 1,065.990 | 175.689 | 890.301 | 213.672 | 676.629 |
| 10 | 2036-11-10 | 8,639.829 | 1,163.473 | 9,803.302 | 1,070.907 | 11.200% | 1,097.970 | 181.644 | 916.326 | 219.918 | 696.407 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 429.043 | 207.606 | 110.723 | 120.982 | 83.042 | 51.100 | 373.001 | 5.390% |
| 2 | 466.009 | 215.492 | 116.877 | 63.480 | 87.658 | 25.050 | 438.536 | 6.003% |
| 3 | 503.095 | 222.556 | 126.626 | 55.852 | 92.092 | 24.807 | 475.888 | 6.201% |
| 4 | 536.464 | 228.689 | 132.399 | 47.340 | 96.290 | 22.578 | 511.702 | 6.377% |
| 5 | 568.470 | 233.796 | 141.948 | 38.044 | 104.373 | 24.118 | 542.019 | 6.491% |
| 6 | 598.515 | 237.794 | 155.647 | 71.323 | 112.412 | 48.451 | 545.377 | 6.307% |
| 7 | 621.514 | 241.642 | 178.994 | 72.635 | 125.296 | 64.521 | 550.752 | 6.154% |
| 8 | 649.789 | 244.875 | 203.292 | 69.808 | 138.608 | 79.568 | 562.524 | 6.088% |
| 9 | 676.629 | 247.462 | 228.426 | 66.532 | 152.284 | 95.282 | 572.130 | 6.011% |
| 10 | 696.407 | 249.984 | 249.984 | 68.528 | 166.656 | 112.167 | 573.391 | 5.849% |

### Operating balance sheet and discounting

| P | Operating NWC | Long capital | Invested capital | Debt | Adjusted EBITDA proxy | Net debt/EBITDA | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,799.251 | 3,388.558 | 5,287.809 | 2,521.933 | 941.147 | 2.573× | 1.094 | 340.982 |
| 2 | 1,862.731 | 3,377.600 | 5,340.332 | 2,546.982 | 1,004.414 | 2.436× | 1.197 | 366.479 |
| 3 | 1,918.583 | 3,373.763 | 5,392.346 | 2,571.790 | 1,066.732 | 2.317× | 1.309 | 363.556 |
| 4 | 1,965.923 | 3,373.763 | 5,439.686 | 2,594.368 | 1,119.372 | 2.228× | 1.432 | 357.361 |
| 5 | 2,003.967 | 3,386.288 | 5,490.255 | 2,618.486 | 1,168.981 | 2.154× | 1.566 | 346.040 |
| 6 | 2,075.290 | 3,416.553 | 5,591.843 | 2,666.936 | 1,214.909 | 2.113× | 1.713 | 318.296 |
| 7 | 2,147.925 | 3,479.200 | 5,727.126 | 2,731.457 | 1,252.956 | 2.100× | 1.874 | 293.841 |
| 8 | 2,217.733 | 3,576.226 | 5,893.959 | 2,811.026 | 1,298.298 | 2.088× | 2.050 | 274.359 |
| 9 | 2,284.265 | 3,709.475 | 6,093.740 | 2,906.308 | 1,342.005 | 2.091× | 2.243 | 255.092 |
| 10 | 2,352.793 | 3,876.131 | 6,328.924 | 3,018.475 | 1,377.364 | 2.119× | 2.453 | 233.708 |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal revenue | 10,048.385 |
| Terminal operating margin | 11.200% |
| Terminal D&A / capex | 256.234 / 256.234 |
| Terminal WC investment | 58.820 |
| Terminal other reinvestment | 170.823 |
| Terminal net investment / net borrowing | 229.642 / 109.524 |
| Terminal owner cash | 591.823 |
| `g` / reinvestment rate | 2.500% / 26.849% |
| Implied RONIC, flow / balance-sheet | 9.311% / 9.084% |
| Terminal value at P10 | 8,589.590 |
| PV P1–P10 owner cash | 3,149.717 |
| PV terminal value | 3,501.033 |
| Excess assets | 91.329 |
| Equity value | 6,742.078 |
| **Per share** | **$20.524** |
| No-net-borrowing value | $18.214 |
| `r−100 bp` / `r+100 bp` | $23.997 / $17.930 |
| Hold P5 growth and operating/reinvestment ratios | $22.528 |

## O3 — OEM squeeze

A qualifying OEM/licence economic event occurs in P4. Margins compress before resizing restores modest cash generation, but leverage remains above three times. Value is **$8.132 per share**, or **$7.350 with net borrowing set to zero**.

### Operating schedule

| P | End date | ES revenue | CRS revenue | Total | LEAP within ES | Op. margin | Op. income | Interest | Pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 5,968.008 | 771.530 | 6,739.538 | 350.000 | 8.800% | 593.079 | 154.427 | 438.652 | 105.277 | 333.376 |
| 2 | 2028-11-10 | 5,968.008 | 771.530 | 6,739.538 | 392.000 | 8.000% | 539.163 | 164.361 | 374.802 | 89.952 | 284.850 |
| 3 | 2029-11-10 | 5,848.648 | 763.815 | 6,612.463 | 411.600 | 6.500% | 429.810 | 178.579 | 251.231 | 60.295 | 190.935 |
| 4 | 2030-11-10 | 5,731.675 | 756.177 | 6,487.851 | 411.600 | 5.500% | 356.832 | 191.363 | 165.469 | 39.713 | 125.756 |
| 5 | 2031-11-10 | 5,731.675 | 756.177 | 6,487.851 | 391.020 | 5.500% | 356.832 | 203.732 | 153.100 | 36.744 | 116.356 |
| 6 | 2032-11-10 | 5,788.991 | 763.739 | 6,552.730 | 371.469 | 6.000% | 393.164 | 202.123 | 191.041 | 45.850 | 145.191 |
| 7 | 2033-11-10 | 5,875.826 | 775.195 | 6,651.021 | 371.469 | 6.500% | 432.316 | 187.843 | 244.474 | 58.674 | 185.800 |
| 8 | 2034-11-10 | 5,993.343 | 790.699 | 6,784.041 | 378.898 | 7.000% | 474.883 | 180.859 | 294.024 | 70.566 | 223.458 |
| 9 | 2035-11-10 | 6,143.176 | 810.466 | 6,953.642 | 386.476 | 7.300% | 507.616 | 174.778 | 332.838 | 79.881 | 252.957 |
| 10 | 2036-11-10 | 6,327.472 | 834.780 | 7,162.252 | 394.206 | 7.500% | 537.169 | 176.159 | 361.009 | 86.642 | 274.367 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC investment | −Other reinvestment | +Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 333.376 | 202.186 | 94.354 | 141.406 | 87.614 | 57.798 | 269.987 | 4.006% |
| 2 | 284.850 | 202.186 | 94.354 | 67.395 | 87.614 | 22.500 | 260.173 | 3.860% |
| 3 | 190.935 | 195.068 | 85.962 | 30.543 | 79.350 | 0.376 | 190.524 | 2.881% |
| 4 | 125.756 | 188.148 | 77.854 | 28.741 | 71.366 | (4.858) | 131.084 | 2.020% |
| 5 | 116.356 | 184.904 | 77.854 | 0.000 | 64.879 | (20.113) | 138.414 | 2.133% |
| 6 | 145.191 | 183.476 | 85.185 | (13.300) | 65.527 | (21.969) | 169.285 | 2.583% |
| 7 | 185.800 | 182.903 | 93.114 | (4.259) | 73.161 | (9.962) | 196.725 | 2.958% |
| 8 | 223.458 | 183.169 | 101.761 | 4.656 | 81.408 | 2.220 | 221.023 | 3.258% |
| 9 | 252.957 | 184.272 | 114.735 | 13.568 | 97.351 | 19.737 | 231.311 | 3.326% |
| 10 | 274.367 | 186.219 | 126.772 | 58.411 | 107.434 | 50.745 | 218.714 | 3.054% |

### Operating balance sheet and discounting

| P | Operating NWC | Long capital | Invested capital | Debt | Adjusted EBITDA proxy | Net debt/EBITDA | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,819.675 | 3,382.179 | 5,301.855 | 2,528.631 | 815.484 | 2.978× | 1.094 | 246.811 |
| 2 | 1,887.071 | 3,361.961 | 5,349.031 | 2,551.132 | 761.568 | 3.219× | 1.197 | 217.424 |
| 3 | 1,917.614 | 3,332.205 | 5,349.819 | 2,551.507 | 643.393 | 3.810× | 1.309 | 145.551 |
| 4 | 1,946.355 | 3,293.278 | 5,339.633 | 2,546.649 | 561.199 | 4.360× | 1.432 | 91.546 |
| 5 | 1,946.355 | 3,251.107 | 5,297.462 | 2,526.536 | 557.955 | 4.349× | 1.566 | 88.367 |
| 6 | 1,933.055 | 3,218.343 | 5,251.398 | 2,504.567 | 593.022 | 4.055× | 1.713 | 98.799 |
| 7 | 1,928.796 | 3,201.715 | 5,230.511 | 2,494.605 | 631.847 | 3.790× | 1.874 | 104.958 |
| 8 | 1,933.452 | 3,201.715 | 5,235.167 | 2,496.826 | 675.012 | 3.551× | 2.050 | 107.799 |
| 9 | 1,947.020 | 3,229.530 | 5,276.550 | 2,516.563 | 709.272 | 3.407× | 2.243 | 103.133 |
| 10 | 2,005.430 | 3,277.517 | 5,382.947 | 2,567.307 | 741.293 | 3.328× | 2.453 | 89.146 |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Terminal revenue | 7,305.497 |
| Terminal operating margin | 7.500% |
| Terminal D&A / capex | 189.943 / 129.307 |
| Terminal WC investment | 40.109 |
| Terminal other reinvestment | 109.582 |
| Terminal net investment / net borrowing | 89.055 / 42.474 |
| Terminal owner cash | 233.251 |
| `g` / reinvestment rate | 2.000% / 21.386% |
| Implied RONIC, flow / balance-sheet | 9.352% / 9.168% |
| Terminal value at P10 | 3,156.301 |
| PV P1–P10 owner cash | 1,293.535 |
| PV terminal value | 1,286.477 |
| Excess assets | 91.329 |
| Equity value | 2,671.342 |
| **Per share** | **$8.132** |
| No-net-borrowing value | $7.350 |
| `r−100 bp` / `r+100 bp` | $9.352 / $7.206 |
| Hold P5 growth and operating/reinvestment ratios | $5.947 |

## O4 — Creditor control

The operating schedule ends with default/creditor control in P3. No going-concern terminal value is used. Common value is determined by the recovery mechanism and is **$0**, both under policy borrowing and with net borrowing set to zero.

### Pre-event operating path

| P | End date | Revenue | LEAP | Op. margin | Op. income | Interest | Pretax | Tax | Net income | Owner cash | Net debt/EBITDA |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 6,025.172 | 300.000 | 7.000% | 421.762 | 172.958 | 248.804 | 49.761 | 199.043 | 210.209 | 3.822× |
| 2 | 2028-11-10 | 5,281.496 | 270.000 | 3.000% | 158.445 | 196.852 | (38.407) | 0.000 | (38.407) | 20.784 | 7.044× |
| 3 | 2029-11-10 | 4,460.010 | 202.500 | (2.000%) | (89.200) | 240.668 | (329.868) | 0.000 | (329.868) | (243.322) | 45.409× |

The owner-cash figures are operating diagnostics, not assumed distributions to common. Repurchases and dividends stop; remaining liquidity is retained and consumed in the creditor process.

### Recovery

| Recovery item | Amount |
|---|---:|
| Cash, 100% | 191.329 |
| Receivables, 60% | 547.662 |
| Contract assets, 35% | 467.455 |
| Inventory, 30% | 225.815 |
| PP&E, 50% | 302.460 |
| Identifiable intangibles, 10% | 124.952 |
| Goodwill | 0.000 |
| **Gross recovery assets** | **1,859.673** |
| Debt carrying amount | (2,470.833) |
| Operating-lease claims | (247.099) |
| Restructuring cost judgment | (100.000) |
| **Unfloored common recovery** | **(958.259)** |
| Unfloored per share | (2.917) |
| **Reported per share after zero floor** | **$0.000** |

This is an optimistic upper bound because accounts payable, accrued compensation, contract liabilities, tax claims and several other liabilities are not deducted, while debt is included at carrying amount rather than the higher gross principal.

## Partition-rule tests

Flags are 1 for pass/occurrence and 0 for failure/non-occurrence:

- `D`: default/creditor-control condition.
- `E`: qualifying OEM/licence/customer/supplier event.
- `R`: four-period owner-cash margin below 2% and ending leverage above 3×.
- `A2`: program accretive for two consecutive reporting years.
- `4Y OCM`: rolling four-period owner-cash margin, tested from P5.
- `C25`: cumulative P2–P5 owner-cash margin, held after P5.
- `NB25`: cumulative P2–P5 net borrowing.
- `A610`: cumulative average P6–P10 owner-cash margin.

### O1 tests

| P | D | E | 4Y OCM | Leverage | R | LEAP | A2 | C25 | NB25 | A610 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | — | 2.44× | 0 | 485.0 | 0 | — | — | — |
| 2 | 0 | 0 | — | 2.20× | 0 | 630.5 | 0 | 6.84% | 15.1 | — |
| 3 | 0 | 0 | — | 1.99× | 0 | 807.0 | 0 | 7.14% | 22.6 | — |
| 4 | 0 | 0 | — | 1.81× | 0 | 1,008.8 | 0 | 7.42% | 21.8 | — |
| 5 | 0 | 0 | 7.60% | 1.69× | 0 | 1,210.6 | 1 | 7.60% | 35.6 | — |
| 6 | 0 | 0 | 7.73% | 1.63× | 0 | 1,392.1 | 1 | 7.60% | 35.6 | 7.50% |
| 7 | 0 | 0 | 7.72% | 1.60× | 0 | 1,559.2 | 1 | 7.60% | 35.6 | 7.47% |
| 8 | 0 | 0 | 7.56% | 1.59× | 0 | 1,715.1 | 1 | 7.60% | 35.6 | 7.41% |
| 9 | 0 | 0 | 7.33% | 1.61× | 0 | 1,852.3 | 1 | 7.60% | 35.6 | 7.33% |
| 10 | 0 | 0 | 7.18% | 1.65× | 0 | 1,963.5 | 1 | 7.60% | 35.6 | 7.24% |

O1 gate flags at the relevant deadlines are: LEAP by P4 `1`; two-year accretion by P5 `1`; P2–P5 cash margin `1`; P2–P5 net borrowing `0`; P5 leverage `1`; P6–P10 cash margin `1`; no later O3 event `1`. Final all-tests flag `0`; mechanical assignment **O2**.

### O2 tests

| P | D | E | 4Y OCM | Leverage | R | LEAP | A2 | C25 | NB25 | A610 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | — | 2.57× | 0 | 420.0 | 0 | — | — | — |
| 2 | 0 | 0 | — | 2.44× | 0 | 512.4 | 0 | 6.00% | 25.0 | — |
| 3 | 0 | 0 | — | 2.32× | 0 | 604.6 | 0 | 6.10% | 49.9 | — |
| 4 | 0 | 0 | — | 2.23× | 0 | 695.3 | 0 | 6.20% | 72.4 | — |
| 5 | 0 | 0 | 6.28% | 2.15× | 0 | 778.8 | 0 | 6.28% | 96.6 | — |
| 6 | 0 | 0 | 6.35% | 2.11× | 0 | 856.6 | 0 | 6.28% | 96.6 | 6.31% |
| 7 | 0 | 0 | 6.33% | 2.10× | 0 | 925.2 | 0 | 6.28% | 96.6 | 6.23% |
| 8 | 0 | 0 | 6.25% | 2.09× | 0 | 980.7 | 0 | 6.28% | 96.6 | 6.18% |
| 9 | 0 | 0 | 6.14% | 2.09× | 0 | 1,029.7 | 1 | 6.28% | 96.6 | 6.14% |
| 10 | 0 | 0 | 6.02% | 2.12× | 0 | 1,070.9 | 1 | 6.28% | 96.6 | 6.08% |

O2 fails LEAP-by-P4, two-year-accretion-by-P5 and cumulative-net-borrowing gates. It is assigned **O2**, the solvent residual.

### O3 tests

| P | D | E | 4Y OCM | Leverage | R | LEAP | A2 | C25 | NB25 | A610 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | — | 2.98× | 0 | 350.0 | 0 | — | — | — |
| 2 | 0 | 0 | — | 3.22× | 0 | 392.0 | 0 | 3.86% | 22.5 | — |
| 3 | 0 | 0 | — | 3.81× | 0 | 411.6 | 0 | 3.38% | 22.9 | — |
| 4 | 0 | 1 | — | 4.36× | 0 | 411.6 | 0 | 2.93% | 18.0 | — |
| 5 | 0 | 1 | 2.74% | 4.35× | 0 | 391.0 | 0 | 2.74% | (2.1) | — |
| 6 | 0 | 1 | 2.41% | 4.05× | 0 | 371.5 | 0 | 2.74% | (2.1) | 2.58% |
| 7 | 0 | 1 | 2.43% | 3.79× | 0 | 371.5 | 0 | 2.74% | (2.1) | 2.77% |
| 8 | 0 | 1 | 2.74% | 3.55× | 0 | 378.9 | 0 | 2.74% | (2.1) | 2.94% |
| 9 | 0 | 1 | 3.04% | 3.41× | 0 | 386.5 | 0 | 2.74% | (2.1) | 3.04% |
| 10 | 0 | 1 | 3.15% | 3.33× | 0 | 394.2 | 0 | 2.74% | (2.1) | 3.04% |

The direct event test assigns the future to **O3** from P4. The alternative rolling economic conjunction does not pass because the four-period margin remains above 2%.

### O4 tests

| P | Default flag | Revenue | Owner-cash margin | Leverage | Assignment |
|---:|---:|---:|---:|---:|---|
| 1 | 0 | 6,025.172 | 3.489% | 3.82× | Not yet resolved |
| 2 | 0 | 5,281.496 | 0.394% | 7.04× | Not yet resolved |
| 3 | 1 | 4,460.010 | (5.456%) | 45.41× | O4 |
| 4 | 1 | — | — | Not meaningful | O4 |
| 5 | 1 | — | — | Not meaningful | O4 |
| 6 | 1 | — | — | Not meaningful | O4 |
| 7 | 1 | — | — | Not meaningful | O4 |
| 8 | 1 | — | — | Not meaningful | O4 |
| 9 | 1 | — | — | Not meaningful | O4 |
| 10 | 1 | — | — | Not meaningful | O4 |

## Justifications and limitations

### Period 1 deviations

- O1 revenue is 7.911% above FY2026 guidance midpoint and 14.064% above the Q3 annualized run rate. P1 is mostly calendar 2027 rather than FY2026 and assumes the favorable LEAP/ES ramp supported by current authorization, profitability milestones and visit growth. [S7, S9–S11]
- O2 revenue is 5.090% above guidance midpoint and 11.082% above the run rate. It assumes the guided Q4 portion plus 6% segment growth, supported by mature-fleet demand and management’s visibility, without assuming O1’s platform economics.
- O3 revenue is 2.347% above guidance midpoint because the P1 period advances into 2027; its 8.8% margin is 14.906% below the Q3 run rate and capex is 21.372% lower. The path assumes OEM/supplier value capture begins before the qualifying P4 event and management responds by slowing discretionary capacity spending.
- O4 margin is 32.312% below the Q3 rate; capex is 49.790% lower, D&A 15.832% lower, and tax rate 13.147% lower. These follow the outcome’s rapid volume contraction, emergency capex cuts and declining taxable income.
- No signed contract provides quantified annual revenue against which to test a greater-than-10% variance. Avolon is explicitly non-exclusive, T56 is an IDIQ ceiling rather than guaranteed revenue, and Air Corsica’s volume and price are undisclosed. [S12]

### Post-balance-sheet cash and the ASR

The latest filed balance sheet is September 30, 2026. P1 excludes October 1–November 10 revenue and cash flow because that interval precedes the valuation date. No intervening filed balance sheet establishes the actual cash, working-capital or debt movement, so September 30 balances are carried unchanged to November 11 as a labeled approximation.

The announced $350 million ASR was not completed by the latest filing. Shares and excess cash therefore remain at the research-stage amounts. The policy financing formula also replaces the weigh stage’s approximate $250 million ASR borrowing judgment: acquisitions, dividends and repurchases are not separate forecast items, and shares receive no buyback accretion. This policy/model difference is the reason O1’s $35.643 million P2–P5 net borrowing conflicts with its partition rule.

### Margin, working capital and reinvestment

The model uses GAAP operating margins, not Management EBITDA margins. Material was approximately 68% of Q3 cost of revenue, contract assets were $1,335.587 million, and the four largest OEM suppliers accounted for a substantial majority of parts purchases. These facts prevent demand growth from being treated as automatic owner-cash growth. [S3, Note 19; S4, supplier risks]

The model reduces NWC/revenue in O1 and O2 only gradually. O3 initially increases it to 30%, reflecting weaker collections, contract-asset conversion and supplier economics. The company does not publish contract-asset aging, platform repair yields or platform-level invested capital; those omissions remain material limitations.

### Financing

The term loan bears roughly SOFR plus 2.0%, the revolver roughly SOFR plus 1.5%, and the 2026 weighted rate was approximately 5.7%. The $1.5 billion interest cap expired December 31, 2026. O1/O2 therefore refinance at 6.0%–6.25%; O3’s 6.25%–8% path reflects reduced access but continued solvency; O4 assumes refinancing failure. [S3, Note 8 and market-risk disclosure]

Owners fund any shortfall at `r` with no share issuance. In the solvent paths modeled owner cash remains positive; O4’s P3 deficit is part of the creditor mechanism.

### Terminal economics and moats

P10 growth is approximately 4.0% in O1, 3.0% in O2 and 3.0% in O3, within one percentage point of the respective terminal growth rates. Margins and reinvestment ratios have also completed their P6–P10 fades.

Research identified only current aviation certifications/ODA/STC authority as a structural moat. Platform authorizations were outcome-dependent, and network effects, brand premium, universal switching costs and permanent cost advantages were not demonstrated. Consequently, no outcome receives perpetual marginal returns above `r`. Terminal reinvestment was increased until flow and balance-sheet RONIC were at or below 9.39%:

| Outcome | Terminal `g` | Reinvestment rate | Flow RONIC | Balance-sheet RONIC | `r` |
|---|---:|---:|---:|---:|---:|
| O1 | 3.000% | 32.212% | 9.313% | 9.042% | 9.390% |
| O2 | 2.500% | 26.849% | 9.311% | 9.084% | 9.390% |
| O3 | 2.000% | 21.386% | 9.352% | 9.168% | 9.390% |

The P5-ratio sensitivity shows the cost of that fade. O3’s sensitivity is lower than its main value because holding P5 conditions also eliminates its modeled P6–P10 margin and revenue recovery.

### Unresolved limitations

- Platform-level revenue, shop visits, price, contribution margin, repair yield and invested capital are undisclosed.
- The $180 million licence’s term, platform, royalty and renewal economics remain undisclosed.
- The modeled adjusted-EBITDA partition measure equals operating income plus D&A and forecast SBC; it does not assume unidentified future company addbacks.
- Actual October 1–November 10 balance-sheet movements are unavailable.
- O4 recovery timing and future liquidation balance sheet cannot be established. The zero result is supported by a latest-balance-sheet upper bound rather than a precise future recovery estimate.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 0.33 → 0.33 | Not modeled → $30.283 |
| M2 | O2 | 0.47 → 0.47 | Not modeled → $20.524 |
| M3 | O3 | 0.17 → 0.17 | Not modeled → $8.132 |
| M4 | O4 | 0.03 → 0.03 | Not modeled → $0.000 |
| M5 | Weighted | 1.00 → 1.00 | Not modeled → $21.022 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 0.33 | **$30.283** |
| O2 | Mixed-fleet carry | 0.47 | **$20.524** |
| O3 | OEM squeeze | 0.17 | **$8.132** |
| O4 | Creditor control | 0.03 | **$0.000** |
| **Weighted** | **Scenario value** | **1.00** | **$21.022** |