# NBIS — Refute stage

**Result:** I reproduced the original model exactly, but three sourced assumption defects reduce O1 from **$112.30 to $89.62 per share** and the probability-weighted scenario value from **$26.95 to $21.51**. O2–O4 remain at the $0 equity floor. Probabilities and outcome definitions are unchanged.

`[S]` means sourced fact, `[D]` a reproduced calculation, and `[J]` a disclosed judgment. Sources were retrieved November 15, 2026, 02:55–03:07 CST. Monetary schedules are USD millions except per-share values.

## Findings

### R1 — The valuation-date stub overstates customer-prepayment funding

The model assumed a **$6,015.25 million working-capital source** from October 1 through November 15—enough to prepay every dollar of modeled stub capex and the October construction advance.

Management’s statement that Q3 prepayments exceeded associated capex applies only to the agreements signed in that quarter, not to all subsequent capital expenditure. More importantly:

- Nine-month 2026 deferred-revenue cash flow was **$7,829.0 million [S]**.
- Deferred revenue at September 30 was **$9,409.2 million [S]**.
- Management’s full-2026 point estimate was **$10 billion of committed customer prepayments [S]**.

Those facts do not support an additional $6.0 billion during half of Q4. I replace it with **$1,085.5 million [J/D]**, calculated as:

\[
(10{,}000.0-7{,}829.0)\times 46/92=1{,}085.5.
\]

This is still an estimate because “committed prepayments” and the cash-flow change are not identical measures. Contract-level receipt dates are unavailable. It is nevertheless better centered on the disclosed annual target than the original assumption, which annualized to nearly $20 billion of 2026 working-capital inflow.

The corrected stub generates **$(4,823.4) million** of owner cash rather than $106.3 million. Valuation-date cash becomes approximately $2,602.2 million; after retaining the $2 billion operating minimum and adding $1,603.9 million of investments, excess assets become **$2,206.1 million**, down from $7,135.8 million.

Evidence: [Nebius Q3 2026 interim statements, cash flows F-7 and Note 4 “Deferred Revenue,” F-20](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm); [Q3 2026 shareholder letter, “Customers” and “Capital requirements,” pp. 4 and 14–17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm).

**Effect:** O1 $(15.11)/share; weighted $(3.63)/share. The unfloored O2, O3 and O4 values also decline, but their reported values remain $0.

### R2 — Opening construction-in-progress was depreciated before commissioning

At September 30, Nebius reported:

\[
20{,}762.6\ gross\ PP\&E-12{,}500.4\ not\ yet\ in\ use-1{,}420.7\ accumulated\ depreciation
=6{,}841.5
\]

of net in-service PP&E.

The model instead applied a full year of depreciation to all **$24,949.2 million** of valuation-date PP&E, including $12,500.4 million explicitly classified as not yet in use and subsequent stub investment.

Nebius’s accounting policy states that depreciation of assets not yet in use begins only when they are ready for intended use. The company has also disclosed a material weakness concerning depreciation start dates. [Nebius 2025 Form 20-F, Property and Equipment policy and Item 15 controls, lines 653–667 and 3313–3325](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm); [Q3 2026 interim statements, Note 7, F-27](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).

The corrected estimate:

- depreciates the $6,841.5 million in-service balance over five years, consistent with the Q3 property-depreciation run rate;
- applies the original half-year convention to $18,107.7 million of not-yet-commissioned and stub assets; and
- preserves the original 80% five-year compute / 20% fifteen-year facilities assumption for forecast cohorts.

Period-1 D&A falls as follows:

| Outcome | Modeled D&A | Corrected D&A |
|---|---:|---:|
| O1 | 8,051.2 | **6,664.3** |
| O2 | 8,007.9 | **6,621.0** |
| O3 | 7,357.9 | **5,971.0** |

Because lower D&A increases net investment and therefore policy net borrowing, this correction raises the equity result despite somewhat higher subsequent debt and interest.

**Effect:** O1 **+$1.64/share**; weighted **+$0.39/share**. Effects are estimates because precise commissioning dates are undisclosed.

### R3 — The model omitted the cost of customer and supplier operating funding

Q3 interest expense was $112.5 million, comprising:

- **$53.8 million** of debt interest; and
- **$58.7 million** from customer advances containing a significant financing component and supplier deferred-payment arrangements.

The model charged only debt interest. Under the policy, customer/supplier funding tied to operating assets is an operating liability, and its economic cost remains in operating margin rather than being treated as ordinary debt financing. [Nebius Q3 2026 interim statements, Note 4 “Interest Expense,” F-21](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).

I estimate its annual cost at **3.052% [J/D]**:

\[
58.7\times4\div[(5{,}975.2+9{,}409.2)/2]=3.052\%.
\]

That rate is applied to beginning negative operating NWC, a conservative proxy for net customer/supplier operating funding. The first-period cost is $171.2 million in each operating outcome. In O1 it declines to $52.2 million in period 10 and $34.2 million terminal; it disappears in O2 and O3 once their NWC becomes positive.

The exact rate is uncertain because the filing combines customer and supplier arrangements, but the existence of a material cost is not uncertain.

**Effect:** O1 **$(9.21)/share**; weighted **$(2.21)/share**. O2–O4 remain floored at zero.

### R4 — Period-1 calendar phasing remains unresolved

The model allocates 319/365 of calendar-2027 guidance to period 1. Nebius disclosed that some capacity moved into the first half of 2027 and that pre-tax breakeven is only targeted for Q4 2027. This suggests revenue and earnings may be back-weighted, but the company did not provide quarterly 2027 revenue, commissioning or capex schedules.

The assumption is therefore unresolved, not demonstrably wrong. I made no change. Its per-share effect cannot be computed without quarterly acceptance and revenue-recognition schedules.

### R5 — The apparent $28 million debt discrepancy is not a model error

The balance sheet reports $187.5 million current debt plus $14,003.3 million non-current debt, or **$14,190.8 million**, which the model used. Note 12 separately reports $14,162.8 million of amortized-cost debt and $22.6 million of accrued coupon interest.

Because the model explicitly defined debt from the balance-sheet lines, $14,190.8 million is the correct input under that definition. The challenge is rejected and no correction is applied. [Nebius Q3 2026 interim statements, F-2 and Note 12, F-31](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).

## Reverification that held

### Hurdle rate

The original rate is correct:

\[
r=5.15\%+4.41\%=9.56\%.
\]

The inputs are Treasury’s November 13, 2026 nominal 10-year par yield and Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### TTM baseline

The independently re-entered calculation reproduces every baseline line:

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 529.8 | 1,962.1 | 302.1 | **2,189.8** |
| Net income, continuing operations | 9.8 | 393.3 | 278.6 | **124.5** |
| D&A | 417.9 | 826.4 | 223.3 | **1,021.0** |
| Capex | 4,066.0 | 15,430.7 | 2,010.0 | **17,486.7** |
| Working-capital investment | (363.4) | (3,384.6) | 424.1 | **(4,172.1)** |
| SBC | 83.2 | 196.5 | 58.3 | **221.4** |

Sources: [Nebius 2025 Form 20-F, statements of operations and cash flows, F-8–F-11](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm); [Q3 2026 interim statements, F-3 and F-7](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).

### Arithmetic, balances and fade

The uncorrected schedules independently reproduce:

- O1: $112.30;
- O2: $0, unfloored $(212.18);
- O3: $0, unfloored $(213.05);
- O4: $0, unfloored $(32.01); and
- weighted value: $26.95.

Every owner-cash bridge and operating-balance-sheet roll-forward adds exactly. Probabilities sum to 1.000000000.

Holding period-5 growth and operating ratios through period 10 also reproduces the original no-fade sensitivities:

| Outcome | Recomputed no-fade value |
|---|---:|
| O1 | **$531.01** |
| O2 | **$0**, unfloored $(228.80) |
| O3 | **$0**, unfloored $(324.42) |

No arithmetic, timing-of-discount, terminal-value or probability-addition error was found.

### Outcomes and probabilities

The four outcomes remain distinct:

- O1 requires a durable platform-revenue mechanism beyond dedicated infrastructure.
- O2 delivers contracted capacity but lacks post-contract captivity.
- O3 delivers most committed capacity but suffers adverse renewal and replacement economics.
- O4 contains default, restructuring or liquidation and therefore does not overlap the operating tails.

The revised excess-cash estimate weakens the funding cushion, but it is itself a model estimate rather than a newly observed default or financing event. It does not justify changing the subjective probabilities. The latest SEC filing available at the valuation date remained the November 12 Q3 6-K; no later company filing existed between it and the November 15 valuation date. [SEC filing detail, November 12, 2026 Form 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/0001104659-26-126238-index.htm).

### Competitive advantages

The moat classification holds:

- Microsoft’s five-year, dedicated-capacity agreement provides contracted demand after delivery but permits termination of an affected service following specified delivery failure. Its barrier therefore ends by 2031 or earlier on a delivery or availability event. [Microsoft agreement 6-K, “Commercial Agreement with Microsoft”](https://www.sec.gov/Archives/edgar/data/1513845/000110465925088312/tm2525580d1_6k.htm).
- Meta’s five-year orders provide committed dedicated demand and a conditional unsold-capacity backstop, but include termination, late-delivery discount and service-level provisions. Their protection ends around 2031–2032 or earlier following contractual failure. [Meta agreement 6-K, “Commercial Agreement with Meta”](https://www.sec.gov/Archives/edgar/data/1513845/000110465926027886/tm268879d1_6k.htm).

Both remain properly classified as time-boxed contractual lock-in in Nebius AI cloud. Platform breadth, current prices, RPO, management capability and owned data centers remain non-moats. No terminal outcome assumes return on new capital above `r`; O1 and O2 use 9.56%, and O3 uses 6%.

## Corrected constants and opening position

Valuation date **November 15, 2026**; security **Nebius Group N.V. Nasdaq Class A shares, ticker NBIS**; `r = 9.56%`; diluted shares **326.197152 million**; `L = 14,190.8 / 19,460.5 = 72.921045%`; corrected excess assets **$2,206.1 million**.

| Valuation-date operating balance | Corrected amount |
|---|---:|
| PP&E | 24,949.2 |
| Operating NWC | (5,607.3) |
| Other invested capital | 4,871.0 |
| **Invested capital** | **24,212.9** |
| Debt | 14,190.8 |

## Corrected schedules

Revenue, adjusted-EBITDA, SBC, capex, working-capital, other-reinvestment, tax, interest-rate and terminal-growth drivers remain those stated in the Model stage. The following rows show the corrected owner-cash bridges and operating balance sheets.

### O1 — Platform scale

| Period end | Revenue | D&A | Customer-funding cost | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash | Ending IC / debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 11,850.0 | 6,664.3 | 171.2 | (2,971.1) | 43,000.0 | (9,480.0) | 355.5 | 19,842.7 | **(10,339.6)** | (9,437.3) | 51,424.1 / 34,033.5 |
| 2028-11-15 | 24,400.0 | 16,120.3 | 460.5 | (7,997.6) | 48,000.0 | (7,320.0) | 732.0 | 18,443.0 | **(14,846.3)** | (12,368.4) | 76,715.8 / 52,476.5 |
| 2029-11-15 | 40,630.0 | 24,180.3 | 684.0 | (9,191.9) | 45,000.0 | (4,063.0) | 1,015.8 | 12,959.9 | **(14,004.5)** | (10,649.0) | 94,488.3 / 65,436.3 |
| 2030-11-15 | 56,970.0 | 31,720.3 | 808.0 | (8,938.0) | 42,000.0 | (1,709.1) | 1,139.4 | 7,080.6 | **(11,567.3)** | (8,028.3) | 104,198.3 / 72,517.0 |
| 2031-11-15 | 73,620.0 | 38,653.6 | 860.2 | (7,604.2) | 38,000.0 | 7,362.0 | 1,104.3 | 5,697.1 | **(9,719.8)** | (6,157.4) | 112,010.9 / 78,214.0 |
| 2032-11-15 | 86,430.0 | 38,810.1 | 635.4 | (1,495.5) | 36,000.0 | 6,914.4 | 1,037.2 | 3,749.2 | **(2,887.8)** | (1,669.7) | 117,152.4 / 81,963.3 |
| 2033-11-15 | 96,350.0 | 36,494.8 | 424.4 | 4,388.1 | 38,000.0 | 5,781.0 | 963.5 | 6,015.8 | **2,154.1** | 1,136.9 | 125,402.2 / 87,979.1 |
| 2034-11-15 | 104,510.0 | 35,814.8 | 247.9 | 7,836.8 | 40,000.0 | 4,180.4 | 940.6 | 6,786.2 | **5,316.7** | 2,561.1 | 134,708.4 / 94,765.3 |
| 2035-11-15 | 111,580.0 | 35,961.4 | 120.3 | 9,792.1 | 42,000.0 | 2,231.6 | 892.6 | 6,681.6 | **7,311.0** | 3,214.4 | 143,871.2 / 101,446.9 |
| 2036-11-15 | 117,748.0 | 37,144.8 | 52.2 | 10,567.9 | 45,500.0 | 588.7 | 942.0 | 7,208.9 | **7,890.9** | 3,166.7 | 153,757.1 / 108,655.8 |

Terminal revenue is $122,457.9; D&A $38,630.6; customer-funding cost $34.2; capex $43,739.7; working-capital investment $612.3; other reinvestment $979.7; net investment $6,701.1; and owner cash $9,041.3.

Explicit PV is $(38,231.2), terminal PV $65,258.1 and excess assets $2,206.1, producing equity value **$29,233.0 million or $89.62/share**.

### O2 — Contracted build

| Period end | Revenue | D&A | Customer-funding cost | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash | Ending IC / debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 11,366.0 | 6,621.0 | 171.2 | (3,339.0) | 42,500.0 | (8,524.5) | 284.2 | 20,154.4 | **(10,823.2)** | (9,878.8) | 51,851.6 / 34,345.2 |
| 2028-11-15 | 21,715.0 | 15,687.0 | 431.4 | (9,344.0) | 44,000.0 | (4,343.0) | 434.3 | 17,795.9 | **(15,952.5)** | (13,290.0) | 76,255.9 / 52,141.1 |
| 2029-11-15 | 33,025.0 | 22,793.6 | 563.9 | (12,485.2) | 38,000.0 | (1,651.3) | 495.4 | 10,245.8 | **(16,289.9)** | (12,386.9) | 90,306.4 / 62,386.9 |
| 2030-11-15 | 41,310.0 | 28,687.0 | 614.3 | (15,198.6) | 30,000.0 | 0 | 495.7 | 1,319.0 | **(15,688.4)** | (10,888.6) | 92,115.2 / 63,705.8 |
| 2031-11-15 | 47,220.0 | 33,367.0 | 614.3 | (17,469.4) | 24,000.0 | 7,083.0 | 472.2 | (1,321.2) | **(16,978.8)** | (10,755.9) | 90,303.4 / 62,384.7 |
| 2032-11-15 | 48,980.0 | 30,790.1 | 398.1 | (14,315.3) | 18,000.0 | 5,877.6 | 391.8 | (4,754.9) | **(12,549.6)** | (7,256.4) | 83,782.8 / 57,629.8 |
| 2033-11-15 | 49,540.0 | 25,454.8 | 218.7 | (8,654.1) | 17,000.0 | 3,963.2 | 346.8 | (3,022.4) | **(7,531.7)** | (3,974.9) | 79,638.0 / 54,607.4 |
| 2034-11-15 | 50,192.5 | 21,841.4 | 97.8 | (4,604.2) | 17,000.0 | 3,011.6 | 301.2 | (1,114.8) | **(4,190.2)** | (2,018.5) | 78,109.3 / 53,492.6 |
| 2035-11-15 | 50,537.5 | 19,478.1 | 5.8 | (2,136.5) | 18,500.0 | 3,032.3 | 252.7 | 1,682.2 | **(2,761.2)** | (1,214.0) | 80,416.1 / 55,174.8 |
| 2036-11-15 | 51,347.5 | 18,416.8 | 0 | (792.8) | 19,100.0 | 256.7 | 256.7 | 872.7 | **(1,116.8)** | (448.2) | 81,612.8 / 56,047.4 |

Terminal owner cash is $(944.3). Explicit PV is $(72,112.1), terminal PV $(5,776.9), and excess assets $2,206.1. Unfloored equity is **$(75,682.9), or $(232.02)/share**; reported value remains **$0**.

### O3 — Capacity trap

| Period end | Revenue | D&A | Customer-funding cost | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash | Ending IC / debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 9,720.0 | 5,971.0 | 171.2 | (4,545.1) | 35,000.0 | (8,748.0) | 194.4 | 14,930.9 | **(10,089.7)** | (9,209.2) | 44,688.3 / 29,121.7 |
| 2028-11-15 | 18,940.0 | 13,347.0 | 438.2 | (10,484.3) | 32,000.0 | (5,682.0) | 378.8 | 9,734.8 | **(14,099.3)** | (11,746.1) | 58,038.2 / 38,856.5 |
| 2029-11-15 | 29,390.0 | 18,287.0 | 611.6 | (13,491.5) | 25,000.0 | (2,939.0) | 587.8 | 3,180.7 | **(14,672.6)** | (11,157.1) | 62,400.0 / 42,037.2 |
| 2030-11-15 | 35,840.0 | 22,013.6 | 701.3 | (16,456.4) | 18,000.0 | (716.8) | 645.1 | (2,979.1) | **(15,350.2)** | (10,653.8) | 58,314.7 / 39,058.2 |
| 2031-11-15 | 37,200.0 | 24,613.6 | 723.2 | (19,296.4) | 12,000.0 | 8,184.0 | 558.0 | (2,823.2) | **(18,248.0)** | (11,559.9) | 54,443.1 / 36,234.9 |
| 2032-11-15 | 36,100.0 | 20,556.7 | 473.4 | (15,407.2) | 6,000.0 | 7,220.0 | 433.2 | (5,034.1) | **(13,537.8)** | (7,827.7) | 47,539.5 / 31,200.8 |
| 2033-11-15 | 34,100.0 | 14,788.1 | 253.0 | (9,467.8) | 6,000.0 | 5,456.0 | 341.0 | (2,181.1) | **(8,657.8)** | (4,569.2) | 44,548.4 / 29,019.7 |
| 2034-11-15 | 33,100.0 | 11,354.8 | 86.5 | (5,553.1) | 7,000.0 | 3,972.0 | 231.7 | (110.2) | **(5,512.2)** | (2,655.3) | 44,397.4 / 28,909.5 |
| 2035-11-15 | 33,500.0 | 9,171.4 | 0 | (2,948.2) | 7,500.0 | 1,675.0 | 167.5 | 124.7 | **(2,994.5)** | (1,316.6) | 44,568.4 / 29,034.3 |
| 2036-11-15 | 34,090.0 | 8,123.4 | 0 | (1,527.3) | 8,100.0 | 34.1 | 102.3 | 82.4 | **(1,557.9)** | (625.2) | 44,681.3 / 29,116.6 |

Terminal owner cash is $(1,540.5). Explicit PV is $(71,320.2), terminal PV $(7,222.0), and excess assets $2,206.1. Unfloored equity is **$(76,336.1), or $(234.02)/share**; reported value remains **$0**.

### O4 — Delivery break

The corrected stub reduces cash available at the restructuring date by $4,929.7 million. The customer-funding cost reduces six-month pre-event owner cash by approximately $143.6 million. The recovery haircuts and claims remain unchanged.

Unfloored value declines from $(32.01) to **$(45.42)/share**. The common-equity floor continues to produce **$0**.

The reproduced calculations and inputs are in [04-refute-recompute.ps1](<C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261115T074402Z-e6fe/workings/04-refute-recompute.ps1>).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | The $6,015.3m valuation-stub prepayment source extrapolated Q3 deal coverage to all capex and exceeded the annual $10bn prepayment point estimate. Replace with $1,085.5m [J/D] based on the disclosed target and 9M cash-flow source. | Partly confirmed: original assumption unsupported; exact receipt timing unavailable | **Yes** | O1 **$(15.11)** estimate; O2 **$0 reported** (unfloored $(15.11)); O3 **$0** (unfloored $(15.11)); O4 **$0** (unfloored $(12.99)); weighted **$(3.63)** estimate |
| **R2** | Assumption | The model depreciated $12,500.4m of reported assets not yet in use from the beginning of period 1. Filed policy starts depreciation only when ready for intended use. Separate in-service assets from WIP and use a half-year commissioning convention. | Confirmed | **Yes** | O1 **+$1.64** estimate; O2 **$0** (unfloored +$1.88); O3 **$0** (unfloored +$1.44); O4 $0; weighted **+$0.39** estimate |
| **R3** | Assumption | Q3 included $58.7m of financing cost on customer advances and supplier arrangements, but the forecast charged debt interest only. Add an estimated 3.052% operating-funding cost to negative NWC. | Confirmed as an omission; rate partly estimated | **Yes** | O1 **$(9.21)** estimate; O2 **$0** (unfloored $(6.61)); O3 **$0** (unfloored $(7.30)); O4 **$0** (unfloored $(0.42)); weighted **$(2.21)** estimate |
| **R4** | Assumption | Uniform 319/365 allocation of 2027 guidance may overstate period-1 revenue because commissioning and profitability are back-weighted, but quarterly guidance is absent. | Unresolved | **No** | Cannot compute without quarterly commissioning, acceptance and revenue schedules |
| **R5** | Outside discrepancy | F-2 debt is $14,190.8m, while Note 12’s amortized-cost table totals $14,162.8m. The model explicitly uses the balance-sheet debt lines, so its input follows its stated definition. | Rejected as a model error | **No** | **$0** |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform scale | $112.30 | **$89.62** |
| O2 Contracted build | $0.00; unfloored $(212.18) | **$0.00**; unfloored **$(232.02)** |
| O3 Capacity trap | $0.00; unfloored $(213.05) | **$0.00**; unfloored **$(234.02)** |
| O4 Delivery break | $0.00; unfloored $(32.01) | **$0.00**; unfloored **$(45.42)** |
| **Probability-weighted value** | **$26.95** | **$21.51** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 24% → 24% | $112.30 → **$97.19** |
| R1 | O2 | 46% → 46% | $0 → **$0**; unfloored $(212.18) → $(227.29) |
| R1 | O3 | 22% → 22% | $0 → **$0**; unfloored $(213.05) → $(228.16) |
| R1 | O4 | 8% → 8% | $0 → **$0**; unfloored $(32.01) → $(45.00) |
| R2 | O1 | 24% → 24% | $97.19 → **$98.83** |
| R2 | O2 | 46% → 46% | $0 → **$0**; unfloored $(227.29) → $(225.41) |
| R2 | O3 | 22% → 22% | $0 → **$0**; unfloored $(228.16) → $(226.72) |
| R2 | O4 | 8% → 8% | $0 → **$0**; unfloored unchanged at $(45.00) |
| R3 | O1 | 24% → 24% | $98.83 → **$89.62** |
| R3 | O2 | 46% → 46% | $0 → **$0**; unfloored $(225.41) → $(232.02) |
| R3 | O3 | 22% → 22% | $0 → **$0**; unfloored $(226.72) → $(234.02) |
| R3 | O4 | 8% → 8% | $0 → **$0**; unfloored $(45.00) → $(45.42) |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform scale** | **24%** | **$89.62** |
| **O2** | **Contracted build** | **46%** | **$0.00** |
| **O3** | **Capacity trap** | **22%** | **$0.00** |
| **O4** | **Delivery break** | **8%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$21.51** |