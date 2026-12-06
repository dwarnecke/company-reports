# BBW — Compare stage

## Conclusion

No outside disagreement met the policy’s primary-evidence standard for changing an outcome, probability, assumption, or valuation. The corrected scenario-weighted value therefore remains **$24.16 per diluted share**.

The largest disagreements are methodological:

- Argus values one forecast year at a 14× earnings multiple.
- Kennondale uses a short DCF and a 7× EBITDA exit multiple.
- Several outside analyses assume future buyback accretion.
- Argus and Kennondale describe stronger competitive barriers than BBW’s own filing supports.

None establishes an error in the ten-period owner-cash model. Market quotes and price targets did not enter the DCF.

All sources were retrieved November 9, 2026, approximately 16:46–16:53 CST. Calculations are reproduced in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261109T213921Z-ac9d/workings/05-compare-diagnostics.ps1). The decimal test returned `0.1 + 0.2 = 0.3`.

## Comparison basis

- **Valuation date:** November 9, 2026.
- **Security:** Build-A-Bear Workshop, Inc. common stock, NYSE: BBW.
- **Diluted shares:** `12.330489m`.
- **Equity hurdle:** `9.29%`.
- **Refute-stage values:** O1 `$42.92`, O2 `$28.12`, O3 `$23.99`, O4 `$8.14`, O5 `$0`; weighted `$24.16`.
- **Highest-probability outcome:** O2 Store engine, `41%`.

### Source ranking and limitations

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | BBW SEC filings and company-furnished releases | Primary evidence used to settle reported results, guidance, shares, debt, competitive risks and contract disclosures. Principal sources are the [FY2025 Form 10-K, Items 1 and 1A](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [Q2 FY2026 Form 10-Q, statements and Notes 2 and 11](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), and [August 27 Form 8-K, Item 2.02](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/bbw20260826_8k.htm). |
| 2 | Argus, “Build-A-Bear Workshop, Inc.,” September 25, 2026 | Sell-side-style research, but company-sponsored. Pages 1, 4 and 7 disclose the thesis, forecasts and valuation; page 9 discloses the flat-fee relationship. Its explicit quarterly estimates are useful for date allocation, but its judgments are not primary evidence. The report is linked from [Argus’s sponsored-research page](https://www.argusresearch.com/AboutUs/OurServices/SponsoredResearchReports.aspx), “BBW — 09/25/2026.” |
| 3 | QDD Research, November 4, 2026; StockAnalysis, August 31, 2026 | Data aggregators. [QDD’s estimates table](https://www.qddresearch.com/us/bbw/) reports FY-ending-January-2027/2028 revenue of `$509m/$531m` and EPS of `$3.67/$3.76`. [StockAnalysis’s financial forecast](https://stockanalysis.com/stocks/bbw/forecast/) reports the same current-year revenue but EPS of `$3.39`, demonstrating provider or basis disagreement. |
| 4 | Kennondale Capital Management, December 10, 2024 | Dated independent-investor research. Its [report, pp. 1–6](https://static1.squarespace.com/static/5bd74fa44d87118fef9e2c4d/t/6786d98e235fc370cfe91fcb/1736890771267/BBW%2BResearch.pdf) discloses its commercial-channel assumptions, purported monopoly, DCF horizon and exit multiple. |
| 5 | Practitioner and social discussion | Lead generation only. A recent [r/ValueInvesting analysis, lines corresponding to sections 1–3 and the author’s follow-up](https://www.reddit.com/r/ValueInvesting/comments/1xonaf4/buildabear_a_simple_business_the_market/) supplies unverified alternative-data and Halloween-demand claims. |

The underlying D.A. Davidson and Northland reports were inaccessible; only rating and price-target headlines were available, so their assumptions could not be compared. No accessible Morningstar valuation or comparable method disclosure was found. These are coverage gaps, and the price-target headlines were excluded.

## Consensus alignment

Exact consensus for the run’s November-to-November periods is unavailable. The aggregators publish fiscal-year figures, and no inspected source supplies complete FY2028 quarterly estimates needed for P2.

A P1 proxy was derived as follows:

1. QDD’s “2027” estimate is treated as BBW fiscal 2026, ending January 2027; “2028” is BBW fiscal 2027.
2. QDD EPS was converted to net income using the run’s `12.330489m` shares.
3. Filed H1 FY2026 revenue of `$240.561m` and net income of `$27.059m` were removed.
4. Argus’s Q3 FY2026 estimate and its FY2027 quarterly proportions were used only to allocate the QDD annual estimates.
5. P1 includes `82/91` of current Q4, the next three quarters, and `10/91` of the following Q4.

Derived annual consensus net income was:

- FY2026: `3.67 × 12.330489 = $45.252895m`.
- FY2027: `3.76 × 12.330489 = $46.362639m`.

The resulting P1 consensus proxy is `$525.290m` revenue, `$42.708m` net income and `$3.464` EPS. This is a diagnostic, not a new forecast.

Argus independently produces a date-rebased P1 of `$526.485m` revenue, `$44.381m` net income and `$3.599` EPS. Its source estimates are Q4 FY2026 revenue/pretax income of `$151.8m/$17.3m` and FY2027 quarterly revenue of `$129.7m`, `$119.5m`, `$123.3m`, and `$156.5m`, with corresponding pretax income of `$13.6m`, `$13.1m`, `$13.8m`, and `$21.0m`. [Argus update, income-statement table, p. 7](https://www.argusresearch.com/AboutUs/OurServices/SponsoredResearchReports.aspx).

The comparison does not support a correction:

- QDD’s annual revenue estimates fall inside or near the company’s current `$500m–$525m` FY2026 guidance and imply a subsequent recovery, but forecasts are not evidence that O2’s path is wrong.
- The probability-weighted model is lower because it explicitly includes O4 contraction and O5 failure paths. Outside consensus represents a central analyst forecast rather than the same probability construction.
- O2’s P1 net income is `$1.032m` below the rebased QDD proxy. That difference is fully split in the Gaps table.
- P2 consensus is not computable because QDD supplies no FY-ending-January-2029 estimate and Argus stops at FY2027.

The [August 27 Form 8-K, Item 2.02](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/bbw20260826_8k.htm) reports primary guidance of `$500m–$525m` revenue and `$60m–$68m` GAAP pretax income. This validates the applicable current-fiscal range, not a particular forecast within it.

## Outside disagreements

### Argus operating path and fair value

Argus forecasts FY2026 revenue of `$512m`, pretax income of `$61.5m` and EPS of `$3.75`; FY2027 revenue of `$529m`, pretax income of `$61.5m` and EPS of `$3.86`. It applies `14×` FY2027 EPS for a reported `$54` fair value. [Argus update, pp. 4, 6–7](https://www.argusresearch.com/AboutUs/OurServices/SponsoredResearchReports.aspx).

Its current-fiscal forecast is consistent with management’s guidance range, but the longer operating path and multiple remain analyst judgments. The report does not state a discount rate, explicit moat duration, terminal reinvestment rate or terminal return on capital. Its fair value therefore cannot be converted into the model by changing one DCF convention.

Argus also assumes FY2027 diluted shares of `12.1m`. Holding the model’s equity values fixed but dividing by `12.1m` would add `$0.46` to the weighted value. That diagnostic is not applied: the valuation policy holds the valuation-date diluted count constant, and the remaining repurchase authorization does not commit BBW to a specific future share count.

### Competitive barrier claims

Argus calls the personalized experience a significant entry barrier. Kennondale goes further, describing an “effective monopoly” protected by trademarks.

Primary evidence rejects that classification. BBW states that it operates in a “highly competitive environment characterized by low barriers to entry,” identifies small direct make-your-own competitors and numerous toy, retail and entertainment substitutes, and warns that better-resourced rivals may compete successfully. [FY2025 Form 10-K, Item 1A, “Competitive threats,” lines corresponding to pp. 10–11](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

The filing identifies issued patents expiring in 2032–2033 but does not quantify protected earnings or say that competitors are prohibited from using stuffing machines or symbolic inserts. Licensing agreements are limited-term and terminable. [FY2025 Form 10-K, Item 1, “Competition” and “Intellectual Property and Trademarks,” p. 8](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

Thus the refute-stage classification remains correct: issued patents are time-boxed protected IP with an unquantified benefit; the brand, experience and store network do not support structural excess terminal returns.

### Kennondale commercial thesis and exit method

Kennondale’s December 2024 report assumes:

- approximately `2.5%` revenue CAGR through FY2028;
- commercial revenue reaching approximately `$65m` and `12%` of revenue;
- EBITDA growth of `5.8%` annually and margin reaching approximately `19%`;
- `$225m` cumulative free cash flow through FY2028;
- `$140m` of buybacks and `$40m` of dividends; and
- a `7×` EBITDA exit multiple. [Kennondale report, pp. 5–6](https://static1.squarespace.com/static/5bd74fa44d87118fef9e2c4d/t/6786d98e235fc370cfe91fcb/1736890771267/BBW%2BResearch.pdf).

The mechanism is not omitted. O1 covers additive DTC and external growth, O3 covers an external-channel pivot with a weaker core, and O2 covers external share remaining below 20%.

Subsequent primary evidence weakens the report’s certainty: H1 commercial revenue was only `$19.034m`, management said wholesale opportunities were taking longer, and the Walmart program was not repeated. The report is too old to correct the current model, and its discount rate and detailed cash-flow timing are absent.

As a method diagnostic only:

- replacing the P10 perpetuity with `7×` P10 EBITDA raises weighted value by `$2.04`;
- then moving the `7×` exit from P10 to P2 raises it by another `$7.97`; and
- then using Kennondale’s historical `13.8m` shares reduces it by `$3.64`.

These changes are not applied and do not reproduce Kennondale’s valuation because its original operating forecasts, valuation date and undisclosed discount convention differ.

### Practitioner demand signals

The recent practitioner analysis attributes Q2 weakness to product mix and cites sampled card-sales growth improving from `−7%` in July to `+7%` in August, website-traffic growth rising from `6%` to `30%`, and an asserted record Halloween assortment. It also assumes capex settles at `4.5%` of revenue. [Reddit analysis, “Recent product weakness” and “Capex normalization” sections](https://www.reddit.com/r/ValueInvesting/comments/1xonaf4/buildabear_a_simple_business_the_market/).

The capex assumption is already represented in O2, whose ratios move from `4.8%` to `4.7%` and `4.5%` in P1–P3. The demand claims cannot be verified against company or regulator records before Q3 is filed. No raw alternative-data sample, coverage definition or company confirmation of the Halloween assertion was provided. They remain leads affecting the relative support for O2 versus O4, not evidence for a probability change.

## Partition review

The outside topics reveal no missing or overlapping outcome:

1. O5 has precedence if a default, distressed exchange, restructuring, liquidation or specified payment-failure trigger occurs.
2. At P10, O1 requires average P8–P10 external revenue share of at least `20%`, average real DTC revenue of at least `$471.742m`, positive external contribution, and positive pre-financing owner cash in at least two of the three periods.
3. O3 captures external share of at least `20%` while failing one or more O1 tests.
4. O4 requires external share below `20%` and at least two of: average real DTC revenue no greater than `$377.394m`, P10 corporate locations no greater than `322`, or average P8–P10 pre-financing owner-cash margin below `3%`.
5. O2 is the residual solvent outcome.

Macroeconomic, tariff, regulatory, management, product, cyber and partner shocks are assigned according to the resulting observable conditions. Every failure path enters O5 first; every solvent future enters exactly one of O1–O4.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **QDD Research, data aggregator:** November 4 consensus reports FY-ending-January-2027/2028 revenue of `$509m/$531m` and EPS of `$3.67/$3.76`. The derived P1 proxy exceeds the weighted model and O2, but exact P1/P2 consensus is unavailable and aggregator EPS providers disagree. | Unresolved | No | Cannot compute an outcome or weighted valuation effect: only two fiscal years are supplied, with no P2-complete quarterly path, capex, working capital, owner-cash bridge or terminal assumptions. |
| C2 | Outside discrepancy | **Argus, company-sponsored sell-side-style report:** its date-rebased P1 is `$526.485m` revenue and `$44.381m` net income versus O2’s `$520.949m/$41.676m`. Primary guidance permits both paths and does not establish Argus’s longer forecast. Recommendation: retain the model. | Rejected as a correction | No | Cannot compute a defensible DCF effect because Argus provides only FY2026–FY2027 forecasts and no owner-cash, reinvestment or terminal schedule. |
| C3 | Outside discrepancy | **Argus and Kennondale:** both claim strong entry barriers; Kennondale claims an effective monopoly. BBW’s Form 10-K instead states low entry barriers, identifies direct and substitute competition, and discloses patents expiring in 2032–2033 without protected-profit evidence. Recommendation: retain the time-boxed patent classification and no structural moat. | Rejected | No | Cannot compute a hypothetical effect because the outside sources provide no measurable protected price premium, retained demand, barrier duration or excess return attributable to the claimed moat. Applied effect is `$0`. |
| C4 | Outside discrepancy | **Kennondale, dated independent-investor report:** uses a short DCF with a `7×` EBITDA exit and substantial buyback assumptions. The method is not the policy DCF and the report omits its discount rate. Recommendation: do not adopt; retain as a bridge diagnostic. | Rejected as a correction | No | Exact diagnostic from changing only the P10 terminal convention: O1 **+$2.37**; O2 **+$2.15**; O3 **+$1.78**; O4 **+$2.07**; O5 **$0**; weighted **+$2.04**. Not applied. |
| C5 | Outside discrepancy | **Reddit practitioner analysis:** cites positive August card and web data and a record Halloween assortment, but supplies no raw series or primary confirmation. The claims would favor O2/O1 over O4 if verified. | Unresolved | No | Cannot compute: no verified revenue translation, duration, margin effect or complete operating path. |
| C6 | Outside discrepancy | **Argus:** forecasts `12.1m` FY2027 diluted shares versus the valuation-date `12.330489m`, implicitly assuming further repurchases. The authorization is not a commitment, and the policy requires constant valuation-date shares. | Rejected | No | Exact share-count-only diagnostic: O1 **+$0.82**; O2 **+$0.54**; O3 **+$0.46**; O4 **+$0.16**; O5 **$0**; weighted **+$0.46**. Not applied. |

## Consensus

USD millions except EPS. P1 ends November 9, 2027; P2 ends November 9, 2028. QDD P1 is a derived proxy using Argus quarterly proportions; Argus is a separate sponsored-analyst series.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | QDD consensus proxy | **525.290** | **42.708** | **3.464** |
| P1 | Argus direct estimate | **526.485** | **44.381** | **3.599** |
| P1 | Probability-weighted model | **510.378** | **33.186** | **2.691** |
| P1 | O2 Store engine | **520.949** | **41.676** | **3.380** |
| P2 | QDD consensus | **Not computable** | **Not computable** | **Not computable** |
| P2 | Argus | **Not computable** | **Not computable** | **Not computable** |
| P2 | Probability-weighted model | **515.445** | **34.515** | **2.799** |
| P2 | O2 Store engine | **541.525** | **44.947** | **3.645** |

## Gaps

Gap is consensus proxy minus O2. The basis estimate is derived from filed H1 interest income of `$0.686m`, Argus FY2026/FY2027 interest-income estimates of `$1.1m/$0.8m`, a judgment that allocates the remaining current-year amount evenly between Q3 and Q4, and a 24% tax rate. Share-count basis is zero because consensus EPS was rebased to `12.330489m` shares. “Margin” is the exact arithmetic remainder and may contain undisclosed refund or forecast-basis differences.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **+$1.032m** | **+$0.614m** after-tax interest income included by consensus but removed from the DCF | **+$0.347m** = `$4.341m` additional revenue × O2’s `8.0%` margin | **+$0.070m** remainder |
| P2 | **Not computable** | FY2028 quarterly and FY2029 annual consensus unavailable | Not computable | Not computable |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Existing-store traffic, trade-down and summer product miss | O2/O4 | Already weighed: Q2 filing documents lower traffic, promotions and occupancy deleverage. | Sustained weakness moves evidence toward O4; product-led reversal favors O2. |
| Post-Q2 card sales, web traffic and Halloween assortment | O1/O2/O4 | **Missing primary verification.** Raised by practitioner analysis after the weigh stage. | Verified sustained recovery would favor O2/O1 over O4; no change now. |
| Repeat purchase and demand depletion | O1/O2/O4 | Present in the research moat analysis but under-emphasized in the outside-topic table. A one-time customized product creates no contractual repeat demand. | Measured repeat frequency and accessory attachment would affect DTC durability, not create an outcome by itself. |
| New-store economics and at least 50 FY2026 openings | O1/O2 | Already weighed; mature cohorts support returns, but current cohorts and overhead returns remain undisclosed. | Better current-cohort returns favor O1/O2; poor cohorts favor O4. |
| Commercial and partner scaling | O1/O2/O3 | Already weighed and central to Argus, Kennondale and practitioner theses. | Additive DTC plus external growth produces O1; external substitution produces O3. |
| Walmart and repeatable wholesale replenishment | O1/O3 | Already weighed: program did not repeat and management said some opportunities were delayed. | Repeatable replenishment favors O1; episodic wholesale with weaker DTC favors O3. |
| International partner and franchise expansion | O1/O2/O3 | Already weighed; partner-funded sites reduce BBW site capex but contract economics remain undisclosed. | Outcome depends on whether growth is additive and cash-generative. |
| Adult, nostalgia, licensing, gifting and collectibles | O1/O2 | Already weighed. Product popularity is not a moat without retained demand or protected economics. | Sustained repeat demand favors O1/O2. |
| ICON Park, Hello Kitty and premium personalization | O1/O2 | Already weighed. Openings prove execution, but no location-level return data are available. | Proven incremental returns favor O1; ordinary store economics remain O2. |
| Tariffs, China/Vietnam sourcing and petroleum inputs | All | Already weighed in primary filings and guidance. | Cross-cutting operating condition; O5 only if it causes a failure trigger. |
| CEO succession and Chief Growth Officer departure | All | Already weighed. | Assigned by subsequent operating evidence, not by the personnel event. |
| Plush competition and trend volatility | O1/O2/O4 | Already weighed; filing names multiple direct and substitute competitors. | Faster substitution attacks margin and O1 durability; stable demand favors O2. |
| Claimed monopoly or structural experience barrier | O1 and terminal economics | **Outside claim rejected by primary evidence.** Filing states low entry barriers; patents end in 2032–2033. | If supported, it could justify longer excess returns; current evidence does not. |
| Product quality, employee selling pressure and customer frustration | O4 | Already weighed with low evidentiary weight because available reports are anecdotal. | Verified defect, turnover or engagement deterioration would favor O4. |
| EU Toy Safety Regulation and product passports | All surviving outcomes | Already weighed; applies from August 1, 2030. | Compliance cost is embedded in operating paths; not a standalone outcome. |
| Dividends, repurchases and lower cash | Financing across all IDs | Already weighed. Capital returns follow operating reinvestment and stop first in O4/O5. | Does not alter owner cash or shares under the mandated model convention. |
| Pending acquisition, backlog or transformational contract | Partition by acquired mechanism | No such item disclosed through the valuation date. | Assigned to the applicable operating outcome if one later becomes binding. |

## Bridge

These are diagnostics only and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Argus September 2026, reported `$54` fair value from `14×` FY2027 EPS | Change only diluted shares from `12.330489m` to Argus’s forecast `12.1m`, holding model equity value constant | **+$0.46**, producing `$24.62` | The `14×` one-year EPS method replaces rather than modifies the DCF. Argus supplies no discount rate, terminal RONIC, moat life or owner-cash schedule, so the remaining gap cannot be decomposed convention by convention. |
| Kennondale December 2024 DCF | Replace only the model’s P10 perpetuity with `7×` P10 EBITDA; retain the ten-period horizon and all model drivers | **+$2.04**, producing `$26.19` | — |
| Kennondale December 2024 DCF | From the preceding diagnostic, move only the `7×` exit from P10 to P2, the closest current-run date to FY2028 | **+$7.97**, producing `$34.16` | The report’s original 2024–2028 timing and interim cash flows cannot be exactly reproduced from the current valuation date. |
| Kennondale December 2024 DCF | From the preceding diagnostic, change only shares from `12.330489m` to its historical `13.8m` | **−$3.64**, producing `$30.52` | Kennondale projected later repurchases but did not disclose a terminal diluted count or complete repurchase schedule. |
| Kennondale December 2024 DCF | Discount-rate, moat-life and terminal-return conventions | — | Report does not disclose its discount rate, terminal RONIC or explicit moat duration. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand platform | **15%** | **$42.92** |
| O2 | Store engine | **41%** | **$28.12** |
| O3 | External pivot | **18%** | **$23.99** |
| O4 | Managed contraction | **23%** | **$8.14** |
| O5 | Solvency break | **3%** | **$0.00** |
|  | **Scenario-weighted value** | **100%** | **$24.16** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No compare-stage discrepancy was adopted | All | **Unchanged** | **Unchanged; weighted value remains $24.16** |