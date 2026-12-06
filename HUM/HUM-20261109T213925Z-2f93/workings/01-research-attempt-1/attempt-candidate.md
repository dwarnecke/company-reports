# Humana Inc. (NYSE: HUM) — Research stage

**Valuation date:** November 9, 2026, determined with `Get-Date` at 15:53:06 CST.  
**Security:** Humana Inc. common stock, par value $0.16⅔ per share, traded on the New York Stock Exchange under **HUM**. Humana has one publicly traded common class; no preferred shares are outstanding. The latest filing reported 120,103,250 common shares outstanding on September 30, 2026. [Humana, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), filed November 6, 2026, retrieved November 9, 2026 at 15:53 CST.

Unless specified otherwise, dollar figures are millions. “Sourced” identifies a figure reported by the source; “derived” identifies arithmetic reproduced in the working scripts; “judgment” identifies an analytical classification rather than a reported fact. No market quote, analyst target, consensus estimate, reverse DCF, valuation outcome, or probability was used.

## Research conclusion

Humana is primarily a government-funded Medicare insurer, not a broadly diversified healthcare conglomerate. Medicare products supplied approximately 83% of 2025 premium and service revenue, and federal government programs supplied approximately 85% of premiums in the first nine months of 2026. That concentration provides scale but leaves owner economics highly exposed to annual CMS rates, risk adjustment, Star ratings, benefit design, medical-cost estimation and regulatory enforcement.

The recent financial record is characterized by:

- Revenue growth from $83.1 billion in 2021 to $129.7 billion in 2025, while consolidated operating margin fell from 3.79% to 2.09%.
- The benefit ratio rising from 86.7% to 90.2%, which more than offset lower capital intensity and a broadly stable administrative-cost burden.
- Insurance operating margin falling from 3.40% in 2022 to 1.34% in 2025; it was 1.68% in the first nine months of 2026.
- A large 2026 membership expansion that raised revenue but also brought newer members with higher benefit ratios and working-capital requirements.
- CenterWell becoming operationally material, but with margins below 2022–23 levels and insufficient product-level disclosure to establish the return on its acquisition and clinic capital.
- Large consolidated cash and investments that are predominantly insurance operating and regulatory assets, not freely distributable excess cash.
- Repeated restructuring, impairments, acquisition-related valuation adjustments and litigation matters that must be separated from sustainable earnings but also cannot automatically be ignored as harmless one-offs.

The business has genuine but qualified advantages: regulated home-health assets, an awarded TRICARE contract, scale-assisted provider purchasing and an installed care-delivery ecosystem. None establishes permanent pricing power. The principal erosion channels are CMS price and risk-adjustment changes, provider consolidation, annual member switching, medical-cost misestimation, rival scale, adverse legal findings and weak returns on integrated-care investment.

## Evidence base and calculation control

Primary financial evidence consists of Humana’s five latest reported fiscal years, using the comparative statements in the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), Consolidated Statements and Notes 2, 4, 11, 13 and 18, and the [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm), Consolidated Statements and Notes 2, 4, 13 and 17. Current-period evidence comes from the [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), Consolidated Statements, Notes 2, 9, 11–14 and MD&A, and the filed [Q3 2026 detailed earnings release](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), tables S-3 through S-15. All were retrieved November 9, 2026 at 15:53 CST.

The calculations were reproduced with decimal arithmetic in:

- [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261109T213925Z-2f93/workings/01-research-baseline.ps1)
- [01-research-supporting.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261109T213925Z-2f93/workings/01-research-supporting.ps1)

Both scripts state their inputs at the top, perform a known decimal test, and print the reconciliations.

# Baseline financial inputs

## Trailing twelve months

The trailing period is the twelve months ended September 30, 2026. It is calculated as fiscal 2025 plus nine months ended September 30, 2026 less the comparable 2025 period.

| Line | FY 2025 | 9M 2026 | 9M 2025 | TTM calculation | TTM |
|---|---:|---:|---:|---:|---:|
| Revenue | 129,664 | 121,670 | 97,149 | 129,664 + 121,670 − 97,149 | **154,185** |
| Net income attributable to Humana | 1,188 | 2,042 | 1,984 | 1,188 + 2,042 − 1,984 | **1,246** |
| D&A cash-flow addbacks | 824 | 569 | 630 | 824 + 569 − 630 | **763** |
| Purchases of property and equipment | 546 | 390 | 344 | 546 + 390 − 344 | **592** |
| Working-capital investment | 1,797 | (2,477) | 360 | 1,797 − 2,477 − 360 | **(1,040)** |
| Stock compensation already expensed | 241 | 183 | 193 | 241 + 183 − 193 | **231** |
| Acquisition cash investment | 81 | 1,007 | 5 | 81 + 1,007 − 5 | **1,083** |
| Net borrowing | 528 | 779 | 705 | 528 + 779 − 705 | **602** |

**Status:** filing figures are sourced; calculations are derived. Sources: [2025 Form 10-K, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) and [Q3 2026 Form 10-Q, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

D&A uses the cash-flow-statement depreciation and amortization addbacks. This exceeds D&A shown as a separate income-statement line because some depreciation is classified in benefits or other operating-cost lines.

Working-capital investment reverses the cash-flow contribution. The filing inputs were:

| Cash-flow component | FY 2025 | 9M 2026 | 9M 2025 |
|---|---:|---:|---:|
| Receivables | (570) | 439 | 16 |
| Other assets | (2,173) | (1,274) | (1,374) |
| Benefits payable | (472) | 3,160 | (351) |
| Trade accounts payable and accrued expenses | 1,322 | 221 | 1,317 |
| Book overdraft | 96 | (86) | 5 |
| Other liabilities | — | 17 | 27 |
| **Working-capital cash contribution** | **(1,797)** | **2,477** | **(360)** |

The resulting TTM $1.040 billion working-capital source is real cash flow but is not a normalized run rate. Humana attributed much of the 2026 change to benefits payable, receivables and timing, and said significant fourth-quarter operating cash outflows were expected. [Humana Q3 2026 Form 10-Q, MD&A, “Liquidity and Capital Resources”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

## Mechanical owner-cash bridge

Following the prescribed owner-cash definition:

| Component | TTM |
|---|---:|
| Net income attributable to Humana | 1,246 |
| Plus D&A | 763 |
| Less capex | (592) |
| Less working-capital investment | **+1,040** |
| Plus net borrowing | 602 |
| **Mechanical owner cash before acquisitions** | **3,059** |
| Less identified acquisition reinvestment | (1,083) |
| **Mechanical owner cash after acquisitions** | **1,976** |

This is a derived mechanical bridge, not normalized owner cash or a forecast. It includes a favorable, timing-sensitive working-capital movement and the policy-required $602 million net borrowing contribution. SBC is not added back because it is already included in net income. Acquisition spending is shown once as other identified reinvestment.

## Five-year history

| FY | Revenue | Operating margin | Net margin | Benefit ratio | Operating-cost ratio | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 83,064 | 3.790% | 3.531% | 86.692% | 12.212% | 0.858% | 1.616% | 0.621% | 0.217% |
| 2022 | 92,870 | 4.092% | 3.021% | 86.294% | 13.700% | 0.910% | 1.224% | (0.650)% | 0.233% |
| 2023 | 106,374 | 3.773% | 2.340% | 87.284% | 12.524% | 0.862% | 0.944% | (0.182)% | 0.165% |
| 2024 | 117,761 | 2.176% | 1.025% | 89.795% | 11.753% | 0.822% | 0.488% | (0.222)% | 0.176% |
| 2025 | 129,664 | 2.085% | 0.916% | 90.219% | 12.009% | 0.635% | 0.421% | 1.386% | 0.186% |

**Definitions:** benefit ratio is benefits divided by premiums; operating-cost ratio is operating costs divided by revenue less investment income; D&A is the cash-flow addback; capex is gross property-and-equipment purchases. All ratios are derived from the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), Consolidated Statements for 2023–25, and [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm), Consolidated Statements for 2021–23, retrieved November 9, 2026 at 15:53 CST.

The margin deterioration is primarily a medical-benefit-cost issue: the benefit ratio increased approximately 393 basis points between 2021 and 2025 while capex intensity fell materially.

### Segment history

| FY | Insurance revenue | Insurance operating income | Margin | CenterWell revenue | CenterWell operating income | Margin |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 80,930 | 2,412 | 2.980% | 14,058 | 938 | 6.672% |
| 2022 | 88,841 | 3,022 | 3.402% | 17,307 | 1,291 | 7.459% |
| 2023 | 102,854 | 2,654 | 2.580% | 18,405 | 1,404 | 7.628% |
| 2024 | 113,764 | 1,289 | 1.133% | 19,936 | 1,329 | 6.666% |
| 2025 | 124,563 | 1,664 | 1.336% | 22,473 | 1,339 | 5.958% |

Segment revenue includes intersegment activity. Figures are sourced; margins are derived. Sources: [2025 Form 10-K, Note 18, “Segment Financial Information”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) and [2023 Form 10-K, Note 17](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm), retrieved November 9, 2026 at 15:53 CST.

For 9M 2026, Insurance generated $116.282 billion of revenue and $1.952 billion of operating income, a derived 1.68% margin, versus $93.220 billion and $2.591 billion a year earlier. Its benefit ratio rose to 91.4% from 89.5%. CenterWell revenue rose to $20.047 billion from $16.511 billion, but operating income fell to $998 million from $1.041 billion. [Humana Q3 2026 detailed earnings release, tables S-5 through S-12](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved November 9, 2026 at 15:53 CST.

## Current company guidance

Humana’s filed November 6, 2026 guidance called for:

| 2026 measure | Company guidance |
|---|---:|
| Consolidated revenue | At least $160 billion |
| Insurance revenue | At least $155 billion |
| CenterWell revenue, including intersegment | At least $25 billion |
| GAAP EPS | At least $15.09 |
| Adjusted EPS | At least $9.50 |
| Insurance benefit ratio | 92.75% ± 25 bp |
| Consolidated operating-cost ratio | 10.0% ± 25 bp |
| Insurance operating income | Approximately breakeven |
| CenterWell GAAP operating income | $1.3–$1.8 billion |
| CenterWell adjusted operating income | $1.5–$2.0 billion |
| Operating cash flow | $2.5–$2.9 billion |
| Capex | Approximately $650 million |
| Diluted weighted-average shares | Approximately 121 million |
| Individual MA membership change | Approximately +25% |
| Group MA membership change | Approximately +150,000 |
| PDP membership change | Approximately +1 million |

These are company guidance, not independent assumptions or forecasts. [Humana Q3 2026 detailed earnings release, “Full Year 2026 Guidance”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved November 9, 2026 at 15:53 CST.

## Items requiring normalization

Amounts below are pretax unless stated otherwise. Positive numbers are expenses except where explicitly described as gains.

| Year/period | Item | Amount | Financial-statement location and evidence |
|---|---|---:|---|
| 2021 | Kindred at Home pre-existing interest remeasurement gain | 1,129 gain | Other income; [2023 10-K, Note 2 and cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm) |
| 2022 | Gentiva hospice sale gain | 237 gain | Gain on sale; [2023 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm) |
| 2022 | CenterWell put/call valuation adjustment | 68 | Other expense |
| 2022 | Transaction and integration costs | 105 | Operating costs |
| 2022 | Publicly traded equity-security loss | 123 | Investment income |
| 2022 | Value-creation initiatives | 473 | Operating costs, including restructuring and asset actions |
| 2023 | Put/call valuation adjustment | 320 | Other expense |
| 2023 | Transaction/integration adjustment | 48 gain | Operating costs/other adjustment |
| 2023 | Public-equity adjustment | 1 gain | Investment income |
| 2023 | Litigation expense | 105 | Operating costs |
| 2023 | Value-creation initiatives | 436 | Operating costs |
| 2023 | Separate impairment charges | 91 | Operating costs |
| 2023 | Employer-group commercial exit severance | 70 | Operating costs |
| 2024 | Put/call valuation adjustment | 296 | Other expense |
| 2024 | Value-creation initiatives | 281 | Operating costs |
| 2024 | Separate impairment charges | 200 | Operating costs |
| 2025 | Put/call valuation adjustment | 513 | Other expense |
| 2025 | Value-creation initiatives | 449 | Operating costs; includes $329 severance and $40 asset impairment |
| 2025 | Separate impairment charges | 253 | Operating costs |
| 2025 | Loss on business sale | 67 | Operating costs/other |
| 2025 | Litigation settlement | 15 | Operating costs |
| 2025 | Employer-group exit effect | 62 benefit | Benefits/operating result |
| TTM | Put/call valuation adjustment | **128 gain** | FY25 513 + 9M26 (181 gain) − 9M25 460 |
| TTM | Value-creation initiatives | **308** | 449 + 179 − 320 |
| TTM | Impairment charges | **245** | 253 + 24 − 32 |
| TTM | Loss on business sale | **4** | 67 + 0 − 63 |
| TTM | Identifiable-intangible amortization | **37** | 51 + 29 − 43 |

Sources: [2025 Form 10-K, “Adjusted Results” reconciliation and Notes 2 and 4](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [2023 Form 10-K, adjusted-results and acquisition/disposition notes](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm); [Q3 2026 detailed earnings release, non-GAAP reconciliations](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm). Retrieved November 9, 2026 at 15:53 CST.

The valuation adjustments, litigation and sale gains/losses are non-operating or event-specific. Repeated restructuring, impairment and integration charges are separately identifiable but recur across multiple years; treating all of them as economically irrelevant would overstate sustainable performance. Identifiable-intangible amortization is acquisition accounting, but the underlying assets are consumed over time and the associated acquisitions required cash investment.

# Balance sheet, debt, excess assets and shares

## Balance-sheet position at September 30, 2026

| Item | Amount | Treatment |
|---|---:|---|
| Consolidated cash and equivalents | 6,935 | Insurance and operating liquidity, not assumed excess |
| Current investment securities | 18,174 | Supports insurance obligations; not excess |
| Long-term investment securities | 606 | Not excess |
| Equity-method investments | 621 | Operating-related investments; separately identifiable but not assumed excess |
| Short-term debt | 949 | Debt |
| Long-term debt | 11,555 | Debt |
| **Total debt** | **12,504** | Sourced total |
| Parent-company cash and short-term investments | 528 | Available parent liquidity |
| Minimum parent operating balance | 500 | **Judgment** |
| **Excess parent liquidity** | **28** | Derived; only amount presently treated as excess |

Sources: [Humana Q3 2026 Form 10-Q, Consolidated Balance Sheet, Notes 8 and 12](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) and [Q3 2026 detailed earnings release, parent liquidity supplement](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved November 9, 2026 at 15:53 CST.

The $500 million minimum is a conservative judgment based on the current $528 million parent balance, Humana’s disclosure that parent cash and short-term investments were approximately $0.5 billion, historical parent liquidity and near-term dividends, debt service and subsidiary capital needs. It is not a company-designated minimum.

Insurance subsidiaries held approximately $15.7 billion of statutory capital at June 30, 2026 against approximately $8.9 billion of minimum regulatory requirements. The apparent $6.8 billion difference is **not** treated as excess because required capital moves with premium volume, product mix and state regulation, and transfers to the parent are subject to dividend and regulatory limitations. Humana received approximately $0.6 billion of ordinary subsidiary dividends during 9M 2026. [Humana Q3 2026 Form 10-Q, MD&A, “Regulatory Requirements”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

## Debt maturities

These are carrying values, not face-value maturity payments:

| Due | Carrying value | Due | Carrying value |
|---|---:|---|---:|
| 2027 | 949 | 2035 | 693 |
| 2028 | 989 | 2038 | 240 |
| 2029 | 864 | 2042 | 343 |
| 2030 | 498 | 2044 | 652 |
| 2031 | 1,458 | 2047 | 362 |
| 2032 | 485 | 2049 | 478 |
| 2033 | 707 | 2053 | 672 |
| 2034 | 774 | 2054 | 911 |
| 2055 | 443 | 2056 | 986 |
| **Total** |  |  | **12,504** |

The 2056 amount includes junior subordinated debt with a $1.0 billion principal amount and a reset mechanism beginning in 2031. Humana was rated BBB/Baa2 at the filing date. [Humana Q3 2026 Form 10-Q, Note 12, “Debt” and MD&A, “Liquidity”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

The new CenterWell primary-care joint venture removed approximately $1.2 billion of the former WCAS net put obligation but created possible clinic purchase calls beginning in 2028. Humana estimated potential calls of approximately $1.1 billion in each of 2028 and 2029 and $1.2 billion in 2030. These are contingent future reinvestment obligations, not current debt. [Humana Q3 2026 Form 10-Q, Note 9, “Variable Interest Entities”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

## Diluted share count

| Component | Millions |
|---|---:|
| Cover-page shares outstanding, September 30, 2026 | 120.10325 |
| Dilutive options in Q3 EPS calculation | 0.005 |
| Dilutive restricted stock in Q3 EPS calculation | 1.729 |
| **Best-supported valuation-date diluted count** | **121.83725** |
| Filed Q3 diluted weighted-average count | 121.828 |
| Antidilutive securities excluded | 0.198 |

The 121.837 million count is derived from valuation-date outstanding shares plus the latest disclosed dilutive securities. It is used once and excludes antidilutive instruments. Source: [Humana Q3 2026 Form 10-Q, cover and Note 14, “Earnings Per Common Share”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

# Company investigation

## Business model

### Insurance

Humana’s Insurance segment earns premiums and administrative fees from:

- Individual and group Medicare Advantage.
- Stand-alone Medicare prescription drug plans.
- State Medicaid and dual-eligible programs.
- Medicare Supplement and specialty benefits.
- TRICARE administrative services.

In 2025, individual MA contributed $90.403 billion of premium and service revenue, group MA $9.014 billion, PDP $6.844 billion, and total Medicare products $106.261 billion. Medicare represented approximately 82.6% of consolidated premiums and services; state-based contracts added $14.477 billion. [Humana 2025 Form 10-K, Item 1, “Insurance Segment” and product revenue table](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved November 9, 2026 at 15:53 CST.

Humana receives risk-adjusted, generally fixed per-member-per-month payments from CMS for MA. It submits annual bids specifying benefits, cost sharing and required revenue; members may generally reconsider their selection during annual enrollment. Profit therefore depends on the spread between premiums and claims, accurate risk coding, Star-related quality bonuses and rebates, provider pricing, benefit design, enrollment mix, and administrative expense.

At September 30, 2026 Humana covered:

| Membership | Thousands |
|---|---:|
| Individual MA | 6,456.9 |
| Group MA | 728.3 |
| **Total MA** | **7,185.2** |
| Stand-alone PDP | 4,027.5 |
| State-based contracts | 1,614.1 |
| Military services | 4,641.0 |
| **Total medical membership** | **18,038.7** |

Approximately 4.124 million individual MA members, 64%, were in value-based relationships; another 2.124 million were described as on a path to risk. The value-based proportion declined from 68% a year earlier because rapid new-member growth outpaced conversion. [Humana Q3 2026 detailed earnings release, membership and value-based-care tables](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved November 9, 2026 at 15:53 CST.

Nine-month premium revenue per member per month was $1,485 for individual MA, $1,305 for group MA, $244 for PDP and $719 for state contracts. These are revenue measures, not unit profit.

TRICARE East is an administrative-services contract: the federal government retains medical claims risk. The T-5 contract began January 1, 2025, covers approximately 4.6 million beneficiaries in 24 states and the District of Columbia, and contains a transition period plus up to eight annual option periods. [Humana 2025 Form 10-K, Item 1, “Military Services”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved November 9, 2026 at 15:53 CST.

### CenterWell

CenterWell operates:

- Pharmacy dispensing, specialty pharmacy and pharmacy-benefit services.
- Senior-focused primary-care clinics and independent physician associations.
- Home health and post-acute management.

At year-end 2025 it operated approximately 350 primary-care centers with 1,300 clinicians and 491,100 patients. By September 30, 2026 this had increased to 399 centers, 1,512 clinicians and 637,900 patients, including 116,400 patients attributed through independent physician associations. [Humana 2025 Form 10-K, Item 1, “CenterWell Segment”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Humana Q3 2026 detailed earnings release, CenterWell operating statistics](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm). Retrieved November 9, 2026 at 15:53 CST.

In 2025 CenterWell’s revenue by business was:

| Business | Intersegment | External |
|---|---:|---:|
| Home solutions | 2,127 | 1,401 |
| Pharmacy solutions | 11,741 | 1,218 |
| Primary-care organization | 3,789 | 2,197 |

The large intersegment share means CenterWell’s economics cannot be evaluated merely by adding its revenue to Insurance revenue. Its intended value includes care delivery and potential claims savings, which are not separately disclosed in audited product-level contribution data.

## Unit economics

The filed data permit only coarse proxies:

| Proxy | Calculation | Result |
|---|---|---:|
| Annualized primary-care revenue per end-period patient | $6.076bn / 9 × 12 / 637,900 | **$12,700** |
| End-period patients per center | 637,900 / 399 | **1,599** |
| Home revenue per reported episodic admission | $2.895bn / 254,479 | **$11,376** |

These are derived and should not be read as contribution margins. The primary-care denominator is an end-period rather than average patient count and includes IPA-attributed patients; home revenue includes activity outside the reported episodic-admission count. Humana does not disclose adequate product-level acquisition cost, maintenance capex, claim savings or mature-clinic cash return to calculate reliable return on invested capital.

For the Insurance business, the useful unit economics are the premium PMPM, benefit ratio and operating-cost ratio. A 100-basis-point change in a benefit ratio applied to more than $100 billion of annual premium revenue is economically much larger than ordinary changes in corporate overhead.

## Industry, competitors and substitutes

Medicare Advantage is concentrated nationally but competitive locally. KFF calculated from CMS files that 35.2 million people, approximately 55% of eligible beneficiaries, were enrolled in MA in 2026. UnitedHealth had approximately 26%, Humana 20%, CVS 12%, Kaiser 6% and Elevance 5%. This is a secondary calculation cross-checked against the [CMS September 2026 Monthly Enrollment by Plan files](https://www.cms.gov/data-research/statistics-trends-and-reports/medicare-advantagepart-d-contract-and-enrollment-data/monthly-enrollment-plan/monthly-enrollment-plan-2026-09). [KFF, “Medicare Advantage in 2026: Enrollment Update and Key Trends,” national firm table](https://www.kff.org/medicare/medicare-advantage-in-2026-enrollment-update-and-key-trends/), retrieved November 9, 2026 at 15:53 CST.

MedPAC reported that the three largest national organizations held 58% of MA enrollment in 2025. In an enrollment-weighted county, the largest two organizations held 67% and the largest three 82%, but an average beneficiary could choose plans from eight parent organizations. [MedPAC, March 2026 Report to Congress, MA availability and concentration section, pp. 399–405](https://www.medpac.gov/wp-content/uploads/2026/03/Mar26_MedPAC_Report_To_Congress_SEC.pdf), retrieved November 9, 2026 at 15:53 CST.

Traditional Medicare, often combined with Medigap and a stand-alone drug plan, is the principal substitute. Because plan selection, premiums, supplemental benefits, formularies and provider networks can change annually, repeat premiums are not equivalent to hard contractual lock-in.

### Current competitor economics

| Company/segment, 9M 2026 | Revenue | Operating income | Derived margin | Other indicator |
|---|---:|---:|---:|---|
| Humana Insurance | 116,282 | 1,952 | 1.68% | Benefit ratio 91.4% |
| UnitedHealthcare | 258,612 | 12,467 | 4.82% | Broader commercial, Medicare and Medicaid mix |
| CVS Health Care Benefits | 110,364 | 5,650 GAAP | 5.12% | Medical-benefit ratio 87.8% |
| Elevance Health Benefits | 128,567 | 3,489 | 2.71% | Medicare revenue 33,182 |

Sources: [UnitedHealth Q3 2026 filed earnings release, segment table](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm); [CVS Q3 2026 Form 10-Q, Health Care Benefits table](https://www.sec.gov/Archives/edgar/data/64803/000006480326000108/cvs-20260930.htm); [Elevance Q3 2026 filed earnings release, Health Benefits table](https://www.sec.gov/Archives/edgar/data/1156039/000115603926000068/a3q2026elvearningsrelease.htm); and Humana’s filed release cited above. Retrieved November 9, 2026 at 15:53 CST.

These are not like-for-like margins: product mix, reserve development, commercial exposure, pharmacy integration and corporate allocations differ. They nevertheless establish that national competitors operate at comparable or greater scale and that Humana does not possess a scale advantage over the largest incumbents.

New entry requires state insurance licenses, regulatory capital, CMS contracts, local provider networks, distribution and the operational ability to process claims and administer government rules. Those are meaningful barriers, but not Humana-specific barriers: several national incumbents have them, and beneficiaries have numerous choices.

## Customers, providers, suppliers and channels

Federal government concentration is the dominant customer exposure. Approximately 85% of 9M 2026 premiums were attributable to Medicare and another 8% to Medicaid. All material CMS contracts had been renewed and 2027 offerings approved as of the filing date. [Humana Q3 2026 Form 10-Q, Note 13, “Revenue”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

Florida alone generated approximately $17.8 billion, 14% of 2025 consolidated premiums and services, and contained approximately one million individual MA members. This geographic concentration increases exposure to Florida provider pricing, utilization, regulation and weather-related disruption. [Humana 2025 Form 10-K, Item 1, individual Medicare concentration discussion](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved November 9, 2026 at 15:53 CST.

Humana says membership scale and local share help it negotiate provider discounts. Hospital contracts are commonly multi-year and use per-diem, DRG or discounted-charge arrangements. Physician contracts can use fee schedules or capitation; many automatically renew and permit termination on roughly 90–120 days’ notice. In capitation, Humana remains exposed if a provider cannot perform. [Humana 2025 Form 10-K, Item 1, “Provider Relationships”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved November 9, 2026 at 15:53 CST.

Provider consolidation attacks this purchasing benefit by giving hospital systems and large physician groups greater negotiating leverage. Pharmaceutical prices, rebate rules, formulary requirements and benchmark regulation are additional input risks.

Distribution uses Humana-employed sales personnel, call centers, independent brokers and arrangements such as the Walmart-branded PDP relationship. These channels are not exclusive barriers; competitors use similar brokers and retailers. Broker incentives also create compliance risk, as reflected in pending Department of Justice allegations.

## Management, incentives and capital allocation

James Rechtin became CEO on July 1, 2024 after joining as president and COO in January 2024. Celeste Mellet became CFO in January 2025. George Renaudin has led Insurance since February 2023 and Sanjay Shetty has led CenterWell since April 2023. [Humana 2025 Form 10-K, Item 1, “Executive Officers”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved November 9, 2026 at 15:53 CST.

Management turnover makes the record of the current team shorter than the five-year financial history.

The 2025 annual incentive scorecard weighted pretax income 50%, Star performance 20%, integrated-care delivery 15%, and clinical innovation 15%. The calculated result was 168.6% of target, but the board used negative discretion and paid 112% of target. This aligns pay with earnings and quality measures but also illustrates board discretion over formulaic results. [Humana 2026 proxy, “2025 Annual Incentive Plan”](https://www.sec.gov/Archives/edgar/data/49071/000110465926024393/tm2518709-2_def14a.htm), retrieved November 9, 2026 at 15:53 CST.

### Five-year uses of cash, 2021–25

| Use | Five-year cash amount |
|---|---:|
| Acquisitions | 4,927 |
| Gross capex | 4,604 |
| Share repurchases | 4,716 |
| Dividends | 2,038 |

Amounts are sourced from cash-flow statements and summed in the supporting script.

The largest acquisition was the 2021 purchase of the remaining 60% of Kindred at Home, involving approximately $4.187 billion of net acquisition cash and an $1.129 billion remeasurement gain on the pre-existing stake. Humana sold a 60% interest in the hospice business in 2022, received approximately $2.7 billion including debt repayment, recognized a $237 million gain and retained a minority interest. Subsequent CenterWell impairments and margin compression show that the ultimate return on that acquisition program cannot be inferred from the accounting gain.

In 2026 Humana paid approximately $908 million for MaxHealth and recorded approximately $800 million of goodwill, $71 million of identifiable intangibles and only about $59 million of net tangible assets. The acquisition’s return is not yet established. [Humana Q3 2026 Form 10-Q, Note 2, “Acquisitions and Dispositions”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

Humana repurchased approximately 0.6 million shares for $103 million in 9M 2026, an average $182.13 per share. Approximately $2.7 billion remained under an authorization scheduled to expire February 15, 2027. [Humana Q3 2026 Form 10-Q, Note 11, “Stockholders’ Equity”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

## Governance and ownership

The company has no controlling shareholder and only one outstanding common class. Based on December 31, 2025 filings, Vanguard owned approximately 11.8%, Dodge & Cox 8.5% and BlackRock 7.7%. Directors and executive officers as a group owned approximately 0.20%, including exercisable options. [Humana 2026 proxy, “Security Ownership of Certain Beneficial Owners and Management”](https://www.sec.gov/Archives/edgar/data/49071/000110465926024393/tm2518709-2_def14a.htm), retrieved November 9, 2026 at 15:53 CST.

Humana disclosed no material current director-related transaction outside ordinary-course arrangements reviewed under its related-party policy. PwC has served as auditor since 1968 and issued an unqualified opinion on the 2025 statements and internal control. There were no disclosed auditor disagreements. The long tenure is a governance consideration, but the filing evidence does not establish an audit failure. [Humana 2026 proxy, related-party and auditor sections](https://www.sec.gov/Archives/edgar/data/49071/000110465926024393/tm2518709-2_def14a.htm); [Humana 2025 Form 10-K, PwC reports](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm). Retrieved November 9, 2026 at 15:53 CST.

## Regulation and litigation

### Payment and operating regulation

CMS’s final 2027 MA and Part D Rate Announcement projects an average 2.48% payment-policy increase, approximately $13 billion, or 4.98% including CMS’s estimate of risk-score trend. The underlying components include risk-model and coding-policy effects that differ by plan and population. These are regulator projections, not Humana-specific economics. [CMS, “2027 Medicare Advantage and Part D Rate Announcement,” fact sheet](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement), retrieved November 9, 2026 at 15:53 CST.

CMS reported that 37% of rated contracts, representing 71% of MA-PD enrollees, earned four or more Stars for 2027 ratings. Those ratings generally affect 2028 quality bonuses. Humana’s membership-weighted contract result must be calculated from the CMS contract files rather than inferred from the industry total. [CMS, “2027 Medicare Advantage and Part D Star Ratings,” fact sheet](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings), retrieved November 9, 2026 at 15:53 CST.

Beginning in 2026, CMS prior-authorization rules generally require decisions within 72 hours for expedited requests and seven calendar days for standard requests; payer API requirements follow in 2027. [CMS, “Moving Prior Authorization into the 21st Century”](https://www.cms.gov/newsroom/blog/moving-prior-authorization-21st-century), retrieved November 9, 2026 at 15:53 CST.

For Humana contract H4461 alone—not the entire company—Humana reported 280,178 standard prior-authorization determinations for plan year 2025, of which 93.83% were approved, and 4,881 expedited determinations, of which 90.64% were approved. Among 467 appealed denials, 67.02% were approved on appeal. The high reversal rate is a quality and administration issue worth investigating, but one contract cannot establish a company-wide rate. [Humana, “H4461 Prior Authorization Metrics, Plan Year 2025,” determinations and appeals tables](https://assets.humana.com/is/content/humana/Humana_H4461_Prior_Auth_Metrics_PlanYear2025pdf), retrieved November 9, 2026 at 15:53 CST.

MedPAC estimated that 2023 MA risk scores were approximately 17% higher than comparable fee-for-service scores, with chart reviews and health-risk assessments contributing materially to excess payments. This is a government estimate across the program, not an allegation that all of the difference applies to Humana. [MedPAC March 2026 Report to Congress, MA coding-intensity section](https://www.medpac.gov/wp-content/uploads/2026/03/Mar26_MedPAC_Report_To_Congress_SEC.pdf), retrieved November 9, 2026 at 15:53 CST.

### Material proceedings

Humana disclosed the following unresolved matters:

- Department of Justice information requests concerning Medicare Part C risk adjustment.
- CMS RADV audits covering selected contracts and years. Humana obtained a district-court ruling vacating the relevant final rule in September 2025; the government’s appeal is pending in the Fifth Circuit.
- Securities and derivative actions alleging misstatements involving medical-cost trends, Star ratings and distribution matters.
- Humana’s separate Star-rating litigation, also on appeal after an adverse October 2025 district-court decision.
- A DOJ-intervened False Claims Act case alleging improper non-commission payments to three broker call centers and marketing to people under 65.
- The certified Elliott TCPA class action, proceeding in the Western District of Kentucky.

Humana said the ultimate outcomes could be material or substantial but could not reasonably estimate an amount or range of loss. No liability amount is therefore reported here. [Humana Q3 2026 Form 10-Q, Note 13, “Commitments, Guarantees and Contingencies—Legal Proceedings”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved November 9, 2026 at 15:53 CST.

## Outside views used as leads

Outside evidence did not determine assumptions, outcomes or probabilities.

- Consumer discussion describes denied or delayed authorizations, network confusion and benefit changes. These accounts are anecdotal and subject to selection bias. They led to examination of Humana’s filed prior-authorization metrics rather than being treated as incidence data. Example: [Reddit, “Humana experience” discussion](https://www.reddit.com/r/medicare/comments/1wvkvz2/humana_experience/), retrieved November 9, 2026.
- Employee reviews mention recurring restructuring and job insecurity. The qualitative claims are unverified, although the filing independently confirms repeated severance and value-creation charges. Example: [Glassdoor, Humana employee review, “Frequent Downsizing”](https://www.glassdoor.com/Reviews/Employee-Review-Humana-E340-RVW102808257.htm), retrieved November 9, 2026.
- Trade reporting said management expected to exit plans affecting roughly 600,000 members for 2027. This was reported from management’s earnings discussion but is not quantified in the filed release; actual CMS enrollment files will settle the effect. [Fierce Healthcare, “Humana still on track for 25% Medicare Advantage membership growth this year”](https://www.fiercehealthcare.com/payers/humana-still-track-25-medicare-advantage-membership-growth-year), retrieved November 9, 2026.

# Competitive-advantage classification

## Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Home-health certificates of need, Medicare licenses and existing operating footprint | Regulatory and reimbursement standing | Limits direct entry in certificate-of-need markets and permits access to Medicare reimbursement | Existing state certificates, licenses, accredited operations and a 37-state home-health network; Humana reported $790 million of indefinite-lived certificates and $262 million of licenses at 2025 year-end | Revocation, nonrenewal, repeal of certificate laws, reimbursement change, local substitution, or economics becoming inadequate despite the license | **Structural**, but economic durability is weaker than legal durability; 2023–25 impairments demonstrate erosion |
| TRICARE East T-5 award | Regulatory and reimbursement standing | Administrative fees on approximately 4.6 million beneficiaries while the government bears medical claims risk | An awarded, operating Department of Defense contract and established network/administrative infrastructure | Failure to exercise an annual option, termination, or expiry after the final option period, approximately 2033 | **Time-boxed** |
| Scale-assisted provider purchasing in core MA markets | Cost advantage | Contractual discounts and care coordination can lower medical cost relative to smaller local entrants | 7.2 million MA members, dense local membership and volume that individual providers value | Membership loss, provider consolidation, contract termination, regulatory network requirements, or national rivals matching the economics | **Outcome-dependent**; advantage is mainly versus smaller entrants, not UnitedHealth, CVS or Elevance |
| Installed CenterWell care-delivery and pharmacy ecosystem | Distribution and ecosystem control | Existing access to Humana members and $15.167 billion of 9M 2026 intersegment CenterWell revenue; lower utilization or drug cost is a prospective additional benefit | 399 centers, 1,512 clinicians, 637,900 patients, pharmacy infrastructure, home-health assets and embedded insurer-provider workflows that require time and local investment to reproduce | Member/provider attrition, separation regulation, rival replication, clinical execution failure or mature assets failing to earn their capital cost | **Outcome-dependent**; current installed access is demonstrated, but the claimed claims-cost benefit is not separately proven |

Evidence: [Humana 2025 Form 10-K, CenterWell assets, provider relationships and intangible-assets notes](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Humana Q3 2026 detailed earnings release, CenterWell and membership statistics](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm). Retrieved November 9, 2026 at 15:53 CST.

Evidence against durability is explicit:

- Provider consolidation and short termination provisions attack the scale-cost moat.
- Annual enrollment and changing benefits attack member retention.
- CenterWell’s operating margin fell from 7.63% in 2023 to 5.96% in 2025, and its 9M 2026 income declined despite revenue growth; this attacks the ecosystem’s economic benefit.
- Repeated CenterWell impairments attack the economic value of the regulatory and installed-asset barriers.
- CMS rate, Star, risk-adjustment and utilization changes attack reimbursement economics.
- TRICARE options and contract expiry create a defined end to that contractual position.

## Items that are not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Humana’s 20% national MA share | Result mistaken for cause | Scale is relevant only through the demonstrated provider-contracting mechanism |
| 2026 membership growth | Result mistaken for cause; rapid growth can also worsen mix | Enrollment mix, benefit ratio, working capital and outcome probability |
| Annual CMS contract approval | Regulatory requirement that qualified rivals can obtain | Operating risk |
| Star ratings | Time-varying performance/reimbursement result, not a permanent barrier | Revenue, margin and regulatory risk |
| Long operating history and brand | No measured price premium or preference was established | Possible retention evidence only if later quantified |
| Recurring premiums/member retention | Members can switch annually; no hard contractual lock-in | Outcome probability and acquisition/retention cost |
| Value-based-care expertise and analytics | Capability claim without proof that rivals lack the process or data | Medical-cost and execution assumptions |
| Proposed lower utilization from CenterWell | Product merit or contingent benefit absent matched-cohort cash evidence | Margin and return-on-capital investigation |
| Broad product mix | Cushion/diversification | Earnings volatility and funding risk |
| Consolidated cash, investments and statutory surplus | Cushion; much is regulated insurance capital | Liquidity and funding |
| Insurance investment float | Structural industry feature available to insurer rivals | Funding, not a Humana-specific moat |
| Broker, Walmart and call-center distribution | Support rivals can obtain; no exclusive access established | Customer-acquisition cost and compliance risk |
| BlackRock primary-care joint venture funding | Support rivals can obtain | Funding and future reinvestment |
| Population aging and MA market growth | Market opportunity that attracts rivals | Industry demand |
| Favorable annual CMS rate updates | Regulatory environment, not a barrier | Revenue and margin |
| Patents or proprietary data | No material Humana-specific protected-IP or irreplicable dataset benefit was established | Nowhere unless later evidence identifies one |
| Network effects | No evidence that adding one member intrinsically increases product value for other members | Nowhere |
| Employee culture and management quality | Capability claim; recent turnover and repeated restructuring prevent classification as a barrier | Execution risk |
| Competitor plan exits | Rival weakness/head start | Enrollment opportunity and outcome probability |

# Decisive open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What is the normalized medical-cost level after the 2026 growth cohorts mature? | Insurance benefit ratio was 91.4% in 9M 2026 versus 89.5% a year earlier; full-year guidance is 92.75% ±25 bp. [Humana Q3 2026 detailed release](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm) | Full-year claims completion, prior-period reserve development and benefit ratios by enrollment cohort and product |
| What is Humana’s membership-weighted 2027 Star position and resulting 2028 payment effect? | CMS published contract ratings, but the industry 71% four-Star enrollment statistic is not Humana-specific. Humana’s Star appeal remains pending. [CMS 2027 Stars fact sheet](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings); [Humana Q3 10-Q, legal proceedings](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) | Contract-level CMS ratings joined to current Humana enrollment, plus final appellate disposition |
| How much of rapid 2026 enrollment will remain after 2027 benefit and county exits? | Individual MA grew approximately 25%; outside trade reporting says plans affecting roughly 600,000 members may be exited, but the filed release does not quantify this. | January–March 2027 CMS enrollment files, approved plan-benefit files, retention and cohort claims |
| Does CenterWell earn more than its full acquisition and maintenance capital cost? | Revenue and patients are rising, but margin declined from 2023 and product-level cash returns and claims savings are not disclosed. Potential clinic calls begin in 2028. [2025 10-K, Segment Note](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Q3 2026 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) | Mature-clinic contribution margins, maintenance capex, acquisition-cohort cash flows, matched claims outcomes and JV call payments |
| What is the ultimate RADV, DOJ, securities and broker-litigation exposure? | Proceedings are material but Humana cannot estimate an amount or range. | Final appellate decisions, CMS audit findings, DOJ/court resolutions and recorded accruals |
| How much subsidiary capital is durably distributable? | Statutory capital exceeded stated minimums by about $6.8 billion, but dividends are regulated and the required amount moves with business scale and mix. | Legal-entity RBC ratios, permitted ordinary and extraordinary dividends, stress tests and parent cash requirements |
| Is provider scale still generating a measurable medical-cost advantage? | Humana describes contractual discounts, but national rivals have equal or greater scale and providers continue to consolidate. | Comparable allowed-cost data by market, contract-renewal spreads and risk-adjusted utilization versus peers |
| Are prior-authorization and service issues isolated or systemwide? | One Humana contract reported a 67% approval rate on appealed denials; consumer reports are anecdotal. [Humana H4461 metrics](https://assets.humana.com/is/content/humana/Humana_H4461_Prior_Auth_Metrics_PlanYear2025pdf) | Company-wide contract metrics, CMS complaint data, appeal outcomes, disenrollment reasons and Star customer-service measures |
| What return will the MaxHealth acquisition produce? | $908 million cash consideration produced about $800 million of goodwill and $71 million of intangibles. [Humana Q3 2026 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) | Acquired-patient retention, clinic contribution, integration cost, capex and incremental claims savings |
| Are recurring restructuring charges temporary or part of the cost base? | Value-creation charges occurred in four consecutive years, alongside separate impairments and employee-review reports of repeated downsizing. | Completion dates, gross versus net savings, subsequent operating-cost ratios and headcount without further programs |