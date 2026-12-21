# MercadoLibre refutation

The corrected probability-weighted fair value is **$2,142.55 per Nasdaq common share** as of **December 16, 2026**, down **$138.81** from the model’s $2,281.36. Rolling terminal debt forward reduced the published weighted value by **$137.09**. Reconstructing advertising revenue from issuer disclosures reduced it by another **$1.72**. I retained the five operating paths and their probabilities.

## Findings

I wrote the six 2036 stories before searching for evidence. I then rebuilt the original model from its driver inputs and the filings before opening analyst forecasts or targets. The rebuild reproduced all five published values to the cent. It also reproduced the September balance sheet, the December cash bridge and the owner cash flows for all 40 going-concern periods. [Stories recorded before research](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-futures-before-search.md) · [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-rebuild.ps1)

### Starting figures, timing and operating economics

The rate adds to **9.46%** as specified, using the **4.84%** December 15 nominal Treasury observation and the **4.62%** December 1 adjusted-payout premium. The share count is **50,696,914**, calculated from the November 4 outstanding count of 50,696,802 plus 112 incremental diluted shares in Q3. The September filing supports **$57.254 billion** of assets, **$49.054 billion** of liabilities and **$8.200 billion** of equity. Matching **$7.283 billion** of dedicated funding against operating credit assets leaves **$5.907 billion** of corporate financing debt. Operating invested capital is **$8.607 billion** and `L` is **68.6301847…%**. The bridge adds **$0.215 billion** of owner cash to the September excess-asset estimate, giving **$5.715 billion** at December 16. The local cash buffer and interim cash movement remain estimates. The filing establishes the cash pools and restrictions more precisely than it establishes the cash available for immediate distribution. [U.S. Treasury, December 2026 par yield curve, December 15 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?data=daily_treasury_yield_curve&page=20) · [Federal Reserve Bank of St. Louis, DGS10, December 16 release](https://alfred.stlouisfed.org/series?seid=DGS10) · [Damodaran, NYU Stern, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [MercadoLibre Q3 2026 Form 10-Q, cover, financial statements, EPS and debt notes](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)

P1 ends December 16, 2027. The forecast uses the final 15 days of Q4 2026 and the following fiscal year through December 16, with seasonal weights for commerce and acquiring. The independently rebuilt Q4 estimate is **$12.341 billion** of revenue and **$0.889 billion** of EBIT, versus Q3 actuals of **$10.750 billion** and **$0.676 billion**. The estimated **14.8%** sequential sales increase is below Q4 2025’s **18.2%**. P1 revenue of **$51.51–$53.51 billion** incorporates the holiday lift and slower annual growth than the reported **45%** Q3 comparison. P1 operating margins of **6.11%–6.69%** reflect continuing shipping and credit investment against the reported Q3 margin of **6.3%**. I found qualitative investment guidance and no numerical Q4 or FY2027 sales or margin target in the Q3 release. The issuer’s filings and announcements checked through the valuation date contained no later operating results that superseded Q3. [MercadoLibre Q3 2026 shareholder letter, operating discussion and KPI tables](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) · [MercadoLibre Q4 2025 shareholder letter, financial tables](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000003/meli-20260224xex991.htm) · [MercadoLibre IR, Results and SEC Filings](https://investor.mercadolibre.com/sec-filings)

| ID | P5 corrected / research revenue | P10 corrected / research revenue | P5–P10 incremental EBIT margin |
|---|---:|---:|---:|
| A | 88.94 / 75.00 | 136.13 / 125.00 | 26.4% |
| B | 100.47 / 89.00 | 165.91 / 158.00 | 24.6% |
| C | 71.74 / 63.00 | 90.75 / 87.00 | 23.9% |
| D | 74.37 / 68.00 | 112.34 / 108.00 | 26.6% |

All size checks passed the 25% rule. The incremental margins are demanding. They include recovery from credit provisions and freight pressure, plus higher utilization of existing capacity. That makes them larger than the stand-alone return on new sales. C has weaker pricing and less parcel productivity, and its ending group margin is about **10.8%**. D’s retained book has lower lending yields and losses, and its higher group margin comes with lower absolute EBIT than A or B. The original P5 freeze tested only the back half of this recovery. I also froze operating margin, D&A, capex and working-capital ratios at the pre-forecast FY2026 level. That earlier stress has a substantially larger effect. [MercadoLibre Q3 2026 Form 10-Q, income statement, credit losses and capex](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) · [MercadoLibre Q3 2026 shareholder letter, freight and credit-vintage discussion](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm)

### Outcomes, moats and omitted possibilities

A and B both benefit from commerce growth. B requires a separate funding mechanism that achieves primary-account economics at scale. Argentina’s banking approval advances that possibility, while deposits at scale and loan economics still have to follow. C is driven by loss of customer access or pricing power. D is driven by a solvent retreat from lending while commerce retains its position. A combination of weaker commerce and tighter credit can occur within C, with E taking precedence if creditors exhaust the group’s available liquidity and residual assets. The common demand and loss stress remains inside A–D. I found evidence for the mechanisms on both sides of the probability judgments and insufficient evidence for a specific reallocation. [MercadoLibre, Argentina digital banking announcement](https://news.mercadolibre.com/mercado-pago-banco-digital-en-argentina-2026) · [MercadoLibre Q3 2026 Form 10-Q, Notes 4 and 10–11](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) · [MercadoLibre revolving credit agreement, §5.13 and Article VI](https://www.sec.gov/Archives/edgar/data/1099590/000199937124012775/ex10-01.htm)

Buyer and seller liquidity (**M1**) is supported by frequency and retention, although the improvement followed a richer shipping offer. Parcel density (**M2**) is supported by a **5%** year-over-year reduction in Brazilian FX-neutral shipment cost. Shopee has reported strong Brazilian growth and is expanding fulfillment. Its disclosures do not establish comparable unsubsidized local lane costs or coverage. Merchant transaction histories (**M3**) have their strongest application in integrated merchant underwriting and collections. The wider consumer and card portfolios give little basis for treating M3 as a group-wide terminal barrier. I retained **12.00%** `R` in A/B, conditional on M1 and M2 carrying commerce, and **9.46%** in C/D. Walmart’s published **15.1%** ROI adds back rent and D&A and uses a grossed-up capital base. A simplified after-tax check gives **12.42%**, using $29.825 billion operating income, a 24.4% tax rate, and $272.746 billion of average assets less $60.864 billion of payables and $30.266 billion of accrued liabilities. Its scope still differs from MELI’s incremental return. The check puts the 12% judgment on a more comparable scale. [MercadoLibre Q3 2026 shareholder letter, pp. 1–4](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) · [Sea Q3 2026 results, Shopee performance and logistics](https://cdn.sea.com/investor/3Q2026/VZJl6wXWX76O8otphvf6/2026.11.10%20Sea%20Third%20Quarter%202026%20Results%20Deck.pdf#page=9) · [Walmart FY2026 Form 10-K, Item 7 ROI reconciliation and income tax note](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm)

Google’s December 10 checkout rollout gives the loss-of-discovery story a concrete route. Eligible merchants retain the customer relationship and can complete orders on Google surfaces. General YouTube Ads rollout was in the U.S. The Brazilian Chamber approved **PL 4675/2025** on December 3, and the Senate docket recorded amendments on December 16. The bill allows targeted interoperability and data-access obligations after designation and a separate decision on remedies. These are developments to track within C, where buyers or sellers gain effective access to alternative channels. The current record establishes neither application to MELI nor a specific change to its Brazilian terms. [Google, December 10, 2026 UCP rollout, merchant terms and geography](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/) · [Brazilian Chamber, December 3 vote](https://www.camara.leg.br/noticias/1325823-camara-conclui-votacao-do-projeto-que-regulamenta-concorrencia-de-mercados-digitais) · [Federal Senate, PL 4675/2025 docket](https://www25.senado.leg.br/web/atividade/materias/-/materia/176925) · [House text, Article 47-E, interoperability provisions](https://legis.senado.leg.br/sdleg-getter/documento?disposition=inline&dm=10392187&mime=application%2Fpdf#page=15)

### Outside views

I ranked issuer filings and regulator records first for facts, original dated sell-side research second, original position-holder research third, consensus aggregators fourth, and automated valuation screens last. All sources were retrieved December 16, 2026. The comparisons below use the corrected model.

- **BTG Pactual, original sell-side research.** Its November 5 report addresses MELI34 and carries a target last updated August 11. The **R$115 per BDR** target translates to **$2,392.05 per Nasdaq share** using Banco B3’s **120 BDRs per share** and the December 16 closing PTAX sell rate of **R$5.7691 per USD**. That aligns the instrument and currency. The public report leaves the target horizon, discounting and cash-flow bridge unidentified, so the target cannot be put on the model’s December 16 present-value basis. Its roughly **2.9%** Q3 ads-to-GMV estimate did lead to a correction through the issuer’s own figures. [BTG Pactual, November 5 Q3 review, pp. 1 and 3](https://content.btgpactual.com/research/files/file/pt-BR/2026-11-05T140233.234_MercadoLibre__MELI34____Resultados_do_3T26.pdf#page=1) · [Banco B3, MELI34 program, Annex I §II](https://finservices.b3.com.br/documents/823983/1006460/Programa_BRMELIBDR006.pdf/06a16707-6545-c5a2-cc33-c5f5c7e2e79d?download=true&objectDefinitionExternalReferenceCode=805594e2-a093-3426-1ba6-2854f57b04a1&objectEntryExternalReferenceCode=13f99e64-8529-29fd-6e0f-fbca8f4011d7&t=1717764467345&version=1.0#page=15) · [Banco Central do Brasil, December 16 closing PTAX](https://ptax.bcb.gov.br/ptax_internet/consultarUltimaCotacaoDolar.do)
- **BTG’s pharmacy prospect.** Brazil’s Law 15.357 permits licensed pharmacies to contract with digital platforms for logistics and delivery under sanitary rules. Anvisa revoked a specific preventive measure against MELI and opened rulemaking, while explaining that the revocation does not authorize sales automatically. This adds a concrete commerce and logistics prospect to A/B. Revenues depend on the implementing rules, licensed pharmacy contracts and disclosed activity. The opportunity is open to other platforms and the public record provides no contract economics for a forecast increment. [BTG Pactual, May 6 pharmacy research synopsis](https://content.btgpactual.com/research/ativo/MELI34) · [Brazil Law 15.357/2026, pharmacy contracting provision](https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2026/lei/l15357.htm) · [Anvisa, August 10 revocations](https://www.gov.br/anvisa/pt-br/assuntos/noticias-anvisa/2026/sobre-revogacoes-de-resolucoes-e-medidas-preventivas-para-plataformas-digitais) · [Anvisa, August 19 rulemaking](https://www.gov.br/anvisa/pt-br/assuntos/noticias-anvisa/2026/anvisa-abre-processo-para-regular-logistica-e-entrega-de-medicamentos-em-plataformas-de-comercio-eletronico-e-canais-digitais)
- **Hayden Capital, original position-holder research.** Its chart estimates **$37.3 billion** of undiscounted 2026–30 FCF excluding customer float, against enterprise value. Its near-overlap with the four years ending December 16, 2030 highlights a cash-flow discrepancy. A generates **$8.71 billion** of undiscounted P1–P4 owner cash, with net loan investment, matched funding and corporate borrowing modeled explicitly. Hayden does not publish a full bridge for those items or a per-share DCF. Its expectation that fulfillment utilization restores earnings is already an operating mechanism in A/B. The cash-flow comparison supplies no basis for replacing the owner cash schedule. [Hayden Capital Q3 2026 letter, cumulative FCF chart and MELI discussion, pp. 3–4 and 19–20](https://content.haydencapital.com/Hayden-Capital-Quarterly-Letter-2026-Q3.pdf#page=4)
- **MarketScreener and Stock Analysis, aggregators.** MarketScreener’s 2025 **$10.773 billion** FCF equals GAAP cash from operations of **$12.116 billion** less **$1.343 billion** of property, equipment and intangible investment. MELI’s adjusted FCF was **$1.481 billion** after its disclosed adjustments for customer-fund assets, lending and fintech funding. MarketScreener also shows **$4.587 billion net cash** for FY2025, while the issuer’s definition gives **$4.682 billion net debt** for that date and **$8.028 billion net debt** in September 2026. The operating asset offsets in this valuation are separately identified from those vendor and issuer net-debt measures. The vendor’s **$14.473 billion** FY2023 sales figure is the original presentation. MELI’s FY2025 filing recast FY2023 sales to **$15.107 billion**, which the research uses. [MarketScreener, Financials, balance sheet and cash-flow tables](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) · [MercadoLibre FY2025 Form 10-K, Item 7 adjusted FCF and Note 2 recast](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) · [MercadoLibre Q3 2026 Form 10-Q, net-debt reconciliation](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)
- **GLS Equity, automated valuation screen.** Its December 8 fact sheet shows a **$409.31** DCF and a **$1,793.52** average of eight models for the U.S. share. The composite includes an operating-cash-flow capitalization method. The fact sheet does not disclose enough about the single DCF’s forecast horizon, discount rate or treatment of credit and customer balances to align it with the owner cash flow calculation. [GLS Equity, December 8 stock fact sheet, “Nine valuation models for MELI”](https://glsequity.com/stocks/meli/)

**Consensus basis.** MarketScreener’s FY2026–28 sales estimates are **$41.815 / $53.729 / $66.405 billion**, and net income estimates are **$1.860 / $2.617 / $3.629 billion**. For each model period I added 15/92 of the prior December quarter and removed 15/92 of the ending December quarter. I used the vendor’s published Q4 2026 and Q4 2027 estimates. For Q4 2028 I used the vendor’s FY2027 Q4 shares of annual sales and net income, since its accessible quarterly table ends in 2027. The annual and quarterly aggregations differ slightly, so the annual forecast is the total and the quarterly data serve as the timing adjustment. I calculated EPS from the rebased net income using **50,696,914 shares**. MarketScreener’s separate EPS series and Stock Analysis’s explicitly adjusted EPS series have distinct aggregation or earnings bases. Share count contributes **$0** to the net income gap. The amount of forecast interest income on excess assets and other normalization differences is unavailable. The filing’s **$112 million** of nine-month 2026 below-operating interest income and other financial gains is historical and combines several items. Accordingly, the scale effect is measurable, and the rest remains a combined basis and margin difference. [MarketScreener, annual and quarterly projected income statement and forecast ratios](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) · [Stock Analysis, forecast methodology and adjusted EPS note](https://stockanalysis.com/stocks/meli/forecast/) · [MercadoLibre Q3 2026 Form 10-Q, income statement and EPS note](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)

## Corrections

**F1 — Terminal interest.** The original formula charged interest on P10 closing debt in P11, which reproduced the first terminal year. It then grew the resulting owner cash at `g`, even though the prescribed new corporate borrowing changes opening debt in every subsequent year. If first terminal-year borrowing is `B₁`, the portion of opening debt consistent with growth at `g` is `B₁/g`. The difference between that amount and P10 closing debt carries a constant after-tax interest effect. I valued that constant effect at `r` and the growing component at `r − g`.

\[
k=(B_1/g-D_{10})\,i(1-t), \qquad
TV=\frac{\mathrm{P11\ owner\ cash}-k}{r-g}+\frac{k}{r}.
\]

For A before the advertising correction, **$3.088 billion** of terminal borrowing implies a growing debt component of **$88.237 billion**, versus **$19.322 billion** actually outstanding at P10. The difference explains a **$17.968 billion** reduction in P10 terminal value. For all four cases I checked the closed form against **625 annual debt and interest roll-forwards**. The original `L`, refinancing convention, P11 interest on opening debt, `r`, `g` and `R` are used in the corrected calculation. Terminal investment still equals `(g / R) × NOPAT`. [Independent rebuild, terminal borrowing and debt recurrence](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-rebuild.ps1)

**F2 — Pre-fade sensitivity.** P5 had already incorporated **52%** of the model’s transition in the affected driver ratios. I retained P5 as a late-recovery test and used FY2026 for the requested pre-fade sensitivity. Filed nine-month figures plus the rebuilt Q4 estimate give **6.789% EBIT margin, 2.811% D&A and 4.263% capex**. Working-capital ratios come from the December pro forma opening balance sheet. This correction affects the sensitivity only. After the terminal and advertising corrections, the P5 freezes are **$1,599.79 / $1,883.08 / $818.71 / $1,534.63** for A–D. The earlier freeze is shown in the sensitivity table. [MercadoLibre Q3 2026 Form 10-Q, income statement and cash flows](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) · [Refute sensitivities](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-sensitivities.csv)

**F3 — Starting advertising mix.** MELI reported ad penetration of **2.0%** on **$12.907 billion** of Q3 2024 GMV, then USD ad growth of **56%** in Q3 2025 and **58%** in Q3 2026. Compounding those figures gives approximately **$0.636 billion** of Q3 2026 ad revenue, or **2.79%** of its **$22.818 billion** GMV. The earlier **1.80%** allocation gave ads about **$0.411 billion**. I moved the approximately **$0.226 billion** difference out of the residual seller-fee estimate. The reported Q3 total and rebuilt Q4 total still reconcile. The scenario-specific fee declines and incremental ad assumptions carry forward from the corrected starting mix. Future fee revenue and advertising scale on different bases as first-party mix changes, so projected revenue and cash flows move slightly. The reconstructed percentage is approximate because the historical disclosures are rounded. [MercadoLibre Q3 2024 letter, p. 2 and KPI table](https://www.sec.gov/Archives/edgar/data/1099590/000109959024000039/meli-20241106xex991.htm) · [MercadoLibre Q3 2025 letter, p. 2](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000048/meli-20251029xex991.htm) · [MercadoLibre Q3 2026 letter, advertising and KPI table](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm)

### Changed annual schedules

USD billions. The P2 owner cash figures include the **$0.120 billion** legacy tax payment. Investment is shown as the change in operating working capital, net credit investment after dedicated funding, and other investment. Balance-sheet totals use unrounded figures in the calculation. [Full updated schedule tables](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-changed-annual.md)

| ID | P | Revenue | Commerce / Fintech | Ads / Seller fees | EBIT | Common NI | D&A / Capex | WC / Credit / Other investment | Borrow | Owner cash | Assets / Liabilities / Equity | Financing debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 52.88 | 29.84 / 23.03 | 3.31 / 14.56 | 3.53 | 2.05 | 1.44 / 2.24 | −0.55 / 1.59 / −0.03 | 1.23 | 1.49 | 65.38 / 61.87 / 3.51 | 7.68 |
| A | 2 | 63.31 | 35.62 / 27.69 | 4.07 / 17.39 | 4.70 | 2.80 | 1.71 / 2.54 | −0.51 / 1.54 / −0.04 | 1.25 | 2.10 | 78.60 / 74.39 / 4.21 | 8.94 |
| A | 3 | 71.54 | 39.82 / 31.71 | 4.77 / 19.31 | 4.89 | 2.87 | 1.90 / 2.61 | −0.35 / 1.46 / −0.03 | 1.22 | 2.31 | 91.17 / 86.41 / 4.76 | 10.16 |
| A | 4 | 79.34 | 43.88 / 35.46 | 5.54 / 21.13 | 5.69 | 3.37 | 2.08 / 2.80 | −0.33 / 1.45 / −0.02 | 1.25 | 2.80 | 104.00 / 98.66 / 5.33 | 11.41 |
| A | 5 | 88.94 | 49.75 / 39.19 | 6.63 / 23.86 | 8.83 | 5.50 | 2.28 / 3.23 | −0.50 / 1.56 / −0.02 | 1.36 | 4.88 | 118.45 / 112.49 / 5.96 | 12.77 |
| A | 6 | 99.96 | 56.80 / 43.16 | 7.91 / 27.17 | 11.97 | 7.63 | 2.53 / 3.63 | −0.65 / 1.70 / −0.01 | 1.48 | 6.95 | 134.20 / 127.57 / 6.63 | 14.25 |
| A | 7 | 111.00 | 64.11 / 46.90 | 9.32 / 30.58 | 14.56 | 9.36 | 2.76 / 3.93 | −0.67 / 1.70 / −0.01 | 1.51 | 8.67 | 149.88 / 142.56 / 7.32 | 15.76 |
| A | 8 | 121.32 | 71.02 / 50.29 | 10.70 / 33.81 | 17.11 | 11.08 | 2.97 / 4.15 | −0.66 / 1.54 / −0.01 | 1.41 | 10.43 | 164.40 / 156.43 / 7.97 | 17.17 |
| A | 9 | 129.86 | 76.90 / 52.96 | 11.92 / 36.56 | 19.41 | 12.63 | 3.14 / 4.25 | −0.58 / 1.16 / 0.00 | 1.15 | 12.10 | 176.22 / 167.73 / 8.49 | 18.32 |
| A | 10 | 136.13 | 81.19 / 54.94 | 12.87 / 38.58 | 21.28 | 13.89 | 3.27 / 4.24 | −0.41 / 0.90 / 0.00 | 1.00 | 13.43 | 185.38 / 176.42 / 8.95 | 19.32 |
| B | 1 | 53.51 | 30.31 / 23.20 | 3.37 / 14.77 | 3.58 | 2.09 | 1.46 / 2.33 | −0.61 / 1.59 / −0.03 | 1.25 | 1.52 | 66.11 / 62.59 / 3.52 | 7.70 |
| B | 2 | 65.42 | 36.85 / 28.57 | 4.22 / 17.94 | 4.87 | 2.91 | 1.77 / 2.72 | −0.60 / 1.75 / −0.04 | 1.41 | 2.14 | 81.59 / 77.30 / 4.29 | 9.11 |
| B | 3 | 75.94 | 41.97 / 33.97 | 5.06 / 20.25 | 5.17 | 3.04 | 2.02 / 2.88 | −0.46 / 1.79 / −0.03 | 1.47 | 2.37 | 98.07 / 93.11 / 4.96 | 10.59 |
| B | 4 | 86.93 | 47.23 / 39.70 | 6.01 / 22.56 | 6.11 | 3.63 | 2.27 / 3.19 | −0.49 / 1.85 / −0.03 | 1.55 | 2.92 | 116.40 / 110.73 / 5.67 | 12.13 |
| B | 5 | 100.47 | 54.68 / 45.80 | 7.35 / 25.93 | 9.86 | 6.16 | 2.58 / 3.78 | −0.73 / 1.81 / −0.02 | 1.55 | 5.45 | 137.89 / 131.52 / 6.38 | 13.68 |
| B | 6 | 115.83 | 63.46 / 52.37 | 8.93 / 29.94 | 13.78 | 8.82 | 2.93 / 4.33 | −0.87 / 1.91 / −0.01 | 1.66 | 8.06 | 161.79 / 154.66 / 7.14 | 15.35 |
| B | 7 | 131.23 | 72.55 / 58.68 | 10.66 / 34.03 | 17.16 | 11.10 | 3.26 / 4.76 | −0.94 / 1.70 / −0.01 | 1.54 | 10.39 | 186.22 / 178.38 / 7.84 | 16.89 |
| B | 8 | 145.73 | 81.28 / 64.46 | 12.37 / 37.96 | 20.55 | 13.39 | 3.57 / 5.10 | −0.96 / 1.45 / −0.01 | 1.38 | 12.76 | 209.19 / 200.72 / 8.47 | 18.27 |
| B | 9 | 157.82 | 88.76 / 69.06 | 13.90 / 41.33 | 23.63 | 15.48 | 3.82 / 5.28 | −0.86 / 0.96 / −0.01 | 1.06 | 15.00 | 228.13 / 219.17 / 8.96 | 19.33 |
| B | 10 | 165.91 | 93.90 / 72.01 | 15.02 / 43.63 | 25.98 | 17.08 | 3.98 / 5.24 | −0.55 / 0.44 / 0.00 | 0.79 | 16.72 | 240.80 / 231.48 / 9.32 | 20.12 |
| C | 1 | 51.51 | 28.88 / 22.63 | 3.19 / 14.10 | 3.27 | 1.88 | 1.41 / 2.07 | −0.41 / 1.34 / −0.03 | 1.08 | 1.39 | 63.80 / 60.36 / 3.44 | 7.53 |
| C | 2 | 59.47 | 33.09 / 26.38 | 3.74 / 16.17 | 4.04 | 2.36 | 1.61 / 2.24 | −0.32 / 1.14 / −0.03 | 0.97 | 1.79 | 74.42 / 70.42 / 4.00 | 8.50 |
| C | 3 | 64.24 | 34.91 / 29.33 | 4.11 / 16.95 | 3.60 | 2.01 | 1.71 / 2.12 | −0.07 / 1.16 / −0.03 | 1.01 | 1.55 | 83.86 / 79.39 / 4.46 | 9.50 |
| C | 4 | 67.47 | 35.64 / 31.83 | 4.39 / 17.17 | 3.51 | 1.91 | 1.77 / 2.07 | 0.03 / 1.05 / −0.02 | 0.94 | 1.48 | 92.41 / 87.51 / 4.89 | 10.45 |
| C | 5 | 71.74 | 37.73 / 34.01 | 4.87 / 18.10 | 5.24 | 3.07 | 1.84 / 2.30 | −0.08 / 0.91 / −0.02 | 0.88 | 2.67 | 101.50 / 96.21 / 5.30 | 11.32 |
| C | 6 | 76.33 | 40.24 / 36.09 | 5.41 / 19.25 | 6.74 | 4.08 | 1.93 / 2.45 | −0.12 / 0.87 / 0.00 | 0.87 | 3.68 | 110.80 / 105.11 / 5.69 | 12.19 |
| C | 7 | 80.22 | 42.38 / 37.84 | 5.94 / 20.20 | 7.55 | 4.61 | 1.99 / 2.49 | −0.07 / 0.82 / 0.00 | 0.86 | 4.22 | 119.52 / 113.43 / 6.08 | 13.05 |
| C | 8 | 84.07 | 44.60 / 39.48 | 6.47 / 21.20 | 8.36 | 5.14 | 2.06 / 2.58 | −0.09 / 0.79 / 0.00 | 0.83 | 4.76 | 127.81 / 121.35 / 6.47 | 13.88 |
| C | 9 | 87.64 | 46.70 / 40.94 | 6.98 / 22.16 | 9.12 | 5.64 | 2.12 / 2.64 | −0.09 / 0.72 / 0.00 | 0.78 | 5.28 | 135.20 / 128.37 / 6.82 | 14.66 |
| C | 10 | 90.75 | 48.57 / 42.18 | 7.42 / 23.03 | 9.78 | 6.07 | 2.18 / 2.68 | −0.11 / 0.64 / 0.00 | 0.71 | 5.75 | 141.37 / 134.22 / 7.15 | 15.37 |
| D | 1 | 51.89 | 29.64 / 22.25 | 3.28 / 14.46 | 3.17 | 1.81 | 1.42 / 2.19 | −0.48 / 1.00 / −0.03 | 0.86 | 1.42 | 63.35 / 60.01 / 3.34 | 7.31 |
| D | 2 | 59.50 | 35.08 / 24.42 | 3.99 / 17.12 | 3.87 | 2.25 | 1.61 / 2.39 | −0.37 / −0.33 / −0.04 | 0.03 | 2.11 | 71.37 / 67.89 / 3.48 | 7.34 |
| D | 3 | 63.40 | 39.01 / 24.39 | 4.66 / 18.91 | 4.39 | 2.61 | 1.69 / 2.33 | −0.19 / −1.01 / −0.03 | −0.40 | 2.79 | 76.70 / 73.40 / 3.29 | 6.94 |
| D | 4 | 67.36 | 42.60 / 24.76 | 5.35 / 20.49 | 5.91 | 3.68 | 1.76 / 2.39 | −0.15 / 0.21 / −0.02 | 0.46 | 3.47 | 84.63 / 81.13 / 3.50 | 7.40 |
| D | 5 | 74.37 | 47.89 / 26.48 | 6.32 / 22.93 | 8.54 | 5.49 | 1.91 / 2.74 | −0.32 / 0.84 / −0.02 | 0.91 | 5.07 | 95.10 / 91.18 / 3.92 | 8.31 |
| D | 6 | 83.03 | 54.22 / 28.80 | 7.47 / 25.89 | 11.08 | 7.22 | 2.10 / 3.06 | −0.44 / 1.13 / −0.01 | 1.13 | 6.71 | 106.86 / 102.42 / 4.44 | 9.44 |
| D | 7 | 91.92 | 60.80 / 31.12 | 8.74 / 28.93 | 13.22 | 8.67 | 2.28 / 3.31 | −0.50 / 1.32 / −0.01 | 1.26 | 8.09 | 118.97 / 113.96 / 5.01 | 10.70 |
| D | 8 | 100.32 | 67.07 / 33.26 | 9.99 / 31.83 | 15.37 | 10.11 | 2.46 / 3.49 | −0.49 / 1.21 / −0.01 | 1.20 | 9.56 | 130.22 / 124.66 / 5.56 | 11.90 |
| D | 9 | 107.24 | 72.32 / 34.92 | 11.07 / 34.27 | 17.18 | 11.33 | 2.60 / 3.55 | −0.42 / 1.00 / 0.00 | 1.05 | 10.85 | 139.54 / 133.50 / 6.04 | 12.95 |
| D | 10 | 112.34 | 76.21 / 36.13 | 11.92 / 36.08 | 18.65 | 12.32 | 2.70 / 3.53 | −0.29 / 0.75 / 0.00 | 0.88 | 11.91 | 146.66 / 140.21 / 6.44 | 13.83 |

### Corrected terminal schedules

USD billions except `R`. The common equity bridge adds **$5.715 billion** of excess assets to each sum of present values. I separately recomputed each per-share value from these components at full precision and verified the final JSON against the printed outcome table. [Terminal and aggregation checks](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-conclusion.ps1)

| ID | P11 NOPAT | R | P11 common NI | P11 net investment | P11 borrowing | P11 owner cash | Interest correction to P10 terminal value | Corrected P10 terminal value | PV of terminal | PV of P1–P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 15.415 | 12.00% | 14.357 | 4.496 | 3.086 | 12.946 | −17.947 | 199.273 | 80.704 | 34.448 |
| B | 18.823 | 12.00% | 17.677 | 5.490 | 3.768 | 15.955 | −22.821 | 244.882 | 99.175 | 40.305 |
| C | 7.087 | 9.46% | 6.277 | 2.622 | 1.799 | 5.454 | −9.396 | 82.115 | 33.256 | 18.033 |
| D | 13.516 | 9.46% | 12.731 | 5.000 | 3.432 | 11.162 | −21.958 | 165.331 | 66.958 | 33.303 |

## Futures

| Angle | Story set in 2036 | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| Trend | Households buy more often and use Mercado Pago more. The larger base grows more slowly, while shipping and credit absorb part of the extra profit. | Q3 sales grew 45%, buyer count grew about 22% and operating margin was 6.3% after investment. [MELI Q3 2026 shareholder letter, pp. 1–4 and KPI table](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) | A |
| Downside | The business survives on much lower earnings. Merchants divide their best inventory among platforms and unsecured credit consumes cash while the company retrenches. | Shopee is expanding in Brazil, and MELI’s recent card vintages remain dilutive. [Sea Q3 results, Shopee operating update](https://cdn.sea.com/investor/3Q2026/VZJl6wXWX76O8otphvf6/2026.11.10%20Sea%20Third%20Quarter%202026%20Results%20Deck.pdf#page=9) · [MELI Q3 letter, credit vintage discussion](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) | C if marketplace loss dominates, D if solvent credit retreat dominates, E if funding fails |
| Attacker | Shopee or Amazon wins repeat buyers through fee and delivery subsidies. A discovery service then diverts checkout and ad profit toward merchants able to sell directly. | Amazon’s Brazilian new-seller offer shows the willingness to subsidize. Google’s UCP rollout lets eligible retailers retain checkout relationships. [Amazon Brazil, Custo Zero terms](https://venda.amazon.com.br/custozero) · [Google, December 10 UCP checkout rollout](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/) | C and F4 |
| Break | Secured lenders demand more collateral and regulated balances remain tied to customer claims. Mercado Pago shrinks lending to protect the rest of the group. | MELI discloses restrictions on secured funding and a minimum liquidity covenant. BCB’s electronic-money framework ties liquid resources to payment balances. [MELI Q3 Form 10-Q, Notes 3 and 10–11](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) · [BCB Vote 68/2025, p. 2, electronic-money liquidity](https://normativos.bcb.gov.br/Votos/BCB/202568/Voto_do_BC_68_2025.pdf#page=2) | D, or E if the group cannot meet its claims |
| Upside | Mercado Pago becomes the primary account for many consumers. Cheaper funding extends lending, while shopping frequency and fulfillment utilization lift commerce earnings. | Argentina’s approval creates a route to bank operations. A regional peer shows that high deposit penetration can lower funding expense. [MELI Argentina approval announcement](https://news.mercadolibre.com/mercado-pago-banco-digital-en-argentina-2026) · [Inter FY2025 results, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1864163/000186416326000029/interco4q25earningsrelea.htm) | B |
| Other | Open checkout unbundles discovery from fulfillment. MELI either loses buyer access or earns fees for delivering products sold elsewhere, including through licensed pharmacies. | Brazil’s proposed interoperability rules address access, and pharmacy rulemaking expressly addresses third-party logistics and delivery. [PL 4675/2025, Article 47-E](https://legis.senado.leg.br/sdleg-getter/documento?disposition=inline&dm=10392187&mime=application%2Fpdf#page=15) · [Anvisa pharmacy-delivery rulemaking](https://www.gov.br/anvisa/pt-br/assuntos/noticias-anvisa/2026/anvisa-abre-processo-para-regular-logistica-e-entrega-de-medicamentos-em-plataformas-de-comercio-eletronico-e-canais-digitais) | C for lost access, A/B for monetized logistics, F4–F5 |

## Findings table

Applied effects use the difference between the weighted totals rounded from each stage’s printed per-share values.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The original terminal formula omits part of corporate opening-debt interest as borrowing grows in perpetuity. [Debt recurrence and valuation rebuild](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-rebuild.ps1) | Confirmed, applied | −$137.09 |
| F2 | Assumption | The P5 freeze tests late recovery after 52% of the model’s transition, so an FY2026 freeze is needed to test the full forecast fade. [Model driver weights and sensitivity rebuild](/C:/Users/Dylan/projects/company-reports/MELI/MELI-20261216T213837Z-a68b/workings/03-refute-rebuild.ps1) | Partly confirmed, applied | $0.00 |
| F3 | Outside discrepancy | BTG’s original sell-side estimate prompted a primary-source reconstruction of about 2.79% Q3 ads-to-GMV versus the model’s 1.80%. [BTG Q3 review](https://content.btgpactual.com/research/files/file/pt-BR/2026-11-05T140233.234_MercadoLibre__MELI34____Resultados_do_3T26.pdf#page=3) · [Issuer Q3 2024 baseline](https://www.sec.gov/Archives/edgar/data/1099590/000109959024000039/meli-20241106xex991.htm) · [Q3 2025 growth](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000048/meli-20251029xex991.htm) · [Q3 2026 growth](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) | Partly confirmed, applied at issuer-derived figure | −$1.72 |
| F4 | Assumption | The checkout launch and Brazilian bill add concrete channels to C, with local adoption and remedies still unresolved. [Google UCP](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/) · [Federal Senate bill docket](https://www25.senado.leg.br/web/atividade/materias/-/materia/176925) | Partly confirmed, applied to possibilities | $0.00 |
| F5 | Outside discrepancy | BTG’s original sell-side pharmacy prospect is supported as conditional logistics activity by the law and Anvisa’s rulemaking. [BTG coverage](https://content.btgpactual.com/research/ativo/MELI34) · [Anvisa rulemaking](https://www.gov.br/anvisa/pt-br/assuntos/noticias-anvisa/2026/anvisa-abre-processo-para-regular-logistica-e-entrega-de-medicamentos-em-plataformas-de-comercio-eletronico-e-canais-digitais) | Partly confirmed, applied to A/B prospects | $0.00 |
| F6 | Assumption | Rival fulfillment expansion challenges durability, while current evidence leaves local parcel-cost parity unproven and supports retaining the conditional A/B return premium. [Sea Q3 operating update](https://cdn.sea.com/investor/3Q2026/VZJl6wXWX76O8otphvf6/2026.11.10%20Sea%20Third%20Quarter%202026%20Results%20Deck.pdf#page=9) · [MELI Q3 letter](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) · [Walmart ROI reconciliation](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm) | Rejected as a reason to remove the premium | — |
| F7 | Outside discrepancy | MarketScreener’s aggregated P1 and P2 net income exceeds A by $0.501 billion and $0.777 billion, with only $0.010 billion and $0.110 billion explained by sales scale. [MarketScreener, forecast income statements](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) | Rejected as a model correction | — |
| F8 | Outside discrepancy | MarketScreener’s historical net cash, FCF and FY2023 sales use different definitions or reporting vintages from the issuer figures used in the valuation. [MarketScreener financials](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) · [MELI FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) · [MELI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) | Rejected as valuation inputs | — |
| F9 | Outside discrepancy | Hayden Capital’s original position-holder estimate of $37.3 billion five-year FCF lacks the loan, funding and owner-distribution bridge needed to compare it with modeled owner cash. [Hayden Capital Q3 letter, cumulative FCF chart](https://content.haydencapital.com/Hayden-Capital-Quarterly-Letter-2026-Q3.pdf#page=4) | Rejected as a cash-flow replacement | — |
| F10 | Outside discrepancy | BTG’s original sell-side target translates to $2,392.05 per common share, with target horizon and cash-flow methodology unavailable for a present-value bridge. [BTG Q3 review, target summary](https://content.btgpactual.com/research/files/file/pt-BR/2026-11-05T140233.234_MercadoLibre__MELI34____Resultados_do_3T26.pdf#page=1) | Rejected as a model correction | — |
| F11 | Outside discrepancy | The GLS automated screen publishes a materially lower DCF and a different composite value without sufficient inputs to reproduce a common-owner cash-flow valuation. [GLS Equity, December 8 fact sheet](https://glsequity.com/stocks/meli/) | Rejected as a model correction | — |

## Workings

The two columns below compare the original model with the same model independently rebuilt before applying the findings. The corrected values appear in the outcome table. E’s independently rebuilt recovery was **$44.309 billion** of proceeds against **$48.490 billion** of claims. Its discounted unfloored value was **−$62.89 per share**.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $2,529.67 | $2,529.67 |
| B | $3,047.09 | $3,047.09 |
| C | $1,202.20 | $1,202.20 |
| D | $2,267.78 | $2,267.78 |
| E | $0.00 | $0.00 |

## Consensus

Revenue and net income are USD billions. Probability-weighted model figures are conditional on A–D, using their relative probabilities. A probability-weighted P&L including E is unavailable because E has a recovery schedule without a going-concern income forecast.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending December 16, 2027 | Rebased MarketScreener consensus | 53.125 | 2.556 | $50.41 |
| P1 | Probability-weighted continuing outcomes | 52.689 | 2.009 | $39.63 |
| P1 | A, most likely outcome | 52.877 | 2.055 | $40.53 |
| P2, ending December 16, 2028 | Rebased MarketScreener consensus | 65.802 | 3.573 | $70.49 |
| P2 | Probability-weighted continuing outcomes | 62.747 | 2.693 | $53.13 |
| P2 | A, most likely outcome | 63.310 | 2.797 | $55.17 |

## Gaps

Consensus minus A, USD billions. Scale uses A’s same-period net margin.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +0.501 | Share count 0.000. Other basis items are not computable from published forecasts. | +0.010 | Not computable separately. Basis plus margin is +0.491. |
| P2 | +0.777 | Share count 0.000. Other basis items are not computable from published forecasts. | +0.110 | Not computable separately. Basis plus margin is +0.667. |

## Sensitivities

USD per share. Rate changes also change `R` wherever `R = r`. The no-borrowing test preserves refinancing of existing debt and operating asset-matched funding. The pre-fade column uses the FY2026 anchor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $2,910.34 | $2,007.23 | $2,064.75 | $1,080.59 |
| B | $3,508.46 | $2,402.50 | $2,486.58 | $1,290.92 |
| C | $1,305.88 | $983.03 | $926.57 | $755.97 |
| D | $2,454.70 | $1,806.95 | $1,789.08 | $930.97 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Marketplace compounds | 0.50 | $2,384.11 |
| B | Deposit-funded scale | 0.20 | $2,863.99 |
| C | Marketplace fragments | 0.15 | $1,124.41 |
| D | Credit retrenches | 0.10 | $2,090.38 |
| E | Funding crisis | 0.05 | $0.00 |

**Weighted fair value per share $2,142.55**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | $2,529.67 → $2,386.14 |
| F1 | B | 0.20 → 0.20 | $3,047.09 → $2,864.73 |
| F1 | C | 0.15 → 0.15 | $1,202.20 → $1,126.88 |
| F1 | D | 0.10 → 0.10 | $2,267.78 → $2,092.18 |
| F3 | A | 0.50 → 0.50 | $2,386.14 → $2,384.11 |
| F3 | B | 0.20 → 0.20 | $2,864.73 → $2,863.99 |
| F3 | C | 0.15 → 0.15 | $1,126.88 → $1,124.41 |
| F3 | D | 0.10 → 0.10 | $2,092.18 → $2,090.38 |

```json
[
  {"name": "Marketplace compounds", "probability": 0.50, "fair_value": 2384.11},
  {"name": "Deposit-funded scale", "probability": 0.20, "fair_value": 2863.99},
  {"name": "Marketplace fragments", "probability": 0.15, "fair_value": 1124.41},
  {"name": "Credit retrenches", "probability": 0.10, "fair_value": 2090.38},
  {"name": "Funding crisis", "probability": 0.05, "fair_value": 0.00}
]
```