# Sandisk Corporation (NASDAQ: SNDK) — Refute

**Valuation date:** November 24, 2026  
**Units:** U.S. dollars in millions except per-share amounts; shares in millions, split-adjusted  
**Corrected probability-weighted value:** **$129.72 per share**, down **$3.18** from the model-stage $132.90.

Two findings are applied:

1. Contracted Durability bundled sustained industry scarcity with a separate, unproven post-period-10 customer-captivity moat. I split those causes.
2. The O3 and O4 “ratios held” sensitivities used years before the actual fade began. Correcting them does not change either base value.

All other base valuations, discounting, terminal calculations and totals reproduced to rounding.

## Findings

### R1 — Contracted Durability combined two distinct outcomes

The original O1 required both:

- Datacenter demand to stay ahead of supply, supporting its revenue and margin path; and
- repeated NBM renewals to create Sandisk-specific customer captivity after period 10, supporting `R=12%`.

Those are not the same cause. Persistent scarcity can sustain O1’s operating path even if renewals remain ordinary, industrywide contracts and never create firm-specific switching costs. The weigh-stage rule expressly requires separate outcomes when a moat may hold or fail.

The primary evidence supports this missing combination:

- Sandisk had $88.9 billion of NBM remaining performance obligations, but $87.4 billion was unbilled, only approximately 20% was expected as revenue in the following twelve months, refundable deposits totaled $1.6 billion, and access to $12.8 billion of collateral depended on specified defaults. This establishes meaningful time-boxed contracts, not a completed renewal cycle or permanent customer captivity. [SEC, Sandisk Form 10-Q for the quarter ended October 2, 2026, Note 4, pp. 13–14](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.
- Micron uses multi-year take-or-pay agreements with enforceable volumes, fixed prices or price bands, deposits and letters of credit. Comparable contracting therefore supports the economics of NBMs but argues against Sandisk exclusivity. [SEC, Micron Technology 2026 Form 10-K, Item 1 “Customers,” MD&A “Strategic Customer Agreements,” p. 55, and Note 16, p. 88](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), retrieved November 24, 2026.
- SK hynix reported long-term agreements covering more than half of its 2027–2028 capacity, structured to reflect market conditions and preserve profitability. [SK hynix, “SK hynix Announces 3Q26 Financial Results,” long-term-agreements section](https://news.skhynix.com/en/q3-2026-business-results/), retrieved November 24, 2026.
- Flash Ventures co-terminates on December 31, 2034, before the model’s November 2036 period-10 endpoint, unless extended again. [SEC, Sandisk 2026 Form 10-K, Item 1 “Operations,” pp. 7–9, and Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm), retrieved November 24, 2026.

I therefore split the original 0.30 probability equally:

| ID | Corrected definition | Probability | Terminal moat and `R` | Resolved by |
|---|---|---:|---|---|
| O1 — Contracted Durability | Tight demand continues and repeat renewals, customer-specific co-development and qualification friction demonstrably create Sandisk captivity. | 0.15 | Outcome-dependent customer captivity; `R=12.00%`. | Repeat renewals through approximately FY2031 that retain customers and favorable economics despite competitive alternatives, plus an acceptable Flash Ventures extension before 2034. |
| O6 — Market Durability | The same favorable demand, revenue and margin path occurs, but contracts renew on market-like terms and do not create Sandisk-specific captivity. | 0.15 | No moat beyond period 10; `R=r=9.32%`. | Persistent favorable pricing through the renewal period accompanied by peer-comparable contract terms, continued multi-sourcing and no evidence of customer-specific switching costs. |

The equal allocation is a judgment, not a sourced frequency. No evidence distinguishes the conditional likelihood of captivity from market-like renewal sufficiently to support a more precise allocation, so the original 0.30 total is preserved and divided in permitted 0.05 increments.

The moat affects terminal return on new capital, not the period-10 margin. O6 therefore retains O1’s ten-year operating schedule but uses `R=r`.

For both outcomes, period-11 NOPAT is $34,023.196:

- O1 investment: `(4.04% / 12.00%) × $34,023.196 = $11,454.476`; terminal owner cash flow $22,568.720; terminal value $427,437.885.
- O6 investment: `(4.04% / 9.32%) × $34,023.196 = $14,748.253`; terminal owner cash flow $19,274.943; terminal value $365,055.756.

O6 is consequently worth **$293.98**, versus **$315.17** for O1. Assigning half of the former O1 probability to O6 reduces weighted value by:

`0.15 × ($293.983897 − $315.167364) = −$3.177520 per share`.

### R2 — Two held-ratio sensitivities used the wrong pre-fade year

The model described O3 period 5 and O4 period 6 as the last pre-fade years, but its own cost schedules show otherwise:

- O3 operating margin rises from 13.5% in period 5 to 14.5% in period 6 and starts fading in period 7. Period 6 is the correct anchor. Holding period-6 margin, capex, D&A and working-capital ratios produces **$29.36**, not $27.92.
- O4 operating margin is 8.5% in periods 6 and 7 and starts fading in period 8. Period 7 is the last pre-fade year. The corrected sensitivity is **$28.82**, not $28.36.

This is a calculation-definition error confined to the sensitivity. Base values, probabilities and weighted value are unchanged.

## Corrections and independent calculation audit

### Discount rate and probabilities

The model’s discount rate is correct:

- Nominal ten-year Treasury par yield: **4.91%** on November 24, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 24 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved November 24, 2026.
- Damodaran implied U.S. equity risk premium: **4.41%** on November 1, 2026, trailing twelve months with adjusted payout. [Aswath Damodaran, “Damodaran On-line Home Page,” equity-risk-premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 24, 2026.
- `r = 0.0491 + 0.0441 = 0.0932`, or **9.3200%**, without intermediate rounding.

The original probabilities sum to 1.00, and the corrected probabilities also sum to 1.00.

Terminal growth remains `g=(1.02×1.02)−1=4.0400%`, derived from the Federal Reserve’s 2.0% longer-run real-GDP and 2.0% PCE-inflation medians. [Federal Reserve, “September 16, 2026 Summary of Economic Projections,” Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), retrieved November 24, 2026.

### Baseline and owner cash flow

The trailing period was rebuilt as FY2026 plus Q1 FY2027 less Q1 FY2026:

| Item | Recomputed TTM | Classification |
|---|---:|---|
| Revenue | $28,971 | Derived from filed periods |
| Operating income | $20,993 | Derived |
| Reported net income | $19,422 | Derived |
| D&A | $156 | Derived |
| PP&E capex | $181 | Derived |
| SBC | $270 | Derived |
| Working-capital investment | $3,198 | Derived |
| Other reinvestment | $1,403 | Derived; includes the $970 Nanya purchase |

The source periods are Sandisk’s FY2026 statements and Q1 FY2027 statements and cash flows. [SEC, Sandisk 2026 Form 10-K, statements of operations and cash flows, pp. 59–61](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); [SEC, Sandisk Q1 FY2027 Form 10-Q, statements pp. 5–8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.

The normalization also reproduces:

`Normalized NI = $19,422 − $1,321×(1−13%) + $63×(1−13%) = $18,327.540`.

Using the policy owner-cash-flow formula:

`$18,327.540 + $156 − $181 − $3,198 − $1,403 = $13,701.540`.

Excluding the nonrecurring $970 Nanya acquisition gives normalized operating owner cash flow of **$14,671.540**. The forecast does not repeat the Nanya purchase and separately includes the Nanya asset, so there is no double counting. The 13% normalization tax rate remains a judgment.

### Period 1

Q1 FY2027 reported $11.031 billion of revenue and an 85.0% gross margin. Q2 guidance was $12.2–$12.6 billion of revenue and a GAAP gross margin of 84.4%–85.4%. [SEC, Sandisk October 29, 2026 Form 8-K, Exhibit 99.1, “Q1 2027 Financial Highlights” and “Business Outlook”](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm), retrieved November 24, 2026.

The model’s period 1 ends November 24, 2027, so Q2 guidance covers only an early portion. The scenario departures are explicit:

| ID | Period-1 revenue | Quarterly equivalent | Gross margin | Audit conclusion |
|---|---:|---:|---:|---|
| O1/O6 | $53,300 | $13,325 | 83% | Above guidance because the favorable demand cause continues; margin already below current guidance. Judgment, not a copying error. |
| O2 | $43,700 | $10,925 | 80% | Below guidance because price normalization begins later in the annual period. |
| O3 | $31,400 | $7,850 | 68% | Assumes a contract event after the guided quarter. |
| O4 | $39,600 | $9,900 | 74% | Assumes later qualification and mix deterioration. |

The objection that period 1 simply contradicts current guidance is rejected. The figures are scenario judgments spanning a longer period, and each departure was disclosed.

### Terminal values and balance sheets

Independent rebuilding from the model’s driver arrays reproduced each terminal calculation:

| ID | Period-11 NOPAT | `R` | Reinvestment share | Period-11 investment | Terminal value |
|---|---:|---:|---:|---:|---:|
| O1 | $34,023.196 | 12.00% | 33.6667% | $11,454.476 | $427,437.885 |
| O6 | $34,023.196 | 9.32% | 43.3476% | $14,748.253 | $365,055.756 |
| O2 | $6,028.009 | 9.32% | 43.3476% | $2,613.000 | $64,678.208 |
| O3 | $2,361.156 | 9.32% | 43.3476% | $1,023.505 | $25,334.290 |
| O4 | $2,398.505 | 9.32% | 43.3476% | $1,039.695 | $25,735.029 |

Every investment equals `(g/R) × period-11 NOPAT`. No terminal investment was calculated from book invested capital.

All ten annual operating balance sheets satisfy:

`operating assets = operating liabilities + invested capital`

with a maximum reproduced difference of zero under decimal arithmetic. Revenue, operating income, taxes, owner cash flow, present values and terminal values add to the reported totals. Invested capital is the balancing residual in an operating balance sheet, not an independently forecast GAAP equity account; balancing therefore verifies the schedule’s arithmetic, not the economic accuracy of its ratio judgments.

### Moats and terminal return

After the O1/O6 split, only O1 receives `R>r`. That is internally consistent with the moat rule:

- Current NBMs are time-boxed.
- Comparable contracts exist at Micron and SK hynix.
- Flash Ventures expires before period 10 unless extended.
- Sandisk has not yet demonstrated a full renewal cycle that creates customer-specific captivity.

O1’s 12% return remains a judgment conditional on that future evidence. It is below Damodaran’s 20.53% normalized ten-year U.S. semiconductor ROIC benchmark, but that benchmark is sectorwide rather than NAND-specific and does not by itself prove Sandisk has a moat. [Aswath Damodaran, “Return on Capital by Sector (US),” January 2026 data, Semiconductor row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), retrieved November 24, 2026.

No correction is made to O1’s 12% conditional return. The unsupported application was to the missing tight-market/no-moat combination, which O6 corrects.

### Working capital, reinvestment and funding

The filed Q1 cash-conversion measures were 54 DSO, 166 DIO and 71 DPO; investing cash flow included $54 million of PP&E purchases and net $148 million of Flash Ventures note funding. [SEC, Sandisk Q1 FY2027 Form 10-Q, cash-flow statement pp. 7–8 and MD&A pp. 38–40](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.

The large O2–O4 working-capital uses are reproduced from the stated DSO, DIO, DPO and customer-liability assumptions. Contract-level deposit, billing and refund timing is undisclosed, so those assumptions remain uncertain, but the evidence does not establish a replacement schedule. They are not corrected.

Sandisk has no funded debt, so `L=0%` and every no-new-borrowing sensitivity equals base. The $1.5 billion revolver remained undrawn. [SEC Q1 FY2027 Form 10-Q, Note 8, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.

The adverse outcomes do not require an unmodeled external financing assumption:

- O3 produces $14.078 billion of owner cash flow in period 1 before a $12.980 billion period-2 deficit.
- O4 produces $20.555 billion in period 1 before deficits of $7.303 billion and $4.394 billion in periods 2–3.

SBC remains within operating expenses and is never added back. No debt, SBC or loss-funding correction is supported.

### Excess assets

The $5,495 excess-asset calculation reproduces:

`$5,136 cash − $2,000 minimum operating cash + $70 time deposit + $2,289 Nanya investment`.

The filed cash, time deposit and Nanya values are sourced; the $2 billion operating minimum is a judgment. The Nanya holding is subject to a three-year statutory lock-up, but it remains an economically owned quoted security. No primary evidence supplies a reliable liquidity discount, so the full October 2 quoted value is retained. [SEC Q1 FY2027 Form 10-Q, balance sheet p. 5 and Note 6, p. 17](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.

The October 2 balance sheet remains the latest financial position. Actual cash, Nanya value and repurchases through November 24 are unknown. Same-day Forms 4 reported only 20,968 aggregate shares withheld for executive tax obligations and do not provide a new company-wide diluted share count or touch an operating outcome. [SEC Forms 4 for David Goeckeler and Luis Visoso, transaction and explanatory-footnote tables](https://www.sec.gov/Archives/edgar/data/1713941/000124264826000057/xslF345X06/edgardoc.xml), [second filing](https://www.sec.gov/Archives/edgar/data/1816289/000124264826000058/xslF345X06/edgardoc.xml), filed November 24, 2026 and retrieved November 24, 2026.

The fixed 1,208 million diluted-share proxy therefore remains unchanged under the model policy.

### Restructuring recovery

O5 recomputes to:

- Recoverable assets: **$13,172.2**
- Modeled claims: **$15,030.0**
- Unfloored equity: **$(1,857.8)**, or **$(1.537914) per share**
- Floored common value: **$0.00**

The filed inputs include $7.659 billion of recorded liabilities, $838 million of Flash Ventures lease guarantees and $13.066 billion of material cash requirements. [SEC Q1 FY2027 Form 10-Q, balance sheet p. 5, Note 10, and MD&A “Material Cash Requirements,” pp. 39–40](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm), retrieved November 24, 2026.

The guarantee and material-requirement amounts may overlap, while not every purchase commitment necessarily becomes a restructuring claim. Conversely, customer damages, wind-down costs and priority disputes were omitted. The arithmetic is correct, and the evidence cannot establish a positive common recovery, so no change is applied.

### Calculation method and limitations

The independent calculation is in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261125T035124Z-37cd/workings/04-refute-recompute.ps1>). It uses `[decimal]` arithmetic and repeated multiplication for discount factors. The initial check reproduces `$100 / 1.10 = $90.909090909091`.

Remaining limitations are:

- O1/O6’s equal probability split is a judgment made because renewal evidence does not distinguish the two conditions.
- Segment costs, customer-level NBM margins, absolute ASP per gigabyte and cost per gigabyte remain undisclosed.
- O6’s sustained 41% period-10 operating margin is an outcome assumption, not proof of a moat; policy correctly addresses the absence of a moat through `R`, not by mechanically changing the margin.
- The 20.53% semiconductor return benchmark is broader than NAND.
- Contract-level working-capital timing is unavailable.
- The latest balance sheet predates the valuation date by approximately seven weeks.
- The Nanya value can change before the lock-up expires.
- The operating balance sheets balance arithmetically but do not independently validate the forecast ratios.
- Sandisk’s November 18 conference page provides a webcast but no primary textual transcript. Secondary transcript claims were therefore not used.
- No material post-valuation-date financial release exists because the valuation and retrieval dates are the same.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | O1 combined persistent industry tightness with a separate post-period-10 Sandisk captivity claim even though current NBMs are time-boxed and comparable contracts exist at Micron and SK hynix; Sandisk Q1 10-Q Note 4, Micron 2026 10-K Item 1/MD&A/Note 16, and SK hynix Q3 results. | Confirmed, applied | **−$3.18** |
| R2 | Calculation error | O3’s fade starts after P6, not P5, and O4’s starts after P7, not P6, as shown by the model’s own margin and ratio arrays; corrected in `04-refute-recompute.ps1`. | Confirmed, applied | $0.00 |
| R3 | Calculation error | The baseline, `r`, probability sum, owner cash flow, discount factors, terminal investment, terminal value, balance identities and base per-share totals were independently recomputed from filed inputs and stated drivers. | Rejected | $0.00 |
| R4 | Assumption | Period-1 figures were challenged against Q2 guidance, but each is an explicitly explained annual scenario departure after the guided quarter; Sandisk October 29, 2026 Exhibit 99.1. | Rejected | $0.00 |
| R5 | Assumption | O1’s conditional 12% return was challenged as unsupported, but it is below the 20.53% semiconductor benchmark and is now restricted to the outcome in which captivity is demonstrated; Damodaran January 2026 sector data. | Rejected | $0.00 |
| R6 | Assumption | Excess assets were challenged for the Nanya lock-up and balance-sheet date gap, but ownership, quoted value and repatriation evidence do not prove a different amount; Sandisk Q1 10-Q balance sheet, Note 6 and MD&A p. 38. | Rejected | $0.00 |
| R7 | Assumption | Working capital, SBC, debt and loss funding were challenged, but the schedules reproduce the disclosed ratios, expense SBC, use `L=0`, and internally cover cumulative adverse-period deficits; Sandisk Q1 10-Q pp. 7–8 and 38–40. | Rejected | $0.00 |
| R8 | Assumption | O5’s claims may overlap, but the recovery arithmetic is correct and the evidence does not establish a positive common recovery after omitted wind-down and customer claims; Sandisk Q1 10-Q Note 10 and pp. 39–40. | Rejected | $0.00 |
| R9 | Assumption | A search for later evidence found only same-day executive tax-withholding Forms 4 and no new financial disclosure that changes an outcome or share-count policy; SEC Forms 4 filed November 24, 2026. | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Contracted Durability | $315.17 | $315.167364 |
| O2 — Managed Reversion | $72.22 | $72.222024 |
| O3 — Contract Fracture | $24.61 | $24.612460 |
| O4 — Technology Displacement | $26.93 | $26.925409 |
| O5 — Supply Restructuring | $0.00 | $0.00; unfloored $(1.537914) |
| O6 — Market Durability | N/A | $293.983897 |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $364.49 | $279.02 | $315.17 | $414.13 |
| O3 | $27.03 | $22.68 | $24.61 | **$29.36** |
| O4 | $29.26 | $25.07 | $26.93 | **$28.82** |
| O6 | $329.48 | $265.47 | $293.98 | $382.67 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Contracted Durability | 0.15 | $315.17 |
| O6 | Market Durability | 0.15 | $293.98 |
| O2 | Managed Reversion | 0.45 | $72.22 |
| O3 | Contract Fracture | 0.15 | $24.61 |
| O4 | Technology Displacement | 0.08 | $26.93 |
| O5 | Supply Restructuring | 0.02 | $0.00 |
| **Total / probability-weighted value** |  | **1.00** | **$129.72** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.30 → 0.15 | $315.17 → $315.17 |
| R1 | O6 | 0.00 → 0.15 | N/A → $293.98 |
| R2 | O3 | 0.15 → 0.15 | Base $24.61 → $24.61; held-ratio sensitivity $27.92 → $29.36 |
| R2 | O4 | 0.08 → 0.08 | Base $26.93 → $26.93; held-ratio sensitivity $28.36 → $28.82 |