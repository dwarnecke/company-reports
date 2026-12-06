Constants — `r = 4.88%` Treasury 10-year nominal par yield (November 9, 2026, U.S. Treasury) `+ 4.41%` implied U.S. ERP, trailing-12-month adjusted payout (November 1, 2026, Damodaran) `= 9.29%`; valuation date November 10, 2026; diluted shares `392.746774 million`; excess assets `$1,511.7 million`; `L = $2,928.5 million debt / $6,918.8 million operating invested capital = 42.326704%`; schedules are USD millions except per-share amounts and percentages.

# Vertiv Holdings Co — Model

`[S]` denotes a sourced fact, `[D]` a reproduced calculation and `[J]` a judgment. Online sources were retrieved or re-opened November 10, 2026, approximately 3:50–4:02 p.m. CST. All calculations, including full-precision decimal discount factors, are reproducible in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/VRT/VRT-20261110T211347Z-4e38/workings/03-model-dcf.ps1:1).

The outcome definitions and probabilities are unchanged. No new evidence contradicted the Weigh stage.

## Common rate and starting balance sheet

The newest Treasury observation available before the valuation date is the November 9, 2026 nominal 10-year par yield of 4.88%. `[S: U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,” November 9, 2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)`

Damodaran’s November 1, 2026 monthly implied U.S. ERP is 4.41% using trailing-12-month earnings and adjusted payout. `[S: Aswath Damodaran, “Equity Risk Premiums,” homepage ERP banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)`

The policy-prescribed calculation is:

`r = 0.0488 + 0.0441 = 0.0929` `[D]`

Damodaran’s separate embedded Treasury rate and suggested sovereign-default adjustment are not used.

The starting operating balance sheet is:

| Item | Amount | Status |
|---|---:|---|
| September 30, 2026 equity | 5,502.0 | `[S]` |
| Less excess assets after the UIG cash payment | (1,511.7) | `[D/J]` |
| Operating common equity | 3,990.3 | `[D]` |
| Debt carrying amount | 2,928.5 | `[S]` |
| Operating invested capital | **6,918.8** | `[D]` |
| Minimum operating cash | 750.0 | `[J]` |
| Operating NWC | (420.9) | `[D]` |
| Opening long-lived operating assets, including UIG at cash cost | 6,589.7 | `[D]` |
| Financing share `L` | **42.326704%** | `[D]` |

The source balance sheet reports cash of $3,512.9 million, short-term investments of $198.8 million, debt of $2,928.5 million and equity of $5,502.0 million. `[S: Vertiv, Form 10-Q for September 30, 2026, balance sheet pp. 3–4 and Note 6 pp. 13–14](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm)`

The $1,511.7 million excess-asset amount remains an upper bound before the undisclosed KES consideration. The known $1.45 billion UIG cash payment is deducted. Restricted cash is excluded.

## Calculation method

For O1–O4:

- Regional revenue equals prior-period regional revenue multiplied by one plus that region’s nominal growth driver.
- Total volume growth is derived as `(1 + nominal growth) / (1 + price) − 1`.
- Normalized net income equals operating profit less interest on opening debt and tax. SBC and recurring acquired-intangible amortization remain expenses. Episodic restructuring, contingent-consideration marks, security gains and debt-extinguishment items are excluded from normalized margins.
- Ending NWC equals revenue multiplied by the outcome NWC ratio; working-capital investment is the change from the preceding balance.
- `Net investment = capex − D&A + working-capital investment + other identified reinvestment`.
- `Net borrowing = L × net investment`.
- `Owner cash = normalized NI + D&A − capex − working-capital investment − other reinvestment + net borrowing`.
- Long-lived assets roll as opening assets plus capex and other reinvestment less D&A.
- Operating invested capital equals $750 million operating cash plus NWC plus long-lived assets.
- Owner capital equals invested capital less debt.
- Debt is counted through interest and net borrowing and is not subtracted again.
- Excess assets are added once. Income on excess assets is excluded.
- Shares remain 392.746774 million with no buyback accretion or additional dilution.
- Dividends and acquisitions are not separate financing lines. Necessary acquisition, earnout, technology and capacity spending is included in “other identified reinvestment.”
- Owners fund any unfinanced shortfall; the negative flow is discounted at `r` with no share issuance.

Starting TTM regional revenue is $8,760.3 million Americas, $2,504.9 million APAC and $1,851.4 million EMEA, totaling $13,116.6 million. `[D: FY2025 + 9M26 − 9M25; Vertiv 2025 Form 10-K, segment note, and September 2026 10-Q, MD&A segment tables pp. 31–33]`

## Period 1 construction

P1 covers November 11, 2026 through November 10, 2027. No revenue or owner cash before the valuation date is counted as a future receipt.

The Q4 2026 midpoint is $4,413 million, or $17,652 million annualized. The model assigns `51/92 × $4,413 = $2,446.3 million` to November 11–December 31 and the remainder of each P1 revenue forecast to January 1–November 10, 2027. `[D]`

Vertiv guided to Q4 revenue of $4,313–$4,513 million, adjusted margin of 25.3%–26.3%, FY2026 revenue of $14,450–$14,850 million and capex of approximately 4% of revenue. Q3 revenue was $4,312.8 million, adjusted margin 25.2%, D&A $107.9 million and capex including software $141.8 million. `[S: Vertiv, Q3 2026 earnings release, guidance table pp. 1–2 and financial statements pp. 5–9](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm)`

The latest-balance-sheet treatment is:

- The known November 6 UIG payment is reflected by reducing excess assets by $1.45 billion.
- No credit is taken for undisclosed October 1–November 10 operating cash.
- September 30 operating NWC and debt are used as valuation-date proxies because no November 10 balance sheet exists. `[J]`
- Future owner cash starts November 11. The resulting 41-day balance-sheet timing mismatch is a limitation, particularly for customer advances and inventory.

## Assumption register

Arrays run P1 through P10.

| Assumption | Definition and values | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Regional growth, O1 | Americas `48,21,20,18,15,12,10,8,6,5%`; APAC `28,18,18,16,13,10,8,7,6,5%`; EMEA `23,20,18,16,13,10,8,7,6,5%` | O1 | `[J]` Sized to current orders, management’s 20%–22% 2025–30 organic framework and the affirmative share-gain partition test. Non-exclusive architectures and strong rivals make it uncertain. |
| Regional growth, O2 | Americas `40,14,11,9,7,6,5,4.5,4,4%`; APAC `25,12,10,8,6,5,5,4.5,4,4%`; EMEA `20,12,9,7,6,5,4,4,3.5,3.5%` | O2 | `[J]` Near-term backlog conversion followed by competitive normalization. |
| Regional growth, O3 | Americas `24,4,2,3,5,5,4.5,4,3.5,3.5%`; APAC `20,6,4,5,6,5,4.5,4,3.5,3.5%`; EMEA `10,5,3,4,5,5,4.5,4,3.5,3.5%` | O3 | `[J]` Market remains healthy, but company-specific conversion and qualification fail. |
| Regional growth, O4 | Americas `0,-20,-10,0,3,4,4,3.5,3,2.5%`; APAC `5,-15,-10,1,4,4,4,3.5,3,2.5%`; EMEA `-5,-18,-10,0,3,4,4,3.5,3,2.5%` | O4 | `[J]` Creates the required broad two-period contraction, followed by a slow recovery without restructuring. |
| Price | O1 `2,2,2,1.5,1.5,1,1,1,1,1%`; O2 `1.5,1.5,1,1,1,1,1,1,1,1%`; O3 `1,1,0.5,0.5,1,1,1,1,1,1%`; O4 `0,-2,-1,0,1,1,1,1,1,1%` | O1–O4 | `[J]` Vertiv does not disclose a complete price/volume bridge. |
| Operating margin | O1 `23.5,24.5,25.5,26.5,27,27,26.8,26.5,26,25.5%`; O2 `22.5,23,23.5,23.5,23,22.5,22,21.5,21,20.5%`; O3 `17,14.5,13,14,15,16,17,17.5,18,18%`; O4 `8,3,5,8,11,13,15,16,17,18%` | O1–O4 | `[J]` Against reported 2021–25 margins of 5.20%, 3.93%, 12.71%, 17.07% and 17.89%; TTM 20.14%; Q3 2026 reported 22.81%. |
| Adjusted-margin gap | O1/O2 approximately 2.0% fading to 1.5%; O3 2.5% fading to 1.8%; O4 3.0% fading to 1.8% | O1–O4 | `[J]` Anchored to Q3’s 25.2% adjusted versus 22.81% reported margin. Used only for partition tests. |
| D&A/revenue | O1 3.2% fading to 2.8%; O2 3.2% fading to 3.0%; O3 3.3%–3.6%, then 3.2%; O4 3.5%–4.5%, then 3.2% | O1–O4 | `[J]` History was 4.54%, 5.31%, 3.95%, 3.46% and 3.02%. |
| Capex/revenue | O1 4.0% fading to 3.2%; O2 3.8% fading to 3.2%; O3 3.5% falling to 2.8%, then 3.3%; O4 2.5%, 1.5%, 1.5%, then recovering to 3.3% | O1–O4 | `[J]` History was 1.69%–2.30%; current guidance is approximately 4%; management’s 2030 framework is 3%–4%. |
| Ending NWC/revenue | O1 `-1,0,0.5,1,1…%`; O2 `0,1,2,3,3.5,4,4…%`; O3 `6,8,8,7,6,5,5…%`; O4 `12,14,12,10,8,7,6,5,5,5%` | O1–O4 | `[J]` September NWC is negative because deferred revenue was $4,245.7 million. The 9M26 cash-flow statement shows $2,312.9 million of deferred-revenue inflow against $3,091.0 million of receivable and inventory use. `[S: September 2026 10-Q, pp. 4–5]` |
| Other reinvestment/revenue | O1 `5,5,2.5,2,2.5,2.7,2.8,2.9,3,3%`; O2 `3,3,2,2,2.5,3,3.5,3.8,4,4%`; O3 `3,3,2.5,2.5,3,3.5,3.8,4,4,4%`; O4 `0.5,0.5,0.5,1,1.5,2,2.5,2.8,3,3%` | O1–O4 | `[J]` Represents required acquisition, earnout, technology and capacity capital not captured by PP&E. Exact acquisition returns and future earnouts are not disclosed. |
| Tax | O1/O2 24%; O3 25%; O4 23% on positive pretax; no benefit on losses | O1–O4 | `[J]` Q3 reported rate was 23.15%; 2025 effective rate was 23.49%. Discrete benefits prevent a cleaner current-quarter normalization. |
| SBC/revenue | O1/O2 0.45% fading to 0.40%; O3 0.50%; O4 0.60% | O1–O4 | `[J]` Five-year history was 0.36%–0.46%. SBC remains expensed and is never added back. |
| Financing share | 42.326704% of net investment | O1–O4 | `[D]` Latest debt divided by operating invested capital. The $2.5 billion revolver had no drawings and $2.484 billion availability; maximum leverage covenant is 4.0×, optionally 4.5× after a qualifying acquisition. `[S: September 2026 10-Q, Note 6 and MD&A pp. 34–35]` |
| Interest rate | O1/O2 `5.2,5.5,6.0% thereafter`; O3 `5.2,5.5,6.5% thereafter`; O4 `5.2,8,8,8,7.5,7,6.5% thereafter` | O1–O4 | `[J]` Current notes range from 4.125% to 5.95%; $850 million matures in 2028. O3/O4 spreads reflect weakened but still available financing. `[S: September 2026 10-Q, Note 6]` |
| Terminal growth | O1 3.5%; O2 3.0%; O3 2.5%; O4 2.0% | O1–O4 | `[J]` The Federal Reserve’s longer-run inflation objective is 2%; CBO projects real GDP growth averaging 1.8% from 2027–36. Outcome growth is capped below or around nominal economic growth except O1’s moat-supported 3.5%. `[S: Federal Reserve, July 2026 Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm); [CBO, “Budget and Economic Outlook: 2026 to 2036,” economic outlook](https://www.cbo.gov/publication/62105)]` |
| Structural moat supporting excess terminal return | Installed-equipment switching costs and global service/distribution footprint | O1 and limited O2 | `[J based on Research]` Asset-specific qualifications, site records, downtime risk, more than 300 service centers and approximately 5,000 field engineers. It ends with equipment replacement, interoperability, third-party service or rival qualification. |
| O5 financing/recovery | No incremental borrowing; common recovery zero after P2 restructuring | O5 | `[J]` Ordinary financing is unavailable by the outcome definition. Current liquidity is contrary evidence supporting only the low 2% probability, not a recovery assumption. |

Management’s 2030 framework is from Vertiv’s May 2026 Investor Conference presentation, slides 38 and 47–50. `[S: Vertiv, “2026 Investor Conference,” May 19, 2026](https://s205.q4cdn.com/554782763/files/doc_presentations/2026/05/19/Vertiv-2026-Investor-Conference_May-19-2026.pdf)`

# O1 — Architecture leader

Representative path: commercial 800VDC, liquid cooling, service attachment and upstream UIG content produce measurable share gains. Value is **$257.60 per share**, versus **$240.56 with net borrowing set to zero**.

## O1 period 1

| Line | O1 forecast | Company guidance | Q3 annualized/run rate | P1 target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 18,448.7 | Q4 midpoint annualized: 17,652.0 | 17,251.2 | No P1 target; 2030 organic CAGR target is 20%–22% |
| Adjusted-margin proxy | 25.5% | Q4 midpoint 25.8% | 25.2% | 27%+ by 2030 |
| Capex | 737.9 / 4.0% | Approximately 586.0 / 4.0% | 567.2 annualized | 3%–4% by 2030 |
| D&A | 590.4 | None | 431.6 annualized | None |
| Tax rate | 24.0% | None | 23.15% reported | None |

P1 revenue is 4.5% above the annualized Q4 midpoint and 6.9% above the Q3 run rate, supported by O1’s share-gain mechanism and current order growth. Capex and D&A are more than 10% above the current annual run rate because capex remains 4% of a much larger revenue base and recent acquisitions/capacity spending raise depreciable and amortizable assets.

The derived P1 components are $2,446.3 million from the remaining guided Q4 days and $16,002.4 million from January 1–November 10, implying calendar-2027 revenue of $18,601.5 million. `[D]`

## O1 earnings and owner cash

| P | End date | Americas | APAC | EMEA | Revenue | Growth | Price | Volume | Op. margin | Op. profit | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 12,965.2 | 3,206.3 | 2,277.2 | 18,448.7 | 40.7% | 2.0% | 37.9% | 23.5% | 4,335.5 | 152.3 | 1,004.0 | 3,179.2 | 83.0 |
| 2 | 2028-11-10 | 15,687.9 | 3,783.4 | 2,732.7 | 22,204.0 | 20.4% | 2.0% | 18.0% | 24.5% | 5,440.0 | 191.5 | 1,259.6 | 3,988.9 | 99.9 |
| 3 | 2029-11-10 | 18,825.5 | 4,464.4 | 3,224.5 | 26,514.5 | 19.4% | 2.0% | 17.1% | 25.5% | 6,761.2 | 246.8 | 1,563.4 | 4,950.9 | 119.3 |
| 4 | 2030-11-10 | 22,214.1 | 5,178.7 | 3,740.5 | 31,133.3 | 17.4% | 1.5% | 15.7% | 26.5% | 8,250.3 | 272.4 | 1,914.7 | 6,063.2 | 140.1 |
| 5 | 2031-11-10 | 25,546.3 | 5,852.0 | 4,226.7 | 35,624.9 | 14.4% | 1.5% | 12.7% | 27.0% | 9,618.7 | 298.3 | 2,236.9 | 7,083.5 | 160.3 |
| 6 | 2032-11-10 | 28,611.8 | 6,437.1 | 4,649.4 | 39,698.4 | 11.4% | 1.0% | 10.3% | 27.0% | 10,718.6 | 328.4 | 2,493.6 | 7,896.5 | 166.7 |
| 7 | 2033-11-10 | 31,473.0 | 6,952.1 | 5,021.4 | 43,446.5 | 9.4% | 1.0% | 8.4% | 26.8% | 11,643.7 | 362.7 | 2,707.4 | 8,573.5 | 173.8 |
| 8 | 2034-11-10 | 33,990.8 | 7,438.8 | 5,372.9 | 46,802.4 | 7.7% | 1.0% | 6.7% | 26.5% | 12,402.6 | 400.1 | 2,880.6 | 9,122.0 | 187.2 |
| 9 | 2035-11-10 | 36,030.3 | 7,885.1 | 5,695.2 | 49,610.6 | 6.0% | 1.0% | 5.0% | 26.0% | 12,898.8 | 440.2 | 2,990.1 | 9,468.5 | 198.4 |
| 10 | 2036-11-10 | 37,831.8 | 8,279.3 | 5,980.0 | 52,091.1 | 5.0% | 1.0% | 4.0% | 25.5% | 13,283.2 | 483.7 | 3,071.9 | 9,727.6 | 208.4 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Ending NWC | Long-lived assets | Invested capital | Ending debt | Owner capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 590.4 | 737.9 | 236.4 | 922.4 | 553.0 | 2,425.7 | 13.1% | (184.5) | 7,659.7 | 8,225.2 | 3,481.5 | 4,743.8 | 2,219.5 |
| 2 | 688.3 | 888.2 | 184.5 | 1,110.2 | 632.6 | 3,126.9 | 14.1% | 0.0 | 8,969.8 | 9,719.8 | 4,114.1 | 5,605.7 | 2,617.9 |
| 3 | 795.4 | 1,007.6 | 132.6 | 662.9 | 426.5 | 4,369.8 | 16.5% | 132.6 | 9,844.7 | 10,727.3 | 4,540.5 | 6,186.8 | 3,347.5 |
| 4 | 902.9 | 1,120.8 | 178.8 | 622.7 | 431.5 | 5,475.3 | 17.6% | 311.3 | 10,685.3 | 11,746.7 | 4,972.0 | 6,774.7 | 3,837.8 |
| 5 | 997.5 | 1,246.9 | 44.9 | 890.6 | 501.5 | 6,400.1 | 18.0% | 356.2 | 11,825.3 | 12,931.6 | 5,473.5 | 7,458.1 | 4,104.8 |
| 6 | 1,111.6 | 1,349.7 | 40.7 | 1,071.9 | 571.7 | 7,117.5 | 17.9% | 397.0 | 13,135.4 | 14,282.4 | 6,045.3 | 8,237.1 | 4,176.8 |
| 7 | 1,216.5 | 1,433.7 | 37.5 | 1,216.5 | 622.7 | 7,725.0 | 17.8% | 434.5 | 14,569.1 | 15,753.6 | 6,668.0 | 9,085.6 | 4,148.0 |
| 8 | 1,310.5 | 1,497.7 | 33.6 | 1,357.3 | 667.9 | 8,211.8 | 17.5% | 468.0 | 16,113.6 | 17,331.6 | 7,335.9 | 9,995.7 | 4,034.6 |
| 9 | 1,389.1 | 1,587.5 | 28.1 | 1,488.3 | 725.8 | 8,479.5 | 17.1% | 496.1 | 17,800.4 | 19,046.5 | 8,061.7 | 10,984.7 | 3,812.0 |
| 10 | 1,458.6 | 1,666.9 | 24.8 | 1,562.7 | 760.1 | 8,691.9 | 16.7% | 520.9 | 19,571.5 | 20,842.4 | 8,821.9 | 12,020.5 | 3,575.3 |

## O1 partition tests

Higher-priority O5 and O4 tests are zero throughout. Every O3 indicator—quality, delivery, $500 million impairment, roadmap failure, consecutive sub-15% margin and consecutive sub-5% owner cash—is also zero.

`Share=1` means growth exceeds the served-market benchmark by at least two percentage points. `Persist` is the cumulative count of P6–P10 periods with owner-cash margin of at least 11%.

| P | Growth / market | Share | Adjusted margin | OCF margin | Commercial | Service | Persist | O1 by P5 | O1 final |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.7% / 18.0% | 0 | 25.5% | 13.1% | 0 | 0 | 0 | 0 | 0 |
| 2 | 20.4% / 17.0% | 1 | 26.3% | 14.1% | 1 | 1 | 0 | 0 | 0 |
| 3 | 19.4% / 16.0% | 1 | 27.2% | 16.5% | 1 | 1 | 0 | 0 | 0 |
| 4 | 17.4% / 15.0% | 1 | 28.0% | 17.6% | 1 | 1 | 0 | 0 | 0 |
| 5 | 14.4% / 13.0% | 0 | 28.5% | 18.0% | 1 | 1 | 0 | **1** | 0 |
| 6 | 11.4% / 11.0% | 0 | 28.5% | 17.9% | 1 | 1 | 1 | 1 | 0 |
| 7 | 9.4% / 9.0% | 0 | 28.3% | 17.8% | 1 | 1 | 2 | 1 | 0 |
| 8 | 7.7% / 7.0% | 0 | 28.0% | 17.5% | 1 | 1 | 3 | 1 | 0 |
| 9 | 6.0% / 5.0% | 0 | 27.5% | 17.1% | 1 | 1 | 4 | 1 | 0 |
| 10 | 5.0% / 4.0% | 0 | 27.0% | 16.7% | 1 | 1 | 5 | 1 | **1** |

## O1 terminal value

| Terminal item | Amount |
|---|---:|
| P11 revenue / growth | 53,914.3 / 3.5% |
| Operating margin / net income | 25.50% / 10,046.3 |
| D&A / capex | 1,509.6 / 1,725.3 |
| WC investment / other reinvestment | 18.2 / 1,617.4 |
| Net investment / net borrowing | 1,851.3 / 783.6 |
| Terminal owner cash | 8,978.6 |
| Reinvestment rate | 18.43% |
| `g / reinvestment rate` | 18.99% |
| Balance-sheet incremental return | 17.21% |
| Historical 2025 ROIC / `r` | 30.56% / 9.29% |
| PV explicit owner cash | 35,874.1 |
| PV terminal value | 63,786.1 |
| Excess assets | 1,511.7 |
| Equity value / per share | **101,171.9 / $257.60** |
| Per share, no net borrowing | **$240.56** |
| P5 ratios held through P10 and terminal | $271.57 |
| `r − 100 bp` / `r + 100 bp` | $315.48 / $216.91 |

Both terminal return measures exceed `r`. The justification is the structural, asset-specific installed-equipment switching/service moat and global service footprint identified in Research. The return remains far below Vertiv’s 2025 reported ROIC. Issued patents are time-boxed and do not support the terminal return.

# O2 — Balanced scaling

Representative path: backlog converts and the market grows, but open architectures and strong incumbents prevent lasting leadership economics. Value is **$124.87 per share**, versus **$112.40 without net borrowing**.

## O2 period 1

| Line | O2 forecast | Company guidance | Q3 annualized/run rate | P1 target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 17,617.2 | 17,652.0 annualized | 17,251.2 | No P1 target |
| Adjusted-margin proxy | 24.5% | 25.8% | 25.2% | 27%+ by 2030 |
| Capex | 669.5 / 3.8% | Approximately 586.0 / 4.0% | 567.2 | 3%–4% by 2030 |
| D&A | 563.8 | None | 431.6 | None |
| Tax rate | 24.0% | None | 23.15% reported | None |

Revenue is essentially equal to the annualized guidance midpoint. Capex and D&A exceed the current dollar run rate by more than 10% because the revenue base is larger; the capex ratio remains inside management’s 3%–4% framework.

P1 comprises $2,446.3 million of remaining Q4 revenue and $15,170.9 million in January–November 10, implying calendar-2027 revenue of $17,634.9 million. `[D]`

## O2 earnings and owner cash

| P | End date | Americas | APAC | EMEA | Revenue | Growth | Price | Volume | Op. margin | Op. profit | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 12,264.4 | 3,131.1 | 2,221.7 | 17,617.2 | 34.3% | 1.5% | 32.3% | 22.5% | 3,963.9 | 152.3 | 914.8 | 2,896.8 | 79.3 |
| 2 | 2028-11-10 | 13,981.4 | 3,506.9 | 2,488.3 | 19,976.6 | 13.4% | 1.5% | 11.7% | 23.0% | 4,594.6 | 185.6 | 1,058.2 | 3,350.8 | 89.9 |
| 3 | 2029-11-10 | 15,519.4 | 3,857.5 | 2,712.2 | 22,089.2 | 10.6% | 1.0% | 9.5% | 23.5% | 5,191.0 | 224.8 | 1,191.9 | 3,774.3 | 99.4 |
| 4 | 2030-11-10 | 16,916.1 | 4,166.1 | 2,902.1 | 23,984.4 | 8.6% | 1.0% | 7.5% | 23.5% | 5,636.3 | 244.4 | 1,294.1 | 4,097.8 | 107.9 |
| 5 | 2031-11-10 | 18,100.3 | 4,416.1 | 3,076.2 | 25,592.6 | 6.7% | 1.0% | 5.6% | 23.0% | 5,886.3 | 265.5 | 1,349.0 | 4,271.8 | 115.2 |
| 6 | 2032-11-10 | 19,186.3 | 4,636.9 | 3,230.0 | 27,053.2 | 5.7% | 1.0% | 4.7% | 22.5% | 6,087.0 | 288.2 | 1,391.7 | 4,407.1 | 113.6 |
| 7 | 2033-11-10 | 20,145.6 | 4,868.8 | 3,359.2 | 28,373.6 | 4.9% | 1.0% | 3.8% | 22.0% | 6,242.2 | 314.9 | 1,422.6 | 4,504.7 | 113.5 |
| 8 | 2034-11-10 | 21,052.2 | 5,087.9 | 3,493.6 | 29,633.6 | 4.4% | 1.0% | 3.4% | 21.5% | 6,371.2 | 342.9 | 1,446.8 | 4,581.5 | 118.5 |
| 9 | 2035-11-10 | 21,894.2 | 5,291.4 | 3,615.9 | 30,801.5 | 3.9% | 1.0% | 2.9% | 21.0% | 6,468.3 | 374.3 | 1,462.6 | 4,631.5 | 123.2 |
| 10 | 2036-11-10 | 22,770.0 | 5,503.0 | 3,742.4 | 32,015.5 | 3.9% | 1.0% | 2.9% | 20.5% | 6,563.2 | 408.3 | 1,477.2 | 4,677.7 | 128.1 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Ending NWC | Long-lived | Invested capital | Ending debt | Owner capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 563.8 | 669.5 | 420.9 | 528.5 | 446.6 | 2,288.3 | 13.0% | 0.0 | 7,223.9 | 7,973.9 | 3,375.1 | 4,598.8 | 2,093.8 |
| 2 | 639.3 | 719.2 | 199.8 | 599.3 | 372.0 | 2,843.9 | 14.2% | 199.8 | 7,903.1 | 8,852.9 | 3,747.1 | 5,105.8 | 2,381.0 |
| 3 | 684.8 | 773.1 | 242.0 | 441.8 | 326.8 | 3,328.9 | 15.1% | 441.8 | 8,433.3 | 9,625.0 | 4,074.0 | 5,551.1 | 2,550.1 |
| 4 | 743.5 | 815.5 | 277.7 | 479.7 | 351.1 | 3,619.5 | 15.1% | 719.5 | 8,984.9 | 10,454.4 | 4,425.0 | 6,029.4 | 2,537.0 |
| 5 | 767.8 | 844.6 | 176.2 | 639.8 | 377.9 | 3,756.9 | 14.7% | 895.7 | 9,701.5 | 11,347.2 | 4,802.9 | 6,544.3 | 2,409.5 |
| 6 | 811.6 | 865.7 | 186.4 | 811.6 | 445.3 | 3,800.3 | 14.0% | 1,082.1 | 10,567.2 | 12,399.3 | 5,248.2 | 7,151.1 | 2,230.2 |
| 7 | 851.2 | 908.0 | 52.8 | 993.1 | 466.7 | 3,868.8 | 13.6% | 1,134.9 | 11,617.0 | 13,502.0 | 5,714.9 | 7,787.0 | 2,077.4 |
| 8 | 889.0 | 948.3 | 50.4 | 1,126.1 | 523.1 | 3,868.8 | 13.1% | 1,185.3 | 12,802.4 | 14,737.7 | 6,238.0 | 8,499.7 | 1,900.8 |
| 9 | 924.0 | 985.6 | 46.7 | 1,232.1 | 567.3 | 3,858.4 | 12.5% | 1,232.1 | 14,096.0 | 16,078.1 | 6,805.3 | 9,272.8 | 1,734.5 |
| 10 | 960.5 | 1,024.5 | 48.6 | 1,280.6 | 589.7 | 3,874.2 | 12.1% | 1,280.6 | 15,440.7 | 17,471.3 | 7,395.0 | 10,076.3 | 1,593.6 |

## O2 partition tests

O5, O4 and every O3 indicator remain zero. Commercial deployments occur, but there is no verified share gain or improving service attachment, so O1 fails and O2 receives the residual at P10.

| P | Growth / market | Share | Adjusted margin | OCF margin | Commercial | Service | O1 by P5 | Residual pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 34.3% / 18.0% | 0 | 24.5% | 13.0% | 0 | 0 | 0 | 0 |
| 2 | 13.4% / 17.0% | 0 | 24.8% | 14.2% | 1 | 0 | 0 | 0 |
| 3 | 10.6% / 16.0% | 0 | 25.2% | 15.1% | 1 | 0 | 0 | 0 |
| 4 | 8.6% / 15.0% | 0 | 25.0% | 15.1% | 1 | 0 | 0 | 0 |
| 5 | 6.7% / 13.0% | 0 | 24.5% | 14.7% | 1 | 0 | 0 | 0 |
| 6 | 5.7% / 11.0% | 0 | 24.0% | 14.0% | 1 | 0 | 0 | 0 |
| 7 | 4.9% / 9.0% | 0 | 23.5% | 13.6% | 1 | 0 | 0 | 0 |
| 8 | 4.4% / 7.0% | 0 | 23.0% | 13.1% | 1 | 0 | 0 | 0 |
| 9 | 3.9% / 5.0% | 0 | 22.5% | 12.5% | 1 | 0 | 0 | 0 |
| 10 | 3.9% / 4.0% | 0 | 22.0% | 12.1% | 1 | 0 | 0 | **1** |

## O2 terminal value

| Terminal item | Amount |
|---|---:|
| Revenue / growth | 32,975.9 / 3.0% |
| Operating margin / net income | 20.50% / 4,800.4 |
| D&A / capex | 989.3 / 1,055.2 |
| WC investment / other reinvestment | 38.4 / 1,319.0 |
| Net investment / net borrowing | 1,423.4 / 602.5 |
| Terminal owner cash | 3,979.5 |
| Reinvestment rate | 29.65% |
| `g / reinvestment rate` | 10.12% |
| Balance-sheet incremental return | 8.62% |
| PV explicit / terminal | 21,507.9 / 26,024.0 |
| Equity value / per share | **49,043.6 / $124.87** |
| Per share, no net borrowing | **$112.40** |
| P5 ratios held through terminal | $143.70 |
| `r − 100 bp` / `r + 100 bp` | $147.67 / $108.30 |

The cash-flow reinvestment measure is modestly above `r`, supported only by the installed service/switching moat; the balance-sheet incremental return is below `r`. This divergence is a warning that terminal value is sensitive to the classification and timing of acquisition/other reinvestment.

# O3 — Execution overload

Representative path: industry spending continues, but product, delivery, qualification and acquisition problems prevent Vertiv from converting demand efficiently. Value is **$63.79 per share**, versus **$55.44 without net borrowing**.

## O3 period 1

| Line | O3 forecast | Company guidance | Q3 annualized/run rate | P1 target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 15,905.2 | 17,652.0 | 17,251.2 | No P1 target |
| Adjusted-margin proxy | 19.5% | 25.8% | 25.2% | 27%+ by 2030 |
| Capex | 556.7 / 3.5% | Approximately 586.0 | 567.2 | 3%–4% by 2030 |
| D&A | 524.9 | None | 431.6 | None |
| Tax rate | 25.0% | None | 23.15% reported | None |

Revenue is 9.9% below annualized guidance and 7.8% below the Q3 run rate. Margin is more than 20% below both guidance and the run rate because company-specific delivery and qualification failures are this outcome’s causal mechanism. D&A is more than 10% above the latest run rate because the acquisition and capacity asset base remains even as conversion weakens.

P1 comprises $2,446.3 million from remaining Q4 and $13,458.9 million in January–November, implying calendar-2027 revenue of $15,644.8 million.

## O3 earnings and owner cash

| P | End date | Americas | APAC | EMEA | Revenue | Growth | Price | Volume | Op. margin | Op. profit | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 10,862.8 | 3,005.9 | 2,036.5 | 15,905.2 | 21.3% | 1.0% | 20.1% | 17.0% | 2,703.9 | 152.3 | 637.9 | 1,913.7 | 79.5 |
| 2 | 2028-11-10 | 11,297.3 | 3,186.2 | 2,138.4 | 16,621.9 | 4.5% | 1.0% | 3.5% | 14.5% | 2,410.2 | 204.9 | 551.3 | 1,653.9 | 83.1 |
| 3 | 2029-11-10 | 11,523.2 | 3,313.7 | 2,202.5 | 17,039.4 | 2.5% | 0.5% | 2.0% | 13.0% | 2,215.1 | 264.0 | 487.8 | 1,463.4 | 85.2 |
| 4 | 2030-11-10 | 11,868.9 | 3,479.4 | 2,290.6 | 17,638.9 | 3.5% | 0.5% | 3.0% | 14.0% | 2,469.4 | 272.8 | 549.2 | 1,647.5 | 88.2 |
| 5 | 2031-11-10 | 12,462.4 | 3,688.1 | 2,405.1 | 18,555.6 | 5.2% | 1.0% | 4.2% | 15.0% | 2,783.3 | 279.0 | 626.1 | 1,878.3 | 92.8 |
| 6 | 2032-11-10 | 13,085.5 | 3,872.5 | 2,525.4 | 19,483.4 | 5.0% | 1.0% | 4.0% | 16.0% | 3,117.3 | 290.0 | 706.8 | 2,120.5 | 97.4 |
| 7 | 2033-11-10 | 13,674.3 | 4,046.8 | 2,639.1 | 20,360.2 | 4.5% | 1.0% | 3.5% | 17.0% | 3,461.2 | 304.9 | 789.1 | 2,367.2 | 101.8 |
| 8 | 2034-11-10 | 14,221.3 | 4,208.7 | 2,744.6 | 21,174.6 | 4.0% | 1.0% | 3.0% | 17.5% | 3,705.6 | 328.0 | 844.4 | 2,533.2 | 105.9 |
| 9 | 2035-11-10 | 14,719.1 | 4,356.0 | 2,840.7 | 21,915.7 | 3.5% | 1.0% | 2.5% | 18.0% | 3,944.8 | 353.0 | 898.0 | 2,693.9 | 109.6 |
| 10 | 2036-11-10 | 15,234.2 | 4,508.4 | 2,940.1 | 22,682.8 | 3.5% | 1.0% | 2.5% | 18.0% | 4,082.9 | 378.7 | 926.0 | 2,778.1 | 113.4 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Ending NWC | Long-lived | Invested capital | Ending debt | Owner capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 524.9 | 556.7 | 1,375.2 | 477.2 | 797.5 | 827.0 | 5.2% | 954.3 | 7,098.7 | 8,803.0 | 3,726.0 | 5,077.0 | 756.7 |
| 2 | 581.8 | 498.7 | 375.4 | 498.7 | 334.8 | 1,197.7 | 7.2% | 1,329.8 | 7,514.2 | 9,594.0 | 4,060.8 | 5,533.2 | 1,002.8 |
| 3 | 613.4 | 477.1 | 33.4 | 426.0 | 136.7 | 1,277.1 | 7.5% | 1,363.2 | 7,803.9 | 9,917.0 | 4,197.6 | 5,719.5 | 978.3 |
| 4 | 617.4 | 529.2 | (128.4) | 441.0 | 95.0 | 1,518.1 | 8.6% | 1,234.7 | 8,156.7 | 10,141.4 | 4,292.5 | 5,848.9 | 1,064.1 |
| 5 | 630.9 | 593.8 | (121.4) | 556.7 | 168.5 | 1,648.6 | 8.9% | 1,113.3 | 8,676.2 | 10,539.6 | 4,461.0 | 6,078.5 | 1,057.3 |
| 6 | 643.0 | 643.0 | (139.2) | 681.9 | 229.7 | 1,807.5 | 9.3% | 974.2 | 9,358.1 | 11,082.3 | 4,690.8 | 6,391.5 | 1,060.7 |
| 7 | 651.5 | 671.9 | 43.8 | 773.7 | 354.6 | 1,884.0 | 9.3% | 1,018.0 | 10,152.2 | 11,920.2 | 5,045.4 | 6,874.8 | 1,011.6 |
| 8 | 677.6 | 698.8 | 40.7 | 847.0 | 384.7 | 2,009.0 | 9.5% | 1,058.7 | 11,020.3 | 12,829.1 | 5,430.1 | 7,399.0 | 987.1 |
| 9 | 701.3 | 723.2 | 37.1 | 876.6 | 396.0 | 2,154.3 | 9.8% | 1,095.8 | 11,918.9 | 13,764.7 | 5,826.1 | 7,938.5 | 968.5 |
| 10 | 725.8 | 748.5 | 38.4 | 907.3 | 409.9 | 2,219.7 | 9.8% | 1,134.1 | 12,848.9 | 14,733.0 | 6,236.0 | 8,497.0 | 913.0 |

## O3 partition tests

The external market remains expanding. The $600 million impairment is used as an observable partition indicator, not deducted again from normalized net income. P2 contains quality, delivery, impairment and roadmap-failure indicators; O3 therefore passes in P2. The assignment is absorbing even though later periods recover.

| P | External market | Quality | Delivery | Impairment | Roadmap fail | Consecutive margin fail | Consecutive OCF fail | Indicator count | O3 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 1 | 1 | 1 | 600 | 1 | 0 | 0 | 4 | **1** |
| 3 | 1 | 1 | 1 | 0 | 1 | 1 | 0 | 4 | 1 |
| 4 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 2 | 1 |
| 5 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 6 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 7 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 8 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 9 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 10 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |

O5 and O4 remain false: there is no restructuring and no two-period broad revenue contraction.

## O3 terminal value

| Terminal item | Amount |
|---|---:|
| Revenue / growth | 23,249.8 / 2.5% |
| Operating margin / net income | 18.00% / 2,834.7 |
| D&A / capex | 744.0 / 767.2 |
| WC investment / other reinvestment | 28.4 / 930.0 |
| Net investment / net borrowing | 981.6 / 415.5 |
| Terminal owner cash | 2,268.6 |
| Reinvestment rate / implied return | 34.63% / 7.22% |
| Balance-sheet incremental return | 5.76% |
| PV explicit / terminal | 9,800.1 / 13,743.1 |
| Equity value / per share | **25,054.9 / $63.79** |
| Per share, no net borrowing | **$55.44** |
| P5 ratios held through terminal | $57.14 |
| `r − 100 bp` / `r + 100 bp` | $75.10 / $55.42 |

Both terminal return measures are below `r`; no moat-supported excess return is assumed.

# O4 — Buildout reversal

Representative path: broad project contraction reverses customer advances, strands inventory and reduces utilization without causing restructuring. Value is **$30.98 per share**, versus **$28.16 without net borrowing**.

## O4 period 1

| Line | O4 forecast | Company guidance | Q3 annualized/run rate | P1 target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 13,149.3 | 17,652.0 | 17,251.2 | No P1 target |
| Adjusted-margin proxy | 10.5% | 25.8% | 25.2% | 27%+ by 2030 |
| Capex | 328.7 / 2.5% | Approximately 586.0 | 567.2 | 3%–4% by 2030 |
| D&A | 460.2 | None | 431.6 | None |
| Tax rate | 23.0% | None | 23.15% reported | None |

Revenue is 25.5% below annualized guidance and 23.8% below the Q3 run rate. Margin and capex are more than 10% below the comparison points because cancellations, advance refunds and idle capacity define this outcome. D&A declines much less because the installed asset base remains.

P1 comprises $2,446.3 million from remaining Q4 and $10,702.9 million in January–November, implying calendar-2027 revenue of $12,441.3 million.

## O4 earnings and owner cash

| P | End date | Americas | APAC | EMEA | Revenue | Growth | Price | Volume | Op. margin | Op. profit | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 8,760.3 | 2,630.1 | 1,758.8 | 13,149.3 | 0.2% | 0.0% | 0.2% | 8.0% | 1,051.9 | 152.3 | 206.9 | 692.7 | 78.9 |
| 2 | 2028-11-10 | 7,008.2 | 2,235.6 | 1,442.2 | 10,686.1 | (18.7%) | (2.0%) | (17.1%) | 3.0% | 320.6 | 299.7 | 4.8 | 16.1 | 64.1 |
| 3 | 2029-11-10 | 6,307.4 | 2,012.1 | 1,298.0 | 9,617.5 | (10.0%) | (1.0%) | (9.1%) | 5.0% | 480.9 | 287.9 | 44.4 | 148.6 | 57.7 |
| 4 | 2030-11-10 | 6,307.4 | 2,032.2 | 1,298.0 | 9,637.6 | 0.2% | 0.0% | 0.2% | 8.0% | 771.0 | 268.2 | 115.6 | 387.2 | 57.8 |
| 5 | 2031-11-10 | 6,496.6 | 2,113.5 | 1,337.0 | 9,947.1 | 3.2% | 1.0% | 2.2% | 11.0% | 1,094.2 | 242.3 | 195.9 | 655.9 | 59.7 |
| 6 | 2032-11-10 | 6,756.5 | 2,198.0 | 1,390.4 | 10,344.9 | 4.0% | 1.0% | 3.0% | 13.0% | 1,344.8 | 221.8 | 258.3 | 864.8 | 62.1 |
| 7 | 2033-11-10 | 7,026.8 | 2,285.9 | 1,446.1 | 10,758.7 | 4.0% | 1.0% | 3.0% | 15.0% | 1,613.8 | 208.2 | 323.3 | 1,082.3 | 64.6 |
| 8 | 2034-11-10 | 7,272.7 | 2,365.9 | 1,496.7 | 11,135.3 | 3.5% | 1.0% | 2.5% | 16.0% | 1,781.6 | 213.2 | 360.7 | 1,207.7 | 66.8 |
| 9 | 2035-11-10 | 7,490.9 | 2,436.9 | 1,541.6 | 11,469.4 | 3.0% | 1.0% | 2.0% | 17.0% | 1,949.8 | 219.6 | 397.9 | 1,332.2 | 68.8 |
| 10 | 2036-11-10 | 7,678.2 | 2,497.8 | 1,580.1 | 11,756.1 | 2.5% | 1.0% | 1.5% | 18.0% | 2,116.1 | 229.9 | 433.8 | 1,452.4 | 70.5 |

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Ending NWC | Long-lived | Invested capital | Ending debt | Owner capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 460.2 | 328.7 | 1,998.8 | 65.7 | 818.2 | (422.1) | (3.2%) | 1,577.9 | 6,524.0 | 8,851.9 | 3,746.7 | 5,105.2 | (386.2) |
| 2 | 480.9 | 160.3 | (81.9) | 53.4 | (147.7) | 217.3 | 2.0% | 1,496.1 | 6,256.8 | 8,502.9 | 3,599.0 | 4,903.9 | 182.0 |
| 3 | 432.8 | 144.3 | (342.0) | 48.1 | (246.5) | 484.5 | 5.0% | 1,154.1 | 6,016.4 | 7,920.5 | 3,352.5 | 4,568.0 | 371.1 |
| 4 | 385.5 | 192.8 | (190.3) | 96.4 | (121.4) | 552.5 | 5.7% | 963.8 | 5,920.0 | 7,633.7 | 3,231.1 | 4,402.6 | 387.3 |
| 5 | 378.0 | 248.7 | (168.0) | 149.2 | (62.7) | 741.3 | 7.5% | 795.8 | 5,939.9 | 7,485.6 | 3,168.4 | 4,317.2 | 475.5 |
| 6 | 362.1 | 310.3 | (71.6) | 206.9 | 35.4 | 816.6 | 7.9% | 724.1 | 6,095.1 | 7,569.2 | 3,203.8 | 4,365.4 | 479.2 |
| 7 | 355.0 | 344.3 | (78.6) | 269.0 | 76.0 | 978.7 | 9.1% | 645.5 | 6,353.3 | 7,748.8 | 3,279.8 | 4,469.0 | 525.5 |
| 8 | 356.3 | 367.5 | (88.8) | 311.8 | 99.1 | 1,072.7 | 9.6% | 556.8 | 6,676.2 | 7,983.0 | 3,378.9 | 4,604.0 | 527.0 |
| 9 | 367.0 | 378.5 | 16.7 | 344.1 | 157.6 | 1,117.5 | 9.7% | 573.5 | 7,031.7 | 8,355.2 | 3,536.5 | 4,818.7 | 502.4 |
| 10 | 376.2 | 388.0 | 14.3 | 352.7 | 160.3 | 1,233.9 | 10.5% | 587.8 | 7,396.2 | 8,734.0 | 3,696.8 | 5,037.2 | 507.6 |

## O4 partition tests

`Corrob=1` means advance refunds/decline above 25%, material impairment or a company demand-retrenchment statement. The first qualifying demand pass occurs at P3 after consecutive declines of 18.7% and 10.0%. O5 remains false.

| P | Revenue growth | Advance decline | Impairment | Demand statement | Corrob | Demand pass |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.2% | 10% | 0 | 0 | 0 | 0 |
| 2 | (18.7%) | 30% | 600 | 1 | 1 | 0 |
| 3 | (10.0%) | 40% | 0 | 1 | 1 | **1** |
| 4 | 0.2% | 35% | 0 | 1 | 1 | 0 |
| 5 | 3.2% | 30% | 0 | 0 | 1 | 0 |
| 6 | 4.0% | 25% | 0 | 0 | 0 | 0 |
| 7 | 4.0% | 20% | 0 | 0 | 0 | 0 |
| 8 | 3.5% | 20% | 0 | 0 | 0 | 0 |
| 9 | 3.0% | 20% | 0 | 0 | 0 | 0 |
| 10 | 2.5% | 20% | 0 | 0 | 0 | 0 |

P2 also has two mechanical execution indicators, but O3 requires an expanding external market and O4 has priority. The future therefore remains O4.

## O4 terminal value

| Terminal item | Amount |
|---|---:|
| Revenue / growth | 11,991.2 / 2.0% |
| Operating margin / net income | 18.00% / 1,477.0 |
| D&A / capex | 383.7 / 395.7 |
| WC investment / other reinvestment | 11.8 / 359.7 |
| Net investment / net borrowing | 383.5 / 162.3 |
| Terminal owner cash | 1,255.8 |
| Reinvestment rate / implied return | 25.96% / 7.70% |
| Balance-sheet incremental return | 6.41% |
| PV explicit / terminal | 3,571.3 / 7,085.7 |
| Equity value / per share | **12,168.7 / $30.98** |
| Per share, no net borrowing | **$28.16** |
| P5 ratios held through terminal | $23.02 |
| `r − 100 bp` / `r + 100 bp` | $36.48 / $26.86 |

Both return measures are below `r`; no excess terminal return is assigned.

# O5 — Financial distress

Representative path: a severe cancellation/refund and working-capital shock consumes liquidity in P1; ordinary financing becomes unavailable and restructuring occurs in P2. Common recovery is zero. Reported value is **$0 per share** after the equity floor.

## O5 period 1

| Line | O5 forecast | Company guidance | Q3 annualized/run rate | P1 target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 12,000.0 | 17,652.0 | 17,251.2 | No P1 target |
| Adjusted-margin proxy | 0.5% | 25.8% | 25.2% | 27%+ by 2030 |
| Capex | 240.0 / 2.0% | Approximately 586.0 | 567.2 | 3%–4% by 2030 |
| D&A | 480.0 | None | 431.6 | None |
| Tax rate | 0.0% | None | 23.15% reported | None |

Revenue is 32.0% below guidance and 30.4% below the Q3 run rate; margin and capex collapse because this is the compound operating-and-financing tail. D&A remains 11.2% above the latest run rate because the acquisition/capacity assets still exist. No tax benefit is recognized on the loss.

P1 comprises $2,446.3 million from the remaining Q4 days and $9,553.7 million in January–November, implying calendar-2027 revenue of $11,105.4 million.

## O5 event schedule and value

| Item | P1, ending 2027-11-10 | P2, ending 2028-11-10 |
|---|---:|---:|
| Revenue / growth | 12,000.0 / (8.5%) | Restructuring; no going-concern forecast |
| Operating margin / operating profit | (2.0%) / (240.0) | — |
| Interest rate / interest | 8.0% / 234.3 | — |
| Pretax / tax / net income | (474.3) / 0 / (474.3) | — |
| D&A / capex | 480.0 / 240.0 | — |
| Ending NWC / WC investment | 1,800.0 / 2,220.9 | — |
| Other reinvestment | 180.0 | — |
| Net investment / net borrowing | 2,160.9 / 0 | — |
| Owner cash / margin | **(2,635.2) / (22.0%)** | Common recovery 0 |
| Present value | (2,411.2) | 0 |
| Excess assets added once | 1,511.7 | — |
| Unfloored equity value | **(899.5)** | — |
| Floored equity / per share | **0 / $0.00** | — |

Owners fund the P1 shortfall at `r` without share issuance. The excess cash is not also reserved for recovery. At `r ± 100 bp`, the unfloored value remains negative and the reported per-share value remains $0. The no-borrowing value is also $0.

Partition test:

| P | Distress condition | Pass |
|---:|---|---:|
| 1 | Severe refund and owner-cash shock; obligations still current | 0 |
| 2 | Ordinary financing unavailable; debt restructuring | **1** |
| 3–10 | Absorbed into P2 common recovery; no operating DCF | 1 |

# Partition-rule reconciliation

The model retains the Weigh-stage order:

1. O5 distress.
2. If false, O4 broad demand reversal.
3. If false, O3 company-specific execution failure in a healthy market.
4. If false, O1 affirmative architecture leadership plus persistence.
5. O2 residual.

The representative schedules resolve as intended:

| Outcome | First decisive observation | Higher-priority tests | Assignment |
|---|---|---|---|
| O1 | P5 leadership candidate; P10 persistence confirmed | O3–O5 remain false | O1 |
| O2 | No affirmative O1 or O3–O5 test by P10 | All earlier tests false | O2 residual |
| O3 | P2 has four company-specific indicators while external market expands | O4/O5 false | O3 |
| O4 | P3 completes two consecutive ≥10% declines with advance/impairment corroboration | O5 false | O4 |
| O5 | P2 restructuring and loss of ordinary financing | Tested first | O5 |

No representative forecast satisfies another outcome after applying the ordered priority rule.

# Principal limitations

- The $1,511.7 million excess-assets figure is an upper bound because KES consideration is undisclosed.
- September 30 operating balances proxy for November 10; no intervening operating balance sheet exists.
- Vertiv provides no complete price/volume bridge, acquired-business return disclosure, customer concentration, service-attachment KPI or working-capital conversion schedule.
- O1’s $31.1 billion P4 revenue is approximately 12.6% above the high end of management’s implied 2030 revenue framework. That is intentional: affirmative share gain and commercial architecture leadership define O1. It is not used to raise O1’s probability.
- O3/O4 impairment amounts are partition indicators; episodic noncash charges are excluded from normalized net income and are not double-counted.
- Terminal “other reinvestment” is a judgment required to avoid attributing acquisition- and technology-dependent growth to PP&E alone.
- The probability-weighted **$142.38 per-share scenario value is not a statistical expectation** and did not affect any assumption or probability.

# Change log

Initial values are assigned in this stage; outcome definitions and probabilities are unchanged.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 initial DCF | O1 | 30% → 30% | Not set → $257.60 |
| M2 initial DCF | O2 | 42% → 42% | Not set → $124.87 |
| M3 initial DCF | O3 | 14% → 14% | Not set → $63.79 |
| M4 initial DCF | O4 | 12% → 12% | Not set → $30.98 |
| M5 event recovery model | O5 | 2% → 2% | Not set → $0.00 |

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Architecture leader | 30% | **$257.60** |
| O2 | Balanced scaling | 42% | **$124.87** |
| O3 | Execution overload | 14% | **$63.79** |
| O4 | Buildout reversal | 12% | **$30.98** |
| O5 | Financial distress | 2% | **$0.00** |