Constants — `r = 0.0515 + 0.0441 = 0.0956` using the U.S. Treasury’s 5.15% nominal 10-year par yield observed November 13, 2026 ([Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) and Damodaran’s 4.41% monthly implied U.S. ERP, trailing 12 months with adjusted payout, dated November 1, 2026 ([Damodaran ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 14, 2026; 173.1m diluted shares; $76.681m excess assets; `L = $588.50036m debt / $1,317.37636m operating invested capital = 0.4467215124461471`; schedules in US$ millions except tonnes, $/tonne, ratios and per-share amounts.

# Lithium Argentina AG — Model stage

## Result

The probability-weighted scenario value is **$4.75 per diluted share D**. Outcome values range from $0 in operating impairment and restructuring to $9.49 in Dual Buildout.

| Outcome | Probability | Per-share value | Net borrowing set to zero | `r − 100 bp` | `r + 100 bp` | Year-8 ratios held in terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 Steady Harvest | 18% | **$2.46** | $2.86 | $2.74 | $2.25 | $2.89 |
| O2 Modular Growth | 27% | **$3.63** | $3.58 | $4.15 | $3.23 | $4.31 |
| O3 Cauchari Buildout | 14% | **$6.55** | $5.01 | $7.83 | $5.58 | $8.10 |
| O4 PPG First | 13% | **$5.41** | $4.36 | $6.48 | $4.60 | $6.68 |
| O5 Dual Buildout | 18% | **$9.49** | $6.51 | $11.57 | $7.93 | $11.95 |
| O6 Operating Impairment | 8% | **$0.00** | $0.58 | $0.00 | $0.00 | $0.00 |
| O7 Financial Restructuring | 2% | **$0.00** | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **100%** | **$4.75** |  |  |  |  |

“Net borrowing set to zero” mechanically removes the net-borrowing term while holding the modeled income, investment and interest schedules fixed. It is not an enterprise-value or all-equity revaluation.

No outcome or probability changed. The valuation results were not used to revise the probability distribution.

## Model basis

### Economic consolidation

LAR reports no consolidated revenue because Minera Exar is equity-accounted and LAR acts as an agent for its 49% offtake. The schedules therefore use an economic consolidation:

- Cauchari revenue, costs, income and D&A are attributed at LAR’s 44.8% equity interest.
- Cauchari capex is attributed at the contractual 49% construction-funding share.
- PPG revenue, costs, income and capex are attributed at 33%.
- Parent operating expenses, SBC and parent interest are then deducted.
- LAR’s share of Exar Capital interest is eliminated economically instead of being counted once as project expense and again as parent income.
- Project cash and debt remain inside the operating valuation and are not separately added or deducted.

The 2026 filing confirms the 44.8% Minera Exar interest, 49% funding/offtake allocation and 33% PPG interest. [SEC, September 2026 interim statements, Notes 7–8](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

### Financing share

The balance-sheet leverage calculation is:

- Parent debt at September 30: $428.309m carrying amount **SF**.
- LAR’s 44.8% share of Minera Exar third-party debt: `357.570 × 44.8% = $160.19136m D`.
- Total debt: `$588.50036m D`.
- Common book equity: $805.557m **SF**.
- Less excess assets: $76.681m **D/J**.
- Operating invested capital: `588.50036 + 805.557 − 76.681 = $1,317.37636m D`.
- `L = 588.50036 / 1,317.37636 = 44.6721512446% D`.

The October note repurchase is reflected in the valuation-date opening debt of $398.941m: $238.750m of parent face debt plus $160.191m of attributable project debt. Period 1 includes the disclosed intention to repay the remaining $58.750m January 2027 notes. The $180m GFL note is refinanced at its 2032 maturity because eliminating it without replacement would contradict the continuing operating paths. [SEC, September 2026 interim statements, Note 13 and subsequent events](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

Each period’s investment borrowing otherwise equals:

`44.6721512446% × (capex − D&A + working-capital investment + other reinvestment)`.

The company has disclosed project facilities and plans to combine retained project cash with debt, but it has not established a committed lender share materially different from observed leverage. The model therefore does not use the 50% and 70% illustrative financing assumptions from the weigh-stage sizing.

### Cash after September 30

The October repurchase and subsequent $13.692m Exar Capital receipt are incorporated in research’s $126.681m known pro forma cash. After a $50m operating minimum, $76.681m enters every going-concern outcome as an excess asset. Interest on that cash is excluded from forecast income.

Ordinary operating cash generated or spent between September 30 and November 14 is unavailable and is not invented. Forecast receipts begin November 15, 2026. The January note repayment appears in period-1 net borrowing rather than being deducted again from excess assets.

## Assumption register

| ID | Definition | Value and period | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| A1 | Common equity hurdle | 9.56% throughout | All | 5.15% Treasury plus 4.41% ERP; sources in constants line | Rate sensitivity ±100 bp shown |
| A2 | Terminal growth | 2.0% nominal | O1–O5 | September 2026 FOMC median longer-run PCE inflation is 2.0%. [Federal Reserve, September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) | Commodity prices need not track inflation in any single year |
| A3 | Realized lithium price | $16,800/t P1, $15,800 P2, $15,500 P3, then +2% annually | O1–O5 | Q3 realized price was $17,580/t; Stage 2 study publishes $16k/$18k sensitivities. [Q3 release](https://investors.lithium-argentina.com/news-releases/news-release-details/lithium-argentina-reports-third-quarter-2026-results); [Stage 2 report](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) | J; no company price guidance. O6 uses a 10% operational/quality discount and O7 a 15% discount |
| A4 | Stage 1 volume | 39kt P1, 40kt thereafter | O1–O5 | 35–40kt 2026 guidance; Q3 annualized production 38.2kt; approximately 95% of design capacity | P1 is 4% above FY2026 guidance midpoint because it covers mostly 2027 and remains near the observed run rate |
| A5 | Stage 1 C2 cost | $6,800/t P1, +2% annually | O1–O5 | Q3 C2 cost was $6,734/t. [Q3 MD&A, operating costs](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) | FX, energy and reagent sensitivity remain material |
| A6 | Module timing and cost | 2kt P2, 8kt P3, 10kt P4 onward; $5,500/t | O2 | Company targets 10kt and 2028 production, but capex is undisclosed and technology differs from full Stage 2. [Stage 2 announcement](https://investors.lithium-argentina.com/news-releases/news-release-details/lithium-argentina-announces-cauchari-olaroz-stage-2-scoping) | Initial capital is a mechanical 10/45 scale of the full study, not company guidance |
| A7 | Full Stage 2 | Production 10/25/40/45kt in P4–P7; attributable initial capex $496.701m | O3/O5 | $1.013676bn gross study capex; first production modeled in 2030; $5,006/t study opex. [Stage 2 report, pp. 43–44 and 511–519](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) | Class 4 −15%/+25%; model cost adds selling and royalty allowance to reach $5,500/t |
| A8 | PPG Stage 1 | 10/30/45/50kt in P6–P9; attributable initial capex $363m; $5,344/t cost | O4/O5 | 50kt Stage 1, approximately $1.1bn capex and $5,344/t operating cost. [Q3 presentation, slides 10–12](https://investors.lithium-argentina.com/static-files/c4bb01b2-7791-410d-b2fc-ed76ea2cf519) | Production is delayed from the technical report’s Q1 2029 case because financing and RIGI remained pending |
| A9 | D&A | Stage 1 $64m gross annually; Stage 2 $50m gross at full rate; PPG $55m gross at full rate | O1–O6 | Stage 1 derives from $47.7m for 9M 2026; Stage 2 and PPG are J based on capital scale and asset lives | Expansion D&A is not company guidance |
| A10 | Sustaining capital | Stage 1 $23.7m gross annually; Stage 2 $9.45m gross; PPG $0.35m before terminal fade | O1–O6 | Stage 1 technical-report ten-year average and Stage 2 $378m/40 years. PPG difference between reported operating cost and AISC | PPG sustaining disclosure is unusually small; terminal capital is therefore normalized separately |
| A11 | Working capital | 48% of revenue P1, 47% P2, 46% P3, 45% thereafter | O1–O6 | September Minera Exar operating current assets less operating current liabilities were $339.009m, 48.3% of annualized 9M sales **D** | Includes inventory, tax recoverables and other operating assets; future disclosure could separate them |
| A12 | Project tax | Stage 1 40% P1, 37.5% P2, 35% thereafter; Stage 2 and PPG 25% | O1–O6 | Minera Exar’s 9M effective rate was 42.4% D; RIGI studies use 25% for new projects | Actual cash tax, withholding and deferred tax may differ |
| A13 | Parent costs | $21m P1 cash overhead growing 2%; SBC $17.6m P1, $16.5m P2, $15.5m P3 then +2% | O1–O6 | 9M G&A and exploration were $15.393m; SBC was $13.183m. [SEC interim statements, Notes 14, 16–17](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) | SBC is not added back; constant diluted shares prevent buyback accretion |
| A14 | Interest | Project debt 5.5% initially, 6.0% through 2032 and 7.15% thereafter; parent 3.447% P1, 4% through GFL maturity and 7.15% thereafter | O1–O6 | Existing coupons are 1.75% and 4%; project bank facilities include SOFR-linked funding; maturity schedules are in Note 7/13 | Refinance rate is Treasury 5.15% plus 2% J |
| A15 | Terminal reinvestment | Owner reinvestment rate `g/r = 20.9205%`; RONIC 9.56% | O1–O5 | Model constraint | No terminal excess return is assumed |
| A16 | Impairment | 36/30/25/28kt volumes, higher costs and 10% quality/operating discount | O6 | Outcome’s observable impairment mechanism | Representative path J |
| A17 | Restructuring recovery | No pre-event common distributions and zero common recovery | O7 | Common is junior to parent and project creditor claims | J; later evidence of realizable residual assets could raise it |
| A18 | Shares and excess assets | 173.1m shares; $76.681m excess assets | All except excess assets unavailable to common in O7 | Research stage | Share count fixed; no buyback accretion |

All online model sources were retrieved November 14, 2026 between 22:49 and 23:02 CST. The calculations reproduce from [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/LAR/LAR-20261115T041719Z-5185/workings/03-model-dcf.ps1).

## Period 1

Period 1 covers November 15, 2026 through November 14, 2027. The Stage 1 volume comprises approximately 5.1kt for the remaining 47 days of 2026 and approximately 34kt for the first 318 days of 2027 **D/J**.

The comparable latest-quarter run rate is economically attributed to LAR:

- Revenue: `$184.4m × 4 × 44.8% = $330.4m`.
- EBITDA margin: approximately 49.9% after attributing project adjusted EBITDA and deducting quarterly parent G&A, exploration and SBC.
- Capex: approximately `$3m × 4 × 49% = $5.9m`.
- D&A: approximately $30.1m including parent depreciation.
- Tax: `$36.6m × 4 × 44.8% = $65.6m`.

| Outcome | Line | Company guidance | Latest-quarter annualized run rate | Outcome target/contract | Period 1 |
|---|---|---|---:|---|---:|
| O1 | Revenue | No revenue guidance; 35–40kt production | $330.4m | Stage 1 only | **$293.5m** |
| O1 | EBITDA margin | None | 49.9% | Stage 1 only | **46.4%** |
| O1 | Capex | $11.6m attributable sustaining average | $5.9m | No growth capex | **$12.1m** |
| O1 | D&A | None | $30.1m | None | **$29.0m** |
| O1 | Tax | None | $65.6m | None | **$54.9m** |
| O2 | Revenue | Same Stage 1 guidance | $330.4m | 10kt module targeted for 2028 | **$293.5m** |
| O2 | EBITDA margin | None | 49.9% | No P1 module production | **46.4%** |
| O2 | Capex | Module capex not disclosed | $5.9m | Engineering/initial module construction | **$28.7m** |
| O2 | D&A | None | $30.1m | No module depreciation until production | **$29.0m** |
| O2 | Tax | None | $65.6m | None | **$54.9m** |
| O3 | Revenue | Same Stage 1 guidance | $330.4m | Full 45kt first production study case in 2030 | **$293.5m** |
| O3 | EBITDA margin | None | 49.9% | No Stage 2 P1 production | **46.4%** |
| O3 | Capex | $1.014bn gross program | $5.9m | 5% of attributable initial capital | **$36.9m** |
| O3 | D&A | None | $30.1m | None | **$29.0m** |
| O3 | Tax | None | $65.6m | None | **$54.9m** |
| O4 | Revenue | Same Stage 1 guidance | $330.4m | PPG Stage 1 50kt | **$293.5m** |
| O4 | EBITDA margin | None | 49.9% | No P1 PPG production | **46.4%** |
| O4 | Capex | PPG gross program approximately $1.1bn | $5.9m | 3% of attributable PPG capital | **$23.0m** |
| O4 | D&A | None | $30.1m | None | **$29.0m** |
| O4 | Tax | None | $65.6m | None | **$54.9m** |
| O5 | Revenue | Same Stage 1 guidance | $330.4m | Both development programs | **$293.5m** |
| O5 | EBITDA margin | None | 49.9% | No P1 new production | **46.4%** |
| O5 | Capex | Combined disclosed gross programs | $5.9m | Stage 2 plus PPG construction | **$47.8m** |
| O5 | D&A | None | $30.1m | None | **$29.0m** |
| O5 | Tax | None | $65.6m | None | **$54.9m** |
| O6 | Revenue | Same production guidance, but outcome assumes impairment | $330.4m | 36kt and 10% discount | **$243.9m** |
| O6 | EBITDA margin | None | 49.9% | Higher cost/quality impairment | **34.6%** |
| O6 | Capex | No impaired-path guidance | $5.9m | Maintenance only | **$9.3m** |
| O6 | D&A | None | $30.1m | Existing plant | **$29.0m** |
| O6 | Tax | None | $65.6m | Lower taxable earnings | **$34.2m** |
| O7 | Revenue | Same guidance, but outcome assumes distress | $330.4m | 32kt and 15% discount | **$204.7m** |
| O7 | EBITDA margin | None | 49.9% | Pre-default deterioration | **21.6%** |
| O7 | Capex | None | $5.9m | Minimum maintenance | **$6.5m** |
| O7 | D&A | None | $30.1m | Impaired operation | **$24.4m** |
| O7 | Tax | None | $65.6m | Reduced taxable income | **$20.0m** |

The healthy-outcome revenue forecast is 11.2% below the Q3 run rate because Q3 shipments annualize above 40kt capacity and the modeled $16,800/t price is below Q3’s $17,580/t. Period-1 production is 4% above 2026 guidance’s midpoint because the period consists predominantly of 2027 and remains close to Q3’s observed 38.2kt annualized production.

Capex exceeds the latest-quarter rate because the quarter’s spending was below the technical report’s $23.7m gross sustaining average and because O2–O5 include their outcome-specific construction. O6 and O7 departures are caused by their expressly defined impairment and distress mechanisms.

## Period-1 owner-cash bridges

| Outcome | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 35.5 | 29.0 | (12.1) | +11.0 release | — | (71.2) | **(7.8)** |
| O2 | 35.5 | 29.0 | (28.7) | +11.0 release | — | (63.8) | **(17.0)** |
| O3 | 35.5 | 29.0 | (36.9) | +11.0 release | — | (60.1) | **(21.5)** |
| O4 | 35.5 | 29.0 | (23.0) | +11.0 release | — | (66.3) | **(13.8)** |
| O5 | 35.5 | 29.0 | (47.8) | +11.0 release | — | (55.3) | **(27.6)** |
| O6 | 4.4 | 29.0 | (9.3) | +34.8 release | — | (83.1) | **(24.2)** |
| O7 | (16.8) | 24.4 | (6.5) | +53.6 release | — | (58.8) | **(4.1) bridge; $0 common receipt** |

Negative net borrowing includes the planned $58.75m January note repayment. In O7, the working-capital realization and remaining liquidity stay behind creditor claims; no amount is treated as a common-shareholder receipt.

## Annual schedules

Volumes are 100%-project kilotonnes. Revenue is LAR-attributed economic revenue, not IFRS consolidated revenue. EBITDA margin includes parent cash overhead and SBC. Negative working capital is a release. “Other” is capitalized construction interest. Ending operating cash is held at $50m; operating equity is invested capital less debt.

### O1 — Steady Harvest

No expansion reaches production. Full-capacity Stage 1 continues, while PPG carries no terminal cash flow.

| End | Price | S1 kt | S2 | PPG | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Other | Net borrow | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 16,800 | 39 | 0 | 0 | 293.5 | 46.4% | 29.0 | 17.0 | 54.9 | 35.5 | 12.1 | (11.0) | 0 | (71.2) | (7.8) | 327.7 | 1,289.5 |
| 2028-11-14 | 15,800 | 40 | 0 | 0 | 283.1 | 42.7% | 29.0 | 15.3 | 45.8 | 31.2 | 12.1 | (7.8) | 0 | (11.0) | 44.8 | 316.7 | 1,264.8 |
| 2029-11-14 | 15,500 | 40 | 0 | 0 | 277.8 | 40.9% | 29.0 | 15.4 | 39.9 | 29.6 | 12.1 | (5.3) | 0 | (9.9) | 41.9 | 306.8 | 1,242.5 |
| 2030-11-14 | 15,810 | 40 | 0 | 0 | 283.3 | 40.9% | 29.0 | 14.8 | 41.2 | 31.2 | 12.1 | (0.3) | 0 | (7.7) | 40.7 | 299.1 | 1,225.4 |
| 2031-11-14 | 16,126 | 40 | 0 | 0 | 289.0 | 40.9% | 29.0 | 14.3 | 42.4 | 32.8 | 12.1 | 2.5 | 0 | (6.4) | 40.7 | 292.7 | 1,211.0 |
| 2032-11-14 | 16,449 | 40 | 0 | 0 | 294.8 | 40.9% | 29.0 | 14.0 | 43.7 | 34.3 | 12.1 | 2.6 | 0 | (6.4) | 42.2 | 286.3 | 1,196.7 |
| 2033-11-14 | 16,778 | 40 | 0 | 0 | 300.7 | 40.9% | 29.0 | 20.5 | 44.5 | 29.3 | 12.1 | 2.7 | 0 | (6.4) | 37.2 | 279.9 | 1,182.4 |
| 2034-11-14 | 17,113 | 40 | 0 | 0 | 306.7 | 40.9% | 29.0 | 20.0 | 45.8 | 31.0 | 12.1 | 2.7 | 0 | (6.3) | 38.8 | 273.6 | 1,168.2 |
| 2035-11-14 | 17,456 | 40 | 0 | 0 | 312.8 | 40.9% | 29.0 | 19.6 | 47.1 | 32.6 | 25.3 | 2.8 | 0 | (0.4) | 33.1 | 273.2 | 1,167.3 |
| 2036-11-14 | 17,805 | 40 | 0 | 0 | 319.1 | 40.9% | 29.0 | 19.5 | 48.3 | 34.0 | 39.1 | 2.8 | 0 | 5.7 | 26.9 | 278.9 | 1,180.2 |

Value:

- PV of explicit owner cash: $204.2m.
- PV of terminal value: $145.5m.
- Excess assets: $76.7m.
- Equity value: $426.4m.
- **Per share: $2.46**.
- Net borrowing set to zero: **$2.86**.

### O2 — Modular Growth

The adsorption module begins limited production in period 2 and reaches 10kt in period 4.

| End | Price | S1 kt | Module kt | PPG | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Other | Net borrow | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 16,800 | 39 | 0 | 0 | 293.5 | 46.4% | 29.0 | 17.0 | 54.9 | 35.5 | 28.7 | (11.0) | 0 | (63.8) | (17.0) | 335.1 | 1,306.0 |
| 2028-11-14 | 15,800 | 40 | 2 | 0 | 297.3 | 43.7% | 30.0 | 15.7 | 47.7 | 37.0 | 67.5 | (1.2) | 0 | 16.2 | 16.9 | 351.4 | 1,342.4 |
| 2029-11-14 | 15,500 | 40 | 8 | 0 | 333.3 | 44.6% | 33.0 | 17.5 | 47.2 | 51.4 | 51.6 | 13.6 | 0 | 14.4 | 33.6 | 365.7 | 1,374.5 |
| 2030-11-14 | 15,810 | 40 | 10 | 0 | 354.1 | 45.3% | 34.0 | 18.3 | 50.2 | 58.3 | 13.1 | 6.0 | 0 | (6.6) | 66.5 | 359.1 | 1,359.7 |
| 2031-11-14 | 16,126 | 40 | 10 | 0 | 361.2 | 45.3% | 34.0 | 17.9 | 51.7 | 60.5 | 13.1 | 3.2 | 0 | (7.9) | 70.3 | 351.2 | 1,342.0 |
| 2032-11-14 | 16,449 | 40 | 10 | 0 | 368.5 | 45.3% | 34.0 | 17.5 | 53.2 | 62.8 | 13.1 | 3.3 | 0 | (7.9) | 72.5 | 343.3 | 1,324.4 |
| 2033-11-14 | 16,778 | 40 | 10 | 0 | 375.8 | 45.3% | 34.0 | 24.5 | 54.1 | 58.1 | 13.1 | 3.3 | 0 | (7.8) | 67.8 | 335.5 | 1,306.9 |
| 2034-11-14 | 17,113 | 40 | 10 | 0 | 383.3 | 45.3% | 34.0 | 24.0 | 55.7 | 60.5 | 13.1 | 3.4 | 0 | (7.8) | 70.2 | 327.7 | 1,289.4 |
| 2035-11-14 | 17,456 | 40 | 10 | 0 | 391.0 | 45.3% | 34.0 | 23.4 | 57.3 | 63.0 | 33.7 | 3.5 | 0 | 1.4 | 61.2 | 329.1 | 1,292.6 |
| 2036-11-14 | 17,805 | 40 | 10 | 0 | 398.8 | 45.3% | 34.0 | 23.5 | 58.7 | 65.0 | 55.1 | 3.5 | 0 | 11.0 | 51.4 | 340.1 | 1,317.2 |

Value:

- Explicit PV: $273.8m.
- Terminal PV: $278.3m.
- Equity value including excess assets: $628.8m.
- **Per share: $3.63**.
- Net borrowing set to zero: **$3.58**.

### O3 — Cauchari Buildout

Full Stage 2 ramps from 10kt in period 4 to 45kt in period 7.

| End | Price | S1 kt | S2 kt | PPG | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Other | Net borrow | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 16,800 | 39 | 0 | 0 | 293.5 | 46.4% | 29.0 | 17.0 | 54.9 | 35.5 | 36.9 | (11.0) | 0 | (60.1) | (21.5) | 338.8 | 1,314.3 |
| 2028-11-14 | 15,800 | 40 | 0 | 0 | 283.1 | 42.7% | 29.0 | 15.3 | 45.8 | 31.2 | 111.5 | (7.8) | 0.6 | 33.6 | (10.5) | 372.4 | 1,389.5 |
| 2029-11-14 | 15,500 | 40 | 0 | 0 | 277.8 | 40.9% | 29.0 | 15.4 | 39.9 | 29.6 | 186.0 | (5.3) | 3.3 | 69.2 | (56.1) | 441.7 | 1,544.5 |
| 2030-11-14 | 15,810 | 40 | 10 | 0 | 354.1 | 45.3% | 34.0 | 22.9 | 49.1 | 54.9 | 162.2 | 31.6 | 0 | 71.4 | (33.5) | 513.0 | 1,704.3 |
| 2031-11-14 | 16,126 | 40 | 25 | 0 | 469.6 | 49.4% | 41.5 | 27.2 | 64.6 | 99.3 | 64.4 | 52.0 | 0 | 33.4 | 57.8 | 546.5 | 1,779.1 |
| 2032-11-14 | 16,449 | 40 | 40 | 0 | 589.5 | 52.0% | 48.9 | 29.2 | 81.4 | 147.4 | 16.2 | 54.0 | 0 | 9.5 | 135.6 | 556.0 | 1,800.4 |
| 2033-11-14 | 16,778 | 40 | 45 | 0 | 638.9 | 52.6% | 51.4 | 39.8 | 87.4 | 158.1 | 16.7 | 22.2 | 0 | (5.6) | 165.0 | 550.4 | 1,787.9 |
| 2034-11-14 | 17,113 | 40 | 45 | 0 | 651.7 | 52.6% | 51.4 | 39.4 | 89.8 | 162.9 | 16.7 | 5.8 | 0 | (12.9) | 178.9 | 537.5 | 1,759.0 |
| 2035-11-14 | 17,456 | 40 | 45 | 0 | 664.7 | 52.6% | 51.4 | 38.4 | 92.3 | 168.1 | 62.9 | 5.9 | 0 | 7.8 | 158.5 | 545.2 | 1,776.4 |
| 2036-11-14 | 17,805 | 40 | 45 | 0 | 678.0 | 52.6% | 51.4 | 39.0 | 94.5 | 172.4 | 110.6 | 6.0 | 0 | 29.1 | 136.4 | 574.4 | 1,841.6 |

Value:

- Explicit PV: $318.5m.
- Terminal PV: $738.3m.
- Equity value including excess assets: $1,133.5m.
- **Per share: $6.55**.
- Net borrowing set to zero: **$5.01**.

### O4 — PPG First

PPG Stage 1 begins production in period 6 and reaches 50kt in period 9. Full Cauchari Stage 2 is not built.

| End | Price | S1 kt | S2 | PPG kt | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Other | Net borrow | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 16,800 | 39 | 0 | 0 | 293.5 | 46.4% | 29.0 | 17.0 | 54.9 | 35.5 | 23.0 | (11.0) | 0 | (66.3) | (13.8) | 332.6 | 1,300.4 |
| 2028-11-14 | 15,800 | 40 | 0 | 0 | 283.1 | 42.7% | 29.0 | 15.3 | 45.8 | 31.2 | 37.5 | (7.8) | 0.3 | 0.4 | 30.6 | 333.0 | 1,301.3 |
| 2029-11-14 | 15,500 | 40 | 0 | 0 | 277.8 | 40.9% | 29.0 | 15.4 | 39.9 | 29.6 | 66.6 | (5.3) | 1.0 | 14.8 | 11.2 | 347.9 | 1,334.5 |
| 2030-11-14 | 15,810 | 40 | 0 | 0 | 283.3 | 40.9% | 29.0 | 14.8 | 41.2 | 31.2 | 102.9 | (0.3) | 2.5 | 34.0 | (10.8) | 381.8 | 1,410.6 |
| 2031-11-14 | 16,126 | 40 | 0 | 0 | 289.0 | 40.9% | 29.0 | 14.3 | 42.4 | 32.8 | 102.9 | 2.5 | 5.0 | 36.3 | (12.2) | 418.2 | 1,491.9 |
| 2032-11-14 | 16,449 | 40 | 0 | 10 | 349.0 | 44.5% | 32.7 | 21.5 | 49.6 | 52.0 | 66.6 | 27.0 | 0 | 27.2 | 18.3 | 445.4 | 1,552.9 |
| 2033-11-14 | 16,778 | 40 | 0 | 30 | 466.8 | 49.2% | 39.9 | 31.8 | 65.6 | 92.5 | 48.5 | 53.0 | 0 | 27.5 | 58.5 | 472.9 | 1,614.4 |
| 2034-11-14 | 17,113 | 40 | 0 | 45 | 560.8 | 51.4% | 45.4 | 33.8 | 79.0 | 130.6 | 12.2 | 42.3 | 0 | 4.1 | 125.5 | 477.0 | 1,623.6 |
| 2035-11-14 | 17,456 | 40 | 0 | 50 | 600.8 | 52.0% | 47.2 | 34.1 | 85.1 | 146.6 | 48.4 | 18.0 | 0 | 8.6 | 135.9 | 485.6 | 1,642.9 |
| 2036-11-14 | 17,805 | 40 | 0 | 50 | 612.8 | 52.0% | 47.2 | 34.7 | 87.1 | 150.3 | 98.6 | 5.4 | 0 | 25.4 | 118.8 | 511.0 | 1,699.7 |

Value:

- Explicit PV: $215.5m.
- Terminal PV: $643.5m.
- Equity value including excess assets: $935.7m.
- **Per share: $5.41**.
- Net borrowing set to zero: **$4.36**.

### O5 — Dual Buildout

Cauchari reaches 85kt and PPG Stage 1 reaches 50kt.

| End | Price | S1 kt | S2 kt | PPG kt | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Other | Net borrow | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 16,800 | 39 | 0 | 0 | 293.5 | 46.4% | 29.0 | 17.0 | 54.9 | 35.5 | 47.8 | (11.0) | 0 | (55.3) | (27.6) | 343.7 | 1,325.2 |
| 2028-11-14 | 15,800 | 40 | 0 | 0 | 283.1 | 42.7% | 29.0 | 15.3 | 45.8 | 31.2 | 136.9 | (7.8) | 0.9 | 45.1 | (24.7) | 388.8 | 1,426.1 |
| 2029-11-14 | 15,500 | 40 | 0 | 0 | 277.8 | 40.9% | 29.0 | 15.4 | 39.9 | 29.6 | 240.4 | (5.3) | 4.3 | 94.0 | (86.8) | 482.8 | 1,636.5 |
| 2030-11-14 | 15,810 | 40 | 10 | 0 | 354.1 | 45.3% | 34.0 | 22.9 | 49.1 | 54.9 | 252.9 | 31.6 | 2.5 | 113.0 | (85.0) | 595.8 | 1,889.5 |
| 2031-11-14 | 16,126 | 40 | 25 | 0 | 469.6 | 49.4% | 41.5 | 27.2 | 64.6 | 99.3 | 155.1 | 52.0 | 5.0 | 76.2 | 4.9 | 672.0 | 2,060.0 |
| 2032-11-14 | 16,449 | 40 | 40 | 10 | 643.8 | 53.0% | 52.6 | 36.7 | 87.3 | 165.1 | 70.7 | 78.4 | 0 | 43.1 | 111.7 | 715.1 | 2,156.6 |
| 2033-11-14 | 16,778 | 40 | 45 | 30 | 805.0 | 55.0% | 62.3 | 51.1 | 108.5 | 221.3 | 53.1 | 72.5 | 0 | 28.3 | 186.3 | 743.4 | 2,219.9 |
| 2034-11-14 | 17,113 | 40 | 45 | 45 | 905.8 | 55.9% | 67.8 | 53.2 | 123.0 | 262.5 | 16.8 | 45.4 | 0 | (2.5) | 265.6 | 740.9 | 2,214.4 |
| 2035-11-14 | 17,456 | 40 | 45 | 50 | 952.7 | 56.1% | 69.6 | 53.0 | 130.3 | 282.1 | 86.0 | 21.1 | 0 | 16.8 | 261.4 | 757.7 | 2,251.9 |
| 2036-11-14 | 17,805 | 40 | 45 | 50 | 971.8 | 56.1% | 69.6 | 54.2 | 133.2 | 288.7 | 170.2 | 8.6 | 0 | 48.8 | 228.3 | 806.4 | 2,361.1 |

Value:

- Explicit PV: $329.7m.
- Terminal PV: $1,236.3m.
- Equity value including excess assets: $1,642.7m.
- **Per share: $9.49**.
- Net borrowing set to zero: **$6.51**.

### O6 — Operating Impairment

Stage 1 drops below 30kt, costs rise and no expansion proceeds.

| End | Price | S1 kt | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Net borrow | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 15,120 | 36 | 243.9 | 34.6% | 29.0 | 17.0 | 34.2 | 4.4 | 9.3 | (34.8) | (83.1) | (24.2) | 315.8 | 1,262.8 |
| 2028-11-14 | 14,220 | 30 | 191.1 | 20.4% | 29.0 | 14.7 | 15.3 | (19.7) | 9.3 | (27.2) | (21.0) | 6.3 | 294.9 | 1,215.9 |
| 2029-11-14 | 13,950 | 25 | 156.2 | 8.0% | 20.4 | 14.1 | 8.0 | (29.6) | 9.3 | (18.0) | (12.9) | (13.6) | 281.9 | 1,186.9 |
| 2030-11-14 | 14,229 | 28 | 178.5 | 15.4% | 20.4 | 13.3 | 13.8 | (19.6) | 9.3 | 8.4 | (1.2) | (18.2) | 280.8 | 1,184.4 |
| 2031-11-14 | 14,514 | 28 | 182.1 | 15.4% | 20.4 | 13.2 | 14.3 | (19.5) | 9.3 | 1.6 | (4.2) | (14.3) | 276.6 | 1,174.9 |
| 2032-11-14 | 14,804 | 28 | 185.7 | 15.4% | 20.4 | 13.0 | 14.9 | (19.2) | 9.3 | 1.6 | (4.2) | (14.0) | 272.4 | 1,165.5 |
| 2033-11-14 | 15,100 | 28 | 189.4 | 15.4% | 20.4 | 19.5 | 15.1 | (25.4) | 9.3 | 1.7 | (4.2) | (20.2) | 268.2 | 1,156.2 |
| 2034-11-14 | 15,402 | 28 | 193.2 | 15.4% | 20.4 | 19.2 | 15.7 | (25.1) | 9.3 | 1.7 | (4.2) | (19.9) | 264.0 | 1,146.9 |
| 2035-11-14 | 15,710 | 28 | 197.1 | 15.4% | 20.4 | 18.9 | 16.3 | (24.8) | 9.3 | 1.7 | (4.2) | (19.6) | 259.9 | 1,137.6 |
| 2036-11-14 | 16,024 | 28 | 201.0 | 15.4% | 20.4 | 18.6 | 16.9 | (24.5) | 9.3 | 1.8 | (4.1) | (19.4) | 255.7 | 1,128.3 |

Explicit owner-cash PV is negative $93.6m. Adding excess assets produces **negative $16.9m**, or **negative $0.10 per share unfloored**. The common-equity floor binds:

- **Reported value: $0.00 per share**.
- Net borrowing set to zero: $0.58, reflecting the mechanical removal of debt repayments; this does not change the principal $0 outcome value.
- No terminal value is recognized because period-10 net income and owner cash remain negative.

### O7 — Financial Restructuring

The representative path assumes severe deterioration followed by a formal creditor process in period 2.

| End | Price | S1 kt | Revenue | EBITDA % | D&A | Interest | Tax | NI | Capex | ΔWC | Net borrow | Bridge cash | Common receipt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 14,280 | 32 | 204.7 | 21.6% | 24.4 | 17.0 | 20.0 | (16.8) | 6.5 | (53.6) | (58.8) | (4.1) | **0** |
| 2028-11-14 | 13,430 | 15 | 90.2 | (23.9%) | 10.4 | 16.0 | 0 | (47.6) | 2.5 | (55.8) | 0 | 16.1 before creditor claims | **0** |

All operating liquidity and working-capital realization remain behind creditor claims. Common recovery is zero **J**:

- Explicit common receipts: $0.
- Common recovery: $0.
- Terminal value: $0.
- **Per share: $0.00**.

## Terminal economics

Period-10 revenue growth is 2.0% in O1–O6. O1–O5 terminal margins are held at period-10 levels. Terminal reinvestment is set so new capital earns exactly `r`, preventing an unsupported perpetual excess return.

| Outcome | Terminal revenue | Owner cash | Owner-cash margin | NI | D&A | Capex | WC investment | Net investment | Net borrowing | Owner reinvestment rate | Implied RONIC | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 325.4 | 27.4 | 8.4% | 34.7 | 29.6 | 39.8 | 2.9 | 13.1 | 5.9 | 20.92% | 9.56% | 145.5 |
| O2 | 406.8 | 52.4 | 12.9% | 66.3 | 34.7 | 56.2 | 3.6 | 25.1 | 11.2 | 20.92% | 9.56% | 278.3 |
| O3 | 691.6 | 139.1 | 20.1% | 175.9 | 52.5 | 112.9 | 6.1 | 66.5 | 29.7 | 20.92% | 9.56% | 738.3 |
| O4 | 625.1 | 121.2 | 19.4% | 153.3 | 48.1 | 100.6 | 5.5 | 58.0 | 25.9 | 20.92% | 9.56% | 643.5 |
| O5 | 991.2 | 232.9 | 23.5% | 294.5 | 71.0 | 173.6 | 8.7 | 111.4 | 49.7 | 20.92% | 9.56% | 1,236.3 |
| O6 | Period-10 revenue 201.0 | (19.4) | (9.6%) | (24.5) | 20.4 | 9.3 | 1.8 | (9.3) | (4.1) | N/M | N/M | **0** |
| O7 | 0 | 0 | N/M | 0 | 0 | 0 | 0 | 0 | 0 | N/M | N/M | **0** |

The formula is:

`terminal owner reinvestment rate = g / r = 0.02 / 0.0956 = 20.9205%`

and therefore:

`implied return on new capital = g / reinvestment rate = 9.56%`.

The same result follows from terminal net income growth divided by the equity-funded change in operating invested capital. No research-stage moat is used to justify terminal returns above the hurdle. Mineral tenure and operating approvals support continuity beyond period 10, but not perpetual excess returns.

For comparison, Minera Exar’s annualized 9M 2026 net income was $150.748m against approximately $1,713.545m of disclosed operating capital, an 8.80% after-tax return **D**. The terminal 9.56% is modestly above that current measure but equals, rather than exceeds, the equity hurdle.

Holding period-8 margin, D&A, capex and working-capital ratios instead of fading capex to a hurdle-rate return produces the higher values shown in the opening valuation table. Those sensitivities effectively assume the technical reports’ low near-term sustaining-capex ratios can persist indefinitely and are not the principal values.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — first representative DCF | O1 | 18% → 18% | Not previously set → **$2.46** |
| M2 — first representative DCF | O2 | 27% → 27% | Not previously set → **$3.63** |
| M3 — first representative DCF | O3 | 14% → 14% | Not previously set → **$6.55** |
| M4 — first representative DCF | O4 | 13% → 13% | Not previously set → **$5.41** |
| M5 — first representative DCF | O5 | 18% → 18% | Not previously set → **$9.49** |
| M6 — common-equity floor binds | O6 | 8% → 8% | Not previously set → **$0.00**; unfloored negative $0.10 |
| M7 — zero common restructuring recovery | O7 | 2% → 2% | Not previously set → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Steady Harvest | 18% | **$2.46** |
| O2 | Modular Growth | 27% | **$3.63** |
| O3 | Cauchari Buildout | 14% | **$6.55** |
| O4 | PPG First | 13% | **$5.41** |
| O5 | Dual Buildout | 18% | **$9.49** |
| O6 | Operating Impairment | 8% | **$0.00** |
| O7 | Financial Restructuring | 2% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$4.75** |