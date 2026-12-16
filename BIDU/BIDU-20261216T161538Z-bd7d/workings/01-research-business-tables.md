# Baidu investigation tables

U.S. Nasdaq Global Select Market BIDU ADS. Eight Class A ordinary shares per ADS. Valuation date 2026-12-16 from PowerShell. CFETS official daily USD/CNY central parity 6.7061. Financials and raw amounts in `01-research-financials.md`. See the final research document for source locations.

| Segment | What it sells and how it earns | FY2025 revenue ($bn) | FY2024 revenue ($bn) | FY2025 operating income ($bn) |
|---|---|---:|---:|---:|
| Baidu General Business | Search/feed and lead ads, AI compute and software, streaming, devices, chips, maps and robotaxis | 15.282 | 15.614 | -0.901 |
| iQIYI | Subscriptions, advertising, content licensing and adjacent revenue | 4.069 | 4.358 | 0.034 |
| Unallocated costs / eliminations | No standalone corporate cost row reported in Note 25. Values are intersegment eliminations. | -0.104 | -0.121 | -0.001 |

| Downturn | Industry revenue peak to trough | Prices and volumes | Capacity use, inventories and capex | Consolidated operating margin peak, trough and average | Recovery |
|---|---|---|---|---|---|
| 2018 to 2020 | CTR tracked list-rate spend -18.1% cumulatively. Havas actual spend -26% H1 2020 YoY. Annual digital receipts grew in IMZ; dentsu broad annual spend grew. | Realized CPC unavailable. TV -13.5%, theater -62.6%, tracked internet -18.8% in 2020 at list rates. | Ad slots perishable. Baidu cash capex $1.31bn to $0.76bn. Customer closures/reopening drove bottom. | 15.18%, 13.39%, 11.48% simple average over FY2018–20, 5.87% in FY2019. | Baidu online ad receipts regained FY2019 in FY2021; neither Baidu ads nor CTR regained FY2018 through FY2025. |
| 2021 to 2022 | IMZ China internet ad revenue $81.05bn to $75.87bn, -6.38%. CTR list-rate spend -11.8%. | No comparable split for CPC/impressions. CTR TV -14.6% and cinemas -57.9%; its tracked website ads +11.9%. | Contact-intensive ad demand fell then reopened. Baidu capex $1.62bn to $1.24bn. Unsold inventory perishable. | 8.45%, 12.87%, 10.66% simple average FY2021–22. | IMZ recovered in FY2023. CTR local peak recovered in FY2025. |

| Segment | Revenue | Margin | Capital | Accounting |
|---|---|---|---|---|
| Baidu Search/Feed | Eligible queries/impressions and conversion x net price by format | TAC, serving and inference, sales support, expected credit loss, R&D | Servers, receivables, deposits | Principal gross Union revenue, net agent incentives, SBC as cost |
| Baidu AI Cloud and apps | GPU capacity x utilization x realized unit yield, tokens, seats, projects | Chip depreciation, power, data centers, network, implementation and research | Accelerator cohorts, finance leases, cash prepayments, receivables | External sales only, lease treatment consistent, operational capex includes upfront equipment leases |
| Baidu Apollo and other | Paid rides x net realized yield, OEM subscriptions and units, YY Live net monetization | Per ride and vehicle, partner take, sales and development | Fleet replacement, mapping and validation, content payouts, device inventory | Gross vs net by contractual control, test and free trips are excluded from paid denominator |
| iQIYI | Paying member-months x net yield, ads by impressions, license fees | Content, revenue share, payment fees, bandwidth, cost to acquire members | Content spend, advances and funding gap | Content asset cash spending vs amortization, minority claim on the equity bridge |
| Group | Consolidate through intersegment eliminations | SBC remains operating, separate investment returns and impairment | Operating vs excess cash, leases and credit allocation | Exclude financing/investment income from operating valuation; use comparable book for capital returns |

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|---|
| M1 Owned open-web search distribution | Baidu General | Distribution and platform control | Monetizes high-intent user entry points with less external traffic purchase | Rivals can buy distribution or bypass with apps/agents, but must rebuild recurring multi-topic direct use and advertiser coverage for the same inventory | Commercial intent moves beyond owned surfaces, or paid targeting/distribution limits remove their advantage | Outcome-dependent |
| M2 Existing integrated enterprise workloads | Baidu General | Customer captivity | Migration and validation effort supports retention for deployed integrations | Workflow, data, compliance and orchestration integration. Alibaba, Tencent and Huawei can win new work and support migrations. Generic GPU rental excluded. | Portable tooling makes revalidation cheap or renewals fail | Outcome-dependent, narrow current footprint |
| M3 Authorizations for live driverless service | Apollo Go | Legal and regulatory position | First access to approved routes/geofences while competitors await the same approval | Local road trials and sign-off. Pony and WeRide have achieved permissions, so advantage limited to specific routes/operating areas with earlier approval. | Equivalent authorizations, expiry, suspension or revocation | Time-boxed locally, no exclusivity term verified |
