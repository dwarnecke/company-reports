# Duolingo refutation

The corrected probability-weighted value is **$104.68 per share**, down from $110.46. Three findings change value: unsupported excess terminal returns, an overstated deferred-tax shield, and a known post-balance-sheet buyback outflow omitted from excess assets. Outcomes and probabilities remain unchanged.

`[S]` = sourced fact, `[D]` = reproduced calculation, and `[J]` = judgment.

## Findings

### R1 — Excess terminal returns were not sufficiently supported

The model assigned 15.0% and 13.0% terminal returns on new capital to O1 and O2, respectively, versus the 9.56% hurdle. Its support was the brand and learning-data moats.

The brand classification survives: Duolingo says word-of-mouth and brand buzz drive organic acquisition, providing a current economic benefit, although the filing also describes low switching costs, frequent entry and substantial brand-maintenance spending. The learning-data classification does not survive as a demonstrated moat: the research found a large dataset and experimentation capability but no controlled evidence of a persistent retention, efficacy, pricing or cost advantage. It belongs under contingent or unproven capability until such a result is demonstrated. DET’s institutional standing remains a moat, but DET is only 3.52% of TTM revenue and cannot carry a whole-company terminal return.

More importantly, neither the filings nor the Weigh outcome definitions support the precise 15% and 13% terminal returns. O2 explicitly did not require the brand or data to become permanent moats, whereas the model subsequently made that permanence necessary. The 2025 10-K describes both the brand benefit and its erosion channels, including low switching costs and rapid entry. [Duolingo/SEC, FY2025 Form 10-K, Business pp. 10–12 and Risk Factors pp. 15–17, 25–26](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

I therefore set terminal return on new capital to `r = 9.56%` in all outcomes. This lowers O1 by $12.40, O2 by $4.85 and the weighted value by $5.52 per share. `[J/D]`

### R2 — The DTA formula incorrectly eliminated all current tax

The model treated every dollar of deferred-tax asset as if it could eliminate every dollar of current tax: `DTA use = min(book tax, opening DTA)`. The latest filing contradicts that formula.

For 9M2026:

- Pretax income: $136.485 million.
- Book tax provision: $32.702 million.
- Deferred tax expense/DTA use: $23.727 million.
- Current tax provision: `32.702 − 23.727 = $8.975 million`.
- Normalized current-tax rate: `8.975 / 136.485 = 6.575814%`.

The company also paid $3.552 million of cash taxes during the period, but payment timing was affected by tax receivables and payables. The current provision is the better normalized cash-tax starting point. [Duolingo/SEC, Q3 2026 Form 10-Q, cash-flow statement pp. 9–10 and Note 8 p. 19](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

The correction charges 6.575814% of positive pretax income while sufficient DTA remains, consumes the difference between 24% book tax and current tax, and charges 24% after exhaustion. DTA is exhausted during P4 in O1, P5 in O2 and P7 in O3. O4 retains $180.637 million at P10.

This lowers the weighted value another $0.15 per share. `[D]`

### R3 — Known post-balance-sheet buybacks must reduce excess assets

The model kept September 30 excess assets unchanged even though it excluded October 1–November 14 owner cash from the forecast.

Repurchases were $76.7 million through September 30 but $82.0 million through October 30. The known intervening cash use is therefore approximately $5.3 million. Because policy holds the 50.8 million share count constant with no buyback accretion, that cash cannot remain in excess assets. [Q3 2026 Form 10-Q, Note 9 p. 21](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm); [Q3 shareholder letter, pp. 9–11](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).

Corrected excess assets are:

`$1,232.597 − $5.300 = $1,227.297 million`, or a $0.1043-per-share reduction in every outcome. `[D]`

### R4 — The “operating balance sheet” was only an invested-capital roll-forward

Every invested-capital subtotal and fixed-asset roll-forward reproduces with zero residual. But the schedule contains no complete liabilities, retained earnings or owner-distribution roll and therefore cannot demonstrate `assets = liabilities + equity`.

I relabel it an **operating invested-capital roll-forward**. This has no valuation effect. `[D]`

### R5 — The outcome structure and probabilities withstand challenge

O3 and O4 are not overlapping downside bands:

- O3 requires engagement to remain healthy while monetization stalls.
- O4 requires sustained engagement, subscriber and revenue contraction caused by substitution.

O1 and O2 likewise differ by the economic role of non-language subjects. Their unconditional probabilities total exactly 1.00. No filing or release between the valuation date and the retrieval time changes these mechanisms; November 4 remained the latest non-insider SEC filing and November 3 the latest investor-relations release. [SEC company filings](https://www.sec.gov/edgar/browse/?CIK=1562088&owner=exclude); [Duolingo investor-relations press page](https://investors.duolingo.com/press).

No outcome or probability changes.

### Remaining unresolved items

- Operations from October 1 through November 14 are not disclosed. Their cash effect cannot be established from Q4 revenue guidance because bookings, collections, taxes, capex and working-capital movements are missing. Only the known $5.3 million buyback was applied.
- O4 still has $180.637 million of DTA at P10. The 10-K warns that deteriorating taxable income could require a valuation allowance, and O4 contains several loss years. Treating that remaining DTA as having no terminal value is conservative. Its theoretical maximum, if it were immediately usable at P10, is +$1.43 per O4 share or +$0.07 weighted; actual value cannot be established without taxable-income timing, jurisdiction and expiry information. [FY2025 Form 10-K, auditor CAM pp. 78–79 and Note 9 pp. 106–107](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

## Corrected constants

DUOL is Duolingo, Inc. Class A common stock, Nasdaq. The valuation date is **November 14, 2026**, from PowerShell `Get-Date`.

`r = 0.0515 + 0.0441 = 0.0956`: Treasury’s 5.15% nominal 10-year par yield on November 13, 2026 plus Damodaran’s 4.41% November 1, 2026 trailing-12-month adjusted-payout implied ERP. [U.S. Treasury, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Other constants are 50.8 million diluted shares, $1,227.297 million corrected excess assets, no debt and `L = 0%`. Schedules are USD millions except per-share amounts.

## Baseline recheck

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,037.589 | 899.428 | 754.721 | **1,182.296** |
| Net income attributable to common | 414.065 | 103.783 | 372.111 | **145.737** |
| D&A | 14.391 | 12.718 | 10.583 | **16.526** |
| Capex | 27.399 | 26.719 | 13.853 | **40.265** |
| Working-capital investment | (52.997) | (62.040) | (39.133) | **(75.904)** |

All filing figures are `[S]`; TTM amounts are `FY2025 + 9M2026 − 9M2025` `[D]`.

The reported, unnormalized bridge also reproduces:

`145.737 + 16.526 − 40.265 − (−75.904) − 5.006 = $192.896 million`.

The $5.006 million is identified acquisition reinvestment. This TTM amount contains tax and other one-offs and was not used as the forward cash-flow run rate.

## Period-1 tests

The independently reproduced Q3 annualized run rates are revenue $1,236.028 million, normalized operating margin 10.1532%, D&A $17.120 million, capex $56.416 million and reported tax rate 23.623%.

| Outcome | P1 revenue | Revenue vs run rate | P1 margin | Margin vs normalized run rate | Capex | D&A | Corrected cash tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,406.465 | +13.79% | 14.0% | +37.89% | 50.633 / 3.6% | 20.394 / 1.45% | 12.948 |
| O2 | 1,370.081 | +10.85% | 13.0% | +28.04% | 45.213 / 3.3% | 19.866 / 1.45% | 11.712 |
| O3 | 1,306.014 | +5.66% | 10.5% | +3.42% | 39.180 / 3.0% | 18.937 / 1.45% | 9.018 |
| O4 | 1,245.562 | +0.77% | 5.0% | −50.75% | 32.385 / 2.6% | 18.061 / 1.45% | 4.095 |

The Q4 stub is exactly 47/92 of management’s $322 million guidance; the balance of P1 is an outcome-specific 2027 forecast because no 2027 company guidance or signed revenue target exists. O1/O2’s higher run rates follow the retained platform and language mechanisms. O4’s margin decline reflects costs lagging substitution. The operating assumptions themselves are unchanged.

## Corrected schedules

For every outcome:

`Owner cash = normalized NI + D&A − capex − working-capital investment`.

Other identified reinvestment and net borrowing are zero. SBC remains expensed in operating income.

### O1 — Platform expansion

| P | End date | Revenue | Op. income | Cash tax | Normalized NI | D&A | Capex | WC investment | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 1,406.465 | 196.905 | 12.948 | 183.957 | 20.394 | 50.633 | (45.664) | 199.382 | 181.984 |
| 2 | 2028-11-14 | 1,662.252 | 282.583 | 18.582 | 264.001 | 26.042 | 66.675 | (55.423) | 278.791 | 232.260 |
| 3 | 2029-11-14 | 1,967.457 | 393.491 | 25.875 | 367.616 | 33.119 | 87.005 | (64.202) | 377.932 | 287.381 |
| 4 | 2030-11-14 | 2,294.414 | 527.715 | 75.156 | 452.559 | 41.299 | 110.897 | (65.353) | 448.315 | 311.154 |
| 5 | 2031-11-14 | 2,624.420 | 656.105 | 157.465 | 498.640 | 50.301 | 137.636 | (61.705) | 473.010 | 299.647 |
| 6 | 2032-11-14 | 2,943.383 | 794.713 | 190.731 | 603.982 | 59.849 | 166.465 | (54.802) | 552.168 | 319.271 |
| 7 | 2033-11-14 | 3,235.437 | 922.100 | 221.304 | 700.796 | 69.562 | 196.283 | (44.629) | 618.704 | 326.527 |
| 8 | 2034-11-14 | 3,493.027 | 1,030.443 | 247.306 | 783.137 | 79.175 | 226.271 | (33.383) | 669.424 | 322.467 |
| 9 | 2035-11-14 | 3,692.701 | 1,107.810 | 265.874 | 841.936 | 88.009 | 254.386 | (17.979) | 693.538 | 304.931 |
| 10 | 2036-11-14 | 3,851.865 | 1,155.560 | 277.334 | 878.225 | 96.297 | 281.186 | (7.215) | 700.551 | 281.138 |

### O2 — Language flywheel

| P | End date | Revenue | Op. income | Cash tax | Normalized NI | D&A | Capex | WC investment | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 1,370.081 | 178.111 | 11.712 | 166.398 | 19.866 | 45.213 | (36.204) | 177.256 | 161.789 |
| 2 | 2028-11-14 | 1,536.207 | 245.793 | 16.163 | 229.630 | 23.726 | 56.157 | (32.951) | 230.151 | 191.738 |
| 3 | 2029-11-14 | 1,717.055 | 309.070 | 20.324 | 288.746 | 28.141 | 68.873 | (34.368) | 282.381 | 214.724 |
| 4 | 2030-11-14 | 1,892.107 | 378.421 | 24.884 | 353.537 | 32.797 | 82.622 | (30.565) | 334.277 | 232.006 |
| 5 | 2031-11-14 | 2,064.790 | 454.254 | 99.067 | 355.186 | 37.740 | 97.504 | (27.679) | 323.101 | 204.681 |
| 6 | 2032-11-14 | 2,234.240 | 513.875 | 123.330 | 390.545 | 42.947 | 113.450 | (24.643) | 344.686 | 199.302 |
| 7 | 2033-11-14 | 2,395.132 | 574.832 | 137.960 | 436.872 | 48.302 | 130.135 | (20.501) | 375.539 | 198.194 |
| 8 | 2034-11-14 | 2,547.575 | 624.156 | 149.797 | 474.358 | 53.782 | 147.476 | (16.554) | 397.218 | 191.343 |
| 9 | 2035-11-14 | 2,685.745 | 671.436 | 161.145 | 510.292 | 59.236 | 165.024 | (11.571) | 416.074 | 182.937 |
| 10 | 2036-11-14 | 2,813.245 | 703.311 | 168.795 | 534.516 | 64.705 | 182.861 | (7.595) | 423.955 | 170.137 |

### O3 — Free-user ceiling

| P | End date | Revenue | Op. income | Cash tax | Normalized NI | D&A | Capex | WC investment | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 1,306.014 | 137.131 | 9.018 | 128.114 | 18.937 | 39.180 | (19.547) | 127.417 | 116.299 |
| 2 | 2028-11-14 | 1,367.637 | 164.116 | 10.792 | 153.324 | 20.970 | 44.372 | 5.252 | 124.670 | 103.863 |
| 3 | 2029-11-14 | 1,415.426 | 162.774 | 10.704 | 152.070 | 22.883 | 49.383 | 10.336 | 115.234 | 87.625 |
| 4 | 2030-11-14 | 1,455.584 | 167.392 | 11.007 | 156.385 | 24.745 | 54.342 | 13.451 | 113.337 | 78.662 |
| 5 | 2031-11-14 | 1,495.992 | 179.519 | 11.805 | 167.714 | 26.679 | 59.507 | 14.651 | 120.235 | 76.168 |
| 6 | 2032-11-14 | 1,539.129 | 192.391 | 12.651 | 179.740 | 28.730 | 64.985 | 15.410 | 128.074 | 74.054 |
| 7 | 2033-11-14 | 1,583.336 | 205.834 | 20.616 | 185.218 | 30.875 | 70.722 | 16.574 | 128.796 | 67.973 |
| 8 | 2034-11-14 | 1,630.711 | 220.146 | 52.835 | 167.311 | 33.158 | 76.825 | 17.471 | 106.173 | 51.145 |
| 9 | 2035-11-14 | 1,678.933 | 235.051 | 56.412 | 178.639 | 35.537 | 83.200 | 18.830 | 112.146 | 49.308 |
| 10 | 2036-11-14 | 1,729.199 | 242.088 | 58.101 | 183.987 | 38.042 | 89.918 | 20.085 | 112.026 | 44.957 |

### O4 — AI displacement

| P | End date | Revenue | Op. income | Cash tax | Normalized NI | D&A | Capex | WC investment | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 1,245.562 | 62.278 | 4.095 | 58.183 | 18.061 | 32.385 | (3.829) | 47.688 | 43.527 |
| 2 | 2028-11-14 | 1,169.958 | 23.399 | 1.539 | 21.860 | 17.029 | 29.509 | 46.956 | (37.576) | (31.304) |
| 3 | 2029-11-14 | 1,052.839 | (42.114) | — | (42.114) | 15.383 | 25.736 | 52.284 | (104.751) | (79.653) |
| 4 | 2030-11-14 | 927.769 | (74.222) | — | (74.222) | 13.607 | 21.957 | 48.329 | (130.901) | (90.852) |
| 5 | 2031-11-14 | 847.729 | (67.818) | — | (67.818) | 12.480 | 19.404 | 34.988 | (109.729) | (69.513) |
| 6 | 2032-11-14 | 802.196 | (40.110) | — | (40.110) | 11.855 | 17.737 | 26.307 | (72.299) | (41.804) |
| 7 | 2033-11-14 | 775.317 | (15.506) | — | (15.506) | 11.501 | 16.540 | 21.943 | (42.489) | (22.424) |
| 8 | 2034-11-14 | 765.400 | — | — | — | 11.396 | 15.733 | 19.049 | (23.387) | (11.266) |
| 9 | 2035-11-14 | 764.351 | 15.287 | 1.005 | 14.282 | 11.423 | 15.117 | 17.936 | (7.349) | (3.231) |
| 10 | 2036-11-14 | 771.282 | 30.851 | 2.029 | 28.823 | 11.569 | 14.654 | 17.488 | 8.249 | 3.310 |

## Terminal tests and valuations

“Terminal capex-equivalent” is the reinvestment required by the corrected steady-state return calculation. It should not be read as company guidance for literal property or software purchases.

| Outcome | Terminal revenue | Margin | D&A | Terminal capex-equivalent | WC investment | Net reinvestment | Reinvestment rate | RONIC | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,851.865 | 30.0% | 96.297 | 395.002 / 10.25% | (23.111) | 275.594 | 31.38% | 9.56% | 602.632 |
| O2 | 2,813.245 | 25.0% | 64.705 | 233.935 / 8.32% | (15.473) | 153.757 | 28.77% | 9.56% | 380.759 |
| O3 | 1,729.199 | 14.0% | 38.042 | 91.344 / 5.28% | (5.188) | 48.114 | 26.15% | 9.56% | 135.873 |
| O4 | 771.282 | 4.0% | 11.569 | 14.407 / 1.87% | (0.386) | 2.453 | 10.46% | 9.56% | 20.994 |

`Reinvestment rate = g / 9.56%`; terminal owner cash equals NOPAT less net reinvestment. `[D]`

| Outcome | PV explicit cash | PV terminal value | Excess assets | Equity value | Per share | No-borrowing value | P5-ratios-held sensitivity |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,866.760 | 3,797.213 | 1,227.297 | 7,891.270 | **155.34** | 155.34 | 158.81 |
| O2 | 1,946.852 | 2,305.498 | 1,227.297 | 5,479.647 | **107.87** | 107.87 | 110.99 |
| O3 | 750.053 | 791.649 | 1,227.297 | 2,768.998 | **54.51** | 54.51 | 53.64 |
| O4 | (303.209) | 99.410 | 1,227.297 | 1,023.498 | **20.15** | 20.15 | 13.35 |

The equity floor does not bind. Net-borrowing values are identical because debt and `L` are zero.

| Outcome | `r − 100 bp` | 9.56% | `r + 100 bp` |
|---|---:|---:|---:|
| O1 | 180.35 | 155.34 | 136.95 |
| O2 | 122.76 | 107.87 | 96.78 |
| O3 | 59.47 | 54.51 | 50.78 |
| O4 | 20.35 | 20.15 | 20.05 |
| Probability-weighted | **119.38** | **104.68** | **93.78** |

The invested-capital roll-forward ends at $612.593 million for O1, $485.003 million for O2, $513.952 million for O3 and $586.119 million for O4. Every component subtotal and fixed-asset roll has a zero calculation residual.

The complete decimal reproduction is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261115T041730Z-8e28/workings/04-refute-recompute.ps1).

## Source record

All sources were retrieved or rechecked November 14, 2026 at approximately 23:15 CST.

- Duolingo/SEC, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm): balance sheet pp. 6–7; cash flows pp. 9–10; Note 3 pp. 14–15; Note 8 p. 19; Note 9 pp. 20–21; MD&A pp. 31–35.
- Duolingo/SEC, [Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm): financial results, guidance, buybacks and diluted securities pp. 9–11.
- Duolingo/SEC, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm): Business pp. 10–12; Risk Factors pp. 15–17 and 25–26; deferred-tax CAM pp. 78–79; Note 9 pp. 106–107.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 13, 2026 row, 10-year column.
- Aswath Damodaran, [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm): November 1, 2026 trailing-12-month adjusted-payout ERP update.
- SEC, [Duolingo entity filings](https://www.sec.gov/edgar/browse/?CIK=1562088&owner=exclude): latest non-insider filing list.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | O1/O2 terminal RONIC of 15%/13% lacked a sourced magnitude or a demonstrated whole-company moat lasting beyond P10. Brand remains outcome-dependent; learning-data benefit is contingent; DET is too small. Recommend terminal RONIC = `r`. | Partly confirmed | Yes | O1 **−$12.40**, O2 **−$4.85**, O3/O4 $0.00; weighted **−$5.52**, estimates |
| **R2** | Calculation error | The DTA formula eliminated all current tax, while 9M2026 reported $32.702 book tax less $23.727 deferred tax = $8.975 current provision. Correct using the reproduced 6.575814% current-tax rate until DTA exhaustion, then 24%. | Confirmed | Yes | O1 **−$0.13**, O2 **−$0.13**, O3 **−$0.22**, O4 **−$0.12**; weighted **−$0.15**, estimates |
| **R3** | Assumption | Excess assets ignored approximately $5.3 million of known October buyback cash while retaining a constant share count. Recommend reducing excess assets to $1,227.297 million. | Confirmed | Yes | **−$0.10** each outcome; weighted **−$0.10**, estimate |
| **R4** | Outside discrepancy | The reported “operating balance sheet” is an invested-capital roll-forward, not a complete double-entry balance sheet. Arithmetic residuals are zero; relabel it. | Confirmed | Yes | $0.00 all outcomes and weighted |
| **R5** | Assumption | Challenge that O3 and O4 overlap is rejected: O3 preserves engagement while monetization stalls; O4 requires sustained substitution and contraction. Probabilities sum to 1.00 and retain evidence on both sides. | Rejected | No | $0.00 all outcomes and weighted |
| **R6** | Outside discrepancy | Operating cash generated or spent from October 1–November 14 cannot be established from available filings. Q4 revenue guidance does not disclose collections, tax, capex or working capital. | Unresolved | No | Cannot compute; sign is unknown |
| **R7** | Assumption | O4 retains $180.637 million of DTA at P10, but loss years may cause a valuation allowance. It is assigned no terminal value. | Unresolved | No | O4 **$0 to +$1.43 bound**; weighted **$0 to +$0.07 bound** |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| O1 Platform expansion | 167.97 | **155.34** |
| O2 Language flywheel | 112.95 | **107.87** |
| O3 Free-user ceiling | 54.83 | **54.51** |
| O4 AI displacement | 20.38 | **20.15** |
| Probability-weighted | 110.46 | **104.68** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1, O2 | O1 25% → 25%; O2 50% → 50% | O1 $167.97 → $155.58; O2 $112.95 → $108.10; weighted $110.46 → $104.93 |
| R2 | O1–O4 | Unchanged | O1 $155.58 → $155.44; O2 $108.10 → $107.97; O3 $54.83 → $54.61; O4 $20.38 → $20.25; weighted $104.93 → $104.78 |
| R3 | O1–O4 | Unchanged | O1 $155.44 → $155.34; O2 $107.97 → $107.87; O3 $54.61 → $54.51; O4 $20.25 → $20.15; weighted $104.78 → $104.68 |
| R4 | O1–O4 | Unchanged | No valuation change; schedule relabeled |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform expansion** | **25%** | **$155.34** |
| **O2** | **Language flywheel** | **50%** | **$107.87** |
| **O3** | **Free-user ceiling** | **20%** | **$54.51** |
| **O4** | **AI displacement** | **5%** | **$20.15** |
|  | **Probability-weighted scenario value** | **100%** | **$104.68** |