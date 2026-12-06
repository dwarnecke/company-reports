# TSLA Refutation

The corrected probability-weighted scenario value is **$73.51/share**, versus **$73.55** modeled. Probabilities and outcome definitions remain unchanged.

Four corrections were applied:

1. The terminal cash-flow formula incorrectly grew period-10 interest by `1 + g`; correcting it reduces weighted value by **$0.05/share**.
2. The reported “P7 ratios held” sensitivity changed only terminal cash flow, not periods 8–10. The corrected sensitivities are materially lower.
3. The weigh stage wrongly rejected a possible SpaceX combination: Tesla disclosed that a special committee is actively exploring arrangements including a business combination.
4. The latest proxy record-date share count is 27,793 shares lower than the 10-Q cover count used by the model. This has less than a one-cent effect.

All monetary amounts below are USD millions except per-share amounts.

## Findings

### Terminal cash flow

The model calculated terminal owner cash as:

\[
OCF_{11}=OCF_{10}(1+g)
\]

That mechanically grew period-10 interest. Under the modeled financing convention, period-11 interest must instead equal period-10 ending debt times the terminal interest rate. All other period-10 ratios can scale with terminal revenue.

| Outcome | Modeled P11 owner cash | Correct P11 owner cash | Per-share effect |
|---|---:|---:|---:|
| O1 | 77,254.445 | 77,193.660 | (0.104866) |
| O2 | 37,480.902 | 37,404.648 | (0.131552) |
| O3 | 11,055.724 | 11,045.309 | (0.017966) |
| O4 | 6,887.881 | 6,884.726 | (0.005443) |
| O5 | (116.541) | (120.282) | (0.004946) |

The weighted effect is **negative $0.049834/share**, or **negative $0.05** rounded.

### Fade sensitivity

The old calculation applied P7 operating and reinvestment ratios only to period-10 revenue for the terminal value. Periods 8–10 retained their faded ratios, contradicting the stated “P7 ratios held through terminal” description.

The correct test holds P7 operating margin, D&A, capex, working-capital and other-reinvestment ratios through periods 8–10 and terminal, recalculating debt, interest, tax and owner cash.

| Outcome | Reported P7 sensitivity | Correct sensitivity | Difference |
|---|---:|---:|---:|
| O1 | 140.18 | 133.78 | (6.41) |
| O2 | 61.15 | 57.11 | (4.04) |
| O3 | 21.33 | 20.11 | (1.22) |
| O4 | 9.81 | 8.63 | (1.17) |
| O5 | 0 floor; (0.70) unfloored | 0 floor; (1.02) unfloored | 0 reported; (0.33) unfloored |

This does not alter the representative outcome values; it corrects a sensitivity.

### SpaceX combination

The prior conclusion that “no primary evidence supports defining or assigning probability to a combination outcome” was wrong. Tesla’s latest 10-Q states that its board formed a disinterested special committee to explore deepening the SpaceX relationship, expressly including a possible business combination. It also says there is no assurance of a transaction and that one would require a favorable committee recommendation and any necessary shareholder approval. [Tesla Q3 2026 Form 10-Q, Item 5, p. 41](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

The corrected disposition is:

- It is a **prospective cross-cutting condition**, not a rejected topic.
- It is not yet a complete, separately valuable outcome because there is no definitive agreement, exchange ratio, financing structure, combined financial information or recommendation.
- Making it O7 now would overlap all six operating tails without supplying an observable representative path.
- It is resolved by a definitive agreement or termination disclosure, special-committee recommendation, exchange ratio, transaction financial statements and required shareholder vote.

No numeric probability or value can be assigned from the available terms.

### Diluted shares

The model used the October 15 10-Q cover count. The October 13 proxy record-date count is newer:

\[
3,952.730153-423.743904+17.000
=3,545.986249\text{ million shares}
\]

The 423.744 million CEO shares remained unearned; the same 17 million other potential awards used by the original analysis are retained. [Tesla 2026 proxy, pp. 69 and 75–77](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm).

| Outcome | Effect from corrected shares |
|---|---:|
| O1 | +0.001402 |
| O2 | +0.000664 |
| O3 | +0.000227 |
| O4 | +0.000135 |
| O5 | +0.000009 |
| Weighted | +0.000576 |

The effects round to zero cents individually, although the weighted total crosses from $73.50 to $73.51 when rounded.

## Baseline recomputation

Inputs are sourced facts; TTM values are derived as FY2025 + 9M2026 − 9M2025.

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 94,827 | 78,669 | 69,926 | **103,570** |
| Net income attributable to common | 3,794 | 2,378 | 2,954 | **3,218** |
| D&A and impairment | 6,148 | 5,061 | 4,505 | **6,704** |
| Capex | 8,527 | 13,014 | 6,134 | **15,407** |
| Working-capital investment | (642) | (4,368) | (856) | **(4,154)** |
| SBC | 2,825 | 3,346 | 1,871 | **4,300** |
| Reported debt issuance less repayment | 40 | 880 | (566) | **1,486** |

Sources: [Tesla 2025 Form 10-K, statements of operations and cash flows, pp. 50 and 53](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm); [Tesla Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

The arithmetical TTM owner-cash bridge remains:

\[
3,218+6,704-15,407-(-4,154)+1,486
=\mathbf{155}
\]

However, the **$155 million is not cleanly comparable with the forecast**. Reported debt cash flows include asset-backed funding that the model classifies as an operating liability. Automotive, energy and cash-equity operating-funded principal declined from approximately $4.252 billion at September 2025 to $3.316 billion at September 2026, but the filings do not split every repayment in the cash-flow statement by facility. An exact policy-consistent historical net-borrowing amount therefore cannot be established. [Tesla Q3 2025 Form 10-Q, Note 7, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828025045968/tsla-20250930.htm); [Tesla Q3 2026 Form 10-Q, Note 8, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

## Constants and rate check

- Security: Tesla, Inc. common stock, Nasdaq Global Select Market, ticker TSLA.
- Valuation date: **2026-11-15**.
- Treasury 10-year nominal par yield: **5.15% on 2026-11-13**, the newest business-day observation. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran TTM adjusted-payout implied ERP: **4.41% on 2026-11-01**. [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Derived hurdle:

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

- Corrected diluted shares: **3,545.986249 million**.
- Excess assets: **$33,457 million**, unchanged.
- Financing debt: **$6,224 million**.
- Operating invested capital: **$52,761 million**.
- Derived leverage:

\[
L=\frac{6,224}{52,761}
=\mathbf{11.79659218\%}
\]

The rate and leverage calculations reproduce. The probabilities sum to exactly **1.00**.

## Period-1 test

The normalized Q3 annualized comparisons are derived as follows:

- Revenue: `(28,046 + 339 one-off revenue reversal) × 4 = 113,540`.
- Operating margin: `(718 − 447 net tariff benefit) / 28,385 = 0.95%`.
- Capex: `4,732 × 4 = 18,928`.
- D&A: `1,852 × 4 = 7,408`.
- Tax: `152 / 956 = 15.90%`.

Tesla supplied no quantitative revenue, operating-margin or D&A guidance. It guided to more than $20 billion of 2026 capex, with $13.014 billion spent through September. [Tesla Q3 2026 Form 10-Q, MD&A “Material Cash Requirements,” p. 38](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

| Outcome | Revenue | Operating margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 128,969 | 5.00% | 23,516 | 8,959 | 22% |
| O2 | 123,037 | 4.00% | 21,936 | 8,544 | 22% |
| O3 | 119,825 | 3.50% | 20,337 | 8,319 | 22% |
| O4 | 112,947 | 2.00% | 19,236 | 7,838 | 23% |
| O5 | 105,626 | (1.00%) | 17,154 | 7,325 | 20% |
| O6 | 100,000 | (3.00%) | 20,000 | 7,000 | 0% |

The figures more than 10% from the normalized run rate remain outcome-conditional rather than filing forecasts:

- O1’s revenue, capex and D&A assume the autonomous-network mechanism begins converting fleet and compute spending.
- O2’s capex and D&A assume robot production scale.
- O3’s D&A reflects the existing heavy capex program entering service.
- O6’s revenue decline follows the funding-failure mechanism.
- The margin differences are the defining economics of the six mutually exclusive outcomes.

No new filing evidence establishes that these conditional values are wrong.

## Owner-cash and balance-sheet checks

Every owner-cash line reproduced:

\[
NI+D\&A-Capex-WC-Other+Net\ borrowing
\]

| ID | Period | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1 | 4,884 | 8,959 | 23,516 | 1,290 | 1,290 | 2,022 | (10,231) |
| O1 | 10 | 91,257 | 36,852 | 47,089 | 4,095 | 4,095 | 2,174 | 75,004 |
| O2 | 1 | 3,693 | 8,544 | 21,936 | 1,230 | 1,230 | 1,870 | (10,289) |
| O2 | 10 | 54,014 | 24,593 | 38,426 | 3,074 | 3,074 | 2,357 | 36,389 |
| O3 | 1 | 3,126 | 8,319 | 20,337 | 599 | 599 | 1,559 | (8,531) |
| O3 | 10 | 16,008 | 13,080 | 17,191 | 934 | 934 | 705 | 10,734 |
| O4 | 1 | 1,596 | 7,838 | 19,236 | 1,129 | 565 | 1,545 | (9,953) |
| O4 | 10 | 10,550 | 10,219 | 12,408 | 1,460 | 730 | 517 | 6,687 |
| O5 | 1 | (1,243) | 7,325 | 17,154 | 528 | 528 | 1,284 | (10,844) |
| O5 | 10 | 1,298 | 6,411 | 7,327 | 458 | 229 | 189 | (115) |

O6 owner cash is `(19,687)`, `(17,230)` and `(11,642)` in periods 1–3, producing the reproduced unfloored negative value and a zero common-equity floor.

For every O1–O5 period:

- Ending productive assets equal opening productive assets plus capex less D&A.
- Ending other operating capital equals opening balance plus working-capital and other reinvestment.
- Ending invested capital equals productive assets plus other operating capital.
- Ending debt equals opening debt plus net borrowing.
- Revenue equals the sum of the three modeled driver components.

All identities balanced within **$0.000001 million**.

Cash generated or consumed between September 30 and November 15 remains treated through the model’s negative $817 million adjustment to excess assets. Actual intervening results were not disclosed, so it remains an estimate rather than a sourced fact.

## Financing and excess-assets challenges

The $15 billion operating-cash minimum is a judgment, but evidence does not establish that it is too high. Tesla held roughly $16–18 billion of cash at recent reporting dates, guides to more than $20 billion of 2026 capex and operates global manufacturing, service and warranty obligations. The facilities’ $5 billion minimum-liquidity covenant is not evidence that only $5 billion is operationally required. [Tesla September 29, 2026 Form 8-K, Items 1.01–2.03](https://www.sec.gov/Archives/edgar/data/1318605/000162828026063820/tsla-20260929.htm).

Using $5 billion instead of $15 billion would add a mechanically derived **$2.82/share to every outcome and the weighted value**, but the evidence does not support applying it.

The asset-backed funding treatment remains a limitation. The filing supports classifying automotive and energy ABS as operating funding tied to specific receivables and lease assets. It does not support a constant future 33.52% funded share. The model’s other-reinvestment ratios are stated net assumptions but do not separately roll gross finance assets, ABS liabilities and their interest cost. The effect cannot be calculated without outcome-specific financing-receivable originations, securitization advance rates and funding costs.

## Moat and terminal-return test

Tesla reports 10.2 million cumulative deliveries and 1.74 million active FSD subscriptions, supporting the existence of a current proprietary fleet-data barrier. The filing does not establish that the data produces superior autonomy economics; that benefit remains outcome-dependent. [Tesla Q3 2026 Update, slides 5 and 8](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm).

| Outcome | Cash-flow RONIC | Balance-sheet RONIC | Against 9.56% hurdle | Finding |
|---|---:|---:|---|---|
| O1 | 15.08% | 16.63% | Above | Supported only inside O1 by the outcome-dependent proprietary-data moat. Automotive and services are 90.23% of P10 revenue, so the moat sits in a segment large enough to carry the return. |
| O2 | 8.28% | 9.27% | Below | No terminal moat required. |
| O3 | 8.41% | 8.19% | Below | No terminal moat required. |
| O4 | 7.70% | 6.31% | Below | No terminal moat required. |
| O5 | 1.14% | 1.59% | Below | No terminal moat required. |

No moat reclassification is supported. The Supercharger, prepaid-software and energy-contract advantages remain time-boxed and do not support terminal excess returns.

## Corrected valuation sensitivities

| Outcome | Correct value | No-net-borrowing value | `r − 100 bp` | `r + 100 bp` | Correct P7-ratio sensitivity |
|---|---:|---:|---:|---:|---:|
| O1 | 178.82 | 173.34 | 220.88 | 148.41 | 133.78 |
| O2 | 84.73 | 79.25 | 104.90 | 70.20 | 57.11 |
| O3 | 29.00 | 26.99 | 34.91 | 24.76 | 20.11 |
| O4 | 17.23 | 15.62 | 20.78 | 14.70 | 8.63 |
| O5 | 1.09 | 0.36 | 0.84 | 1.31 | 0 floor; (1.02) unfloored |
| O6 | 0.00 | 0.00 | 0.00 floor | 0.00 floor | Not applicable |

No Tesla filing was published after the November 15 valuation date as of the retrieval time. Sources were retrieved **2026-11-15 at approximately 02:57 CST**. The reproducible decimal calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261115T074405Z-fde3/workings/04-refute-recompute.ps1:1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Terminal owner cash grew P10 interest by `1+g` instead of charging the terminal rate on P10 ending debt. Correct the complete P11 bridge. | Confirmed | Yes | O1 **−$0.10**; O2 **−$0.13**; O3 **−$0.02**; O4 **−$0.01**; O5 **$0.00** (−$0.00495 unrounded); O6 $0; weighted **−$0.05**. |
| **R2** | Calculation error | The stated P7-ratio sensitivity left periods 8–10 faded. Hold P7 operating and reinvestment ratios through P10 and terminal. | Confirmed | Yes | Central values: O1–O6 and weighted **$0.00**. Sensitivity effects: O1 −$6.41; O2 −$4.04; O3 −$1.22; O4 −$1.17; O5 $0 floored/−$0.33 unfloored. |
| **R3** | Outside discrepancy | The weigh stage rejected a SpaceX combination despite the Q3 10-Q disclosing a special committee exploring arrangements including a business combination. Retain it as a prospective cross-cutting condition. | Confirmed | Yes | Cannot be computed for O1–O6 or weighted value: no agreement, exchange ratio, financing structure or combined financials. |
| **R4** | Calculation error | The October 13 proxy record count is newer than the October 15 10-Q cover count. Correct diluted shares from 3,546.014042 million to 3,545.986249 million. | Confirmed | Yes | O1 +$0.001402; O2 +$0.000664; O3 +$0.000227; O4 +$0.000135; O5 +$0.000009; O6 $0; weighted +$0.000576. All round to $0.00. |
| **R5** | Assumption | TTM $1.486 billion net borrowing includes asset-backed flows treated as operating funding in the forecast. The $155 million bridge is arithmetically correct but not policy-comparable. Facility-level cash repayments are missing. | Partly confirmed | Yes | O1–O6 and weighted central values $0.00 because the DCF schedules start from operating drivers rather than the $155 million baseline. A corrected historical amount cannot be computed. |
| **R6** | Assumption | The $15 billion operating-cash minimum was challenged against the $5 billion facility covenant. Historical cash, capex and scale do not show the judgment wrong. | Rejected | No | Alternative sensitivity: **+$2.82** to O1–O6 and weighted value; not applied. |
| **R7** | Assumption | O1’s terminal return above `r` was challenged against moat durability. The installed fleet-data barrier exists now, is assigned to Automotive and covers a sufficiently large portion of O1, while the benefit remains explicitly outcome-dependent. | Rejected | No | O1–O6 and weighted **$0.00**. |
| **R8** | Assumption | Future asset-backed operating funding is not explicitly rolled from gross finance assets, liabilities and interest. The current funded share does not establish future shares. | Unresolved | No | O1–O5 and weighted effect cannot be computed without outcome-specific originations, advance rates and funding costs; O6 $0. |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Autonomous Network | 178.93 | **178.82** |
| O2 Robotics Scale | 84.87 | **84.73** |
| O3 Industrial Expansion | 29.02 | **29.00** |
| O4 Energy Pivot | 17.23 | **17.23** |
| O5 Capital Impairment | 1.09 | **1.09** |
| O6 Funding Failure | 0.00 | **0.00** |
| **Probability-weighted** | **73.55** | **73.51** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Autonomous Network | 30% | **$178.82** |
| O2 | Robotics Scale | 8% | **$84.73** |
| O3 | Industrial Expansion | 37% | **$29.00** |
| O4 | Energy Pivot | 13% | **$17.23** |
| O5 | Capital Impairment | 10% | **$1.09** |
| O6 | Funding Failure | 2% | **$0.00** |

Probability total: **1.00**. Corrected probability-weighted scenario value: **$73.51/share**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 30% → 30% | 178.928398 → 178.823532 |
| R1 | O2 | 8% → 8% | 84.865181 → 84.733628 |
| R1 | O3 | 37% → 37% | 29.019335 → 29.001368 |
| R1 | O4 | 13% → 13% | 17.234220 → 17.228778 |
| R1 | O5 | 10% → 10% | 1.091324 → 1.086378 |
| R2 | O1 | 30% → 30% | Central unchanged; P7 sensitivity 140.183203 → 133.775315 |
| R2 | O2 | 8% → 8% | Central unchanged; P7 sensitivity 61.152608 → 57.111189 |
| R2 | O3 | 37% → 37% | Central unchanged; P7 sensitivity 21.327350 → 20.110202 |
| R2 | O4 | 13% → 13% | Central unchanged; P7 sensitivity 9.807518 → 8.632952 |
| R2 | O5 | 10% → 10% | Central unchanged; unfloored sensitivity (0.696065) → (1.022427) |
| R3 | O1–O6 | Unchanged | Unchanged; SpaceX transaction reclassified as an unresolved cross-cutting condition |
| R4 | O1 | 30% → 30% | 178.823532 → 178.824933 |
| R4 | O2 | 8% → 8% | 84.733628 → 84.734293 |
| R4 | O3 | 37% → 37% | 29.001368 → 29.001595 |
| R4 | O4 | 13% → 13% | 17.228778 → 17.228913 |
| R4 | O5 | 10% → 10% | 1.086378 → 1.086387 |
| R5 | O1–O6 | Unchanged | Central values unchanged; TTM owner-cash comparison relabeled as non-comparable under the forecast debt classification |