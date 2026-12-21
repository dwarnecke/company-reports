# Model assumptions and bounds

Units, USD billion and per TCEHY ADS. This sheet uses the revised model. These ranges are judgments, with the lower and upper inputs rerun in isolation. See `02-model-assumption-ranges.csv` for the initial rank and `02-model-evidence.md` for its top five and subsequent evidence.

| Lever | Final setting and tested bounds | Cases | Basis for bounds |
|---|---|---|---|
| Ad yield | +2.0% a year, −0.5% to +5.0% | A–I | Domestic auction pressure to better conversion and inventory mix |
| Installed compute capex | 1.20× early profiles, 0.74× to 1.32× | A–I | Volatile quarterly cash rates, existing obligations and 2027 management outlook |
| Mature operating cash-cost residual | Zero, −2.7 to +2.8 points of revenue | A–I | Plausible net change after serving productivity and creator or channel cost pressure |
| Cloud price | −4.0% a year, −11.5% to +0.5% | A–I | Efficiency pass-through and weaker hardware yield versus mixes with paid managed services |
| Long growth | 3.5%, 2.5% to 4.4% | A–I | Weaker Chinese real volume and pricing to long-term international nominal growth |
| Game payer conversion | +1.0% early, −0.4% to +2.7% | A–I | Actual title revivals and long-run attrition separate from active players and paid spend |
| Mature incremental AI R&D | 2.3% of revenue, 1.2% to 4.6% before scenario adjustments | A–I | Current AI business drag, possible efficiency, and cost of continuing paid product development |
| Borrowing | 3.80% before case spreads, 2.70% to 5.50% | A–I | September mix and October CNY and USD coupons |
| Compute equipment | 4.5-year declining-book denominator, 3.2 to 6.0 | A–I | Refurbishment and redeployment against accelerated replacement |
| Effective cash tax at maturity | 22% before case spreads, 17.8% to 25% | A–I | Filed cash and effective rates and statutory mainland limits |
| Unlisted portfolio realization | 65% of carrying value, 43% to 88% | A–I | Private sale discounts and tax/ownership leakage, with additional I restrictions |
| Cloud servicing at maturity | 25% of cloud sales before case spreads, 16.5% to 32% | A–I | Power, support, network and hosting cost with different occupancy |
| Opening operating cash | $20bn, $15bn to $27bn | A–I | Roughly 1.3 to 2.4 months of early cash operating outgo and settlement needs |
| New capital benchmark | 13.5%, 11.0% to 17.8% | A–C and E–I | Marginal price and replacement costs, U.S. nonfinancial ROIC and asset-light digital benchmarks |
| Sales expense at maturity | 5.7% of revenue, 5.0% to 6.6% | A–I | Tencent Q3 selling cost of 5.86% of revenue, with different distribution and acquisition needs |
| Listed portfolio realization | 91% of fair value, 82% to 98% | A–I | Liquid public stakes, ownership concentration, tax and access |
| Advance release pace | 1.00×, 0.60× to 1.45× | A–I | Tencent's large advances and possible release, cancellation or delivery delays |
| Cash remittance following ringfence | 55%, 28% to 76% | I | Cash and offshore earnings can be remitted in different proportions under a binding restriction |

Rates and public inputs are in `02-model-inputs.ps1`. The research-size comparison and terminal forecast are in `02-model-values.csv`. The DCF uses modeled net investment and the latest adjusted book debt share. Borrowing with a capex shortfall is a financing judgment, tested explicitly with zero new borrowing. Case weights are the ten research weights.
