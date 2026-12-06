# Cadence Design Systems | Model

**Constants** — `r = 0.0508 + 0.0462 = 0.0970`, using the newest available [U.S. Treasury nominal 10-year par yield, December 3, 2026, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve) and [Damodaran’s December 1, 2026 implied U.S. equity risk premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Valuation date **December 4, 2026**. Diluted common shares **275.909 million**, estimated. Excess assets **$1.325913 billion**, estimated. Debt share `L = 2.650000 / 8.120243 = 32.63449%` as displayed. Units are **USD billions**, except shares, ratios and **USD per common share**. Sources were retrieved December 4, 2026.

## 1. Outcome schedules and valuations

### Opening cash, capital and period 1

Management’s October outlook puts Q4 FY2026 revenue at **$1.695–$1.725 billion**, GAAP operating margin at **30–31%**, full-year operating cash flow at about **$2.0 billion**, and Q4 repurchases at about **$0.4 billion**. Adding the **$1.710 billion** Q4 revenue midpoint to the reported nine months gives **$6.402 billion** for calendar FY2026. Estimated FY2026 GAAP operating margin is **28.6%**, within the **28.2–29.2%** annual guidance range. The model uses the Q4 revenue and margin midpoints for the remaining 27 days of 2026. It then adds FY2027 through December 4, using 26.7% of FY2027 revenue as the full Q4 seasonal share. The remaining 2026 stub contributes approximately **$0.502 billion** to P1. The FY2027 build uses the filed 69% Core EDA, 15% IP and 16% SD&A mix as its starting point. The **$4.2 billion** of next-12-month contracted revenue provides support for the recurring base. Renewals, new commitments and deliveries account for the rest. [Cadence Q3 FY2026 CFO commentary, pp. 1–2 and GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm), [Cadence Q3 FY2026 Form 10-Q, income statement and Note 3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm).

| ID | FY2027 revenue build | P1 revenue through Dec. 4 | P1 margin | What drives the departure from the Q4 run rate |
|---|---:|---:|---:|---|
| A | 7.346 | 7.272 | 29.3% | Qualified-flow expansion and IP growth. Development and integration costs absorb part of the additional revenue |
| B | 7.583 | 7.491 | 27.2% | More paid capacity and systems adoption alongside early compute and deployment costs |
| C | 7.148 | 7.090 | 26.2% | Sales still grow from the installed base. Interoperability work and weaker software expansion begin to reduce operating leverage |
| D | 6.938 | 6.897 | 26.0% | Initial China revenue loss and duplicated sales and compliance costs |
| F | 7.290 | 7.221 | 27.0% | Existing customers still renew and buy capacity, while defensive development and sales costs precede the larger loss of new programs |

The cash bridge starts with **$1.452020 billion** on September 30. I allocate **65/92** of projected Q4 operating cash of **$0.585564 billion**, less estimated capex of **$0.065 billion** and guided repurchases of **$0.400 billion**, to the period through December 4. That adds **$0.085181 billion** and gives opening cash of **$1.537201 billion**. The bridge assumes quarter-average timing, unchanged principal debt, and no material post-quarter acquisition cash flows. Reported cash movements through December 4 and the exact contemporaneous share count were unavailable. I keep the research share estimate and give the remaining repurchase budget no separate forecast cash-flow charge. Modeled owner cash covers that distribution capacity. [Cadence Q3 FY2026 Form 10-Q, cash-flow statement and Notes 5 and 8](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), [Cadence Q3 FY2026 CFO commentary, Q4 repurchase and FY2026 operating cash outlook](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm).

I retain **$0.300 billion** as opening operating cash and **$0.075 billion** as a foreign-access reserve. Cadence reported that 85% of September cash was held by foreign subsidiaries. The reserve represents estimated friction and uncertain access to part of that balance. The filing does not quantify trapped cash. I add **$0.091193 billion** of marketable securities and value the **$0.145037 billion** private investment portfolio at half of carrying value, reflecting limited evidence about saleability. The deferred-compensation trust offsets an employee obligation. Portfolio gains and deposit interest stay out of forecast earnings. [Cadence Q3 FY2026 Form 10-Q, Notes 12–14 and Item 2, Cash and Cash Equivalents](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm).

The September invested-capital denominator adds carrying debt to book equity and deducts cash above operating minimum and the full carrying values of the investment portfolios. I use **funded principal** for `L` and interest. The December opening operating balance is **$0.312341 billion** of net working capital, **$0.623678 billion** of PP&E, **$1.736610 billion** of acquired intangibles, **$4.926955 billion** of goodwill and **$0.501754 billion** of other net operating assets. Their sum, **$8.101338 billion**, is funded by **$2.650000 billion** of debt and **$5.451338 billion** of modeled operating equity. [Cadence Q3 FY2026 Form 10-Q, balance sheet and Notes 4–6, 12–14](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm).

### How the schedules work

- **Sales.** Core EDA software rolls retained contracted capacity forward and adds paid seats or usage, then applies realized price. Emulators and prototyping hardware use shipment and price indices. IP uses new design wins and license price plus lagged royalty-bearing shipments. SD&A uses retained and new capacity, price and project-services volume. Public disclosures support the drivers and starting mix. The model uses indexed volumes because Cadence does not disclose company-wide unit counts or comparable realized prices.
- **Margins.** EBIT deducts product and service delivery, cash R&D, selling, administration, SBC, integration and D&A. TTM GAAP R&D of **$2.042 billion**, or **33.3% of sales**, includes employee equity awards and depreciation. The forecast cash R&D row excludes those costs because they have separate rows. The Q4 guidance anchors opening costs, including the decline in restructuring expense from Q3. The P3–4 correction cuts hardware shipments, new EDA commitments and IP wins while engineering and selling costs respond with a lag. P5–6 recovery comes from deliveries and paid deployments returning, lower temporary cost pressure and the scheduled decline in legacy amortization. Mature margins include an annualized allowance for the modeled cycle costs.
- **Capital.** Working capital rolls receivables, inventories, prepaids, trade and operating accruals, deferred revenue and minimum cash. Hardware shipments drive inventory. Subscription billings drive deferred revenue. A–F retain operating cash at 4.7% of revenue after the opening date. PP&E rolls with capex and depreciation. Acquired technology rolls with the filed amortization schedule and new investment. I allocate 60% of modeled other investment to amortizable technology and 40% to goodwill and associated enduring rights. Current and long-term operating leases stay in operating assets and liabilities, with rent in costs. Pension and deferred compensation, deferred taxes, customer advances and ordinary accruals are operating. Notes and the drawn revolver are financing. September operating accruals lack a complete tax-payable breakdown, so the working-capital projections use a combined operating proxy.
- **Owner cash flow.** `NI + D&A − capex − ΔWC − other investment + net borrowing`. SBC remains in NI. Interest is charged on opening debt and debt maturities are refinanced. Negative net investment leads to proportional debt repayment in the base case. The no-new-borrowing sensitivity sets net new financing to zero and continues refinancing existing principal. Owners fund any negative owner cash flow with the share count held fixed. Operating equity rolls by adding NI and subtracting the modeled owner cash distribution. The balance check is applied each year.
- **Horizon and terminal.** A and B use 20 years because their modeled P11 sales growth is still **8.6%** and **7.7%**, respectively. C, D and F use ten years. Last explicit growth is **3.89%, 4.12%, 4.78%, 5.17% and 4.97%** for A, B, C, D and F. At `g = 3.50%`, each is within two percentage points of perpetuity. The final three periods bring investment toward the implied mature reinvestment rate. The terminal year uses the last operating margin, D&A and capex ratios, and working-capital intensity. Other reinvestment completes `g / R × NOPAT`. Interest uses terminal opening debt, and `L` funds its share of net investment. Owner cash flow is capitalized at `r − g = 6.20%`. [Cadence FY2025 Form 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), [Cadence Q3 FY2026 Form 10-Q, statements and Notes 2–6](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm).

### Revenue sizing check

Sites of the largest differences are incremental **market share** and mix. The commercial market and pricing assumptions remain within the research paths. The model implies more hardware and IP throughput and a larger share of paid capacity for A, and more ex-China recovery for D.

| ID | Research P5 / P10 | Modeled P5 / P10 | P10 Core EDA and IP share of research market | Treatment |
|---|---:|---:|---:|---|
| A | 10.5 / 15.5 | **11.267 / 19.038** | **37.7%** of $41bn | P10 is 22.8% above the research size. Retained because modeled new-node attach and IP win volumes put the conditional case toward the high end of the original share assumption |
| B | 13.0 / 22.0 | **12.803 / 22.000** | **32.5%** of $53bn | The independent build reached $32.865bn in P10, 49.4% over. I reduced paid deployment reach in P3–10 to match $22bn. A 5.715-point reduction to annual Core and SD&A volume additions, with linked adjustments to hardware and IP, closes the gap. The research market and prices are retained |
| C | 7.9 / 10.5 | **8.484 / 11.525** | **23.2%** of $39bn | Specialist offerings retain some volume and share even as neutral workflows reduce incumbent pricing and expansions |
| D | 9.2 / 13.4 | **9.968 / 15.416** | **30.2%** of $41bn | Additional ex-China volume and share account for most of the difference. The lasting China loss remains in the forecast |
| F | 8.8 / 12.2 | **9.489 / 13.513** | **24.6%** of $43.5bn | Retained demand in qualified incumbent niches accounts for the difference, with limited pricing uplift on new proprietary programs |

### A. Qualified Flow

**$182.88 per share**, both unfloored and floored. Explicit cash-flow PV is **$30.230 billion** and terminal PV is **$18.903 billion**. Volume expansion carries growth through the mid-2030s. Hardware and bookings slow in P3–4, then P5 renewal and shipment recovery improves fixed-cost absorption. The P20 margin is **34.0%**, after a cycle allowance, recurring SBC and explicit replacement of acquired technology.

All annual schedules are in USD billions. **NI** is normalized net income to common. **WC** in the investment column is the period’s change in operating working capital. The last column is closing net working capital, invested capital, debt and operating equity. A negative borrowing figure is debt repayment. Rounding can obscure a line’s displayed sum.

| P | Core EDA | IP | SD&A | Sales | EBIT margin | NI | D&A / Capex / ΔWC / Other | Net borrowing | Owner cash | WC / Capital / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---|
| 1 | 4.98 | 1.11 | 1.18 | 7.27 | 29.3% | 1.49 | 0.45 / 0.26 / −0.12 / 0.20 | −0.04 | 1.57 | 0.19 / 7.99 / 2.61 / 5.38 |
| 2 | 5.71 | 1.30 | 1.38 | 8.39 | 29.9% | 1.77 | 0.48 / 0.30 / −0.06 / 0.23 | 0.00 | 1.78 | 0.13 / 7.99 / 2.61 / 5.37 |
| 3 | 6.15 | 1.45 | 1.55 | 9.15 | 29.8% | 1.94 | 0.50 / 0.33 / 0.03 / 0.26 | 0.04 | 1.86 | 0.16 / 8.10 / 2.65 / 5.45 |
| 4 | 6.34 | 1.54 | 1.68 | 9.57 | 29.7% | 2.00 | 0.50 / 0.34 / −0.01 / 0.28 | 0.04 | 1.92 | 0.15 / 8.22 / 2.69 / 5.53 |
| 5 | 7.43 | 1.83 | 2.01 | 11.27 | 31.6% | 2.53 | 0.53 / 0.41 / 0.01 / 0.33 | 0.07 | 2.38 | 0.16 / 8.44 / 2.76 / 5.68 |
| 6 | 8.33 | 2.12 | 2.30 | 12.74 | 33.0% | 3.00 | 0.51 / 0.46 / 0.01 / 0.39 | 0.11 | 2.77 | 0.17 / 8.78 / 2.87 / 5.91 |
| 7 | 9.26 | 2.42 | 2.60 | 14.28 | 33.3% | 3.41 | 0.57 / 0.51 / 0.03 / 0.44 | 0.13 | 3.13 | 0.20 / 9.19 / 3.00 / 6.18 |
| 8 | 10.19 | 2.74 | 2.92 | 15.86 | 33.5% | 3.82 | 0.65 / 0.57 / 0.03 / 0.50 | 0.15 | 3.51 | 0.23 / 9.64 / 3.15 / 6.49 |
| 9 | 11.12 | 3.08 | 3.25 | 17.45 | 33.7% | 4.23 | 0.73 / 0.63 / 0.03 / 0.56 | 0.16 | 3.89 | 0.26 / 10.14 / 3.31 / 6.82 |
| 10 | 12.02 | 3.43 | 3.59 | 19.04 | 34.5% | 4.73 | 0.70 / 0.69 / 0.04 / 0.63 | 0.21 | 4.29 | 0.30 / 10.79 / 3.53 / 7.26 |
| 11 | 12.93 | 3.80 | 3.94 | 20.67 | 34.5% | 5.14 | 0.77 / 0.75 / 0.04 / 0.69 | 0.23 | 4.67 | 0.34 / 11.49 / 3.75 / 7.73 |
| 12 | 13.86 | 4.17 | 4.30 | 22.34 | 34.5% | 5.55 | 0.86 / 0.81 / 0.04 / 0.75 | 0.24 | 5.05 | 0.38 / 12.23 / 4.00 / 8.23 |
| 13 | 14.80 | 4.56 | 4.67 | 24.03 | 34.4% | 5.96 | 0.95 / 0.87 / 0.04 / 0.81 | 0.25 | 5.44 | 0.42 / 13.00 / 4.25 / 8.75 |
| 14 | 15.73 | 4.94 | 5.04 | 25.72 | 34.4% | 6.37 | 1.04 / 0.94 / 0.04 / 0.87 | 0.26 | 5.83 | 0.46 / 13.81 / 4.51 / 9.29 |
| 15 | 16.66 | 5.33 | 5.41 | 27.40 | 34.3% | 6.78 | 1.13 / 1.00 / 0.04 / 0.93 | 0.27 | 6.22 | 0.49 / 14.64 / 4.78 / 9.86 |
| 16 | 17.56 | 5.70 | 5.78 | 29.04 | 34.3% | 7.18 | 1.23 / 1.06 / 0.03 / 0.99 | 0.28 | 6.60 | 0.53 / 15.51 / 5.07 / 10.44 |
| 17 | 18.44 | 6.06 | 6.14 | 30.63 | 34.3% | 7.57 | 1.32 / 1.12 / 0.03 / 1.05 | 0.29 | 6.97 | 0.56 / 16.39 / 5.36 / 11.04 |
| 18 | 19.28 | 6.39 | 6.48 | 32.15 | 34.3% | 7.93 | 1.42 / 1.18 / 0.03 / 1.41 | 0.39 | 7.13 | 0.58 / 17.59 / 5.75 / 11.84 |
| 19 | 20.08 | 6.70 | 6.79 | 33.57 | 34.2% | 8.25 | 1.54 / 1.24 / 0.02 / 1.81 | 0.50 | 7.22 | 0.60 / 19.12 / 6.25 / 12.88 |
| 20 | 20.82 | 6.97 | 7.09 | 34.88 | 34.0% | 8.52 | 1.68 / 1.29 / 0.01 / 2.29 | 0.62 | 7.23 | 0.61 / 21.04 / 6.87 / 14.16 |

### B. Paid System Platform

**$193.84 per share**, both unfloored and floored. Explicit PV is **$30.870 billion** and terminal PV is **$21.285 billion**. Paid orchestration and higher cross-product use expand revenue, with early compute and integration keeping P1–4 margins near **27%**. The P5–20 improvement comes from paid deployments spreading across customers and absorbing those costs. Higher capital needs and D&A absorb part of the gain from B’s greater scale.

| P | Core EDA | IP | SD&A | Sales | EBIT margin | NI | D&A / Capex / ΔWC / Other | Net borrowing | Owner cash | WC / Capital / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---|
| 1 | 5.12 | 1.14 | 1.23 | 7.49 | 27.2% | 1.43 | 0.45 / 0.33 / −0.15 / 0.25 | −0.01 | 1.45 | 0.16 / 8.07 / 2.64 / 5.43 |
| 2 | 6.09 | 1.40 | 1.53 | 9.02 | 27.7% | 1.77 | 0.51 / 0.40 / −0.09 / 0.31 | 0.04 | 1.69 | 0.07 / 8.19 / 2.68 / 5.51 |
| 3 | 6.54 | 1.59 | 1.79 | 9.93 | 27.3% | 1.92 | 0.55 / 0.45 / 0.03 / 0.35 | 0.09 | 1.73 | 0.10 / 8.47 / 2.77 / 5.70 |
| 4 | 6.79 | 1.72 | 2.07 | 10.58 | 27.3% | 2.03 | 0.58 / 0.48 / −0.02 / 0.39 | 0.09 | 1.84 | 0.08 / 8.75 / 2.86 / 5.89 |
| 5 | 8.13 | 2.10 | 2.57 | 12.80 | 29.1% | 2.64 | 0.63 / 0.59 / 0.00 / 0.49 | 0.15 | 2.34 | 0.08 / 9.20 / 3.01 / 6.19 |
| 6 | 9.36 | 2.45 | 3.01 | 14.82 | 30.5% | 3.23 | 0.65 / 0.69 / −0.04 / 0.59 | 0.19 | 2.83 | 0.04 / 9.78 / 3.20 / 6.59 |
| 7 | 10.49 | 2.80 | 3.47 | 16.76 | 30.8% | 3.70 | 0.76 / 0.79 / −0.02 / 0.69 | 0.23 | 3.22 | 0.02 / 10.48 / 3.43 / 7.06 |
| 8 | 11.55 | 3.15 | 3.93 | 18.63 | 31.0% | 4.14 | 0.89 / 0.89 / −0.02 / 0.79 | 0.25 | 3.63 | 0.00 / 11.25 / 3.68 / 7.57 |
| 9 | 12.48 | 3.51 | 4.36 | 20.36 | 31.2% | 4.55 | 1.03 / 0.99 / −0.02 / 0.89 | 0.27 | 3.99 | −0.03 / 12.08 / 3.95 / 8.13 |
| 10 | 13.36 | 3.87 | 4.77 | 22.00 | 31.9% | 5.03 | 1.05 / 1.08 / −0.02 / 0.99 | 0.33 | 4.36 | −0.05 / 13.07 / 4.27 / 8.80 |
| 11 | 14.26 | 4.25 | 5.18 | 23.69 | 32.0% | 5.44 | 1.17 / 1.15 / −0.02 / 1.06 | 0.33 | 4.76 | −0.07 / 14.09 / 4.60 / 9.48 |
| 12 | 15.17 | 4.65 | 5.61 | 25.43 | 32.1% | 5.86 | 1.31 / 1.22 / −0.02 / 1.13 | 0.33 | 5.17 | −0.09 / 15.11 / 4.94 / 10.17 |
| 13 | 16.10 | 5.04 | 6.05 | 27.19 | 32.3% | 6.30 | 1.44 / 1.28 / −0.02 / 1.21 | 0.34 | 5.60 | −0.11 / 16.14 / 5.27 / 10.87 |
| 14 | 17.03 | 5.45 | 6.49 | 28.97 | 32.5% | 6.74 | 1.57 / 1.35 / −0.02 / 1.28 | 0.34 | 6.04 | −0.13 / 17.18 / 5.61 / 11.57 |
| 15 | 17.96 | 5.85 | 6.94 | 30.75 | 32.6% | 7.20 | 1.69 / 1.41 / −0.02 / 1.35 | 0.34 | 6.49 | −0.15 / 18.24 / 5.96 / 12.28 |
| 16 | 18.89 | 6.24 | 7.38 | 32.52 | 32.8% | 7.66 | 1.81 / 1.48 / −0.02 / 1.42 | 0.35 | 6.94 | −0.17 / 19.30 / 6.31 / 13.00 |
| 17 | 19.81 | 6.63 | 7.82 | 34.25 | 33.1% | 8.12 | 1.93 / 1.53 / −0.02 / 1.49 | 0.35 | 7.40 | −0.19 / 20.38 / 6.66 / 13.72 |
| 18 | 20.71 | 6.99 | 8.25 | 35.95 | 33.3% | 8.58 | 2.04 / 1.59 / −0.02 / 1.77 | 0.42 | 7.71 | −0.21 / 21.67 / 7.08 / 14.59 |
| 19 | 21.58 | 7.33 | 8.66 | 37.57 | 33.4% | 9.01 | 2.16 / 1.64 / −0.02 / 2.10 | 0.51 | 7.96 | −0.23 / 23.23 / 7.59 / 15.64 |
| 20 | 22.42 | 7.65 | 9.05 | 39.12 | 33.6% | 9.41 | 2.30 / 1.68 / −0.02 / 2.52 | 0.61 | 8.14 | −0.25 / 25.11 / 8.20 / 16.91 |

### C. Portable Toolchain

**$76.34 per share**, both unfloored and floored. Explicit PV is **$9.111 billion** and terminal PV is **$10.625 billion**. Tool switching and the P3–4 demand correction reduce price and operating leverage. Legacy amortization and cyclical strain then recede, bringing the margin back from **23.7%** in P4 to **27.2%** in P10. Specialist tools still earn positive profits. Their remaining barriers support too little of the overall business to warrant a return on new capital above `r`.

| P | Core EDA | IP | SD&A | Sales | EBIT margin | NI | D&A / Capex / ΔWC / Other | Net borrowing | Owner cash | WC / Capital / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---|
| 1 | 4.84 | 1.10 | 1.16 | 7.09 | 26.2% | 1.29 | 0.45 / 0.25 / −0.04 / 0.17 | −0.02 | 1.34 | 0.28 / 8.04 / 2.63 / 5.41 |
| 2 | 5.23 | 1.24 | 1.30 | 7.77 | 25.4% | 1.38 | 0.47 / 0.27 / 0.02 / 0.19 | 0.00 | 1.37 | 0.30 / 8.05 / 2.63 / 5.42 |
| 3 | 5.19 | 1.31 | 1.40 | 7.90 | 24.6% | 1.35 | 0.48 / 0.27 / 0.02 / 0.20 | 0.00 | 1.34 | 0.32 / 8.06 / 2.64 / 5.42 |
| 4 | 4.90 | 1.32 | 1.47 | 7.69 | 23.7% | 1.24 | 0.47 / 0.26 / −0.01 / 0.20 | −0.01 | 1.25 | 0.31 / 8.04 / 2.63 / 5.41 |
| 5 | 5.32 | 1.49 | 1.67 | 8.48 | 25.3% | 1.48 | 0.47 / 0.29 / 0.02 / 0.22 | 0.02 | 1.44 | 0.32 / 8.10 / 2.65 / 5.45 |
| 6 | 5.64 | 1.66 | 1.86 | 9.16 | 26.7% | 1.70 | 0.43 / 0.31 / 0.02 / 0.25 | 0.05 | 1.60 | 0.34 / 8.24 / 2.70 / 5.55 |
| 7 | 5.96 | 1.83 | 2.04 | 9.84 | 26.7% | 1.83 | 0.46 / 0.33 / 0.04 / 0.27 | 0.06 | 1.71 | 0.38 / 8.42 / 2.75 / 5.67 |
| 8 | 6.25 | 1.98 | 2.21 | 10.44 | 26.6% | 1.94 | 0.50 / 0.35 / 0.04 / 0.48 | 0.12 | 1.69 | 0.42 / 8.80 / 2.88 / 5.92 |
| 9 | 6.53 | 2.11 | 2.36 | 11.00 | 26.4% | 2.02 | 0.55 / 0.37 / 0.03 / 0.73 | 0.19 | 1.63 | 0.45 / 9.37 / 3.06 / 6.31 |
| 10 | 6.83 | 2.22 | 2.48 | 11.52 | 27.2% | 2.18 | 0.51 / 0.39 / 0.02 / 0.94 | 0.27 | 1.61 | 0.47 / 10.21 / 3.34 / 6.87 |

### D. China Separation

**$119.02 per share**, both unfloored and floored. Explicit PV is **$12.267 billion** and terminal PV is **$19.244 billion**. The China loss is concentrated in the first three periods. Ex-China sales, the recovery in hardware and IP deliveries, and partial resizing restore utilization. The terminal margin of **31.8%** retains a regional compliance and support burden.

| P | Core EDA | IP | SD&A | Sales | EBIT margin | NI | D&A / Capex / ΔWC / Other | Net borrowing | Owner cash | WC / Capital / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---|
| 1 | 4.70 | 1.04 | 1.16 | 6.90 | 26.0% | 1.25 | 0.44 / 0.24 / −0.11 / 0.19 | −0.04 | 1.33 | 0.21 / 7.98 / 2.61 / 5.37 |
| 2 | 5.22 | 1.16 | 1.33 | 7.70 | 26.5% | 1.43 | 0.47 / 0.27 / −0.05 / 0.21 | −0.01 | 1.46 | 0.15 / 7.94 / 2.60 / 5.34 |
| 3 | 5.45 | 1.24 | 1.48 | 8.17 | 27.1% | 1.55 | 0.49 / 0.29 / 0.00 / 0.23 | 0.01 | 1.53 | 0.15 / 7.97 / 2.61 / 5.36 |
| 4 | 5.62 | 1.29 | 1.60 | 8.51 | 27.3% | 1.62 | 0.48 / 0.30 / 0.00 / 0.25 | 0.02 | 1.57 | 0.15 / 8.04 / 2.63 / 5.41 |
| 5 | 6.56 | 1.51 | 1.89 | 9.97 | 29.5% | 2.07 | 0.50 / 0.36 / 0.01 / 0.30 | 0.05 | 1.96 | 0.15 / 8.21 / 2.68 / 5.52 |
| 6 | 7.40 | 1.74 | 2.15 | 11.29 | 31.4% | 2.52 | 0.48 / 0.41 / 0.00 / 0.35 | 0.09 | 2.33 | 0.15 / 8.49 / 2.78 / 5.71 |
| 7 | 8.17 | 1.96 | 2.42 | 12.55 | 31.5% | 2.81 | 0.53 / 0.45 / 0.03 / 0.40 | 0.11 | 2.58 | 0.18 / 8.84 / 2.89 / 5.95 |
| 8 | 8.86 | 2.16 | 2.68 | 13.69 | 31.5% | 3.07 | 0.59 / 0.50 / 0.02 / 0.57 | 0.16 | 2.74 | 0.20 / 9.33 / 3.05 / 6.28 |
| 9 | 9.44 | 2.32 | 2.89 | 14.66 | 31.3% | 3.26 | 0.67 / 0.54 / 0.02 / 0.77 | 0.21 | 2.82 | 0.21 / 9.98 / 3.26 / 6.72 |
| 10 | 9.92 | 2.45 | 3.05 | 15.42 | 31.8% | 3.49 | 0.65 / 0.57 / 0.01 / 0.92 | 0.28 | 2.91 | 0.22 / 10.83 / 3.54 / 7.29 |

### F. Rival Standard

**$97.96 per share**, both unfloored and floored. Explicit PV is **$10.802 billion** and terminal PV is **$14.900 billion**. Losing flagship designs reduces new-program capture and forces continued defensive R&D. P4 has both the greatest near-term cycle pressure and a weaker design-start base. The installed business and lower temporary costs lift the terminal margin to **29.4%**, with persistently higher research and sales intensity than A.

| P | Core EDA | IP | SD&A | Sales | EBIT margin | NI | D&A / Capex / ΔWC / Other | Net borrowing | Owner cash | WC / Capital / Debt / Equity |
|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---|
| 1 | 4.94 | 1.11 | 1.17 | 7.22 | 27.0% | 1.36 | 0.45 / 0.26 / −0.09 / 0.19 | −0.03 | 1.42 | 0.22 / 8.02 / 2.62 / 5.39 |
| 2 | 5.45 | 1.25 | 1.34 | 8.03 | 26.7% | 1.50 | 0.48 / 0.29 / −0.02 / 0.22 | 0.01 | 1.49 | 0.20 / 8.03 / 2.63 / 5.41 |
| 3 | 5.62 | 1.33 | 1.47 | 8.42 | 26.2% | 1.55 | 0.49 / 0.30 / 0.03 / 0.24 | 0.03 | 1.49 | 0.23 / 8.12 / 2.66 / 5.46 |
| 4 | 5.49 | 1.35 | 1.57 | 8.41 | 25.7% | 1.49 | 0.49 / 0.30 / −0.01 / 0.25 | 0.02 | 1.45 | 0.22 / 8.17 / 2.67 / 5.50 |
| 5 | 6.13 | 1.54 | 1.82 | 9.49 | 27.3% | 1.80 | 0.51 / 0.34 / 0.02 / 0.29 | 0.05 | 1.70 | 0.24 / 8.33 / 2.72 / 5.60 |
| 6 | 6.62 | 1.71 | 2.05 | 10.38 | 28.7% | 2.09 | 0.48 / 0.37 / 0.01 / 0.33 | 0.08 | 1.93 | 0.25 / 8.57 / 2.80 / 5.76 |
| 7 | 7.06 | 1.89 | 2.27 | 11.22 | 28.7% | 2.27 | 0.52 / 0.40 / 0.05 / 0.36 | 0.10 | 2.07 | 0.30 / 8.86 / 2.90 / 5.95 |
| 8 | 7.54 | 2.07 | 2.49 | 12.10 | 28.7% | 2.45 | 0.57 / 0.44 / 0.04 / 0.54 | 0.14 | 2.16 | 0.34 / 9.29 / 3.04 / 6.25 |
| 9 | 7.98 | 2.22 | 2.67 | 12.87 | 28.7% | 2.59 | 0.64 / 0.46 / 0.03 / 0.74 | 0.19 | 2.20 | 0.36 / 9.88 / 3.23 / 6.65 |
| 10 | 8.36 | 2.34 | 2.82 | 13.51 | 29.4% | 2.79 | 0.60 / 0.49 / 0.02 / 0.89 | 0.26 | 2.26 | 0.38 / 10.68 / 3.49 / 7.19 |

### E. Balance Sheet Failure

**$0.00 per share**, versus **−$2.00 per share** unfloored. At a P3 creditor process, estimated realizations are **$0.60 billion** cash, **$0.92 billion** collectible or saleable operating working assets, **$0.25 billion** PP&E and **$2.75 billion** for transferable IP and customer contracts. Claims are **$2.65 billion** of funded debt, **$0.90 billion** of trade and contract cure costs, **$0.40 billion** of administration and legal costs, and **$1.30 billion** of incremental senior or priority claims. This yields a **$0.73 billion** deficiency before discounting. Realizations and additional claims are conditional judgments. The filed debt and operating assets anchor the waterfall. An inability to transfer qualified commercial contracts or retain support personnel would depress realizations further. The distress cash amount already includes available cash at the assumed event date. [Cadence Q3 FY2026 Form 10-Q, balance sheet, Notes 5–6 and Part II risk factors](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), [DOJ, United States v. Cadence Design Systems, plea and compliance obligations](https://www.justice.gov/nsd/case/united-states-v-cadence-design-systems-inc).

### Terminal and present-value reconciliation

All amounts below are USD billions. Every going concern adds **$1.325913 billion** of excess assets to the two PV columns before division by **275.909 million** shares.

| ID | Sales | EBIT | Interest | NOPAT | NI | Net investment | Net borrowing | Owner cash | Undiscounted TV | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 36.101 | 12.276 | 0.378 | 9.084 | 8.804 | 1.987 | 0.648 | 7.466 | 120.413 | 30.230 | 18.903 |
| B | 40.493 | 13.591 | 0.451 | 10.057 | 9.724 | 1.956 | 0.638 | 8.406 | 135.585 | 30.870 | 21.285 |
| C | 11.928 | 3.242 | 0.207 | 2.399 | 2.246 | 0.866 | 0.282 | 1.663 | 26.817 | 9.111 | 10.625 |
| D | 15.955 | 5.080 | 0.213 | 3.760 | 3.602 | 0.877 | 0.286 | 3.011 | 48.569 | 12.267 | 19.244 |
| F | 13.986 | 4.109 | 0.213 | 3.041 | 2.883 | 0.819 | 0.267 | 2.332 | 37.606 | 10.802 | 14.900 |

The annual line items include the complete cost, interest, tax and operating balance-sheet roll. The PowerShell script uses decimal arithmetic and repeated multiplication for discount factors. It checks known present values, annual balance equality, and the four frozen ratios in the pre-fade sensitivity. [Model script](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261204T205444Z-8c79/workings/02-model-dcf.ps1) · [Annual schedules CSV](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261204T205444Z-8c79/workings/02-model-schedules.csv).

## 2. Material assumptions

The five largest one-at-a-time tests appear in the Evidence table. The remaining material operating and financing assumptions are below. Ranges are conditional parameter tests around each case, with every other setting held fixed. The weighted endpoints are dollars per share.

| Assumption and cases | Model setting and tested range | Weighted value at range endpoints | Evidence and limit |
|---|---|---:|---|
| Retained paid capacity and Core EDA seats, A–F | Core renewal **94–97%** by case. Gross added capacity varies by project cohort and cycle. Common uncertainty in annual net seat addition **−0.6 to +0.5 pp** | 156.65 / 167.85 | Cadence’s Hexagon acquisition accounting used **90–98%** retention for acquired relationships. This is a scope check on renewal assumptions. Cadence-wide seat counts remain undisclosed. [Cadence Q3 10-Q, fair value of acquired intangibles](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| IP volume and pricing, A–F | Design-win cohorts vary with adoption, China exposure and cycle. Annual license price uplift **0.7–3.1%** by case. Royalties start at **13% of IP revenue** and follow lagged design wins. Common win-growth test **−2.0 to +1.8 pp** | 156.80 / 168.97 | Filed nine-month royalties from prior-period obligations were **$86.2 million**. Prepaid royalties and license milestones have different recognition. [Cadence Q3 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| SD&A, A–F | Renewal **94–96%**, annual pricing **1.4–3.0%**, services initially **15% of category revenue**. Paid-capacity growth test **−1.8 to +2.0 pp** | 157.93 / 168.94 | Acquired products and billing terms support a growing license base. Product-level retention and service share are judgments. [Cadence Q3 10-Q, Notes 2–3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| Separate agent monetization, B | **1.00×** central paid-capacity effect. **0.45–1.50×** tested with calibrated reach fixed | 157.87 / 167.72 | Product availability and partner deployment establish a route to monetization. They leave paid attach and realized prices uncertain. [Cadence, Google Cloud ChipStack collaboration](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-and-google-collaborate-to-scale-ai-driven-chip-design.html) |
| Common cycle, A–F | P3–4, centered on 2029–30. Hardware volume deductions **10 and 19 pp**. New software capacity and IP win deductions are smaller, and renewal backlog cushions recognized revenue. Test **0.65–1.18×** severity | 170.30 / 158.72 | Research’s chip-cycle and 2007–09 EDA drawdowns anchor depth. Timing is a judgment. [SEMI ESD Alliance historical market data timeline](https://www.semi.org/en/communities/esda/background), [SIA 2023 global sales and rebound](https://www.semiconductors.org/global-semiconductor-sales-decrease-8-2-in-2023-market-rebounds-late-in-year/) |
| Hardware economics, A–F | Initially **18% of Core EDA sales**. Price contribution **0–2%**. Direct hardware cost **44–48% of hardware sales**. Cost multiplier **0.80–1.25×** | 167.93 / 155.93 | Some components and manufacturing are concentrated. Cadence discloses aggregate product and service costs, leaving hardware gross margin unobservable. [Cadence FY2025 10-K, Item 1A and consolidated income statement](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm) |
| Selling and integration, A–F | Mature cash selling **10.5–11.7%** of revenue after cycle allowance. Integration fades from **0.9% to 0.4%**. Sales expense test **−1.0 to +1.2 pp** | 167.83 / 156.32 | Q4 acquisition/integration adjustment near 1% and restructuring near zero support the opening split. Historical sales costs and rival-suite competition limit scaling. [Cadence CFO commentary, expense reconciliation](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm) |
| Receivables and advance billings, A–F | Mature receivables roughly **17–18% of sales**, tested **−2.5 to +3.0 pp**. Deferred revenue **24–27% of modeled eligible recurring sales**, tested **−3.5 to +2.5 pp** of eligible sales | Receivables 163.73 / 161.23. Deferred revenue 161.48 / 163.39 | September net current and long receivables were **$1.171 billion**, including significant unbilled balances. Deferred revenue was **$1.151 billion**. Software is often billed quarterly, while customized work and hardware contribute different timing. [Cadence Q3 10-Q, Notes 3–4](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| PP&E and depreciation, A–F | Mature capex **3.4–4.3% of sales**, tested **−0.8 to +0.9 pp**. Depreciation modeled at **20%** of opening PP&E plus half of in-year capex | 166.50 / 158.20 | TTM capex was about **3.3%** of revenue. B requires more owned computing and verification capacity. [Cadence FY2025 10-K, PP&E and useful lives](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), [Cadence Q3 10-Q, cash flows and PP&E](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| Other reinvestment and amortization, A–F | **2.4–4.5%** of revenue before final convergence, tested **0.65–1.55×**. Known acquisition amortization uses the filed **$294m, $287m, $261m, $217m and $194m** FY2027–31 amounts. The **$460m** tail uses **four years**, tested at **three and seven**. New vintages use **eight years** | Other investment 167.67 / 154.63. Tail life 162.66 / 162.40 | The model assumes repeat technology purchases and qualified rights, avoiding a mechanical repeat of the Hexagon acquisition. The filed schedule replaced the preliminary uniform run-off. [Cadence Q3 10-Q, Notes 2 and 6](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| Refinance cost, A–F | **4.70%** opening borrowed rate. New/refinanced mature rate **5.50%**, with **50–70 bp** added in D, F and C. Base refi rate tested at **4.75–6.80%** | 163.33 / 161.32 | Current notes carry **4.20–4.70%** and the revolver is floating. The larger near-term checks are maturity coverage and covenant compliance. [Cadence Q3 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| Foreign cash reserve, A–F | **$0.075bn**, tested at **$0–$0.220bn** | 162.86 / 162.08 | An estimate of inaccessible cash and remittance friction given high foreign cash concentration. The actual restricted amount is unresolved. [Cadence Q3 10-Q, Item 2, Liquidity](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) |
| Economic return on new capital, A, B, D, F | Case-specific `R` in Persistence. Tested at **−3 to +4 pp** relative to each setting. C uses `r` | 159.46 / 165.32 | Cadence’s history and comparable software returns support positive excess returns in qualified niches. The model discounts the benchmark for aging technology, competition and acquisition costs. [Damodaran, Return on Capital by Sector, January 2026, U.S. System & Application Software](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) |

For the late margins, the principal cost bridge is below. Cash selling and administration are combined here. The annual schedules separately carry direct delivery costs, R&D, SBC, integration and D&A. The last-period integration allowance is **0.4% of sales** across cases.

| ID | Period | Direct cash cost | Cash R&D | Cash selling and G&A | SBC | D&A | Capex |
|---|---|---:|---:|---:|---:|---:|---:|
| A | P1 → P20 | 11.6% → 11.4% | 27.0% → 26.1% | 16.1% → 15.0% | 9.0% → 8.3% | 6.1% → 4.8% | 3.6% → 3.7% |
| B | P1 → P20 | 12.6% → 11.8% | 27.8% → 25.7% | 16.1% → 14.3% | 9.3% → 8.4% | 6.1% → 5.9% | 4.4% → 4.3% |
| C | P1 → P10 | 13.2% → 13.7% | 28.1% → 29.5% | 16.3% → 16.4% | 9.1% → 8.5% | 6.3% → 4.4% | 3.5% → 3.4% |
| D | P1 → P10 | 12.2% → 12.1% | 28.3% → 27.3% | 17.1% → 15.9% | 9.1% → 8.3% | 6.5% → 4.2% | 3.5% → 3.7% |
| F | P1 → P10 | 12.4% → 13.1% | 27.9% → 28.0% | 16.5% → 16.2% | 9.1% → 8.5% | 6.2% → 4.5% | 3.6% → 3.6% |

## 3. Research on the five key assumptions

**Core software prices.** Cadence’s Fixed System Card terms use a one-year time-based license as the reference price and adjust fees for the consumption model. Its OnCloud materials show certain annual subscriptions renewing at the then-current rate. These mechanisms allow increases, but customer-level quantity discounts, fixed commitments and shifting bundle scope can offset list-price changes. KiCad provides a viable free substitute in parts of board design and offers little evidence about the cost of replacing advanced chip signoff. Public purchase records and contract terms did not give a sufficiently comparable Core EDA renewal series. The model retains case-specific price uplift between **1.2% and 3.0%**. The effective percentage a production buyer actually pays is unsettled. [Cadence, System Card Fixed Terms, p. 1, Fees](https://www.cadence.com/content/dam/cadence-www/global/en_US/documents/terms-and-conditions/Cadence-systemcardfixed-v1.pdf#page=1), [Cadence, OnCloud marketplace, Subscription Details](https://www.cadence.com/en_US/home/solutions/cadence-cloud/marketplace/jcr%3Acontent/content-par-group/section1-content-par/section_ed78/section-col-1/productfilters.pagination.html), [KiCad, About the Project](https://www.kicad.org/about/kicad/).

**Cash R&D.** Autodesk spent **$1.304 billion** on reported R&D against **$7.206 billion** in FY2026 revenue, roughly **18.1%**, down from roughly **19.3%** the preceding year. That is evidence for scale leverage in an adjacent engineering business. Silvaco shows the opposing force in EDA. Its nine-month R&D rose **29%** to **$25.2 million**, reflecting the acquisition perimeter, while Q3 R&D fell **18%** after restructuring lowered employee and consulting costs. Cadence’s foundry co-development, solver maintenance and emulation mix keep cash R&D materially higher than Autodesk’s reported ratio. The evidence supports modest case-specific leverage and meaningful downside to cost absorption. I retained the modeled cash R&D paths. [Autodesk FY2026 Form 10-K, Item 7 and segment expenses](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), [Silvaco Q3 FY2026 Form 10-Q, Item 2, Research and Development Expenses](https://www.sec.gov/Archives/edgar/data/1943289/000162828026070257/svco-20260930.htm).

**Stock compensation.** PTC’s FY2026 stock-based compensation was **$252.1 million**, or **9.2%** of revenue, up from **7.9%** in FY2025. Autodesk’s FY2026 expense was **$788 million**, or **10.9%** of sales. Removing its disclosed **$54 million** cumulative ESPP adjustment gives **10.2%**, derived. Cadence was at approximately **9.2%** in the first nine months of FY2026 and had **$857.4 million** unrecognized over a weighted average of about two years. Cadence’s Q4 guidance showed a lower **8%**, supporting some scaling and quarter-to-quarter variability. The peer and Cadence evidence argues for paying slightly more to retain talent over the forecast than in the initial build. I raised SBC expense **0.30 percentage points of revenue** across the going concerns. Their recalculated values are shown below. The adjustment reduced weighted value from **$164.16 to $162.60**. [PTC FY2026 Form 10-K, statements and Equity Incentive Plans](https://www.sec.gov/Archives/edgar/data/857005/000119312526470217/ptc-20260930.htm), [Autodesk FY2026 Form 10-K, Stock-based Compensation Expense](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), [Cadence Q3 FY2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), [Cadence CFO commentary, Q4 reconciliation](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm).

**Long-term growth.** The September Fed projections put both longer-run real GDP growth and PCE inflation at **2.0%**. The Philadelphia Fed’s Q4 survey put 10-year PCE inflation at **2.23%**. CBO’s central long-run nominal trajectory approaches the high-3% range, with a wide **2.7–5.1%** uncertainty interval for average nominal growth to 2036. Those figures bracket mature U.S. nominal demand and give room for a mature global specialist to grow somewhat more slowly. I retained **3.50%**. A and B already capture above-economy growth in the explicit second decade. [Federal Reserve, September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Philadelphia Fed, Q4 2026 SPF, Inflation Expectations](https://www.philadelphiafed.org/surveys-and-data/real-time-data-research/spf-q4-2026), [CBO, The Budget and Economic Outlook 2026–2036, Table 2-1 and Figure 2-8](https://www.cbo.gov/publication/62105).

**Cash tax.** The federal statutory rate is **21%**. Cadence’s effective rate was **18.8%, 24.4%, and 27.1%** in FY2023–25 and **26.3%** in nine-month FY2026. Cash taxes were **$254 million, $510 million, $247 million** and **$449 million** in those respective periods, about **19.8%, 36.5%, 16.3%** and **33.3%** of corresponding pretax income. Domestic research expensing under §174A and the scheduled end of the temporary California credit cap support the lower side. Cadence’s foreign income tax, withholding and variable SBC benefits support the higher side. I retained **27.0%, 26.5%, then 26.0%**, before a modeled **$28 million, $22 million and $12 million** of incremental use of opening tax attributes in P1–3. FY2025 disclosed **$125.3 million** of credit carryforwards and **$12.8 million** of gross deferred assets from loss carryforwards before applicable allowances. The model uses only a portion and assumes it is still available. Exact year-end eligibility and utilization remain uncertain. [Cadence FY2025 10-K, Note 8, statutory reconciliation, carryforwards and Cash Taxes Paid](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), [Cadence Q3 FY2026 10-Q, cash flows and Item 2, Income Taxes](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), [26 USC §174A, subsections (a) and (d)](https://uscode.house.gov/us/usc/119-118/t26/s174A/), [California FTB, Form 3523 instructions, Credit Limitation](https://www.ftb.ca.gov/forms/2025/2025-3523-instructions.html).

## 4. Persistence, evidence and sensitivities

### Persistence

Common `r` is **9.70%** and `g` is **3.50%**. Research’s FY2025 return on average book operating capital was **23.7%**, or **25.7%** adjusted for the export settlement, with an illustrative 25% tax rate. That measure includes acquisition goodwill and excludes an internally developed research asset. Damodaran’s U.S. system and application software group shows **22.95%** normalized 10-year ROIC and **29.32%** after tax with leases and R&D adjusted. These are checks on mature returns, with an allowance for differences in accounting and business mix. [Cadence FY2025 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), [Damodaran, January 2026 U.S. Return on Capital by Sector, software row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | R on new capital | Benchmark for R and NOPAT reinvested |
|---|---|---|---|---:|---|
| A | P20, **34.0%** | Stable core renewal economics and a less costly commercial mix, after cycle and technology replacement costs | Installed qualified flows, foundry signoff and solver know-how | **16.00%** | Discount to Cadence’s 23.7% book history and 22.95% software benchmark for competing tools and continued R&D. **21.88%** reinvested |
| B | P20, **33.6%** | Separately paid platform demand and shared selling leverage, with higher ongoing compute and D&A | The established core moats plus validated cross-tool workflow captivity where repeatedly renewed | **18.00%** | Software benchmark supports above-market returns on paid workflow expansion, with a discount for competition and infrastructure. **19.44%** reinvested |
| C | P10, **27.2%** | Pricing pressure, persistent interoperability R&D and residual specialist profit | Specialized barriers remain too narrow to carry the company’s incremental returns | **9.70%** | At `r`. **36.08%** reinvested |
| D | P10, **31.8%** | Installed-base pricing outside China and partial cost resizing, with ongoing compliance and support costs | Qualified flows, foundry position and solver know-how in accessible markets | **15.00%** | Cadence and sector history support excess returns, discounted for a smaller addressable base and duplicated spending. **23.33%** reinvested |
| F | P10, **29.4%** | Profitable retained flow renewals, offset by defensive engineering and weaker new-program attach | Installed-flow switching costs and specialist know-how survive in a narrower pool | **13.00%** | Discount to Cadence and normalized software returns for the rival’s capture of premium new designs. **26.92%** reinvested |

### Evidence

The directional tests were recorded before the targeted search. The table uses final one-at-a-time endpoints with the other inputs held at their final settings. The five assumptions also had the largest spans before the SBC revision. [Pre-search evidence tests](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261204T205444Z-8c79/workings/02-model-evidence-before-search.md) · [Full range reruns](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261204T205444Z-8c79/workings/02-model-final-ranges.txt).

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Core realized software price, A–F | Case uplift **1.2–3.0%**. Common offset **−1.4 to +1.2 pp** | **$148.80 / $176.26** | Like-product renewal escalators or sustained paid feature attach would raise it. Stable-price renewals, caps and tool substitution would lower it | [Cadence Fixed System Card, Fee Terms](https://www.cadence.com/content/dam/cadence-www/global/en_US/documents/terms-and-conditions/Cadence-systemcardfixed-v1.pdf#page=1), [KiCad product scope](https://www.kicad.org/about/kicad/) | **Kept, realized uplift unsettled.** Contract structures permit price changes, while available observations leave seat and bundle mix unresolved |
| N2 | Cash R&D share, A–F | Final annual paths **25.7–29.5%** at maturity. Common cost offset **−2.0 to +2.5 pp of sales** | **$173.05 / $149.52** | Continued equivalent design output with a smaller engineering base would lower it. More node, compute and solver work per paid customer would raise it | [Autodesk FY2026 10-K, Item 7 and segment R&D](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), [Silvaco Q3 FY2026 10-Q, R&D Expenses](https://www.sec.gov/Archives/edgar/data/1943289/000162828026070257/svco-20260930.htm) | **Kept.** Evidence supports leverage in mature software and persistent node-driven spending in EDA |
| N3 | SBC expense, A–F | Initial common offset **0 pp**. Range **−1.3 to +1.6 pp of sales** | **$170.96 / $155.80** | Persistent grant expense or higher hiring and retention costs would raise it. Sustained revenue growth faster than recurring award expense would lower it | [PTC FY2026 10-K, stock-compensation expense table](https://www.sec.gov/Archives/edgar/data/857005/000119312526470217/ptc-20260930.htm), [Autodesk FY2026 10-K, SBC note](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm), [Cadence Q3 FY2026 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) | **Raised to +0.30 pp.** Peer intensity and recent Cadence expense support a slightly higher charge across the paths |
| N4 | Perpetual growth, A–F | **3.50%**, range **2.75–4.00%** | **$155.08 / $168.59** | Higher sustainable nominal output and design budgets would raise it. Lower long-run real output or pricing compression would lower it | [CBO, Table 2-1 and Figure 2-8](https://www.cbo.gov/publication/62105), [Philadelphia Fed Q4 2026 SPF, ten-year inflation](https://www.philadelphiafed.org/surveys-and-data/real-time-data-research/spf-q4-2026) | **Kept at 3.50%.** The macro evidence supports the range. The rate allows for mature scope and price pressure |
| N5 | Mature cash tax, A–F | **26.0%**, range **23–29%**. Near-term premiums and finite credit use remain in each test | **$169.20 / $155.99** | Durable expensing and usable credits would lower it. Higher cross-border taxes, weaker equity-award deductions or narrower credit availability would raise it | [Cadence FY2025 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), [26 USC §174A](https://uscode.house.gov/us/usc/119-118/t26/s174A/), [California FTB, credit limitation](https://www.ftb.ca.gov/forms/2025/2025-3523-instructions.html) | **Kept at 26.0%.** Statutory and enacted credit changes support lower cash tax in some periods, while recent actual cash payments and cross-border taxes support retaining a buffer |

### Sensitivities

The pre-fade sensitivity holds EBIT margin, capex/sales, D&A/sales and closing working capital/sales at **P10 for A and B** and **P6 for C, D and F**. It retains each revenue path and the formula for terminal reinvestment. At each alternative discount rate, C’s `R` equals the alternative `r`. Distress recovery stays at its zero common-equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $223.51 | $153.89 | $175.01 | $183.76 |
| B | $238.70 | $161.98 | $185.00 | $186.50 |
| C | $87.68 | $67.65 | $69.48 | $75.66 |
| D | $142.74 | $101.95 | $111.92 | $117.95 |
| F | $116.46 | $84.62 | $91.33 | $96.66 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| **Weighted** | **$198.11** | **$137.21** | **$154.84** | **$161.38** |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Flow | 0.55 | $182.88 |
| B | Paid System Platform | 0.20 | $193.84 |
| C | Portable Toolchain | 0.10 | $76.34 |
| D | China Separation | 0.09 | $119.02 |
| F | Rival Standard | 0.05 | $97.96 |
| E | Balance Sheet Failure | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$162.60** |