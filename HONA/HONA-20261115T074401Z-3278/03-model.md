Constants — `r = 9.56% [D] = 5.15%` Treasury nominal 10-year par yield observed November 13, 2026 [F] + `4.41%` Damodaran implied U.S. ERP observed November 1, 2026, trailing-12-month adjusted payout [F]; valuation date November 15, 2026; diluted shares `317.7 million [D]`; excess assets `$558 million [D/J]`; `L = 123.7880% [D] = $15.856 billion carrying debt / $12.809 billion invested capital`; schedules are USD millions except per-share amounts.

# HONA forward DCF model

The probability-weighted scenario value is **$153.77 per share [D]**. This is a scenario-weighted representative-path value, not a statistical expectation or a market-price-derived result.

A material policy translation differs from the Weigh-stage economics: the Weigh paths assumed varying debt repayment, but this stage’s financing rule requires the filed debt/invested-capital share unless lender evidence supports another share. HONA’s separation debt and negative book equity make that mechanical share **123.79%**, so O1–O4 borrow more than each dollar of modeled net investment. I have not capped it or substituted management’s leverage objective. The zero-net-borrowing weighted value is **$139.25 per share**. The outcome mechanisms and probabilities remain unchanged.

`[F]` means sourced fact, `[D]` reproduced calculation, and `[J]` judgment. Sources were retrieved November 15, 2026 at 02:28 Central Time.

## Primary-source register

- **S1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,” November 2026 table, November 13 row, 10-year column: 5.15%.** [Daily Treasury Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- **S2 — Aswath Damodaran, “Damodaran Online,” Equity Risk Premiums, homepage line “Implied ERP on November 1, 2026”: 4.41%, trailing 12 months with adjusted payout.** [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **S3 — SEC, Honeywell Aerospace Inc., Form 10-Q for September 26, 2026, filed October 28, 2026.** Cover; statements pp. 4–7; debt Note 9 pp. 17–19; contingencies pp. 26–30; segment Note 17 pp. 30–32; MD&A pp. 33–50. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).
- **S4 — SEC, Honeywell Aerospace Inc., Form 10-Q for June 27, 2026, filed August 5, 2026.** Statements pp. 4–7 and debt/liquidity notes. [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000021/hona-20260627.htm).
- **S5 — SEC, Honeywell Aerospace Inc., final Information Statement dated June 15, 2026.** Pro-forma statements pp. 73–78; business pp. 81–102; historical statements pp. F-5–F-8; revenue and segment notes pp. F-15 and F-35–F-36; trademark agreement pp. 182–183. [Final Information Statement](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm).
- **S6 — Honeywell Aerospace, “Third Quarter 2026 Results; Updates 2026 Outlook,” October 28, 2026.** 2026 outlook pp. 2–3 and non-GAAP reconciliations. [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm).
- **S7 — Honeywell Aerospace, “Investor Day 2026.”** 2030 value-creation framework, slide 23: 6%–8% organic sales CAGR, adjusted-EBIT growth faster than sales and FCF growth faster than adjusted EBIT. [Investor Day presentation](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a).
- **S8 — Honeywell Aerospace, “Jefferies Industrials Conference,” September 2026.** Supply Chain Transformation section: planned source qualification, insourcing, tooling/capacity spending and expected mechanical-output acceleration in 2027 and beyond. [Company presentation](https://investor.honeywellaerospace.com/static-files/9046f6d9-7721-4176-a209-8126dc84ae0f).
- **S9 — Federal Reserve, “Summary of Economic Projections,” September 16, 2026, Table 1.** Longer-run median real GDP growth 2.0% and PCE inflation 2.0%. [Federal Reserve SEP](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).

## Rate and opening balance sheet

The rate calculation uses no intermediate rounding:

\[
r=0.0515+0.0441=0.0956
\]

No Damodaran default spread is added because the required hurdle is the nominal Treasury yield plus the specified ERP alone.

Invested capital is:

\[
23{,}032\ assets-558\ excess\ cash-(25{,}521-15{,}856)\ nondebt\ liabilities
=12{,}809
\]

Therefore:

\[
L=15{,}856/12{,}809=1.237879616
\]

The `$15.856 billion` numerator is the filed debt carrying amount. The `$16.005 billion` principal amount is used for interest, refinancing and the debt roll-forward. [S3, balance sheet p. 6 and Note 9 pp. 17–18]

Opening operating working capital is:

\[
2{,}324\ AR+4{,}624\ inventory+1{,}462\ contract\ assets
-2{,}931\ AP-1{,}612\ current\ contract\ liabilities
-1{,}075\ long\ contract\ liabilities
=2{,}792
\]

The `$558 million` excess asset is September 26 cash of `$1.558 billion` less a `$1.0 billion` minimum operating balance. The minimum is a judgment based on HONA’s scale, standalone obligations and short operating history. Cash investment income is not included in forecast earnings.

Diluted shares are `317.0 million` outstanding plus `0.7 million` Q3 dilutive stock-plan securities. Shares remain `317.7 million` in every outcome, with no repurchase accretion. [S3, cover and Note 12]

## Period-one construction

Period 1 ends November 15, 2027. It comprises:

- 46/92 of implied Q4 2026, covering November 16–December 31; and
- 319/365 of calendar 2027, covering January 1–November 15.

The current guidance midpoint implies:

\[
17{,}716\times(1+4.5\%)=18{,}513.22
\]

The `$17.716 billion` base is 2025 revenue adjusted for the `$312 million` Flexjet revenue reduction. Implied Q4 revenue is:

\[
18{,}513.22-13{,}518=4{,}995.22
\]

Q4 is allocated using Q3’s segment mix; the 2027 portion uses each outcome’s segment growth.

The latest-quarter annualized comparators are `[D]`:

- Revenue: `$4,644 × 4 = $18,576`.
- Adjusted EBIT: `$1,161 × 4 = $4,644`, or `25.0%`.
- Capex: `(Q3 YTD $428 − Q2 YTD $260) × 4 = $672`.
- D&A: `[(214−145) depreciation + (141−88) amortization] × 4 = $488`.
- Tax rate: `$164 / $901 = 18.2%`.

Sources: [S3, pp. 4, 7 and 47–48; S4, pp. 4–7; S6].

### O1 period 1

| Line | Outcome | Current guidance midpoint | Latest-quarter annualized | Period-one target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $20,025.4 | $18,513.2 derived FY2026 | $18,576.0 | No quantified period-one contract; 6%–8% 2025–30 organic CAGR is multi-year |
| Adjusted EBIT margin | 24.94% | 23.77% | 25.00% | No separate period-one target |
| Capex | $761.0 | No current capex guidance | $672.0 | Supply-source/tooling program, no signed annual amount |
| D&A | $540.7 | None | $488.0 | None |
| Tax rate | 19.0% | None | 18.2% | None |

### O2 period 1

| Line | Outcome | Current guidance midpoint | Latest-quarter annualized | Period-one target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $19,653.7 | $18,513.2 | $18,576.0 | None quantified |
| Adjusted EBIT margin | 24.58% | 23.77% | 25.00% | None |
| Capex | $707.5 | None | $672.0 | None |
| D&A | $511.0 | None | $488.0 | None |
| Tax rate | 19.0% | None | 18.2% | None |

### O3 period 1

| Line | Outcome | Current guidance midpoint | Latest-quarter annualized | Period-one target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $19,066.6 | $18,513.2 | $18,576.0 | None quantified |
| Adjusted EBIT margin | 18.13% | 23.77% | 25.00% | None |
| Capex | $762.7 | None | $672.0 | None |
| D&A | $514.8 | None | $488.0 | None |
| Tax rate | 19.0% | None | 18.2% | None |

### O4 period 1

| Line | Outcome | Current guidance midpoint | Latest-quarter annualized | Period-one target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $18,401.9 | $18,513.2 | $18,576.0 | None quantified |
| Adjusted EBIT margin | 13.12% | 23.77% | 25.00% | None |
| Capex | $460.0 | None | $672.0 | None |
| D&A | $515.3 | None | $488.0 | None |
| Tax rate | 19.0% | None | 18.2% | None |

### O5 period 1

O5 is valued through restructuring rather than an operating terminal DCF. Its “margin” comparator is therefore normalized net-income margin, not adjusted EBIT margin.

| Line | Outcome | Current guidance midpoint | Latest-quarter annualized | Period-one target or signed contract |
|---|---:|---:|---:|---|
| Revenue | $17,500.0 | $18,513.2 | $18,576.0 | None |
| Normalized net-income margin | −8.0% | Adjusted EPS implies about 13.6% adjusted NI margin | 15.63% reported NI margin | None |
| Capex | $262.5 | None | $672.0 | None |
| D&A | $525.0 | None | $488.0 | None |
| Cash tax | $0 | None | 18.2% effective rate | None |

### Required deviation explanations

- O1 revenue is 8.2% above the FY2026 guidance midpoint and adjusted margin is 4.9% above the guidance midpoint. Period 1 contains almost eleven months of 2027, and O1 specifically assumes 2027 supply recovery and platform conversion toward the 6%–8% multi-year target. D&A is 10.8% above the Q3 run rate because O1 carries the largest revenue base and continued capitalized-software and manufacturing depreciation.
- O2 revenue is 6.2% above the FY2026 guidance midpoint and its adjusted margin is 3.4% higher. The difference reflects the 2027 portion of the period and gradual installed-base conversion; both remain within 6% of Q3 annualized revenue.
- O3 revenue is 3.0% above the FY2026 midpoint because most of period 1 is in 2027. Its adjusted margin is 27.5% below the Q3 run rate and capex is 13.5% above it because constrained parts, inefficient production, inventory and source qualification are the outcome mechanism.
- O4 margin is 47.5% below and capex 31.5% below the Q3 run rate. This outcome assumes content loss and price compression, followed by retrenchment rather than spending to restore growth.
- O5 capex is 60.9% below the run rate and normalized earnings turn negative because ordinary market funding and operating continuity are breaking down.

No O1–O4 period-one revenue is more than 10% from the Q3 annualized run rate.

### Cash between the balance-sheet and valuation dates

The last sourced balance sheet is September 26, 2026. Operating receipts and expenditures from September 27 through November 15 are excluded from future owner cash. Because HONA has not published a November 15 balance sheet, changes in debt and working capital over that interval are assumed to net to zero in the opening balance-sheet roll `[J]`. This is a limitation, especially for seasonal working capital.

The `$0.40` dividend declared October 28 and payable December 4 is not a separate forecast item: under the policy, dividends are distributions of owner cash rather than additional value or reinvestment. The model does not count the payment twice.

## Assumption register

### Operating assumptions

All percentage arrays run from periods 1 through 10.

| Assumption | Values | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| ES revenue growth | O1: `8, 8, 7.5, 7, 6.5, 5, 4.5, 4, 3.5, 3%`; O2: `6, 6, 5.5, 5, 4.5, 4, 3.5, 3.2, 3, 3%`; O3: `3, 2, 2, 2.5, 3, 3.5, 3.5, 3.2, 3, 3%`; O4: `−2, −2, −1, 0, 0, 0, 0, 0, 0, 0%` | O1–O4 | Q3 ES organic growth was 5%; O1 uses the 6%–8% company target and supply recovery, while O3/O4 retain the documented constraint and substitution mechanisms. [S3 pp. 44–46; S7; S8] |
| E&PS revenue growth | O1: `7, 8, 7.5, 7, 6, 5, 4.5, 4, 3.5, 3%`; O2: `5, 5.5, 5, 4.5, 4, 3.5, 3.2, 3, 3, 3%`; O3: `1, 0, 1, 2, 2.5, 3, 3, 3, 3, 3%`; O4: `−3, −3, −2, −1, 0, 0, 0, 0, 0, 0%` | O1–O4 | Q3 E&PS organic growth was 2% and margin 17%, with aftermarket demand but constrained output. [S3 pp. 44–46] |
| CS revenue growth | O1: `9, 9, 8, 7.5, 6.5, 5, 4.5, 4, 3.5, 3%`; O2: `6, 6, 5.5, 5, 4.5, 4, 3.5, 3.2, 3, 3%`; O3: `2, 1, 1.5, 2.5, 3, 3.5, 3.5, 3.2, 3, 3%`; O4: `−1, −2, −2, −1, 0, 0, 0, 0, 0, 0%` | O1–O4 | Q3 CS revenue was flat; the range reflects differing supply recovery and franchise retention. [S3 pp. 46–48] |
| ES adjusted margin | O1: `31, 31.3, 31.6, 31.9, 32.2, 32.4, 32.5, 32.5, 32.5, 32.5%`; O2: `30.5%` fading to `31%`; O3: `25%` falling to `24.5%`, then recovering to `28%`; O4: `20%` falling to `17%`, then `19%` | O1–O4 | Q3 ES margin was 32%; history shows 2025 ES margin 29.2%. [S3 pp. 44–48; S5 segment Note 19] |
| E&PS adjusted margin | O1: `17, 18.5, 20, 21, 22, 22.5, 23, 23, 23, 23%`; O2: `16.5%` rising to `20%`; O3: `8%` falling to `7%`, then recovering to `15%`; O4: `3, 1, 0, 0, 1, 2, 3, 4, 5, 5%` | O1–O4 | Q3 E&PS margin was 17%; 2025 was depressed by the Flexjet settlement and supply execution. [S3; S5] |
| CS adjusted margin | O1: `28.5%` rising to `30.5%`; O2: `28.5%` rising to `29%`; O3: `23%` falling to `22.5%`, then recovering to `26%`; O4: `18%` falling to `15%`, then `17%` | O1–O4 | Q3 CS margin was 28%; 2025 margin was 29.4%. [S3; S5] |
| Corporate/unallocated cost | `0.8%` of revenue annually | O1–O4 | Q3 segment profits totaled `$1.196 billion` versus `$1.161 billion` total adjusted EBIT, implying `$35 million` unallocated cost. [S3 pp. 47–48] |
| Costs excluded from adjusted EBIT | SBC `0.6%`, acquisition amortization `0.6%`, normalized environmental expense `0.5%` of revenue; trademark `$225 million` in periods 1–5 | O1–O4 | Q3 adjusted EBIT excludes these items. TTM SBC/revenue was 0.61%; trademark contract totals `$1.125 billion` over five years. Environmental spending remains uncertain. [S3 pp. 47–48; S5 pp. 182–183] |
| Tax rate | `19, 19.5, 20, 20.5, 21, 21, 21, 21, 21, 21%` | O1–O4 | Q3 reported effective rate was 18.2%; YTD was 21.4% and included transaction-related friction. The fade to 21% is a judgment. [S3 pp. 4 and 42] |
| NCI | `0.2%` of revenue | O1–O4 | Q3 NCI was `$11 million` on `$4.644 billion` revenue. [S3 p. 4] |

### Reinvestment and financing assumptions

| Assumption | O1 | O2 | O3 | O4 | Evidence and uncertainty |
|---|---|---|---|---|---|
| D&A/revenue, P1→P10 | `2.7,2.8,2.9,2.9,2.8,2.7,2.6,2.5,2.5,2.5%` | `2.6,2.7,2.7,2.7,2.6,2.6,2.5,2.5,2.5,2.5%` | `2.7,2.9,3.0,3.1,3.1,3.0,2.9,2.8,2.7,2.7%` | `2.8,2.9,3.0,3.0,2.9,2.8,2.7,2.6,2.5,2.5%` | Filed history: 2.19%–2.57% for 2023–TTM. [S3–S5] |
| Capex/revenue | `3.8,4.0,4.0,3.8,3.5,3.3,3.2,3.2,3.2,3.2%` | `3.6,3.8,3.7,3.5,3.3,3.1,3.0,3.0,3.0,3.0%` | `4.0,4.3,4.3,4.1,3.8,3.5,3.2,3.0,3.0,3.0%` | `2.5,2.2,2.0,2.0,2.1,2.2,2.3,2.4,2.5,2.5%` | Filed history: 2.81%–3.16% in 2023–25; Q3 annualized 3.62%. O1/O3 include source/tooling and capacity spending. [S3–S5; S8] |
| End working capital/revenue | `16,16,15.5,15,14.5,14,13.5,13,13,13%` | `16,16,15.8,15.5,15,14.8,14.5,14,14,14%` | `18,20,21,21,20,19,18,17,17,17%` | `15,14.5,14,13.5,13,13,13,13.5,14,14%` | Opening core WC is `$2.792 billion`, 15.49% of TTM revenue. O3 assumes inventory/source constraints; O4 initially releases working capital. |
| Other reinvestment/revenue | `1.5%` falling to `0.4%` | `1.2%` falling to `0.4%` | `2.0%` falling to `0.6%` | `3.0%` falling to `0.8%` | Includes separation cash, supplier tooling/qualification and liability reductions not represented by capex or core WC. Amount and timing are judgmental because HONA does not disclose an annual cash schedule. |
| Financing share | `L=123.7880%` | Same | Same | Same | Required mechanical share from the latest balance sheet. `$4 billion` revolvers, no financial covenants and investment-grade ratings support ordinary refinancing, but do not establish a lower lender-provided share. [S3 Note 9 and liquidity discussion] |
| Interest rate | `5.0,5.0,5.1,5.2,5.3,5.4,5.4,5.4,5.4,5.4%` | Same | Same | Same | Filed coupons range from 3.9% to 5.852%; revolver borrowing is SOFR plus 0.75%–1.25%. The rise reflects sustainable refinancing rather than retaining unusually low near maturities. [S3 Note 9] |
| Terminal growth | 3.0% | 3.0% | 3.0% | 0.0% | 3% is below the Fed’s approximately 4% longer-run nominal-growth combination and reflects maturation; O4 is flat because franchise erosion cannot be followed by ordinary terminal growth. [S9] |

Acquisitions and dividends are not separate forecast items. Management has identified M&A as a potential use of capital, but the modeled paths do not require acquired revenue. If the 2030 targets require acquisitions, the operating forecasts or funding schedules would need revision.

## Owner-cash and valuation mechanics

For every operating outcome:

\[
\text{Owner cash}
=\text{NI attributable to common}
+\text{D\&A}
-\text{capex}
-\Delta\text{working capital}
-\text{other reinvestment}
+\text{net borrowing}
\]

\[
\text{Net borrowing}_t
=L\times(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

Interest is charged on opening principal debt. Invested capital rolls forward by net investment; debt rolls forward by net borrowing. Negative owner cash is treated as owner funding at `r` without changing shares.

The complete decimal calculation is reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/HONA/HONA-20261115T074401Z-3278/workings/03-model-dcf.ps1). Displayed schedules are rounded to `$0.1 million`; valuation uses unrounded figures.

# O1 — Platform compounding

O1 assumes supply qualifications and insourcing restore allocation during 2027–28, while installed positions, RMUs and platform wins convert into aftermarket and defense revenue. Segment growth fades to 3% by period 10; E&PS margin recovers to 23%.

## O1 income schedule

| P | End date | ES | E&PS | CS | Revenue | Adj. EBIT | Normalized EBIT | Interest | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,695.1 | 6,481.8 | 5,848.5 | 20,025.4 | 4,994.0 | 4,428.6 | 800.3 | 689.4 | 2,898.9 |
| 2 | 2028-11-15 | 8,310.7 | 7,000.3 | 6,374.9 | 21,685.9 | 5,571.5 | 4,977.9 | 858.0 | 803.4 | 3,273.1 |
| 3 | 2029-11-15 | 8,934.0 | 7,525.4 | 6,884.9 | 23,344.2 | 6,172.5 | 5,550.6 | 924.8 | 925.2 | 3,654.0 |
| 4 | 2030-11-15 | 9,559.3 | 8,052.1 | 7,401.2 | 25,012.7 | 6,760.7 | 6,110.4 | 984.0 | 1,050.9 | 4,025.5 |
| 5 | 2031-11-15 | 10,180.7 | 8,535.3 | 7,882.3 | 26,598.3 | 7,323.6 | 6,646.4 | 1,039.6 | 1,177.4 | 4,376.2 |
| 6 | 2032-11-15 | 10,689.7 | 8,962.0 | 8,276.4 | 27,928.2 | 7,764.3 | 7,289.5 | 1,089.3 | 1,302.0 | 4,842.3 |
| 7 | 2033-11-15 | 11,170.8 | 9,365.3 | 8,648.9 | 29,185.0 | 8,189.0 | 7,692.8 | 1,113.4 | 1,381.7 | 5,139.3 |
| 8 | 2034-11-15 | 11,617.6 | 9,739.9 | 8,994.8 | 30,352.4 | 8,516.5 | 8,000.5 | 1,135.0 | 1,441.8 | 5,363.1 |
| 9 | 2035-11-15 | 12,024.2 | 10,080.8 | 9,309.6 | 31,414.7 | 8,814.6 | 8,280.5 | 1,157.7 | 1,495.8 | 5,564.2 |
| 10 | 2036-11-15 | 12,385.0 | 10,383.3 | 9,588.9 | 32,357.1 | 9,079.0 | 8,529.0 | 1,190.0 | 1,541.2 | 5,733.1 |

## O1 owner-cash and balance-sheet roll

| P | NI | D&A | Capex | ΔWC | Other | Net investment | Net borrowing | Owner cash | End WC | End debt | End IC | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,898.9 | 540.7 | 761.0 | 412.1 | 300.4 | 932.7 | 1,154.6 | 3,120.8 | 3,204.1 | 17,159.6 | 13,741.7 | 2,848.4 |
| 2 | 3,273.1 | 607.2 | 867.4 | 265.7 | 260.2 | 786.1 | 973.2 | 3,460.1 | 3,469.7 | 18,132.7 | 14,527.9 | 2,882.6 |
| 3 | 3,654.0 | 677.0 | 933.8 | 148.6 | 233.4 | 638.8 | 790.8 | 3,806.0 | 3,618.4 | 18,923.6 | 15,166.7 | 2,894.1 |
| 4 | 4,025.5 | 725.4 | 950.5 | 133.6 | 200.1 | 558.8 | 691.7 | 4,158.4 | 3,751.9 | 19,615.2 | 15,725.5 | 2,886.1 |
| 5 | 4,376.2 | 744.8 | 930.9 | 104.8 | 159.6 | 450.6 | 557.8 | 4,483.4 | 3,856.8 | 20,173.1 | 16,176.1 | 2,840.2 |
| 6 | 4,842.3 | 754.1 | 921.6 | 53.2 | 139.6 | 360.4 | 446.1 | 4,928.0 | 3,909.9 | 20,619.2 | 16,536.5 | 2,849.4 |
| 7 | 5,139.3 | 758.8 | 933.9 | 30.0 | 116.7 | 321.9 | 398.4 | 5,215.9 | 3,940.0 | 21,017.6 | 16,858.4 | 2,752.7 |
| 8 | 5,363.1 | 758.8 | 971.3 | 5.8 | 121.4 | 339.7 | 420.5 | 5,443.9 | 3,945.8 | 21,438.2 | 17,198.1 | 2,622.4 |
| 9 | 5,564.2 | 785.4 | 1,005.3 | 138.1 | 125.7 | 483.7 | 598.7 | 5,679.3 | 4,083.9 | 22,036.9 | 17,681.8 | 2,497.0 |
| 10 | 5,733.1 | 808.9 | 1,035.4 | 122.5 | 129.4 | 478.4 | 592.3 | 5,846.9 | 4,206.4 | 22,629.1 | 18,160.2 | 2,346.4 |

# O2 — Installed-base conversion

O2 assumes gradual supply normalization and conversion of retained installed positions, but not enough new-program contribution to achieve the full O1 compounding mechanism. Growth fades to 3%; E&PS margin reaches 20%.

## O2 income schedule

| P | End date | ES | E&PS | CS | Revenue | Adj. EBIT | Normalized EBIT | Interest | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,570.3 | 6,375.9 | 5,707.5 | 19,653.7 | 4,830.4 | 4,271.3 | 800.3 | 659.5 | 2,772.2 |
| 2 | 2028-11-15 | 8,024.5 | 6,726.5 | 6,049.9 | 20,801.0 | 5,196.5 | 4,617.9 | 848.8 | 735.0 | 2,992.5 |
| 3 | 2029-11-15 | 8,465.9 | 7,062.9 | 6,382.6 | 21,911.4 | 5,562.2 | 4,964.7 | 905.0 | 811.9 | 3,204.0 |
| 4 | 2030-11-15 | 8,889.2 | 7,380.7 | 6,701.8 | 22,971.7 | 5,886.5 | 5,271.0 | 956.7 | 884.4 | 3,383.9 |
| 5 | 2031-11-15 | 9,289.2 | 7,675.9 | 7,003.4 | 23,968.5 | 6,199.4 | 5,566.9 | 1,004.2 | 958.2 | 3,556.6 |
| 6 | 2032-11-15 | 9,660.8 | 7,944.6 | 7,283.5 | 24,888.9 | 6,496.9 | 6,073.7 | 1,046.3 | 1,055.8 | 3,921.9 |
| 7 | 2033-11-15 | 9,998.9 | 8,198.8 | 7,538.4 | 25,736.1 | 6,719.7 | 6,282.2 | 1,068.8 | 1,094.8 | 4,067.1 |
| 8 | 2034-11-15 | 10,318.9 | 8,444.8 | 7,779.6 | 26,543.3 | 6,931.6 | 6,480.3 | 1,087.5 | 1,132.5 | 4,207.2 |
| 9 | 2035-11-15 | 10,628.4 | 8,698.1 | 8,013.0 | 27,339.6 | 7,139.5 | 6,674.7 | 1,102.5 | 1,170.2 | 4,347.4 |
| 10 | 2036-11-15 | 10,947.3 | 8,959.1 | 8,253.4 | 28,159.8 | 7,353.7 | 6,875.0 | 1,126.4 | 1,207.2 | 4,485.1 |

## O2 owner-cash and balance-sheet roll

| P | NI | D&A | Capex | ΔWC | Other | Net investment | Net borrowing | Owner cash | End WC | End debt | End IC | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,772.2 | 511.0 | 707.5 | 352.6 | 235.8 | 785.0 | 971.7 | 2,958.9 | 3,144.6 | 16,976.7 | 13,594.0 | 2,700.7 |
| 2 | 2,992.5 | 561.6 | 790.4 | 183.6 | 208.0 | 620.4 | 768.0 | 3,140.1 | 3,328.2 | 17,744.7 | 14,214.4 | 2,616.0 |
| 3 | 3,204.0 | 591.6 | 810.7 | 133.8 | 175.3 | 528.3 | 653.9 | 3,329.6 | 3,462.0 | 18,398.6 | 14,742.6 | 2,531.8 |
| 4 | 3,383.9 | 620.2 | 804.0 | 98.6 | 160.8 | 443.2 | 548.6 | 3,489.3 | 3,560.6 | 18,947.2 | 15,185.8 | 2,421.8 |
| 5 | 3,556.6 | 623.2 | 791.0 | 34.7 | 143.8 | 346.3 | 428.6 | 3,639.0 | 3,595.3 | 19,375.8 | 15,532.0 | 2,305.3 |
| 6 | 3,921.9 | 647.1 | 771.6 | 88.3 | 124.4 | 337.2 | 417.4 | 4,002.1 | 3,683.6 | 19,793.2 | 15,869.2 | 2,314.1 |
| 7 | 4,067.1 | 643.4 | 772.1 | 48.2 | 102.9 | 279.8 | 346.4 | 4,133.6 | 3,731.7 | 20,139.5 | 16,149.0 | 2,181.6 |
| 8 | 4,207.2 | 663.6 | 796.3 | −15.7 | 106.2 | 223.2 | 276.3 | 4,260.3 | 3,716.1 | 20,415.9 | 16,372.2 | 2,052.2 |
| 9 | 4,347.4 | 683.5 | 820.2 | 111.5 | 109.4 | 357.5 | 442.6 | 4,432.5 | 3,827.5 | 20,858.4 | 16,729.8 | 1,948.8 |
| 10 | 4,485.1 | 704.0 | 844.8 | 114.8 | 112.6 | 368.3 | 455.9 | 4,572.7 | 3,942.4 | 21,314.3 | 17,098.0 | 1,835.1 |

# O3 — Supplier trap

O3 preserves demand and installed positions but assumes castings, forgings, bearings and machining remain binding through 2028. Inventory, qualification and resilience investment rise while OE mix and production inefficiency suppress margins.

## O3 income schedule

| P | End date | ES | E&PS | CS | Revenue | Adj. EBIT | Normalized EBIT | Interest | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,383.2 | 6,164.0 | 5,519.4 | 19,066.6 | 3,455.9 | 2,906.7 | 800.3 | 400.2 | 1,668.1 |
| 2 | 2028-11-15 | 7,530.9 | 6,164.0 | 5,574.6 | 19,269.5 | 3,376.7 | 2,824.1 | 878.8 | 379.3 | 1,527.4 |
| 3 | 2029-11-15 | 7,681.5 | 6,225.7 | 5,658.2 | 19,565.4 | 3,496.6 | 2,939.0 | 964.4 | 394.9 | 1,540.6 |
| 4 | 2030-11-15 | 7,873.5 | 6,350.2 | 5,799.6 | 20,023.4 | 3,713.6 | 3,148.2 | 1,038.7 | 432.4 | 1,637.0 |
| 5 | 2031-11-15 | 8,109.8 | 6,508.9 | 5,973.6 | 20,592.3 | 3,957.9 | 3,382.9 | 1,097.9 | 479.9 | 1,764.0 |
| 6 | 2032-11-15 | 8,393.6 | 6,704.2 | 6,182.7 | 21,280.5 | 4,233.4 | 3,871.6 | 1,139.0 | 573.9 | 2,116.3 |
| 7 | 2033-11-15 | 8,687.4 | 6,905.3 | 6,399.1 | 21,991.8 | 4,522.6 | 4,148.8 | 1,155.3 | 628.6 | 2,320.9 |
| 8 | 2034-11-15 | 8,965.4 | 7,112.5 | 6,603.9 | 22,681.7 | 4,814.8 | 4,429.2 | 1,165.8 | 685.3 | 2,532.7 |
| 9 | 2035-11-15 | 9,234.3 | 7,325.9 | 6,802.0 | 23,362.2 | 5,112.7 | 4,715.5 | 1,172.6 | 744.0 | 2,752.2 |
| 10 | 2036-11-15 | 9,511.4 | 7,545.6 | 7,006.0 | 24,063.0 | 5,424.1 | 5,015.0 | 1,194.3 | 802.3 | 2,970.2 |

## O3 owner-cash and balance-sheet roll

| P | NI | D&A | Capex | ΔWC | Other | Net investment | Net borrowing | Owner cash | End WC | End debt | End IC | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,668.1 | 514.8 | 762.7 | 640.0 | 381.3 | 1,269.2 | 1,571.1 | 1,970.0 | 3,432.0 | 17,576.1 | 14,078.2 | 1,798.1 |
| 2 | 1,527.4 | 558.8 | 828.6 | 421.9 | 385.4 | 1,077.1 | 1,333.3 | 1,783.6 | 3,853.9 | 18,909.4 | 15,155.3 | 1,485.9 |
| 3 | 1,540.6 | 587.0 | 841.3 | 254.8 | 352.2 | 861.4 | 1,066.3 | 1,745.5 | 4,108.7 | 19,975.6 | 16,016.6 | 1,327.2 |
| 4 | 1,637.0 | 620.7 | 821.0 | 96.2 | 300.4 | 596.8 | 738.7 | 1,779.0 | 4,204.9 | 20,714.4 | 16,613.4 | 1,234.7 |
| 5 | 1,764.0 | 638.4 | 782.5 | −86.4 | 247.1 | 304.8 | 377.3 | 1,836.5 | 4,118.5 | 21,091.7 | 16,918.2 | 1,163.4 |
| 6 | 2,116.3 | 638.4 | 744.8 | −75.2 | 212.8 | 244.0 | 302.1 | 2,174.3 | 4,043.3 | 21,393.8 | 17,162.2 | 1,257.2 |
| 7 | 2,320.9 | 637.8 | 703.7 | −84.8 | 175.9 | 157.1 | 194.5 | 2,358.3 | 3,958.5 | 21,588.3 | 17,319.4 | 1,244.6 |
| 8 | 2,532.7 | 635.1 | 680.5 | −102.6 | 158.8 | 101.5 | 125.7 | 2,556.9 | 3,855.9 | 21,713.9 | 17,420.9 | 1,231.7 |
| 9 | 2,752.2 | 630.8 | 700.9 | 115.7 | 140.2 | 325.9 | 403.5 | 2,829.7 | 3,971.6 | 22,117.4 | 17,746.8 | 1,244.2 |
| 10 | 2,970.2 | 649.7 | 721.9 | 119.1 | 144.4 | 335.7 | 415.6 | 3,050.1 | 4,090.7 | 22,533.0 | 18,082.5 | 1,224.0 |

# O4 — Franchise erosion

O4 assumes customers qualify alternatives or HONA loses selectable content, price or aftermarket retention. Revenue declines through 2030 and then remains flat. Margin recovery after period 5 reflects completion of retrenchment, not renewed revenue growth.

## O4 income schedule

| P | End date | ES | E&PS | CS | Revenue | Adj. EBIT | Normalized EBIT | Interest | Tax | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,071.4 | 5,952.2 | 5,378.3 | 18,401.9 | 2,413.7 | 1,875.9 | 800.3 | 204.4 | 834.5 |
| 2 | 2028-11-15 | 6,930.0 | 5,773.6 | 5,270.7 | 17,974.3 | 2,126.7 | 1,596.1 | 829.0 | 149.6 | 581.5 |
| 3 | 2029-11-15 | 6,860.7 | 5,658.1 | 5,165.3 | 17,684.1 | 1,919.9 | 1,394.3 | 856.3 | 107.6 | 395.0 |
| 4 | 2030-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 1,792.8 | 1,269.0 | 876.1 | 80.5 | 277.2 |
| 5 | 2031-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 1,848.8 | 1,325.0 | 892.0 | 90.9 | 306.9 |
| 6 | 2032-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 1,964.7 | 1,665.9 | 907.6 | 159.2 | 563.9 |
| 7 | 2033-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 2,080.5 | 1,781.8 | 912.3 | 182.6 | 651.7 |
| 8 | 2034-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 2,196.4 | 1,897.6 | 918.2 | 205.7 | 738.6 |
| 9 | 2035-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 2,312.3 | 2,013.5 | 931.1 | 227.3 | 820.0 |
| 10 | 2036-11-15 | 6,860.7 | 5,601.6 | 5,113.7 | 17,575.9 | 2,312.3 | 2,013.5 | 946.4 | 224.1 | 807.9 |

## O4 owner-cash and balance-sheet roll

| P | NI | D&A | Capex | ΔWC | Other | Net investment | Net borrowing | Owner cash | End WC | End debt | End IC | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 834.5 | 515.3 | 460.0 | −31.7 | 552.1 | 465.1 | 575.8 | 945.1 | 2,760.3 | 16,580.8 | 13,274.1 | 862.6 |
| 2 | 581.5 | 521.3 | 395.4 | −154.0 | 449.4 | 169.5 | 209.9 | 621.9 | 2,606.3 | 16,790.6 | 13,443.7 | 518.1 |
| 3 | 395.0 | 530.5 | 353.7 | −130.5 | 353.7 | 46.3 | 57.4 | 406.0 | 2,475.8 | 16,848.0 | 13,490.0 | 308.7 |
| 4 | 277.2 | 527.3 | 351.5 | −103.0 | 263.6 | −15.2 | −18.8 | 273.6 | 2,372.7 | 16,829.3 | 13,474.9 | 189.9 |
| 5 | 306.9 | 509.7 | 369.1 | −87.9 | 210.9 | −17.6 | −21.8 | 302.8 | 2,284.9 | 16,807.5 | 13,457.3 | 191.8 |
| 6 | 563.9 | 492.1 | 386.7 | 0.0 | 175.8 | 70.3 | 87.0 | 580.6 | 2,284.9 | 16,894.5 | 13,527.6 | 335.7 |
| 7 | 651.7 | 474.5 | 404.2 | 0.0 | 158.2 | 87.9 | 108.8 | 672.6 | 2,284.9 | 17,003.3 | 13,615.5 | 355.0 |
| 8 | 738.6 | 457.0 | 421.8 | 87.9 | 140.6 | 193.3 | 239.3 | 784.6 | 2,372.7 | 17,242.6 | 13,808.8 | 378.0 |
| 9 | 820.0 | 439.4 | 439.4 | 87.9 | 140.6 | 228.5 | 282.8 | 874.3 | 2,460.6 | 17,525.5 | 14,037.3 | 384.4 |
| 10 | 807.9 | 439.4 | 439.4 | 0.0 | 140.6 | 140.6 | 174.1 | 841.4 | 2,460.6 | 17,699.5 | 14,177.9 | 337.6 |

# O5 — Debt restructuring

O5 replaces the operating terminal DCF with two years of pre-event owner funding and a zero common recovery `[J]`. The zero recovery reflects a central restructuring path in which `$16 billion` of debt, operating liabilities and remediation claims absorb enterprise value after market access fails. The current investment-grade ratings, staggered maturities, undrawn revolvers and lack of financial covenants are contrary evidence and are why this outcome retains only 1% probability. [S3, Note 9 and liquidity discussion]

| P | End date | Revenue | NI margin | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 17,500.0 | −8.0% | −1,400.0 | 525.0 | 262.5 | −525.0 | 525.0 | 0 | −1,137.5 | −1,038.2 |
| 2 | 2028-11-15 | 15,000.0 | −8.0% | −1,200.0 | 450.0 | 225.0 | −450.0 | 450.0 | 0 | −975.0 | −812.3 |
| Recovery | End of P2 | — | — | — | — | — | — | — | — | 0 | 0 |

Unfloored common value is `−$1.851 billion`, or `−$5.82 per share`. The common-equity floor binds, so reported O5 value is **$0.00 per share**. Excess cash is assumed consumed before restructuring and is not added again.

# Terminal economics and fade tests

Terminal cash is calculated from period 10 by growing revenue into period 11, holding period-10 margins and capital ratios, and calculating the period-11 owner-cash bridge. It is not a period-10 multiple.

| ID | Terminal growth | Revenue | Norm. EBIT | NOPAT | D&A | Capex | ΔWC | Other | Net investment | Net borrowing | Owner cash | Reinvestment rate | `g / rate` RONIC | NOPAT / P10 IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 33,327.9 | 8,784.8 | 6,940.0 | 833.2 | 1,066.5 | 126.2 | 133.3 | 492.8 | 610.0 | 6,025.2 | 7.1% | 42.2% | 38.2% |
| O2 | 3.0% | 29,004.6 | 7,081.2 | 5,594.2 | 725.1 | 870.1 | 118.3 | 116.0 | 379.3 | 469.5 | 4,717.1 | 6.8% | 44.2% | 32.7% |
| O3 | 3.0% | 24,784.9 | 5,165.5 | 4,080.7 | 669.2 | 743.5 | 122.7 | 148.7 | 345.8 | 428.0 | 3,152.2 | 8.5% | 35.4% | 22.6% |
| O4 | 0.0% | 17,575.9 | 2,013.5 | 1,590.7 | 439.4 | 439.4 | 0.0 | 140.6 | 140.6 | 174.1 | 833.9 | 8.8% | 0.0% | 11.2% |

The 9.56% hurdle is below the O1–O3 implied returns on new capital. The named structural moat supporting those returns is the Research-stage **switching-cost and lock-in moat across the company**: certified installed equipment creates recertification, downtime, engineering, inventory and technician-retraining costs, while HONA can sell aftermarket parts, repairs, upgrades and data with modest incremental tangible capital. The moat remains operative beyond period 10 in O1–O3. O3 earns less because supply constraints absorb more working capital and capex.

O4’s growth-based RONIC is zero because terminal growth is zero. Its 11.2% balance-sheet return is only modestly above `r` and represents residual harvesting of a weakened installed base, not an assumption that the eroded franchise resumes compounding.

A rough current-run-rate balance-sheet return is about 25.5% `[D]`: Q3 annualized adjusted EBIT less annualized acquisition amortization, SBC, environmental and trademark costs, taxed at 21%, divided by `$12.809 billion` invested capital. It is not a full-cycle standalone ROIC because HONA lacks a pre-spin operating balance sheet and does not disclose segment assets.

The pre-fade sensitivity holds period-5 segment growth, margins, D&A, capex, WC and other-reinvestment ratios through periods 6–10, while retaining each outcome’s terminal growth:

| ID | Base value | Pre-fade ratios held | Difference | Interpretation |
|---|---:|---:|---:|---|
| O1 | $204.08 | $218.30 | +$14.22 | Holding period-5 growth longer outweighs the loss of later capital-ratio fade |
| O2 | 164.69 | 169.89 | +5.20 | Same mechanism, smaller growth spread |
| O3 | 104.04 | 87.89 | −16.15 | Base path contains post-period-5 margin and supply recovery |
| O4 | 24.93 | 18.18 | −6.75 | Base path contains margin retrenchment after period 5; revenue remains flat |

# Valuation summary and sensitivities

| ID | PV periods 1–10 | PV terminal | Excess assets | Equity value | Per share | Per share, net borrowing = 0 | `r − 100 bp` | `r + 100 bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $27,419.5 | $36,859.5 | $558.0 | $64,837.0 | **$204.08** | $186.22 | $242.45 | $175.93 |
| O2 | 22,907.4 | 28,857.1 | 558.0 | 52,322.5 | **164.69** | 150.70 | 194.84 | 142.55 |
| O3 | 13,211.1 | 19,283.4 | 558.0 | 33,052.5 | **104.04** | 89.09 | 123.89 | 89.52 |
| O4 | 3,861.8 | 3,500.7 | 558.0 | 7,920.5 | **24.93** | 20.64 | 27.96 | 22.50 |
| O5 | −1,850.5 unfloored | 0 | 0 | 0 after floor | **0.00** | 0.00 | 0.00 after floor | 0.00 after floor |
| **Probability-weighted** | — | — | — | — | **$153.77** | **$139.25** | **$182.26** | **$132.86** |

The zero-net-borrowing sensitivity reruns debt, interest, taxes, owner cash and terminal value with the borrowing share set to zero; it is not merely the base value less forecast borrowing.

## Limitations

- The 123.79% financing share is an unusual mechanical result of separation debt and negative book equity. It drives debt upward even in O4 and is economically less plausible than management deleveraging, but the policy does not permit replacing it with a desired capital structure.
- HONA has only one post-spin quarterly balance sheet. Working-capital ratios and invested-capital returns are therefore less reliable than the filed income history.
- Other reinvestment is necessarily judgmental because supplier tooling, transition cash and environmental payments are not disclosed as a complete annual schedule.
- Environmental aggregate exposure could ultimately reach two to three times the `$815 million` accrual over more than two decades. The normalized expense and other-reinvestment assumptions may not capture its timing.
- The model assumes existing debt can be refinanced at the stated path. O5 separately captures loss of that access.
- No acquisition value or cost is included. If acquisitions are necessary to achieve O1 or O2, those outcomes require additional reinvestment and possibly a different financing path.
- The period between the latest balance sheet and valuation date is approximated because no November 15 balance sheet exists.

No outcome or probability changed from the Weigh stage; this is the first stage assigning per-share values, so there is no value-change ledger.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 25% | **$204.08** |
| O2 | Installed-base conversion | 49% | **$164.69** |
| O3 | Supplier trap | 20% | **$104.04** |
| O4 | Franchise erosion | 5% | **$24.93** |
| O5 | Debt restructuring | 1% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$153.77** |