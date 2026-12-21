# FIS model inputs and accounting

Valuation date December 19, 2026, from PowerShell. NYSE FIS common stock. USD millions and millions of shares. The discount rate is 0.0960, consisting of 0.0498 for December 18 Treasury nominal 10-year par plus 0.0462 for the December 1 Damodaran U.S. implied adjusted-payout trailing-12-month ERP. Opening carrying debt is 20,769. Adjusted operating capital is 37,405, and debt share is 0.5552466247827830503943323085. Diluted shares are 516.470244. Net excess assets are 168.75831.

| Input | Value | Basis |
|---|---:|---|
| Q3 financing balance | 20,769 | September debt carrying amount including financed equipment |
| Q3 capital | 37,405 | Debt 20,769 + total equity 16,231 + accrued interest 93 + net hedge marks 521 less investment carrying amount 209 |
| Cash above operating floor at September | 0 | 740 cash and 740 operating floor including foreign or otherwise unavailable cash |
| Q4 cash generated through valuation date | 269.565 | 80/92 times 2,200 less 1,861 less 29 hedge coupons |
| Prepaid divestiture | 80 | Mid-case net of tax and costs versus filed gross proceeds over 100 |
| Dividend due to December 14 holders | -226.807 | 515.470244 basic shares times $0.44 |
| Residual Worldpay closing tax reserve | -65 | 498 prior DTL plus 44 estimated incremental expense less 477 already paid. January 8 balance and final allocation are uncertain. February pro forma estimated 700 gross. |
| Excess investments | 111 | 13 equity method plus half of 196 nonquoted equity investments |
| FY27 revenue and quarterly blend | 13,531 / 13,523 | Preliminary Banking +0.75%, Capital -0.5%, and 274 runoff, then 353/365 FY27 and 12/92 Q4 2026. |
| FY27 EBITDA / organic D&A / adjusted tax | 40.95% / 11.5% / 12.25% | Preliminary outlook midpoints and comparable booked interest plus modeled cash hedge coupons |

All retrieved December 19, 2026. [U.S. Treasury daily 10-year rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612), [Damodaran Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [FIS Q3 10-Q cover, balance sheet, Notes 2, 5, 7, 8 and 10](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), [FIS Q3 earnings slides 17–21 and 32](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418#page=17), [FIS dividend history](https://www.investor.fisglobal.com/stock-information/dividend-history), [FIS Issuer and Worldpay pro forma Note 4](https://www.investor.fisglobal.com/static-files/90142997-2bf9-4aa0-989e-516bae7c12fc#page=40).

Balances and cash bridges are computed in the DCF script and verified on export. Financing mark is 614 in modeled balance sheets and includes accrued interest. Other net operating assets are -587 through the forecast. The remaining modeled contingent purchase consideration is 125 in P1, 100 in P2, 75 in P3, 50 in P4, 25 in P5 and 0 thereafter. Excess investments, disposal proceeds, Worldpay cash tax and dividend belong to the valuation-date cash bridge. The disclosed financing hedge coupon stream is charged through interest. The final settlement of FX-related hedge marks and the reconciliation from Q3 to year-end debt lack observed December balances.
