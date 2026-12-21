# Model conventions and key-input decisions

Valuation dated 2026-12-19, USD. The discount rate is exactly 0.0498 plus 0.0462, or 0.0960. Sources are Treasury's 2026-12-18 nominal 10-year par yield and Damodaran's 2026-12-01 trailing-12-month adjusted payout implied U.S. ERP. Terminal growth is 0.035, with ten periods for each going concern.

The governing financials are the September 2026 10-Q and FY2025 10-K. Reported debt 13.190 less 4.164 consolidated securitizations and 3.119 bank certificates/bills is 5.907 of financing debt. The $1.248bn sum of identified Brazilian Seller FIDCs is matched to acquiring receivables. The other designated operating funding is matched to loan balances. Remaining unclassified debt is treated as corporate funding because collateral and substitution rights cannot be identified facility by facility. Operating leases and settlement/custody obligations are operating. Finance leases are included in financing debt. Operating equity plus financing debt reconcile to net operating capital every year.

The opening September line is 8.200 equity plus 5.907 financing debt less 4.526 excess assets, for 9.581 invested capital. The 4.526 is 8.126 issuer-defined eligible cash and investments less 2.400 minimum and 1.200 location/cushion judgment. No interest on excess cash is forecast. The change September to the valuation date is a modeled 80/92 of a Q4 seasonal cash bridge, not a reported balance. $4.500095bn is the rolled excess asset value. Q4 2026 revenue is built from the equivalent reported product/geography quarter and moderated current growth, not from trailing revenue. P1 replaces the last 12 days of modeled FY27 with the final 12 days of FY26 using normal Q4 seasonality by product and geography.

The two marketplace barriers from research are maintained in A, B and D, where the 14% incremental return is bounded by a lower blended risk-adjusted benchmark than the 20.60% reported U.S. general-retail aggregate. C earns 9.60% on terminal investment. E uses liquidation proceeds and claims, with a negative unbounded residual and no common recovery.

## Evidence order

The direction tests are recorded in the inputs script. Each range is rerun in isolation. The five selected at the initial centers are fulfillment cost, after-loss credit spread, merchant commission, acquiring revenue yield and processing cost. Retail-media yield is also checked because it falls within about a dollar of the fifth-ranked processing cost in the initial runs. Revised centers are a credit NIMAL adjustment of minus 80 bp, acquiring yield of 2.20% and a retail-media adjustment of minus 20 bp. Marketplace fee and fulfillment/processing cost are kept. The final processing center of 1.70% includes a card mix and risk buffer, supported by lower debit/prepaid rules and higher commercial credit card rates. The calculation does not assume MELI can achieve PagBank's separate lower transaction cost.

The geography audit replaced financial-services revenue allocation of wallet users with separate year-end user estimates and country saturation curves. Argentina starts near its adult-market headroom, rather than scaling its user count in proportion to its unusually high service revenue. With that correction and the three evidence adjustments, the probability-weighted value is $1,661.11 per diluted share. The four going concerns are $1,878.54, $2,757.01, $523.87 and $1,369.85. Common shareholders recover zero in E. The model verifies 40 independently rolled capital balances and 160 geographic period schedules.

Source locations, retrieved 2026-12-19.

- U.S. Treasury homepage, daily par curve 2026-12-18. https://home.treasury.gov/
- Aswath Damodaran, Home Page, implied ERP, and *Margins and ROC*, January 2026 U.S. industry table. https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm and https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html
- MercadoLibre FY2025 Form 10-K, income tax, financing and leases, customer and country economics. https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm
- MercadoLibre Q3 2026 Form 10-Q, statements, Notes 4, 6, 10–12 and MD&A liquidity and adjusted cash flow. https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm
- Amazon Brazil seller fee schedule, selling commissions and DBA logistics. https://venda.amazon.com.br/precos
- Amazon FY2025 Form 10-K, Item 7, shipping and fulfillment. https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm
- HR Ratings, Mercado Lending BMV filing, page 5, past-due and reserve discussion. https://www.bmv.com.mx/docs-pub/eventoca/eventoca_1594460_2.pdf#page=5
- Banco Central do Brasil, December 2026 Monetary Policy Report, unsecured personal credit, PDF page 25. https://www.bcb.gov.br/content/ri/relatorioinflacao/202612/rpm202612p.pdf#page=25
- PicPay Q3 2026 results, credit margins after losses. https://www.sec.gov/Archives/edgar/data/1841644/000121390026120975/ea031208601ex99-1.htm
- Stone Q3 2026 results, Table 8, volume and transaction and prepayment revenue. https://www.sec.gov/Archives/edgar/data/1745431/000207097926000294/stonecoearningsrelease3q26.htm
- Mercado Pago Point, current merchant rates. https://www.mercadopago.com.br/ferramentas-para-vender/maquininhas-point
- PagBank Q3 2026 results, total payments and transaction costs. https://www.sec.gov/Archives/edgar/data/1712807/000155485526002394/MainDocument.htm
- Visa Brazil interchange rates, commercial card worked example. https://www.visa.com.br/sobre-a-visa/geral/tarifas-intercambio.html
- Banco Central do Brasil Resolution 246, debit and prepaid interchange caps. https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?numero=246&tipo=Resolu%C3%A7%C3%A3o+BCB
- eBay Q3 2026 results, gross merchandise volume and on-platform first-party advertising. https://www.sec.gov/Archives/edgar/data/1065088/000106508826000209/exhibit991erebayq32026.htm
- Instacart Q4 2025 shareholder letter, advertising and other revenue and GTV. https://www.sec.gov/Archives/edgar/data/1579091/000157909126000006/cartfourthquarter2025sha.htm
