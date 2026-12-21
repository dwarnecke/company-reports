**IREN Limited ordinary shares | December 16, 2026 | `r = 0.0484 + 0.0462 = 0.0946` | `g = 0.0300` | 464,564,238 diluted shares | $2.415 billion excess assets | `L = 10.208 / 11.992 = 85.1234%` | USD billions unless stated, USD per ordinary share.** The 4.84% input is Treasury’s December 15 nominal 10-year par yield, the latest posted when checked. The 4.62% input is Damodaran’s December 1 U.S. implied premium using trailing twelve months with adjusted payout. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 15](https://home.treasury.gov/?mod=livecoverage_web), [Damodaran Online, Equity Risk Premiums, December 1](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## 2. Forecasts and values

**The probability-weighted model value is $6.18 per share.** Power Scarcity contributes the entire positive value at its 20% probability. Competitive Buildout, In-House Inference and Campus Impairment each finish with profitable operations. In those paths, the discounted cash needed for construction, replacement and debt service exceeds the subsequent distributions and excess assets available to existing common shareholders.

### Opening balance and period 1

September 30 is the last reported balance sheet. I roll its **$3.522 billion unrestricted cash** forward by adding **$630 million** of disclosed ATM proceeds, the **$388 million** October 1 draw and the **$525 million** transfer from escrow. The transfer reduces restricted cash to **$1.731 billion**. I estimate **$2.600 billion** of interim cash capex, **$250 million** of operating inflow before customer advances and **$300 million** of net customer advances. This gives **$3.015 billion** unrestricted cash at valuation, of which **$600 million** is the opening operating reserve. The modeled balance begins with **$15.582 billion fixed operating assets, −$2.090 billion net operating working capital, $10.596 billion debt and $2.896 billion operating equity**. The interim operating and investment figures are estimates because December cash and supplier settlements were undisclosed. I exclude restricted cash from excess assets. I treat the capped calls and interest hedges with the corresponding financing claims and exclude a standalone derivative addition. [IREN Q1 FY27 Form 10-Q, balance sheet, Notes 8, 13, 19 and 25 and Item 2 liquidity discussion](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817)

P1 runs from December 16, 2026 to December 16, 2027. It combines **196 days of FY27** with **169 days of FY28**, using recognized capacity in each interval. The September quarter’s $200 million of AI Cloud revenue precedes most of the expected anchor acceptances. Management’s more than $4 billion ARR target refers to the 0.3 GW program and assumes commissioning by late January or February. My first fiscal interval averages below 0.3 GW in each case while acceptance ramps. The second interval adds capacity on the deployments that proceed. IREN’s broader $15 billion capex plan was measured from September and included projects whose funding was still targeted. The modeled FY27 amounts below begin at the valuation date, after the estimated interim spend. The FY28 portion includes staged deliveries under the September Dell orders, which begin shipping in the second half of calendar 2027. [IREN Q1 FY27 results, slides 1–3 and footnotes 4–7 and 11–12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [IREN Q1 FY27 presentation, pp. 14 and 19](https://iren.gcs-web.com/static-files/f80da6ea-9d04-489c-ba7f-52f4b38e6680), [IREN Q1 FY27 Form 10-Q, Item 2, Hardware Purchases](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817)

| ID | Average active GPU IT GW, rest of FY27 / start of FY28 | P1 capex, rest of FY27 / start of FY28 | P1 net borrowing | P1 revenue |
|---|---:|---:|---:|---:|
| A | 0.265 / 0.448 | 9.8 / 3.7 | 5.25 | 4.23 |
| B | 0.272 / 0.461 | 11.7 / 6.3 | 6.60 | 4.55 |
| C | 0.265 / 0.430 | 7.4 / 3.0 | 4.10 | 4.12 |
| D | 0.185 / 0.370 | 7.0 / 2.9 | 3.95 | 3.24 |

### How to read the schedules

- **Revenue and costs.** GPU service revenue is average active IT capacity multiplied by reserved and utilized merchant yields. Hardware arrangements recognized under ASC 842 appear in Lease alongside powered-hall rent. Managed compute and software appear in Services. Mining uses distressed realized revenue per unit during the final run-off and ends in P1. The cost stack lists **power, direct support, overhead and SBC**, in that order. D&A follows operating hardware, network and site capital. The model retains SBC as an owner expense. It excludes reported derivative gains and losses and other nonrecurring accounting items, while retaining cash costs caused by the particular outcome. [IREN FY26 Form 10-K, Notes 2–6 and 14 and Item 7](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), [IREN Q1 FY27 Form 10-Q, Notes 2–5 and 11](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817)
- **Reinvestment and the balance sheet.** Capex is gross investment before supplier-credit timing. Working-capital investment includes changes in supplier payables, so the owner cash flow deducts the cash settlement once. Net WC also includes operating receivables and payables, customer advances, operating cash and project-restricted cash. Customer advances are operating because they arise from capacity obligations. Operating lease assets and liabilities stay with operations. Finance leases, GPU facilities and convertibles are financing. I found no material pension balance requiring a separate line. Other reinvestment includes software, deposits, development spending and residual disposal economics. Capacity already funded by opening assets and P1 investment is credited before charging subsequent growth capex. Over each year, fixed assets rise by capex less D&A plus other reinvestment, and fixed assets plus net WC equal debt plus operating equity. All 50 forecast years reconcile. [IREN FY26 Form 10-K, F-6, F-10 and Notes 14–15 and 22–24](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), [IREN Q1 FY27 Form 10-Q, supplemental cash-flow schedule and Notes 11, 17 and 19](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817)
- **Debt and taxes.** P1 funding reflects the disclosed facilities and the different amounts of additional project funding each path can support. Later borrowing starts from `L × net investment`, then applies a project advance and refinancing limit. The 64% ordinary advance is close to the Microsoft facility’s $3.645 billion relative to its $5.8 billion hardware package. As the initial contract support runs off, refinancing is limited by cash earnings after replacement and a modeled coverage cushion. The cushion is a lending assumption. Interest is charged on opening debt and rises from 4.1% to 7.4% as low-coupon convertibles and initial facilities mature. Existing holders fund shortfalls at `r` with constant shares. The 25.5% mature tax rate reflects the 21% U.S. federal rate and additional jurisdictional tax. FY26 cash income tax was $2.7 million, and IREN disclosed $1.73 billion of gross loss carryforwards with a $209 million deferred-tax valuation allowance. I use $850 million of initially usable losses, an 80% annual offset ceiling and limited recognition of new losses. I assume no material additional transferable credits. [IREN FY26 Form 10-K, F-10 and Notes 23 and 28](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), [IREN Q1 FY27 Form 10-Q, Notes 19 and 23](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817), [IRS corporate tax rate](https://www.irs.gov/irm/part21/irm_21-007-004r), [IRS Form 1120 instructions, NOL deduction](https://www.irs.gov/instructions/i1120)
- **Terminal economics.** I use 3% nominal growth, consistent with moderate real expansion and the Fed’s longer-run 2% inflation projection. Final explicit growth is 2.7%, 3.1%, 2.3% and 3.6% in A–D. The last years shift toward price and mix on installed capacity, slowing new construction while retaining fleet replacement. Terminal reinvestment follows the required return formula, so it can differ from the last explicit year’s equipment and payment timing. B extends through P20 because its power-led expansion continues to grow more than two points above `g` after P10. By P20 competing power and compute are available on equivalent terms, so no outcome earns a terminal premium on new investment. [Federal Reserve December 2026 projections, Figure 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm), [IREN Q1 FY27 presentation, development and power pipeline](https://iren.gcs-web.com/static-files/f80da6ea-9d04-489c-ba7f-52f4b38e6680)

The calculation and independent balance-sheet checks are reproducible. The scripts use decimal arithmetic, verify a known discounting result, and multiply period-end discount factors successively. [DCF script](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261216T194728Z-5ba4/workings/02-model-dcf.ps1), [Schedule and audit script](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261216T194728Z-5ba4/workings/02-model-schedules.ps1)

### A · Competitive Buildout

**$0.00 per share, with an unfloored value of −$7.76.** Accepted capacity raises margins in P1–P3. P4 has a renewal and utilization setback while hardware costs continue. New contracts and better overhead absorption restore margins in P5–P9. P10 adds comparatively little equipment and earns an 18.1% margin. Near-term equipment and construction obligations and later replacement absorb most of the value from the operating growth.

| P | Services | Lease | Mining | Revenue | Cost stack | D&A | EBIT | Margin | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 1.56 | 2.65 | 0.01 | 4.23 | 0.23 / 0.32 / 0.79 / 0.39 | 2.10 | 0.40 | 9.5% | 0.43 | 0.00 | −0.03 |
| 2 | 2.24 | 3.49 | 0.00 | 5.73 | 0.32 / 0.42 / 0.85 / 0.48 | 2.86 | 0.79 | 13.8% | 0.72 | 0.01 | 0.06 |
| 3 | 2.97 | 4.26 | 0.00 | 7.22 | 0.42 / 0.55 / 0.94 / 0.54 | 3.74 | 1.03 | 14.3% | 0.76 | 0.02 | 0.25 |
| 4 | 2.87 | 3.82 | 0.00 | 6.68 | 0.41 / 0.56 / 0.86 / 0.44 | 3.72 | 0.69 | 10.4% | 0.73 | 0.00 | −0.03 |
| 5 | 3.60 | 4.49 | 0.00 | 8.09 | 0.49 / 0.66 / 0.93 / 0.46 | 4.42 | 1.12 | 13.9% | 0.63 | 0.06 | 0.44 |
| 6 | 4.32 | 5.01 | 0.00 | 9.33 | 0.57 / 0.78 / 1.00 / 0.45 | 5.26 | 1.27 | 13.6% | 0.73 | 0.16 | 0.38 |
| 7 | 5.22 | 5.63 | 0.00 | 10.85 | 0.67 / 0.90 / 1.09 / 0.42 | 6.10 | 1.67 | 15.4% | 1.01 | 0.19 | 0.47 |
| 8 | 5.95 | 5.93 | 0.00 | 11.88 | 0.73 / 0.99 / 1.13 / 0.42 | 6.63 | 1.99 | 16.7% | 1.40 | 0.17 | 0.42 |
| 9 | 6.66 | 6.14 | 0.00 | 12.80 | 0.79 / 1.06 / 1.20 / 0.45 | 7.12 | 2.18 | 17.0% | 1.62 | 0.16 | 0.40 |
| 10 | 7.07 | 6.09 | 0.00 | 13.16 | 0.80 / 1.08 / 1.23 / 0.46 | 7.21 | 2.38 | 18.1% | 1.79 | 0.17 | 0.42 |

| P | Capex | WC investment | Other | Net borrowing | Owner CF | PV | Fixed assets | Net WC | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.50 | −1.71 | 0.13 | 5.25 | −4.60 | −4.21 | 27.12 | −3.80 | 15.85 | 7.47 |
| 2 | 0.90 | 0.97 | 0.13 | −0.73 | 0.19 | 0.16 | 25.29 | −2.83 | 15.12 | 7.34 |
| 3 | 2.18 | 0.15 | 0.15 | −1.96 | −0.47 | −0.35 | 23.89 | −2.68 | 13.15 | 8.06 |
| 4 | 2.09 | 0.16 | 0.15 | −2.69 | −1.40 | −0.98 | 22.40 | −2.52 | 10.46 | 9.42 |
| 5 | 5.26 | 0.35 | 0.17 | 0.87 | −0.05 | −0.03 | 23.42 | −2.17 | 11.33 | 9.91 |
| 6 | 10.04 | 0.21 | 0.19 | 3.31 | −1.48 | −0.86 | 28.38 | −1.96 | 14.64 | 11.78 |
| 7 | 12.05 | 0.52 | 0.22 | 4.27 | −1.94 | −1.03 | 34.54 | −1.45 | 18.91 | 14.18 |
| 8 | 10.26 | 0.80 | 0.23 | 2.99 | −1.26 | −0.61 | 38.41 | −0.65 | 21.90 | 15.86 |
| 9 | 10.46 | 0.02 | 0.25 | 2.31 | −0.90 | −0.40 | 41.99 | −0.63 | 24.21 | 17.16 |
| 10 | 7.38 | 0.33 | 0.26 | 0.49 | 0.14 | 0.06 | 42.42 | −0.30 | 24.69 | 17.43 |

### B · Power Scarcity

**$30.88 per share.** P1–P5 benefit from accepted anchor capacity and higher rates on scarce incremental capacity. In P4 the renewal pressure on some hardware is absorbed by new deliveries. P6–P12 capture further energized sites and operating leverage. P13–P20 progressively slow expansion. Competition stops the margin from rising materially once the early deployment advantage has been monetized. P20 supports about 5.1 GW of combined active GPU and hall IT capacity, requiring several projects beyond the current operating footprint.

| P | Services | Lease | Mining | Revenue | Cost stack | D&A | EBIT | Margin | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 1.69 | 2.85 | 0.01 | 4.55 | 0.26 / 0.35 / 0.85 / 0.42 | 2.24 | 0.42 | 9.2% | 0.43 | 0.00 | −0.02 |
| 2 | 2.75 | 4.30 | 0.00 | 7.05 | 0.40 / 0.53 / 0.99 / 0.59 | 3.40 | 1.14 | 16.1% | 0.79 | 0.02 | 0.33 |
| 3 | 3.85 | 5.47 | 0.00 | 9.32 | 0.53 / 0.70 / 1.14 / 0.70 | 4.50 | 1.76 | 18.9% | 0.82 | 0.16 | 0.78 |
| 4 | 4.93 | 6.38 | 0.00 | 11.31 | 0.65 / 0.86 / 1.26 / 0.75 | 5.57 | 2.23 | 19.7% | 0.77 | 0.41 | 1.05 |
| 5 | 6.27 | 7.46 | 0.00 | 13.73 | 0.77 / 1.02 / 1.41 / 0.78 | 6.69 | 3.05 | 22.2% | 0.90 | 0.58 | 1.57 |
| 6 | 7.90 | 8.62 | 0.00 | 16.52 | 0.92 / 1.23 / 1.59 / 0.79 | 8.10 | 3.89 | 23.5% | 1.19 | 0.72 | 1.97 |
| 7 | 9.75 | 9.76 | 0.00 | 19.51 | 1.08 / 1.43 / 1.79 / 0.76 | 9.41 | 5.03 | 25.8% | 1.66 | 0.89 | 2.47 |
| 8 | 11.86 | 10.86 | 0.00 | 22.72 | 1.24 / 1.65 / 2.01 / 0.80 | 10.84 | 6.18 | 27.2% | 2.25 | 1.04 | 2.89 |
| 9 | 14.09 | 11.80 | 0.00 | 25.89 | 1.41 / 1.87 / 2.26 / 0.91 | 12.27 | 7.17 | 27.7% | 2.74 | 1.17 | 3.26 |
| 10 | 16.28 | 12.79 | 0.00 | 29.07 | 1.58 / 2.10 / 2.52 / 1.02 | 13.72 | 8.14 | 28.0% | 3.20 | 1.31 | 3.63 |
| 11 | 18.10 | 14.28 | 0.00 | 32.38 | 1.76 / 2.34 / 2.79 / 1.13 | 15.29 | 9.06 | 28.0% | 3.67 | 1.43 | 3.97 |
| 12 | 19.84 | 15.68 | 0.00 | 35.53 | 1.94 / 2.57 / 3.04 / 1.24 | 16.80 | 9.94 | 28.0% | 4.17 | 1.53 | 4.24 |
| 13 | 21.43 | 16.97 | 0.00 | 38.41 | 2.10 / 2.78 / 3.28 / 1.34 | 18.17 | 10.74 | 28.0% | 4.65 | 1.61 | 4.47 |
| 14 | 22.94 | 18.20 | 0.00 | 41.15 | 2.25 / 2.98 / 3.50 / 1.44 | 19.48 | 11.49 | 27.9% | 5.09 | 1.70 | 4.70 |
| 15 | 24.31 | 19.32 | 0.00 | 43.63 | 2.39 / 3.16 / 3.70 / 1.53 | 20.66 | 12.19 | 27.9% | 5.51 | 1.77 | 4.90 |
| 16 | 25.49 | 20.29 | 0.00 | 45.78 | 2.51 / 3.33 / 3.87 / 1.60 | 21.72 | 12.74 | 27.8% | 5.88 | 1.82 | 5.04 |
| 17 | 26.60 | 21.20 | 0.00 | 47.79 | 2.63 / 3.48 / 4.04 / 1.67 | 22.70 | 13.27 | 27.8% | 6.21 | 1.88 | 5.18 |
| 18 | 27.62 | 22.04 | 0.00 | 49.67 | 2.73 / 3.62 / 4.19 / 1.74 | 23.63 | 13.76 | 27.7% | 6.52 | 1.93 | 5.31 |
| 19 | 28.57 | 22.83 | 0.00 | 51.39 | 2.84 / 3.77 / 4.33 / 1.80 | 24.55 | 14.11 | 27.5% | 6.80 | 1.95 | 5.37 |
| 20 | 29.47 | 23.51 | 0.00 | 52.98 | 2.89 / 3.84 / 4.46 / 1.85 | 24.96 | 14.99 | 28.3% | 7.08 | 2.10 | 5.81 |

| P | Capex | WC investment | Other | Net borrowing | Owner CF | PV | Fixed assets | Net WC | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18.00 | −2.20 | 0.13 | 6.60 | −7.11 | −6.49 | 31.47 | −4.29 | 17.20 | 9.98 |
| 2 | 1.08 | 0.98 | 0.15 | −1.01 | 0.50 | 0.42 | 29.31 | −3.32 | 16.19 | 9.81 |
| 3 | 2.47 | −0.74 | 0.19 | −2.19 | 1.17 | 0.89 | 27.47 | −4.05 | 13.99 | 9.42 |
| 4 | 7.53 | −0.58 | 0.22 | 1.02 | 0.47 | 0.33 | 29.65 | −4.64 | 15.02 | 10.00 |
| 5 | 10.85 | 0.81 | 0.27 | 3.35 | −0.32 | −0.20 | 34.08 | −3.83 | 18.37 | 11.88 |
| 6 | 15.74 | 0.83 | 0.31 | 5.62 | −1.19 | −0.69 | 42.03 | −3.00 | 23.99 | 15.05 |
| 7 | 18.08 | 0.94 | 0.36 | 6.38 | −1.12 | −0.59 | 51.06 | −2.05 | 30.37 | 18.64 |
| 8 | 19.99 | 0.82 | 0.42 | 6.65 | −0.85 | −0.41 | 60.64 | −1.24 | 37.02 | 22.38 |
| 9 | 21.47 | −0.03 | 0.47 | 6.17 | −0.21 | −0.09 | 70.30 | −1.27 | 43.19 | 25.85 |
| 10 | 23.22 | −0.06 | 0.53 | 6.38 | 0.04 | 0.02 | 80.33 | −1.32 | 49.57 | 29.43 |
| 11 | 25.40 | −0.10 | 0.58 | 6.78 | 0.15 | 0.06 | 91.02 | −1.42 | 56.35 | 33.25 |
| 12 | 26.26 | 0.03 | 0.64 | 6.49 | 0.59 | 0.20 | 101.12 | −1.39 | 62.83 | 36.90 |
| 13 | 26.73 | 0.06 | 0.68 | 5.95 | 1.12 | 0.35 | 110.36 | −1.33 | 68.79 | 40.25 |
| 14 | 27.55 | 0.02 | 0.73 | 5.64 | 1.53 | 0.43 | 119.15 | −1.30 | 74.43 | 43.42 |
| 15 | 27.70 | 0.08 | 0.77 | 5.05 | 2.07 | 0.53 | 126.96 | −1.22 | 79.48 | 46.26 |
| 16 | 27.86 | 0.07 | 0.81 | 4.49 | 2.51 | 0.59 | 133.90 | −1.15 | 83.97 | 48.78 |
| 17 | 28.24 | 0.04 | 0.84 | 4.11 | 2.87 | 0.62 | 140.28 | −1.12 | 88.07 | 51.09 |
| 18 | 28.69 | 0.03 | 0.88 | 3.82 | 3.17 | 0.62 | 146.22 | −1.09 | 91.89 | 53.24 |
| 19 | 29.55 | −0.02 | 0.91 | 3.77 | 3.24 | 0.58 | 152.14 | −1.11 | 95.66 | 55.36 |
| 20 | 26.23 | 0.41 | 0.93 | 1.67 | 4.87 | 0.80 | 154.34 | −0.70 | 97.33 | 56.30 |

### C · In-House Inference

**$0.00 per share, with an unfloored value of −$22.33.** P1–P2 retain attractive early reserved business. P3–P6 lose pricing and utilization as customer-owned accelerators take a larger share of workloads and the premium contract ends. IREN cuts GPU expansion and grows powered-hall leases. That mix, lower overhead and slower replacement restore part of the margin in P7–P10. The transition consumes advances and requires substantial debt repayment while revenue is under pressure.

| P | Services | Lease | Mining | Revenue | Cost stack | D&A | EBIT | Margin | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 1.52 | 2.59 | 0.02 | 4.12 | 0.22 / 0.30 / 0.75 / 0.38 | 1.75 | 0.72 | 17.6% | 0.43 | 0.02 | 0.27 |
| 2 | 1.88 | 2.82 | 0.00 | 4.70 | 0.26 / 0.35 / 0.73 / 0.39 | 2.06 | 0.91 | 19.4% | 0.67 | 0.02 | 0.23 |
| 3 | 2.02 | 2.75 | 0.00 | 4.78 | 0.29 / 0.40 / 0.70 / 0.36 | 2.30 | 0.73 | 15.2% | 0.74 | 0.00 | −0.01 |
| 4 | 1.71 | 2.38 | 0.00 | 4.09 | 0.28 / 0.40 / 0.62 / 0.27 | 2.20 | 0.32 | 7.8% | 0.67 | 0.00 | −0.36 |
| 5 | 1.55 | 2.35 | 0.00 | 3.90 | 0.27 / 0.42 / 0.57 / 0.22 | 2.10 | 0.31 | 7.9% | 0.58 | 0.00 | −0.27 |
| 6 | 1.38 | 2.34 | 0.00 | 3.72 | 0.28 / 0.45 / 0.53 / 0.18 | 2.14 | 0.14 | 3.9% | 0.46 | 0.00 | −0.32 |
| 7 | 1.43 | 2.56 | 0.00 | 3.99 | 0.30 / 0.49 / 0.52 / 0.16 | 2.23 | 0.29 | 7.2% | 0.33 | 0.00 | −0.04 |
| 8 | 1.49 | 2.69 | 0.00 | 4.18 | 0.32 / 0.53 / 0.51 / 0.15 | 2.30 | 0.39 | 9.3% | 0.33 | 0.00 | 0.05 |
| 9 | 1.55 | 2.82 | 0.00 | 4.37 | 0.33 / 0.55 / 0.52 / 0.15 | 2.36 | 0.46 | 10.6% | 0.40 | 0.00 | 0.06 |
| 10 | 1.58 | 2.89 | 0.00 | 4.47 | 0.33 / 0.56 / 0.53 / 0.16 | 2.37 | 0.53 | 11.8% | 0.45 | 0.01 | 0.07 |

| P | Capex | WC investment | Other | Net borrowing | Owner CF | PV | Fixed assets | Net WC | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.40 | −1.13 | 0.14 | 4.10 | −3.29 | −3.01 | 24.37 | −3.22 | 14.70 | 6.46 |
| 2 | 0.68 | 1.22 | 0.11 | −0.05 | 0.23 | 0.20 | 23.10 | −2.00 | 14.65 | 6.45 |
| 3 | 1.05 | 0.64 | 0.11 | −2.45 | −1.96 | −1.49 | 21.96 | −1.36 | 12.20 | 8.39 |
| 4 | 1.29 | 0.70 | 0.10 | −2.50 | −2.76 | −1.92 | 21.15 | −0.66 | 9.70 | 10.79 |
| 5 | 2.36 | 0.08 | 0.10 | −2.50 | −3.21 | −2.04 | 21.51 | −0.58 | 7.20 | 13.73 |
| 6 | 3.68 | 0.12 | 0.10 | −2.50 | −4.58 | −2.67 | 23.15 | −0.46 | 4.70 | 17.99 |
| 7 | 4.27 | 0.21 | 0.10 | −0.25 | −2.65 | −1.41 | 25.29 | −0.25 | 4.45 | 20.59 |
| 8 | 3.68 | 0.32 | 0.10 | 0.95 | −0.80 | −0.39 | 26.78 | 0.07 | 5.40 | 21.44 |
| 9 | 3.51 | 0.01 | 0.11 | 0.70 | −0.51 | −0.23 | 28.04 | 0.08 | 6.10 | 22.02 |
| 10 | 2.55 | 0.10 | 0.11 | 0.25 | −0.07 | −0.03 | 28.33 | 0.18 | 6.35 | 22.16 |

### D · Campus Impairment

**$0.00 per share, with an unfloored value of −$8.53.** Lost capacity and cash costs from the impaired program hold P1 margin at 2.4%. P2–P3 benefit from deployment on surviving sites. A P4 renewal setback reduces margin while D&A remains high. P5–P10 recover through utilization, lower overhead per unit and a narrower program. Existing and accepted projects have value, but the cost of completing or unwinding obligations and refinancing the remaining business exceeds the common residual.

| P | Services | Lease | Mining | Revenue | Cost stack | D&A | EBIT | Margin | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 1.20 | 2.02 | 0.02 | 3.24 | 0.19 / 0.27 / 0.83 / 0.30 | 1.58 | 0.08 | 2.4% | 0.43 | 0.00 | −0.36 |
| 2 | 1.48 | 2.30 | 0.00 | 3.78 | 0.23 / 0.30 / 0.65 / 0.32 | 1.86 | 0.42 | 11.1% | 0.66 | 0.00 | −0.25 |
| 3 | 1.84 | 2.63 | 0.00 | 4.47 | 0.28 / 0.36 / 0.68 / 0.34 | 2.30 | 0.52 | 11.6% | 0.73 | 0.00 | −0.21 |
| 4 | 1.93 | 2.57 | 0.00 | 4.49 | 0.30 / 0.39 / 0.65 / 0.30 | 2.47 | 0.39 | 8.8% | 0.67 | 0.00 | −0.27 |
| 5 | 2.15 | 2.66 | 0.00 | 4.82 | 0.31 / 0.41 / 0.65 / 0.27 | 2.58 | 0.60 | 12.4% | 0.57 | 0.00 | 0.02 |
| 6 | 2.48 | 2.85 | 0.00 | 5.33 | 0.35 / 0.47 / 0.66 / 0.26 | 2.94 | 0.66 | 12.5% | 0.51 | 0.01 | 0.15 |
| 7 | 2.76 | 2.98 | 0.00 | 5.74 | 0.37 / 0.50 / 0.66 / 0.22 | 3.14 | 0.83 | 14.5% | 0.56 | 0.02 | 0.26 |
| 8 | 3.14 | 3.14 | 0.00 | 6.28 | 0.41 / 0.55 / 0.68 / 0.22 | 3.40 | 1.02 | 16.2% | 0.67 | 0.02 | 0.32 |
| 9 | 3.53 | 3.28 | 0.00 | 6.82 | 0.44 / 0.60 / 0.72 / 0.24 | 3.66 | 1.16 | 17.0% | 0.78 | 0.02 | 0.36 |
| 10 | 3.77 | 3.29 | 0.00 | 7.06 | 0.45 / 0.61 / 0.74 / 0.25 | 3.73 | 1.29 | 18.3% | 0.88 | 0.03 | 0.38 |

| P | Capex | WC investment | Other | Net borrowing | Owner CF | PV | Fixed assets | Net WC | Debt | Operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.90 | −0.46 | 0.13 | 3.95 | −4.40 | −4.02 | 24.03 | −2.55 | 14.55 | 6.94 |
| 2 | 0.59 | 1.09 | 0.10 | −0.08 | −0.24 | −0.20 | 22.85 | −1.45 | 14.47 | 6.92 |
| 3 | 1.00 | 0.08 | 0.11 | −2.40 | −1.50 | −1.14 | 21.66 | −1.38 | 12.07 | 8.21 |
| 4 | 1.37 | 0.07 | 0.11 | −2.47 | −1.83 | −1.28 | 20.67 | −1.30 | 9.60 | 9.77 |
| 5 | 1.74 | 0.32 | 0.11 | −1.77 | −1.35 | −0.86 | 19.95 | −0.98 | 7.83 | 11.13 |
| 6 | 2.87 | 0.31 | 0.12 | 0.24 | 0.02 | 0.01 | 20.01 | −0.67 | 8.07 | 11.27 |
| 7 | 4.39 | 0.24 | 0.13 | 1.04 | −0.33 | −0.17 | 21.39 | −0.43 | 9.10 | 11.85 |
| 8 | 5.31 | 0.27 | 0.14 | 1.49 | −0.51 | −0.25 | 23.44 | −0.16 | 10.59 | 12.69 |
| 9 | 5.56 | −0.04 | 0.15 | 1.28 | −0.37 | −0.16 | 25.48 | −0.20 | 11.87 | 13.41 |
| 10 | 3.97 | 0.16 | 0.15 | 0.35 | 0.18 | 0.07 | 25.87 | −0.04 | 12.23 | 13.61 |

### E · Creditor Restructuring

The recovery case gives **$0.00 to common**. The gross asset and claim bridge is an aggregate upper bound on common recovery before entity-level restrictions. Project-restricted cash and pledged equipment first serve their associated creditors. The equipment and site recovery percentages are judgments. The current IREN book values and Core Scientific’s reorganization show why the assets can continue to generate revenue even when the common residual is exhausted. [IREN Q1 FY27 Form 10-Q, Notes 8, 11, 17 and 19 and financing exhibits 10.1–10.3](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817), [Core Scientific Chapter 11 disclosure and plan summary](https://www.sec.gov/Archives/edgar/data/1839341/000119312523170749/d398991dex992.htm)

| Recovery item | USD billions |
|---|---:|
| $7.80bn hardware at 40% | 3.120 |
| $6.55bn sites and facilities at 72% | 4.716 |
| Other recoveries | 0.260 |
| Opening unrestricted and restricted cash | 4.746 |
| **Gross proceeds** | **12.842** |
| September recourse and nonrecourse principal plus October draw | 10.429 |
| Finance lease claims | 0.311 |
| Other priority and supplier claims | 1.550 |
| Customer advance claims or equivalent contract offsets | 1.900 |
| Wind-down and restructuring cost | 0.550 |
| **Claims and costs** | **14.740** |
| **Unfloored residual / residual per share** | **−1.898 / −$4.09** |

### Terminal calculations and size check

Net investment is capex less D&A plus working-capital and other reinvestment. Owner cash flow is net income less net investment plus net borrowing. The terminal year uses `(g / R) × NOPAT` for net investment, `L × net investment` for borrowing, and terminal owner cash flow divided by `r − g` for terminal value. Opening excess assets are added once.

| ID | Terminal revenue | EBIT | NOPAT | Interest | Net income | Net investment | Borrowing | Owner CF | Terminal value | PV of terminal | PV of explicit CF | Unfloored/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 13.550 | 2.450 | 1.825 | 1.827 | 0.442 | 0.579 | 0.493 | 0.356 | 5.516 | 2.234 | −8.255 | −$7.76 |
| B | 54.570 | 15.437 | 11.500 | 7.203 | 6.047 | 3.647 | 3.104 | 5.504 | 85.205 | 13.975 | −2.043 | $30.88 |
| C | 4.606 | 0.546 | 0.407 | 0.470 | 0.049 | 0.129 | 0.110 | 0.030 | 0.464 | 0.188 | −12.977 | −$22.33 |
| D | 7.273 | 1.330 | 0.991 | 0.905 | 0.305 | 0.314 | 0.267 | 0.258 | 3.995 | 1.618 | −7.994 | −$8.53 |

| ID | P5 model / research | P10 model / research | Source of the gap |
|---|---:|---:|---|
| A | 8.09 / 7.50 | 13.16 / 12.50 | Higher contracted pricing and renewal yield on operating capacity. |
| B | 13.73 / 12.00 | 29.07 / 25.00 | More monetized IT capacity and higher yields while competing power is scarce. |
| C | 3.90 / 3.50 | 4.47 / 4.50 | The early booked GPU program contributes more. Lower renewal rates and a higher shell mix bring P10 back near the research size. |
| D | 4.82 / 4.50 | 7.06 / 6.50 | Remaining sites earn ordinary industry prices and can support some additional power-backed leasing. |

All deviations are within 25%, and the research market sizes and probabilities remain in place. The FY26 operating return on average invested capital was **−23.92%**, or **−8.75%** after removing the mining impairments and PP&E disposal loss. The calculation uses June 2025 and June 2026 invested capital of **$2.441 billion and $6.311 billion**, and gives no tax benefit on negative EBIT. [IREN FY26 Form 10-K, F-6, F-7 and Notes 13, 14, 17 and 23](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

## 3. Material assumptions

The ranges are one-at-a-time test ranges. The four explicit scenario paths preserve their different price, deployment and financing mechanics when a shared assumption changes.

| Assumption | Final value and tested evidence range | Outcomes and basis |
|---|---|---|
| Long-run GPU rate | **1.075×** the scenario rate curves, tested **0.82–1.16×**. Final reserved reference yields are $11.43m per IT MW-year in A and D, $13.65m in B and $8.37m in C, before weighting merchant utilization. | A–D. Signed capacity, vintage discounts, substitutes and replacement economics. |
| Higher-priced anchor tranche | **$22m per IT MW-year** for five years, modeled on **15–40 MW** depending on the path. Half-year-equivalent P1 recognition. | A–D. IREN disclosed the rate and the prepayment coverage. The deployed size and acceptance timing are judgments. |
| Delivered GPU and network capex | **$28.5m per IT MW**, tested **$24m–$36m**. The near-term fleet starts at $26.5m per MW and transitions to the long-run figure. | A–D. Dell packages and HIVE procurement. |
| Economic hardware refresh | **5.25 years**, tested **4.5–6.5**. Applied modifiers are 1.00× A, 0.96× B, 1.20× C and 1.05× D. | A–D. Shorter turnaround on frontier-heavy capacity, longer life on surviving inference and repurposed fleets. |
| Facility cost and life | **$12.25m per critical IT MW**, tested **$10.5m–$15m**. 20-year site life. | A–D. Existing-site reuse and comparable priced expansions. |
| Debt cost | **4.1% opening, 7.4% mature**, tested **5.96–9.51%** on mature funding. | A–D. Existing IREN instrument mix and new project credit. |
| Eligible construction borrowing | **64%** advance on eligible net investment, tested **53–72%**. **1.45×** maintenance-cash interest coverage, tested **1.25–1.75×**, as initial contractual support runs off. | A–D. Microsoft’s financing relative to hardware cost, matched project funding, and lower advances on riskier builds. |
| P1 program scope and incremental debt | **$9.90–18.00bn** of capex and **$3.95–6.60bn** of borrowing across cases. Tested scope multipliers are **0.84–1.18×** and financing multipliers **0.72–1.20×**. | A–D. IREN’s $15bn plan, committed sources, discretionary projects and the hard Dell commitments. B follows the faster program. A, C and D stage discretionary amounts. |
| Active capacity | Scenario build paths allocate **0.30–1.12 GW of GPU capacity** at P10 in C through A/D, with B at **2.10 GW** in P10 and **3.81 GW** at P20. Tested the later paths at **0.78–1.16×**. | A–D. Relative to the base, the range allows for losing or delivering an additional large campus phase. Gross power rights are converted to IT load by project scope. |
| Merchant utilization and hall yield | **74%** starting merchant utilization, tested **58–85%**. Base hall rent **$1.71m per IT MW-year**, tested **$1.48m–$2.20m**. Merchant quote modeled at **76%** of the relevant reserved benchmark before utilization. | A–D. Reserved take-up, Nebius spot variation and Applied Digital lease economics. |
| Power and direct support | **$0.65m and $0.76m per GPU IT MW-year**, tested **$0.48m–$0.89m** and **$0.63m–$1.04m**, respectively. | A–D. Microsoft’s direct project economics, IREN’s segment costs and more expensive high-density B installations. Support includes networking, service, labor and repairs. |
| Overhead and SBC | Core overhead includes **$165m fixed** and **8.1% of revenue**, plus early ramp and affected-site expense. Tested overhead at **0.83–1.25×**. Mature SBC **3.5% of revenue**, tested **2.3–5.2%**. | A–D. September’s $118m cash operating-expense measure and $106m SBC support a heavier opening run rate. Absorption improves as accepted MW rises. |
| Supplier, receivable and advance terms | **38 capex payable days**, tested **25–52**. **42 receivable days**, tested **30–64**. Mature contract advances **12% of revenue**, tested **6.5–20%**, with early balances modeled separately and tested at **0.75–1.20×**. | A–D. IREN’s 30-day Dell term, capex payables, cash-flow history and Microsoft’s later credits against fees. |
| Tax and tax attributes | **25.5%**, tested **21–28.5%**. Usable opening NOL **$0.85bn**, tested **$0.30–1.40bn**. | A–D. Partial recognition of geographically constrained losses against a mixed statutory rate. No perpetual NOL benefit. |
| Opening cash burn and minimum liquidity | **$2.60bn** stub cash capex, tested **$1.90–3.30bn**. Operating cash is **$0.60bn** at opening and at least **6.5% of revenue** as the business scales. | A–E through opening cash. Judgments using the FY27 plan, latest cash intensity and equipment payment terms. |
| Long-run growth and reinvestment | **3.0%** nominal growth, tested **2.2–3.8%**. Return on new capital **9.46%**. | A–D. Positive nominal growth after convergence, with no demonstrated moat beyond the last explicit year. |
| Recovery | **40% hardware and 72% facility recovery** on the modeled asset pools, and **$14.74bn** claims and costs. | E. Secured collateral, plausible equipment liquidation discounts, customer claims and administration. Asset-specific auction recoveries are unknown. |

The forecast-period ranges use IREN’s contractual and cash-flow disclosures, comparable transactions and the primary follow-up evidence below. [IREN Q1 FY27 Form 10-Q, Notes 4, 11, 17, 19 and 24–25](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817), [IREN Q1 FY27 results and assumptions, slides 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [Applied Digital FY26 Form 10-K, HPC lease portfolio](https://ir.applieddigital.com/sec-filings/all-sec-filings/content/0001144879-26-000048/apld-20260531.htm)

## 4. Research on the key assumptions

I recorded what would raise and lower each input before opening new evidence. The initial screen selected rental pricing, GPU capex, economic refresh, facility capex and mature borrowing cost. Those five remain the largest movers in the final endpoint reruns. Each reported endpoint changes one input while retaining the other final assumptions. The updated model revalues all four operating paths. The initial operating model produced **$5.39 weighted**, with B at **$26.96**. The final model adds the specifically disclosed premium tranche, raises the mature pricing and capital-cost assumptions, stages discretionary P1 construction and slows physical additions at maturity. The final weighted result is **$6.18**. [Dated hypotheses and decisions](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261216T194728Z-5ba4/workings/02-model-evidence.md), [Full endpoint screen](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261216T194728Z-5ba4/workings/02-model-screen.csv)

**N1 · GPU rental realization.** IREN’s November release discloses one five-year contract at about **$22 million per IT MW-year**, with a customer advance covering about **90% of associated GPU capex**. The $40 million figure is short-term. CoreWeave separately disclosed about $40 million per MW on three-to-six-month contracts, confirming an urgency premium without establishing five-year economics. HIVE disclosed $350 million over five years for 2,016 GB300s, about **$3.96 per GPU-hour** if normalized over every hour. On the lower side, Nebius’s December 15 spot table ranged from **$3.29 for B200** in its U.S. Central region to **$5.08 for B300** in U.S. North, with older H200s near **$2.21** in U.S. Central. I give the direct long contract weight as a limited early tranche. For later periods I raise the blended reserved rates by 7.5%, supported by the higher replacement-cost evidence and contract prices. I preserve the large differences in renewal pricing between the three industry paths. The contract’s size and future renewal rate remain unsettled. [IREN November results, slides 1 and 3, footnotes 6–7](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [CoreWeave December prospectus, prospectus summary and short-dated contracts](https://www.sec.gov/Archives/edgar/data/1769628/000162828026077540/coreweave-prelimprosupp.htm), [HIVE five-year BUZZ HPC agreement, contract description](https://www.hivedigitaltechnologies.com/news/hives-buzz-hpc-signs-350-million-ai-cloud-services-agreement-with-investment-grade-enterprise-customer/print/), [Nebius live spot prices, December 15 table](https://nebius.com/spot-prices)

**N2 · Hardware cost.** IREN’s Dell packages imply roughly **$26.7–29 million per IT MW**. HIVE disclosed a **$165 million** GB200 purchase and **$186.9 million** of GB300 purchase commitments. Using NVIDIA’s reference maximum of 142 kW for a 72-GPU GB300 rack, the 2,016-GPU HIVE deal would have roughly 4 MW of rack load and about **$47 million per rack MW** before accounting for external network load and differences in configuration. This check supports higher spending for dense new deployments. It is less comparable than IREN’s own packages, which include more infrastructure scope and use a site IT-load denominator. I move the long-run blended hardware cost to **$28.5 million per IT MW**. The lower endpoint allows cheaper equipment and reused components, while the upper endpoint weights dense systems and network fit-out more heavily. [IREN Microsoft 8-K, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1878848/000114036125040072/ef20058139_ex99-2.htm), [IREN May 26 Form 8-K, Dell purchase terms](https://irisenergy.gcs-web.com/static-files/01a90397-2d8d-4838-a78b-0c7e6c217f9c#page=4), [HIVE Q2 FY27 presentation, financing and purchase disclosures](https://www.hivedigitaltechnologies.com/medias/hivesite/reporting/HIVE%20Earnings%20Q2%20F2027.pdf#page=59), [NVIDIA GB300 reference architecture, rack components and power](https://docs.nvidia.com/reference-architectures/nvl72-ai-factory/components)

**N3 · Refresh life.** Nebius moved server and network equipment from four to five years based on observed use and utilization commitments. CoreWeave reports six years for technology equipment. Amazon shortened a subset from six to five and cited the implications for AWS depreciation. IREN uses five years on the financed hardware described in its filing, and the spot market still sells older GPUs at a discount. These observations support a **5.25-year** base economic life, down from 5.40, with longer selective redeployment in C. Accounting lives and actual future billable lives can diverge. [Nebius Q3 2026 Form 6-K Exhibit 99.2, D&A discussion](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [CoreWeave FY25 property and equipment schedule](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/R43.htm), [Amazon FY24 Form 10-K, equipment useful-life changes](https://www.sec.gov/Archives/edgar/data/1018724/000101872425000004/amzn-20241231.htm), [IREN FY26 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)

**N4 · Facility capex.** Iron Mountain lists two comparable Richmond projects at **$594.6 million and $589.0 million for 48 MW each**, about **$12.39 million and $12.27 million per MW**. Its India projects are materially cheaper and Northern Virginia projects can be more expensive. Cipher’s Barber Lake disclosures show why contract changes and tenant reimbursement affect net sponsor cost. Together with Applied Digital’s earlier $11–13 million site benchmark, the evidence supports **$12.25 million**, up from $11.75 million. [Iron Mountain Q3 2026 supplement, Data Center Expansion and Development Activity](https://www.sec.gov/Archives/edgar/data/1020569/000102056926000081/q32026srpfinal.htm), [Cipher October 2026 lease amendment presentation, Barber Lake costs to complete](https://www.sec.gov/Archives/edgar/data/1819989/000119312526419743/d134900dex991.htm), [Applied Digital project capex and capitalization slides](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000036/apld_invxinvestorpresent.htm)

**N5 · Mature borrowing cost.** CoreWeave closed a **$4.347 billion** facility backed by investment-grade offtake in December. It priced at SOFR plus 300 basis points, with an **implied yield of 7.4% including original issue discount**. CoreWeave reported a **7.9%** weighted debt cost at September. IREN’s strongest dedicated tranche was priced at 5.96%, with other recent equipment facilities at 9.0% and 9.51%. The closed December transaction makes **7.4%** a better mature blend than 7.0%, while IREN’s actual spread between instruments supports both bounds. [CoreWeave December 14 Form 8-K, Item 1.01 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000496/crwv-20261211.htm), [CoreWeave financing release, pricing and OID footnote](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000496/ex991ddtl45.htm), [IREN Q1 FY27 Form 10-Q, Note 19](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817)

## 5. Final tables

### Persistence

`r` is **9.46%** in every case. **31.71% of terminal NOPAT** is reinvested under `g/R`. Historical FY26 return on invested capital was **−23.92% reported** and **−8.75% adjusted** as described above.

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | Return on new capital `R` | Benchmark or peer for `R` |
|---|---|---|---|---:|---|
| A | P10, **18.1%** | Competitive renewal yields, maturing overhead, cash operating costs and recurring equipment depreciation. Last capex/D&A are 56.1%/54.8% of sales. | None | 9.46% | None |
| B | P20, **28.3%** | Scale and a fully deployed site mix. Growth has slowed as other capacity comes online. Last capex/D&A are 49.5%/47.1% of sales. | None. The priority-power advantage funded the expansion and fades by the terminal period. | 9.46% | None |
| C | P10, **11.8%** | Lower owned-hardware exposure, larger facility-lease mix and lower merchant GPU rates. Last capex/D&A are 57.1%/52.9% of sales. | None | 9.46% | None |
| D | P10, **18.3%** | Ordinary market pricing on retained sites, reduced overhead and lower investment in damaged projects. Last capex/D&A are 56.2%/52.8% of sales. | None | 9.46% | None |

### Evidence

All sources were retrieved December 16, 2026. Endpoint values are probability-weighted dollars per ordinary share, with the other final inputs held constant.

| ID | Assumption and outcomes | Figure and range | Weighted value at low / high input | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | Late GPU rate, A–D | Initial **1.00×**. **0.82–1.16×** the respective price curve. | **$0.00 / $14.33** | Comparable multi-year premiums raise it. Same-vintage discounts and permanent customer self-supply lower it. | IREN’s five-year deal and Nebius’s older-vintage discounts, with CoreWeave’s short-duration premium as a duration check. [IREN results, notes 6–7](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), [Nebius spot table](https://nebius.com/spot-prices) | **1.075×**, plus a limited early $22m tranche. The direct contract and the higher entry cost support the move. |
| N2 | Hardware capex, A–D | Initial **$26.5m/MW**. Final test **$24m–$36m/MW**. | **$17.25 / $0.00** | Like-for-like integrated orders and network cost raise it. Cheaper comparable configurations and reuse lower it. | IREN packages and HIVE purchase economics, normalized with NVIDIA rack specifications. [IREN Dell purchase disclosure](https://irisenergy.gcs-web.com/static-files/01a90397-2d8d-4838-a78b-0c7e6c217f9c#page=4), [HIVE Q2 FY27 presentation](https://www.hivedigitaltechnologies.com/medias/hivesite/reporting/HIVE%20Earnings%20Q2%20F2027.pdf#page=59), [NVIDIA rack specifications](https://docs.nvidia.com/reference-architectures/nvl72-ai-factory/components) | **$28.5m/MW**. IREN procurement remains the main anchor. Smaller frontier packages support the high side. |
| N3 | Economic refresh life, A–D | Initial **5.40 years**. **4.5–6.5 years** before scenario modifiers. | **$0.00 / $17.80** | Paid redeployment to secondary workloads raises it. Observed retirements, utilization loss or shorter lives lower it. | Five years at Nebius, six at CoreWeave and a revision from six to five on some Amazon equipment. [Nebius 6-K exhibit](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [CoreWeave FY25 equipment schedule](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/R43.htm), [Amazon FY24 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872425000004/amzn-20241231.htm) | **5.25 years**. Five-year equipment evidence predominates, with scope to extend select fleets. |
| N4 | Powered facility cost, A–D | Initial **$11.75m/MW**. **$10.5m–$15m/MW**. | **$8.43 / $2.59** | Dense greenfield builds and unreimbursed change orders raise it. Powered-site reuse and cheaper equivalent phases lower it. | Iron Mountain Richmond projects and Cipher’s Barber Lake change orders. [Iron Mountain Q3 supplement](https://www.sec.gov/Archives/edgar/data/1020569/000102056926000081/q32026srpfinal.htm), [Cipher lease economics](https://www.sec.gov/Archives/edgar/data/1819989/000119312526419743/d134900dex991.htm) | **$12.25m/MW**. The two Richmond phases are close, and the broader project evidence supports the range. |
| N5 | Mature borrowing cost, A–D | Initial **7.0%**. **5.96–9.51%**. | **$8.54 / $2.72** | Costly secured and recourse issuance raises it. Stronger offtake and funded investment-grade structures lower it. | CoreWeave closed at 7.4% implied yield and IREN disclosed the financing bounds. [CoreWeave December 14 Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000496/ex991ddtl45.htm), [IREN Q1 FY27 10-Q, Note 19](https://iren.gcs-web.com/static-files/67ed720a-021d-471a-8d9c-ea109edec817) | **7.4%**. The recent funded financing is a better benchmark for refinancing the mature fleet. |

### Sensitivities

The table applies the common-equity floor. Without new borrowing, opening debt is refinanced at existing principal and net borrowing is zero, including in the terminal formula. The pre-fade test holds the P5 operating margin and capex, D&A and working-capital ratios for A, C and D, and the P10 ratios for B. This also preserves any temporary construction or prepayment effects embedded in those ratios.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $0.00 | $0.00 | $0.00 | $0.58 |
| B | $44.47 | $21.56 | $0.00 | $0.08 |
| C | $0.00 | $0.00 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Competitive Buildout | 0.45 | $0.00 |
| B | Power Scarcity | 0.20 | $30.88 |
| C | In-House Inference | 0.15 | $0.00 |
| D | Campus Impairment | 0.15 | $0.00 |
| E | Creditor Restructuring | 0.05 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$6.18** |

The model’s largest uncertainty is what IREN can earn per GPU generation after paying to install and replace it. The late rental, hardware cost and refresh-life tests move weighted value from zero to roughly **$14–18 per share** at their favorable endpoints. In the middle cases, scale alone leaves little common equity value. The positive result depends on IREN turning scarce power into sufficiently profitable, financed capacity before competing supply catches up.