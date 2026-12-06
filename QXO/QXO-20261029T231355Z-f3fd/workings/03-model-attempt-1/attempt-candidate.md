# QXO — model stage

Valuation date: **October 29, 2026**. Security: **QXO, Inc. NYSE-listed common stock, ticker QXO**. Dollars are millions except per-share amounts.

The probability-weighted scenario value is **$6.78 per diluted share**. This is not a market-price target or statistical expectation. No market quote, consensus estimate, analyst target, or reverse DCF entered the assumptions.

| ID | Outcome | Probability | Per-share value | Weighted contribution |
|---|---|---:|---:|---:|
| O1 | Platform Compounding | 25% | $12.62 | $3.16 |
| O2 | Conventional Operation | 45% | $7.01 | $3.16 |
| O3 | Integration Retrenchment | 23% | $2.02 | $0.47 |
| O4 | Capital Restructuring | 7% | $0.00 | $0.00 |
|  | **Scenario value** | **100%** |  | **$6.78** |

The exact decimal schedules and reproducing PowerShell model are in [build_model.ps1](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/build_model.ps1), [model_schedule.csv](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/model_schedule.csv), [model_segments.csv](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/model_segments.csv), and [model_terminal.csv](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/QXO-20261029T231355Z-f3fd/model_terminal.csv).

## Evidence and common conventions

Primary sources were retrieved October 29, 2026, 18:35 CT:

- **S1:** SEC, [QXO Form 10-Q for June 30, 2026](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056919/qxo-20260630.htm): cover page; Notes 3, 6, 8 and 9; statements of operations and cash flows; MD&A “Results of Operations”; non-GAAP reconciliation.
- **S2:** SEC, [QXO/TopBuild unaudited pro forma combined financial information](https://www.sec.gov/Archives/edgar/data/1236275/000110465926062863/tm2612209d8_ex99-5.htm): pro forma balance sheet and statements of operations; Notes 3–7.
- **S3:** SEC/QXO, [Investor Q&A, July 9, 2026](https://www.sec.gov/Archives/edgar/data/1236275/000110465926082040/tm2620075d1_ex99-1.htm): pp. 4–10, questions 8–22.
- **S4:** SEC, [TopBuild 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633931/000110465926020481/bld-20251231x10k.htm): Items 1, 1A and 8; consolidated statements and segment note.
- **S5:** SEC/TopBuild, [Q1 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1633931/000110465926055225/bld-20260505xex99d1.htm): Financial Highlights, Sales Drivers, Segment Profitability, and cash-flow tables; and [Q1 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633931/000110465926055233/bld-20260331x10q.htm), Items 1–2.
- **S6:** SEC, [Beacon 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1124941/000112494125000021/becn-20241231.htm): consolidated statements, MD&A and cash-flow tables.
- **S7:** U.S. Census Bureau/HUD, [September 2026 new residential construction](https://www.census.gov/construction/nrc/current/): permits and starts tables, October 20, 2026.
- **S8:** CBO, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105): economic outlook and long-run output/inflation discussion.
- **S9:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): October 29, 2026 row, 10-year column.
- **S10:** Aswath Damodaran/NYU Stern, [Implied ERP update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm): October 1, 2026 trailing-12-month adjusted-payout ERP.

### Calculation controls

PowerShell decimal arithmetic produced:

```text
10 / 4 = 2.5
1.10 × 1.10 × 1.10 = 1.331
r = 0.0498 + 0.0420 = 0.0918
```

Owner cash flow in every operating outcome is:

```text
normalized net income attributable to the diluted common-equivalent claim
+ D&A
- capex
- working-capital investment
- other identified reinvestment
= owner cash flow
```

SBC remains in operating expense and is never added back.

Because the fixed research share count assumes conversion of all preferred instruments, preferred dividends are also treated on an if-converted basis and are not subtracted again. Subtracting the dividends while retaining their conversion shares would count the same claim twice. This is conservative in outcomes where optional preferred shares or warrants would in fact remain unconverted.

### Common assumption register

| Assumption | Value or definition | Evidence and status |
|---|---|---|
| Opening segment run rates | Roofing $10,604; LBM $2,380; installation $3,109.3; specialty distribution $2,674.1; total $18,767.4 | Derived: QXO Q2 sales $3,246 less Kodiak $595, annualized; Kodiak annualized; TopBuild Q1 segment external sales annualized. S1 and S5. |
| Latest adjusted EBITDA run rate | $2,042.5; 10.883% margin | Derived: `(QXO Q2 $272 + TopBuild Q1 $238.619) × 4`; divided by $18,767.4. S1 non-GAAP table and S5 Financial Highlights. |
| Interest | 2.8715% of revenue | Derived from filed 2025 pro forma interest expense `$496.3 / $17,283.7`. S2 statement of operations. This deliberately conservative normalization lets refinancing cost rise with scale even though principal is fixed. |
| Cash tax | 26% when pretax income is positive; zero benefit for losses | Judgment bracketed by TopBuild’s approximately 25% Q1 rate and QXO’s 29.1% Q2 rate excluding discrete items. S1 Note 10; S5 statements. |
| Depreciation | 1.25% of revenue | Judgment consistent with the asset-light distribution/installation history. |
| Amortization P1–P10 | $1,150; 1,050; 950; 850; 750; 650; 550; 450; 350; 250 | Judgment reflecting run-off of acquisition intangibles. Filed pro forma 2025 amortization was $1,217.6. S2. |
| SBC/revenue | O1/O2: 0.80% fading to 0.50%; O3: 1.00% fading to 0.60%; O4: 1.20% | Judgment. TTM QXO SBC was $127.5 on $9,898.2 sales, or 1.288%. It remains expensed. S1. |
| Opening operating NWC | $2,600.9 | Derived from S2: receivables + inventory + vendor rebates + prepaids − accounts payable − accrued expenses. |
| Opening net PPE | $1,155.8 | S2 pro forma balance sheet. |
| Opening other operating assets | $27,389.5 | Derived: goodwill $15,312.7 + intangibles $10,904.5 + ROU assets $1,117.2 + other assets $55.1. S2. |
| Opening operating invested capital | $31,446.2 | Derived: NWC $2,600.9 + PPE $1,155.8 + other assets $27,389.5 + minimum cash $300. |
| Minimum cash | $300 | Labeled judgment based on operating scale and historical cash. Excess assets therefore remain zero. |
| Debt-like principal | $9,294 | Derived reference: June funded principal $6,111 + July incremental term loan $3,000 + finance leases $183. No terminal debt subtraction because interest is already included in owner cash. S1 Notes 3 and 9; S2. |
| Diluted shares | 1,707.971417 million, constant | Research’s maximum-contractual count: Aug. 7 common 1,037.490709 + pre-funded warrants 42 + old convertible preferred 219 + mandatory preferred maximum 34.84845 + Series C 129.032258 + warrants 219 + awards 26.6. S1 cover and Notes 6–8. |
| Acquisition reinvestment | 1.0× incremental acquired sales | Judgment. Roughly consistent with Kodiak and Beacon sales multiples but below TopBuild’s price/sales multiple; therefore not suitable for another TopBuild-sized transaction. Embedded in “other reinvestment,” not separately financed. |
| Terminal growth | 2.5% | Judgment below CBO’s approximately 3.8% long-run nominal GDP combination of 1.8% real growth and 2.0% inflation. S8. |
| Terminal RONIC | 9.18%, equal to `r` | Required because research found no structural moat. TopBuild itself discloses low entry barriers, and QXO states competitors can in principle replicate its technology. S3 question 20; S4 Items 1/1A. |
| Discount rate | 9.18% | Treasury 10-year 4.98% on October 29 plus Damodaran October 1 adjusted-payout ERP 4.20%. S9 and S10. |
| Financing | Zero net borrowing; debt principal fixed; owner shortfalls accrue at 9.18%; shares fixed | Required policy convention. Positive owner cash is treated as distributable rather than automatically retained. |

Historical calibration used for capex, D&A, working capital and owner-cash margins:

| Business/year | D&A/revenue | Capex/revenue | WC investment/revenue | Owner-cash margin |
|---|---:|---:|---:|---:|
| Beacon 2022 | 1.89% | 1.07% | 3.27% | 2.06% |
| Beacon 2023 normalized | 1.93% | 1.35% | −1.48% | 6.30% |
| Beacon 2024 | 2.07% | 1.30% | 1.96% | 2.52% |
| TopBuild 2023 | 2.56% | 1.23% | −1.49% | 14.64% |
| TopBuild 2024 | 2.64% | 1.30% | 0.51% | 12.50% |
| TopBuild 2025 | 3.13% | 1.10% | −0.47% | 12.15% |

These are derived from S4 and S6 using the policy bridge. Beacon 2023 excludes the one-time $414.6 preferred-repurchase premium.

## Period 1 construction

P1 covers October 30, 2026 through October 29, 2027. Because QXO supplied no combined quarterly or full-year financial guidance, P1 starts with the latest annualized segment run rates and applies each outcome’s first-year price, volume and acquisition drivers. The 365-day result is allocated across the remaining and first quarters using day weights; this is a timing allocation, not a claim about quarterly seasonality.

| Outcome | Q4 2026 remaining 63 days | Q1 2027 | Q2 2027 | Q3 2027 | Q4 2027 first 29 days | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 3,378.9 | 4,827.0 | 4,880.6 | 4,934.2 | 1,555.4 | 19,576.0 |
| O2 | 3,303.8 | 4,719.7 | 4,772.1 | 4,824.6 | 1,520.8 | 19,140.9 |
| O3 | 3,086.2 | 4,408.8 | 4,457.8 | 4,506.8 | 1,420.6 | 17,880.2 |
| O4 | 3,016.8 | 4,309.7 | 4,357.6 | 4,405.4 | 1,388.7 | 17,478.1 |

| Outcome/line | P1 model | Company guidance | Latest annualized run rate excluding identified one-offs | P1 management target or signed contract |
|---|---:|---|---:|---|
| O1 revenue | 19,576.0 | None | 18,767.4 | No financial target |
| O1 EBITDA margin | 10.8% | None | 10.883% | Stack rollout: Beacon by Q1 2027; Kodiak/TopBuild by Q3 2027 |
| O1 capex | 293.6 | None | 164.0 | No amount |
| O1 D&A | 1,394.7 | None | 1,464.8 pro forma | No amount |
| O1 cash tax | 40.9 / 26% | None | TopBuild 25%; QXO 29.1% ex-discrete | None |
| O2 revenue | 19,140.9 | None | 18,767.4 | Same rollout dates |
| O2 EBITDA margin | 10.5% | None | 10.883% | Same rollout dates |
| O2 capex | 248.8 | None | 164.0 | No amount |
| O2 D&A | 1,389.3 | None | 1,464.8 | No amount |
| O2 cash tax | 18.4 / 26% | None | 25%–29.1% | None |
| O3 revenue | 17,880.2 | None | 18,767.4 | Rollout target fails under this mechanism |
| O3 EBITDA margin | 6.0% | None | 10.883% | No financial target |
| O3 capex | 143.0 | None | 164.0 | No amount |
| O3 D&A | 1,373.5 | None | 1,464.8 | No amount |
| O3 cash tax | 0 | None | 25%–29.1% | Pretax loss |
| O4 revenue | 17,478.1 | None | 18,767.4 | Rollout target fails |
| O4 EBITDA margin | 4.0% | None | 10.883% | No financial target |
| O4 capex | 122.3 | None | 164.0 | No amount |
| O4 D&A | 1,368.5 | None | 1,464.8 | No amount |
| O4 cash tax | 0 | None | 25%–29.1% | Pretax loss |

P1 capex differs by more than 10% from the run rate in every outcome. O1 and O2 use historical 1.3%–1.5% sales ratios and fund the disclosed systems rollout; O3 and O4 cut investment under retrenchment and distress. O3/O4 margin and tax differences are the defining operating-failure mechanisms, not extrapolations of the latest quarter.

Cash generated or spent between the latest reported/pro forma balance dates and October 29 cannot be observed in a filed post-TopBuild balance sheet. It is not booked as an excess asset or separate receipt. Acquisition financing is embedded in the $9.294 billion debt reference; subsequent operating cash is conservatively treated as part of the opening operating position.

## O1 — Platform Compounding

The representative path reaches $3.742 billion EBITDA in P4, 6.5% below management’s $4 billion organic 2030 target. It does not reach the $5.5 billion acquisition-assisted target because the policy prohibits incremental net borrowing and the model only permits internally funded tuck-ins in P2–P3. P10 revenue is $29.9 billion, 40% below the $50 billion within-a-decade target because acquisition activity stops and growth fades without a structural moat.

Exact segment price/volume/M&A percentage-point drivers by P1–P10:

- Roofing: `2.5/1.5/0; 2.5/3.0/0.5; 2.5/3.5/0.5; 2.5/3.0/0; 2/3/0; 2/2.5/0; 2/2/0; 2/1.5/0; 2/1.5/0; 2/1.5/0`.
- LBM: `2/2/0; 2/3/1; 2/3.5/1; 2/3/0; 2/3/0; 2/2.5/0; 2/2/0; 2/1.5/0; 2/1.5/0; 2/1.5/0`.
- Installation: `2.5/2.5/0; 2.5/3/1; 2.5/3.5/1; 2.5/3.5/0; 2/3/0; 2/3/0; 2/2.5/0; 2/2/0; 2/2/0; 2/2/0`.
- Specialty: `2/3/0; 2/3/1; 2/4/1; 2/4/0; 2/4/0; 2/3/0; 2/3/0; 2/2.5/0; 2/2/0; 2/2/0`.

These are judgments informed by management’s mid-to-high-single-digit organic claim and the disclosed proof points, but tempered by September housing starts declining 7.4% year over year and TopBuild Q1 organic price/volume of −1.6%/−5.5%. [Census release](https://www.census.gov/construction/nrc/current/), S3 questions 8–12, and S5 Sales Drivers.

### Segment revenue

| P/end date | Roofing | LBM | Installation | Specialty | Total |
|---|---:|---:|---:|---:|---:|
| 1 / 2027-10-29 | 11,028.2 | 2,475.2 | 3,264.8 | 2,807.8 | 19,576.0 |
| 2 / 2028-10-29 | 11,689.8 | 2,623.7 | 3,477.0 | 2,976.3 | 20,766.9 |
| 3 / 2029-10-29 | 12,449.7 | 2,794.3 | 3,720.4 | 3,184.6 | 22,149.0 |
| 4 / 2030-10-29 | 13,134.4 | 2,934.0 | 3,943.6 | 3,375.7 | 23,387.7 |
| 5 / 2031-10-29 | 13,791.1 | 3,080.7 | 4,140.8 | 3,578.3 | 24,590.9 |
| 6 / 2032-10-29 | 14,411.7 | 3,219.3 | 4,347.8 | 3,757.2 | 25,736.0 |
| 7 / 2033-10-29 | 14,988.2 | 3,348.1 | 4,543.5 | 3,945.0 | 26,824.8 |
| 8 / 2034-10-29 | 15,512.8 | 3,465.2 | 4,725.2 | 4,122.6 | 27,825.8 |
| 9 / 2035-10-29 | 16,055.8 | 3,586.5 | 4,914.2 | 4,287.5 | 28,844.0 |
| 10 / 2036-10-29 | 16,617.7 | 3,712.1 | 5,110.8 | 4,459.0 | 29,899.5 |

### Income and owner-cash bridge

| P | Gross margin | Gross profit | EBITDA | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Other reinvest. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25.8% | 5,050.6 | 2,114.2 | 1,394.7 | 719.5 | 562.1 | 40.9 | 116.5 | 293.6 | 41.9 | 0.0 | 1,175.7 |
| 2 | 26.3% | 5,461.7 | 2,595.9 | 1,309.6 | 1,286.3 | 596.3 | 179.4 | 510.6 | 311.5 | 56.9 | 140.6 | 1,311.1 |
| 3 | 26.8% | 5,935.9 | 3,145.2 | 1,226.9 | 1,918.3 | 636.0 | 333.4 | 948.9 | 332.2 | 68.9 | 149.2 | 1,625.4 |
| 4 | 27.3% | 6,384.8 | 3,742.0 | 1,142.3 | 2,599.7 | 671.6 | 501.3 | 1,426.8 | 350.8 | 37.9 | 0.0 | 2,180.4 |
| 5 | 27.8% | 6,836.3 | 4,057.5 | 1,057.4 | 3,000.1 | 706.1 | 596.4 | 1,697.5 | 368.9 | 21.4 | 0.0 | 2,364.6 |
| 6 | 28.0% | 7,206.1 | 4,169.2 | 971.7 | 3,197.5 | 739.0 | 639.2 | 1,819.3 | 373.2 | 54.5 | 0.0 | 2,363.4 |
| 7 | 27.8% | 7,457.3 | 4,238.3 | 885.3 | 3,353.0 | 770.3 | 671.5 | 1,911.2 | 375.5 | 68.3 | 0.0 | 2,352.7 |
| 8 | 27.5% | 7,652.1 | 4,257.4 | 797.8 | 3,459.5 | 799.0 | 691.7 | 1,968.8 | 375.6 | 54.5 | 0.0 | 2,336.5 |
| 9 | 27.0% | 7,787.9 | 4,240.1 | 710.5 | 3,529.5 | 828.3 | 702.3 | 1,998.9 | 375.0 | 23.4 | 0.0 | 2,311.1 |
| 10 | 26.5% | 7,923.4 | 4,185.9 | 623.7 | 3,562.2 | 858.6 | 702.9 | 2,000.7 | 388.7 | 21.1 | 0.0 | 2,214.6 |

Owner-cash margins are 6.0%, 6.3%, 7.3%, 9.3%, 9.6%, 9.2%, 8.8%, 8.4%, 8.0%, and 7.4%.

### Operating balance sheet

| P | NWC | Net PPE | Other operating assets | Minimum cash | Invested capital | Debt claims | Owner funding |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,642.8 | 1,204.7 | 26,239.5 | 300 | 30,387.0 | 9,294 | 0 |
| 2 | 2,699.7 | 1,256.7 | 25,330.1 | 300 | 29,586.5 | 9,294 | 0 |
| 3 | 2,768.6 | 1,312.0 | 24,529.3 | 300 | 28,910.0 | 9,294 | 0 |
| 4 | 2,806.5 | 1,370.5 | 23,679.3 | 300 | 28,156.4 | 9,294 | 0 |
| 5 | 2,827.9 | 1,432.0 | 22,929.3 | 300 | 27,489.3 | 9,294 | 0 |
| 6 | 2,882.4 | 1,483.4 | 22,279.3 | 300 | 26,945.2 | 9,294 | 0 |
| 7 | 2,950.7 | 1,523.7 | 21,729.3 | 300 | 26,503.8 | 9,294 | 0 |
| 8 | 3,005.2 | 1,551.5 | 21,279.3 | 300 | 26,136.0 | 9,294 | 0 |
| 9 | 3,028.6 | 1,565.9 | 20,929.3 | 300 | 25,823.9 | 9,294 | 0 |
| 10 | 3,049.8 | 1,580.9 | 20,679.3 | 300 | 25,610.0 | 9,294 | 0 |

### Partition tests

| Test | Threshold | P1–P10 observed values | Pass |
|---|---|---|---:|
| Restructuring override | No default/restructuring | `0,0,0,0,0,0,0,0,0,0` | 1 |
| Retrenchment override | No qualifying integration event | `0,0,0,0,0,0,0,0,0,0` | 1 |
| Core stack | Operational across platforms by P3 | `0,0,1,1,1,1,1,1,1,1` | 1 |
| Proof points | At least 3 by P5 | `0,2,3,4,5,5,5,5,5,5` | 1 |
| P4/P5 owner margin | Both at least 7% | `9.3%, 9.6%` | 1 |
| Late owner margin | At least 7% in four P6–P10 periods; never below 5% | `9.2,8.8,8.4,8.0,7.4%` | 1 |
| Acquired revenue | At least 20% of P10 revenue | 31.7%, counting TopBuild closed July 1, 2026 and later tuck-ins | 1 |
| Claims/owner cash | P10 no worse than first post-close year | `7.9×` P1 to `4.2×` P10 | 1 |

### Terminal and value

| Item | Amount |
|---|---:|
| P11 revenue | 30,647.0 |
| EBITDA margin | 14.0% |
| D&A | 639.3 |
| Capex | 398.4 |
| NWC / ΔNWC | 3,126.0 / 76.2 |
| Net income | 2,050.7 |
| Required net reinvestment | 558.5 |
| Other terminal reinvestment | 723.2 |
| Terminal owner cash | 1,492.2 |
| Reinvestment rate | 27.23% |
| `g / reinvestment rate` | 9.18% |
| Balance-sheet `ΔNI / ΔIC` | 9.18% |
| Terminal value / PV | 22,338.8 / 9,281.7 |
| PV P1–P10 | 12,277.7 |
| Equity value | 21,559.4 |
| Per share | **$12.62** |

Holding P5 growth, margins, capex, NWC and reinvestment ratios rather than fading produces **$13.52 per share**. Rate sensitivity is **$13.51 at 8.18%, $12.62 at 9.18%, and $11.81 at 10.18%**.

## O2 — Conventional Operation

This path deploys the systems but does not demonstrate the economic proof required for O1. Price settles near 2%, volumes near 0.5%–2%, small tuck-ins occur in P2–P5, and EBITDA margin peaks at 11.0% before fading to 10.3%.

Driver notation remains price/volume/M&A:

- Roofing: `2.5/0/0; 2/1/0; 2/2/0; 2/1/0; 2/1/0; 2/0.8/0; 2/0.7/0; 2/0.6/0; 2/0.5/0; 2/0.5/0`.
- LBM, installation: `2/−1/0; 2/1/0.5; 2/2/0.5; 2/1/0.5; 2/1/0.5; 2/0.8/0; 2/0.7/0; 2/0.6/0; 2/0.5/0; 2/0.5/0`.
- Specialty differs only in P1 volume, which is 0%.

### Segment revenue

| P | Roofing | LBM | Installation | Specialty | Total |
|---|---:|---:|---:|---:|---:|
| 1 | 10,869.1 | 2,403.8 | 3,140.4 | 2,727.6 | 19,140.9 |
| 2 | 11,195.2 | 2,487.9 | 3,250.3 | 2,823.1 | 19,756.5 |
| 3 | 11,643.0 | 2,599.9 | 3,396.6 | 2,950.1 | 20,589.6 |
| 4 | 11,992.3 | 2,690.9 | 3,515.5 | 3,053.4 | 21,252.0 |
| 5 | 12,352.0 | 2,785.1 | 3,638.5 | 3,160.2 | 21,935.8 |
| 6 | 12,697.9 | 2,863.0 | 3,740.4 | 3,248.7 | 22,550.1 |
| 7 | 13,040.7 | 2,940.4 | 3,841.4 | 3,336.4 | 23,158.9 |
| 8 | 13,379.8 | 3,016.8 | 3,941.3 | 3,423.2 | 23,761.0 |
| 9 | 13,714.3 | 3,092.2 | 4,039.8 | 3,508.8 | 24,355.1 |
| 10 | 14,057.1 | 3,169.5 | 4,140.8 | 3,596.5 | 24,963.9 |

### Income and owner-cash bridge

| P | Gross margin | Gross profit | EBITDA | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Other reinvest. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 25.5% | 4,880.9 | 2,009.8 | 1,389.3 | 620.5 | 549.6 | 18.4 | 52.5 | 248.8 | 40.5 | 0.0 | 1,152.4 |
| 2 | 25.6% | 5,057.7 | 2,113.9 | 1,297.0 | 817.0 | 567.3 | 64.9 | 184.8 | 247.0 | 65.2 | 41.4 | 1,128.2 |
| 3 | 25.7% | 5,291.5 | 2,244.3 | 1,207.4 | 1,036.9 | 591.2 | 115.9 | 329.8 | 247.1 | 93.5 | 42.8 | 1,153.7 |
| 4 | 25.7% | 5,461.8 | 2,337.7 | 1,115.6 | 1,222.1 | 610.2 | 159.1 | 452.7 | 255.0 | 68.8 | 44.7 | 1,199.8 |
| 5 | 25.7% | 5,637.5 | 2,412.9 | 1,024.2 | 1,388.7 | 629.9 | 197.3 | 561.6 | 263.2 | 92.3 | 46.3 | 1,183.9 |
| 6 | 25.6% | 5,772.8 | 2,458.0 | 931.9 | 1,526.1 | 647.5 | 228.4 | 650.1 | 270.6 | 60.4 | 0.0 | 1,251.0 |
| 7 | 25.6% | 5,928.7 | 2,501.2 | 839.5 | 1,661.7 | 665.0 | 259.1 | 737.5 | 277.9 | 58.4 | 0.0 | 1,240.7 |
| 8 | 25.5% | 6,059.1 | 2,542.4 | 747.0 | 1,795.4 | 682.3 | 289.4 | 823.7 | 285.1 | 56.3 | 0.0 | 1,229.3 |
| 9 | 25.5% | 6,210.5 | 2,557.3 | 654.4 | 1,902.8 | 699.4 | 312.9 | 890.6 | 292.3 | 54.1 | 0.0 | 1,198.7 |
| 10 | 25.5% | 6,365.8 | 2,571.3 | 562.0 | 2,009.2 | 716.8 | 336.0 | 956.4 | 299.6 | 54.8 | 0.0 | 1,164.1 |

Owner-cash margin fades from 6.0% to 4.7%, within the weigh-stage 4%–6% mature range.

### Operating balance sheet

| P | NWC | Net PPE | Other operating assets | Invested capital | Debt | Owner funding |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 2,641.4 | 1,165.4 | 26,239.5 | 30,346.3 | 9,294 | 0 |
| 2 | 2,706.6 | 1,165.4 | 25,230.9 | 29,402.9 | 9,294 | 0 |
| 3 | 2,800.2 | 1,155.1 | 24,323.7 | 28,578.9 | 9,294 | 0 |
| 4 | 2,869.0 | 1,144.4 | 23,518.4 | 27,831.9 | 9,294 | 0 |
| 5 | 2,961.3 | 1,133.5 | 22,814.7 | 27,209.5 | 9,294 | 0 |
| 6 | 3,021.7 | 1,122.2 | 22,164.7 | 26,608.6 | 9,294 | 0 |
| 7 | 3,080.1 | 1,110.6 | 21,614.7 | 26,105.5 | 9,294 | 0 |
| 8 | 3,136.5 | 1,098.7 | 21,164.7 | 25,699.9 | 9,294 | 0 |
| 9 | 3,190.5 | 1,086.6 | 20,814.7 | 25,391.8 | 9,294 | 0 |
| 10 | 3,245.3 | 1,074.1 | 20,564.7 | 25,184.1 | 9,294 | 0 |

### Partition tests

| Test | Observed | Pass |
|---|---|---:|
| Default/restructuring | None | 1 |
| Retrenchment event | None | 1 |
| Stack operational | Operational by P3, but implementation alone is insufficient | 1 |
| At least three economic proof points by P5 | Only one modeled; owner margin never reaches 7% | 0 |
| O1 owner-margin test | P4/P5 5.6%/5.4% | 0 |
| O3 integration-event test | No disclosed rollback, impairment or disruption event | 0 |
| Residual solvent assignment | All override tests fail | 1 |

### Terminal and value

| Item | Amount |
|---|---:|
| P11 revenue | 25,588.0 |
| EBITDA margin | 10.3% |
| D&A / capex | 576.1 / 307.1 |
| NWC / ΔNWC | 3,326.4 / 81.1 |
| Net income | 980.3 |
| Required reinvestment | 267.0 |
| Other reinvestment | 454.9 |
| Terminal owner cash | 713.3 |
| Reinvestment rate / RONIC | 27.23% / 9.18% |
| Terminal value / PV | 10,678.5 / 4,436.9 |
| PV P1–P10 | 7,541.7 |
| Per share | **$7.01** |

Holding P5 ratios and growth produces **$6.31**, lower than the main case because the main fade eliminates acquisition spending after P5. Rate sensitivity: **$7.47 / $7.01 / $6.60** at `r − 100 bp`, `r`, and `r + 100 bp`.

## O3 — Integration Retrenchment

This outcome assumes a disclosed rollback or reorganization in P2, $3.0 billion and $2.0 billion noncash asset impairments in P3/P5, and remediation spending of 1.5%, 2.0%, 2.0%, 1.5%, 1.0% and 0.5% of revenue in P1–P6. Those amounts are labeled judgments, not announced plans.

Price/volume/M&A drivers:

- Roofing: `1/−5/0; 1/−4/0; 1/−2/0; 2/0/0; 2/1/0; 2/1/0; 2/1/0; 2/0.5/0; 2/0.5/0; 2/0.5/0`.
- LBM and installation: `1/−7/0; 1/−5/0; 1/−3/0; 2/−1/0; 2/0/0; 2/1/0; 2/1/0; 2/0.5/0; 2/0.5/0; 2/0.5/0`.
- Specialty: `1/−6/0; 1/−4/0; 1/−2/0; 2/0/0; 2/1/0; 2/1/0; 2/1/0; 2/0.5/0; 2/0.5/0; 2/0.5/0`.

### Segment revenue

| P | Roofing | LBM | Installation | Specialty | Total |
|---|---:|---:|---:|---:|---:|
| 1 | 10,179.8 | 2,237.2 | 2,922.8 | 2,540.4 | 17,880.2 |
| 2 | 9,874.4 | 2,147.7 | 2,805.8 | 2,464.2 | 17,292.2 |
| 3 | 9,775.7 | 2,104.8 | 2,749.7 | 2,439.6 | 17,069.8 |
| 4 | 9,971.2 | 2,125.8 | 2,777.2 | 2,488.4 | 17,362.6 |
| 5 | 10,270.4 | 2,168.3 | 2,832.8 | 2,563.0 | 17,834.4 |
| 6 | 10,578.5 | 2,233.4 | 2,917.8 | 2,639.9 | 18,369.5 |
| 7 | 10,895.8 | 2,300.4 | 3,005.3 | 2,719.1 | 18,920.6 |
| 8 | 11,168.2 | 2,357.9 | 3,080.4 | 2,787.1 | 19,393.6 |
| 9 | 11,447.4 | 2,416.8 | 3,157.4 | 2,856.7 | 19,878.4 |
| 10 | 11,733.6 | 2,477.2 | 3,236.4 | 2,928.2 | 20,375.4 |

### Income and owner-cash bridge

| P | Gross profit | EBITDA | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Remediation | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,291.3 | 1,072.8 | 1,373.5 | −300.7 | 513.4 | 0 | −814.1 | 143.0 | −8.3 | 268.2 | 156.4 |
| 2 | 4,063.7 | 864.6 | 1,266.2 | −401.5 | 496.5 | 0 | −898.1 | 121.0 | 1.2 | 345.8 | −100.0 |
| 3 | 3,926.0 | 682.8 | 1,163.4 | −480.6 | 490.2 | 0 | −970.7 | 119.5 | 52.0 | 341.4 | −320.2 |
| 4 | 4,080.2 | 868.1 | 1,067.0 | −198.9 | 498.6 | 0 | −697.5 | 138.9 | −41.4 | 260.4 | 11.6 |
| 5 | 4,280.3 | 1,070.1 | 972.9 | 97.1 | 512.1 | 0 | −415.0 | 160.5 | 35.1 | 178.3 | 184.0 |
| 6 | 4,500.5 | 1,285.9 | 879.6 | 406.2 | 527.5 | 0 | −121.2 | 183.7 | 42.4 | 91.8 | 440.4 |
| 7 | 4,635.5 | 1,419.0 | 786.5 | 632.5 | 543.3 | 23.2 | 66.0 | 189.2 | 61.5 | 0 | 601.8 |
| 8 | 4,751.4 | 1,551.5 | 692.4 | 859.1 | 556.9 | 78.6 | 223.6 | 193.9 | 29.8 | 0 | 692.3 |
| 9 | 4,870.2 | 1,590.3 | 598.5 | 991.8 | 570.8 | 109.5 | 311.5 | 198.8 | 49.5 | 0 | 661.8 |
| 10 | 4,992.0 | 1,670.8 | 504.7 | 1,166.1 | 585.1 | 151.1 | 429.9 | 203.8 | 29.8 | 0 | 701.1 |

Owner-cash margins are 0.9%, −0.6%, −1.9%, 0.1%, 1.0%, 2.4%, 3.2%, 3.6%, 3.3% and 3.4%.

### Operating balance sheet

| P | NWC | Net PPE | Other operating assets | Invested capital | Debt | Owner funding |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 2,592.6 | 1,075.3 | 26,507.7 | 30,475.7 | 9,294 | 0 |
| 2 | 2,593.8 | 980.2 | 25,803.5 | 29,677.6 | 9,294 | 100.0 |
| 3 | 2,645.8 | 886.3 | 22,194.9 | 26,027.1 | 9,294 | 429.4 |
| 4 | 2,604.4 | 808.2 | 21,605.4 | 25,318.0 | 9,294 | 468.9 |
| 5 | 2,639.5 | 745.8 | 19,033.7 | 22,719.0 | 9,294 | 511.9 |
| 6 | 2,681.9 | 699.9 | 18,475.6 | 22,157.4 | 9,294 | 558.9 |
| 7 | 2,743.5 | 652.6 | 17,925.6 | 21,621.6 | 9,294 | 610.2 |
| 8 | 2,773.3 | 604.1 | 17,475.6 | 21,152.9 | 9,294 | 666.2 |
| 9 | 2,822.7 | 554.4 | 17,125.6 | 20,802.7 | 9,294 | 727.4 |
| 10 | 2,852.6 | 503.5 | 16,875.6 | 20,531.6 | 9,294 | 794.1 |

This path needs owner funding despite management’s statement that it does not foresee near-term equity. Under the policy, the shortfalls accrue at 9.18% without issuing shares. That contradiction is intrinsic to the downside mechanism, not a probability change.

### Partition tests

| Test | Observed | Pass |
|---|---|---:|
| Restructuring override | No payment default or restructuring | 1 |
| Integration event | Rollback/reorganization disclosed in P2; impairments in P3/P5 | 1 |
| Two consecutive owner margins below 3% | P2–P6 all below 3% | 1 |
| Weakness not cured | P8–P10 margins 3.6%, 3.3%, 3.4%; at least two below 5% | 1 |
| O1 test | Stack/proof and 7% cash margins fail | 0 |

### Terminal and value

| Item | Amount |
|---|---:|
| P11 revenue | 20,884.8 |
| EBITDA margin | 8.2% |
| D&A / capex | 517.3 / 208.8 |
| NWC / ΔNWC | 2,923.9 / 71.3 |
| Net income | 440.7 |
| Required reinvestment | 120.0 |
| Other reinvestment | 357.2 |
| Terminal owner cash | 320.7 |
| Reinvestment rate / RONIC | 27.23% / 9.18% |
| Terminal value / PV | 4,800.6 / 1,994.7 |
| PV P1–P10 | 1,459.9 |
| Per share | **$2.02** |

Holding P8 ratios rather than the final fade gives **$1.49**. Rate sensitivity is **$2.20 / $2.02 / $1.86**.

## O4 — Capital Restructuring

The representative path has a payment/default or court/creditor restructuring at P5. It is valued as P1–P4 owner receipts plus the P5 common recovery, not as a going concern after the event.

The path assumes 1% price increases and volume contractions of 7%/6%/4%/2% in roofing and 9%/7%/5%/3% in the other segments. Remediation and restructuring spending equals 2.5%, 3.0%, 3.5% and 4.0% of revenue.

### Pre-event schedule

| P | Revenue | Gross profit | EBITDA | D&A | EBIT | Interest | Net income | Capex | ΔWC | Other reinvest. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17,478.1 | 4,107.4 | 699.1 | 1,368.5 | −669.4 | 501.9 | −1,171.2 | 122.3 | 20.8 | 437.0 | −382.9 |
| 2 | 16,529.1 | 3,719.1 | 495.9 | 1,256.6 | −760.7 | 474.6 | −1,235.4 | 99.2 | 22.9 | 495.9 | −596.7 |
| 3 | 15,962.6 | 3,432.0 | 319.3 | 1,149.5 | −830.3 | 458.4 | −1,288.6 | 79.8 | 69.0 | 558.7 | −846.6 |
| 4 | 15,735.2 | 3,225.7 | 157.4 | 1,046.7 | −889.3 | 451.8 | −1,341.2 | 78.7 | 118.7 | 629.4 | −1,121.3 |
| 5 | **Restructuring event** |  |  |  |  |  |  |  |  | **Common recovery: $0** |  |

By P4, cumulative owner funding including the 9.18% carrying rate reaches $3,255.2.

The zero common recovery is a judgment supported by the capital hierarchy and asset composition: the preliminary pro forma balance sheet contains $26.2 billion of goodwill and intangibles, while debt and preferred instruments rank ahead of common. S2 balance sheet; S1 Note 6. A reliable liquidation appraisal is unavailable, which is the principal limitation.

| Valuation item | Amount |
|---|---:|
| PV of P1–P4 owner cash | −2,290.9 |
| P5 common recovery | 0 |
| Unfloored equity value | −2,290.9 |
| Unfloored per share | −$1.34 |
| Reported per share after equity floor | **$0.00** |

The equity floor binds under all three rate sensitivities.

Partition tests:

| Test | P1 | P2 | P3 | P4 | P5 | Pass |
|---|---:|---:|---:|---:|---:|---:|
| Default/restructuring event | 0 | 0 | 0 | 0 | 1 | 1 |
| O4 override | — | — | — | — | Triggered before testing O3/O2/O1 | 1 |

## Terminal economics and limitations

All operating paths use:

```text
P11 net reinvestment = P11 net income × g / r
reinvestment rate = g / r = 0.025 / 0.0918 = 27.2331%
implied RONIC = g / reinvestment rate = 9.18%
terminal value = P11 owner cash / (0.0918 - 0.025)
```

The same 9.18% is reproduced as `ΔNI / Δ invested capital`. No structural moat supports a terminal return above the hurdle. The closest combined historical cash-return proxy is only **1.84%**, derived as the $577.3 pro forma pre-reinvestment common-cash proxy divided by $31,446.2 opening invested capital. A clean historical combined RONIC cannot be established because QXO has not reported a full post-TopBuild year and the purchase-price allocations remain preliminary.

Other limitations:

- The preliminary TopBuild purchase-price allocation could materially alter amortization, goodwill, deferred taxes and opening invested capital.
- The maximum-contractual share count includes securities that could remain unconverted at the modeled values, and it omits warrant exercise proceeds. It is deliberately conservative but less economically precise than an outcome-specific treasury-stock calculation.
- P1 combines QXO Q2 and TopBuild Q1 run rates because no later standalone TopBuild quarter exists after the July acquisition.
- The interest/revenue normalization is more conservative than holding existing debt interest fixed; it reaches $858.6 in O1 P10 despite constant debt principal.
- No reliable post-close October 29 cash balance, acquisition working-capital adjustment or final PPA has been filed.
- September housing data are weak—starts were 1.221 million and down 7.4% year over year—but the outcome probabilities remain those fixed in the weigh stage.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Successful proof points, P4/P5 cash margins above 7%, then no-moat fade | O1 | 25% → 25% | Not valued → $12.62 |
| Residual solvent operation with 4.7% P10 owner margin | O2 | 45% → 45% | Not valued → $7.01 |
| Rollback, impairments and persistent sub-5% owner margin | O3 | 23% → 23% | Not valued → $2.02 |
| P5 restructuring and zero common recovery; floor binds | O4 | 7% → 7% | Not valued → $0.00 |

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | 0.25 | $12.62 |
| O2 | Conventional Operation | 0.45 | $7.01 |
| O3 | Integration Retrenchment | 0.23 | $2.02 |
| O4 | Capital Restructuring | 0.07 | $0.00 |