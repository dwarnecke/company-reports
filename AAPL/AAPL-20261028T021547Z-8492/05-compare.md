# AAPL comparison

Saved to [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AAPL-20261028T021547Z-8492/compare.md); calculations are reproducible in [compare_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AAPL-20261028T021547Z-8492/compare_calc.ps1).

**Valuation date:** October 27, 2026. **Sources retrieved:** October 27, 2026, 21:25–22:06 CDT. Monetary amounts are USD millions except per-share values. **[F]** sourced fact, **[D]** reproduced derivation, **[J]** judgment.

## Conclusion

No outside disagreement met the rule for changing an outcome, probability, or value. The refute-stage result remains **$144.59 per share probability-weighted**. [D]

The principal outside disagreements are:

- Current consensus exceeds every modeled operating path in P1 and P2. The available two-year series is non-GAAP and assumes fewer shares, while Yahoo’s GAAP series stops at FY2027. It is a warning about near-term assumptions, not an adoptable input. [F/J]
- Morningstar fades marginal returns to WACC by approximately year 20, while this model’s structural moats support continuing excess returns in O1–O3. Forcing terminal RONIC to `r` reduces weighted value by **$18.96**; allowing excess returns through P20 and then forcing RONIC to `r` reduces it by **$10.06**. Neither outside convention has a primary-evidence expiry date. [D/J]
- Outside discount rates are materially lower. Changing only `r` from 9.19% to Morningstar’s stale disclosed 8.9%, Trefis’s 7.5%, or Phillip/POEMS’s 6.5% produces **+$6.31, +$47.25, and +$94.54** per share. These are diagnostics only. [D]

## Source quality and coverage

The ranking was: primary Apple/SEC/regulator evidence; identifiable analyst research with a disclosed method; valuation and consensus aggregators; then academic, blog, or AI summaries.

- **Primary evidence:** Apple’s [June 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), statements pp. 1–5, MD&A pp. 13–18, and Risk Factors pp. 21–23; Apple’s [2025 iPhone 17 Pro](https://www.apple.com/newsroom/2025/09/apple-unveils-iphone-17-pro-and-iphone-17-pro-max/) and [2026 iPhone 18 Pro](https://www.apple.com/newsroom/2026/09/apple-debuts-iphone-18-pro-and-iphone-18-pro-max/) releases, “Pricing and Availability”; the [iPhone Duo store](https://www.apple.com/shop/buy-iphone/iphone-duo); [Siri AI release](https://www.apple.com/newsroom/2026/09/siri-ai-a-profoundly-more-capable-and-personal-assistant-is-here/); [October 26 language expansion](https://www.apple.com/us-es/newsroom/2026/10/siri-ai-is-available-in-more-languages-starting-today/); [HomeView release](https://www.apple.com/newsroom/2026/10/meet-apple-homeview-a-new-way-to-enjoy-entertainment-and-manage-the-home/); and [Broadcom commitment](https://www.apple.com/newsroom/2026/07/apple-to-increase-spend-with-broadcom-to-produce-billions-more-us-chips/). [F]
- **Morningstar:** [September 9 Duo note](https://www.morningstar.com/stocks/apple-with-launch-foldable-iphone-duo-things-look-twice-nice), [August 7 earnings note](https://www.morningstar.com/stocks/after-earnings-is-apple-stock-buy-sell-or-fairly-valued-11), and the latest accessible full [Apple analyst report](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P000000GY_20250409_RT.pdf), p. 16 “Key Valuation Drivers” and p. 20 “Research Methodology.” The current full model and exact fade, shares, cash flows, and WACC are inaccessible; 8.9% comes from the April 2025 report and is stale. [F]
- **Phillip Securities/POEMS:** [September 14 report](https://www.poems.com.sg/stock-research/aapl/), “Exciting new foldable, but outlook remains complicated,” disclosing 6.5% WACC and 3.5% terminal growth. The detailed schedule is unavailable. [F]
- **Trefis:** [valuation methodology](https://www.trefis.com/data/valuation/AAPL?from=interactiveAnalysis) and [consensus tables](https://www.trefis.com/data/companies/AAPL). The model identifies FCFF/WACC, 7.5%, 2.5%, and first forecast year 2027, but detailed P&L, RONIC, and valuation shares require login. [F]
- **Consensus aggregators:** Yahoo [Analysis](https://finance.yahoo.com/quote/AAPL/analysis/) and Zacks [Detailed Estimates](https://ica.zacks.com/report.php?t=aapl&type=detailed). Yahoo reports FY2027 revenue of $527.28 billion and GAAP EPS of $9.55 from 40 analysts; Zacks reports EPS of $9.60 from 11 analysts. Neither provides a matching FY2028 net-income series. [F]
- **Coverage gaps:** the current full Morningstar report, Phillip’s full model, and Trefis’s detailed schedule were inaccessible. The [Henry Fund report](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2025-11/f25_AAPL.pdf) could not be fully parsed; its 35% capex-growth extract was only a lead. Hilo’s Morgan Stanley page is an AI interpretation rather than the underlying report and was not used for assumptions. [F/J]

## Consensus comparison

P1/P2 end October 27, 2027/2028, roughly one month after the corresponding outside fiscal years. Trefis explicitly labels both net income and EPS non-GAAP. Its NI/EPS pairs imply 14,385 million FY2027 shares and 14,396 million FY2028 shares, versus the model’s fixed 14,652.746 million. Fixed-share EPS below divides outside NI by the model denominator. [F/D]

| Basis | Revenue P1/FY27 | Net income P1/FY27 | EPS P1/FY27 | Revenue P2/FY28 | Net income P2/FY28 | EPS P2/FY28 |
|---|---:|---:|---:|---:|---:|---:|
| Trefis published non-GAAP [F] | 524,400 | 138,100 | 9.60 | 563,800 | 153,600 | 10.67 |
| Trefis NI on fixed shares [D] | 524,400 | 138,100 | **9.42** | 563,800 | 153,600 | **10.48** |
| O1 Platform renewal, GAAP [D] | 506,398.8 | 134,913.0 | 9.21 | 551,975.3 | 151,850.9 | 10.36 |
| O2 Ecosystem harvest, GAAP [D] | 487,286.6 | 129,019.6 | 8.81 | 507,284.5 | 136,133.8 | 9.29 |
| O3 Platform unbundling, GAAP [D] | 479,305.8 | 120,137.5 | 8.20 | 491,093.1 | 116,430.5 | 7.95 |
| O4 Franchise erosion, GAAP [D] | 466,372.7 | 105,518.8 | 7.20 | 452,225.8 | 87,799.0 | 5.99 |
| Probability-weighted path diagnostic [D] | 488,977.9 | 127,097.8 | 8.67 | 512,468.2 | 133,260.0 | 9.09 |

The weighted-path diagnostic is $35.422 billion below FY2027 consensus revenue and $11.002 billion below net income. FY2028 gaps are $51.332 billion and $20.340 billion. This is not a statistical expectation. Yahoo’s FY2027 GAAP EPS of $9.55 would equal derived NI of $139.934 billion on fixed model shares, but no matching FY2028 figure is available. [D]

## Partition review

The partition remains mutually exclusive and exhaustive:

1. O5 is tested first for failure.
2. Documented persistent defection and sub-18% owner-cash margin assign O4.
3. A separately identified engine, joint product/device and Services growth, and at least 27% owner-cash margin assign O1.
4. Material alternative-channel adoption across at least half of revenue, stable hardware demand, and no more than 23% owner-cash margin assign O3.
5. O2 receives every residual future.

HomeView, M6 Mac releases, expanded Siri languages, and the shipped Duo provide no filed adoption, segment economics, or owner-cash evidence. They condition O1/O2 but do not trigger O1. O3’s stable-demand requirement conflicts with O4’s persistent-defection requirement; the ordered hierarchy resolves all other pairs. [F/J]

All calculations re-load the disclosed model and refute corrections, pass `7 / 4 = 1.75`, reconstruct $144.59, and recheck total probability at exactly 1.000. [D]

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied |
|---|---|---|---|---|---|
| Trefis/Yahoo/Zacks consensus (aggregators) | FY2027/FY2028 results exceed every modeled operating path | **Unresolved** | Two-year figures are non-GAAP and imply fewer shares; Yahoo GAAP stops at FY2027 | Upward if imported, but not recomputable without adjustments, margins, reinvestment, and timing | No |
| Morningstar Duo/earnings notes (analyst research) | Pricing-led low-teens FY2027 growth, flat volume, >100 bp margin compression, then recovery | **Unresolved** | Apple raised comparable Pro price from $1,099 to $1,199 and launched $1,999 Duo, but demand, elasticity, and FY2027 margins are undisclosed | Revenue upward, margin downward; net effect not computable | No |
| Morningstar wide-moat method | Excess returns fade to WACC around year 20 instead of persisting in O1–O3 | **Unresolved** | Method fades wide-moat RONIC over 10–15+ years; primary evidence establishes barriers but no expiry | **-$18.96** for immediate terminal RONIC=`r`; **-$10.06** for P20 approximation | No |
| Morningstar, Trefis, Phillip/POEMS | WACC of 8.9%, 7.5%, and 6.5% versus policy `r=9.19%` | **Reject** | Outside rates are methodological choices; policy fixes Treasury plus ERP | **+$6.31; +$47.25; +$94.54** | No |
| Trefis and Phillip/POEMS | Terminal growth of 2.5%/3.5% versus outcome-specific 0.5%–3.0% | **Reject** | No primary finding supports replacing outcome-specific mature growth | **-$0.38; +$13.04** | No |
| Trefis consensus/Morningstar capital-return view | Shrinking shares versus fixed 14,652.746 million | **Reject** | Repurchases are discretionary and policy fixes shares | FY2027 denominator **+$2.69**; FY2028 **+$2.58** | No |
| Henry Fund extract (academic; coverage gap) | Approximately 35% capex growth through 2027 | **Reject** | Full schedule inaccessible; Broadcom’s release assigns disclosed $1.5 billion facility capex to Broadcom, not Apple | Downward; exact effect unavailable | No |

## Topics

| Topic | Mapped outcome | Evidence status | Effect if adopted |
|---|---|---|---|
| Duo and pricing-led upgrades | O1 if principal engine; otherwise O2 | Official prices established; demand and elasticity missing | Higher ASP/revenue, potentially lower product margin |
| Memory and semiconductor supply | Conditions O1–O4 | Already weighed; outside estimates add no primary magnitude | Lower near-term volume/margin, possible later recovery |
| Siri AI adoption, paid usage, language expansion | O1 driver; conditions O2/O3/O4 | Five more languages launched, but beta status and adoption/economics remain unresolved | Planned rollout already weighed; no probability change |
| HomeView/Home Collection | O1 if scaled; otherwise O2 | Previously absent; $299 launch, limited countries, no EU availability or sales evidence | Possible home ecosystem and Services engine |
| M6 Mac/Creator Studio | O1/O2 | New product capability without demand evidence | Conditions Mac demand; no distinct outcome |
| Apple AI versus rival agents | O1 versus O4 | Shipped competing systems; no causal upgrade data | Adoption supports O1; documented defection supports O4 |
| App distribution/payment and search remedies | O3, with O2/O4 conditions | Enacted rules; material adoption and leakage absent | Reduces Services economics only if adoption occurs |
| China/EU AI availability | O1/O3/O4 | Language expansion does not remove EU mobile or China restrictions | Slows O1 or increases openness/substitution risk |
| AI compute cost and paid cloud access | All operating outcomes | Limits and future paid access disclosed; unit economics absent | Changes margins and reinvestment |
| Broadcom/U.S. manufacturing | O1/O2 supply condition | $30+ billion purchase commitment; supplier bears disclosed facility capex | Supply resilience, not separate demand or Apple capex |
| Cook–Ternus transition | O1–O4 | Already weighed | Execution condition only |
| Health/Watch | O1/O2 | Shipped features without scaled economics | O1 only if separately material |
| Acquisitions/intangibles | O1/funding | Increased intangibles remain undisaggregated | Cannot model amount or economics |
| Buybacks | Share convention only | Discretionary; fixed-share policy | Mechanical accretion excluded |
| Tariffs, FX, macro, cyber, geopolitics | Cross-cutting | Filing risks already weighed | Assigned through the ordered partition |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar current $290 fair value; latest full method April 2025 | `r` 9.19% → stale WACC 8.9% | **+$6.31** | Current WACC and complete cash-flow schedule |
| Morningstar | Explicit horizon 10 years → stated Stage I range of 5–10 years | **$0.00** | Exact current Stage I length |
| Morningstar | Perpetual terminal RONIC → `r` | **-$18.96** | Exact gradual Stage II fade |
| Morningstar | Perpetual excess returns → through P20, then RONIC=`r` | **-$10.06** | Current annual fade, investment rates, shares |
| Phillip/POEMS September 14 DCF | `r` 9.19% → WACC 6.5% | **+$94.54** | FCFF schedule, horizon, RONIC, shares |
| Phillip/POEMS | Outcome growth → 3.5% for all paths | **+$13.04** | Interaction with undisclosed FCFF drivers |
| Trefis September 17 FCFF/SOTP | `r` 9.19% → WACC 7.5% | **+$47.25** | Segment FCFF, horizon, terminal RONIC |
| Trefis | Outcome growth → 2.5% for all paths | **-$0.38** | Segment-specific growth and reinvestment |
| Trefis consensus share diagnostic | 14,652.746 million → implied FY2027 14,385 million | **+$2.69** | Whether this is the valuation’s actual share input |

## Outcome table

Outcome table: ID | Name | Probability | Per-share value

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform renewal | 0.300 | $207.59 |
| O2 | Ecosystem harvest | 0.440 | $137.12 |
| O3 | Platform unbundling | 0.180 | $101.19 |
| O4 | Franchise erosion | 0.078 | $48.27 |
| O5 | Financial failure | 0.002 | $0.00 |
| **Total / weighted** |  | **1.000** | **$144.59** |

## Change log

Change log: Finding | ID | Probability before -> after | Value before -> after

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| No outside discrepancy was supported strongly enough by primary evidence to adopt | O1–O5 | Unchanged | Unchanged |