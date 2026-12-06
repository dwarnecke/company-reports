# ServiceNow (NOW) — model stage

**Valuation date:** 2026-10-29. **Information cut-off:** 2026-10-29 19:44 CDT.  
**Forecast timing:** P1 is 2026-10-30 through 2027-10-29; P10 ends 2036-10-29. Cash is received or funded at each period end.  
**Units:** USD millions except per-share amounts. **[S]** sourced fact, **[D]** reproduced derivation, **[J]** judgment. Percentages displayed below are rounded; `model.ps1` calculates with PowerShell `[decimal]` values and repeated-multiplication discount factors.

## Findings

All five weigh-stage outcomes and probabilities survive model-specific research unchanged. Representative per-share values are **O1 $110.86, O2 $70.91, O3 $19.69, O4 $13.42, and O5 $0.00 [D]**. The probability-weighted scenario value is **$71.44 [D]**. It is a scenario value, not a statistical expectation or a reverse DCF.

The valuation is most sensitive to whether AI creates an execution/distribution layer rather than merely preserving the installed workflow estate. O1 reaches the partition's AI-standard gate in P5 and produces a 22.0% P10 owner-cash margin. O2 never passes that gate and reaches 17.3%. O3 satisfies competitive displacement and ends at 6.2%; O4 satisfies the integration-fracture gate in P2 and ends at 5.9%. O5 resets capital in P2, has a **$(2.46) unfloored** value per share, and is reported at the required zero equity floor.

No market quote, target price, consensus estimate, analyst forecast, or desired value entered any assumption. Outside commentary only named issues already investigated in the weigh stage.

## Primary evidence

Sources were read directly; retrieval was 2026-10-29 between 18:53 and 19:44 CDT.

- **[M1] SEC / ServiceNow, Inc., Form 10-Q for quarter ended 2026-09-30, filed 2026-10-28, accession 0001373715-26-000096.** [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). Locators: statements pp. 1–6; business combinations pp. 11–14; RPO p. 17; debt pp. 18–20; MD&A pp. 30–44; risk factors p. 47. This is the latest filing and supersedes the Q2 research baseline.
- **[M2] ServiceNow Investor Relations, “ServiceNow Reports Third Quarter 2026 Financial Results,” 2026-10-28.** [Release](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx). Locators: Q3 results; Q4/FY2026 guidance; statements of operations, balance sheets and cash flows; GAAP/non-GAAP reconciliations. It supplies the latest quarter, $29.7bn RPO, 98% renewal context, Q4 subscription guidance, FY capex/CFO guidance and the $1.7bn 2026 AI-ACV target.
- **[M3] SEC / ServiceNow, Inc., Form 10-K for FY ended 2025-12-31, filed 2026-01-29, accession 0001373715-26-000007.** [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm). Locators: business/competition pp. 12–18 and 23–35; MD&A pp. 48–60; statements pp. 70–73; revenue and deferred commissions pp. 74–76; investments pp. 82–84; acquisitions pp. 87–90; taxes pp. 97–99; segment note pp. 101–102.
- **[M4] SEC / ServiceNow, Inc., Form 10-K for FY ended 2023-12-31, filed 2024-01-25, accession 0001373715-24-000030.** [Filing](https://www.sec.gov/Archives/edgar/data/1373715/000137371524000030/now-20231231.htm). Locators: statements pp. 53–56 and cash-flow notes. It supplies the 2021–2022 comparative history.
- **[M5] SEC / ServiceNow, “ServiceNow Reports Second Quarter 2026 Financial Results,” Exhibit 99.1 to Form 8-K, filed 2026-07-22, accession 0001373715-26-000072.** [Exhibit](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000072/erq2fy26.htm). Locator p. 2, “Financial Analyst Day”: $30bn-plus subscription revenue, 30% of ACV from AI, Rule of 60+ by 2030, and SBC below 10% of revenue by 2029.
- **[M6] ServiceNow, “Financial Analyst Day 2026,” 2026-05-04.** [Presentation](https://s205.q4cdn.com/916135447/files/doc_presentation/2026/ServiceNow-FAD-2026.pdf). Locators: p. 9 long-term targets; security/CRM/data runway p. 109; acquisition integration and packaging sections. Its non-GAAP FCF excludes items that policy owner cash retains.
- **[M7] ServiceNow, “ServiceNow and OpenAI accelerate enterprise AI,” 2026-10-28.** [Announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-and-OpenAI-accelerate-enterprise-AI-from-models-and-operations-to-cybersecurity-and-agentic-development/default.aspx). Locators: ChatGPT plugin, Action Fabric, availability, and forward-looking statements. This supports O1's observable third-party-action variable but not its assumed magnitude.
- **[M8] Salesforce, “Salesforce Targets the ITSM Status Quo,” 2026-02-26.** [Announcement](https://www.salesforce.com/news/press-releases/2026/02/26/agentforce-it-service-selected-for-itsm/); **Atlassian, “Transforming Service Management for the AI Era,” 2026-10-07.** [Announcement](https://www.atlassian.com/blog/company-news/team26-europe-service-collection); **Microsoft, “Agent Registry consolidation into Microsoft Agent 365,” March 2026.** [Announcement](https://learn.microsoft.com/en-us/azure/active-directory/fundamentals/whats-new-sovereign-clouds). Locators: named replacements/selection count; Service Collection and AI control; Agent 365 unified registry/control plane. These establish O3's displacement mechanism, not a forecast magnitude.

## Common baseline and calculation policy

### Updated TTM and history

The TTM baseline is FY2025 + 9M2026 − 9M2025. [M1 pp. 2–6; M3 pp. 70–73]

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 13,278 | 11,863 | 9,710 | **15,431 [D]** |
| Subscription revenue | 12,883 | 11,536 | 9,417 | **15,002 [D]** |
| Net income attributable to common | 1,748 | 1,044 | 1,347 | **1,445 [D]** |
| D&A | 738 | 1,055 | 526 | **1,267 [D]** |
| Capex | 868 | 346 | 630 | **584 [D]** |
| Operating working-capital investment | (787) | 665 | 335 | **(457) [D]** |
| Net deferred-commission investment | 137 | 70 | 8 | **199 [D]** |
| SBC expense | 1,955 | 1,829 | 1,461 | **2,323 [D]** |

| Ratio | 2021 | 2022 | 2023 | 2024 | 2025 | TTM Sep. 2026 |
|---|---:|---:|---:|---:|---:|---:|
| Gross margin | 77.1% | 78.3% | 78.6% | 79.2% | 77.5% | 73.1% |
| GAAP operating margin | 4.4% | 4.9% | 8.5% | 12.4% | 13.7% | 9.7% |
| Net margin | 3.9% | 4.5% | 19.3%* | 13.0% | 13.2% | 9.4% |
| D&A / revenue | 8.0% | 6.0% | 6.3% | 5.1% | 5.6% | 8.2% |
| Capex / revenue | 6.6% | 7.6% | 7.7% | 7.8% | 6.5% | 3.8% |
| WC investment / revenue | (10.6)% | (10.2)% | (6.9)% | (5.9)% | (5.9)% | (3.0)% |
| Deferred-commission investment / revenue | 4.6% | 2.9% | 2.9% | 1.5% | 1.0% | 1.3% |
| SBC / revenue | 19.2% | 19.3% | 17.9% | 15.9% | 14.7% | 15.1% |

*2023 net income contains a material valuation-allowance release; it is not used as a normalized margin. [M3 Note 17]

Policy owner cash before business-combination purchases is `1,445 + 1,267 − 584 − (−457) − 199 = 2,386`, or **15.46% [D]**. TTM acquisition cash was $10,036, making acquisition-inclusive owner cash $(7,650). Future schedules assume no new major acquisition; any such purchase must be deducted when paid. This assumption is material because the company used acquisitions to accelerate its roadmap, although no filing says further deals are required. SBC stays in net income and is never added back.

### Starting operating balance sheet, security and financing

At 2026-09-30, analytical operating WC excluding commissions is `2,222 AR + 1,042 prepaid + 457 other assets − 231 AP − 1,760 accrued − 7,733 deferred revenue − 595 other liabilities = (6,598)`. Deferred commissions are $1,764. Long-lived operating assets are `2,145 PP&E + 779 ROU assets + 3,594 intangibles + 10,012 goodwill = 16,530`. Adding $1,500 minimum operating cash gives **$13,196 starting invested capital [D]**. [M1 balance sheet; M2 balance-sheet table]

Separately valued excess assets are `2,393 cash + 2,214 current securities + 2,354 long-term securities − 1,500 operating cash + 2,050 strategic investments = 7,511 [D]`. Strategic investments enter at carrying value, not guaranteed realization value. Their income and all excess-cash interest are removed from forecast earnings. Debt principal is held at $7,600 with zero net borrowing and sustainable refinancing. Because policy owner cash begins with net income **after interest**, debt is counted once through forecast interest; subtracting principal again would double count the debt claim. Principal repayment and issuance are therefore absent from cash flows. [M1 Note 11; M2 balance sheet]

Interest expense rises from $315 in P1 to $410 in P10 as low-coupon maturities refinance; no outcome uses borrowing to fund operations. Operating shortfalls in O4/O5 are owner funding at `r`, with no share issuance. The diluted count is **1,050 million**, held constant with no buyback accretion. It is the latest Q4 company guidance and is close to Q3's 1,043 million diluted weighted average. [M2 Q4 guidance and statements of operations]

The common-equity hurdle is the research-stage **r = 4.98% Treasury + 4.20% implied ERP = 9.18%**. Discount factors are built by repeated multiplication. All terminal values use `TV10 = owner cash10 × (1+g) / (r−g)`.

### Assumption register

| Assumption | Definition / units | Values and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Revenue components | One reportable segment; subscription plus professional services, USDm | Each outcome's component schedule below | Company reports one segment and the two revenue lines. [M1; M3 segment note] | Product-group revenue and organic acquisition growth are not disclosed. |
| O1 subscription growth | Annual growth P1–P10 | 21.5%, 18%, 16%, 13.5%, 11%, 9%, 8%, 7%, 6%, 5% | Current 20.5% CC growth, AI metrics, $30bn/30% targets and partner interfaces. [M2, M5–M7] | AI base, third-party usage and organic bridge undisclosed. |
| O2 subscription growth | Annual growth P1–P10 | 19.9%, 14%, 12%, 10%, 8%, 7%, 6%, 5%, 4.5%, 4% | 98% renewal, RPO and installed switching costs. [M1–M3] | Shorter federal contracts and cRPO deceleration. |
| O3 subscription growth | Annual growth P1–P10 | 8.7%, 7%, 5%, 3%, 1%, 0%, (1)%, (1.5)%, (1)%, 0% | Present overlapping competitor/control products. [M3, M8] | Displacement timing and consumption offset. |
| O4 subscription growth | Annual growth P1–P10 | (0.3)%, (5)%, (2)%, 1%, 2%, 3%, 3%, 2%, 1.5%, 1% | Acquisition scale, implementation risk and current margin pressure. [M1–M3] | Exact fracture is not presently observed; this is the outcome's representative path. |
| Gross and operating margins | GAAP; SBC and acquisition amortization retained | O1 op margin 12.5%→31.5%; O2 12.0%→25.5%; O3 10.0%→11.0%; O4 (5.0)%→11.0% | Five-year/TTM history; Q4 GAAP 12% guide; acquired amortization and severance. [M1–M3] | Integration, pricing and inference cost. |
| SBC | Expense / revenue, already in GAAP income | O1 14.0%→6.8%; O2 14.0%→8.3%; O3 14.5%→10.0%; O4 15.0%→11.0% | 15.1% TTM; management commitment below 10% by 2029. [M1, M5] | O1 meets the target; others may not. No addback. |
| D&A | D&A / revenue | O1/O2/O3 7.5% P1 fading to 3.3%/3.5%/4.0%; O4 8.5%→4.0% | 5.1%–8.2% history; acquired intangibles lift TTM. [M1, M3–M4] | Purchase-accounting lives and future impairment. |
| Capex | Capex / revenue | O1 3.5%→4.5%; O2 3.5%→4.5%; O3 3.0%→3.8%; O4 2.5%→4.3% | 6.5%–7.8% FY history; TTM 3.8%; FY2026 guide 3%. [M2–M4] | Hyperscaler use can lower capex but raise gross cost. |
| WC investment | Cash investment = factor × annual revenue change | O1 (12)%; O2 (10)%; O3/O4 (5)% | Annual advance billing produced releases equal to 5.9%–10.6% of revenue historically; TTM release 3.0%. [M1, M3–M4] | Slower growth reverses part of the funding benefit. |
| Commission investment | New deferred commissions less amortization / revenue | O1 1.1%→1.5%; O2 1.1%→1.3%; O3 1.1%→1.0%; O4 1.0%→0.6% | 4.6% in 2021, 1.0% in 2025, 1.3% TTM; five-year initial/expansion amortization period. [M1; M3 pp. 74–76] | Sales mix and contract length. |
| Tax | Tax / positive pretax income | 22% P1, 21% thereafter; no benefit recognized on O4/O5 losses | U.S. statutory 21%; FY2025 22.7%; Q3 25.1%; management non-GAAP rate 21%. [M2; M3 Note 17] | Geographic mix and law. |
| Operating cash | Minimum cash retained inside operations | $1,500 in every period and outcome | Research judgment anchored to historical absolute cash balances and the negative-WC subscription model. [M1, M3] | It falls as a percentage of revenue in O1/O2; a required scaled cash reserve would reduce value by the discounted build. |
| Terminal g | Perpetual nominal owner-cash growth | O1 3.0%; O2 2.5%; O3/O4 1.0%; O5 none | Growth fades to within 0–2 points of g by P10. | Judgment; O3/O4 receive no terminal excess return. |
| Third-party-action materiality | Share of metered actions initiated by non-ServiceNow agents | O1 gate threshold 20% [J] | Weigh rule requires a material recurring share; filings give no percentage. [M7] | Explicit modeling convention, not a company target. |

## Period 1 construction and deviations

Only cash after 2026-10-29 is valued. The Q4 2026 guidance reference is subscription midpoint $4,250 plus Q3 services $118, or $4,368 quarterly / $17,472 annualized. The future portion of that quarter is 63/92 days. October 1–29 cash after the latest balance-sheet date is neither treated as a future receipt nor estimated into excess assets; retaining the September 30 excess-asset balance is a conservative disclosed limitation, avoiding a seasonality-heavy invented cash estimate.

Revenue builds are: O1 `2,991 remaining Q4 + 4,545 Q1 + 4,730 Q2 + 4,920 Q3 + 1,574 of Q4 2027 = 18,760`; O2 `2,991 + 4,490 + 4,630 + 4,840 + 1,549 = 18,500`; O3 `2,991 + 4,400 + 4,430 + 4,540 + 1,439 = 16,800`; O4 `2,800 + 3,900 + 3,800 + 3,700 + 1,200 = 15,400`; O5 `2,500 + 3,500 + 3,200 + 3,100 + 1,100 = 13,400`. The last term is 29/92 of forecast Q4 2027.

#### O1 period 1

| Line | O1 forecast | Company guidance | Q3 annualized run rate excluding one-offs | P1 target / signed evidence |
|---|---:|---:|---:|---|
| Revenue | 18,760 | 17,472 Q4 annualized reference | 16,424 | $1.7bn 2026 AI ACV target; $29.7bn RPO, not period revenue |
| GAAP operating margin | 12.5% | 12.0% Q4 | 12.5% = 9.5% reported + 1% combination + 2% severance | None |
| Capex | 657 / 3.5% | 3.0% FY2026 | 364 / 2.2% | None |
| D&A | 1,407 / 7.5% | Not guided | 1,560 / 9.5% | None |
| Tax | 447 / 22.0% | Not guided | 25.1% effective | 21% management non-GAAP rate, not GAAP guidance |

#### O2 period 1

| Line | O2 forecast | Company guidance | Q3 annualized run rate excluding one-offs | P1 target / signed evidence |
|---|---:|---:|---:|---|
| Revenue | 18,500 | 17,472 Q4 annualized reference | 16,424 | $29.7bn RPO, not period revenue |
| GAAP operating margin | 12.0% | 12.0% Q4 | 12.5% adjusted | None |
| Capex | 647 / 3.5% | 3.0% FY2026 | 364 / 2.2% | None |
| D&A | 1,387 / 7.5% | Not guided | 1,560 / 9.5% | None |
| Tax | 419 / 22.0% | Not guided | 25.1% effective | 21% management non-GAAP rate |

#### O3 period 1

| Line | O3 forecast | Company guidance | Q3 annualized run rate excluding one-offs | P1 target / signed evidence |
|---|---:|---:|---:|---|
| Revenue | 16,800 | 17,472 Q4 annualized reference | 16,424 | None specific to displacement |
| GAAP operating margin | 10.0% | 12.0% Q4 | 12.5% adjusted | None |
| Capex | 504 / 3.0% | 3.0% FY2026 | 364 / 2.2% | None |
| D&A | 1,260 / 7.5% | Not guided | 1,560 / 9.5% | None |
| Tax | 300 / 22.0% | Not guided | 25.1% effective | 21% management non-GAAP rate |

#### O4 period 1

| Line | O4 forecast | Company guidance | Q3 annualized run rate excluding one-offs | P1 target / signed evidence |
|---|---:|---:|---:|---|
| Revenue | 15,400 | 17,472 Q4 annualized reference | 16,424 | None; fracture overrides guidance |
| GAAP operating margin | (5.0)% | 12.0% Q4 | 12.5% adjusted | None |
| Capex | 385 / 2.5% | 3.0% FY2026 | 364 / 2.2% | None |
| D&A | 1,309 / 8.5% | Not guided | 1,560 / 9.5% | None |
| Tax | 0 / 0% benefit | Not guided | 25.1% effective | Loss benefit not recognized |

#### O5 period 1

| Line | O5 forecast | Company guidance | Q3 annualized run rate excluding one-offs | P1 target / signed evidence |
|---|---:|---:|---:|---|
| Revenue | 13,400 | 17,472 Q4 annualized reference | 16,424 | None; capital shock overrides guidance |
| GAAP operating margin | (10.0)% | 12.0% Q4 | 12.5% adjusted | None |
| Capex | 268 / 2.0% | 3.0% FY2026 | 364 / 2.2% | None |
| D&A | 1,206 / 9.0% | Not guided | 1,560 / 9.5% | None |
| Tax | 0 / 0% benefit | Not guided | 25.1% effective | Loss benefit not recognized |

O1/O2 revenue is more than 2% above the Q4 annualized guide and more than 10% above Q3's run rate because P1 contains ten months of 2027 growth after the guided quarter. O4 is 11.9% and O5 23.3% below the Q4 annualized reference because their defining fracture/reset begins inside P1. O1/O2 capex rises above Q3's 2.2% run rate toward the 3.0% FY guide and longer history; D&A falls more than 10% from Q3's acquisition-amortization-heavy run rate as finite-lived amortization decays. The 22% normalized tax rate is about 12% below Q3's effective rate but near FY2025 and the 21% statutory/management rate. O3/O4/O5 margin deviations are the economic mechanism of those outcomes, not unexplained uniform haircuts.

## O1 — AI execution standard (probability 0.30)

The modeled driver is recurring third-party execution through ServiceNow, not merely AI product sales. O1 reaches $30bn subscription revenue and all other standard tests in P5. The outcome's 34.0% terminal implied return on new capital exceeds `r`; it is supported only inside O1 by the research-stage structural installed-workflow switching costs plus demonstrated cross-vendor distribution/ecosystem control. The 61.5% P9→P10 balance-sheet incremental return includes the last margin fade and is not perpetuated.

### Income schedule

| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | Operating expenses | Operating income | SBC/revenue | Interest | Pretax income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 18,220 | 540 | 18,760 | 21.5% | 13,507 | 11,162 | 2,345 | 14.0% | 315 | 2,030 | 447 | 1,583 |
| 2 | 2028-10-29 | 21,500 | 605 | 22,104 | 18.0% | 16,247 | 12,268 | 3,979 | 12.5% | 320 | 3,659 | 768 | 2,890 |
| 3 | 2029-10-29 | 24,939 | 665 | 25,605 | 16.0% | 19,204 | 13,314 | 5,889 | 11.0% | 330 | 5,559 | 1,167 | 4,392 |
| 4 | 2030-10-29 | 28,306 | 718 | 29,025 | 13.5% | 22,059 | 14,222 | 7,837 | 9.5% | 370 | 7,467 | 1,568 | 5,899 |
| 5 | 2031-10-29 | 31,420 | 762 | 32,182 | 11.0% | 24,780 | 15,447 | 9,333 | 8.5% | 380 | 8,953 | 1,880 | 7,073 |
| 6 | 2032-10-29 | 34,248 | 792 | 35,040 | 9.0% | 27,156 | 16,644 | 10,512 | 8.0% | 385 | 10,127 | 2,127 | 8,000 |
| 7 | 2033-10-29 | 36,988 | 816 | 37,803 | 8.0% | 29,487 | 17,957 | 11,530 | 7.5% | 390 | 11,140 | 2,339 | 8,801 |
| 8 | 2034-10-29 | 39,577 | 832 | 40,409 | 7.0% | 31,600 | 19,073 | 12,527 | 7.2% | 400 | 12,127 | 2,547 | 9,580 |
| 9 | 2035-10-29 | 41,951 | 849 | 42,800 | 6.0% | 33,598 | 20,202 | 13,396 | 7.0% | 405 | 12,991 | 2,728 | 10,263 |
| 10 | 2036-10-29 | 44,049 | 866 | 44,915 | 5.0% | 35,393 | 21,245 | 14,148 | 6.8% | 410 | 13,738 | 2,885 | 10,853 |

### Owner cash and operating balance sheet

| P | Net income | + D&A | − Capex | − WC investment | − Commission investment | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,583 | 1,407 | 657 | (399) | 206 | 2,527 | 13.5% | 1.0918 | 2,314 |
| 2 | 2,890 | 1,503 | 796 | (401) | 243 | 3,756 | 17.0% | 1.1920 | 3,151 |
| 3 | 4,392 | 1,485 | 947 | (420) | 307 | 5,042 | 19.7% | 1.3015 | 3,874 |
| 4 | 5,899 | 1,451 | 1,103 | (410) | 377 | 6,280 | 21.6% | 1.4209 | 4,420 |
| 5 | 7,073 | 1,416 | 1,255 | (379) | 451 | 7,162 | 22.3% | 1.5514 | 4,616 |
| 6 | 8,000 | 1,402 | 1,402 | (343) | 526 | 7,818 | 22.3% | 1.6938 | 4,616 |
| 7 | 8,801 | 1,399 | 1,588 | (332) | 567 | 8,376 | 22.2% | 1.8493 | 4,529 |
| 8 | 9,580 | 1,414 | 1,738 | (313) | 606 | 8,963 | 22.2% | 2.0190 | 4,439 |
| 9 | 10,263 | 1,455 | 1,883 | (287) | 642 | 9,480 | 22.1% | 2.2044 | 4,301 |
| 10 | 10,853 | 1,482 | 2,021 | (254) | 674 | 9,894 | 22.0% | 2.4067 | 4,111 |

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Owner distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,997) | 1,970 | 15,780 | 1,500 | 12,252 | 7,600 | 2,527 |
| 2 | (7,399) | 2,214 | 15,072 | 1,500 | 11,387 | 7,600 | 3,756 |
| 3 | (7,819) | 2,521 | 14,535 | 1,500 | 10,736 | 7,600 | 5,042 |
| 4 | (8,229) | 2,898 | 14,186 | 1,500 | 10,355 | 7,600 | 6,280 |
| 5 | (8,608) | 3,349 | 14,025 | 1,500 | 10,266 | 7,600 | 7,162 |
| 6 | (8,951) | 3,874 | 14,025 | 1,500 | 10,449 | 7,600 | 7,818 |
| 7 | (9,283) | 4,441 | 14,214 | 1,500 | 10,873 | 7,600 | 8,376 |
| 8 | (9,595) | 5,047 | 14,538 | 1,500 | 11,490 | 7,600 | 8,963 |
| 9 | (9,882) | 5,689 | 14,966 | 1,500 | 12,273 | 7,600 | 9,480 |
| 10 | (10,136) | 6,363 | 15,505 | 1,500 | 13,232 | 7,600 | 9,894 |

### Partition tests

Flags are `observed/pass`. O1 requires by P5 AI ≥30% ACV, subscription ≥$30bn, third-party actions ≥20% [J materiality convention], renewal ≥97%, and owner-cash margin ≥18% at P4 and P5. Earlier capital, fracture, and displacement gates must fail.

| P | Capital | Fracture | Displacement | Adj. sub growth | AI ACV | Third-party actions | Subscription | Renewal | Owner-cash margin | Assigned gate |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | 21.5% | 12% | 3% | 18,220 | 98% | 13.5% | 0 |
| 2 | 0/0 | 0/0 | 0/0 | 18.0% | 18% | 8% | 21,500 | 98% | 17.0% | 0 |
| 3 | 0/0 | 0/0 | 0/0 | 16.0% | 24% | 14% | 24,939 | 98% | 19.7% | 0 |
| 4 | 0/0 | 0/0 | 0/0 | 13.5% | 28% | 20% | 28,306 | 98% | 21.6% | 0 |
| 5 | 0/0 | 0/0 | 0/0 | 11.0% | 32% | 27% | 31,420 | 97.5% | 22.3% | **O1/1** |
| 6 | 0/0 | 0/0 | 0/0 | 9.0% | 35% | 32% | 34,248 | 97.5% | 22.3% | O1/1 |
| 7 | 0/0 | 0/0 | 0/0 | 8.0% | 38% | 36% | 36,988 | 97.5% | 22.2% | O1/1 |
| 8 | 0/0 | 0/0 | 0/0 | 7.0% | 40% | 40% | 39,577 | 97.5% | 22.2% | O1/1 |
| 9 | 0/0 | 0/0 | 0/0 | 6.0% | 42% | 43% | 41,951 | 97% | 22.1% | O1/1 |
| 10 | 0/0 | 0/0 | 0/0 | 5.0% | 44% | 45% | 44,049 | 97% | 22.0% | O1/1 |

### Terminal and value

| Explicit PV | g | P10 owner cash | TV at P10 | PV TV | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5 ratios held P6–P10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 40,372 | 3.0% | 9,894 | 164,903 | 68,517 | 7,511 | 116,399 | **$110.86** | $133.09 | $94.89 | $110.18 |

P10 revenue is $44,915, net margin 24.2%, D&A $1,482, capex $2,021, WC release $254 and commission reinvestment $674. Net reinvestment is $959 / 8.8% of net income; `3.0% / 8.8% = 34.0%` implied return on new capital versus `r=9.18%`. The P5-ratio sensitivity holds P5 operating, D&A, capex and commission ratios through P10 while retaining the revenue fade and 3% terminal g.

## O2 — Workflow compounder (probability 0.49)

O2 retains the structural customized-workflow switching-cost moat but never meets the O1 cross-vendor action gate by P5. Its 25.1% terminal implied return exceeds `r` only on that structural switching-cost evidence; no separate AI ecosystem moat is assumed.

### Income schedule

| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | Operating expenses | Operating income | SBC/revenue | Interest | Pretax income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 17,980 | 520 | 18,500 | 19.9% | 13,227 | 11,007 | 2,220 | 14.0% | 315 | 1,905 | 419 | 1,486 |
| 2 | 2028-10-29 | 20,497 | 572 | 21,069 | 14.0% | 15,275 | 12,115 | 3,160 | 13.0% | 320 | 2,840 | 596 | 2,244 |
| 3 | 2029-10-29 | 22,957 | 618 | 23,574 | 12.0% | 17,327 | 13,202 | 4,126 | 12.0% | 330 | 3,796 | 797 | 2,998 |
| 4 | 2030-10-29 | 25,252 | 655 | 25,907 | 10.0% | 19,223 | 14,171 | 5,052 | 11.0% | 370 | 4,682 | 983 | 3,699 |
| 5 | 2031-10-29 | 27,273 | 688 | 27,960 | 8.0% | 20,914 | 14,903 | 6,011 | 10.0% | 380 | 5,631 | 1,183 | 4,449 |
| 6 | 2032-10-29 | 29,182 | 715 | 29,897 | 7.0% | 22,482 | 15,606 | 6,876 | 9.5% | 385 | 6,491 | 1,363 | 5,128 |
| 7 | 2033-10-29 | 30,933 | 737 | 31,669 | 6.0% | 23,910 | 16,310 | 7,601 | 9.0% | 390 | 7,211 | 1,514 | 5,696 |
| 8 | 2034-10-29 | 32,479 | 751 | 33,230 | 5.0% | 25,155 | 17,014 | 8,141 | 8.7% | 400 | 7,741 | 1,626 | 6,116 |
| 9 | 2035-10-29 | 33,941 | 766 | 34,707 | 4.5% | 26,343 | 17,666 | 8,677 | 8.5% | 405 | 8,272 | 1,737 | 6,535 |
| 10 | 2036-10-29 | 35,298 | 782 | 36,080 | 4.0% | 27,421 | 18,220 | 9,200 | 8.3% | 410 | 8,790 | 1,846 | 6,944 |

### Owner cash and operating balance sheet

| P | Net income | + D&A | − Capex | − WC investment | − Commission investment | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,486 | 1,387 | 647 | (307) | 203 | 2,329 | 12.6% | 1.0918 | 2,133 |
| 2 | 2,244 | 1,433 | 758 | (257) | 232 | 2,943 | 14.0% | 1.1920 | 2,469 |
| 3 | 2,998 | 1,414 | 872 | (251) | 271 | 3,520 | 14.9% | 1.3015 | 2,705 |
| 4 | 3,699 | 1,373 | 984 | (233) | 311 | 4,010 | 15.5% | 1.4209 | 2,822 |
| 5 | 4,449 | 1,314 | 1,090 | (205) | 350 | 4,528 | 16.2% | 1.5514 | 2,919 |
| 6 | 5,128 | 1,286 | 1,196 | (194) | 389 | 5,023 | 16.8% | 1.6938 | 2,965 |
| 7 | 5,696 | 1,267 | 1,298 | (177) | 412 | 5,430 | 17.1% | 1.8493 | 2,936 |
| 8 | 6,116 | 1,263 | 1,396 | (156) | 432 | 5,707 | 17.2% | 2.0190 | 2,827 |
| 9 | 6,535 | 1,249 | 1,492 | (148) | 451 | 5,988 | 17.3% | 2.2044 | 2,716 |
| 10 | 6,944 | 1,263 | 1,624 | (137) | 469 | 6,252 | 17.3% | 2.4067 | 2,598 |

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Owner distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,905) | 1,967 | 15,790 | 1,500 | 12,353 | 7,600 | 2,329 |
| 2 | (7,162) | 2,199 | 15,116 | 1,500 | 11,653 | 7,600 | 2,943 |
| 3 | (7,412) | 2,470 | 14,574 | 1,500 | 11,132 | 7,600 | 3,520 |
| 4 | (7,646) | 2,781 | 14,185 | 1,500 | 10,821 | 7,600 | 4,010 |
| 5 | (7,851) | 3,131 | 13,961 | 1,500 | 10,741 | 7,600 | 4,528 |
| 6 | (8,045) | 3,519 | 13,872 | 1,500 | 10,846 | 7,600 | 5,023 |
| 7 | (8,222) | 3,931 | 13,903 | 1,500 | 11,113 | 7,600 | 5,430 |
| 8 | (8,378) | 4,363 | 14,036 | 1,500 | 11,521 | 7,600 | 5,707 |
| 9 | (8,526) | 4,814 | 14,279 | 1,500 | 12,068 | 7,600 | 5,988 |
| 10 | (8,663) | 5,283 | 14,640 | 1,500 | 12,760 | 7,600 | 6,252 |

### Partition tests

| P | Capital | Fracture | Displacement | Adj. sub growth | AI ACV | Third-party actions | Subscription | Renewal | Owner-cash margin | Assigned gate |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | 19.9% | 10% | 1% | 17,980 | 98% | 12.6% | 0 |
| 2 | 0/0 | 0/0 | 0/0 | 14.0% | 15% | 2% | 20,497 | 98% | 14.0% | 0 |
| 3 | 0/0 | 0/0 | 0/0 | 12.0% | 20% | 4% | 22,957 | 97.5% | 14.9% | 0 |
| 4 | 0/0 | 0/0 | 0/0 | 10.0% | 24% | 6% | 25,252 | 97.5% | 15.5% | 0 |
| 5 | 0/0 | 0/0 | 0/0 | 8.0% | 27% | 8% | 27,273 | 97.5% | 16.2% | O1=0 |
| 6 | 0/0 | 0/0 | 0/0 | 7.0% | 29% | 10% | 29,182 | 97% | 16.8% | 0 |
| 7 | 0/0 | 0/0 | 0/0 | 6.0% | 30% | 12% | 30,933 | 97% | 17.1% | 0 |
| 8 | 0/0 | 0/0 | 0/0 | 5.0% | 31% | 13% | 32,479 | 96.5% | 17.2% | 0 |
| 9 | 0/0 | 0/0 | 0/0 | 4.5% | 32% | 14% | 33,941 | 96.5% | 17.3% | 0 |
| 10 | 0/0 | 0/0 | 0/0 | 4.0% | 33% | 15% | 35,298 | 96% | 17.3% | **O2 residual/1** |

O2 does not accidentally satisfy O1: subscription and owner cash miss the P5 gates and modeled third-party actions remain below materiality. No displacement or fracture gate passes.

### Terminal and value

| Explicit PV | g | P10 owner cash | TV at P10 | PV TV | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5 ratios held P6–P10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 27,091 | 2.5% | 6,252 | 95,931 | 39,859 | 7,511 | 74,461 | **$70.91** | $83.28 | $61.81 | $67.23 |

P10 revenue is $36,080, net margin 19.2%, D&A $1,263, capex $1,624, WC release $137 and commission reinvestment $469. Net reinvestment is $693 / 10.0% of net income; `2.5% / 10.0% = 25.1%` RONIC versus `r=9.18%`. The P9→P10 balance-sheet incremental return is 59.2%, including final margin expansion; terminal value uses 25.1%, not that transitory figure.

## O3 — Open-agent squeeze (probability 0.12)

External AI/IT-service vendors own the control or user layer and the subscription path meets the weigh rule's persistent displacement test. The terminal 8.7% return is deliberately below `r`: no structural moat is allowed after switching costs erode.

### Income schedule

| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | Operating expenses | Operating income | SBC/revenue | Interest | Pretax income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 16,300 | 500 | 16,800 | 8.7% | 11,760 | 10,080 | 1,680 | 14.5% | 315 | 1,365 | 300 | 1,065 |
| 2 | 2028-10-29 | 17,441 | 525 | 17,966 | 7.0% | 12,396 | 10,959 | 1,437 | 14.0% | 320 | 1,117 | 235 | 883 |
| 3 | 2029-10-29 | 18,313 | 541 | 18,853 | 5.0% | 12,820 | 11,689 | 1,131 | 13.5% | 330 | 801 | 168 | 633 |
| 4 | 2030-10-29 | 18,862 | 541 | 19,403 | 3.0% | 13,000 | 12,030 | 970 | 13.0% | 370 | 600 | 126 | 474 |
| 5 | 2031-10-29 | 19,051 | 530 | 19,581 | 1.0% | 13,217 | 12,042 | 1,175 | 12.5% | 380 | 795 | 167 | 628 |
| 6 | 2032-10-29 | 19,051 | 514 | 19,565 | 0.0% | 13,304 | 11,934 | 1,370 | 12.0% | 385 | 985 | 207 | 778 |
| 7 | 2033-10-29 | 18,860 | 499 | 19,359 | (1.0)% | 13,261 | 11,712 | 1,549 | 11.5% | 390 | 1,159 | 243 | 915 |
| 8 | 2034-10-29 | 18,577 | 489 | 19,066 | (1.5)% | 13,155 | 11,440 | 1,716 | 11.0% | 400 | 1,316 | 276 | 1,040 |
| 9 | 2035-10-29 | 18,392 | 484 | 18,875 | (1.0)% | 13,118 | 11,231 | 1,888 | 10.5% | 405 | 1,483 | 311 | 1,171 |
| 10 | 2036-10-29 | 18,392 | 484 | 18,875 | 0.0% | 13,213 | 11,136 | 2,076 | 10.0% | 410 | 1,666 | 350 | 1,316 |

### Owner cash and operating balance sheet

| P | Net income | + D&A | − Capex | − WC investment | − Commission investment | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,065 | 1,260 | 504 | (68) | 185 | 1,704 | 10.1% | 1.0918 | 1,561 |
| 2 | 883 | 1,258 | 539 | (58) | 198 | 1,462 | 8.1% | 1.1920 | 1,226 |
| 3 | 633 | 1,225 | 603 | (44) | 207 | 1,092 | 5.8% | 1.3015 | 839 |
| 4 | 474 | 1,164 | 640 | (27) | 204 | 822 | 4.2% | 1.4209 | 578 |
| 5 | 628 | 1,077 | 666 | (9) | 196 | 852 | 4.4% | 1.5514 | 549 |
| 6 | 778 | 978 | 685 | 1 | 196 | 875 | 4.5% | 1.6938 | 516 |
| 7 | 915 | 891 | 697 | 10 | 194 | 905 | 4.7% | 1.8493 | 489 |
| 8 | 1,040 | 820 | 705 | 15 | 191 | 949 | 5.0% | 2.0190 | 470 |
| 9 | 1,171 | 774 | 717 | 10 | 189 | 1,030 | 5.5% | 2.2044 | 467 |
| 10 | 1,316 | 755 | 717 | 0 | 189 | 1,165 | 6.2% | 2.4067 | 484 |

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Owner distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,666) | 1,949 | 15,774 | 1,500 | 12,556 | 7,600 | 1,704 |
| 2 | (6,725) | 2,146 | 15,055 | 1,500 | 11,977 | 7,600 | 1,462 |
| 3 | (6,769) | 2,354 | 14,433 | 1,500 | 11,518 | 7,600 | 1,092 |
| 4 | (6,797) | 2,558 | 13,909 | 1,500 | 11,170 | 7,600 | 822 |
| 5 | (6,805) | 2,753 | 13,498 | 1,500 | 10,946 | 7,600 | 852 |
| 6 | (6,805) | 2,949 | 13,205 | 1,500 | 10,849 | 7,600 | 875 |
| 7 | (6,794) | 3,143 | 13,011 | 1,500 | 10,859 | 7,600 | 905 |
| 8 | (6,780) | 3,333 | 12,897 | 1,500 | 10,950 | 7,600 | 949 |
| 9 | (6,770) | 3,522 | 12,840 | 1,500 | 11,092 | 7,600 | 1,030 |
| 10 | (6,770) | 3,711 | 12,802 | 1,500 | 11,243 | 7,600 | 1,165 |

### Partition tests

O3 requires external-vendor displacement, acquisition-adjusted subscription growth below 7% at two endpoints from P3–P6, and below 5% at P10. Equality to 7% in P2 is not a pass.

| P | Capital | Fracture | Displacement | Adj. sub growth | AI ACV | Third-party actions | Subscription | Renewal | Owner-cash margin | Assigned gate |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | 8.7% | 8% | 1% | 16,300 | 97% | 10.1% | 0 |
| 2 | 0/0 | 0/0 | 1/0 | 7.0% | 10% | 2% | 17,441 | 96% | 8.1% | 0 |
| 3 | 0/0 | 0/0 | 1/0 | 5.0% | 12% | 2% | 18,313 | 95% | 5.8% | 0 |
| 4 | 0/0 | 0/0 | 1/0 | 3.0% | 13% | 2% | 18,862 | 94% | 4.2% | 0 |
| 5 | 0/0 | 0/0 | 1/0 | 1.0% | 13% | 2% | 19,051 | 93% | 4.4% | 0 |
| 6 | 0/0 | 0/0 | 1/0 | 0.0% | 12% | 2% | 19,051 | 92% | 4.5% | 0 |
| 7 | 0/0 | 0/0 | 1/0 | (1.0)% | 11% | 2% | 18,860 | 91% | 4.7% | 0 |
| 8 | 0/0 | 0/0 | 1/0 | (1.5)% | 10% | 2% | 18,577 | 90% | 5.0% | 0 |
| 9 | 0/0 | 0/0 | 1/0 | (1.0)% | 9% | 2% | 18,392 | 89% | 5.5% | 0 |
| 10 | 0/0 | 0/0 | **1/1** | 0.0% | 8% | 2% | 18,392 | 88% | 6.2% | **O3/1** |

O3 does not satisfy O4 because there is no acquisition/implementation/security/compliance fracture; competitive causation is explicit. It cannot satisfy O1 because the AI, third-party action, renewal and owner-cash gates fail.

### Terminal and value

| Explicit PV | g | P10 owner cash | TV at P10 | PV TV | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5 ratios held P6–P10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 7,181 | 1.0% | 1,165 | 14,389 | 5,979 | 7,511 | 20,671 | **$19.69** | $21.38 | $18.36 | $17.38 |

P10 revenue is $18,875, net margin 7.0%, D&A $755, capex $717, WC investment zero and commission reinvestment $189. Net reinvestment is $151 / 11.5% of net income; `1.0% / 11.5% = 8.7%`, below `r`. The P9→P10 balance-sheet return is 96.1% because the model completes a margin recovery on only $151 of new invested capital; this is a transient recovery statistic, not the terminal return.

## O4 — Integration fracture (probability 0.08)

The fracture causes impairment/abandonment or customer-trust damage, renewal falls below 90%, and owner-cash margin remains below 8% for two periods. Recovery is slow and earns no terminal excess return.

### Income schedule

| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | Operating expenses | Operating income | SBC/revenue | Interest | Pretax income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 14,950 | 450 | 15,400 | (0.3)% | 10,010 | 10,780 | (770) | 15.0% | 315 | (1,085) | 0 | (1,085) |
| 2 | 2028-10-29 | 14,202 | 427 | 14,630 | (5.0)% | 8,778 | 9,948 | (1,170) | 15.0% | 320 | (1,490) | 0 | (1,490) |
| 3 | 2029-10-29 | 13,918 | 415 | 14,333 | (2.0)% | 8,887 | 9,173 | (287) | 14.5% | 330 | (617) | 0 | (617) |
| 4 | 2030-10-29 | 14,058 | 415 | 14,472 | 1.0% | 9,262 | 8,973 | 289 | 14.0% | 370 | (81) | 0 | (81) |
| 5 | 2031-10-29 | 14,339 | 419 | 14,758 | 2.0% | 9,740 | 9,002 | 738 | 13.5% | 380 | 358 | 75 | 283 |
| 6 | 2032-10-29 | 14,769 | 427 | 15,196 | 3.0% | 10,181 | 9,118 | 1,064 | 13.0% | 385 | 679 | 143 | 536 |
| 7 | 2033-10-29 | 15,212 | 436 | 15,648 | 3.0% | 10,640 | 9,389 | 1,252 | 12.5% | 390 | 862 | 181 | 681 |
| 8 | 2034-10-29 | 15,516 | 440 | 15,956 | 2.0% | 11,010 | 9,574 | 1,436 | 12.0% | 400 | 1,036 | 218 | 818 |
| 9 | 2035-10-29 | 15,749 | 445 | 16,193 | 1.5% | 11,335 | 9,716 | 1,619 | 11.5% | 405 | 1,214 | 255 | 959 |
| 10 | 2036-10-29 | 15,906 | 449 | 16,355 | 1.0% | 11,449 | 9,650 | 1,799 | 11.0% | 410 | 1,389 | 292 | 1,097 |

### Owner cash and operating balance sheet

| P | Net income | + D&A | − Capex | − WC investment | − Commission investment | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,085) | 1,309 | 385 | 2 | 154 | **(317)** | (2.1)% | 1.0918 | (290) |
| 2 | (1,490) | 1,170 | 366 | 38 | 132 | **(856)** | (5.9)% | 1.1920 | (718) |
| 3 | (617) | 1,075 | 401 | 15 | 115 | **(73)** | (0.5)% | 1.3015 | (56) |
| 4 | (81) | 941 | 434 | (7) | 101 | 332 | 2.3% | 1.4209 | 233 |
| 5 | 283 | 856 | 472 | (14) | 103 | 577 | 3.9% | 1.5514 | 372 |
| 6 | 536 | 805 | 517 | (22) | 106 | 740 | 4.9% | 1.6938 | 437 |
| 7 | 681 | 782 | 563 | (23) | 110 | 813 | 5.2% | 1.8493 | 440 |
| 8 | 818 | 750 | 606 | (15) | 96 | 882 | 5.5% | 2.0190 | 437 |
| 9 | 959 | 696 | 664 | (12) | 97 | 906 | 5.6% | 2.2044 | 411 |
| 10 | 1,097 | 654 | 703 | (8) | 98 | 958 | 5.9% | 2.4067 | 398 |

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Owner distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,596) | 1,918 | 15,606 | 1,500 | 12,428 | 7,600 | **(317)** |
| 2 | (6,558) | 2,050 | 14,801 | 1,500 | 11,793 | 7,600 | **(856)** |
| 3 | (6,543) | 2,164 | 14,128 | 1,500 | 11,249 | 7,600 | **(73)** |
| 4 | (6,550) | 2,266 | 13,621 | 1,500 | 10,837 | 7,600 | 332 |
| 5 | (6,564) | 2,369 | 13,237 | 1,500 | 10,542 | 7,600 | 577 |
| 6 | (6,586) | 2,475 | 12,949 | 1,500 | 10,338 | 7,600 | 740 |
| 7 | (6,609) | 2,585 | 12,730 | 1,500 | 10,206 | 7,600 | 813 |
| 8 | (6,624) | 2,681 | 12,586 | 1,500 | 10,142 | 7,600 | 882 |
| 9 | (6,636) | 2,778 | 12,554 | 1,500 | 10,195 | 7,600 | 906 |
| 10 | (6,644) | 2,876 | 12,603 | 1,500 | 10,334 | 7,600 | 958 |

The P1–P3 shortfalls are funded by owners at `r`; they are negative valued flows and do not change the 1,050m share count.

### Partition tests

The fracture flag is present in P1 but passes only in P2, after a named impairment/abandonment or trust failure, renewal below 90%, and two consecutive owner-cash margins below 8%.

| P | Capital | Named fracture / pass | Displacement | Adj. sub growth | AI ACV | Third-party actions | Subscription | Renewal | Owner-cash margin | Assigned gate |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 1/0 | 0/0 | (0.3)% | 8% | 1% | 14,950 | 92% | (2.1)% | 0 |
| 2 | 0/0 | **1/1** | 0/0 | (5.0)% | 8% | 1% | 14,202 | 86% | (5.9)% | **O4/1** |
| 3 | 0/0 | 1/1 | 0/0 | (2.0)% | 7% | 1% | 13,918 | 88% | (0.5)% | O4/1 |
| 4 | 0/0 | 1/1 | 0/0 | 1.0% | 8% | 1% | 14,058 | 90% | 2.3% | O4/1 |
| 5 | 0/0 | 1/1 | 0/0 | 2.0% | 9% | 1% | 14,339 | 91% | 3.9% | O4/1 |
| 6 | 0/0 | 1/1 | 0/0 | 3.0% | 10% | 1% | 14,769 | 92% | 4.9% | O4/1 |
| 7 | 0/0 | 1/1 | 0/0 | 3.0% | 10% | 1% | 15,212 | 92% | 5.2% | O4/1 |
| 8 | 0/0 | 1/1 | 0/0 | 2.0% | 10% | 1% | 15,516 | 93% | 5.5% | O4/1 |
| 9 | 0/0 | 1/1 | 0/0 | 1.5% | 10% | 1% | 15,749 | 93% | 5.6% | O4/1 |
| 10 | 0/0 | 1/1 | 0/0 | 1.0% | 10% | 1% | 15,906 | 93% | 5.9% | O4/1 |

The earlier O4 gate prevents overlap with O3 even though growth is weak. No capital reset occurs, so O5 does not override it.

### Terminal and value

| Explicit PV | g | P10 owner cash | TV at P10 | PV TV | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5 ratios held P6–P10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,665 | 1.0% | 958 | 11,832 | 4,916 | 7,511 | 14,092 | **$13.42** | $14.75 | $12.40 | $11.34 |

P10 revenue is $16,355, net margin 6.7%, D&A $654, capex $703, WC release $8 and commission reinvestment $98. Net reinvestment is $139 / 12.7% of net income; `1.0% / 12.7% = 7.9%`, below `r`. The 99.2% P9→P10 balance-sheet incremental return is only a final recovery-year margin effect and is not used in terminal value.

## O5 — Capital reset (probability 0.01)

The representative path deteriorates in P1 and enters an equity-wiping restructuring at P2. Common receives no pre-event distribution, funds operating shortfalls at `r`, and receives zero recovery **[J]** because the trigger expressly requires an equity-wiping recapitalization, bankruptcy outcome, or liquidation after excess liquidity is consumed by operations and senior claims. This is not a claim that today's balance sheet is insolvent.

| P | End date | Revenue | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Commission investment | Owner funding | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 13,400 | (1,340) | 350 | 0 | (1,690) | 1,206 | 268 | 102 | 67 | **(921)** | 1.0918 | (843) |
| 2 | 2028-10-29 | 8,200 | (2,050) | 500 | 0 | (2,550) | 820 | 82 | 260 | 0 | **(2,072)** | 1.1920 | (1,738) |

| Item | Amount |
|---|---:|
| PV of owner funding | (2,582) |
| Common recovery at P2 | 0 |
| Excess assets added separately | 0 — consumed/available to senior claims |
| Unfloored equity value / share | **$(2.46)** |
| Required reported floor | **$0.00** |
| Unfloored at r−100bp / r / r+100bp | $(2.50) / $(2.46) / $(2.42) |

### Partition tests

| P | Capital event | Named fracture | Displacement | Adj. sub growth | AI ACV | Third-party actions | Subscription | Renewal | Owner-cash margin | Assigned gate |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | (13.4)% | 5% | 0% | 13,000 | 90% | (6.9)% | 0 |
| 2 | **1/1** | N/A | N/A | (38.5)% | 0% | 0% | 8,000 | 75% | (25.3)% | **O5/1** |
| 3 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 4 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 5 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 6 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 7 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 8 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 9 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |
| 10 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |

The first ordered gate assigns O5 in P2; later operating tests cease to exist for the extinguished common security.

## Cross-outcome checks and limitations

- **Terminal fade:** P10 total-revenue growth is about 5.0%, 4.0%, 0.0%, and 1.0% for O1–O4 versus g of 3.0%, 2.5%, 1.0%, and 1.0%; every gap is within two points. Margins, D&A and capex fade inside the ten periods.
- **Terminal return discipline:** O1/O2 exceed `r` only through named structural switching costs; O1 additionally requires demonstrated ecosystem control. O3/O4 terminal implied returns are below `r`. Historical 2025/TTM net reinvestment was negative because advance billing and acquired-amortization addbacks exceeded capex, so a simple historical `g/reinvestment` RONIC is not meaningful; the operating-balance-sheet roll-forward provides the second check. Its P9→P10 figures are disclosed but not perpetuated when they reflect margin recovery.
- **Pre-fade sensitivity:** the quoted sensitivity holds P5 operating, D&A, capex and commission ratios through P10 while retaining each revenue path and terminal g. It is not a second outcome.
- **Acquisitions:** no future major purchase is forecast, consistently with the financing rule. If maintaining the path requires acquisitions, owner cash and value are overstated by their discounted purchase price. O4 models failure of the already purchased assets, not a new deal.
- **Balance-sheet scope:** this is an operating roll-forward, not a full GAAP balance sheet. WC, commissions and long-lived assets roll from filed balances; fixed operating cash, debt, and owner distribution/funding close the analytical schedule. SBC reduces net income and owner cash even though its APIC entry is not presented.
- **Strategic-investment realization:** $2,050 enters at carrying amount. A write-down changes every operating outcome dollar-for-dollar before dividing by 1,050m shares.
- **No outcome/probability contradiction:** model-specific research found no sourced fact that invalidates the weigh partition or probabilities. Values therefore do not feed back into outcome choice.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Initial representative DCF completed | O1 | 0.30 → 0.30 | Not modeled → $110.86 |
| Initial representative DCF completed | O2 | 0.49 → 0.49 | Not modeled → $70.91 |
| Initial representative DCF completed | O3 | 0.12 → 0.12 | Not modeled → $19.69 |
| Initial integration-fracture DCF completed | O4 | 0.08 → 0.08 | Not modeled → $13.42 |
| Initial capital-reset valuation completed; zero floor binds | O5 | 0.01 → 0.01 | Not modeled → $0.00 (unfloored $(2.46)) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI execution standard | 0.30 | **$110.86** |
| O2 | Workflow compounder | 0.49 | **$70.91** |
| O3 | Open-agent squeeze | 0.12 | **$19.69** |
| O4 | Integration fracture | 0.08 | **$13.42** |
| O5 | Capital reset | 0.01 | **$0.00** |
|  | Probability-weighted scenario value | **1.00** | **$71.44** |
