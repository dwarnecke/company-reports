# Deere & Company (NYSE: DE) — Refutation

The corrected fair value is **$207.42 per diluted share** as of December 20, 2026, down from $209.31. The largest corrections are the cash spent on Orchard AI, a factory-cost formula that used zero in place of the Small Agriculture & Turf capacity threshold, and the alignment of periods 2–10 to the valuation calendar. The evidence supports retaining all six operating paths and their probabilities.

The valuation uses 270.415382 million diluted common shares, $1.832 billion of corrected excess assets, a 68.24685% debt share based on the latest filed balance sheet, and 2.50% terminal growth. The cost of equity is `0.0498 + 0.0462 = 0.0960`, using the December 18 Treasury par yield and Damodaran’s December 1 trailing-12-month implied premium with adjusted payout. Figures are in U.S. dollars. Source figures are identified by their citations, forecast and valuation tables are derived, and judgments are identified in the text. Sources were retrieved December 20, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [YCharts, Treasury series, December 18 observation](https://ycharts.com/indicators/10_year_treasury_rate?amp_device_id=d26bbf3d-5100-40e6-87e5-a77bda377f5a) · [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Deere FY26 Form 10-K, cover, balance sheet and Notes 12, 22 and 29](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm)

## Challenge and working

I recorded the ten-year stories before searching and the independent findings before reading outside valuations. The rebuild starts with filed balances and the documented operating drivers. It calculates equipment and parts sales from volumes, prices and fleet cohorts, then rebuilds factory, warranty, tariff, development and selling costs. It rolls the lending and lease portfolios from originations, runoff, yields, losses and matched funding. That reconstruction reproduced all six original values to the cent before applying the corrections. The corrected invested-capital roll balances in all 50 annual periods. [Pre-mortem](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/workings/03-refute-premortem.md) · [Findings recorded before outside views](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/workings/03-refute-preoutside.md) · [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/workings/03-refute-rebuild.ps1)

**Near-term earnings and capital.** Deere reported $12.115 billion of revenue and $1.051 billion of common income in FY26 Q4. Its FY27 outlook was $4.50–$5.25 billion of reported common income, including a $250–$400 million noncash pension settlement charge. The corrected December-to-December P1 forecasts $50.08–$50.26 billion of revenue and $4.25–$4.31 billion of normalized common income. The model removes the settlement charge, non-service pension income and corporate interest income. The latter two contributed $915 million pretax in FY26, which explains why the normalized starting point is lower. Modeled receivables and leased equipment decline about 1.1% in P1, consistent with management’s direction for FY27. The exact FY27 accounting bridge remains uncertain. [Deere FY26 Q4 Form 8-K, Exhibit 99.1, results and outlook](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm) · [Deere FY26 Form 10-K, Item 7 and Note 28](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm)

**Timing and cycle.** The calendar correction removes the leading first-quarter stub and adds the succeeding one in every period, using the model’s original seasonality weights. P1 removes 49 days and adds 50. P2 removes 50 and adds 52. Later fiscal closes are projected from Deere’s 52/53-week convention, and the final stub grows at `g`. From P6 to P8, the corrected paths lose 30–32% of combined equipment segment revenue and 38–41% of PPA revenue. Fleet Renewal loses 9.6 percentage points of equipment margin. Every path remains within the research sizing tolerance, with the largest difference at 15.1%. P10 annual revenue growth is 1.8–2.6%. [Deere FY26 Form 10-K, Note 1, Fiscal Year](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) · [Research, cycles and size](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/01-research.md)

**Moats and terminal returns.** The fitted-fleet advantage, M1, still has an economic mechanism in A, B, D and E. Owners have invested in compatible controls, training and time-sensitive service. Mixed-fleet data transfer and retrofit kits lower those switching costs. The evidence supports C as a distinct failure path, with a positive 12.76% terminal operating margin and `R` equal to `r`. M2, dealer-only diagnostics, remains time-boxed. Deere agreed to comply with the stipulated FTC order pending court entry or rejection, and the filing still described court approval as pending. Neither the repair restrictions nor speculative paid-technology uptake earns a separate terminal premium. On the same adjusted book basis as Model, FY23 peak ROIC was **15.50%**, derived from $10.93 billion of NOPAT and $70.50 billion of average operating capital. FY24–26 returned 11.34%, 7.97% and 7.58%. That supports the feasibility of a conditional 10.9–11.5% incremental return, with the recent trough showing why it should depend on retention of M1. Deere does not disclose incremental returns or matched customer retention and pricing. [Deere FY23 Form 10-K, supplemental balance sheets and Notes 12 and 27](https://www.sec.gov/Archives/edgar/data/315189/000155837023019812/de-20231029x10k.htm) · [Deere FY26 Form 10-K, Item 3 and Note 28](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) · [FTC joint motion, stipulated order pp. 2–3 and Sections II and IX](https://www.ftc.gov/system/files/ftc_gov/pdf/Deere-JointMotion-StipOrd.pdf)

**Financing and outcome boundaries.** Deere reported $6.5 billion of unused lines and $8.975 billion, $10.591 billion and $9.021 billion of long-term principal maturities in FY27–29. JD Capital’s covenant floor is 1.05× fixed charges and its senior-debt-to-capital ceiling is 11×, excluding securitization debt. Stable ratings, compliance and receivable collections support ordinary refinancing. The maturity concentration and parent support justify a distinct joint funding failure. I retained Model’s consolidated FCFE convention for this test. It rebuilds Financial Services separately and eliminates intercompany amounts before applying the requested single debt share. Actual refinancing capacity through a downturn remains uncertain, as the no-new-borrowing sensitivity shows. Delayed replacement belongs in A unless equipment life extends across cohorts, the cause in E. Paid usage, loss of customer captivity and construction investment each have a different cause. Temporary farm weakness and labor disruption can affect several paths. [Deere FY26 Form 10-K, Item 1 and Notes 12, 17 and 19](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) · [JD Capital FY26 Form 10-K, Liquidity and Capital Resources and borrowings note](https://www.sec.gov/Archives/edgar/data/27673/000110465926138290/jdcc-20261101x10k.htm)

## Outside views

**Higher value.** Penmark’s December 13 initiation put its 12-month bull case at **$850** and its probability-weighted present value near **$617**. Its base uses a 25.5× multiple on normal-year EPS, with 9.55% used to carry the value to the one-year target. Its price and market-cap snapshot implies about 270.65 million shares. Its 15.8% normal equipment margin, partly forecast, compares with Fleet Renewal’s 12.1% explicit-period average. Penmark’s 20% bull margin has a historical precedent in the FY23 peak and a management target behind it. The filed FY26 full-year margin was 12.2%, and management expected about $1 billion of direct FY27 tariffs. The proposed halving of that cost, a full farm recovery and lower yields are distinct assumptions in its bull case. The filings support upside through recovery and paid precision, with insufficient evidence to carry 20% through the cycle or to capitalize relief at the published multiple. Penmark’s summary discloses the drivers and valuation basis. Its full report was unavailable for verification. [Penmark, Deere initiation, Normal-Year Margin, Bull Case and Odds](https://penmarkresearch.com/reports/de-initiation-2026-12-13) · [Penmark, December 11 market snapshot](https://penmarkresearch.com/stocks/de) · [Deere FY23 Form 10-K, segment results](https://www.sec.gov/Archives/edgar/data/315189/000155837023019812/de-20231029x10k.htm) · [Deere FY26 Q4 call, tariff and segment outlook discussion](https://s22.q4cdn.com/253594569/files/content_files/DE-4Q26-Transcript.pdf)

**Lower value.** GuruFocus’s December 15 analysis gives **$91.71** from its cash-flow DCF and **$515.82** from its earnings DCF. Its market-cap snapshot implies about 269.63 million shares. The earnings calculation publishes an 11% discount rate, ten years of 17.5% EPS growth and ten further years at 4%. The cash-flow result leaves its specific horizon, discount rate, share denominator and treatment of captive financing undisclosed. Deere’s cash-flow statement supports the concern about cash conversion. FY26 operating cash fell to $5.98 billion from $7.46 billion, and finance-receivable acquisitions and collections were each around $26 billion. Those flows need to be analyzed with loan runoff, new advances, expected losses and associated financing. The published result does not establish that normalized owner cash flow is as low as its estimate requires. Its automated earnings case also lacks operating evidence for a decade of 17.5% growth through the next cycle. [GuruFocus, December 15, both DCF sections](https://www.gurufocus.com/news/9256833/de-dcf-analysis-intrinsic-value-516-vs-price-626) · [Deere FY26 Form 10-K, cash-flow statement and Notes 11–12](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm)

Penmark’s labor concern is supported by the rejected contract extension. Deere’s filing gives the expiration as November 1, 2027, for a contract covering about 8,000 workers at 14 facilities. A disruption can delay shipments and tighten capacity around P1 and P2. The union record establishes a negotiation, with the chance, duration and cost of a stoppage still uncertain. That evidence supports a condition across operating paths. [UAW Region 4, October newsletter, p. 2](https://region4.uaw.org/system/files/2026-10/2026octobernewsletter.pdf) · [Deere FY26 Form 10-K, Items 1 and 1A](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm)

## Corrected schedules

Each period ends December 20. Amounts are $ billions. NI is normalized income to common. Other investment includes the net finance book after matched funding and pension and tax timing. IC is operating invested capital and debt is general financing debt. Operating equity equals IC less debt. Orchard AI enters opening operating capital at its disclosed net price pending purchase accounting. Its cash cost is reflected at valuation. No standalone income, amortization or resale value is estimated from the undisclosed purchase allocation. The detailed annual schedule includes segment revenue and profit, financing interest, tax and operating equity. [Annual calculation schedule](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/workings/03-refute-audit-annual.csv) · [Deere FY26 Form 10-K, Note 29](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm)

| ID | P | Revenue | EBIT | NI | Capex | D&A | ΔWC | Other | Net borrowing | FCFE | IC / debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 50.16 | 8.28 | 4.29 | 2.57 | 2.45 | 0.91 | −0.55 | 0.32 | 4.14 | 82.61 / 56.04 |
| A | 2 | 53.24 | 8.97 | 4.77 | 2.81 | 2.52 | 0.50 | 1.44 | 1.52 | 4.06 | 84.84 / 57.56 |
| A | 3 | 56.20 | 9.69 | 5.22 | 3.00 | 2.60 | 0.37 | 2.08 | 1.94 | 4.32 | 87.69 / 59.50 |
| A | 4 | 59.19 | 10.41 | 5.67 | 3.11 | 2.69 | 0.52 | 1.82 | 1.89 | 4.79 | 90.46 / 61.39 |
| A | 5 | 61.66 | 11.23 | 6.20 | 3.18 | 2.75 | 0.45 | 1.52 | 1.64 | 5.44 | 92.86 / 63.03 |
| A | 6 | 67.22 | 12.77 | 7.29 | 3.40 | 2.89 | 1.42 | 2.15 | 2.78 | 6.00 | 96.93 / 65.81 |
| A | 7 | 56.97 | 8.78 | 4.14 | 2.61 | 2.80 | −2.38 | −3.06 | −3.84 | 5.92 | 91.31 / 61.97 |
| A | 8 | 48.02 | 4.62 | 1.09 | 2.16 | 2.69 | −2.54 | −4.15 | −4.93 | 3.38 | 84.08 / 57.04 |
| A | 9 | 62.54 | 8.99 | 4.53 | 3.37 | 2.88 | 3.71 | 4.70 | 6.07 | 1.70 | 92.98 / 63.11 |
| A | 10 | 63.84 | 9.74 | 4.85 | 2.98 | 2.94 | 0.32 | 1.49 | 1.26 | 4.26 | 94.83 / 64.37 |
| B | 1 | 50.24 | 8.30 | 4.31 | 2.58 | 2.45 | 0.93 | −0.52 | 0.36 | 4.14 | 82.67 / 56.08 |
| B | 2 | 54.11 | 9.22 | 4.96 | 2.91 | 2.53 | 0.69 | 1.71 | 1.90 | 4.08 | 85.45 / 57.98 |
| B | 3 | 58.50 | 10.43 | 5.78 | 3.23 | 2.63 | 0.70 | 2.66 | 2.70 | 4.52 | 89.41 / 60.68 |
| B | 4 | 63.38 | 11.81 | 6.70 | 3.50 | 2.76 | 0.95 | 2.69 | 2.99 | 5.30 | 93.79 / 63.67 |
| B | 5 | 68.02 | 13.44 | 7.80 | 3.72 | 2.87 | 0.93 | 2.59 | 2.99 | 6.41 | 98.17 / 66.66 |
| B | 6 | 75.56 | 15.78 | 9.44 | 4.04 | 3.05 | 1.88 | 3.22 | 4.15 | 7.51 | 104.26 / 70.81 |
| B | 7 | 63.74 | 11.08 | 5.69 | 3.05 | 2.95 | −2.75 | −3.16 | −3.97 | 7.54 | 98.44 / 66.84 |
| B | 8 | 53.45 | 6.34 | 2.20 | 2.47 | 2.83 | −2.91 | −4.60 | −5.37 | 4.70 | 90.58 / 61.48 |
| B | 9 | 71.58 | 12.08 | 6.69 | 4.01 | 3.07 | 4.57 | 5.82 | 7.73 | 3.10 | 101.91 / 69.21 |
| B | 10 | 73.43 | 13.12 | 7.17 | 3.57 | 3.15 | 0.44 | 2.05 | 1.99 | 6.24 | 104.83 / 71.20 |
| C | 1 | 50.10 | 8.22 | 4.26 | 2.57 | 2.45 | 0.89 | −0.57 | 0.30 | 4.12 | 82.57 / 56.01 |
| C | 2 | 52.61 | 8.65 | 4.52 | 2.77 | 2.51 | 0.36 | 1.25 | 1.28 | 3.93 | 84.45 / 57.29 |
| C | 3 | 54.65 | 9.01 | 4.72 | 2.89 | 2.57 | 0.16 | 1.69 | 1.48 | 4.03 | 86.61 / 58.77 |
| C | 4 | 56.40 | 9.27 | 4.83 | 2.93 | 2.64 | 0.24 | 1.25 | 1.22 | 4.26 | 88.40 / 59.99 |
| C | 5 | 57.53 | 9.62 | 5.03 | 2.92 | 2.67 | 0.15 | 0.84 | 0.85 | 4.63 | 89.64 / 60.83 |
| C | 6 | 61.67 | 10.63 | 5.74 | 3.07 | 2.79 | 1.09 | 1.41 | 1.90 | 4.86 | 92.42 / 62.73 |
| C | 7 | 51.66 | 6.84 | 2.77 | 2.31 | 2.69 | −2.32 | −3.24 | −4.05 | 4.65 | 86.48 / 58.68 |
| C | 8 | 43.16 | 3.05 | 0.01 | 1.90 | 2.58 | −2.39 | −4.09 | −4.89 | 2.28 | 79.32 / 53.79 |
| C | 9 | 55.70 | 6.64 | 2.86 | 3.00 | 2.74 | 3.23 | 3.95 | 5.07 | 0.50 | 86.75 / 58.86 |
| C | 10 | 56.75 | 7.24 | 3.10 | 2.78 | 2.78 | 0.27 | 1.15 | 0.97 | 2.65 | 88.17 / 59.83 |
| D | 1 | 50.26 | 8.28 | 4.30 | 2.59 | 2.45 | 0.93 | −0.53 | 0.37 | 4.13 | 82.68 / 56.08 |
| D | 2 | 54.30 | 9.18 | 4.93 | 2.94 | 2.53 | 0.76 | 1.68 | 1.95 | 4.02 | 85.53 / 58.03 |
| D | 3 | 58.50 | 10.20 | 5.60 | 3.24 | 2.63 | 0.68 | 2.50 | 2.59 | 4.40 | 89.32 / 60.62 |
| D | 4 | 62.93 | 11.29 | 6.30 | 3.47 | 2.74 | 0.88 | 2.36 | 2.70 | 5.04 | 93.28 / 63.32 |
| D | 5 | 66.72 | 12.46 | 7.06 | 3.62 | 2.83 | 0.76 | 2.07 | 2.47 | 5.91 | 96.90 / 65.79 |
| D | 6 | 73.81 | 14.43 | 8.44 | 3.92 | 3.01 | 1.81 | 2.75 | 3.74 | 6.71 | 102.38 / 69.53 |
| D | 7 | 62.58 | 10.12 | 5.01 | 3.00 | 2.91 | −2.62 | −3.07 | −3.82 | 6.78 | 96.77 / 65.70 |
| D | 8 | 52.86 | 5.71 | 1.76 | 2.46 | 2.80 | −2.78 | −4.34 | −5.09 | 4.13 | 89.31 / 60.61 |
| D | 9 | 69.60 | 10.57 | 5.58 | 3.89 | 3.02 | 4.29 | 5.27 | 7.12 | 2.27 | 99.74 / 67.73 |
| D | 10 | 71.26 | 11.47 | 5.97 | 3.30 | 3.09 | 0.40 | 1.77 | 1.62 | 5.21 | 102.12 / 69.35 |
| E | 1 | 50.08 | 8.22 | 4.25 | 2.56 | 2.45 | 0.89 | −0.58 | 0.29 | 4.12 | 82.56 / 56.00 |
| E | 2 | 52.35 | 8.66 | 4.53 | 2.72 | 2.50 | 0.30 | 1.17 | 1.15 | 4.00 | 84.25 / 57.15 |
| E | 3 | 53.92 | 8.98 | 4.70 | 2.80 | 2.56 | 0.05 | 1.51 | 1.22 | 4.13 | 86.04 / 58.38 |
| E | 4 | 55.33 | 9.27 | 4.84 | 2.81 | 2.62 | 0.16 | 1.07 | 0.97 | 4.38 | 87.47 / 59.35 |
| E | 5 | 56.38 | 9.69 | 5.10 | 2.80 | 2.65 | 0.13 | 0.74 | 0.70 | 4.77 | 88.49 / 60.05 |
| E | 6 | 60.39 | 10.80 | 5.89 | 2.94 | 2.76 | 1.06 | 1.33 | 1.75 | 5.08 | 91.06 / 61.80 |
| E | 7 | 51.07 | 7.18 | 3.05 | 2.22 | 2.67 | −2.16 | −3.05 | −3.86 | 4.85 | 85.39 / 57.94 |
| E | 8 | 43.04 | 3.59 | 0.44 | 1.82 | 2.57 | −2.28 | −3.87 | −4.71 | 2.63 | 78.50 / 53.23 |
| E | 9 | 54.83 | 7.16 | 3.27 | 2.89 | 2.72 | 3.04 | 3.81 | 4.80 | 1.04 | 85.53 / 58.03 |
| E | 10 | 55.81 | 7.76 | 3.52 | 2.76 | 2.76 | 0.26 | 1.08 | 0.91 | 3.10 | 86.86 / 58.94 |

| ID | P5 / P10 revenue versus research | P10 group margin | Terminal `R` | Terminal NOPAT / net investment / FCFE | Explicit PV / terminal PV |
|---|---:|---:|---:|---:|---:|
| A | +6.3% / −1.8% | 15.26% | 11.50% | 7.59 / 1.65 / 4.47 | 27.85 / 25.16 |
| B | +4.6% / −9.3% | 17.87% | 11.50% | 10.22 / 2.22 / 6.64 | 32.74 / 37.41 |
| C | +6.5% / +1.3% | 12.76% | 9.60% | 5.64 / 1.47 / 2.74 | 23.59 / 15.45 |
| D | +4.2% / −7.5% | 16.10% | 11.50% | 8.94 / 1.94 / 5.51 | 30.19 / 31.05 |
| E | +15.1% / +7.3% | 13.90% | 10.90% | 6.04 / 1.39 / 3.20 | 24.71 / 18.03 |

**F — Funding Restructuring.** The industrial transfer bid remains a judgment based on buyer cash flows of $0.40 billion, $1.15 billion and $1.65 billion, followed by $1.80 billion growing at 1%. The corrected waterfall uses the higher recovery from an industrial transfer and finance runoff. The minority reserve uses book value as a proxy because subsidiary-level sale proceeds and payout rights are unavailable. [Deere FY26 Form 10-K, supplemental balance sheets and Notes 12, 18 and 29](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm)

| Recovery item | $bn |
|---|---:|
| Industrial transfer bid | 18.474 |
| Finance asset proceeds and cash before trust payout | 50.824 |
| Equipment Operations cash after Orchard AI | 5.082 |
| General financing claims | −55.714 |
| Secured trust payout on $5.514bn face, capped by collateral | −5.254 |
| Finance operating claims after secured interest reclassification | −3.321 |
| Retained equipment claims and sale costs | −3.700 |
| Minority reserve | −0.007 |
| Transfer recovery before floor | 6.383 |
| Liquidation gross proceeds / unfloored common recovery | 67.360 / −11.549 |
| Liquidation common recovery after floor | 0.000 |
| PV of selected common recovery, discounted two years | 5.314 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome or finding |
|---|---|---|---|
| Aged fleets replace together as farm margins recover | Replacement demand was permanently lost | Deere sees improving North American large-ag demand. Purdue/CME’s capital-investment index fell from 55 to 48, supporting delay. [Deere Q4 outlook](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm) · [Purdue/CME November survey](https://ag.purdue.edu/commercialag/ageconomybarometer/farmer-sentiment-rises-in-november-despite-growing-policy-concerns/) | A |
| Growers pay repeatedly for labor savings and fewer inputs | Technology mainly differentiates the machine sale | Deere already bills for use. AGCO’s retail retrofit establishes a competing route. [Deere See & Spray License, p. 2](https://www.deere.com/assets/pdfs/common/privacy-and-data/see-and-spray-license-contract.pdf) · [AGCO December 1 OutRun release](https://news.agcocorp.com/2026-12-01-PTx-Trimble-OutRun-Autonomy-Now-Runs-at-Night) | B |
| Roads, site work and rental fleets sustain construction demand | Construction follows ordinary replacement | Caterpillar attributes its increase to end users, including rental fleet loading. [Caterpillar Q3 FY26 call, pp. 11–13](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf) | D |
| E15 adoption improves crop income, collateral and equipment demand | Grain demand follows its ordinary path | Both chambers passed year-round national authorization for voluntary sales. Retail uptake and the resulting farm-margin lift are unresolved. [Senator Fischer, December 18, bill status](https://www.fischer.senate.gov/newsroom/press-releases/fischer-delivers-year-round-e15-bill-heads-to-presidents-desk-to-be-signed-into-law/) | F8, conditions A |
| Open data grows Deere’s addressable software market | Mixed fleets chiefly erode retention | Agrirouter already supports exchange. Paid adoption on competing fleets remains unmeasured. [Agrirouter, January 27, supported transfers](https://agrirouter.com/en/news/2026-01-27-john-deere-operations-center-agrirouter) | F8, conditions B |
| Mixed-fleet controls and repair access reduce replacement and parts attachment | Deere’s installed fleet protects fitted aftermarket sales | Live agronomic data transfer and the proposed repair remedy open two routes to partial switching. [Agrirouter, integration](https://agrirouter.com/en/news/2026-01-27-john-deere-operations-center-agrirouter) · [FTC proposed order, Sections II and IX](https://www.ftc.gov/system/files/ftc_gov/pdf/Deere-JointMotion-StipOrd.pdf) | C |
| Overhaul and retrofits extend machine life through a recovery | Normal replacement intervals return | AGCO expanded supported tractors and use cases. The available track record measures use rather than replacement intervals. [AGCO OutRun, compatibility and use](https://news.agcocorp.com/2026-12-01-PTx-Trimble-OutRun-Autonomy-Now-Runs-at-Night) | E |
| Falling resale values, credit losses and funding withdrawals reinforce one another | Wholesale and secured markets remain open | The maturity schedule makes simultaneous stress consequential. Committed lines and stable ratings mitigate it. [Deere FY26 Form 10-K, Notes 17 and 19](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) · [JD Capital FY26 Form 10-K, Liquidity](https://www.sec.gov/Archives/edgar/data/27673/000110465926138290/jdcc-20261101x10k.htm) | F |
| Labor disruption and tariffs compound the first recovery’s production constraints | Factory costs and shipments adjust smoothly | Union members rejected the extension. Deere disclosed the expiry, continuity planning and tariff headwind. [UAW Region 4, October newsletter, p. 2](https://region4.uaw.org/system/files/2026-10/2026octobernewsletter.pdf) · [Deere FY26 Form 10-K, Items 1A and 7](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | F13, conditions A–E |

## Findings

Effects use the printed per-share values at each successive correction. Four decimals show the two waterfall corrections that each move the weighted result by less than a cent.

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The cash bridge omitted the $251m net Orchard AI purchase that closed November 19. [Deere FY26 Form 10-K, Note 29](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | Confirmed | −$0.9239 |
| F2 | Calculation error | Full fiscal years after P1 repeated the FY28 leading stub and omitted later succeeding stubs. [Deere FY26 Form 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | Confirmed | −$0.2459 |
| F3 | Calculation error | PowerShell evaluated `[double].982` as null and used zero in the capacity formula. Set the threshold to 0.982 and recalibrate the FY27 variable cost. [Original model script](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/workings/02-model-dcf.ps1) | Confirmed | −$0.7258 |
| F4 | Calculation error | Move $11m of accrued securitization interest from ordinary claims to the collateral-capped trust. [Deere FY26 Form 10-K, Notes 12 and 18](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | Confirmed | +$0.0003 |
| F5 | Calculation error | Consolidated recovery omitted external subsidiary equity. The filed $7m carrying value supplies the recovery proxy. [Deere FY26 Form 10-K, supplemental balance sheets](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | Partly confirmed | −$0.0002 |
| F6 | Assumption | Data exchange and repair access weaken barriers. Full loss of installed-fleet economics is still a plausible separate outcome. [Agrirouter, integration](https://agrirouter.com/en/news/2026-01-27-john-deere-operations-center-agrirouter) · [FTC order, Sections II and IX](https://www.ftc.gov/system/files/ftc_gov/pdf/Deere-JointMotion-StipOrd.pdf) | Partly confirmed | — |
| F7 | Assumption | Weak purchase intent and new retrofit offerings establish deferral options. Evidence on paid renewals and permanent fleet-life extension remains insufficient to move the probabilities. [Purdue/CME November survey](https://ag.purdue.edu/commercialag/ageconomybarometer/farmer-sentiment-rises-in-november-despite-growing-policy-concerns/) · [AGCO OutRun release](https://news.agcocorp.com/2026-12-01-PTx-Trimble-OutRun-Autonomy-Now-Runs-at-Night) | Partly confirmed | — |
| F8 | Assumption | E15 and cross-brand sales have plausible upside channels. The evidence establishes access, with no measured revenue at standalone outcome scale. [Senator Fischer, December 18](https://www.fischer.senate.gov/newsroom/press-releases/fischer-delivers-year-round-e15-bill-heads-to-presidents-desk-to-be-signed-into-law/) · [Agrirouter, integration](https://agrirouter.com/en/news/2026-01-27-john-deere-operations-center-agrirouter) | Partly confirmed | — |
| F9 | Assumption | The contention that higher default odds or lower incremental returns are required did not survive the liquidity, covenant and FY23 return checks. [JD Capital FY26 Form 10-K, Liquidity](https://www.sec.gov/Archives/edgar/data/27673/000110465926138290/jdcc-20261101x10k.htm) · [Deere FY23 Form 10-K, financial statements and segments](https://www.sec.gov/Archives/edgar/data/315189/000155837023019812/de-20231029x10k.htm) | Rejected | — |
| F10 | Assumption | The alleged P1 guidance and P5/P10 sizing mismatches do not require further revision after the accounting bridge and period alignment. [Deere FY26 Q4 outlook](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm) | Rejected | — |
| F11 | Outside discrepancy | Penmark’s transparent earnings-multiple summary supports a recovery case. Its $850 bull case requires peak-like margins, lower yields and tariff relief without sufficient evidence for their joint persistence. [Penmark December 13, Valuation and Odds](https://penmarkresearch.com/reports/de-initiation-2026-12-13) | Rejected | — |
| F12 | Outside discrepancy | GuruFocus’s automated $91.71 cash-flow result lacks enough financing detail to reproduce. Its $515.82 earnings case assumes 17.5% annual growth through year ten. [GuruFocus December 15, both DCF sections](https://www.gurufocus.com/news/9256833/de-dcf-analysis-intrinsic-value-516-vs-price-626) | Rejected | — |
| F13 | Outside discrepancy | The filed expiry and union vote substantiate Penmark’s labor concern. The research summary does not establish the cost of a stoppage. [Penmark, Bear Case](https://penmarkresearch.com/reports/de-initiation-2026-12-13) · [UAW Region 4, October newsletter, p. 2](https://region4.uaw.org/system/files/2026-10/2026octobernewsletter.pdf) · [Deere FY26 Form 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | Partly confirmed | — |
| F14 | Assumption | No additional near-term payment is established by the December legal developments. The private repair agreement tied escrow funding to preliminary approval in FY26, and the Gator EPA notice specified no proposed federal penalty. [Settlement agreement §§27–29](https://angeion-public.s3.amazonaws.com/www.deererepairsettlement.com/docs/Settlement%20Agreement%20-%20Deere.pdf) · [Court ECF 367](https://angeion-public.s3.amazonaws.com/www.deererepairsettlement.com/docs/Amended%20Preliminary%20Approval%20Order.pdf) · [Deere FY26 Form 10-K, Item 3](https://www.sec.gov/Archives/edgar/data/315189/000110465926138268/de-20261101x10k.htm) | Rejected | — |

## Workings

| Outcome | Modeled value | Independently rebuilt before corrections | Recomputed value |
|---|---:|---:|---:|
| A | 204.55 | 204.55 | 202.80 |
| B | 268.55 | 268.55 | 266.16 |
| C | 152.81 | 152.81 | 151.14 |
| D | 235.23 | 235.23 | 233.25 |
| E | 167.00 | 167.00 | 164.84 |
| F | 20.41 | 20.41 | 19.65 |

## Consensus diagnostic

MarketScreener publishes FY27–29 equipment net sales of $43.976 billion, $48.120 billion and $53.044 billion, and common income of $5.131 billion, $6.717 billion and $8.421 billion. I used its FY27 and FY28 quarterly forecasts to rebase the leading stubs, and estimated the FY29 leading quarter at the FY28 seasonal share. Its net sales line matches the filed equipment sales definition. The consolidated revenue proxy therefore adds Deere’s actual FY26 $6.412 billion non-equipment revenue gap and the corresponding Q1 difference for the stubs. A standalone consolidated forward consensus was unavailable. EPS is rebased common income divided by 270.415382 million shares. The weighted model row is conditional on the 99% going-concern weight because the workout contains recoveries in place of an annual income statement. [MarketScreener, annual and quarterly projected income statements](https://www.marketscreener.com/quote/stock/DEERE-COMPANY-12279/finances/) · [Deere FY26 annual release, consolidated and equipment revenue](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm) · [Deere FY26 Q1 release, statements of income](https://www.sec.gov/Archives/edgar/data/315189/000110465926017239/de-20260219xex99d1.htm)

| Period | Series | Revenue, $bn | Net income, $bn | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, consolidated sales proxy | 50.99 | 5.23 | 19.33 |
| 1 | Weighted going concerns | 50.18 | 4.29 | 15.87 |
| 1 | Fleet Renewal | 50.16 | 4.29 | 15.88 |
| 2 | Consensus, consolidated sales proxy | 55.32 | 6.87 | 25.42 |
| 2 | Weighted going concerns | 53.39 | 4.78 | 17.66 |
| 2 | Fleet Renewal | 53.24 | 4.77 | 17.63 |

P1 has a modest revenue difference and a larger earnings difference, partly from the normalization of corporate interest and non-service pension benefits. The P2 gap widens because consensus has faster equipment sales growth and stronger earnings conversion. Fleet Renewal carries a gradual recovery while manufacturing and finance costs continue to rise. The estimates diagnose that disagreement. Scenario inputs and probabilities come from the operating evidence.

## Sensitivities

The peak-ratio test starts in P6 for A–E and holds that period’s margin, capex, depreciation and working-capital ratios. F already stops new financing and has no operating margin to hold.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | 232.99 | 179.99 | 168.71 | 251.43 |
| B | 310.05 | 233.18 | 216.61 | 312.24 |
| C | 168.97 | 137.16 | 124.50 | 201.94 |
| D | 270.04 | 205.53 | 189.50 | 283.12 |
| E | 187.02 | 147.97 | 140.52 | 210.05 |
| F | 28.32 | 12.97 | 19.65 | 19.65 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | 204.55 → 203.62 |
| F1 | B | 0.20 → 0.20 | 268.55 → 267.63 |
| F1 | C | 0.15 → 0.15 | 152.81 → 151.89 |
| F1 | D | 0.10 → 0.10 | 235.23 → 234.31 |
| F1 | E | 0.04 → 0.04 | 167.00 → 166.07 |
| F1 | F | 0.01 → 0.01 | 20.41 → 19.64 |
| F2 | A | 0.50 → 0.50 | 203.62 → 203.39 |
| F2 | B | 0.20 → 0.20 | 267.63 → 267.30 |
| F2 | C | 0.15 → 0.15 | 151.89 → 151.72 |
| F2 | D | 0.10 → 0.10 | 234.31 → 234.02 |
| F2 | E | 0.04 → 0.04 | 166.07 → 165.81 |
| F3 | A | 0.50 → 0.50 | 203.39 → 202.80 |
| F3 | B | 0.20 → 0.20 | 267.30 → 266.16 |
| F3 | C | 0.15 → 0.15 | 151.72 → 151.14 |
| F3 | D | 0.10 → 0.10 | 234.02 → 233.25 |
| F3 | E | 0.04 → 0.04 | 165.81 → 164.84 |
| F4 | F | 0.01 → 0.01 | 19.64 → 19.67 |
| F5 | F | 0.01 → 0.01 | 19.67 → 19.65 |

**Weighted fair value is $207.42 per share.** The printed probabilities sum to 1.00 and the printed values weight to $207.4181 before rounding. The change log, outcome table and JSON reconcile. [PowerShell reconciliation](C:/Users/Dylan/projects/company-reports/DE/DE-20261220T034641Z-d755/workings/03-refute-reconcile.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Fleet Renewal | 0.50 | 202.80 |
| B | Paid Precision | 0.20 | 266.16 |
| C | Open Ecosystems | 0.15 | 151.14 |
| D | Infrastructure Buildout | 0.10 | 233.25 |
| E | Longer Fleet Life | 0.04 | 164.84 |
| F | Funding Restructuring | 0.01 | 19.65 |

```json
[
  {"name": "Fleet Renewal", "probability": 0.50, "fair_value": 202.80},
  {"name": "Paid Precision", "probability": 0.20, "fair_value": 266.16},
  {"name": "Open Ecosystems", "probability": 0.15, "fair_value": 151.14},
  {"name": "Infrastructure Buildout", "probability": 0.10, "fair_value": 233.25},
  {"name": "Longer Fleet Life", "probability": 0.04, "fair_value": 164.84},
  {"name": "Funding Restructuring", "probability": 0.01, "fair_value": 19.65}
]
```