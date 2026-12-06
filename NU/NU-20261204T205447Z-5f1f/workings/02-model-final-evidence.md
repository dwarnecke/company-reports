# Final model validation

Valuation date 2026-12-04. Treasury 10-year nominal par yield 0.0508 on 2026-12-03 and Damodaran adjusted-payout trailing-12-month ERP 0.0462 on 2026-12-01. Discount rate 0.0970. USD billions, billions of Class A-equivalent shares. Shares 4.898519048, excess assets as of valuation date 2.874867036, L 0.2078242028034877505492819288, g 0.0400.

Final results: R 24.3672101830 (0.50), B 20.8151457279 (0.25), C 9.0253629988 (0.15), G 25.8240179968 (0.07), D floored 0 (0.03; raw -0.3971954137). Weighted USD 20.548877 per share. Full forecast, exact discounting and sensitivities use 02-model-dcf.ps1. Schedule tables exported as 02-model-schedules.md and 02-model-presentation.md. D waterfall and historical ROIC independently verified in 02-model-historical-returns-recovery.ps1.

Final one-at-a-time range results, USD per share with other variables at final base:

| ID | Assumption | Range order | Weighted value at low / high input | Decision |
|---|---|---|---|---|
| N1 | Card and unsecured ECL rate | -150 to +250bp | 22.34271 / 17.55915 | Kept. October BCB household late arrears worsened, while comparable disclosures show loss and NPL accounting can move differently. Lower payroll loss already in mix. |
| N2 | Effective tax | -400 to +500bp around the unadjusted curve | 22.04282 / 19.45715 | Added +120bp from Jan 2028 on equity earnings, prorated in P2. Complementary Law 224, CSLL sections II-B and II-C and Nu Note 30. |
| N3 | Deposit cost | -90 to +120bp | 21.65073 / 19.07974 | Kept. 100% CDI Caixinhas illustrate cost of remunerated balances. Inter FY25 cost at 65.3% of CDI supports mix potential. |
| N4 | Cash overhead | -130 to +180bp of gross revenue | 21.35178 / 19.43716 | Kept. Chime prospectus reported support cost per member down 60%; Chime FY25 10-K identifies material payroll-based and partner costs. |
| N5 | Brazil per-user credit balances | -7% to +8% | 19.71595 / 21.50080 | Kept. Payroll program penetration and Itaú book mix support growth in secured lending, while BCB reports high household service burdens and tighter standards. |

Source retrieval 2026-12-04:
- US Department of the Treasury, Daily Treasury Par Yield Curve Rates, Dec 3 row, 10 Yr. https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?os=vbkn42...&page=2
- Aswath Damodaran, home page, Equity Risk Premiums, Dec 1 trailing-12-month adjusted payout. https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
- BCB, November 27, 2026 Monetary and Credit Statistics, pp. 2–4. https://www.bcb.gov.br/content/estatisticas/hist_estatisticasmonetariascredito/202611_Texto_de_estatisticas_monetarias_e_de_credito.pdf
- PicPay, Q3 2026 Form 6-K earnings release, write-off policy section. https://www.sec.gov/Archives/edgar/data/1841644/000121390026120975/ea031208601ex99-1.htm
- Brazil, LC 224/2025. https://www.planalto.gov.br/ccivil_03/leis/lcp/lcp224.htm
- Brazil, Law 15.078/2024, Art. 2. https://planalto.gov.br/ccivil_03/_ato2023-2026/2024/lei/l15078.htm
- Inter & Co, FY2025 Form 20-F, Item 4.B, funding. https://www.sec.gov/Archives/edgar/data/1864163/000207097926000185/intr-20251231.htm
- Nubank, Caixinhas, current terms. https://nubank.com.br/nu/caixinhas
- Chime, Form S-1/A, Member Support, and FY2025 10-K, Item 7. https://www.sec.gov/Archives/edgar/data/1795586/000162828025025059/chimefinancialinc-sx1wq1da.htm and https://www.sec.gov/Archives/edgar/data/1795586/000179558626000013/chym-20251231.htm
- Ministry of Labor, Crédito do Trabalhador update, December 2026, adoption. https://www.gov.br/trabalho-e-emprego/pt-br/noticias-e-conteudo/2026/dezembro/credito-do-trabalhador-chega-a-r-200-bilhoes-em-emprestimos-desde-o-lancamento/
- Itaú, Q3 2026 management discussion, credit portfolio by modality and loss rates. https://www.sec.gov/Archives/edgar/data/1132597/000113259726000278/managementdiscussionanda.htm



Credit trough control runs show P2 net income 25.4%, 25.5%, 25.3%, and 26.2% below otherwise identical paths for R, B, C, and G. P10/P20 growth is 4.69%, 3.12%, 3.85%, and 2.88%. Before the post-2027 tax update but with the same operations and credit stress, weighted value was $20.893633.
