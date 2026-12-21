# Adobe model evidence and constants

The valuation date is 2026-12-16. Treasury official December 15 10-year nominal par yield 0.0484 plus Damodaran December 1 implied U.S. ERP trailing 12 months with adjusted payout 0.0462 gives 0.0946. g = 0.03. Opening funded debt 6.092B, gross operating assets 26.254B, operating liabilities 12.748B, and invested capital 13.506B. Cash and short-term investments 5.947B less 1.200B operating reserve gives 4.747B excess. Hold 385M diluted common shares constant. No precise transaction roll-forward from November 27 to valuation date was available. All sources retrieved 2026-12-16.

- US Treasury daily nominal curve, December 15, 10 Yr https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve
- Damodaran Online, December 1 ERP box https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
- Adobe December 9 8-K Exhibit 99.1 pp. 5–7 https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm

| ID | Assumption, A B C | Input range | Reweighted values at endpoints | Prior to final | Evidence and decision |
|---|---|---|---|---|---|
| N1 | Mature S&M shift | −3.5 to +4.5 percentage points versus original | $337.62 / $286.73 | 0 to +0.50 percentage point in P10, ramped from P5 | Figma 9M platform costs for free users rose $30.3M and are classified as acquisition expense, including AI. PTC FY26 S&M 20.55%, Intuit 25.80%, DocuSign 37.39% bound plausible distributions. Adobe has free usage and partners, whose relative costs are unknown. |
| N2 | R&D ratio shift | −2.0 to +3.1 percentage points | $330.83 / $283.26 | 0, kept | PTC 17.56% and Intuit 15.74% show mature efficiency potential. Figma Q3 includes higher cost for AI and continued platform investment, with separate capitalization of some software. Mix and scale differ. |
| N3 | Paid AI delivery expense | 24% to 78% of explicitly attributed paid AI revenue | $329.60 / $284.81 | 45%, kept | Adobe model credit table is product- and resolution-dependent. Firefly Pro sticker revenue $19.99/4,000 credits is an allocation proxy. OpenAI's half-price batch image tokens show routing leverage. Contract cost, redeemed credits, retries and mix cannot be read from prices. |
| N4 | Perpetual nominal growth | 2.0% to 3.9% | $295.13 / $332.63 | 3.0%, kept | Fed long-run projected PCE 2%, real GDP 2.2%. CBO expects PCE inflation near 2% from 2030. Mature share and price losses can lower realized growth versus nominal GDP. |
| N5 | Other delivery cost shift | −2.0 to +3.7 percentage points late | $324.90 / $288.64 | 0, kept | Adobe Q2 FY26 hosting drove 16 percentage points of quarterly subscription-cost growth. Dynatrace reported a 2-point subscription margin decline with higher SaaS utilization and partial personnel offsets. Adobe's base already models mix and cost pressure and further common delta remains unidentified. |

Source locations for evidence:
- Figma Q3 2026 10-Q Item 2 Operating Expenses, nine-month Sales and Marketing https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm
- PTC FY26 10-K Items 7–8 https://www.sec.gov/Archives/edgar/data/857005/000119312526470217/ptc-20260930.htm
- Intuit FY26 10-K Items 7–8 https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm
- DocuSign FY26 10-K Items 7–8 https://www.sec.gov/Archives/edgar/data/1261333/000126133326000021/docu-20260131.htm
- Adobe Help, Partner models in Adobe products, video credit table https://helpx.adobe.com/creative-cloud/apps/generative-ai/non-adobe-models-in-adobe-products.html
- OpenAI API Pricing, standard and batch image token tables https://developers.openai.com/api/docs/pricing
- Federal Reserve December 9 SEP Table 1 https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm
- CBO February 2026 budget and economic outlook, Chapter 2 https://www.cbo.gov/publication/61882
- Adobe Q2 FY2026 10-Q Item 2 Cost of Revenue https://www.sec.gov/Archives/edgar/data/796343/000079634326000112/adbe-20260529.htm
- Dynatrace September 2026 10-Q Item 2 Gross Profit and Gross Margin https://www.sec.gov/Archives/edgar/data/1773383/000177338326000070/dt-20260930.htm

Fiscally matched draft excluding the evidence change was $315.36. It uses FY27 group starts recalibrated to the December release and the latest-quarter mix. Adding N1 at constant probabilities and earnings mechanics gives $312.18. The 16 one-at-a-time endpoint pairs are saved in 02-model-final-evidence.csv and the before-change values in 02-model-prior-evidence.csv.
