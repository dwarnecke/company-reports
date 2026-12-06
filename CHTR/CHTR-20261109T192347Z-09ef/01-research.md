# Charter Communications, Inc. (CHTR) — research stage

## Scope and evidence convention

Valuation date: **November 9, 2026**, established from the local shell at `2026-11-09T13:49:27-06:00` (America/Chicago).

Security: **Charter Communications, Inc. Class A common stock**, par value $0.001, traded as **CHTR on the Nasdaq Global Select Market**. Charter is incorporated in Delaware. This research and any later per-share valuation apply to the publicly traded Class A economic claim, while also accounting for partnership units and the Cox convertible preferred claim on an as-converted basis. [SEC, Charter 2026 Q3 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

Unless otherwise stated:

- Dollar figures are USD millions.
- **Sourced fact** means reported directly by the cited primary source.
- **Derived** means reproduced from cited inputs using decimal arithmetic.
- **Judgment** means an analytical classification, not a fact reported by management.
- All linked sources were retrieved on **2026-11-09 at 13:49 CST**.
- The calculation record is `01-research-baseline.ps1`. Its smoke test, `(2 + 3) × 4 = 20`, passed; the TTM revenue categories and the $108,574 debt-maturity schedule both reconciled.
- No market quote, analyst price target, consensus estimate, or reverse DCF entered the analysis.

The central comparability problem is important: Charter closed the Cox transaction on August 19, 2026, so the latest balance sheet and share count include the combined company, while the reported nine-month income statement contains Cox only from August 20 through September 30. The actual TTM figures below are therefore accounting facts but **not a steady-state combined-company run rate**. Charter’s nine-month pro forma revenue was $49,720 versus $42,045 reported, which illustrates the perimeter mismatch. [SEC, Charter 2026 Q3 Form 10-Q, Note 2, pp. 6–8](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm); [Charter, “Third Quarter 2026 Results,” pro forma financial tables](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).

## Baseline financial inputs

### TTM construction

TTM equals fiscal 2025 plus nine months ended September 30, 2026, less the comparable nine months of 2025. The fiscal-year inputs come from the audited statements; the interim inputs come from the latest 10-Q. [SEC, Charter 2025 Form 10-K, Financial Statements pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2026 Q3 Form 10-Q, financial statements pp. 1–5](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

- Revenue: `54,774 + 42,045 − 41,173 = 55,646` — derived.
- Net income attributable to Charter common: `4,987 + 58 − 3,655 = 1,390` — derived.
- D&A: `8,711 + 7,029 − 6,517 = 9,223` — derived.
- Capital expenditures, defined as cash purchases of property, plant and equipment: `11,659 + 8,753 − 8,324 = 12,088` — derived.
- SBC expense: `673 + 518 − 530 = 661` — derived. It remains inside net income and is not added back.
- Operating income: `12,908 + 2,745 − 9,647 = 6,006` — derived.

The recurring three-line working-capital calculation uses changes in accounts receivable, prepaid expenses and other assets, and accounts payable/accrued liabilities/other:

- Fiscal 2025 investment: `−(−416 − 517 + 280) = 653`.
- Nine-month 2026 investment: `−(−216 − 284 + 706) = −206`, a $206 source of cash.
- Nine-month 2025 investment: `−(−334 − 355 + 446) = 243`.
- TTM investment: `653 + (−206) − 243 = 204`.

This measure is deliberately narrower than all noncash operating assets and liabilities. Acquisition accounting, tax balances, and other miscellaneous operating items may make total working-capital needs differ.

### Mechanical owner-cash diagnostic

Using reported—not normalized—net income:

`1,390 NI + 9,223 D&A − 12,088 capex − 204 WC investment + 3,781 disclosed net borrowing = 2,102`

The $3,781 is derived as:

`(15,485 + 375 − 14,797) + (25,010 + 247 − 21,149) − (12,019 + 292 − 10,921)`.

Subtracting the separately identified $4,158 cash paid for the Cox businesses, net of acquired cash, produces **negative $2,056**.

This is a diagnostic, not normalized owner cash flow:

- Net income contains the franchise impairment, debt-extinguishment gain, transaction expense, and other identified items.
- The financing statement’s “Other, net” line can contain financing changes not individually identified, including debt-like deferred-payment arrangements.
- The acquisition was also funded with partnership units, preferred securities, and assumed debt, so the cash subtraction is only its cash reinvestment component.
- No SBC addback was made.

### Five-year operating history

Percentages are derived using revenue as the denominator. Net margin uses income attributable to Charter. Working capital is the same narrow three-line measure defined above. [SEC, Charter 2025 Form 10-K, pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2023 Form 10-K, pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166724000028/chtr-20231231.htm).

| Fiscal year | Revenue | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment | WC/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 51,682 | 20.367% | 9.005% | 18.082% | 14.773% | (160) | (0.310%) | 0.832% |
| 2022 | 54,022 | 22.143% | 9.357% | 16.480% | 17.356% | 396 | 0.733% | 0.870% |
| 2023 | 54,607 | 22.999% | 8.345% | 15.925% | 20.355% | 447 | 0.819% | 1.267% |
| 2024 | 55,085 | 23.814% | 9.228% | 15.745% | 20.457% | 1,048 | 1.903% | 1.182% |
| 2025 | 54,774 | 23.566% | 9.105% | 15.904% | 21.286% | 653 | 1.192% | 1.229% |
| TTM 9/30/26 | 55,646 | 10.793% | 2.498% | 16.574% | 21.723% | 204 | 0.367% | 1.188% |

The TTM operating margin would be **22.162%** if only the $6,326 franchise impairment were reversed. That is not a normalized margin because the other transaction, restructuring, transition, investment, and financing items remain.

Capex exceeded D&A by $2,948 in 2025 and $2,865 in the TTM period. That gap includes growth, rural build, network evolution, customer equipment, and integration spending; it is not a disclosed maintenance-capex figure.

Current company guidance is approximately **$13.0 billion of 2026 pro forma capital expenditure excluding transition capital**. This is management guidance, not an adopted forecast assumption. [Charter, “Third Quarter 2026 Results,” capital expenditures and outlook sections](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).

### Product and customer-mix history

Charter has one accounting segment. These are revenue categories, not independently managed segments. [SEC, Charter 2025 Form 10-K, Note 14, p. F-24](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2023 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1091667/000109166724000028/chtr-20231231.htm).

| Revenue category | 2021 | 2022 | 2023 | 2024 | 2025 | TTM 9/30/26 |
|---|---:|---:|---:|---:|---:|---:|
| Internet | 21,094 | 22,222 | 23,032 | 23,360 | 23,765 | 23,918 |
| Mobile | 1,239 | 1,698 | 2,243 | 3,083 | 3,762 | 4,254 |
| Video | 17,630 | 17,460 | 16,353 | 15,129 | 13,703 | 12,939 |
| Voice | 1,598 | 1,559 | 1,510 | 1,437 | 1,350 | 1,325 |
| Residential | 41,561 | 42,939 | 43,138 | 43,009 | 42,580 | 42,436 |
| Commercial | 6,771 | 7,027 | 7,122 | 7,254 | 7,315 | 7,775 |
| Advertising sales | 1,594 | 1,882 | 1,551 | 1,780 | 1,468 | 1,635 |
| Other | 1,756 | 2,174 | 2,796 | 3,042 | 3,411 | 3,800 |
| Consolidated revenue | 51,682 | 54,022 | 54,607 | 55,085 | 54,774 | 55,646 |

The TTM customer-type categories reconcile: `42,436 residential + 7,775 commercial + 1,635 advertising + 3,800 other = 55,646`.

The mix shows the economic transition directly: internet and mobile have grown, while video and voice have contracted. That is historical evidence, not by itself proof that mobile replaces the economics lost from video.

## Non-recurring and non-operating items

Positive numbers in the following table are expense or loss; parentheses are gains or benefits. These are normalization candidates, not automatic adjustments. Equity-investment losses, restructuring, and recurring transaction activity could be economically persistent even when excluded from an adjusted metric. [SEC, Charter 2025 Form 10-K, Note 15, p. F-25](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2023 Form 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/1091667/000109166724000028/chtr-20231231.htm).

| Fiscal year | Special/restructuring | M&A | Sale/retirement loss (gain) | Equity-investment loss | Financial-instrument loss (gain) | Debt-extinguishment loss (gain) | Pension cost (benefit) |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 249 | — | (80) | 176 | 86 | 144 | (305) |
| 2022 | 273 | — | (8) | 100 | 95 | 3 | (254) |
| 2023 | 198 | — | (251) | 343 | (45) | 3 | 216 |
| 2024 | 139 | — | (12) | 331 | 34 | (1) | 23 |
| 2025 | 157 | 129 | 130 | 357 | 27 | 28 | (4) |

Specific TTM candidates, derived from fiscal 2025 and the two interim periods, are:

| TTM item | Amount | Reported line and interpretation |
|---|---:|---|
| Restructuring plus special charges | 239 | Operating expense. Q4 2025 cannot be split consistently after Charter’s 2026 presentation change. |
| M&A costs | 245 | Operating expense, principally Cox-related. |
| Loss on sale/retirement of assets | 20 | Operating expense. |
| Transition expense | 180 | Operating expense associated with Cox integration/transition. |
| Franchise impairment | 6,326 | Operating expense; triggered by stock-price decline, lower projected customer/revenue levels, and higher replacement cost. |
| Loss on equity investments | 304 | Other expense; economic persistence remains unresolved. |
| Gain on financial instruments | (98) | Other income. |
| Gain on debt extinguishment | (1,630) | Other income, including open-market debt purchases. |
| Pension cost | 1 | Other expense, after bridging annual and interim periods. |

Sources: [SEC, Charter 2026 Q3 Form 10-Q, Note 4 p. 9 and other-expense tables pp. 17–18](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm); [SEC, Charter 2025 Form 10-K, Note 15 p. F-25](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm).

The franchise impairment carried an approximately $1.6 billion deferred-tax benefit. A later normalization therefore must use item-specific tax effects rather than adding $6,326 directly to after-tax income.

## Balance sheet, debt, excess assets, and shares

### Debt and maturities

At September 30, 2026:

- Debt principal excluding the EIP facility was **$108,574**; carrying value was **$107,052**; disclosed fair value was approximately **$92,622**.
- The EIP financing facility carried **$1,696** and is secured by equipment-installment receivables held in a bankruptcy-remote vehicle.
- Funded debt carrying value including EIP was therefore **$108,748**, derived.
- Pledged EIP receivables had $2.4 billion of unpaid principal, plus $43 million of restricted cash. These are financing-matched operating assets, not unrestricted excess assets. A later valuation may net them against EIP debt only once.
- A **$1,180 short-term deferred-payment liability** sits in accounts payable/accrued liabilities and is debt-like, but its cash movement is not separately disclosed in the financing statement. It must be treated consistently with the capex and working-capital bridge.
- Approximately $608 million of vendor financing reflects altered payment timing for operating or capital items. It should not automatically be added to debt if the related capex/payable is already captured.

[SEC, Charter 2026 Q3 Form 10-Q, balance sheet pp. 1–2 and Debt/EIP Notes pp. 10–13](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

Debt principal maturities reconcile to $108,574:

`2026 75; 2027 2,305; 2028 6,516; 2029 7,183; 2030 16,588; 2031 9,383; 2032 6,537; 2033 6,117; 2034 6,001; 2035 3,900; 2036 2,441; 2037 1,500; 2038 4,197; 2039 1,921; 2040 1,200; 2041 3,919; 2042 2,737; 2043 500; 2045 3,500; 2047 1,757; 2048 2,430; 2049 731; 2050 2,355; 2051 2,227; 2052 1,884; 2053 2,020; 2054 750; 2055 1,250; 2056 1,000; 2061 3,250; 2062 1,400; 2063 1,000.`

The EIP facility matures separately in 2030. Weighted-average debt cost was 5.3%, average life 11.1 years, 87% was fixed-rate, and 92% matured after 2028. Reported leverage was 3.93×, versus management’s stated objective to return to 3.5× within three years. [Charter, “3Q26 Debt Schedules,” pp. 7–9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318).

### Cash and excess assets

Cash and equivalents were **$573**. Restricted cash of $43 is excluded.

A **$500 minimum operating-cash balance is a judgment**, based on year-end cash of $601, $645, $709, $459, and $477 from 2021 through 2025 and the larger combined-company operating scale. Excess cash is therefore:

`max(573 − 500, 0) = 73`.

There is no separately disclosed portfolio of unrestricted marketable investments suitable for addition as an excess asset. Other noncurrent assets contain operating assets, including EIP receivables. [SEC, Charter 2026 Q3 Form 10-Q, balance sheet and EIP Note](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm); [SEC, Charter 2025 Form 10-K, balance sheets pp. F-5–F-6](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm).

### Diluted economic share count

The best-supported valuation-date denominator is **177.382 million diluted economic shares**, using the latest available September 30 capitalization schedule:

- 114.434 million legal common shares outstanding at the latest cover-page date;
- 0.020 million unvested restricted shares, producing a 114.454 million common economic base;
- 61.665 million partnership units on an as-converted basis, including Cox common units, Advance/Newhouse units, and 12.568 million shares underlying the Cox convertible preferred;
- 1.263 million dilutive RSUs and options.

Derived total: `114.454 + 61.665 + 1.263 = 177.382 million`.

Because the preferred conversion shares are in this denominator, the $6 billion Cox preferred claim must **not** also be subtracted from equity value. The alternative method would exclude those 12.568 million shares and value the preferred claim separately; mixing the methods would double count it. [Charter, “3Q26 Debt Schedules,” p. 9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318); [SEC, Charter 2026 Q3 Form 10-Q, share and equity notes](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

## Company investigation

### Business model and operating drivers

Charter operates one reportable segment because its network, product development, sales, customer operations, and capital allocation are centrally managed. [SEC, Charter 2026 Q3 Form 10-Q, Note 12 pp. 16–17](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

It sells:

- Residential and small-business internet, mobile, video, and voice subscriptions.
- Dedicated connectivity, managed networking, security, cloud, and communications services to larger commercial customers.
- Local, regional, and addressable advertising.
- Mobile devices under installment plans and miscellaneous equipment and service revenue.

Residential services are principally monthly subscriptions. Promotional pricing and multi-year price guarantees commonly step up, while customers generally can disconnect without a long-term residential service obligation. Commercial contracts can carry term commitments, but Charter does not disclose enough contract-duration or renewal detail to model renewal economics by customer class. Video programming is licensed principally on a per-subscriber basis, making video revenue loss partly offset by lower programming cost. Mobile is available primarily to Charter internet customers and depends on the Verizon MVNO relationship, Charter’s in-home Wi-Fi, and approximately 49 million out-of-home access points. [SEC, Charter 2025 Form 10-K, Business pp. 1–12](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm).

The few decisive owner-cash drivers are:

1. Internet relationships, pricing, churn, and competitive-overlap mix.
2. Mobile attachment and the spread between service revenue and wholesale/network/device costs.
3. Video attrition versus avoided programming expense.
4. Network, rural, integration, customer-equipment, and maintenance capex.
5. Programming, labor, customer-service, and integration costs.
6. Interest expense, refinancing, and net borrowing.
7. Working-capital requirements and device receivable financing.

### Present operating scale and unit indicators

At September 30, 2026, the combined company reported:

- 70.706 million passings;
- 36.691 million customer relationships;
- 34.314 million internet customers;
- 13.452 million mobile lines;
- 13.801 million video customers;
- 6.143 million voice customers.

Derived rough density measures are 48.5% internet customers/passings and 51.9% relationships/passings. Definitions differ, so these are not exact cohort penetration measures. [Charter, “Third Quarter 2026 Results,” operating-statistics table](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).

Q3 pro forma residential monthly revenue per customer was **$117.85**, or **$1,414.20 annualized**. It is revenue across residential services, not customer contribution or internet ARPU. Pro forma Q3 internet net losses were 233,000—156,000 at legacy Charter and 77,000 at Cox—while mobile lines increased by 508,000 and video declined by 77,000. Pro forma product revenue was $7,097 internet, $1,158 mobile service, $3,609 video, and $2,691 commercial. [Charter, “Third Quarter 2026 Results,” pro forma revenue and operating-statistics tables](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).

Rural construction provides the only disclosed build-cost proxy:

- Charter had spent about $7.7 billion since 2022 and activated roughly 1.3 million rural passings: about **$5,923 gross per activated passing**, derived.
- Against a stated target above 1.7 million passings and more than $2 billion of grants, the rough net construction cost is **less than $3,353 per target passing**, derived.
- This is not a return calculation. Penetration, revenue, incremental operating cost, timing, and maintenance capex by cohort are undisclosed.

The $13 billion 2026 capex guide equals approximately **$184 per September passing**, but the numerator includes network evolution, rural build, customer equipment, scalable infrastructure, support capital, and integration, not merely maintenance.

### Industry structure and competitors

Broadband competition is local rather than a single homogeneous national market. Cable footprints historically overlap little with one another, while telephone-company fiber, fixed wireless, and satellite increasingly overlap cable. In approving Charter/Cox, the FCC found only about 37,498 overlapping broadband-serviceable locations out of 44.1 million examined—less than 0.09%—and noted that all had another 100/20 Mbps option. The same order recorded fixed-wireless and satellite subscribers increasing from about 5.7 million in June 2022 to more than 12.5 million in December 2024. [FCC, *Applications of Charter Communications and Cox Enterprises*, DA 26-211, ¶¶16–25](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf).

Comparable primary-source scale indicators are:

| Provider | Latest disclosed broadband position | Economic implication |
|---|---|---|
| Charter | 34.314m internet customers; roughly 48.5% of 70.706m passings | Largest reported domestic wired customer base among this comparison, but currently losing internet customers. |
| Comcast | 28.343m domestic residential broadband customers; 59.712m passings; 47.5% penetration; 376,000 nine-month net losses | Similar cable economics and exposure to fiber/FWA substitution. |
| AT&T | 13.310m fiber and 2.938m FWA connections; 769,000 Q3 internet net additions, partly affected by acquisition | Fiber and FWA attack cable from different cost and performance positions. |
| Verizon | 11.068m fiber and 6.369m FWA connections; 314,000 combined Q3 net additions, including Frontier | Demonstrates that incumbent wireless distribution can turn fixed access into a converged substitute. |

Sources: [SEC, Comcast 2026 Q3 Form 10-Q, MD&A pp. 22–23](https://www.sec.gov/Archives/edgar/data/1166691/000162828026066863/cmcsa-20260930.htm); [SEC, AT&T 2026 Q3 Form 10-Q, MD&A pp. 29–30](https://www.sec.gov/Archives/edgar/data/732717/000073271726000372/t-20260930.htm); [SEC, Verizon 2026 Q3 Form 10-Q, MD&A p. 43](https://www.sec.gov/Archives/edgar/data/732712/000073271226000052/vz-20260930.htm).

These are subscriber counts, not consistent national market shares: definitions, business/residential treatment, acquisitions, and geographic overlap differ. A reliable national share cannot be established from these filings alone.

Entry into wired broadband remains capital intensive because a rival must obtain rights-of-way/pole access, construct a local network, connect individual premises, market service, and support customers. That supports local efficient scale. The erosion channel is now observable: subsidized fiber construction, incumbent-telco fiber, FWA capacity, satellite, and changing customer speed requirements can all reduce the density advantage of the cable plant.

### Customers and suppliers

No individual residential or commercial customer is disclosed as material. With 36.7 million customer relationships, customer concentration is low as a **judgment**, but low concentration does not imply pricing power: customers can disconnect monthly and alternatives are increasing.

Supplier power is more concentrated:

- Programming expense was approximately $8.8 billion in 2025, about 27% of operating costs. Contracts are generally per subscriber; supplier consolidation and sports/content exclusivity give programmers bargaining power, while Charter receives some volume discounts.
- Verizon is a critical mobile-network supplier. Charter has Wi-Fi offload assets but does not disclose the wholesale rate, renewal economics, or offload percentage.
- Charter announced a multi-year arrangement with T-Mobile for business mobile, but support available from a second carrier is not exclusive.
- Pole owners, utilities, municipalities, equipment vendors, and construction contractors can affect construction cost and timing. Twenty-six states use FCC pole-access regulation while others self-regulate; municipal and cooperative poles do not always carry the same access obligations.
- RDOF and other grant programs reduce capital requirements but also support competitors.

[SEC, Charter 2025 Form 10-K, Business and Regulation pp. 4–17](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm).

### Management, incentives, and capital allocation

Christopher Winfrey is President and CEO. Jessica Fischer departed as CFO effective October 15, 2026, with Kevin Howard serving as interim CFO; Howard has prior Charter integration and finance experience. The timing adds execution risk during the Cox integration. [Charter/SEC, August 31, 2026 management-transition release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1091667/000114036126035084/ef20081340_ex99-1.htm).

Annual incentive weighting was 15% revenue, 55% adjusted EBITDA, and 30% strategic objectives, half of the latter tied to free cash flow/capital allocation. The CEO’s regular 2026 long-term award was entirely options; other executives’ awards were 75% options and 25% RSUs. Special transaction-closing awards were split between options and RSUs. Options align executives with equity appreciation but can also encourage leverage or repurchases when performance metrics omit some economic costs. [SEC, Charter 2026 proxy, pp. 23, 26, 32–35](https://www.sec.gov/Archives/edgar/data/1091667/000114036126009220/ny20062718x1_def14a.htm).

Capital allocation evidence:

- From 2021–2025, cash used for treasury stock was $35,268 and purchases of noncontrolling interests were $4,825: **$40,093 total common-claim repurchases**, derived.
- Charter reported $80.6 billion spent to acquire 188.1 million Charter common shares and partnership units from 2016 through September 2026.
- The company does not currently intend to pay a regular dividend.
- The Cox purchase price was $15,197, consisting of $4,224 cash, $5,121 fair value of common units, and $5,852 fair value of preferred units, before considering assumed debt.
- Management targets $2 billion of annualized operating savings within 18 months in addition to more than $1 billion of Cox synergies. These are targets, not evidenced savings.

[SEC, Charter 2026 Q3 Form 10-Q, Note 2 pp. 6–8 and MD&A capital-allocation discussion](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm); [SEC, Charter 2025 and 2023 Forms 10-K, cash-flow statements](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [Charter, Q3 2026 results, operating-model section](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).

The record is mixed rather than classifiable from repurchase volume alone. Repurchases materially reduced historic share claims, but the Cox transaction subsequently issued a large new common and preferred economic claim while leverage rose. The later valuation should judge allocation by cash returns and debt capacity, not by historical repurchase volume.

### Governance and ownership

Charter has publicly traded Class A stock plus nominal Class B and C shares and partnership units. Post-transaction governance is unusually concentrated:

- Cox may nominate up to three of 13 directors, subject to ownership thresholds.
- Advance/Newhouse may also nominate up to three.
- Cox and Advance/Newhouse have acquisition and voting caps; excess voting power is allocated or limited under the transaction agreements.
- Alex Taylor became chair for an initial three-year period. Eric Zinterhofer serves as lead independent director, with Oprah Winfrey designated to succeed as chair under the agreed sequence.
- The parties have tax-receivable, exchange, registration-rights, and repurchase-participation arrangements.

[SEC, Charter 2026 Q3 Form 10-Q, Related Party Transactions, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

Cox reported beneficial ownership of 46.154 million equivalent shares, or 27.9% under its Schedule 13D method, including preferred conversion shares. Advance/Newhouse reported 18.648 million equivalent shares, or 14.35% under its own reported method. These percentages use filing-specific denominator conventions and should not simply be summed. [SEC, Cox Schedule 13D, Items 5–6](https://www.sec.gov/Archives/edgar/data/1091667/000110465926100879/xslSCHEDULE_13D_X02/primary_doc.xml); [SEC, Advance/Newhouse Schedule 13D, Items 5–6](https://www.sec.gov/Archives/edgar/data/1091667/000095014226002396/xslSCHEDULE_13D_X02/primary_doc.xml).

The combined six nominee rights create a potential related-party influence concern even though voting caps and standstill provisions constrain outright control.

KPMG has audited Charter since 2002 and gave unqualified opinions on the 2025 financial statements and internal control. Its critical audit matter concerned obtaining sufficient evidence over residential and small-business revenue given transaction volume and system complexity. The 2026 Q3 filing says disclosure controls remained effective but Cox processes, systems, and internal controls were still being integrated. [SEC, Charter 2025 Form 10-K, auditor report pp. F-2–F-3](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2026 Q3 Form 10-Q, Item 4 p. 37](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

### Litigation and regulation

Material disclosed matters include:

- California Attorney General and Alameda County investigations dating to 2014 concerning waste-management practices.
- Intellectual-property infringement suits that could produce damages, injunctions, or royalty obligations; Charter says a reasonable range cannot be estimated.
- Ordinary-course disputes and government-funding compliance matters whose aggregate effect could be material.

No material change was reported in Q3 2026. [SEC, Charter 2025 Form 10-K, Note 20 p. F-38](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2026 Q3 Form 10-Q, Item 1 p. 37](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

Regulatory exposures include:

- Local cable franchises, renewals, rights-of-way, pole attachments, and build obligations.
- RDOF/BEAD and other funding compliance, including possible clawbacks or penalties for missed milestones.
- FCC broadband-label rules requiring disclosure of introductory rates, recurring charges, data allowances, and performance. [FCC, DA 24-914, pp. 1–2](https://docs.fcc.gov/public/attachments/DA-24-914A1_Rcd.pdf).
- Cox transaction commitments concerning supported-location overlap, network upgrades, and onshoring customer-service functions. [FCC, DA 26-211, ordering conditions and ¶¶16–25](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf).
- The Sixth Circuit vacated the FCC’s 2024 federal Title II/net-neutrality classification; state privacy, consumer-protection, and state-level neutrality regimes can still apply. [Sixth Circuit, *Ohio Telecom Association v. FCC*, slip opinion pp. 1, 20–24](https://www.opn.ca6.uscourts.gov/opinions.pdf/25a0002p-06.pdf).
- The federal Affordable Connectivity Program ended in 2024, removing a subsidy that had supported some lower-income broadband relationships. [FCC, ACP consumer advisory](https://consumercomplaints.fcc.gov/hc/en-us/articles/32636130998420-CONSUMER-ADVISORY-FEDERAL-COMMUNICATIONS-COMMISSION-WARNS-CONSUMERS-ABOUT-WEBSITES-ADVERTISING-THE-AFFORDABLE-CONNECTIVITY-PROGRAM).

### Outside evidence and contrary leads

Outside evidence was used only to identify issues; it did not determine an assumption or probability.

- The 2026 American Customer Satisfaction Index scored Spectrum non-fiber internet at 71, below T-Mobile FWA at 78, Verizon 5G at 79, and Starlink at 76. This is an independent survey and a contrary lead against a strong consumer-brand moat, not proof of churn or pricing power. [ACSI, *Telecommunications Study 2026*, “Non-Fiber Internet Service Providers” table](https://theacsi.com/wp-content/uploads/2026/05/26may_Telecom-Cell-Smartwatch-Study.pdf).
- Trade reporting described worsening Cox broadband losses before closing. Charter’s own Q3 pro forma disclosure subsequently verified a 77,000 Cox internet loss for the quarter, so the directional concern is confirmed, although the article’s analyst expectation is not used. [Light Reading, “Cox broadband sub losses were worse than expected,” subscriber-loss discussion](https://www.lightreading.com/cable-technology/cox-broadband-sub-losses-were-worse-than-expected-analyst); [Charter Q3 2026 results, operating-statistics table](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).
- Customer forum posts contain both complaints about promotional price step-ups and positive retention/support experiences. They are selection-biased anecdotes. The only verified fact used is that Charter itself discloses promotional pricing and step-ups. [Reddit, “Spectrum raises speed then subsequently raises…”](https://www.reddit.com/r/Spectrum/comments/1vgeggp/spectrum_raises_speed_then_subsequently_raises/); [Reddit, “Shoutout to Spectrum customer support…”](https://www.reddit.com/r/Spectrum/comments/1xkt2zv/shoutout_to_spectrum_customer_support_got_my_1/).
- Employee-review sites surface restructuring and workload concerns but cannot establish company-wide culture. The filings do verify $152 million of nine-month restructuring charges and management’s new savings program. [Indeed, Charter/Spectrum employee reviews](https://www.indeed.com/cmp/Charter-Communications---Spectrum/reviews?fcountry=ALL); [Glassdoor, Spectrum layoff reviews](https://www.glassdoor.ca/Reviews/Spectrum-layoff-Reviews-EI_IE1500006.0%2C8_KH9%2C15.htm); [SEC, Charter 2026 Q3 Form 10-Q, other-operating-expense table](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

## Required research tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M26 | Prior-year YTD: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 54,774 | 42,045 | 41,173 | **55,646 derived** |
| Net income attributable to Charter common | 4,987 | 58 | 3,655 | **1,390 derived** |
| Depreciation and amortization | 8,711 | 7,029 | 6,517 | **9,223 derived** |
| Capital expenditures | 11,659 | 8,753 | 8,324 | **12,088 derived** |
| Working-capital investment: AR, prepaids/other assets, payables/accruals | 653 | (206) | 243 | **204 derived** |
| Stock compensation expense | 673 | 518 | 530 | **661 derived** |
| Operating income | 12,908 | 2,745 | 9,647 | **6,006 derived** |
| Disclosed long-term and EIP net borrowing | 1,063 | 4,108 | 1,390 | **3,781 derived** |

Sources: [SEC, Charter 2025 Form 10-K, pp. F-5–F-7](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [SEC, Charter 2026 Q3 Form 10-Q, pp. 1–5](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Dense installed HFC/fiber last-mile network in local clusters | Efficient scale and entry deterrence | Lower average network cost and lower incremental connection/upgrade cost where customer density is maintained | Billions of sunk local plant, pole/right-of-way work, drops to premises, and support infrastructure; FCC evidence shows cable footprints rarely overlap directly | Ends locally when fiber/open-access/subsidized overbuild achieves sufficient density, or FWA/satellite substitutes remove the need to duplicate the wireline plant | **Structural, but eroding**; likely still present beyond year 10 in locations without economic overbuild |
| Wi-Fi offload and converged fixed/mobile delivery | Cost advantage | Potentially lower mobile traffic and customer-acquisition cost, with fixed/mobile bundling from one infrastructure base | Existing internet relationships, in-home gateways, approximately 49m out-of-home access points, and an operating MVNO arrangement already exist | Ends if wholesale rates rise, offload is economically immaterial, internet relationships decline, or MNO fixed/mobile bundles match the economics | **Outcome-dependent** because Charter does not disclose offload rates or mobile contribution |
| Installed drops, gateways, billing relationship, and self-install capability | Distribution and ecosystem control | Lower activation friction and a channel for cross-selling mobile and other services | Physical connections and customer equipment are already installed across a large footprint; an entrant must construct or lease access and win the customer | Ends through churn, customer-equipment replacement, successful overbuild, or open-access networks that equalize distribution | **Structural, but eroding**; overlaps with efficient scale and must not be valued twice |

Evidence: [SEC, Charter 2025 Form 10-K, Business pp. 1–12](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [Charter Q3 2026 results, operating statistics](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new); [FCC, DA 26-211, ¶¶16–25](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf).

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Company size, customer count, market position, margins, or installed base by themselves | Result mistaken for cause | Only the sunk local-network and installed-distribution mechanisms above support moat economics |
| Faster speeds, service quality, “network evolution,” DOCSIS 4.0, or improved Wi-Fi | Product merit unless competitors cannot match it | Capex needs, customer losses, pricing, and weigh-stage execution outcomes |
| Mobile/video/internet bundles, free lines, and savings guarantees | Product merit or discounting, not demonstrated captivity | Customer economics, retention, and outcome probability |
| $2bn cost program and more than $1bn Cox synergies | Contingent or unproven | Integration execution, margins, restructuring cash cost, and outcome probability |
| Mobile line growth or the 13.5m installed mobile base | Result mistaken for cause | Mobile scale and operating outcomes; only protected cost/distribution mechanisms qualify |
| Programming volume discounts | Scale result without evidence of a unique, durable supplier advantage; programmers are themselves concentrated | Video margins and supplier-risk assumptions |
| Spectrum brand and customer commitment | Brand claim without a measured price premium or preference; outside satisfaction evidence is mixed | Churn, service quality, and outcome probability |
| Local franchises, pole access, CBRS spectrum access, and regulatory permissions | Regulatory access is necessary but generally nonexclusive; rivals can obtain similar permissions | Regulatory risk, build timing, and capital requirements |
| RDOF, BEAD, and other grants | Support rivals can also obtain | Rural capital funding and compliance risk |
| Recurring subscriptions and breadth of products/geography | Cushion or diversification; blocks no rival | Cash-flow resilience and funding risk |
| Addressable-advertising/viewership data | Proprietary advantage not evidenced by a disclosed improvement competitors cannot replicate | Advertising optionality and outcome probability |
| Management experience, culture, R&D, or capex spending | Capability claim without a demonstrated protected result | Execution probability |
| Cox acquisition and increased scale | Result mistaken for cause | Integration, cost, capital structure, and outcome probability |
| Low customer concentration | Diversification rather than captivity | Revenue resilience |
| Broadband demand, data growth, and rural opportunity | Market opportunity attracts entry | Industry growth and outcome probability |
| Competitor execution problems or cable’s historical head start | Head start/rival weakness | Temporary outcome probability unless preserved by an identified barrier |
| Balance-sheet liquidity or access to public debt | Cushion/support rivals can obtain; Charter has no demonstrated uniquely cheaper funding | Refinancing and solvency risk |
| Customer inconvenience from changing providers | Insufficient evidence of meaningful monetary, contractual, data, or retraining costs | Churn assumptions; no switching-cost moat is recognized |
| MVNO access by itself | Support available to other cable operators and dependent on a supplier | Mobile supplier and renewal risk; only Charter’s installed offload network is considered above |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can internet customer losses stabilize against fiber, FWA, and satellite? | Charter lost 233,000 pro forma internet customers in Q3; FCC evidence shows rapid FWA/satellite growth. [Charter Q3 operating statistics](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new); [FCC DA 26-211 ¶¶16–20](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf) | Quarterly legacy Charter/Cox additions, churn, competitive-overlap cohorts, and FCC location-level deployment data |
| Can the $2bn operating program and $1bn-plus synergies be realized without worsening service or churn? | The targets are announced, while nine-month restructuring expense was $152 and Cox controls remain under integration. [Charter Q3 2026 release](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new); [2026 Q3 10-Q, Item 4](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | Audited operating expense by function, restructuring cash payments, headcount/service metrics, churn, complaints, and realized synergy reporting |
| What are the steady-state combined Charter/Cox earnings and cash needs? | Reported 2026 results include only six weeks of Cox, while the balance sheet and diluted claims are combined. Nine-month pro forma revenue was $49,720. [2026 Q3 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | A full-year audited combined 10-K, acquisition accounting finalization, and separate transition/integration cash disclosure |
| Do rural builds and network upgrades earn adequate incremental returns? | Rough rural spend is $5,923 per activated passing before grants, but penetration and contribution are undisclosed. [2025 10-K, Business](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) | Cohort passings, penetration, ARPU, churn, operating cost, maintenance capex, grants, and construction timing |
| What are mobile contribution margins and dependence on Verizon? | Mobile revenue and lines are disclosed, but wholesale rates, offload percentage, device economics, and contribution are not. [2025 10-K, Business](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) | Wholesale-cost, Wi-Fi-offload, device-loss, acquisition-cost, churn, and contract-renewal disclosures |
| How much capex is truly maintenance? | Capex exceeded D&A by $2,948 in 2025 and $2,865 TTM, but the categories combine maintenance and growth. [2025 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm); [Q3 release, capex table](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new) | Asset replacement cycles and maintenance/growth capex by network, customer equipment, rural, and integration cohort |
| Can leverage return to 3.5× without constraining investment or refinancing at materially higher rates? | Current reported leverage is 3.93×, with large 2029–2035 maturities and a 5.3% weighted debt cost. [Charter 3Q26 Debt Schedules pp. 7–9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318) | Realized combined EBITDA, owner cash, debt repayment, refinancing spreads, covenants, and future maturity schedules |
| Does promotional pricing produce durable revenue per customer or merely delay churn? | Residential monthly revenue/customer fell 1.6% pro forma in Q3; the company uses promotional step-ups and guarantees. [Q3 2026 release, residential revenue table](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new) | Gross additions, churn, promotional cohorts, tenure, price realization, and performance by competitive overlap |
| What is the correct diluted claim count after future preferred/unit exchanges? | Current best evidence gives 177.382m as-converted diluted claims, but legal shares and partnership/preferred claims differ. [Charter 3Q26 Debt Schedules p. 9](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318) | Each quarter’s legal shares, partnership units, preferred conversion ratio, distributions, options, and RSUs |
| What is the economic exposure from unresolved IP and government matters? | Charter says damages, injunctions, or royalties are possible but cannot estimate a reasonable range. [2025 10-K, Note 20 p. F-38](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm) | Case-specific rulings, settlement terms, reserves, government claims, and insurance recoveries |