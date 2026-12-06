# LPLA — Compare

No outside disagreement warrants changing the refute-stage model. The corrected probability-weighted value remains **$368.52 per share**.

Outside consensus is materially above both the probability-weighted model and O2, but approximately 42%–52% of the O2 net-income gap is explained by consensus excluding acquired-intangible amortization. The remaining difference is principally a higher outside margin forecast that management has not supplied enough guidance to verify.

Morningstar’s $543 analyst fair value rests on a wide-moat, single-central-path framework. Primary evidence supports migration-related switching costs, but not Morningstar’s wide-moat classification. Moreover, the present model already assumes terminal excess returns forever; replacing that convention with Morningstar’s finite moat fade would reduce, not increase, the valuation.

No market quote, rating or price target entered an outcome, probability, forecast assumption or DCF.

## Outside-research coverage and quality

| Rank | Source | Quality | Information available | Limitation |
|---:|---|---|---|---|
| 1 | LPL filings, presentations and management call | Primary | Financial statements, guidance, Commonwealth economics, cash and recruiting evidence | Management forward statements remain unobserved |
| 2 | Morningstar Q4 2026 analyst research | Independent analyst research | $543 fair value, wide moat, mid/high-single-digit NNA thesis and cash-sweep risk | Abbreviated report omits LPLA forecast schedules, WACC and share count |
| 3 | QDD Research | Data aggregator | FY2026–FY2028 revenue and normalized EPS consensus, dated November 5 | Analyst identities, weighting and detailed adjustment basis undisclosed |
| 4 | Twelve Data/Yahoo-derived estimates | Data aggregator | FY2026–FY2027 revenue and normalized EPS; analyst counts | FY2028 unavailable; different contributor set |
| 5 | Levin Capital Strategies | Independent blog/proposed research | FY2027 adjusted EPS thesis and explicit cash-sweep, retention and recruiting risks | Proposed rather than final; not a sell-side report |
| 6 | Morningstar quantitative rating through Market Matters | Quantitative reseller | $371.34 quantitative fair value as of November 11 | Proprietary parameters unavailable |
| 7 | GLS Equity | Automated blog valuation | $498.45 average of nine automated models | Forecasts, discount rates and model weights unavailable |
| 8 | Practitioner forums | Social discussion | Service, transition and cash-management leads | Anonymous, self-selected and unverifiable |

Full current reports from the sell-side analysts participating on the Q3 call—including Wolfe, Goldman Sachs, Wells Fargo, Bank of America, Jefferies, JPMorgan, BMO, UBS, Barclays, William Blair, Cowen and Raymond James—were not publicly accessible. That is a coverage gap; the consensus aggregators do not substitute for their underlying models.

## Consensus alignment

QDD’s November 5 consensus was selected because it provides all three required fiscal years:

| Fiscal year | Revenue | Normalized EPS |
|---|---:|---:|
| 2026 | $20,832m | $23.52 |
| 2027 | $23,535m | $29.55 |
| 2028 | $26,234m | $34.91 |

QDD’s reported 2025 normalized EPS of $20.09 exactly equals LPL’s published 2025 adjusted EPS. LPL defines adjusted EPS as GAAP net income plus the after-tax effect of acquired-intangible amortization, acquisition costs and specified unusual items. It does **not** add back SBC. Thus the comparison retains SBC on both sides. [QDD, “Estimates and valuation,” fiscal-year table](https://www.qddresearch.com/us/lpla/); [LPL Q3 presentation, “Adjusted EPS and Adjusted Net Income,” pp. 3 and 34](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d).

Consensus was rebased using exact calendar-day portions and the model’s constant 78.178413 million shares:

```text
Period 1 revenue
= FY2026 × 46/365 + FY2027 × 319/365
= $23,194.35m

Period 2 revenue
= FY2027 × 46/365 + FY2028 × 320/366
= $25,902.89m

Normalized net income = rebased normalized EPS × 78.178413m shares
```

The model series retain acquired-intangible amortization, interest and SBC, while normalizing nonrecurring acquisition costs.

## Net-income-gap analysis

The gap is consensus normalized net income less O2 net income.

The basis adjustment estimates acquired-intangible amortization using its TTM proportion of total D&A:

```text
TTM intangible amortization / total D&A
= $293.208m / $731.176m
= 40.10%
```

| Period | O2 D&A | Estimated intangible amortization | Tax rate | After-tax basis difference |
|---|---:|---:|---:|---:|
| P1 | 835.55 | 335.06 | 26.5% | 246.27 |
| P2 | 850.96 | 341.24 | 26.3% | 251.50 |

Scale equals the revenue difference multiplied by O2’s net margin. Margin is the exact remainder. It includes genuine operating-margin disagreement plus any future consensus adjustments the aggregator does not disclose.

After removing the identifiable accounting basis, consensus still implies higher net margins:

| Period | Basis-aligned consensus margin | O2 net margin |
|---|---:|---:|
| P1 | 8.64% | 7.38% |
| P2 | 9.36% | 7.59% |

Management’s approximately $415 million Commonwealth run-rate EBITDA target supports earnings growth by Q4 2027, but it is not a consolidated net-income or margin target. There is therefore insufficient primary evidence to replace O2’s margins with consensus. [LPL Q3 prepared remarks, pp. 7–8](https://investor.lpl.com/static-files/4cd249c9-a4ec-400f-8d01-40c4a498a97f).

As a non-applied diagnostic, substituting only the basis-aligned P1–P2 consensus net-income difference into O2 would add **$9.78 to O2** and **$4.40 to weighted value**. It would leave every later-period driver unchanged and therefore is not a complete alternative valuation.

## Outside valuation diagnostics

### Morningstar analyst value

Morningstar’s Q4 2026 outlook assigns LPLA a **$543 fair value, wide moat and high uncertainty**. Its thesis emphasizes resumed mid/high-single-digit organic NNA and client-sweep monetization. [Morningstar, Q4 2026 North America Market Outlook, p. 71](https://arc2.morningstar.com.au/Document/Preview/291853).

Morningstar’s methodology normally uses:

- five to ten explicit forecast years;
- a second-stage fade of RONIC toward WACC;
- approximately 10–15 fade years for wide-moat companies; and
- perpetuity after the fade.

A wide moat means excess returns are expected to endure for at least 20 years. [Morningstar, Equity Research Methodology, “Economic Moat” and “Estimated Fair Value”](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf).

Three bridge diagnostics are possible:

1. **Single central operating path.** Morningstar does not probability-weight five disclosed outcomes. Substituting this model’s O1 path for its probability-weighted value changes $368.52 to **$528.07**, an effect of **+$159.55**. This is only a probability-convention diagnostic.

2. **Finite moat fade.** Holding the corrected schedules through year 10, then fading NOPAT/opening invested capital linearly to `r` over 15 years before perpetuity changes weighted value to **$295.60**, an effect of **−$72.92**. The current model is more generous on moat duration because its terminal excess returns continue perpetually.

3. **Share count.** Morningstar’s rounded $25.98 billion market capitalization and $329.94 reference price imply approximately 78.742 million shares. Applying that count to the run’s equity value changes per-share value to **$365.88**, an effect of **−$2.64**. This is approximate because both Morningstar inputs are rounded and dated September 30.

Morningstar’s company-specific WACC, detailed operating forecast and exact explicit horizon are inaccessible, so the remaining $543 bridge cannot be reproduced.

### Other published values

- Morningstar’s quantitative fair value was **$371.34** as of November 11. Its proprietary statistical inputs are unavailable; the published difference from the model is **+$2.82**, but that is not an evidentiary reason to change anything.
- GLS Equity published **$498.45**, an average of nine automated models. Its model weights and operating assumptions are unavailable.
- Levin Capital proposed approximately **$370** using a 14× FY2027 adjusted-EPS framework and scenario-weighted price cases. That is a pricing exercise rather than an owner-cash DCF and is excluded from the model.

## Topics added or sharpened

### Cash-sweep pricing and AI cash management

Morningstar treats AI-enabled cash management as a major threat to sweep balances. UBS raised the same issue on the Q3 call. Management responded that cash has remained around $5,000 per account, is needed for account operations, and can already be moved easily without AI; it therefore views current sweep balances as near an operational floor. [LPL Q3 call transcript, pp. 12–13](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e).

The AI-specific mechanism is not established, but pricing risk is real. LPL is reviewing cash-sweep, platform-fee and sponsor economics and expects to discuss the review in the first half of 2027. [Q3 call transcript, pp. 9 and 16](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e).

Levin estimates that a 50-basis-point sweep-yield reduction would cost about $2.50 of EPS. That outside estimate can be reproduced from primary inputs:

```text
$53.8bn bank-sweep balances × 0.50%                 $269.00m pretax
× (1 − 26.5%)                                      $197.72m after tax
÷ 78.178413m shares                                   $2.53 EPS
```

The calculation ignores behavioral changes and balance movement. Its DCF effect cannot be established without the duration and affected outcomes. O2 already assumes pricing offsets broadly balance concessions; O4 and O5 carry progressively worse cash and pricing conditions.

### Institutional timing

Management says institutional contracting and conversion can take several quarters and increasingly expects new wins to benefit 2028. That was already incorporated into O1’s year-two acceleration and O2’s slower path. No signed backlog or disclosed economics justify raising O1’s probability. [Q3 call transcript, pp. 6–8](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e).

### October organic growth

Management expected October organic growth around 3%, affected by seasonal advisory-fee withdrawals and a larger core-LPL attrition item. It explicitly warned against extrapolating individual months. This does not contradict O2’s 5% period-one NNA assumption. [Q3 call transcript, pp. 10–12](https://investor.lpl.com/static-files/40190de2-0799-4030-b669-daa23a3b1a5e).

### Transition assistance

Outside sources continue to identify elevated transition assistance as decisive. Management says the recruiting pipeline has normalized but cannot predict when competitive TA rates will moderate. This is already the causal distinction between O2 and O3, so no new outcome is required.

All sources were retrieved November 15, 2026 by 03:01 CST. Calculations are reproduced in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261115T074123Z-6717/workings/05-compare-consensus.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **QDD data-aggregator consensus:** rebased normalized P1/P2 EPS is $28.79/$34.25 versus O2 $21.19/$24.16. Acquired-intangible amortization explains $246.27m/$251.50m of the NI gaps; the remaining scale and margin differences lack consolidated primary guidance. | Unresolved | No | Replacing only basis-aligned P1–P2 O2 NI: O2 **+$9.78**, weighted **+$4.40**, estimate; O1/O3/O4/O5 not affected by this diagnostic |
| C2 | Outside discrepancy | **Morningstar analyst research:** $543 fair value and wide moat. Switching costs and an O1-like NNA mechanism are supported, but filings also show short-notice advisor termination, advisor ownership of relationships, rival transition subsidies and few entry barriers. LPLA-specific WACC and schedules are inaccessible. | Partly confirmed | No | Morningstar-style 15-year moat fade: O1 −$135.63; O2 −$71.05; O3 −$36.21; O4 −$6.06; O5 $0.00; weighted **−$72.92**, estimate |
| C3 | Outside discrepancy | **Morningstar analyst research and UBS call question:** AI could accelerate movement out of sweep cash. Management says advisors can already move cash without friction and balances are near the operational floor. General pricing risk is real and already conditions O2/O4/O5; the AI-specific mechanism is unproven. | Partly confirmed | No | Valuation effect not computable without duration; a one-year 50bp pricing cut has an estimated **−$2.53 EPS** effect in an affected going-concern path |
| C4 | Outside discrepancy | **Levin Capital proposed research:** FY2027 adjusted EPS of $27.20 versus QDD consensus $29.55, driven by Commonwealth cost timing, recruiting and cash pricing. The source is transparent but proposed, uses a calendar-year adjusted basis and supplies no full forecast statements. | Unresolved | No | Cannot compute a DCF effect without quarterly revenue, reinvestment and GAAP/adjusted bridges |
| C5 | Outside discrepancy | **Morningstar quantitative reseller and GLS automated blog:** published fair values of $371.34 and $498.45 use proprietary or undisclosed inputs. Their disagreement with each other and the model cannot be settled against primary evidence. | Unresolved | No | Cannot compute; no accessible cash-flow schedules, discount rates, moat fades or share-count conventions |

## Consensus

USD millions except EPS.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: 2026-11-16–2027-11-15 | QDD consensus, rebased normalized | 23,194.35 | 2,250.76 | 28.79 |
| P1 | Probability-weighted model | 22,325.24 | 1,564.23 | 20.01 |
| P1 | O2 Competitive balance | 22,460.95 | 1,656.80 | 21.19 |
| P2: 2027-11-16–2028-11-15 | QDD consensus, rebased normalized | 25,902.89 | 2,677.34 | 34.25 |
| P2 | Probability-weighted model | 24,514.04 | 1,724.11 | 22.05 |
| P2 | O2 Competitive balance | 24,874.68 | 1,889.06 | 24.16 |

## Gaps

Consensus normalized NI minus O2 NI, USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **593.96** | 246.27 acquired-intangible amortization, after tax | 54.10 | 293.59 |
| P2 | **788.28** | 251.50 acquired-intangible amortization, after tax | 78.09 | 458.69 |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Commonwealth 83% retention and $415m run-rate EBITDA | O1/O2/O4 | Already weighed; R1 corrected the opening assets | No further effect without actual post-conversion data |
| Institutional wins increasingly benefiting 2028 | O1/O2 | Already weighed; no signed backlog | Earlier or larger wins raise O1 path, but evidence does not support changing probability |
| Elevated transition-assistance competition | O3 | Already the defining O3 mechanism | Higher loan cash or slower amortization reduces owner cash |
| Cash-sweep and platform-fee review | O2/O3/O4/O5 | Present but under-argued quantitatively | 50bp incremental sweep concession is approximately −$2.53 annual EPS before behavior |
| AI-enabled cash migration | O2/O4/O5 | Outside topic added; management disputes an incremental AI effect and identifies an operational floor | Would lower GP yield if demonstrated; no separate outcome supported |
| ICA fixed-rate ladder and interest rates | Conditions all outcomes | 65% fixed-rate mix and 352bp Q3 yield already weighed | Changes timing of rate sensitivity, not outcome structure |
| Cyan productivity | O1/O2/O4 | Existing pilot/rollout; no disclosed cost or retention results | Lower service costs if demonstrated; remains contingent |
| October organic growth around 3% | O2/O4 | One seasonally weak month; management cautioned against extrapolation | No change to annual NNA path |
| Commonwealth service preservation | O1/O4 | Existing decisive question | Actual service and departure data determine branch |
| Cash-sweep litigation and regulation | O4/O5 condition | Already present in filings and outcomes | Larger pricing or settlement effect would move probability toward impaired paths |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar analyst $543 | Replace probability-weighted distribution with O1 single central path | **+$159.55**, to $528.07 | Does not reproduce Morningstar’s operating schedule |
| Morningstar analyst $543 | Replace run shares with approximately 78.742m implied by rounded Morningstar price/market cap | **−$2.64**, to $365.88 | Approximate and dated September 30 |
| Morningstar analyst $543 | Replace perpetual excess returns with 15-year post-P10 RONIC fade to `r` | **−$72.92**, to $295.60 | Morningstar’s exact LPLA fade is undisclosed |
| Morningstar analyst $543 | Replace `r` with Morningstar company-specific WACC | — | WACC undisclosed |
| Morningstar analyst $543 | Replace ten-year explicit horizon with LPLA-specific Morningstar horizon | — | Method allows 5–10 years but LPLA choice is undisclosed |
| Morningstar quantitative $371.34 | Proprietary quantitative fair-value conventions | — | Forecast, discount and moat parameters unavailable |
| GLS Equity $498.45 | Nine-model automated average | — | Individual models and weights unavailable |
| Levin proposed value | 14× FY2027 adjusted EPS and price-case weighting | — | Pricing method cannot be translated into owner cash without forecast statements |

## Change log

None. No outside discrepancy was adopted, and no outcome, probability or value changed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled flywheel | 24% | **$528.07** |
| O2 | Competitive balance | 45% | **$376.29** |
| O3 | Recruiting treadmill | 22% | **$287.12** |
| O4 | Service fracture | 7% | **$132.64** |
| O5 | Funding break | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$368.52** |