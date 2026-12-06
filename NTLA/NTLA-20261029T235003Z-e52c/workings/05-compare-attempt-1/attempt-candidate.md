Compare is complete and saved in [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NTLA-20261029T235003Z-e52c/compare.md). Reproducible decimal calculations are in [compare-calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NTLA-20261029T235003Z-e52c/compare-calc.ps1).

The corrected probability-weighted value is **$9.011736/share**, down **$0.808352** from Refute. Probabilities are unchanged.

The sole adopted discrepancy is the post-P10 HAE catch-up tail:

- **Sourced fact:** Intellia estimates approximately 7,000 treated U.S. HAE patients. Its blinded physician study indicated willingness to prescribe the target profile to 54% of patients under respondents’ care. [Intellia 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), Item 1, HAE program, p. 7.
- **Derived:** The model’s P1–P10 catch-up starts equal 3,660, or 52.285714% of 7,000—already close to the filed 54% survey result.
- **Rejected prior assumption:** Refute subsequently consumed essentially the entire residual installed pool through P17.
- **Adopted judgment:** Preserve P1–P10, then normalize to 100 annual starts from P11. This reduces O1 by $1.180876 and O2 by $1.529736 per share.

Sources were retrieved on 2026-10-29 between 20:45 and 21:10 CDT.

### Consensus comparison

S&P Global’s displayed FY2026–28 earnings were converted to the model’s rolling periods by actual days, then divided by the model’s 152.931 million shares. This is a derived diagnostic because broker adjustments and intra-year phasing are unavailable. [Simply Wall St/S&P forecasts](https://simplywall.st/stocks/us/pharmaceuticals-biotech/nasdaq-ntla/intellia-therapeutics/future), “Earnings and Revenue Growth Forecasts.”

| Period | Scenario-weighted model NI / EPS | Re-based consensus NI / EPS | Difference |
|---|---:|---:|---:|
| P1 ending 2027-10-29 | −$395.242m / −$2.584 | −$381.940m / −$2.497 | −$13.303m / −$0.087 |
| P2 ending 2028-10-29 | −$216.318m / −$1.414 | −$257.270m / −$1.682 | +$40.952m / +$0.268 |

No correction follows: management has not provided matching net-income guidance, and aggregate consensus does not expose the operating assumptions needed to modify the DCF.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied or not |
|---|---|---|---|---:|---|
| Canaccord/Wolfe summaries; primary Intellia filing | Refute eventually assumed almost 100% installed-pool HAE catch-up | **Adopt primary-supported correction** | Filed 54% physician survey; modeled P1–P10 catch-up already 52.29% | O1 −$1.180876; O2 −$1.529736; weighted **−$0.808352** | **Applied** |
| Canaccord/Wolfe summaries | $2m HAE price versus $1.5m modeled | Unresolved | Management tested multiples of current annual therapy cost but disclosed no final price or net discounts. [Management conference transcript](https://stockanalysis.com/stocks/ntla/transcripts/746169-morgan-stanley-24th-annual-global-healthcare-conference/), pricing discussion | Price-only weighted effect **+$2.185496** | Not applied |
| Canaccord summary | 100% lonvo regulatory success | Reject | Priority Review is favorable, but approval and market acceptance remain uncertain in the 10-K | Upward, but not separately recomputable from the outcome partition | Not applied |
| Wolfe summary | $4 HAE DCF and ≥$200m mature SG&A floor | Unresolved DCF; reject permanent floor | Direct report mechanics unavailable; BioCryst’s international chronic-product cost base is not comparable to Intellia’s concentrated U.S. footprint | Published O2 gap −$1.454529; O2-only weighted substitution −$0.465449 | Not applied |
| S&P consensus | P1 loss smaller and P2 loss larger than model | Unresolved | Matching-basis calculation above; no matching company NI guidance | EPS differences −$0.087 and +$0.268 | Not applied |
| Morningstar analyst research | $27 fair value versus $9.011736 | Unresolved coverage gap | Publicly disclosed no-moat/Very High uncertainty classification, but product forecasts, WACC and probabilities are unavailable. [Morningstar methodology](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), pp. 3–6 | Published-output gap +$17.988264 | Not applied |
| Simply Wall St automated DCF | $288.15 versus $9.011736 | Reject as model input | Post-2028 FCFE, discount rate and terminal input are hidden; visible FCF remains negative through 2028. [Valuation page](https://simplywall.st/stocks/us/pharmaceuticals-biotech/nasdaq-ntla/intellia-therapeutics/valuation) | Published-output gap +$279.138264; share-count convention alone +$0.350222 | Not applied |
| Brookline syndicated summary | FY2027 EPS +$0.97 | Unresolved coverage gap | Direct report and operating drivers inaccessible | Direction upward; not reproducible | Not applied |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| HAE installed-patient penetration | O1/O2; pre-transfer O4 | Previously under-argued; corrected using filed survey and patient pool | Applied reduction to O1/O2 |
| HAE price and payer access | O1/O2/O4 | Management supplied tested price multiples, payer mix and early coverage expectations, but no final net price | $2m diagnostic adds $2.185496 weighted |
| ATC readiness and gradual launch | O1/O2/O4 | Management identifies ATCs and start forms as early indicators and expects several quarters before judging revenue | Supports existing P1/P2 ramp |
| PDUFA, Priority Review and no planned AdCom | O1/O2/O4 versus failure paths | Already primary-confirmed | Supports branches, not 100% approval |
| Nex-z liver-risk screening | O1/O3 versus O2/O5/O6 | Already weighed; final label and patient self-exclusion remain unknown | Remains within outcome probabilities |
| MAGNITUDE design following competitor data | O1/O3 | Protocol refinements discussed, but no final change disclosed | Could affect cost, timing and statistical power |
| Commercial cost base | O1/O2 | Wolfe/BioCryst analogy investigated but not sufficiently comparable | A permanent $200m floor would lower O2 |
| Financing flexibility and secured facility | All; particularly O4/O5/O6 | Already weighed in filings and management commentary | No policy or probability change |
| Four-year lonvo data event | O1/O2 | Announced on valuation date; presentations occur November 12–14, after valuation | No result assumed |
| Strategic transaction | O4 | Outside speculation only; no signed primary evidence | Remains O4 only if an observable transaction occurs |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar three-stage FCFF | Ten explicit years | $0.000000 | Actual NTLA Stage I selection unavailable |
| Morningstar no-moat fade | One transition year, then RONIC equals hurdle | $0.000000 after correction | Product forecasts and probabilities unavailable |
| Morningstar | Replace 9.18% hurdle with its WACC | — | NTLA WACC and capital weights unavailable |
| Simply Wall St two-stage FCFE | Ten-year explicit horizon | $0.000000 | Annual post-2028 FCFE hidden |
| Simply Wall St | Use 147.210m filed shares rather than 152.931m diluted target count | **+$0.350222** weighted | Exact site share input unavailable |
| Simply Wall St | Use its terminal growth and cost of equity | — | Exact NTLA rates hidden |
| Wolfe HAE DCF | Change HAE price from $1.5m to $2m | **+$2.185496** weighted | Penetration, costs, tax, rate, horizon and shares unavailable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual Franchise | 27% | **$20.931414** |
| O2 | HAE Franchise | 32% | **$5.454529** |
| O3 | Other Franchise | 8% | $5.961630 |
| O4 | Strategic Transfer | 12% | $9.482289 |
| O5 | Subscale Survival | 12% | $0.000000 |
| O6 | Creditor Resolution | 9% | $0.000000 |
| **Total / scenario value** |  | **100%** | **$9.011736** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Filed 54% physician-survey penetration rejects the post-P10 extension to essentially 100% installed-pool catch-up | O1 | 27% → 27% | $22.112290 → **$20.931414** |
| Same HAE penetration correction | O2 | 32% → 32% | $6.984265 → **$5.454529** |
| Weighted effect of adopted discrepancy | Total | 100% → 100% | $9.820088 → **$9.011736** |