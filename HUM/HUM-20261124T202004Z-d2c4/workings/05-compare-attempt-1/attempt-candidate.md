# Humana Inc. (HUM) — Compare

**Valuation date: November 24, 2026. Conclusion: no outside discrepancy supports a correction. The probability-weighted fair value remains $346.92 per share.**

Outside forecasts generally assume a faster 2027–2028 earnings recovery than the most likely O2 outcome. Primary evidence supports the underlying recovery mechanisms—pricing, lower medical-cost pressure and 2028 Stars revenue—but does not establish the outside forecasts’ revenue, adjusted EPS or valuation multiples. The downside regulatory view was already represented in O3 and O4.

All calculations use decimal arithmetic and repeated-multiplication checks and are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261124T202004Z-d2c4/workings/05-compare-consensus.ps1).

## Comparison basis and primary-source recheck

The run being tested uses:

- A ten-year, probability-weighted owner-cash-flow DCF with a 9.33% equity discount rate.
- GAAP-like net income with SBC expensed, a constant 121.828 million diluted shares and only Gentiva’s $900 million consideration treated as excess assets.
- O1–O4 probabilities of 0.25, 0.40, 0.30 and 0.05.
- A November 24 year-end, rather than Humana’s December 31 fiscal year.

Primary-source rechecks did not identify a fact error:

- TTM revenue, operating income and net income remain $154.185 billion, $2.381 billion and $1.246 billion, respectively, derived as FY2025 plus 9M26 minus 9M25.
- September 30 carrying debt was $12.504 billion; the refute-stage post-tender carrying estimate remains $10.948 billion.
- Q3 diluted weighted-average shares were 121.828 million.  
  [Humana, *Q3 2026 Form 10-Q*, statements pp. 3–8, Note 9 p. 23 and Note 12 pp. 24–25](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), retrieved 2026-11-24; [Humana, *2025 Form 10-K*, consolidated statements pp. 58–61](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), retrieved 2026-11-24.

### Source-quality ranking

| Rank | Source class | Quality and use |
|---:|---|---|
| 1 | Humana SEC filings, filed exhibits and CMS records | Primary evidence; used to settle reported facts, Stars, guidance and regulatory status |
| 2 | Humana-hosted analyst-consensus feed | Good estimate census because it reports mean, range and estimate count; still outside opinion, with no identified provider or valuation method |
| 3 | Identifiable sell-side research reproduced by financial media | Useful for assumptions and stated methods, but only secondary summaries were publicly accessible |
| 4 | Target aggregators | Useful for locating the outside range; dates, bases and methods are often missing |
| 5 | Blogs, automated summaries and YouTube valuations | Lowest quality; used only where assumptions were stated explicitly and never to correct the model |

## Consensus comparison

Humana’s investor-relations consensus page reports:

- Q4 2026 mean revenue of $41.588 billion and GAAP EPS of $(7.01).
- FY2027 mean revenue of $175.182 billion and GAAP EPS of $18.32.
- FY2028 mean revenue of $191.833 billion and GAAP EPS of $37.92.

The revenue figures have 11–17 estimates and the GAAP EPS figures have 10–13. [Humana Investor Relations, *Earnings Estimates*, “Analyst Forecasts—Sales,” rows for Dec-26 through Dec-28, and “GAAP Earnings Per Share,” rows 209–219](https://humana.gcs-web.com/analyst-coverage/earnings-estimates), retrieved 2026-11-24.

I did not use the page’s generic “Net Income” series because it aligns with adjusted rather than reported income—for example, its FY2025 reference value is $2.071 billion, versus Humana’s reported $1.188 billion. Instead, consensus net income is **derived** as consensus GAAP EPS multiplied by the run’s fixed 121.828 million shares.

The date rebasing is:

- P1, ending November 24, 2027: `37/92 × Q4 2026 + 328/365 × FY2027`.
- P2, ending November 24, 2028: `37/365 × FY2027 + 328/365 × FY2028`.

This assumes earnings accrue evenly within the relevant intervals. It is a diagnostic limitation because Humana’s quarterly earnings are seasonal.

The Q4 2026 consensus GAAP loss also does not line up cleanly with management’s current “at least $15.09” FY2026 GAAP EPS guidance and reported 9M26 EPS of $16.84. Management excludes future, unrecognized fair-value changes that cannot be estimated from its guidance, while analysts may treat them differently. [Humana, *Q3 2026 Detailed Earnings Release*, guidance p. 13 and consolidated results S-4](https://humana.gcs-web.com/static-files/931e8493-3857-4f05-94af-02765e1d559b), retrieved 2026-11-24.

O4 contributes zero to probability-weighted revenue and net income because it has no going-concern schedule.

### Interpretation

For P1, consensus exceeds O2 by $15.448 billion of revenue and $866.2 million of net income. For P2, the differences are $27.428 billion and $763.2 million.

Consensus P2 has $17.568 billion more revenue than O1 but $27.8 million less net income. It therefore represents a different scale/margin combination, not simply the model’s O1 path.

No primary source available by November 24 gives numeric FY2027 revenue or GAAP EPS guidance. Management instead says:

- Medical and pharmacy trends were running in line with or better than its high-single-digit expectation.
- Its 2027 bids should produce meaningful progress toward at least a 3% sustainable pretax margin in 2028.
- A December 10 investor update will provide a new mark-to-market against the 2028 framework.  
  [Humana, *Q3 2026 Prepared Management Remarks*, pp. 1–2 and 6](https://humana.gcs-web.com/static-files/f99c9442-17a2-45ba-bbc6-2d138f6bba56), retrieved 2026-11-24.

Thus the consensus gap remains an uncertain future forecast. It is already represented by the spread between O1, O2 and O3 and does not establish a probability error.

## Outside earnings and valuation views

### Recovery cases

Piper Sandler’s November 9 view is the most reproducible outside method found: $40.45 of adjusted 2028 EPS valued at 13.0 times, producing a $526 target. Piper cited 2027 margin expansion and did not include a potentially $2.9 billion gross one-time 2028 Stars benefit. [Investing.com, *Piper Sandler raises Humana stock price target on earnings beat*, paragraphs 36–45](https://www.investing.com/news/analyst-ratings/piper-sandler-raises-humana-stock-price-target-on-earnings-beat-93CH-5012414), retrieved 2026-11-24. This is a secondary, editor-reviewed summary rather than the report itself.

Other sell-side recovery views include:

- TD Cowen: $40.42 adjusted 2028 EPS and a $485 target, based on pricing discipline, cohort maturation and margins exceeding 3%. [Yahoo Finance/Investing.com, *TD Cowen lifts UnitedHealth, Humana to Buy on improved earnings outlook*](https://sg.finance.yahoo.com/news/td-cowen-lifts-unitedhealth-humana-155813927.html), November 20, 2026, retrieved 2026-11-24.
- Baird: $35.69 adjusted 2028 EPS and a $596 target, based on conservative benefits, improved Stars and slower national MA cost trend. [Investing.com, *Baird upgrades Humana stock rating on margin recovery outlook*](https://in.investing.com/news/stock-market-news/baird-upgrades-humana-stock-rating-on-margin-recovery-outlook-93CH-5625402), October 9, 2026, retrieved 2026-11-24.
- Cantor Fitzgerald’s pre-final-Stars forecast was $28.27 adjusted 2028 EPS and a $460 target. [StreetInsider, *Cantor Fitzgerald Upgrades Humana*, analyst comments](https://www.streetinsider.com/Analyst%2BComments/Cantor%2BFitzgerald%2BUpgrades%2BHumana%2B(HUM)%2Bto%2BOverweight,%2BA%2BStrong%2B2027%2BMargin%2BYear%2BBridges%2Bto%2Ban%2BInexpensive%2B2028%2BMultiple/27157559.html), October 7, 2026, retrieved 2026-11-24.

These are variations of the existing Insurance Repair or Integrated Compounding causes, not missing outcomes.

Primary evidence confirms a substantial 2028 Stars recovery: Humana’s normalized Stars-revenue measure was $160 PMPM versus its $115 top-quartile threshold. It also says actual revenue will depend on future membership, contract mix, risk scores, benchmarks and rebates, while outperformance above the sustainable top-quartile level will partly fund one-time investment and shareholder returns. [Humana, *October 9, 2026 Form 8-K, Exhibit 99.1*, Stars chart and notes 1–4](https://humana.gcs-web.com/static-files/7c883fe3-a340-4a56-babd-3582671b2900), retrieved 2026-11-24.

That evidence supports the recovery mechanism already in O1 and O2, but not the precise adjusted EPS forecasts or P/E multiples.

### Downside and regulatory views

Oppenheimer’s outside view is that prospective RADV costs could ultimately be incorporated into bids rather than remain a permanent unpriced earnings burden. [Kiplinger, *Nasdaq Finds a Path Higher Ahead of Anthropic IPO*, “UNH crushed by Medicare audit”](https://www.kiplinger.com/investing/stocks/nasdaq-finds-a-path-higher-ahead-of-anthropic-ipo-stock-market-today), November 18, 2026, retrieved 2026-11-24.

The primary CMS proposal is more severe than that summary alone suggests: it would apply extrapolation beginning with payment-year 2018 audits, omit an FFS adjuster and, across the MA industry, is estimated by CMS to recover about $9 billion per payment year. It remains a proposed rule subject to a 60-day comment period. [CMS, *CRUSH Proposed Rule CMS-6098-P*, “RADV Program Reforms” and “Estimated Impacts”](https://www.cms.gov/newsroom/fact-sheets/comprehensive-regulations-uncover-suspicious-healthcare-crush-proposed-rule-cms-6098-p), November 16, 2026, retrieved 2026-11-24.

Humana’s company-specific assessment and timing remain unknowable. This exact distinction—manageable prospective burden in O3 versus a retrospective capital shock in O4—was already included in the outcome set. There is no evidence-based reason to alter the 0.30 and 0.05 probabilities.

### Low-quality DCF comparison

An April 28 YouTube valuation estimated $269.84 using 10% revenue growth, a 2.5% target operating margin, a 5.55% WACC and 120 million shares. [TOS Indicators, *Humana DCF Valuation: $269 Fair Value*](https://www.youtube.com/watch?v=ri4VKjcCvro), description, retrieved 2026-11-24.

It predates the Q3 results, final Stars data and November regulatory proposals. More importantly, it discounts enterprise free cash flow at WACC and subtracts debt, while this run discounts levered owner cash flow at the equity rate and includes policy borrowing. Its 5.55% WACC therefore cannot be substituted into this run without changing the cash-flow claim being valued. Its 120 million shares are also superseded by the primary Q3 diluted count of 121.828 million.

## Gap decomposition

The gap is defined as `consensus GAAP-derived net income − O2 net income`.

Scale is the revenue difference multiplied by O2’s net margin: 0.50% in P1 and 2.22% in P2. Both sides are intended to represent GAAP earnings, but the model does not separately forecast put/call remeasurement, equity-method results or noncontrolling interests. Consensus does not disclose these components, so basis is not computable.

For arithmetic presentation, the table uses a zero basis placeholder and assigns the remainder to “margin.” That residual therefore includes any unquantified basis items and should not be interpreted as pure operating-margin disagreement.

No corrections or probability changes are applied.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | P1 company-hosted consensus—medium-high estimate quality but no disclosed method—exceeds O2 by $15.448bn revenue and $866.2m GAAP-derived net income; Humana IR consensus and Q3 remarks | Rejected; no primary FY2027 numeric guidance establishes the outside path | $0.00 |
| C2 | Outside discrepancy | P2 consensus exceeds O2 by $27.428bn revenue and $763.2m net income; Humana IR consensus and October Stars 8-K | Rejected; Stars are established but actual revenue, reinvestment and membership remain explicitly unresolved | $0.00 |
| C3 | Outside discrepancy | Piper, TD Cowen and Baird—medium-quality secondary sell-side summaries—use $35.69–$40.45 adjusted 2028 EPS and $485–$596 targets | Rejected; the recovery cause is already in O1/O2 and neither adjusted EPS nor the multiples are primary evidence | $0.00 |
| C4 | Outside discrepancy | The low-quality April TOS DCF values HUM at $269.84 using a 5.55% WACC, 2.5% margin and 120m shares | Rejected; it is stale, uses an incompatible cash-flow claim and conflicts with the primary diluted share count | $0.00 |
| C5 | Outside discrepancy | Oppenheimer’s medium-quality secondary view treats RADV as prospectively priceable, while CMS proposes retrospective extrapolation from payment year 2018 | Rejected; O3 and O4 already distinguish manageable pricing pressure from a capital shock, and Humana’s exposure is unquantified | $0.00 |
| C6 | Outside discrepancy | MarketScreener’s lower-quality 2027 projected net-income and EPS series do not reconcile to a plausible share count | Rejected; the company-hosted GAAP EPS census and primary share count provide the better-aligned comparison | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 to 2027-11-24 | Rebased outside consensus | $174,149.4m | $1,662.2m | $13.64 |
| P1 to 2027-11-24 | Probability-weighted model | $150,387.1m | $165.0m | $1.35 |
| P1 to 2027-11-24 | O2, most likely outcome | $158,701.9m | $796.0m | $6.53 |
| P2 to 2028-11-24 | Rebased outside consensus | $190,145.4m | $4,377.7m | $35.93 |
| P2 to 2028-11-24 | Probability-weighted model | $153,099.3m | $2,176.2m | $17.86 |
| P2 to 2028-11-24 | O2, most likely outcome | $162,717.5m | $3,614.5m | $29.67 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 to 2027-11-24 | +$866.2m | Not computable; $0 arithmetic placeholder because future other income, equity-method results and NCI are undisclosed | +$77.5m | +$788.7m residual, including unquantified basis |
| P2 to 2028-11-24 | +$763.2m | Not computable; $0 arithmetic placeholder for the same reason | +$609.3m | +$154.0m residual, including unquantified basis |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Piper Sandler: 13× adjusted 2028 EPS | Replace the $346.92 ten-year DCF with 13× the run’s probability-weighted P2 GAAP EPS of $17.86 | −$114.71, to $232.22 | Exact CY2028 timing differs by 37 days |
| Piper Sandler: 13× adjusted 2028 EPS | Replace probability-weighted P2 EPS with O2 P2 GAAP EPS of $29.67 | +$153.47, to $385.69 | Exact CY2028 timing differs by 37 days |
| Piper Sandler: 13× adjusted 2028 EPS | Replace O2 GAAP EPS with Piper’s $40.45 adjusted EPS | +$140.16, to $525.85 | GAAP-to-adjusted forecast reconciliation is undisclosed; this step is mechanical |
| TOS Indicators DCF | Replace 121.828m shares with its 120m shares, holding total equity value constant | +$5.28, to $352.21 | None for share count alone |
| TOS Indicators DCF | Replace 9.33% equity discounting with its 5.55% WACC | — | Not recomputable on a like-for-like basis: it discounts FCFF, while the run discounts levered owner cash flow |
| TOS Indicators DCF | Replace outcome-specific growth, margins and reinvestment with its 10% revenue growth and 2.5% margin | — | Explicit horizon, terminal growth, reinvestment and annual cash-flow schedule are not disclosed |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $828.23 | $581.09 | $618.68 | $831.88 |
| O2 | $513.06 | $369.18 | $378.81 | $520.98 |
| O3 | $23.04 | $8.27 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Compounding | 0.25 | $683.60 |
| O2 | Insurance Repair | 0.40 | $429.04 |
| O3 | Structural Squeeze | 0.30 | $14.69 |
| O4 | Capital Restructuring | 0.05 | $0.00 |
|  | **Probability-weighted value** | **1.00** | **$346.92** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| — | — | No outside discrepancy adopted | No change; weighted value remains $346.92 |