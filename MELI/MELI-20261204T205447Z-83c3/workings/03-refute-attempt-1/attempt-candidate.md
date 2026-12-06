# MercadoLibre refutation

The corrected fair value of MercadoLibre, Inc. common stock is **$2,159.15 per Nasdaq share as of December 4, 2026**, down **$22.20** from the model’s published $2,181.35. The largest correction was removing the terminal return premium from Primary Banking. Brazil’s shorter workweek accounted for another $6.17 per share. All five outcome probabilities were retained.

Financial amounts are in USD billions unless indicated otherwise. Per-share figures are in dollars. Figures from filings and official releases are sourced, rebuilt schedules and diagnostics are derived, and forward operating inputs and probabilities are judgments. Online sources were retrieved December 4, 2026.

## Independent findings

**The original valuations reproduce from the operating drivers.** I rebuilt commerce from buyers, purchase frequency, basket value and monetization, and fintech from payment volume, active users and average loans. I rebuilt costs, taxes, opening debt, operating capital and owner cash flow before comparing against the model’s schedules. The five original values reproduced to the cent. All 80 going-concern balance sheets and reinvestment identities reconciled. Period-end discount factors use repeated decimal multiplication. [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261204T205447Z-83c3/workings/03-refute-recompute.ps1)

**The discount rate and share denominator hold.** The latest available official nominal 10-year par yield was **5.08% on December 3**, and Damodaran’s **December 1 adjusted-payout implied premium was 4.62%**. Their decimal sum is **`r = 0.0970`**. The **50,696,914** diluted-share estimate is the filing’s 50,696,802 basic shares plus the latest quarter’s 112 incremental diluted weighted shares. The model retains `g = 0.035`, $4.452 billion of modeled excess assets and `L = 4.190 / 7.938 = 0.527840765936…`. The $4.452 billion uses $4.162 billion of cash and $3.213 billion of short-term investments, less $0.473 billion of excluded investments and judgments of $1.800 billion for operating cash and $0.650 billion for trapped cash. [U.S. Treasury, December 2026 daily par curve, 10-year column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [Federal Reserve, December 4 H.15, nominal 10-year row](https://www.federalreserve.gov/releases/h15/) · [Damodaran, December 1 equity risk premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [MercadoLibre Q3 Form 10-Q, cover, balance sheet, income statement and investment notes](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)

**The outcomes have distinct causes.** B requires adoption of Mercado Pago as a primary account and scalable deposit funding. C requires a rival to match enough of the marketplace or delivery network to force lasting concessions. D requires a structural withdrawal from mass unsecured credit while commerce retains its advantage. E requires funding distress that impairs common equity. The existing priority order handles overlap, starting with E and then C, D, B and A. Ordinary downturns remain conditions within the operating cases. Shopee’s progress supports C, MercadoLibre’s Brazilian order frequency and parcel economics support A, and Argentina’s approval makes B possible. The September unsecured bond placement weighs against E. The evidence supports keeping each outcome and supplies limited grounds for changing any individual weight. I found no post-cutoff issuer release or filing through the audit date that changed an outcome. [Sea Q3 earnings deck, Brazil operating highlights](https://cdn.sea.com/investor/3Q2026/VZJl6wXWX76O8otphvf6/2026.11.10%20Sea%20Third%20Quarter%202026%20Results%20Deck.pdf#page=9) · [MercadoLibre Q3 shareholder letter, commerce and financial results](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) · [MercadoLibre, December 2 Argentine banking approval, p. 1](https://investor.mercadolibre.com/open-file/pdf?file=aHR0cHM6Ly9odHRwMi5tbHN0YXRpYy5jb20vc3RvcmFnZS9tbC1jbXMtYmFja2VuZC9jbXMtZG9jdW1lbnRzLXByb2QvNWRiYmE5MTktNzIxYy00OTE2LWJiOTEtYzc2YTg3MTNmN2YwLzU4ZGEzZmVhLThhYmYtNGU3OS1hYTYzLTMxN2VmZjQ4Y2I4OC9NRVJDQURPX1BBR09fQURWQU5DRVNfVE9XQVJEU19PUEVSQVRJTkdfQVNfQV9ESUdJVEFMX0JBTktfSU5fQVJHRU5USU5BX1BSX0VORy5wZGY=) · [MercadoLibre September 9 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1099590/000114036126036136/ef20081842_8k.htm) · [MercadoLibre SEC filing index](https://investor.mercadolibre.com/sec-filings)

**Commerce carries the terminal return premium in A and D.** The current barriers are the marketplace’s two-sided network and the cost advantage of routing more parcels through an established fulfillment network. They can erode if rivals match delivery economics and selection in the core markets. The corrected model attributes about 67% of period-20 EBIT to commerce in A and 78% in D, allocating shared costs by revenue. These paths retain `R = 12.5%`. eBay’s 2025 operating income after its reported effective tax, divided by average gross book debt and equity, gives **16.45%** as a derived benchmark for a mature marketplace with lighter infrastructure. Walmart’s disclosed **15.4%** is useful operating context. Its convention adds back depreciation and rent and uses a pretax numerator, which limits comparability with new-capital returns. [MercadoLibre Q3 shareholder letter, commerce and shipping](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm) · [eBay FY2025 Form 10-K, consolidated statements and income taxes](https://www.sec.gov/Archives/edgar/data/1065088/000106508826000027/ebay-20251231.htm) · [Walmart Q3 FY2027 earnings presentation, pp. 10 and 26, ROI reconciliation](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000168/earningspresentationfy27.htm)

**Primary Banking fails the test for the inherited group premium.** The Argentine approval creates a route to offering bank products. The evidence at the cutoff does not establish durable payroll or deposit switching costs, and Brazil’s Open Finance rules make eligible credit portable. In B, commerce supplies about **49% of period-20 EBIT**, while net credit alone uses about **53% of invested capital** before allowing for payments capital. As a cross-check, if commerce earns 49% of incremental after-tax profit and the rest of the business earns 9.70% on new capital, commerce would need to earn about **18%** for the blended return to reach 12.5%. The peer evidence supplies too little support for that return on a marketplace with its own large fulfillment network. I set B’s group `R` to **9.70%**, retaining its account adoption, funding economics and operating margin assumptions. C also uses 9.70%. [MercadoLibre, December 2 banking approval release](https://investor.mercadolibre.com/news-and-events) · [Banco Central do Brasil, Normative Instruction 759, §8 on credit portability](https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?numero=759&tipo=Instru%C3%A7%C3%A3o+Normativa+BCB)

**The main operating uncertainty is the incremental margin.** Between periods 5 and 10, another dollar of revenue generates about **21¢** of EBIT in A and B, **7¢** in C and **25¢** in D. The comparable FY2023–FY2025 company-wide increment was **7.6¢**, and Q3 2026 EBIT fell to $676 million from $724 million as revenue rose to $10.750 billion from $7.409 billion. A and B require more parcels per buyer, greater network utilization and higher ad monetization. B additionally needs cheaper credit funding. D’s higher incremental margin depends on the retreat from expensive consumer lending and the resulting mix shift. C gives up much of the density benefit through merchant and shipping concessions. Holding period-10 margins, D&A, capex and trade and settlement working-capital ratios demonstrates how much the later improvement matters. C reaches the equity floor on that test. The filings establish the direction of several cost drivers, with considerable uncertainty about the eventual margins. [MercadoLibre FY2025 Form 10-K, statements of income and MD&A operating costs](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) · [MercadoLibre Q3 2026 Form 10-Q, comparative operating results and MD&A](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)

**The financing split remains an estimate.** The $13.190 billion of reported financial liabilities includes $4.164 billion of identified securitized debt. The nine-month $2.719 billion of net fintech financing proceeds supports additional matched funding, while providing a flow rather than a period-end balance by use. The exact $9.000 billion modeled split between matched credit and settlement funding cannot be sourced from the filing. The operating lease classification, constant diluted count and opening cash reserve remain as specified. SBC stays in operating expense. In C, owners fund about **$11.95 billion** in nominal shortfalls across periods 3–12 and 14, a consequential assumption about access to equity capital. E tests the separate path where financing fails. [MercadoLibre Q3 Form 10-Q, cash flow statement, financing table, securitizations and lease notes](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) · [MercadoLibre Q3 shareholder letter, adjusted cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm)

## Corrections and revised schedules

**Period 1.** The rebuilt period uses 27 of 92 days from Q4 2026 and 338 days from FY2027. The underlying estimates are $12.800 billion of full Q4 revenue and $54.027 billion for FY2027. The Q4 estimate implies 46% year-over-year growth versus 45% in Q3. Its corrected EBIT is approximately $0.809 billion, a 6.3% margin in line with the latest quarter’s disclosed run rate. Management discussed seasonal capacity and investment but provided no quantified operating forecast. The September-to-December opening bridge rolls elapsed capex, depreciation and estimated credit investment into operating capital, bringing opening modeled corporate debt to $4.586 billion. Interim movements are estimates. The tax correction applies the 27.0% and 29.5% rates to each component’s taxable earnings, retaining the $0.055 billion benefit. Before the labor change, that lowers period-1 tax by about **$0.236 million**. [MercadoLibre Q3 Form 10-Q, comparative income statements](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) · [MercadoLibre Q4 2025 shareholder letter, statements of income](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000003/meli-20260224xex991.htm) · [MercadoLibre Q3 call, Q&A on fulfillment capacity](https://investor.mercadolibre.com/sec-filings)

**Opening productive capital.** The filed September balances are $2.998 billion of net property and equipment and $0.011 billion of net finite intangibles. The original $3.090 billion productive-asset estimate exceeded that sum by $0.081 billion. I moved the difference to other operating capital. This changes depreciation and subsequent reinvestment. Opening total invested capital and excess assets are preserved. [MercadoLibre Q3 Form 10-Q, consolidated balance sheet, noncurrent assets](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)

The outside review added the **Brazil logistics labor** adjustment described below. The resulting period-1 bridge is common to A–D.

| Period-1 item | USD bn |
|---|---:|
| Revenue | 53.787067 |
| EBIT | 3.083668 |
| Interest on opening corporate debt | 0.263667 |
| Normalized FX expense | 0.161361 |
| Income tax | 0.724138 |
| Net income to common | 1.934502 |
| D&A | 0.939566 |
| Capex | 2.034505 |
| Trade and settlement working-capital investment | −0.423367 |
| Other operating investment | 0.814451 |
| Net borrowing | 0.784383 |
| Owner cash flow | 1.232863 |

The size check preserves all four revenue paths. Rebuilt period-5 and period-10 revenues are **$80.10/$133.45 billion** for A, **$90.27/$167.70 billion** for B, **$61.02/$91.57 billion** for C and **$67.13/$104.18 billion** for D. The research sizes were $79/$135 billion, $90/$170 billion, $60/$92 billion and $65/$105 billion, respectively. The largest variance is **3.3%**.

### Revised explicit owner cash flow

| Period | A | B | C | D |
|---:|---:|---:|---:|---:|
| 1 | 1.233 | 1.233 | 1.233 | 1.233 |
| 2 | 1.599 | 1.299 | 0.492 | 1.827 |
| 3 | 1.856 | 1.696 | −0.755 | 1.794 |
| 4 | 3.294 | 3.547 | −0.995 | 2.630 |
| 5 | 4.594 | 5.250 | −1.904 | 3.406 |
| 6 | 5.219 | 5.945 | −2.003 | 3.752 |
| 7 | 6.492 | 7.860 | −1.734 | 4.760 |
| 8 | 7.912 | 10.006 | −1.398 | 5.923 |
| 9 | 9.469 | 12.355 | −1.034 | 7.230 |
| 10 | 11.168 | 14.915 | −0.729 | 8.685 |
| 11 | 12.423 | 16.398 | −0.405 | 9.744 |
| 12 | 13.814 | 18.263 | −0.079 | 10.867 |
| 13 | 15.278 | 20.200 | 0.286 | 12.059 |
| 14 | 14.168 | 17.591 | −0.912 | 12.064 |
| 15 | 17.722 | 23.248 | 0.628 | 14.255 |
| 16 | 20.003 | 26.249 | 1.592 | 15.983 |
| 17 | 21.687 | 28.331 | 2.117 | 17.399 |
| 18 | 23.370 | 30.344 | 2.659 | 18.836 |
| 19 | 25.050 | 32.292 | 3.227 | 20.290 |
| 20 | 26.709 | 34.145 | 3.816 | 21.746 |

The annual export contains the revised income, invested-capital, debt and equity schedules. [Annual schedules](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261204T205447Z-83c3/workings/03-refute-annual.csv)

### Revised terminal and equity bridge

I recomputed period-21 investment directly from `g / R × NOPAT`. A and D reinvest **28.00%** of terminal NOPAT, and B and C reinvest **36.08%**. Net borrowing is `L × net investment`. I divided terminal owner cash flow by `r − g` and discounted it from period 20. Each equity bridge adds the same $4.452 billion of excess assets. For E, the rebuilt proceeds are $47.9308 billion against $50.304 billion of claims and wind-down costs. The period-4 shortfall gives an unfloored value of **−$32.32 per share** and zero common recovery.

| ID | Period-20 EBIT margin | R | Period-21 NOPAT | Net income | Net investment | New debt | Owner cash flow | PV of explicit cash flow | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 18.019% | 12.50% | 31.143 | 29.149 | 8.720 | 4.603 | 25.032 | 71.609 | 63.383 |
| B | 17.579% | 9.70% | 39.902 | 37.230 | 14.398 | 7.600 | 30.432 | 89.918 | 77.057 |
| C | 5.833% | 9.70% | 6.444 | 5.029 | 2.325 | 1.227 | 3.931 | −2.107 | 9.954 |
| D | 18.786% | 12.50% | 24.854 | 23.501 | 6.959 | 3.673 | 20.215 | 57.290 | 51.185 |

## Outside views and consensus

I completed the independent challenge before reading the analyst work. The primary filings, legal text and regulator records rank first for company facts. BTG Pactual and Hayden Capital are firsthand analyst work. MarketScreener is a forecast aggregator. Aardvark and Investing.com supplied leads that required primary verification.

- **BTG Pactual, November 5 sell-side report.** Its Q3 forecast was for a 6.7% EBIT margin against the filed 6.3%. The report makes incremental margins, logistics density and reinvestment central to the earnings recovery. The comparison uses the same reported quarter and operating income. Its calendar-2027 earnings multiple supplies no aligned owner cash-flow forecast, discount rate or 20-year horizon for comparing valuations. [BTG Pactual, *Mercado Livre — Resultados do 3T26*, pp. 3–5 and table 1](https://content.btgpactual.com/research/files/file/pt-BR/2026-11-05T140233.234_MercadoLibre__MELI34____Resultados_do_3T26.pdf#page=5)
- **Hayden Capital, Q3 buy-side letter.** The manager expects earnings to benefit as fulfillment capacity fills. Its November 18 TIKR chart labels FY2026 and FY2027 net income at roughly $1.9 billion and $2.7 billion. These are dated fiscal-year consensus figures. The letter supplies no aligned discounted owner cash-flow schedule. The issuer confirms utilization should improve unit economics and also expects new capacity to keep coming online. That supports the operating mechanism in A while leaving the pace open. [Hayden Capital, Q3 2026 letter, Mercado Libre section and TIKR exhibit](https://content.haydencapital.com/Hayden-Capital-Quarterly-Letter-2026-Q3.pdf#page=20) · [MercadoLibre Q3 call, fulfillment capacity Q&A](https://investor.mercadolibre.com/sec-filings)
- **MarketScreener, December 4 snapshot.** Its FY2025 FCF of **$10.773 billion** is reproduced by filed cash from operations of $12.116 billion less $1.343 billion in reported capex and related intangible purchases. The issuer’s adjusted FCF was **$1.481 billion** after accounting for restricted funds, growth in loans and associated financing, among other adjustments. The vendor’s **negative $4.587 billion** FY2025 net debt likewise lacks the restricted-cash and matched-funding bridge required here. The FY2025 filing reports **$9.193 billion** of gross financial liabilities. The vendor’s published target has no common cash-flow definition, horizon or discount rate, so a target-to-DCF gap cannot be attributed. [MarketScreener, forecast balance sheet, cash flow and consensus panels](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) · [MercadoLibre FY2025 Form 10-K, financial liabilities](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) · [MercadoLibre Q4 2025 shareholder letter, cash-flow reconciliation and consolidated cash flows](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000003/meli-20260224xex991.htm)
- **Aardvark, Q3 recap.** Its shorter-workweek lead checks out. Amendment 141 and its implementing order cap normal hours at **42 from December 16, 2026** and **40 from December 16, 2027**, preserving pay. MercadoLibre had already moved to five days on and two off at 44 hours. Management expects to need additional logistics staff as hours fall and identified scheduling, transportation and meal savings that could absorb part of the cost. I added the latter change in hours to the parcel cost line in every going concern. [Aardvark, Q3 recap, forward operating margin](https://research.aardvarklabs.co/research/meli/earnings/2026-q3/meli-2026-q3-recap) · [Presidency of Brazil, Amendment 141, Arts. 2 and 6](https://www.planalto.gov.br/ccivil_03/constituicao/emendas/emc/emc141.htm) · [Ministry of Labor, Portaria MTE 2.041, Arts. 16–17](https://www.gov.br/trabalho-e-emprego/pt-br/assuntos/legislacao/portarias-1/portarias-vigentes-3/copy2_of_Portaria_MTE_2041_2026_retificada.pdf/%40%40download/file#page=7) · [MercadoLibre Q3 call, pp. 21–22, workweek Q&A](https://investor.mercadolibre.com/sec-filings)
- **Investing.com, Q3 recap.** Its 12.2% figure for prior-year Q3 EBIT margin is incorrect. The primary statements give **9.77%**, derived as $724 million divided by $7.409 billion, versus **6.29%** in Q3 2026. The rebuilt model already uses the filed operating figures. [Investing.com, Q3 recap, opening results](https://www.investing.com/news/stock-market-news/mercadolibre-earnings-analysis-questions-answered-and-next-catalysts-93CH-5005330) · [MercadoLibre Q3 Form 10-Q, comparative statements of income](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm)

**Labor adjustment.** I used the company’s plan for **78,100 Brazilian logistics employees** at year-end and an estimated loaded annual cost of **$6,323 per employee**. The latter is BRL 36,000 at the December 4 Banco Central PTAX midpoint of **BRL 5.6931 per USD**. Published regional logistics wage floors, including BRL 1,806.98–2,362.50 per month for warehouse and forklift roles, anchor the estimate. The company’s actual payroll mix, achieved hiring and offset from rescheduling are unavailable. I used **50% of the mechanical cost** for the combined effect of worker coverage and offsets. The statutory hourly increases are `44 / 42 − 1` and `44 / 40 − 1`. Applying the effective dates produces **$11.4 million** of incremental period-1 expense, about **$25–26 million** in period 2 and **$50–71 million** in period 20 as Brazilian parcel volumes diverge. The law applies across the relevant operating paths, so it changes costs across the four going concerns. [Mercado Livre, 2026 Brazil logistics hiring plan, opening paragraphs](https://news.mercadolivre.com/pt/plano-de-contratacao-em-logistica-brasil-2026) · [Ministry of Labor, collective agreement MR031766/2026, clause 3](https://mediador.trabalho.gov.br/sistemas/mediador/Resumo/ResumoVisualizar?NrSolicitacao=MR031766%2F2026) · [Banco Central do Brasil, December 4 PTAX closing USD rates](https://ptax.bcb.gov.br/ptax_internet/consultarUltimaCotacaoDolar.do)

**Consensus basis.** MarketScreener’s fiscal-year revenue and net income estimates are $41.798/$1.863 billion for FY2026, $53.752/$2.631 billion for FY2027 and $66.385/$3.645 billion for FY2028. Its displayed Q4 revenue and net income are $11.964/$0.5046 billion for 2026 and $15.667/$0.881 billion for 2027. P1 takes 27/92 of Q4 2026 plus FY2027 less 27/92 of Q4 2027. P2 takes 27/92 of Q4 2027 plus 339/366 of FY2028, since the source gives no Q4 2028 breakout. Day proration approximates holiday timing, particularly in 2028. I recomputed EPS from the rebased income and 50,696,914 shares because the vendor publishes net income and EPS as separate aggregates. This removes the share-count effect from the EPS comparison. The vendor does not isolate the forecast amounts for excess investment income and other normalization items, so the remaining basis and margin effects cannot be split reliably. E has a recovery schedule and no comparable GAAP earnings forecast for P1 and P2. The tables give the known weighted contribution and the conditional mean on the 95% going-concern probability. [MarketScreener, annual and quarterly income statements and items per share](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) · [Consensus and validation script](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261204T205447Z-83c3/workings/03-refute-consensus-check.ps1)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The model’s printed outcome values imply $2,181.36 after weighting, while the original headline used the unrounded figures. [Independent check](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261204T205447Z-83c3/workings/03-refute-consensus-check.ps1) | Confirmed, applied | +$0.01 |
| F2 | Calculation error | Period-1 tax used time weights on total pretax income instead of applying each forecast rate to its own earnings. [Independent rebuild](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261204T205447Z-83c3/workings/03-refute-recompute.ps1) | Confirmed, applied | +$0.00 |
| F3 | Assumption | Filed net property and finite intangibles total $3.009 billion against the $3.090 billion opening productive-asset estimate. [MercadoLibre Q3 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) | Partly confirmed, applied | −$0.81 |
| F4 | Assumption | The banking approval and existing commerce moat leave B’s 12.5% group terminal return unsupported. [Banco Central do Brasil, Open Finance credit portability](https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?numero=759&tipo=Instru%C3%A7%C3%A3o+Normativa+BCB) | Partly confirmed, applied | −$15.23 |
| F5 | Assumption | A separate downturn or mixed competitive and credit outcome would duplicate risks covered by the existing paths and their priority order. [Outcome definitions](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261204T205447Z-83c3/workings/01-research-outcomes.md) | Rejected | $0.00 |
| F6 | Assumption | The available disclosures leave the funding split, liquidity reserve and competitive fade open without establishing better replacement inputs. [MercadoLibre Q3 Form 10-Q, MD&A and financing notes](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) | Rejected | $0.00 |
| F7 | Outside discrepancy | Aardvark’s secondary research identified a statutory Brazil labor cost that the forecasts had omitted and management confirmed would require additional staff. [Ministry of Labor, implementing order](https://www.gov.br/trabalho-e-emprego/pt-br/assuntos/legislacao/portarias-1/portarias-vigentes-3/copy2_of_Portaria_MTE_2041_2026_retificada.pdf/%40%40download/file#page=7) | Partly confirmed, applied | −$6.17 |
| F8 | Outside discrepancy | MarketScreener’s aggregator FCF reproduces reported operating cash minus capex and overstates cash available to owners on this model’s basis. [MercadoLibre Q4 2025 cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000003/meli-20260224xex991.htm) | Rejected as a DCF input | $0.00 |
| F9 | Outside discrepancy | MarketScreener’s aggregator net debt supplies no bridge to unrestricted assets and matched funding. [MercadoLibre FY2025 Form 10-K, financial liabilities](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm) | Rejected as a DCF input | $0.00 |
| F10 | Outside discrepancy | Investing.com’s secondary recap gives 12.2% for prior-year Q3 operating margin when the issuer figures give 9.77%. [MercadoLibre Q3 Form 10-Q, income statements](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm) | Confirmed, applied to comparison | +$0.00 |
| F11 | Outside discrepancy | MarketScreener’s date-aligned aggregator earnings exceed A in both periods and the published series lacks the detail to establish a forecast correction. [MarketScreener, forecast income statements](https://www.marketscreener.com/quote/stock/MERCADOLIBRE-INC-58469/finances/) | Rejected as a DCF input | $0.00 |

## Workings

The modeled and independently rebuilt original values below are before the corrections. The final values incorporate every applied correction. The recheck verified the terminal bridges, each changed value’s progression through the change log, the printed-value weighted sum and the parsed JSON fields.

| Outcome | Modeled value | Independently recomputed original value | Corrected recomputed value |
|---|---:|---:|---:|
| A | $2,758.16 | $2,758.16 | $2,750.55 |
| B | $3,465.00 | $3,465.00 | $3,381.41 |
| C | $249.34 | $249.34 | $242.60 |
| D | $2,234.83 | $2,234.83 | $2,227.51 |
| E | $0.00 | $0.00 | $0.00 |

## Consensus

| Period ending | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| Dec. 4, 2027 | Rebased MarketScreener | 52.665 | 2.521 | $49.72 |
| Dec. 4, 2027 | A, most likely outcome | 53.787 | 1.935 | $38.16 |
| Dec. 4, 2027 | Weighted model, known 95% contribution | 51.098 | 1.838 | $36.25 |
| Dec. 4, 2027 | Weighted model, conditional on going concern | 53.787 | 1.935 | $38.16 |
| Dec. 4, 2028 | Rebased MarketScreener | 66.086 | 3.635 | $71.69 |
| Dec. 4, 2028 | A, most likely outcome | 60.692 | 2.752 | $54.28 |
| Dec. 4, 2028 | Weighted model, known 95% contribution | 56.844 | 2.313 | $45.61 |
| Dec. 4, 2028 | Weighted model, conditional on going concern | 59.836 | 2.434 | $48.02 |

## Gaps

Net income gaps are consensus less A. Scale uses A’s net margin on the revenue difference. The reported remainders reconcile the two components the source cannot distinguish.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +0.586 | Not computable. Forecast normalizations are unavailable. | −0.040 | Not computable separately. Basis plus margin = +0.626. |
| 2 | +0.883 | Not computable. Forecast normalizations are unavailable. | +0.245 | Not computable separately. Basis plus margin = +0.638. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at period 10 |
|---|---:|---:|---:|---:|
| A | $3,457.21 | $2,253.21 | $2,392.87 | $2,423.09 |
| B | $4,196.38 | $2,789.47 | $2,824.85 | $3,130.14 |
| C | $320.49 | $189.79 | $94.72 | $0.00 |
| D | $2,796.48 | $1,827.41 | $1,971.27 | $1,870.70 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Ecosystem Compounds | 0.40 | $2,750.55 |
| B | Primary Banking | 0.20 | $3,381.41 |
| C | Rival Density | 0.20 | $242.60 |
| D | Credit Retrenchment | 0.15 | $2,227.51 |
| E | Funding Failure | 0.05 | $0.00 |

**Weighted fair value is $2,159.15 per share.** The probabilities total 1.00 on the permitted increments. The five printed values produce $2,159.1485 before rounding.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F2 | B | 0.20 → 0.20 | $3,465.00 → $3,465.01 |
| F2 | C | 0.20 → 0.20 | $249.34 → $249.35 |
| F3 | A | 0.40 → 0.40 | $2,758.16 → $2,757.32 |
| F3 | B | 0.20 → 0.20 | $3,465.01 → $3,464.16 |
| F3 | C | 0.20 → 0.20 | $249.35 → $248.46 |
| F3 | D | 0.15 → 0.15 | $2,234.83 → $2,233.99 |
| F4 | B | 0.20 → 0.20 | $3,464.16 → $3,388.01 |
| F7 | A | 0.40 → 0.40 | $2,757.32 → $2,750.55 |
| F7 | B | 0.20 → 0.20 | $3,388.01 → $3,381.41 |
| F7 | C | 0.20 → 0.20 | $248.46 → $242.60 |
| F7 | D | 0.15 → 0.15 | $2,233.99 → $2,227.51 |

```json
[
  {"name": "Ecosystem Compounds", "probability": 0.40, "fair_value": 2750.55},
  {"name": "Primary Banking", "probability": 0.20, "fair_value": 3381.41},
  {"name": "Rival Density", "probability": 0.20, "fair_value": 242.60},
  {"name": "Credit Retrenchment", "probability": 0.15, "fair_value": 2227.51},
  {"name": "Funding Failure", "probability": 0.05, "fair_value": 0.00}
]
```