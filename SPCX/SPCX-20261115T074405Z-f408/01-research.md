# SPCX research: Space Exploration Technologies Corp.

## Scope and evidence conventions

**Valuation date:** November 15, 2026, read from PowerShell as `2026-11-15T01:51:59-06:00` in America/Chicago.

**Security:** SPCX now identifies Space Exploration Technologies Corp. Class A common stock, $0.001 par value, registered on both the Nasdaq Stock Market LLC and Nasdaq Texas, LLC. This is not the former ETF that previously used the ticker. The Class A share is the traded security; Class B has the same economic rights, converts one-for-one into Class A, but carries ten votes per share. A per-share valuation therefore needs all economically participating common shares, not just Class A. [SEC, SpaceX Q3 2026 Form 10-Q, cover and Note 12, pp. 1 and 25–26](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Throughout:

- **Fact** means a figure reported in a primary source.
- **Derived** means arithmetic reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261115T074405Z-f408/workings/01-research-baseline.ps1:1).
- **Judgment** means an analytical classification or estimate rather than a company-reported fact.
- Dollar figures are USD millions unless stated otherwise.
- No market quote, analyst target, consensus estimate, or reverse DCF was used.

## Central findings

SpaceX is now three very different businesses under one capital structure:

1. **Connectivity is the present earnings engine.** It generated $5,248 million of Q3 2026 revenue and $2,367 million of operating income, a derived 45.1% margin. It had 13.6 million consumer service lines at September 30, though Q3 consumer ARPU had fallen 16.9% year over year to $69 as growth shifted toward lower-priced international plans. [SEC 10-Q, MD&A pp. 39 and 47](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

2. **Space supplies an unusually strong operating position but is currently burdened by Starship development.** SpaceX accounted for 161 of 195 FAA-licensed launches in FY2025, or 83%, while its Space segment reported a $1,211 million operating loss for the first nine months of 2026. The apparent contradiction follows from internal launches being capitalized to Connectivity rather than recorded as Space revenue, while Starship development is largely expensed in Space R&D. [FAA, *Aerospace Forecast FY2026–2046*, p. 51](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY_2026-2046_Full_Forecast_Document_Tables.pdf); [SEC prospectus, MD&A pp. 98–99](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

3. **Super Intelligence, called AI in the annual financial statements and SI in the latest 10-Q, has changed the company’s financial scale and risk.** SI generated $7,560 million of Q3 revenue and $431 million of operating income, but nine-month SI capex was $39,995 million—365.6% of nine-month SI revenue. One Q3 customer represented 34.5% of consolidated revenue. The company’s $42.5 billion Cursor acquisition also created $36.6 billion of preliminary goodwill and only includes Cursor results from August 14, 2026. [SEC 10-Q, Notes 18 and 20 and MD&A pp. 38–54](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

4. **Trailing owner cash flow is deeply negative despite accounting improvement.** The mechanical, unnormalized TTM owner-cash-flow bridge is:

   `common net income -3,431 + D&A 10,851 - capex 54,960 - WC investment (-2,009) - other reinvestment 866 + net borrowing 15,901 = -30,496`.

   SBC of $4,736 million is already an expense in net income and is not added back. The bridge includes borrowing and therefore is not a measure of operating self-funding.

5. **Liquidity is large, but so are near-term uses.** September 30 cash and current marketable securities were $89.9 billion, against $38.0 billion of debt principal, $1.0 billion of finance leases, $37.8 billion of non-cancelable commitments, and company guidance for another $35–$40 billion of Q4 capex. Any treatment of cash as excess must therefore be tied to the later forecast’s capex and commitments to avoid counting liquidity twice.

6. **The strongest defensible advantages are Falcon’s accumulated reusable-launch process, launch infrastructure and regulatory standing, Starlink’s constellation and internal deployment economics, existing spectrum authorizations, and the X social network.** Starship, orbital compute, Terafab, management ambition, subscriber totals, cash, and backlog by themselves are not terminal moats.

## Reporting history and comparability

Only three audited fiscal years are publicly filed. SpaceX’s June 2026 IPO prospectus contains audited 2023–2025 financial statements; therefore the requested five-year floor cannot be met, and all publicly filed annual years are used. PwC issued an unqualified opinion and has served as auditor since 2012. Its critical audit matter concerned cost-to-cost estimates for over-time contracts. [SEC prospectus, financial statement index and PwC report, pp. F-1–F-3](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Historical comparability has three important limitations:

- The statements retrospectively include X and xAI through common-control accounting, even before their February 2026 legal combination with SpaceX.
- The share data reflect a May 2026 five-for-one split.
- Cursor is consolidated only from August 14, 2026, making Q3 and TTM SI growth partly acquisitive.

These are sourced facts, not normalization judgments. [SEC prospectus, “Basis of Presentation” and financial statements](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SEC 10-Q, Note 1, p. 10](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

PwC’s annual opinion is clean. The September 2026 10-Q says disclosure controls were effective and reports no material change in internal control. However, PwC has not yet audited the 2026 acquisitions or the rapid SI expansion; that is a limitation, not an identified control failure. [SEC 10-Q, Item 4, p. 56](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

## Financial history

| Fiscal year | Revenue fact | Gross margin derived | Operating margin derived | Net margin derived | Capex/revenue derived | D&A/revenue derived | WC investment/revenue derived | SBC/revenue derived |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2023 | $10,387 | 41.2% | (33.7%) | (44.6%) | 42.5% | 25.4% | (19.3%) | 6.5% |
| 2024 | $14,015 | 42.9% | 3.3% | 5.6% | 79.7% | 27.3% | (11.9%) | 5.6% |
| 2025 | $18,674 | 49.4% | (13.9%) | (26.4%) | 111.0% | 35.9% | (11.2%) | 10.4% |

Negative working-capital investment denotes a cash source, largely from deferred revenue and other liabilities. Source figures are the audited statements of operations and cash flows, pp. F-5 and F-8; ratios are derived. [SEC prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The trend is not a conventional margin progression. Connectivity improved sharply, while AI/SI and Starship spending caused consolidated margins to swing. Capex rose from $4.4 billion in 2023 to $20.7 billion in 2025 and then to $48.1 billion in only the first nine months of 2026.

## Current company guidance

These are management statements, not research assumptions:

| Item | Company statement | Classification |
|---|---|---|
| Q4 2026 capex | $35–$40 billion | Fact: guidance |
| Q4 gross margin | Expected to be more consistent with Q2 than Q3 because Q3 included one-time benefits and favorable mix | Fact: qualitative guidance |
| End-2026 nameplate compute | 2.5–3.0 GW | Fact: guidance |
| December 2026 annualized revenue run rate | Goal of $100 billion, defined from December monthly revenue | Fact: management goal, not a forecast adopted here |
| Q1 2027 revenue | $33–$37 billion | Fact: guidance |
| New compute deployment payback | Management said less than one year at pricing slightly above $50 per watt | Fact: management claim; unit inputs and customer-level cash flows were not disclosed |

Source: [SpaceX, *Third Quarter 2026 Webcast Transcript*, pp. 6–7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf).

Musk also discussed much larger 2027 aspirations. Those are not treated as company guidance or analytical inputs.

## One-offs and normalization inventory

No normalized earnings figure is imposed at this research stage. These items are isolated so a later stage can decide which are recurring.

| Period | Item | Amount | Financial-statement location | Classification |
|---|---|---:|---|---|
| 2023 | X/Twitter intangible impairment following rebranding | $3,775 expense | Impairment | Fact; non-recurring |
| 2023 | X workforce/facility restructuring | $237 expense | Restructuring | Fact; non-recurring program |
| 2024 | Restructuring | $213 expense | Restructuring | Fact |
| 2024 | Space and Connectivity asset impairments | $63 expense | Impairment | Fact |
| 2024 | Digital-asset fair-value gain | $955 gain | Other income/cash-flow reconciliation | Fact; volatile noncash item |
| 2025 | Restructuring | $487 expense | Restructuring | Fact |
| 2025 | Space asset impairment | $38 expense | Impairment | Fact |
| 2025 | Digital-asset fair-value loss | $112 expense | Other income/cash-flow reconciliation | Fact; volatile noncash item |
| TTM | Restructuring | $9 expense | $487 + $(6) − $472 | Derived |
| TTM | Impairment | $9 expense | $38 + $0 − $29 | Derived |
| TTM | Debt-extinguishment loss from refinancing X/xAI debt | $1,545 expense | Other expense/cash-flow reconciliation | Fact |
| Q3/TTM | Acquisition-related SBC for Cursor and Mesh awards | $1,217 expense | Cost of revenue $6; R&D $1,022; SG&A $189 | Fact; expense remains in owner cash flow |
| Q3/TTM | Cursor/Mesh acquisition costs | $8 expense | SG&A/acquisition footnote | Fact |
| Q3/TTM | Provisional tax benefit from partial valuation-allowance release | $449 benefit | Income-tax provision | Fact |
| Q3/TTM | Unrealized gain on unconsolidated investments | $532 gain, including $561 on TBC | Other income | Fact; noncash |
| Q3/TTM | Connectivity tariff-refund benefit | Approximately $157 benefit | Cost of revenue; management said roughly three percentage points of Q3 Connectivity gross margin | Derived approximation: 3% × $5,248 |
| TTM | Digital-asset fair-value loss | $565 loss | $112 loss + $64 loss − $389 gain | Derived; noncash and volatile |

Sources: [SEC prospectus, statements of operations/cash flows and Notes 19–20, pp. F-5, F-8 and F-57–F-60](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SEC 10-Q, cash flows and Notes 14–17, pp. 9 and 27–31](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm); [Q3 transcript, pp. 6–7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf).

The items should not simply be summed: some are pretax, one is a tax benefit, and the $561 TBC gain is a component of the $532 net investment gain.

## Balance sheet, debt and excess assets

### Debt

At September 30, 2026:

| Instrument | Principal/carrying amount | Terms |
|---|---:|---|
| SpaceX unsecured notes | $25,000 principal; $24,855 net carrying value | Five tranches due 2031, 2033, 2036, 2046 and 2056; 5.35%–6.65% coupons; 5.855% weighted coupon and 6.072% effective rate |
| Legacy X notes | $27 | Fixed-rate notes |
| Other financings | $12,979 | Primarily failed sale-leaseback financings for SI equipment; weighted fixed rate 6.3% |
| Total debt | $38,006 principal; $37,861 net carrying value | — |
| Finance leases | $983 | Separate from debt principal |
| Total debt and finance leases | $38,989 principal/liability; $38,844 net carrying amount | $2,698 current; $36,146 long-term |

The largest related-party component is $12,897 million of financing involving Valor, whose founder Antonio Gracias is a SpaceX director. It produced $864 million of nine-month interest expense. [SEC 10-Q, Notes 9 and 17, pp. 17–20 and 31–32](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Debt principal maturities are:

| Period | Principal fact |
|---|---:|
| Remaining 2026 | $495 |
| 2027 | $2,425 |
| 2028 | $2,867 |
| 2029 | $3,422 |
| 2030 | $3,597 |
| Thereafter | $25,200 |
| Total | $38,006 |

SpaceX also had $37,840 million of non-cancelable commitments, chiefly SI infrastructure, cloud capacity and spectrum: $2,309 million in the remainder of 2026, $25,569 million in 2027, $4,637 million in 2028, $2,071 million in 2029, $1,221 million in 2030 and $2,033 million thereafter. [SEC 10-Q, Note 16, p. 28](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

### Excess-assets judgment

Reported liquid and separately identifiable assets were:

- Cash: $51,294 fact.
- Current marketable securities: $38,561 fact.
- Long-term government and corporate securities: $297 fact.
- Bitcoin: 18,712 units, fair value $1,573 fact.
- Equity-method investments: $653 fact.
- Restricted cash: approximately $2,093 fact, excluded.

I use a **$30,000 million minimum operating-liquidity balance**, a judgment based on the $24,747 million pre-IPO cash balance, the company’s much larger current operating scale, $35–$40 billion of Q4 capex guidance and the concentration of commitments in 2027.

The derived excess-assets amount is:

`cash 51,294 + current securities 38,561 − minimum operating liquidity 30,000 + long-term securities 297 + Bitcoin 1,573 + equity investments 653 = 62,378`.

This $62,378 million is provisional. It is available as a separately valued asset only if the operating forecast already funds the guided capex and commitments. Otherwise treating all of it as excess would double count cash that the business is about to consume. Restricted cash is excluded. [SEC 10-Q, balance sheet and Note 7, pp. 4 and 16](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

## Shares and dilution

As of October 15, 2026, 8,246,541,218 Class A and 5,334,522,491 Class B shares were outstanding, for **13,581,063,709 current basic economic shares**. [SEC 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

The best-supported valuation-date diluted proxy is:

`13,581,063,709 current basic + 533,000,000 Q3 treasury-stock equivalents = 14,114,063,709 shares`.

The 533 million consists of 457 million option, 75 million RSU and 1 million ESPP equivalents used for Q3 diluted EPS. This is a proxy because the filing does not provide a valuation-date treasury-stock calculation.

Important anti-double-counting point: 1.302 billion Musk performance-restricted Class B shares were issued, outstanding and voting, so they are already inside the cover-page count. Although the EPS footnote excludes 1.333 billion performance-conditioned awards from diluted EPS because their conditions were unmet, the 1.302 billion issued restricted shares must not be added to the cover count again. The company separately reserved 508 million shares for outstanding options, 142 million for RSUs and 324 million for possible future grants. Future grants are not current securities and are not included in the base proxy. [SEC prospectus, pp. 19 and 235–237](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SEC 10-Q, Notes 12–14, pp. 25–27](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

## Business model and owner-cash-flow drivers

### Space

Space sells:

- Launch services using Falcon 9 and Falcon Heavy, generally one- to five-year fixed-price contracts recognized when a payload is launched or deployed.
- Launch and development work using Falcon, Dragon and Starship, generally fixed-price contracts lasting up to fourteen years, often recognized over time using cost-to-cost estimates.
- Government spacecraft development, crew/cargo, national-security and other mission services.

SpaceX is almost always the prime contractor on its U.S. government contracts. Launch contracts use milestone payments, but the government can terminate for convenience, reduce scope, audit costs, revoke clearances or debar the company. Fixed pricing transfers cost-overrun risk to SpaceX. [SEC prospectus, pp. 98–99 and 225](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Internal Starlink launches do not create Space segment revenue. Launch costs are capitalized into Connectivity satellites. Thus launch cadence and Space segment revenue can diverge.

The principal cash drivers are customer launch count and mix, recognized development milestones, reuse/refurbishment cost per flight, Starship R&D, launch-site capex and the share of capacity allocated internally.

### Connectivity

Connectivity earns from:

- Consumer broadband subscriptions priced by geography and speed, normally month-to-month, plus terminal sales.
- Aviation, maritime, land, government and other enterprise services using subscriptions, data consumption or reserved capacity.
- Starshield development and services, commonly multi-year.
- Starlink Mobile revenue-sharing arrangements with mobile-network operators.

Mobile connectivity agreements are generally one to five years, but customers can usually terminate at any time. Consumer contracts therefore offer limited contractual lock-in; aviation and other installed enterprise systems have more practical switching friction. [SEC prospectus, revenue-recognition Note 3, pp. F-20–F-23](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Owner-cash-flow drivers are subscriber count, ARPU, churn, terminal cost, satellite and launch capex, satellite depreciation/replacement life, network capacity, aviation installations and enterprise contract retention.

### Super Intelligence

SI earns from:

- X advertising, generally cancellable short-term arrangements.
- X and Grok subscriptions lasting a month to one year.
- Data licences lasting a month to two years.
- Grok API consumption or stand-ready access.
- Cursor subscriptions and enterprise coding products.
- Third-party compute-capacity contracts.

A disclosed Google cloud-services agreement covers approximately 110,000 NVIDIA GPUs at $920 million per month from October 2026 through June 2029, but either party may terminate after December 31, 2026 with 90 days’ notice. That is a derived $11.04 billion annual run rate while fully effective, not guaranteed backlog through 2029. [SEC, SpaceX Rule 433 Cloud Service Agreement disclosure](https://www.sec.gov/Archives/edgar/data/1181412/000162828026041150/spacexagreementfwp.htm).

The principal cash drivers are energized compute capacity, utilization, realized price per watt, GPU and power cost, cloud commitments, depreciation, model-training consumption, advertising demand and customer concentration.

## Customers, contracts and bargaining power

Customer concentration has increased materially:

- Customer A accounted for 16.6% of Q3 and 17.3% of nine-month 2026 consolidated revenue and bought from all three segments.
- Customer B, in SI, accounted for 34.5% of Q3 and 24.2% of nine-month revenue but was below 10% in the prior-year periods.
- One customer represented 27.7% of September 30 accounts receivable.
- The filing anonymizes these customers. It is not appropriate to identify Customer B as Google or Anthropic without direct confirmation.

Backlog was $62,959 million at September 30, of which $17,520 million was deferred revenue. About 67% is expected within one year, 27% in years one to three and 6% thereafter. Backlog excludes services billed and recognized as delivered, and government contracts remain terminable. [SEC 10-Q, Note 3 and MD&A, pp. 12–13 and 38](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

The emerging SI concentration gives large compute customers meaningful bargaining power, especially where contracts contain termination rights. Government dependence similarly creates customer power despite signed awards.

## Suppliers and inputs

SpaceX is vertically integrated but not supplier independent. The prospectus says all three segments use sole- or limited-source inputs and that advanced chip suppliers depend on a concentrated fab base. GPUs and specialized networking equipment come from a small number of qualified vendors, and SpaceX had no long-term material arrangements with its direct GPU suppliers, purchasing on order. Power, water and telecom availability are additional SI constraints. [SEC prospectus, risk factors pp. 37–38 and Note 2 p. F-13](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

This produces:

- Supplier power over SI chip price and delivery.
- Technology-obsolescence risk on rapidly purchased GPU generations.
- Exposure to power and environmental permitting.
- A mismatch between non-cancelable cloud commitments and potentially variable utilization.
- Some mitigation from internal launch, satellite, terminal, engine and infrastructure manufacturing, but not from a proven internal semiconductor supply chain.

Tesla is also a related-party supplier. SpaceX bought $480 million of Megapacks in the first nine months of 2026 after buying $506 million of Megapacks and $131 million of Cybertrucks in 2025. [SEC 10-Q, Note 17, pp. 31–32](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

## Unit economics and capital returns

### Space

Derived from reported Q3 operations:

- Launch-service revenue per customer launch: $1,130 / 12 = **$94.2 million**.
- Nine-month launch-service revenue per customer launch: $2,108 / 29 = **$72.7 million**.
- Q3 total mass per launch: 476 metric tons / 35 Falcon and Starship launches = **13.6 tons**.

These are revenue-recognition averages, not quoted launch prices, because they mix missions and contract timing.

Space’s Q3 operating result was approximately breakeven at a $7 million loss, but the first nine months lost $1,211 million. A stand-alone mature-launch return cannot be isolated because internal launches are capitalized in other segments and Starship R&D remains in Space expenses.

### Connectivity

- Q3 consumer ARPU: **$69 per month**, a sourced fact.
- September 30 consumer service lines: **13.6 million**, a sourced fact.
- Q3 gross margin: `(5,248 − 2,368) / 5,248 = 54.9%` derived. Management said roughly three points came from a one-time tariff refund.
- Q3 operating margin: `2,367 / 5,248 = 45.1%` derived.
- Nine-month operating margin: `5,211 / 12,796 = 40.7%` derived.
- Nine-month capex/revenue: `4,242 / 12,796 = 33.2%` derived.

The ARPU decline shows that subscriber growth does not translate one-for-one into revenue growth. Network capacity and terminal economics remain central.

### SI

- September nameplate compute: **1.7 GW**, a sourced fact, but nameplate is neither utilization nor consumed power.
- Q3 revenue: **$7,560 million**; operating income **$431 million**.
- Q3 operating margin: **5.7%** derived.
- Nine-month operating margin: **(30.1%)** derived.
- Nine-month capex/revenue: **365.6%** derived.
- Q3 Cursor revenue from August 14 onward: **$608 million** fact.
- Q3 operating income excluding $1,217 million of acquisition-related SBC would be about $1,648 million derived, close to management’s $1.6 billion presentation. SBC remains a real common-shareholder expense and is not added back to owner cash flow.

A defensible return on SI invested capital cannot yet be calculated. SpaceX does not disclose segment assets, customer utilization, maintenance/growth capex, energy cost, GPU replacement cycles or contract-level cash flows. Management’s sub-one-year payback claim is therefore not independently reproducible.

## Industry structure and competitors

### Launch

The FAA recorded 195 licensed launches in FY2025:

| Operator | Launches | FAA-licensed share |
|---|---:|---:|
| SpaceX | 161 | 83.0% |
| Rocket Lab | 15 | 7.7% derived |
| Blue Origin | 10 | 5.1% derived |
| ULA | 4 | 2.1% derived |
| Stratolaunch | 4 | 2.1% derived |
| Firefly | 1 | 0.5% derived |

This is U.S.-regulated launch activity, not global industry revenue share. [FAA forecast, p. 51](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY_2026-2046_Full_Forecast_Document_Tables.pdf).

SpaceX identifies ULA, Arianespace, Northrop Grumman, Blue Origin, Rocket Lab, Firefly and Relativity as principal rivals. Rocket Lab’s 2025 filing illustrates the smaller-rival economics: 21 missions, $199 million of launch-services revenue and $117.8 million of launch-services cost, implying a derived 40.8% launch gross margin before corporate R&D and overhead. Rocket Lab nevertheless reported a $198 million consolidated loss as it developed Neutron. [Rocket Lab 2025 Form 10-K, pp. 47–50](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm).

Entry requires capital, technical reliability, licences, launch sites and customer qualification. Substitution comes from rideshare, alternate launch vehicles, national launch systems, and eventually on-orbit servicing or longer-lived satellites.

### Connectivity

Starlink competes with terrestrial fiber, cable and fixed wireless; GEO operators such as Viasat, SES and EchoStar; LEO/MEO systems including Amazon LEO, OneWeb, Telesat Lightspeed and Iridium; and direct-to-device providers such as AST SpaceMobile, Lynk, Globalstar and Skylo.

The FCC’s August 2026 correction reported Starlink growing from six million to twelve million global subscribers between June 2025 and June 2026. SpaceX subsequently reported 13.6 million consumer lines at September 30. A reliable denominator for global LEO-broadband subscribers is not published, so a precise market share cannot be established. Satellite represented only 2.3% of U.S. fixed-broadband connections in the FCC’s June 2025 data, underscoring that terrestrial networks remain the larger substitute. The FCC also acknowledged congestion-dependent reliability and location-dependent speeds. [FCC, *2026 Section 706 Report*, paras. 131 and 202–203, with August 18 erratum](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf); [FCC erratum](https://docs.fcc.gov/public/attachments/DOC-424235A1.pdf).

### SI

The relevant markets are fragmented: frontier models, enterprise AI, developer tools, social media, advertising and compute infrastructure. Named competitors include OpenAI, Anthropic, Google, Meta, Microsoft, open-source models, Threads, Reddit, TikTok, CoreWeave, Nebius and hyperscale cloud providers. No comparable market-share measure is disclosed for SpaceX’s combined SI segment, and its Q3 mix was unusually affected by compute contracts and the mid-quarter Cursor acquisition. [SEC prospectus, “Competition,” pp. 219–220](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

## Management and capital allocation

Elon Musk has been CEO, CTO and chair since 2002. Gwynne Shotwell has been president and COO since 2008, and Bret Johnsen CFO since 2011. Their tenure spans Falcon’s commercialization, reusable boosters and Starlink’s growth. It also spans the acquisition and retrospective consolidation of X/xAI, which produces the current SI losses and legal exposure. [SEC prospectus, “Management,” pp. 226–228](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

Capital deployment has been aggressive:

- Capex rose from $4.4 billion in 2023 to $11.2 billion in 2024, $20.7 billion in 2025 and $48.1 billion in nine-month 2026.
- The June IPO and full over-allotment raised about $85.7 billion net.
- SpaceX issued $25 billion of long-term unsecured notes and used part of the proceeds to refinance costly X/xAI obligations, recording a $1.5 billion extinguishment loss.
- Cursor cost $42.5 billion, primarily stock, and produced preliminary goodwill of $36.6 billion. Mesh Optical cost $249 million.
- Nine-month 2026 repurchases totaled $4.4 billion, including $2.4 billion from current and former xAI employees. Repurchased shares were retired.
- No common dividend has ever been declared.

Sources: [SEC 10-Q, Notes 9, 12 and 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm); [SEC prospectus, financial statements and capital allocation](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

The central capital-allocation question is not access to capital but whether very high SI and Starship investment generates returns before technology obsolescence, customer termination or dilution absorbs the benefit.

## Governance and ownership

Class A has one vote per share; Class B has ten and elects 51% of the board while any Class B remains outstanding. The IPO prospectus reported Musk with approximately 82.4% voting power immediately after the base offering and 84.4% including certain options under a different presentation. A current post-IPO beneficial-ownership filing sufficient to recompute his exact November voting percentage was not located; the current cover confirms that Class B remains the majority of voting power.

Musk’s 1.302 billion voting performance-restricted Class B shares vest only if:

- 1.0 billion shares satisfy market-capitalization tranches from $0.5 trillion to $7.5 trillion and SpaceX establishes a permanent Mars colony of at least one million inhabitants; and
- 302.1 million shares satisfy market-capitalization tranches from $1.065 trillion to $6.565 trillion and non-Earth data centers achieve 100 terawatts of annual compute.

The shares can be voted before vesting. This aligns incentives with extremely large-scale outcomes but also gives control before economic performance conditions are met. [SEC prospectus, pp. 235–237 and 253](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

SpaceX is a controlled company and uses exemptions from independent-board and fully independent compensation/nominating-committee requirements. Its initial audit committee had two independent directors, with a third to be appointed within the Nasdaq transition period. Donald Harrison resigned November 4, 2026 without a reported disagreement. [SEC prospectus, pp. 230–232](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SEC, November 4, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm).

A pending strategic conflict is explicit: the board formed a special committee to examine a possible Tesla combination. No determination has been made, and any transaction would require the special committee, board and controlling shareholder. [SEC 10-Q, MD&A p. 38](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

## Regulation and litigation

### Regulation

- **Space:** FAA launch/reentry licensing, FCC radio licences, ITU coordination, orbital-debris rules, export controls, FAR/DFARS, security clearances and environmental review.
- **Connectivity:** FCC satellite, earth-station and spectrum authorizations; country-by-country market access; typical U.S. spectrum terms of 10–15 years; interference and debris obligations.
- **SI/X:** the EU Digital Services Act and AI Act, U.S. state AI rules, GDPR and other privacy laws, content moderation, copyright, consumer protection, export controls, environmental/air permits and power/water approvals.
- **Government work:** termination-for-convenience, audit, debarment and security-clearance exposure.
- **Environmental:** launch sites, fuel handling, data-center turbines, wastewater and air emissions require permits and may face injunctions.

[SEC prospectus, “Government Regulation,” pp. 221–225](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

### Material proceedings

At September 30, probable and estimable litigation losses were accrued at $350 million; other possible losses could not be estimated.

Material matters include:

- A €120 million EU DSA fine against X and related parties, appealed in February 2026.
- A $105 million Vidstream patent verdict plus $67 million prejudgment interest, with cross-appeals pending.
- Dutch privacy matters claiming classes of 11 million and 7.8 million users; the first was denied class status and the second still faced an admissibility question.
- Multiple Grok image-generation suits and a Virginia notice concerning allegedly nonconsensual or sexualized imagery; damages are unspecified.
- Clean Air Act litigation challenging COLOSSUS II gas turbines.
- A Grok tracking/privacy class action.
- A Memphis-area construction dispute in which SpaceXAI seeks more than $500 million and defendants assert roughly $569 million of liens and counterclaims.

[SEC 10-Q, Note 16, pp. 28–31](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

These matters affect SI’s regulatory cost, brand, data access and facility timing. The unestimated matters should not be converted into a false point liability at this stage.

## Outside views and contrary evidence

Outside material was used to identify questions, not to choose assumptions or probabilities.

- Customer complaints and practitioner discussion raise congestion, pricing and support quality as possible Starlink limits. Fast Company summarized almost 1,000 FCC complaints, and a November Reddit discussion showed both price dissatisfaction and real installation friction. These are anecdotal leads. The verifiable core is the FCC’s congestion warning and SpaceX’s own 16.9% year-over-year ARPU decline. [Fast Company, “We obtained nearly 1,000 complaints about SpaceX’s Starlink,” April 29, 2026](https://www.fastcompany.com/91532281/spacex-starlink-fcc-complaints); [Reddit r/Starlink discussion, November 7, 2026](https://www.reddit.com/r/Starlink/comments/1xqa7wg/i_love_my_starlink_but_they_are_quickly/).

- Anonymous employee discussions repeatedly describe demanding hours and retention pressure, but those accounts cannot establish turnover or productivity. They remain unverified leads and do not support a moat. [Reddit r/aerospace practitioner discussion, April 16, 2026](https://www.reddit.com/r/aerospace/comments/1smupwg/is_spacex_worth_it_for_experienced_engineers/).

- NASA’s Inspector General provides the most important primary contrary evidence on Starship: at the report date, SpaceX had not demonstrated the 12–24 day pad turnaround needed for HLS propellant aggregation, vehicle-to-vehicle cryogenic transfer remained outstanding, and the Artemis III lander schedule had slipped at least two years. [NASA OIG, *HLS Schedule Delays Driven by Technical Challenges and Unsettled Designs*, IG-26-004, pp. 12–14](https://www.oversight.gov/sites/default/files/documents/reports/2026-03/IG-26-004.pdf).

- After the latest filing, AP reported that Flight 15 reached orbit, deployed 26 Starlink satellites and returned the upper stage to a tower catch, while the booster recovery failed and ended in an explosion. This is a meaningful new external report as of the valuation date, but no subsequent SEC filing or FAA closeout was available. It therefore strengthens evidence of progress without establishing fully reusable, rapid operations. [Associated Press, “SpaceX’s Starship returns from orbit and is captured by launch pad arms,” November 14, 2026](https://apnews.com/article/spacex-elon-musk-starship-rocket-df394c1b5a0f85e11194f9ff7db9ee6b).

No analyst rating, price target, estimate or consensus number entered this research.

## Source register

All electronic sources were retrieved November 15, 2026, approximately 01:44–02:05 CST.

1. **SEC**, [Space Exploration Technologies Corp. Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), cover; financial statements pp. 4–9; Notes 1, 3, 7, 9 and 12–20, pp. 10–37; MD&A pp. 38–54; controls p. 56.
2. **SEC**, [Space Exploration Technologies Corp. IPO prospectus dated June 11, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), business and MD&A pp. 82–225; management and governance pp. 226–253; audited statements pp. F-1–F-60.
3. **SpaceX Investor Relations**, [Third Quarter 2026 Webcast Transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), pp. 1–13, especially pp. 5–9.
4. **SEC/SpaceX**, [Rule 433 Cloud Service Agreement disclosure](https://www.sec.gov/Archives/edgar/data/1181412/000162828026041150/spacexagreementfwp.htm), agreement terms.
5. **FAA**, [Aerospace Forecast FY2026–2046](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY_2026-2046_Full_Forecast_Document_Tables.pdf), commercial-space activity and licensed-launch chart, p. 51.
6. **FCC**, [2026 Section 706 Report, FCC 26-55](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf), satellite broadband discussion; [August 18, 2026 erratum](https://docs.fcc.gov/public/attachments/DOC-424235A1.pdf), paragraph 131 subscriber correction.
7. **NASA Office of Inspector General**, [HLS Schedule Delays Driven by Technical Challenges and Unsettled Designs, IG-26-004](https://www.oversight.gov/sites/default/files/documents/reports/2026-03/IG-26-004.pdf), pp. 5 and 12–14.
8. **SEC**, [Rocket Lab 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm), pp. 47–50 and launch KPIs.
9. **SEC**, [SpaceX November 4, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm), Item 5.02.
10. **SEC**, [Founders Fund amended Schedule 13G](https://www.sec.gov/Archives/edgar/data/1181412/000142601226000007/xslSCHEDULE_13G_X02/primary_doc.xml), ownership table dated November 13, 2026.
11. **Associated Press**, [SpaceX’s Starship returns from orbit and is captured by launch pad arms](https://apnews.com/article/spacex-elon-musk-starship-rocket-df394c1b5a0f85e11194f9ff7db9ee6b), November 14, 2026, outside-source current-event check.
12. **Fast Company**, [We obtained nearly 1,000 complaints about SpaceX’s Starlink](https://www.fastcompany.com/91532281/spacex-starlink-fcc-complaints), April 29, 2026; outside lead checked against FCC and SpaceX disclosures.
13. **Reddit**, [Starlink customer discussion](https://www.reddit.com/r/Starlink/comments/1xqa7wg/i_love_my_starlink_but_they_are_quickly/) and [aerospace employee/practitioner discussion](https://www.reddit.com/r/aerospace/comments/1smupwg/is_spacex_worth_it_for_experienced_engineers/); anecdotal, not treated as sourced operating facts.

## Required concluding tables

### Baseline

TTM equals FY2025 + 9M2026 − 9M2025. Raw period figures are sourced facts; TTM figures are derived. Working-capital investment is the negative of the cash-flow-statement contribution from receivables, inventory, prepaid/other assets, accounts payable, deferred revenue, lease liabilities where separately reported and other liabilities.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $18,674 fact | $27,083 fact | $13,714 fact | $32,043 derived |
| Consolidated net income/(loss) | $(4,937) fact | $(413) fact | $(2,590) fact | $(2,760) derived |
| Net income/(loss) attributable to common | $(4,937) fact | $(1,084) fact | $(2,590) fact | $(3,431) derived |
| Depreciation and amortization | $6,701 fact | $8,934 fact | $4,784 fact | $10,851 derived |
| Capex—purchases of PP&E | $20,737 fact | $48,069 fact | $13,846 fact | $54,960 derived |
| Working-capital investment; negative is cash source | $(2,089) derived from filing lines | $(375) derived | $(455) derived | $(2,009) derived |
| Share-based compensation | $1,947 fact | $3,833 fact | $1,044 fact | $4,736 derived |
| Net borrowing, after debt and finance-lease principal repayments | $8,902 derived | $11,719 derived | $4,720 derived | $15,901 derived |
| Other identified reinvestment—intangible purchases | $0 fact | $866 fact | $0 fact | $866 derived |
| Mechanical owner cash flow, unnormalized | — | — | — | $(30,496) derived |

Sources: [SEC prospectus, pp. F-5 and F-8](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SEC 10-Q, pp. 5 and 9 and Note 13](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

### Segments

The annual filing calls the third segment AI; the latest 10-Q renamed it SI. All operating expenses are allocated to the segments, so the unallocated operating-cost line is zero.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Space | $4,086 fact | $3,796 fact | $(657) fact | $21 fact |
| Connectivity | $11,387 fact | $7,599 fact | $4,423 fact | $2,006 fact |
| AI, renamed SI in 2026 | $3,201 fact | $2,620 fact | $(6,355) fact | $(1,561) fact |
| Unallocated operating costs | $0 | $0 | $0 | $0 |
| Consolidated | $18,674 | $14,015 | $(2,589) | $466 |

Source: [SEC prospectus, Note 19, pp. F-57–F-59](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).

### Moats

Every row below is a judgment based on an existing barrier. Subscriber totals, market share and margin are evidence of outcomes, not the barriers themselves.

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Falcon reusable-launch learning system | Space | Process power and learning curve | Lower depreciation and marginal launch cost; higher cadence | Hundreds of flight-proven missions, recovery/refurbishment data, manufacturing feedback and operational know-how not obtainable without repeated flights; 2025 Falcon reuse lowered cost of revenue | Falcon retirement without successful transfer of learning to Starship, or rivals matching reuse, reliability and turnaround | Time-boxed: Falcon is expected to decline as Starship replaces it |
| Launch infrastructure and operating scale | Space | Efficient scale and entry deterrence | Lower cost per launch, flexible manifests and high throughput | Four primary pads, manufacturing, range integration and seven recovery facilities require sunk capital, licences and scarce sites; FAA recorded 83% licensed-launch share | Rival capacity reaches comparable cadence, access rules change, or repeated mishaps restrict licences | Structural, with execution and regulatory erosion |
| Current government/launch eligibility | Space | Regulatory and reimbursement standing | Eligibility for NASA, defense, classified and human-spaceflight work | Existing FAA/FCC authorizations, flight heritage, security clearances and government qualification | Licence or clearance revocation, debarment, material safety failure, or competitor qualification/displacement | Structural |
| Enforceable fixed-price backlog | Whole company | Switching costs and lock-in | Captive demand until delivery and advance funding through deferred revenue | Signed performance obligations totaling $63.0 billion; customers cannot freely replace delivered milestones without contractual consequences | Delivery, cancellation, government termination for convenience or contract runoff | Time-boxed |
| Internal launch access for constellation deployment | Connectivity | Cost advantage | Lower satellite-deployment and replenishment cost and faster capacity addition | Ownership of a high-cadence reusable launch system and vertically integrated satellite production; rivals normally buy launch externally | Rival launch costs/cadence converge, forced access/separation, or Starship/Falcon execution failure | Structural |
| Starlink constellation and ground-network scale | Connectivity | Efficient scale and entry deterrence | Broader coverage and lower fixed cost per served customer | More than 10,000 on-orbit broadband/mobile satellites, over 400 ground sites and an existing global service network require large sunk investment and spectrum coordination | Rival constellations reach comparable scale, capacity congestion overwhelms economics, or technology changes | Structural |
| Existing spectrum and market authorizations | Connectivity | Regulatory and reimbursement standing | Legal access to scarce frequencies and permission to operate | Granted FCC spectrum/system/earth-station authorizations and country approvals; typical U.S. terms are 10–15 years | Expiry/non-renewal, revocation, interference rulings, price/rule changes or loss of market access | Time-boxed to renewal events |
| Aviation, maritime and government installations | Connectivity | Switching costs and lock-in | Retained enterprise demand and reduced price sensitivity | Physical terminal installation, certification, operational integration, downtime and signed contracts make replacement costly | Contract termination/expiry, multi-network terminals or a rival with easier certified installation | Time-boxed and narrower than consumer Starlink |
| X real-time social graph | SI | Network effects | Retained user/creator attention and advertising/subscription demand | Each active user and creator contributes content and audience value to others; the accumulated social graph cannot be recreated immediately | Sustained user/advertiser departure, interoperability mandates, substitution or moderation/regulatory failure | Structural, but exposed to customer and regulatory erosion |
| X-owned real-time data corpus | SI | Proprietary data and evidence base | Fresher model inputs and reduced third-party data-licensing dependence | Ownership and lawful access to the X content stream and interaction graph | Loss of lawful training rights, user migration, mandatory access, or competing data becoming equally useful | Time-boxed to access and continued differentiation |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Starship orbital capacity, rapid reuse and weekly cadence | Contingent or unproven; Flight 15 progress does not yet establish repeatable double-stage reuse or required turnaround | Later outcome definitions and execution risk |
| Orbital AI compute | Contingent or unproven; no operating orbital compute fleet or demonstrated economics | Later outcome probability |
| Terafab/internal chip production | Contingent or unproven; volume production and cost are not demonstrated | Supplier-risk and outcome analysis |
| 83% FAA launch share, more than 80% of global mass and 13.6 million Starlink lines | Result mistaken for cause | Evidence for scale; underlying barriers are reuse, infrastructure, licences and constellation economics |
| $63 billion backlog | Result mistaken for cause unless tied to enforceable contracts | Time-boxed contractual moat only for the signed obligations; otherwise forecast visibility |
| $100 billion December ARR goal and large addressable markets | Market opportunity | Later revenue assumptions, not terminal returns |
| Grok or Cursor model/product quality | Product merit that rivals may match | Customer adoption and outcome probability |
| Broad “vertical integration” claim | Capability claim unless a measured protected cost advantage is identified | Specific internal-launch advantage is included above; the rest belongs in execution |
| SI’s claimed sub-one-year compute payback | Capability/return claim without disclosed customer cash flows, utilization and maintenance capex | Open question and capital-return assumptions |
| Company patent and trade-secret portfolio in general | The filing does not identify the material issued rights, economic benefit or expiries needed for a protected-IP moat | Legal risk and possible future moat evidence |
| SpaceX, Starlink, X or Grok brand | No measured price premium or preference attributable to brand alone | Product merit/reputation risk |
| Consumer Starlink subscriptions | Month-to-month and therefore not contractually locked | Revenue durability and churn assumptions |
| Starlink subscriber “network effect” | More broadband subscribers do not directly improve service for other subscribers; congestion can reduce value | Scale utilization and capacity risk |
| Company-described token/model/adoption “network effect” | Lower token cost can attract usage but does not show each customer raising value for other customers | Unit economics and adoption |
| IPO cash and investment-grade balance sheet | Cushion or diversification; capital does not prevent rivals from competing | Funding and solvency |
| GPU suppliers, cloud partners, Tesla collaboration and grants | Support rivals can obtain; some suppliers have bargaining power over SpaceX | Funding, supplier and execution risk |
| Engineering talent, culture and management ambition | Capability claim without a separately protected result | Execution and key-person risk |
| First-mover status in reuse, LEO broadband or orbital plans | Head start unless locked in by a present barrier | Captured only where installed infrastructure, learning, licences or network effects now exist |
| Segment breadth and recurring revenue | Cushion or diversification | Funding and earnings-volatility analysis |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can Starship achieve repeatable full reuse, pad turnaround and economic cost per kilogram? | Flight 15 reportedly achieved an orbital upper-stage catch but lost its booster; NASA OIG had previously identified unproven 12–24 day pad turnaround and cryogenic transfer. [AP, Nov. 14](https://apnews.com/article/spacex-elon-musk-starship-rocket-df394c1b5a0f85e11194f9ff7db9ee6b); [NASA OIG, pp. 12–14](https://www.oversight.gov/sites/default/files/documents/reports/2026-03/IG-26-004.pdf) | Multiple consecutive full-stack recoveries and reuses, disclosed turnaround, payload and refurbishment cost, cryogenic-transfer completion and final FAA operating licences |
| What are SI’s customer-level returns after maintenance capex and replacement GPUs? | Management claims sub-one-year payback, but nine-month capex was $40.0 billion and segment assets/utilization are undisclosed. [Q3 transcript pp. 6–7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf); [10-Q Note 18](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | Revenue per energized and utilized watt, energy cost, contractual term/termination, GPU life, maintenance capex and cash collections |
| How durable is the concentration in SI cloud customers? | Customer B was 34.5% of Q3 revenue. The Google agreement is terminable on 90 days’ notice after December 31, 2026. [10-Q Note 3](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm); [Google CSA disclosure](https://www.sec.gov/Archives/edgar/data/1181412/000162828026041150/spacexagreementfwp.htm) | Named major-customer disclosures, renewal/termination history, take-or-pay amounts and customer diversification |
| How much capex is maintenance rather than growth? | Capex was $55.0 billion TTM and Q4 guidance is another $35–$40 billion; segment PP&E lives and replacement cadence do not isolate maintenance. | Segment replacement capex, satellite/GPU useful-life evidence, normalized launch-infrastructure maintenance and post-build spending |
| Can Starlink sustain service quality and economics as density rises? | Consumer lines grew to 13.6 million, but ARPU fell 16.9% year over year and the FCC notes congestion sensitivity. [10-Q MD&A p. 47](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm); [FCC 706 Report](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf) | Churn, cohort ARPU, capacity by geography, terminal subsidy, congestion metrics and V3 deployment results |
| Will a SpaceX–Tesla combination occur, and on what terms? | Both boards formed special committees; no determination or agreement exists. [10-Q p. 38](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | Committee recommendation, definitive agreement, fairness materials, exchange ratio, financing and minority-holder protections |
| What is the ultimate legal/regulatory exposure of X, Grok and COLOSSUS? | €120 million DSA fine, $172 million Vidstream judgment/interest, Grok classes, environmental litigation and other unquantified matters; accrued probable loss is $350 million. [10-Q Note 16](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | Final judgments, settlements, regulator orders, revised accruals and operating restrictions |
| What is the current fully diluted ownership and voting control after post-IPO transactions? | Cover shares are current, but Musk’s latest exact beneficial ownership and option exercise status are not fully updated in one filing. The issued CEO restricted shares are already in outstanding shares. | Current Schedule 13D/G or proxy ownership table and a valuation-date treasury-stock calculation |
| How much backlog belongs to each segment, and at what margin and cancellation risk? | Total backlog is $63.0 billion, but segment composition and expected margin are not disclosed. Government contracts can be terminated for convenience. | Segment backlog, cancellation history, funded/unfunded government awards and estimated margin disclosures |
| Can existing supplier access support guided compute deployment? | GPUs are bought mainly by purchase order from a concentrated supplier/fab base, while $25.6 billion of commitments fall due in 2027. | Binding GPU delivery schedules, energized power, data-center permits, supplier diversification and actual end-2026 compute capacity |