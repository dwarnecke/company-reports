Constants — `r = 9.3900% = 4.9800% Treasury + 4.4100% implied ERP`: Treasury’s latest nominal 10-year par yield was 4.98% on November 10, 2026 ([Daily Treasury Par Yield Curve Rates, row dated 11/10/2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); Damodaran’s latest monthly U.S. ERP was 4.41% on November 1, 2026, trailing 12-month adjusted payout ([Damodaran Online, “Equity Risk Premiums,” line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)). Valuation date: November 11, 2026. Diluted shares: 314.955245 million. Excess assets: $8,662.6 million. Latest-balance-sheet invested capital: $10,222.6 million = $8,545.7 million debt + $10,339.5 million common equity − $8,662.6 million excess assets; therefore `L = 83.5961%`. Schedules are USD millions except per-share values, percentages and MW.

# NBIS — Stage 3: Model

## Result

The probability-weighted scenario value is **$73.17 per share**. This is not a statistical expectation or a market-price comparison.

| Outcome | Probability | Per-share value | Value with net borrowing zero | `r − 100 bp` | `r + 100 bp` |
|---|---:|---:|---:|---:|---:|
| O1 Platform scale | 18% | $130.28 | $95.60 | $145.87 | $118.42 |
| O2 Contracted scale | 42% | $93.86 | $49.99 | $109.60 | $82.69 |
| O3 Delivery drag | 14% | $35.53 | $28.11 | $39.86 | $32.21 |
| O4 Competitive squeeze | 18% | $29.59 | $10.53 | $31.40 | $28.16 |
| O5 Financing break | 8% | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted scenario value** | **100%** | **$73.17** |  |  |  |

## Correction to Research

The research document’s description of approximately **$13.430 billion as post-exchange “original principal” was wrong**.

The correct original-principal arithmetic is:

\[
10{,}041.8 - 800.0 + 5{,}750.0 = 14{,}991.8
\]

The $5.75 billion August offering closed after the underwriters exercised their options in full, while $800 million of old original principal was exchanged for shares. ([Nebius, August 24 closing release](https://www.sec.gov/Archives/edgar/data/1513845/000110465926100347/tm2623863d1_ex99-1.htm?output=1), opening paragraphs.)

The model uses an estimated **$13,510.3 million carrying-value opening debt**, not original principal:

- June carrying debt: $8,499.0 million;
- less estimated carrying value of the exchanged notes: $668.7 million;
- plus approximately $5,680.0 million August net proceeds;
- result: $13,510.3 million.

The separately disclosed $775 million and $3.5 billion facilities are not added because valuation-date draw balances were not disclosed.

## Model mechanics

Each operating outcome forecasts:

1. AI-cloud revenue from accepted owned MW × annual revenue per owned MW, plus partner/software revenue;
2. Avride and TripleTen revenue;
3. EBIT after SBC, which remains an expense;
4. interest on opening debt, tax, and net income attributable to common;
5. the required owner-cash bridge:

\[
OCF=NI_{common}+D\&A-capex-\Delta WC-other\ reinvestment+net\ borrowing
\]

6. operating invested capital and debt roll-forwards;
7. period-end discounting at 9.39%;
8. terminal owner cash from period 10; and
9. excess assets added once.

Debt is not subtracted again because the cash flows are already after interest and include net borrowing. Negative owner cash represents owner funding at `r`, with no change in the share count.

The latest balance sheet, operating results, segments, debt rates, tax rate and deferred revenue are from Nebius’s [H1 2026 financial statements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm): balance sheet F-2; operations F-3; Notes 4, 7, 10, 12 and 15. The key model anchors are:

- June RPO of $37,490.6 million, 36% expected within 24 months;
- deferred revenue of $5,975.2 million, including potentially refundable amounts;
- Q2 AI-cloud revenue of $574.9 million and adjusted EBITDA of $285.7 million;
- $7,836.4 million of assets not yet in use;
- five-year server and network depreciation from 2026;
- a 25.8% Dutch statutory rate; and
- current debt effective rates ranging from 4.15% to 7.06%.

## Period 1 construction

P1 is November 12, 2026 through November 11, 2027. The unreported September quarter ended before the valuation date and is not counted as a future receipt.

| Outcome | Remaining Q4 2026 | Q1–Q3 2027 | First 11 days Q4 2027 | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 900.0 | 6,850.0 | 263.5 | 8,013.5 |
| O2 | 950.0 | 7,150.0 | 276.0 | 8,376.0 |
| O3 | 700.0 | 5,180.0 | 197.2 | 6,077.2 |
| O4 | 880.0 | 6,760.0 | 264.3 | 7,904.3 |
| O5 | 700.0 | 5,100.0 | 200.0 | 6,000.0 |

These allocations are judgments. They are anchored to the $7–9 billion 2026 exit-ARR target, June RPO and signed contracts, rather than treating revenue from the already-ended Q3 as future cash.

Nebius’s latest guidance was $3.0–3.4 billion 2026 revenue, $7–9 billion exit ARR, approximately 40% adjusted EBITDA margin and $20–25 billion capex. Q2 deal ACV exceeded $20 million per MW, management said 50–60% of capex on those deals was covered by prepayments, and contracted-power guidance reached 5 GW. ([Q2 shareholder letter](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm), pp. 3–11.)

Signed demand includes:

- Microsoft fees of up to $17,392.9 million through October 2031, including $6,958.1 million upfront, conditional on deployment and availability. ([2025 Form 20-F, Note 1, F-17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1))
- Meta’s $12 billion five-year dedicated orders starting in early 2027 and its up-to-$15 billion unsold-capacity backstop. ([March 16 Meta 6-K, lines 63–70](https://www.sec.gov/Archives/edgar/data/1513845/000110465926027886/tm268879d1_6k.htm))
- Microsoft payment after acceptance irrespective of utilization, but with rejection, cure and termination protections. ([Microsoft contract, §§1.1, 2 and 3](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231xex4d4.htm))

### Period 1 comparison

The latest-quarter normalized EBIT margin removes $49.9 million of acquisition and corporate-transaction costs from Q2’s $175.9 million operating loss:

\[
(-175.9+49.9)/582.3=-21.64\%
\]

| Outcome | Line | Modeled P1 | FY2026 guidance | Latest-quarter annualized run rate, excluding identified one-offs | P1 target or signed-contract evidence |
|---|---|---:|---|---:|---|
| O1 | Revenue | 8,013.5 | 3,000–3,400; exit ARR 7,000–9,000 | 2,329.2 | RPO, Microsoft/Meta contracts; partner-capacity model |
| O1 | EBIT margin | 2.0% | ~40% adjusted EBITDA, not EBIT | −21.64% | Q2 AI-cloud adjusted EBITDA margin 49.7% |
| O1 | Capex | 15,000.0 | 20,000–25,000 | 22,800.0 | Partner-owned capacity reduces Nebius-funded capex |
| O1 | D&A | 4,000.0 | None | 1,038.8 | $7,836.4 assets not yet in use |
| O1 | Tax | 0.0 | None | 54.8 | 25.8% statutory rate; no tax benefit modeled on losses |
| O2 | Revenue | 8,376.0 | 3,000–3,400; exit ARR 7,000–9,000 | 2,329.2 | RPO and dedicated Microsoft/Meta capacity |
| O2 | EBIT margin | 4.0% | ~40% adjusted EBITDA, not EBIT | −21.64% | Accepted capacity scales against fixed costs |
| O2 | Capex | 16,000.0 | 20,000–25,000 | 22,800.0 | Continued owned/colocated deployment |
| O2 | D&A | 4,000.0 | None | 1,038.8 | Five-year server/network life |
| O2 | Tax | 0.0 | None | 54.8 | 25.8% statutory rate |
| O3 | Revenue | 6,077.2 | 3,000–3,400; exit ARR 7,000–9,000 | 2,329.2 | Below exit target because acceptance is delayed |
| O3 | EBIT margin | −4.0% | ~40% adjusted EBITDA, not EBIT | −21.64% | Credits, duplicate work and underutilization |
| O3 | Capex | 10,000.0 | 20,000–25,000 | 22,800.0 | Delayed sites defer spending |
| O3 | D&A | 3,500.0 | None | 1,038.8 | Less capacity enters service |
| O3 | Tax | 0.0 | None | 54.8 | Loss; no tax benefit |
| O4 | Revenue | 7,904.3 | 3,000–3,400; exit ARR 7,000–9,000 | 2,329.2 | Delivery succeeds, but price/MW is lower |
| O4 | EBIT margin | 8.0% | ~40% adjusted EBITDA, not EBIT | −21.64% | Lower prices offset scale |
| O4 | Capex | 15,000.0 | 20,000–25,000 | 22,800.0 | Owned capacity and refresh remain necessary |
| O4 | D&A | 4,000.0 | None | 1,038.8 | Five-year server/network life |
| O4 | Tax | 0.0 | None | 54.8 | Interest keeps pretax income negative |
| O5 | Revenue | 6,000.0 | 3,000–3,400; exit ARR 7,000–9,000 | 2,329.2 | Contract losses and funding interruption |
| O5 | EBIT margin | −10.0% | ~40% adjusted EBITDA, not EBIT | −21.64% | Refunds and unfinished assets |
| O5 | Capex | 10,000.0 | 20,000–25,000 | 22,800.0 | Emergency curtailment |
| O5 | D&A | 3,000.0 | None | 1,038.8 | Limited commissioning |
| O5 | Tax | 0.0 | None | 54.8 | Loss; no tax benefit |

Every revenue forecast is more than 2% above the 2026 guidance midpoint and more than 10% above the Q2 run rate because P1 is predominantly calendar 2027, begins near the guided exit ARR, and includes early-2027 Meta deployment. O3 and O5 remain approximately 24–25% below the $8 billion exit-ARR midpoint because their mechanisms impair acceptance and funding.

Capex is below the 2026 guide and Q2 annualized run rate because the 2026 build is front-loaded. O3 and O5 curtail it further. D&A is materially above the Q2 annualized rate because June assets not yet in use and subsequent buildout enter service.

Known post-June financing is treated as funding pre-valuation construction, not as an additional excess asset. The July and October facilities’ draw status is unknown, so neither is added to opening debt or cash.

# O1 Platform scale

Owned AI-cloud capacity is supplemented by partner-owned capacity. Partners finance and own the facility and hardware while Nebius provides architecture, software, service levels and go-to-market. This is the structure Nebius announced in July, although disclosed partner MW and economics remain absent. ([Nebius infrastructure-partner model, lines 20–32](https://nebius.com/newsroom/nebius-introduces-business-model-to-scale-ai-cloud-globally-through-infrastructure-partnerships))

### Revenue and income schedule

| P | End date | Owned / partner MW | AI cloud | Avride | TripleTen | Revenue | EBIT margin | Interest | Tax | Net income |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 500 / 100 | 8,000.0 | 20.0 | 50.0 | 8,013.5 | 2.0% | 743.1 | 0.0 | (582.8) |
| 2 | 2028-11-11 | 800 / 300 | 13,400.0 | 50.0 | 60.0 | 13,415.4 | 8.0% | 1,198.0 | 0.0 | (124.8) |
| 3 | 2029-11-11 | 1,100 / 700 | 18,950.0 | 100.0 | 70.0 | 18,986.2 | 15.0% | 1,626.3 | 315.2 | 906.5 |
| 4 | 2030-11-11 | 1,400 / 1,200 | 25,100.0 | 175.0 | 80.0 | 25,177.5 | 27.0% | 2,033.5 | 1,229.2 | 3,535.2 |
| 5 | 2031-11-11 | 1,600 / 1,700 | 29,300.0 | 250.0 | 90.0 | 29,432.5 | 32.0% | 2,142.2 | 1,877.3 | 5,399.0 |
| 6 | 2032-11-11 | 1,700 / 2,200 | 31,900.0 | 325.0 | 100.0 | 32,098.7 | 36.0% | 2,142.2 | 2,428.7 | 6,984.7 |
| 7 | 2033-11-11 | 1,750 / 2,700 | 34,625.0 | 400.0 | 110.0 | 34,889.1 | 36.0% | 2,033.5 | 2,715.9 | 7,810.7 |
| 8 | 2034-11-11 | 1,800 / 3,100 | 36,800.0 | 475.0 | 120.0 | 37,133.2 | 35.0% | 1,870.5 | 2,870.6 | 8,255.6 |
| 9 | 2035-11-11 | 1,850 / 3,400 | 38,425.0 | 550.0 | 130.0 | 38,831.3 | 33.0% | 1,734.6 | 2,858.6 | 8,221.1 |
| 10 | 2036-11-11 | 1,900 / 3,700 | 40,000.0 | 625.0 | 140.0 | 40,479.6 | 31.0% | 1,653.1 | 2,811.1 | 8,084.5 |

Revenue includes a 0.7% intersegment-elimination allowance. Partner revenue grows from $500 million to $21 billion and represents 52.5% of P10 AI-cloud revenue.

### Owner cash and operating balance sheet

P1 bridge:

\[
-582.8+4{,}000-15{,}000-(-2{,}238.3)-0+7{,}324.4=-2{,}020.1
\]

| P | D&A | Capex | WC investment | End NWC | Net borrowing | Owner cash | End debt | End invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,000.0 | 15,000.0 | (2,238.3) | (8,000.0) | 7,324.4 | (2,020.1) | 20,834.7 | 23,948.9 | (1,846.7) |
| 2 | 6,500.0 | 14,000.0 | 0.0 | (8,000.0) | 6,269.7 | (1,355.1) | 27,104.5 | 31,448.9 | (1,132.4) |
| 3 | 9,000.0 | 13,000.0 | 1,000.0 | (7,000.0) | 4,179.8 | 86.3 | 31,284.3 | 36,448.9 | 65.9 |
| 4 | 11,000.0 | 11,000.0 | 2,000.0 | (5,000.0) | 1,671.9 | 3,207.1 | 32,956.2 | 38,448.9 | 2,239.8 |
| 5 | 12,000.0 | 10,000.0 | 2,000.0 | (3,000.0) | 0.0 | 5,399.0 | 32,956.2 | 38,448.9 | 3,446.9 |
| 6 | 12,000.0 | 8,000.0 | 2,000.0 | (1,000.0) | (1,671.9) | 7,312.8 | 31,284.3 | 36,448.9 | 4,267.9 |
| 7 | 11,500.0 | 7,500.0 | 1,000.0 | 0.0 | (2,507.9) | 8,302.8 | 28,776.4 | 33,448.9 | 4,429.8 |
| 8 | 10,500.0 | 7,000.0 | 1,000.0 | 1,000.0 | (2,089.9) | 8,665.7 | 26,686.5 | 30,948.9 | 4,226.5 |
| 9 | 9,500.0 | 7,000.0 | 1,000.0 | 2,000.0 | (1,253.9) | 8,467.2 | 25,432.5 | 29,448.9 | 3,775.2 |
| 10 | 9,000.0 | 7,000.0 | 1,000.0 | 3,000.0 | (836.0) | 8,248.6 | 24,596.6 | 28,448.9 | 3,362.0 |

Cumulative owner-cash margin is **5.60% in P1–P5** and **22.35% in P6–P10**.

### Partition tests

`OCF24` and `NB24` are trailing-24-month owner-cash and net-borrowing ratios. “Class pass” applies the ordered partition; O1 therefore takes precedence over O2.

| P | Delivered / scheduled | Refunds / prior RPO | Platform share | Max customer | Multi-tenant | OCF24 | NB24 | Long-term contracts | Class pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 100.0% | 0.0% | 6.3% | 26% | 32% | −25.2% | 91.4% | 78% | — |
| 2 | 100.0% | 1.0% | 10.4% | 23% | 38% | −15.8% | 63.4% | 72% | — |
| 3 | 105.9% | 1.0% | 15.8% | 19% | 45% | −3.9% | 32.3% | 66% | — |
| 4 | 104.0% | 1.0% | 21.9% | 16% | 51% | 7.5% | 13.3% | 60% | — |
| 5 | 86.8% | 2.0% | 29.0% | 14% | 56% | 15.8% | 3.1% | 54% | **O1 pass** |
| 6 | 90.7% | 2.0% | 36.1% | 13% | 60% | 20.7% | −2.7% | 50% | **O1 pass** |
| 7 | 94.7% | 2.0% | 41.9% | 12% | 63% | 23.3% | −6.2% | 48% | **O1 pass** |
| 8 | 98.0% | 2.0% | 46.2% | 11% | 65% | 23.6% | −6.4% | 46% | **O1 pass** |
| 9 | 101.0% | 2.0% | 49.4% | 10% | 67% | 22.6% | −4.4% | 44% | **O1 pass** |
| 10 | 103.7% | 2.0% | 52.5% | 10% | 68% | 21.1% | −2.6% | 42% | **O1 pass** |

Ratios over 100% reflect incremental partner capacity beyond the dated owned-capacity schedule. O1 also passes the O2 test in P5–P6, but the partition tests O1 first.

### Terminal and valuation

| Item | Amount |
|---|---:|
| Explicit owner-cash PV | 22,835.0 |
| Terminal revenue | 42,017.9 |
| Terminal EBIT margin | 8.57% |
| Terminal D&A | 9,342.0 |
| Terminal capex | 10,309.1 |
| Terminal WC investment | 114.0 |
| Terminal net reinvestment | 1,081.1 |
| Terminal reinvestment rate | 40.47% |
| Terminal RONIC, `g/reinvestment rate` | 9.39% |
| Terminal RONIC from invested capital | 9.39% |
| Terminal owner cash | 1,307.7 |
| Terminal-value PV | 9,535.2 |
| Excess assets | 8,662.6 |
| Equity value | 41,032.8 |
| **Per-share value** | **$130.28** |
| Per share, net borrowing zero | $95.60 |
| Per share with P10 ratios held instead of fade | $303.74 |

The large $303.74 pre-fade sensitivity demonstrates that most apparent O1 value would come from extending outcome-dependent software economics beyond the evidence. Because Research found no structural moat beyond P10, terminal RONIC is capped at `r` and terminal EBIT margin falls to 8.57%.

# O2 Contracted scale

O2 remains owned/colocated, contract-backed infrastructure. Revenue/MW declines from $14.5 million in P1 to $6.46 million in P10 as scarcity fades and hardware ages, while accepted MW rises.

### Revenue and income schedule

| P | End date | Owned MW | AI cloud | Avride | TripleTen | Revenue | EBIT margin | Interest | Tax | Net income |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 570 | 8,365.0 | 20.0 | 50.0 | 8,376.0 | 4.0% | 743.1 | 0.0 | (408.0) |
| 2 | 2028-11-11 | 1,050 | 14,375.0 | 50.0 | 60.0 | 14,383.6 | 8.0% | 1,198.0 | 0.0 | (47.3) |
| 3 | 2029-11-11 | 1,650 | 20,100.0 | 100.0 | 70.0 | 20,128.1 | 12.0% | 1,601.2 | 210.1 | 604.1 |
| 4 | 2030-11-11 | 2,400 | 25,600.0 | 175.0 | 80.0 | 25,674.0 | 16.0% | 2,006.3 | 542.2 | 1,559.3 |
| 5 | 2031-11-11 | 3,650 | 30,795.0 | 250.0 | 90.0 | 30,917.1 | 18.0% | 2,169.3 | 876.1 | 2,519.6 |
| 6 | 2032-11-11 | 4,150 | 32,970.0 | 325.0 | 100.0 | 33,161.2 | 20.0% | 2,223.7 | 1,137.4 | 3,271.2 |
| 7 | 2033-11-11 | 4,550 | 33,915.0 | 400.0 | 110.0 | 34,184.0 | 20.0% | 2,169.3 | 1,204.2 | 3,463.3 |
| 8 | 2034-11-11 | 4,850 | 34,265.0 | 475.0 | 120.0 | 34,616.0 | 20.0% | 2,115.0 | 1,240.5 | 3,567.7 |
| 9 | 2035-11-11 | 5,050 | 34,230.0 | 550.0 | 130.0 | 34,665.6 | 20.0% | 2,060.6 | 1,257.1 | 3,615.4 |
| 10 | 2036-11-11 | 5,250 | 34,915.0 | 625.0 | 140.0 | 35,430.2 | 20.0% | 2,060.6 | 1,296.6 | 3,728.8 |

### Owner cash and operating balance sheet

P1 bridge:

\[
-408.0+4{,}000-16{,}000-(-3{,}238.3)-0+7{,}324.4=-1{,}845.3
\]

| P | D&A | Capex | WC investment | End NWC | Net borrowing | Owner cash | End debt | End invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,000.0 | 16,000.0 | (3,238.3) | (9,000.0) | 7,324.4 | (1,845.3) | 20,834.7 | 23,948.9 | (1,686.9) |
| 2 | 7,000.0 | 15,000.0 | (1,000.0) | (10,000.0) | 5,851.7 | (1,195.6) | 26,686.5 | 30,948.9 | (999.1) |
| 3 | 10,000.0 | 14,000.0 | 1,000.0 | (9,000.0) | 4,179.8 | (216.1) | 30,866.3 | 35,948.9 | (165.1) |
| 4 | 12,000.0 | 13,000.0 | 2,000.0 | (7,000.0) | 2,507.9 | 1,067.2 | 33,374.2 | 38,948.9 | 745.3 |
| 5 | 13,000.0 | 12,000.0 | 2,000.0 | (5,000.0) | 836.0 | 2,355.6 | 34,210.1 | 39,948.9 | 1,503.9 |
| 6 | 14,000.0 | 11,000.0 | 2,000.0 | (3,000.0) | (836.0) | 3,435.2 | 33,374.2 | 38,948.9 | 2,004.9 |
| 7 | 14,000.0 | 11,000.0 | 2,000.0 | (1,000.0) | (836.0) | 3,627.3 | 32,538.2 | 37,948.9 | 1,935.3 |
| 8 | 13,000.0 | 11,000.0 | 1,000.0 | 0.0 | (836.0) | 3,731.7 | 31,702.2 | 36,948.9 | 1,820.1 |
| 9 | 12,000.0 | 11,000.0 | 1,000.0 | 1,000.0 | 0.0 | 3,615.4 | 31,702.2 | 36,948.9 | 1,612.0 |
| 10 | 11,500.0 | 11,000.0 | 1,000.0 | 2,000.0 | 418.0 | 3,646.8 | 32,120.2 | 37,448.9 | 1,486.4 |

Cumulative owner-cash margin is **0.17% in P1–P5** and **10.49% in P6–P10**.

### Partition tests

| P | Delivered / scheduled | Refunds / RPO | Platform share | Max customer | Multi-tenant | OCF24 | NB24 | Long-term contracts | Class pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 95.0% | 0.0% | 1.2% | 26% | 28% | −22.0% | 87.4% | 86% | — |
| 2 | 95.5% | 1.0% | 1.4% | 24% | 30% | −13.4% | 57.9% | 84% | — |
| 3 | 97.1% | 1.0% | 1.5% | 22% | 32% | −4.1% | 29.1% | 82% | — |
| 4 | 96.0% | 2.0% | 1.6% | 20% | 34% | 1.9% | 14.6% | 80% | — |
| 5 | 96.1% | 2.0% | 1.6% | 19% | 36% | 6.0% | 5.9% | 78% | **O2 pass** |
| 6 | 96.5% | 2.0% | 1.8% | 18% | 38% | 9.0% | 0.0% | 75% | **O2 pass** |
| 7 | 96.8% | 2.0% | 2.1% | 17% | 40% | 10.5% | −2.5% | 72% | **O2 pass** |
| 8 | 97.0% | 2.0% | 2.3% | 17% | 42% | 10.7% | −2.4% | 70% | **O2 pass** |
| 9 | 97.1% | 2.0% | 2.6% | 16% | 44% | 10.6% | −1.2% | 68% | **O2 pass** |
| 10 | 97.2% | 2.0% | 2.9% | 16% | 46% | 10.4% | 0.6% | 65% | **O2 pass** |

P10 accepted capacity and AI-cloud revenue exceed P5; O1 fails throughout because platform share, diversification and multi-tenant conditions are not met.

### Terminal and valuation

| Item | Amount |
|---|---:|
| Explicit owner-cash PV | 8,256.7 |
| Terminal revenue | 36,776.6 |
| Terminal EBIT margin | 12.89% |
| Terminal D&A | 11,937.0 |
| Terminal capex | 13,284.1 |
| Terminal WC investment | 76.0 |
| Terminal net reinvestment | 1,423.1 |
| Terminal reinvestment rate | 40.47% |
| Terminal RONIC, both methods | 9.39% |
| Terminal owner cash | 1,733.9 |
| Terminal-value PV | 12,642.3 |
| Excess assets | 8,662.6 |
| Equity value | 29,561.6 |
| **Per-share value** | **$93.86** |
| Per share, net borrowing zero | $49.99 |
| Per share with P10 ratios held | $145.89 |

# O3 Delivery drag

O3 defers capex, receives less lender funding, and converts customer prepayments more slowly. The modeled lender share is 60% of net investment versus the 83.5961% baseline.

The 60% is a judgment, not a disclosed commitment. It reflects lending against accepted collateral while allowing for the July facility’s 1.15× debt-service coverage and minimum-liquidity covenants. ([July facility 6-K, lines 59–71](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_6k.htm))

### Revenue and income schedule

| P | End date | Accepted MW | AI cloud | Avride | TripleTen | Revenue | EBIT margin | Interest | Tax | Net income |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 400 | 6,050.0 | 20.0 | 50.0 | 6,077.2 | −4.0% | 945.7 | 0.0 | (1,188.8) |
| 2 | 2028-11-11 | 700 | 9,900.0 | 50.0 | 60.0 | 9,939.9 | −2.0% | 1,205.0 | 0.0 | (1,403.8) |
| 3 | 2029-11-11 | 1,050 | 13,800.0 | 100.0 | 70.0 | 13,872.2 | 2.0% | 1,477.4 | 0.0 | (1,199.9) |
| 4 | 2030-11-11 | 1,500 | 18,200.0 | 175.0 | 80.0 | 18,325.8 | 8.0% | 1,597.4 | 0.0 | (131.3) |
| 5 | 2031-11-11 | 2,400 | 26,650.0 | 250.0 | 90.0 | 26,801.1 | 10.0% | 1,621.4 | 273.2 | 785.6 |
| 6 | 2032-11-11 | 2,800 | 29,700.0 | 325.0 | 100.0 | 29,914.1 | 10.0% | 1,597.4 | 359.7 | 1,034.4 |
| 7 | 2033-11-11 | 3,150 | 31,850.0 | 400.0 | 110.0 | 32,133.5 | 11.0% | 1,525.4 | 518.4 | 1,490.9 |
| 8 | 2034-11-11 | 3,400 | 32,700.0 | 475.0 | 120.0 | 33,061.9 | 11.0% | 1,453.4 | 563.3 | 1,620.1 |
| 9 | 2035-11-11 | 3,600 | 32,850.0 | 550.0 | 130.0 | 33,295.3 | 11.0% | 1,381.4 | 588.5 | 1,692.6 |
| 10 | 2036-11-11 | 3,800 | 32,800.0 | 625.0 | 140.0 | 33,330.0 | 11.0% | 1,333.4 | 601.9 | 1,731.0 |

### Owner cash and operating balance sheet

P1 bridge:

\[
-1{,}188.8+3{,}500-10{,}000-(-2{,}238.3)-0+2{,}557.0=-2{,}893.5
\]

| P | D&A | Capex | WC investment | End NWC | Net borrowing | Owner cash | End debt | End invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,500.0 | 10,000.0 | (2,238.3) | (8,000.0) | 2,557.0 | (2,893.5) | 16,067.3 | 19,448.9 | (2,645.1) |
| 2 | 5,500.0 | 8,500.0 | 1,000.0 | (7,000.0) | 2,400.0 | (3,003.8) | 18,467.3 | 23,448.9 | (2,510.3) |
| 3 | 7,500.0 | 8,000.0 | 2,000.0 | (5,000.0) | 1,500.0 | (2,199.9) | 19,967.3 | 25,948.9 | (1,680.7) |
| 4 | 9,000.0 | 7,500.0 | 2,000.0 | (3,000.0) | 300.0 | (331.3) | 20,267.3 | 26,448.9 | (231.4) |
| 5 | 10,000.0 | 7,500.0 | 2,000.0 | (1,000.0) | (300.0) | 985.6 | 19,967.3 | 25,948.9 | 629.2 |
| 6 | 10,500.0 | 8,000.0 | 1,000.0 | 0.0 | (900.0) | 1,634.4 | 19,067.3 | 24,448.9 | 953.9 |
| 7 | 10,500.0 | 8,000.0 | 1,000.0 | 1,000.0 | (900.0) | 2,090.9 | 18,167.3 | 22,948.9 | 1,115.6 |
| 8 | 10,500.0 | 8,000.0 | 1,000.0 | 2,000.0 | (900.0) | 2,220.1 | 17,267.3 | 21,448.9 | 1,082.8 |
| 9 | 10,000.0 | 8,000.0 | 1,000.0 | 3,000.0 | (600.0) | 2,092.6 | 16,667.3 | 20,448.9 | 933.0 |
| 10 | 9,500.0 | 8,000.0 | 1,000.0 | 4,000.0 | (300.0) | 1,931.0 | 16,367.3 | 19,948.9 | 787.1 |

Cumulative owner-cash margin is **−9.92% in P1–P5** and **6.16% in P6–P10**.

### Partition tests

| P | Delivered / scheduled | Refunds / RPO | Platform share | OCF24 | NB24 | Long-term contracts | Delivery gate | Class pass |
|---|---:|---:|---:|---:|---:|---:|---|---|
| 1 | 66.7% | 2% | 0.8% | −47.6% | 42.1% | 80% | Fail | — |
| 2 | 63.6% | 4% | 1.0% | −36.8% | 30.9% | 76% | Fail | — |
| 3 | 61.8% | 6% | 1.1% | −21.9% | 16.4% | 72% | Fail | — |
| 4 | 60.0% | 8% | 1.1% | −7.9% | 5.6% | 68% | Fail | — |
| 5 | 63.2% | 9% | 0.9% | 1.4% | 0.0% | 64% | **Fail** | **O3 locked** |
| 6 | 65.1% | 9% | 1.0% | 4.6% | −2.1% | 60% | Fail | O3 locked |
| 7 | 67.0% | 9% | 1.1% | 6.0% | −2.9% | 58% | Fail | O3 locked |
| 8 | 68.0% | 9% | 1.2% | 6.6% | −2.8% | 56% | Fail | O3 locked |
| 9 | 69.2% | 9% | 1.4% | 6.5% | −2.3% | 54% | Fail | O3 locked |
| 10 | 70.4% | 9% | 1.5% | 6.0% | −1.4% | 52% | Pass late | O3 locked |

**Cross-outcome finding:** O3’s recovery would satisfy portions of the O2 test from P7 onward, and delivery reaches 70.4% by P10. It nevertheless remains O3 because the ordered rule locks the path when only 63.2% of scheduled capacity has been delivered by P5.

### Terminal and valuation

| Item | Amount |
|---|---:|
| Explicit owner-cash PV | (1,565.9) |
| Terminal growth | 2.0% |
| Terminal revenue | 33,996.6 |
| Terminal EBIT margin | 7.43% |
| Terminal D&A | 9,690.0 |
| Terminal capex | 10,009.0 |
| Terminal WC investment | 80.0 |
| Terminal net reinvestment | 399.0 |
| Terminal reinvestment rate | 21.30% |
| Terminal RONIC, both methods | 9.39% |
| Terminal owner cash | 742.0 |
| Terminal-value PV | 4,092.7 |
| Excess assets | 8,662.6 |
| Equity value | 11,189.4 |
| **Per-share value** | **$35.53** |
| Per share, net borrowing zero | $28.11 |
| Per share with P10 ratios held | $64.27 |

# O4 Competitive squeeze

Capacity is delivered but annual revenue per MW falls from $14.0 million to $4.68 million. Long-term-contract share falls below 50% at P5; customer concentration and weak owner cash prevent O1, while P10 AI-cloud revenue does not exceed P5.

### Revenue and income schedule

| P | End date | Accepted MW | AI cloud | Avride | TripleTen | Revenue | EBIT margin | Interest | Tax | Net income |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 560 | 7,890.0 | 20.0 | 50.0 | 7,904.3 | 8.0% | 810.6 | 0.0 | (178.3) |
| 2 | 2028-11-11 | 1,030 | 12,460.0 | 50.0 | 60.0 | 12,482.0 | 10.0% | 1,381.4 | 0.0 | (133.2) |
| 3 | 2029-11-11 | 1,600 | 16,150.0 | 100.0 | 70.0 | 16,205.8 | 11.0% | 1,897.3 | 0.0 | (114.7) |
| 4 | 2030-11-11 | 2,300 | 19,750.0 | 175.0 | 80.0 | 19,865.0 | 12.0% | 2,252.3 | 33.9 | 97.6 |
| 5 | 2031-11-11 | 3,500 | 24,750.0 | 250.0 | 90.0 | 24,914.4 | 12.0% | 2,377.7 | 157.9 | 454.1 |
| 6 | 2032-11-11 | 4,000 | 25,100.0 | 325.0 | 100.0 | 25,346.3 | 12.0% | 2,377.7 | 171.3 | 492.6 |
| 7 | 2033-11-11 | 4,400 | 25,430.0 | 400.0 | 110.0 | 25,758.4 | 12.0% | 2,346.3 | 192.1 | 552.6 |
| 8 | 2034-11-11 | 4,700 | 24,840.0 | 475.0 | 120.0 | 25,257.0 | 12.0% | 2,283.6 | 192.8 | 554.4 |
| 9 | 2035-11-11 | 4,900 | 23,970.0 | 550.0 | 130.0 | 24,477.5 | 12.0% | 2,252.3 | 176.7 | 508.3 |
| 10 | 2036-11-11 | 5,000 | 23,900.0 | 625.0 | 140.0 | 24,492.3 | 12.0% | 2,252.3 | 177.2 | 509.6 |

### Owner cash and operating balance sheet

P1 bridge:

\[
-178.3+4{,}000-15{,}000-(-1{,}738.3)-0+7{,}742.4=-1{,}697.6
\]

| P | D&A | Capex | WC investment | End NWC | Net borrowing | Owner cash | End debt | End invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,000.0 | 15,000.0 | (1,738.3) | (7,500.0) | 7,742.4 | (1,697.6) | 21,252.7 | 24,448.9 | (1,551.8) |
| 2 | 6,500.0 | 13,000.0 | 500.0 | (7,000.0) | 5,851.7 | (1,281.5) | 27,104.5 | 31,448.9 | (1,070.9) |
| 3 | 8,500.0 | 11,000.0 | 1,000.0 | (6,000.0) | 2,925.9 | (688.8) | 30,030.3 | 34,948.9 | (526.2) |
| 4 | 10,000.0 | 10,000.0 | 2,000.0 | (4,000.0) | 1,671.9 | (230.5) | 31,702.2 | 36,948.9 | (161.0) |
| 5 | 11,000.0 | 9,000.0 | 2,000.0 | (2,000.0) | 0.0 | 454.1 | 31,702.2 | 36,948.9 | 289.9 |
| 6 | 11,000.0 | 8,500.0 | 2,000.0 | 0.0 | (418.0) | 574.6 | 31,284.3 | 36,448.9 | 335.4 |
| 7 | 10,500.0 | 8,500.0 | 1,000.0 | 1,000.0 | (836.0) | 716.6 | 30,448.3 | 35,448.9 | 382.3 |
| 8 | 10,000.0 | 8,500.0 | 1,000.0 | 2,000.0 | (418.0) | 636.5 | 30,030.3 | 34,948.9 | 310.4 |
| 9 | 9,500.0 | 8,500.0 | 1,000.0 | 3,000.0 | 0.0 | 508.3 | 30,030.3 | 34,948.9 | 226.6 |
| 10 | 9,000.0 | 8,500.0 | 1,000.0 | 4,000.0 | 418.0 | 427.6 | 30,448.3 | 35,448.9 | 174.3 |

Cumulative owner-cash margin is **−4.23% in P1–P5** and **2.28% in P6–P10**.

### Partition tests

| P | Delivered / scheduled | Refunds / RPO | Platform share | OCF24 | NB24 | Long-term contracts | P10 growth vs P5 | Class pass |
|---|---:|---:|---:|---:|---:|---:|---|---|
| 1 | 93.3% | 0% | 0.6% | −21.5% | 98.0% | 74% | Fail | — |
| 2 | 93.6% | 1% | 0.8% | −14.6% | 66.7% | 68% | Fail | — |
| 3 | 94.1% | 1% | 0.9% | −6.9% | 30.6% | 60% | Fail | — |
| 4 | 92.0% | 2% | 1.0% | −2.5% | 12.7% | 52% | Fail | — |
| 5 | 92.1% | 2% | 1.0% | 0.5% | 3.7% | 46% | Fail | **O4 residual** |
| 6 | 93.0% | 2% | 1.2% | 2.0% | −0.8% | 42% | Fail | O4 |
| 7 | 93.6% | 2% | 1.4% | 2.5% | −2.5% | 40% | Fail | O4 |
| 8 | 94.0% | 2% | 1.6% | 2.7% | −2.5% | 38% | Fail | O4 |
| 9 | 94.2% | 2% | 1.9% | 2.3% | −0.8% | 36% | Fail | O4 |
| 10 | 92.6% | 2% | 2.1% | 1.9% | 0.9% | 34% | Fail | O4 |

### Terminal and valuation

| Item | Amount |
|---|---:|
| Explicit owner-cash PV | (1,591.0) |
| Terminal growth | 0.0% |
| Terminal revenue | 24,492.3 |
| Terminal EBIT margin | 12.17% |
| Terminal D&A | 9,000.0 |
| Terminal capex | 9,000.0 |
| Terminal WC investment | 0.0 |
| Terminal net reinvestment | 0.0 |
| Terminal RONIC, both methods | 6.24% |
| Terminal owner cash | 517.6 |
| Terminal-value PV | 2,246.5 |
| Excess assets | 8,662.6 |
| Equity value | 9,318.1 |
| **Per-share value** | **$29.59** |
| Per share, net borrowing zero | $10.53 |
| Per share with P10 ratios held | $30.29 |

Terminal RONIC remains below `r`; no moat is invoked.

# O5 Financing break

The representative path assumes funding deteriorates during P1 and a qualifying coercive restructuring occurs at the end of P2. Common recovery is zero, a judgment supported by secured lenders, refund obligations, unfinished assets and the absence of evidence for residual common value.

The current facilities show both access and fragility: the July facility has a 1.15× DSCR and collateral over substantially all borrower assets, while the October facility has a 364-day maturity and a SOFR spread rising as high as 3.50%. ([July facility](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_6k.htm), lines 59–71; [October facility](https://www.sec.gov/Archives/edgar/data/1513845/000110465926117978/tm2628078d1_ex99-1.htm), lines 15–35.)

| Line | P1 | P2 |
|---|---:|---:|
| Revenue | 6,000.0 | 3,500.0 |
| EBIT margin | −10.0% | −20.0% |
| EBIT | (600.0) | (700.0) |
| Interest | 1,148.4 | 1,451.0 |
| Tax | 0.0 | 0.0 |
| Net income | (1,748.4) | (2,151.0) |
| D&A | 3,000.0 | 2,500.0 |
| Capex | 10,000.0 | 5,000.0 |
| WC investment/refunds | 2,500.0 | 3,000.0 |
| Net borrowing | 1,000.0 | 0.0 |
| **Owner cash** | **(10,248.4)** | **(7,651.0)** |

P1 bridge:

\[
-1{,}748.4+3{,}000-10{,}000-2{,}500-0+1{,}000=-10{,}248.4
\]

| P | No-distress test | Funding/refund ability | Assignment |
|---|---:|---|---|
| 1 | 1 | Temporary emergency funding remains | Provisional |
| 2 | 0 | Cannot fund/refund binding obligations; coercive restructuring | **O5** |
| 3–10 | 0 | Operating equity path has ceased | O5 |

| Valuation component | Amount |
|---|---:|
| PV of P1–P2 owner cash | (15,762.5) |
| Common recovery | 0.0 |
| Excess assets added | 8,662.6 |
| **Unfloored equity value** | **(7,099.9)** |
| Reported equity value after floor | 0.0 |
| **Per-share value** | **$0.00** |
| Per share, net borrowing zero | $0.00 |

# Financing, terminal and sensitivity judgments

## Financing

- O1, O2 and O4 use `L = 83.5961%` for every period.
- O3 uses 60%, reflecting reduced lending against delayed or unaccepted assets.
- O5 receives $1 billion in P1 and zero thereafter.
- Net borrowing each period equals the outcome’s lender share × `(capex − D&A + WC investment)`.
- Negative net investment repays debt.
- Existing maturities are refinanced at modeled rates in O1–O4; there is no separate maturity cash outflow because refinancing is net zero.
- Interest paths are:
  - O1/O2: 5.50% initially, rising to 6.50%;
  - O3: 7.00%–8.00%;
  - O4: 6.00%–7.50%;
  - O5: 8.50%–10.00%.
- These ranges bracket the existing effective note rates and SOFR-plus secured facilities. They are judgments, not lender commitments.
- The zero-borrowing sensitivity holds opening debt constant, charges interest on it, sets every new borrowing and repayment flow to zero, and makes owners fund all incremental investment.

## Terminal fade

O1 and O2 use 3.8% terminal growth, derived from CBO’s 1.8% 2027–2036 real-GDP growth and 2.0% long-run PCE inflation. ([CBO, 2026–2036 Outlook, “Growth of Real GDP” and “Overall Inflation”](https://www.cbo.gov/publication/62105), lines 219–246 and 275–277.)

O3 uses 2.0% because the delayed operator is assumed to grow only with inflation. O4 uses zero growth because revenue per MW and contract share have already declined.

P10 revenue growth is within about two percentage points of terminal growth in each path.

Research found no structural moat that supports excess returns beyond P10. Therefore:

- O1, O2 and O3 terminal RONIC are capped at `r`;
- O4 remains below `r`;
- terminal reinvestment equals `NOPAT × g/RONIC`;
- time-boxed contract economics are faded by the terminal year; and
- the pre-fade value separately shows the effect of improperly carrying P10 ratios into perpetuity.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Hurdle rate | 9.39% | All | Treasury 4.98% + Damodaran ERP 4.41% | Market-dependent but prescribed common rate |
| Shares | 314.955245m, constant | All | June shares, warrants, RSUs and August exchange shares | Later ATM, option and convertible dilution unresolved |
| Excess assets | $8,662.6m | All | Excess cash $7,042.1m + investments $1,620.5m | Liquidity commitments may limit distributability |
| Invested capital | $10,222.6m at June | All | Debt + common equity − excess assets | Operating-asset definition is derived |
| Baseline lender share | 83.5961% | O1/O2/O4 | Latest debt / invested capital | Very high because prepayments depress operating NWC |
| O3 lender share | 60% | O3 | Secured facility, DSCR and collateral; acceptance-conditioned contracts | Judgment; no lender has committed this percentage |
| Accepted-capacity schedule | 600 MW P1 to 5,400 MW P10 | All | 5 GW contracted power and >1 GW annual deployment statements | Contracted power is not the same as billable IT load |
| Owned revenue/MW | P1 $14–15m; fades by outcome | O1–O4 | Q2 deals >$20m ACV/MW, existing blended run rate lower | Contract mix, PUE and GPU density not disclosed |
| Partner revenue | $0.5bn to $21bn | O1 | Announced partner-owned model and initial arrangements | No named partner MW or commercial terms |
| EBIT margin | Outcome schedules above, after SBC | O1–O4 | Q2 AI-cloud 49.7% adjusted EBITDA versus group GAAP loss | D&A, pricing and utilization dominate |
| SBC | 8% of P1 revenue, fading to 2.5–3.0% | O1–O4 | H1 SBC $137.8m and unamortized awards $352.1m | Future grants unknown; no add-back |
| D&A | Scheduled from commissioned assets | O1–O4 | Five-year server/network life; $7.84bn assets not in use | Accounting life may exceed economic GPU life |
| Capex | $10–16bn P1, then outcome path | O1–O4 | $20–25bn FY2026 guide and Q2 $5.7bn | Cost/MW and refresh capex not separately disclosed |
| Working capital | Rolls from opening NWC of −$5,761.7m | O1–O4 | $5,975.2m deferred revenue and RPO recognition schedule | Refund timing and customer-specific balances absent |
| Other reinvestment | Zero | O1–O4 | Internal development is expensed; acquisitions not separately forecast | Future acquisitions would require model revision |
| Tax | 25.8% on positive pretax income; no loss benefit | All | H1 Note 10 | Jurisdictional mix and loss utilization uncertain |
| Interest | 5.5–8.0% survival paths | O1–O4 | Existing effective rates and SOFR-plus facilities | Refinancing spreads could differ materially |
| Terminal growth | 3.8%, 2.0%, 0% by outcome | O1–O4 | CBO real growth and inflation; outcome mechanism | Long-duration nominal growth is uncertain |
| Terminal RONIC | ≤9.39% | O1–O4 | No structural terminal moat in Research | Sharpest fade is O1 |
| O5 recovery | Zero common recovery | O5 | Secured assets, refunds and unfinished obligations | Creditor recovery data are unavailable |

All cited sources were retrieved or rechecked on November 11, 2026, approximately 11:16–11:31 CST. All forecasts and values are derived amounts or labeled judgments; they are not company guidance.

## Change log

Probabilities are unchanged. Values were previously deferred to this stage.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---|
| M1 — Partner/software cash flows pass O1, but terminal returns fade to `r` when the outcome-dependent advantage ends. | O1 | 18% → 18% | deferred → $130.28 |
| M2 — Accepted long-term commitments support scale, but capex, interest and refresh materially reduce equity cash. | O2 | 42% → 42% | deferred → $93.86 |
| M3 — P5 delivery failure destroys early cash despite later operational recovery. | O3 | 14% → 14% | deferred → $35.53 |
| M4 — Delivered capacity remains viable but earns weak owner returns as revenue/MW declines. | O4 | 18% → 18% | deferred → $29.59 |
| M5 — Pre-event funding losses exhaust excess assets and leave no supported common recovery. | O5 | 8% → 8% | deferred → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform scale | 18% | $130.28 |
| O2 | Contracted scale | 42% | $93.86 |
| O3 | Delivery drag | 14% | $35.53 |
| O4 | Competitive squeeze | 18% | $29.59 |
| O5 | Financing break | 8% | $0.00 |
| **Total / probability-weighted scenario value** |  | **100%** | **$73.17** |