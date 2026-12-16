# Cleveland-Cliffs model constants

December 16, 2026. U.S. dollars and net tons. The official nominal Treasury 10-year constant maturity par yield was 4.84% on December 15. Damodaran's December 1 U.S. implied premium with trailing-12-month adjusted payout was 4.62%. Their decimal sum is 0.0946. Terminal growth is 0.025. The share denominator is 572.584966 million NYSE common shares. Excess assets are $16 million for the MinnTac option. $77 million of cash supports operations. The debt share is $8,114 million / $13,718 million. All sources retrieved December 16.

- [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 15 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=0&type=daily_treasury_yield_curve)
- [Aswath Damodaran, Equity Risk Premiums, December 1 line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text)
- [Cleveland-Cliffs Form 10-Q, September 2026, cover, financial position and Notes 7, 12, 16 and 17](https://www.sec.gov/Archives/edgar/data/764065/000076406526000115/clf-20260930.htm)
- [Cleveland-Cliffs Form 10-K, FY2025, Note 12](https://www.sec.gov/Archives/edgar/data/764065/000076406526000025/clf-20251231.htm)

Model reruns are in `02-model-dcf.ps1`. `-Mode All -WriteTables` saves the annual schedules, opening bridge, valuation, sensitivities and one-at-a-time screen. `02-model-tables.ps1` converts these to report schedules.
