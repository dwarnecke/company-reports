# AMD — Stage 2: Weigh

**Valuation date:** November 11, 2026, from `Get-Date`, America/Chicago.  
**Security:** Advanced Micro Devices, Inc. common stock, $0.01 par value, ticker **AMD**, Nasdaq Global Select Market. The company has one publicly traded common class; this is the class to which later per-share valuation applies. [AMD Q3 2026 Form 10-Q, cover, pp. 1–2](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

All linked sources were retrieved and checked on November 11, 2026, 00:31–00:39 CST. Locators below identify the filing section, note, table, page, or transcript lines. Amounts are USD millions unless stated otherwise.

- **Sourced fact** means directly reported.
- **Derived amount** means reproduced from sourced inputs.
- **Judgment** means a forecast classification, probability, margin range, or interpretation.
- No market quote, consensus estimate, analyst target, rating, or reverse DCF entered the outcome or probability choices.

## Conclusion

AMD has already moved beyond a purely prospective AI-accelerator thesis: Data Center revenue nearly doubled year over year in the latest quarter, first Helios systems are running workloads, and OpenAI, Meta, Anthropic and Microsoft have announced deployments. The unresolved issue is the *economic independence* of that adoption.

The company has used unusually large customer warrants, equity investments, cloud commitments, guarantees and leases to help create demand and infrastructure. At the same time, NVIDIA’s installed software position, massive supply commitments and financing support remain formidable, while Amazon, Google and Microsoft are deploying their own accelerators. Consequently, the highest-probability outcome is large but concentrated, incentive-supported scale—not yet a broadly self-sustaining platform.

The unconditional probability distribution is:

- **O1 Broad platform: 30%**
- **O2 Concentrated scale: 37%**
- **O3 Core fallback: 21%**
- **O4 Operating retrenchment: 10%**
- **O5 Balance-sheet break: 2%**

The PowerShell check sums these to exactly **1.000000000**, with zero error to twelve decimals.

## Starting financial position

### Owner-cash bridge

The required bridge is:

> Net income attributable to common + D&A − capex − working-capital investment − identified other reinvestment + net borrowing.

SBC remains an expense and is not added back.

| Line | TTM amount | Status and derivation |
|---|---:|---|
| Revenue | 45,436 | **Derived:** 2025 34,639 + 2026 YTD 35,166 − prior YTD 24,369. [2025 10-K, segment table, pp. 51–52](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [Q3 2026 10-Q, statement of operations, p. 3](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Net income | 7,619 | **Derived:** 4,335 + 6,108 − 2,824. Same filings, Consolidated/Condensed Statements of Operations. |
| D&A | 3,046 | **Derived:** ordinary depreciation and amortization plus acquired-intangible amortization from the annual and interim cash-flow statements. [2025 10-K, cash flows, p. 62](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [Q3 2026 10-Q, cash flows, p. 6](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Capex | (2,075) | **Derived:** 2025 1,012 + current YTD 1,845 − prior YTD 782, including continuing and discontinued operations consistently. Same cash-flow tables. |
| Working-capital investment | (4,164) | **Derived** from the annual-plus-current-YTD-minus-prior-YTD changes in operating assets and liabilities. The current nine months included receivables (2,894), inventories (3,543), prepaid/other assets (2,061), partly funded by accounts payable 4,483 and accrued liabilities 384. Q3 2026 10-Q, cash flows, p. 6. |
| Acquisitions and long-term investments | (1,325) | **Derived:** acquisitions 173 plus long-term investments 1,152. |
| Pre-financing owner cash | 3,101 | **Derived:** 7,619 + 3,046 − 2,075 − 4,164 − 1,325; **6.825% of revenue**. |
| Net borrowing | 3,851 | **Derived:** debt proceeds 4,726 − repayments 875. Q3 2026 10-Q, cash flows, p. 6. |
| Policy owner cash after net borrowing | 6,952 | **Derived:** 3,101 + 3,851; **15.301% of revenue**. |

The post-borrowing figure overstates the current operating cash run rate because debt issuance supplied more than half of it.

A diagnostic normalization removes the TTM warrant remeasurement loss of 1,097, long-term investment gains of 897, discontinued loss of 106, discrete SBC tax benefit of 918, and acquired/other operating costs of 203. This produces diagnostic net income of **7,210**, pre-financing owner cash of **2,692**, or **5.925% of revenue**, and owner cash after current net borrowing of **6,543**, or **14.400%**.

This normalization is not tax-exact: some adjustments are pre-tax while the discontinued loss and discrete tax benefit are after-tax. It is used only to anchor the outcome margin ranges; the model stage must normalize taxes explicitly. The calculation is reproduced in [02-weigh-outcome-checks.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261111T060749Z-b731/workings/02-weigh-outcome-checks.ps1).

### Current business economics

TTM segment results were:

| Segment | Revenue | Operating income | Operating margin |
|---|---:|---:|---:|
| Data Center | 26,419 | 8,336 | 31.553% |
| Client and Gaming | 15,108 | 2,455 | 16.250% |
| Embedded | 3,909 | 1,534 | 39.243% |
| All Other | — | (4,275) | — |

These are derived from the 2025 annual and current/prior interim segment tables. Segment profit excludes major All Other costs, particularly acquired-intangible amortization and SBC, and therefore cannot be treated as consolidated owner cash. [AMD Q3 2026 10-Q, Note 4, pp. 11–12](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Evidence shaping the outcomes

### 1. The initial AI deployment is real, but the repeat-demand mechanism is unproven

Data Center revenue was **$8.546 billion in Q3 2026, up 97%**, and **$21.039 billion for nine months, up 87%**. AMD attributed this to EPYC and Instinct demand. It reported that Anthropic, Meta, Microsoft, OpenAI and Oracle Cloud Infrastructure were running models or workloads on first Helios systems. Q4 guidance is approximately **$17 billion of revenue, ±3%, and 55% non-GAAP gross margin**. These are sourced facts or management guidance, not independent proof of later-generation retention. [AMD Q3 2026 earnings release, “Data Center” and “Current Outlook”](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results).

On the Q3 call, management said current visibility supported more than **80% company revenue growth in 2027**, with Data Center exceeding 80% of revenue, server revenue approximately doubling and Data Center AI growing faster. Management also said demand exceeded available supply. These are management forward statements, not achieved results. [AMD Q3 2026 call transcript, November 3, 2026, lines 130–160 and 197–204](https://stockanalysis.com/stocks/amd/transcripts/724028-q3-2026/).

The announced anchor programs are substantial:

- OpenAI announced a multiyear, multigeneration agreement for **6 GW**, beginning with 1 GW of MI450 deployment in the second half of 2026. Its 160-million-share warrant vests as deployment, technical, commercial and AMD share-price milestones are met. [AMD/OpenAI filed press release, October 6, 2025, exhibit lines 41–56](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189dex991.htm).
- Meta announced up to **6 GW**. AMD’s filed 8-K expressly calls the initial 1 GW purchase commitment binding; additional warrant tranches depend on purchases scaling toward 6 GW and other conditions. [AMD Form 8-K, February 23, 2026, Item 1.01](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm); [filed press release, lines 53–73](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/pressreleasedatedfebruary2.htm).
- Anthropic announced up to **2 GW**, beginning with 1 GW in the first half of 2027, together with a multiyear ROCm collaboration. AMD committed to invest up to **$5 billion** in Anthropic. [AMD/Anthropic announcement, July 22, 2026, “News Highlights”](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/).
- Microsoft announced that Azure would deploy Helios for inference, but disclosed no minimum GW purchase or customer warrant. [AMD/Microsoft announcement, July 20, 2026, “News Highlights” and deployment description](https://ir.amd.com/news-events/press-releases/detail/1291/microsoft-to-deploy-next-gen-amd-instinct-and-amd-epyc-processors-as-the-companies-expand-their-long-term-strategic-partnership).

These facts support strong initial scale. They do not yet establish unaffiliated, independently funded repeat orders across later product generations—the test that separates O1 from O2.

### 2. Customer inducements materially change the economics

AMD issued OpenAI and Meta warrants for up to **320 million shares** in total at $0.01 exercise prices. At September 26, 2026:

- no warrant shares had vested or become exercisable;
- the warrant liability was **$1.2 billion**;
- AMD had recorded about **$1.2 billion** of noncash remeasurement charge;
- unrecognized grant-date fair value was **$4.5 billion**, to be recorded as reductions of qualifying future revenue.

[AMD Q3 2026 10-Q, Note 14, pp. 22–23](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

The maximum warrant shares equal **19.218%** of the research-stage starting diluted count of 1,665.087 million shares. This is a derived dilution bound, not expected dilution. The warrants must be outcome-specific in the later model: broad or concentrated deployment could cause substantial vesting, while fallback or retrenchment could leave most tranches unvested.

Reuters highlighted the circular customer/supplier/investor relationships and resulting charge; the filing verifies the amounts and accounting. The external report is a lead, not a probability input. [Reuters, “AMD’s OpenAI, Meta chip deals trigger $1 billion quarterly charge,” November 3, 2026](https://www.marketscreener.com/news/amd-s-openai-meta-chip-deals-trigger-1-billion-quarterly-charge-ce785fdede8bf22c).

### 3. AMD is assuming infrastructure and balance-sheet exposure, not merely selling chips

At September 26, 2026 AMD disclosed:

- **$48.761 billion** of unconditional operating purchase commitments, including $33.424 billion due in the remainder of 2026 and 2027;
- up to **$5.1 billion** of equity-investment commitments through 2028;
- **$6.2 billion** of cloud-compute commitments;
- **$13.3 billion** of future data-center lease payments intended for assignment or sublease;
- **$8.5 billion** maximum guarantees;
- **$2.7 billion** remaining payments under recognized leases.

The categories are not necessarily additive, but each can require cash if customer placement, assignment, sublease or counterparty performance disappoints. [AMD Q3 2026 10-Q, Note 11 and MD&A “Material Cash Requirements,” pp. 20 and 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

AMD had $15.8 billion of cash and short-term investments, a $5 billion undrawn revolver, a $5.5 billion commercial-paper program, and $7.1 billion principal debt with none due within twelve months. This makes near-term default unlikely, but it does not eliminate an operating-cash or refinancing problem if the supported ecosystem fails. Same filing, “Liquidity and Capital Resources,” pp. 31–32.

The risk is industry-wide rather than unique to AMD. NVIDIA’s July 2026 10-Q disclosed $279 billion of supply commitments, $36 billion of AI-cloud commitments, $99 billion of equity investments, $25 billion of equity-investment commitments, and infrastructure support including guarantees capped at $105 billion for an OpenAI campus. NVIDIA stated that land, power, shell and customer financing can delay deployments. This confirms the mechanism while also showing that AMD competes against a much larger rival able to finance adoption. [NVIDIA Q2 FY2027 Form 10-Q, “Recent Developments” and “Commitments,” lines 1125–1149](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

Meta and Microsoft appear able to fund their own deployments:

- Meta reported $82.45 billion of cash and marketable securities, $96.87 billion nine-month operating cash flow, and $83.06 billion of property/equipment purchases, while guiding to $135–145 billion of 2026 capex. It also faces a $25 billion New Mexico judgment under appeal. [Meta Q3 2026 Form 10-Q, “Liquidity and Capital Resources,” pp. 48–49, and Legal Proceedings](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).
- Microsoft reported $64.5 billion of cash and short-term investments and $58 billion of quarterly operating cash flow. Its filing also shows substantial OpenAI commercial exposure and component-financing activity. [Microsoft Q1 FY2027 Form 10-Q, “Liquidity and Capital Resources,” pp. 36–37 and Note 5](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm).

The financing of private AI laboratories is less transparent. NVIDIA’s large OpenAI guarantee and AMD’s Anthropic investment are primary evidence that demand alone does not always provide investment-grade funding.

### 4. NVIDIA and custom accelerators prevent treating AI share as a moat

AMD itself says NVIDIA leverages its leading Data Center GPU position, financial resources and proprietary software ecosystem to influence customers, while lack of software interoperability, bundling, investment and pricing can limit alternative suppliers. [AMD Q3 2026 10-Q, Risk Factors, “Competitive markets,” lines 1366–1370](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

NVIDIA reported that Vera Rubin had begun production shipments and that its Compute & Networking segment generated $88.3 billion of quarterly revenue and $62.7 billion of segment operating income. Its scale, software and financing resources are observable barriers against AMD—not proof that AMD cannot win a second-source position. [NVIDIA Q2 FY2027 Form 10-Q, segment table and “Recent Developments”](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

Custom accelerators are also in commercial deployment:

- AWS reported Trainium3 production workloads, large commitments from Anthropic and OpenAI, and ongoing Trainium4 development. [Amazon, “Trainium3 UltraServers now available,” customer section](https://www.aboutamazon.com/news/aws/trainium-3-ultraserver-faster-ai-training-lower-cost); [Amazon Q3 2026 custom-chip update](https://www.aboutamazon.com/news/company-news/amazon-custom-chips-demand-q3-2026-earnings).
- Google’s TPU7x/Ironwood became generally available on March 31, 2026, followed by eighth-generation TPU announcements. [Google Cloud TPU release notes](https://docs.cloud.google.com/tpu/docs/release-notes); [Google Cloud, “Introducing TPU 8tx and TPU 8i Max”](https://cloud.google.com/blog/topics/ai-infrastructure/tpu-8tx-and-tpu-8i-max).
- Microsoft described Maia 200 as an inference accelerator and subsequently announced multigigawatt expansion of its Maia system. [Microsoft, “Maia 200: The AI accelerator built for inference,” January 26, 2026](https://blogs.microsoft.com/blog/2026/01/26/maia-200-the-ai-accelerator-built-for-inference/); [Microsoft, “Microsoft to expand Azure Maia system to multi-gigawatt deployments,” October 12, 2026](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/).

The research stage therefore correctly classified ROCm progress, Helios performance and the AI market opportunity as product merit or contingent—not current moats. Practitioner discussion is mixed: some users report material ROCm improvement, while others still report unsupported hardware, compilation work and instability. These anecdotes are unverified and do not enter probabilities; they identify portability and maintenance effort as tests for O1. Examples: [r/LocalLLaMA practitioner discussion](https://www.reddit.com/r/LocalLLaMA/comments/1vtqrv1/did_amd_just_fucking_fix_rocm_and_nobody_told_me/) and [r/ROCm software-gap discussion](https://www.reddit.com/r/ROCm/comments/1vymi5v/we_tested_whether_software_not_hardware_is/).

### 5. The non-accelerator businesses provide a credible fallback

EPYC demand contributed to the latest Data Center growth, and management expects server revenue to approximately double in 2027. The TTM Data Center segment margin is 31.6%, although it includes both CPUs and accelerators and excludes All Other costs.

Embedded generated a 39.2% TTM segment margin and retains documented design-in switching costs. Semi-custom programs similarly create time-boxed generation-level switching costs. Those existing barriers—not portfolio breadth alone—support the O3 fallback.

Contrary evidence is that management plans for the 2027 PC market to decline by a double-digit percentage, Q3 Gaming revenue fell 40% year over year, and custom Arm CPUs threaten x86 cloud share. [AMD Q3 2026 call transcript, lines 210–216](https://stockanalysis.com/stocks/amd/transcripts/724028-q3-2026/); [AMD Q3 2026 10-Q, segment MD&A, pp. 27–29](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

### 6. Acquisitions add capability and reinvestment risk, not a separate future

AMD agreed to acquire Taalas for approximately **$2.9 billion**, including up to $1.4 billion contingent consideration, and World Labs in an approximately **$8.2 billion all-stock transaction**, both subject to approvals and closing conditions. [AMD Q3 2026 10-Q, Note 5, pp. 12–13](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

Taalas may mitigate custom-inference competition, while World Labs may help align systems with model requirements. Neither has yet demonstrated lower unit cost, customer captivity or proprietary evidence sufficient to be a moat. Their success conditions O1 or O2; overpayment, integration failure or impairment conditions O4. They do not create a distinct, exhaustive outcome mechanism.

## Candidate resolution

| Candidate | Decision | Reason |
|---|---|---|
| Broad independently funded AI platform | Retain as O1 | Requires repeat adoption across customers and generations without new AMD customer financing. This is economically different from fulfilling subsidized anchor contracts. |
| Large anchor deployments supported by warrants, investments or infrastructure | Retain as O2 | The mechanism is customer concentration and vendor-supported deployment, with lower owner-cash conversion and higher dilution than O1. |
| AI accelerator disappoints but EPYC, Embedded, Client and semi-custom remain viable | Retain as O3 | Existing CPU and embedded economics and switching costs provide a distinct fallback mechanism. |
| Contract, inventory, lease or guarantee overhang causes operating impairment | Retain as O4 | AMD has commitments large enough to create losses and cash demands even without legal default. |
| Default, coercive restructuring or liquidation | Retain separately as O5 | Required to distinguish operating impairment from changes to creditor and common-shareholder claims. |
| NVIDIA competition or hyperscaler ASICs | Condition, not outcome | These determine whether AMD reaches O1, remains in O2, or falls to O3/O4. |
| Export controls, tariffs, TSMC interruption, cyberattack, recession or power shortage | Cross-cutting conditions | Assigned by their observed business and financing consequences under the partition rule. |
| Taalas or World Labs success/failure | Condition, not outcome | Their effects appear through platform adoption, reinvestment efficiency or impairment. |
| Warrant dilution | Model input, not outcome | Vesting follows customer and AMD milestones; it changes shares and revenue economics inside O1/O2. |

## Outcome economics

The margin ranges below are **judgments**, not DCF schedules. “Pre-financing owner-cash margin” is the required bridge through other reinvestment but before net borrowing. “Policy margin” then adds net borrowing; debt repayment is negative borrowing.

| ID | Operating economics for later modeling |
|---|---|
| O1 | Initial contracted deployments proceed, followed by independently funded repeat demand across customers and product generations. Management’s 2027 growth indication is substantially achieved; growth normalizes after the initial capacity build. Data Center mix and operating leverage raise the **pre-financing owner-cash margin from approximately 8–15% in P1–P3 to 15–22% in P4–P10**. Net borrowing is approximately 0–4% of revenue during the build and −2% to 0% after scale, producing a **policy owner-cash margin of approximately 8–19% early and 13–22% later**. Customer warrants vest substantially, but no new comparable inducements are needed for repeat orders. |
| O2 | OpenAI, Meta, Anthropic, Microsoft and/or similar anchors deploy at scale, but demand remains concentrated, customized or dependent on warrants, equity investments, guarantees, leases, cloud purchases or extended terms. Revenue can grow almost as quickly as O1 initially, but warrant revenue reductions, customer bargaining power, working capital and infrastructure support constrain cash conversion. **Pre-financing owner-cash margin: 3–9% in P1–P3 and 8–14% in P4–P10.** Net borrowing of roughly 2–7% of revenue may be needed during deployment, followed by −1% to +2%; **policy margin approximately 5–16% early and 7–16% later**. Substantial warrant dilution is likely. |
| O3 | Accelerator deployment remains limited, transitory or too late to establish either platform outcome. EPYC share gains, embedded design-ins, semi-custom programs and Client/Gaming keep AMD solvent and profitable. Revenue mix is less attractive than management’s target, but reinvestment and working capital normalize. **Pre-financing owner-cash margin: 2–7% in P1–P3 and 5–10% in P4–P10.** Little incremental borrowing is required, followed by gradual debt repayment; **policy margin approximately 2–9% early and 3–10% later**. Most customer warrants remain unvested. |
| O4 | Product, customer-financing, infrastructure or supply-chain assumptions fail badly enough that commitments, inventory, leases, guarantees or acquisitions cause material charges and cash consumption. P1–P3 **pre-financing owner-cash margin is approximately −15% to 0%**. AMD draws some combination of its revolver, commercial paper or new debt, stops discretionary repurchases and may issue equity; equity proceeds are not owner cash. If it remains solvent and renegotiates commitments, later pre-financing margin recovers only to **0–6%**, with policy margin reduced by debt repayment. |
| O5 | Payments, guarantees or refinancing needs culminate in bankruptcy, coercive exchange, missed obligations, liquidation or a recapitalization that transfers control from existing common holders. Owner-cash margin is negative before the restructuring and not economically meaningful afterward without defining the new capital structure. The model must value the recovery to the current AMD common class separately. |

The upper O1 margins require observable barriers to persist. Early growth may arise from product merit, capacity and contracts, but P6–P10 margins may rely only on issued IP, protected know-how and demonstrated customer switching/co-design costs. No terminal premium should be assigned merely for ROCm being open, current product performance, market growth, share, or announced deployments.

## Probability setting

The probabilities are unconditional subjective judgments based solely on primary evidence:

- **O1, 30%.** Supporting evidence: actual Helios workloads, rapid Data Center growth, multiple named customers, Microsoft cloud distribution, a credible EPYC franchise, and multigeneration customer agreements. Contrary evidence: no customer-warrant shares had vested by Q3, the anchor programs include large inducements, NVIDIA’s ecosystem remains much larger, and competing custom silicon is already deployed. The 30% requires simultaneous product-cadence, supply, infrastructure, software-portability and independently funded repeat-order success.
- **O2, 37%.** Supporting evidence: binding or definitive initial deployments, AMD’s 2027 visibility, extensive co-design and the customers’ need for alternatives to NVIDIA. Contrary evidence: customer concentration, $4.5 billion of unrecognized warrant value, the Anthropic investment and large AMD infrastructure exposure. This is the modal outcome because it requires the announced deployments to proceed but not the stronger independent-repeat test.
- **O3, 21%.** Supporting evidence: EPYC and Embedded profits, embedded and semi-custom switching costs, diversified end markets and current liquidity. Contrary evidence: management expects Data Center to dominate 2027, while Client and Gaming are weakening. This probability includes paths where AI programs ship initially but fail to become economically material or durable.
- **O4, 10%.** Supporting evidence: $48.8 billion of purchase commitments, $6.2 billion of cloud commitments, $13.3 billion of future leases, $8.5 billion of guarantees, rapid inventory growth and large pending acquisitions. Contrary evidence: $15.8 billion of liquidity, unused credit facilities, no debt due within twelve months, and visible customer demand. O4 requires operating damage without a creditor restructuring.
- **O5, 2%.** Supporting evidence: commitments and guarantees can become much larger than current liquidity if several counterparties or deployments fail together. Contrary evidence: positive current earnings, significant cash and investments, unused revolving and commercial-paper capacity, long-dated debt and valuable operating franchises. This is reserved for a true capital-structure break, not merely a bad semiconductor cycle.

The probabilities were entered independently and sum exactly to one; they were not rescaled.

# Partition rule

Periods are twelve-month intervals from the valuation date:

| Period | End date |
|---|---|
| P1 | November 10, 2027 |
| P2 | November 10, 2028 |
| P3 | November 10, 2029 |
| P4 | November 10, 2030 |
| P5 | November 10, 2031 |
| P6 | November 10, 2032 |
| P7 | November 10, 2033 |
| P8 | November 10, 2034 |
| P9 | November 10, 2035 |
| P10 | November 10, 2036 |

At each period end, the assignment tests all events since the previous test in this order:

1. **O5 Balance-sheet break.** Assign O5 irrevocably if AMD or a material subsidiary enters bankruptcy or liquidation, completes a coercive debt exchange or court/out-of-court restructuring that impairs creditor principal, misses a debt, lease or guarantee payment after applicable cure periods, reports uncured substantial doubt about going concern, or completes a forced recapitalization in which pre-transaction AMD common holders retain less than 50% of voting and economic ownership. A later recovery remains O5 because the current common security’s claim was broken.

2. **O4 Operating retrenchment.** If O5 has not occurred, assign O4 irrevocably when either:

   - cumulative cash losses, impairments or settlements specifically attributable to unused/cancelled supply, cloud capacity, leases, guarantees, customer financing or acquisition impairment reach **$4.5436 billion**, equal to 10% of TTM revenue, and cumulative pre-financing owner cash is negative; or
   - pre-financing owner cash is negative over any three consecutive periods and AMD also cancels or materially reduces an announced accelerator deployment, reports a Data Center segment operating loss, discontinues the current accelerator platform, or discloses a material commitment renegotiation caused by demand failure.

   Ordinary inventory required for products actually sold does not count toward the $4.5436 billion threshold.

3. **O1 Broad platform.** If neither prior trigger occurs, assign O1 at P10 only if all of the following are observed:

   - by P5, at least three unaffiliated end customers have placed AMD Data Center GPU systems into commercial production;
   - by P5, at least two of those customers have made a repeat purchase or deployment beyond their initially announced tranche, including a later generation;
   - those repeat deployments required no newly issued AMD customer warrant, customer equity investment, guarantee, lease/sublease support, cloud-capacity backstop or disclosed extended-payment arrangement;
   - at P10, at least two unaffiliated customers are using an AMD accelerator generation introduced within the preceding 36 months; and
   - an AMD accelerator is commercially available through at least one public-cloud, OEM or enterprise channel rather than solely through private laboratory deployments.

   Initial OpenAI and Meta warrants do not by themselves prevent O1; the test is whether *repeat* demand requires new support.

4. **O2 Concentrated scale.** If O1 fails, assign O2 if by P5 at least two disclosed anchor deployments enter commercial production, or one anchor progresses to a later generation, or at least 25% of the 320 million customer-warrant shares vest; and at P10 at least one anchor customer or associated cloud offers a current-generation AMD accelerator in production. Failure of O1 may result from concentration, customization, continued inducements, or insufficient independent cloud/OEM adoption.

5. **O3 Core fallback.** Assign every remaining solvent, non-retrenched future to O3. This includes late or isolated AI wins that do not satisfy O2, as well as futures carried primarily by EPYC, Embedded, Client or semi-custom products. If public evidence is insufficient to establish an O1 or O2 condition, the unproven condition fails and the residual goes to O3.

Export controls, tariffs, TSMC disruption, cyber incidents, macro recessions, power or permitting shortages, AI-demand changes, acquisitions and competitor actions are cross-cutting conditions. They are assigned according to their observed consequence: O5 if they break the capital structure, O4 if they trigger the retrenchment test, otherwise O1, O2 or O3 through the adoption tests.

Pairwise overlap tests:

| Pair | Why they cannot overlap |
|---|---|
| O1/O2 | O2 is tested only after O1 fails the independent, broad-repeat conditions. |
| O1/O3 | O3 is residual only after O1 and O2 fail. |
| O1/O4 | O4 is tested first and is irrevocable. |
| O1/O5 | O5 is tested first and is irrevocable. |
| O2/O3 | O3 is residual after O2 fails. |
| O2/O4 | O4 is tested first and is irrevocable. |
| O2/O5 | O5 is tested first and is irrevocable. |
| O3/O4 | O3 applies only if the retrenchment trigger did not occur. |
| O3/O5 | O3 requires the current common claim to remain intact. |
| O4/O5 | A later balance-sheet break supersedes operating retrenchment and assigns O5. |

Thus the tests are mutually exclusive. The final residual O3 makes them jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Broad platform | Helios and successor generations move from initial supported deployments to independently funded repeat demand across multiple unaffiliated customers and public channels. EPYC remains strong; accelerator software and co-design create demonstrated switching costs. Pre-financing owner-cash margin rises from 8–15% in P1–P3 to 15–22% in P4–P10. Initial warrant dilution is substantial, but later demand no longer needs comparable inducements. | 30% | Actual systems and workloads, rapid Data Center growth, several named customers and Microsoft distribution support the path. NVIDIA’s ecosystem, hyperscaler ASICs, customer inducements and the absence of vested warrants as of Q3 are contrary evidence. The probability requires product, supply, infrastructure, software and independent-repeat success together. | Preliminary deployments by P3; independent repeat-generation test by P5; current-generation customer and channel persistence at P10. |
| O2 | Concentrated scale | Announced anchor deployments largely proceed and produce major revenue, but AMD remains dependent on a small number of customized or financially supported customers. Warrants, investments, leases, guarantees, cloud commitments and working capital reduce owner-cash conversion. Pre-financing owner-cash margin is 3–9% in P1–P3 and 8–14% later. | 37% | Initial programs have stronger evidence than broad independent adoption: Meta’s first 1 GW is binding, OpenAI and Meta have milestone agreements, Anthropic and Microsoft are deploying, and management reports high visibility. The $4.5 billion unrecognized warrant value, $5 billion Anthropic commitment and infrastructure support argue that scale may remain subsidized and concentrated. | First deployments and warrant vesting in P1–P3; repeat/customer-concentration evidence by P5; anchor persistence at P10. |
| O3 | Core fallback | AI accelerators remain limited, late or transitory. EPYC, Embedded, semi-custom and Client/Gaming preserve a profitable semiconductor company. Existing embedded and semi-custom switching costs, rather than AI market growth, support later economics. Pre-financing owner-cash margin is 2–7% early and 5–10% later. | 21% | EPYC and Embedded currently generate meaningful profit and provide an observable fallback. Contrary evidence is management’s strong 2027 Data Center visibility and weakening Client/Gaming demand. This also captures futures where initial AI shipments occur but fail the sustained-scale tests. | Failure of O1/O2 tests at P5 and P10 without an O4/O5 trigger. |
| O4 | Operating retrenchment | Product, software, customer funding, infrastructure or supply assumptions fail and AMD absorbs material commitment, inventory, lease, guarantee or acquisition losses while remaining legally solvent. Pre-financing owner-cash margin is −15% to 0% early, with only 0–6% recovery after renegotiation. Borrowing, asset sales or equity issuance fund the gap. | 10% | Commitments and contingent infrastructure exposure are large relative to current liquidity and TTM owner cash. Visible demand, unused credit and no near-term debt maturity are contrary evidence and keep this below the operating outcomes. | At any P1–P10 test when the specified commitment-damage or three-period negative-owner-cash trigger occurs. |
| O5 | Balance-sheet break | Default, coercive restructuring, liquidation or forced recapitalization changes the claims on AMD’s assets and earnings. Current common holders receive a separately modeled recovery rather than going-concern owner cash. | 2% | Large commitments and counterparty exposure make the path possible, but positive current earnings, $15.8 billion of cash and short-term investments, unused facilities and long-dated debt make it remote. | Immediately at any P1–P10 legal, payment, going-concern or forced-recapitalization trigger. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Management’s >80% 2027 revenue-growth indication and Data Center exceeding 80% of revenue | Management; earnings-call analysts; trade press | AMD Q3 call, lines 151–160 and 196–204; Q4 filed earnings release guidance of $17 billion ±3%. | **Drives O1/O2.** It supports an unusually large initial ramp but does not decide whether later demand is broad and independent. |
| Whether supply can support the 2027 ramp | Barclays call Q&A | AMD said demand exceeds supply and it has jointly planned wafers, packaging, substrates and memory; $48.8 billion of purchase commitments is filed. Q3 call lines 197–204; Q3 10-Q, MD&A pp. 31–32. | **Conditions O1/O2 and O4.** Adequate supply enables the upside; excess commitments or shortages can instead damage cash. |
| Whether anchor customers have financing, land, power and shells for roughly 3 GW in 2027 | Bank of America call Q&A; infrastructure news | AMD said it knows planned locations and is selectively investing with partners. The 10-Q discloses cloud commitments, leases and guarantees. NVIDIA independently identifies the same constraints and discloses OpenAI support. | **Conditions O1/O2/O4.** It is not a separate macro outcome; consequences flow through deployment and commitment tests. |
| OpenAI 6-GW agreement | Company announcement; news | Filed AMD/OpenAI press release: 6-GW multigeneration agreement, first 1 GW in 2H 2026, 160-million-share milestone warrant. | **Drives O1/O2.** Initial deployment supports scale; repeat generations without new support are required for O1. |
| Meta up-to-6-GW agreement | Company announcement; news | AMD 8-K Item 1.01: initial 1 GW binding; later purchases and warrant vesting contingent on milestones. | **Drives O1/O2.** Strong evidence for initial scale but not for the full 6 GW or independent economics. |
| Anthropic 2-GW deployment and AMD’s investment | Company announcement | AMD/Anthropic announcement: first 1 GW in H1 2027, multiyear ROCm work and up to $5 billion AMD equity investment. | **Drives O2; conditions O1.** Commercial validation is favorable, while AMD financing makes economic independence unproven. |
| Microsoft Helios deployment | Company announcement | AMD/Microsoft announcement: Azure deployment for frontier-model inference, plus EPYC and Pensando; no minimum GW or warrant disclosed. | **Conditions O1/O2.** It broadens distribution and is more supportive of O1 than another warranted order, but scale and repeat terms remain undisclosed. |
| Warrant charge and shareholder dilution | Reuters; earnings-call Q&A | AMD Q3 10-Q Note 14: 320 million maximum shares, $1.2 billion liability, $4.5 billion unrecognized grant-date value, none vested at quarter-end. | **Conditions O1/O2 and later share count.** The filed accounting confirms the topic; the Reuters characterization does not set probability. |
| ROCm improvement versus continuing software friction | Practitioner forums; customer/management announcements | AMD reports ROCm 10 and named first workloads. Primary evidence does not quantify switching cost, porting labor, retention or third-party developer share. | **Conditions O1 versus O2/O3; unresolved.** Practitioner reports are mixed and unverified, so the observable repeat-deployment test settles the issue. |
| NVIDIA software, platform and financing advantage | AMD risk factors; analyst questions; competitor filings | AMD admits NVIDIA’s proprietary ecosystem and financial resources can restrict alternatives. NVIDIA reports Rubin production shipments and much larger supply, investment and infrastructure commitments. | **Conditions all operating outcomes.** Continued dominance favors O2/O3; effective AMD differentiation and repeat adoption favor O1. |
| Hyperscaler custom accelerators | Analyst Q&A; trade press; customer announcements | AWS Trainium3, Google TPU7x/TPU8 and Microsoft Maia 200 are in production or announced for scale. | **Conditions O1–O4.** They can limit AMD share and pricing but coexist with merchant GPUs; their actual displacement appears through the platform tests. |
| HBM and other component inflation | TD Cowen call Q&A; supply-chain news | AMD said it has long-term supplier/customer arrangements and is working to share cost increases with customers. Q3 call lines 250–262. | **Conditions margins in O1/O2 and commitment damage in O4.** No separate outcome because pass-through depends on customer bargaining power. |
| EPYC server share growth | Management; earnings-call analysts | Latest Data Center growth includes EPYC, and management expects server revenue to approximately double in 2027. | **Conditions O1–O3.** It raises resilience in every solvent path but does not prove accelerator adoption. |
| 2027 PC contraction and Gaming weakness | Management; gaming and PC trade press | Management plans for a double-digit PC-unit decline in 2027; Q3 Gaming revenue fell 40% year over year. | **Conditions O1–O4.** It weakens diversification but is not a distinct future mechanism. |
| Export controls and China licensing | Company filing; regulator-related news | AMD 10-Q says MI308 and MI325 require licenses or inspection, existing controls caused 2025 inventory charges, and future tightening can cause further inventory losses. Risk Factors, pp. 50–53. | **Conditions O3/O4 and, if severe enough, O5.** The shock is assigned by its operating and financing result. |
| Taalas and World Labs acquisitions | Management announcements; company filing | Q3 10-Q Note 5: approximately $2.9 billion Taalas cash/stock transaction and $8.2 billion World Labs all-stock transaction, pending approvals. | **Conditions O1/O2/O4.** Technology success can support the platform; dilution, integration failure or impairment belongs in reinvestment and retrenchment. |
| Financial Analyst Day targets | Management | AMD targets >35% company revenue CAGR and non-GAAP operating margin, >60% Data Center revenue CAGR, >80% Data Center AI CAGR, and >50% server CPU revenue share over three to five years. [AMD 2025 Financial Analyst Day release, targets section](https://ir.amd.com/news-events/press-releases/detail/1266/amd-unveils-strategy-to-lead-the-1-trillion-compute-market-and-accelerate-next-phase-of-growth). | **Conditions O1/O2; not used as achieved economics.** The outcome tests require observable deployments and owner-cash conversion rather than acceptance of management’s targets. |