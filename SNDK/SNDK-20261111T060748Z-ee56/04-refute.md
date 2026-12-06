# Sandisk Corporation (SNDK) — Stage 04 Refute

The corrected probability-weighted scenario value is **$1,588.28 per pre-split share**, down **$420.83** from $2,009.11, or **$198.53 on the announced eight-for-one split basis**. Probabilities and outcome definitions are unchanged.

Two findings affect central values:

- The model used an October 2 balance sheet to calculate working-capital investment in a DCF beginning November 11, thereby including 39 pre-valuation days. Correcting this raises weighted value by an estimated **$0.48 per share**.
- More materially, the model retained 47%–49% horizon gross margins after the currently executed contractual and supply moats expire, despite Research finding no barrier then in force. Fading those margins to the exact five-year historical median of **30.0748%** reduces weighted value by an estimated **$421.31 per share**.

`F` denotes a sourced fact, `D` a reproduced calculation, `J` a judgment, and `E` an estimate. Monetary schedules are USD millions unless stated otherwise. No market quotation, analyst estimate, price target, consensus forecast or reverse DCF entered any correction.

## Findings

### R1 — Period-one working capital starts before the valuation date

The model says P1 contains only cash flows from November 11, 2026 through November 10, 2027, but calculates P1 working-capital investment as:

\[
NWC_{\text{November 10, 2027}}-NWC_{\text{October 2, 2026}}
\]

Thus it includes estimated movement from October 3 through November 10—39 days before valuation. The same date mismatch affects the opening operating balance sheet, although only the working-capital error changes value.

No November 10 balance sheet exists. I estimated valuation-date NWC by straight-line interpolation over the 404 days from October 3, 2026 through November 10, 2027:

\[
NWC_{Nov.10}=NWC_{Oct.2}+
\frac{39}{404}(NWC_{P1}-NWC_{Oct.2})
\]

This removes the following pre-valuation investment from P1:

| Outcome | Original P1 WC investment | Corrected P1 WC investment | Pre-date amount removed |
|---|---:|---:|---:|
| O1 | 1,170.253 | 1,057.283 | 112.970 |
| O2 | 696.956 | 629.676 | 67.280 |
| O3 | 696.956 | 629.676 | 67.280 |
| O4 | 963.000 | 870.037 | 92.963 |
| O5 | 1,097.176 | 991.260 | 105.915 |
| O6 | 696.956 | 629.676 | 67.280 |

This is a confirmed timing error; its correction is an estimate because the missing November 10 balances are not reported. **D/E**

### R2 — Horizon margins lack a surviving barrier

The original terminal gross margins were 49% in O3, 31% in O4, 36% in O5 and 47% in O6. O2 also retained 70%, 64% and 58% margins in P6–P8 before its P9 supply fracture.

Those margins contradict the competitive-advantage classification:

- Existing NBM contracts have a **4+ year weighted duration and five-year maximum**. Extension discussions are not executed barriers. **F** [Sandisk, Q1 FY2027 presentation, slide 11](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f).
- Flash Ventures’ installed-capacity access is contracted only through December 31, 2034. **F** [Sandisk Q1 FY2027 Form 10-Q, Note 10, pp. 20–22](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).
- HBF remains at tape-out and planned-sample stage. Its specification is openly available to the industry, so neither the specification nor prospective product merit is a current exclusionary barrier. **F** [Sandisk Q1 FY2027 presentation, slide 5](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f); [Sandisk and SK hynix HBF announcement, p. 1](https://investor.sandisk.com/node/8126/pdf).
- Management’s approximately 80% non-GAAP margin framework is expressly for FY2028–FY2030, not a terminal target. **F** [Sandisk 2026 Investor Day release, “Sandisk Unveils New, Sustainable Financial Model”](https://investor.sandisk.com/news-releases/news-release-details/sandisk-details-growth-strategy-and-long-term-financial-model).
- Filed gross margins were 33.26%, 7.07%, 16.09%, 30.07% and 71.47% in FY2022–FY2026. The current margin is therefore not demonstrated as a durable company-specific result. **F/D** [Sandisk information statement, audited Combined Statements of Operations, F-5](https://www.sec.gov/Archives/edgar/data/2023554/000119312525019298/d919795dex991.htm); [Sandisk FY2026 Form 10-K, audited statement p. 59](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm).

I retained all outcome-specific revenue mechanisms but faded gross margin to the exact five-year median:

\[
\frac{2{,}212}{7{,}355}=30.074779\%
\]

That is a conservative central-cycle judgment, not company guidance. O2 fades between P5 and P8 before its separate fracture; O3 and O6 fade between P5 and P10; O4 and O5 use the median at P10.

| Outcome | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|
| O2 Supply Fracture | 60.02% | 45.05% | 30.07% | 5.00% | 10.00% |
| O3 HBF Platform | 68.41% | 58.83% | 49.24% | 39.66% | 30.07% |
| O4 Competitive Displacement | 25.00% | 24.00% | 25.00% | 28.00% | 30.07% |
| O5 Contract Reset | 25.00% | 40.00% | 28.00% | 38.00% | 30.07% |
| O6 Contracted Incumbent | 66.01% | 57.03% | 48.04% | 39.06% | 30.07% |

All opex, tax, revenue, capex, D&A and working-capital drivers remain as modeled. P10 and terminal other reinvestment were then recalculated from the lower NOPAT. This is an applied assumption correction. **J/E**

### R3 — The published pre-fade sensitivity did not hold the explicit fade years constant

The model described a sensitivity with pre-fade ratios held constant, but its code changed only the terminal-year ratios. The explicit P6–P10 fade remained in the sensitivity.

I recalculated it by holding gross margin, opex, tax, D&A, capex, NWC and other-reinvestment ratios at P8 for O2 and P5 for O3–O6 throughout every later explicit period and the terminal year. Revenue paths are unchanged.

| Outcome | Published sensitivity | Full explicit-and-terminal sensitivity | Correction |
|---|---:|---:|---:|
| O2 | 2,206.15 | 2,393.04 | +186.89 |
| O3 | 5,242.51 | 5,579.62 | +337.11 |
| O4 | 690.98 | 705.55 | +14.57 |
| O5 | 1,304.54 | 1,389.23 | +84.69 |
| O6 | 3,830.25 | 4,084.65 | +254.40 |
| Probability-weighted | 3,088.49 | 3,290.31 | +201.81 |

This corrects a sensitivity disclosure; it does not change central outcome values.

### R4 — HBF revenue scale remains unsupported, but is not shown wrong

O3 assumes HBF reaches 10% of revenue by P5 and 24% by P10. Primary documents establish tape-out, planned 2027 samples and an open technical specification, but disclose no qualification, order, price, yield, customer or unit-capital economics.

Outside earnings-call discussion raised the same uncertainty: management said actual product integration is needed before the market size, speed and architectural position can be answered. This was treated as a lead, not a valuation input. [StockAnalysis, Q1 FY2027 call transcript, HBF Q&A](https://stockanalysis.com/stocks/sndk/transcripts/725299-q1-2027/).

Because O3 is explicitly conditional on commercialization success, this does not disprove the outcome or its probability. It does make the 24% P10 share an unresolved judgment. No alternative revenue path can be derived from primary evidence, so the finding is not applied and its effect cannot be calculated.

### R5 — The operating-cash minimum remains unresolved

Excess cash is:

\[
5{,}136+70-1{,}500=3{,}706
\]

The $1.5 billion operating minimum is a judgment. Q1 working-capital changes consumed $1.3 billion and known cash requirements over the following nine months were $3.7 billion, but the company also generated $6.363 billion of quarterly operating cash and states that existing cash is sufficient for working capital and capital expenditures. **F** [Sandisk Q1 FY2027 Form 10-Q, cash flows p. 8 and liquidity table pp. 38–40](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

The evidence does not establish a better minimum. If none of the $3.706 billion were excess, every outcome and the weighted value would decline by a maximum **$24.66 per share**. That bound is not applied.

### R6 — Zero O1 common recovery is conservative but not verifiable

O1 assumes a formal event at P4 and zero common recovery. Current evidence shows no funded debt, but also substantial contractual, refund, purchase and Flash Ventures obligations. There is no comparable Sandisk restructuring or claims hierarchy from which to derive a common recovery.

The effect is necessarily non-negative but cannot be estimated. For scale only, each $1 billion of P4 recovery would add:

\[
\frac{1{,}000}{1.0939^4\times150.289365}
=\$4.65
\]

to O1 and approximately $0.05 to the probability-weighted value. No recovery is applied.

### Checks that held

- The five-year history and TTM baseline reproduce from the filings.
- `r = 4.98% + 4.41% = 9.39%` exactly. The Treasury observation remains November 10, 2026 and Damodaran’s latest monthly adjusted-payout ERP remains November 1, 2026. **F/D** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, November 1 ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- The model’s owner-cash bridges, discount factors, terminal timing and probability total independently reproduce to the cent.
- With zero debt and interest, forecast net income equals after-tax operating profit for the RONIC check. Positive terminal paths reinvest 31.948882% of NOPAT, giving `3% / 31.948882% = 9.39%`. The balance-sheet timing measure is 9.1165% because the investment producing the next period’s growth is measured one period earlier.
- Corrected owner-cash and operating-balance-sheet addition errors are exactly zero.
- SBC remains expensed. TTM SBC is $270 million and is not added back.
- `L = $0 / $13.934 billion = 0`; no evidence supports a different sustainable lender share. The $1.5 billion revolver expires in September 2031 and does not finance the P9 fracture. [Sandisk Q1 FY2027 Form 10-Q, Note 8, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).
- The partition remains exclusive after ordered priority and exhaustive through O6’s residual. O1 and O2 schedules also satisfy the lower-priority O5 raw predicate after their events, but priority assigns them to O1 and O2, respectively; that is not an outcome overlap.
- No financial filing or company result published after the November 11 valuation date was available through the 01:10 CST retrieval time.

## Corrections and recomputation

### Security and constants

The valued security is Sandisk Corporation common stock, $0.01 par value, listed on the Nasdaq Global Select Market under `SNDK`. The valuation date is November 11, 2026.

The latest cover reports 142.289365 million shares on October 26. Adding the Q1 treasury-stock dilution of 8 million gives 150.289365 million diluted pre-split shares. The eight-for-one split is issued November 19 with post-split trading beginning November 20, so the outcome table remains on the pre-split basis. **F/D** [Q1 Form 10-Q cover and statement p. 6](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm); [Q1 results release, stock-split section](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm).

| Constant | Amount |
|---|---:|
| Treasury ten-year, November 10, 2026 | 4.98% |
| Damodaran adjusted-payout TTM ERP, November 1, 2026 | 4.41% |
| Equity hurdle `r` | 9.39% |
| Terminal growth `g` | 3.00% |
| Diluted shares, pre-split | 150.289365 million |
| Split-equivalent shares | 1,202.314920 million |
| Excess cash | 3,706 |
| Nanya investment | 2,289 |
| Total excess assets | 5,995 |
| Opening invested capital | 13,934 |
| Funded debt / `L` | 0 / 0% |

### Independently reproduced baseline

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 20,248 | 11,031 | 2,308 | 28,971 |
| Net income | 11,433 | 8,101 | 112 | 19,422 |
| D&A | 149 | 43 | 36 | 156 |
| Direct capex | 177 | 54 | 50 | 181 |
| Working-capital investment | (212) | 1,347 | (250) | 1,385 |
| SBC, already expensed | 232 | 91 | 53 | 270 |

Sources: [FY2026 Form 10-K, audited statements pp. 59 and 61](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) and [Q1 FY2027 Form 10-Q, statements pp. 6 and 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). **F/D**

Unnormalized TTM owner cash is:

\[
19{,}422+156-181-1{,}385-433-1{,}400
=\boxed{16{,}179}
\]

The $433 million is net Flash Ventures reinvestment; net borrowing is negative $1.4 billion. The bridge remains unnormalized because it includes the $1.321 billion TTM Nanya gain and unusual cash-tax working-capital timing. The forward schedules exclude Nanya investment income.

### Period-one audit

Q1 annualized revenue is $44.124 billion. Q2 guidance midpoint annualized is $49.600 billion; the guided GAAP gross-margin range is 84.4%–85.4%. Q1 annualized direct capex and D&A are $216 million and $172 million.

| Outcome | P1 revenue | Versus Q2 annual midpoint | Versus Q1 run rate | Gross margin | Direct capex | D&A |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 47,560.4 | (4.1%) | +7.8% | 75.0% | 380.5 | 237.8 |
| O2 | 52,339.6 | +5.5% | +18.6% | 84.0% | 418.7 | 261.7 |
| O3 | 52,339.6 | +5.5% | +18.6% | 84.0% | 523.4 | 261.7 |
| O4 | 50,000.0 | +0.8% | +13.3% | 80.0% | 500.0 | 250.0 |
| O5 | 51,219.8 | +3.3% | +16.1% | 82.0% | 512.2 | 256.1 |
| O6 | 52,339.6 | +5.5% | +18.6% | 84.0% | 418.7 | 261.7 |

O2/O3/O6 remain more than 2% above the annualized Q2 midpoint. The construction uses the Q2 midpoint, then only 1.6% sequential growth in Q3 before later acceleration. This remains supported within those outcomes by $17.78 billion of RPO expected within twelve months, the NBM pipeline and management’s 2027 demand statements. The latest call also advised conservative Q3 sequential modeling, which the 1.6% assumption satisfies. [Q1 presentation, slides 11, 13 and 16](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f).

Direct capex exceeds the latest-quarter run rate, but Q1 total cash capex including Flash Ventures was $202 million and gross capex was $378 million. The model’s separate “other reinvestment” captures the Flash Ventures component. [Q1 presentation, slide 15](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f).

No period-one revenue, margin, capex or D&A assumption is changed.

### Corrected terminal economics

| Outcome | P10 revenue | P10 gross margin | P10 net income/NOPAT | P10 owner cash | P10 owner-cash margin | Terminal owner cash | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O2 | 57,569.0 | 10.00% | (2,302.8) | (6,993.8) | (12.15%) | (7,374.6) | (115,408.3) |
| O3 | 167,540.8 | 30.07% | 25,566.4 | 17,398.2 | 10.38% | 17,920.2 | 280,441.2 |
| O4 | 34,793.6 | 30.07% | 4,752.7 | 3,234.3 | 9.30% | 3,331.3 | 52,133.5 |
| O5 | 62,636.4 | 30.07% | 9,057.1 | 6,163.5 | 9.84% | 6,348.4 | 99,348.5 |
| O6 | 102,308.8 | 30.07% | 16,430.6 | 11,181.2 | 10.93% | 11,516.7 | 180,229.4 |

O1 continues to use pre-event receipts and zero recovery instead of a terminal value. O2 remains an owner-funded, negative-terminal-cash path under the policy convention; its common-equity floor still does not bind. Net borrowing remains zero in every outcome.

### Partition retest

Margin corrections do not alter any tested partition variable.

| Outcome path | First decisive test | Lower-priority overlap | Ordered assignment |
|---|---|---|---|
| O1 | Formal event at P4 | O5 predicate also passes from P4 | O1 |
| O2 | FV coverage below 75% and supply loss above 25% at P9 | O5 also passes | O2 |
| O3 | Two HBF customers, 10% revenue and positive gross profit by P5 | None earlier | O3 |
| O4 | Three-year growth gap and firm-specific loss at P4 | None earlier | O4 |
| O5 | More than 50% outside equivalent NBMs and pricing cyclicality at P4 | None earlier | O5 |
| O6 | No higher-priority test ever passes | Residual | O6 |

Every possible path is assigned by testing O1 through O5 in order and assigning the remainder to O6. Cross-cutting macroeconomic, cyber, regulatory or international shocks remain conditions within whichever ordered outcome their observable business consequences satisfy.

### Sources and reproducibility

All primary sources were re-retrieved November 11, 2026, approximately 01:00–01:10 CST:

1. SEC, [Sandisk FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm), Item 7 pp. 44–53; audited statements pp. 58–62; Notes 8, 10–12 and 14.
2. SEC, [Sandisk Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), cover; statements pp. 5–8; Notes 4, 8 and 10; Item 2 pp. 32–40.
3. SEC, [Sandisk Q1 FY2027 earnings release](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm), financial highlights, Q2 guidance and stock-split sections.
4. Sandisk, [Q1 FY2027 presentation](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f), slides 5, 11, 13, 15–16 and 18.
5. SEC, [Sandisk information statement](https://www.sec.gov/Archives/edgar/data/2023554/000119312525019298/d919795dex991.htm), audited combined statements F-4–F-7 and MD&A.
6. Sandisk, [2026 Investor Day financial-model release](https://investor.sandisk.com/news-releases/news-release-details/sandisk-details-growth-strategy-and-long-term-financial-model), FY2028–FY2030 framework.
7. Sandisk, [HBF open-specification announcement](https://investor.sandisk.com/node/8126/pdf), pp. 1–2.
8. U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10, 2026 row.
9. Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 adjusted-payout TTM entry.

The decimal recomputation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261111T060748Z-ee56/workings/04-refute-recompute.ps1). It begins with `1 + 2 = 3`, reproduces the original six values to the cent, applies findings separately, and reports zero owner-cash-bridge and balance-addition errors.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | P1 working capital rolled from October 2 although valuation begins November 11, embedding 39 pre-valuation days. Correct using a 39/404 straight-line estimate. | Confirmed | Yes | O1 +$0.69; O2 +$0.41; O3 +$0.41; O4 +$0.57; O5 +$0.64; O6 +$0.41; weighted +$0.48, all estimates. |
| R2 | Assumption | O2/O3/O4/O5/O6 late-period margins exceeded the five-year median after the currently executed NBM and supply barriers expire; HBF is open and unqualified. Fade to 30.0748%. | Confirmed | Yes | O1 $0.00; O2 −$144.35; O3 −$954.07; O4 −$8.14; O5 −$93.81; O6 −$521.19; weighted −$421.31, all estimates. |
| R3 | Calculation error | Published pre-fade sensitivity changed terminal ratios only; it did not hold ratios constant through the explicit fade years. | Confirmed | Yes | Central values $0.00. Corrected sensitivity: O2 +$186.89; O3 +$337.11; O4 +$14.57; O5 +$84.69; O6 +$254.40; weighted +$201.81. |
| R4 | Assumption | O3’s 24% P10 HBF share lacks orders, qualification, pricing, yield or unit-capital evidence; only tape-out, planned samples and an open specification are established. | Unresolved | No | Cannot compute without HBF customer, price, volume, yield and cost evidence; affects O3 and its 14% weighted contribution. |
| R5 | Assumption | The $1.5 billion minimum operating-cash balance is a judgment; $3.7 billion of nine-month commitments and $1.3 billion quarterly working-capital use do not establish a better minimum because current operating cash flow is strong. | Unresolved | No | Bound: if none of $3.706 billion were excess, −$24.66 for every outcome and weighted value. Not combined with the corrected value. |
| R6 | Assumption | O1’s zero common recovery has no company-specific restructuring or claims-hierarchy evidence. | Unresolved | No | Non-negative but not computable. Each $1 billion P4 recovery would add $4.65 to O1 and $0.05 weighted. |
| R7 | Calculation error | Recomputed TTM baseline, `r`, shares, excess assets, bridges, discounting, terminal values and probability sum. | Rejected | No | $0.00 for every outcome and weighted value. |
| R8 | Assumption | Raw O1/O2/O5 predicates can co-occur, but the ordered priority makes assignments exclusive and O6 makes the set exhaustive. | Rejected | No | $0.00 for every outcome and weighted value. |
| R9 | Assumption | P1 revenue exceeds the annualized Q2 midpoint in O2/O3/O5/O6, but the quarter-by-quarter construction, RPO and management’s demand evidence support it within those outcomes. | Rejected | No | $0.00 for every outcome and weighted value. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Formal Restructuring | $198.31 | $198.99 |
| O2 Supply Fracture | $1,012.12 | $868.17 |
| O3 HBF Platform | $3,294.89 | $2,341.23 |
| O4 Competitive Displacement | $695.98 | $688.41 |
| O5 Contract Reset | $1,035.82 | $942.66 |
| O6 Contracted Incumbent | $2,429.68 | $1,908.90 |
| Probability-weighted | $2,009.11 | $1,588.28 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Formal Restructuring | 1% | $198.99 |
| O2 | Supply Fracture | 4% | $868.17 |
| O3 | HBF Platform | 14% | $2,341.23 |
| O4 | Competitive Displacement | 9% | $688.41 |
| O5 | Contract Reset | 22% | $942.66 |
| O6 | Contracted Incumbent | 50% | $1,908.90 |
| Weighted | Scenario value | 100% | $1,588.28 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 1% → 1% | $198.31 → $198.99 |
| R1 | O2 | 4% → 4% | $1,012.12 → $1,012.53 |
| R1 | O3 | 14% → 14% | $3,294.89 → $3,295.30 |
| R1 | O4 | 9% → 9% | $695.98 → $696.54 |
| R1 | O5 | 22% → 22% | $1,035.82 → $1,036.46 |
| R1 | O6 | 50% → 50% | $2,429.68 → $2,430.08 |
| R1 | Weighted | 100% → 100% | $2,009.11 → $2,009.59 |
| R2 | O1 | 1% → 1% | $198.99 → $198.99 |
| R2 | O2 | 4% → 4% | $1,012.53 → $868.17 |
| R2 | O3 | 14% → 14% | $3,295.30 → $2,341.23 |
| R2 | O4 | 9% → 9% | $696.54 → $688.41 |
| R2 | O5 | 22% → 22% | $1,036.46 → $942.66 |
| R2 | O6 | 50% → 50% | $2,430.08 → $1,908.90 |
| R2 | Weighted | 100% → 100% | $2,009.59 → $1,588.28 |
| R3 | O2–O6 sensitivity only | Unchanged | Central values unchanged; full pre-fade weighted sensitivity $3,088.49 → $3,290.31 |