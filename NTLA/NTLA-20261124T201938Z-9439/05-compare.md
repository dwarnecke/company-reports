# NTLA comparison

As of November 24, 2026, no outside discrepancy supports changing the refute-stage outcomes, probabilities, assumptions, or values. The corrected probability-weighted value remains **$17.02 per share [D]**.

Outside views range from Wolfe Research’s `$4` lonvo-only DCF to Citizens’ `$30` sum-of-the-parts valuation, while aggregated 12-month targets range from `$8` to `$61`. These figures use different product assumptions, horizons, methods, and share bases. Primary evidence supports both substantial lonvo-z clinical promise and substantial commercialization uncertainty, but it does not establish price, paid adoption, reimbursement speed, or either outside valuation’s discounting assumptions.

Figures are USD millions except per-share amounts and patient counts. **[S]** means sourced, **[D]** derived, and **[J]** judgment. Calculations are in [05-compare-outside.ps1](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261124T201938Z-9439/workings/05-compare-outside.ps1>).

## Source quality and alignment

| Outside source | Quality rank [J] | Date and basis | Alignment with this run |
|---|---|---|---|
| SEC filings and company clinical disclosures | 1—primary | Through November 24, 2026 | Used to settle reported facts, clinical status, costs, cash and share count; not treated as independent valuation opinions. |
| Original sell-side reports | 2 | None was publicly accessible in full | Consequently, no sell-side discount rate, forecast schedule or share denominator could be independently verified. |
| MarketScreener consensus | 3—aggregator | FY2026–FY2028 annual revenue and net income | Rebased to the run’s November 25–November 24 periods and constant 146.656668 million shares. Constituents and estimate definitions are not disclosed. |
| Wolfe and Citizens views reported by Investing.com | 3/4—secondary summaries of named analysts | Wolfe July 16, 2026; Citizens November 13, 2026 | Useful because some product and valuation assumptions are stated, but the original reports, full schedules, discount rates and share counts are unavailable. The Wolfe article also identifies AI assistance. |
| Fundamentalytics | 4—transparent automated model | Model dated November 6, 2026 | Method is published, but its valuation still uses June 2026 financial statements and an approximately 120 million-share page basis. |
| Price-target aggregators, blogs and AI summaries | 4/5 | Usually 12-month price forecasts | Excluded as valuation evidence where method and inputs are absent. |

S&P Global data aggregated by StockAnalysis reported 20 analysts, an average 12-month target of `$22.78`, a `$15.50` median and an `$8–$61` range as of November 24, 2026 [S]. These are price forecasts with undisclosed valuation methods, not fair-value inputs or evidence for changing an outcome. [StockAnalysis, “Intellia Therapeutics Stock Forecast,” analyst and target tables; retrieved November 24, 2026](https://stockanalysis.com/stocks/ntla/forecast/).

## Discrepancy tests

### Consensus launch and earnings path

MarketScreener’s annual consensus was:

| Fiscal year | Revenue [S] | Net income [S] |
|---|---:|---:|
| 2026 | $51.88 | $(420.00) |
| 2027 | $126.30 | $(374.00) |
| 2028 | $371.70 | $(233.00) |

The rebase is:

- P1: `37/365 × FY2026 + 328/365 × FY2027`.
- P2: `37/365 × FY2027 + 329/366 × FY2028`.
- EPS equals rebased net income divided by the run’s constant 146.656668 million shares.

This assumes revenue and losses occur evenly within each calendar year, a material limitation for a potential product launch.

Rebased P1 consensus revenue of `$118.76m` is `$23.76m` above O2’s `$95.00m`; P2 consensus revenue of `$346.93m` is `$8.93m` above O2’s `$338.00m` [D]. Management expects a first-quarter 2027 launch if approved and has deployed its field organization, but provides no unit, price or product-revenue guidance. The filing therefore cannot decide the P1 launch-speed difference. It is a faster-launch tail of O1/O2, not a new causal outcome. The existing O1–O3 paths already separate protected success, limited adoption and lack of economic protection.

MarketScreener is an aggregator rather than primary evidence, so its mean does not justify changing the midpoint or probabilities. [MarketScreener, “Valuation Intellia Therapeutics,” projected income statement, FY2026–FY2028 net-sales and net-income rows; retrieved November 24, 2026](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/valuation/).

### Wolfe Research’s lonvo-only valuation

A secondary report says Wolfe valued a lonvo-only company at `$4` by DCF and `$6` at `2×` enterprise value to peak sales. It assumed:

- Nex-z is written off.
- `$2.0m` lonvo-z net price per treatment.
- Nearly one-third of the HAE market is cured.
- U.S. cumulative lonvo-z revenue of approximately `$3.5bn`.
- Full-speed SG&A not below `$200m`.
- A cumulative `$400m` capital raise through profitability.

The company estimates approximately 7,500 treated U.S. adults with type 1 or 2 HAE [S]. One-third is approximately 2,500 patients [D]. O2 models 3,787 treatments over P1–P10, or 50.5% of that population, at a starting `$1.5m` net price [D]. Wolfe therefore combines a 33.3% cumulative penetration assumption with a higher price.

The adoption disagreement cannot be settled. Company-commissioned research found 88% of surveyed HCPs would prescribe lonvo-z to at least one patient and 65% would do so within a year, but stated survey intent does not establish reimbursement, paid conversion or cumulative market share. The model’s higher O2 penetration and Wolfe’s lower penetration are different quantitative tails of the same protected-HAE cause, not distinct outcomes.

Wolfe’s cost objection does not identify an under-modeled expense. O2 has G&A of `$220m–$350m` during launch and `$255m` in P10 [D]. BioCryst, an HAE commercial comparable cited in the Wolfe summary, reported FY2024 SG&A of `$266.1m` and FY2025 SG&A of `$348.6m` [S]. O2 therefore does not assume SG&A below Wolfe’s stated floor. [Wolfe view as reported by Investing.com, July 16, 2026, paragraphs stating the `$4/$6` values, price, penetration, SG&A and financing assumptions; retrieved November 24, 2026](https://ng.investing.com/news/stock-market-news/intellia-stock-downgraded-by-wolfe-research-on-valuation-concerns-93CH-2602048). [BioCryst Pharmaceuticals, 2024 Form 10-K, consolidated statement and SG&A discussion; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/882796/000162828025007715/bcrx-20241231.htm).

Wolfe’s expected equity raise is economically plausible, but the model-stage policy requires owners to fund shortfalls at `r` without issuing shares. It is therefore a convention difference, not a correctable model error.

### Citizens’ HAE component

Citizens’ reported sum-of-the-parts valuation assigns `$20` per share to HAE and `$30` to NTLA overall [S]. The stated thesis relies on clinical efficacy, durability and patient/HCP interest.

Primary evidence supports the product proposition:

- In HAELO, 62% of lonvo-z patients were attack-free during weeks 5–28 versus 11% on placebo [S].
- All treated patients were off long-term prophylaxis at the latest relevant follow-up [S].
- An integrated 93-patient analysis showed an 89% attack-rate reduction, with no new long-term risk identified [S].
- Company-commissioned research found 83% of surveyed patients likely to ask about lonvo-z and 44% ranked it first among tested profiles [S].

These findings support the successful-franchise possibilities already represented by O1 and O2. They do not establish the net price, payer acceptance, treatment volume, terminal economics, or a present customer-captivity moat. A good product and surveyed interest are not barriers to competition. Citizens’ component value therefore does not support an assumption or probability change. [Citizens view as reported by Investing.com, November 13, 2026, SOTP and HAE-component paragraphs; retrieved November 24, 2026](https://ca.investing.com/news/stock-market-news/intellia-stock-price-target-maintained-at-30-by-citizens-on-hae-data-93CH-4955933). [Intellia, “Additional Positive Clinical and Patient-Reported Data…at ACAAI 2026,” November 12, 2026, pp.1–3; retrieved November 24, 2026](https://ir.intelliatx.com/node/13006/pdf).

### Fundamentalytics automated value

Fundamentalytics reports a combined value of approximately `$5.5` per share, using a growth cash-flow model and forward price-to-sales model [S]. Its growth method uses:

- Analyst consensus for FY1 and FY2.
- Growth fading to 2.5% by year 10.
- Operating margin fading to profitable peers.
- Peer sales-to-capital investment needs.
- A 5%–20% failure haircut.
- Published methodology that says discounting begins at 10% and eases to 8.5%.

The company page separately labels a 12% cost of equity, so the discount schedule actually used for NTLA is ambiguous. More importantly, its data-status section says its financial statements are from the August 6, 2026 filing. It therefore uses `$59.5m` Q2 TTM revenue and an approximately 120 million-share page basis, versus the refute-stage `$52.887m` Q3 TTM revenue and 146.656668 million diluted-share basis [S/D].

Changing only the run’s terminal growth from 4.04% to 2.5% reduces probability-weighted value by `$2.14` at the run’s share count [D]. The remaining difference cannot be attributed without the model’s peer margin, sales-to-capital ratio, outcome failure haircut and actual discount schedule. The stale financial and share bases preclude adopting the value. [Fundamentalytics, NTLA page, model v1.6, valuation table and data-status section; retrieved November 24, 2026](https://fundamentalytics.com/stocks/ntla/). [Fundamentalytics, “How we value companies,” §§9 and 3; retrieved November 24, 2026](https://fundamentalytics.com/valuation-methodology/).

## Consensus gap decomposition

The most likely outcome is O2 at 0.35 probability. The probability-weighted P&L series below is conditional on the four going-concern outcomes and normalizes their 0.90 total probability. O5 has a recovery schedule rather than an operating income statement, so an unconditional expected corporate P&L cannot be calculated without inventing an O5 operating path.

The basis adjustment is `$22.452m`, calculated as reported nine-month interest income of `$16.839m × 4/3` [D]. Consensus net income ordinarily includes investment income, while the owner-cash-flow model removes income from excess assets. The amount assumes the latest run rate persists and is consequently less reliable for P2 as cash is consumed.

“Scale” is the revenue difference multiplied by O2’s net margin, as required. O2’s margins are negative in both periods, so higher revenue mechanically produces a negative scale amount. The residual “margin” therefore should not be interpreted as a causal operating-margin forecast.

The P1 parts add exactly:

`+$22.452 basis − $109.359 scale + $145.569 margin = +$58.662m`.

The P2 parts add exactly:

`+$22.452 basis − $6.248 scale − $26.977 margin = −$10.774m`.

## Diagnostic valuation bridges

These bridges do not alter the model.

For Citizens and Wolfe, the run’s driver-compatible HAE-core proxy replaces O1’s dual-franchise value with O2’s HAE-only value and removes O4. It is:

`(0.20 + 0.35) × $9.0684 + 0.20 × $0 = $4.9876 per share [D]`.

The remaining `$12.0295` of probability-weighted value is the diagnostic non-HAE component [D]. This decomposition cannot allocate O1’s shared research, administration or financing costs perfectly.

For Wolfe, writing off nex-z produces `$4.9876`. Applying its disclosed `$2m` price and approximately 2,500 cumulative patients to O2’s cost structure gives an HAE case worth `$4.4500` before probability weighting and `$2.4475` after retaining the run’s 0.55 protected-HAE probability [D]. The remaining `$1.5525` to Wolfe’s `$4` DCF cannot be reconstructed from the published summary.

For Fundamentalytics, using its approximately 120 million-share page basis increases the run value to `$20.7972`; lowering terminal growth to 2.5% then reduces it to `$18.1783`. The residual to its `$5.5` combined value is `$12.6783`, attributable to unpublished or ambiguous model inputs rather than a single reproducible convention.

## Limitations

- MarketScreener does not identify contributing analysts or whether every net-income forecast uses an identical GAAP basis.
- Annual consensus was prorated evenly; the actual launch and reimbursement curve will not be even.
- The full Wolfe and Citizens reports were unavailable. Their summaries omit explicit forecast periods, discount rates, terminal assumptions and share counts.
- Company market research was commissioned by Intellia and measures stated preferences rather than paid adoption.
- No primary evidence establishes lonvo-z’s launch price, gross-to-net deductions, payer restrictions or eventual treated share.
- Fundamentalytics’ company page and general methodology give inconsistent discount-rate descriptions.
- Current Morningstar fair value could not be established: secondary pages conflict between `$27` and `$106`, while a current original report and its assumptions were inaccessible. No Morningstar bridge is supportable.
- The valuation and retrieval dates are both November 24, 2026; there is no post-valuation period to test.

## Sources

All sources were retrieved November 24, 2026.

- **[S1] Intellia Therapeutics, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), filed November 5, 2026.** Exact locations: cover p.1, October 30 basic shares; statements pp.3–6; MD&A pp.26–29, including `$16.839m` nine-month interest income and `$330.350m` net loss; liquidity discussion.
- **[S2] Intellia Therapeutics, [Third Quarter 2026 Financial Results and Business Updates](https://intelliatherapeutics.gcs-web.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial), November 5, 2026.** Exact locations: lonvo-z section, PDUFA and commercial readiness; financial results, cash, revenue, R&D, G&A and net loss.
- **[S3] Intellia Therapeutics, [Additional Positive Clinical and Patient-Reported Data at ACAAI 2026](https://ir.intelliatx.com/node/13006/pdf), November 12, 2026.** Exact locations: pp.1–3, Phase 1/2 durability, HAELO subgroup and integrated efficacy/safety results.
- **[S4] Intellia Therapeutics, [November 2026 corporate presentation](https://ir.intelliatx.com/static-files/a57908a6-aaca-404d-9072-32471cd3d41e).** Exact locations: p.6 funding statement; p.10 approximately 7,500 treated U.S. adults and treatment costs; pp.13–18 clinical results; pp.19–21 commissioned HCP and patient research; p.22 regulatory status.
- **[S5] MarketScreener, [Intellia Therapeutics valuation and analyst forecasts](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/valuation/).** Exact location: projected income statement, FY2026–FY2028 net-sales and net-income rows.
- **[S6] StockAnalysis/S&P Global Market Intelligence, [NTLA Stock Forecast](https://stockanalysis.com/stocks/ntla/forecast/).** Exact locations: price-target table and financial-forecast data-source statement.
- **[S7] Investing.com, [Wolfe Research downgrade summary](https://ng.investing.com/news/stock-market-news/intellia-stock-downgraded-by-wolfe-research-on-valuation-concerns-93CH-2602048), July 16, 2026.** Exact locations: paragraphs describing `$4` DCF, `$6` peak-sales value, `$2m` price, one-third penetration, SG&A and financing.
- **[S8] Investing.com, [Citizens HAE valuation summary](https://ca.investing.com/news/stock-market-news/intellia-stock-price-target-maintained-at-30-by-citizens-on-hae-data-93CH-4955933), November 13, 2026.** Exact location: `$30` SOTP and `$20` HAE-component paragraphs.
- **[S9] Fundamentalytics, [NTLA company valuation](https://fundamentalytics.com/stocks/ntla/) and [valuation methodology](https://fundamentalytics.com/valuation-methodology/).** Exact locations: NTLA model v1.6 valuation table, share-count and data-status sections; methodology §§3, 7 and 9.
- **[S10] BioCryst Pharmaceuticals, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/882796/000162828025007715/bcrx-20241231.htm), filed February 25, 2025.** Exact locations: consolidated statement of operations and SG&A discussion, including FY2024 `$266.132m` SG&A.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | MarketScreener consensus rebases to P1/P2 revenue of `$118.76m/$346.93m`, versus O2’s `$95.00m/$338.00m`; primary evidence gives no unit or revenue guidance, making the P1 difference a launch-speed tail rather than a missing outcome. [S1][S2][S5] | Rejected | $0.00 |
| C2 | Outside discrepancy | Wolfe’s reported `$4` DCF/`$6` peak-sales HAE values use `$2m` price, one-third penetration and nex-z write-off; the penetration is unsettled, while O2’s `$255m` P10 G&A is supported by BioCryst’s `$266m–$349m` SG&A history. Source quality: secondary sell-side summary. [S4][S7][S10] | Rejected | $0.00 |
| C3 | Outside discrepancy | Citizens assigns `$20` per share to HAE and `$30` in total; efficacy and surveyed interest are verified, but price, paid adoption, payer conversion and valuation conventions are not. Source quality: secondary sell-side summary. [S3][S4][S8] | Rejected | $0.00 |
| C4 | Outside discrepancy | Fundamentalytics values NTLA at approximately `$5.5` using a generic growth/peer model, but its NTLA calculation uses Q2 financials, an approximately 120m-share page basis and ambiguous discount-rate descriptions. Source quality: transparent automated model. [S1][S9] | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: Nov. 25, 2026–Nov. 24, 2027 | Rebased consensus [D] | $118.76 | $(378.66) | $(2.58) |
| P1 | Probability-weighted going concerns, O1–O4 normalized [D] | $75.00 | $(445.49) | $(3.04) |
| P1 | Most likely outcome O2 [D] | $95.00 | $(437.33) | $(2.98) |
| P2: Nov. 25, 2027–Nov. 24, 2028 | Rebased consensus [D] | $346.93 | $(247.36) | $(1.69) |
| P2 | Probability-weighted going concerns, O1–O4 normalized [D] | $237.13 | $(286.72) | $(1.96) |
| P2 | Most likely outcome O2 [D] | $338.00 | $(236.58) | $(1.61) |

## Gaps

Gap is consensus net income minus O2 net income.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | +$58.66 | +$22.45 | $(109.36) | +$145.57 |
| P2 | $(10.77) | +$22.45 | $(6.25) | $(26.98) |

## Bridge

Each method begins at the corrected `$17.0170` probability-weighted value. Effects are diagnostic and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Wolfe `$4` DCF | Write off nex-z by mapping O1 to O2 and O4 to O5 | $(12.03) | Shared O1 costs cannot be perfectly separated |
| Wolfe `$4` DCF | Apply `$2m` price and 2,500 cumulative HAE patients to O2’s costs, retaining run probabilities | $(2.54) | Outside treatment timing and operating schedule |
| Wolfe `$4` DCF | Residual required to reach reported DCF | +$1.55 | Discount rate, explicit horizon, terminal method, financing and share count |
| Wolfe `$6` at `2×` peak sales | Same nex-z write-off and price/adoption changes | $(14.57) | Peak-sales year and detailed forecast |
| Wolfe `$6` at `2×` peak sales | Residual required to reach reported value | +$3.55 | Peak-sales definition, net debt date, dilution and equity bridge |
| Citizens `$30` SOTP | Substitute `$20` HAE component for `$4.99` run HAE-core proxy | +$15.01 | HAE probability, cash flows, rate, horizon and share count |
| Citizens `$30` SOTP | Substitute `$10` other components for run’s `$12.03` non-HAE proxy | $(2.03) | Individual pipeline and cash components |
| Fundamentalytics approximately `$5.5` combined | Change 146.657m shares to its approximately 120m page basis | +$3.78 | Actual valuation denominator is not disclosed |
| Fundamentalytics approximately `$5.5` combined | Change terminal growth from 4.04% to 2.5% after the share-count step | $(2.62) | None for this convention |
| Fundamentalytics approximately `$5.5` combined | Residual required to reach reported combined value | $(12.68) | Conflicting discount-rate descriptions, peer margin, sales-to-capital ratio, failure haircut and stale Q2 starting data |

## Sensitivities

No outcome changed; these remain the refute-stage sensitivities.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $65.39 | $40.80 | $49.49 | $41.75 |
| O2 | $11.12 | $7.64 | $8.92 | $9.40 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $34.50 | $18.12 | $23.79 | $14.59 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 0.20 | $50.72 |
| O2 | HAE franchise | 0.35 | $9.07 |
| O3 | Unprotected niche | 0.20 | $0.00 |
| O4 | ATTR pivot | 0.15 | $24.66 |
| O5 | Restructuring exit | 0.10 | $0.00 |
| PW | Probability-weighted value | 1.00 | **$17.02** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| None—no outside discrepancy was adopted | — | — | — |