# MercadoLibre, Inc. (NASDAQ: MELI) — Research stage

## Research conclusion

MercadoLibre is an integrated Latin American commerce and financial-services platform whose economic engine is broader than a marketplace fee: marketplace demand feeds payments, credit, advertising, fulfillment and subscriptions, while payments and credit deepen marketplace engagement. The best-supported competitive barriers are the two-sided network, installed logistics distribution, cross-vertical proprietary data, accumulated trust and country-level regulatory standing. Most are outcome-dependent rather than unquestionably structural because users can multi-home, Asian and global rivals are expanding, customer-service evidence is mixed, and regulators can require unbundling or data access.

The accounting requires particular care:

- TTM revenue is $38.523 billion and net income is $1.890 billion.
- Reported cash flow benefited from a $6.965 billion working-capital source, principally payment float. Core operating working-capital investment was instead $1.524 billion.
- Separate from working capital, TTM loan-book investment was $8.285 billion and net loan borrowing was $5.259 billion.
- September 2026 restricted cash was $14.559 billion; it is not an excess asset.
- The $8.126 billion company-defined available cash and investments produces a derived $4.626 billion gross excess over my judgmental $3.5 billion minimum operating balance, but that amount remains subject to country, regulatory and liquidity constraints.
- Credit expanded rapidly while nine-month NIMAL fell to 19.7% from 22.0%, the on-balance-sheet allowance rose to 27.1% of gross loans, and unused credit-card commitments reached $14.892 billion.

No market quote, analyst estimate, price target, reverse DCF, outcome, or probability entered this research.

## Evidence and calculation conventions

`Fact` means directly disclosed by the cited source. `Derived` means arithmetic reproduced from disclosed figures. `Judgment` means an analytical classification or assumption. Dollar amounts are USD millions unless stated otherwise. Fiscal years end December 31.

The calculation workbook is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261113T000654Z-3de4/workings/01-research-baseline.ps1). It uses PowerShell `[decimal]` arithmetic and begins with the test `100 + 25 - 10 = 115`, which passed. All calculated results are reproduced below.

All linked sources were retrieved on November 12, 2026 between 18:00 and 18:23 CST:

- SEC, [MercadoLibre Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm): cover; financial statements pp. 1–6; Notes 3–4, pp. 11–16; Note 8, pp. 24–27; Notes 9–10, pp. 27–31; segment information, pp. 18–20 and 53–56; MD&A and non-GAAP reconciliations, pp. 42–64.
- SEC, [MercadoLibre 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm): Item 1, pp. 5–17; Risk Factors, pp. 18–33; MD&A, pp. 41–64; financial statements, pp. 77–83; Notes 2–19, pp. 84–131.
- SEC, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000007/meli-20241231.htm): Item 1; MD&A; consolidated statements; revenue, credit, debt and contingency notes.
- SEC, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959024000008/meli-20231231.htm): MD&A pp. 36–59; consolidated statements pp. 62–68; Notes 2, 15, 17 and 25.
- SEC, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000109959023000007/meli-20221231.htm): consolidated income and cash-flow statements; Note 2, digital assets; debt and contingencies notes.
- SEC, [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1099590/000156276222000049/meli-20211231x10k.htm): consolidated statements; Note 2, digital assets; Note 16, 2028 Notes; pp. 35 and 47.
- MercadoLibre/SEC, [Q3 2026 Letter to Shareholders](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm): pp. 1–10, including operating commentary, KPIs and metric definitions.
- SEC, [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000010/meli-20260423.htm): beneficial ownership table; executive compensation; 2025 annual bonus and LTRP; related-person transaction policy.
- SEC, [Galperin Trust Schedule 13D/A, June 17, 2026](https://www.sec.gov/Archives/edgar/data/1099590/000143774926021169/xslSCHEDULE_13D_X02/primary_doc.xml): Items 4–5 and signature pages.
- Mexico’s federal gazette, [COFECE preliminary opinion, IEBC-001-2022](https://sidofqa.segob.gob.mx/notas/docFuente/5716682): paragraphs 7–59. This was preliminary evidence covering March 2022–October 2023; MercadoLibre’s 2025 10-K says the proceeding closed in August 2025 without remedies.
- Brazil CADE, [*Mercados de Plataformas Digitais*](https://cdn.cade.gov.br/Portal/centrais-de-conteudo/publicacoes/estudos-economicos/cadernos-do-cade/Caderno_Plataformas-Digitais_Atualizado_29.08.pdf): pp. 35–49, especially Graph 13, pp. 36–37. Its retail-share data are for 2022 and ultimately sourced from Conversion.
- Fundação Procon SP, [*Cadastro de Reclamações Fundamentadas 2024*](https://www.procon.sp.gov.br/wp-content/uploads/2025/03/Fundacao-Procon-SP-CRF-2024-Cadastro-Procon-SP.pdf): pp. 9–18 and 31–33.
- InvestNews, [“Guerra dos galpões: a disputa ‘metro a metro’ de Meli, Shopee e Amazon”](https://investnews.com.br/negocios/war-galpoes-mercado-livre-shopee-amazon/): June 17, 2026, paragraphs 107–150. This is a trade-press lead, not the source of forecast assumptions.
- Glassdoor, [Mercado Libre employee reviews](https://www.glassdoor.com/Reviews/Mercado-Libre-Reviews-E6563240.htm): aggregate header and rating categories, lines 37–50; self-selected evidence.
- Reddit, [“Minha conta foi suspensa e estou no escuro…”](https://www.reddit.com/r/mercadolivre/comments/1wirntz/minha_conta_foi_suspensa_e_estou_no_escuro_em/): original post, lines 17–22; an unverified anecdotal lead only.

## Valuation date and security

`Fact:` The valuation date is November 12, 2026, obtained from PowerShell `Get-Date` in America/Chicago.

`Fact:` The latest filing identifies the security as MercadoLibre, Inc., a Delaware corporation, common stock with $0.001 par value, ticker `MELI`, listed on the Nasdaq Global Select Market. The valuation security is that single class of publicly traded common stock. Each common share has one vote; there is no second high-vote common class. The latest cover reports 50,696,802 shares outstanding on November 4, 2026. [2026 10-Q, cover and p. 1](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

## Baseline financial inputs

### TTM bridge

TTM equals FY2025 plus nine months ended September 30, 2026 less nine months ended September 30, 2025.

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue and financial income | 28,893 | 29,764 | 20,134 | **38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Total working-capital investment; negative means source | (5,923) | (3,589) | (2,547) | **(6,965)** |
| Core operating working-capital investment | 602 | 1,472 | 550 | **1,524** |

`Facts:` Revenue and net income come from the income statements; D&A and working-capital components come from the cash-flow statements; capex is the company’s property, equipment and intangible-asset KPI. [2025 10-K, consolidated statements pp. 77–83](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm); [2026 10-Q, pp. 1–6](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

The total working-capital calculation includes receivables, inventory, other assets, payables, customer funds, card-settlement payables, other liabilities and lease-liability cash effects. Core working capital excludes payment float and lease liabilities:

| TTM cash-flow component | Amount | Classification |
|---|---:|---|
| Core operating working-capital investment | (1,524) | Derived reinvestment |
| Increase in customer funds and card-settlement payables | 9,024 | Derived payment-float source |
| Lease-liability cash effect | (535) | Derived financing/lease effect embedded in reported working capital |
| Total working-capital source | **6,965** | Derived reconciliation |
| Loan-book investment | (8,285) | Separate identified reinvestment |
| Net loan borrowing | 5,259 | Separate financing source |

This distinction is necessary for the prescribed owner-cash bridge. Raw CFO benefits when user balances and settlement payables rise. MercadoLibre itself removes customer-related restricted balances and loan-book changes and adds fintech borrowing in its adjusted-free-cash-flow reconciliation. [2026 10-Q, pp. 63–64](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

The research-stage starting point for a later owner-cash calculation is therefore:

`TTM normalized net income + D&A – capex – core WC investment – loan-book investment + net borrowing`, with one-offs and the sustainable level of credit reinvestment still to be determined later. Payment-float cash, restricted assets, debt and separately valued excess assets must not be counted twice.

### Five-year history

`Correction to originally reported history:` The 2025 filing recast 2023’s presentation of financial results. Comparable 2023 revenue is $15.107 billion rather than $14.473 billion, and operating income is $2.207 billion rather than $1.823 billion; net income remained $987 million. The derived recast increases are $634 million and $384 million. Earlier ratios using the originally reported figures are wrong. The table below uses the recast figures. The company did not provide corresponding recasts for 2021–2022, creating a minor comparability limitation. [2025 10-K, Note 2 and segment table, pp. 85–87 and 107–109](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | Total WC investment/revenue | Core WC investment/revenue | Equity SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 7,069 | 42.51% | 6.24% | 1.17% | 8.91% | 2.89% | 0.01% | 15.82% | 0.014% |
| 2022 | 10,537 | 49.00% | 9.81% | 4.57% | 4.32% | 3.82% | (3.90%) | 7.22% | 0.009% |
| 2023 recast | 15,107 | 50.24% | 14.61% | 6.53% | 3.37% | 3.47% | (11.88%) | 1.54% | 0.007% |
| 2024 | 20,777 | 46.09% | 12.66% | 9.20% | 4.14% | 2.97% | (15.36%) | 6.92% | 0.000% rounded |
| 2025 | 28,893 | 44.50% | 11.08% | 6.91% | 4.59% | 2.83% | (20.50%) | 2.08% | 0.003% |

`Derived:` Margins and ratios use the filing figures in the calculation script. Negative working-capital investment means a cash source.

The SBC column is actual equity-settled restricted-share expense, not an estimate. MercadoLibre’s much larger long-term retention programs are cash-settled and already expensed: $167 million in 2023, $261 million in 2024, $303 million in 2025, and $235 million in 9M 2026. Neither restricted-share expense nor LTRP expense should be added back to owner cash. [2025 10-K, Note 15, pp. 123–126](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm); [2026 10-Q, Note 9, pp. 27–28](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

### Reportable segments

MercadoLibre’s reportable segments are geographic, not Commerce and Fintech. Its segment profit measure is direct contribution: external revenue less local segment costs, including shipping, carrier, credit losses, goods, collection fees, funding, salaries, marketing and hosting, but excluding corporate and indirect costs. [2025 10-K, Note 13, pp. 107–109](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).

| Segment | 2025 revenue | 2024 revenue | 2025 direct contribution | 2024 direct contribution |
|---|---:|---:|---:|---:|
| Brazil | 15,201 | 11,406 | 2,075 | 2,286 |
| Mexico | 6,475 | 4,664 | 1,171 | 854 |
| Argentina | 5,962 | 3,818 | 2,481 | 1,675 |
| Other countries | 1,255 | 889 | 176 | 117 |
| Corporate/indirect costs | — | — | (2,702) | (2,301) |
| Consolidated operating income | — | — | **3,201** | **2,631** |

Brazil’s direct contribution fell despite 33% reported revenue growth, consistent with heavier shipping, marketing and credit investment. Argentina’s unusually high contribution includes inflation, foreign-exchange and tax-regime effects and should not be treated as a steady consolidated margin benchmark.

### Current guidance

`Fact:` Neither the latest 10-Q nor the Q3 shareholder letter provides numerical revenue, earnings, margin or capex guidance.

The current commentary is qualitative:

- Management is investing in lower free-shipping thresholds, fulfillment capacity, affiliates and AI.
- Fulfillment square meters grew almost 20% sequentially in Q3.
- Brazil cost per shipment fell 5% year over year and 14% from Q1 2025, while net shipping margin fell about 200 basis points of GMV over the same period.
- September shipments of R$19–79 items using free/slow shipping became variable-contribution positive as a group.
- Management expressed confidence in its long-term margin trajectory.

These are management assertions and directional intentions, not formal guidance or forecast inputs. [Q3 2026 shareholder letter, pp. 1–5](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm).

### One-offs and discrete items

| Period | Item | Amount and income-statement location | Treatment for later normalization |
|---|---|---|---|
| 2021 | 2028 Notes repurchase | $49.2 loss in interest expense: $30 extinguishment loss plus $19 premium | Fact; non-recurring financing loss |
| 2021 | Digital-asset impairment | $8.647, approximately $9, in G&A | Fact; non-operating/discrete |
| 2022 | Digital-asset impairment | $12 expense, derived from cumulative impairment rising from $9 to $21; G&A | Derived; non-operating/discrete |
| 2023 | Brazil disputed-tax charges | Management called $351 one-off operating expense. The detailed filing identifies $261 in product/technology, $58 in cost of revenue, $1 in G&A and a $4 reversal of interest income, a $324 net P&L effect. The remaining $27 is not individually reconciled | Fact plus limitation; do not mechanically normalize more than can be reconciled |
| 2023 | Digital-asset accounting adoption | $14 gain in G&A | Fact; accounting-transition gain |
| 2023 | Debt repurchases | $14 gain in interest income from repurchasing $79 principal for $66 plus accrued interest | Fact; non-recurring financing gain |
| 2024 | Debt repurchases | $11 gain in interest income | Fact; non-recurring financing gain |
| 2024 | Digital assets | $25 fair-value gain in G&A | Fact; mark-to-market, outside core operations |
| 2025 | Equity investment impairment | $19, shown as a cash-flow adjustment; precise P&L caption not separately identified | Fact; Q4 2025 and therefore inside the TTM |
| 2025 | Debt repurchase | $1 gain in interest income | Fact; occurred in 9M 2025 and therefore cancels from the TTM bridge |
| 2025 | Loan sales | $2 total gain—$1 Mexico and $1 Argentina | Fact; financing activity, not necessarily non-recurring |
| 2025 | Digital assets | $10 fair-value gain in G&A | Fact |
| TTM | Digital assets | $3 loss, derived as FY2025 $10 gain + 9M26 zero – 9M25 $13 gain | Derived; outside core operations |
| TTM | Loan sales | $29 gain, derived as FY2025 $2 + 9M26 $28 – 9M25 $1 | Derived; separately identify because contracts are revolving funding arrangements |
| 9M 2026 | Impairment/restructuring/sale settlement | No separately disclosed impairment, restructuring charge or business-sale gain | Fact subject to filing disclosure limits |

Sources: [2021 10-K, pp. 35, 47 and Note 16](https://www.sec.gov/Archives/edgar/data/1099590/000156276222000049/meli-20211231x10k.htm); [2022 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1099590/000109959023000007/meli-20221231.htm); [2023 10-K, MD&A pp. 39–51 and Notes 2, 15 and 17](https://www.sec.gov/Archives/edgar/data/1099590/000109959024000008/meli-20231231.htm); [2025 10-K, cash-flow statement and Notes 4, 7 and 16](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm); [2026 10-Q, Notes 4 and 10](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

Argentina’s knowledge-economy benefits are time-boxed but recurring, not one-offs: income-tax benefits were $42 million, $33 million and $64 million in 2023–2025, and social-security benefits were $67 million, $24 million and $17 million. The regime is scheduled through December 31, 2029. [2025 10-K, Note 12, Tax incentives](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).

## Balance sheet, debt, excess assets and shares

### Debt and maturities

At September 30, 2026:

| Liability | Amount |
|---|---:|
| Current loans and financial liabilities | 6,909 |
| Non-current loans and financial liabilities | 6,281 |
| Gross financial debt | **13,190** |
| Current operating leases | 599 |
| Non-current operating leases | 2,365 |
| Company-defined total debt | **16,154** |

`Facts:` Financial debt comprised approximately $2.361 billion of bank borrowings, $233 million secured borrowings, $3.119 billion financial bills/deposit certificates, $586 million commercial notes, $116 million finance leases, $4.164 billion collateralized securities, $537 million carrying value of 2031 Notes, $742 million of 2033 Notes, $974 million of 2036 Notes, $325 million Argentine promissory notes and $33 million other facilities. Variable-rate debt was $8.860 billion and fixed-rate debt $4.330 billion.

Major fixed-rate notes mature as follows:

- $700 million originally issued at 3.125%, due January 14, 2031; carrying amount $537 million after repurchases.
- $750 million 4.9% Notes due January 15, 2033.
- $1 billion 5.85% Notes due September 14, 2036.
- The remaining 2026 Sustainability Notes principal and interest, $367 million, was repaid in January 2026.

Local bank, bill, note and securitization facilities mature from October 2026 through September 2031 depending on instrument; $6.909 billion is due within twelve months. The interim filing does not provide a single annual maturity ladder for all local instruments. [2026 10-Q, Note 10, pp. 29–31](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

### Cash and excess assets

| Item | Amount | Status |
|---|---:|---|
| Company-defined available cash | 4,010 | Fact |
| Available short-term investments | 2,740 | Fact |
| Available long-term investments | 1,376 | Fact |
| Total company-defined available assets | **8,126** | Fact |
| Minimum operating balance | **(3,500)** | Judgment |
| Gross excess cash/investments | **4,626** | Derived |
| Restricted cash | 14,559 | Excluded |
| Company-defined net debt, including leases | 8,028 | Fact |

The company’s available measure already excludes management-restricted cash, collateral and guarantee assets, VIE investments and cost-method equity securities. [2026 10-Q, MD&A net-debt reconciliation, pp. 61–62](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

`Judgment:` A $3.5 billion minimum operating balance is appropriate for this research stage because available cash alone was $3.410 billion at December 2025, the business is highly seasonal, local liquidity and regulatory needs are substantial, and the credit/logistics operations have expanded since then. It is not a regulatory-capital calculation.

`Limitation:` 88.1% of consolidated cash, restricted cash and investments was held by non-U.S. subsidiaries. The filing does not quantify the amount that can be distributed to the U.S. parent without tax, exchange-control or regulatory friction. The $4.626 billion is therefore gross excess, not proven distributable excess. Restricted cash, including assets supporting customer funds and securitizations, is excluded in full.

### Diluted shares

`Derived best-supported point count:` 50,696,802 cover-page shares outstanding on November 4, 2026 plus the Q3 incremental diluted effect of 112 shares—50,697,106 diluted less 50,696,994 basic—equals **50,696,914 diluted shares**.

The nine-month weighted-average diluted count was 50,697,234. The point count is preferable for a valuation-date denominator because share issuance and repurchases have been immaterial recently. [2026 10-Q, cover and p. 2](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

## Company investigation

### Business model

MercadoLibre operates geographically integrated commerce and fintech ecosystems.

Commerce earns from:

- Final-value percentage and flat transaction fees charged to marketplace sellers when sales close. Marketplace payment processing is generally bundled in the seller fee rather than charged separately.
- Shipping and fulfillment. Revenue is gross when MercadoLibre controls the service as principal and net when it acts as agent.
- First-party product sales, recognized when goods are delivered; first-party activity remains less than 10% of GMV.
- Advertising sold principally on clicks and impressions.
- Storage, fulfillment, classifieds, food delivery and MELI+ subscriptions.

Fintech earns from:

- Percentage fees for off-marketplace acquiring and payment processing.
- Merchant and consumer lending, credit cards and installment financing.
- Interest on cash and regulated investments, net of returns passed through to Brazilian users.
- Asset-management, card, insurance and other financial-service commissions.
- Mobile point-of-sale device sales.

Contracts are generally transactional or short-term. December 2025 contract liabilities were $133 million and were expected largely to be recognized in subsequent months, so conventional multi-year contracted backlog is not a major driver. [2025 10-K, Item 1 pp. 5–8 and Note 2, pp. 93–94](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000006/meli-20251231.htm).

The few operating drivers most relevant to owner cash are:

1. GMV, buyers, purchasing frequency and commerce monetization.
2. TPV, acquiring volume, fintech active users and financial-service monetization.
3. Shipping revenue per order versus carrier, energy, warehouse and automation cost.
4. Credit portfolio growth, NIMAL, charge-offs, funding cost and required loan-book reinvestment.
5. Advertising load and conversion, which monetize existing traffic with comparatively little physical capital.
6. Marketing, technology and customer-support spending needed to retain demand and manage fraud.
7. Payment-float growth and the portion restricted by regulation.
8. Capex and lease commitments needed to build logistics capacity.

### Industry structure and competitors

The company competes simultaneously with marketplaces, first-party and omnichannel retailers, social commerce, banks, digital wallets, payment networks, cash, lenders, logistics networks and digital-ad platforms. Principal named marketplace rivals include Amazon, Shopee, AliExpress, Shein and local omnichannel retailers; fintech rivals include incumbent banks, card networks and digital wallets. Google, Meta, Amazon and retailers compete for advertising budgets.

Entry is asymmetric. Launching a website or wallet is inexpensive, and the 10-K says users and merchants can switch or use multiple services. Reproducing the buyer/seller liquidity, fraud data, financial licences, country compliance and dense fulfillment network is much more expensive.

The best primary share evidence is dated:

- CADE’s government study reports 2022 Brazilian online-retail shares of 14.8% for MercadoLibre, 7.9% Amazon, 6.3% Shopee, 5.1% Magazine Luiza, 3.6% AliExpress and 3.3% Shein; “other” remained 53.6%. These are dated third-party estimates reproduced by a regulator, not current verified shares.
- Mexico’s competition investigator preliminarily found that Amazon and MercadoLibre together held more than 85% of seller-side sales and transactions during its 2022–2023 investigation, with seller-side HHI above 4,000. It found network effects, data, integrated logistics and seller inertia despite high and complex fees. The decision did not isolate MercadoLibre’s share.
- The Mexico proceeding closed in August 2025 without remedies, so the preliminary opinion is evidence of historical mechanisms, not a current adverse legal determination.
- MercadoLibre says it gained commerce and fintech share in Brazil, Mexico and Argentina in Q3 2026, but does not publish an independently verified country-share series.

Trade press reports an active warehouse-capacity race. InvestNews, citing Binswanger, reported MercadoLibre had leased 1.19 million square meters in Brazil since 2025, more than twice Shopee and six times Amazon, but also described rapid rival additions. The filing independently verifies $2.116 billion of signed but uncommenced warehouse leases, not the comparative square-meter claim. This supports both the installed-distribution advantage and its erosion channel.

Substitution threats include direct merchant sites, social-media selling, cash and incumbent bank products. MercadoLibre’s integrated experience reduces friction, but none prevents customers from using multiple platforms.

### Customers and suppliers

No customer accounted for more than 5% of revenue in 2023–2025. This removes single-customer concentration but also means MercadoLibre depends on the aggregate willingness of fragmented buyers, merchants and borrowers to remain active. Sellers set third-party product prices and can list elsewhere.

Customer lock-in is limited contractually. Buyers and sellers can multi-home, payment users can move balances, and revenue contracts are generally short. Historical Mexican regulator evidence showed seller inertia and majority single-homing in that market, but MercadoLibre’s own current risk disclosure emphasizes switching and multi-homing.

Important supplier and partner dependencies include:

- Local, generally non-exclusive carriers that transport most shipments.
- Payment networks, banks, funding institutions and investment funds.
- Cloud, hosting and AI infrastructure; AWS and Google are identified as major providers.
- Warehouse owners and scarce, well-located logistics sites.
- GOL under a ten-year air-logistics agreement.

September 2026 remaining commitments were $1.695 billion for two- and five-year cloud, technology and AI agreements; $263 million under the GOL agreement; $2.116 billion of warehouse leases not yet commenced, with two- to sixteen-year terms; and up to $441 million of secondary liability on vehicles subleased to carriers. These create operating leverage and access but also supplier, utilization and fixed-cost risk. [2026 10-Q, Note 8 pp. 26–27](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

### Unit economics

| Metric | 2023 | 2024 | 2025 |
|---|---:|---:|---:|
| Commerce revenue/GMV | 18.33% | 23.62% | 25.05% |
| Fintech revenue/TPV | 4.70% | 4.36% | 4.53% |
| GMV/item | $31.85 | $28.77 | $26.78 |
| Commerce revenue/item | $5.84 | $6.80 | $6.71 |
| GMV/unique buyer | $526.46 | $514.67 | $537.50 |

`Derived:` Commerce revenue and fintech revenue are divided by disclosed GMV, TPV, items and buyers.

These are diagnostic monetization ratios, not clean take rates:

- Commerce revenue includes gross first-party merchandise and shipping revenue, so revenue/GMV rises when the revenue mix shifts even without a higher marketplace fee.
- Fintech revenue includes credit interest and investment income, while TPV includes payment volume that may earn different economics.
- Buyers and food-delivery definitions changed beginning in Q2 2025.

Management says ecosystem users produce 70% more GMV than marketplace-only users, 90% more TPV than fintech-only users and three to four times single-vertical ARPU. It also reports roughly $1 monthly direct cost per active fintech user, excluding credit losses and funding costs. These are useful management cohort claims but not audited full-contribution economics. [Q3 letter, pp. 1 and 9](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm).

Credit economics are currently the most important missing unit:

| Credit measure | Dec. 2025 | Sept. 2026 |
|---|---:|---:|
| Gross on-balance-sheet loan portfolio | 12,508 | 17,884 |
| On-balance-sheet allowance | 3,143 | 4,844 |
| Allowance/gross loans | 25.1% | 27.1% |
| Unused card commitments | 9,001 | 14,892 |

Nine-month provision for doubtful accounts increased from $2.108 billion to $3.862 billion. NIMAL declined from 36.2% in 2023 to 28.2% in 2024, 22.4% in 2025 and 19.7% in 9M 2026. Q3 NIMAL was 20.1%; 15–90-day NPL was 7.0%; credit cards were 47% of the portfolio. Management says mature Brazilian card cohorts are NIMAL-positive while new cohorts begin loss-making, but it does not publish complete vintage cash returns or lifetime loss curves. [2026 10-Q, Note 4 pp. 13–16](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm); [Q3 letter, pp. 3–4 and 9](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000027/meli-20260930xex991.htm).

Consolidated ROE, calculated as net income divided by average equity, was 51.5% in 2024 and 36.0% in 2025. It is not ROIC: payment liabilities, debt, securitizations and a relatively small equity base materially affect it. The company does not disclose segment invested capital or full unit contribution, so a defensible country- or vertical-level ROIC cannot be established.

### Management and capital allocation

Founder Marcos Galperin is executive chair. Ariel Szarfsztejn became CEO on January 1, 2026 after leading commerce and Mercado Envios. Martín de los Santos is CFO; Osvaldo Giménez leads fintech; Daniel Rabinovich leads technology and operations. Szarfsztejn’s standalone CEO record is too short to assess, while Galperin’s record spans the buildout of the commerce, logistics and fintech ecosystem.

The 2025 annual incentive weights were constant-dollar revenue 40%, operating income 35%, adjusted TPV 10% and competitive NPS 15%. There was no explicit credit-loss, NIMAL, leverage or regulatory-capital metric. LTRPs are cash-settled and partly indexed to the stock price and financial performance, aligning participants with equity value but creating cash expense and stock-price sensitivity. [2026 proxy, Executive Compensation and annual incentive tables](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000010/meli-20260423.htm).

Five-year cash deployment, 2021–2025:

| Use/source | Amount |
|---|---:|
| Capex | 3,781 |
| Loan-book investment | 16,443 |
| Net loan borrowing | 8,659 |
| Share repurchases | 992 |
| 2021 equity issuance | approximately 1,520 |
| Cash acquisitions | 51 in 2021; 6 in 2024 |

The company has paid no regular dividend since Q1 2018. Capital allocation has emphasized logistics, technology and credit rather than acquisitions or shareholder distributions. Share repurchases were concentrated in 2021–2023 and were partly associated with convertible-note/capped-call management; the share count has since remained near 50.7 million.

This record produced substantial growth and high accounting ROE, but the return on the $16.443 billion of credit-book investment cannot be established from disclosed lifetime cohort data. The falling NIMAL and growing funding requirement make that an open question rather than evidence of capital-allocation success by itself.

### Governance and ownership

There is one common class with one vote per share and no majority controller.

- Baillie Gifford reported 3,784,477 shares, approximately 7.46%, in the 2026 proxy’s beneficial-ownership table.
- The Galperin Trust reported 3,400,136 shares, approximately 6.7%, on June 17, 2026, with shared voting/dispositive arrangements for estate planning. [Schedule 13D/A, Item 5](https://www.sec.gov/Archives/edgar/data/1099590/000143774926021169/xslSCHEDULE_13D_X02/primary_doc.xml).
- Other executives’ direct ownership is small relative to the founder trust and institutional holders.

The board has a policy requiring review of related-person transactions above $120,000. The 2025 10-K discloses director and officer indemnification agreements and the former advisory arrangement with director Stelleo Tolda, which terminated in September 2024. It does not disclose a material ongoing operating transaction with the founder.

Ernst & Young/Pistrelli issued an unqualified 2025 financial-statement and internal-control opinion. The critical audit matter was the allowance for doubtful accounts, reflecting the judgment in CECL scenarios and overlays. There were no disclosed material weaknesses or auditor disagreements. The 2023 recast was a financial-results presentation change, not a restatement of net income.

### Litigation and regulation

At September 30, 2026, MercadoLibre had $179 million of accrued proceeding-related liabilities net of judicial deposits and up to $768 million of management-estimated reasonably possible, unaccrued losses. [2026 10-Q, Note 8 pp. 24–26](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

Material items include:

- Brazil–Argentina withholding tax: $664 million gross provision and $625 million judicial deposits, including $157 million interest, leaving $39 million net balance-sheet exposure. An additional $6 million differential was considered reasonably possible. Appeals remain pending.
- Exclusion of ICMS tax benefits from PIS/COFINS: the Brazilian Supreme Court reached a favorable constitutional ruling on October 7, 2026, but the final decision and its application were not complete at the filing date. The company had not recognized a gain.
- ICMS tax-benefit dispute under other federal taxes: $187 million was disputed and unaccrued at September 2026.
- Buyer protection: maximum contractual payment volume potentially eligible for claims was $9.182 billion, but the recorded provision was $22 million; management says the maximum is not representative of expected loss.
- Mexico competition: the historical marketplace proceeding closed in August 2025 without remedies. Competition and bundling remain regulatory risks rather than present liabilities.
- Brazil’s dual-VAT transition, expected to run through 2033, introduces split-payment and implementation uncertainty.
- Fintech subsidiaries are subject to payment, banking, lending, AML, consumer-protection, capital, custody and data rules across Brazil, Argentina, Mexico, Chile, Peru, Colombia and Uruguay.
- Privacy, cybercrime, marketplace product liability, intellectual-property complaints, counterfeit goods and seller tax compliance can impose platform liability or remediation cost.

The regulatory position is two-sided: licences and compliance infrastructure facilitate market access, but customer balances are restricted, and licence revocation, price controls, interoperability, data portability or capital requirements can reduce the economic benefit.

### Outside views and contrary evidence

Outside material was used only to surface issues, not to choose forecasts or probabilities.

- Procon SP recorded 5,732 substantiated complaints against Grupo Mercado Livre in 2024, fourth in its ranking, up 54.6% from 3,708. Sixty-two percent related to products, with non-delivery/delay most frequent; its resolved/attended index was 29.4%, versus Amazon’s 41.9% in the cited comparable category. This is primary regulator evidence against treating trust and service quality as unqualified. It cannot establish a complaint rate because Procon provides no denominator of MercadoLibre transactions.
- A Reddit account-suspension post describes inability to reach human support and uncertainty about purchase refunds. It is unverified and self-selected, but its topic is consistent with Procon’s documented support, fraud and dispute complaints and the filing’s stated reputation risk.
- Glassdoor showed 3.9/5 across 565 self-selected reviews, 78% recommending the company, with 3.5/5 work-life balance. The mix of strong learning/engineering comments and complaints about pace, communication and promotion suggests an execution topic, not a fact about company-wide culture.
- InvestNews describes aggressive rival warehouse expansion. The filing’s $2.116 billion of future warehouse leases verifies MercadoLibre’s capacity build, while the article provides a lead that Amazon and Shopee are attempting to reproduce it.

## Competitive-advantage assessment

The integrated ecosystem has real barriers, but “leadership,” growth, scale, robots, liquidity and management quality are not themselves moats. The mechanism must produce a benefit, prevent appropriation by rivals or customers, and have an identifiable end condition.

Evidence against durability is material:

- Rival entry and imitation attack the network, logistics and data advantages.
- Customer multi-homing and low contractual switching costs attack demand captivity.
- Data portability, privacy rules and interoperability attack the data advantage.
- Complaints, fraud and weak resolution attack brand and trust.
- Regulation, capital rules and licence revocation attack regulatory standing.
- Capacity underutilization, energy costs and scarce logistics sites attack distribution economics.
- Credit execution failures can weaken the commerce-fintech flywheel even if the marketplace remains strong.

## Required concluding tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue and financial income | 28,893 | 29,764 | 20,134 | **38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Total working-capital investment; negative is a source | (5,923) | (3,589) | (2,547) | **(6,965)** |
| Core operating working-capital investment | 602 | 1,472 | 550 | **1,524** |
| Separate loan-book investment | 6,659 | 6,212 | 4,586 | **8,285** |
| Separate net loan borrowing | 2,962 | 3,860 | 1,563 | **5,259** |

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Brazil | 15,201 | 11,406 | 2,075 direct contribution | 2,286 direct contribution |
| Mexico | 6,475 | 4,664 | 1,171 direct contribution | 854 direct contribution |
| Argentina | 5,962 | 3,818 | 2,481 direct contribution | 1,675 direct contribution |
| Other countries | 1,255 | 889 | 176 direct contribution | 117 direct contribution |
| Unallocated corporate and indirect costs | — | — | (2,702) | (2,301) |
| Consolidated | **28,893** | **20,777** | **3,201 operating income** | **2,631 operating income** |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Integrated commerce–fintech user network | Whole company | Network effects | Retained demand, lower acquisition cost and repeated monetization across marketplace, payments, credit and ads | More buyers attract sellers; seller assortment attracts buyers; commerce brings users and transaction data to payments, while payments/credit increase commerce utility. Mexican regulator historically documented cross-side effects and seller inertia | Ends if multi-homing becomes dominant, a subsidized rival reaches comparable critical mass, trust fails, or regulation requires unbundling/interoperability | Outcome-dependent |
| Installed fulfillment and managed-logistics ecosystem | Whole company | Distribution and ecosystem control | Faster delivery, higher conversion, better inventory positioning and potential density-based unit-cost reduction | Existing fulfillment centers, cross-docks, routes, automation, carrier integration and signed warehouse/air capacity take time and sunk investment to reproduce | Ends as rivals reproduce local density, scarce sites cease to matter, capacity remains underused, or regulation forces equal logistics access | Outcome-dependent |
| Cross-vertical transaction, payment, fraud, logistics and credit data | Whole company | Proprietary data and evidence base | Better search, advertising attribution, fraud screening and underwriting; lower acquisition friction | Integrated first-party histories generated across marketplace, payments and fulfillment are unavailable to a standalone entrant at equivalent scale and recency | Ends through portability/open-finance mandates, privacy restrictions, model failure, technology change or rivals accumulating equivalent histories | Outcome-dependent |
| Marketplace/payment trust, buyer protection and established brand | Whole company | Brand, trust and reputation | Customer preference and willingness to transact, store funds and accept marketplace counterparties | Long operating history, buyer protection and accumulated transaction reputation; management reports leading Brazil fintech NPS and Mexican evidence showed seller persistence | Ends after fraud, security or service failures, sustained poor complaint resolution, or rivals establish equal trust; Procon evidence shows this erosion channel is active | Outcome-dependent |
| Existing regulated fintech permissions and compliance infrastructure across countries | Whole company | Regulatory and reimbursement standing | Legal ability to provide payments, accounts, acquiring, credit and investment services and to offer an integrated suite | Issued country permissions plus installed compliance, AML, capital, reporting and operational infrastructure deter lightly capitalized new entrants, although they do not stop licensed banks or well-funded fintechs | Ends at revocation, adverse rule change, mandatory open access, price control or displacement by already licensed competitors | Structural, but limited against incumbent regulated rivals |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Revenue growth, regional leadership, GMV, TPV, buyers, MAUs and market share | Result mistaken for cause | Evidence of current position; underlying network, logistics and data mechanisms are classified separately |
| Latin American ecommerce and financial-services underpenetration | Market opportunity | Industry demand and later operating assumptions; it also attracts entrants |
| Lower cost per shipment and 70% robotic picking productivity claim | Product merit/capability claim; no rival-matched comparison and shipping margin declined | Cost evidence and execution question |
| AI search, support, advertising and productivity tools | Product merit/capability claim; cloud, open-source models and talent are available to rivals | Operating efficiency and execution |
| Credit underwriting and cohort maturation | Capability claim; NIMAL is falling and full lifetime cohort returns are undisclosed | Credit-loss, reinvestment and funding analysis |
| MELI+ subscription and free shipping by themselves | Switching cost not demonstrated: users can cancel and multi-home | Customer acquisition, retention and shipping economics |
| Customer funds and payment float | Structural funding advantage not established: much is restricted, returns are partly passed to users, and regulated rivals can gather balances | Working capital, liquidity and investment income; never excess cash |
| Scale and installed base | Result mistaken for cause | Network, distribution and proprietary-data mechanisms only |
| Patents, trademarks and generic IP references | Protected-IP barrier not evidenced; no material issued patent or exclusivity period shown to block rivals | Legal risk and brand identification, not terminal return |
| Prime warehouses or carriers as a cornered resource | Rival warehouse expansion and non-exclusive carrier arrangements show access is not exclusive | Supplier, lease and logistics-capacity risk |
| Cloud, card-network, bank and carrier partnerships | Support rivals can obtain | Supplier concentration, funding and operational risk |
| Liquidity and multi-country diversification | Cushion or diversification | Balance-sheet resilience and country-risk analysis |
| Founder record, engineering talent and culture | Capability claim; no result rivals demonstrably cannot match | Management and execution assessment |
| First-mover status and competitors’ temporary weaknesses | Head start or rival weakness | Historical context; only current network, data and distribution barriers qualify |
| First-party sales, food delivery and new financial products | Product merit or contingent/unproven | Operating mix and later outcome investigation |
| Advertised product quality, speed or convenience | Product merit unless protected by a classified barrier | Revenue, retention and cost assumptions |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Are commerce share gains durable after subsidies and free-shipping investment? | Management reports gains in all three main countries, but users can multi-home; CADE’s last comparable Brazil shares are from 2022, and InvestNews documents Shopee/Amazon warehouse expansion | Independent country-level GMV share, repeat-purchase and seller-retention cohorts, and contribution after shipping/marketing by cohort |
| Do recent credit-card and consumer-loan cohorts earn attractive lifetime returns? | Portfolio reached nearly $18 billion; NIMAL fell to 19.7%, allowance/gross loans rose to 27.1%, and unused commitments reached $14.892 billion; management says mature Brazil cohorts are profitable | Vintage originations, lifetime charge-offs, revolver rates, funding cost, acquisition cost and capital consumption by product and country |
| Does logistics investment lower full—not merely variable—cost per shipment? | Brazil cost per shipment fell, but shipping margin fell about 200 bps of GMV and fulfillment capacity rose nearly 20% sequentially | Country-level contribution per shipment including depreciation, leases, overhead and utilization for mature versus new facilities |
| How much of available cash is distributable excess? | Company-defined available assets are $8.126 billion; 88.1% of consolidated cash/investments is at non-U.S. subsidiaries and regulatory/country restrictions are not quantified | Legal-entity liquidity, regulatory-capital requirements, encumbrances, tax leakage and parent-accessible cash by country |
| What is the true commerce and fintech take rate and contribution margin? | Commerce revenue/GMV and fintech revenue/TPV mix gross product sales, shipping, investment income and credit; reportable segments are geographic | Net marketplace fees, shipping contribution, advertising contribution, payment take rate and credit contribution disclosed separately |
| Can brand and trust withstand support, fraud and delivery complaints? | Management reports leading NPS, but Procon recorded 5,732 substantiated complaints and 29.4% resolution in 2024 | Complaint rates per transaction and active account, independent NPS by product/country, fraud loss rates and time-to-resolution |
| Will proprietary data remain exclusive enough to improve economics? | Integrated transaction histories support underwriting and advertising, but open-finance, privacy and portability rules can reduce exclusivity | Regulatory decisions, measured model lift versus alternative data and evidence rivals cannot reproduce the result |
| What is the final cash effect of Brazil’s tax disputes and VAT transition? | $664 million IRRF provision is largely matched by judicial deposits; $768 million aggregate reasonably possible cases are unaccrued; the favorable PIS/COFINS decision was not final at filing | Final appellate decisions, published STF implementation, refund/offset mechanics and company quantification of VAT-transition costs |
| Will the CEO transition preserve execution discipline while controlling credit and fixed-capacity risk? | Ariel Szarfsztejn became CEO in January 2026; incentives emphasize revenue and operating income without an explicit credit-risk metric | Several reporting periods of cohort credit returns, capacity utilization, service quality, capital discipline and any revised incentive metrics |