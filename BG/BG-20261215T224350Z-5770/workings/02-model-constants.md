# BG valuation constants

Valuation date read from PowerShell is December 15, 2026. The security is Bunge Global SA registered ordinary shares on NYSE, symbol BG. The financial statements are in USD.

| Input | Figure | Basis |
|---|---:|---|
| Nominal 10-year Treasury par yield | 0.0484 | U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 15, 2026, 10 Yr column, released 20:46 UTC. |
| Implied U.S. equity risk premium | 0.0462 | Aswath Damodaran, Damodaran Online, December 1, 2026, trailing twelve months with adjusted payout. |
| Cost of equity | 0.0946 | Exact decimal addition. |
| Diluted registered shares, millions | 193.902983 | Q3 2026 Form 10-Q cover and Note 18, October 27 outstanding plus quarterly incremental dilution. November 23 cancellation of 2,042,671 repurchased shares reduced legal share capital. No duplicate subtraction from an outstanding count. |
| Reported date financing debt | $16,494m | Q3 2026 Form 10-Q p. 5 and Note 13. Subtract $252m directly inventory-collateralized from $16,746m debt issued. |
| Reported date operating capital | $34,136m | $17,594m operating WC + $12,220m productive assets + $4,322m other net operating assets. |
| Financing share L | 0.4831849074291071010077337708 | $16,494m divided by $34,136m. |
| Excess assets, A–D | $557.873927m | $28m fair-value long-term investments and $580m modeled P1 disposal receipts discounted one year. Gross filed agreement consideration $383m + $239m. |
| Terminal nominal growth g | 0.028 | Approximately 2% mature pricing and 0.8% physical and mix growth. |

Sources retrieved December 15, 2026. [U.S. Treasury, December 15, 2026 daily curve](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [NYU Stern, Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Bunge Q3 2026 Form 10-Q cover and Notes 2, 6, 13 and 18](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bunge November 24, 2026 Form 8-K, Item 5.03](https://www.sec.gov/Archives/edgar/data/1996862/000162828026075684/bg-20261123.htm).

Research correction. The $3.5bn revolver extended on October 3, 2026 to October 3, 2029. The earlier 2028 was the pre-extension date in the MD&A table. [Bunge Q3 2026 10-Q Note 13, Updates to Revolving Credit Facilities](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm).
