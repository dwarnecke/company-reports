# Rocket Lab Corporation (RKLB) — Research stage

## Research conclusion

Rocket Lab is now principally a space-systems manufacturer by revenue, while Electron has become a profitable launch product at the vehicle-contribution level. TTM revenue was $881.9 million, comprising $644.7 million of Space Systems and $237.2 million of Launch Services. Both segments generated positive gross margins, but consolidated TTM net loss remained $226.9 million because development and corporate spending—particularly Neutron—still substantially exceeded gross profit.

The balance sheet is unusually liquid following large equity offerings: $4.704 billion of cash and marketable securities at September 30, 2026. Most of that liquidity is not freely distributable if the pending Iridium transaction closes: Rocket Lab says the acquisition will require more than $3.0 billion of cash. Using a $350 million minimum operating-cash judgment gives $4.354 billion of gross excess assets but only a $1.354 billion upper bound on uncommitted excess after the disclosed Iridium cash floor.

A material timeline correction is required. Any earlier 2026 Neutron launch assumption is wrong: the November 9, 2026 10-Q says voids were found in a first-stage composite propellant-tank dome and now places the inaugural launch in 2027, without a more specific date. Replacement-dome manufacture, tank assembly, and hydrostatic and cryogenic testing remain outstanding.

The evidence supports several narrow, time-boxed advantages—flight heritage and trust, regulatory standing, dedicated launch/test infrastructure, contract-specific switching costs, and Electron production learning. It does not yet establish a structural moat lasting beyond year 10. Neutron, vertical integration, backlog, liquidity, pending Iridium ownership, patents without disclosed scope, and the size of the space market are not current moats.

No market quote, analyst target, consensus estimate, or reverse DCF entered this research.

## Evidence convention and reproducibility

- **[F] Sourced fact:** directly disclosed by a filing, regulator, government agency, or identified outside source.
- **[D] Derived amount:** arithmetic reproduced in the working script.
- **[J] Judgment:** an analytical choice, explicitly labeled.
- Monetary amounts are USD millions unless stated otherwise.
- Calculations use PowerShell decimal arithmetic and passed the prescribed `10 / 4 = 2.5` check. The reusable calculation file is [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261109T234029Z-4cf1/workings/01-research-baseline.ps1).

### Source register

Each source was last checked on **2026-11-09 at 17:57 CST**.

- **S1.** SEC/Rocket Lab Corporation, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm), filed November 9, 2026. Locators: cover; financial statements pp. 5–8; Notes 1, 3–4, 7–8 and 11–19; MD&A pp. 34–48.
- **S2.** SEC/Rocket Lab Corporation, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm), filed February 26, 2026. Locators: Business pp. 4–12; Risk Factors pp. 18–41; MD&A pp. 43–56; audited statements and notes pp. F-1–F-43.
- **S3.** SEC/Rocket Lab USA, Inc., [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000162828025008724/rklb-20241231.htm), filed February 27, 2025. Locators: Items 7–8; Statements of Operations and Cash Flows; revenue, debt, SBC, segment and acquisition notes.
- **S4.** SEC/Rocket Lab USA, Inc., [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000095017024022160/rklb-20231231.htm), filed March 6, 2024. Locators: Items 7–8; financial statements pp. F-4 onward; government assistance, debt, SBC and segment notes.
- **S5.** SEC/Rocket Lab USA, Inc., [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000095017023006499/rklb-20221231.htm), filed March 7, 2023. Locators: Business; MD&A; Statements of Operations and Cash Flows; warrant, debt, SBC and segment notes.
- **S6.** SEC/Rocket Lab USA, Inc., [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000095017022004458/rklb-20211231.htm), filed March 23, 2022. Locators: cover; MD&A; Statements of Operations and Cash Flows; transaction, warrant and compensation notes.
- **S7.** SEC/Rocket Lab Corporation, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000073/rklb-11092026ex991.htm), furnished November 9, 2026. Locators: business highlights; “Fourth Quarter 2026 Guidance”; financial tables.
- **S8.** SEC/Rocket Lab Corporation, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1819994/000162828026023922/rklb-20260406.htm), filed April 6, 2026. Locators: Security Ownership; Board and Corporate Governance; Executive Compensation; Related-Person Transactions; Series A rights.
- **S9.** FAA, [Aerospace Forecast Fiscal Years 2026–2046](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY_2026-2046_Full_Forecast_Document_Tables.pdf), pp. 49–51.
- **S10.** NASA Small Spacecraft Systems Virtual Institute, [“10.0 Integration, Launch, and Deployment”](https://www.nasa.gov/smallsat-institute/sst-soa/integration-launch-and-deployment/), updated May 18, 2026, §§10.1 and 10.3.1–10.3.2.
- **S11.** U.S. GAO, [GAO-25-107228, “National Security Space Launch”](https://files.gao.gov/reports/GAO-25-107228/index.html), June 30, 2025. Locators: “Phase 3 Strategy,” “Lane 1 Is Intended to Facilitate New Providers,” Tables 2–3.
- **S12.** Ars Technica/Stephen Clark, [“Neutron’s first launch slips again amid trouble with carbon composites”](https://arstechnica.com/space/2026/10/rocket-lab-announces-another-delay-for-its-medium-lift-neutron-rocket/), October 15, 2026, §§“Scaling up” and “Curing the void.”
- **S13.** Bleecker Street Research, [“Rocket Lab: We Think It’s Gonna Be a Long, Long Time”](https://www.bleeckerstreetresearch.com/research/rklb), dated February 25, with disclosed short position. Locators: initial disclosure and Neutron-timing sections.
- **S14.** Reddit r/RKLB, [“Still long RKLB, but let’s actually talk about the cash raises and Neutron delays…”](https://www.reddit.com/r/RKLB/comments/1vl4nyt/still_long_rklb_but_lets_actually_talk_about_the/), practitioner discussion retrieved as above.

## Valuation date and security

**Valuation date:** November 9, 2026, read from the shell at `2026-11-09 17:54:42 -06:00`. **[F]**

The security is **Rocket Lab Corporation common stock, par value $0.0001**, trading under **RKLB on the Nasdaq Global Select Market**. This is the listed class to which later per-share valuation must be tied. Rocket Lab Corporation became the successor issuer to Rocket Lab USA, Inc. in a May 23, 2025 holding-company reorganization. **[F]** ([S1, cover](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, Note 1](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

A separate Series A Convertible Participating Preferred class has the same economic participation and one-for-one conversion ratio as common stock but gives Peter Beck’s family trust limited board-designation and consent rights. It is not the listed RKLB security but belongs in the diluted denominator. **[F]**

## Baseline financial inputs

### TTM bridge

TTM is fiscal 2025 plus nine months ended September 30, 2026 minus nine months ended September 30, 2025. Capex is cash purchases of property, plant and equipment. Working-capital investment is the sign-reversed net cash-flow effect from accounts receivable, contract assets, inventory, prepaids, trade payables, accrued expenses, employee benefits, contract liabilities and other current liabilities. SBC is shown for dilution and margin analysis but is already expensed in net income and must not be added back in later owner-cash-flow calculations. **[F/D]** ([S1, pp. 6 and 8](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, pp. F-6 and F-9](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

| Line | FY2025 [F] | 9M2026 [F] | 9M2025 [F] | TTM calculation [D] |
|---|---:|---:|---:|---:|
| Revenue | $601.799 | $702.248 | $422.147 | **$881.900** |
| Net income/(loss) | (198.209) | (173.957) | (145.287) | **(226.879)** |
| D&A | 43.935 | 57.651 | 29.191 | **72.395** |
| Capex | 156.285 | 84.185 | 106.631 | **133.839** |
| Working-capital investment | 63.327 | 60.638 | 15.947 | **108.018** |
| SBC expense | 71.099 | 66.001 | 52.894 | **84.206** |

The working-capital cross-checks are:

- FY2025 cash-flow effect: `(0.667 + 2.296 − 39.885 − 15.460 + 10.220 − 1.931 + 1.523 − 21.606 + 0.849) = −63.327`; therefore investment was $63.327 million. **[D]**
- 9M2026: `−68.468 − 60.769 − 83.731 − 20.501 + 6.892 − 0.280 + 11.875 + 144.485 + 9.859 = −60.638`; therefore investment was $60.638 million. **[D]**
- 9M2025: `−19.442 + 12.608 − 25.567 − 17.455 − 1.634 + 2.671 + 43.417 − 9.187 − 1.358 = −15.947`; therefore investment was $15.947 million. **[D]**

### Five-year history and ratios

| Period | Revenue | Net margin | Gross margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $62.237 | (188.5%) | (3.0%) | $25.699 / 41.3% | $10.851 / 17.4% | $1.423 / 2.3% | $32.557 / 52.3% |
| 2022 | 210.996 | (64.4%) | 9.0% | 42.412 / 20.1% | 29.947 / 14.2% | 37.596 / 17.8% | 55.649 / 26.4% |
| 2023 | 244.592 | (74.6%) | 21.0% | 54.707 / 22.4% | 29.744 / 12.2% | (9.026) / (3.7%) | 53.461 / 21.9% |
| 2024 | 436.214 | (43.6%) | 26.6% | 67.093 / 15.4% | 33.655 / 7.7% | (62.908) / (14.4%) | 56.816 / 13.0% |
| 2025 | 601.799 | (32.9%) | 34.4% | 156.285 / 26.0% | 43.935 / 7.3% | 63.327 / 10.5% | 71.099 / 11.8% |
| TTM | 881.900 | (25.7%) | 36.2% | 133.839 / 15.2% | 72.395 / 8.2% | 108.018 / 12.2% | 84.206 / 9.5% |

Amounts are filing facts; ratios are derived. Negative working-capital investment denotes a cash release. Sources are the annual Statements of Operations and Cash Flows in [S2](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm), [S3](https://www.sec.gov/Archives/edgar/data/1819994/000162828025008724/rklb-20241231.htm), [S4](https://www.sec.gov/Archives/edgar/data/1819994/000095017024022160/rklb-20231231.htm), [S5](https://www.sec.gov/Archives/edgar/data/1819994/000095017023006499/rklb-20221231.htm) and [S6](https://www.sec.gov/Archives/edgar/data/1819994/000095017022004458/rklb-20211231.htm), plus S1 for TTM.

The improvement in gross and net margins is real, but comparison is complicated by acquisitions, government assistance, contract-estimate revisions, and changing Neutron spending. Net margins remain negative in every year.

### Segment history

| Period | Launch revenue | Launch gross profit | Launch gross margin | Space Systems revenue | Space gross profit | Space gross margin |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | $38.971 | $(14.856) | (38.1%) | $23.266 | $12.963 | 55.7% |
| 2022 | 60.686 | (6.954) | (11.5%) | 150.310 | 25.944 | 17.3% |
| 2023 | 71.894 | 8.067 | 11.2% | 172.698 | 43.342 | 25.1% |
| 2024 | 125.376 | 34.590 | 27.6% | 310.838 | 81.559 | 26.2% |
| 2025 | 199.042 | 81.270 | 40.8% | 402.757 | 125.911 | 31.3% |
| TTM | **237.206** | **102.157** | **43.1%** | **644.694** | **217.215** | **33.7%** |

Amounts are filing facts; gross profits, margins and TTM values are derived. **[F/D]** ([S1, Note 18](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, segment note](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm); S3–S6)

Space Systems supplied 73.1% of TTM revenue, while Launch had the higher gross margin. Neither segment disclosure includes a complete segment asset, operating-expense and capex allocation, so segment ROIC cannot be established from filings.

### Current company guidance

For Q4 2026, management guided to:

- Revenue of $270–290 million.
- GAAP gross margin of 34–36%.
- GAAP operating expenses of $162–168 million.
- Interest income, net, of $45 million.
- Adjusted EBITDA loss of $14–20 million.
- SBC of $17–19 million.
- Basic weighted-average shares of 681 million, including about 41 million Series A shares.

These are company forward-looking statements, not research-stage assumptions. No full-year 2027 guidance was provided. **[F]** ([S7, “Fourth Quarter 2026 Guidance”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000073/rklb-11092026ex991.htm))

## Non-recurring and normalization items

Positive amounts below are expenses or downward revenue adjustments; gains and upward revenue adjustments are identified. Some items are judgment-sensitive or can recur, so this is an identification ledger, not an automatic adjusted-earnings calculation.

| Period | Item and amount | GAAP location | Evidence and normalization implication |
|---|---|---|---|
| 2021 | Business-combination-triggered stock compensation, $26.987 | Operating expense/SBC | Non-recurring trigger; [S6, SBC and transaction notes](https://www.sec.gov/Archives/edgar/data/1819994/000095017022004458/rklb-20211231.htm). |
| 2021 | Management redemption compensation, $9.642 | SG&A | Transaction-linked compensation; S6. |
| 2021 | Warrant fair-value expense, $15.294 | Other income/expense | Fair-value remeasurement, not operating; S6. |
| 2021 | Debt-extinguishment loss, $0.496 | Other income/expense | Financing event; S6. |
| 2021 | Asset-disposal loss, $0.156 | Other income/expense | Disposal event; S6. |
| 2021 | SPAC transaction costs, $49.075 | Equity, not net income | Do not adjust net income because already charged to equity; S6. |
| 2022 | Warrant fair-value gain, $13.482 | Other income/expense | Non-operating fair value; [S5, warrant note](https://www.sec.gov/Archives/edgar/data/1819994/000095017023006499/rklb-20221231.htm). |
| 2022 | Asset-disposal loss, $0.923 | Other income/expense | Disposal event; S5. |
| 2022 | Foreign-exchange loss, $4.435 | Other income/expense | Unusual source included a New Zealand intercompany-loan reclassification, but FX can recur; do not automatically normalize; S5. |
| 2023 | Employee-retention credits, $3.841 | Cost of revenue $2.130; R&D $0.631; SG&A $1.080 | Government-assistance benefit; [S4, government assistance note](https://www.sec.gov/Archives/edgar/data/1819994/000095017024022160/rklb-20231231.htm). |
| 2023 | Contract-loss provision reversal, $4.066 benefit | Launch cost of revenue | Non-recurring reversal; S4 and 2025 10-K key-metric reconciliation. |
| 2023 | Debt-extinguishment loss, $1.732 | Other income/expense | Financing event; S4. |
| 2023 | Contingent-consideration fair-value loss, $1.343 | Other income/expense | Acquisition remeasurement; S4. |
| 2023 | Asset-disposal gain, $0.111 | Other income/expense | Disposal event; S4. |
| 2024 | Transaction expenses, $2.594 | SG&A | Acquisition-related; [S3, MD&A](https://www.sec.gov/Archives/edgar/data/1819994/000162828025008724/rklb-20241231.htm). |
| 2024 | Asset-disposal gain, $2.828 | Other income/expense | Disposal event; S3. |
| 2024 | Debt-extinguishment loss, $1.330 | Other income/expense | Financing event; S3. |
| 2024 | Contingent-consideration gain, $0.218 | Other income/expense | Acquisition remeasurement; S3. |
| 2025 | Transaction expenses, $12.271 | SG&A | Acquisition-related; [S2, MD&A and acquisition notes](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm). |
| 2025 | Asset-disposal loss, $2.613 | Other income/expense | Disposal event; S2. |
| 2025 | Debt-extinguishment loss, $5.926 | Other income/expense | Financing event; S2. |
| 2025 | Contingent-consideration gain, $10.624 | Other income/expense | Acquisition remeasurement; S2. |
| 2025 | Net cumulative catch-up revenue reduction, $7.915 | Revenue | $15.055 downward and $7.140 upward adjustments, including $12.818 downward on one contract; cost estimates can recur, so retain separately rather than treating as categorically non-recurring; S2, revenue note. |
| 2025 | Income-tax benefit, $27.688 | Income tax | Driven principally by a valuation-allowance release associated with GEOST, but the precise discrete portion is not separately quantified; S2, tax note. |
| TTM | Transaction expense, **$32.351** | SG&A | `12.271 + 31.584 − 11.504`; acquisition-related. **[D]** |
| TTM | CEO RSU-cancellation expense, **$11.180** | SG&A and SBC | One-time expense from cancellation of 392,155 unvested RSUs; no shares will vest and no later expense remains. It is already within TTM SBC. **[F/D]** |
| TTM | Debt-extinguishment expense, **$33.185** | Other income/expense | `5.926 + 27.259 − 0`; principally the terminated Iridium bridge financing. **[D]** |
| TTM | Net asset-disposal gain, **$0.112** | Other income/expense | `2.613 − 0.369 − 2.356 = −0.112` expense. **[D]** |
| TTM | Contingent-consideration gain, **$12.682** | Other income/expense | `−10.624 − 2.058 − 0`. **[D]** |
| TTM | Equity-securities loss, **$0.882** | Other income/expense | 9M2026 item. **[F/D]** |
| TTM | Lower-of-cost-or-market inventory charge, **$7.462** | Inventory/cost of revenue | Noncash inventory valuation adjustment; recurrence depends on inventory execution. **[F/D]** |
| TTM | Inventory fair-value step-up amortization, **$0.399** | Cost of revenue | Acquisition accounting; **[F/D]**. |
| TTM | Net cumulative catch-up revenue increase, **$4.076** | Revenue | `−7.915 + 7.279 − (−4.712)`; contract-estimate revisions recur and should be sensitivity-tested, not simply removed. **[D]** |

The five annual filings and latest interim filing disclosed no impairment or restructuring charge comparable to the items above. No separately quantified litigation settlement was recorded. Because several adjustments overlap SBC, tax effects cannot all be isolated, and estimate catch-ups can recur, an aggregate “normalized net loss” would imply false precision.

## Balance sheet, debt and excess assets

### Debt and maturities

| Obligation at September 30, 2026 | Amount | Terms/maturity | Treatment |
|---|---:|---|---|
| Convertible senior notes | $1.310 principal; $1.289 carrying amount | 4.25%; due February 1, 2029; 255,585 underlying shares | Debt until repaid or converted; do not count both debt and conversion dilution in the same later valuation case. |
| Other long-term borrowing | $1.716 carrying amount | Specific maturity not separately disclosed in the interim filing | Debt; maturity information is missing. |
| Finance-lease liability | $14.374 non-current; current portion not separately shown | At December 31, 2025, undiscounted payments were $1.231 in 2026, $1.262 in 2027, $1.293 in 2028, $1.326 in 2029, $1.359 in 2030 and $18.139 thereafter | Debt-like. Latest current amount is embedded in other current liabilities, so exact valuation-date gross finance-lease debt is unavailable. |
| Operating leases | $102.905 non-current plus current portion | Property and facility commitments | Operating obligation, not funded debt in the later owner-cash-flow bridge. |

**[F]** ([S1, balance sheet and Notes 11–12](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, lease note](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

Iridium’s approximately $1.8 billion of term loans, maturing in September 2030, are not Rocket Lab debt at the valuation date. If the acquisition closes, those loans are permitted to remain outstanding and Rocket Lab USA will guarantee them. That is a contingent post-closing financing exposure, not current debt. **[F]**

### Excess assets

| Item | Amount | Classification |
|---|---:|---|
| Cash and equivalents | $4,447.665 | [F] |
| Current marketable securities | 160.290 | [F] |
| Non-current marketable securities | 95.894 | [F] |
| Total liquid assets | **4,703.849** | [D] |
| Minimum operating balance | **(350.000)** | [J] |
| Gross excess above operating minimum | **4,353.849** | [D] |
| Iridium cash-use floor | **more than (3,000.000)** | [F] |
| Uncommitted excess upper bound using the $3.0bn floor | **1,353.849** | [D/J] |
| Restricted cash, excluded | 8.414 | [F] |

The $350 million minimum is a judgment based on the company’s loss-making scale, TTM capex and working-capital investment, Neutron development, and historical liquid balances of $479.676 million at December 2024 and $1,098.824 million at December 2025. The disclosed Iridium requirement is “over” $3 billion, so $1.354 billion is an upper bound, not a central estimate. Cash by jurisdiction and any trapped-cash amount are not disclosed; restricted cash is excluded, but additional trapped cash cannot be established. **[F/D/J]** ([S1, pp. 5 and 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

### Diluted share count

The best supported valuation-date denominator is a **gross diluted 691,848,784 shares**:

| Component | Shares | Date/evidence |
|---|---:|---|
| Cover-page common outstanding, excluding pledged-forward shares | 632,020,915 | November 4, 2026 |
| Shares issued and pledged under collared forwards | 7,451,200 | November 4, 2026 |
| Series A convertible preferred | 40,951,250 | September 30, 2026 |
| Outstanding options and RSUs excluded from diluted EPS as anti-dilutive | 11,169,834 | September 30, 2026 |
| Convertible-note shares | 255,585 | September 30, 2026 |
| **Gross diluted count** | **691,848,784** | **[D]** |

This is conservative because it does not apply the treasury-stock method to awards and mixes the latest available dates. It excludes unused award-plan capacity and shares that may be issued for Iridium because those are not outstanding securities at the valuation date. The exact treasury-method dilution cannot be calculated from the aggregate filing disclosure. **[F/D/J]** ([S1, cover and Notes 13, 17](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

## Company investigation

### Business model and operating drivers

Rocket Lab operates two reportable segments:

- **Launch Services** designs, manufactures and launches Electron and suborbital HASTE vehicles on dedicated and rideshare missions. Pricing depends on orbit, payload handling, launch location, schedule sensitivity and mission requirements. Revenue is recognized either at launch or over time, depending on the performance obligation. Electron’s principal owner-cash drivers are launches, revenue per launch, launch cost, cadence, mission reliability, pad availability and fixed manufacturing overhead absorption.
- **Space Systems** sells complete spacecraft, spacecraft buses, components, solar systems, reaction wheels, star trackers, separation systems, radios, optical systems, software, engineering/program-management services and mission operations. Economics depend on spacecraft and component volume, program mix, fixed-price execution, supplier performance, acquired-business margins and production utilization.

Long-term launch and spacecraft contracts are frequently fixed-price. Over-time revenue uses costs incurred relative to estimated total cost. A change in estimated cost to complete produces an immediate cumulative catch-up, and the entire expected loss on a loss contract is recorded once identified. This makes backlog conversion, cost estimates and schedule performance more important than bookings alone. **[F]** ([S1, Notes 3–4 and MD&A](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, pp. 6 and 45–46](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

Backlog was $3.573 billion at September 30, 2026, with 33% expected within 12 months. Backlog includes enforceable agreements but launch and spacecraft contracts often permit customer termination after notice and payment of a stated fee. It is therefore neither guaranteed revenue nor a moat by itself. **[F]**

### Industry structure and competition

The launch market is concentrated in SpaceX by count but segmented by payload, orbit, schedule, mission assurance and dedicated-versus-rideshare requirements. In FAA fiscal 2025 data, SpaceX performed 161 of 195 licensed launches, or 83.0%; Rocket Lab performed 15, a derived 7.7%; Blue Origin performed 10; ULA and Stratolaunch four each; and Firefly one. The metric includes different mission classes and is not revenue or orbital-small-launch market share. **[F/D]** ([S9, pp. 49–51](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY_2026-2046_Full_Forecast_Document_Tables.pdf))

NASA identifies Electron as the most widely used small launch vehicle as of April 2026. Dedicated launch offers a desired orbit, tailored accommodation and schedule control but has a much higher price than rideshare. NASA lists SpaceX Transporter pricing from $350,000 for roughly 50 kg, compared with Rocket Lab’s reported 2025 average Electron revenue of $8.5 million per launch. These are not like-for-like services, but rideshare is a powerful substitute where schedule and orbital precision are less important. Orbital-transfer vehicles can further erode the dedicated-launch advantage by moving rideshare payloads toward their target orbit. **[F]** ([S10, §§10.3.1–10.3.2](https://www.nasa.gov/smallsat-institute/sst-soa/integration-launch-and-deployment/))

Rocket Lab names SpaceX, ULA, Firefly, Blue Origin, Northrop Grumman and international launch operators as competitors. In Space Systems it names Airbus, Boeing, General Atomics, General Dynamics, L3Harris, Lockheed Martin, Maxar, Northrop Grumman, RTX, Thales and York, with component competition from Ball, Collins, Bradford, Honeywell, GomSpace, Redwire and Beyond Gravity. Comparable audited market shares and stand-alone margins are generally unavailable because most rivals report much larger mixed portfolios; no supportable Space Systems share was found. **[F/limitation]** ([S2, Competition](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

Space Force NSSL Phase 3 Lane 1 is deliberately open to new providers. Rocket Lab and Stoke joined Blue Origin, SpaceX and ULA under IDIQ contracts, but Rocket Lab cannot compete for a Neutron task order until it demonstrates one successful launch. GAO also found that as many as nine U.S. providers might be able to reach one or more national-security orbits by 2028. The contract is access to a future opportunity, not current protected demand. **[F]** ([S11, Lane 1](https://files.gao.gov/reports/GAO-25-107228/index.html))

### Customers and suppliers

For 9M2026, one government customer provided 42% of revenue. At September 30, Synspective and Muon Space each represented 11% of accounts receivable. In 2025, government customers and prime contractors supplied 47% of revenue, versus 33% in 2024 and 31% in 2023. This supports demand visibility but creates customer and appropriations power, particularly because most government contracts are fixed-price and Rocket Lab bears overruns. **[F]** ([S1, Note 3](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, Customers and revenue concentration](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

Rocket Lab has also financed milestone payments for four commercial multi-launch customers. At September 30, 2026 it carried $11.550 million current and $29.400 million non-current customer-financing receivables. Interest begins after the initial launch date at 9.1–12.6%, with payment over 12 quarters. Financing helps contract wins but transfers customer-credit and delay risk to Rocket Lab. **[F]**

The company identifies sole- or limited-source exposure for composites, inertial-measurement units, vehicle structures, ground networks and other specialized inputs. It maintains buffer stock, particularly for long-lead items, but alternative qualification may be slow or expensive. Supplier bargaining power is therefore meaningful. **[F]** ([S2, Suppliers and Risk Factors](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

### Unit economics and returns on capital

| Period | Electron revenue/launch [F] | Cost/launch [F] | Contribution [D] | Contribution margin [D] |
|---|---:|---:|---:|---:|
| 2021 | $8.1 | $9.2 | $(1.1) | (13.6%) |
| 2022 | 6.7 | 7.5 | (0.8) | (11.9%) |
| 2023 | 7.1 | 7.0 | 0.1 | 1.4% |
| 2024 | 7.8 | 5.7 | 2.1 | 26.9% |
| 2025 | 8.5 | 4.8 | 3.7 | 43.5% |
| 9M2026 | 8.7 | 4.9 | 3.8 | 43.7% |

Rocket Lab defines revenue per launch by mission transaction price and cost per launch using actual vehicle and period costs, independent of the accounting timing of contract revenue. The measure excludes corporate SG&A, most development spending and the capital required for factories, test sites and launch infrastructure, so it is not owner cash flow. The 2023 cost excludes $2.1 million of employee-retention credit and a $4.1 million contract-loss-provision reversal. **[F]** ([S1, MD&A key metrics](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, pp. 45–46](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

The progression from negative contribution to roughly $3.8 million per launch is evidence of scale and production learning. However, consolidated returns remain negative, and Rocket Lab does not disclose the segment capital employed needed to calculate Launch or Space Systems ROIC. TTM capex plus working-capital investment was $241.9 million before acquisitions, against a $226.9 million net loss. A reliable normalized return on incremental capital cannot yet be established.

### Neutron status

The latest filing reports a manufacturing-process issue that created voids in part of a composite tank dome. Rocket Lab says process refinements produced encouraging results, but it still must manufacture and inspect a replacement forward dome, assemble the first-stage tank, and complete hydrostatic and cryogenic campaigns. It now expects the first launch in 2027 and will give a more specific date only after those activities. **[F]** ([S1, MD&A pp. 34–35](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

The earnings release reports more than $515 million of Neutron contracts covering 16 missions and says several have a $70 million base launch price. Those are company statements about backlog, not evidence that the vehicle can yet deliver the stated margin or cadence. **[F]** ([S7, business highlights](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000073/rklb-11092026ex991.htm))

### Management and capital allocation

Peter Beck is founder, chairman, president and CEO. Adam Spice is CFO; Frank Klein is COO; and Arjun Kampani is general counsel. The board is independent apart from Beck. **[F]** ([S8, Board and management](https://www.sec.gov/Archives/edgar/data/1819994/000162828026023922/rklb-20260406.htm))

Beck received $6.831 million of 2025 compensation, including $6.031 million of stock awards. On March 30, 2026 he reduced his contractual salary to the legally required minimum and cancelled 392,155 unvested RSUs. Cancellation accelerated $11.180 million of SBC expense but eliminated those shares and future related expense. This improves future dilution but does not reverse historical SBC. **[F]**

Capital allocation has emphasized development, manufacturing capacity and acquisition rather than distributions:

- GEOST purchase consideration was $292.089 million in 2025, including $136.178 million cash, $137.653 million of shares and $18.258 million contingent consideration.
- Motiv consideration was $44.539 million in May 2026, including $38.885 million cash and $5.654 million contingent consideration. It produced $7.297 million of post-close revenue and $1.008 million operating income through September.
- Mynaric consideration was $160.802 million in shares. It produced $39.237 million post-close revenue and a $26.896 million operating loss through September.
- The company raised $1.120 billion net through ATMs in 2025. During 9M2026 it issued 43.8 million ATM shares for $3.474 billion gross, plus 7.451 million pledged-forward shares for $437.853 million of prepaid proceeds; the forward can supply up to another $168 million at settlement.
- No dividend or repurchase program was disclosed.

**[F]** ([S1, Notes 3, 12–13](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S2, acquisition and equity notes](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm))

The company has financed scale largely with equity, limiting balance-sheet debt but materially increasing the share count. Acquisitions have broadened the product set, but organic revenue, margins, capital employed and integration costs for each acquired operation are not separately disclosed, preventing a sound acquisition-ROIC assessment.

### Iridium transaction

Rocket Lab agreed to acquire Iridium for $54 per share, split between cash and Rocket Lab stock subject to an exchange-ratio collar, at an approximate $8.0 billion enterprise value. Rocket Lab says the transaction requires more than $3.0 billion cash. HSR waiting periods have expired, Rocket Lab’s S-4 is effective and Iridium shareholders approved the deal, but FCC, foreign-investment and satellite/telecommunications approvals remain outstanding. Closing is expected in 2027. **[F]** ([S1, Note 1 and p. 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

The initially arranged bridge financing was terminated, creating a $27.259 million extinguishment loss. Iridium’s approximately $1.8 billion term loans can remain outstanding through September 2030 and will be guaranteed by Rocket Lab USA after closing. Until closing, Iridium operations, debt and consideration shares should not be consolidated into Rocket Lab’s baseline.

### Governance and ownership

At March 30, 2026:

- Peter Beck beneficially owned 46.443 million equivalent shares, 7.5%, including 45.951 million Series A shares held through The Equatorial Trust.
- All directors and executive officers as a group held 52.395 million, 8.4%.
- Khosla Ventures held 34.888 million, 6.1%.
- BlackRock held 30.222 million, 5.2%.

**[F]** ([S8, Security Ownership](https://www.sec.gov/Archives/edgar/data/1819994/000162828026023922/rklb-20260406.htm))

Series A has one vote per share, participates economically with common, has no scheduled dividend, and generally converts on transfer, Beck’s death/disability or cessation as an executive, or if his ownership falls below 5%. Its special rights include a board seat and consent over changes adverse to Series A, rather than broad operating control. Five million Series A shares converted during 2026, leaving 40.951 million at September 30. **[F]**

The proxy identifies the Series A exchange as the only reportable related-party transaction since January 1, 2025 above its threshold. The latest 10-Q reports no related-party receivable or payable. **[F]**

Deloitte issued unqualified opinions on the 2025 financial statements and internal control. Critical audit matters were cost estimates for over-time contracts and valuation of GEOST developed technology using forecast revenue. GEOST was excluded from 2025 management ICFR testing because it was newly acquired; it represented 14% of assets and 2% of 2025 revenue. The latest interim filing reported effective disclosure controls and no material ICFR change. **[F]** ([S2, auditor reports](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm); [S1, Item 4](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))

### Litigation and regulation

A February 2025 putative securities class action alleges misstatements concerning Neutron development. The initial complaint was dismissed in November 2025, an amended complaint followed in December, and Rocket Lab moved again to dismiss in January 2026. Derivative actions were stayed. The latest 10-Q gives only the general statement that management does not expect pending claims to materially affect the company and does not specifically report final disposition of these actions. Loss amount and disposition therefore remain unresolved. **[F]** ([S2, Legal Proceedings](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm); [Q1 2026 10-Q, Legal Proceedings](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000028/rklb-20260331.htm); S1)

Other identified exposures include:

- Delays on the 17-spacecraft MDA contract. MDA may claim liquidated damages, while Rocket Lab may claim against suppliers; the net amount cannot yet be estimated.
- A $4.638 million loss provision on a SolAero fixed-price contract at September 30, 2026.
- FAA launch licensing, hazard analysis and public-risk requirements; the FAA may suspend operations and require corrective action after a mishap.
- New Zealand Space Agency oversight, FCC spectrum/licensing, export controls, national-security reviews, security clearances and foreign-ownership/control requirements.
- Fixed-price government procurement, appropriations and changing national-security priorities.

**[F]** ([S1, Notes 3 and 15](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S9, p. 51](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY_2026-2046_Full_Forecast_Document_Tables.pdf))

### Outside-view checks

Outside sources were used to find questions, not to set assumptions:

- Ars Technica highlighted the composite-dome issue and remaining qualification work. The filing independently confirms the voids, replacement dome, unfinished test campaigns and 2027 delay. The filing—not the article—controls the finding. ([S12](https://arstechnica.com/space/2026/10/rocket-lab-announces-another-delay-for-its-medium-lift-neutron-rocket/); [S1](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm))
- Bleecker Street, a disclosed short seller, argued that the earlier Neutron schedule was unrealistic and questioned contract economics and NSSL access. The delay concern was subsequently confirmed by filings, and GAO confirms the successful-launch prerequisite. Claims about confidential contract pricing or customer viability remain unverified and are not used. ([S13](https://www.bleeckerstreetresearch.com/research/rklb); [S11](https://files.gao.gov/reports/GAO-25-107228/index.html))
- A long-holder Reddit discussion raised repeated equity issuance and Neutron delays. The filings confirm both the issuance and latest delay; forum valuation opinions were disregarded. ([S14](https://www.reddit.com/r/RKLB/comments/1vl4nyt/still_long_rklb_but_lets_actually_talk_about_the/); S1)

## Durability and erosion evidence

The principal erosion channels are identifiable:

- **Rideshare substitution and orbital-transfer vehicles** attack Electron’s trust/learning advantage by narrowing the missions requiring a dedicated vehicle.
- **A launch failure or FAA suspension** attacks regulatory standing and safety reputation simultaneously.
- **Rival qualification and cadence** erode process learning and customer trust.
- **Program completion, redesign or contractual termination** ends current switching costs.
- **Lease expiry, non-renewal, treaty or license change** ends site control.
- **Fixed-price overruns and concentrated government demand** let customers capture economics even when demand remains.
- **Neutron manufacturing or qualification failures** would prevent a contingent product from becoming an advantage at all.

## Required concluding tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $601.799m [F] | $702.248m [F] | $422.147m [F] | **$881.900m [D]** |
| Net income/(loss) | $(198.209)m [F] | $(173.957)m [F] | $(145.287)m [F] | **$(226.879)m [D]** |
| D&A | $43.935m [F] | $57.651m [F] | $29.191m [F] | **$72.395m [D]** |
| Capex | $156.285m [F] | $84.185m [F] | $106.631m [F] | **$133.839m [D]** |
| Working-capital investment | $63.327m [D] | $60.638m [D] | $15.947m [D] | **$108.018m [D]** |
| SBC expense, already included in net loss | $71.099m [F] | $66.001m [F] | $52.894m [F] | **$84.206m [D]** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| LC-1 private orbital range, two pads and private propulsion-test infrastructure | Cornered resource | Greater schedule control, parallel campaigns and less competition for shared test/range slots | Installed, licensed and leased specialized facilities; LC-1 is one of few private orbital ranges and cannot be replicated quickly | LC-1 lease expires November 2027 with options through at least 2036; test-site lease expires November 2029 with options through 2054; also ends through non-renewal, license/treaty change or competitive equivalent capacity | **Time-boxed** |
| Current launch licenses, NASA Category 1 certification and government mission-assurance standing | Regulatory and reimbursement standing | Eligibility and buyer trust for government and safety-critical missions | Existing approvals, certification and demonstrated mission record require regulatory review and operating evidence | Revocation, debarment, FAA suspension, loss of certification, mission failure or rival qualification | **Time-boxed by event** |
| Electron flight heritage and safety reputation | Brand, trust and reputation | Customer preference and ability to charge a dedicated-launch premium for precise, time-sensitive missions | 93 launches and more than 250 spacecraft deployed through September 2026; NASA identified Electron as the most-used small vehicle; a safety-critical record cannot be copied instantly | Material failure, reliability deterioration, peer accumulation of equivalent heritage, or rideshare/OTV substitution | **Time-boxed by event** |
| Termination fees and mission-specific integration in signed contracts | Switching costs and lock-in | Retains contracted demand or compensates Rocket Lab when a customer leaves | Customers generally must give advance notice, pay a termination fee and reprocure/reintegrate a mission | Contract performance, expiry, permitted termination, redesign or fee becoming immaterial relative to switching benefit | **Time-boxed to each contract** |
| Electron production and launch learning at current cadence | Process power and learning curve | Lower launch cost and positive vehicle contribution | Reported cost per launch fell from $9.2m in 2021 to $4.8m in 2025/$4.9m in 9M2026; accumulated manufacturing and launch experience and installed processes take time to reproduce | A dedicated rival matches cadence/cost/reliability, internal quality failure reverses learning, or rideshare removes the need for a dedicated service | **Time-boxed; comparative cost evidence remains incomplete** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Neutron vehicle, $515m-plus contracts and $70m stated base prices | Contingent or unproven: no completed first stage, qualified vehicle or successful launch | Later outcome definitions and probabilities; funding and execution risk |
| NSSL Phase 3 Lane 1 contract | Contingent or unproven: Neutron needs one successful launch before task-order eligibility | Outcome probability and government-demand opportunity |
| Pending Iridium ownership and proposed integration | Contingent or unproven until regulatory approval and closing; integration economics are not demonstrated | Funding, acquisition execution, later outcomes |
| Backlog, revenue growth, market share and gross-margin improvement | Result mistaken for cause | Baseline, contract-conversion assumptions and execution evidence |
| End-to-end offering and vertical integration | Capability/cushion unless it produces protected cost, switching or distribution evidence | Margin, capex, acquisition integration and execution assumptions |
| Patents, trade secrets and “proprietary” processes in general | No disclosed patent schedule, material claims, expiry profile or evidence that identified rights block substitutes | Open question; nowhere in terminal moat until substantiated |
| Launch precision, speed, kick stage and product quality | Product merit that rideshare, OTVs or rival engineering can imitate unless protected | Pricing, customer win rate and outcome probability |
| Space-market growth, government budgets and unmet launch capacity | Market opportunity that attracts entry | Demand assumptions and probabilities |
| Grants, CHIPS funding, partners and government support | Support rivals can obtain; funding rather than exclusion | Funding, capex and regulatory risk |
| Peter Beck, engineering talent, culture and R&D spending | Capability claim without evidence of a result competitors cannot match | Management execution and outcome probability |
| $4.704bn liquid balance | Cushion, not a competitive barrier; more than $3bn is associated with Iridium cash requirements | Funding and excess-asset analysis |
| First-mover position in commercial dedicated small launch | Head start unless protected by present barriers | Evidence supporting current trust/learning advantages only |
| Broad product portfolio and recurring government work | Cushion/diversification; customers retain procurement and fixed-price power | Revenue mix, funding resilience and customer concentration |
| Acquisitions themselves | Capital allocation, not an advantage without demonstrated incremental returns | Reinvestment, margins, integration and ROIC |
| High flight-hardware count | Result mistaken for cause except where it supplies evidenced trust or qualification | Supports the narrower brand/trust moat, not a separate moat |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| When will Neutron complete qualification and reach a successful first orbit? | Replacement forward dome, tank assembly, hydrostatic and cryogenic campaigns remain; first launch is only specified as 2027. [S1, MD&A](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm) | Successful dome inspection; completed tank and engine qualification; integrated stage testing/static fire; named launch window; successful orbital mission |
| Will the Iridium acquisition close on disclosed economics, and what capital structure will result? | Shareholder and several filing conditions are complete, but FCC and foreign approvals remain; more than $3bn cash and future guarantee of about $1.8bn Iridium loans are disclosed. [S1, Note 1 and p. 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm) | Regulatory approvals, final closing statement, actual cash/share consideration, post-close debt and audited pro-forma financials |
| How much of backlog will convert at the booked margin rather than through catch-ups, cancellations or losses? | $3.573bn backlog; 33% expected within 12 months; recurring estimate catch-ups and termination rights; MDA delay damages unquantified. [S1, Note 3](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm) | Contract-level conversion, cancellation and margin disclosure; completion-cost revisions; MDA claim resolution |
| Can Electron maintain roughly $4.8–4.9m cost per launch while increasing cadence? | Unit contribution improved markedly, but SpaceX rideshare starts at $350k/50kg and OTVs improve rideshare destination flexibility. [S1, MD&A](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S10, §10.3](https://www.nasa.gov/smallsat-institute/sst-soa/integration-launch-and-deployment/) | Audited mission-level cost trends, win/loss and pricing data, utilization, failure/rework rates and competitor cadence |
| Are acquired Space Systems businesses earning an adequate return? | Motiv was modestly profitable after close; Mynaric generated a material operating loss; GEOST organic performance and capital employed are not separately disclosed. S1 Notes 3–4; S2 acquisition note | Organic revenue/margin, acquisition integration costs, segment assets/capex and incremental owner cash flow by acquisition |
| What is the final MDA liquidated-damages exposure? | Customer and supplier claims may offset, but the net amount cannot be estimated. [S1, Note 3](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm) | Customer/supplier settlement or contract closeout and accounting provision |
| How much cash is operationally required or trapped by jurisdiction? | Restricted cash is disclosed, but unrestricted cash by jurisdiction and a formal minimum-liquidity policy are not. S1 balance sheet and liquidity section | Cash-by-jurisdiction disclosure, repatriation constraints and management’s formal minimum-liquidity policy |
| Do patents or component qualifications create durable exclusion or retention? | Filings assert proprietary processes and extensive flight heritage but provide no material patent schedule, expiry, protected claims or customer-retention cohort. [S2, IP and Risk Factors](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm) | Patent/claim schedule and expiry; design-around analysis; component requalification cost/time; follow-on and retention data |
