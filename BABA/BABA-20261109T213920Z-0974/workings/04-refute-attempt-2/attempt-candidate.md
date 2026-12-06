# Refute — Alibaba Group Holding Limited (BABA)

The corrected probability-weighted scenario value is **$123.93 per ADS**, down from **$127.51**. Outcome definitions and probabilities remain unchanged.

Two prominent corrections offset one another before the terminal-value correction:

- The earlier TTM owner-cash figure of **RMB1,134 million was wrong as an operating measure**. It included declared-dividend payables in working capital. The corrected estimate is **RMB17,124 million**.
- Forecast SBC was overstated because cash-settled SBC already included in adjusted EBITA was subtracted a second time.
- The largest downward correction removes unsupported terminal excess returns from O1 and O2. The structural Alipay advantage protects marketplace payment economics, not incremental cloud/AI capital.

Labels below distinguish **Fact** (reported), **Derived** (calculated from facts), and **Judgment**.

## Findings

### R1 — Financing share used mismatched dates

**Confirmed calculation error.** The model combined June debt and equity with a post-June excess-asset balance.

The June balance sheet reports debt of RMB266,530 million, common equity of RMB1,049,038 million, NCI of RMB57,272 million and mezzanine equity of RMB7,584 million. It also reports unrestricted liquidity of RMB474,505 million, non-treasury investments of RMB254,210 million and equity-method investments of RMB203,207 million. [Alibaba, June Quarter 2026 Results](https://data.alibabagroup.com/ecms-files/1532295521/fa5d65fc-9b3e-4e82-a8fc-4ce1c3e2c407/Alibaba%20Group%20Announces%20June%20Quarter%202026%20Results.pdf), pp. 13 and 18–20.

| June calculation | RMBm | Status |
|---|---:|---|
| Debt + common equity + NCI + mezzanine | 1,380,424 | Derived |
| Unrestricted liquidity | 474,505 | Fact |
| Minimum operating balance | (150,000) | Judgment, unchanged |
| Non-treasury investments | 254,210 | Derived |
| Equity-method investments | 203,207 | Fact |
| Declared FY2026 dividend payable | (16,962.75) | Derived estimate |
| Net June excess assets | 764,959.25 | Derived |
| Correct June operating invested capital | 615,464.75 | Derived |
| **Correct `L = debt / invested capital`** | **43.3054858%** | Derived |

The RMB16,962.75 million dividend estimate is US$2.5 billion multiplied by the June exchange rate of 6.7851. The dividend had been declared, reduced equity and was paid after June; therefore the corresponding cash was not free excess cash. The 20-F reports the approximately US$2.5 billion declaration. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 8, pp. 15 and 148.

The placement subsequently increased cash and equity equally, while payment of the already-declared dividend reduced cash and its payable. Neither changes operating invested capital. The original denominator of RMB548,446 million and `L=48.5973%` were therefore inconsistent.

### R2 — Dividend payables contaminated working capital

**Confirmed calculation error; correction is an estimate because the company describes aggregate dividends as approximate.**

The raw balance-sheet proxy was:

- March 2025 NWC: RMB(210,609)m
- March 2026 NWC: RMB(196,337)m
- June 2025 NWC: RMB(220,846)m
- June 2026 NWC: RMB(205,071)m
- Raw TTM investment: `14,272 – 8,734 – (–10,237) = RMB15,775m`

However, June accrued liabilities included dividends declared before quarter-end and paid in July. Alibaba declared approximately US$4.6 billion for FY2025 and US$2.5 billion for FY2026. [FY2025 results](https://data.alibabagroup.com/ecms-files/1532295521/83f92d1d-d36f-4ecd-a56c-2d3c59cb251a/Alibaba%20Group%20Announces%20March%20Quarter%202025%20and%20Fiscal%20Year%202025%20Results.pdf), “Share Repurchases and Dividends,” p. 4; [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 8.

Using each June quarter’s filed exchange rate:

- FY2025 payable estimate: `US$4,600m × 7.1636 = RMB32,952.56m`
- FY2026 payable estimate: `US$2,500m × 6.7851 = RMB16,962.75m`
- Corrected TTM working-capital investment: `15,775 + 16,962.75 – 32,952.56 = RMB(214.81)m`
- Corrected TTM owner cash: `73,325 + 51,899 – 155,065 – (–214.81) + 46,750 = RMB17,123.81m`

The latest-quarter operating change similarly changes from an apparent RMB8,734 million release to an estimated **RMB8,228.75 million investment**. The forward NWC ratios were raised by 1.5767 percentage points—the June dividend payable divided by annualized June revenue—while preserving each outcome’s modeled differences and fade.

### R3 — Forecast SBC was subtracted twice in part

**Confirmed calculation error; value effect is an estimate because the future cash/non-cash mix is unknown.**

FY2026 total SBC was RMB14,821 million, but the adjusted-EBITA reconciliation added back only RMB11,180 million of non-cash SBC. The RMB3,641 million difference was already expensed inside adjusted EBITA. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 5, pp. 130 and 135–136.

The model began with segment adjusted EBITA and then subtracted a total-SBC revenue ratio. That double-counted the cash-settled component. The correction reduces the forecast subtraction by:

`RMB3,641m / RMB1,023,670m = 0.3556810% of revenue`

Full economic SBC remains expensed exactly once; no SBC is added to owner cash.

### R4 — FX was stale

**Confirmed outside discrepancy.** The model used RMB6.6538/USD from October 30. The Federal Reserve’s November 9 H.10 release supplies the newer November 6 observation of **RMB6.6760/USD**. [Federal Reserve, H.10](https://www.federalreserve.gov/releases/h10/Current/default.htm), release date November 9, 2026, China row.

### R5 — The required hurdle rate is now 9.29%

**Confirmed outside discrepancy.** Treasury has now published a November 9 row with a 4.88% nominal 10-year par yield, replacing the November 6 observation of 4.86% used in the model. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 11/09/2026 row, 10-year column.

Damodaran’s November 1 trailing-12-month adjusted-payout ERP remains 4.41%. [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.”

Therefore:

`r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**, without intermediate rounding.

### R6 — O1 and O2 terminal excess returns lacked a structural moat

**Confirmed assumption error.**

Research classified marketplace network effects, commerce data and cloud switching costs as outcome-dependent. The only structural moat used by the model was the Alipay agreement. That agreement gives preferential payment and escrow terms on Alibaba marketplaces, but:

- fees are adjusted annually;
- overseas services have been outside the agreement since August 2023; and
- the benefit relates to marketplace payment economics, not incremental cloud or AI capital.

[FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 7.B, “Alipay Commercial Agreement,” pp. 177–178.

The original O1 and O2 terminal returns were therefore unsupported under the policy requiring a named structural moat for returns above `r`. Terminal reinvestment was increased until `g / reinvestment rate = 9.29%`:

| Outcome | Original corrected-mechanics terminal return | Applied terminal return | Terminal net investment before | After |
|---|---:|---:|---:|---:|
| O1 | 15.62% | 9.29% | 82,553 | 138,827 |
| O2 | 11.02% | 9.29% | 46,251 | 54,857 |

O3 retains a 13.49% terminal return because its representative terminal path is commerce-dominant and directly uses the structural marketplace-payment cost advantage. O4 already earns only 3.33%.

### R7 — Pre-fade working-capital sensitivity used the wrong formula

**Confirmed calculation error, applied only to the sensitivity.**

The original formula applied the P6 NWC ratio only to incremental P10-to-terminal revenue. Holding the P6 ratio requires:

`terminal WC investment = terminal revenue × P6 NWC ratio – actual P10 NWC`

Corrected sensitivities under the final assumptions are:

| Outcome | Erroneous sensitivity | Corrected sensitivity | Difference |
|---|---:|---:|---:|
| O1 | $176.47 | $188.31 | +$11.84 |
| O2 | $115.20 | $119.68 | +$4.48 |
| O3 | $121.89 | $123.18 | +$1.29 |
| O4 | $52.56 | $56.67 | +$4.11 |
| Weighted sensitivity | — | — | +$5.03 |

Base outcome values are unaffected.

### Unresolved findings

**Excess-asset realizability.** Corrected excess assets are RMB802,693 million, contributing **$47.80 per ADS** to O1–O4. They include RMB254,210 million of non-treasury investments and RMB203,207 million of equity-method investments at carrying amount. No asset-level evidence establishes realizable value, disposal tax or transferability. Alibaba reports RMB344.6 billion of restricted PRC net assets and RMB278.9 billion reserved for permanent PRC reinvestment, but does not map those restrictions to the modeled assets. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), pp. 14–15, 65, 130 and Note 26, p. F-72. No speculative haircut is applied.

**Unreported June-to-November operations.** The 132-day bridge is a run-rate estimate. Alibaba says commerce is seasonally strongest in the fourth calendar quarter and weakest in the first. September-quarter results will not be published until November 19. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), risk factors and seasonality discussion; [Alibaba November 6 announcement](https://www.alibabagroup.com/en-US/document-2054756418245885952). The effect cannot be computed without the September financial statements.

## Outcome and partition challenge

No probability or outcome change is supported.

The priority order—O5, O3, O1, O4, then residual O2—removes pairwise overlap and covers every future. Testing every corrected schedule against every operating gate produced:

| Schedule | O1 gate | O3 gate | O4 gate | Assignment evidence |
|---|---:|---:|---:|---|
| O1 | 1 | 0 | 0 | AI share 47.91%; AI-margin streak passed; applications positive in four late periods; cash gate passed in four; no commerce-decline streak |
| O2 | 0 | 0 | 0 | AI share 35.43%, but no AI-margin streak, profitable-application period or qualifying cash period; residual |
| O3 | 0 | 1 | 0 | Two-period capex test passed; commerce supplied ≥70% of positive segment EBITA in all four late periods |
| O4 | 0 | 0 | 1 | Six high-capex P1–P6 periods; cumulative P6 pre-borrow cash RMB(457,692)m; debt increase RMB352,462m |
| O5 | — | — | — | Continuously tested first; representative value remains zero |

The five probabilities total exactly 1. No September-quarter results or later financial filing existed by the valuation date; Alibaba’s latest announcement schedules those results for November 19.

# Corrections

**Constants —** `r = 4.88% + 4.41% = 9.29%`; valuation date 2026-11-09; NYSE BABA ADS, eight ordinary shares per ADS; diluted count 2,515,205,947.875 ADS; FX RMB6.6760/USD; valuation-date excess assets RMB802,692.561m; `L = RMB266,530m / RMB615,464.75m = 43.3054858%`; schedules use RMB millions and values use USD/ADS.

The share count remains supported by 19,901,959,514 issued ordinary shares plus 27,424,000 options and 192,264,069 RSUs, divided by eight. Convertibles remain debt. [Alibaba October 2026 Monthly Return](https://www.sec.gov/Archives/edgar/data/1577552/000110465926122960/tm2629111d1_ex99-1.htm), pp. 2–6.

## Independently rederived TTM baseline

| Line | Filing calculation | Result | Status |
|---|---|---:|---|
| Revenue | 1,023,670 + 268,953 − 247,652 | 1,044,971 | Derived |
| Common net income | 105,904 + 10,537 − 43,116 | 73,325 | Derived |
| D&A-like | (37,067 + 10,051) + (11,814 + 665) − (6,891 + 807) | 51,899 | Derived |
| Capex | 126,063 + 67,678 − 38,676 | 155,065 | Derived |
| Raw WC investment | Balance-sheet proxy | 15,775 | Derived, misclassified |
| Corrected WC investment | 15,775 + 16,962.75 − 32,952.56 | **(214.81)** | Derived estimate |
| Net borrowing | FY2026 and June debt cash flows | 46,750 | Derived |
| **Corrected owner cash** | 73,325 + 51,899 − 155,065 − (−214.81) + 46,750 | **17,123.81** | Derived estimate |

The source figures are in the [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), consolidated statements and cash-flow notes, and the June 2025 and June 2026 releases, pp. 17–23.

## Corrected June 30–November 9 bridge

| Bridge line | RMBm |
|---|---:|
| Revenue | 389,060.778 |
| Normalized EBIT | 34,286.729 |
| Interest | (3,498.918) |
| Tax | (7,081.196) |
| NCI | (972.652) |
| Common net income | 22,733.962 |
| D&A | 18,051.814 |
| Capex | (97,901.326) |
| Working-capital investment | (11,903.507) |
| Net investment | 91,753.019 |
| Net borrowing | 39,734.091 |
| **Owner cash** | **(29,284.966)** |
| Valuation-date debt | 306,264.091 |
| Valuation-date operating IC | 707,217.769 |
| **Valuation-date excess assets** | **802,692.561** |

Known placement, dividend and DOJ flows remain incorporated in the research-stage excess-asset bridge. The table adds the estimated intervening operating cash only; no pre-valuation cash is discounted as a future receipt.

## Period 1 retest

Alibaba gave no consolidated P1 revenue, margin, D&A or tax guidance and no annual capex allocation. Latest-quarter annualized comparators are revenue RMB1,075,812 million, normalized EBIT margin 8.81%, capex RMB270,712 million and D&A-like RMB49,916 million.

| Line | O1 | O2 | O3 | O4 | Latest-quarter run rate |
|---|---:|---:|---:|---:|---:|
| Revenue | 1,158,598 | 1,117,764 | 1,075,738 | 1,106,910 | 1,075,812 |
| EBIT margin | 10.18% | 11.69% | 11.72% | 6.80% | 8.81% |
| Capex | 185,376 | 190,020 | 141,997 | 221,382 | 270,712 |
| D&A-like | 60,247 | 58,124 | 53,787 | 57,559 | 49,916 |
| Tax rate | 23.0% | 23.0% | 23.0% | 23.0% | 57.4% actual |

The revenue paths remain within 10% of the run rate. Every capex estimate is more than 10% below the annualized June spike because Alibaba expressly attributed June capex to procurement cycles, anticipated agent adoption and higher chip prices; the model does not repeat that quarter unchanged four times.

O1–O3 margins assume different speeds of cloud/application improvement, while O4 retains the investment-arms-race pressure. The SBC correction raises every forecast margin by 35.57 basis points. The 23% tax rate remains tied to FY2026 rather than the one-quarter 57.4% rate distorted by investment and impairment items.

## Corrected owner-cash bridges

| Outcome | Common NI | D&A | Capex | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 79,322 | 60,247 | (185,376) | +14,075 release | 48,092 | **16,361** |
| O2 | 89,294 | 58,124 | (190,020) | +12,957 release | 51,507 | **21,863** |
| O3 | 85,862 | 53,787 | (141,997) | +16,603 release | 31,010 | **45,264** |
| O4 | 47,718 | 57,559 | (221,382) | +51 release | 70,922 | **(45,132)** |

SBC is already included in common net income and is not added back.

## Operating-balance-sheet checks

| Outcome | P1 debt | P1 invested capital | P10 debt | P10 invested capital |
|---|---:|---:|---:|---:|
| O1 | 354,356 | 818,272 | 767,779 | 1,772,936 |
| O2 | 357,771 | 826,157 | 626,405 | 1,446,479 |
| O3 | 337,274 | 778,826 | 451,680 | 1,043,008 |
| O4 | 377,186 | 870,989 | 764,942 | 1,766,386 |

For all 40 forecast periods:

- closing IC − opening IC equals net investment;
- closing debt − opening debt equals net borrowing;
- book-equity change equals common NI less owner cash;
- debt equals `L × invested capital` after each roll-forward; and
- all tested residuals were below RMB0.000001 million.

## Corrected terminal economics

| Outcome | `g` | Revenue | EBIT margin | D&A | Capex | WC investment | Net investment | Implied return |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.5% | 2,554,204 | 18.74% | 153,252 | 298,923 | (6,844) | 138,827 | **9.29%** |
| O2 | 3.0% | 1,739,719 | 12.68% | 86,986 | 147,783 | (5,940) | 54,857 | **9.29%** |
| O3 | 2.5% | 1,292,448 | 14.71% | 51,698 | 84,009 | (5,177) | 27,134 | **13.49%** |
| O4 | 2.0% | 1,466,646 | 10.56% | 102,665 | 175,997 | (1,703) | 71,629 | **3.33%** |

## Corrected valuation components

| Outcome | PV explicit cash | PV terminal | Excess assets | Equity value | USD/ADS |
|---|---:|---:|---:|---:|---:|
| O1 | 741,049 | 1,845,292 | 802,693 | 3,389,034 | **$201.83** |
| O2 | 431,289 | 752,889 | 802,693 | 1,986,871 | **$118.33** |
| O3 | 507,402 | 690,034 | 802,693 | 2,000,128 | **$119.12** |
| O4 | 5,201 | 298,362 | 802,693 | 1,106,256 | **$65.88** |
| O5 | 0 | 0 | 0 | 0 | **$0.00** |

The independent calculation reproduced every original modeled value within $0.001 before applying corrections. The probability sum is exactly 1. The decimal sanity test `12.5 × 0.08 = 1.000` passed.

The complete reproducible calculation is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261109T213920Z-0974/workings/04-refute-recompute.ps1:1). It imports only the stated scenario-driver arrays and independently rebuilds the bridge, income statements, owner-cash flows, balance sheets, discount factors, terminal values and partition tests.

All cited web sources were retrieved or rechecked on 2026-11-09 between approximately 17:12 and 17:52 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | `L` mixed June funding with post-June excess assets. Correct June IC is RMB615,464.75m and `L` is 43.3055%. Use the date-consistent denominator. | Confirmed | Yes | Exact within model: O1 −$3.22; O2 −$2.08; O3 −$1.17; O4 −$2.87; O5 $0.00; weighted −$2.18 |
| R2 | Calculation error | Dividend payables were treated as operating working capital. Correct estimated TTM WC from RMB15,775m investment to RMB215m release, correct owner cash to RMB17,124m and shift forecast NWC ratios by 1.5767 points. | Confirmed | Yes | Estimate: O1 −$0.97; O2 −$0.47; O3 −$0.19; O4 −$0.27; O5 $0.00; weighted −$0.46 |
| R3 | Calculation error | Adjusted EBITA added back only non-cash SBC, but the model subtracted total SBC. Subtract the non-cash portion only; retain all SBC expense once. | Confirmed | Yes | Estimate: O1 +$4.75; O2 +$3.28; O3 +$2.45; O4 +$2.67; O5 $0.00; weighted +$3.21 |
| R4 | Outside discrepancy | November 9 H.10 supplies RMB6.6760/USD versus the stale 6.6538 input. Use the newest observation. | Confirmed | Yes | Exact translation: O1 −$0.72; O2 −$0.40; O3 −$0.40; O4 −$0.22; O5 $0.00; weighted −$0.43 |
| R5 | Outside discrepancy | Treasury’s November 9 10-year par yield is 4.88%; with the unchanged 4.41% ERP, `r` is 9.29%, not 9.27%. | Confirmed | Yes | Exact within model: O1 −$0.71; O2 −$0.27; O3 −$0.23; O4 −$0.09; O5 $0.00; weighted −$0.31 |
| R6 | Assumption | O1/O2 terminal excess returns were attributed to Alipay even though the agreement protects marketplace payment economics, not cloud/AI reinvestment. Set their terminal return on new capital to `r`. | Confirmed | Yes | Estimate: O1 −$13.50; O2 −$1.90; O3/O4/O5 $0.00; weighted −$3.40 |
| R7 | Calculation error | Pre-fade WC investment used the P6 ratio only on incremental revenue instead of terminal closing NWC. Correct the sensitivity formula. | Confirmed | Yes | Base O1–O5 and weighted $0.00; sensitivity effects O1 +$11.84, O2 +$4.48, O3 +$1.29, O4 +$4.11, weighted +$5.03 |
| R8 | Assumption | RMB802,693m of excess assets are carried at accounting amounts without asset-level realizability, tax or remittance evidence. Obtain an asset/jurisdiction schedule before applying a haircut. | Unresolved | No | O1–O4 and weighted cannot be computed; O5 $0.00 |
| R9 | Assumption | The 132-day bridge lacks actual September statements and cannot reproduce seasonal operating cash. Replace it when November 19 results become available. | Unresolved | No | O1–O4 and weighted cannot be computed; O5 $0.00 |
| R10 | Assumption | Possible outcome overlap or omission was tested against every schedule. Priority ordering removes overlap and O2 captures the residual. Keep outcomes and probabilities. | Rejected | No | O1–O5 and weighted $0.00 |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 AI Flywheel | $216.21 | **$201.83** |
| O2 Cloud Utility | $120.16 | **$118.33** |
| O3 Commerce Retrenchment | $118.65 | **$119.12** |
| O4 Capital Spiral | $66.67 | **$65.88** |
| O5 Claim Failure | $0.00 | **$0.00** |
| **Probability-weighted** | **$127.51** | **$123.93** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Flywheel | 20% | **$201.83** |
| O2 | Cloud Utility | 37% | **$118.33** |
| O3 | Commerce Retrenchment | 24% | **$119.12** |
| O4 | Capital Spiral | 17% | **$65.88** |
| O5 | Claim Failure | 2% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$123.93** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 20% → 20% | $216.21 → $212.99 |
| R1 | O2 | 37% → 37% | $120.16 → $118.08 |
| R1 | O3 | 24% → 24% | $118.65 → $117.48 |
| R1 | O4 | 17% → 17% | $66.67 → $63.79 |
| R1 | Weighted | 100% → 100% | $127.51 → $125.33 |
| R2 | O1 | 20% → 20% | $212.99 → $212.02 |
| R2 | O2 | 37% → 37% | $118.08 → $117.61 |
| R2 | O3 | 24% → 24% | $117.48 → $117.29 |
| R2 | O4 | 17% → 17% | $63.79 → $63.52 |
| R2 | Weighted | 100% → 100% | $125.33 → $124.87 |
| R3 | O1 | 20% → 20% | $212.02 → $216.76 |
| R3 | O2 | 37% → 37% | $117.61 → $120.89 |
| R3 | O3 | 24% → 24% | $117.29 → $119.74 |
| R3 | O4 | 17% → 17% | $63.52 → $66.19 |
| R3 | Weighted | 100% → 100% | $124.87 → $128.07 |
| R4 | O1 | 20% → 20% | $216.76 → $216.04 |
| R4 | O2 | 37% → 37% | $120.89 → $120.49 |
| R4 | O3 | 24% → 24% | $119.74 → $119.34 |
| R4 | O4 | 17% → 17% | $66.19 → $65.97 |
| R4 | Weighted | 100% → 100% | $128.07 → $127.65 |
| R5 | O1 | 20% → 20% | $216.04 → $215.33 |
| R5 | O2 | 37% → 37% | $120.49 → $120.23 |
| R5 | O3 | 24% → 24% | $119.34 → $119.12 |
| R5 | O4 | 17% → 17% | $65.97 → $65.88 |
| R5 | Weighted | 100% → 100% | $127.65 → $127.34 |
| R6 | O1 | 20% → 20% | $215.33 → $201.83 |
| R6 | O2 | 37% → 37% | $120.23 → $118.33 |
| R6 | Weighted | 100% → 100% | $127.34 → $123.93 |
| R7 | O1–O5 | Unchanged | Base values unchanged; pre-fade sensitivity corrected as shown |