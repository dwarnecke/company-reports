# UBER refutation

All sources were retrieved November 26, 2026. Calculations were independently rerun in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/UBER/UBER-20261127T021737Z-8af1/workings/04-refute-audit.ps1) using `[decimal]` arithmetic and repeated multiplication.

## Findings

### Baseline, discount rate and owner cash

The historical baseline reproduces:

- TTM revenue: `52,017 + 42,160 − 37,651 = $56,526 million`.
- Operating income: `5,565 + 5,260 − 3,791 = $7,034 million`.
- Net income attributable to Uber: `10,053 + 3,169 − 9,757 = $3,465 million`.
- D&A **$769 million**, capex **$314 million**, SBC **$2,074 million**, and working-capital cash source **$1,493 million**.

Inputs agree with Uber’s [2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000015/uber-20251231.htm) and [Q3 2026 Form 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), pages 5 and 10–11.

A mechanical historical owner-cash diagnostic is:

`$3,465 NI + $769 D&A − $314 capex + $1,493 WC source − $1,566 acquisition cash + $3,986 net borrowing = $7,833 million`.

This is not normalized earning power: reported net income contains investment losses and tax effects, while acquisition cash is unusually large.

The discount rate is correct. Treasury’s November 25 row reports **4.85%** for ten years, and Damodaran reports a **4.41%** November 1 trailing-twelve-month adjusted-payout ERP. Thus `r=9.26%` without intermediate rounding. The probabilities total exactly **1.00**. Sources: [U.S. Treasury, 2026 Daily Treasury Par Yield Curve, November 25 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran/NYU, November 1, 2026 ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Period 1 also survives challenge. The assumed Q4 segment run rate is **$15.3 billion per quarter**, 3.6% above Q3 revenue of $14.766 billion, while management’s Q4 Gross Bookings midpoint is $64.25 billion, 7.4% above Q3. Revenue growing more slowly than bookings is consistent with the disclosed UK presentation change. Source: Uber, [Q3 2026 results, guidance and segment tables](https://investor.uber.com/news-events/news/press-release-details/2026/Uber-Announces-Results-for-Third-Quarter-2026/).

### Reproduced model checks

Before corrections, the independent implementation reproduced every outcome’s value to less than half a cent:

| ID | Published model | Independent reproduction |
|---|---:|---:|
| O1 | $154.80 | $154.80 |
| O2 | $112.14 | $112.14 |
| O3 | $53.12 | $53.12 |
| O4 | $38.03 | $38.03 |
| O5 | $49.04 | $49.04 |

Other checks passed:

- Every operating balance sheet balances exactly before display rounding.
- Interest is charged on opening debt.
- SBC remains an expense and is not added back.
- Period-11 investment is exactly `(g/R) × NOPAT`.
- O4 uses `R=r`, including when `r` moves in sensitivity testing.
- Discount factors are built for ten period ends.
- Holding period-5 margin, capex, D&A and working-capital ratios reproduces the model’s original fade sensitivities.
- All unfloored equity values are positive, so the zero floor does not bind.

### R1 — Delivery Hero debt omitted

The model consolidates Delivery Hero’s revenue from period 2 and nets its cash into the acquisition economics, but carries none of its debt. That is an internally inconsistent acquisition balance sheet.

Delivery Hero’s June 2026 debt-maturity profile contains approximately **€5.098 billion**:

`€6m + €750m + €500m + €1,000m + €1,616m + €1,226m = €5,098m`.

Delivery Hero reported **€2.6 billion cash** at September 30 and no subsequent debt retirement; the September transaction repriced, rather than repaid, the $1.332 billion 2029 term loan. Sources: Delivery Hero, [November 2026 company presentation, page 33, debt maturity profile](https://ir.deliveryhero.com/media/document/c3b3cce7-9a8c-467b-8e57-1f4c35108e92/assets/26-11-09_Company_Presentation.pdf?disposition=inline); [Q3 2026 trading update, liquidity section](https://ir.deliveryhero.com/news/delivery-hero-hits-one-billion-orders-in-q3-as-growth-accelerates-further-raises-full-year-guidance/570346a6-5fee-4330-b7e1-b5a40b8b9d4c).

At the model’s $1.0975-per-euro rate, gross debt is **$5,595.055 million**. Uber’s financing agreements expressly permit proceeds to refinance Delivery Hero indebtedness, confirming that the debt does not disappear at closing. Source: Uber, [July 16, 2026 Form 8-K, Bridge Credit Agreement](https://www.sec.gov/Archives/edgar/data/1543151/000155278126000382/e26302_uber-8k.htm), Item 1.01.

The correction adds $5,595.055 million to consolidated debt at the end of period 1. It is debt assumed with the acquired company, not cash proceeds received by Uber owners, so it does not enter period-1 net borrowing or owner cash. It begins accruing interest in period 2, consistent with the model’s end-of-period acquisition timing.

This reduces the probability-weighted value by **$1.27 per share**.

### R2 — NCI deduction contradicted by the latest filing

The model assumes noncontrolling interests receive **2%** of positive post-tax earnings. Uber’s latest nine-month filing reports:

- Net income including NCI: **$3,267 million**.
- Net income attributable to NCI: **$98 million**.
- Observed NCI share: `98 / 3,267 = 3.00%`.

Q3 alone was higher—$57 million on $569 million—but is too volatile to use as a steady-state ratio. Source: Uber, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1543151/000154315126000041/uber-20260930.htm), Consolidated Statements of Operations, HTML lines 247–252.

The correction uses **3.0%** in every forecast and terminal period. That is the latest sustained reported rate and remains conservative relative to the possible NCI created if less than all Delivery Hero shares are tendered. The final tender result was not available on the valuation date, so the evidence does not support a more specific post-close percentage.

Applied after R1, this reduces weighted value by another **$1.04 per share**.

### Outcome and probability challenge

The outcome set is not a full matrix: regulation or acquisition failure could coexist with either AV architecture. Nevertheless, the cases are framed as the company-determining cause rather than every possible condition. O1, O2 and O4 are mutually exclusive AV structures; O3 and O5 capture distinct dominant failures with their other conditions held at middle cases. Splitting every combination would violate the weigh-stage instruction to keep broad conditions inside outcomes.

The 66.56% initial Delivery Hero acceptance was already known when probabilities were set. The additional acceptance period ended November 24, but neither Uber nor Delivery Hero had published the final result by November 26. Delivery Hero’s transaction timeline still listed final publication as pending. Source: Delivery Hero, [Q3 2026 transaction timeline](https://ir.deliveryhero.com/media/document/75a92c45-41dd-486c-8ffd-accde4e06ba0/assets/Delivery_Hero_Q3_2026_Trading_Update.pdf?disposition=inline); [takeover-offer document page](https://ir.deliveryhero.com/takeoveroffer).

There is therefore no new primary evidence requiring a probability change or a new outcome.

### Moat and terminal-return challenge

Research classified every asserted moat as outcome-dependent, not unconditionally structural. The model only assigns `R>r` where the outcome itself assumes the relevant barrier survives:

- O1: marketplace demand plus multi-partner AV commercialization.
- O2: local marketplace liquidity and shared product infrastructure.
- O3: regulatory and compliance scale across the core network.
- O5: the original Mobility and Delivery marketplace survives acquisition failure.
- O4: no company-wide moat; `R=r`.

These barriers sit in Mobility and Delivery, which carry the company’s profit, rather than in immaterial Freight. The gating is therefore internally consistent.

The historical benchmark is weak because the prior invested-capital estimate is judgmental and the model’s $8.248 billion normalized operating income excludes some recurring costs. Replacing that numerator with reported TTM operating income still produces an approximate after-tax book return of:

`$7,034 × (1−24%) / (($28,154 + $23,600)/2) = 20.66%`.

That remains above every terminal R of 9.26%–15%. The benchmark does not prove those returns will occur, but it does not disprove them. No terminal R is changed.

### Acquisition cash, working capital and excess assets

The model’s explanation of its **$10.3 billion** net Delivery Hero/ezCater amount was imprecise: SSW’s $1.6 billion consideration is not immediate net cash to Uber because Uber agreed to finance a majority of SSW’s purchase. Source: Uber, [Delivery Hero transaction presentation, slide 12, HTML lines 105–106](https://www.sec.gov/Archives/edgar/data/1543151/000155278126000382/e26302_ex99-2.htm).

The number itself is not disproved. It can be reconciled approximately without treating SSW proceeds as cash:

`314m shares × €41.50 × $1.0975 × (1−24.5% directly owned) + $2.3bn ezCater − €2.6bn Delivery Hero cash × $1.0975 ≈ $10.24bn`.

The period-1 other-reinvestment assumptions of $11.3–$12.8 billion leave $1.0–$2.5 billion for the SSW loan, transaction costs and outcome-specific investment. The correction is therefore to the explanation, not the value.

The working-capital forecast does not perpetuate all of the historical insurance-reserve benefit: its target fades from opening normalized NWC of approximately negative 4% of revenue toward negative 2%, zero or positive 1%, depending on the outcome. The $1.5 billion expected UK VAT payment is not separately traceable, but payment creates a receivable that Uber says will be returned with interest if it prevails. The evidence establishes a liquidity requirement, not a $1.5 billion economic loss. Source: Q3 2026 10-Q, Note 11, HTML lines 1246–1252. No value correction is supportable without inventing the appeal result and timing.

Adding the $870 million pledged Aurora investment while also retaining the related exchangeable debt is economically consistent: the model includes both the asset and its financing claim. Excluding only the asset would double-count the restriction. Other investment values remain volatile and partly illiquid, but no filing proves their reported carrying values wrong on the valuation date.

## Corrections

The corrected model makes two numerical changes:

1. Add **$5,595.055 million** of acquired Delivery Hero gross debt at the end of period 1, without treating it as cash borrowing received by owners.
2. Increase the NCI share of positive post-tax income from **2.0% to 3.0%**.

Probabilities, growth, margins, reinvestment, excess assets, diluted shares, `r`, `g`, `R` and `L` remain unchanged.

Corrected terminal checks are:

| ID | Period-11 NOPAT | `(g/R) × NOPAT` | Period-11 owner cash | Period-10 terminal value |
|---|---:|---:|---:|---:|
| O1 | $32,561.4 | $7,597.7 | $26,963.6 | $468,118.5 |
| O2 | 23,256.9 | 5,367.0 | 19,214.9 | 306,947.6 |
| O3 | 10,778.5 | 2,449.7 | 8,134.2 | 120,327.7 |
| O4 | 7,657.9 | 1,654.0 | 5,129.4 | 70,653.0 |
| O5 | 11,636.3 | 2,644.6 | 8,649.9 | 127,957.1 |

The probability-weighted value falls from **$101.81 to $99.50 per share**, a reproduced change of **negative $2.31**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Delivery Hero revenue and cash were incorporated but €5.098bn of gross debt was omitted; Delivery Hero’s November presentation, p. 33, and Uber’s July 16 Form 8-K show the debt and refinancing requirement. | **Confirmed—applied** | **−$1.27** |
| R2 | Assumption | The 2% NCI deduction conflicts with nine-month 2026 NCI of $98m on $3,267m consolidated income in Uber’s Q3 10-Q, statements of operations. | **Confirmed—applied** | **−$1.04** |
| R3 | Calculation error | Independent checks reproduced the TTM baseline, `r=9.26%`, probability sum, period-1 construction, discounts, terminal investment, original sensitivities and all balance-sheet identities. | **Rejected** | $0.00 |
| R4 | Assumption | O3 and O5 can coexist with an AV path, but each is explicitly a distinct dominant cause, and no final tender result or other post-valuation evidence contradicts the probabilities. | **Rejected** | $0.00 |
| R5 | Assumption | The terminal moats are outcome-dependent and located in profit-carrying Mobility and Delivery; even reported-income ROIC of 20.66% remains above every selected R. | **Rejected** | $0.00 |
| R6 | Assumption | The model incorrectly described SSW consideration as available proceeds, but $10.3bn remains reconcilable from remaining tender cash, ezCater and target cash, with additional P1 reinvestment covering the SSW loan. | **Partly confirmed—applied to explanation** | $0.00 |
| R7 | Assumption | Insurance working-capital benefit, UK VAT and illiquid investments create real timing risk, but the model fades NWC and the sources do not establish a permanent VAT loss or an incorrect investment carrying value. | **Rejected** | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $154.80 | **$151.85** |
| O2 | $112.14 | **$109.74** |
| O3 | $53.12 | **$51.38** |
| O4 | $38.03 | **$36.47** |
| O5 | $49.04 | **$47.27** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $185.53 | $128.22 | $135.17 | $132.58 |
| O2 | $130.83 | $94.49 | $99.06 | $99.56 |
| O3 | $59.35 | $45.46 | $45.09 | $48.11 |
| O4 | $40.67 | $33.21 | $30.35 | $36.58 |
| O5 | $55.47 | $41.24 | $39.78 | $33.58 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Orchestrator | 0.30 | **$151.85** |
| O2 | Hybrid Marketplace | 0.35 | **$109.74** |
| O3 | Regulated Network | 0.15 | **$51.38** |
| O4 | Autonomy Bypass | 0.15 | **$36.47** |
| O5 | Acquisition Repair | 0.05 | **$47.27** |
| **Total / probability-weighted value** |  | **1.00** | **$99.50** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.30 → 0.30 | $154.80 → $153.47 |
| R1 | O2 | 0.35 → 0.35 | $112.14 → $110.87 |
| R1 | O3 | 0.15 → 0.15 | $53.12 → $51.88 |
| R1 | O4 | 0.15 → 0.15 | $38.03 → $36.83 |
| R1 | O5 | 0.05 → 0.05 | $49.04 → $47.75 |
| R2 | O1 | 0.30 → 0.30 | $153.47 → $151.85 |
| R2 | O2 | 0.35 → 0.35 | $110.87 → $109.74 |
| R2 | O3 | 0.15 → 0.15 | $51.88 → $51.38 |
| R2 | O4 | 0.15 → 0.15 | $36.83 → $36.47 |
| R2 | O5 | 0.05 → 0.05 | $47.75 → $47.27 |