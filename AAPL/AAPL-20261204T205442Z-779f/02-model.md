# 02 Model — Apple Inc. (AAPL)

**Constants** — Valuation date **December 4, 2026** · **r = 0.0970**, the sum of the U.S. Treasury’s **0.0508** nominal 10-year par yield on **December 3, 2026**, the latest official observation available, and Damodaran’s **0.0462** trailing-12-month adjusted-payout U.S. implied equity premium on **December 1, 2026** · **g = 0.035** · **14.592305 billion diluted common shares** · **$120.9692 billion excess assets** · **L = 44.289405%** · Financials in **USD billions**, except dollars per share, device prices in dollars and units in millions. [U.S. Treasury, December 2026 Daily Treasury Par Yield Curve Rates, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve), [Federal Reserve H.15 daily cross-check](https://fred.stlouisfed.org/series/DGS10), [Aswath Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Apple FY2026 Form 10-K, cover and Note 3](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)

## 1. Forecasts and valuation schedules

### Period 1 and the opening balance sheet

P1 ends December 4, 2027. It includes 22 days of FY2027 Q1, three complete intervening quarters, and 70 days of FY2028 Q1. The holiday periods use daily proration. FY2028 Q1 is modeled with 14 weeks under Apple’s fiscal-calendar policy. FY2027 Q1 uses management’s guidance midpoints of **8.5% revenue growth**, **8.5% Services growth**, **45.5% gross margin** and **$20.6 billion operating expenses**. The $156.0 billion full-quarter sales estimate uses the filed $143.756 billion prior-year quarter. After the holiday launch, lower phone volumes and persistent memory costs restrain the next three quarters while Services grows. The FY2028 holiday leg carries forward weak phone demand and continued Services growth. [Apple FY2026 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple FY2026 Q1 Exhibit 99.1, consolidated statements](https://www.sec.gov/Archives/edgar/data/320193/000032019326000005/a8-kex991q1202612272025.htm), [Apple November 2 earnings call, CFO outlook](https://tickerbase.app/transcripts/us/AAPL/2026-11-02), [IDC December 2026 outlook, handset volume and memory](https://www.idc.com/resource-center/blog/smartphones-and-pcs-forecast-to-drop-by-double-digits-in-2027/)

| Fiscal quarter | Days included | Full-quarter sales | Sales in P1 | Gross profit in P1 |
|---|---:|---:|---:|---:|
| FY2027 Q1 | 22/91 | 156.0 | 37.7 | 17.2 |
| FY2027 Q2 | 91/91 | 111.8 | 111.8 | 52.4 |
| FY2027 Q3 | 91/91 | 108.9 | 108.9 | 50.6 |
| FY2027 Q4 | 91/91 | 113.9 | 113.9 | 52.5 |
| FY2028 Q1 | 70/98 | 167.9 | 120.0 | 55.5 |
| **P1** | **365** | | **492.3** | **228.3** |

The FY2027 March, June and September iPhone revenue assumptions are **−3%, −4% and −5%** year over year, compared with **+9%, +8% and +8%** for Services. The FY2028 holiday leg uses **−2.7% iPhone and +8% Services** at equal selling weeks. P1’s **$492.3 billion sales and 30.0% EBIT margin** reflect holiday seasonality and a lower gross margin than the latest reported quarter. The September quarter’s **$114.477 billion** of sales annualizes to $457.9 billion, and its reported **47.9%** gross margin included about one point from refunds. P1’s gross margin is **46.4%**, with memory pressure and without that refund. No outcome-specific break is assumed within P1. [Apple FY2026 Q2 and Q3 Forms 10-Q, disaggregated revenue](https://www.sec.gov/Archives/edgar/data/320193/000032019326000013/aapl-20260328.htm), [Apple FY2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), [Apple FY2026 Q4 Exhibit 99.1, results and refund disclosure](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm)

The excess-assets bridge starts with **$136.935 billion** of filed cash and marketable securities. It adds **$7.470 billion** of November note proceeds and deducts **$1.512 billion** for assumed on-schedule retirement of the euro note and **$3.924 billion** for the November dividend, estimated from $0.27 per share and 14.532182 billion basic shares. It retains **$18.0 billion** in operations. No separately quantified trapped amount was identified within these balances. The baseline assigns zero net effect to other unreported cash generation, repurchases and settlement movements between September 26 and December 4, with **−$12 billion to +$16 billion** tested. P1 excludes the prevaluation operating stub. The October basic count plus the latest quarter’s 60.123 million incremental diluted shares remains the available December proxy. [Apple FY2026 Form 10-K, Balance Sheets, cover and Notes 3–4 and 10](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple November prospectus, Use of Proceeds](https://www.sec.gov/Archives/edgar/data/320193/000114036126042505/ny20084621x2_424b2.htm), [Apple FY2026 Exhibit 4.1, euro note terms](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/a10-kexhibit4109262026.htm), [ECB, December 4 euro reference rate](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.es.html), [Apple Q4 results, dividend and diluted shares](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm)

**Financing and invested capital.** September financing debt was **$81.567 billion**, including **$1.456 billion** of finance leases. Operating leases and ordinary vendor, license, deferred-revenue and tax obligations remain operating. The filing discloses no separate material pension financing balance. September operating invested capital on a book basis was **$74.725 billion**, calculated from $112.093 billion equity plus financing debt less $118.935 billion of excess financial assets. I added **$109.443 billion** of economically unamortized R&D, using five years of filed expense and remaining weights of 100%, 80%, 60%, 40% and 20%. This recognizes development as part of the economic capital financed by the business. It gives **$184.168 billion** of adjusted invested capital and **L of 44.289405%**. The corresponding book-only ratio exceeds 100%, making it a poor estimate of the share of new operating investment to finance with debt. R&D stays expensed in earnings and owner cash flow. [Apple FY2026 Form 10-K, Balance Sheets, Statements of Operations and Notes 9–10](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple FY2025 Form 10-K, comparable balance sheet and R&D](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm), [Apple FY2023 Form 10-K, R&D expense](https://www.sec.gov/Archives/edgar/data/320193/000032019323000106/aapl-20230930.htm)

The December opening debt estimate is **$87.525 billion** after the identified November transactions. Explicit-year interest is charged on opening debt at **3.2% initially**, rising to **4.49% in P10** as existing debt refinances. The terminal coupon is **5.1%**, anchored to the November fixed-note coupons of 4.65%–5.35%. Net borrowing in each period equals `L × net investment`. Existing principal is assumed to refinance, including in the no-new-borrowing sensitivity. The model retains SBC within operating costs, removes income from excess financial assets and holds diluted shares constant. All base periods generate positive owner cash flow. An owner contribution would enter as negative owner cash flow with the same share count. [Apple FY2026 Form 10-K, debt and share-based compensation notes](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple November 9 Form 8-K, issued tranches and coupons](https://www.sec.gov/Archives/edgar/data/320193/000114036126042798/ef20085077_8k.htm)

**Operating build.** New iPhones come from installed cohorts divided by replacement lives, adjusted for replacements that go to used devices, plus new buyers. Mac and iPad use separate replacement cohorts and new-buyer assumptions. Wearables use phone-base attachment, with a separate home and accessories component. Services builds cloud and paid products from accounts, attachment and realized revenue, app commissions from eligible spend and net take, and search from placement revenue per eligible account. The product build maps to geographic revenue, with regional selling costs and centralized R&D and G&A. Product gross costs reflect memory, chips and displays, assembly, freight, warranty and other product costs. The filed consolidated margin and explicit memory penalty govern the cost build. Apple’s costs by device and Services subline are undisclosed, so the allocations are estimates. [Apple FY2026 Form 10-K, Item 7, Gross Margin, and Notes 2 and 14](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)

**Capital roll-forward.** Opening core working capital is **$1.202 billion**, from trade and vendor receivables plus inventory less payables and total deferred revenue. Opening PP&E is **$52.084 billion**, licensed and owned intangibles are **$25.700 billion**, and other net operating balances are **−$22.261 billion**. Together with minimum cash these give **$74.725 billion** of opening net operating assets. Trade AR and deferred revenue scale with their revenue bases, while inventories, vendor receivables and payables follow cost and supplier terms. PP&E additions and D&A roll forward separately from cash license and capacity investments. The historical other-net balance is held constant because the filing gives insufficient detail to forecast its components independently. The equity roll-forward uses net income less owner cash flow. All 70 annual balances reconcile to debt plus operating book equity before rounding. Negative starting operating book equity reflects the carve-out of excess assets. [Apple FY2026 Form 10-K, Balance Sheets and Notes 2, 4–9 and 13](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)

In P8–P10 the additional capacity and supplier investment budget converges toward the reinvestment required to sustain terminal growth. The assignment to licensing, tooling, capacity and supplier assets is a modeling judgment. The filings give commitments and intangible balances but no full cash bridge for those items. For P11, the model applies `(g / R) × NOPAT`, adds `L × net investment` to terminal owner cash flow and discounts the resulting perpetuity at `r − g`. Interest in P11 is based on its opening debt. The Gordon formula then treats total owner cash flow as growing at `g`; financing balances beyond P11 are implicit in that convention. Each forecast uses ten periods. P10 sales growth ranges from **3.53% to 5.12%**, within two points of `g` for all seven outcomes.

### Annual schedules

Sales, net income and cash amounts are in USD billions. NI is normalized income to common after interest and modeled cash taxes. ΔWC includes the change in minimum operating cash. Other is cash licensing, capacity and supplier investment. Net assets are closing operating assets after operating liabilities, and equal closing debt plus operating book equity before rounding.

#### A — Ecosystem Compounds · $142.13 per share

Memory costs depress P2. Inventory, sourcing and component costs normalize in P3–P5 as premium replacement recovers. Services mix lifts the margin through P10 even as Products margins settle within their historical range and capex stabilizes at 2.8% of sales.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 499.3 | 29.2% | 117.9 | 14.5 | 12.7 | -1.7 | 13.2 | 4.4 | 112.4 | 88.8 | 93.8 | -4.9 |
| 3 | 516.9 | 30.3% | 126.8 | 15.0 | 14.5 | -3.2 | 15.5 | 5.2 | 120.3 | 100.6 | 99.0 | 1.6 |
| 4 | 545.2 | 31.2% | 137.7 | 15.5 | 15.3 | -2.4 | 16.6 | 6.2 | 129.9 | 114.6 | 105.2 | 9.4 |
| 5 | 574.3 | 31.8% | 147.5 | 16.1 | 16.1 | -1.9 | 17.8 | 7.0 | 138.6 | 130.5 | 112.2 | 18.3 |
| 6 | 604.7 | 32.2% | 156.5 | 16.9 | 16.9 | -1.1 | 19.1 | 8.0 | 146.5 | 148.5 | 120.2 | 28.3 |
| 7 | 636.1 | 32.4% | 165.3 | 17.8 | 17.8 | -0.8 | 20.6 | 8.7 | 154.3 | 168.3 | 128.9 | 39.3 |
| 8 | 668.3 | 32.5% | 174.3 | 18.7 | 18.7 | -0.9 | 25.4 | 10.9 | 160.6 | 192.8 | 139.8 | 53.0 |
| 9 | 695.4 | 32.7% | 181.9 | 19.5 | 19.5 | -0.8 | 31.6 | 13.6 | 164.7 | 223.6 | 153.4 | 70.1 |
| 10 | 723.1 | 32.9% | 189.5 | 20.2 | 20.2 | -0.8 | 38.8 | 16.8 | 168.4 | 261.5 | 170.3 | 91.3 |

#### B — Apple Interface Expands · $170.03 per share

Paid attachment and conversion accelerate P3–P8 as new functionality reaches repeated cohorts. Compute, engineering and capacity spending absorb much of the gross-margin gain. Growth slows once attachment broadens and premium mix matures. The P10 capex rate is 3.3%.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 520.6 | 29.0% | 122.3 | 15.6 | 15.9 | -1.3 | 15.9 | 6.6 | 114.0 | 93.8 | 96.0 | -2.2 |
| 3 | 561.3 | 29.9% | 136.0 | 17.4 | 21.3 | -3.2 | 21.3 | 9.8 | 123.7 | 115.9 | 105.8 | 10.2 |
| 4 | 617.5 | 30.8% | 154.1 | 19.1 | 23.5 | -2.6 | 24.7 | 11.7 | 139.3 | 142.4 | 117.5 | 24.9 |
| 5 | 677.4 | 31.4% | 171.8 | 21.0 | 25.7 | -2.3 | 28.5 | 13.7 | 154.6 | 173.3 | 131.2 | 42.1 |
| 6 | 730.0 | 31.8% | 186.8 | 22.4 | 26.8 | -1.3 | 30.2 | 14.7 | 168.3 | 206.5 | 145.9 | 60.6 |
| 7 | 784.9 | 32.0% | 202.0 | 23.8 | 27.7 | -1.0 | 31.9 | 15.4 | 182.6 | 241.3 | 161.3 | 80.0 |
| 8 | 842.1 | 32.3% | 217.8 | 25.3 | 28.6 | -1.2 | 35.6 | 16.7 | 196.7 | 279.0 | 178.0 | 101.0 |
| 9 | 885.9 | 32.5% | 229.7 | 26.6 | 29.7 | -1.0 | 40.2 | 18.8 | 206.1 | 321.4 | 196.8 | 124.6 |
| 10 | 930.9 | 32.6% | 241.9 | 27.9 | 30.7 | -1.1 | 46.7 | 21.5 | 214.9 | 369.8 | 218.2 | 151.6 |

#### C — Distribution Opens · $119.12 per share

Checkout migration and lower commissions offset the component recovery through P5. Cloud and first-party Services restore some leverage as regulatory and support costs stabilize. The midpoint retains a hardware premium and a lower net store take. P10 capex is 2.8% of sales.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 494.1 | 28.7% | 114.5 | 14.3 | 12.8 | -1.7 | 12.8 | 4.3 | 109.1 | 88.6 | 93.7 | -5.1 |
| 3 | 506.3 | 29.3% | 119.7 | 14.7 | 14.7 | -3.2 | 14.7 | 5.1 | 113.3 | 100.1 | 98.8 | 1.3 |
| 4 | 523.6 | 29.4% | 124.1 | 15.2 | 15.4 | -2.0 | 16.5 | 6.6 | 115.9 | 114.9 | 105.3 | 9.6 |
| 5 | 540.9 | 29.2% | 126.8 | 15.7 | 16.2 | -1.5 | 18.4 | 7.7 | 117.1 | 132.3 | 113.0 | 19.3 |
| 6 | 558.9 | 29.4% | 131.7 | 16.0 | 16.6 | -1.3 | 19.0 | 8.1 | 121.6 | 150.6 | 121.1 | 29.5 |
| 7 | 577.1 | 29.5% | 136.2 | 16.4 | 16.9 | -1.0 | 19.6 | 8.5 | 125.4 | 169.8 | 129.6 | 40.2 |
| 8 | 595.4 | 29.7% | 140.6 | 16.7 | 17.3 | -1.0 | 22.3 | 9.7 | 128.4 | 191.7 | 139.3 | 52.4 |
| 9 | 617.2 | 29.7% | 145.4 | 17.3 | 17.6 | -0.9 | 26.3 | 11.4 | 131.1 | 217.4 | 150.7 | 66.7 |
| 10 | 639.4 | 29.7% | 150.1 | 17.9 | 17.9 | -1.0 | 31.2 | 13.4 | 133.3 | 247.7 | 164.1 | 83.6 |

#### D — Search Payments End · $124.55 per share

Search payments fall from P2 and reach zero in P5. Costs fall little with the lost revenue. The product recovery follows A, and growing first-party services rebuild part of the margin after the payment loss. P10 capex is 2.9% of sales.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 491.7 | 28.1% | 111.6 | 14.3 | 13.0 | -1.7 | 13.3 | 4.6 | 105.9 | 89.3 | 94.0 | -4.7 |
| 3 | 501.4 | 28.2% | 114.1 | 14.5 | 15.0 | -3.3 | 15.5 | 5.7 | 107.0 | 102.1 | 99.6 | 2.4 |
| 4 | 525.7 | 28.6% | 121.2 | 15.2 | 16.0 | -2.5 | 16.8 | 6.7 | 112.8 | 117.2 | 106.3 | 10.9 |
| 5 | 550.6 | 28.7% | 126.9 | 16.0 | 17.1 | -2.1 | 18.2 | 7.6 | 117.4 | 134.4 | 114.0 | 20.4 |
| 6 | 579.1 | 29.1% | 135.1 | 16.6 | 17.6 | -1.1 | 19.5 | 8.6 | 124.3 | 153.7 | 122.5 | 31.2 |
| 7 | 608.5 | 29.4% | 143.0 | 17.2 | 18.1 | -0.8 | 20.9 | 9.3 | 131.3 | 174.6 | 131.8 | 42.9 |
| 8 | 638.7 | 29.7% | 151.1 | 17.9 | 18.5 | -0.9 | 24.4 | 10.7 | 137.7 | 198.8 | 142.5 | 56.3 |
| 9 | 662.6 | 29.7% | 156.7 | 18.6 | 19.2 | -0.7 | 28.2 | 12.4 | 141.0 | 226.9 | 154.9 | 72.0 |
| 10 | 687.0 | 29.8% | 162.3 | 19.2 | 19.9 | -0.8 | 32.7 | 14.5 | 144.1 | 259.5 | 169.4 | 90.2 |

#### E — Interface Shifts Away · $66.23 per share

Loss of the primary interface erodes share, prices and high-contribution Services through P8. Engineering and platform-defense spending lag the sales decline. In P9–P10 the remaining device base stabilizes, release cycles return to a sustainable cadence and a narrower portfolio reduces costs. Profits persist on that smaller base, with a 22.9% closing margin and 2.7% capex rate.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 474.1 | 26.5% | 101.3 | 14.2 | 13.5 | -2.2 | 14.0 | 4.9 | 95.1 | 90.1 | 94.3 | -4.3 |
| 3 | 466.1 | 25.0% | 93.4 | 14.4 | 15.8 | -3.8 | 16.8 | 6.3 | 85.5 | 104.4 | 100.7 | 3.7 |
| 4 | 458.0 | 23.6% | 86.4 | 14.4 | 15.8 | -3.3 | 17.2 | 6.7 | 77.9 | 119.6 | 107.4 | 12.2 |
| 5 | 449.8 | 21.9% | 78.1 | 14.4 | 15.7 | -2.7 | 17.5 | 7.2 | 69.1 | 135.8 | 114.6 | 21.2 |
| 6 | 420.4 | 21.8% | 71.8 | 13.3 | 14.0 | -2.6 | 16.0 | 6.2 | 63.9 | 149.9 | 120.8 | 29.1 |
| 7 | 392.7 | 21.6% | 65.6 | 12.3 | 12.4 | -1.9 | 14.5 | 5.6 | 58.5 | 162.6 | 126.4 | 36.2 |
| 8 | 366.4 | 21.4% | 59.9 | 11.4 | 11.0 | -1.7 | 16.2 | 6.3 | 52.0 | 176.7 | 132.7 | 44.0 |
| 9 | 385.5 | 22.1% | 65.2 | 11.8 | 11.0 | -0.3 | 21.2 | 8.9 | 54.0 | 196.9 | 141.6 | 55.3 |
| 10 | 405.3 | 22.9% | 70.8 | 12.2 | 10.9 | -0.3 | 28.9 | 12.1 | 55.5 | 224.3 | 153.8 | 70.6 |

#### F — China Ecosystem Fractures · $115.81 per share

China sales drop to $55.3 billion in P5 and $52.4 billion in P10, while the other regions continue to grow. Localization and channel spending hold back margins early. They recover as non-China volume absorbs central costs and service attachment grows abroad. P10 capex is 2.8%.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 479.8 | 28.4% | 110.2 | 14.2 | 12.7 | -2.1 | 13.7 | 4.5 | 104.5 | 89.1 | 93.9 | -4.8 |
| 3 | 477.6 | 28.8% | 111.0 | 14.3 | 14.3 | -3.6 | 16.2 | 5.6 | 103.9 | 101.7 | 99.5 | 2.2 |
| 4 | 492.3 | 29.3% | 116.2 | 14.5 | 14.8 | -2.5 | 16.5 | 6.3 | 108.3 | 115.9 | 105.8 | 10.2 |
| 5 | 507.2 | 29.5% | 120.0 | 14.7 | 15.2 | -2.0 | 16.7 | 6.7 | 111.6 | 131.1 | 112.5 | 18.6 |
| 6 | 522.6 | 30.0% | 125.6 | 15.0 | 15.3 | -1.3 | 17.6 | 7.4 | 116.3 | 147.8 | 119.9 | 27.9 |
| 7 | 538.2 | 30.4% | 130.8 | 15.2 | 15.4 | -1.0 | 18.5 | 7.8 | 120.9 | 165.5 | 127.7 | 37.8 |
| 8 | 553.9 | 30.9% | 136.0 | 15.5 | 15.5 | -1.0 | 21.6 | 9.1 | 124.6 | 186.1 | 136.8 | 49.2 |
| 9 | 573.8 | 31.1% | 141.5 | 16.1 | 16.1 | -0.7 | 25.5 | 11.0 | 127.6 | 210.9 | 147.8 | 63.0 |
| 10 | 594.0 | 31.3% | 146.9 | 16.6 | 16.6 | -0.8 | 30.4 | 13.1 | 130.4 | 240.5 | 160.9 | 79.6 |

#### G — Foundry Supply Severed · $102.75 per share

The midpoint places lost supply in P2–P3. Redesign, lower yields and duplicated tooling cut the operating margin to 21.6% at the trough. Alternate capacity starts restoring shipments in P4–P5 and delivers most of the recovery in P6–P8. The remaining sourcing premium and higher capital needs persist into P10, when capex is 3.1% of sales. The base still generates positive owner cash flow throughout and uses the common debt rule.

| P | Sales | EBIT % | NI | D&A | Capex | ΔWC | Other | ΔDebt | Owner CF | Net assets | Debt | Equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.3 | 30.0% | 119.0 | 14.3 | 11.3 | -4.1 | 11.3 | 1.9 | 116.6 | 79.0 | 89.4 | -10.4 |
| 2 | 417.7 | 24.7% | 82.5 | 13.2 | 16.1 | -5.0 | 20.5 | 8.1 | 72.3 | 97.4 | 97.5 | -0.2 |
| 3 | 363.1 | 21.6% | 61.9 | 12.3 | 19.6 | -5.8 | 27.2 | 12.7 | 45.9 | 126.1 | 110.3 | 15.8 |
| 4 | 388.0 | 23.1% | 71.0 | 13.4 | 19.8 | -0.9 | 26.0 | 14.0 | 53.4 | 157.6 | 124.2 | 33.4 |
| 5 | 414.7 | 24.5% | 80.0 | 14.5 | 19.9 | -0.4 | 24.5 | 13.0 | 63.6 | 187.0 | 137.3 | 49.8 |
| 6 | 458.7 | 26.0% | 93.7 | 15.9 | 20.2 | -0.4 | 24.9 | 12.8 | 77.7 | 215.8 | 150.0 | 65.8 |
| 7 | 506.2 | 27.4% | 108.8 | 17.4 | 20.2 | 0.0 | 25.1 | 12.4 | 93.2 | 243.9 | 162.4 | 81.4 |
| 8 | 557.3 | 28.7% | 125.8 | 18.9 | 20.1 | 0.1 | 24.9 | 11.5 | 111.3 | 269.9 | 174.0 | 96.0 |
| 9 | 584.6 | 29.6% | 135.8 | 19.0 | 19.6 | -0.5 | 26.5 | 11.7 | 121.0 | 296.5 | 185.7 | 110.7 |
| 10 | 612.7 | 30.5% | 146.3 | 19.0 | 19.0 | -0.5 | 30.3 | 13.2 | 129.7 | 326.2 | 198.9 | 127.3 |

### Revenue and operating capital cross-checks

The model is within **4%** of Research’s P5 and P10 size for every outcome. A and B are slightly higher mainly from device attachment and Services per account. The smaller gap in C comes from surviving first-party Services. D’s case difference is concentrated in Services. E and F are close to their original sizing, and G’s P10 is higher from modestly greater reconstructed device and Services activity. No sizing or probability revision was needed. The starting 953 million new-phone market is IDC’s trough forecast. The P10 model implies about **23.3% of new smartphones for A**, **26.2% for B**, and **16.3% for E**. Geography and product sales reconcile for every year. [IDC, December 2026 shipment forecast](https://www.idc.com/resource-center/blog/smartphones-and-pcs-forecast-to-drop-by-double-digits-in-2027/), [Apple FY2026 Form 10-K, Notes 2 and 14, starting mix](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)

| ID | P | iPhone units | iPhone ASP | iPhone | Mac | iPad | Wear/Home | Services | Americas | Europe | China | Japan | Rest APAC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| All | 1 | 244.2 | 1,050 | 256.4 | 37.3 | 27.8 | 34.7 | 136.0 | 203.7 | 130.5 | 84.7 | 31.5 | 41.9 |
| A | 5 | 258.4 | 1,110 | 286.8 | 46.0 | 30.6 | 42.6 | 168.4 | 236.5 | 154.7 | 97.1 | 36.5 | 49.6 |
| A | 10 | 279.5 | 1,240 | 346.6 | 58.4 | 36.0 | 51.6 | 230.5 | 295.9 | 198.5 | 119.8 | 45.5 | 63.4 |
| B | 5 | 284.3 | 1,175 | 334.1 | 51.0 | 33.9 | 48.8 | 209.6 | 279.2 | 182.7 | 113.9 | 43.0 | 58.6 |
| B | 10 | 327.8 | 1,360 | 445.8 | 68.9 | 42.4 | 67.1 | 306.7 | 381.2 | 255.8 | 153.7 | 58.5 | 81.7 |
| C | 5 | 254.3 | 1,090 | 277.2 | 46.0 | 30.6 | 42.2 | 145.0 | 222.3 | 145.3 | 92.5 | 34.4 | 46.5 |
| C | 10 | 263.0 | 1,190 | 313.0 | 56.6 | 34.9 | 49.2 | 185.7 | 261.2 | 175.1 | 107.1 | 40.3 | 55.8 |
| D | 5 | 258.4 | 1,110 | 286.8 | 46.0 | 30.6 | 42.6 | 144.7 | 226.2 | 147.7 | 94.5 | 35.0 | 47.2 |
| D | 10 | 279.5 | 1,240 | 346.6 | 58.4 | 36.0 | 51.6 | 194.5 | 280.4 | 187.8 | 115.8 | 43.3 | 59.8 |
| E | 5 | 218.6 | 1,020 | 223.0 | 41.4 | 27.5 | 33.5 | 124.4 | 185.0 | 121.1 | 76.4 | 28.6 | 38.7 |
| E | 10 | 169.2 | 1,030 | 174.3 | 45.0 | 27.7 | 29.6 | 128.7 | 166.0 | 111.7 | 66.4 | 25.5 | 35.6 |
| F | 5 | 227.6 | 1,090 | 248.0 | 43.2 | 28.7 | 37.1 | 150.1 | 224.0 | 146.5 | 55.3 | 34.5 | 46.9 |
| F | 10 | 229.0 | 1,170 | 268.0 | 53.7 | 33.1 | 43.4 | 195.9 | 265.6 | 178.3 | 52.4 | 40.8 | 56.9 |
| G | 5 | 171.4 | 1,100 | 188.6 | 39.1 | 26.0 | 30.2 | 130.9 | 173.5 | 113.8 | 64.3 | 26.7 | 36.5 |
| G | 10 | 233.2 | 1,230 | 286.8 | 54.9 | 33.8 | 44.8 | 192.4 | 252.4 | 169.4 | 98.0 | 38.8 | 54.1 |

| Closing operating assets | PP&E | Intangibles | Capacity and prepayments | Core WC | Operating cash | Other net operating | Net assets |
|---|---:|---:|---:|---:|---:|---:|---:|
| Opening | 52.1 | 25.7 | 0.0 | 1.2 | 18.0 | -22.3 | 74.7 |
| All, P1 | 54.0 | 29.7 | 2.5 | -3.4 | 18.5 | -22.3 | 79.0 |
| A, P10 | 103.9 | 114.0 | 64.4 | -25.7 | 27.2 | -22.3 | 261.5 |
| B, P10 | 152.5 | 156.0 | 83.4 | -34.8 | 35.0 | -22.3 | 369.8 |
| C, P10 | 104.3 | 110.8 | 53.2 | -22.5 | 24.0 | -22.3 | 247.7 |
| D, P10 | 109.8 | 115.0 | 55.8 | -24.6 | 25.8 | -22.3 | 259.5 |
| E, P10 | 96.1 | 89.2 | 65.2 | -19.1 | 15.2 | -22.3 | 224.3 |
| F, P10 | 100.1 | 107.9 | 54.8 | -22.3 | 22.3 | -22.3 | 240.5 |
| G, P10 | 133.6 | 128.9 | 84.3 | -21.4 | 23.0 | -22.3 | 326.2 |

### Terminal-year cash flows and present values

The historical comparable return for Apple is **85.00% FY2026 normalized economic ROIC**, derived from refund-adjusted EBIT plus the change in capitalized R&D, after 17% tax, over average FY2025–26 invested capital on the same basis used for `L`. Supplier-owned assets and the assumed R&D life make that measure sensitive to accounting boundaries. In the six cases with a material moat beyond P10, the terminal return on **new** capital is **18.0%**, with **19.44%** of NOPAT reinvested. E reinvests **36.08%** of NOPAT at `R = r = 9.70%`. [Apple FY2026 Form 10-K, Operating Expenses, Balance Sheets and Notes 8–10](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple FY2025 Form 10-K, Balance Sheets and R&D](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm)

| ID | P11 sales | EBIT | Interest | NOPAT | NI | Net investment | Net borrowing | Owner CF | Terminal value | PV explicit | PV terminal | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 748.4 | 246.4 | 8.7 | 202.0 | 194.9 | 39.3 | 17.4 | 173.0 | 2,790.4 | 847.5 | 1,105.6 | 142.13 |
| B | 963.5 | 314.5 | 11.1 | 257.9 | 248.8 | 50.1 | 22.2 | 220.8 | 3,561.8 | 948.9 | 1,411.2 | 170.03 |
| C | 661.8 | 196.5 | 8.4 | 161.1 | 154.3 | 31.3 | 13.9 | 136.8 | 2,206.7 | 743.0 | 874.3 | 119.12 |
| D | 711.1 | 212.0 | 8.6 | 173.8 | 166.8 | 33.8 | 15.0 | 147.9 | 2,386.0 | 751.1 | 945.4 | 124.55 |
| E | 419.4 | 95.9 | 7.8 | 78.7 | 72.2 | 28.4 | 12.6 | 56.4 | 910.0 | 485.0 | 360.6 | 66.23 |
| F | 614.8 | 192.3 | 8.2 | 157.7 | 151.0 | 30.7 | 13.6 | 133.9 | 2,159.2 | 713.4 | 855.5 | 115.81 |
| G | 634.2 | 193.3 | 10.1 | 158.5 | 150.2 | 30.8 | 13.6 | 133.0 | 2,145.3 | 528.4 | 850.0 | 102.75 |

Each unfloored value adds the **$120.9692 billion** of excess assets before dividing by diluted shares. The equity floor has no effect. Cash receipts are at period-end, with discount factors built by repeated decimal multiplication.

## 2. Material assumptions

Ranges below are conditional model inputs. Where evidence establishes direction and plausible scale but leaves contract terms or cohort counts undisclosed, the bounds remain judgments. Each range was run through all affected outcomes one change at a time.

| Assumption and outcomes | Base and tested range | Evidence and modeling judgment |
|---|---|---|
| Terminal growth, all | **3.5%**, tested **2.5%–4.0%**. | Mature-device replacement and incremental paid spending share a nominal economic anchor. N1. [Federal Reserve September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [ITU Facts and Figures 2026, Mobile Phone Ownership](https://www.itu.int/itu-d/reports/statistics/2026/10/13/ff26-mobile-phone-ownership/) |
| Products unit costs, all | P1 Products gross margin about **35.5%**. P10 about **30%–39%** across cases. Tested a phased P10 shift of **−2.5 to +1.8 points** on each case. | FY2024–26 filed Products gross margins were 37.2%, 36.8% and 39.3%, with refunds in the latest result. Contract terms and device bills of materials are largely undisclosed. N2. [Apple FY2026 Form 10-K, Gross Margin](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Micron FY2026 Form 10-K, Mobile and Client](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) |
| R&D and commercial overhead, all | P10 R&D **9.8%–12.0%** by case. R&D stress **−1.0 to +1.8 points**. Central G&A **1.7%–2.3%** and local marketing rates start at **3.3%–5.4%** by region, with case adjustments. | FY2026 R&D was $45.765 billion, or about 9.6% of sales. Filing segment expenses anchor G&A and selling ratios. Cases with a platform defense or duplicated designs carry higher overhead. SBC remains inside the cost base. N3. [Apple FY2026 Form 10-K, Operating Expenses and Note 14](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple Security Research, Expanding Private Cloud Compute](https://security.apple.com/blog/expanding-pcc/) |
| Return on new capital, A–D, F, G | **18.0%**, tested **12%–26%**. E uses **r**. | Platform integration and remaining switching costs support greater capital productivity in those six cases. N4. [Microsoft FY2026 Form 10-K, Income Statements, Balance Sheets and Note 14](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) |
| Taxes, all | P1 recurring rate **17.1%** before timing and carryforward use, rising to **18.0%**. Tested terminal **16.5%–21.5%**. Model uses **$1.85 billion** of carryforwards across P1–P5 and **$2.65 billion** of early timing costs. | Federal statutory 21%, FY2026 effective 17%, cash 21.72% reported and 16.19% after the known legacy payment. FY2026 gross credits carried forward were $10.046 billion, with restricted usability and a company-wide valuation allowance. No additional NOL benefit is modeled. N5. [Apple FY2026 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple FY2026 Q2 Form 10-Q, deemed repatriation tax](https://www.sec.gov/Archives/edgar/data/320193/000032019326000013/aapl-20260328.htm) |
| Phone cohorts and realized price, all | P10 **169–328 million** new iPhones and **$1,030–$1,360** realized ASP by case. Tested replacement lives at **0.94–1.10×** their modeled lengths, and ASP at **0.90–1.12×** the case anchors, phased after P1. | Launch pricing and the roughly $1,019 Q4 shipment/revenue check constrain ASP. Replacement lives of roughly 4.8–5.3 years after the trough reflect a mature install base and used substitution. Apple publishes neither current replacement cohorts nor net ASP. [Apple Q4 FY2026 Exhibit 99.1, iPhone sales](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm), [Omdia Q3 2026 tracker, Apple shipments](https://omdia.tech.informa.com/pr/2026/oct/global-smartphone-shipments-fell-20percent-in-3q26-the-lowest-third-quarter-total-since-2013), [Counterpoint secondary market, iPhone reuse and ASP](https://counterpointresearch.com/en/insights/apple-reaches-new-high-in-global-refurbished-market-in-2024-but-supply-remains-a-challenge) |
| Other devices, all | Mac replacement about **6.25 years** and iPad **6.2 years** near P10. Wearable purchase events start near **8%** of the modeled eligible phone base. Tested realized prices **0.91–1.10×** case levels. | Filed line revenues anchor the fitted unit and price starting points. Actual Mac and iPad cohorts, accessories unit counts and cross-device attachments are unreported. B has higher attach and E has reduced reach. [Apple FY2026 Form 10-K, Products and Net Sales by Category](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) |
| Services monetization and cost, all | P10 eligible account equivalents **1.23–1.81 billion**. Paid media and care attachment **35%–46%**, tested at **0.81–1.23×**. Service cost stress **−2.5 to +4.5 points** of Services sales. | Anchor to more than 2.5 billion active devices and the 76.2% FY2026 Services gross margin. Devices, accounts and paid equivalents are distinct measures. Outsourced inference and licensing set the cost range. [Apple FY2026 Q1 results, active devices](https://www.apple.com/newsroom/2026/01/apple-reports-first-quarter-results/), [Apple FY2026 Form 10-K, Services Gross Margin](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple Security Research, third-party compute](https://security.apple.com/blog/expanding-pcc/) |
| App and search distribution, all, with material breaks in C and D | App effective take starts at **20%** of eligible spend, with A at **18%** in P10 and C at **8.3%**. Tested app net revenue **0.65–1.12×**. A reaches **$22 search revenue per eligible account** in P10, while D reaches zero by P5. Tested retained search revenue **0.60–1.18×**. | Apple’s filed Services line aggregates both streams. EU fee provisions and the Google record constrain the size and contribution assumptions without revealing worldwide effective rates. [Apple EU app terms](https://developer.apple.com/support/apps-in-the-eu), [U.S. v. Google, final judgment](https://www.justice.gov/atr/media/1421546/dl), [DOJ proposed findings, historical Apple payment](https://www.justice.gov/atr/media/1402141/dl?LanguageId=1#page=12) |
| Reinvestment, all | P10 physical capex **2.7%–3.3%** and D&A **2.8%–3.1%** of sales. Capex stress **0.80–1.35×**. Pre-fade licensing and capacity payments vary by case, tested at **0.70–1.45×**. Inventory relative to product cost starts at **6.4%**, moves toward **4.2%** before case adjustments, and is tested at **0.64–1.24×**. | FY2024–26 physical capex was $9.447 billion, $12.715 billion and $9.041 billion. Vendor receivables, rising licensed balances and supplier commitments anchor the separate reinvestment. Expanded physical capacity and third-party infrastructure support higher outlays in B and G. [Apple FY2026 Form 10-K, Cash Flows, Notes 4–6 and 13](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Microsoft FY2026 Annual Report, investing cash flows and leases](https://www.microsoft.com/investor/reports/ar26/) |
| Borrowing and excess cash, all | **44.289405%** of net investment funded with debt. Mature coupon **5.1%**, tested **4.3%–6.0%**. Unreported net cash stub **$0**, tested **−$12 billion to +$16 billion**. | September debt and November transactions anchor the opening amounts. The coupon envelope reflects the disclosed issue and refinancing exposure. The cash range is a judgment about quarterly operating receipts, repurchases and payment timing. [Apple FY2026 Form 10-K, Liquidity and Capital Return](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [Apple November pricing term sheet](https://www.sec.gov/Archives/edgar/data/320193/000114036126042173/ny20084621x3_fwp.htm) |
| China share and capacity recovery, F and G | F’s P10 China mix index **0.49** of its ordinary allocation weight before renormalizing, tested at **0.73–1.16×** the loss-path mix with related unit effects. G ends at **233 million** new iPhones, with **0.75–1.20×** tested on its recovery-sensitive replacement contribution. | Huawei’s local ecosystem and Apple’s China rebound bound F. TSMC’s existing and announced overseas capacity provides a route to G’s recovery. Substitution at the affected process nodes remains uncertain. [Huawei 2025 Annual Report, Consumer Business](https://www.huawei.com/en/annual-report/2025), [Apple FY2026 Form 10-K, Greater China and supply risks](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [TSMC Q3 2026 transcript, capacity](https://investor.tsmc.com/english/encrypt/files/encrypt_file/reports/2026-10/eba4fac72873bf546b669bd2b5d973df5c93215d/TSMC%203Q26%20Transcript.pdf#page=14) |

## 3. Research on the five highest-impact assumptions

**N1 — Terminal growth.** The Fed’s longer-run median for real GDP was 2.0%, with 2.0% PCE inflation. Compounded, those figures imply about 4.0% nominal growth as a U.S. economic reference. ITU finds near-universal mobile ownership and internet use in Europe and the Americas, against a substantial remaining gap in Africa. Mature-market replacement limits unit growth, while adoption abroad and greater paid use support growth above an inflation-only case. The midpoint stays at **3.5%**. A durable rise in paid use after the handset market matures would favor the high end. Further extension of replacement lives with weak monetization would favor the low end. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [ITU Facts and Figures 2026, Mobile Phone Ownership](https://www.itu.int/itu-d/reports/statistics/2026/10/13/ff26-mobile-phone-ownership/)

**N2 — Products gross margin.** Micron’s FY2026 filing reports Mobile and Client revenue increasing from **$11.86 billion to $36.60 billion**, alongside rising selling prices and increased memory requirements for on-device AI. IDC’s Q2 tracker independently finds that Apple and Samsung secured supply early and compete where memory represents a smaller share of device cost. Apple’s March supply announcement adds evidence of qualification and supplier alternatives. Taken together, the evidence supports a near-term penalty, relative premium resilience, and a recovery as allocation eases. The evidence leaves Apple’s dollar cost and pricing by tier unsettled. The case margin curves are retained. [Micron FY2026 Form 10-K, Mobile and Client Business Unit and changes in revenue](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [IDC Q2 2026 Worldwide Quarterly Mobile Phone Tracker, premium versus low-end supply](https://www.idc.com/promo/smartphone-market-share/market-share/), [Apple March 2026 American Manufacturing Program announcement](https://www.apple.com/newsroom/2026/03/apple-adds-new-partners-to-its-american-manufacturing-program/)

**N3 — R&D intensity.** Apple’s technical disclosure identifies two on-device foundation models and three server models. It is extending Private Cloud Compute onto Google Cloud with NVIDIA GPUs for demanding workloads. That reduces the need to own every unit of compute capacity while adding recurring infrastructure and engineering costs. Alphabet’s September filing reports R&D at **16% of revenue**, up from 15%, with a **$13.4 billion** nine-month rise driven in part by employee cost and depreciation. That establishes the cost of a more infrastructure-intensive route. Apple’s split between on-device and external compute supports its lower **9.8%–12.0%** mature R&D paths. The contract prices and utilization needed to move them are unavailable. [Apple Machine Learning Research, Third Generation of Apple Foundation Models](https://machinelearning.apple.com/research/introducing-third-generation-of-apple-foundation-models), [Apple Security Research, Expanding Private Cloud Compute](https://security.apple.com/blog/expanding-pcc/), [Alphabet September 2026 Form 10-Q, Research and Development](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

**N4 — Return on new capital.** Microsoft supplies a benchmark for a scaled software and distribution franchise undertaking substantial cloud investment. Its FY2025 and FY2026 invested capital proxies were **$338.237 billion and $472.432 billion**, using equity plus interest-bearing debt and finance leases less cash and short-term investments. At a common 21% tax rate, FY2026 EBIT of $155.2 billion gives a **30.25%** return on average capital. The FY2025–26 increase from $128.528 billion of EBIT gives a **15.70%** incremental return on the increase in closing capital. The latter is a one-year proxy with timing effects from large capacity additions. The retained **18%** recognizes Apple’s mature distribution and integration economics while charging it for the growing capital cost of cloud, licenses and suppliers. [Microsoft FY2026 Form 10-K, Income Statements, Balance Sheets and Leases](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), [Microsoft FY2026 annual results, operating income](https://news.microsoft.com/source/2026/07/29/microsoft-cloud-and-ai-strength-fuels-fourth-quarter-results-4/)

**N5 — Normalized tax.** Apple’s March 10-Q identifies the **$8.8 billion** payment of the remaining deemed-repatriation liability. Removing only that payment from FY2026 cash taxes of **$34.588 billion** and dividing by **$159.237 billion** pretax income gives **16.19%**, versus reported cash taxes of **21.72%**. Section 174A permits current deduction of qualifying domestic research. Singapore’s domestic minimum-tax regime remains relevant, and Apple reported **$2.510 billion** of Singapore top-up tax in FY2026. The safe-harbor rules prevent treating every cross-border top-up as cumulative. Together these support a modest decrease from **18.5% to 18.0%**, with room above recent normalized taxes for geographic mix and policy change. All seven outcomes were revalued. I also brought part of G’s modeled recovery forward into P6–P8 so P10 growth fades to **4.81%**. The combined changes moved the weighted result from **$132.38 to $133.16**, with probabilities unchanged. [Apple FY2026 Q2 Form 10-Q, Deemed Repatriation Tax Payable](https://www.sec.gov/Archives/edgar/data/320193/000032019326000013/aapl-20260328.htm), [Apple FY2026 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [IRS Form 6765 instructions, Section 174A](https://www.irs.gov/instructions/i6765), [IRAS, Domestic Top-up Tax and Side-by-Side Safe Harbour](https://www.iras.gov.sg/taxes/pillar-2-top-up-taxes/global-anti-base-erosion-%28globe%29-rules-and-domestic-top-up-tax-%28dtt%29)

## 4. Persistence, evidence, sensitivities and outcome values

### Persistence

| ID | Last period and operating margin | What the margin rests on | Moat beyond P10 | Return on new capital R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | P10 · **32.92%** | Product gross margin around 37%, more Services mix than in the prior downturns, and 9.8% R&D. | Cross-device switching and silicon/OS integration. | **18.0%** | Microsoft platform returns, with FY2026 historical 30.25% and incremental proxy 15.70%. |
| B | P10 · **32.64%** | Premium mix and paid use, with larger compute expense, 10.6% R&D and higher capacity outlays. | Cross-device switching and silicon/OS integration, strengthened by Apple-controlled workflows. | **18.0%** | Microsoft, same benchmark. |
| C | P10 · **29.69%** | Lower app take and modest device pressure, offset in part by cloud and first-party paid products. | Consumer switching costs and silicon/OS integration survive material app opening. | **18.0%** | Microsoft, same benchmark. |
| D | P10 · **29.81%** | Hardware path remains intact. Lost search rent lowers Services contribution and raises replacement monetization costs. | Cross-device switching and silicon/OS integration without material search payments. | **18.0%** | Microsoft, same benchmark. |
| E | P10 · **22.87%** | A smaller viable premium niche, thinner Services access rents, and a leaner portfolio with 12.0% R&D. | No moat of sufficient breadth for a terminal premium. | **9.70%** | — |
| F | P10 · **31.28%** | Lower China scale with non-China mix and attachment, carrying some localization and distribution costs. | Cross-device switching and silicon/OS integration outside the affected China market. | **18.0%** | Microsoft, same benchmark. |
| G | P10 · **30.48%** | Requalified supply, recovered product yields and utilization, with a lasting sourcing premium. | Recovered device integration and surviving user switching costs. | **18.0%** | Microsoft, same benchmark. |

### Evidence

Weighted values are dollars per share, with the low input given first. The five rows retained their rank after the tax and recovery updates.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after |
|---|---|---|---:|---|---|---|
| N1 | Perpetual growth, all | 3.5%, **2.5%–4.0%** | **125.48 / 138.03** | Higher recurring spend and adoption raise it. Longer holding and mature-market saturation lower it. | [Federal Reserve SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [ITU phone ownership](https://www.itu.int/itu-d/reports/statistics/2026/10/13/ff26-mobile-phone-ownership/) | **3.5% kept**. Near-universal mature-market ownership limits the case for full nominal GDP growth. |
| N2 | Sustainable Products gross margin, all | Case curves, **−2.5 to +1.8 pp** at P10 | **127.71 / 137.09** | Lower cost per unit and retained premium pricing raise it. High component content and persistent supplier pricing lower it. | [Micron FY2026 10-K, Mobile and Client](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), [IDC Q2 shipment and memory evidence](https://www.idc.com/promo/smartphone-market-share/market-share/) | **Kept**. The opposing cost and mix evidence supports the existing conditional curves. |
| N3 | Post-cycle R&D intensity, all | 9.8%–12.0% across cases, **−1.0 to +1.8 pp** stress | **136.35 / 127.41** | Larger proprietary compute and engineering requirements raise it. Outsourcing and on-device efficiency lower it. | [Apple technical compute architecture](https://security.apple.com/blog/expanding-pcc/), [Alphabet Q3 2026 Form 10-Q, R&D](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) | **Kept**. Apple’s model mix supports slower expense scaling than a fully internal infrastructure build. |
| N4 | Terminal incremental return, A–D, F, G | 18.0%, **12%–26%** | **128.11 / 136.27** | Stronger cash returns on new cohorts raise it. Capital-intensive infrastructure or lost distribution rents lower it. | [Microsoft FY2026 Form 10-K, income, capital and finance leases](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm) | **18.0% kept**. The mature-platform benchmark supports a rate near the lower incremental return and well below historical Apple ROIC. |
| N5 | Normalized cash tax, all | Initially 18.5%, **16.5%–21.5%** | **135.49 / 127.73** | Persistent top-up taxes raise it. Legacy-tax runoff and usable domestic deductions lower it. | [Apple March 10-Q, repatriation payment](https://www.sec.gov/Archives/edgar/data/320193/000032019326000013/aapl-20260328.htm), [IRS Section 174A](https://www.irs.gov/instructions/i6765), [IRAS top-up tax](https://www.iras.gov.sg/taxes/pillar-2-top-up-taxes/global-anti-base-erosion-%28globe%29-rules-and-domestic-top-up-tax-%28dtt%29) | **18.0%**. The disclosed legacy payment explains most of the gap between reported cash taxes and normalized recurring taxes. |

### Sensitivities

The rate sensitivities use **8.70%** and **10.70%** for every discount factor and the terminal formula. E’s terminal `R` follows `r`. The no-new-borrowing sensitivity sets net capital borrowing to zero while leaving existing debt refinanced. The pre-fade sensitivity holds P7 EBIT margin, capex and D&A as shares of sales, and core working capital as a share of sales, from P8 onward.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $168.19 | $123.32 | $133.25 | $140.59 |
| B | $202.99 | $146.30 | $158.24 | $167.85 |
| C | $139.85 | $104.13 | $111.83 | $118.72 |
| D | $146.85 | $108.44 | $116.71 | $123.38 |
| E | $73.88 | $60.38 | $59.62 | $64.51 |
| F | $136.05 | $101.17 | $108.69 | $113.91 |
| G | $122.37 | $88.69 | $94.84 | $95.49 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Ecosystem Compounds | 0.40 | $142.13 |
| B | Apple Interface Expands | 0.20 | $170.03 |
| C | Distribution Opens | 0.15 | $119.12 |
| D | Search Payments End | 0.08 | $124.55 |
| E | Interface Shifts Away | 0.10 | $66.23 |
| F | China Ecosystem Fractures | 0.05 | $115.81 |
| G | Foundry Supply Severed | 0.02 | $102.75 |
| | **Probability-weighted model value** | **1.00** | **$133.16** |