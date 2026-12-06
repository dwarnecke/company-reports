**Constants —** \(r=\mathbf{9.5600\%}=5.1500\%\) U.S. Treasury nominal 10-year par yield (2026-11-13) \(+4.4100\%\) Damodaran implied U.S. ERP, trailing 12 months with adjusted payout (2026-11-01); valuation date **2026-11-15**; diluted RKLB shares **691.848784 million**; excess assets **$3,941.849 million standalone / $941.849 million after the $3.0 billion Iridium cash reserve**; \(L=\mathbf{1.571797\%}\) standalone from $17.379 million debt / $1,105.677 million invested capital, and an evidence-based acquisition-path exception of **22.399329%** from $2,126.879 million debt / $9,495.280 million invested capital; schedules are **USD millions except per-share values, counts, prices, percentages, and dates**.

# Rocket Lab Corporation — Model

## Conclusion

The probability-weighted scenario value is **$3.5758 per RKLB share**. With net borrowing set to zero in every outcome, it is **$3.2640**.

| Outcome | Probability | Per-share value | Zero-net-borrowing value |
|---|---:|---:|---:|
| I1 Integrated Network | 32% | **$4.8145** | $4.2113 |
| I2 Network Anchor | 28% | **$2.3593** | $1.9824 |
| I3 Merger Overreach | 15% | **$0.0000** | $0.0000 |
| I4 Capital Restructuring | 3% | **$0.0000** | $0.0000 |
| I5 Launch Prime | 12% | **$6.3834** | $6.2848 |
| I6 Standalone Platform | 8% | **$6.4787** | $6.4628 |
| I7 Standalone Retrenchment | 2% | **$4.5132** | $4.5077 |
| **Probability-weighted** | **100%** | **$3.5758** | **$3.2640** |

No new sourced evidence contradicted the weigh-stage outcomes or probabilities, so none was changed. Two results deserve emphasis:

- I3 remains a solvent operating outcome, but its representative path never produces positive terminal owner cash and consumes more capital than the current shareholders’ residual cash supports. Its unfloored value is **negative $1.6502 per share**, so the policy’s common-equity floor produces **$0**.
- I6 is worth slightly more than I5 despite much lower revenue because the representative Neutron-success path consumes substantial fleet and infrastructure capital before producing cash. That valuation result does not alter either outcome’s probability.

All calculations are reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261115T074403Z-5399/workings/03-model-dcf.ps1).

## Rate, timing, and calculation conventions

The newest Treasury observation available on the Sunday valuation date was the Friday, November 13, 2026 rate: **5.15%**, a sourced fact from the [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/13/2026 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). Damodaran’s newest monthly adjusted-payout TTM implied ERP was **4.41% on November 1, 2026**, a sourced fact from the [NYU Stern Damodaran home page, “Equity Risk Premiums” current-data block](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 15, 2026, 02:38–02:44 CST.

The decimal calculation, without intermediate rounding, is:

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

Period 1 runs from November 15, 2026 through November 15, 2027; subsequent periods end each November 15 through 2036. Cash is placed at each period end. Acquisition outcomes use a central June 30, 2027 closing judgment, giving 4.5 months of Iridium operations and acquisition debt interest in period 1.

The owner-cash bridge used in every operating outcome is:

\[
\text{NI attributable to common}+\text{D\&A}-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}
\]

SBC remains an expense inside EBIT and net income. It is shown only as a memo and is never added back.

Terminal value is:

\[
TV_{10}=\frac{OCF_{10}(1+2.5\%)}{9.56\%-2.5\%}
\]

but only where period-10 owner cash is positive. The 2.5% terminal-growth rate is a judgment. Every operating path’s period-10 revenue growth is within two percentage points of that rate.

## Starting balance sheets, excess assets, and acquisition dilution

Standalone operating invested capital is a derived **$1,105.677 million**:

- Operating assets: **$1,854.435 million**
- Operating liabilities: **$748.758 million**
- Funded debt, including finance leases: **$17.379 million**
- \(L=17.379/1,105.677=1.571797\%\)

These inputs come from Rocket Lab’s September 30 balance sheet and notes. [Rocket Lab, Q3 2026 Form 10-Q, pp. 5–8 and Debt, Leases, and Contract Balance notes](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).

Acquisition-path invested capital is a derived **$9,495.280 million**. It starts with the S-4/A pro forma purchase-accounting balance sheet, adds the subsequently consolidated Aireon operating assets and liabilities, and removes Iridium’s former $36.3 million Aireon equity-method investment:

| Acquisition invested-capital bridge | Operating assets | Operating liabilities |
|---|---:|---:|
| S-4/A pro forma combined | $10,507.819 | $1,639.871 |
| Add Aireon acquired operating balances, less former investment | 655.291 | 27.959 |
| **Adjusted combined** | **$11,163.110** | **$1,667.830** |
| **Invested capital** |  | **$9,495.280** |

The S-4/A warns that its purchase allocation is preliminary and excludes the later Aireon consolidation. [Rocket Lab/Iridium Form S-4/A, “Unaudited Pro Forma Condensed Combined Financial Information,” pp. 34–51](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm). Aireon’s preliminary purchase-price allocation reported $691.591 million of operating assets and $27.959 million of operating liabilities, excluding cash and funded debt. [Iridium, Q3 2026 Form 10-Q, Note 5, “Aireon Acquisition,” pp. 18–19](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).

The acquisition debt of **$2,126.879 million** consists of Rocket Lab’s $17.379 million plus approximately $2,109.5 million of Iridium/Aireon borrowings. This gives the transaction-specific \(L=22.399329\%\). The evidence for departing from standalone \(L\) is the signed lender amendment allowing Iridium’s term loan to remain outstanding after closing, with Rocket Lab’s subsidiary guarantee and a post-closing SOFR-plus-2.50%–3.00% spread. [Rocket Lab September 15, 2026 Form 8-K, “Consent and Amendment”](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001771/g085951_8k.htm); [Iridium Q3 2026 Form 10-Q, Notes 5–6](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).

The research-stage excess cash of $3,953.849 million was measured at September 30. The model deducts a **$12 million judgmental cash use** through November 15, based on approximately one-half of the latest quarter’s $7.2 million operating cash inflow less $31.073 million capex. The resulting **$3,941.849 million** has no forecast interest income. The adjustment is uncertain because no November 15 balance sheet exists.

Acquisition paths reserve **$3.0 billion** of that cash, leaving $941.849 million. This is an upper-bound residual because closing costs and adjustments are not separately deducted. The acquisition’s approximately **41.259372 million** new shares reduce current owners’ combined-company share to:

\[
691.848784/(691.848784+41.259372)=\mathbf{94.371994\%}
\]

The forecast denominator remains the research-stage 691.848784 million shares. Acquisition equity value is allocated 94.371994% to those existing shares. The merger-share fact comes from the [S-4/A, purchase-price and pro forma EPS tables, pp. 48–51](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm).

## Period-1 reconciliation

The latest-quarter annualized benchmarks are derived from Rocket Lab’s and Iridium’s September-quarter statements:

| Benchmark | Revenue | EBIT margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| Rocket Lab standalone | $1,071.336 | (29.566%) | $124.292 | $86.872 | $14.012 |
| Rocket Lab + Iridium/Aireon | 2,054.268 | (9.263%) | 234.080 | 335.248 | 22.756 |

Rocket Lab’s Q4 guidance was revenue of $270–290 million, 34%–36% GAAP gross margin, and $162–168 million GAAP operating expense. At the midpoints this implies quarterly EBIT of negative $67 million and a negative **23.929%** operating margin. [Rocket Lab, “Third Quarter 2026 Financial Results,” Fourth Quarter Guidance](https://investors.rocketlabcorp.com/node/13486/pdf).

The latest filing reported $3,572.965 million backlog, with 33%—**$1,179.078 million**—expected within twelve months. [Rocket Lab Q3 2026 Form 10-Q, MD&A, “Backlog”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm). The S-4/A’s Iridium/Aireon management forecast reports $1,039 million 2027 revenue, of which 4.5 months equals a derived **$389.625 million**. The forecast is primary evidence of management’s transaction planning, not adopted guidance. [S-4/A, “Certain Iridium Unaudited Prospective Financial Information,” pp. 78–80](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm).

| Outcome | Line | Model period 1 | Company guidance | Latest-quarter annualized run rate | Period-1 target or signed-contract evidence |
|---|---|---:|---:|---:|---|
| I1 | Revenue | $1,590.0 | RKLB Q4 $270–290m | Combined $2,054.3m | RKLB 12-month backlog $1,179.1m; partial Iridium target $389.6m |
|  | EBIT margin | (8.0%) | Midpoint-implied (23.9%) | Combined (9.3%) | No combined margin target |
|  | Capex | $260.0 | None | Combined $234.1m | Replacement cycle disclosed; no annual capex target |
|  | D&A | 113.0 | None | Combined 335.2 | Only 4.5 months of Iridium consolidated |
|  | Tax | 15.0 | None | Combined 22.8 | No period-1 target |
| I2 | Revenue | $1,590.0 | RKLB Q4 $270–290m | Combined $2,054.3m | Same backlog and partial Iridium target |
|  | EBIT margin | (7.0%) | (23.9%) | (9.3%) | No target |
|  | Capex | 240.0 | None | 234.1 | Replacement investment begins gradually |
|  | D&A | 113.0 | None | 335.2 | Partial-year consolidation |
|  | Tax | 15.0 | None | 22.8 | No target |
| I3 | Revenue | $1,550.0 | RKLB Q4 $270–290m | Combined $2,054.3m | Lower Space Systems conversion; partial Iridium target |
|  | EBIT margin | (12.0%) | (23.9%) | (9.3%) | Integration and program-cost judgment |
|  | Capex | 280.0 | None | 234.1 | Higher execution and overlap spending |
|  | D&A | 115.0 | None | 335.2 | Partial-year consolidation |
|  | Tax | 15.0 | None | 22.8 | No target |
| I4 | Revenue | $1,488.3 | RKLB Q4 $270–290m | Combined $2,054.3m | Lower launch/Space Systems conversion |
|  | EBIT margin | (15.0%) | (23.9%) | (9.3%) | Severe program-loss judgment |
|  | Capex | 350.0 | None | 234.1 | Distress begins with overlapping programs |
|  | D&A | 120.0 | None | 335.2 | Partial-year consolidation |
|  | Tax | 15.0 | None | 22.8 | No target |
| I5 | Revenue | $1,200.0 | RKLB Q4 $270–290m | RKLB $1,071.3m | 12-month backlog $1,179.1m |
|  | EBIT margin | (12.0%) | (23.9%) | (29.6%) | No margin target |
|  | Capex | 300.0 | None | 124.3 | Neutron fleet build; OSC facility is financing, not a capex target |
|  | D&A | 90.0 | None | 86.9 | Near current run rate |
|  | Tax | 5.0 | None | 14.0 | Foreign/minimum tax judgment |
| I6 | Revenue | $1,200.0 | RKLB Q4 $270–290m | RKLB $1,071.3m | 12-month backlog $1,179.1m |
|  | EBIT margin | (10.0%) | (23.9%) | (29.6%) | Neutron curtailment reduces development cost |
|  | Capex | 220.0 | None | 124.3 | Current committed facilities and programs |
|  | D&A | 90.0 | None | 86.9 | Near current run rate |
|  | Tax | 5.0 | None | 14.0 | Foreign/minimum tax judgment |
| I7 | Revenue | $1,098.3 | RKLB Q4 $270–290m | RKLB $1,071.3m | Backlog conversion impaired but not eliminated |
|  | EBIT margin | (18.0%) | (23.9%) | (29.6%) | Restructuring not yet complete |
|  | Capex | 180.0 | None | 124.3 | Wind-down and committed program spending |
|  | D&A | 85.0 | None | 86.9 | Near current run rate |
|  | Tax | 5.0 | None | 14.0 | Foreign/minimum tax judgment |

### Required deviation justifications

No twelve-month Rocket Lab guidance exists. Relative to the Q4 revenue midpoint annualized to $1.120 billion:

- I1/I2 are 42.0% higher, I3 38.4% higher, and I4 32.9% higher because they consolidate $389.6 million of Iridium/Aireon revenue after a June 30 close.
- I5/I6 are 7.1% higher, supported by $1.179 billion expected twelve-month backlog recognition and the later quarters of period 1.
- I7 is 1.9% below the annualized guidance midpoint.

Relative to the latest annualized run rate:

- I1/I2 are 22.6% below the combined rate, I3 is 24.5% below, and I4 is 27.6% below because Iridium is included for only 4.5 months.
- I5/I6 are 12.0% above Rocket Lab’s standalone run rate, supported by the disclosed backlog and Q4 record-revenue guidance.
- I7 is 2.5% above the standalone run rate.

Period-1 margins improve materially from Rocket Lab’s standalone run rate because revenue scales against development and corporate expense; acquisition outcomes also add Iridium operating income. I3/I4 remain below the combined run rate because their mechanisms explicitly include integration and fixed-price-program losses.

Period-1 capex exceeds the relevant run rate by more than 10% in I1, I3–I7. The reason is Neutron fleet/infrastructure investment in I1/I5, current committed facilities and government programs in I6/I7, and overlapping replacement, integration, and program execution in I3/I4. The [conditional $150 million OSC commitment](https://www.publicnow.com/view/E17209AD95614FE26CF409CC32AD3824AAA96D50) supports only the post-first-flight financing capacity in I5; it is not treated as a capex grant or guaranteed financing.

## Assumption register

| ID | Assumption, units and period | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| A1 | Electron/HASTE cadence and average revenue, launches and $m/launch | I1/I5: 24 at $10.83 in t1, rising to 33 at $11.50; I2 reaches 30; I3 declines to 20; I7 to 18 | 18 Electron missions in 9M26; approximately $8.7m launch revenue per mission; signed $190m/20-launch HASTE agreement. [Q3 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [HASTE announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-secures-190m-contract-20x-haste-launches-cements) | Mix of Electron, HASTE, mission services, delays and cancellations |
| A2 | Neutron cadence and base price | Successful paths rise from zero in t1 to 12 launches in t9/t10 at $70–72m; I2/I3 allow only isolated launches | 16 booked missions; eight recently announced missions exceed $515m and several use a $70m base price. [Rocket Lab, November 9 Neutron contract announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-lands-over-515m-neutron-launch-deals-constellation) | Cancellation terms, inaugural timing, reuse, cadence and contribution margin undisclosed |
| A3 | Space Systems revenue | t10: I1 $2,020m; I2 $1,350m; I3 $1,000m; I5 $1,850m; I6 $1,550m; I7 $800m | $3.573bn backlog, 35+ spacecraft in backlog, SDA and commercial programs. [Q3 10-Q, Backlog and MD&A](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm) | Firm-fixed-price losses, cancellation rights and customer concentration |
| A4 | Network revenue | I1/I2 use S-4/A management path from $1,039m 2027 to $1,594m 2035, with $1,634m t10; I3 grows more slowly to $1,400m | S-4/A Iridium/Aireon management forecast, pp. 78–80 | Prospective, unaudited, not adopted guidance; PNT/direct-to-device effects unresolved |
| A5 | EBIT margin after SBC | t10: I1 21%; I2 17%; I3 11%; I5 18%; I6 15%; I7 4% | Rocket Lab five-year operating history; latest Rocket/Iridium quarter; Iridium service economics | Consolidated segment margins are not separately guided; these are judgments |
| A6 | SBC expense included in EBIT | Acquisition paths fade from 7.0% to 3.5% of revenue; standalone from 8.0% to 4.0% | Rocket Lab SBC/revenue fell from 52.3% in 2021 to 11.8% in 2025; current guidance includes SBC | Compensation structure and future grants |
| A7 | Capex and D&A | Explicit annual amounts in each schedule; acquisition paths contain 2031–2035 replacement peak | Rocket Lab capex/revenue was 15%–26% in 2022–2025; Iridium forecast expressly includes constellation-upgrade capex. [S-4/A, pp. 78–80](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm) | Replacement vendor, satellite count, launch provider and Neutron reuse unknown |
| A8 | Working-capital investment | Explicit annual amounts, generally declining with mature contract billing; I7 includes temporary releases | Historical ratios ranged from a 14.4% release to a 17.8% investment | Contract milestones make annual cash timing volatile |
| A9 | Tax | Combined statutory rate 23.24%; standalone 25%; minimum annual tax $15m combined/$5m standalone | S-4/A pro forma financing note reports 23.24% blended statutory rate | Loss carryforwards, valuation allowances, foreign and Pillar 2 taxes |
| A10 | Acquisition interest | 7.25% in t1, fading to 6.25%; I3 rises to 9.5% before improving; I4 reaches 14% | Post-close term spread is SOFR +2.50%–3.00%; Aireon debt costs more; current interest cap expired in November 2026 | Future SOFR, rating and refinancing terms |
| A11 | Standalone interest | 5.0% rising to 6.0% | Existing 4.25% convertible, lease obligations, and later refinancing judgment | OSC loan pricing and availability undisclosed |
| A12 | Financing share | 1.571797% standalone; 22.399329% acquisition; I5 temporarily 12%, 10%, and 5% in t2–t4 | Latest balance sheets; signed transaction financing; conditional OSC commitment | Acquisition PPA and OSC close conditions |
| A13 | Other identified reinvestment | Zero after the opening acquisition adjustment | Acquisition cash is deducted once from excess assets; no recurring acquisition program is assumed | Future acquisitions could be required to achieve the revenue path |
| A14 | Terminal growth | 2.5% | Judgment; applied identically to every positive terminal value | Nominal long-term growth and capital intensity |
| A15 | Terminal excess return | None | Research found no moat unquestionably structural beyond period 10 | Electron learning and Mahia rights may persist, but the disclosed Mahia term ends by 2036 and Neutron advantage is outcome-dependent |
| A16 | I4 recovery | Common recovery zero in t3 restructuring | Judgment based on secured debt, negative owner cash, and lack of sourced liquidation values | No asset-level liquidation appraisal is available |

# Outcome schedules

Abbreviations: **E/H** = Electron/HASTE count at average $m per launch; **N** = Neutron count at $m per launch; **Lch** = combined launch revenue; **Net** = Iridium/Aireon network revenue; **SBC** is a non-add-back memo; **WC** is working-capital investment; **IC** is operating invested capital.

## I1 — Integrated Network

Neutron reaches 12 annual missions, Space Systems grows to $2.020 billion, and network revenue reaches $1.634 billion. Replacement capex peaks at $1.0 billion in 2031 before fading. Period-10 revenue is $4.898 billion and owner cash is $493.1 million, a 10.07% margin.

| t / end | E/H | N | Lch | Space | Net | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 24@$10.8 | 0 | $260.0 | $940.0 | $390.0 | $1,590.0 | (8.0%) | $(127.2) | $57.8 | $15.0 | $(200.0) |
| 2 / 2028-11-15 | 25@11.0 | 1@$70 | 345.0 | 1,100.0 | 1,070.0 | 2,515.0 | (2.0%) | (50.3) | 152.6 | 15.0 | (217.9) |
| 3 / 2029-11-15 | 26@11.1 | 3@70 | 498.6 | 1,270.0 | 1,135.0 | 2,903.6 | 4.0% | 116.1 | 150.2 | 15.0 | (49.1) |
| 4 / 2030-11-15 | 27@11.2 | 5@70 | 652.4 | 1,430.0 | 1,205.0 | 3,287.4 | 9.0% | 295.9 | 146.5 | 34.7 | 114.7 |
| 5 / 2031-11-15 | 28@11.3 | 7@70 | 805.0 | 1,580.0 | 1,275.0 | 3,660.0 | 14.0% | 512.4 | 144.8 | 85.4 | 282.2 |
| 6 / 2032-11-15 | 29@11.3 | 9@70 | 957.7 | 1,720.0 | 1,355.0 | 4,032.7 | 17.0% | 685.6 | 153.5 | 123.7 | 408.4 |
| 7 / 2033-11-15 | 30@11.4 | 10@71 | 1,050.5 | 1,830.0 | 1,430.0 | 4,310.5 | 19.0% | 819.0 | 160.5 | 153.0 | 505.5 |
| 8 / 2034-11-15 | 31@11.4 | 11@71 | 1,134.4 | 1,920.0 | 1,500.0 | 4,554.4 | 20.5% | 933.7 | 165.8 | 178.5 | 589.4 |
| 9 / 2035-11-15 | 32@11.5 | 12@72 | 1,230.4 | 1,980.0 | 1,594.0 | 4,804.4 | 21.0% | 1,008.9 | 170.1 | 194.9 | 643.9 |
| 10 / 2036-11-15 | 33@11.5 | 12@72 | 1,243.5 | 2,020.0 | 1,634.0 | 4,897.5 | 21.0% | 1,028.5 | 173.8 | 198.6 | 656.1 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $111.3 | $113.0 | $260.0 | $90.0 | $237.0 | 22.4% | $53.1 | $2,180.0 | $(383.9) | $9,732.3 | $(350.4) |
| 2 | 163.5 | 400.0 | 450.0 | 80.0 | 130.0 | 22.4% | 29.1 | 2,209.1 | (318.8) | 9,862.3 | (265.6) |
| 3 | 174.2 | 410.0 | 550.0 | 60.0 | 200.0 | 22.4% | 44.8 | 2,253.9 | (204.3) | 10,062.3 | (155.3) |
| 4 | 180.8 | 420.0 | 650.0 | 50.0 | 280.0 | 22.4% | 62.7 | 2,316.6 | (102.6) | 10,342.3 | (71.2) |
| 5 | 183.0 | 430.0 | 1,000.0 | 50.0 | 620.0 | 22.4% | 138.9 | 2,455.5 | (198.9) | 10,962.3 | (126.0) |
| 6 | 181.5 | 440.0 | 900.0 | 40.0 | 500.0 | 22.4% | 112.0 | 2,567.5 | 20.4 | 11,462.3 | 11.8 |
| 7 | 172.4 | 450.0 | 800.0 | 30.0 | 380.0 | 22.4% | 85.1 | 2,652.6 | 210.6 | 11,842.3 | 111.1 |
| 8 | 173.1 | 460.0 | 750.0 | 20.0 | 310.0 | 22.4% | 69.4 | 2,722.0 | 348.9 | 12,152.3 | 168.0 |
| 9 | 173.0 | 455.0 | 700.0 | 15.0 | 260.0 | 22.4% | 58.2 | 2,780.3 | 442.1 | 12,412.3 | 194.4 |
| 10 | 171.4 | 450.0 | 650.0 | 10.0 | 210.0 | 22.4% | 47.0 | 2,827.3 | 493.1 | 12,622.3 | 197.9 |

Period-10 bridge:

\[
656.1+450.0-650.0-10.0+47.0=\mathbf{493.1}
\]

Valuation: PV of explicit owner cash **$(285.326)m**; terminal value **$7,159.214m**; PV of terminal value **$2,873.063m**; excess assets **$941.849m**; current-owner allocation **94.371994%**; value **$4.8145/share**. Zero-net-borrowing value: **$4.2113**.

## I2 — Network Anchor

Iridium remains healthy, but Neutron is largely curtailed. Network revenue and replacement spending remain, while Space Systems reaches $1.350 billion. Period-10 owner cash is $213.7 million, a 6.42% margin.

| t / end | E/H | N | Lch | Space | Net | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 24@$10.8 | 0 | $260.0 | $940.0 | $390.0 | $1,590.0 | (7.0%) | $(111.3) | $57.8 | $15.0 | $(184.1) |
| 2 / 2028-11-15 | 25@11.0 | 0 | 275.0 | 1,030.0 | 1,070.0 | 2,375.0 | 1.0% | 23.8 | 152.1 | 15.0 | (143.4) |
| 3 / 2029-11-15 | 26@11.1 | 1@$70 | 358.6 | 1,100.0 | 1,135.0 | 2,593.6 | 6.0% | 155.6 | 148.8 | 15.0 | (8.2) |
| 4 / 2030-11-15 | 27@11.2 | 1@70 | 372.4 | 1,160.0 | 1,205.0 | 2,737.4 | 10.0% | 273.7 | 143.2 | 30.3 | 100.2 |
| 5 / 2031-11-15 | 28@11.3 | 0 | 315.0 | 1,210.0 | 1,275.0 | 2,800.0 | 13.0% | 364.0 | 138.8 | 52.3 | 172.8 |
| 6 / 2032-11-15 | 29@11.3 | 0 | 327.7 | 1,250.0 | 1,355.0 | 2,932.7 | 15.0% | 439.9 | 146.1 | 68.3 | 225.5 |
| 7 / 2033-11-15 | 29@11.4 | 0 | 329.2 | 1,280.0 | 1,430.0 | 3,039.2 | 16.0% | 486.3 | 151.9 | 77.7 | 256.7 |
| 8 / 2034-11-15 | 30@11.4 | 0 | 342.0 | 1,310.0 | 1,500.0 | 3,152.0 | 17.0% | 535.8 | 156.1 | 88.3 | 291.5 |
| 9 / 2035-11-15 | 30@11.5 | 0 | 343.5 | 1,330.0 | 1,594.0 | 3,267.5 | 17.0% | 555.5 | 159.0 | 92.1 | 304.3 |
| 10 / 2036-11-15 | 30@11.5 | 0 | 345.0 | 1,350.0 | 1,634.0 | 3,329.0 | 17.0% | 565.9 | 161.2 | 94.1 | 310.7 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $111.3 | $113.0 | $240.0 | $80.0 | $207.0 | 22.4% | $46.4 | $2,173.2 | $(344.8) | $9,702.3 | $(314.7) |
| 2 | 154.4 | 390.0 | 400.0 | 60.0 | 70.0 | 22.4% | 15.7 | 2,188.9 | (197.7) | 9,772.3 | (164.7) |
| 3 | 155.6 | 395.0 | 420.0 | 40.0 | 65.0 | 22.4% | 14.6 | 2,203.5 | (58.7) | 9,837.3 | (44.6) |
| 4 | 150.6 | 400.0 | 450.0 | 30.0 | 80.0 | 22.4% | 17.9 | 2,221.4 | 38.1 | 9,917.3 | 26.4 |
| 5 | 140.0 | 405.0 | 900.0 | 25.0 | 520.0 | 22.4% | 116.5 | 2,337.9 | (230.7) | 10,437.3 | (146.1) |
| 6 | 132.0 | 410.0 | 800.0 | 20.0 | 410.0 | 22.4% | 91.8 | 2,429.7 | (92.7) | 10,847.3 | (53.6) |
| 7 | 121.6 | 415.0 | 700.0 | 15.0 | 300.0 | 22.4% | 67.2 | 2,496.9 | 23.9 | 11,147.3 | 12.6 |
| 8 | 119.8 | 420.0 | 620.0 | 10.0 | 210.0 | 22.4% | 47.0 | 2,544.0 | 128.6 | 11,357.3 | 61.9 |
| 9 | 117.6 | 420.0 | 570.0 | 8.0 | 158.0 | 22.4% | 35.4 | 2,579.3 | 181.7 | 11,515.3 | 79.9 |
| 10 | 116.5 | 420.0 | 540.0 | 5.0 | 125.0 | 22.4% | 28.0 | 2,607.3 | 213.7 | 11,640.3 | 85.7 |

Period-10 bridge:

\[
310.7+420.0-540.0-5.0+28.0=\mathbf{213.7}
\]

Valuation: explicit-flow PV **$(457.076)m**; TV **$3,102.047m**; PVTV **$1,244.882m**; excess **$941.849m**; value **$2.3593/share**. Zero-net-borrowing value: **$1.9824**.

## I3 — Merger Overreach

Revenue reaches $2.630 billion, but elevated interest and replacement spending keep owner cash negative through period 10. The operating company remains solvent through the outcome’s financing and retrenchment mechanism, while current common holders have no modeled economic surplus.

| t / end | E/H | N | Lch | Space | Net | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 24@$10.8 | 0 | $260.0 | $900.0 | $390.0 | $1,550.0 | (12.0%) | $(186.0) | $63.8 | $15.0 | $(264.8) |
| 2 / 2028-11-15 | 24@11.0 | 0 | 264.0 | 940.0 | 1,000.0 | 2,204.0 | (8.0%) | (176.3) | 185.8 | 15.0 | (377.2) |
| 3 / 2029-11-15 | 24@11.1 | 1@$70 | 336.4 | 950.0 | 1,050.0 | 2,336.4 | (3.0%) | (70.1) | 199.6 | 15.0 | (284.7) |
| 4 / 2030-11-15 | 23@11.2 | 1@70 | 327.6 | 950.0 | 1,100.0 | 2,377.6 | 2.0% | 47.6 | 213.9 | 15.0 | (181.3) |
| 5 / 2031-11-15 | 23@11.3 | 0 | 258.8 | 950.0 | 1,150.0 | 2,358.8 | 5.0% | 117.9 | 217.5 | 15.0 | (114.5) |
| 6 / 2032-11-15 | 22@11.3 | 0 | 248.6 | 960.0 | 1,200.0 | 2,408.6 | 7.0% | 168.6 | 217.1 | 15.0 | (63.5) |
| 7 / 2033-11-15 | 22@11.4 | 0 | 249.7 | 970.0 | 1,250.0 | 2,469.7 | 9.0% | 222.3 | 213.2 | 15.0 | (6.0) |
| 8 / 2034-11-15 | 21@11.4 | 0 | 239.4 | 980.0 | 1,300.0 | 2,519.4 | 10.0% | 251.9 | 206.3 | 15.0 | 30.6 |
| 9 / 2035-11-15 | 21@11.5 | 0 | 240.5 | 990.0 | 1,350.0 | 2,580.5 | 10.5% | 270.9 | 196.9 | 17.2 | 56.8 |
| 10 / 2036-11-15 | 20@11.5 | 0 | 230.0 | 1,000.0 | 1,400.0 | 2,630.0 | 11.0% | 289.3 | 186.0 | 24.0 | 79.3 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $116.2 | $115.0 | $280.0 | $100.0 | $265.0 | 22.4% | $59.4 | $2,186.2 | $(470.4) | $9,760.3 | $(429.4) |
| 2 | 154.3 | 390.0 | 450.0 | 80.0 | 140.0 | 22.4% | 31.4 | 2,217.6 | (485.8) | 9,900.3 | (404.7) |
| 3 | 151.9 | 400.0 | 500.0 | 50.0 | 150.0 | 22.4% | 33.6 | 2,251.2 | (401.1) | 10,050.3 | (305.0) |
| 4 | 142.7 | 410.0 | 550.0 | 30.0 | 170.0 | 22.4% | 38.1 | 2,289.3 | (313.2) | 10,220.3 | (217.4) |
| 5 | 129.7 | 420.0 | 950.0 | 20.0 | 550.0 | 22.4% | 123.2 | 2,412.5 | (541.3) | 10,770.3 | (342.9) |
| 6 | 120.4 | 430.0 | 850.0 | 10.0 | 430.0 | 22.4% | 96.3 | 2,508.8 | (397.2) | 11,200.3 | (229.7) |
| 7 | 111.1 | 440.0 | 750.0 | 5.0 | 315.0 | 22.4% | 70.6 | 2,579.3 | (250.4) | 11,515.3 | (132.2) |
| 8 | 100.8 | 450.0 | 650.0 | 5.0 | 205.0 | 22.4% | 45.9 | 2,625.3 | (128.5) | 11,720.3 | (61.9) |
| 9 | 98.1 | 440.0 | 580.0 | 5.0 | 145.0 | 22.4% | 32.5 | 2,657.7 | (55.7) | 11,865.3 | (24.5) |
| 10 | 92.1 | 430.0 | 540.0 | 5.0 | 115.0 | 22.4% | 25.8 | 2,683.5 | (10.0) | 11,980.3 | (4.0) |

Period-10 bridge:

\[
79.3+430.0-540.0-5.0+25.8=\mathbf{(10.0)}
\]

Explicit-flow PV is **$(2,151.634)m**. Period-10 owner cash is negative, so terminal value is zero. After $941.849 million excess assets and current-owner allocation, unfloored value is **negative $1.6502/share**; reported value is **$0**.

## I4 — Capital Restructuring

The company consumes cash through period 3 and restructures. Common recovery is zero as a labeled judgment because no asset-level liquidation evidence supports a positive residual after secured and other senior claims.

| t / end | E/H | N | Lch | Space | Net | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 22@$10.8 | 0 | $238.3 | $860.0 | $390.0 | $1,488.3 | (15.0%) | $(223.2) | $71.8 | $15.0 | $(310.0) |
| 2 / 2028-11-15 | 20@11.0 | 0 | 220.0 | 1,030.0 | 950.0 | 2,200.0 | (20.0%) | (440.0) | 243.3 | 15.0 | (698.3) |
| 3 / 2029-11-15 | 18@11.1 | 0 | 199.8 | 1,050.0 | 850.0 | 2,099.8 | (25.0%) | (525.0) | 329.1 | 15.0 | (869.1) |
| 4 / 2030-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 5 / 2031-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 6 / 2032-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 7 / 2033-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 8 / 2034-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 9 / 2035-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 10 / 2036-11-15 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $119.1 | $120.0 | $350.0 | $150.0 | $380.0 | 22.4% | $85.1 | $2,212.0 | $(604.9) | $9,875.3 | $(552.1) |
| 2 | 154.0 | 400.0 | 900.0 | 120.0 | 620.0 | 22.4% | 138.9 | 2,350.9 | (1,179.4) | 10,495.3 | (982.6) |
| 3 | 126.0 | 420.0 | 1,000.0 | 50.0 | 630.0 | 22.4% | 141.1 | 2,492.0 | (1,358.0) | 11,125.3 | (1,032.6) |
| 4–10 | 0 | 0 | 0 | 0 | 0 | — | 0 | 2,492.0 | 0 | 11,125.3 | 0 |

Period-3 bridge:

\[
-869.1+420.0-1,000.0-50.0+141.1=\mathbf{(1,358.0)}
\]

Pre-event PV is **$(2,567.317)m**; common recovery and terminal value are zero. After excess assets and acquisition dilution, unfloored value is **negative $2.2172/share**; reported value is **$0**.

## I5 — Launch Prime

The transaction does not close, Neutron reaches repeat service, and Space Systems grows to $1.850 billion. The conditional OSC facility supports $150 million of modeled borrowing in t2–t4: $60 million, $60 million, and $30 million. Period-10 owner cash is $300.7 million, a 9.72% margin.

| t / end | E/H | N | Lch | Space | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 24@$10.8 | 0 | $260.0 | $940.0 | $1,200.0 | (12.0%) | $(144.0) | $0.9 | $5.0 | $(149.9) |
| 2 / 2028-11-15 | 25@11.0 | 1@$70 | 345.0 | 1,030.0 | 1,375.0 | (5.0%) | (68.8) | 1.2 | 5.0 | (74.9) |
| 3 / 2029-11-15 | 26@11.1 | 3@70 | 498.6 | 1,160.0 | 1,658.6 | 2.0% | 33.2 | 4.5 | 7.2 | 21.5 |
| 4 / 2030-11-15 | 27@11.2 | 5@70 | 652.4 | 1,300.0 | 1,952.4 | 8.0% | 156.2 | 8.2 | 37.0 | 111.0 |
| 5 / 2031-11-15 | 28@11.3 | 7@70 | 805.0 | 1,440.0 | 2,245.0 | 13.0% | 291.9 | 10.3 | 70.4 | 211.1 |
| 6 / 2032-11-15 | 29@11.3 | 9@70 | 957.7 | 1,570.0 | 2,527.7 | 16.0% | 404.4 | 10.8 | 98.4 | 295.2 |
| 7 / 2033-11-15 | 30@11.4 | 10@71 | 1,050.5 | 1,670.0 | 2,720.5 | 18.0% | 489.7 | 11.1 | 119.7 | 359.0 |
| 8 / 2034-11-15 | 31@11.4 | 11@71 | 1,134.4 | 1,750.0 | 2,884.4 | 18.5% | 533.6 | 11.3 | 130.6 | 391.8 |
| 9 / 2035-11-15 | 32@11.5 | 12@72 | 1,230.4 | 1,810.0 | 3,040.4 | 18.0% | 547.3 | 11.4 | 134.0 | 401.9 |
| 10 / 2036-11-15 | 33@11.5 | 12@72 | 1,243.5 | 1,850.0 | 3,093.5 | 18.0% | 556.8 | 11.5 | 136.3 | 409.0 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $96.0 | $90.0 | $300.0 | $90.0 | $300.0 | 1.6% | $4.7 | $22.1 | $(445.2) | $1,405.7 | $(406.3) |
| 2 | 103.1 | 110.0 | 530.0 | 80.0 | 500.0 | 12.0% | 60.0 | 82.1 | (514.9) | 1,905.7 | (429.0) |
| 3 | 116.1 | 130.0 | 660.0 | 70.0 | 600.0 | 10.0% | 60.0 | 142.1 | (518.5) | 2,505.7 | (394.3) |
| 4 | 117.1 | 150.0 | 690.0 | 60.0 | 600.0 | 5.0% | 30.0 | 172.1 | (459.0) | 3,105.7 | (318.6) |
| 5 | 123.5 | 160.0 | 610.0 | 50.0 | 500.0 | 1.6% | 7.9 | 180.0 | (281.0) | 3,605.7 | (178.0) |
| 6 | 126.4 | 170.0 | 430.0 | 40.0 | 300.0 | 1.6% | 4.7 | 184.7 | (0.1) | 3,905.7 | 0.0 |
| 7 | 122.4 | 175.0 | 345.0 | 30.0 | 200.0 | 1.6% | 3.1 | 187.8 | 162.1 | 4,105.7 | 85.6 |
| 8 | 121.1 | 180.0 | 310.0 | 20.0 | 150.0 | 1.6% | 2.4 | 190.2 | 244.1 | 4,255.7 | 117.6 |
| 9 | 121.6 | 180.0 | 285.0 | 15.0 | 120.0 | 1.6% | 1.9 | 192.1 | 283.8 | 4,375.7 | 124.8 |
| 10 | 123.7 | 180.0 | 280.0 | 10.0 | 110.0 | 1.6% | 1.7 | 193.8 | 300.7 | 4,485.7 | 120.7 |

Period-10 bridge:

\[
409.0+180.0-280.0-10.0+1.7=\mathbf{300.7}
\]

Valuation: explicit-flow PV **$(1,277.564)m**; TV **$4,365.817m**; PVTV **$1,752.045m**; excess **$3,941.849m**; value **$6.3834/share**. Zero-net-borrowing value: **$6.2848**.

## I6 — Standalone Platform

The transaction does not close and Neutron is curtailed before commercial fleet deployment. Electron/HASTE and Space Systems reach $1.872 billion revenue. Period-10 owner cash is $151.0 million, an 8.07% margin.

| t / end | E/H | N | Lch | Space | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 24@$10.8 | 0 | $260.0 | $940.0 | $1,200.0 | (10.0%) | $(120.0) | $0.9 | $5.0 | $(125.9) |
| 2 / 2028-11-15 | 24@11.0 | 0 | 264.0 | 1,010.0 | 1,274.0 | (4.0%) | (51.0) | 1.1 | 5.0 | (57.0) |
| 3 / 2029-11-15 | 25@11.1 | 0 | 277.5 | 1,080.0 | 1,357.5 | 2.0% | 27.2 | 1.3 | 6.5 | 19.4 |
| 4 / 2030-11-15 | 25@11.2 | 0 | 280.0 | 1,160.0 | 1,440.0 | 7.0% | 100.8 | 1.5 | 24.8 | 74.5 |
| 5 / 2031-11-15 | 26@11.3 | 0 | 292.5 | 1,240.0 | 1,532.5 | 11.0% | 168.6 | 1.7 | 41.7 | 125.2 |
| 6 / 2032-11-15 | 26@11.3 | 0 | 293.8 | 1,320.0 | 1,613.8 | 14.0% | 225.9 | 1.8 | 56.0 | 168.1 |
| 7 / 2033-11-15 | 27@11.4 | 0 | 306.5 | 1,390.0 | 1,696.5 | 15.0% | 254.5 | 1.9 | 63.1 | 189.4 |
| 8 / 2034-11-15 | 27@11.4 | 0 | 307.8 | 1,450.0 | 1,757.8 | 15.0% | 263.7 | 1.9 | 65.4 | 196.3 |
| 9 / 2035-11-15 | 28@11.5 | 0 | 320.6 | 1,500.0 | 1,820.6 | 15.0% | 273.1 | 2.0 | 67.8 | 203.3 |
| 10 / 2036-11-15 | 28@11.5 | 0 | 322.0 | 1,550.0 | 1,872.0 | 15.0% | 280.8 | 2.1 | 69.7 | 209.0 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $96.0 | $90.0 | $220.0 | $70.0 | $200.0 | 1.6% | $3.1 | $20.5 | $(322.7) | $1,305.7 | $(294.6) |
| 2 | 95.6 | 95.0 | 220.0 | 55.0 | 180.0 | 1.6% | 2.8 | 23.4 | (234.2) | 1,485.7 | (195.1) |
| 3 | 95.0 | 100.0 | 210.0 | 40.0 | 150.0 | 1.6% | 2.4 | 25.7 | (128.2) | 1,635.7 | (97.5) |
| 4 | 86.4 | 105.0 | 205.0 | 30.0 | 130.0 | 1.6% | 2.0 | 27.8 | (53.5) | 1,765.7 | (37.1) |
| 5 | 84.3 | 110.0 | 210.0 | 20.0 | 120.0 | 1.6% | 1.9 | 29.6 | 7.1 | 1,885.7 | 4.5 |
| 6 | 80.7 | 110.0 | 195.0 | 15.0 | 100.0 | 1.6% | 1.6 | 31.2 | 69.7 | 1,985.7 | 40.3 |
| 7 | 76.3 | 105.0 | 175.0 | 10.0 | 80.0 | 1.6% | 1.3 | 32.5 | 110.7 | 2,065.7 | 58.4 |
| 8 | 73.8 | 108.0 | 170.0 | 8.0 | 70.0 | 1.6% | 1.1 | 33.6 | 127.4 | 2,135.7 | 61.4 |
| 9 | 72.8 | 110.0 | 173.0 | 5.0 | 68.0 | 1.6% | 1.1 | 34.6 | 136.4 | 2,203.7 | 60.0 |
| 10 | 74.9 | 120.0 | 175.0 | 4.0 | 59.0 | 1.6% | 0.9 | 35.6 | 151.0 | 2,262.7 | 60.6 |

Period-10 bridge:

\[
209.0+120.0-175.0-4.0+0.9=\mathbf{151.0}
\]

Valuation: explicit-flow PV **$(339.199)m**; TV **$2,191.826m**; PVTV **$879.601m**; excess **$3,941.849m**; value **$6.4787/share**. Zero-net-borrowing value: **$6.4628**.

## I7 — Standalone Retrenchment

Revenue contracts before stabilizing near $989 million. Working-capital releases cushion part of the retrenchment, but period-10 owner cash remains slightly negative. No terminal value is assigned.

| t / end | E/H | N | Lch | Space | Revenue | EBIT % | EBIT | Interest | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 22@$10.8 | 0 | $238.3 | $860.0 | $1,098.3 | (18.0%) | $(197.7) | $0.9 | $5.0 | $(203.6) |
| 2 / 2028-11-15 | 21@10.8 | 0 | 226.8 | 820.0 | 1,046.8 | (15.0%) | (157.0) | 1.0 | 5.0 | (163.1) |
| 3 / 2029-11-15 | 20@10.7 | 0 | 214.0 | 780.0 | 994.0 | (12.0%) | (119.3) | 1.2 | 5.0 | (125.4) |
| 4 / 2030-11-15 | 19@10.6 | 0 | 201.4 | 760.0 | 961.4 | (9.0%) | (86.5) | 1.2 | 5.0 | (92.8) |
| 5 / 2031-11-15 | 18@10.5 | 0 | 189.0 | 750.0 | 939.0 | (6.0%) | (56.3) | 1.3 | 5.0 | (62.7) |
| 6 / 2032-11-15 | 18@10.5 | 0 | 189.0 | 755.0 | 944.0 | (2.0%) | (18.9) | 1.3 | 5.0 | (25.2) |
| 7 / 2033-11-15 | 18@10.5 | 0 | 189.0 | 765.0 | 954.0 | 1.0% | 9.5 | 1.4 | 5.0 | 3.2 |
| 8 / 2034-11-15 | 18@10.5 | 0 | 189.0 | 775.0 | 964.0 | 2.5% | 24.1 | 1.4 | 5.7 | 17.0 |
| 9 / 2035-11-15 | 18@10.5 | 0 | 189.0 | 790.0 | 979.0 | 3.5% | 34.3 | 1.4 | 8.2 | 24.6 |
| 10 / 2036-11-15 | 18@10.5 | 0 | 189.0 | 800.0 | 989.0 | 4.0% | 39.6 | 1.4 | 9.5 | 28.6 |

| t | SBC | D&A | Capex | WC | Net investment | L | Net borrowing | Debt end | Owner cash | IC end | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $87.9 | $85.0 | $180.0 | $50.0 | $145.0 | 1.6% | $2.3 | $19.7 | $(346.3) | $1,250.7 | $(316.1) |
| 2 | 78.5 | 85.0 | 150.0 | 20.0 | 85.0 | 1.6% | 1.3 | 21.0 | (246.7) | 1,335.7 | (205.5) |
| 3 | 69.6 | 82.0 | 130.0 | (10.0) | 38.0 | 1.6% | 0.6 | 21.6 | (162.8) | 1,373.7 | (123.8) |
| 4 | 57.7 | 80.0 | 115.0 | (10.0) | 25.0 | 1.6% | 0.4 | 22.0 | (117.4) | 1,398.7 | (81.5) |
| 5 | 51.6 | 78.0 | 105.0 | (5.0) | 22.0 | 1.6% | 0.3 | 22.3 | (84.3) | 1,420.7 | (53.4) |
| 6 | 47.2 | 76.0 | 100.0 | (5.0) | 19.0 | 1.6% | 0.3 | 22.6 | (43.9) | 1,439.7 | (25.4) |
| 7 | 42.9 | 75.0 | 100.0 | (3.0) | 22.0 | 1.6% | 0.3 | 23.0 | (18.5) | 1,461.7 | (9.7) |
| 8 | 40.5 | 76.0 | 102.0 | (2.0) | 24.0 | 1.6% | 0.4 | 23.4 | (6.6) | 1,485.7 | (3.2) |
| 9 | 39.2 | 78.0 | 105.0 | (1.0) | 26.0 | 1.6% | 0.4 | 23.8 | (0.9) | 1,511.7 | (0.4) |
| 10 | 39.6 | 80.0 | 108.0 | 2.0 | 30.0 | 1.6% | 0.5 | 24.2 | (0.9) | 1,541.7 | (0.4) |

Period-10 bridge:

\[
28.6+80.0-108.0-2.0+0.5=\mathbf{(0.9)}
\]

Explicit-flow PV is **$(819.412)m**. Terminal value is zero because period-10 owner cash is negative. Adding $3,941.849 million excess assets gives **$4.5132/share**. Zero-net-borrowing value: **$4.5077**.

## Terminal economics and sensitivities

| Outcome | t10 growth | t10 owner-cash margin | Terminal reinvestment | Reinvestment rate | Implied RONIC | Balance-sheet ROIC | Base value | r − 1% | r + 1% | Pre-fade-ratio value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| I1 | 1.94% | 10.07% | $210m | 26.60% | 9.398% | 6.360% | $4.8145 | $5.9481 | $3.9873 | $0.0000 |
| I2 | 1.88% | 6.42% | 125 | 28.78% | 8.688% | 3.772% | 2.3593 | 2.8358 | 2.0148 | 0.0000 |
| I3 | 1.92% | (0.38%) | 115 | 51.79% | 4.828% | 1.872% | 0.0000 | 0.0000 | 0.0000 | 0.0000 |
| I4 | — | — | — | — | — | — | 0.0000 | 0.0000 | 0.0000 | n/a |
| I5 | 1.75% | 9.72% | 110 | 26.34% | 9.491% | 9.544% | 6.3834 | 7.0759 | 5.8873 | 1.7215 |
| I6 | 2.82% | 8.07% | 59 | 28.02% | 8.924% | 9.557% | 6.4787 | 6.8474 | 6.2096 | 4.9123 |
| I7 | 1.02% | (0.09%) | 30 | 101.11% | 2.473% | 1.963% | 4.5132 | 4.4870 | 4.5383 | 4.2910 |
| **Probability-weighted** |  |  |  |  |  |  | **$3.5758** | **$4.1841** | **$3.1341** | **$0.6854** |

The pre-fade sensitivity holds period-5 growth, EBIT margin, capex/revenue, D&A/revenue, and incremental working-capital ratios through periods 6–10. It is deliberately severe. I1 and I2 lose all common value because period-5 replacement-capex ratios cannot support positive terminal owner cash if they never normalize. The integrated values therefore depend materially on completing the disclosed replacement-capital cycle rather than merely achieving revenue and EBIT targets.

No terminal RONIC or balance-sheet ROIC exceeds \(r=9.56\%\). Therefore, the terminal values require no structural moat assumption. This is consistent with research’s conclusion that Electron process learning and the Mahia launch position are time-boxed or insufficiently demonstrated beyond year 10, and that Neutron advantages remain outcome-dependent.

## Limitations

- The Rocket Lab forecasts are judgments, not company forecasts. No audited full-period Rocket Lab management forecast was disclosed.
- The Iridium forecast is primary management evidence but is unaudited prospective information prepared for the transaction; it is not guidance.
- No quantified acquisition synergy, Iridium replacement-vendor plan, internal Neutron launch agreement, or complete Neutron cancellation schedule is public.
- The combined invested-capital balance relies on preliminary purchase accounting. Final goodwill, intangible assets, deferred taxes, and Aireon presentation can differ materially.
- The $941.849 million acquisition residual cash is an upper bound because transaction costs and final closing adjustments are unknown.
- The $12 million post-balance-sheet cash adjustment is a judgment based on the latest quarterly cash run rate. A $20 million error changes standalone value by about $0.029 per share and acquisition-path value by about $0.027 per current share.
- I4 common recovery is a zero-recovery judgment. A reliable alternative requires asset-level liquidation values, lien priorities, restructuring expenses, and the debt balances at the event date.
- Existing debt is assumed refinanced sustainably at the stated outcome interest-rate paths. I3 and I4 capture deterioration in those terms, but no lender has committed to those future refinancings.
- Owners fund modeled shortfalls at \(r\) without changing the share count, as required. This is a valuation convention, not a claim that future external equity would be issued without dilution.
- No market quotation, analyst estimate, consensus forecast, price target, or reverse DCF entered any assumption, outcome, or probability.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — First model value from integrated segment, financing, and replacement-capex schedule | I1 | 32% → 32% | n/a → **$4.8145** |
| M2 — First model value with healthy network and curtailed Neutron | I2 | 28% → 28% | n/a → **$2.3593** |
| M3 — Persistent negative owner cash removes common surplus despite operating solvency | I3 | 15% → 15% | n/a → **$0.0000** |
| M4 — Pre-event capital calls and zero common recovery bind the equity floor | I4 | 3% → 3% | n/a → **$0.0000** |
| M5 — Neutron success value after fleet and infrastructure reinvestment | I5 | 12% → 12% | n/a → **$6.3834** |
| M6 — Standalone platform value after Neutron curtailment | I6 | 8% → 8% | n/a → **$6.4787** |
| M7 — Retained cash supports equity despite no terminal value | I7 | 2% → 2% | n/a → **$4.5132** |
| M8 — Probability-weighted scenario value | All | 100% → 100% | n/a → **$3.5758** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| I1 | Integrated Network | 32% | **$4.8145** |
| I2 | Network Anchor | 28% | **$2.3593** |
| I3 | Merger Overreach | 15% | **$0.0000** |
| I4 | Capital Restructuring | 3% | **$0.0000** |
| I5 | Launch Prime | 12% | **$6.3834** |
| I6 | Standalone Platform | 8% | **$6.4787** |
| I7 | Standalone Retrenchment | 2% | **$4.5132** |
| **Probability-weighted scenario value** |  | **100%** | **$3.5758** |