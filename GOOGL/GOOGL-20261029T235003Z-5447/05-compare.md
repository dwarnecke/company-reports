# Compare — Alphabet Inc. Class A (GOOGL)

The corrected probability-weighted scenario value is **$97.99 per share**, down from $98.33. Outcomes and probabilities are unchanged.

The complete stage is saved in [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/GOOGL-20261029T235003Z-5447/compare.md); calculations are in [compare_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/GOOGL-20261029T235003Z-5447/compare_calc.ps1).

Valuation date: 2026-10-29. Sources retrieved through 2026-10-29 21:06 CT. Dollar amounts below are billions except per-share figures.

## Adopted discrepancy

Alphabet’s Q3 filing disclosed an October 2026 $5 billion Waymo secured term loan, due October 2032, bearing Term SOFR plus 5.25%. It is consolidated debt but is not guaranteed by Alphabet or its other subsidiaries. The refute model omitted its interest. [Alphabet Q3 2026 Form 10-Q, Note 6, p. 27](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

The 2026-10-28 three-month CME Term SOFR fixing was 4.06202%. [Historical CME Term SOFR table](https://www.global-rates.com/en/interest-rates/cme-term-sofr/); [CME benchmark methodology](https://www.cmegroup.com/market-data/files/cme-term-sofr-reference-rates-benchmarks.pdf).

```text
Waymo annual interest
= 5.000 × (0.0406202 + 0.0525)
= 0.465601

Corrected normalized consolidated interest
= 5.044720 + 0.465601
= 5.510321
```

The rate is a valuation-date judgment; the contractual spread is sourced fact. Because the exact October funding date was undisclosed, the valuation-date stub conservatively includes a full October run rate.

The proceeds are not added to excess assets: they are Waymo operating liquidity, and adding the cash while sustainably refinancing the principal would double count financing. Because the debt is not parent-guaranteed, it does not itself satisfy O5’s distress trigger.

| Outcome | Refute value | Corrected value | Effect |
|---|---:|---:|---:|
| O1 — Dual Engine | $189.00 | **$188.57** | -$0.43 |
| O2 — Search Subsidy | $63.01 | **$62.59** | -$0.42 |
| O3 — Platform Pivot | $107.59 estimate | **$107.16 estimate** | -$0.43 |
| O4 — Franchise Erosion | $0.00 | **$0.00** | Floor binds |
| O5 — Financial Distress | $0.00 | **$0.00** | Floor binds |
| **Weighted** | **$98.33** | **$97.99** | **-$0.34** |

## Earnings comparison

Direct model periods end on 2027-10-29 and 2028-10-29:

| Outcome | P1 net income | P1 EPS | P2 net income | P2 EPS |
|---|---:|---:|---:|---:|
| O1 | 135.79 | $10.90 | 155.35 | $12.47 |
| O2 | 118.84 | $9.54 | 121.55 | $9.75 |
| O3 | 109.83 | $8.81 | 107.87 | $8.66 |
| O4 | 73.15 | $5.87 | 47.99 | $3.85 |
| O5 | 30.81 | $2.47 | -17.61 | -$1.41 |

For calendar matching, FY2027 is P1 less the 63-day Q4 2026 stub plus 63/365 of P2. FY2028 is 302/365 of P2 plus 63/365 of P3.

[MarketScreener’s current estimates](https://www.marketscreener.com/quote/stock/ALPHABET-INC-126415779/finances/) report FY2027 net income/EPS of $190.101/$15.21 and FY2028 of $229.295/$18.32. Those figures use 12.230 billion shares and include non-operating income.

Rebasing onto model interest, taxes, preferred dividends and 12.460458 billion diluted shares gives:

```text
FY2027 rebased NI
= (221.554 EBIT - 5.510321 interest)
  × (1 - 17.2715% tax)
  - 1.203125 preferred dividend
= 177.527; EPS = $14.25

FY2028 rebased NI
= (270.250 EBIT - 5.510321 interest)
  × (1 - 16.9254% tax)
  - 1.203125 preferred dividend
= 218.728; EPS = $17.55
```

| Calendar basis | FY2027 NI | FY2027 EPS | FY2028 NI | FY2028 EPS |
|---|---:|---:|---:|---:|
| Consensus as published | 190.10 | $15.21 | 229.30 | $18.32 |
| **Consensus rebased** | **177.53** | **$14.25** | **218.73** | **$17.55** |
| O1 | 141.16 | $11.33 | 159.66 | $12.81 |
| O2 | 118.38 | $9.50 | 122.02 | $9.79 |
| O3 | 106.73 | $8.57 | 108.09 | $8.67 |
| O4 | 59.45 | $4.77 | 43.83 | $3.52 |
| O5 | 4.98 | $0.40 | -20.87 | -$1.68 |

Every outcome is below rebased consensus. Even O1 is lower by $36.37 billion/$2.92 EPS in FY2027 and $59.07 billion/$4.74 EPS in FY2028.

This disagreement is not adopted. Consensus is not primary evidence, management supplied no numerical 2027 earnings target, and consensus lacks the reinvestment bridge needed to translate earnings into owner cash.

## Other material tests

### Capex

MarketScreener forecasts FY2027/FY2028 capex of $308.387/$353.589 billion. A public summary of Bank of America’s October 20 note independently estimated about $300 billion for 2027, with upside bias. [BofA note summary](https://finance.yahoo.com/technology/ai/articles/alphabet-set-earnings-beat-cloud-163400786.html).

Primary evidence supports the direction, not the exact amount. Alphabet reported $131.953 billion of capex through Q3, maintained $195–205 billion FY2026 guidance and said 2027 capex would increase significantly. [Alphabet Q3 10-Q, “Capital Expenditures,” p. 55](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

Charging only the consensus excess as additional capex, without crediting D&A, revenue or terminal benefits, produces this unapplied upper cash-drag diagnostic:

| Outcome | FY2027 gap | FY2028 gap | Per-share effect |
|---|---:|---:|---:|
| O1 | 61.26 | 100.73 | -$11.29 |
| O2 | 50.28 | 94.67 | -$10.07 |
| O3 | 63.74 | 123.08 | -$12.97 |
| O4 | 90.94 | 163.81 | -$17.71; floor remains |
| O5 | 154.04 | 260.90 | -$28.89; floor remains |
| **Weighted** |  |  | **-$12.34** |

Alphabet’s $802.1 billion contractual commitments are not an omitted lump-sum burden. The filing says this is a maximum-price/volume amount and some contracts permit volume reductions. Model P1–P5 capex already exceeds $802.1 billion in every operating outcome, so separately adding the commitments would double count infrastructure. [Alphabet Q3 10-Q, Note 10, pp. 32–33](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

### Cloud backlog

Alphabet disclosed $560.8 billion of Cloud backlog and expects just over 55% of total backlog to become revenue within 24 months—approximately $308.4 billion at 55%. Timing depends on delivery and customer utilization; $16.8 billion relates to Crux AI. [Alphabet Q3 10-Q, Note 2, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

P1+P2 Cloud revenue is:

- O1: $320.09 billion
- O2: $303.34 billion
- O3: $319.78 billion
- O4: $254.82 billion
- O5: $184.23 billion

O1–O3 are consistent with the disclosure. O4/O5 require under-delivery, lower utilization or distress. This weakens O4’s near-term Cloud path, but backlog is not a guarantee and does not establish owner returns, so probabilities remain unchanged.

### Morningstar

Morningstar’s current case assigns Alphabet a wide moat and forecasts 18% five-year revenue CAGR with operating margins approaching 35%. [Morningstar operating forecast](https://global.morningstar.com/en-nd/stocks/after-earnings-is-alphabet-stock-buy-sell-or-fairly-valued-4). Eighteen percent compounded from 2025 revenue produces approximately $921.6 billion for 2030.

That operating path is not adopted: the article supplies no segment drivers, capex, working-capital or owner-cash bridge. Refute’s primary evidence supports outcome-dependent, not structural, moat durability.

The latest accessible complete Morningstar model is its December 2025 report, which used a 9.0% WACC. The current proprietary model is inaccessible, so this is a coverage gap and a diagnostic rather than its asserted current rate. [Morningstar Technology Observer, Exhibit 48, p. 71](https://www.morningstar.com/content/cs-assets/v3/assets/blt9415ea4cc4157833/blt188f96c74018690a/69404aeeab94632a0607c109/Quantum_Computing_Observer.pdf).

### Trefis

[Trefis’ September 17, 2026 model](https://www.trefis.com/data/valuation/GOOG?from=interactiveAnalysis) uses FCFF/SOTP, a 9.4% WACC and 2.5% terminal growth. These are outside conventions, not evidence that overrides the policy’s 9.18% hurdle and 3.8% terminal growth.

## Partition audit

The partition remains mutually exclusive and exhaustive:

1. O5 is tested first and is absorbing.
2. Each solvent future occupies exactly one Search-retention state.
3. It then occupies exactly one non-Search platform-return state.

Waymo debt affects platform economics but not the parent-level distress test. Antitrust, cyber, macroeconomic and funding shocks remain cross-cutting conditions.

The refute-stage mismatch remains: O3’s restored representative schedule has a 14.21% P8–P10 owner-cash margin and maps to O4 under the platform-return threshold. No compare-stage evidence supports retuning it.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied |
|---|---|---|---|---|---|
| Alphabet Q3 10-Q (primary) | Missing Waymo loan interest | **Adopt** | Note 6 contractual terms and valuation-date Term SOFR | O1 -$0.43; O2 -$0.42; O3 -$0.43 estimate; weighted **-$0.34** | **Yes** |
| MarketScreener consensus (aggregator) | FY2027–28 NI/EPS exceed every outcome | **Reject direct adoption** | Outside estimates; no owner-cash bridge or company target | Positive, but DCF effect not separately computable | No |
| MarketScreener/BofA (aggregator/sell-side summary) | 2027–28 capex exceeds model | **Unresolved** | Primary evidence supports direction but not amounts | Upper cash-drag: O1 -$11.29; O2 -$10.07; O3 -$12.97; weighted **-$12.34** | No |
| Morningstar (independent analyst) | Wide moat and terminal excess returns | **Reject** | Primary evidence supports outcome-dependent durability | Restoring uncapped terminal RONIC: weighted **+$15.32** | No |
| Morningstar operating forecast | 18% CAGR and approximately 35% margin | **Reject** | No disclosed owner-cash/reinvestment bridge | Positive; not separately recomputable | No |
| Morningstar Dec. 2025 model | 9.0% WACC versus 9.18% | Diagnostic only | Current complete model inaccessible | **+$3.39 → $101.38** | No |
| Morningstar dilution view | Effective conversion dilution below 1% | **Unresolved, immaterial** | Exact capped-call delivery unknown; modeled increment is 0.44% | Removing all conversion dilution: **+$0.43 → $98.42** | No |
| Trefis | 9.4% WACC and 2.5% terminal growth | Diagnostic only | Outside conventions | Rate: **-$3.90**; growth: **-$5.68** | No |
| Alphabet Cloud backlog (primary) | O4/O5 below disclosed 24-month expectation | **Unresolved** | Delivery/utilization caveats; revenue is not owner return | Positive for O4/O5; not exactly computable | No |
| Commitments concern, verified to filing | Possible omitted $802.1B burden | **Reject as omission** | Forecast capex already exceeds maximum commitment | $0 correction | No |

## Topics

| Topic | Mapped outcome | Evidence status | Effect if adopted |
|---|---|---|---|
| Search query growth versus AI Mode monetization | O1/O2 versus O3/O4 | Already weighed | Better monetization favors O1/O2; substitution favors O3/O4 |
| Agentic search, advertising and commerce | Search and platform axes | Already weighed | Google success favors O1/O3; rival success favors O3/O4 |
| Apple/Gemini collaboration | Conditions O1–O3 | Verified by [joint statement](https://blog.google/company-news/inside-google/company-announcements/joint-statement-google-apple/); economics undisclosed | Supports distribution, not enough to prove retention or high returns |
| Search/adtech remedies | All operating outcomes | Already weighed; DOJ compliance remains active | Weakens distribution/data barriers; realized economics determine outcome |
| Cloud backlog and Crux AI | Platform axis | **Under-argued** | Supports Cloud revenue, not margin or RONIC |
| TPU sales, inventory and repurchase exposure | Platform axis | Already weighed | High efficiency favors O1/O3; inventory and price pressure favor O2/O4 |
| Capex, commitments and leases | Platform axis; conditions O5 | Already weighed; exact 2027 capex unresolved | Higher unproductive investment lowers values |
| Waymo October debt | Platform axis | Missing interest now corrected | Weighted value -$0.34; no probability change |
| GFiber contribution | All IDs through Other Bets | **Absent previously** | $1.5B cash, $2B note and 49.99% retained equity disclosed; exact effect unresolved because standalone results and retained-equity value are unavailable |
| Wiz and Intersect | Platform axis | Already weighed | Synergies favor O1/O3; poor returns favor O2/O4 |
| Remaining $27.6B ATM capacity | Financing condition | Under-argued but controlled by policy | Actual issuance dilutes; constant shares remain accepted policy |
| Macro, FX, cyber, power and supply | Cross-cutting | Already weighed | Affect operating tests; only defined parent distress maps to O5 |

## Bridge

Each row starts from the corrected $97.99 scenario value and changes one convention only. None is applied.

| Outside method | Convention changed | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar | Discount rate 9.18% → 9.0% | **+$3.39 → $101.38** | Current complete rate inaccessible |
| Morningstar wide moat | Remove terminal-RONIC cap | **+$15.32 → $113.31** | Exact moat-life fade and later-stage reinvestment |
| Morningstar dilution | Remove maximum preferred-conversion dilution | **+$0.43 upper bound → $98.42** | Actual capped-call delivery |
| Morningstar operating forecast | Substitute 18% CAGR and margin approaching 35% | Positive | Segment mix and owner-cash reinvestment |
| Trefis | Discount rate 9.18% → 9.4% | **-$3.90 → $94.09** | — |
| Trefis | Terminal growth 3.8% → 2.5% | **-$5.68 → $92.31** | — |
| Trefis FCFF/SOTP | Substitute segment valuation method | — | Segment FCFF schedules and equity bridge |

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
O1 | Dual Engine | 34% | **$188.57**
O2 | Search Subsidy | 37% | **$62.59**
O3 | Platform Pivot | 10% | **$107.16 estimate**
O4 | Franchise Erosion | 18% | **$0.00**
O5 | Financial Distress | 1% | **$0.00**
Weighted | Scenario value | 100% | **$97.99**

Change log: Finding | ID | Probability before -> after | Value before -> after
---|---|---|---:
Waymo term-loan interest | O1 | 34% -> 34% | $189.00 -> **$188.57**
Waymo term-loan interest | O2 | 37% -> 37% | $63.01 -> **$62.59**
Waymo term-loan interest | O3 | 10% -> 10% | $107.59 estimate -> **$107.16 estimate**
Waymo term-loan interest | O4 | 18% -> 18% | $0.00 -> **$0.00**
Waymo term-loan interest | O5 | 1% -> 1% | $0.00 -> **$0.00**
Waymo term-loan interest | Weighted | 100% -> 100% | $98.33 -> **$97.99**