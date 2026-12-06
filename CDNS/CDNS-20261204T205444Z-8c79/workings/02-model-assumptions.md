# Model handoff

December 4, 2026. Dollars are USD billions except per-share amounts, shares in millions and ratios. Use `02-model-dcf.ps1 -Full -Export` for annual amounts and `02-model-dcf.ps1 -Rank` for one-at-a-time ranges. `-Initial` restores the final model structure before the targeted evidence adjustment to SBC.

| Anchor | Input and basis |
|---|---|
| Risk-free rate and equity risk premium | Treasury December 3 nominal 10-year 5.08% plus Damodaran December 1 adjusted-payout ERP 4.62%, yielding 9.70% |
| Equity denominator | 275.909m diluted common shares, based on the last legal share count and quarterly treasury-method increment |
| Operating balance | $8.120243bn latest invested capital and $2.650bn funded principal give 32.63449% L. Beginning December operating capital $8.101338bn and opening debt $2.650bn |
| Cash bridge | $1.452020bn September cash plus 65/92 of $0.585564bn projected Q4 CFO less $0.065bn capex and $0.400bn buybacks gives $1.537201bn. Minimum cash $0.300bn and foreign reserve $0.075bn. Add liquid securities $0.091193bn and 50% of $0.145037bn private investments for $1.325913bn excess assets |
| Period 1 | $1.710bn Q4 revenue and 30.5% operating margin guidance midpoints. Use 27/92 of Q4 and remove the same fraction of 2027 Q4, estimated at 26.7% of FY27. FY26 calendar revenue anchor $6.401982bn |
| Normalized tax | 27%, 26.5% and 26% by P3 with modeled use of $28m/$22m/$12m of finite tax assets in P1–3 |
| Acquired intangible amortization | Source Q3 Form 10-Q Note 6. FY2026 remainder $78.406m, FY27–31 $294.327m/$286.974m/$261.410m/$216.778m/$194.034m, and thereafter $460.077m represented over four later fiscal years. Shift to December 4. New vintages amortize over eight years |
| Terminal | Perpetual growth 3.5%. R of 16% A, 18% B, 9.70% C, 15% D and 13% F. A and B carry 20 periods, C/D/F carry ten |
| Evidence revision | SBC increased by 0.30% of forecast sales across going concerns after checking filed PTC and Autodesk engineering-software compensation intensity against the Cadence trend. The other four of the five highest-impact settings and all outcome probabilities were retained |
| B size check | $32.865bn independent P10 reduced to the research $22bn by a 5.715 percentage-point annual paid reach adjustment in P3–10. Scaled hardware and IP exposures follow that reach adjustment, which stays pinned in sensitivities |

Core, IP and SD&A scenario inputs and accounting treatment are in the script. The full schedules CSV contains the categorized cost and operating balance lines. The output reports the owner-cash-flow PV, terminal inputs, unfloored equity and four sensitivities. Forecast equity uses retained normalized profit after the hypothetical owner distribution or shortfall contribution. Fixed share count and economic SBC are consistent with that normalization.

Sources for the latest base are [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve), [Damodaran Online, December 1 monthly U.S. ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Cadence Q3 Form 10-Q, cover, statements and Notes 3–6 and 12–13](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), and [Cadence Q3 CFO Commentary, pp. 1–2](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm), retrieved December 4, 2026.
