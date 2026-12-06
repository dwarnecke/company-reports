Constants — **r = 9.56% = 5.15% U.S. Treasury nominal 10-year par yield (November 13, 2026) + 4.41% Damodaran monthly implied U.S. ERP, trailing 12 months with adjusted payout (November 1, 2026), added without intermediate rounding; valuation date November 15, 2026; diluted shares 164.621850 million; excess assets $6,492.947 million; L = $0 debt / $697.701 million latest invested capital = 0%; schedules are USD millions except per-share values.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, November 1, 2026 line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

# Veeva Systems Inc. — Model stage

## Conclusion

The probability-weighted scenario value is **$181.43 per VEEV share**. The four representative outcome values are:

- O1 Agentic platform: **$242.60**
- O2 Core compounding: **$184.16**
- O3 CRM displacement: **$122.96**
- O4 Trust fracture: **$82.20**

All values are unfloored and positive, so the common-equity floor does not bind. Net borrowing is zero in every outcome, making each value identical to its value with net borrowing set to zero. Holding period-4 pre-fade ratios through the terminal period reduces the weighted value to **$172.58**.

No model evidence contradicted the Weigh-stage outcomes or probabilities; they remain 25%, 50%, 20% and 5%.

## Evidence conventions and sources

- **Fact:** directly reported.
- **Derived:** calculated from sourced inputs.
- **Judgment:** model assumption.
- All sources were retrieved November 15, 2026, CST.

Principal sources:

- **M1 — 09:43:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column.
- **M2 — 09:44:** Aswath Damodaran, NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout measure.
- **M3 — 09:45:** SEC, [Veeva Form 10-Q for July 31, 2026](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm), balance sheet p. 4, income statement p. 5, cash flow p. 7, dilution Note 11 p. 16, liquidity pp. 27–30.
- **M4 — 09:47:** SEC, [Veeva Form 10-Q for April 30, 2026](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000026/veev-20260430.htm), income statement p. 5 and cash flow p. 7.
- **M5 — 09:45:** SEC/Veeva, [Second-quarter FY2027 results and guidance](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000032/veev-20260731xex991.htm), pp. 1–2.
- **M6 — 09:32:** Veeva, [2026 Investor Day presentation](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf), targets pp. 47–49 and operating statistics pp. 56–59.
- **M7 — 09:46:** SEC, [Veeva FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm), MD&A pp. 41–52, financial statements pp. 54–80.

The reproducible decimal model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261115T151639Z-d383/workings/03-model-dcf.ps1). Its revenue, owner-cash and invested-capital identities were checked to decimal precision.

## Rate

**Derived:** `r = 0.0515 + 0.0441 = 0.0956`.

The Treasury observation is the newest published business-day par yield before the Sunday valuation date. The ERP is Damodaran’s newest monthly trailing-12-month adjusted-payout estimate. No beta, company spread, debt cost or other adjustment enters `r`.

Discount factors are built through repeated decimal multiplication:

| Period | Discount factor |
|---:|---:|
| 1 | 1.095600 |
| 2 | 1.200339 |
| 3 | 1.315092 |
| 4 | 1.440815 |
| 5 | 1.578556 |
| 6 | 1.729466 |
| 7 | 1.894803 |
| 8 | 2.075947 |
| 9 | 2.274407 |
| 10 | 2.491840 |

## Timing, balance sheet and financing

Period 1 runs from November 16, 2026 through November 15, 2027. Subsequent periods end each November 15.

FY2027 guidance implies fourth-quarter revenue of:

`$3,684.500 − $1,810.911 H1 − $933.500 Q3 midpoint = $940.089 million`.

Only the future 77 of the quarter’s 92 days enter period 1:

`$940.089 × 77 / 92 = $786.814 million`.

The balance of each period-1 revenue estimate represents FY2028 Q1–Q3 plus November 1–15, 2027:

| Outcome | Future FY2027 Q4 slice | FY2028 quarters and November 1–15 | Period-1 revenue |
|---|---:|---:|---:|
| O1 | 786.814 | 3,413.186 | 4,200.000 |
| O2 | 786.814 | 3,313.186 | 4,100.000 |
| O3 | 786.814 | 3,163.186 | 3,950.000 |
| O4 | 786.814 | 2,813.186 | 3,600.000 |

The already-completed August 1–November 15 period is not counted as a future receipt. Because no balance sheet after July 31 was available, cash generated or spent during that interval is also not used to update the research-stage excess assets. The direction of this omission is uncertain because operating cash generation, acquisitions and repurchases all affect it.

Latest operating invested capital is derived as:

| Latest July 31, 2026 operating-capital component | Amount |
|---|---:|
| Minimum operating cash | 750.000 |
| Accounts receivable, unbilled receivables and prepaid assets, less payables, accrued liabilities and deferred revenue | (735.017) |
| Property, equipment and purchased intangibles | 135.130 |
| Deferred costs | 27.835 |
| Goodwill | 492.991 |
| Other operating assets less other long-term liabilities | 26.762 |
| **Invested capital** | **697.701** |
| Financial debt | — |
| **L** | **0%** |

The July working-capital position is unusually seasonal. The forecast therefore starts from a normalized valuation-date NWC ratio of **−5.68%**, equal to FY2026 year-end NWC divided by FY2026 revenue. This gives opening normalized NWC of **−$196.307 million** and normalized operating invested capital of **$1,236.411 million**. The latest-balance-sheet amount, not the normalized amount, determines `L`; both give zero leverage.

There is no disclosed bank or bond debt or credit facility. Consequently:

- opening debt, interest, refinancing, net borrowing and terminal borrowing are zero;
- acquisitions and dividends are not separate forecast items;
- no buyback accretion is modeled;
- shares remain 164.621850 million;
- no owner funding shortfall arises in the representative paths.

## Assumption register

| ID | Definition and units | Value and outcomes | Evidence and derivation | Uncertainty |
|---|---|---|---|---|
| A1 | Common equity hurdle | 9.56%, all periods and outcomes | M1 5.15% plus M2 4.41% | Rate and ERP will change after the valuation date |
| A2 | FY2027 starting revenue | Commercial subscription 1,405; R&D/Quality subscription 1,675; services 604.5; total 3,684.5 | M5–M6; sourced facts | Product guidance is annual and does not fix quarterly timing |
| A3 | Revenue drivers | Each product line equals prior revenue × `(1 + price) × (1 + volume)`; tables below | Pricing judgments are constrained by contract caps, concentrated customers and the outcome mechanism; volume is the exact residual | Veeva does not disclose price/volume separately |
| A4 | Owner-cash margin | O1 24%→31%; O2 23.5%→28%; O3 22%→22% after a trough; O4 18%→10%→18% | Weigh-stage outcome economics; TTM normalized operating owner-cash margin was 23.20% | Requires assumptions about SBC, operating leverage and cash reinvestment |
| A5 | GAAP operating margin | Solved so after-tax NI less net reinvestment equals each owner-cash path | SBC remains expensed; other income from separately valued investments is zero | GAAP margins become sensitive to tax and reinvestment assumptions |
| A6 | SBC expense, memo only | O1 13%→4%; O2 13.2%→5%; O3 14%→8%; O4 15%→10% of revenue | FY2022–FY2026 history 12.68%–16.66%; latest quarter 14.74% | Does not change owner cash separately because it is already in GAAP NI |
| A7 | Operating tax rate | 23.3% in P1, fading to 25% in P10 | Latest H1 effective rate 23.34%; FY2026 23.91%; M3 and M7 | Equity-compensation tax benefits and geographic mix are volatile |
| A8 | D&A | Approximately 1.1% in P1, generally fading to 0.7%–1.0% | Five-year history 1.19%–1.48%; latest-quarter annualized D&A 43.484 | Future acquisitions would change amortization |
| A9 | Capex | O1 1.0%→1.8%; O2 0.9%→1.6%; O3 1.0%→1.6%; O4 2.5%→3.8% | Five-year history 0.63%–1.11%; latest-quarter annualized capex 32.088 | O4 includes persistent remediation and redundant infrastructure |
| A10 | Operating NWC | O1 −5.5%; O2 −5%; O3 −4.5%→−2%; O4 −2%→+5% of revenue | FY2026 year-end −5.68%; annual cash-flow history ranged from releases to a 2.07%-of-revenue use | Billing seasonality and termination rights make this particularly uncertain |
| A11 | Other identified reinvestment | 0.1% of revenue in O1–O3; O4 0.8%→0.5% | Deferred-commission net reinvestment was 1.936 TTM; O4 adds remediation-related capitalized implementation costs as a judgment | Veeva does not disclose prospective deferred-commission additions |
| A12 | Financing share | L = 0%; all net investment owner-funded | No debt or facility in M3 | A future acquisition could create financing not modeled here |
| A13 | Terminal growth | O1 3.0%; O2 2.75%; O3 2.5%; O4 1.5% | Judgments reflecting nominal mature growth and each outcome’s remaining competitive position | Long-duration valuation is highly rate- and growth-sensitive |
| A14 | Operating balance sheet | Operating cash 750; goodwill 492.991 and other net operating assets 26.762 held constant; fixed and deferred assets roll with cash investment | M3 balances and model cash flows | No future acquisition goodwill is forecast |
| A15 | Excess assets and shares | 6,492.947; 164.621850 million shares | Research-stage derivations from M3 | Not updated for undisclosed post-July cash flow or dilution |

## Period-1 comparison

“Margin” in the outcome column is GAAP operating margin. Management’s FY2027 margin guidance is non-GAAP and therefore not directly comparable.

| Outcome | Line | Outcome P1 | Company guidance | Latest quarter annualized/run rate | P1 management target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 4,200.000 | FY2027 midpoint 3,684.500 | 3,711.852 | No numerical P1 target; $6bn calendar-2030 run-rate goal |
| O1 | Margin | 30.21% GAAP | ~44.51% non-GAAP FY2027 | 29.64% GAAP | ≥35% non-GAAP at the 2030 run rate, not P1 |
| O1 | Capex | 42.000 | Not guided | 32.088 | None |
| O1 | D&A | 46.200 | Not guided | 43.484 | None |
| O1 | Tax | 23.30% | No GAAP rate guide | 21.77% | None |
| O2 | Revenue | 4,100.000 | 3,684.500 | 3,711.852 | No numerical P1 target |
| O2 | Margin | 30.23% GAAP | ~44.51% non-GAAP | 29.64% GAAP | ≥35% non-GAAP at 2030 run rate |
| O2 | Capex | 36.900 | Not guided | 32.088 | None |
| O2 | D&A | 45.100 | Not guided | 43.484 | None |
| O2 | Tax | 23.30% | No GAAP rate guide | 21.77% | None |
| O3 | Revenue | 3,950.000 | 3,684.500 | 3,711.852 | No numerical P1 target |
| O3 | Margin | 29.30% GAAP | ~44.51% non-GAAP | 29.64% GAAP | None |
| O3 | Capex | 39.500 | Not guided | 32.088 | None |
| O3 | D&A | 43.450 | Not guided | 43.484 | None |
| O3 | Tax | 23.30% | No GAAP rate guide | 21.77% | None |
| O4 | Revenue | 3,600.000 | 3,684.500 | 3,711.852 | No numerical P1 target |
| O4 | Margin | 30.71% GAAP | ~44.51% non-GAAP | 29.64% GAAP | None |
| O4 | Capex | 90.000 | Not guided | 32.088 | None |
| O4 | D&A | 43.200 | Not guided | 43.484 | None |
| O4 | Tax | 23.30% | No GAAP rate guide | 21.77% | None |

Period-1 justification thresholds:

- O1 revenue is 13.99% above FY2027 guidance and 13.15% above the latest-quarter run rate. The additional growth is the central O1 mechanism: major CRM migrations, CRO distribution and paid AI/Falcon adoption.
- O2 revenue is 11.28% above guidance and 10.46% above the run rate. It reflects full-year contribution from currently early R&D/Quality products, while remaining below O1.
- O3 revenue is 7.21% above FY2027 guidance because R&D/Quality growth initially outweighs the beginning CRM contraction.
- Capex is 30.89%, 15.00%, 23.10% and 180.48% above the latest-quarter run rate in O1–O4 respectively. O1–O3 allow capacity and migration investment above Veeva’s unusually low physical-capital history. O4 deliberately includes duplicate infrastructure, remediation and customer-control investment.
- No D&A, tax or GAAP-margin estimate differs by more than 10% from its corresponding latest-quarter rate.
- IQVIA’s enterprise selection and the fourteen top-20 CRM commitments support adoption but have no disclosed contract values, so none is inserted as a separate period-1 receipt.

# O1 — Agentic platform

**Summary:** Commercial subscription grows through the Vault CRM migration and later moderates; R&D/Quality receives the largest contribution from Falcon, Vault AI, Study Suite and IQVIA distribution. Services peak as implementation demand grows and subsequently taper. Period-4 revenue is $6.8 billion and owner cash is $1.972 billion at 29%; period-10 revenue is $10.5 billion and owner cash is $3.255 billion at 31%.

**Value: $242.60 per share; value with net borrowing set to zero: $242.60.**

## Revenue drivers

P1 volume is relative to the FY2027 guided product base; later volume is relative to the preceding forecast period.

| P | End date | Commercial revenue; price / volume | R&D/Q revenue; price / volume | Services revenue; price / volume | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-15 | 1,600; 2.00% / 11.65% | 1,900; 2.20% / 10.99% | 700; 3.00% / 12.43% | 4,200 |
| 2 | 2028-11-15 | 1,860; 2.00% / 13.97% | 2,300; 2.20% / 18.45% | 790; 3.00% / 9.57% | 4,950 |
| 3 | 2029-11-15 | 2,160; 2.00% / 13.85% | 2,700; 2.20% / 14.86% | 960; 3.00% / 17.98% | 5,820 |
| 4 | 2030-11-15 | 2,500; 2.00% / 13.47% | 3,300; 2.20% / 19.59% | 1,000; 3.00% / 1.13% | 6,800 |
| 5 | 2031-11-15 | 2,730; 1.80% / 7.27% | 3,800; 2.00% / 12.89% | 1,120; 2.80% / 8.95% | 7,650 |
| 6 | 2032-11-15 | 2,930; 1.60% / 5.64% | 4,270; 1.80% / 10.38% | 1,220; 2.50% / 6.27% | 8,420 |
| 7 | 2033-11-15 | 3,080; 1.50% / 3.57% | 4,700; 1.60% / 8.34% | 1,320; 2.20% / 5.87% | 9,100 |
| 8 | 2034-11-15 | 3,200; 1.40% / 2.46% | 5,100; 1.50% / 6.91% | 1,360; 2.00% / 1.01% | 9,660 |
| 9 | 2035-11-15 | 3,300; 1.30% / 1.80% | 5,480; 1.40% / 5.97% | 1,340; 1.80% / (3.21%) | 10,120 |
| 10 | 2036-11-15 | 3,400; 1.20% / 1.81% | 5,800; 1.30% / 4.48% | 1,300; 1.50% / (4.42%) | 10,500 |

## Income statement, owner cash and discounting

Other income and interest are zero. Negative working-capital investment is a cash source.

| P | Operating income / margin | Tax / rate | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash / margin | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,268.979 / 30.21% | 295.672 / 23.3% | 973.307 | 546.000 | 46.200 | 42.000 | (34.693) | 4.200 | — | 1,008.000 / 24.0% | 920.044 |
| 2 | 1,573.431 / 31.79% | 369.756 / 23.5% | 1,203.675 | 594.000 | 51.975 | 54.450 | (41.250) | 4.950 | — | 1,237.500 / 25.0% | 1,030.958 |
| 3 | 2,022.323 / 34.75% | 481.313 / 23.8% | 1,541.010 | 611.100 | 58.200 | 69.840 | (47.850) | 5.820 | — | 1,571.400 / 27.0% | 1,194.898 |
| 4 | 2,573.026 / 37.84% | 617.526 / 24.0% | 1,955.500 | 612.000 | 64.600 | 95.200 | (53.900) | 6.800 | — | 1,972.000 / 29.0% | 1,368.670 |
| 5 | 2,986.214 / 39.04% | 722.664 / 24.2% | 2,263.550 | 612.000 | 68.850 | 114.750 | (46.750) | 7.650 | — | 2,256.750 / 29.5% | 1,429.629 |
| 6 | 3,379.921 / 40.14% | 824.701 / 24.4% | 2,555.220 | 589.400 | 71.570 | 134.720 | (42.350) | 8.420 | — | 2,526.000 / 30.0% | 1,460.566 |
| 7 | 3,727.984 / 40.97% | 917.084 / 24.6% | 2,810.900 | 546.000 | 72.800 | 154.700 | (37.400) | 9.100 | — | 2,757.300 / 30.3% | 1,455.191 |
| 8 | 4,031.144 / 41.73% | 999.724 / 24.8% | 3,031.420 | 502.320 | 72.450 | 169.050 | (30.800) | 9.660 | — | 2,955.960 / 30.6% | 1,423.909 |
| 9 | 4,275.734 / 42.25% | 1,064.658 / 24.9% | 3,211.076 | 455.400 | 72.864 | 182.160 | (25.300) | 10.120 | — | 3,116.960 / 30.8% | 1,370.449 |
| 10 | 4,480.133 / 42.67% | 1,120.033 / 25.0% | 3,360.100 | 420.000 | 73.500 | 189.000 | (20.900) | 10.500 | — | 3,255.000 / 31.0% | 1,306.263 |

Owner-cash bridge: `net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

## Operating balance sheet

Operating cash is 750.000, goodwill 492.991 and other net operating assets 26.762 throughout; debt is zero.

| P | Operating NWC | Net fixed assets and intangibles | Deferred-cost asset | Invested capital |
|---:|---:|---:|---:|---:|
| 1 | (231.000) | 130.930 | 32.035 | 1,201.718 |
| 2 | (272.250) | 133.405 | 36.985 | 1,167.893 |
| 3 | (320.100) | 145.045 | 42.805 | 1,137.503 |
| 4 | (374.000) | 175.645 | 49.605 | 1,121.003 |
| 5 | (420.750) | 221.545 | 57.255 | 1,127.803 |
| 6 | (463.100) | 284.695 | 65.675 | 1,157.023 |
| 7 | (500.500) | 366.595 | 74.775 | 1,210.623 |
| 8 | (531.300) | 463.195 | 84.435 | 1,286.083 |
| 9 | (556.600) | 572.491 | 94.555 | 1,380.199 |
| 10 | (577.500) | 687.991 | 105.055 | 1,485.299 |

# O2 — Core compounding

**Summary:** Commercial retains most major customers but AI is mainly a product and retention feature. Growth comes primarily from EDC, eCOA, RTSM, Safety, LIMS, Quality and clinical-network adoption. Migration services taper after period 4. Period-4 revenue is $5.8 billion with a 26% owner-cash margin; period-10 revenue is $8.2 billion with a 28% margin.

**Value: $184.16 per share; value with net borrowing set to zero: $184.16.**

## Revenue drivers

| P | End date | Commercial revenue; price / volume | R&D/Q revenue; price / volume | Services revenue; price / volume | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-15 | 1,550; 2.00% / 8.16% | 1,870; 2.00% / 9.45% | 680; 3.00% / 9.21% | 4,100 |
| 2 | 2028-11-15 | 1,700; 2.00% / 7.53% | 2,180; 2.00% / 14.29% | 770; 3.00% / 9.94% | 4,650 |
| 3 | 2029-11-15 | 1,850; 2.00% / 6.69% | 2,500; 2.00% / 12.43% | 870; 3.00% / 9.70% | 5,220 |
| 4 | 2030-11-15 | 2,000; 2.00% / 5.99% | 2,950; 2.00% / 15.69% | 850; 3.00% / (5.14%) | 5,800 |
| 5 | 2031-11-15 | 2,140; 1.80% / 5.11% | 3,350; 1.80% / 11.55% | 860; 2.50% / (1.29%) | 6,350 |
| 6 | 2032-11-15 | 2,250; 1.60% / 3.48% | 3,730; 1.60% / 9.59% | 870; 2.20% / (1.01%) | 6,850 |
| 7 | 2033-11-15 | 2,350; 1.50% / 2.90% | 4,080; 1.50% / 7.77% | 870; 2.00% / (1.96%) | 7,300 |
| 8 | 2034-11-15 | 2,420; 1.40% / 1.56% | 4,400; 1.40% / 6.35% | 850; 1.80% / (4.03%) | 7,670 |
| 9 | 2035-11-15 | 2,480; 1.20% / 1.26% | 4,680; 1.20% / 5.10% | 820; 1.50% / (4.96%) | 7,980 |
| 10 | 2036-11-15 | 2,530; 1.00% / 1.01% | 4,920; 1.00% / 4.09% | 750; 1.00% / (9.44%) | 8,200 |

## Income statement, owner cash and discounting

| P | Operating income / margin | Tax / rate | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash / margin | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,239.513 / 30.23% | 288.807 / 23.3% | 950.707 | 541.200 | 45.100 | 36.900 | (8.693) | 4.100 | — | 963.500 / 23.5% | 879.427 |
| 2 | 1,425.915 / 30.66% | 335.090 / 23.5% | 1,090.825 | 567.300 | 48.825 | 46.500 | (27.500) | 4.650 | — | 1,116.000 / 24.0% | 929.737 |
| 3 | 1,688.898 / 32.35% | 401.958 / 23.8% | 1,286.940 | 584.640 | 52.200 | 57.420 | (28.500) | 5.220 | — | 1,305.000 / 25.0% | 992.326 |
| 4 | 1,972.763 / 34.01% | 473.463 / 24.0% | 1,499.300 | 580.000 | 55.100 | 69.600 | (29.000) | 5.800 | — | 1,508.000 / 26.0% | 1,046.630 |
| 5 | 2,217.216 / 34.92% | 536.566 / 24.2% | 1,680.650 | 571.500 | 57.150 | 82.550 | (27.500) | 6.350 | — | 1,676.400 / 26.4% | 1,061.983 |
| 6 | 2,454.134 / 35.83% | 598.809 / 24.4% | 1,855.325 | 561.700 | 58.225 | 95.900 | (25.000) | 6.850 | — | 1,835.800 / 26.8% | 1,061.483 |
| 7 | 2,671.353 / 36.59% | 657.153 / 24.6% | 2,014.200 | 532.900 | 58.400 | 109.500 | (22.500) | 7.300 | — | 1,978.300 / 27.1% | 1,044.066 |
| 8 | 2,861.848 / 37.31% | 709.738 / 24.8% | 2,152.110 | 498.550 | 57.525 | 118.885 | (18.500) | 7.670 | — | 2,101.580 / 27.4% | 1,012.348 |
| 9 | 3,026.850 / 37.93% | 753.686 / 24.9% | 2,273.164 | 454.860 | 57.456 | 127.680 | (15.500) | 7.980 | — | 2,210.460 / 27.7% | 971.884 |
| 10 | 3,156.000 / 38.49% | 789.000 / 25.0% | 2,367.000 | 410.000 | 57.400 | 131.200 | (11.000) | 8.200 | — | 2,296.000 / 28.0% | 921.407 |

## Operating balance sheet

| P | Operating NWC | Net fixed assets and intangibles | Deferred-cost asset | Invested capital |
|---:|---:|---:|---:|---:|
| 1 | (205.000) | 126.930 | 31.935 | 1,223.618 |
| 2 | (232.500) | 124.605 | 36.585 | 1,198.443 |
| 3 | (261.000) | 129.825 | 41.805 | 1,180.383 |
| 4 | (290.000) | 144.325 | 47.605 | 1,171.683 |
| 5 | (317.500) | 169.725 | 53.955 | 1,175.933 |
| 6 | (342.500) | 207.400 | 60.805 | 1,195.458 |
| 7 | (365.000) | 258.500 | 68.105 | 1,231.358 |
| 8 | (383.500) | 319.860 | 75.775 | 1,281.888 |
| 9 | (399.000) | 390.084 | 83.755 | 1,344.592 |
| 10 | (410.000) | 463.884 | 91.955 | 1,415.592 |

# O3 — CRM displacement

**Summary:** Commercial subscription contracts as Salesforce wins major migrations, while R&D/Quality remains viable and grows. Service revenue falls as CRM migration work ends. Period-4 revenue is $4.6 billion and owner cash is $920 million; period-10 revenue is $5.9 billion and owner cash is $1.298 billion.

**Value: $122.96 per share; value with net borrowing set to zero: $122.96.**

## Revenue drivers

| P | End date | Commercial revenue; price / volume | R&D/Q revenue; price / volume | Services revenue; price / volume | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-15 | 1,430; (2.00%) / 3.86% | 1,880; 1.50% / 10.58% | 640; 2.00% / 3.80% | 3,950 |
| 2 | 2028-11-15 | 1,320; (3.00%) / (4.84%) | 2,100; 1.50% / 10.05% | 680; 2.00% / 4.17% | 4,100 |
| 3 | 2029-11-15 | 1,200; (3.00%) / (6.28%) | 2,350; 1.50% / 10.25% | 750; 2.00% / 8.13% | 4,300 |
| 4 | 2030-11-15 | 1,180; (2.00%) / 0.34% | 2,700; 1.50% / 13.20% | 720; 2.00% / (5.88%) | 4,600 |
| 5 | 2031-11-15 | 1,200; 0.00% / 1.69% | 2,950; 1.50% / 7.64% | 700; 1.50% / (4.21%) | 4,850 |
| 6 | 2032-11-15 | 1,230; 0.50% / 1.99% | 3,200; 1.40% / 6.98% | 650; 1.00% / (8.06%) | 5,080 |
| 7 | 2033-11-15 | 1,260; 0.80% / 1.63% | 3,430; 1.30% / 5.81% | 610; 1.00% / (7.08%) | 5,300 |
| 8 | 2034-11-15 | 1,290; 1.00% / 1.37% | 3,650; 1.20% / 5.15% | 580; 1.00% / (5.86%) | 5,520 |
| 9 | 2035-11-15 | 1,320; 1.00% / 1.31% | 3,850; 1.10% / 4.33% | 550; 1.00% / (6.11%) | 5,720 |
| 10 | 2036-11-15 | 1,350; 1.00% / 1.26% | 4,050; 1.00% / 4.15% | 500; 1.00% / (9.99%) | 5,900 |

## Income statement, owner cash and discounting

| P | Operating income / margin | Tax / rate | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash / margin | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,157.180 / 29.30% | 269.623 / 23.3% | 887.557 | 553.000 | 43.450 | 39.500 | 18.557 | 3.950 | — | 869.000 / 22.0% | 793.173 |
| 2 | 1,103.268 / 26.91% | 259.268 / 23.5% | 844.000 | 565.800 | 43.050 | 49.200 | 13.750 | 4.100 | — | 820.000 / 20.0% | 683.140 |
| 3 | 1,118.110 / 26.00% | 266.110 / 23.8% | 852.000 | 559.000 | 43.000 | 60.200 | 13.500 | 4.300 | — | 817.000 / 19.0% | 621.249 |
| 4 | 1,284.474 / 27.92% | 308.274 / 24.0% | 976.200 | 552.000 | 43.700 | 82.800 | 12.500 | 4.600 | — | 920.000 / 20.0% | 638.528 |
| 5 | 1,384.960 / 28.56% | 335.160 / 24.2% | 1,049.800 | 543.200 | 43.650 | 87.300 | 16.750 | 4.850 | — | 984.550 / 20.3% | 623.703 |
| 6 | 1,477.421 / 29.08% | 360.491 / 24.4% | 1,116.930 | 533.400 | 45.720 | 86.360 | 19.650 | 5.080 | — | 1,051.560 / 20.7% | 608.026 |
| 7 | 1,533.554 / 28.93% | 377.254 / 24.6% | 1,156.300 | 519.400 | 45.050 | 87.450 | (4.400) | 5.300 | — | 1,113.000 / 21.0% | 587.396 |
| 8 | 1,627.394 / 29.48% | 403.594 / 24.8% | 1,223.800 | 507.840 | 46.920 | 88.320 | (4.400) | 5.520 | — | 1,181.280 / 21.4% | 569.032 |
| 9 | 1,716.005 / 30.00% | 427.285 / 24.9% | 1,288.720 | 486.200 | 45.760 | 91.520 | (4.000) | 5.720 | — | 1,241.240 / 21.7% | 545.742 |
| 10 | 1,796.667 / 30.45% | 449.167 / 25.0% | 1,347.500 | 472.000 | 47.200 | 94.400 | (3.600) | 5.900 | — | 1,298.000 / 22.0% | 520.900 |

## Operating balance sheet

| P | Operating NWC | Net fixed assets and intangibles | Deferred-cost asset | Invested capital |
|---:|---:|---:|---:|---:|
| 1 | (177.750) | 131.180 | 31.785 | 1,254.968 |
| 2 | (164.000) | 137.330 | 35.885 | 1,278.968 |
| 3 | (150.500) | 154.530 | 40.185 | 1,313.968 |
| 4 | (138.000) | 193.630 | 44.785 | 1,370.168 |
| 5 | (121.250) | 237.280 | 49.635 | 1,435.418 |
| 6 | (101.600) | 277.920 | 54.715 | 1,500.788 |
| 7 | (106.000) | 320.320 | 60.015 | 1,544.088 |
| 8 | (110.400) | 361.720 | 65.535 | 1,586.608 |
| 9 | (114.400) | 407.480 | 71.255 | 1,634.088 |
| 10 | (118.000) | 454.680 | 77.155 | 1,683.588 |

# O4 — Trust fracture

**Summary:** A cross-suite loss of trust reduces Commercial and R&D/Quality demand, removes advance-payment funding and requires remediation investment. Revenue bottoms in period 3; owner-cash margin bottoms at 10% in period 2. Period-4 revenue is $3.3 billion and owner cash is $495 million; period-10 revenue is $4.0 billion and owner cash is $720 million.

**Value: $82.20 per share; value with net borrowing set to zero: $82.20.**

## Revenue drivers

| P | End date | Commercial revenue; price / volume | R&D/Q revenue; price / volume | Services revenue; price / volume | Total revenue |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-15 | 1,300; (5.00%) / (2.60%) | 1,700; (2.00%) / 3.56% | 600; 0.00% / (0.74%) | 3,600 |
| 2 | 2028-11-15 | 1,100; (5.00%) / (10.93%) | 1,650; (2.00%) / (0.96%) | 600; 0.00% / 0.00% | 3,350 |
| 3 | 2029-11-15 | 920; (4.00%) / (12.88%) | 1,650; (1.00%) / 1.01% | 630; 0.00% / 5.00% | 3,200 |
| 4 | 2030-11-15 | 850; (2.00%) / (5.72%) | 1,850; 0.00% / 12.12% | 600; 0.00% / (4.76%) | 3,300 |
| 5 | 2031-11-15 | 860; 0.00% / 1.18% | 1,950; 0.50% / 4.88% | 610; 0.00% / 1.67% | 3,420 |
| 6 | 2032-11-15 | 880; 0.00% / 2.33% | 2,050; 0.50% / 4.61% | 620; 0.00% / 1.64% | 3,550 |
| 7 | 2033-11-15 | 900; 0.50% / 1.76% | 2,160; 0.80% / 4.53% | 620; 0.00% / 0.00% | 3,680 |
| 8 | 2034-11-15 | 930; 0.50% / 2.82% | 2,260; 0.80% / 3.80% | 610; 0.00% / (1.61%) | 3,800 |
| 9 | 2035-11-15 | 960; 0.80% / 2.41% | 2,350; 1.00% / 2.95% | 600; 0.00% / (1.64%) | 3,910 |
| 10 | 2036-11-15 | 1,000; 1.00% / 3.14% | 2,400; 1.00% / 1.12% | 600; 0.00% / 0.00% | 4,000 |

## Income statement, owner cash and discounting

| P | Operating income / margin | Tax / rate | Net income | SBC memo | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash / margin | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,105.485 / 30.71% | 257.578 / 23.3% | 847.907 | 540.000 | 43.200 | 90.000 | 124.307 | 28.800 | — | 648.000 / 18.0% | 591.457 |
| 2 | 676.536 / 20.20% | 158.986 / 23.5% | 517.550 | 519.250 | 40.200 | 117.250 | 72.000 | 33.500 | — | 335.000 / 10.0% | 279.088 |
| 3 | 749.606 / 23.43% | 178.406 / 23.8% | 571.200 | 512.000 | 36.800 | 128.000 | 64.000 | 32.000 | — | 384.000 / 12.0% | 291.995 |
| 4 | 866.711 / 26.26% | 208.011 / 24.0% | 658.700 | 528.000 | 36.300 | 138.600 | 35.000 | 26.400 | — | 495.000 / 15.0% | 343.556 |
| 5 | 918.404 / 26.85% | 222.254 / 24.2% | 696.150 | 530.100 | 35.910 | 140.220 | 37.800 | 23.940 | — | 530.100 / 15.5% | 335.813 |
| 6 | 948.380 / 26.71% | 231.405 / 24.4% | 716.975 | 514.750 | 37.275 | 142.000 | 22.950 | 21.300 | — | 568.000 / 16.0% | 328.425 |
| 7 | 1,005.849 / 27.33% | 247.439 / 24.6% | 758.410 | 496.800 | 36.800 | 143.520 | 24.250 | 20.240 | — | 607.200 / 16.5% | 320.455 |
| 8 | 1,036.303 / 27.27% | 257.003 / 24.8% | 779.300 | 475.000 | 38.000 | 146.300 | 6.000 | 19.000 | — | 646.000 / 17.0% | 311.183 |
| 9 | 1,090.253 / 27.88% | 271.473 / 24.9% | 818.780 | 437.920 | 39.100 | 148.580 | 5.500 | 19.550 | — | 684.250 / 17.5% | 300.848 |
| 10 | 1,142.000 / 28.55% | 285.500 / 25.0% | 856.500 | 400.000 | 40.000 | 152.000 | 4.500 | 20.000 | — | 720.000 / 18.0% | 288.943 |

## Operating balance sheet

| P | Operating NWC | Net fixed assets and intangibles | Deferred-cost asset | Invested capital |
|---:|---:|---:|---:|---:|
| 1 | (72.000) | 181.930 | 56.635 | 1,436.318 |
| 2 | — | 258.980 | 90.135 | 1,618.868 |
| 3 | 64.000 | 350.180 | 122.135 | 1,806.068 |
| 4 | 99.000 | 452.480 | 148.535 | 1,969.768 |
| 5 | 136.800 | 556.790 | 172.475 | 2,135.818 |
| 6 | 159.750 | 661.515 | 193.775 | 2,284.793 |
| 7 | 184.000 | 768.235 | 214.015 | 2,436.003 |
| 8 | 190.000 | 876.535 | 233.015 | 2,569.303 |
| 9 | 195.500 | 986.015 | 252.565 | 2,703.833 |
| 10 | 200.000 | 1,098.015 | 272.565 | 2,840.333 |

# Terminal economics and moat test

Terminal cash is computed from period 10, using period-10 operating, D&A, capex, working-capital and other-reinvestment ratios on period-11 revenue. Terminal reinvestment rate is net reinvestment divided by after-tax operating income. “Balance-sheet return” is the change in after-tax operating income divided by the change in invested capital.

| ID | P10 growth | `g` | Terminal revenue | Op margin | D&A | Capex | WC investment | Other reinvestment | Net reinvestment | Owner cash | Reinvestment rate | `g / reinvestment rate` | Balance-sheet return |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.75% | 3.00% | 10,815.000 | 42.67% | 75.705 | 194.670 | (17.325) | 10.815 | 112.455 | 3,348.448 | 3.25% | 92.33% | 89.64% |
| O2 | 2.76% | 2.75% | 8,425.500 | 38.49% | 58.979 | 134.808 | (11.275) | 8.426 | 72.980 | 2,359.113 | 3.00% | 91.65% | 89.19% |
| O3 | 3.15% | 2.50% | 6,047.500 | 30.45% | 48.380 | 96.760 | (2.950) | 6.048 | 51.478 | 1,329.710 | 3.73% | 67.08% | 65.44% |
| O4 | 2.30% | 1.50% | 4,060.000 | 28.55% | 40.600 | 154.280 | 3.000 | 20.300 | 136.980 | 732.368 | 15.76% | 9.52% | 9.38% |

Period-10 growth is within 0.8 percentage points of `g` in every outcome.

The normalized current operating-return proxy is **64.20%**, derived from $793.736 million TTM after-tax operating income over $1,236.411 million normalized operating invested capital. This is not a customer-cohort ROIC and is elevated because Veeva expenses R&D and sales development while advance customer billing reduces reported invested capital.

Terminal moat conclusions:

- **O1:** terminal returns materially above `r` and the current proxy rely on the structural installed-Vault switching-cost moat and mission-critical customer trust. Outcome-dependent proprietary data strengthens the path, but the time-boxed legacy CRM transition and individual patents are not used to support terminal returns.
- **O2:** the same structural regulated-workflow switching costs and trusted references support excess returns. AI monetization is not required.
- **O3:** the excess return applies only to the remaining R&D/Quality installed base. The model does not treat legacy CRM lock-in as surviving the 2029 support end.
- **O4:** neither terminal return measure exceeds `r`; no moat is assumed to preserve excess returns after the modeled trust fracture.

The O1–O3 returns remain unusually high and should be read with the accounting limitation above: internally developed software, regulatory know-how and customer acquisition are largely expensed rather than recorded as invested capital.

## Valuation and sensitivities

| ID | PV explicit cash | Terminal value at P10 | PV terminal value | Operating value | Excess assets | Equity value | Per share | Net borrowing zero | `r − 100 bp` | `r + 100 bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 12,960.578 | 51,043.415 | 20,484.222 | 33,444.800 | 6,492.947 | 39,937.747 | **242.60** | 242.60 | 283.39 | 212.76 |
| O2 | 9,921.292 | 34,641.887 | 13,902.129 | 23,823.420 | 6,492.947 | 30,316.367 | **184.16** | 184.16 | 211.36 | 164.01 |
| O3 | 6,190.889 | 18,834.419 | 7,558.437 | 13,749.326 | 6,492.947 | 20,242.273 | **122.96** | 122.96 | 137.52 | 112.05 |
| O4 | 3,391.763 | 9,086.445 | 3,646.480 | 7,038.242 | 6,492.947 | 13,531.189 | **82.20** | 82.20 | 88.76 | 77.11 |
| **Weighted** |  |  |  |  |  |  | **181.43** | **181.43** | **208.47** | **161.46** |

### Pre-fade-ratio sensitivity

Period 4 is the pre-fade year. The following sensitivity holds its GAAP operating margin, tax, D&A/revenue, capex/revenue, NWC/revenue and other-reinvestment/revenue ratios through periods 5–10 and the terminal year while retaining each outcome’s revenue path and terminal growth.

| ID | P4 operating margin | D&A / revenue | Capex / revenue | NWC / revenue | Other reinvestment / revenue | Tax | Per-share value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 37.84% | 0.95% | 1.40% | (5.50%) | 0.10% | 24.0% | 229.22 |
| O2 | 34.01% | 0.95% | 1.20% | (5.00%) | 0.10% | 24.0% | 175.11 |
| O3 | 27.92% | 0.95% | 1.80% | (3.00%) | 0.10% | 24.0% | 118.80 |
| O4 | 26.26% | 1.10% | 4.20% | 3.00% | 0.80% | 24.0% | 79.23 |
| **Weighted** |  |  |  |  |  |  | **172.58** |

## Limitations

- Veeva does not disclose price/volume, customer retention, product-level margins or customer-cohort returns. Product volume is therefore a derived residual.
- Commercial and R&D/Quality are product areas, not reportable segments; operating income is modeled only for the consolidated reportable segment.
- Post-July balance-sheet changes are unknown and are not estimated.
- The July NWC position is seasonally distorted; normalization to FY2026 year-end is a judgment.
- Future acquisitions are neither a use of cash nor a source of revenue. The evidence does not establish that the modeled paths require acquisitions, but actual acquisition activity could materially alter cash, amortization and goodwill.
- Terminal returns are sensitive to the accounting treatment of internally developed products and customer acquisition.
- The weighted value is a probability-weighted scenario value, not a statistical expectation or a market-price comparison.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 25% | **$242.60** |
| O2 | Core compounding | 50% | **$184.16** |
| O3 | CRM displacement | 20% | **$122.96** |
| O4 | Trust fracture | 5% | **$82.20** |
| **Weighted scenario value** |  | **100%** | **$181.43** |

**Change log:** none. This is the first stage assigning per-share values; the Weigh-stage outcome definitions and probabilities were not changed.