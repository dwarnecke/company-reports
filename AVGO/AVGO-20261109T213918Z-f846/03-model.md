Constants — `r = 0.0486 + 0.0441 = 0.0927` (Treasury nominal 10-year par yield **4.86%**, observation **2026-11-06**, [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); Damodaran implied US ERP, trailing 12 months with adjusted payout, **4.41%**, observation **2026-11-01**, [NYU Stern, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **2026-11-09**; diluted shares **4,894.629865 million**; excess assets **$13,975 million**; `L = $59,419m debt / $145,134m latest reported invested capital = 0.409407857566`; schedules are **USD millions except percentages and per-share values**.

# Broadcom Inc. — Model

## Result

The probability-weighted scenario value is **$255.41 per AVGO share**. Outcome values range from **$421.97** for O1 Integrated Platform to **$6.17** for O10 Corporate Restructuring. These are representative-path scenario values, not statistical expectations, and no market quotation, reverse DCF, analyst estimate, price target, or desired result entered the assumptions.

All source pages were retrieved or checked on November 9, 2026, by approximately 4:26 p.m. CST. “Fact” denotes a reported amount, “derived” denotes a reproduced calculation, and “judgment” denotes an analytical selection. The calculations reproduce in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261109T213918Z-f846/workings/03-model-dcf.ps1>).

## Prominent model findings

- The financing rule mechanically conflicts with some Weigh-stage financing prose. Applying the required common `L` to positive net investment increases debt in O1–O4; for example, O1 debt rises from $59.419 billion to $87.325 billion. The earlier statement that O1 net debt would decline is therefore not reproduced. The outcome and its 30% probability are retained.
- The owner-cash margins now sit inside the ranges fixed by the Weigh stage. GAAP EBIT is solved from those central owner-cash margins after separately forecasting interest, tax, D&A, capex, working capital, and policy-required net borrowing.
- Terminal incremental returns calculated only from reported balance-sheet investment are unusually high. Broadcom expenses R&D and uses a primarily outsourced manufacturing model, so much of the investment supporting growth is already inside net income rather than capitalized. No unsupported “other reinvestment” charge was inserted to suppress those returns. Overall terminal NOPAT/invested-capital returns are also shown and are more interpretable.
- O9 uses a **$53 billion** P3 loss as a judgmental representative realization of the disclosed gross $72 billion two-instrument backstop bound after $19 billion of equipment or claim recovery. It is not a sourced expected loss.
- No probability changed, and every forecast maps to its intended partition cell.

## Evidence and common methodology

Broadcom’s latest filed quarter reported $29.591 billion revenue, 69% gross margin, $15.955 billion GAAP operating income, $778 million interest expense, $2.187 billion tax, and $13.088 billion common net income. Segment revenue was $20.839 billion semiconductor and $8.752 billion infrastructure software. Q3 segment operating income was $12.770 billion and $7.325 billion, respectively, before $4.140 billion of unallocated expenses. [Broadcom, fiscal Q3 2026 Form 10-Q, statements of operations and Note 9, pp. 3 and 19–20](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

The same filing reported $23.975 billion cash, $59.419 billion carrying debt, $99.690 billion equity, $13.707 billion receivables, $4.523 billion inventory, $4.000 billion payables, $3.144 billion PP&E, $26.325 billion intangibles, and $97.801 billion goodwill. [Broadcom Q3 2026 10-Q, balance sheet p. 2 and Notes 4 and 6](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

Latest reported invested capital is derived as:

\[
10{,}000+9{,}612+3{,}144+26{,}325+97{,}801-1{,}748
=145{,}134
\]

where operating cash is the research-stage $10 billion judgment, net working capital is:

\[
13{,}707+4{,}523+9{,}968-4{,}000-1{,}506-13{,}080
=9{,}612,
\]

and other net long-term operating assets are `8,705 − 10,453 = −1,748`.

The fiscal Q3 filing scheduled $2.008 billion of amortization for the remainder of FY2026, which ended before the valuation date. That amount is removed from modeled opening intangibles, producing $24.317 billion. The modeled annual amortization is $6.980 billion, $5.833 billion, $4.686 billion, and $3.479 billion in P1–P4; the disclosed $3.339 billion “thereafter” amount is allocated across P5–P10. [Broadcom Q3 2026 10-Q, Note 4, expected amortization table p. 12](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

### Owner-cash bridge

For O1–O9, every annual row uses:

\[
\text{common NI}+\text{D\&A}-\text{capex}
-\Delta\text{working capital}-\text{other reinvestment}
+\text{net borrowing}
=\text{owner cash}.
\]

SBC remains an expense inside EBIT and common net income and is never added back. Other identified reinvestment is zero because the available evidence does not support a separate amount without double counting R&D, inventory, contract assets, or capex.

Each period’s financing is:

\[
\text{net borrowing}
=L(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment}).
\]

Interest is charged on opening debt. Acquisitions, dividends, and repurchases are not separate forecast items; diluted shares remain fixed.

O10 is valued from its pre-event P1 owner receipt plus zero common recovery. Its P2 deficit is not treated as a compulsory contribution after common shareholders lose control. Current excess assets are added as required; no outcome’s operating forecast includes income on those excess assets.

## Assumption register

| ID | Assumption | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.27% throughout | All | Fact/derived from the two sources in the constants line; no beta or company premium |
| A2 | Terminal growth | 3.00% nominal | O1–O9 | Judgment below the 4.86% nominal Treasury rate; P10 revenue growth is within two percentage points of `g` |
| A3 | Real-software deflator | 2.00% annually | Partition tests | Judgment anchored to the FOMC’s longer-run 2% objective. [Federal Reserve, September 2026 FOMC statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260916a.htm) |
| A4 | Shares and excess assets | 4,894.629865m; $13,975m | All | Research-stage derived inputs from the Q3 cover page, EPS note, and balance sheet |
| A5 | Financing share | 40.9407857566% | O1–O9 and terminal years | Derived from $59,419m debt / $145,134m IC. Broadcom disclosed covenant compliance and a $7.5b revolver, but no outcome-specific lender evidence supports a different share. [Q3 10-Q, Note 6 and Liquidity](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) |
| A6 | Interest path | 5.0%, 5.0%, 5.1%, 5.2%, then 5.3% | O1–O9 | Judgment based on disclosed effective note rates broadly spanning 2.1%–5.8%, current interest expense, and refinancing maturities. [Q3 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) |
| A7 | Tax path | 16%, 16.5%, 17%, 18%, 19%, 20%, 20.5%, then 21% | O1–O9 | Judgment. Q3 GAAP rate was 14.32%; management’s Q4 non-GAAP indication was about 16%. Malaysian benefits expire in 2028 and Singapore benefits through November 2030. [2025 10-K, Income Taxes, pp. 35 and 81](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) |
| A8 | SBC inside EBIT | Revenue ratios 8.0% fading to 5.0% | All operating periods | Judgment based on 9.52% TTM, five-year history of 4.62%–11.85%, and $23.833b unrecognized FY2025 compensation cost. [2025 10-K, stock-compensation note](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm); [Q3 10-Q, stock-compensation table](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) |
| A9 | Capex | Outcome paths shown below; generally 1.0%–3.9% of revenue | All | Judgment based on FY2021–FY2025 ratios of 1.61%, 1.28%, 1.26%, 1.06%, and 0.98%, TTM 1.40%, and Q3 annualized 1.80%. AI paths allow substrate, optical, and internal-manufacturing expansion |
| A10 | Working capital | Closing NWC/revenue generally 5%–14% | All | Judgment based on opening 10.79% balance ratio and historical cash-flow investment of −0.61% to 12.37% of revenue. Factoring makes cash-flow history less comparable. [Q3 10-Q, Note 3 and working-capital discussion](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) |
| A11 | Depreciation | 20% of opening PP&E + 5% of current capex | All | Judgment calibrated to TTM depreciation and the Q3 annualized rate; uncertainty is high because the company does not provide a forward depreciation schedule |
| A12 | Gross margins | Outcome-specific, 45%–75% | All | Judgment anchored to 69% Q3 GAAP gross margin, historical mix, and lower-margin XPU/HBM/rack content. [Q3 10-Q, MD&A Gross Margin](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) |
| A13 | Owner-cash margins | Central selections inside the Weigh ranges | O1–O9 | Judgment; period values are embedded in the schedules and reproduce exactly except terminal extrapolation |
| A14 | AI revenue | Outcome-specific schedule | All | Management discussed about $115b FY2027 and $230b FY2028 AI revenue, but these are not adopted wholesale. Contracts and working silicon support the ramp; financing, supply, and multi-sourcing support lower paths. [Broadcom official Q3 webcast, CEO prepared remarks and Q&A](https://edge.media-server.com/mmc/p/xgg97b75) |
| A15 | Software revenue | Retention or erosion schedules | All | Current Q3 revenue was $8.752b; DOCOMO and FedEx support retained paths, while regulator and Nutanix evidence support erosion paths |
| A16 | O9 loss | $53,000m in P3 | O9 | Judgment: $72,000m gross two-backstop bound less $19,000m equipment/claim recovery. Actual timing, recovery, and whether both backstops remain additive are unresolved. [Broadcom Q3 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [October 26 8-K, Item 2.03](https://investors.broadcom.com/static-files/0ee4f6b7-4a23-4de0-8f3e-48f147ae30d3) |
| A17 | O10 common recovery | Zero | O10 | Judgment. The mechanism requires inability to pay after a $50b P2 loss; no evidence supports a positive common recovery |
| A18 | Terminal fade sensitivity | Hold all P5 operating, capex, NWC, tax, and owner-margin ratios through P10 | O1–O9 | Derived sensitivity; segment revenue paths remain unchanged |
| A19 | Post-balance-sheet treatment | No unreported Q4 cash is counted as future; $2.008b scheduled amortization is removed from opening intangibles | All | The valuation date follows the unfiled FY2026 close. Latest reported cash, NWC, and debt remain proxies, so actual FY2026 balances are a limitation |

## Period 1 construction and comparison

Fiscal Q4 2026 ended November 1, eight days before valuation. It is not counted as a future receipt. P1 therefore consists of substantially all FY2027 and the opening days of FY2028.

Common reference points are:

- Q4 revenue guidance annualized: `34,800 × 4 = 139,200`.
- Q3 annualized revenue: `29,591 × 4 = 118,364`.
- Derived FY2027 component target: `115,000 AI + 34,800 software run rate + 16,556 non-AI semiconductor run rate = 166,356`. This is derived, not management’s total-company guidance.
- Q3 adjusted GAAP operating margin excluding $115 million restructuring and other charges: `(15,955 + 115) / 29,591 = 54.31%`.
- Q3 annualized capex: `532 × 4 = 2,128`.
- Q3 annualized D&A: `[(6,047 − 4,005) + (484 − 313)] × 4 = 8,852`, using the Q2 cumulative amounts to isolate Q3. [Broadcom Q2 2026 10-Q, cash-flow statement p. 4](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000054/avgo-20260503.htm); [Q3 10-Q, cash-flow statement p. 4](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).
- Q3 GAAP tax rate: `2,187 / 15,275 = 14.32%`.
- Q4 guidance was $34.8 billion revenue and 66% non-GAAP operating income. [Broadcom, fiscal Q3 2026 release, “Fourth Quarter Fiscal Year 2026 Business Outlook”](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial).

Each cell below is the P1 forecast; the other columns are the required common references.

| Outcome / line | Forecast | Guidance | Q3 annualized run rate excluding identified operating one-offs | Management target or signed-contract evidence |
|---|---:|---:|---:|---|
| O1 Revenue | 172,000 | 139,200 | 118,364 | 166,356 derived component target; Google contract through 2031 and OpenAI deployment are unpriced |
| O1 EBIT margin | 41.73% GAAP | 66.00% non-GAAP | 54.31% GAAP | 66.00% non-GAAP Q4 indication |
| O1 Capex | 2,580 | — | 2,128 | No company P1 target |
| O1 D&A | 7,738 | — | 8,852 | 6,980 filed FY2027 amortization plus modeled depreciation |
| O1 Tax | 16.00% | 16.00% non-GAAP indication | 14.32% GAAP | 16.00% indication |
| O2 Revenue | 171,000 | 139,200 | 118,364 | 166,356 derived target |
| O2 EBIT margin | 38.13% GAAP | 66.00% non-GAAP | 54.31% GAAP | Same Q4 indication |
| O2 Capex | 2,565 | — | 2,128 | No target |
| O2 D&A | 7,737 | — | 8,852 | Filed amortization plus modeled depreciation |
| O2 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O3 Revenue | 142,000 | 139,200 | 118,364 | Below 166,356 because deployment is delayed |
| O3 EBIT margin | 31.64% GAAP | 66.00% non-GAAP | 54.31% GAAP | Delay absorbs fixed R&D and capacity costs |
| O3 Capex | 2,272 | — | 2,128 | No target |
| O3 D&A | 7,722 | — | 8,852 | Filed amortization plus modeled depreciation |
| O3 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O4 Revenue | 134,000 | 139,200 | 118,364 | Delayed AI and software erosion |
| O4 EBIT margin | 27.62% GAAP | 66.00% non-GAAP | 54.31% GAAP | Lower scale and software mix |
| O4 Capex | 2,010 | — | 2,128 | No target |
| O4 D&A | 7,709 | — | 8,852 | Filed amortization plus modeled depreciation |
| O4 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O5 Revenue | 172,000 | 139,200 | 118,364 | Initial platform ramp succeeds |
| O5 EBIT margin | 39.35% GAAP | 66.00% non-GAAP | 54.31% GAAP | High AI systems mix and working-capital investment |
| O5 Capex | 2,580 | — | 2,128 | No target |
| O5 D&A | 7,738 | — | 8,852 | Filed amortization plus modeled depreciation |
| O5 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O6 Revenue | 167,000 | 139,200 | 118,364 | Approximately the derived FY2027 component target |
| O6 EBIT margin | 36.75% GAAP | 66.00% non-GAAP | 54.31% GAAP | Early AI ramp, but software already eroding |
| O6 Capex | 2,338 | — | 2,128 | No target |
| O6 D&A | 7,726 | — | 8,852 | Filed amortization plus modeled depreciation |
| O6 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O7 Revenue | 134,000 | 139,200 | 118,364 | AI reset offsets retained software |
| O7 EBIT margin | 31.06% GAAP | 66.00% non-GAAP | 54.31% GAAP | Software cushions weak AI utilization |
| O7 Capex | 1,742 | — | 2,128 | No target; capacity reduced |
| O7 D&A | 7,696 | — | 8,852 | Filed amortization plus modeled depreciation |
| O7 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O8 Revenue | 120,000 | 139,200 | 118,364 | AI and software both disappoint |
| O8 EBIT margin | 23.05% GAAP | 66.00% non-GAAP | 54.31% GAAP | Underutilization and restructuring |
| O8 Capex | 1,440 | — | 2,128 | No target; curtailed investment |
| O8 D&A | 7,681 | — | 8,852 | Filed amortization plus modeled depreciation |
| O8 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O9 Revenue | 163,000 | 139,200 | 118,364 | Pre-default program ramp |
| O9 EBIT margin | 40.25% GAAP | 66.00% non-GAAP | 54.31% GAAP | Default does not occur until P3 |
| O9 Capex | 2,445 | — | 2,128 | No target |
| O9 D&A | 7,731 | — | 8,852 | Filed amortization plus modeled depreciation |
| O9 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |
| O10 Revenue | 110,000 | 139,200 | 118,364 | Severe operating deterioration before P2 restructuring |
| O10 EBIT margin | 20.00% GAAP | 66.00% non-GAAP | 54.31% GAAP | No comparable management target |
| O10 Capex | 1,100 | — | 2,128 | Investment curtailed |
| O10 D&A | 7,664 | — | 8,852 | Filed amortization plus modeled depreciation |
| O10 Tax | 16.00% | 16.00% non-GAAP | 14.32% GAAP | 16.00% indication |

The revenue forecasts above Q4 guidance in O1, O2, O5, O6, and O9 reflect that P1 is mostly FY2027 and management’s FY2027 AI statement was approximately twice FY2026 AI revenue. O3–O8 are below the component target because their mechanisms explicitly assume delay, later-generation loss, or reset. O10 is below both guidance and the target because restructuring requires severe deterioration.

The operating-margin comparisons mix management’s non-GAAP guidance with GAAP forecasts only because management did not provide a GAAP reconciliation. Forecast EBIT includes SBC and acquisition-intangible amortization. That explains much of the difference from 66%.

D&A is more than 10% below the Q3 annualized run rate in every outcome because the filed amortization schedule declines from the Q3 pace. The 16% P1 tax rate is more than 10% above the 14.32% Q3 GAAP rate because it adopts management’s indication and anticipates the global minimum-tax effect.

# Outcome schedules

The operating-cash balance remains $10 billion, goodwill $97.801 billion, and other net long-term operating assets negative $1.748 billion throughout O1–O9. “IC” includes those constants. “Loss” is the special financing or restructuring loss. SBC is already inside EBIT and NI.

## O1 Integrated Platform — $421.97 per share

Repeated Google, OpenAI, and Anthropic generations support the AI ramp; VMware passes both real-revenue tests. Owner-cash margins are 31%, 33%, 36%, 38%, 38%, 37%, 36%, 35%, 34%, and 34%.

Bridge for each row: `common NI + D&A − capex − ΔWC − other reinvestment (0) + net borrowing = owner cash`.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 118,000 | 18,000 | 36,000 | 172,000 | 118,680 | 71,784 | 2,971 | 0 | 11,010 | 57,803 |
| 2 / 2028-11-09 | 210,000 | 18,500 | 39,000 | 267,500 | 179,225 | 117,925 | 3,126 | 0 | 18,942 | 95,857 |
| 3 / 2029-11-09 | 270,000 | 19,000 | 42,000 | 331,000 | 218,460 | 152,543 | 3,457 | 0 | 25,345 | 123,741 |
| 4 / 2030-11-09 | 320,000 | 19,600 | 45,000 | 384,600 | 253,836 | 187,837 | 3,690 | 0 | 33,147 | 151,001 |
| 5 / 2031-11-09 | 355,000 | 20,200 | 48,000 | 423,200 | 283,544 | 207,299 | 3,939 | 0 | 38,638 | 164,722 |
| 6 / 2032-11-09 | 380,000 | 20,800 | 51,000 | 451,800 | 307,224 | 216,929 | 4,083 | 0 | 42,569 | 170,277 |
| 7 / 2033-11-09 | 400,000 | 21,400 | 54,000 | 475,400 | 328,026 | 222,844 | 4,197 | 0 | 44,823 | 173,824 |
| 8 / 2034-11-09 | 416,000 | 22,000 | 57,000 | 495,000 | 341,550 | 226,504 | 4,295 | 0 | 46,664 | 175,544 |
| 9 / 2035-11-09 | 428,000 | 22,700 | 60,000 | 510,700 | 357,490 | 228,542 | 4,380 | 0 | 47,074 | 177,088 |
| 10 / 2036-11-09 | 440,000 | 23,400 | 63,000 | 526,400 | 368,480 | 235,254 | 4,506 | 0 | 48,457 | 182,290 |

| P | SBC inside NI | D&A | Capex | ΔWC | Net borrowing | Owner cash | Closing NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,760 | 7,738 | 2,580 | 12,748 | 3,107 | 53,320 | 22,360 | 4,966 | 17,337 | 62,526 | 150,716 |
| 2 | 20,063 | 7,067 | 4,815 | 15,090 | 5,256 | 88,275 | 37,450 | 8,547 | 11,504 | 67,782 | 163,554 |
| 3 | 23,170 | 6,760 | 7,282 | 7,235 | 3,176 | 119,160 | 44,685 | 13,756 | 6,818 | 70,958 | 171,312 |
| 4 | 24,999 | 6,711 | 9,615 | 5,313 | 3,364 | 146,148 | 49,998 | 20,139 | 3,339 | 74,323 | 179,529 |
| 5 | 25,392 | 5,599 | 11,426 | 786 | 2,708 | 160,816 | 50,784 | 26,966 | 2,339 | 77,030 | 186,142 |
| 6 | 26,204 | 6,748 | 13,102 | −1,086 | 2,157 | 167,166 | 49,698 | 34,020 | 1,639 | 79,187 | 191,410 |
| 7 | 26,622 | 8,041 | 14,737 | −2,158 | 1,858 | 171,144 | 47,540 | 41,217 | 1,139 | 81,045 | 195,949 |
| 8 | 26,730 | 9,460 | 16,335 | −2,990 | 1,591 | 173,250 | 44,550 | 48,491 | 739 | 82,635 | 199,833 |
| 9 | 26,556 | 10,892 | 17,875 | −1,141 | 2,392 | 173,638 | 43,410 | 55,774 | 439 | 85,027 | 205,675 |
| 10 | 26,320 | 12,568 | 19,477 | −1,298 | 2,297 | 178,976 | 42,112 | 63,122 | 0 | 87,325 | 211,287 |

## O2 Silicon Platform — $295.26 per share

AI remains durable, but software falls below both real-revenue tests. The loss of high-margin software lowers terminal EBIT to 38.22%.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 118,000 | 18,000 | 35,000 | 171,000 | 116,280 | 65,206 | 2,971 | 0 | 9,958 | 52,278 |
| 2 / 2028-11-09 | 195,000 | 18,500 | 32,000 | 245,500 | 162,030 | 98,057 | 3,123 | 0 | 15,664 | 79,269 |
| 3 / 2029-11-09 | 250,000 | 19,000 | 29,000 | 298,000 | 193,700 | 121,120 | 3,385 | 0 | 20,015 | 97,721 |
| 4 / 2030-11-09 | 285,000 | 19,600 | 27,000 | 331,600 | 212,224 | 134,615 | 3,536 | 0 | 23,594 | 107,484 |
| 5 / 2031-11-09 | 310,000 | 20,200 | 26,000 | 356,200 | 227,968 | 142,214 | 3,654 | 0 | 26,326 | 112,233 |
| 6 / 2032-11-09 | 330,000 | 20,800 | 25,500 | 376,300 | 240,832 | 151,503 | 3,721 | 0 | 29,556 | 118,225 |
| 7 / 2033-11-09 | 345,000 | 21,400 | 25,000 | 391,400 | 250,496 | 153,070 | 3,779 | 0 | 30,605 | 118,686 |
| 8 / 2034-11-09 | 356,000 | 22,000 | 24,500 | 402,500 | 257,600 | 152,829 | 3,825 | 0 | 31,291 | 117,713 |
| 9 / 2035-11-09 | 364,000 | 22,700 | 24,000 | 410,700 | 262,848 | 157,163 | 3,862 | 0 | 32,193 | 121,108 |
| 10 / 2036-11-09 | 372,000 | 23,400 | 23,500 | 418,900 | 268,096 | 160,102 | 3,935 | 0 | 32,795 | 123,372 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,680 | 7,737 | 2,565 | 12,618 | 3,048 | 47,880 | 22,230 | 4,952 | 17,337 | 62,467 | 150,572 |
| 2 | 18,413 | 7,044 | 4,419 | 12,140 | 3,895 | 73,650 | 34,370 | 8,160 | 11,504 | 66,363 | 160,087 |
| 3 | 20,860 | 6,631 | 6,258 | 4,370 | 1,636 | 95,360 | 38,740 | 12,473 | 6,818 | 67,999 | 164,084 |
| 4 | 21,554 | 6,355 | 7,627 | 1,052 | 951 | 106,112 | 39,792 | 17,224 | 3,339 | 68,951 | 166,408 |
| 5 | 21,372 | 4,872 | 8,549 | −610 | 1,255 | 110,422 | 39,182 | 21,900 | 2,339 | 70,206 | 169,474 |
| 6 | 21,825 | 5,569 | 9,784 | −1,552 | 1,090 | 116,653 | 37,630 | 26,815 | 1,639 | 71,296 | 172,137 |
| 7 | 21,918 | 6,411 | 10,959 | −2,404 | 878 | 117,420 | 35,226 | 31,863 | 1,139 | 72,174 | 174,281 |
| 8 | 21,735 | 7,376 | 12,075 | −3,026 | 685 | 116,725 | 32,200 | 36,962 | 739 | 72,859 | 175,954 |
| 9 | 21,356 | 8,349 | 13,142 | −1,398 | 1,390 | 119,103 | 30,803 | 42,055 | 439 | 74,249 | 179,349 |
| 10 | 20,945 | 9,562 | 14,243 | −1,480 | 1,311 | 121,481 | 29,323 | 47,174 | 0 | 75,560 | 182,550 |

## O3 Delayed Integration — $367.49 per share

AI misses the P2 revenue and breadth test but ultimately becomes durable; software passes. The late ramp requires greater intermediate working capital and capacity.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 88,000 | 18,000 | 36,000 | 142,000 | 99,400 | 44,933 | 2,971 | 0 | 6,714 | 35,248 |
| 2 / 2028-11-09 | 135,000 | 18,500 | 39,000 | 192,500 | 130,900 | 69,808 | 3,011 | 0 | 11,021 | 55,775 |
| 3 / 2029-11-09 | 195,000 | 19,000 | 42,000 | 256,000 | 168,960 | 105,529 | 3,206 | 0 | 17,395 | 84,928 |
| 4 / 2030-11-09 | 250,000 | 19,600 | 45,000 | 314,600 | 207,636 | 140,410 | 3,470 | 0 | 24,649 | 112,292 |
| 5 / 2031-11-09 | 300,000 | 20,200 | 48,000 | 368,200 | 246,694 | 169,871 | 3,732 | 0 | 31,566 | 134,573 |
| 6 / 2032-11-09 | 335,000 | 20,800 | 51,000 | 406,800 | 276,624 | 187,493 | 3,942 | 0 | 36,710 | 146,841 |
| 7 / 2033-11-09 | 360,000 | 21,400 | 54,000 | 435,400 | 300,426 | 200,315 | 4,105 | 0 | 40,223 | 155,987 |
| 8 / 2034-11-09 | 377,000 | 22,000 | 57,000 | 456,000 | 314,640 | 204,100 | 4,238 | 0 | 41,971 | 157,891 |
| 9 / 2035-11-09 | 390,000 | 22,700 | 60,000 | 472,700 | 330,890 | 210,858 | 4,342 | 0 | 43,368 | 163,148 |
| 10 / 2036-11-09 | 402,000 | 23,400 | 63,000 | 488,400 | 341,880 | 217,281 | 4,432 | 0 | 44,698 | 168,151 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11,360 | 7,722 | 2,272 | 7,428 | 810 | 34,080 | 17,040 | 4,674 | 17,337 | 60,229 | 145,104 |
| 2 | 14,438 | 6,941 | 3,465 | 9,910 | 2,634 | 51,975 | 26,950 | 7,031 | 11,504 | 62,863 | 151,538 |
| 3 | 17,920 | 6,374 | 5,632 | 10,170 | 3,860 | 79,360 | 37,120 | 10,975 | 6,818 | 66,723 | 160,966 |
| 4 | 20,449 | 6,083 | 8,180 | 6,924 | 3,693 | 106,964 | 44,044 | 16,551 | 3,339 | 70,416 | 169,987 |
| 5 | 22,092 | 4,844 | 10,678 | 3,822 | 3,953 | 128,870 | 47,866 | 23,384 | 2,339 | 74,369 | 179,642 |
| 6 | 23,594 | 6,007 | 12,611 | 950 | 3,092 | 142,380 | 48,816 | 30,688 | 1,639 | 77,461 | 187,196 |
| 7 | 24,382 | 7,356 | 14,368 | −922 | 2,493 | 152,390 | 47,894 | 38,200 | 1,139 | 79,955 | 193,286 |
| 8 | 24,624 | 8,838 | 15,960 | −2,294 | 1,977 | 155,040 | 45,600 | 45,722 | 739 | 81,932 | 198,114 |
| 9 | 24,580 | 10,319 | 17,490 | −3,057 | 1,684 | 160,718 | 42,543 | 53,193 | 439 | 83,616 | 202,228 |
| 10 | 24,420 | 12,030 | 19,048 | −3,471 | 1,452 | 166,056 | 39,072 | 60,650 | 0 | 85,068 | 205,775 |

## O4 Delayed Silicon — $248.31 per share

Both the initial AI test and software test fail, but AI later establishes a durable platform.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 82,000 | 18,000 | 34,000 | 134,000 | 91,120 | 37,011 | 2,971 | 0 | 5,446 | 28,594 |
| 2 / 2028-11-09 | 130,000 | 18,500 | 31,000 | 179,500 | 118,470 | 57,645 | 2,987 | 0 | 9,019 | 45,639 |
| 3 / 2029-11-09 | 180,000 | 19,000 | 28,000 | 227,000 | 145,280 | 84,057 | 3,137 | 0 | 13,756 | 67,164 |
| 4 / 2030-11-09 | 225,000 | 19,600 | 26,000 | 270,600 | 170,478 | 108,619 | 3,328 | 0 | 18,952 | 86,339 |
| 5 / 2031-11-09 | 260,000 | 20,200 | 24,000 | 304,200 | 191,646 | 123,592 | 3,482 | 0 | 22,821 | 97,289 |
| 6 / 2032-11-09 | 285,000 | 20,800 | 23,000 | 328,800 | 207,144 | 133,941 | 3,592 | 0 | 26,070 | 104,279 |
| 7 / 2033-11-09 | 300,000 | 21,400 | 22,000 | 343,400 | 216,342 | 135,289 | 3,679 | 0 | 26,980 | 104,630 |
| 8 / 2034-11-09 | 310,000 | 22,000 | 21,500 | 353,500 | 222,705 | 139,532 | 3,738 | 0 | 28,517 | 107,277 |
| 9 / 2035-11-09 | 318,000 | 22,700 | 21,000 | 361,700 | 227,871 | 137,875 | 3,783 | 0 | 28,159 | 105,932 |
| 10 / 2036-11-09 | 326,000 | 23,400 | 20,500 | 369,900 | 233,037 | 140,681 | 3,821 | 0 | 28,741 | 108,120 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,720 | 7,709 | 2,010 | 6,468 | 315 | 28,140 | 16,080 | 4,425 | 17,337 | 59,734 | 143,895 |
| 2 | 13,463 | 6,871 | 3,052 | 8,153 | 1,774 | 43,080 | 24,233 | 6,439 | 11,504 | 61,508 | 148,228 |
| 3 | 15,890 | 6,212 | 4,767 | 7,548 | 2,498 | 63,560 | 31,780 | 9,680 | 6,818 | 64,006 | 154,331 |
| 4 | 17,589 | 5,740 | 6,494 | 3,398 | 1,700 | 83,886 | 35,178 | 13,913 | 3,339 | 65,706 | 158,483 |
| 5 | 18,252 | 4,178 | 7,909 | 1,326 | 2,070 | 94,302 | 36,504 | 18,644 | 2,339 | 67,777 | 163,540 |
| 6 | 19,070 | 4,889 | 9,206 | −336 | 1,630 | 101,928 | 36,168 | 23,662 | 1,639 | 69,407 | 167,522 |
| 7 | 19,230 | 5,747 | 10,302 | −1,828 | 1,116 | 103,020 | 34,340 | 28,716 | 1,139 | 70,523 | 170,248 |
| 8 | 19,089 | 6,709 | 11,312 | −2,525 | 851 | 106,050 | 31,815 | 33,719 | 739 | 71,374 | 172,326 |
| 9 | 18,808 | 7,659 | 12,298 | −2,879 | 721 | 104,893 | 28,936 | 38,658 | 439 | 72,094 | 174,086 |
| 10 | 18,495 | 8,836 | 13,316 | −3,043 | 588 | 107,271 | 25,893 | 43,577 | 0 | 72,683 | 175,523 |

## O5 Transient Platform — $224.62 per share

The P2 platform test passes, but AI revenue peaks in P4 and later generations diversify away. Software remains above both real-revenue thresholds.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 118,000 | 18,000 | 36,000 | 172,000 | 118,680 | 67,688 | 2,971 | 0 | 10,355 | 54,363 |
| 2 / 2028-11-09 | 200,000 | 18,500 | 39,000 | 257,500 | 172,525 | 109,778 | 3,126 | 0 | 17,598 | 89,054 |
| 3 / 2029-11-09 | 250,000 | 19,000 | 42,000 | 311,000 | 205,260 | 135,143 | 3,424 | 0 | 22,392 | 109,327 |
| 4 / 2030-11-09 | 270,000 | 19,600 | 45,000 | 334,600 | 220,836 | 148,844 | 3,621 | 0 | 26,140 | 119,083 |
| 5 / 2031-11-09 | 245,000 | 20,200 | 48,000 | 313,200 | 209,844 | 132,913 | 3,763 | 0 | 24,539 | 104,612 |
| 6 / 2032-11-09 | 215,000 | 20,800 | 51,000 | 286,800 | 195,024 | 114,984 | 3,694 | 0 | 22,258 | 89,032 |
| 7 / 2033-11-09 | 185,000 | 21,400 | 54,000 | 260,400 | 179,676 | 101,281 | 3,593 | 0 | 20,026 | 77,662 |
| 8 / 2034-11-09 | 170,000 | 22,000 | 57,000 | 249,000 | 174,300 | 95,330 | 3,480 | 0 | 19,289 | 72,562 |
| 9 / 2035-11-09 | 176,000 | 22,700 | 60,000 | 258,700 | 181,090 | 100,724 | 3,402 | 0 | 20,438 | 76,884 |
| 10 / 2036-11-09 | 181,000 | 23,400 | 63,000 | 267,400 | 187,180 | 104,920 | 3,375 | 0 | 21,324 | 80,220 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,760 | 7,738 | 2,580 | 12,748 | 3,107 | 49,880 | 22,360 | 4,966 | 17,337 | 62,526 | 150,716 |
| 2 | 19,313 | 7,058 | 4,635 | 13,690 | 4,613 | 82,400 | 36,050 | 8,376 | 11,504 | 67,139 | 161,983 |
| 3 | 21,770 | 6,703 | 6,842 | 5,935 | 2,487 | 105,740 | 41,985 | 13,201 | 6,818 | 69,626 | 168,057 |
| 4 | 21,749 | 6,537 | 8,365 | 1,513 | 1,368 | 117,110 | 43,498 | 18,507 | 3,339 | 70,994 | 171,397 |
| 5 | 18,792 | 5,093 | 7,830 | −5,914 | −1,301 | 106,488 | 37,584 | 22,244 | 2,339 | 69,693 | 168,220 |
| 6 | 16,634 | 5,493 | 6,883 | −6,036 | −1,902 | 91,776 | 31,548 | 24,335 | 1,639 | 67,791 | 163,575 |
| 7 | 14,582 | 5,666 | 5,989 | −5,508 | −2,123 | 80,724 | 26,040 | 25,157 | 1,139 | 65,668 | 158,389 |
| 8 | 13,446 | 5,718 | 5,727 | −3,630 | −1,482 | 74,700 | 22,410 | 25,567 | 739 | 64,186 | 154,769 |
| 9 | 13,452 | 5,724 | 6,209 | −1,714 | −503 | 77,610 | 20,696 | 26,352 | 439 | 63,682 | 153,540 |
| 10 | 13,370 | 6,044 | 6,685 | −641 | 0 | 80,220 | 20,055 | 27,432 | 0 | 63,683 | 153,540 |

## O6 Concentration Fade — $119.86 per share

Both time-boxed AI qualification and VMware captivity erode. Working-capital release and debt repayment cushion—but do not reverse—the operating decline.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 115,000 | 18,000 | 34,000 | 167,000 | 113,560 | 61,367 | 2,971 | 0 | 9,343 | 49,053 |
| 2 / 2028-11-09 | 170,000 | 18,500 | 31,000 | 219,500 | 144,870 | 86,062 | 3,108 | 0 | 13,687 | 69,266 |
| 3 / 2029-11-09 | 210,000 | 19,000 | 28,000 | 257,000 | 167,050 | 88,071 | 3,291 | 0 | 14,413 | 70,367 |
| 4 / 2030-11-09 | 230,000 | 19,600 | 26,000 | 275,600 | 176,384 | 87,420 | 3,391 | 0 | 15,125 | 68,904 |
| 5 / 2031-11-09 | 205,000 | 20,200 | 24,000 | 249,200 | 156,996 | 74,074 | 3,456 | 0 | 13,417 | 57,200 |
| 6 / 2032-11-09 | 175,000 | 20,800 | 23,000 | 218,800 | 135,656 | 62,215 | 3,361 | 0 | 11,771 | 47,083 |
| 7 / 2033-11-09 | 145,000 | 21,400 | 22,000 | 188,400 | 116,808 | 51,229 | 3,241 | 0 | 9,837 | 38,150 |
| 8 / 2034-11-09 | 120,000 | 22,000 | 21,000 | 163,000 | 101,060 | 44,847 | 3,120 | 0 | 8,763 | 32,964 |
| 9 / 2035-11-09 | 118,000 | 22,700 | 20,000 | 160,700 | 99,634 | 45,935 | 3,014 | 0 | 9,013 | 33,907 |
| 10 / 2036-11-09 | 120,000 | 23,400 | 19,000 | 162,400 | 100,688 | 47,265 | 2,961 | 0 | 9,304 | 35,000 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,360 | 7,726 | 2,338 | 12,098 | 2,747 | 45,090 | 21,710 | 4,736 | 17,337 | 62,166 | 149,836 |
| 2 | 16,463 | 6,967 | 3,732 | 9,020 | 2,368 | 65,850 | 30,730 | 7,334 | 11,504 | 64,535 | 155,621 |
| 3 | 17,990 | 6,423 | 5,397 | 2,680 | 677 | 69,390 | 33,410 | 10,994 | 6,818 | 65,212 | 157,275 |
| 4 | 17,914 | 5,995 | 6,339 | −338 | 2 | 68,900 | 33,072 | 14,817 | 3,339 | 65,214 | 157,281 |
| 5 | 14,952 | 4,238 | 5,482 | −5,660 | −1,808 | 59,808 | 27,412 | 17,062 | 2,339 | 63,407 | 152,866 |
| 6 | 12,690 | 4,331 | 4,376 | −5,532 | −2,247 | 50,324 | 21,880 | 17,807 | 1,639 | 61,160 | 147,379 |
| 7 | 10,550 | 4,240 | 3,580 | −4,924 | −2,286 | 41,448 | 16,956 | 17,646 | 1,139 | 58,874 | 141,794 |
| 8 | 8,802 | 4,084 | 3,097 | −3,916 | −2,007 | 35,860 | 13,040 | 17,059 | 739 | 56,866 | 136,891 |
| 9 | 8,356 | 3,873 | 3,214 | −1,791 | −1,003 | 35,354 | 11,249 | 16,701 | 439 | 55,864 | 134,442 |
| 10 | 8,120 | 3,950 | 3,410 | −693 | −504 | 35,728 | 10,556 | 16,600 | 0 | 55,359 | 133,209 |

## O7 Software Ballast — $127.64 per share

AI fails both platform tests without default, while VMware and other infrastructure software retain real revenue and ownership.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 80,000 | 18,000 | 36,000 | 134,000 | 95,140 | 41,618 | 2,971 | 0 | 6,184 | 32,464 |
| 2 / 2028-11-09 | 120,000 | 18,500 | 39,000 | 177,500 | 127,800 | 63,896 | 2,981 | 0 | 10,051 | 50,863 |
| 3 / 2029-11-09 | 110,000 | 19,000 | 42,000 | 171,000 | 124,830 | 63,559 | 3,082 | 0 | 10,281 | 50,196 |
| 4 / 2030-11-09 | 100,000 | 19,600 | 45,000 | 164,600 | 121,804 | 65,992 | 3,041 | 0 | 11,331 | 51,620 |
| 5 / 2031-11-09 | 90,000 | 20,200 | 48,000 | 158,200 | 118,650 | 65,859 | 3,001 | 0 | 11,943 | 50,915 |
| 6 / 2032-11-09 | 82,000 | 20,800 | 51,000 | 153,800 | 115,350 | 61,272 | 2,953 | 0 | 11,664 | 46,655 |
| 7 / 2033-11-09 | 76,000 | 21,400 | 54,000 | 151,400 | 113,550 | 59,027 | 2,916 | 0 | 11,503 | 44,608 |
| 8 / 2034-11-09 | 72,000 | 22,000 | 57,000 | 151,000 | 113,250 | 59,389 | 2,886 | 0 | 11,866 | 44,637 |
| 9 / 2035-11-09 | 73,000 | 22,700 | 60,000 | 155,700 | 116,775 | 60,131 | 2,861 | 0 | 12,027 | 45,243 |
| 10 / 2036-11-09 | 75,000 | 23,400 | 63,000 | 161,400 | 121,050 | 62,206 | 2,865 | 0 | 12,462 | 46,879 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,720 | 7,696 | 1,742 | 6,468 | 210 | 32,160 | 16,080 | 4,170 | 17,337 | 59,629 | 143,640 |
| 2 | 13,313 | 6,800 | 2,663 | 6,108 | 806 | 49,700 | 22,188 | 5,865 | 11,504 | 60,436 | 145,610 |
| 3 | 11,970 | 6,004 | 2,907 | −1,668 | −1,951 | 53,010 | 20,520 | 7,454 | 6,818 | 58,485 | 140,845 |
| 4 | 10,699 | 5,118 | 2,963 | −2,414 | −1,871 | 54,318 | 18,106 | 8,778 | 3,339 | 56,615 | 136,276 |
| 5 | 9,492 | 2,906 | 3,006 | −2,286 | −895 | 52,206 | 15,820 | 9,878 | 2,339 | 55,720 | 134,090 |
| 6 | 8,920 | 2,829 | 3,076 | −1,978 | −709 | 47,678 | 13,842 | 10,824 | 1,639 | 55,011 | 132,358 |
| 7 | 8,478 | 2,824 | 3,179 | −1,730 | −563 | 45,420 | 12,112 | 11,680 | 1,139 | 54,448 | 130,984 |
| 8 | 8,154 | 2,902 | 3,322 | −1,542 | −459 | 45,300 | 10,570 | 12,500 | 739 | 53,989 | 129,862 |
| 9 | 8,096 | 2,979 | 3,581 | −450 | 62 | 45,153 | 10,121 | 13,402 | 439 | 54,051 | 130,014 |
| 10 | 8,070 | 3,313 | 3,874 | −437 | 51 | 46,806 | 9,684 | 14,401 | 0 | 54,102 | 130,138 |

## O8 Dual Erosion — $61.66 per share

AI and software both fail without qualifying default or Broadcom restructuring. Revenue stabilizes before the terminal year instead of assuming perpetual decline.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 70,000 | 17,000 | 33,000 | 120,000 | 81,600 | 27,664 | 2,971 | 0 | 3,951 | 20,742 |
| 2 / 2028-11-09 | 100,000 | 17,500 | 30,000 | 147,500 | 98,825 | 41,372 | 2,941 | 0 | 6,341 | 32,090 |
| 3 / 2029-11-09 | 85,000 | 18,000 | 27,000 | 130,000 | 85,800 | 32,314 | 2,987 | 0 | 4,986 | 24,341 |
| 4 / 2030-11-09 | 70,000 | 18,500 | 25,000 | 113,500 | 73,775 | 31,465 | 2,892 | 0 | 5,143 | 23,429 |
| 5 / 2031-11-09 | 58,000 | 19,000 | 23,000 | 100,000 | 64,000 | 31,506 | 2,808 | 0 | 5,453 | 23,245 |
| 6 / 2032-11-09 | 50,000 | 19,500 | 22,000 | 91,500 | 57,645 | 28,617 | 2,743 | 0 | 5,175 | 20,699 |
| 7 / 2033-11-09 | 46,000 | 20,000 | 21,000 | 87,000 | 54,810 | 26,728 | 2,697 | 0 | 4,926 | 19,105 |
| 8 / 2034-11-09 | 44,000 | 20,700 | 20,000 | 84,700 | 53,361 | 26,416 | 2,664 | 0 | 4,988 | 18,764 |
| 9 / 2035-11-09 | 45,000 | 21,400 | 19,000 | 85,400 | 53,802 | 27,176 | 2,638 | 0 | 5,153 | 19,385 |
| 10 / 2036-11-09 | 47,000 | 22,100 | 18,500 | 87,600 | 55,188 | 27,813 | 2,628 | 0 | 5,289 | 19,896 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,600 | 7,681 | 1,440 | 4,788 | −595 | 21,600 | 14,400 | 3,883 | 17,337 | 58,824 | 141,673 |
| 2 | 11,063 | 6,713 | 2,065 | 4,038 | −250 | 32,450 | 18,438 | 5,068 | 11,504 | 58,574 | 141,063 |
| 3 | 9,100 | 5,804 | 2,080 | −3,488 | −2,952 | 28,600 | 14,950 | 6,031 | 6,818 | 55,622 | 133,852 |
| 4 | 7,378 | 4,782 | 1,930 | −3,600 | −2,642 | 27,240 | 11,350 | 6,658 | 3,339 | 52,980 | 127,400 |
| 5 | 6,000 | 2,422 | 1,800 | −2,350 | −1,217 | 25,000 | 9,000 | 7,036 | 2,339 | 51,764 | 124,428 |
| 6 | 5,307 | 2,194 | 1,739 | −1,680 | −874 | 21,960 | 7,320 | 7,280 | 1,639 | 50,890 | 122,292 |
| 7 | 4,872 | 2,043 | 1,740 | −1,230 | −628 | 20,010 | 6,090 | 7,477 | 1,139 | 50,262 | 120,759 |
| 8 | 4,574 | 1,984 | 1,779 | −1,008 | −497 | 19,481 | 5,082 | 7,672 | 739 | 49,765 | 119,546 |
| 9 | 4,441 | 1,928 | 1,879 | −385 | −178 | 19,642 | 4,697 | 7,922 | 439 | 49,587 | 119,111 |
| 10 | 4,380 | 2,124 | 2,015 | −317 | −175 | 20,148 | 4,380 | 8,252 | 0 | 49,413 | 118,685 |

## O9 Financing Loss — $138.71 per share

The P2 AI test initially passes. A qualifying customer/SPV default occurs in P3 and causes a $53 billion loss, but working-capital release and remaining operations keep Broadcom solvent.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT before loss | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 110,000 | 18,000 | 35,000 | 163,000 | 110,840 | 65,609 | 2,971 | 0 | 10,022 | 52,616 |
| 2 / 2028-11-09 | 165,000 | 18,500 | 37,000 | 220,500 | 143,325 | 89,666 | 3,100 | 0 | 14,283 | 72,282 |
| 3 / 2029-11-09 | 90,000 | 19,000 | 39,000 | 148,000 | 74,000 | 50,720 | 3,301 | 53,000 | 0 | −5,580 |
| 4 / 2030-11-09 | 80,000 | 19,600 | 41,000 | 140,600 | 84,360 | 33,446 | 2,951 | 0 | 5,489 | 25,006 |
| 5 / 2031-11-09 | 85,000 | 20,200 | 43,000 | 148,200 | 93,366 | 46,426 | 2,893 | 0 | 8,271 | 35,262 |
| 6 / 2032-11-09 | 95,000 | 20,800 | 45,000 | 160,800 | 104,520 | 55,403 | 2,882 | 0 | 10,504 | 42,017 |
| 7 / 2033-11-09 | 105,000 | 21,400 | 47,000 | 173,400 | 114,444 | 62,263 | 2,890 | 0 | 12,172 | 47,202 |
| 8 / 2034-11-09 | 115,000 | 22,000 | 49,000 | 186,000 | 124,620 | 69,446 | 2,904 | 0 | 13,974 | 52,568 |
| 9 / 2035-11-09 | 125,000 | 22,700 | 51,000 | 198,700 | 135,116 | 74,091 | 2,922 | 0 | 14,946 | 56,224 |
| 10 / 2036-11-09 | 132,000 | 23,400 | 53,000 | 208,400 | 141,712 | 77,300 | 2,943 | 0 | 15,615 | 58,742 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,040 | 7,731 | 2,445 | 11,578 | 2,576 | 48,900 | 21,190 | 4,838 | 17,337 | 61,995 | 149,418 |
| 2 | 16,538 | 6,999 | 3,969 | 9,680 | 2,723 | 68,355 | 30,870 | 7,641 | 11,504 | 64,718 | 156,068 |
| 3 | 10,360 | 6,362 | 2,960 | −16,070 | −7,972 | 5,920 | 14,800 | 8,925 | 6,818 | 56,745 | 136,596 |
| 4 | 9,139 | 5,376 | 2,250 | −2,146 | −2,159 | 28,120 | 12,654 | 9,277 | 3,339 | 54,587 | 131,323 |
| 5 | 8,892 | 2,981 | 2,519 | −57 | −212 | 35,568 | 12,597 | 9,815 | 2,339 | 54,374 | 130,804 |
| 6 | 9,326 | 2,808 | 2,894 | 267 | 145 | 41,808 | 12,864 | 10,602 | 1,639 | 54,519 | 131,158 |
| 7 | 9,710 | 2,785 | 3,295 | 141 | 266 | 46,818 | 13,005 | 11,611 | 1,139 | 54,785 | 131,808 |
| 8 | 10,044 | 2,908 | 3,720 | 15 | 338 | 52,080 | 13,020 | 12,823 | 739 | 55,124 | 132,635 |
| 9 | 10,332 | 3,073 | 4,173 | −105 | 407 | 55,636 | 12,916 | 14,222 | 439 | 55,531 | 133,630 |
| 10 | 10,420 | 3,513 | 4,585 | −412 | 270 | 58,352 | 12,504 | 15,733 | 0 | 55,802 | 134,290 |

## O10 Corporate Restructuring — $6.17 per share

A $50 billion P2 loss and operating deterioration cause a qualifying restructuring. P1 owner cash is valued; the P2 common distribution and common recovery are zero. P3–P10 statements are zero after control passes to the restructuring process.

| P / end | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Loss | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 60,000 | 17,000 | 33,000 | 110,000 | 66,000 | 22,000 | 2,971 | 0 | 3,045 | 15,984 |
| 2 / 2028-11-09 | 50,000 | 16,000 | 28,000 | 94,000 | 42,300 | −18,800 | 2,910 | 50,000 | 0 | −71,710 |
| 3 / 2029-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 / 2030-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 / 2031-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 / 2032-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 / 2033-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 / 2034-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 / 2035-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 / 2036-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

| P | SBC | D&A | Capex | ΔWC | Net borrowing | Accounting owner cash | NWC | PP&E | Intangibles | Debt | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,800 | 7,664 | 1,100 | 3,588 | −1,218 | 17,742 | 13,200 | 3,560 | 17,337 | 58,201 | 140,150 |
| 2 | 7,050 | 6,569 | 470 | −8,500 | −5,977 | −63,088 | 4,700 | 3,295 | 11,504 | 52,224 | 125,552 |
| 3–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

The $63.088 billion P2 accounting deficit is not imposed on common shareholders after the restructuring trigger. Common recovery is zero as a labeled judgment. The equity floor does not bind because P1 receipts plus mandated excess assets remain positive.

# Partition-rule tests

The O10 and O9 flags below are stated for P1–P10. Once a priority event occurs, subsequent flags remain one. Real software values use a 2% annual deflator.

| ID | O10 flags | O9 flags | P2 AI | P2 customers | P2 next-gen | P2 pass | P9/P10 shipping customers | P10 next-gen | P10 AI / P2–P5 peak | AI durable | P5/P10 real software | Software pass | Assigned |
|---|---|---|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---|
| O1 | 0000000000 | 0000000000 | 210,000 | 4 | 3 | 1 | 4 / 4 | 2 | 123.94% | 1 | 43,475 / 51,682 | 1 | O1 |
| O2 | 0000000000 | 0000000000 | 195,000 | 4 | 3 | 1 | 4 / 4 | 2 | 120.00% | 1 | 23,549 / 19,278 | 0 | O2 |
| O3 | 0000000000 | 0000000000 | 135,000 | 3 | 2 | 0 | 3 / 3 | 2 | 134.00% | 1 | 43,475 / 51,682 | 1 | O3 |
| O4 | 0000000000 | 0000000000 | 130,000 | 3 | 2 | 0 | 3 / 3 | 2 | 125.38% | 1 | 21,738 / 16,817 | 0 | O4 |
| O5 | 0000000000 | 0000000000 | 200,000 | 4 | 3 | 1 | 2 / 2 | 1 | 67.04% | 0 | 43,475 / 51,682 | 1 | O5 |
| O6 | 0000000000 | 0000000000 | 170,000 | 4 | 3 | 1 | 2 / 2 | 1 | 52.17% | 0 | 21,738 / 15,587 | 0 | O6 |
| O7 | 0000000000 | 0000000000 | 120,000 | 3 | 2 | 0 | 2 / 2 | 1 | 62.50% | 0 | 43,475 / 51,682 | 1 | O7 |
| O8 | 0000000000 | 0000000000 | 100,000 | 2 | 1 | 0 | 1 / 1 | 0 | 47.00% | 0 | 20,832 / 15,176 | 0 | O8 |
| O9 | 0000000000 | 0011111111 | 165,000 | 4 | 3 | 1 | 2 / 2 | 1 | 80.00% | 0 | 38,946 / 43,478 | 1 | O9 by P3 priority |
| O10 | 0111111111 | 0000000000 | 50,000 | 2 | 1 | 0 | 0 / 0 | 0 | 0.00% | 0 | 0 / 0 | 0 | O10 by P2 priority |

Every O1–O8 forecast maps to its intended Boolean cell. O9 and O10 are selected by their priority conditions before the operating tests, so their other test values do not create overlap.

# Terminal economics

Terminal owner cash is period-11 cash flow, discounted through P10:

\[
TV_{10}=\frac{OCF_{11}}{r-g}.
\]

The structural moat supporting returns above `r` is the research-stage **protected-IP portfolio**: approximately 19,000 issued patents, software copyrights, source code, and trade secrets, with portfolio expirations extending through 2044. Product-specific qualification is not treated as structural and ends at rebid, redesign, or substitution. VMware switching costs support only the software-pass paths and are not used to justify O2, O4, O6, or O8 terminal returns.

| ID | Terminal revenue | EBIT margin | D&A | Capex | ΔWC | Net investment | Net borrowing | Owner cash | Terminal value | Reinvestment rate | `g / reinvestment` | Balance-sheet incremental return | Overall NOPAT / IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 542,192 | 44.69% | 13,627 | 20,061 | 1,263 | 7,697 | 3,151 | 183,224 | 2,922,229 | 4.02% | 74.61% | 72.44% | 87.42% |
| O2 | 431,467 | 38.22% | 10,168 | 14,670 | 880 | 5,381 | 2,203 | 123,933 | 1,976,602 | 4.13% | 72.63% | 70.51% | 69.32% |
| O3 | 503,052 | 44.49% | 13,111 | 19,619 | 1,172 | 7,680 | 3,144 | 168,703 | 2,690,645 | 4.34% | 69.06% | 67.05% | 82.83% |
| O4 | 380,997 | 38.03% | 9,401 | 13,716 | 777 | 5,091 | 2,084 | 108,422 | 1,729,221 | 4.45% | 67.45% | 65.49% | 63.38% |
| O5 | 275,422 | 39.24% | 5,831 | 6,886 | 602 | 1,657 | 678 | 81,729 | 1,303,485 | 1.94% | 154.61% | 150.11% | 55.01% |
| O6 | 167,272 | 29.10% | 3,496 | 3,513 | 317 | 334 | 137 | 35,944 | 573,277 | 0.87% | 345.76% | 335.69% | 28.80% |
| O7 | 166,242 | 38.54% | 3,080 | 3,990 | 291 | 1,201 | 492 | 47,642 | 759,846 | 2.37% | 126.48% | 122.80% | 38.54% |
| O8 | 90,228 | 31.75% | 1,754 | 2,075 | 131 | 453 | 185 | 20,295 | 323,691 | 2.00% | 150.04% | 145.67% | 19.00% |
| O9 | 214,652 | 37.09% | 3,383 | 4,722 | 375 | 1,715 | 702 | 59,550 | 949,763 | 2.73% | 110.05% | 106.85% | 46.25% |
| O10 | — | — | — | — | — | — | — | — | 0 | — | — | — | — |

The very high incremental figures in O5–O9 are a limitation, not an independent moat claim. They result from applying 3% growth to large operating profits while only PP&E and working capital are capitalized. R&D that supports new products is already expensed in NI. The more comprehensive overall returns remain above `r` but are materially lower.

# Valuation and sensitivities

| ID | Unfloored equity value | Base per share | Net borrowing set to zero | `r − 100 bp` | `r + 100 bp` | P5 ratios held through P10 |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2,065,411 | 421.97 | 413.98 | 506.06 | 361.08 | 459.43 |
| O2 | 1,445,205 | 295.26 | 290.03 | 352.37 | 253.86 | 310.71 |
| O3 | 1,798,723 | 367.49 | 359.93 | 444.26 | 312.04 | 378.95 |
| O4 | 1,215,382 | 248.31 | 243.73 | 298.07 | 212.28 | 263.03 |
| O5 | 1,099,416 | 224.62 | 222.57 | 263.16 | 196.46 | 244.84 |
| O6 | 586,676 | 119.86 | 119.72 | 137.37 | 106.95 | 126.44 |
| O7 | 624,740 | 127.64 | 127.69 | 149.91 | 111.42 | 139.59 |
| O8 | 301,779 | 61.66 | 62.82 | 71.28 | 54.61 | 65.15 |
| O9 | 678,913 | 138.71 | 138.28 | 165.68 | 119.25 | 124.81 |
| O10 | 30,212 | 6.17 | 6.40 | 6.20 | 6.14 | 6.17 |

No equity floor binds. Setting net borrowing to zero can increase value when the base formula requires debt repayment against negative net investment, as in O7, O8, and O10.

The P5-ratio sensitivity holds P5 owner-cash, gross-margin, capex, NWC, tax, and SBC ratios through P10 while leaving segment revenue unchanged. It is higher than base in most outcomes because the base deliberately fades excess margins or raises reinvestment. It is lower in O9 because the base post-workout owner-cash margin rises from 24% in P5 to 28% later.

## Limitations

- Actual FY2026 results and the November 1 balance sheet were not filed by the valuation date. The August 2 balance sheet is therefore the latest reported anchor.
- Customer-specific prices, units, gross margins, contract assets, rack residual values, termination rights, and collections are undisclosed.
- The $115 billion and $230 billion management AI statements are not GAAP guidance schedules and lack contract-level reconciliation.
- Infrastructure software disclosures do not separate pricing, upfront recognition, workload retention, renewals, and migrations.
- The O9 loss and recovery are judgments within a very wide disclosed maximum exposure.
- Broadcom’s future R&D, SBC, tax location, factoring, and debt refinancings can materially change owner cash while leaving revenue close to these paths.
- The model does not assume buyback accretion or acquisitions, although Broadcom’s historical strategy has included both.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 30% → 30% | Not previously valued → $421.97 |
| M2 | O2 | 16% → 16% | Not previously valued → $295.26 |
| M3 | O3 | 4% → 4% | Not previously valued → $367.49 |
| M4 | O4 | 2% → 2% | Not previously valued → $248.31 |
| M5 | O5 | 9% → 9% | Not previously valued → $224.62 |
| M6 | O6 | 5% → 5% | Not previously valued → $119.86 |
| M7 | O7 | 15% → 15% | Not previously valued → $127.64 |
| M8 | O8 | 11% → 11% | Not previously valued → $61.66 |
| M9 | O9 | 7% → 7% | Not previously valued → $138.71 |
| M10 | O10 | 1% → 1% | Not previously valued → $6.17 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 30% | $421.97 |
| O2 | Silicon Platform | 16% | $295.26 |
| O3 | Delayed Integration | 4% | $367.49 |
| O4 | Delayed Silicon | 2% | $248.31 |
| O5 | Transient Platform | 9% | $224.62 |
| O6 | Concentration Fade | 5% | $119.86 |
| O7 | Software Ballast | 15% | $127.64 |
| O8 | Dual Erosion | 11% | $61.66 |
| O9 | Financing Loss | 7% | $138.71 |
| O10 | Corporate Restructuring | 1% | $6.17 |
| **Weighted** | **Scenario value** | **100%** | **$255.41** |