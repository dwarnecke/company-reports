**BBW, December 21, 2026 | `r = 0.0498 + 0.0462 = 0.0960` | 10-year Treasury 4.98%, December 18 | Damodaran adjusted-payout implied U.S. premium 4.62%, December 1 | `g = 2.50%` | 11,991,189 diluted NYSE common shares | Excess assets $0 | `L = 0.00%` | USD millions except per share.** [Treasury daily par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [December 18 curve transcription](https://fedgazette.com/ledger/#chart-curve-ledger), [Damodaran monthly premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [BBW Form 10-Q, cover and Note 9](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm).

## 1. Forecasts and valuation

The model’s **probability-weighted value is $25.38 per share**. The two largest distinctions are whether demand returns to existing workshops and whether new partner locations generate repeat wholesale orders. All going-concern cases include a downturn. In the three operating setbacks, the recovery depends on management closing weak locations, reducing purchase orders or dropping uneconomic licenses before losses compound.

**Period 1 ends December 21, 2027.** The FY26 remainder contributes $48.16m of sales and about $2.95m of EBIT. It starts from management’s FY26 guidance midpoints of $482.5m revenue and $42.0m company-adjusted pretax income. I removed the $6.2m current-year tariff benefit still in that pretax figure, subtracted clean nine-month results, and assigned the remaining post-valuation weeks their share of Q4. The portion of FY27 through December 21 contributes $399.10m–$430.25m of sales across the cases. The model uses the latest quarter’s weak traffic and occupancy leverage, with a separate seasonal bridge for the holidays. No FY27 company guidance was available. [December results, Outlook and reconciliations](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm), [October 10-Q, financial statements and MD&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm), [NRF, Super Saturday and remaining holiday shopping](https://nrf.com/media-center/press-releases/record-174-million-consumers-plan-to-shop-on-super-saturday).

**Opening cash.** From October 31 unrestricted cash of $9.293m, I add $8.500m of estimated cash from operations after capex through December 21, deduct the disclosed $6.000m of subsequent buybacks, and reserve $2.756m for the dividend owed to November 25 record holders. The $8.500m is a judgment anchored to FY25 Q4 cash after capex of $12.118m. It gives $9.037m of spendable operating cash versus a $10m minimum. The forecast funds that shortfall through working capital. Restricted cash of $0.402m is excluded, and foreign cash receives no excess-asset credit. The exact December 21 cash and other opening balances are unreported. [FY25 Form 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [October 10-Q, balance sheet and equity activity](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm), [November dividend Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1113809/000143774926036316/bbw20261110_8k.htm).

The Treasury page showed a December 21 update date, but its numeric 10-year row was unavailable in the retrieved view. I used the latest verifiable numeric print, December 18. All sources were retrieved December 21, 2026. Forecast amounts and recovery estimates are judgments or calculations from the cited inputs. [Treasury daily par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [December 18 curve transcription](https://fedgazette.com/ledger/#chart-curve-ledger).

In the schedules, the segment column is **DTC / Commercial / Franchising**. Investment is **capex / D&A / working-capital investment / other reinvestment**. Balance sheet is **operating assets / operating liabilities / equity**. Debt and net borrowing are zero in each going concern. Net income to common includes recurring SBC and the annual revolver commitment fee. Negative owner cash flow is a shareholder contribution at `r`, with the share count held constant. The 60 annual balance sheets balance before rounding. The detailed PowerShell output includes the individual cost and balance-sheet accounts. [Operating detail CSV](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261221T202741Z-c3d5/workings/02-model-operating-detail.csv), [PowerShell model](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261221T202741Z-c3d5/workings/02-model-dcf.ps1).

### A. Workshop Recovery

Better assortment and conversion restore store productivity after the trough. The model keeps occupancy and wage inflation and allows merchandise costs to rise again after the recovery. The resulting mature margin is below FY25’s 12.5%. Five Below’s 9.6% FY25 operating margin provides a check on the economics of a discretionary specialty retailer. [BBW FY25 Form 10-K, MD&A and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [Five Below FY25 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1177609/000117760926000010/five-20260131.htm).

| P | Segment sales | Sales | EBIT / margin | Tax / net income | Investment | Owner cash | Balance sheet |
|---:|---|---:|---|---|---|---:|---|
| 1 | 430.8 / 32.3 / 6.0 | 469.1 | 15.1 / 3.2% | 3.5 / 11.5 | 23.7 / 16.9 / 8.3 / 0.4 | −4.0 | 331.0 / 185.5 / 145.5 |
| 2 | 421.3 / 31.3 / 6.7 | 459.3 | −4.5 / −1.0% | 0.0 / −4.6 | 20.5 / 17.8 / 8.3 / 0.1 | −15.7 | 344.4 / 187.8 / 156.6 |
| 3 | 455.7 / 36.1 / 7.2 | 499.0 | 17.5 / 3.5% | 3.2 / 14.2 | 24.1 / 18.6 / −4.9 / 0.2 | 13.5 | 353.5 / 196.2 / 157.4 |
| 4 | 505.1 / 40.2 / 7.9 | 553.2 | 39.0 / 7.0% | 9.1 / 29.8 | 31.9 / 20.3 / −1.2 / 0.1 | 19.3 | 377.5 / 209.6 / 167.9 |
| 5 | 545.6 / 43.6 / 8.6 | 597.8 | 51.4 / 8.6% | 12.1 / 39.3 | 33.6 / 22.5 / 1.6 / 0.1 | 26.6 | 403.0 / 222.3 / 180.6 |
| 6 | 584.0 / 46.2 / 9.2 | 639.5 | 63.4 / 9.9% | 15.5 / 47.8 | 31.3 / 24.3 / 3.0 / 0.2 | 37.5 | 424.5 / 233.6 / 190.9 |
| 7 | 613.8 / 49.0 / 9.8 | 672.6 | 69.6 / 10.4% | 17.0 / 52.5 | 32.6 / 25.6 / 3.2 / 0.2 | 42.2 | 445.4 / 244.2 / 201.2 |
| 8 | 638.8 / 51.9 / 10.4 | 701.1 | 72.6 / 10.3% | 17.8 / 54.7 | 32.4 / 26.9 / 3.6 / 0.2 | 45.4 | 464.4 / 253.8 / 210.6 |
| 9 | 660.7 / 53.9 / 11.1 | 725.6 | 72.7 / 10.0% | 17.8 / 54.8 | 34.2 / 28.0 / 3.0 / 0.2 | 45.4 | 483.6 / 263.6 / 220.0 |
| 10 | 682.0 / 56.1 / 11.6 | 749.6 | 71.1 / 9.5% | 17.4 / 53.6 | 36.2 / 29.3 / 3.4 / 0.1 | 43.2 | 504.5 / 274.0 / 230.5 |

### B. Destination Rollout

Partner operators carry most incremental sites. BBW captures repeat product revenue and fees, while its owned destinations and store network still drive most sales. The forecast reaches 480 partner doors and $180,000 of annual repeat sell-in per door by P10. Direct site payback and partner reorder cohorts are undisclosed. The case depends on the repeat orders holding up after initial stocking. [Carnival, Workshop at Sea](https://www.carnival.com/onboard/build-a-bear-workshop-at-sea), [ICON Park, flagship opening](https://iconparkorlando.com/media-room/build-a-bear-workshop-officially-opens-its-most-personalized-experience-yet-at-icon-park/), [BBW October 10-Q, Note 11 and MD&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm).

| P | Segment sales | Sales | EBIT / margin | Tax / net income | Investment | Owner cash | Balance sheet |
|---:|---|---:|---|---|---|---:|---|
| 1 | 437.3 / 34.1 / 7.0 | 478.4 | 17.2 / 3.6% | 4.0 / 13.1 | 26.5 / 17.1 / 11.0 / 0.4 | −7.7 | 338.6 / 187.9 / 150.8 |
| 2 | 430.9 / 34.6 / 8.2 | 473.7 | −3.0 / −0.6% | 0.0 / −3.1 | 22.8 / 18.5 / 7.6 / 0.1 | −15.2 | 355.9 / 193.0 / 162.9 |
| 3 | 475.7 / 45.8 / 9.2 | 530.7 | 22.4 / 4.2% | 4.6 / 17.7 | 29.4 / 19.8 / 0.2 / 0.1 | 7.8 | 379.0 / 206.1 / 172.8 |
| 4 | 537.6 / 56.2 / 10.8 | 604.6 | 47.5 / 7.9% | 11.0 / 36.4 | 38.7 / 22.4 / 4.5 / 0.0 | 15.5 | 418.0 / 224.3 / 193.7 |
| 5 | 593.0 / 68.7 / 12.5 | 674.1 | 69.7 / 10.3% | 16.8 / 52.8 | 39.6 / 25.4 / 6.5 / 0.1 | 32.0 | 455.3 / 240.7 / 214.5 |
| 6 | 638.9 / 78.1 / 13.5 | 730.6 | 86.2 / 11.8% | 21.1 / 65.0 | 39.1 / 27.9 / 7.0 / 0.2 | 46.5 | 488.5 / 255.5 / 233.0 |
| 7 | 678.6 / 85.5 / 14.5 | 778.6 | 99.3 / 12.7% | 24.3 / 74.9 | 36.9 / 29.7 / 6.0 / 0.3 | 61.3 | 513.8 / 267.2 / 246.6 |
| 8 | 717.9 / 90.8 / 15.4 | 824.1 | 108.9 / 13.2% | 26.7 / 82.1 | 37.4 / 31.0 / 6.1 / 0.3 | 69.4 | 538.8 / 279.5 / 259.3 |
| 9 | 750.4 / 94.4 / 16.2 | 861.0 | 113.2 / 13.1% | 27.7 / 85.4 | 37.3 / 32.1 / 5.7 / 0.3 | 74.2 | 560.8 / 290.3 / 270.5 |
| 10 | 780.9 / 97.0 / 16.9 | 894.8 | 115.7 / 12.9% | 28.3 / 87.3 | 38.6 / 33.2 / 5.1 / 0.3 | 76.5 | 582.1 / 300.8 / 281.3 |

### C. Ritual Erosion

Permanent substitution cuts visits and attachment sales. BBW reduces to 294 equivalent company-operated doors and a smaller central cost base. Lease runoff and fewer purchases recover cash. The thinner surviving margin reflects continued competition from other gifts and activities. Mattel’s American Girl impairment and segment losses show the cost of carrying specialty stores through a sustained demand decline. [Mattel FY19 Form 10-K, Item 7, American Girl](https://www.sec.gov/Archives/edgar/data/63276/000162828020002192/mat1231201910-k.htm), [Teddy Mountain, attractions](https://teddymountain.com/attractions).

| P | Segment sales | Sales | EBIT / margin | Tax / net income | Investment | Owner cash | Balance sheet |
|---:|---|---:|---|---|---|---:|---|
| 1 | 411.6 / 30.3 / 5.3 | 447.3 | 3.6 / 0.8% | 0.9 / 2.7 | 18.9 / 16.5 / 7.7 / 0.3 | −7.8 | 322.7 / 182.3 / 140.5 |
| 2 | 363.7 / 25.8 / 5.5 | 395.0 | −29.2 / −7.4% | 0.0 / −29.3 | 14.9 / 16.5 / 1.7 / 0.1 | −29.5 | 318.0 / 177.3 / 140.7 |
| 3 | 352.8 / 26.1 / 5.4 | 384.3 | −17.1 / −4.5% | 0.0 / −17.2 | 15.5 / 16.3 / −6.2 / 0.4 | −10.5 | 301.9 / 167.9 / 134.0 |
| 4 | 350.6 / 26.6 / 5.4 | 382.5 | −3.6 / −1.0% | 0.0 / −3.7 | 17.2 / 16.3 / −3.7 / 0.4 | −1.3 | 292.4 / 160.9 / 131.5 |
| 5 | 354.7 / 27.1 / 5.4 | 387.2 | 10.8 / 2.8% | 1.0 / 9.6 | 17.1 / 16.4 / −3.4 / 0.4 | 12.0 | 284.3 / 155.1 / 129.2 |
| 6 | 352.0 / 27.2 / 5.4 | 384.7 | 14.5 / 3.8% | 1.4 / 13.0 | 17.1 / 16.6 / −1.7 / 0.3 | 13.9 | 279.1 / 150.8 / 128.3 |
| 7 | 348.8 / 27.3 / 5.5 | 381.6 | 16.4 / 4.3% | 1.6 / 14.8 | 17.0 / 16.6 / −0.4 / 0.3 | 14.6 | 276.1 / 147.7 / 128.5 |
| 8 | 347.7 / 27.5 / 5.6 | 380.8 | 15.8 / 4.2% | 1.5 / 14.2 | 17.1 / 16.7 / −0.1 / 0.2 | 13.8 | 276.2 / 147.3 / 128.9 |
| 9 | 347.3 / 27.5 / 5.7 | 380.6 | 13.7 / 3.6% | 2.5 / 11.1 | 17.2 / 16.8 / 0.3 / 0.1 | 10.3 | 277.2 / 147.4 / 129.7 |
| 10 | 349.5 / 27.7 / 5.8 | 383.0 | 12.3 / 3.2% | 2.9 / 9.3 | 17.4 / 16.9 / 0.6 / 0.1 | 8.0 | 278.9 / 147.9 / 131.0 |

### D. Import Squeeze

Higher landed costs and a narrower assortment hit volume and margins. Management defers discretionary builds, limits stock accumulation and moves orders. The December 14 U.S.–Vietnam statement reported substantial conclusion of negotiations and said further steps remained before signature and entry into force. I reduced the scale of the early cost and inventory shock in the surviving case. I retained its 10% probability because product-level relief for BBW remained unverified and China exposure persists. Five Below identifies a similar set of responses, including changing vendors and dropping items where price pass-through would cost sales. [White House joint statement, December 14](https://www.whitehouse.gov/briefings-statements/2026/12/joint-statement-on-an-agreement-between-the-united-states-of-america-and-the-socialist-republic-of-viet-nam-on-reciprocal-fair-and-balanced-trade/), [Five Below FY25 Form 10-K, tariff risks](https://www.sec.gov/Archives/edgar/data/1177609/000117760926000010/five-20260131.htm).

| P | Segment sales | Sales | EBIT / margin | Tax / net income | Investment | Owner cash | Balance sheet |
|---:|---|---:|---|---|---|---:|---|
| 1 | 430.3 / 30.6 / 5.7 | 466.6 | 8.2 / 1.8% | 1.9 / 6.2 | 21.4 / 16.7 / 10.6 / 0.3 | −9.4 | 330.9 / 185.3 / 145.7 |
| 2 | 401.6 / 26.6 / 6.1 | 434.3 | −22.1 / −5.1% | 0.0 / −22.2 | 16.9 / 17.1 / 7.9 / 0.1 | −30.0 | 338.1 / 184.6 / 153.4 |
| 3 | 408.8 / 27.0 / 6.3 | 442.2 | −9.8 / −2.2% | 0.0 / −9.9 | 18.1 / 17.2 / −3.8 / 0.2 | −7.2 | 335.3 / 184.5 / 150.8 |
| 4 | 427.4 / 29.4 / 6.7 | 463.4 | 6.2 / 1.3% | 0.6 / 5.6 | 20.8 / 17.6 / −3.6 / 0.1 | 5.9 | 338.2 / 187.7 / 150.5 |
| 5 | 441.8 / 31.8 / 7.2 | 480.8 | 13.1 / 2.7% | 1.2 / 11.9 | 25.1 / 18.5 / −1.2 / 0.1 | 6.4 | 348.4 / 192.4 / 156.0 |
| 6 | 462.2 / 34.6 / 7.6 | 504.5 | 21.3 / 4.2% | 2.0 / 19.3 | 25.7 / 19.8 / −0.2 / 0.1 | 13.5 | 361.6 / 199.8 / 161.8 |
| 7 | 487.0 / 37.1 / 8.0 | 532.1 | 28.9 / 5.4% | 6.8 / 22.0 | 28.2 / 21.1 / 2.3 / 0.1 | 12.5 | 380.0 / 208.7 / 171.3 |
| 8 | 512.2 / 38.9 / 8.5 | 559.6 | 33.8 / 6.0% | 7.9 / 25.8 | 30.1 / 22.5 / 0.7 / 0.0 | 17.4 | 398.0 / 218.3 / 179.7 |
| 9 | 532.7 / 40.7 / 9.0 | 582.5 | 34.7 / 6.0% | 8.3 / 26.3 | 30.5 / 23.9 / 2.8 / 0.0 | 16.9 | 416.4 / 227.3 / 189.1 |
| 10 | 551.9 / 42.4 / 9.6 | 603.9 | 34.2 / 5.7% | 8.4 / 25.7 | 30.8 / 25.1 / 3.1 / 0.0 | 16.9 | 434.0 / 236.1 / 197.9 |

### E. License Reset

Less access to major properties reduces trips, web orders and the basket. BBW spends on substitutes and owned designs, then stops paying for underperforming properties. Mattel’s Disney Princess license expired after generating $455.6m of 2015 gross sales. Other properties offset part of the decline, and the rights returned years later. That supports a partial offset rather than assuming immediate replacement. [Mattel FY16 Form 10-K, licensing and Item 7](https://www.sec.gov/Archives/edgar/data/63276/000162828017001638/mat1231201610-k.htm), [Mattel FY22 Form 10-K, Item 1 and Item 7](https://www.sec.gov/Archives/edgar/data/63276/000162828023004416/mat-20221231.htm).

| P | Segment sales | Sales | EBIT / margin | Tax / net income | Investment | Owner cash | Balance sheet |
|---:|---|---:|---|---|---|---:|---|
| 1 | 426.2 / 32.0 / 5.9 | 464.0 | 9.6 / 2.1% | 2.3 / 7.3 | 20.4 / 16.6 / 9.6 / 0.7 | −6.8 | 328.8 / 184.7 / 144.1 |
| 2 | 384.9 / 28.2 / 6.3 | 419.3 | −24.9 / −5.9% | 0.0 / −25.0 | 16.6 / 16.9 / 4.2 / 0.6 | −29.4 | 329.6 / 181.1 / 148.5 |
| 3 | 381.6 / 28.8 / 6.4 | 416.9 | −15.8 / −3.8% | 0.0 / −15.9 | 17.4 / 16.9 / −4.2 / 0.8 | −13.0 | 324.9 / 179.3 / 145.6 |
| 4 | 391.1 / 30.6 / 7.0 | 428.7 | −2.2 / −0.5% | 0.0 / −2.2 | 19.8 / 17.2 / −3.8 / 0.8 | −1.8 | 325.1 / 180.0 / 145.1 |
| 5 | 410.9 / 33.0 / 7.5 | 451.4 | 11.7 / 2.6% | 1.1 / 10.5 | 21.1 / 17.8 / −0.7 / 0.7 | 7.2 | 332.7 / 184.3 / 148.4 |
| 6 | 426.7 / 34.6 / 7.9 | 469.2 | 19.2 / 4.1% | 1.8 / 17.3 | 23.2 / 18.6 / −0.8 / 0.6 | 13.0 | 341.7 / 188.9 / 152.8 |
| 7 | 441.1 / 36.7 / 8.3 | 486.1 | 23.3 / 4.8% | 2.1 / 21.0 | 24.6 / 19.5 / −0.2 / 0.5 | 15.7 | 353.5 / 195.3 / 158.2 |
| 8 | 453.8 / 38.7 / 8.8 | 501.3 | 23.7 / 4.7% | 5.6 / 18.1 | 26.1 / 20.6 / 1.6 / 0.4 | 10.4 | 366.5 / 200.7 / 165.8 |
| 9 | 465.9 / 40.1 / 9.2 | 515.2 | 22.3 / 4.3% | 5.2 / 17.0 | 26.2 / 21.6 / 1.8 / 0.4 | 10.1 | 379.8 / 207.2 / 172.6 |
| 10 | 476.5 / 41.2 / 9.8 | 527.4 | 20.0 / 3.8% | 4.7 / 15.2 | 26.1 / 22.4 / 1.8 / 0.4 | 9.3 | 391.8 / 213.3 / 178.6 |

### F. Liquidity Restructuring

A downturn and collateral deterioration force a workout in P2. The PNC agreement excludes some licensed or shop-in-shop inventory absent waivers or lender discretion. The recovery uses estimated allowed lease claims rather than paying the entire lease liability. The $76m Gymboree IP and related asset auction establishes that these assets can attract a buyer. BBW’s $20m rights recovery is a judgment given the different assets, scale and distress. [PNC agreement, definitions of Eligible Inventory and Formula Amount](https://www.sec.gov/Archives/edgar/data/1113809/000143774926000324/ex_903561.htm), [11 U.S.C. §502(b)(6)](https://www.govinfo.gov/content/pkg/USCODE-2024-title11/pdf/USCODE-2024-title11-chap5.pdf), [The Children’s Place Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1041859/000114420419018207/tv518201_8k.htm).

| Recovery item | Amount |
|---|---:|
| Cash | 6.00 |
| Inventory, $68m at 52% | 35.36 |
| Receivables, $12m at 78% | 9.36 |
| PP&E, $68m at 25% | 17.00 |
| Transferable marks and other assets | 22.00 |
| **Total realization** | **89.72** |
| Secured revolver | 28.00 |
| Trade payables, employee and tax accruals | 28.00 |
| Gift-card settlements | 9.50 |
| Lease claims | 28.00 |
| Administration and other claims | 12.00 |
| **Total claims** | **105.50** |
| **Unfloored residual in P2** | **−15.78** |
| **Unfloored present value per share** | **−$1.10** |
| **Common recovery per share, floored** | **$0.00** |

### G. Collector Breakout

Repeat collector purchases lift sales per store and online orders. P10 online volume reaches 2.25m orders and about $148m of sales. The model charges extra fulfillment and marketing for web sales and allows margin to ease as later launches face more competition. Pop Mart’s plush revenue grew 60% in H1 2026 after growing 561% in FY25, a useful check on both the potential scale and the speed of deceleration. [BBW October 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm), [Pop Mart FY25 results, plush products](https://www.popmart.com/us/news/pop-mart-reports-full-year-2025-financial-results), [Pop Mart H1 2026 results, product innovation](https://www.prnewswire.com/news-releases/pop-mart-reports-first-half-2026-financial-results-announces-future-stock-buyback-plan-302856357.html).

| P | Segment sales | Sales | EBIT / margin | Tax / net income | Investment | Owner cash | Balance sheet |
|---:|---|---:|---|---|---|---:|---|
| 1 | 437.7 / 32.6 / 6.3 | 476.6 | 17.9 / 3.8% | 4.2 / 13.7 | 23.9 / 16.9 / 11.8 / 0.6 | −5.8 | 335.6 / 186.1 / 149.4 |
| 2 | 429.6 / 31.3 / 7.0 | 467.9 | −3.2 / −0.7% | 0.0 / −3.3 | 21.7 / 17.9 / 8.1 / 0.4 | −15.5 | 350.8 / 189.1 / 161.7 |
| 3 | 499.7 / 35.0 / 7.6 | 542.3 | 29.1 / 5.4% | 6.2 / 22.9 | 30.2 / 19.4 / −1.3 / 0.5 | 12.9 | 375.3 / 203.7 / 171.6 |
| 4 | 571.1 / 38.2 / 8.4 | 617.7 | 57.0 / 9.2% | 13.3 / 43.6 | 35.2 / 21.7 / 3.5 / 0.6 | 25.9 | 409.0 / 219.7 / 189.3 |
| 5 | 634.1 / 41.3 / 9.1 | 684.5 | 80.1 / 11.7% | 19.5 / 60.6 | 36.6 / 24.3 / 2.6 / 0.8 | 44.9 | 439.7 / 234.6 / 205.0 |
| 6 | 693.8 / 44.2 / 9.8 | 747.8 | 98.6 / 13.2% | 24.1 / 74.3 | 37.5 / 26.5 / 3.3 / 0.9 | 59.1 | 470.0 / 249.7 / 220.3 |
| 7 | 745.7 / 46.9 / 10.5 | 803.1 | 111.6 / 13.9% | 27.3 / 84.2 | 38.7 / 28.6 / 5.1 / 1.0 | 68.1 | 500.2 / 263.8 / 236.4 |
| 8 | 786.7 / 48.8 / 11.2 | 846.6 | 118.3 / 14.0% | 29.0 / 89.2 | 36.3 / 30.2 / 4.9 / 1.0 | 77.2 | 523.9 / 275.4 / 248.4 |
| 9 | 817.9 / 50.0 / 11.7 | 879.6 | 119.9 / 13.6% | 29.3 / 90.4 | 36.8 / 31.3 / 4.6 / 1.0 | 79.4 | 545.3 / 285.8 / 259.5 |
| 10 | 846.2 / 50.9 / 12.3 | 909.5 | 120.3 / 13.2% | 29.4 / 90.7 | 37.2 / 32.3 / 4.3 / 1.1 | 80.5 | 565.3 / 295.5 / 269.8 |

### Valuation bridge

All revenue anchors remain within the research tolerance. P5 and P10 differences are against the corresponding research estimates. They come from the modeled transaction, basket and partner-order paths, with the research market size unchanged. The P2 drawdown is **14.7%–14.8% in sales and 9.8–10.7 percentage points in margin** across the operating cases, measured against the corresponding path without the cyclical shock.

| ID | P5 / P10 difference from research | P10 growth | P11 sales / EBIT | P11 NOPAT / net income | P11 net investment / owner cash | Terminal value | PV of P1–10 cash | PV of terminal value |
|---|---|---:|---|---|---|---:|---:|---:|
| A | +0.48% / +1.98% | 3.30% | 768.32 / 72.86 | 55.01 / 54.95 | 14.33 / 40.62 | 572.14 | 126.43 | 228.77 |
| B | −0.13% / −0.58% | 3.93% | 917.19 / 118.60 | 89.54 / 89.48 | 23.32 / 66.16 | 931.88 | 172.78 | 372.61 |
| C | −0.72% / −0.53% | 0.63% | 392.54 / 12.61 | 9.52 / 9.46 | 2.48 / 6.98 | 98.28 | −2.94 | 39.30 |
| D | +1.22% / +4.12% | 3.67% | 618.98 / 35.02 | 26.44 / 26.38 | 6.89 / 19.49 | 274.53 | 5.98 | 109.77 |
| E | +1.45% / +0.45% | 2.36% | 540.55 / 20.47 | 15.45 / 15.39 | 4.02 / 11.37 | 160.09 | −8.34 | 64.01 |
| G | +0.67% / +1.05% | 3.40% | 932.21 / 123.28 | 93.08 / 93.01 | 24.24 / 68.77 | 968.66 | 211.96 | 387.32 |

P11 holds the mature operating margin and applies the required return on new capital to terminal investment. In B and G, that charge rises to $23.32m and $24.24m from explicit P10 net investment of $10.83m and $10.24m. The valuation therefore charges for sustaining growth at a lower incremental return than the returns produced by the existing store and digital base during the recovery.

## 2. Assumptions and sensitivity tables

### Assumptions

| Assumption and outcomes | Number used | Evidence and treatment |
|---|---|---|
| Long-run nominal growth, all survivors | 2.50% | Same as research’s long-run market growth, allowing modest real growth above the Fed’s 2% inflation objective. All cases end within two points of `g`. C approaches steady growth as closures taper. [Federal Reserve, December 9 statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm) |
| FY26 and FY27 timing, all survivors | Apply 37% of FY26 Q4 DTC and 40% of the other segments to the FY26 stub. Exclude the last 38% of FY27 Q4 from P1. | The weights reflect the holiday calendar and FY25’s quarterly mix. FY27 earnings are more holiday-weighted than sales. The model allocates the unobservable stub cost timing difference to overhead. Full-year FY27 equivalent sales span $447.54m–$482.48m, below FY26 guidance in most cases because weaker demand persists. [BBW FY25 Form 10-K, MD&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [December results](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) |
| Opening operating balance, all survivors | Inventory 76, receivables 14, prepaids 12, payables 17, accruals 20, gift cards and deferred balances 26, PP&E 83, right-of-use assets 127.95, lease liabilities 133.50 and other operating assets 4.50 | December estimates roll forward October reported balances for the holiday inventory turn, gift-card float, capex and leases. October inventory was $80.254m, PP&E $80.427m and lease liabilities $129.431m. [BBW October 10-Q, balance sheet and Notes 3–5](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm) |
| Owned locations, traffic and conversion | 377–383 equivalent stores and 27,700–28,600 annual transactions per store at FY27 starting productivity. P10 equivalent doors A 444, B 460, C 294, D 405, E 376, G 448. | 380 company-managed stores at October 31 and $1.2m average annual sales for mature North American stores in FY25. Equivalent stores absorb format, geography and maturation differences. Public data were insufficient for separate visits, conversion and cohort runs. [BBW FY25 10-K, store data and MD&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [December results, store activity](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) |
| Store basket | FY27 $36.10–$36.80 across cases. P10 A $41.70, B $43, C $39, D $42, E $40.40, G $46. | Ticket estimates combine moderation in list-price growth with shifts in attachments and assortments. Happy Hugs sells for $28 and Mini Beans for $10. Competing purchase options limit the price assumed for the surviving core. [Happy Hugs](https://www.buildabear.com/happy-hugs-teddy-bear/025567.html), [Mini Beans](https://www.buildabear.com/build-a-bear-mini-beans-happy-hugs-teddy-bear-/032285.html), [BBW prices](https://www.buildabear.com/prices) |
| Web orders, online basket and breakage | FY27 equivalent web orders 0.60m–0.64m and basket $50–$55. Basket grows 1.2%–2.0% annually. Breakage 1.2% of pre-breakage DTC. | BBW discloses web demand growth and segment totals. The derived starting split uses store productivity and the documented web slowdown. Store fulfillment remains in the channel of the order. FY25 gift-card breakage was $6.2m. [FY25 10-K, audit report and Note 3](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [October 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm) |
| Commercial wholesale and franchise terms | FY27 recurring partner receipts $131,000–$138,000 per door, plus $45,000 per net opening and $6m–$7m of other programs. Franchise 6% assumed royalty on $0.52m–$0.70m guest sales per door, $12,000 recurring supplies and $25,000 recognized initial sales or fees. | Calibrated to FY25 commercial revenue of $38.750m, franchise revenue of $5.126m, and 178 partner and 109 franchise doors at FY25 close. Unit rates are estimates. Development fees recognized over the contractual term remain in deferred revenue until earned. [FY25 10-K, Items 1 and 7 and Notes 3 and 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) |
| Landed merchandise and support | FY27 DTC landed cost 29.9%–31.3% of sales, 31.4%–34.3% at the trough and 28.2%–30.0% at P10. Commercial goods 41.8%–51.0% plus 2.5% support. Franchising 70% direct cost. | Filed FY25 cost of goods was 43.9% in DTC including occupancy and handling, 44.4% in Commercial and 73.6% in Franchising. Royalties, tariffs and markdowns are embedded in the landed-cost inputs. D peaks at 34.3% and falls to 29.2% after sourcing changes. [FY25 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [Five Below, tariff risks](https://www.sec.gov/Archives/edgar/data/1177609/000117760926000010/five-20260131.htm) |
| Fulfillment and variable selling | Fulfillment 2.4% of DTC plus 10.8% of online sales. Variable selling 12.2% of DTC plus 10.5% of online sales. | The public filing aggregates freight, distribution and selling expense. The modeled surcharges preserve the cost of handling and acquiring digital orders as G grows. [FY25 10-K, Item 7 and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) |
| Fixed and variable occupancy | $117,000 fixed per equivalent door before mix changes, rising 2.3% annually, plus 2.4% of store sales. C ends at 83% of standard fixed cost per door. | FY25 operating lease costs were $43.489m fixed and $11.858m variable. Lease exits and smaller formats drive C’s adjustment. Dave & Buster’s reported operating-cost deleverage despite efforts to reduce comparable-store labor. [BBW FY25 10-K, lease note](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [Dave & Buster’s August 2026 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1525769/000152576926000038/play-20260804.htm) |
| Store payroll, corporate spending and SBC | $230,000 base payroll per equivalent door and 2.6% annual wage inflation. C and E end at 80% and 92% of standard per-door hours and wage cost. Corporate base $51m plus 4.8% of revenue, with 2.3% fixed inflation before restructuring and initiatives of $0–$6m. SBC 0.55% of sales. | FY25 direct DTC SG&A $146.732m, overhead $81.509m and SBC $2.930m. FY26 plans include about $3m of longer-term investments. Management did not quantify durable savings from current initiatives. The model assumes staffing and central savings only where the estate and activity shrink. [FY25 10-K, Notes 13 and 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [December results, Outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) |
| Capex, depreciation and net content | Maintenance $30,000 per owned equivalent door plus 0.6% of retail sales. $600,000 per additional owned equivalent door and $4,000 per partner opening. Central capex 1.15% of sales plus projects or deferrals. Depreciation 17.8% of opening PP&E plus half-year depreciation on capex. Net content investment $0.10m–$1.30m. | FY25 DTC capex $17.432m, corporate capex $8.113m and total D&A $14.952m. Five Below targets about $400,000 of opening cash investment including inventory net of payables and tenant allowances. BBW’s different format and unpublished project costs make that a cross-check. Product development and marketing remain operating expenses. [BBW FY25 10-K, Notes 4, 6 and 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [Five Below FY25 10-K, New Store Economics](https://www.sec.gov/Archives/edgar/data/1177609/000117760926000010/five-20260131.htm) |
| Operating working capital | Inventory 0.50–0.61× relevant merchandise cost. Receivables 4/92/40 days for DTC, Commercial and Franchising. Payables 35 days of sourced goods, prepaids 2.3% of sales, accrued operating balances 4.2% of sales, and gift/deferred float 5.3% of DTC. Cash floor greater of $10m and 2% of sales. | Calibrated from October balances, FY25 cash flows and gift card accounting. Partner payment terms and stock ownership by cohort remain private. [October 10-Q, balance sheet and Notes 2–5](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm), [FY25 10-K, Note 3 and cash flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) |
| Leases and employee liabilities | Lease liability 2.90× modeled fixed rent and ROU assets 95.75% of that balance. Change in net ROU less lease liability goes into other investment. | Operating leases, trade liabilities, gift cards and deferred compensation stay operating. BBW reports a defined-contribution plan and no material funded pension deficit. The lease-book roll reconciles straight-line expense to estimated cash timing. [FY25 10-K, lease and employee benefit notes](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [October 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm) |
| Normalized taxes and loss use | 24.5% steady rate. Federal statutory 21%. Apply the 25% U.K. rate to use of the $5.3m disclosed U.K. loss pool. No value for $1.1m of Chinese losses. New U.S. loss pool uses 86% of modeled losses, with deductions capped at 80% of proxy U.S. taxable income. | FY25 GAAP rate 22.3% and cash tax $9.891m on $67.227m pretax. FY24 cash tax $16.693m on $67.141m. FY26 guidance was 24%–25%, and nine-month cash tax was $11.212m on $40.074m including discrete items. Credit effects are embedded in the normalized rate and loss use enters cash taxes once. [FY25 10-K, Note 8 and cash flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [October 10-Q, Note 7 and cash flows](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm), [U.K. corporation tax rates](https://www.gov.uk/corporation-tax-rates/rates), [IRS Form 1120 instructions](https://www.irs.gov/pub/irs-pdf/i1120.pdf) |
| Financing and share count | Latest funded debt $0 over $142.816m of invested capital, so borrowing rule gives zero. Annual facility fee $0.080m. 11,991,189 shares held constant. | Invested capital is October book equity $152.511m less $9.695m of filed cash and restricted cash. The $40m secured facility is undrawn, renews on comparable terms in the surviving cases, and charges 0.20% on undrawn commitments. Share estimate is December 9 outstanding plus latest incremental dilution. [October 10-Q, cover and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1113809/000143774926039303/bbw20261031_10q.htm), [PNC Third Amendment](https://www.sec.gov/Archives/edgar/data/1113809/000143774926000324/ex_903561.htm) |
| Earlier shutdown without new draws, F | Cash 2, inventory 50 and receivables 9, with $9.5m of extra trade and payroll arrears and no $28m draw | With less funding, the estate reaches the sale process with fewer realizable assets. The common recovery still floors to zero. Recovery percentages and claims in the base schedule are judgments. [PNC Third Amendment, eligibility and remedies](https://www.sec.gov/Archives/edgar/data/1113809/000143774926000324/ex_903561.htm) |

### Persistence

The research return on average rent-expensed book capital was **52.4% in FY23, 46.5% in FY24 and 39.5% in FY25**. Those returns apply to existing capital and benefit from a small book denominator. The trademark moat applies to a narrow part of licensing and franchising. Even in B, Commercial and Franchising together are about 13% of P10 sales and include merchandise and fixtures. I use **`R = r = 9.60%` and reinvest 26.04% of P11 NOPAT** in every going concern. [BBW FY25 Form 10-K, balance sheets and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

| ID | Last period and operating margin | What the margin rests on | Moat beyond P10 | R | Benchmark for premium |
|---|---|---|---|---:|---|
| A | P10, 9.48% | Recovered store visits and scale, with wage pressure and competitive merchandise costs | M1 in branded licensing only | 9.60% | — |
| B | P10, 12.93% | Repeat sell-in, partner-funded sites and productive company stores | M1 in branded licensing only | 9.60% | — |
| C | P10, 3.21% | Fewer sites and lower staffing and overhead, with weaker attachment and price realization | None with an economic benefit | 9.60% | — |
| D | P10, 5.66% | Resourcing and a smaller range restore contribution while lasting costs and lost volume persist | M1 in branded licensing only | 9.60% | — |
| E | P10, 3.79% | Lower royalty exposure from replacement products, with lost licensed demand only partly restored | M1 for BBW’s own marks | 9.60% | — |
| G | P10, 13.22% | Repeat drops, higher baskets and existing-channel scale after recurring web costs | M1 in branded licensing only | 9.60% | — |

### Sensitivities

Per NYSE share. The rate scenarios also reset `R` to the tested `r`. The peak-ratio sensitivity freezes EBIT margin, capex, D&A and working-capital ratios from the first highest-margin period onward. F has no operating margin schedule.

| ID | `r − 100 bp` | `r + 100 bp` | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | $34.63 | $25.63 | $29.62 | $31.55 from P7 |
| B | $53.52 | $39.10 | $45.48 | $46.22 from P8 |
| C | $3.91 | $2.33 | $3.03 | $4.39 from P7 |
| D | $11.90 | $7.89 | $9.65 | $10.24 from P8 |
| E | $5.96 | $3.61 | $4.64 | $6.21 from P7 |
| F | $0.00 | $0.00 | $0.00 | — |
| G | $58.46 | $43.22 | $49.98 | $52.05 from P8 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workshop Recovery | 0.40 | $29.62 |
| B | Destination Rollout | 0.15 | $45.48 |
| C | Ritual Erosion | 0.20 | $3.03 |
| D | Import Squeeze | 0.10 | $9.65 |
| E | License Reset | 0.03 | $4.64 |
| F | Liquidity Restructuring | 0.02 | $0.00 |
| G | Collector Breakout | 0.10 | $49.98 |
| | **Probability-weighted model value** | **1.00** | **$25.38** |