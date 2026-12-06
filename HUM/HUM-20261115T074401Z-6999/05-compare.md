# Humana — Stage 05: Compare

**Result:** one residual timing error was corrected. Period 2 includes 320 days of leap-year 2028, not 319 days on a 365-day denominator. Correcting it increases the probability-weighted value from **$340.58 to $340.72 per share D**, a **$0.14** increase. Outcomes and probabilities are unchanged.

No outside forecast, fair value, price target or market quotation entered the DCF. Outside research implies faster margin recovery than the model, but Humana’s primary disclosures are not sufficiently quantitative to establish that the model’s representative path is wrong.

Valuation date: **November 15, 2026**. Security: Humana Inc. common stock, NYSE **HUM**. Amounts are USD millions except per-share figures and ratios.

Labels: **S** sourced fact; **D** derived calculation; **J** judgment.

## Source quality and alignment

Sources were ranked as follows:

1. **Primary:** SEC filings, Humana releases and prepared remarks, CMS records. These settle facts and model changes.
2. **Independent analyst research:** Morningstar. Useful outside thesis, but its full HUM model was inaccessible.
3. **Aggregator:** FactSet estimates displayed by Humana Investor Relations. Good coverage and estimate counts, but contributor composition and forecast adjustments are opaque.
4. **News and trade press:** Axios and healthcare trade publications. Used to identify topics, then checked against primary evidence.
5. **Blog/automated research:** MCH Analysis and similar pages. Useful only as disagreement leads; its load-bearing inputs contained filing contradictions.

The full Leerink benefit-design report reported by Axios and Morningstar’s complete HUM model were inaccessible optional reports, creating a coverage gap. Public analyst price targets were excluded.

## Findings and corrections

### C1 — Period 2 used the wrong leap-year fraction

Period 2 runs from November 16, 2027 through November 15, 2028:

`46/365 × FY2027 + 320/366 × FY2028`

The refute schedule still used:

`46/365 × FY2027 + 319/365 × FY2028`

Correcting the blend and rolling subsequent periods from the corrected base raises weighted value by **$0.1371/share D**. This is the only applied finding.

| Outcome | Refute value | Corrected value | Effect |
|---|---:|---:|---:|
| O1 | $554.99 | **$555.20** | **+$0.21** |
| O2 | $367.64 | **$367.78** | **+$0.15** |
| O3 | $276.30 | **$276.41** | **+$0.11** |
| O4 | $139.49 | **$139.56** | **+$0.07** |
| O5 | $0.00 | **$0.00** | $0.00 |
| **Weighted** | **$340.58** | **$340.72** | **+$0.14** |

The complete decimal calculation is in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261115T074401Z-6999/workings/05-compare-consensus.ps1).

### C2 — Consensus expects substantially faster margin recovery

Humana’s investor-relations site displays FactSet consensus means for revenue and both adjusted and GAAP EPS. The page’s separately labeled “Net Income” series is adjusted rather than GAAP: its FY2025 actual corresponds to Humana’s adjusted EPS. I therefore derived comparable GAAP and adjusted net income from the respective EPS series using the model’s fixed **121 million shares D**. [Humana Investor Relations/FactSet, “Earnings Estimates,” Analyst Forecasts—EPS, GAAP EPS, Net Income and Sales tables](https://humana.gcs-web.com/analyst-coverage/earnings-estimates), retrieved 2026-11-15 02:52 CST.

The highest-probability O2 path is well below consensus:

- Period 1 adjusted consensus is **$1,442.8 million NI / $11.92 EPS D**, versus O2 at **$(116.5) million / $(0.96) D**.
- Period 2 adjusted consensus is **$3,862.7 million / $31.92 D**, versus O2 at **$2,937.2 million / $24.27 D**.
- Consensus revenue exceeds O2 by **$10.60 billion in period 1** and **$17.59 billion in period 2 D**.

Primary evidence supports improvement but does not settle its amount. Management said 2027 individual MA should improve materially and be “well into” profitability, while explicitly declining to quantify the margin because retention and membership mix remained unknown. [Humana, Q3 2026 earnings-call transcript, pp. 6–7, 2027 margin Q&A](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9), retrieved 2026-11-15 02:52 CST. Management maintained a sustainable individual-MA pretax-margin target of at least 3% for 2028, not 2027. [Humana, Q3 2026 prepared remarks, Executive Summary](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm), retrieved 2026-11-15 02:55 CST.

Therefore, the disagreement is **unresolved J**. Consensus cannot determine an outcome assumption under the policy, and the primary evidence does not reproduce consensus’s margins.

### C3 — An outside DCF contains material balance-sheet and guidance errors

MCH Analysis reports a **$194 triangulated value**, a **$219 scenario value** and a **$465 five-year DCF**, using an 8.5% WACC, 20× terminal multiple and claimed $9.624 billion net cash. [MCH Analysis, “Humana Inc. Research,” Valuation Triangulation and Assumption Register](https://www.mchanalysis.com/research/hum-research-2026.html), retrieved 2026-11-15 02:56 CST.

Its factual base conflicts with primary evidence:

- It labels **$148.2 billion revenue and $9.1 EPS** as company guidance. Humana’s current guidance is at least **$160 billion revenue S**, **$15.09 GAAP EPS S** and **$9.50 adjusted EPS S**. [Humana, Q3 2026 detailed earnings release, pp. 2 and 13](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved 2026-11-15 02:55 CST.
- It treats consolidated cash and investments as net cash available to owners. Humana reported **$6.935 billion cash, $18.174 billion current investment securities, $949 million short-term debt and $11.555 billion long-term debt S**, but only **$0.5 billion** of cash and short-term investments was at the parent, and subsidiary transfers are regulated. [Humana Q3 2026 Form 10-Q, balance sheet and Liquidity—Regulatory Requirements](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved 2026-11-15 02:58 CST.

Importing only its claimed net-cash convention would add **$79.31/share D**, but this would misclassify regulated operating assets and conflict with the model’s levered owner-cash convention. The outside model is rejected.

### C4 — Morningstar’s $502 value represents a more favorable operating distribution

Morningstar raised its HUM fair value from $350 to **$502 S**, assigned a narrow moat, and said the revision moved assumptions toward its prior bull case of significant MA margin improvement. [Morningstar, “10 Stocks With the Largest Fair Value Estimate Increases During Q3 Earnings,” Humana section](https://www.morningstar.com/stocks/10-stocks-with-largest-fair-value-estimate-increases-during-q3-earnings-2), retrieved 2026-11-15 02:54 CST.

The **$161.28/share D** spread over this model’s $340.72 weighted value cannot be bridged reliably: Morningstar did not publicly disclose the HUM discount rate, explicit horizon, terminal return, share count or scenario weights. The operational thesis is represented by O1 and O2, but no primary evidence supports replacing this run’s unconditional probabilities with Morningstar’s implicit weighting. Disposition: **unresolved, not applied**.

### C5 — Newly public partnerships do not yet support a forecast change

Two operating announcements were absent or underdeveloped in the earlier outside-topic table:

- Humana, Evolent and American Oncology Network launched an oncology model in clinics across eight states, replacing traditional authorization for many therapies with clinical pathways and performance reporting. No covered-member count, savings, fees or financial target was disclosed. [Humana, “New oncology model…,” November 10, 2026](https://policy.humana.com/news-and-resources/news-press/2026/new-oncology-model-from-humana--evolent-and-american-oncology), retrieved 2026-11-15 02:57 CST.
- Humana and athenahealth expanded electronic prior authorization across athenahealth’s network. September activity covered nearly 35,000 transactions from over 6,000 providers, with more than 70% completed without further information; the announcement supplied no comparative cost, denial, decision-time or retention outcome. [athenahealth/Humana, “Expand Electronic Prior Authorization Capabilities Nationwide,” November 3, 2026](https://www.athenahealth.com/about/press-releases/humana-athenahealth-expand-electronic-prior-authorization), retrieved 2026-11-15 02:57 CST.

Both can condition O1/O2’s administrative efficiency and O3’s member/provider experience. Neither is yet a distinct causal outcome or a quantified reason to change probability.

### C6 — Outside “narrow moat” labels do not support a higher terminal return

Morningstar and MCH characterize Humana as narrow-moat, citing MA scale, Stars and CenterWell integration. The primary evidence establishes current Stars standing and a substantial installed care platform, but does not demonstrate an enduring enterprise-wide unit-cost advantage or captive demand sufficient to support returns above the hurdle beyond period 10. Stars economics remain subject to annual ratings, benefit reinvestment, membership mix and approximately 30% sharing with capitated providers. [Humana Q3 2026 call, Stars Q&A, pp. 9–10](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9), retrieved 2026-11-15 02:52 CST.

Because the corrected model already limits terminal incremental return to `r`, rejecting the broader outside moat claim has **$0.00/share effect D**.

## Consensus interpretation

The FactSet 2026 GAAP estimate set is internally difficult to align:

- Actual 9M2026 GAAP EPS was **$16.84 S** and company FY2026 guidance was at least **$15.09 S**, implying Q4 GAAP EPS of at least approximately **$(1.75) D** before unestimated future valuation changes.
- FactSet’s Q4 GAAP mean is **$(7.42) S**.
- FactSet’s adjusted Q4 mean of **$(7.58) S** is consistent with the company’s adjusted guidance: `$9.50 − $17.17 ≈ $(7.67) D`.

Humana cautions that future put/call valuation and value-creation items could change GAAP guidance. Its reconciliation names intangible amortization, put/call changes, transformation costs, impairments and the BlackRock option liability. [Humana Q3 2026 detailed release, GAAP-to-adjusted reconciliation and footnotes](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), retrieved 2026-11-15 02:55 CST.

Accordingly, the adjusted consensus is the more useful operating diagnostic, while the required gap table begins with GAAP consensus and separately identifies the aggregate GAAP-versus-adjusted basis.

## Required comparison tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Re-basing consensus exposed that model period 2 used `319/365` of FY2028. The period ending 2028-11-15 contains `320/366` of leap-year 2028. Correct that fraction and roll later periods from the corrected base. | **Confirmed** | **Yes** | O1 **+$0.21**, O2 **+$0.15**, O3 **+$0.11**, O4 **+$0.07**, O5 **$0.00**; weighted **+$0.14 D**. |
| C2 | Outside discrepancy | Humana-hosted FactSet adjusted consensus implies P1/P2 EPS of $11.92/$31.92 versus O2 at $(0.96)/$24.27. Management supports material 2027 improvement but declined to quantify the margin or membership mix. | **Unresolved** | No | Cannot compute a valuation effect without replacing the revenue, margin, reinvestment, financing and terminal paths; consensus is not primary evidence. |
| C3 | Outside discrepancy | MCH’s $194 blended value and $465 DCF use incorrect company guidance and treat regulated consolidated cash/investments as owner net cash. Latest filing and guidance reject those inputs. | **Rejected** | No | Isolated claimed-net-cash convention: **+$79.31 for every outcome and weighted value, diagnostic estimate**; not applied because it misclassifies operating/regulatory assets. |
| C4 | Outside discrepancy | Morningstar’s $502 fair value assumes significant margin improvement and a narrow moat, but its HUM discount rate, horizon, terminal return, share count and scenario weights were inaccessible. | **Unresolved** | No | Raw weighted-value spread **+$161.28 D**; outcome-specific effects cannot be computed from disclosed information. |
| C5 | Outside discrepancy | Oncology and athenahealth partnerships were missing or under-argued. Primary announcements disclose implementation scale but no savings, fees, covered-member economics or retention result. | **Rejected as a model discrepancy** | No | Cannot compute; financial effects and relevant population are undisclosed. |
| C6 | Outside discrepancy | Outside narrow-moat labels treat scale, Stars and integration as durable barriers. Primary evidence does not establish an enterprise-wide terminal excess return, and the model already sets terminal incremental return no higher than `r`. | **Rejected** | No | **$0.00 for every outcome and weighted value**. |

### Consensus

Consensus periods are rebased as:

- P1: `46/92 × Q4 2026 + 319/365 × FY2027`
- P2: `46/365 × FY2027 + 320/366 × FY2028`

Consensus net income is derived from EPS using **121 million shares**.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-15 | FactSet consensus—GAAP | **170,950.722 D** | **1,297.034 D** | **$10.7193 D** |
| P1, ending 2027-11-15 | FactSet consensus—adjusted diagnostic | **170,950.722 D** | **1,442.807 D** | **$11.9240 D** |
| P1, ending 2027-11-15 | Probability-weighted model | **158,676.460 D** | **(458.042) D** | **$(3.7855) D** |
| P1, ending 2027-11-15 | O2 Bid recovery | **160,355.274 D** | **(116.547) D** | **$(0.9632) D** |
| P2, ending 2028-11-15 | FactSet consensus—GAAP | **184,831.109 D** | **3,805.331 D** | **$31.4490 D** |
| P2, ending 2028-11-15 | FactSet consensus—adjusted diagnostic | **184,831.109 D** | **3,862.659 D** | **$31.9228 D** |
| P2, ending 2028-11-15 | Probability-weighted model | **164,001.391 D** | **2,216.954 D** | **$18.3219 D** |
| P2, ending 2028-11-15 | O2 Bid recovery | **167,242.849 D** | **2,937.223 D** | **$24.2746 D** |

### Gaps

The gap is FactSet GAAP consensus net income less O2 normalized common net income.

“Basis” is the aggregate FactSet GAAP-minus-adjusted difference. Humana identifies the possible adjustment categories, but FactSet does not publish item-level forward amounts. “Scale” applies O2’s net margin to the consensus-minus-O2 revenue difference. “Margin” is the exact residual.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **1,413.581 D** | **(145.774) D** | **(7.701) D** | **1,567.055 D** |
| P2 | **868.108 D** | **(57.328) D** | **308.896 D** | **616.540 D** |

Both decompositions add exactly to the stated gap with zero decimal residual.

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 benefit cuts and plan exits | O2/O3 | Already weighed. Leerink commentary reported broad cuts; Humana confirms selective exits and margin-prioritized bids. [Axios, September 10, 2026](https://www.axios.com/2026/09/10/medicare-advantage-benefit-cuts-2027) | Successful repricing supports O2; unexpectedly severe attrition with retained-book profitability supports O3. |
| AEP retention and membership mix | O1/O2/O3 | Already weighed. Sales and exited-plan recapture were ahead, but management lacked final retention. [Humana Q3 call, pp. 6–8](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9) | Final enrollment determines scale and 2027 margin; no current change. |
| 2027 medical and Part D trend | O2/O4 | Already weighed. Humana expects 8%–9% total trend and 14%–15% Part D trend, incorporated in bids. [Humana Q3 call, p. 7](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9) | Trend within bids supports O2; sustained excess supports O4. |
| 2028 Stars economics | O1/O2 | Already weighed. Final member-weighted rating was 4.17 and exceeded the top-quartile goal. [Humana October 9, 2026 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/49071/000004907126000057/hum-20261009.htm) | Conditions O1/O2; not an independent outcome because benefit reinvestment, provider sharing and membership determine retained economics. |
| CenterWell/BlackRock clinic JV | O1 and financing in all outcomes | Already weighed; ownership percentage, fees and accounting allocation remain undisclosed. | Could change CenterWell presentation, equity losses, NCI and financing; not computable. |
| Oncology authorization model | O1/O2 | **Absent previously.** Initial AON implementation in eight states; no financial terms or member count. | Conditions care quality and medical-cost control only after measurable savings and scale. |
| athenahealth electronic authorization | O1/O2/O3 | **Under-argued previously.** Transaction count and workflow completion disclosed; no cost or retention comparison. | Could reduce administrative cost and provider friction; no quantified adoption. |
| Risk adjustment, RADV and prior-authorization rules | O3/O4/O5 | Already weighed. These affect reimbursement, operating costs and member/provider experience. | Ordinary pressure belongs in O4; only a capital or funding consequence enters O5. |
| November debt tender | Financing in all outcomes | Results and funding were unavailable at the valuation date. [Humana, November 9 tender announcement](https://humana.gcs-web.com/news-releases/news-release-details/humana-commences-offers-purchase-cash-certain-its-outstanding) | Could alter debt maturity and interest paths; no adjustment until accepted principal and funding are known. |
| December 10 investor update | All operating outcomes | Evidence event, not a business mechanism. Management will update the 2028 framework. [Humana Q3 prepared remarks](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm) | May resolve 2027/2028 margin, Stars reinvestment and CenterWell economics; no current change. |

### Bridge

Each effect starts independently from the corrected **$340.7155/share** weighted value. These are diagnostics, not adopted changes.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| MCH five-year DCF | Discount rate `9.56% → 8.50%`, holding corrected owner cash and terminal cash flow fixed | **+$69.02 D** | — |
| MCH Gordon cross-check | Terminal growth `3.00% → 2.50%`, with terminal reinvestment and borrowing changed consistently | **$(5.70) D** | — |
| MCH balance-sheet bridge | Excess assets `$28m → claimed $9.624bn net cash` | **+$79.31 D** | Rejected: regulated operating assets are included in the claimed net cash. |
| MCH DCF | Ten-year Gordon horizon → five-year 20× exit terminal | — | The report does not identify the terminal multiple’s precise cash-flow or profit base sufficiently to reproduce it from this model. |
| MCH share count | 121m → 121m | **$0.00** | — |
| MCH SBC convention | Constant shares → stated 1.5% dilution | **$(5.04)** if charged once; **$(24.44)** if compounded for five years D | Exact treatment is internally ambiguous: the report says both 1.5% per year and “charged once.” |
| Morningstar $502 fair value | Margin recovery/narrow-moat method | — | HUM discount rate, horizon, terminal return, share count and scenario weights inaccessible. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Care flywheel | **18% J** | **$555.20 D** |
| O2 | Bid recovery | **44% J** | **$367.78 D** |
| O3 | Profitable retreat | **22% J** | **$276.41 D** |
| O4 | Claims outrun bids | **13% J** | **$139.56 D** |
| O5 | Capital intervention | **3% J** | **$0.00 D** |
| **Total / weighted value** |  | **100%** | **$340.72 D** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| C1 | O1 | 18% → 18% | $554.99 → **$555.20** |
| C1 | O2 | 44% → 44% | $367.64 → **$367.78** |
| C1 | O3 | 22% → 22% | $276.30 → **$276.41** |
| C1 | O4 | 13% → 13% | $139.49 → **$139.56** |
| C1 | O5 | 3% → 3% | $0.00 → **$0.00** |
| C1 | Weighted | 100% → 100% | $340.58 → **$340.72** |