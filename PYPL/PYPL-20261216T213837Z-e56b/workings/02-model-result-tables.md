# PayPal valuation tables

Valuation date 2026-12-16. Treasury 10-year 0.0490 on 2026-12-16 plus Damodaran trailing adjusted-payout ERP 0.0462 on 2026-12-01 gives r = 0.0952. 825.176973 million diluted common shares estimated. Excess assets $8.254696bn. L = 13.483 / 23.429 = 0.5754833753. Forecast balances in USD billions and equity values in USD per share.

| ID | Last period and margin | Margin basis | Moat beyond | R | Benchmark |
|---|---|---|---|---:|---|
| A | P10, 19.71% | Incremental merchant volume and shared expense leverage, with competitive processing yield | No qualifying period-11 moat | 9.52% | — |
| B | P10, 26.42% | Broad repeat wallet choice, higher-value mix, monetized consumer use and shared-cost leverage | M1 repeat wallet preference in the successful case | 12.00% | PayPal FY25 gross book return 15.93%; Visa FY26 gross book return about 38.94% as a network upper reference. |
| C | P10, 11.58% | Merchant processing and consumer economics cover a resized infrastructure despite branded fee loss | None | 9.52% | — |
| D | P10, 10.41% | Lower prices and revised funding persist. Transition expense fades and volume recovers. | No qualifying priced M1 barrier | 9.52% | — |

| ID | Assumption and outcomes | Figure and range | Weighted value at low and high ends | What would raise or lower it | Additional evidence | Figure after |
|---|---|---|---|---|---|---|
| N1 | Checkout selection, A–D | 1.00x, 0.83–1.13x | $90.74 / $110.47 | Broad repeat adoption raises it. Integrated defaults and multi-wallet use lower it. | BigCommerce Fastlane guide, commissioned Forrester interviews, Shopify Wallet processing and J.D. Power survey | Kept. Cohort data cannot establish a population rate. |
| N2 | Checkout fee overlay, A–D | 0 bp, −25 to +12 bp | $86.28 / $109.44 | Sustained customer preference and tariff evidence raise it. Rebates and repricing lower it. | PayPal November fee schedule, U.S. User Agreement, Shopify fee exemption and Braintree notice | Kept. Enterprise realized price is private. |
| N3 | Processing contribution spread, A–D | Initially 0 bp, −7.5 to +6 bp | $95.18 / $111.75 | Paid add-ons and FX raise it. Scale tiers and partner charges lower it. | Adyen Q3 net yield 16.36 bp and about 0.93 bp lower than its comparative, Fiserv Merchant segment distribution cost | −2 bp. Peer and supplier data favor slightly more compression than the previous midpoint. |
| N4 | Consumer paid attachment, A–D | 1.00x, 0.77–1.27x | $97.46 / $107.19 | Higher spend and paid frequency raise it. Free alternatives and fulfillment costs lower the contribution. | Block Q3 10-Q, Venmo fee rules, Early Warning Zelle FY2025 data | Kept. The company-specific distribution of paid activity is unresolved. |
| N5 | Terminal growth, A–D | 3.0%, 2.0–3.8% | $96.76 / $107.33 | Sustainable broad volume and pricing gains raise it. Low growth and fee compression lower it. | Dec. 9 Fed SEP, Philadelphia Fed Q4 SPF and CBO 2026–36 Outlook | Kept. Macro nominal growth exceeds this figure and fee erosion reduces monetization. |

| ID | r minus 100 bp | r plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | 122.26 | 93.14 | 92.06 | 104.99 |
| B | 211.71 | 152.02 | 156.71 | 171.38 |
| C | 63.19 | 51.24 | 50.67 | 55.97 |
| D | 57.20 | 45.74 | 44.42 | 44.82 |
| E | 0.00 | 0.00 | 0.00 | 0.00 |
| Weighted | 118.61 | 89.52 | 89.74 | 100.11 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Wallet coexistence | 0.45 | $105.65 |
| B | Wallet flywheel | 0.20 | $177.20 |
| C | Checkout displacement | 0.30 | $56.40 |
| D | Mandatory unbundling | 0.04 | $50.67 |
| E | Settlement failure | 0.01 | $0.00 |
| | Weighted | 1.00 | **$101.93** |

Sources (retrieved 2026-12-16) are detailed in `02-model-evidence.md` and the full part. Both assumption screens are saved with exact output. All five cases and all four specified sensitivities validate in `02-model-dcf.ps1`. The independent audit checked the owner-flow identity, 10 annual periods, balance-sheet identities, weight total, and the P5/P10 sizing and P3 stress checks.
