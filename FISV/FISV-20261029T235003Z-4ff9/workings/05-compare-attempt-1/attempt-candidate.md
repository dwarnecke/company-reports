# FISV — Compare

**Valuation date and information cutoff:** 2026-10-29, America/Chicago. Fiserv scheduled Q3 results for 2026-11-03, outside the cutoff. No market quote, rating, price target, reverse DCF, or desired result enters the model.

## Conclusion

One discrepancy is adopted. Treasury’s latest observation available at the valuation date was a **5.05% nominal 10-year par yield on 2026-10-28**, not the 4.98% previously used. Damodaran’s latest monthly adjusted-payout ERP was **4.20% on 2026-10-01**.

```text
Known calculator test: 2 + 3 = 5
r = 0.0505 + 0.0420
  = 0.0925
  = 9.25%
```

This correction reduces the probability-weighted scenario value from **$81.59 to $80.91 per share**. No operating path, partition test, outcome, or probability changes.

Because Refute capped O1’s terminal return on new capital at `r`, O1 terminal growth moves mechanically from about 1.765% to **1.778846%**. The higher discount rate nevertheless reduces O1’s value.

No outside business disagreement is adopted. Consensus estimates are internally mixed, Morningstar’s broader scale-moat claim lacks a demonstrated rival barrier, and JANA’s larger savings target remains an unsupported proposal.

## Sources and quality ranking

Retrieved 2026-10-29, 20:15–20:54 CDT. Quality ranks from highest to lowest: primary government/SEC/company evidence; named analyst and Reuters research; consensus aggregators; automated models; forums.

| Code | Quality | Source and precise locator | Use |
|---|---|---|---|
| P0 | Primary—company | Fiserv, [Investor Relations](https://investors.fiserv.com/), Upcoming Events | Establishes Q3 results were unavailable at cutoff. |
| P1 | Primary—government | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&field_tdr_date_value_month=202610&type=daily_treasury_yield_curve), table header and 2026-10-28 row, lines 562–568 and 587 | 10-year nominal yield 5.05%. |
| P2 | Primary—author dataset | Aswath Damodaran/NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), Equity Risk Premiums, line 13 | 2026-10-01 adjusted-payout ERP 4.20%. |
| P3 | Primary—SEC/company | Fiserv, [Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/798354/000079835426000028/fisvq226earningsrelease.htm), pp. 1–2 and 6, lines 14–70 and 119–152 | Current results, revised guidance, GAAP earnings and shares. |
| P4 | Primary—SEC/company forward statement | Fiserv, [2026 Investor Day transcript](https://investors.fiserv.com/static-files/af17ec6f-4ca7-4261-804c-2fb24b9d2430), pp. 18–20, lines 791–909 | Medium-term targets and Project Elevate economics. |
| P5 | Primary—SEC | Fiserv, [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm), Note 10, lines 834–880; Note 17 | Debt, covenant compliance and investigations. |
| P6 | Primary—SEC | Fiserv, [October 23 Form 8-K](https://www.sec.gov/Archives/edgar/data/798354/000119312526429481/d86517d8k.htm), Item 5.02, lines 91–95 | Raj Seshadri’s board appointment. |
| P7 | Primary—company | Fiserv, [Commerce Hub global availability](https://investors.fiserv.com/news-releases/news-release-details/fiserv-simplifies-cross-border-commerce-commerce-hubtm), lines 27–46 | Live product, named user and processing scale. |
| P8 | Primary—company/partner | Fiserv, [agentOS launch](https://investors.fiserv.com/news-releases/news-release-details/fiserv-launches-agentos-operating-system-agentic-ai-banking), lines 26–64; [OpenAI collaboration](https://investors.fiserv.com/news-releases/news-release-details/fiserv-forms-strategic-collaboration-openai-bring-ai-how-fiserv), lines 26–41 | Beta users and prospective collaboration; no disclosed economics. |
| O1 | Named independent analyst; non-primary | Morningstar, [Financial Services: Tough Year Continues](https://www.morningstar.com/stocks/financial-services-tough-year-continues-sector), Fiserv subsection; [company report](https://www.morningstar.com/company-reports/1498144-fiserv-can-get-back-on-track-over-time) | $106 fair value, narrow moat, high uncertainty and recovery thesis. Full model was gated. |
| O2 | Automated model; low quality | Fundamentalytics, [Fiserv Stock Analysis](https://fundamentalytics.com/stocks/fisv/), lines 177–208 | $5.1bn FCFF, 8.5% rate, 2.5% terminal growth and ~$110 DCF output. |
| O3 | Consensus aggregator; medium/low | Simply Wall St, [Earnings and Revenue Growth Forecasts](https://simplywall.st/stocks/us/diversified-financials/nasdaq-fisv/fiserv/future), lines 432–441 | FY2026–2028 revenue and earnings estimates from 17–28 analysts. |
| O4 | Consensus aggregators; medium/low | StockAnalysis/S&P Global, [Financial Forecast](https://stockanalysis.com/stocks/fisv/forecast/), lines 142–192; Zacks, [Detailed Estimates](https://stage.zacks.com/stock/quote/FISV/detailed-earning-estimates), lines 503–530 | Establishes published EPS consensus is adjusted/non-GAAP. |
| O5 | Advocate/trade press | Reuters, [JANA cost-cut and Palantir proposal](https://www.streetinsider.com/Reuters/Exclusive-Activist%2BJana%2Bpushes%2BFiserv%2Bto%2Baccelerate%2Bcost%2Bcuts%2Band%2Btap%2BPalantir/27110638.html); JANA, [July board letter](https://finance.yahoo.com/markets/stocks/articles/jana-partners-sends-letter-fiserv-140000973.html) | Leads on cost cuts, asset review and governance. |
| O6 | Forums; lowest quality | Reddit, [turnaround discussion](https://www.reddit.com/r/ValueInvesting/comments/1xcvq64/fiserv_is_insane/) and [erosion discussion](https://www.reddit.com/r/ValueInvesting/comments/1w4bvwp/fisv_one_year_since_the_last_collapse_and_still/) | Contrary leads only; no probability inputs. |

Full current sell-side models were unavailable. Their price targets are excluded. Morningstar’s company-specific discount rate, detailed forecast, share count and terminal assumptions were gated.

## Period-1 and period-2 consensus comparison

Simply Wall St calls its forecast line “earnings,” while its historical series equals filed GAAP net income. Treating the forecasts as GAAP common net income is therefore a judgment. Calendar-year estimates are interpolated evenly through each year:

```text
P1 consensus NI = (2,501×64 + 2,791×301) / 365
                = 2,740.15
P1 consensus EPS = 2,740.15 / 532.866721
                 = 5.14

P2 consensus NI = (2,791×64 + 3,097×302) / 366
                = 3,043.49
P2 consensus EPS = 3,043.49 / 532.866721
                 = 5.71
```

| Period | End date | Model revenue | Rebased consensus revenue | Model GAAP NI | Rebased consensus earnings | Model EPS | Consensus EPS on run shares |
|---|---|---:|---:|---:|---:|---:|---:|
| P1 | 2027-10-29 | $21,264.95m | $20,104.36m | $2,682.45m | $2,740.15m | $5.03 | $5.14 |
| P2 | 2028-10-29 | $21,762.37m | $20,775.37m | $2,960.51m | $3,043.49m | $5.56 | $5.71 |

The model is **5.8% and 4.8% above** consensus revenue but **$57.70m and $82.98m below** consensus earnings. This has no unambiguous owner-cash direction: the consensus combines less revenue with greater profitability, while comparable D&A, capex, working-capital and advance-funding schedules are unavailable.

StockAnalysis and Zacks’ FY2026 EPS of $7.24–$7.26 and FY2027 EPS of $7.96–$8.07 are adjusted/non-GAAP and were not compared with modeled GAAP EPS.

## Outside theses tested

Morningstar’s $106 fair value is **$25.09 above** the corrected scenario value. This is an outside-result difference, not corroboration or a model effect. Its operating thesis principally maps to O2.

Morningstar also claims merchant-acquiring and issuer-processing scale cost advantages. Fiserv’s Investor Day supports scale, fixed-cost leverage and potential margin benefits, but does not demonstrate lower unit costs versus rivals or a barrier preventing rivals from achieving comparable costs. The claim therefore does not restore companywide terminal excess returns. Doing so mechanically would add **$4.65 to O1 and $0.65 to the weighted value**, but this is not applied.

Fundamentalytics uses FCFF after an interest addback, an 8.5% firm rate, 2.5% terminal growth and debt subtraction. These conflict with the policy’s owner-cash convention and primary-source hurdle. Its ~$110 output is **$29.09 above** the corrected scenario value. The convention bridge below is diagnostic only.

JANA proposes $1.25bn of 2029 savings and Palantir deployment. Fiserv’s filed plan supports only **$500m net savings**, says transformation cost approximates annual run-rate savings and documents continuing technology and service investment. No signed Palantir engagement was found.

A deliberately favorable calculation—$750m incremental pre-tax savings, 20% tax, no implementation cost, no revenue harm and no growth—would add **$10.20/share beginning in P3** or **$9.34 beginning in P4**. Those assumptions are unsupported, so the effect is not applied.

Refute’s unresolved limitations remain unresolved at the corrected rate:

- Recurring financed additions equal to 0.853% of revenue: **$76.71**, or **−$4.20**.
- 21.5% tax from P3: **$79.44**, or **−$1.47**.
- Both together: **$75.24**, or **−$5.67**.
- P9 ratios held in the terminal: **$96.70**, or **+$15.79**.
- O4 remains bounded by $0 if distress occurs and $64.06 under the conservative 3.70× proxy floor, versus selected $20.25.

No outside source supplies the missing financed-addition recurrence, covenant EBITDA, GAAP tax or terminal-reinvestment evidence.

## Partition check

The partition remains unchanged, with periods ending October 29, 2027–2036. At P10:

1. Test absorbing O5 distress.
2. Test O1 platform scale, growth and owner-cash margin.
3. Test O4 documented displacement and impairment.
4. Test O2 evidenced repair, growth and owner-cash margin.
5. Assign O3 to every residual future.

Cross-cutting regulation, cyber, macroeconomic events, litigation, asset sales, AI partnerships and governance changes follow the outcome their observable consequences satisfy. All ten outcome pairs remain non-overlapping, and O3 remains exhaustive.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied or not |
|---|---|---|---|---|---|
| P1 Treasury + P2 Damodaran (primary) | Refute used 9.18%; newest inputs require 9.25%. | **Adopt.** | P1 October 28 row; P2 October 1 ERP. | O1 −$1.25; O2 −$0.90; O3 −$0.49; O4 −$0.06; O5 $0; weighted **−$0.69** from unrounded values. | **Applied** |
| O3 consensus aggregator | Consensus has less revenue but more GAAP earnings in P1/P2. | **Unresolved.** Forecasts are non-primary and cash-flow direction is mixed. | O3 annual forecasts; P3 supplies no 2027–2028 GAAP forecast. | Indeterminate without matching reinvestment schedules. | Not applied |
| O1 Morningstar | $106 fair value, stable margins and consolidated scale moat. | **Reject as a model change.** | P4 shows scale but not an unmatchable unit-cost barrier. Full Morningstar model is gated. | Outside gap +$25.09. Restoring O1 terminal excess return: O1 +$4.65; weighted +$0.65. | Not applied |
| O2 Fundamentalytics | ~$110 DCF using FCFF, 8.5% and 2.5% terminal growth. | **Reject as an assumption source; bridge diagnostically.** | O2 lines 177–208 versus P1–P2 policy evidence. | Outside gap +$29.09; convention effects below. | Not applied |
| O5 JANA/Reuters | $1.25bn savings and Palantir versus company’s $500m plan. | **Reject.** Proposal, not company guidance or a contract. | O5 versus P4 pp. 19–20. | Favorable no-cost diagnostic +$9.34 to +$10.20. | Not applied |
| O2/O3 raw-FCF presentations | CFO-based FCF does not address financed additions. | **Unresolved.** Outside presentation does not establish recurrence. | Refute established $178m TTM additions, not a ten-year rate. | O1 −$3.21; O2 −$5.30; O3 −$4.17; O4 −$3.07; weighted −$4.20. | Not applied |
| Sell-side targets and forum DCFs | Materially different target values. | **Reject from DCF by rule.** | Full models unavailable; forum assumptions unverified. | No model effect. | Not applied |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| JANA savings target and Palantir | O2, O3, O4 | Specific proposal was missing; Project Elevate was already weighed. Only $500m is company-supported. | Could lift margins, but service or implementation damage could move repair toward O4. |
| Full portfolio review/debit sale | O3; conditions all IDs | Already weighed. No signed debit sale, price or proceeds. | Signed terms would require rebuilding segment cash flows and separately valued assets. |
| Raj Seshadri appointment | O2, O3, O4 | Previously absent; confirmed by P6. | Mild governance evidence, insufficient to establish operating repair. |
| agentOS and OpenAI/AWS | O1 or O2 | Missing as a named topic. Six co-developers and two beta users; no disclosed economics. | Scaled paid adoption could support O1’s platform-scale test; pilots cannot. |
| Commerce Hub/Mastercard | O1; otherwise O2/O3 | Already weighed. Global availability and several billions of processing are established. | Larger disclosed active volume, attach and owner-cash margins could support O1. |
| Clover five-million-device milestone | O1, O3, O4 | Already weighed. Cumulative shipments are not active users, retention or revenue. | Only active-base, attach and attrition economics affect outcomes. |
| Consensus low growth/better earnings | O2/O3/O4 | Matching-basis comparison exposes conflicting assumptions. | Primary 2027–2028 guidance or reported margins could alter paths; consensus cannot. |
| Investigations/refinancing | O4/O5 | Already weighed; no new primary event. | A qualifying waiver or default remains absorbing O5. |
| Customer and employee complaints | O2/O4 | Already weighed, low quality; no material claim newly verified. | Verified displacement affects O4; anecdotes do not. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Fundamentalytics | Corrected policy scenario value | **$80.91** | — |
| Fundamentalytics | Common owner cash → FCFF through after-tax interest addback, then subtract $27,839m debt; retain 9.25% | **−$24.01 → $56.90** | Deliberately changes only the capital-claim convention; not a standalone fair value. |
| Fundamentalytics | Firm rate 9.25% → 8.5% | **+$10.53 → $67.43** | — |
| Fundamentalytics | Terminal growth → 2.5% for O1–O3 | **+$6.34 → $73.77** | O4 has zero P10 net reinvestment and cannot fund 2.5%; O5 has no terminal value. |
| Fundamentalytics | Explicit horizon remains ten years | **$0.00 → $73.77** | — |
| Fundamentalytics | Published DCF output ~$110 | Residual **+$36.23** | Its starting FCFF, deterministic path, reinvestment, share count and claim roll-forward cannot be reproduced from the summary. |
| Morningstar | Company-specific rate, horizon, moat life, share count and terminal RONIC | — | All gated. The +$25.09 outside-value gap is not applied. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 0.14 | **$143.76** |
| O2 | Operational repair | 0.40 | **$99.04** |
| O3 | Cash harvest | 0.28 | **$64.74** |
| O4 | Franchise erosion | 0.15 | **$20.25** |
| O5 | Capital distress | 0.03 | **$0.00** |
| **Probability-weighted scenario value** |  | **1.00** | **$80.91** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Correct Treasury observation and hurdle from 9.18% to 9.25%; reset terminal RONIC cap to corrected hurdle | O1 | 0.14 → 0.14 | $145.01 → **$143.76** |
| Correct Treasury observation and hurdle | O2 | 0.40 → 0.40 | $99.95 → **$99.04** |
| Same | O3 | 0.28 → 0.28 | $65.23 → **$64.74** |
| Same | O4 | 0.15 → 0.15 | $20.31 → **$20.25** |
| Same; equity floor remains binding | O5 | 0.03 → 0.03 | $0.00 → **$0.00** |
| Corrected hurdle; no outside business discrepancy adopted | Weighted | 1.00 → 1.00 | $81.59 → **$80.91**; unrounded effect **−$0.69** |