# Eli Lilly and Company — research stage

**Security:** Eli Lilly and Company common stock, no par value, ticker **LLY**, listed on the **New York Stock Exchange**. This is the U.S. common share to value; there is no ADR conversion.  
**Valuation date:** **November 26, 2026**, from the local shell in America/Chicago.  
**Reporting and valuation currency:** **U.S. dollars**. Lilly’s consolidated statements are in dollars, so no exchange rate is required.  
**Financial cutoff:** September 30, 2026, with material disclosed events through the valuation date.

Figures are in **USD millions** unless stated otherwise. **[S]** means directly sourced, **[D]** derived from sourced inputs, and **[J]** judgment. The reproducible decimal-arithmetic bridge is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261127T021726Z-084f/workings/01-research-baseline.ps1). It begins with a successful `[decimal]` check that 2 + 3 = 5.

## Sources

All sources were retrieved November 26, 2026.

- **S1 — SEC / Eli Lilly and Company, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), accession 0000059478-26-000013.** Exact locations: cover; Item 1, “Products,” “Marketing and Distribution,” “Competition,” and “Our Intellectual Property Portfolio,” pp. 5–18; Item 1A, concentration, pricing and manufacturing risks, pp. 26–33; Item 7, “Results of Operations,” pp. 48–55; consolidated statements, pp. 57–61; Notes 1–2, pp. 62–64; Note 4, acquisitions; Notes 8–9, intangibles and property; Note 11, Borrowings, p. 76; Notes 12–13, stock compensation and shareholders’ equity, pp. 76–78; Note 16, Contingencies; and Note 17, Segment Information.
- **S2 — SEC / Eli Lilly and Company, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), accession 0000059478-26-000108.** Exact locations: cover; consolidated statements, pp. 5–8; Note 4, acquisitions; Note 8, Investments and Debt, pp. 15–17; Note 9, Contingencies, pp. 18–20; Note 13, Segment Information; MD&A “Executive Overview,” pp. 24–27; “Results of Operations,” pp. 28–30; and “Financial Condition and Liquidity,” p. 31.
- **S3 — SEC / Eli Lilly, [Third-quarter 2026 sales and earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm).** Exact locations: opening third-quarter highlights; “Certain Financial Information—Third Quarter 2026”; product-revenue tables; and non-GAAP reconciliation.
- **S4 — SEC / Eli Lilly, [May 2026 debt offering prospectus supplement](https://www.sec.gov/Archives/edgar/data/59478/000119312526213175/d81251d424b2.htm).** Exact location: “The Offering,” individual note amounts, coupons and maturities from 2028 through 2066.
- **S5 — SEC / Eli Lilly, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/59478/000005947826000029/lly-20260317.htm).** Exact locations: “2025 Annual Cash Bonus,” long-term incentive descriptions, and Appendix A, “Summary of Adjustments Related to the Annual Cash Bonus,” pp. A-1–A-2.
- **S6 — Eli Lilly, [Q3 2026 earnings presentation](https://investor.lilly.com/static-files/4580c401-611c-406b-8964-88cb8d887bd4).** Exact locations: U.S. Mounjaro and Zepbound prescription-share slides; 2026 guidance, including the approximately 894 million share assumption; and capital-allocation slide.
- **S7 — Centers for Medicare & Medicaid Services, [Medicare GLP-1 Bridge](https://www.cms.gov/medicare/coverage/prescription-drug-coverage/medicare-glp-1-bridge) and [prescriber fact sheet](https://www.cms.gov/files/document/glp-1-prescribers-c-1.pdf).** Exact locations: program period, eligibility, covered products and $50 beneficiary cost sharing.
- **S8 — CMS, [Negotiated Prices for Initial Price Applicability Year 2028](https://www.cms.gov/files/document/fact-sheet-negotiated-prices-ipay-2028.pdf).** Exact location: drug table rows for Trulicity and Verzenio, including negotiated 30-day prices, 2025 Medicare gross prices, Part D utilization and spending.
- **S9 — CMS, [Negotiated Prices for Initial Price Applicability Year 2026](https://www.cms.gov/files/document/fact-sheet-negotiated-prices-initial-price-applicability-year-2026.pdf).** Exact location: Jardiance row.
- **S10 — U.S. CDC/NCHS, [National Diabetes Statistics Report](https://www.cdc.gov/diabetes/php/data-research/) and [Obesity and Severe Obesity Prevalence in Adults: United States, August 2021–August 2023](https://www.cdc.gov/nchs/data/hestat/hestat111.pdf).** Exact locations: diabetes and prediabetes headline estimates; obesity prevalence results for adults aged 20 and older.
- **S11 — IQVIA Institute, [U.S. Medicine Use Trends 2026](https://www.iqvia.com/insights/the-iqvia-institute/reports-and-publications/reports/us-medicine-use-trends-2026) and [The Outlook for Obesity from 2026 to 2030](https://www.iqvia.com/locations/emea/blogs/2026/04/the-outlook-for-obesity-from-2026-to-2030).** Exact locations: 2025 U.S. net medicine spending and growth contributions; global obesity-medicine market estimates and forecast range. These are proprietary market estimates, not audited company or regulator data.

## Baseline and accounting construction

TTM figures use:

> FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025.

Lilly does not present an “operating income” subtotal. Operating income here is therefore **revenue less cost of sales, R&D, marketing/selling/administrative expense, acquired IPR&D, and special charges** [D]. It includes acquired IPR&D and special charges.

“Working-capital investment” is the negative of the cash-flow statement’s “other changes in operating assets and liabilities, net of acquisitions and divestitures” [D]. It includes receivables, inventories, prepaid and other assets, accounts payable, rebate obligations and other operating liabilities. It is a cash-flow proxy, not a textbook balance-sheet definition of operating working capital.

“Other reinvestment” is cash paid for acquired IPR&D plus cash paid for acquisitions, net of cash acquired [D]. It excludes investment-security purchases and contingent payments not yet paid. Internal R&D is expensed as incurred. The cash-flow statement does not separately identify capitalized software; unamortized computer software is included among long-lived assets, so no unsupported software estimate has been added. (S1, Notes 1, 4 and 9.)

### Earnings quality and normalization items

| Item | TTM | FY2025 | FY2024 | FY2023 | Interpretation |
|---|---:|---:|---:|---:|---|
| Acquired IPR&D expense | 8,070 [D] | 2,910 [S] | 3,280 [S] | 3,800 [S] | Deal-timing is irregular, but external pipeline acquisition has been recurrent. Removing it without retaining expected acquisition economics would overstate normalized earnings. |
| Asset impairment, restructuring and other special charges | 1,369 [D] | 484 [S] | 861 [S] | 68 [S] | The 2026 amount includes development-asset impairment, acquisition/integration and litigation charges. Separately scenario-testable, but not necessarily zero over time. |
| Cash acquisition/IPR&D reinvestment | 18,776 [D] | 3,669 [D] | 4,294 [D] | 4,988 [D] | Measures cash deployed rather than P&L recognition. It must not be double-counted with acquired IPR&D expense in a cash-flow model. |
| SBC | 698 [D] | 626 [S] | 646 [S] | 629 [S] | Recurring employee compensation; not a normalization add-back for shareholder valuation. |

Additional items:

- Lilly said third-quarter 2026 revenue contained approximately **$900 million [S]** of benefits, including a **$410 million [S]** final Jardiance milestone and changes in rebate and discount estimates. Only the milestone is cleanly isolated; the remainder cannot be normalized precisely from public disclosures. (S3, opening highlights.)
- Lilly’s 2025 company non-GAAP EPS was **$24.21 [S]**, versus GAAP EPS of **$22.95 [S]**, after adjustments for intangible amortization, special charges, equity-security results and a tax-law change. For bonus purposes, the committee further excluded **$3.08 per share [S]** of acquired IPR&D, other tax effects, divestiture/collaboration revenue and FX, producing **$27.06 [S]**. This is an incentive measure, not an independent estimate of economic earnings. (S5, Appendix A.)
- TTM net income divided by the latest precise quarterly diluted denominator of 893.439 million produces a **$30.87 [D]** EPS cross-check. This is not used as a normalized forward EPS.

## Debt, liquidity and share count

At September 30, 2026:

- Debt carrying amount was **$49.503 billion [S]**, comprising **$2.517 billion [S]** current borrowings/maturities and **$46.986 billion [S]** long-term debt.
- Cash was **$4.885 billion [S]** and short-term investments **$74 million [S]**, producing **$44.544 billion [D]** of net debt before noncurrent investments.
- Lilly also held **$4.013 billion [S]** of noncurrent investments, but much of this is equity-method, venture or otherwise not cash-equivalent, so it is not deducted in the headline net-debt figure.
- Acquisition contingent consideration was **$2.888 billion [S]**, split between current and noncurrent liabilities. This is separate from reported debt.
- During the first nine months of 2026, Lilly paid **$18.2 billion [S]** for business development, issued **$9.0 billion [S]** of long-term debt, spent **$8.437 billion [S]** on property and equipment, repurchased **$4.334 billion [S]** of shares, and paid **$4.635 billion [S]** of dividends. It then acquired Merida in October for up to **$2.9 billion [S]**, including contingent amounts not reflected in the September balance sheet. (S2, cash flows and MD&A.)

The following principal schedule starts with the FY2025 note schedule, removes the 2026 maturity, and adds the individual May 2026 offering tranches [D] (S1, Note 11; S4):

| Principal due | Amount |
|---|---:|
| 2027 | 2,516 [D] |
| 2028 | 4,006 [D] |
| 2029 | 4,327 [D] |
| 2030 | 2,132 [D] |
| 2031–2040 | 15,832 [D] |
| 2041–2050 | 4,543 [D] |
| 2051–2060 | 10,030 [D] |
| 2061–2070 | 6,824 [D] |
| **Gross scheduled principal** | **50,210 [D]** |

The **$707 million [D]** difference between principal and carrying value represents discounts and other carrying-value adjustments. Lilly also had approximately **$10.1 billion [S]** of unused committed credit facilities at September 30. (S2, Note 8 and liquidity section.)

### Diluted shares

The 10-Q cover reports **940,745,031 common shares [S]** legally outstanding on October 26, 2026. This is not the correct EPS or valuation denominator by itself:

- At December 31, 2025, the employee benefit trust held **50 million shares [S]**, which Lilly explicitly excludes from EPS; the trust’s contra-equity balance remained unchanged at September 30, 2026.
- Q3 2026 diluted weighted-average shares were **893.439 million [S]**; the nine-month average was **894.371 million [S]**.
- Lilly’s current full-year guidance used approximately **894 million shares [S]**. (S1, Note 13; S2, statement of operations; S6.)

Accordingly, **894.0 million diluted shares [J]** is the best current valuation denominator. It is a judgment because GAAP does not publish a point-in-time fully diluted count. The legal cover count remains useful for reconciliation but should not be multiplied by per-share value.

## How the business works

Lilly operates one reportable segment: worldwide discovery, development, manufacture, marketing and sale of human pharmaceutical products. The CEO is the chief operating decision maker and reviews consolidated net income rather than therapeutic-area operating profit. Cardiometabolic, oncology, immunology and neuroscience are product groupings, not accounting segments. (S1, Notes 1 and 17; S2, Note 13.)

Revenue is earned principally in two ways:

- **Net product revenue:** **$60.958 billion [S]** in 2025. Revenue is recognized principally upon shipment, net of estimated rebates, discounts and returns.
- **Collaboration and other revenue:** **$4.221 billion [S]** in 2025, including alliance profit shares, royalties, milestones, upfront payments and product-right transactions. Jardiance economics are part of the Boehringer Ingelheim collaboration. (S1, Note 2.)

The business had an **83.0% gross margin [S]** in 2025 and an **84.0% gross margin [S]** for the first nine months of 2026. These are corporate margins; Lilly does not disclose per-product manufacturing cost or contribution margin. (S1, MD&A; S2, Results of Operations.)

### Therapeutic-area mix

| Therapeutic area | FY2025 revenue | FY2025 share | What it contains |
|---|---:|---:|---|
| Cardiometabolic health | 48,221 [D] | 74.0% [D] | Mounjaro, Zepbound, Trulicity, Jardiance and other diabetes, obesity and cardiometabolic products |
| Oncology | 9,376 [D] | 14.4% [D] | Verzenio and other cancer medicines |
| Immunology | 5,247 [D] | 8.1% [D] | Taltz, Ebglyss, Omvoh, Olumiant and related products |
| Neuroscience | 1,391 [D] | 2.1% [D] | Kisunla, Emgality and other neuroscience products |
| Other | 943 [D] | 1.4% [D] | Products outside the four principal groups |

Totals are U.S. plus outside-U.S. amounts from S1, Note 2. Rounded product-group figures differ from consolidated revenue by approximately $1 million.

### Current product economics and concentration

| Product | Principal commercial role | Nine months 2026 revenue |
|---|---|---:|
| Mounjaro | Tirzepatide for type 2 diabetes and associated indications | 29,328 [S] |
| Zepbound | Tirzepatide for obesity and obstructive sleep apnea | 14,440 [S] |
| Verzenio | CDK4/6 inhibitor for specified breast cancers | 4,286 [S] |
| Jardiance and included combinations | SGLT2 cardiometabolic products under the BI collaboration | 3,924 [S] |
| Trulicity | Legacy injectable GLP-1 diabetes product | 3,042 [S] |
| Taltz | Immunology biologic | 2,444 [S] |

Source: S2, MD&A product-revenue table.

Mounjaro plus Zepbound produced **$55.438 billion [D]** of TTM revenue, or **64.1% [D]** of consolidated revenue. In 2025, the same products were 56% of revenue [S]; the six products above were 82% [S]. For the first nine months of 2026, Lilly reported that Mounjaro, Zepbound and newly launched oral Foundayo together were 66% [S]. Concentration has therefore increased even while the portfolio has broadened within incretins. (S1, Item 1A; S2, “Incretin Medicines.”)

Revenue growth has been predominantly volume-led:

- FY2025 revenue increased 45% [S], comprising **+50% volume, −6% realized price and +1% FX [S]**.
- Nine-month 2026 revenue increased 46% [S], comprising **+59% volume, −14% price and +1% FX [S]**.
- Lilly attributes both the volume growth and lower realized prices principally to Mounjaro and Zepbound; outside the U.S., China reimbursement also reduced Mounjaro’s realized price. (S1 and S2, Results of Operations.)

The economic driver is therefore not simply prescriptions or list price. It is the combination of patient starts and persistence, covered lives, formulary access, rebates, channel mix, manufacturing availability, indications and international reimbursement.

### Market position and competition

Lilly’s Q3 presentation, using IQVIA prescription data, estimated Mounjaro at approximately **52% [S]** of U.S. incretin diabetes prescriptions and Zepbound at approximately **58% [S]** of U.S. branded incretin obesity prescriptions. These are prescription shares defined by Lilly and IQVIA, not global revenue share or share of all obesity treatments. (S6, U.S. market-performance slides.)

The opportunity is large but not itself a moat:

- CDC estimates **40.1 million [S]** people in the U.S. had diabetes in 2023, including undiagnosed cases, and **115.2 million [S]** adults had prediabetes. Adult obesity prevalence was **40.3% [S]** in measured August 2021–August 2023 data. (S10.)
- IQVIA estimates the global obesity-medicine market reached approximately **$66 billion [S-external estimate]** in 2025 list-price sales and could reach approximately **$92 billion [S-external estimate]** in 2026. Its subsequent forecast range is unusually wide, reflecting price, coverage, supply and competitive uncertainty. IQVIA also estimates U.S. net medicine spending was **$606 billion [S-external estimate]** in 2025 and that GIP/GLP-1 products contributed about **$14 billion [S-external estimate]** of that year’s growth. These are market estimates, not company guidance. (S11.)

Competition turns on efficacy, safety, convenience, availability, payer coverage, formulary placement, price and demonstrated cost-effectiveness. Lilly specifically warns that new branded, generic, biosimilar and compounded alternatives can reduce volume and realized price. Payers can restrict coverage, and many U.S. self-insured employers must actively opt into obesity coverage. (S1, “Competition.”)

Foundayo, Lilly’s oral orforglipron product, was approved for obesity and launched in the second quarter of 2026; Mounjaro gained a U.S. cardiovascular-risk indication; and Lilly announced successful Phase 3 primary endpoints for retatrutide in obesity and diabetes. Those are established development facts, but incremental demand, cannibalization, payer placement and ultimate retatrutide approval remain unproven and belong in later-stage probabilities. (S2, Clinical Development Pipeline Updates.)

### Customers, channel power and unit economics

Lilly sells to wholesalers serving pharmacies, physicians and hospitals and negotiates with PBMs, insurers, plan sponsors, employers, governments and other managed-care entities. McKesson, Cencora and Cardinal Health each represented between **16% and 24% [S]** of consolidated revenue in each of 2023–2025 and between **20% and 29% [S]** of year-end accounts receivable in 2024 and 2025. This is logistical customer concentration, not necessarily equivalent economic demand concentration. (S1, Marketing and Distribution and Note 2.)

LillyDirect supplies selected products through third-party pharmacies and offers access and adherence tools. It was a growing business in 2025, but Lilly does not disclose its revenue, patient acquisition cost, retention or margin. (S1.)

Public disclosures do not provide prescriptions, treated patients, average duration, product-level net price, product-level COGS, or contribution profit. The best disclosed unit-economic markers are corporate gross margin, volume/price decomposition and the sales rebate and discount liability, which increased to **$24.170 billion [S]** at September 30, 2026 from **$17.382 billion [S]** at year-end 2025. Consequently, market list prices cannot be treated as Lilly’s realized revenue per patient.

### Suppliers and manufacturing

Pharmaceutical production requires regulatory qualification, validated processes and long lead times. Lilly uses third parties for some products, devices and components and identifies single-source inputs, contract manufacturers and China-based chemical synthesis, reagents, starting materials and ingredients as dependencies. Alternative suppliers may require substantial time, cost and regulatory approval. (S1, manufacturing risk factor.)

TTM capex was **$10.984 billion [D]**, compared with **$7.841 billion [S]** in 2025 and **$3.448 billion [S]** in 2023. This expansion can improve availability and unit cost, but spending itself is not a moat: capacity has to qualify, operate reliably and remain economically utilized. Lilly continues to identify supply disruptions, quality failures and demand forecasting as material risks. (S1; S2, liquidity section.)

## Management and capital allocation

David A. Ricks is chairman, president and CEO, and Lucas Montarce is CFO [S]. The CEO is also the accounting chief operating decision maker. (S1, executive officers and Note 17.)

The annual cash bonus uses three equally weighted components: key-product revenue, EPS and pipeline progress, with a maximum payout of 250% [S]. Long-term awards include shareholder-value awards linked to share-price appreciation relative to a cost-of-capital hurdle and relative-value awards tied to relative total shareholder return [S]. (S5.)

The system rewards commercial scale, pipeline progress and shareholder returns. However, incentive EPS excluded acquired IPR&D and other transaction effects beyond the company’s regular non-GAAP measure. **[J]** This reduces an incentive to avoid acquisitions merely because they produce immediate accounting charges, but it also means headline incentive EPS does not bear the full period cost of externally acquired research. Later stages should evaluate both reported economics and cash deployed.

Capital allocation is currently aggressive across internal capacity, external pipeline acquisition, dividends and repurchases. Debt increased by **$7.0 billion [S]** during the first nine months of 2026 while Lilly also repurchased stock. That does not establish misallocation, but it makes acquired-pipeline productivity, milestone liabilities and the risk of asset impairment material valuation questions. (S2, liquidity section.)

## Regulation, pricing and litigation

### U.S. pricing and access

The Medicare GLP-1 Bridge runs from **July 1, 2026 through December 31, 2027 [S]** and provides eligible beneficiaries access to covered obesity medicines, including Zepbound and Foundayo, with **$50 [S]** cost sharing. The program expands access but also introduces lower government-linked pricing; Lilly says the ultimate uptake is unknown. (S2; S7.)

Medicare price negotiation already affects or will affect important products:

- Jardiance’s 2026 maximum fair price is **$197 [S]** for a 30-day equivalent, versus a **$573 [S]** 2023 list price. Jardiance is a BI collaboration, so the impact on Lilly is mediated by alliance economics. (S9.)
- For 2028, CMS set Trulicity at **$150 [S]** versus **$965 [S]** of 2025 Medicare gross price, and Verzenio at **$8,650 [S]** versus **$15,423 [S]**. CMS reported approximately **582,000 [S]** Trulicity users and **15,000 [S]** Verzenio users in the reference utilization data. (S8.)

These comparisons are to CMS gross/list benchmarks, not Lilly’s current net realized prices. The apparent percentage discounts therefore cannot be applied directly to Lilly revenue. Medicare mix, existing rebates, volume response and alliance terms are required.

### Patents and exclusivity

Principal disclosed estimated compound-patent expiries include:

- Mounjaro/Zepbound: **2036 U.S., 2037 major European markets and 2040 Japan [S]**. U.S. regulatory data protection is listed through 2027.
- Verzenio: **2031 U.S., 2033 Europe and 2034 Japan [S]**.
- Jardiance: **2029 U.S./Europe and 2030 Japan [S]**.
- Trulicity: **2027 U.S. and 2029 Europe/Japan [S]**.
- Taltz: **2030 U.S./Japan and 2031 Europe [S]**.
- Kisunla: **2036 in the U.S., Europe and Japan [S]**. (S1, “Our Intellectual Property Portfolio.”)

These dates are estimates. Process, device, formulation and method-of-use patents can differ, and litigation can shorten or sometimes extend practical exclusivity.

Multiple generic companies filed ANDAs in July 2026 seeking approval for Mounjaro and/or Zepbound before expiry of some or all listed patents; Lilly sued in Delaware in August. Cipla also challenged Verzenio, with trial scheduled for May 2028. Outcomes and potential entry dates cannot yet be established. (S2, Note 9.)

### Other legal exposure

Lilly is involved in:

- 340B contract-pharmacy litigation and administrative disputes;
- insulin-pricing and rebate litigation and government inquiries;
- incretin product-liability proceedings alleging gastrointestinal injuries and non-arteritic anterior ischemic optic neuropathy;
- Emgality patent litigation; and
- ordinary environmental, commercial and regulatory matters. (S2, Note 9.)

Lilly says most litigation exposure cannot be reasonably quantified beyond recorded accruals and that it is predominantly self-insured for litigation liability relating to marketed products. A single-period outcome could therefore be material even if management does not expect aggregate matters to impair overall financial position or liquidity. (S2, Note 9.)

## Moat assessment

The evidence supports real but conditional barriers. None of the following should be confused with market growth, current share, a cash balance or high spending.

- **Patent and regulatory exclusivity** protects approved-product cash flows, especially tirzepatide, but it is time-limited and already contested.
- **Manufacturing scale and validated capacity** can protect availability and cost, particularly for complex peptides, devices and high-volume launches. It is replicable by well-funded rivals and can be impaired by quality failures or excess capacity.
- **Incretin development and manufacturing know-how** can shorten development, approval and scale-up cycles. Its value depends on continued execution and can diffuse through competitors, suppliers and employee mobility.
- **The approved cardiometabolic portfolio and access infrastructure** allow Lilly to address oral and injectable channels, multiple indications and direct-pay pathways. Payers retain substantial switching and formulary power.
- **Customer captivity is not established as an independent moat [J].** Chronic therapy and prescriber familiarity help persistence, but PBMs, insurers, formularies, competing products and tolerability can force or induce switching. The wholesaler concentration is distribution concentration, not customer lock-in.

## Limitations and disagreements in the evidence

- TTM data stop on September 30, 2026. There is no fourth-quarter filing, although the October Merida acquisition and November CMS prices were incorporated where officially disclosed.
- Lilly reports one segment and does not publish therapeutic-area profit. Any segment margin or product contribution estimate would be unsupported.
- The working-capital measure is a cash-flow proxy that includes both operating assets and liabilities, including rebates; it is not directly comparable with an analyst-defined receivables-plus-inventory-minus-payables measure.
- Acquisition expense, acquisition cash flow and contingent consideration describe different aspects of the same strategy. Later models must choose a consistent treatment and avoid double counting.
- Current diluted shares are a judgment based on quarterly diluted averages and company guidance because GAAP does not publish a point-in-time fully diluted count.
- The approximately $900 million Q3 revenue benefit cannot be fully decomposed; only the $410 million Jardiance milestone is separately identified.
- Product-level patients, net prices, persistence, COGS and contribution margins are missing. This is particularly important because reported growth combines very high volume growth with falling realized prices.
- IQVIA market-size estimates are proprietary external estimates with a wide forecast range; they provide context, not a Lilly sales forecast.
- Patent expiry dates are company estimates and conflict with the commercial uncertainty created by active ANDA challenges. The litigation outcome, not the nominal patent date alone, will determine practical exclusivity.

## Required ending tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | Through Sep. 30, 2026 | FY2025 | FY2024 | FY2023 |
| Revenue | 86,462 [D] | 65,179 [S] | 45,043 [S] | 34,124 [S] |
| Operating income | 34,876 [D] | 26,302 [D] | 12,899 [D] | 6,457 [D] |
| Net income | 27,580 [D] | 20,640 [S] | 10,590 [S] | 5,240 [S] |
| Depreciation and amortization | 2,174 [D] | 1,997 [S] | 1,767 [S] | 1,527 [S] |
| Capital expenditure | 10,984 [D] | 7,841 [S] | 5,058 [S] | 3,448 [S] |
| Working-capital investment | 5,573 [D] | 8,093 [D] | 5,384 [D] | 3,055 [D] |
| Stock-based compensation | 698 [D] | 626 [S] | 646 [S] | 629 [S] |
| Other reinvestment: acquired IPR&D purchases plus acquisition cash | 18,776 [D] | 3,669 [D] | 4,294 [D] | 4,988 [D] |
| Diluted shares, millions | 894.0 current proxy [J] | 899.3 weighted average [S] | 904.1 weighted average [S] | 903.3 weighted average [S] |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Human pharmaceuticals — single reportable segment | Approved medicines across cardiometabolic health, oncology, immunology and neuroscience; earns net product revenue plus collaboration profit shares, royalties, milestones and product-right revenue | 65,179 [S] | 45,043 [S] | 26,302 [D] |
| Unallocated costs | None reported separately; R&D, supply-chain, commercial and corporate costs are embedded in the single segment. Lilly’s CODM uses consolidated net income, not segment operating income. | — | — | — |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Approved-product patent and regulatory portfolio, especially tirzepatide | Whole company; principally cardiometabolic | Legal and regulatory position | Protects approved-product pricing and cash flow from direct generic copying | Compound, formulation, process, device and use patents plus regulatory dossiers and data protection | Expiry, invalidation, non-infringement ruling, successful circumvention, or clinically superior substitute | Time-boxed |
| Validated peptide, injectable, device and oral manufacturing network | Whole company; principally cardiometabolic | Cost and scale | Supports availability, launch speed and potential unit-cost improvement at large volume | cGMP qualification, process yields, supplier relationships, installed capacity and long regulatory lead times | Rivals match capacity/cost, technology changes, excess capacity, quality failure or prolonged disruption | Outcome-dependent |
| Incretin discovery, clinical-development and scale-up know-how | Cardiometabolic | Scarce resources and know-how | Can shorten development, indication expansion, regulatory and manufacturing cycles | Tacit scientific/process knowledge, clinical data, trial organization and integrated development-to-supply experience | Poor follow-on products, talent/knowledge diffusion, superior rival data or repeated execution failures | Outcome-dependent |
| Approved multi-format cardiometabolic portfolio and access infrastructure | Cardiometabolic | Strategic position | Permits oral/injectable and diabetes/obesity channels, shared prescriber and payer engagement, and LillyDirect access tools | Existing approvals, evidence, commercial relationships and channel infrastructure | Payer exclusion, forced switching, loss of clinical differentiation, channel regulation or unsuccessful lifecycle products | Outcome-dependent |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What net price, persistence and incremental volume will Medicare and broader obesity coverage produce? | Volume rose 59% while realized price fell 14% in nine-month 2026; the Bridge uses $50 beneficiary cost sharing and ends in 2027. Product-level net price and persistence are undisclosed. | Claims-based patient starts and persistence, Lilly product-level net revenue per prescription, covered-life data, rebate disclosures and post-Bridge policy |
| How incremental will Foundayo and retatrutide be versus cannibalizing Mounjaro and Zepbound? | Foundayo is approved and launched; retatrutide met Phase 3 primary endpoints according to Lilly. Neither long-run mix nor retatrutide approval is established. | Regulatory labels, head-to-head data, capacity allocation, payer placement, product-level uptake and switching data |
| Will manufacturing expansion convert into reliable supply and lower cost? | TTM capex is $10.984 billion; gross margin improved, but Lilly still identifies qualification lead times, third parties and single-source inputs as risks. | Site qualification dates, service levels, utilization, product availability, depreciation, unit-cost disclosures and regulatory inspection outcomes |
| How long will practical tirzepatide exclusivity last? | Company estimates the U.S. compound patent through 2036, but multiple ANDAs and patent cases began in 2026. | District and appellate court outcomes, Orange Book determinations, settlements, FDA tentative/final approvals and launch dates |
| Will the 2026 acquisition wave earn adequate returns? | Lilly paid $18.2 billion for business development in nine months, carries $2.888 billion of contingent consideration and has already recorded material acquired IPR&D and impairment charges. | Clinical readouts, regulatory approvals, milestone payments, impairment history and disclosed sales/cash flows from acquired assets |
| What is the realized effect of Medicare negotiation on Trulicity, Verzenio and Jardiance? | CMS prices are far below gross/list benchmarks, but existing net prices, Medicare mix and Jardiance alliance economics are not disclosed. | Product-level U.S. net price and volume, Medicare channel mix, rebate changes, alliance profit-share effects and 2028 revenue disclosures |
| What does one patient or prescription earn and cost? | Lilly reports corporate gross margin, volume/price effects and rebate liabilities, but not product-level patients, persistence, net price, COGS or contribution margin. | Product-level gross-to-net data, treated-patient counts, persistence, manufacturing cost and contribution-margin disclosures |