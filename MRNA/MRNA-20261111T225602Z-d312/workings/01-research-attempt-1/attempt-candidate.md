# Moderna, Inc. (Nasdaq: MRNA) — Research

## Scope and evidence

**Valuation date:** November 11, 2026, obtained from PowerShell `Get-Date` in America/Chicago. No market quote, analyst estimate, rating, price target, consensus forecast or reverse DCF was used.

**Security:** Moderna, Inc. common stock, par value $0.0001 per share, listed on the Nasdaq Global Select Market under **MRNA**. Moderna has one publicly traded common class and no controlling dual-class structure. The latest filing reported 404,620,975 shares outstanding on October 30, 2026. [Moderna/SEC, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Unless otherwise stated, monetary amounts are USD millions. Labels are:

- **Fact:** directly sourced.
- **Derived:** reproduced from sourced inputs.
- **Judgment:** analytical choice, not a company-reported fact.

The reproducible calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261111T225602Z-d312/workings/01-research-baseline.ps1).

### Source register

All sources below were retrieved November 11, 2026 at approximately 17:07 CST.

- Moderna/SEC, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm): cover; financial statements pp. 6–11; revenue pp. 14–15; inventory p. 21; debt pp. 25–27; contingencies pp. 27–29; EPS p. 32; MD&A pp. 37–39.
- Moderna/SEC, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm): pp. 1–3, guidance, pipeline results and subsequent GSK settlement.
- Moderna/SEC, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm): business and IP pp. 28–31; risks pp. 55–56; MD&A pp. 91–92; statements pp. 103–107; revenue/customer concentrations pp. 108–111; cost charges p. 125; commitments p. 131; controls pp. 140–142.
- Moderna/SEC, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm): MD&A p. 91 and consolidated financial statements.
- Moderna/SEC, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000015/mrna-20231231.htm): MD&A p. 93 and consolidated financial statements.
- Moderna/SEC, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm): consolidated statements pp. 115 and 119 and cost-of-sales notes/MD&A.
- Moderna/SEC, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm): governance pp. 11 and 17; related parties p. 33; compensation pp. 46–72; beneficial ownership pp. 77–79.
- Moderna/SEC, [September 30, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1682852/000119312526408289/d18337d8k.htm): Juan Andres’s appointment as chief operating officer.
- CDC, [COVID-19 vaccination guidance](https://www.cdc.gov/covid/hcp/vaccine-considerations/overview.html): available vaccine types, current recommendations and lack of preferential product recommendation.
- CDC, [RSV vaccine guidance for adults](https://www.cdc.gov/rsv/hcp/vaccine-clinical-guidance/adults.html): one-dose recommendation, available products and mRESVIA efficacy over time.
- FDA, [Spikevax product page](https://www.fda.gov/vaccines-blood-biologics/spikevax): indication, seasonal formulation and myocarditis warning.
- Pfizer/SEC, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/78003/000007800326000026/pfe-20251231.htm): Comirnaty and Abrysvo revenue and BioNTech economics.

Outside sources used only to surface contrary leads were [Glassdoor’s Moderna reviews](https://www.glassdoor.com/Reviews/Moderna-Reviews-E453959.htm), [a biotechnology-worker Reddit discussion](https://www.reddit.com/r/biotech/comments/1n2ipuw/offer_from_moderna/), [Fierce Biotech’s discussion of Moderna’s R&D reduction](https://www.fiercebiotech.com/biotech/moderna-rd-spend-drops-31-2025), and [a bullish retail-investor discussion](https://www.reddit.com/r/wallstreetbets/comments/1xrx1ly/mrna_is_a_money_printer/). Anonymous claims were not treated as facts.

## Baseline financial inputs

### Trailing twelve months

TTM is:

> fiscal 2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025.

The bridge uses the filed income and cash-flow statements. Working-capital investment is the negative of the cash-flow-statement subtotal for operating asset and liability changes: a negative investment is a cash release. [2025 10-K, pp. 103–107](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q, pp. 6–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

### Owner cash flow

The required bridge, including other identified reinvestment, is:

```text
TTM net income attributable to common                  $(2,789)
+ D&A                                                      257
- capex                                                    185
- working-capital investment                             (280)
- acquired intangible investment                            74
Owner cash before net borrowing                        $(2,511)

+ new debt less repayments                               3,600
Owner cash after net borrowing                          $1,089
```

All amounts are **derived**. The working-capital line is subtracted as `−(−280)`, adding the $280 million release.

SBC of $464 million is already expensed in net income and is therefore **not added back**. The apparent positive owner cash after borrowing is financing, not normalized operating economics. It also precedes the $329 million capped-call purchase and $43 million of convertible issuance costs, which are separately reported financing transactions. [Q3 2026 10-Q, cash-flow statement and Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

### Five-year history

All ratios below are **derived** from the filed statements. Moderna reports one operating and reportable segment, so there is no separate segment-margin history to reconcile.

| Fiscal year | Revenue | Operating margin | Net margin | D&A / revenue | Capex / revenue | WC investment | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $18,471 | 72.0% | 66.1% | 1.3% | 1.5% | $(1,308) | (7.1%) | 0.8% |
| 2022 | 19,263 | 48.9% | 43.4% | 1.8% | 2.1% | 3,455 | 17.9% | 1.2% |
| 2023 | 6,848 | (61.9%) | (68.8%) | 9.1% | 10.3% | (689) | (10.1%) | 4.5% |
| 2024 | 3,236 | (121.9%) | (110.0%) | 5.8% | 32.5% | 78 | 2.4% | 13.3% |
| 2025 | 1,944 | (158.1%) | (145.2%) | 11.1% | 9.9% | (233) | (12.0%) | 24.8% |

Sources: [2022 10-K, pp. 115 and 119](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm); [2024 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm); [2025 10-K, pp. 103–107](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

The history spans both the pandemic profit peak and the post-pandemic contraction. It also shows why a single historical margin is not a reliable normalized starting point: revenue fell 90% from 2022 to 2025 while shared R&D and manufacturing capacity remained large.

### Current company guidance

For fiscal 2026, management guided to:

- Revenue growth of 15%–25% over 2025.
- Cost of sales of approximately $1.7 billion, including approximately $0.9 billion from the Arbutus/Genevant settlement.
- R&D of approximately $2.7 billion.
- SG&A of approximately $1.0 billion.
- Capex of approximately $0.2 billion.
- Year-end cash and investments of $8.1–$8.3 billion, including convertible financing and with no further credit-facility draw assumed.

[Moderna Q3 2026 earnings release, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

Applying the growth range to 2025 revenue produces **derived** 2026 revenue of $2,235.6–$2,430.0 million and implied fourth-quarter revenue of $388.6–$583.0 million after subtracting reported nine-month revenue of $1,847 million. This guidance is a company estimate, not an analytical outcome assumption.

## Non-recurring and normalization items

| Period | Item and statement line | Amount | Treatment |
|---|---|---:|---|
| TTM | Arbutus/Genevant settlement and associated royalties in cost of sales | $890 | Identified non-recurring settlement expense; $74 of settlement consideration was recorded as an intangible asset and separately deducted as reinvestment. A further contingent payment of up to $1.3 billion may become due depending on appeal results and was not accrued. |
| TTM | Inventory write-downs in cost of sales | 277 | Derived as $291 FY25 + $133 9M26 − $147 9M25. Recurs across years, so wholesale removal is only a mechanical upper bound, not a normalized assumption. |
| TTM | Unutilized capacity and wind-down charges in cost of sales | 97 | Derived as $93 + $54 − $50. Recurrent during resizing. |
| TTM | Firm purchase commitment losses | 0 | Derived as $24 + $0 − $24. |
| 2025 | Inventory write-downs; unused-capacity/wind-down; firm purchase commitments | 291; 93; 24 | Cost of sales. |
| 2025 | Equity-investment loss | 8 | Other expense; market/investment-specific rather than core product economics. |
| 2024 | Inventory write-downs; unused-capacity/wind-down; firm purchase commitments | 495; 368; 60 | The $368 million includes approximately $238 million of manufacturing termination costs; do not add both. |
| 2024 | Loss on investments | 56 | Other expense; includes $52 million of equity-investment loss. |
| 2024 | Two priority-review vouchers acquired for R&D | Not separately disclosed | Non-recurring expenditure exists, but the filing does not provide an amount that can be removed reliably. |
| 2023 | Inventory write-downs; unused-capacity/wind-down; purchase/cancellation charges | 2,200; 981; 205 | Cost of sales. The company’s approximately $1.6 billion “strategic resizing” description is embedded in these categories and is not additive. |
| 2023 | Gavi deferred-revenue recognition | Approximately 600 | Included in product sales; not evidence of recurring demand. |
| 2023 | Loss on investments | 72 | Other expense. |
| 2022 | Inventory write-downs; purchase/cancellation charges; unused-capacity/wind-down | Approximately 1,300; 725; 677 | Cost of sales following demand revisions. |
| 2022 | NIH catch-up royalty | 400 | Cost of sales; related to prior-period product sales. |
| 2022 | Merck option exercise and AstraZeneca termination revenue | 250; 76 | Collaboration revenue, non-recurring. |
| 2022 | Moderna Foundation endowment | 50 | SG&A. |
| 2021 | Benefit from inventory manufactured before capitalization began | Approximately 200 | Cost of sales was approximately $0.2 billion below a fully costed basis because some pre-launch inventory had already been expensed. |

Sources: [2022 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285223000011/mrna-20221231.htm); [2023 10-K, MD&A p. 93](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000015/mrna-20231231.htm); [2024 10-K, MD&A p. 91](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm); [2025 10-K, MD&A pp. 91–92 and Note 7](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q, pp. 21 and 27–29 and MD&A pp. 37–39](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

No additional separately quantified material disposal gain, broad restructuring line or legal settlement was found in the reviewed five-year statements. That does not mean every restructuring cost is removable: several are embedded in normal functional expenses or recurring capacity charges.

### Mechanical TTM product economics

From filed gross sales, provisions, product sales and cost of sales:

| Measure | Derived amount |
|---|---:|
| Gross product sales | $4,122 |
| Chargebacks, rebates, discounts, returns and other provisions | (1,757) |
| Net product sales | 2,365 |
| Gross-to-net leakage | 42.6% |
| Reported cost of sales | 1,818 |
| Reported product gross margin | 23.1% |
| Gross margin excluding $890 settlement expense | 60.8% |
| Gross margin excluding settlement, inventory write-downs, capacity/wind-down and firm-purchase losses | 76.6% |
| Operating loss / total revenue | $(2,930) / 52.525 = (116.0%) |

The 76.6% figure is a **mechanical upper bound**, not a normalized forecast. Inventory expiry and capacity costs have recurred in multiple years and therefore cannot automatically be treated as zero.

## Balance sheet, debt and excess assets

At September 30, 2026:

| Item | Amount | Classification |
|---|---:|---|
| Cash and cash equivalents | $1,195 | Fact |
| Current investments | 3,976 | Fact |
| Non-current investments | 2,805 | Fact |
| Total cash and investments | 7,976 | Derived |
| Restricted cash | (1) | Fact; excluded |
| Minimum operating balance | (2,500) | Judgment |
| Excess cash and investments | 5,475 | Derived |
| Debt principal | (3,600) | Fact/derived |
| Net excess assets after debt | $1,875 | Derived |

Source: [Q3 2026 10-Q, balance sheet and Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The **$2.5 billion minimum operating balance is a judgment**, not a legal requirement. It is approximately half a year of the current R&D, SG&A, manufacturing and capex run-rate, allows for seasonal receivables and inventory, and is far above the credit agreement’s $500 million minimum-liquidity covenant, which rises to $750 million if drawings exceed $1 billion. It remains materially below the $8.135 billion held at December 2025 and $7.976 billion at September 2026.

Debt consists of:

- **$600 million secured term loan**, due November 24, 2030. The rate was 9.23% at September 30, 2026. A further $900 million was undrawn, with $400 million availability scheduled through November 2027 and $500 million through November 2028 subject to milestones.
- **$3.0 billion of 0% convertible senior notes**, due March 1, 2032. The initial conversion rate is 4.7487 shares per $1,000 principal, equivalent to approximately 14.246 million shares at a $210.58 conversion price. Conversion conditions had not been met at the filing date.
- Moderna spent $329 million on capped calls covering approximately 14 million shares, with a stated cap price of $392.62. This reduces potential dilution in a range but does not eliminate the debt claim.

## Share count

The selected baseline count is **428.621 million diluted shares**, a judgment comprising:

```text
404.620975 million cover-page shares on October 30, 2026
+24.000000 million equity-award dilution from the latest profitable quarter
=428.620975 million selected diluted shares
```

The Q3 EPS calculation used approximately 401 million basic shares, 24 million equity-award shares and five million prorated convertible-note shares. The nine-month loss made approximately 37 million equity awards and 14 million note shares anti-dilutive. [Q3 2026 10-Q, Note 15 p. 32](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The convertible is retained as debt in the baseline; adding its full shares as well would double-count the claim. Full conversion is therefore shown only as a **sensitivity**:

- Convertible sensitivity: 14.246 million shares.
- Fully converted sensitivity before capped-call adjustment: 442.867 million shares.

A definitive valuation must consistently choose debt treatment or conversion treatment based on the applicable outcome and share price.

## Company investigation

### Business model

Moderna reports one segment built around an mRNA medicines platform. As of September 30, 2026, the filing listed five approved products: the Spikevax and mNEXSPIKE COVID-19 vaccines, mRESVIA for RSV, mFLUSIVA for influenza, and approved COVID/flu combination products in certain jurisdictions that had not yet been commercialized. [Q3 2026 10-Q, Note 1 p. 12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Nine-month 2026 product sales included $1.680 billion from COVID products and $39 million from RSV; mFLUSIVA revenue following its September limited launch was immaterial. Thus the business remained overwhelmingly dependent on seasonal COVID demand despite the larger approved-product count. [Q3 2026 10-Q, revenue note and MD&A pp. 14–15 and 37–38](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Revenue mechanisms are:

- **United States:** sales primarily through wholesalers and distributors, recognized on delivery and reported net of chargebacks, rebates, discounts, returns and other provisions. Payment terms generally run 30–60 days.
- **International:** direct government contracts, distributors and local-manufacturing arrangements. Some arrangements pay for stand-ready obligations or technology transfer as well as doses.
- **Collaborations:** cost sharing, milestones, royalties and profit sharing. Under the Merck intismeran collaboration, development costs and eventual worldwide profit or loss are generally shared 50/50; Moderna handles individualized manufacturing while Merck supplies clinical and commercial capabilities.
- **Government and grant funding:** reimburses specified research or preparedness activity but is not equivalent to recurring product demand.

The principal owner-cash drivers are seasonal dose volume, market share, net price after gross-to-net deductions, inventory expiry, manufacturing utilization, R&D and SG&A, capex, and the collection of large seasonal receivables.

### Customers and channel power

2025 revenue concentration was 15% from FFF Enterprises, 13% from the Canadian government and 11% from Cardinal Health. Year-end receivables were also concentrated: Canada represented 33%, Mexico distributor Medistik 29%, and Boryung 17%. In prior years the mix shifted sharply—for example, the United Kingdom represented 16% of 2024 revenue and 65% of year-end receivables, while Japan represented 21% of 2023 revenue. [2025 10-K, Note 2 pp. 108–111](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

This concentration gives governments and large distributors meaningful bargaining and collection power. Gross-to-net provisions equal to 42.6% of TTM gross product sales are direct evidence that list or gross sales do not translate into comparable cash economics.

COVID vaccination is repeat-seasonal but not contractually recurring. RSV vaccination is currently a one-time dose rather than an annual dose, so it consumes eligible demand instead of creating subscription-like retention. [CDC, RSV clinical guidance](https://www.cdc.gov/rsv/hcp/vaccine-clinical-guidance/adults.html).

### Suppliers and partners

Moderna discloses dependence on single-source or limited-source suppliers for certain raw materials, equipment and services. Changing suppliers may require process work, regulatory qualification and validation, making disruption costly in time. However, suppliers’ scarcity also gives them bargaining power; it is not automatically Moderna’s moat. [2025 10-K, risk factors pp. 55–56](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

At December 2025, Moderna had approximately $411 million of non-cancellable raw-material and manufacturing commitments through 2029 and approximately $1.0 billion of R&D and other commitments through 2032. [2025 10-K, Note 12 p. 131](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

Merck is a particularly important partner for intismeran because the program depends on Keytruda, Merck’s oncology development infrastructure and a shared commercialization framework. Moderna’s net Merck collaboration expense was $407 million in 2025, $390 million in 2024 and $184 million in 2023. [2025 10-K, collaboration note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

### Unit economics and return on capital

Moderna does not disclose commercial dose counts, product-level contract prices, acquisition costs, product assets or full product-level expenses. Consequently, per-dose contribution margin, customer lifetime value and product-level ROIC cannot be established from primary evidence.

The best supportable current unit-economics bridge is the TTM product calculation:

- $4.122 billion gross sales became $2.365 billion of net product sales.
- Reported product gross margin was 23.1%.
- Excluding the Arbutus settlement, it was 60.8%.
- Removing every identified settlement, inventory and capacity charge raises the mechanical figure to 76.6%, but those operating charges have repeatedly recurred.
- Shared R&D and SG&A still produced a $2.930 billion TTM operating loss and $2.511 billion owner-cash outflow before borrowing.

Manufacturing scale was highly profitable when pandemic volume filled capacity, but the subsequent write-downs and unused-capacity charges show that fixed capacity reverses into poor unit economics when demand falls. Current evidence therefore does **not** demonstrate a durable unit-cost advantage.

### Industry and competitors

COVID vaccines are supplied by several technologically distinct competitors. CDC currently lists Moderna and Pfizer-BioNTech mRNA vaccines alongside protein-based alternatives and does not give one manufacturer a general preferential recommendation. [CDC, COVID vaccine guidance](https://www.cdc.gov/covid/hcp/vaccine-considerations/overview.html).

Pfizer reported 2025 Comirnaty revenue of $4.367 billion versus Moderna’s $1.810 billion of COVID product sales. These are not exact market-share figures because geography, channel accounting and BioNTech economics differ, but they establish the presence of a larger-scale rival. Pfizer and BioNTech generally share Comirnaty gross profit 50/50. [Pfizer 2025 10-K](https://www.sec.gov/Archives/edgar/data/78003/000007800326000026/pfe-20251231.htm); [Moderna 2025 10-K, revenue note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

Moderna’s proxy cited mNEXSPIKE as 24% of US retail COVID vaccinations in 2025 and nearly one-third of vaccinations in people aged 65 and over, based on IQVIA data. That is evidence of commercial adoption, but it is neither total-company market share nor evidence of customer lock-in. [2026 proxy, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm).

In adult RSV, current competitors include GSK’s Arexvy, Pfizer’s Abrysvo and Moderna’s mRESVIA; CDC expresses no product preference. Pfizer reported $1.033 billion of 2025 Abrysvo revenue versus Moderna’s $8 million of mRESVIA revenue. CDC reports that mRESVIA efficacy declined from approximately 80% at four months to 56% at 12 months and 34% at 18 months, with no real-world effectiveness estimate yet. [CDC RSV guidance](https://www.cdc.gov/rsv/hcp/vaccine-clinical-guidance/adults.html); [Pfizer 2025 10-K](https://www.sec.gov/Archives/edgar/data/78003/000007800326000026/pfe-20251231.htm); [Moderna 2025 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

Seasonal influenza is entrenched, with Sanofi, GSK and CSL Seqirus among the established manufacturers. Moderna’s limited late-season mFLUSIVA launch provides too little evidence to determine durable share or economics.

Industry entry requires clinical evidence, FDA or foreign approval, cGMP manufacturing, pharmacovigilance and distribution. Those barriers deter new entrants but do not stop established vaccine companies. Substitution threats include rival mRNA products, conventional protein vaccines and—for disease burden rather than vaccination directly—antiviral treatments and changing public-health recommendations.

### Management and capital allocation

Stéphane Bancel has served as CEO since 2011; Stephen Hoge is president; James Mock was CFO in the latest filing. Juan Andres became chief operating officer on October 5, 2026 after previously leading manufacturing and technical operations. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [September 2026 8-K](https://www.sec.gov/Archives/edgar/data/1682852/000119312526408289/d18337d8k.htm).

Management’s record is mixed:

- It converted the mRNA platform into unusually large 2021–2022 profits and successfully brought products through emergency and full regulatory pathways.
- Revenue then fell from $19.263 billion in 2022 to $1.944 billion in 2025, with large inventory, capacity and purchase-commitment losses.
- During 2021–2025, Moderna spent **$17.806 billion on R&D**, **$2.634 billion on capex**, and **$5.339 billion on repurchases**. These are derived totals from the filed cash-flow statements.
- Repurchases included $857 million in 2021 and $3.329 billion in 2022, but outstanding shares later increased from approximately 382 million at the end of 2023 to 404.6 million in October 2026. Repurchases therefore did not prevent subsequent dilution.
- Moderna has paid no dividend.
- TTM SBC reached $464 million, or approximately 18.4% of TTM revenue, while remaining fully expensed in owner earnings.
- The company subsequently raised $600 million of expensive secured debt and $3.0 billion of convertible debt to extend liquidity.

The proxy reported 2025 CEO compensation of $19.932 million, with approximately 91% of target compensation at risk. Corporate performance was scored at 170%, producing a $4.302 million CEO cash bonus. Equity and pipeline metrics create alignment, but awarding 170% while revenue continued falling and the company remained deeply loss-making is a **governance judgment concern**, even if the board’s cost and pipeline targets were met. [2026 proxy, compensation pp. 46–72](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm).

### Governance and ownership

As of March 9, 2026:

- Bancel beneficially owned approximately 30.652 million shares, or 7.6%, including exercisable options.
- FMR held 10.4%, Vanguard 9.8%, BlackRock 6.4% and Baillie Gifford 5.2%.
- Directors and executive officers as a group held 10.8%.

[2026 proxy, pp. 77–79](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm).

No shareholder has voting control, but the board is divided into three classes. Directors may be removed only for cause by a two-thirds vote, and the board can fill vacancies. These provisions reduce takeover and shareholder-election responsiveness.

The proxy disclosed no related-person transaction above $120,000 since January 1, 2025 other than ordinary compensation and indemnification arrangements. The Audit Committee maintains a related-party approval policy. [2026 proxy, p. 33](https://www.sec.gov/Archives/edgar/data/1682852/000130817926000081/mrna-20260316.htm).

Management concluded internal control over financial reporting was effective at December 31, 2025; Ernst & Young issued unqualified opinions on the financial statements and internal controls. No auditor disagreement was reported. [2025 10-K, pp. 140–142](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm). I found no primary evidence of a current reporting-control failure.

### Litigation and regulation

The largest quantified legal exposure is the Arbutus/Genevant settlement:

- Moderna agreed to pay $950 million and received licenses covering the disputed technology.
- $876 million was initially recorded in cost of sales and $74 million as an intangible; total related cost in nine-month 2026 cost of sales reached $890 million.
- No future royalties are due under the settlement.
- A contingent additional payment of up to $1.3 billion may become due depending on appeal outcomes and was not accrued.

[Q3 2026 10-Q, Note 12 pp. 27–29](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

In September 2026, the European Patent Office revoked Moderna patent EP3590949. Other proceedings involving Pfizer/BioNTech, Northwestern, Bayer/Monsanto, BioNTech, CureVac and Sanofi remained unresolved. A securities class action had been dismissed with prejudice but was subject to appeal. Moderna recorded no material liability for these other proceedings at September 30, 2026; that accounting conclusion is not evidence that exposure is zero.

Moderna and GSK settled their litigation on October 28, 2026 through cross-licenses with no payment, a post-balance-sheet event. [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

Regulatory exposure includes:

- Annual authorization or approval of updated COVID formulations.
- CDC recommendation and payer/reimbursement policy.
- Safety labeling, including myocarditis/pericarditis warnings for Spikevax.
- cGMP inspection and pharmacovigilance.
- mFLUSIVA’s accelerated approval for people aged 65 and older, which requires confirmatory evidence.
- Potential government price controls, procurement changes and changes in vaccine-liability or preparedness policy.

[FDA, Spikevax](https://www.fda.gov/vaccines-blood-biologics/spikevax); [CDC COVID guidance](https://www.cdc.gov/covid/hcp/vaccine-considerations/overview.html); [Q3 2026 10-Q, p. 33](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

### Outside views and contradictions

Outside commentary raised three useful leads:

1. **Workforce and culture:** Glassdoor displayed roughly 3.2/5 across about 863 reviews, while anonymous biotechnology discussions alleged reorganization fatigue and a difficult culture. These claims are not independently verifiable. The primary record says Moderna had about 4,700 employees, 11% voluntary turnover and what management described as good employee relations. The outside evidence therefore remains an execution-risk lead, not a sourced conclusion.

2. **R&D retrenchment:** Trade press emphasized the 31% 2025 R&D reduction. The reduction is confirmed by the filing: R&D fell from $4.543 billion to $3.132 billion. Whether this represents disciplined portfolio pruning or loss of future capability cannot yet be established.

3. **“Cash-rich” bullish thesis:** Retail commentary treated the cash balance and intismeran data as evidence that financing risk was solved. Primary evidence confirms the reported phase 3 intismeran recurrence-free-survival hazard ratio of 0.58, but much of the recent liquidity increase came from $3.0 billion of convertible debt, while pre-borrowing TTM owner cash was negative $2.511 billion. Cash is a cushion; it is not evidence of current self-funding.

No outside rating, price target, consensus forecast or market quote was used to choose any assumption.

## Competitive-advantage assessment

The strongest present barriers are legal and contractual, not general claims about the “platform.” Even these are limited:

- Issued patents can exclude exact copying, but do not prevent therapeutic substitution. Patent litigation and the EPO revocation provide direct evidence of challenge risk.
- Existing approvals provide immediate legal access and make entry costly for an unapproved newcomer, but established Pfizer/BioNTech, GSK, Sanofi, Novavax and CSL products already possess comparable standing.
- Government manufacturing arrangements can protect access during their contractual lives, but material terms and termination dates are incompletely disclosed.
- The Merck alliance gives intismeran access to Keytruda and Merck’s oncology infrastructure. Its economic benefit remains prospective and depends on approval and commercialization.

There is no current primary evidence of a durable brand premium, network effect, customer lock-in, lower unit cost, proprietary-data flywheel or process yield that established rivals have been unable to match.

## Required concluding tables

### Baseline

USD millions. **Fact** for the three filing columns; **derived** for TTM.

| Line | Latest fiscal year: 2025 | Current year-to-date: 9M26 | Prior-year year-to-date: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $1,944 | $1,847 | $1,266 | **$2,525** |
| Net income attributable to common | (2,822) | (1,963) | (1,996) | **(2,789)** |
| D&A | 215 | 190 | 148 | **257** |
| Capex | 192 | 146 | 153 | **185** |
| Working-capital investment | (233) | 1,279 | 1,326 | **(280)** |
| SBC, already expensed in net income | 483 | 351 | 370 | **464** |
| Acquired-intangible investment | 10 | 74 | 10 | **74** |

Sources: [2025 10-K, statements pp. 103–107](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q, statements pp. 6–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Issued patents covering approved vaccines and core mRNA/LNP technology | Protected IP | Can exclude exact copying, support price and licensing leverage, and delay follow-on entrants | Issued patents and protected trade secrets already exist; Moderna projects representative approved-product patent protection as late as 2041 in the US and 2036 in Europe | Patent expiry, invalidation, successful challenge or design-around; EP3590949’s revocation and continuing litigation demonstrate the erosion channel | **Time-boxed** |
| Existing FDA and foreign approvals for marketed products | Regulatory and reimbursement standing | Immediate legal ability to sell and seek reimbursement; avoids the cost and time required of an unapproved entrant | Granted BLAs/approvals, validated manufacturing and current public-health recommendations | Revocation, safety restriction, failed annual-strain update, failed confirmatory trial, reimbursement/price change or clinical displacement | **Outcome-dependent**; continuing access depends on annual updates and, for accelerated approvals, confirmatory evidence |
| Executed local-manufacturing and supply arrangements with governments | Distribution and ecosystem control | Contracted or stand-ready revenue and access to locally favored supply channels | Installed, licensed local infrastructure and executed multi-year government commitments that another supplier cannot use during the contractual term | Contract expiry, termination, failure to perform or a government procurement-policy change; exact expiry dates are not fully disclosed | **Time-boxed** |
| Merck intismeran collaboration | Cornered resource | Prospective access to Keytruda, Merck’s oncology trial/commercial infrastructure and 50% worldwide economics | Executed collaboration around Merck’s proprietary Keytruda franchise and Moderna’s individualized manufacturing process | Trial or regulatory failure, collaboration termination, displacement by another treatment or inability to manufacture economically | **Outcome-dependent** |

Sources: [2025 10-K, IP table p. 28 and business section](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q, pp. 12 and 27–29](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm); [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| mNEXSPIKE dose size, efficacy, storage or convenience | **Product merit**; competitors can improve or match product attributes, and CDC gives no general preference | Adoption, price and outcome probability |
| The development pipeline, including intismeran, norovirus and rare-disease candidates | **Contingent or unproven** before approval and commercial economics | Outcome definition and probability |
| “mRNA platform,” AI, talent, culture and accumulated expertise | **Capability claim** without demonstrated unit cost, yield, speed or quality that established rivals cannot match | Execution probability and R&D productivity |
| Manufacturing scale and installed plants | **Result mistaken for cause**; current write-down and underutilization evidence shows scale can raise unit cost | Capex, fixed-cost risk and normalized margin |
| 24% mNEXSPIKE US retail share and historical COVID leadership | **Result mistaken for cause/head start**; neither creates customer lock-in | Current competitive position and adoption probability |
| Brand and public trust | No measured price premium or preference; safety concerns and public-health recommendations can shift demand | Demand and reputational risk |
| Wholesaler and distributor relationships | **Support rivals can obtain**; major distributors carry competing products | Working capital, gross-to-net deductions and channel bargaining |
| Cash and investments | **Cushion or diversification**; liquidity buys time but does not stop competition, and $3 billion came from convertible debt | Funding runway and excess-asset valuation |
| Broad program count and five approved products | **Cushion/diversification**; most current revenue still comes from COVID products | Revenue-concentration risk |
| Government grants and general partnerships | **Support rivals can obtain** unless embodied in an exclusive executed contract | Funding and execution risk |
| Arbutus/Genevant settlement license | The license provides freedom to operate and removes future royalties, but it is not shown to exclude rivals from comparable rights | Legal risk and cost normalization |
| One-dose RSV product | No switching-cost moat: a one-time dose consumes eligible demand rather than locking in repeat revenue | Market size, replenishment demand and adoption |
| Individualized cancer vaccine manufacturing | A curative or patient-specific product creates no repeat-customer lock-in; commercial cost and turnaround remain unproven | Unit economics and execution probability |
| Internal clinical and manufacturing data | No evidence yet that the data independently improves the product in a way rivals cannot reproduce | R&D productivity; potentially reassess if comparative evidence emerges |
| Pandemic first-mover status | **Head start**; Pfizer/BioNTech achieved comparable market access and alternative technologies remain available | Historical execution record, not terminal return |
| Large vaccine and oncology markets | **Market opportunity**, which attracts capital and established competitors | Outcome size, never moat durability |
| Falling input costs or capital-market access | **Support rivals can obtain**; recent secured borrowing was expensive | Funding and operating-cost assumptions |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are the sustainable post-pandemic COVID dose volume, share and net price? | 2025 COVID sales were $1.810 billion; nine-month 2026 COVID sales were $1.680 billion. TTM gross-to-net deductions were 42.6%. CDC names several technologies and no general preferred manufacturer. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm); [CDC](https://www.cdc.gov/covid/hcp/vaccine-considerations/overview.html) | Audited full-year 2026 product sales, disclosed US doses or reliable government uptake data, market share by channel, and stabilized gross-to-net provisions over several seasons |
| Can RSV, flu and combination products create material diversification? | 2025 mRESVIA sales were only $8 million; nine-month 2026 RSV sales were $39 million; mFLUSIVA’s limited launch was immaterial and combination products had not yet been commercialized. [Q3 2026 10-Q, revenue note](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Product-level quarterly sales, dose share, repeat-season demand, gross margin and full commercial launches |
| Will intismeran produce approvable survival benefit and economical individualized manufacturing? | The reported phase 3 recurrence-free-survival hazard ratio was 0.58, but mature overall survival, regulatory scope, turnaround time and per-patient economics are not disclosed. [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm) | Mature trial results, FDA action and label, manufacturing throughput/cost disclosure, and commercial reimbursement terms |
| What is normalized manufacturing gross margin after resizing? | Reported TTM product margin was 23.1%, 60.8% excluding the legal settlement and 76.6% after mechanically excluding all identified charges. Inventory and capacity costs have recurred since 2022. | Two or three seasons of cost of sales after settlement, inventory expiry and facility restructuring stabilize |
| Can the company become self-funding before further dilution or expensive borrowing? | TTM owner cash before borrowing was negative $2.511 billion; the $3.6 billion debt raise made the after-borrowing figure positive. Debt matures in 2030 and 2032. [Q3 2026 10-Q, cash flow and Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Sustained positive owner cash before financing, actual 2027–2029 cash costs, and the treatment of the convertible at maturity or conversion |
| How durable is the patent estate against challenges and therapeutic substitutes? | Representative protection extends into the 2030s/2041, but the EPO revoked one patent and several infringement cases remain active. Existing rivals already sell substitute products. [2025 10-K, IP table](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Final court/EPO appeal decisions, claim-level patent analysis and disclosed settlement or license scope |
| What minimum revenue is actually protected by government manufacturing arrangements? | Moderna discloses multi-year UK, Canadian and Australian arrangements and stand-ready obligations, but minimum volumes, termination rights and contract expiry are incompletely public. [2025 10-K, business and commitments](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) | Unredacted agreements or quantified minimum purchase, stand-ready revenue, expiry and termination disclosures |
| Is lower R&D spending disciplined prioritization or damage to pipeline throughput? | R&D fell from $4.543 billion in 2024 to $3.132 billion in 2025 and management guided to about $2.7 billion in 2026. The norovirus interim analysis did not meet its early-success criterion. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm) | Program-level discontinuations, pivotal readouts, regulatory decisions and approvals per dollar of sustained R&D |