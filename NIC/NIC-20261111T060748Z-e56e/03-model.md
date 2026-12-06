Constants — `r = 9.3900% = 4.9800%` U.S. nominal 10-year par yield observed 2026-11-10 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/10/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 4.4100%` implied U.S. ERP observed 2026-11-01, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date `2026-11-11`; diluted shares `21.397055m = 20.789055m` outstanding on 2026-10-29 `+ 0.608m` latest-quarter dilutive awards; excess assets `$199.235m`; invested capital `$2,127.755m = $2,234.240m equity + $92.750m debt − $199.235m excess assets`; `L = $92.750m / $2,127.755m = 4.359054%`; schedules are USD millions except ratios and per-share values. Share, balance-sheet and dilution inputs are from Nicolet’s [3Q26 Form 10-Q, cover, balance sheet and EPS Note 3](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

All primary sources were retrieved 2026-11-11 at approximately 00:51 CST. `S` means sourced fact, `D` derived amount and `J` judgment. Calculations use unrounded decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261111T060748Z-e56e/workings/03-model-dcf.ps1).

## Important correction to the weigh-stage economics

The weigh stage’s owner-cash-margin ranges did not explicitly fund the common capital required behind a growing bank balance sheet or replace CET1 removed with excess cash. That made its O1/O2 owner-cash ranges too high.

This model corrects that error by:

- Removing the `$199.235m` excess cash and its earnings, while adding the cash to equity value at time zero.
- Charging each outcome for the CET1 needed after that removal and for subsequent risk-weighted-asset growth.
- Treating deposits as operating funding rather than debt.
- Capitalizing new mortgage-servicing rights as other reinvestment.
- Leaving SBC in expense and never adding it back.

Consequently, period-1 owner-cash margins are only `2.50%` in O1 and `2.69%` in O2 because replacement CET1 is funded then. From periods 2–10, owner-cash margins are `25.15%–29.53%` in O1 and `21.27%–29.10%` in O2. The outcome mechanisms and probabilities remain unchanged because the correction concerns distributable cash, not the evidence choosing those outcomes.

## Period 1 construction

Period 1 runs from 2026-11-11 through 2027-11-11. The normalized latest-quarter annual run rate is:

- Revenue: `174.430×4 − 7.876×4 purchase accretion − 199.235×3.70% excess-cash income + 0.586×4 asset-loss normalization = $661.188m` (`D`).
- Net income: `67.790×4 − (31.504 accretion + 7.372 excess-cash income)×(1−21.5%) = $240.643m` (`D`).
- Net margin: `240.643 / 661.188 = 36.40%` (`D`).
- Net premises/equipment investment: `10.987×12/9 = $14.649m`; a quarterly figure is not disclosed.
- Disclosed intangible amortization: `5.959×4 = $23.836m`; this excludes separately undisclosed physical depreciation.

The reported quarter, core-income reconciliation, 23-bp accretion contribution and 3.70% other-earning-asset yield come from the [3Q26 10-Q, Tables 1A and 3 and net-interest discussion](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

The 50 days from November 11 through year-end contribute `$90.574m = 661.188×50/365` at the normalized current run rate. The remaining 315 days use each outcome’s 2027 driver set. Management gave no numerical revenue, expense, margin, capex or credit guidance; it said the completed conversion should make 4Q26 a cleaner indication of earnings. [Nicolet, “Third Quarter 2026 Earnings,” management commentary](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm).

The transaction presentation’s older fully phased illustrations were approximately 4.3% NIM, 1.8% ROA, 23% ROTCE, `$38m` pretax savings, and a `$8.5m` annual Durbin impact phased 50% in 2027. They are targets, not current guidance. [Nicolet/MidWestOne merger presentation, slides 9–10 and 16](https://www.sec.gov/Archives/edgar/data/1174850/000117485025000056/exhibit992nicmofgmergerp.htm).

### O1 period 1

| Line | O1 forecast | Current guidance | Latest run rate excluding one-offs | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 677.24 | None | 661.19 | `$38m` savings program and `$3.70m` period-matched Durbin loss embedded |
| Net margin | 36.78% | None | 36.40% | Older target: 4.3% NIM and 1.8% ROA |
| Capex | 16.93 | None | 14.65, 9M annualized | None |
| D&A | 34.50 | None | 23.84 intangible-only lower bound | Filed amortization schedule implies about 29.08 for this twelve-month period |
| Tax | 21.5%; 68.23 | None | 21.5% normalized | Company uses 21.5% in its 2026 core reconciliation |

### O2 period 1

| Line | O2 forecast | Current guidance | Latest run rate excluding one-offs | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 649.14 | None | 661.19 | Savings and `$3.70m` Durbin loss embedded |
| Net margin | 33.33% | None | 36.40% | Older 4.3% NIM/1.8% ROA target not assumed sustainable |
| Capex | 15.58 | None | 14.65 | None |
| D&A | 34.27 | None | 23.84 intangible-only lower bound | Filed amortization schedule |
| Tax | 21.5%; 59.25 | None | 21.5% normalized | 21.5% |

### O3 period 1

| Line | O3 forecast | Current guidance | Latest run rate excluding one-offs | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 591.63 | None | 661.19 | Savings fail to offset attrition and `$3.70m` Durbin loss |
| Net margin | 26.27% | None | 36.40% | Transaction profitability target missed |
| Capex | 11.83 | None | 14.65 | None |
| D&A | 33.81 | None | 23.84 intangible-only lower bound | Filed amortization schedule |
| Tax | 21.5%; 42.57 | None | 21.5% normalized | 21.5% |

O3 revenue is 10.52% below the run rate. This is required by the outcome’s mechanism: relationship deposits contract 6%, loans contract 3%, fee income contracts 2%, and ex-accretion NIM falls to 3.55%.

### O4 period 1

| Line | O4 forecast | Current guidance | Latest run rate excluding one-offs | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 618.89 | None | 661.19 | Savings partly retained; Durbin embedded |
| Net margin | 21.10% | None | 36.40% | Profitability target missed because provision reaches 0.75% of average loans |
| Capex | 11.14 | None | 14.65 | None |
| D&A | 34.03 | None | 23.84 intangible-only lower bound | Filed amortization schedule |
| Tax | 21.5%; 35.76 | None | 21.5% normalized | 21.5% |

### O5 period 1

O5 is valued through the resolution mechanism rather than an operating DCF. Revenue, accounting margin, capex, D&A and tax are not valuation inputs; all pre-event earnings are retained and the common receipt is zero.

The last balance sheet is dated 2026-09-30. No later balance sheet establishes cash generated or spent from October 1 through November 10. Those 41 days are not counted as a future receipt; September 30 balances are used as the valuation-date proxy. The resulting undisclosed balance movement is a limitation.

## Common model mechanics

Opening operating earning assets are `$13,282.435m`: `$301.296m` minimum operating cash, `$1,980.623m` AFS securities, `$118.067m` other investments and `$10,882.449m` loans. Opening deposits are `$12,596.635m`, or 94.84% of operating earning assets. Deposit costs remain inside NIM.

Owner cash in every operating outcome is:

\[
\text{normalized common NI}+\text{D\&A}-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}.
\]

Conventional working capital is zero because loans, securities and deposits are the operating balance sheet. Other reinvestment comprises required CET1 and capitalized servicing rights. Net borrowing is `L×(capex−D&A+other reinvestment)`.

## O1 — Platform Compounding

Relationships are retained, organic loans and deposits exceed the platform test, ex-accretion NIM stays 3.8%–4.1%, and efficiency remains within the outcome thresholds. Value is `$142.16/share`; setting net borrowing to zero gives `$139.69/share`.

### Income statement and operating balances

| P | End | Earning assets | Loans | Deposits | NIM | NII | Fees | Revenue | Debt interest | OpEx | Provision | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,813.73 | 11,372.16 | 13,100.50 | 4.00% | 541.92 | 135.31 | 677.24 | 5.68 | 348.78 | 11.13 | 68.23 | 249.11 |
| 2 | 2028-11-11 | 14,573.49 | 12,054.49 | 13,781.73 | 4.05% | 574.84 | 139.35 | 714.19 | 5.99 | 360.67 | 14.06 | 72.99 | 266.48 |
| 3 | 2029-11-11 | 15,447.90 | 12,777.76 | 14,539.72 | 4.10% | 615.44 | 147.69 | 763.13 | 5.93 | 377.75 | 18.62 | 78.85 | 287.91 |
| 4 | 2030-11-11 | 16,297.53 | 13,480.53 | 15,266.71 | 4.08% | 647.61 | 156.29 | 803.89 | 6.08 | 393.91 | 22.32 | 83.35 | 304.32 |
| 5 | 2031-11-11 | 17,112.41 | 14,154.56 | 15,953.71 | 4.05% | 676.55 | 164.52 | 841.08 | 6.30 | 412.13 | 24.87 | 86.88 | 317.20 |
| 6 | 2032-11-11 | 17,882.47 | 14,791.52 | 16,591.86 | 4.00% | 699.90 | 172.31 | 872.21 | 6.53 | 436.10 | 26.05 | 88.16 | 321.89 |
| 7 | 2033-11-11 | 18,597.76 | 15,383.18 | 17,172.57 | 3.95% | 720.48 | 179.54 | 900.03 | 6.71 | 463.51 | 27.16 | 88.01 | 321.34 |
| 8 | 2034-11-11 | 19,248.69 | 15,921.59 | 17,687.75 | 3.90% | 738.01 | 186.12 | 924.13 | 6.93 | 485.17 | 28.17 | 88.32 | 322.47 |
| 9 | 2035-11-11 | 19,874.27 | 16,439.04 | 18,218.38 | 3.85% | 753.12 | 192.45 | 945.57 | 7.13 | 505.88 | 29.12 | 88.27 | 322.29 |
| 10 | 2036-11-11 | 20,470.50 | 16,932.21 | 18,764.93 | 3.80% | 766.55 | 198.48 | 965.03 | 7.34 | 525.94 | 30.03 | 87.95 | 321.11 |

Debt interest is shown separately for transparency but is already deducted in reported-equivalent NII.

### Owner cash, balance-sheet roll and discounting

| P | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34.50 | 16.93 | 260.32 | 10.58 | 16.93 | 103.33 | 2,370.51 | 1.09 | 15.48 |
| 2 | 32.11 | 18.57 | 71.67 | 2.53 | 210.89 | 105.87 | 2,428.64 | 1.20 | 176.24 |
| 3 | 29.20 | 20.60 | 82.40 | 3.22 | 217.31 | 109.08 | 2,502.44 | 1.31 | 166.02 |
| 4 | 26.18 | 22.51 | 93.71 | 3.92 | 218.21 | 113.01 | 2,592.48 | 1.43 | 152.39 |
| 5 | 21.46 | 23.55 | 90.46 | 4.03 | 228.69 | 117.04 | 2,685.03 | 1.57 | 146.00 |
| 6 | 17.53 | 24.42 | 69.57 | 3.33 | 248.76 | 120.37 | 2,761.49 | 1.71 | 145.18 |
| 7 | 15.04 | 24.30 | 80.15 | 3.90 | 235.84 | 124.27 | 2,850.90 | 1.87 | 125.83 |
| 8 | 13.16 | 24.03 | 73.84 | 3.69 | 241.45 | 127.96 | 2,935.60 | 2.05 | 117.76 |
| 9 | 11.77 | 23.64 | 71.51 | 3.63 | 242.55 | 131.60 | 3,018.98 | 2.24 | 108.15 |
| 10 | 10.86 | 24.13 | 68.76 | 3.58 | 242.66 | 135.17 | 3,101.00 | 2.45 | 98.91 |

### Partition tests

Thresholds are O5 qualifying event; O4 rolling two-period NCO ≥2%, or two consecutive periods with NPA/assets ≥2%, provision ≥1% and ROA <0.75%; O3 two consecutive periods satisfying the funding/relationship and NIM/efficiency tests; O1 growth and operating tests.

| P | Rolling-2 NCO | NPA/assets | Provision/loans | ROA | Relationship index | Wholesale | NIM | Efficiency | CET1 | O5/O4/O3 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0.00% | 0.30% | 0.10% | 1.62% | 104.50 | 3.0% | 4.00% | 51.5% | 11.3% | 0/0/0 |
| 2 | 0.07% | 0.30% | 0.12% | 1.66% | 110.25 | 2.8% | 4.05% | 50.5% | 11.2% | 0/0/0 |
| 3 | 0.10% | 0.32% | 0.15% | 1.70% | 116.31 | 2.7% | 4.10% | 49.5% | 11.1% | 0/0/0 |
| 4 | 0.12% | 0.33% | 0.17% | 1.70% | 122.13 | 2.7% | 4.08% | 49.0% | 11.1% | 0/0/0 |
| 5 | 0.14% | 0.35% | 0.18% | 1.68% | 127.62 | 2.7% | 4.05% | 49.0% | 11.1% | 0/0/0 |
| 6 | 0.15% | 0.35% | 0.18% | 1.63% | 132.73 | 2.8% | 4.00% | 50.0% | 11.0% | 0/0/0 |
| 7 | 0.16% | 0.35% | 0.18% | 1.56% | 137.37 | 2.8% | 3.95% | 51.5% | 11.0% | 0/0/0 |
| 8 | 0.17% | 0.35% | 0.18% | 1.51% | 141.49 | 2.9% | 3.90% | 52.5% | 11.0% | 0/0/0 |
| 9 | 0.17% | 0.35% | 0.18% | 1.46% | 145.74 | 3.0% | 3.85% | 53.5% | 11.0% | 0/0/0 |
| 10 | 0.17% | 0.35% | 0.18% | 1.41% | 150.11 | 3.0% | 3.80% | 54.5% | 11.0% | 0/0/0 |

At period 3, loans are `$12,777.76m` versus the `$12,300.13m` 4%-annual-growth threshold from period 1, and relationship deposits are indexed at `116.31` versus `113.03`. The operating test passes periods 1–8, including three consecutive ends by period 3. Period 10 separately passes ROA ≥1.4%, NIM ≥3.6% and efficiency ≤58%.

## O2 — Mature Regional

Integration is adequate but growth, ROA and efficiency never satisfy O1. No adverse outcome test is met, so O2 is the residual. Value is `$98.49/share`; zero net borrowing gives `$96.96/share`.

### Income statement and operating balances

| P | End | Earning assets | Loans | Deposits | NIM | NII | Fees | Revenue | Debt interest | OpEx | Provision | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,614.50 | 11,154.51 | 12,848.57 | 3.85% | 517.77 | 131.38 | 649.14 | 5.68 | 357.03 | 16.53 | 59.25 | 216.34 |
| 2 | 2028-11-11 | 14,022.93 | 11,489.15 | 13,169.78 | 3.80% | 525.11 | 131.13 | 656.24 | 5.91 | 367.50 | 22.64 | 57.21 | 208.89 |
| 3 | 2029-11-11 | 14,443.62 | 11,833.82 | 13,499.03 | 3.75% | 533.75 | 134.80 | 668.55 | 5.75 | 381.07 | 29.15 | 55.54 | 202.78 |
| 4 | 2030-11-11 | 14,840.82 | 12,159.25 | 13,836.50 | 3.72% | 544.69 | 138.75 | 683.44 | 5.78 | 392.98 | 29.99 | 56.00 | 204.47 |
| 5 | 2031-11-11 | 15,211.84 | 12,463.23 | 14,154.74 | 3.70% | 555.97 | 142.43 | 698.40 | 5.87 | 405.07 | 30.78 | 56.45 | 206.10 |
| 6 | 2032-11-11 | 15,592.13 | 12,774.81 | 14,480.30 | 3.68% | 566.79 | 146.20 | 712.99 | 5.97 | 417.10 | 31.55 | 56.83 | 207.51 |
| 7 | 2033-11-11 | 15,942.96 | 13,062.25 | 14,798.87 | 3.65% | 575.52 | 150.07 | 725.58 | 6.04 | 428.09 | 32.30 | 57.02 | 208.18 |
| 8 | 2034-11-11 | 16,301.67 | 13,356.15 | 15,124.44 | 3.62% | 583.63 | 154.03 | 737.66 | 6.15 | 438.91 | 33.02 | 57.13 | 208.60 |
| 9 | 2035-11-11 | 16,668.46 | 13,656.66 | 15,457.18 | 3.60% | 593.46 | 158.09 | 751.56 | 6.26 | 450.93 | 33.77 | 57.37 | 209.48 |
| 10 | 2036-11-11 | 17,043.50 | 13,963.93 | 15,797.24 | 3.58% | 603.44 | 162.26 | 765.70 | 6.39 | 459.42 | 34.53 | 58.43 | 213.33 |

### Owner cash, balance-sheet roll and discounting

| P | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34.27 | 15.58 | 226.66 | 9.07 | 17.43 | 101.82 | 2,335.72 | 1.09 | 15.94 |
| 2 | 31.65 | 15.75 | 34.66 | 0.82 | 190.95 | 102.63 | 2,354.48 | 1.20 | 159.57 |
| 3 | 28.44 | 16.05 | 35.30 | 1.00 | 180.88 | 103.63 | 2,377.39 | 1.31 | 138.18 |
| 4 | 25.22 | 16.40 | 46.07 | 1.62 | 168.84 | 105.26 | 2,414.64 | 1.43 | 117.91 |
| 5 | 20.32 | 16.76 | 43.54 | 1.74 | 167.86 | 107.00 | 2,454.63 | 1.57 | 107.17 |
| 6 | 16.25 | 17.11 | 30.18 | 1.35 | 177.82 | 108.35 | 2,485.67 | 1.71 | 103.78 |
| 7 | 13.64 | 16.69 | 41.46 | 1.94 | 165.61 | 110.29 | 2,530.17 | 1.87 | 88.36 |
| 8 | 11.67 | 16.97 | 42.42 | 2.08 | 162.96 | 112.37 | 2,577.89 | 2.05 | 79.48 |
| 9 | 10.22 | 17.29 | 43.40 | 2.20 | 161.22 | 114.57 | 2,628.35 | 2.24 | 71.88 |
| 10 | 9.27 | 17.61 | 44.40 | 2.30 | 162.88 | 116.87 | 2,681.09 | 2.45 | 66.39 |

### Partition tests

| P | Rolling-2 NCO | NPA/assets | Provision/loans | ROA | Relationship index | Wholesale | NIM | Efficiency | CET1 | O5/O4/O3 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0.00% | 0.40% | 0.15% | 1.42% | 102.00 | 4.0% | 3.85% | 55.0% | 11.2% | 0/0/0 |
| 2 | 0.13% | 0.45% | 0.20% | 1.34% | 104.55 | 4.5% | 3.80% | 56.0% | 11.1% | 0/0/0 |
| 3 | 0.19% | 0.50% | 0.25% | 1.26% | 107.16 | 5.0% | 3.75% | 57.0% | 11.0% | 0/0/0 |
| 4 | 0.23% | 0.50% | 0.25% | 1.23% | 109.84 | 5.0% | 3.72% | 57.5% | 11.0% | 0/0/0 |
| 5 | 0.25% | 0.50% | 0.25% | 1.21% | 112.37 | 5.0% | 3.70% | 58.0% | 11.0% | 0/0/0 |
| 6 | 0.25% | 0.50% | 0.25% | 1.19% | 114.95 | 5.0% | 3.68% | 58.5% | 10.9% | 0/0/0 |
| 7 | 0.25% | 0.50% | 0.25% | 1.17% | 117.48 | 5.0% | 3.65% | 59.0% | 10.9% | 0/0/0 |
| 8 | 0.25% | 0.50% | 0.25% | 1.15% | 120.07 | 5.0% | 3.62% | 59.5% | 10.9% | 0/0/0 |
| 9 | 0.25% | 0.50% | 0.25% | 1.13% | 122.71 | 5.0% | 3.60% | 60.0% | 10.9% | 0/0/0 |
| 10 | 0.25% | 0.50% | 0.25% | 1.12% | 125.41 | 5.0% | 3.58% | 60.0% | 10.9% | 0/0/0 |

O1 fails from period 1 because ROA is below 1.5%; organic loan and relationship growth are also below 4%. With no adverse test met, the O2 residual applies.

## O3 — Franchise Erosion

Customer and banker attrition reduce relationship deposits and linked loans; wholesale funding rises and efficiency deteriorates. Value is `$66.54/share`; zero borrowing gives `$66.05/share`.

### Income statement and operating balances

| P | End | Earning assets | Loans | Deposits | NIM | NII | Fees | Revenue | Debt interest | OpEx | Provision | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,016.79 | 10,555.98 | 11,966.80 | 3.55% | 466.81 | 124.82 | 591.63 | 5.68 | 366.81 | 26.80 | 42.57 | 155.45 |
| 2 | 2028-11-11 | 12,626.28 | 10,133.74 | 11,248.80 | 3.35% | 429.52 | 115.38 | 544.90 | 5.65 | 365.08 | 36.21 | 30.88 | 112.73 |
| 3 | 2029-11-11 | 12,373.76 | 9,829.72 | 10,798.84 | 3.20% | 400.00 | 111.18 | 511.18 | 5.41 | 362.94 | 44.92 | 22.21 | 81.11 |
| 4 | 2030-11-11 | 12,373.76 | 9,731.43 | 10,690.85 | 3.15% | 389.77 | 109.98 | 499.76 | 5.36 | 359.82 | 34.23 | 22.73 | 82.97 |
| 5 | 2031-11-11 | 12,497.49 | 9,780.08 | 10,690.85 | 3.20% | 397.94 | 111.17 | 509.11 | 5.33 | 356.37 | 29.27 | 26.54 | 96.92 |
| 6 | 2032-11-11 | 12,684.96 | 9,877.89 | 10,797.76 | 3.25% | 409.21 | 112.96 | 522.18 | 5.32 | 355.08 | 24.57 | 30.64 | 111.88 |
| 7 | 2033-11-11 | 12,875.23 | 9,976.66 | 10,905.74 | 3.25% | 415.35 | 114.78 | 530.14 | 5.32 | 355.19 | 24.82 | 32.28 | 117.85 |
| 8 | 2034-11-11 | 13,068.36 | 10,076.43 | 11,014.80 | 3.25% | 421.58 | 116.63 | 538.22 | 5.33 | 355.22 | 25.07 | 33.95 | 123.97 |
| 9 | 2035-11-11 | 13,264.39 | 10,177.19 | 11,124.95 | 3.25% | 427.91 | 118.51 | 546.42 | 5.34 | 355.17 | 25.32 | 35.67 | 130.25 |
| 10 | 2036-11-11 | 13,463.35 | 10,278.97 | 11,236.20 | 3.25% | 434.33 | 120.42 | 554.74 | 5.36 | 355.03 | 25.57 | 37.44 | 136.70 |

### Owner cash, balance-sheet roll and discounting

| P | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 33.81 | 11.83 | 128.11 | 4.63 | 53.94 | 97.38 | 2,233.88 | 1.09 | 49.31 |
| 2 | 30.76 | 10.35 | 4.62 | -0.69 | 127.84 | 96.69 | 2,218.09 | 1.20 | 106.83 |
| 3 | 27.18 | 9.20 | 4.45 | -0.59 | 94.05 | 96.10 | 2,204.56 | 1.31 | 71.85 |
| 4 | 23.75 | 9.00 | 4.40 | -0.45 | 92.88 | 95.65 | 2,194.21 | 1.43 | 64.86 |
| 5 | 18.80 | 9.67 | 4.45 | -0.20 | 101.40 | 95.44 | 2,189.53 | 1.57 | 64.74 |
| 6 | 14.73 | 10.44 | 4.52 | 0.01 | 111.66 | 95.45 | 2,189.76 | 1.71 | 65.17 |
| 7 | 12.08 | 10.60 | 4.59 | 0.14 | 114.87 | 95.59 | 2,192.87 | 1.87 | 61.29 |
| 8 | 10.08 | 10.76 | 4.67 | 0.23 | 118.85 | 95.82 | 2,198.23 | 2.05 | 57.97 |
| 9 | 8.58 | 10.93 | 4.74 | 0.31 | 123.48 | 96.13 | 2,205.31 | 2.24 | 55.05 |
| 10 | 7.58 | 11.09 | 4.82 | 0.36 | 128.73 | 96.49 | 2,213.65 | 2.45 | 52.47 |

### Partition tests

| P | Rolling-2 NCO | NPA/assets | Provision/loans | ROA | Relationship index | Wholesale | NIM | Efficiency | CET1 | O5/O4/O3 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0.00% | 0.50% | 0.25% | 1.04% | 94.00 | 9% | 3.55% | 62% | 10.9% | 0/0/0 |
| 2 | 0.19% | 0.60% | 0.35% | 0.78% | 87.42 | 13% | 3.35% | 67% | 10.5% | 0/0/0 |
| 3 | 0.26% | 0.75% | 0.45% | 0.57% | 83.05 | 15% | 3.20% | 71% | 10.2% | 0/0/1 |
| 4 | 0.29% | 0.80% | 0.35% | 0.59% | 81.39 | 14% | 3.15% | 72% | 10.2% | 0/0/1 |
| 5 | 0.27% | 0.70% | 0.30% | 0.69% | 81.39 | 12% | 3.20% | 70% | 10.3% | 0/0/1 |
| 6 | 0.24% | 0.60% | 0.25% | 0.78% | 82.20 | 10% | 3.25% | 68% | 10.4% | 0/0/1 |
| 7 | 0.24% | 0.60% | 0.25% | 0.81% | 83.02 | 9% | 3.25% | 67% | 10.4% | 0/0/1 |
| 8 | 0.24% | 0.60% | 0.25% | 0.84% | 83.85 | 8% | 3.25% | 66% | 10.4% | 0/0/1 |
| 9 | 0.24% | 0.60% | 0.25% | 0.87% | 84.69 | 8% | 3.25% | 65% | 10.4% | 0/0/1 |
| 10 | 0.24% | 0.60% | 0.25% | 0.90% | 85.54 | 8% | 3.25% | 64% | 10.4% | 0/0/1 |

The O3 condition is true at periods 2 and 3: relationship deposits are more than 10% below the base, wholesale funding exceeds 12%, NIM is below 3.4% and efficiency exceeds 65%. The two-consecutive-period test therefore resolves at period 3.

## O4 — Credit Impairment

Commercial and acquired-loan credit losses drive the path; no distressed recapitalization occurs. Value is `$53.51/share`; zero borrowing gives `$53.09/share`.

### Income statement and operating balances

| P | End | Earning assets | Loans | Deposits | NIM | NII | Fees | Revenue | Debt interest | OpEx | Provision | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,282.44 | 10,773.62 | 12,596.64 | 3.70% | 491.45 | 127.44 | 618.89 | 5.68 | 371.34 | 81.21 | 35.76 | 130.58 |
| 2 | 2028-11-11 | 12,751.14 | 10,234.94 | 12,344.70 | 3.45% | 449.08 | 119.21 | 568.29 | 5.59 | 363.70 | 210.09 | -1.18 | -4.32 |
| 3 | 2029-11-11 | 12,241.09 | 9,723.20 | 12,097.81 | 3.25% | 406.12 | 114.89 | 521.02 | 5.35 | 354.29 | 239.50 | -15.65 | -57.13 |
| 4 | 2030-11-11 | 11,996.27 | 9,528.73 | 11,976.83 | 3.20% | 387.80 | 113.66 | 501.46 | 5.29 | 351.02 | 144.39 | 1.30 | 4.75 |
| 5 | 2031-11-11 | 11,996.27 | 9,528.73 | 11,976.83 | 3.25% | 389.88 | 113.66 | 503.54 | 5.27 | 342.41 | 71.47 | 19.28 | 70.39 |
| 6 | 2032-11-11 | 12,116.23 | 9,624.02 | 12,096.60 | 3.30% | 397.86 | 114.88 | 512.74 | 5.25 | 333.28 | 47.88 | 28.29 | 103.29 |
| 7 | 2033-11-11 | 12,297.98 | 9,768.38 | 12,241.76 | 3.32% | 405.28 | 116.73 | 522.01 | 5.25 | 334.08 | 33.94 | 33.11 | 120.88 |
| 8 | 2034-11-11 | 12,482.45 | 9,914.91 | 12,388.66 | 3.33% | 412.59 | 118.61 | 531.20 | 5.26 | 339.97 | 29.52 | 34.77 | 126.94 |
| 9 | 2035-11-11 | 12,669.68 | 10,063.63 | 12,537.32 | 3.34% | 420.04 | 120.52 | 540.56 | 5.27 | 345.96 | 24.97 | 36.47 | 133.16 |
| 10 | 2036-11-11 | 12,859.73 | 10,214.58 | 12,687.77 | 3.35% | 427.62 | 122.45 | 550.07 | 5.29 | 352.04 | 25.35 | 37.13 | 135.55 |

### Owner cash, balance-sheet roll and discounting

| P | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34.03 | 11.14 | 105.80 | 3.61 | 51.29 | 96.36 | 2,210.66 | 1.09 | 46.89 |
| 2 | 30.95 | 9.09 | 4.77 | -0.74 | 12.02 | 95.62 | 2,193.58 | 1.20 | 10.05 |
| 3 | 27.26 | 7.82 | 4.60 | -0.65 | -42.93 | 94.97 | 2,178.73 | 1.31 | -32.79 |
| 4 | 23.76 | 7.52 | 4.55 | -0.51 | 15.93 | 94.46 | 2,167.04 | 1.43 | 11.13 |
| 5 | 18.76 | 8.06 | 4.55 | -0.27 | 76.28 | 94.19 | 2,160.88 | 1.57 | 48.70 |
| 6 | 14.65 | 9.23 | 4.60 | -0.04 | 104.08 | 94.16 | 2,160.05 | 1.71 | 60.74 |
| 7 | 12.02 | 9.92 | 4.67 | 0.11 | 118.42 | 94.27 | 2,162.62 | 1.87 | 63.18 |
| 8 | 10.02 | 10.62 | 4.74 | 0.23 | 121.83 | 94.50 | 2,167.97 | 2.05 | 59.42 |
| 9 | 8.53 | 10.81 | 4.82 | 0.31 | 126.37 | 94.81 | 2,175.07 | 2.24 | 56.34 |
| 10 | 7.54 | 11.00 | 4.90 | 0.36 | 127.56 | 95.18 | 2,183.43 | 2.45 | 51.99 |

### Partition tests

| P | Rolling-2 NCO | NPA/assets | Provision/loans | ROA | Relationship index | Wholesale | NIM | Efficiency | CET1 | O5/O4/O3 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0.00% | 1.20% | 0.75% | 0.87% | 99.00 | 5% | 3.70% | 60% | 10.5% | 0/0/0 |
| 2 | 2.15% | 2.20% | 2.00% | -0.03% | 97.02 | 6% | 3.45% | 64% | 9.3% | 0/1/0 |
| 3 | 2.38% | 2.80% | 2.40% | -0.40% | 95.08 | 7% | 3.25% | 68% | 8.7% | 0/1/0 |
| 4 | 1.92% | 2.40% | 1.50% | 0.03% | 94.13 | 7% | 3.20% | 70% | 9.0% | 0/1/0 |
| 5 | 1.18% | 1.80% | 0.75% | 0.52% | 94.13 | 6% | 3.25% | 68% | 9.5% | 0/0/0 |
| 6 | 0.65% | 1.20% | 0.50% | 0.76% | 95.07 | 5% | 3.30% | 65% | 10.0% | 0/0/0 |
| 7 | 0.45% | 0.90% | 0.35% | 0.87% | 96.21 | 5% | 3.32% | 64% | 10.2% | 0/0/0 |
| 8 | 0.35% | 0.70% | 0.30% | 0.90% | 97.37 | 5% | 3.33% | 64% | 10.3% | 0/0/0 |
| 9 | 0.27% | 0.60% | 0.25% | 0.93% | 98.53 | 5% | 3.34% | 64% | 10.4% | 0/0/0 |
| 10 | 0.24% | 0.60% | 0.25% | 0.95% | 99.72 | 5% | 3.35% | 64% | 10.4% | 0/0/0 |

Rolling two-period NCO reaches 2.15% at period 2, so O4 resolves then. CET1 remains above the regulatory O5 mechanism assumed by the partition; no distressed capital action occurs.

## O5 — Recap/Resolution

The representative path is an FDIC resolution or forced distressed recapitalization in period 2. All period-1 earnings and the research-stage excess cash are retained or consumed by losses. Common recovery is zero, a `J` rather than a sourced amount. The judgment is supported by shareholders ranking last after administrative expenses, deposits, senior liabilities and subordinated obligations under the FDIC distribution priority. [FDIC, “Dividends from Failed Banks,” Priority of Dividends](https://closedbanks.fdic.gov/dividends).

| P | End | Pre-event common receipt | Common recovery | Observable event | O5 pass |
|---:|---|---:|---:|---|---:|
| 1 | 2027-11-11 | 0.00 | N/A | Capital retained during accelerating stress | 0 |
| 2 | 2028-11-11 | 0.00 | 0.00 | FDIC resolution or forced distressed recapitalization | 1 |
| 3 | 2029-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 4 | 2030-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 5 | 2031-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 6 | 2032-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 7 | 2033-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 8 | 2034-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 9 | 2035-11-11 | 0.00 | 0.00 | Post-resolution | 1 |
| 10 | 2036-11-11 | 0.00 | 0.00 | Post-resolution | 1 |

Unfloored equity value is `$0`; the common-equity floor therefore reports `$0/share`.

## Terminal economics and valuation

The September 2026 FOMC median longer-run assumptions are 2.0% real GDP growth and 2.0% inflation, implying approximately 4.04% nominal growth before conservatism. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). Terminal growth is consequently held below nominal economic growth: 3.0% in O1, 2.5% in O2 and 1.5% in O3/O4.

Finite acquisition-intangible amortization ends in the terminal calculation. Physical depreciation remains 0.8% of revenue. Terminal owner cash is period-11 cash flow divided by `r−g`.

| Outcome | g | Terminal revenue | NI margin | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | Reinvestment rate | Implied RONC | Balance-sheet return | TV | PV of TV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 993.98 | 33.53% | 7.95 | 24.85 | 0 | 70.82 | 3.82 | 249.39 | 25.17% | 11.92% | 10.83% | 3,902.75 | 1,590.72 |
| O2 | 2.5% | 784.10 | 28.18% | 6.27 | 18.03 | 0 | 49.72 | 2.68 | 162.18 | 26.61% | 9.40% | 8.32% | 2,353.89 | 959.42 |
| O3 | 1.5% | 563.06 | 25.09% | 4.50 | 11.26 | 0 | 24.62 | 1.37 | 111.29 | 21.24% | 7.06% | 6.46% | 1,410.47 | 574.90 |
| O4 | 1.5% | 558.32 | 25.09% | 4.47 | 11.17 | 0 | 24.37 | 1.35 | 110.37 | 21.21% | 7.07% | 6.49% | 1,398.87 | 570.16 |
| O5 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | 0 | N/A | N/A | N/A | 0 | 0 |

Only O1 has a terminal return on new capital materially above `r`: 11.92% versus 9.39%. It rests on research’s structural moat, the national-bank charter and FDIC-insured deposit access, combined with the O1-observed retention tests. In 3Q26, core interest-bearing deposits cost 2.19% versus 4.15% for brokered deposits, demonstrating the funding benefit, although incumbent banks can share it. The relationship switching-cost moat is outcome-dependent and is not assumed in O2–O4. [3Q26 10-Q, average funding-cost table](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

### Sensitivities and equity bridge

“No fade” holds period-5 growth, NIM, efficiency, provision and capex ratios through periods 6–10 before applying the same terminal growth. Rate sensitivities change only `r`.

| Outcome | PV of explicit cash | PV of terminal | Excess assets | Unfloored equity | Per share | No net borrowing | No-fade ratios | r−100 bp | r+100 bp |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,251.95 | 1,590.72 | 199.24 | 3,041.91 | 142.16 | 139.69 | 167.32 | 167.47 | 123.68 |
| O2 | 948.66 | 959.42 | 199.24 | 2,107.32 | 98.49 | 96.96 | 104.28 | 113.33 | 87.36 |
| O3 | 649.53 | 574.90 | 199.24 | 1,423.67 | 66.54 | 66.05 | 55.78 | 74.88 | 60.05 |
| O4 | 375.64 | 570.16 | 199.24 | 1,145.04 | 53.51 | 53.09 | 32.40 | 61.46 | 47.41 |
| O5 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

The floor does not bind O1–O4. O5’s zero common recovery consumes the excess-asset amount, so it is not added again.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and classification | Uncertainty |
|---|---|---|---|---|---|
| Hurdle rate | Treasury 10-year + implied ERP | 9.39% throughout | All | Treasury 4.98% and Damodaran 4.41%; `S/D` | Market inputs change after valuation date |
| Operating earning assets | Cash minimum + securities + investments + loans | 13,282.435 opening | O1–O4 | 3Q26 balance sheet; `S/D` | Excludes loans held for sale |
| Excess assets | Unrestricted cash above 2% of assets | 199.235 | O1–O4 | Research calculation; `D/J` | Bank-level capital limits immediate distribution; replacement CET1 is modeled |
| Deposit operating funding | Deposits divided by operating earning assets | 94.84% opening | O1–O4 | 12,596.635 / 13,282.435; `D` | Mix varies with customer retention |
| CET1 reinvestment | Forecast CET1 × risk-weighted assets | 8.7%–11.3% by outcome | O1–O4 | Company CET1 capital 1,391.815 and ratio 11.3%; [3Q26 10-Q, Table 13](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm); `S/D/J` | RWA/earning-assets ratio held at 92.73% |
| Loan/asset growth | End-balance driver | O1 3%–6%; O2 2.25%–3%; O3 contraction then 1.5%; O4 stress contraction then 1.5% | By outcome | 3Q26 balance sheet and outcome mechanisms; `S/J` | Organic/acquired growth cannot be separated prospectively |
| NIM | Ex-purchase-accretion NIM after debt funding | O1 4.10%→3.80%; O2 3.85%→3.58%; O3 3.55%→3.25%; O4 3.70%→3.35% | By outcome | 3Q26 reported 4.19%, less 23-bp accretion; `S/D/J` | Rate and deposit beta are material |
| Fee income | Normalized noninterest income less Durbin | 131.144 opening; Durbin 3.70, 8.00, then 8.50 | O1–O4 | Merger presentation slide 16; `S/D` | Actual regulatory effective dates and transaction mix |
| Efficiency | Noninterest expense/revenue | 49%–72% paths | By outcome | 3Q26 efficiency 51.72% and five-year history; `S/J` | Integration and regulatory costs |
| SBC | Included in operating expense; never added back | 2.0% revenue O1/O2; 1.8% O3/O4 | O1–O4 | 3Q26 SBC 2.660; 9M26 12.989, including merger-related awards; `S/J` | Award expense was acquisition-affected |
| Provision | Provision/average loans | 0.10%–2.40% | By outcome | 3Q26 provision `$2m`, 79% commercial loan mix and outcome tests; `S/J` | Credit timing is inherently uncertain |
| Tax | Tax/pre-tax income, including negative benefits | 21.5% | O1–O4 | Company core reconciliation; actual 9M26 rate 21.3%; `S/J` | State mix and tax-law changes |
| Intangible/MSR amortization | Filed schedule matched to twelve-month periods | 29.08 declining to 3.14 | O1–O4 | [3Q26 10-Q, Note 7 future-amortization table](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm); `S/D` | Prepayments and asset sales may change MSR amortization |
| Physical depreciation | Revenue-based estimate | 0.8% revenue | O1–O4 | Pure depreciation not separately disclosed; `J` | Major remaining disclosure gap |
| Capex | Premises/equipment investment | 1.5%–2.8% revenue | By outcome | Five-year net capex range 0.45%–6.56%; `S/J` | Filing reports net rather than gross capex |
| MSR reinvestment | New capitalized servicing rights | 4% of fee income | O1–O4 | 9M26 capitalized rights 3.944 versus normalized fees; `S/D/J` | Origination and sale volumes |
| Working capital | Conventional current assets less liabilities | Zero | O1–O4 | Bank loans/deposits are operating balances; `J` | None if classifications remain consistent |
| Debt share | Debt/invested capital | 4.359054% | O1–O4 | Latest debt and operating IC; `D` | Management intends to redeem the notes |
| Debt rate | Interest on opening and rolled debt | 6.12%, then 5.80%, 5.60%, 5.575% | O1–O4 | Notes reset at SOFR +237.5 bp; 6.12% at 9/30/26. Long-run rate uses FOMC 3.2% + spread; `S/J` | Actual refinancing spread may differ |
| Terminal growth | Nominal perpetual growth | 3.0%, 2.5%, 1.5%, 1.5% | O1–O4 | Below FOMC longer-run nominal economy; `J` | Geographic and regulatory maturity |
| Shares | Constant diluted count | 21.397055 | All | Latest outstanding plus latest dilutive awards; `S/D` | No buyback accretion or future dilution modeled |

Management intended to redeem the `$92.750m` notes at the next interest-payment date; the base cases retain policy-required `L` and refinance sustainably. The zero-net-borrowing column shows the value without incremental debt financing. The filing describes the notes as due July 2031, currently 6.12%, and resetting at SOFR plus 237.5 bp. [3Q26 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm).

No acquisitions, dividends or repurchases are separate forecast cash flows. Shares remain fixed, and any owner funding shortfall is valued through owner cash at `r`.

## Partition confirmation

The tested order remains O5 → O4 → O3 → O1 → O2:

- O5 overrides every outcome upon resolution, default, formal capital restriction, forced distressed sale or loss-repair capital issuance.
- O4 captures severe credit impairment without O5.
- O3 captures two consecutive periods of relationship/funding erosion without O4/O5.
- O1 requires affirmative growth, profitability, efficiency and capital evidence.
- O2 receives every residual future.

No modeled path satisfies a higher-priority outcome’s tests: O1 and O2 meet no adverse test; O3 never meets O4; O4 meets its credit test before any franchise test; O5 triggers its qualifying event. The residual O2 rule covers all remaining futures.

The probabilities still sum exactly to `1.000000000`; no probability was inferred from the valuation results.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 0.33 → 0.33 | Not previously modeled → $142.16 |
| M2 | O2 | 0.45 → 0.45 | Not previously modeled → $98.49 |
| M3 | O3 | 0.12 → 0.12 | Not previously modeled → $66.54 |
| M4 | O4 | 0.08 → 0.08 | Not previously modeled → $53.51 |
| M5 | O5 | 0.02 → 0.02 | Not previously modeled → $0.00 |

The probability-weighted scenario value is `$103.50/share`. It is a scenario value, not a statistical expectation or a market-price-derived result.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | 0.33 | $142.16 |
| O2 | Mature Regional | 0.45 | $98.49 |
| O3 | Franchise Erosion | 0.12 | $66.54 |
| O4 | Credit Impairment | 0.08 | $53.51 |
| O5 | Recap/Resolution | 0.02 | $0.00 |