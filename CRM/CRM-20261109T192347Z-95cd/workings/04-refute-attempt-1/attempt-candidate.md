# CRM refutation

Four findings are applied. The corrected probability-weighted scenario value is **$263.95 per share**, versus **$240.29** in the model. Outcome definitions and probabilities are unchanged.

All dollar amounts are USD millions except per-share values. The valuation date remains **November 9, 2026**; the security is Salesforce, Inc. common stock, ticker **CRM**, listed on the NYSE.

## Findings

### R1 — Contract-cost amortization was omitted from owner cash

Confirmed calculation error; applied.

Salesforce reports two separate cash-flow adjustments:

- Conventional depreciation and amortization.
- Amortization of capitalized contract-acquisition costs.

The latter is included in sales and marketing expense and therefore reduces net income, but the model did not add it back. At the same time, the model deducted the gross cash paid to capitalize commissions. That double-counted the amortization expense.

Salesforce’s latest 10-Q reports $1,173 million of contract-cost amortization and $1,057 million of gross capitalized contract costs in the first half. It explicitly says the amortization is in sales and marketing expense. [Salesforce Q2 FY2027 Form 10-Q, cash-flow statement and Note 1, “Costs Capitalized to Obtain Revenue Contracts”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

The exact TTM correction is:

\[
9{,}662+3{,}922+2{,}281-596-(-3{,}562)-3{,}097
=\mathbf{15{,}734}.
\]

The earlier bridge produced $13,453 million because it omitted the $2,281 million amortization add-back.

The earlier normalized owner cash of $7,210 million likewise becomes **$9,491 million**, or **21.60% of revenue**, before borrowing.

For the forecasts, I rolled the contract-cost asset rather than deducting gross commission capitalization twice. The opening balance is $4,944 million, or **10.894667%** of the $45,380 million annualized revenue run rate. Net contract-cost investment is therefore:

\[
10.894667\%\times(Revenue_t-Revenue_{t-1}).
\]

This is equivalent to adding back forecast contract-cost amortization and subtracting gross commission capitalization.

Sequential value effects:

- O1: **+$53.89**
- O2: **+$33.94**
- O3: **+$40.54**
- O4: **+$15.85**
- O5 and O6: reported value unchanged at zero because the equity floor still binds
- Weighted: **+$36.86**

### R2 — O1’s AI partition test used the wrong calculation

Confirmed calculation error; applied with no valuation effect.

The partition requires qualifying AI, data, premium-edition and consumption revenue to supply at least half of cumulative organic revenue growth. The model instead calculated:

\[
Data_{P10}/Data_0-1=229.93\%
\]

and compared that growth rate with 50%.

The correct Data-only contribution is:

\[
\frac{47{,}748.2-14{,}472.0}
     {(67{,}683.0+47{,}748.2+2{,}429.5)-45{,}380.0}
=\mathbf{45.91\%}.
\]

Data alone misses the threshold by **$2,964.2 million**. Because the partition’s qualifying numerator also includes Agentforce Apps and premium-edition revenue within the Apps category, the corrected O1 representative path explicitly assigns at least $3.0 billion of modeled Apps growth to those qualifying products. This is a **path judgment**, not a disclosed company fact; Salesforce does not publish the necessary comparable product revenue bridge.

Total revenue, gross margin, operating margin and cash flow do not change, so the signed per-share effect is **$0.00**. The correction makes the tested variable explicit rather than treating Data’s growth rate as the required share.

### R3 — Finite purchased-intangible amortization was perpetuated

Confirmed assumption finding; applied.

The model’s D&A remained 4.5%–6.5% of terminal revenue. Much of current D&A is purchased-intangible amortization, which is finite. Salesforce reported a 5.4-year weighted remaining life at January 31, 2026 and expected amortization falling from $1,842 million in FY2027 to $448 million in FY2031, with $1,299 million thereafter. [Salesforce FY2026 Form 10-K, Note 8, “Intangible Assets Acquired Through Business Combinations and Goodwill,” expected-amortization table](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm).

Corrections:

- O1, O2 and O4, which have no recurring acquisitions after Braze in their schedules: D&A/revenue fades from its P5 ratio to the terminal capex ratio by P10; terminal D&A equals capex.
- O3: D&A fades toward capex plus 40% of acquisition consideration. The 40% is a labeled judgment based on Informatica’s $3,818 million amortizable identifiable intangibles relative to approximately $9.6 billion of consideration, or 39.8%.

Sequential effects after R1:

- O1: **−$23.75**
- O2: **−$12.70**
- O3: **−$8.19**
- O4: **−$3.86**
- Weighted: **−$13.11**

### R4 — O4 retained excess terminal returns after its moat failed

Confirmed assumption finding; applied.

Platform Bypass specifically assumes that external agents and suites erode Salesforce’s switching costs and Salesforce-specific ecosystem control. It therefore cannot rely on those moats for a terminal return on new capital above the 9.27% hurdle.

The corrected terminal O4 net investment is $450.1 million, making:

\[
g/\text{reinvestment rate}=9.27\%
\]

and balance-sheet incremental RONIC **9.18%**. The original corrected-for-accounting path would otherwise have produced a 26.17% incremental return despite the outcome’s moat erosion.

Effect:

- O4: **−$0.75**
- Weighted: **−$0.09**

### R5 — Zero distress recovery is not established

Unresolved; not applied.

Removing accounting goodwill and acquired intangibles from book assets does not prove that the operating software, customer relationships and configured workflows have no going-concern sale value. That is particularly important for O5, where the business restructures rather than liquidates.

No sourced valuation of the operating assets or creditor claims waterfall exists. The model’s zero common recovery therefore remains a labeled judgment, not a fact. Its effect cannot be computed without a sale value, administrative claims and debt-priority analysis. A recovery \(X\) at event period \(t\) would add:

\[
\frac{X}{789.6(1.0927)^t}
\]

to that outcome’s per-share value before probability weighting.

### R6 — The valuation-date diluted share count remains estimated

Unresolved; not applied.

The August release said final settlement of the $25 billion ASR was expected in October 2026, but also stated that its guidance share counts excluded the final settlement. No subsequent Salesforce filing disclosed the final share delivery by the valuation date. [Salesforce Q2 FY2027 release, Guidance, ASR notes](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx).

The 789.6 million denominator remains the best-supported estimate. Each additional one million shares would change the corrected values approximately as follows:

- O1: **−$0.65**
- O2: **−$0.31**
- O3: **−$0.19**
- O4: **−$0.07**
- Weighted: **−$0.33**

### R7 — O1 and O2 terminal returns remain weakly sized

Unresolved; not applied.

After correcting the accounting, O1 and O2 have terminal \(g/\)reinvestment returns of 241.18% and 155.34%. Their structural switching-cost moat can support returns above the hurdle, and ongoing R&D and selling expenses remain expensed in NOPAT, but no primary evidence quantifies returns of this magnitude.

I found no evidence-based replacement return, so changing it would substitute an arbitrary value for another judgment. The uncertainty remains explicit rather than being applied.

## Corrections

### Constants and independently verified checks

**Constants:** \(r=4.86\%+4.41\%=9.27\%\); Treasury observation November 6, 2026; ERP observation November 1, 2026; valuation date November 9, 2026; diluted shares 789.6 million; excess assets $11,627 million; \(L=39,288/66,039=59.49211829\%\).

The Treasury table’s latest available 10-year nominal par yield was 4.86%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 6, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41%. [Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Decimal smoke test: \(10/4=2.5\). Probability total: **1.000000000**. The hurdle rate and probability total were correct.

### Rechecked TTM baseline

| Line | FY2026 | Current six months | Prior-year six months | TTM | Classification |
|---|---:|---:|---:|---:|---|
| Revenue | 41,525 | 22,478 | 20,065 | **43,938** | Derived |
| Net income attributable to common | 7,457 | 5,633 | 3,428 | **9,662** | Derived |
| Conventional D&A | 3,631 | 1,951 | 1,660 | **3,922** | Derived |
| Capex | 594 | 316 | 314 | **596** | Derived |
| Core working-capital investment | (2,030) | (1,678) | (146) | **(3,562)** | Derived |
| Gross contract-cost capitalization | 2,811 | 1,057 | 771 | **3,097** | Derived |
| Contract-cost amortization | 2,197 | 1,173 | 1,089 | **2,281** | Derived |
| Owner cash before borrowing, original | — | — | — | **13,453** | Derived; erroneous bridge |
| Owner cash before borrowing, corrected | — | — | — | **15,734** | Derived |

The first five years’ gross contract capitalization and amortization were also rechecked:

| Fiscal year | Gross capitalization | Amortization | Net contract-asset investment |
|---|---:|---:|---:|
| 2022 | 2,283 | 1,348 | 935 |
| 2023 | 2,345 | 1,668 | 677 |
| 2024 | 1,872 | 1,925 | (53) |
| 2025 | 2,121 | 2,095 | 26 |
| 2026 | 2,811 | 2,197 | 614 |
| TTM | 3,097 | 2,281 | 816 |

Sources are the consolidated cash-flow statements in the FY2024, FY2025 and FY2026 Forms 10-K and the latest 10-Q. [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm), [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

### Period-1 retest

Period 1 ends November 9, 2027. The FY2027 guidance is not coterminous with P1; it covers only through January 31, 2027. The model correctly used 83/92 of the guided fourth quarter and forecast the subsequent FY2028 quarters.

| Outcome | Revenue | GAAP operating margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|
| O1 | 51,801.6 | 21.0% | 777.0 | 4,247.7 | 23.0% |
| O2 | 49,780.7 | 20.5% | 746.7 | 4,231.4 | 23.0% |
| O3 | 48,577.8 | 19.0% | 728.7 | 4,372.0 | 23.0% |
| O4 | 47,003.9 | 18.0% | 705.1 | 3,995.3 | 23.0% |
| O5 | 46,300.0 | 12.0% | 463.0 | 4,167.0 | 23.0% |
| O6 | 20,000.0 | (10.0%) | 0 | 800.0 | 0% |
| FY2027 guidance comparator | 46,250 midpoint | 20.1% | ≈693.8 / 1.5% | Not guided | 22.3% |
| Latest-quarter annualized comparator | 45,380 | 21.56% normalized | 684.0 | 3,864.0 | — |

The company’s sourced FY2027 guidance is revenue of $46.1–$46.4 billion, GAAP operating margin of 20.1%, capex near 1.5% of revenue and a 22.3% tax rate. [Salesforce Q2 FY2027 release, Guidance tables](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx).

The previously stated deviation justifications remain valid:

- O1’s higher revenue is part of its defining agentic-control mechanism.
- O4’s lower margin reflects substitution arriving before cost reductions.
- O5 and O6 are distress mechanisms rather than ordinary guidance cases.

Contentful and Fin cash consideration remains deducted in the pro-forma excess-cash calculation. Braze consideration remains in P1 other reinvestment because its announced closing is in FY2028. The Braze filing describes $5.66 billion of enterprise value and $47.50 cash per share; treating enterprise value as the net acquisition cash use remains reasonable because the acquired cash and securities accompany the business. [Braze/Salesforce transaction announcement, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015850/dp254600_ex9902.htm); [Braze Q2 FY2027 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm).

## Corrected owner-cash schedules

The corrected bridge is:

\[
NI+D\&A-capex-WC\ investment-net\ contract\ asset\ investment
-acquisition\ consideration+net\ borrowing.
\]

Equivalently:

\[
NI+D\&A+contract\ amortization-capex-WC
-gross\ contract\ capitalization-acquisitions+borrowing.
\]

Period \(t\) ends November 9 in 2026+\(t\).

### O1 — Agentic Control

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 51,801.6 | 6,924.2 | 4,247.7 | 777.0 | (518.0) | 6,359.6 | 1,410.5 | 5,963.8 |
| 2 | 58,730.3 | 8,608.1 | 4,581.0 | 881.0 | (587.3) | 754.9 | (2,101.5) | 10,039.1 |
| 3 | 66,200.0 | 10,673.5 | 4,832.6 | 993.0 | (595.8) | 813.8 | (2,154.6) | 12,140.5 |
| 4 | 73,817.7 | 13,020.9 | 5,019.6 | 1,107.3 | (664.4) | 829.9 | (2,229.0) | 14,538.7 |
| 5 | 81,384.6 | 15,536.8 | 5,127.2 | 1,220.8 | (651.1) | 824.4 | (2,220.9) | 17,049.0 |
| 6 | 88,908.2 | 18,217.6 | 4,747.7 | 1,333.6 | (711.3) | 819.7 | (1,966.6) | 19,556.7 |
| 7 | 96,384.5 | 20,680.0 | 4,221.6 | 1,445.8 | (674.7) | 814.5 | (1,568.2) | 21,747.8 |
| 8 | 103,855.2 | 23,240.0 | 3,551.8 | 1,557.8 | (727.0) | 813.9 | (1,134.6) | 24,012.5 |
| 9 | 111,571.5 | 25,957.1 | 2,744.7 | 1,673.6 | (669.4) | 840.7 | (535.3) | 26,321.6 |
| 10 | 119,680.7 | 28,867.2 | 1,795.2 | 1,795.2 | (718.1) | 883.5 | 98.4 | 28,800.2 |

### O2 — Workflow Incumbent

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 49,780.7 | 6,405.8 | 4,231.4 | 746.7 | (398.2) | 6,139.4 | 1,342.5 | 5,491.7 |
| 2 | 53,806.6 | 7,343.4 | 4,358.3 | 807.1 | (430.5) | 438.6 | (2,107.9) | 8,778.6 |
| 3 | 57,487.7 | 8,402.5 | 4,426.6 | 862.3 | (459.9) | 401.0 | (2,155.5) | 9,870.1 |
| 4 | 61,217.5 | 9,607.2 | 4,468.9 | 918.3 | (428.5) | 406.3 | (2,125.5) | 11,054.4 |
| 5 | 64,617.3 | 10,805.8 | 4,458.6 | 969.3 | (452.3) | 370.4 | (2,124.6) | 12,252.5 |
| 6 | 67,988.0 | 11,789.4 | 3,956.9 | 1,019.8 | (407.9) | 367.2 | (1,771.5) | 12,995.6 |
| 7 | 71,094.5 | 12,732.7 | 3,369.9 | 1,066.4 | (426.6) | 338.5 | (1,422.8) | 13,701.5 |
| 8 | 74,090.3 | 13,663.7 | 2,711.7 | 1,111.4 | (370.5) | 326.4 | (978.3) | 14,329.8 |
| 9 | 76,982.5 | 14,578.6 | 1,986.1 | 1,154.7 | (384.9) | 315.1 | (536.2) | 14,943.7 |
| 10 | 79,987.6 | 15,521.4 | 1,199.8 | 1,199.8 | (399.9) | 327.4 | (43.2) | 15,550.8 |

### O3 — Acquisition Treadmill

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 48,577.8 | 5,654.9 | 4,372.0 | 728.7 | (242.9) | 6,008.4 | 1,262.5 | 4,795.2 |
| 2 | 51,868.0 | 5,565.3 | 4,927.5 | 829.9 | (259.3) | 6,358.5 | 1,190.8 | 4,754.5 |
| 3 | 55,596.2 | 5,937.9 | 5,448.4 | 889.5 | (222.4) | 7,406.2 | 1,561.6 | 4,874.6 |
| 4 | 59,618.1 | 6,592.0 | 5,842.6 | 1,013.5 | (238.5) | 8,438.2 | 2,005.3 | 5,226.7 |
| 5 | 64,078.9 | 7,351.3 | 6,087.5 | 1,089.3 | (192.2) | 9,486.0 | 2,555.5 | 5,611.2 |
| 6 | 69,059.5 | 8,158.0 | 6,283.3 | 1,174.0 | (207.2) | 10,542.6 | 3,109.1 | 6,041.0 |
| 7 | 74,560.4 | 9,127.4 | 6,546.8 | 1,342.1 | (149.1) | 11,599.3 | 3,715.6 | 6,597.4 |
| 8 | 80,581.9 | 10,193.2 | 6,812.4 | 1,450.5 | (161.2) | 12,656.0 | 4,243.5 | 7,303.8 |
| 9 | 84,624.4 | 10,961.1 | 6,986.5 | 1,523.2 | (169.2) | 13,440.4 | 4,645.1 | 7,798.3 |
| 10 | 88,688.3 | 11,745.1 | 7,196.4 | 1,596.4 | (177.4) | 14,442.8 | 5,155.2 | 8,234.9 |

### O4 — Platform Bypass

| P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 1 | 47,003.9 | 5,062.7 | 3,995.3 | 705.1 | 0 | 5,836.9 | 1,515.1 | 4,031.1 |
| 2 | 47,513.5 | 3,916.9 | 3,896.1 | 712.7 | 237.6 | 55.5 | (1,719.5) | 5,087.7 |
| 3 | 46,925.8 | 2,394.7 | 3,660.2 | 657.0 | 469.3 | (64.0) | (1,545.6) | 3,447.1 |
| 4 | 45,891.9 | 956.1 | 3,350.1 | 642.5 | 917.8 | (112.6) | (1,131.8) | 1,726.7 |
| 5 | 44,434.8 | 581.2 | 3,021.6 | 577.7 | 888.7 | (158.7) | (1,019.7) | 1,275.5 |
| 6 | 42,608.1 | 1,194.2 | 2,445.7 | 553.9 | 639.1 | (199.0) | (863.6) | 1,782.2 |
| 7 | 40,858.4 | 1,750.5 | 1,912.2 | 531.2 | 408.6 | (190.6) | (691.9) | 2,221.6 |
| 8 | 39,586.7 | 2,290.2 | 1,433.0 | 514.6 | 316.7 | (138.6) | (440.4) | 2,590.1 |
| 9 | 38,750.2 | 2,529.1 | 992.0 | 503.8 | 232.5 | (91.1) | (206.4) | 2,669.6 |
| 10 | 38,321.4 | 2,789.6 | 574.8 | 498.2 | 191.6 | (46.7) | 40.6 | 2,761.9 |

Negative other reinvestment in O4 represents release of the modeled contract-cost asset as revenue contracts shrink.

### Distress schedules

| Outcome/P | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O5/P1 | 46,300.0 | 2,463.0 | 4,167.0 | 463.0 | 926.0 | 5,760.2 | 1,774.2 | 1,255.0 |
| O5/P2 | 43,000.0 | (313.7) | 3,870.0 | 430.0 | 1,290.0 | (359.5) | (1,493.0) | 702.8 |
| O5/P3 | 38,000.0 | (4,274.2) | 3,040.0 | 190.0 | 1,520.0 | (544.7) | 0 | (2,399.4) |
| O6/P1 | 20,000.0 | (4,357.3) | 800.0 | 0 | 1,000.0 | (2,765.1) | 0 | (6,792.2) |

O5’s corrected discounted pre-event cash is $(102.0) million, or $(0.13) per share before the floor. O6’s corrected wind-down cash is $(6,216.0) million, or $(7.87) per share. Both reported values remain zero.

## Corrected terminal economics and valuation

| Outcome | Terminal revenue | Margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Borrowing | Owner cash | Reinvestment rate | \(g/\)reinvestment | Incremental RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 125,664.7 | 32.5% | 1,885.0 | 1,885.0 | (628.3) | 1,280.3 | 651.9 | 387.9 | 30,096.6 | 2.07% | 241.18% | 229.70% |
| O2 | 82,787.1 | 27.0% | 1,241.8 | 1,241.8 | (331.1) | 718.9 | 387.8 | 230.7 | 15,948.1 | 2.25% | 155.34% | 150.09% |
| O3 | 91,349.0 | 21.5% | 3,188.1 | 1,644.3 | (182.7) | 4,149.4 | 2,422.9 | 1,441.4 | 10,965.9 | 16.02% | 18.73% | 18.18% |
| O4 | 38,704.6 | 14.0% | 580.6 | 580.6 | 116.1 | 334.0 | 450.1 | 267.8 | 2,646.9 | 10.79% | **9.27%** | 9.18% |

| Outcome | PV explicit cash | PV terminal | Excess assets | Equity value | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 | 103,031.0 | 290,456.3 | 11,627.0 | 405,114.3 | **$513.06** |
| O2 | 70,752.0 | 113,900.2 | 11,627.0 | 196,279.2 | **$248.58** |
| O3 | 36,969.7 | 72,072.4 | 11,627.0 | 120,669.1 | **$152.82** |
| O4 | 18,478.4 | 13,189.4 | 11,627.0 | 43,294.8 | **$54.83** |
| O5 | (102.0) | — | 0 | (102.0) before floor | **$0.00** |
| O6 | (6,216.0) | — | 0 | (6,216.0) before floor | **$0.00** |

## Other tests

- Independent pre-correction recomputation matched every modeled outcome and the $240.29 weighted value to the cent.
- Corrected operating balance sheets roll exactly; maximum detected balance error was $0.00 million.
- The P5-ratio hold values were independently reproduced: O1 $461.43, O2 $229.30, O3 $88.92 and O4 $22.94. These remain sensitivities rather than corrections.
- The ordered partition remains exclusive and exhaustive: O6, O5, O4, O1, O3, then residual O2. O1’s below-35% acquired-growth condition cannot overlap O3’s at-least-50% condition; O2 covers the interval and all other residuals.
- No probability rationale contradicted primary evidence, so no probability changed.
- The switching-cost classification holds: configured workflows, data models, integrations, retraining and operational risk create a current barrier. The Salesforce-specific ecosystem also remains a valid outcome-dependent distribution barrier. No protected-IP, network-effect, brand or cost moat was reinstated.
- No filing or company release published after the November 9, 2026 valuation date exists to incorporate; the latest relevant SEC filing reviewed was the October 20 Braze transaction 8-K.

## Source register

All sources were retrieved November 9, 2026 at approximately 14:42 CST.

| Publisher and source | Precise locator | Use |
|---|---|---|
| Salesforce, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm) | Consolidated Statements of Cash Flows; Note 1, contract costs; Note 7, Informatica; Note 8, intangible-assets and expected-amortization tables | Reported history, contract accounting, terminal D&A |
| Salesforce, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm) | Balance sheets; statements of operations and cash flows; Note 1, “Costs Capitalized to Obtain Revenue Contracts”; business-combination commitments | TTM, contract-cost correction, balance sheet |
| Salesforce, [Q2 FY2027 results](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Second-Quarter-Fiscal-2027-Results/default.aspx) | Financial Highlights; Guidance; GAAP/non-GAAP reconciliation; ASR notes | Guidance, run rate, acquired-intangible amortization and shares |
| Salesforce, [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm) | Consolidated Statements of Cash Flows | FY2022–FY2024 contract capitalization and amortization |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 6, 2026 row, 10-year column | 4.86% Treasury yield |
| Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout ERP | 4.41% ERP |
| Braze, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm) | Balance sheet and shares outstanding | Braze cash and securities |
| Salesforce and Braze, [transaction announcement, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015850/dp254600_ex9902.htm) | “Transaction Details” | $5.66 billion enterprise value, $47.50 cash consideration |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Net income included contract-cost amortization, but the bridge omitted its add-back while deducting gross capitalization. Filed TTM amortization is $2,281 million. Correct by rolling the $4,944 million contract asset. | Confirmed | Yes | O1 **+$53.89**; O2 **+$33.94**; O3 **+$40.54**; O4 **+$15.85**; O5/O6 reported **$0.00**; weighted **+$36.86**, central estimates |
| **R2** | Calculation error | O1 compared Data’s 229.93% cumulative growth rate with a 50% contribution-share threshold. Data supplies only 45.91% of modeled organic growth, a $2,964.2 million shortfall. Corrected by explicitly forecasting qualifying Agentforce/premium revenue within Apps. | Confirmed | Yes | **$0.00** for O1 and weighted value; revenue and economics unchanged |
| **R3** | Assumption | Terminal D&A perpetuated finite acquired-intangible amortization despite a 5.4-year remaining life and filed declining amortization schedule. Fade D&A to sustainable replacement levels; use 40% of acquisition consideration as O3 amortizable investment. | Confirmed | Yes | O1 **−$23.75**; O2 **−$12.70**; O3 **−$8.19**; O4 **−$3.86**; weighted **−$13.11**, estimates |
| **R4** | Assumption | O4’s corrected accounting otherwise produced excess terminal returns after the outcome had eroded its switching-cost and ecosystem moats. Set \(g/\)reinvestment return to \(r\). | Confirmed | Yes | O4 **−$0.75**; weighted **−$0.09**, estimate |
| **R5** | Assumption | Zero common recovery is not established by removing goodwill and intangibles from book assets; O5 retains a going concern. | Unresolved | No | Cannot compute without operating-asset sale value and creditor waterfall; formula supplied above |
| **R6** | Assumption | 789.6 million diluted shares remains an estimate because final ASR settlement shares were not filed by the valuation date. | Unresolved | No | Per additional 1 million shares: O1 **−$0.65**, O2 **−$0.31**, O3 **−$0.19**, O4 **−$0.07**, weighted **−$0.33**, estimates |
| **R7** | Assumption | O1/O2 terminal returns remain much higher than the hurdle. Switching costs provide a qualifying barrier, but primary evidence does not size the return. | Unresolved | No | Cannot compute without an evidence-based replacement return or capitalized growth-cost schedule |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Agentic Control | $482.93 | **$513.06** |
| O2 Workflow Incumbent | $227.34 | **$248.58** |
| O3 Acquisition Treadmill | $120.48 | **$152.82** |
| O4 Platform Bypass | $43.59 | **$54.83** |
| O5 Debt Restructuring | $0.00 | **$0.00** |
| O6 Liquidation | $0.00 | **$0.00** |
| Probability-weighted | $240.29 | **$263.95** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 23.0% → 23.0% | $482.93 → $536.81 |
| R1 | O2 | 45.0% → 45.0% | $227.34 → $261.28 |
| R1 | O3 | 18.0% → 18.0% | $120.48 → $161.01 |
| R1 | O4 | 12.0% → 12.0% | $43.59 → $59.44 |
| R1 | O5 | 1.5% → 1.5% | $0.00 → $0.00; unfloored $(4.26) → $(0.13) |
| R1 | O6 | 0.5% → 0.5% | $0.00 → $0.00; unfloored $(11.08) → $(7.87) |
| R2 | O1 | 23.0% → 23.0% | $536.81 → $536.81 |
| R3 | O1 | 23.0% → 23.0% | $536.81 → $513.06 |
| R3 | O2 | 45.0% → 45.0% | $261.28 → $248.58 |
| R3 | O3 | 18.0% → 18.0% | $161.01 → $152.82 |
| R3 | O4 | 12.0% → 12.0% | $59.44 → $55.58 |
| R4 | O4 | 12.0% → 12.0% | $55.58 → $54.83 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic Control | 23.0% | **$513.06** |
| O2 | Workflow Incumbent | 45.0% | **$248.58** |
| O3 | Acquisition Treadmill | 18.0% | **$152.82** |
| O4 | Platform Bypass | 12.0% | **$54.83** |
| O5 | Debt Restructuring | 1.5% | **$0.00** |
| O6 | Liquidation | 0.5% | **$0.00** |
| **Total / weighted scenario value** |  | **100.0%** | **$263.95** |