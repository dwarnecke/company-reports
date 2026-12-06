# Johnson & Johnson (NYSE: JNJ) — Model stage

**Valuation date:** 2026-10-27 (America/Chicago). **Security:** Johnson & Johnson common stock, $1 par value, NYSE: JNJ. **Currency:** USD; schedule amounts are **$ billions** except per-share values. Periods end 2027-10-26 through 2036-10-26.

## Result

The probability-weighted scenario value is **$109.5 per JNJ share [D]**. This is a scenario value, not a statistical expectation. No market quote, consensus estimate, price target or reverse DCF entered the assumptions.

| ID | Outcome | Probability [J] | Per-share value [D] |
|---|---|---:|---:|
| O1 | Innovation Compounding | 25% | $141.8 |
| O2 | Managed Renewal | 45% | $106.8 |
| O3 | Exclusivity Squeeze | 20% | $80.1 |
| O4 | Platform Dislocation | 9% | $110.1 |
| O5 | Capital Failure | 1% | $0.0 (unfloored **-$3.4**) |
|  | **Probability-weighted scenario value** | **100%** | **$109.5** |

O4 is worth more than O2 because it combines O1’s pharmaceutical-renewal path with a MedTech platform failure; the outcomes are mechanisms, not an ordered bull/base/bear ladder.

## Evidence convention and primary sources

**[S]** = sourced fact; **[D]** = reproduced calculation; **[J]** = disclosed judgment. Sources were retrieved 2026-10-27 at 21:44 CDT.

- **S1 — SEC / Johnson & Johnson, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm):** balance sheet p. 1; earnings pp. 2–3; cash flows pp. 6–7; Notes 4 and 8–11 pp. 13–34; segments and MD&A pp. 25–29 and 37–52.
- **S2 — SEC / Johnson & Johnson, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm):** Business pp. 1–3; products and franchises pp. 24–28; statements pp. 43–47; Notes 4–7, 12, 15 and 17.
- **S3 — Johnson & Johnson, [Q3 2026 results and schedules](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-reports-Q3-2026-results-raises-2026-guidance/default.aspx):** guidance, sales, adjusted earnings and GAAP reconciliation.
- **S4 — SEC / Johnson & Johnson, [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/200406/000020040626000153/jnj-20260628.htm):** earnings pp. 2–3, cash flows pp. 6–7 and segment note pp. 25–27.
- **S5 — SEC / Johnson & Johnson, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040624000013/jnj-20231231.htm):** earnings p. 45 and cash flows p. 48; recast 2021–23 continuing operations.
- **S6 — Johnson & Johnson, [Pharmaceutical Patent Portfolio](https://investor.jnj.com/files/pipeline-tables/us-patent-expiry-tables.pdf), updated June 1, 2023:** pp. 1–3; S2 supersedes it where newer.
- **S7 — FDA, [OTTAVA De Novo decision DEN250068](https://www.accessdata.fda.gov/scripts/cdrh/cfdocs/cfpmn/denovo.cfm?ID=DEN250068) and [classification order](https://www.accessdata.fda.gov/cdrh_docs/pdf25/DEN250068.pdf):** July 21, 2026 decision and indications pp. 1–2.
- **S8 — CMS, [Selected Drugs and Negotiated Prices](https://www.cms.gov/initiatives/medicare-prescription-drug-affordability/overview/medicare-drug-price-negotiation-program/selected-drugs-negotiated-prices):** 2026 price and deselection tables.
- **S9 — Johnson & Johnson, [Q3 2026 CEO/CFO prepared remarks](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks):** 2026 guidance, $1.36 2027 Firefly/Sail adjusted-EPS dilution, device outlook and mid-2027 Orthopaedics separation.
- **S10 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&field_tdr_date_value_month=202610&type=daily_treasury_yield_curve):** 2026-10-27 10-year row; Aswath Damodaran, [Data page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), monthly implied U.S. ERP, trailing-12-month adjusted payout, 2026-10-01 observation.

The complete decimal calculation is reproducible from [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/JNJ-20261028T021547Z-0357/model_calc.ps1).

## Common starting point and historical calibration

The filed TTM bridge is FY2025 plus 9M26 less 9M25: revenue **$99.335B**, net income **$16.095B**, D&A **$8.091B**, capex **$5.569B**, and trade-working-capital investment **-$0.149B**, a release [S1, S2; D].

Working-capital investment is receivables plus inventory less payables/accruals:

`FY2025 $0.854B + 9M26 $1.462B − 9M25 $2.465B = -$0.149B [D]`.

| Fiscal year | Net-income margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 22.61% | 9.39% | 4.64% | 1.54% | 1.44% |
| 2022 | 20.47% | 8.71% | 5.01% | 3.40% | 1.42% |
| 2023 | 15.65% | 8.79% | 5.33% | -0.47% | 1.36% |
| 2024 | 15.84% | 8.26% | 4.98% | -0.10% | 1.32% |
| 2025 | 28.46% | 7.97% | 5.13% | 0.91% | 1.44% |

All ratios are [D] from S2/S5. FY2021–22 D&A, capex and SBC include the then-owned consumer business because those cash-flow statements were not recast; revenue and net income are recast continuing operations. Kenvue, talc and acquisition items distort FY2023–25 GAAP margins, so the forecasts use segment PBT, filed cash ratios and the owner-cash bridge.

TTM revenue cohorts [D]:

| Cohort/franchise | Revenue |
|---|---:|
| First-wave erosion products | $12.812B |
| DARZALEX | 16.313 |
| TREMFYA | 7.639 |
| Renewal products | 27.566 |
| Cardiovascular | 9.387 |
| Surgery | 10.336 |
| Vision | 5.697 |
| Orthopaedics | 9.585 |
| **Total** | **$99.335B** |

## Period 1 timing and checks

Only cash after the valuation date is forecast. P1 comprises 68/98 of guided FY2026 Q4, the first three 2027 fiscal quarters, and 24/98 of 2027 Q4 [J].

The guidance reference is **$104.868B [D]**:

`(68/98 × ($101.200B − $74.771B)) + (0.75 × $106.665B) + (24/98 × ($106.665B/4))`.

The $106.665B proxy applies 5.4% to the FY2026 midpoint solely as a timing check; it is not company-issued 2027 guidance [J].

| P1 metric | O1 | O2 | O3 | O4 | O5 | Guidance/reference | Latest-quarter annualized run rate | Management target/signed item |
|---|---:|---:|---:|---:|---:|---|---|---|
| Revenue | $110.3B | $104.6B | $102.0B | $107.7B | $106.3B | FY26 $101.0–101.4B; P1 reference $104.9B [D] | $101.6B [D] | No quantitative 2027 target; “better year” only [S9] |
| Net-income margin | 21.7% | 20.5% | 18.3% | 19.9% | 20.6% | Adjusted-EPS midpoint implies 26.9%, not GAAP-comparable [D] | 21.0% normalized GAAP proxy [D] | Firefly/Sail dilution $1.36/share in 2027 [S9] |
| Capex | $6.6B | $6.0B | $5.1B | $5.2B | $6.1B | None | $5.448B [D] | None |
| D&A | $8.9B | $8.5B | $8.3B | $8.7B | $8.6B | None | $8.468B [D] | None |
| Effective tax | 17.5% | 18.0% | 19.0% | 19.0% | 18.0% | FY26 17.0–17.5% [S9] | Q3 adjusted 17.4% [S3] | None |

O1 is 5.2% above the P1 reference because its mechanism is faster renewal-product adoption plus continuing DARZALEX/TREMFYA growth [J]. O4 is 2.7% above it because O4 retains O1’s pharma path while MedTech fails [J]. No outcome is more than 10% from the revenue run rate.

The latest balance sheet is 2026-09-27, 30 days before valuation. No primary statement establishes net cash, buybacks or financing in that stub. I exclude the stub from P1 and assume **zero net change** to filed excess assets [J]. This avoids treating pre-valuation operations as future receipts but may omit net cash accumulated during the stub.

## Assumption register

| Assumption | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Discount rate | 9.19% | All | 4.99% Treasury + 4.20% ERP [S10; D] |
| Terminal growth | 2.5% after P10 | O1–O4 | [J]; P10 growth is within about two points |
| Shares | 2,448.6M, constant | All | Q3 diluted average [S3]; no buyback accretion |
| Excess assets | $4.628B excess cash + $2.149B investments = $6.777B | O1–O4 | Research-stage amount [S1; D]; $12B operating cash remains in invested capital |
| Debt | $44.651B, constant refinancing | All | Q3 balance sheet [S1]; interest is in net income |
| Working capital | 15% of annual revenue change | Going-concern periods | [J], calibrated to filed cash-flow history |
| SBC | 1.4% of revenue, embedded in margins | All | Historical 1.32–1.44% [D]; never added back |
| D&A | O1 8.1%→6.2%; O2–O4 8.1%→6.4% of revenue | O1–O4 | TTM 8.1%; historical 8.0–9.4% |
| Capex | O1 6.0%→5.0%; O2 5.7%→5.0%; O3 5.0%→4.5%; O4 4.8%→4.7% | O1–O4 | Historical 4.6–5.3%; outcome differences [J] |
| First-wave growth | O1/O4: -28,-24,-20,-16,-13,-10,-8,-6,-5,-4%; O2: -33,-28,-23,-18,-15,-12,-10,-8,-6,-5%; O3: -40,-34,-28,-22,-18,-15,-12,-10,-8,-6% | O1–O4 | STELARA fall and 2027 generic/price risks [S1, S2, S8] |
| DARZALEX growth | O1/O4: 11,8,-6,-18,-18,-15,-12,-10,-8,-6%; O2: 9,6,-10,-23,-22,-18,-15,-12,-10,-8%; O3: 7,3,-16,-30,-27,-23,-20,-17,-14,-12% | O1–O4 | Current growth and 2029 U.S. patent boundary |
| TREMFYA growth | O1/O4: 18,14,10,6,-8,-20,-18,-14,-10,-8%; O2: 16,12,8,4,-16,-27,-22,-17,-12,-10%; O3: 13,8,4,0,-24,-34,-29,-24,-19,-15% | O1–O4 | Current growth and 2031 U.S. patent boundary |
| Renewal growth | O1/O4: 35,16,13,11,9,7.5,6,4.5,3.5,3%; O2: 20,8,6,4,3,12,10,8,6,5%; O3: 16,7,5,4,3, then 2.5% | O1–O4 | CARVYKTI, TECVAYLI, RYBREVANT, SPRAVATO, CAPLYTA and launches [S1–S3] |
| Segment PBT margins | O1 IM 32.5→28.5%, MT 19→18%; O2 IM 31.5→26%, MT 18→16%; O3 IM 28.5→20%, MT 17.5→16%; O4 IM=O1, MT 14→12% | O1–O4 | FY2023–25 and Q3 segment results [S1, S2]; fades [J] |
| Unallocated expense | O1 1.2% revenue; O2 1.4→1.2%; O3 1.6%; O4 2.0→1.5% | O1–O4 | Includes interest, corporate and normalized legal costs; excludes excess-asset income |
| Orthopaedics | Look-through spin by P1 | O1–O4 | Mid-2027 plan and spin preference [S9] |
| O5 event | P3 EBT loss $70B; common recovery zero | O5 | Representative compound capital failure [J] |

## Valuation mechanics

Owner cash:

`net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment`.

SBC remains in net income. Dividends, acquisitions and debt issuance/repayment are not separate forecast items.

Opening economic invested capital is:

`$81.529B equity + $44.651B debt − $6.777B excess assets = $119.403B [D]`.

Each year rolls by cash reinvestment plus an after-tax growth-R&D reclassification. Because R&D is expensed through net income, this reclassification adds the same amount to economic earnings and investment, leaving owner cash unchanged. It is used only to measure economic return.

At P10:

`(cash reinvestment + growth R&D)/(net income + growth R&D) = g/r = 2.5%/9.19% = 27.2035% [D]`.

Therefore terminal RONIC equals 9.19%, not above the hurdle, consistent with Research finding no structural moat beyond P10.

For O1–O4:

`Equity = Σ(OCF_t/(1+r)^t) + [OCF_10×(1+g)/(r−g)]/(1+r)^10 + $6.777B`.

Debt is not subtracted again because owner cash begins with net income after interest.

# O1 — Innovation Compounding (25%)

## Revenue schedule

| End date | First wave | DARZALEX | TREMFYA | Renewal | Innovative Medicine | Cardio | Surgery | Vision | Orthopaedics | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 9.2 | 18.1 | 9.0 | 37.2 | 73.6 | 10.1 | 10.7 | 6.0 | 9.9 | 110.3 |
| 2028-10-26 | 7.0 | 19.6 | 10.3 | 43.2 | 80.0 | 10.9 | 11.4 | 6.3 | 10.2 | 118.8 |
| 2029-10-26 | 5.6 | 18.4 | 11.3 | 48.8 | 84.1 | 11.7 | 12.2 | 6.6 | 10.5 | 125.0 |
| 2030-10-26 | 4.7 | 15.1 | 12.0 | 54.1 | 85.9 | 12.5 | 13.0 | 6.9 | 10.7 | 129.0 |
| 2031-10-26 | 4.1 | 12.4 | 11.0 | 59.0 | 86.5 | 13.2 | 13.8 | 7.1 | 11.0 | 131.6 |
| 2032-10-26 | 3.7 | 10.5 | 8.8 | 63.4 | 86.5 | 13.8 | 14.5 | 7.3 | 11.2 | 133.3 |
| 2033-10-26 | 3.4 | 9.2 | 7.2 | 67.3 | 87.1 | 14.3 | 15.2 | 7.5 | 11.4 | 135.6 |
| 2034-10-26 | 3.2 | 8.3 | 6.2 | 70.3 | 88.0 | 14.8 | 15.8 | 7.7 | 11.7 | 138.0 |
| 2035-10-26 | 3.0 | 7.7 | 5.6 | 72.7 | 89.0 | 15.3 | 16.3 | 7.9 | 11.9 | 140.5 |
| 2036-10-26 | 2.9 | 7.2 | 5.1 | 74.9 | 90.2 | 15.7 | 16.8 | 8.1 | 12.1 | 143.0 |

## Income statement and owner-cash bridge

| End date | IM PBT | MT PBT | Ortho PBT | Unallocated | EBT | Tax | Net income | D&A | Capex | WC | Other reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 23.9 | 5.1 | 1.4 | 1.3 | 29.1 | 5.1 | 24.0 | 8.9 | 6.6 | 1.6 | 1.5 | 23.2 |
| 2028-10-26 | 26.0 | 5.6 | 1.4 | 1.4 | 31.6 | 5.5 | 26.1 | 9.5 | 7.4 | 1.3 | 1.8 | 25.1 |
| 2029-10-26 | 26.9 | 6.1 | 1.4 | 1.5 | 32.9 | 5.9 | 27.1 | 9.8 | 7.8 | 0.9 | 1.9 | 26.3 |
| 2030-10-26 | 27.1 | 6.6 | 1.5 | 1.5 | 33.6 | 6.0 | 27.6 | 9.7 | 7.7 | 0.6 | 1.9 | 27.1 |
| 2031-10-26 | 26.8 | 7.0 | 1.5 | 1.6 | 33.7 | 6.1 | 27.6 | 9.5 | 7.6 | 0.4 | 1.3 | 27.8 |
| 2032-10-26 | 26.4 | 7.1 | 1.5 | 1.6 | 33.4 | 6.0 | 27.4 | 9.3 | 7.5 | 0.3 | 1.3 | 27.6 |
| 2033-10-26 | 26.1 | 7.2 | 1.5 | 1.6 | 33.2 | 6.0 | 27.2 | 9.2 | 7.3 | 0.3 | 1.4 | 27.4 |
| 2034-10-26 | 26.0 | 7.3 | 1.5 | 1.7 | 33.1 | 6.0 | 27.1 | 9.1 | 7.2 | 0.4 | 1.4 | 27.3 |
| 2035-10-26 | 25.8 | 7.3 | 1.5 | 1.7 | 33.0 | 5.9 | 27.1 | 9.0 | 7.0 | 0.4 | 1.4 | 27.2 |
| 2036-10-26 | 25.7 | 7.3 | 1.6 | 1.7 | 32.9 | 5.9 | 27.0 | 8.9 | 7.1 | 0.4 | 1.1 | 27.2 |

P1 bridge: **$24.0 + $8.9 − $6.6 − $1.6 − $1.5 = $23.2B [D]**. Owner-cash margins are about 21% through P5 and 19.0% in P10.

## Operating balance sheet and DCF

Cash is $12.0B and debt $44.651B in each going-concern period.

| End date | Economic reinvestment | Closing economic IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|
| 2027-10-26 | 8.7 | 128.1 | 1.0919 | 21.2 |
| 2028-10-26 | 9.4 | 137.5 | 1.1922 | 21.1 |
| 2029-10-26 | 9.8 | 147.3 | 1.3018 | 20.2 |
| 2030-10-26 | 10.1 | 157.4 | 1.4214 | 19.1 |
| 2031-10-26 | 10.4 | 167.8 | 1.5521 | 17.9 |
| 2032-10-26 | 10.3 | 178.1 | 1.6947 | 16.3 |
| 2033-10-26 | 10.3 | 188.4 | 1.8505 | 14.8 |
| 2034-10-26 | 10.2 | 198.6 | 2.0205 | 13.5 |
| 2035-10-26 | 10.2 | 208.8 | 2.2062 | 12.4 |
| 2036-10-26 | 10.2 | 218.9 | 2.4090 | 11.3 |

PV explicit owner cash $167.736B + PV terminal $172.765B + excess assets $6.777B = **$347.278B**, or **$141.8/share [D]**.

## Partition tests

Indices are 100 at valuation. `A/E/S` denotes Abiomed/electrophysiology/Shockwave.

| P | Erosion E | Renewal N | N≥E | E>N | Surgery index | OTTAVA suspension | A/E/S index | Ortho separated | S/C/Sep blocks | Retained MT index | Capital | Assigned |
|---|---:|---:|---:|---:|---:|---:|---|---:|---|---:|---:|---:|
| 1 | 3.6 | 9.6 | 1 | 0 | 104 | 0 | 108/108/112 | 1 | 0/0/0 | 106 | 0 | 0 |
| 2 | 5.8 | 15.6 | 1 | 0 | 110 | 0 | 117/117/125 | 1 | 0/0/0 | 113 | 0 | 0 |
| 3 | 7.2 | 21.2 | 1 | 0 | 118 | 0 | 125/125/136 | 1 | 0/0/0 | 120 | 0 | 0 |
| 4 | 9.3 | 26.6 | 1 | 0 | 126 | 0 | 133/133/146 | 1 | 0/0/0 | 127 | 0 | 0 |
| 5 | 12.7 | 31.5 | 1 | 0 | 134 | 0 | 140/140/156 | 1 | 0/0/0 | 134 | 0 | 0 |
| 6 | 14.9 | 35.9 | 1 | 0 | 140 | 0 | 147/147/165 | 1 | 0/0/0 | 140 | 0 | 0 |
| 7 | 16.9 | 39.7 | 1 | 0 | 147 | 0 | 152/152/173 | 1 | 0/0/0 | 146 | 0 | 0 |
| 8 | 19.0 | 42.7 | 1 | 0 | 153 | 0 | 158/158/181 | 1 | 0/0/0 | 151 | 0 | 0 |
| 9 | 20.5 | 45.2 | 1 | 0 | 158 | 0 | 163/163/187 | 1 | 0/0/0 | 156 | 0 | 0 |
| 10 | 21.5 | 47.4 | 1 | 0 | 163 | 0 | 167/167/193 | 1 | 0/0/0 | 160 | 0 | **1** |

# O2 — Managed Renewal (45%)

Renewal initially lags the 2029–31 cliff—E exceeds N at P4–P6—but subsequently recovers. This fails both O1’s continuous-offset test and O3’s persistent-erosion test, making O2 the residual.

## Revenue schedule

| End date | First wave | DARZALEX | TREMFYA | Renewal | Innovative Medicine | Cardio | Surgery | Vision | Orthopaedics | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 8.6 | 17.8 | 8.9 | 33.1 | 68.3 | 9.9 | 10.6 | 6.0 | 9.8 | 104.6 |
| 2028-10-26 | 6.2 | 18.8 | 9.9 | 35.7 | 70.7 | 10.4 | 11.0 | 6.2 | 10.1 | 108.4 |
| 2029-10-26 | 4.8 | 17.0 | 10.7 | 37.9 | 70.3 | 10.9 | 11.6 | 6.4 | 10.3 | 109.5 |
| 2030-10-26 | 3.9 | 13.1 | 11.1 | 39.4 | 67.5 | 11.3 | 12.1 | 6.7 | 10.5 | 108.2 |
| 2031-10-26 | 3.3 | 10.2 | 9.4 | 40.6 | 63.4 | 11.7 | 12.7 | 6.9 | 10.8 | 105.5 |
| 2032-10-26 | 2.9 | 8.4 | 6.8 | 45.4 | 63.5 | 12.1 | 13.2 | 7.1 | 11.0 | 106.9 |
| 2033-10-26 | 2.6 | 7.1 | 5.3 | 50.0 | 65.0 | 12.5 | 13.7 | 7.3 | 11.2 | 109.7 |
| 2034-10-26 | 2.4 | 6.2 | 4.4 | 54.0 | 67.1 | 12.9 | 14.1 | 7.5 | 11.4 | 112.9 |
| 2035-10-26 | 2.3 | 5.6 | 3.9 | 57.2 | 69.0 | 13.3 | 14.5 | 7.7 | 11.6 | 116.0 |
| 2036-10-26 | 2.2 | 5.2 | 3.5 | 60.1 | 70.9 | 13.6 | 14.8 | 7.8 | 11.9 | 119.1 |

## Income and owner cash

| End date | IM PBT | MT PBT | Ortho PBT | Unallocated | EBT | Tax | Net income | D&A | Capex | WC | Other reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 21.5 | 4.8 | 1.3 | 1.5 | 26.1 | 4.7 | 21.4 | 8.5 | 6.0 | 0.8 | 4.2 | 19.0 |
| 2028-10-26 | 21.9 | 5.1 | 1.4 | 1.5 | 26.9 | 4.8 | 22.0 | 8.7 | 6.3 | 0.6 | 3.8 | 20.1 |
| 2029-10-26 | 21.4 | 5.5 | 1.4 | 1.5 | 26.8 | 4.9 | 21.9 | 8.5 | 6.4 | 0.2 | 3.5 | 20.4 |
| 2030-10-26 | 19.9 | 5.7 | 1.4 | 1.5 | 25.5 | 4.7 | 20.8 | 8.2 | 6.2 | -0.2 | 3.2 | 19.8 |
| 2031-10-26 | 18.1 | 5.8 | 1.4 | 1.4 | 23.9 | 4.5 | 19.4 | 7.8 | 5.8 | -0.4 | 2.6 | 19.2 |
| 2032-10-26 | 17.8 | 5.8 | 1.4 | 1.4 | 23.6 | 4.4 | 19.2 | 7.7 | 5.7 | 0.2 | 2.9 | 18.1 |
| 2033-10-26 | 17.9 | 5.9 | 1.4 | 1.4 | 23.7 | 4.5 | 19.2 | 7.7 | 5.7 | 0.4 | 2.9 | 17.9 |
| 2034-10-26 | 18.1 | 5.9 | 1.4 | 1.4 | 24.0 | 4.6 | 19.4 | 7.7 | 5.8 | 0.5 | 2.8 | 18.0 |
| 2035-10-26 | 18.3 | 5.8 | 1.4 | 1.4 | 24.1 | 4.6 | 19.5 | 7.7 | 5.8 | 0.5 | 2.8 | 18.2 |
| 2036-10-26 | 18.4 | 5.8 | 1.4 | 1.4 | 24.2 | 4.6 | 19.6 | 7.6 | 6.0 | 0.5 | 0.0 | 20.8 |

P1 bridge: **$21.4 + $8.5 − $6.0 − $0.8 − $4.2 = $19.0B [D]**. P10 owner-cash margin is 17.5%.

## Operating balance sheet and DCF

| End date | Economic reinvestment | Closing economic IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|
| 2027-10-26 | 7.1 | 126.5 | 1.0919 | 17.4 |
| 2028-10-26 | 7.5 | 134.0 | 1.1922 | 16.8 |
| 2029-10-26 | 7.6 | 141.6 | 1.3018 | 15.7 |
| 2030-10-26 | 7.4 | 149.0 | 1.4214 | 13.9 |
| 2031-10-26 | 7.2 | 156.2 | 1.5521 | 12.4 |
| 2032-10-26 | 6.8 | 162.9 | 1.6947 | 10.7 |
| 2033-10-26 | 6.7 | 169.6 | 1.8505 | 9.7 |
| 2034-10-26 | 6.7 | 176.4 | 2.0205 | 8.9 |
| 2035-10-26 | 6.8 | 183.1 | 2.2062 | 8.2 |
| 2036-10-26 | 7.8 | 190.9 | 2.4090 | 8.6 |

PV explicit owner cash $122.306B + PV terminal $132.519B + excess assets $6.777B = **$261.602B**, or **$106.8/share [D]**.

## Partition tests

| P | Erosion E | Renewal N | N≥E | E>N | Surgery index | OTTAVA suspension | A/E/S index | Ortho separated | Blocks | Retained MT index | Capital | Assigned |
|---|---:|---:|---:|---:|---:|---:|---|---:|---|---:|---:|---:|
| 1 | 4.2 | 5.5 | 1 | 0 | 103 | 0 | 106/106/106 | 1 | 0/0/0 | 104 | 0 | 0 |
| 2 | 6.6 | 8.2 | 1 | 0 | 107 | 0 | 111/111/111 | 1 | 0/0/0 | 109 | 0 | 0 |
| 3 | 8.1 | 10.3 | 1 | 0 | 112 | 0 | 116/116/116 | 1 | 0/0/0 | 114 | 0 | 0 |
| 4 | 12.2 | 11.8 | 0 | 1 | 118 | 0 | 120/120/120 | 1 | 0/0/0 | 118 | 0 | 0 |
| 5 | 15.6 | 13.0 | 0 | 1 | 123 | 0 | 125/125/125 | 1 | 0/0/0 | 123 | 0 | 0 |
| 6 | 18.7 | 17.9 | 0 | 1 | 128 | 0 | 129/129/129 | 1 | 0/0/0 | 128 | 0 | 0 |
| 7 | 21.7 | 22.4 | 1 | 0 | 132 | 0 | 134/134/134 | 1 | 0/0/0 | 132 | 0 | 0 |
| 8 | 23.7 | 26.4 | 1 | 0 | 136 | 0 | 137/137/137 | 1 | 0/0/0 | 136 | 0 | 0 |
| 9 | 25.0 | 29.6 | 1 | 0 | 140 | 0 | 141/141/141 | 1 | 0/0/0 | 139 | 0 | 0 |
| 10 | 25.9 | 32.5 | 1 | 0 | 144 | 0 | 145/145/145 | 1 | 0/0/0 | 143 | 0 | **1** |

# O3 — Exclusivity Squeeze (20%)

## Revenue schedule

| End date | First wave | DARZALEX | TREMFYA | Renewal | Innovative Medicine | Cardio | Surgery | Vision | Orthopaedics | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 7.7 | 17.5 | 8.6 | 32.0 | 65.8 | 9.9 | 10.6 | 6.0 | 9.8 | 102.0 |
| 2028-10-26 | 5.1 | 18.0 | 9.3 | 34.2 | 66.6 | 10.4 | 11.0 | 6.2 | 10.1 | 104.3 |
| 2029-10-26 | 3.7 | 15.1 | 9.7 | 35.9 | 64.4 | 10.9 | 11.6 | 6.4 | 10.3 | 103.6 |
| 2030-10-26 | 2.8 | 10.6 | 9.7 | 37.4 | 60.5 | 11.3 | 12.1 | 6.7 | 10.5 | 101.1 |
| 2031-10-26 | 2.3 | 7.7 | 7.4 | 38.5 | 55.9 | 11.7 | 12.7 | 6.9 | 10.8 | 98.0 |
| 2032-10-26 | 2.0 | 5.9 | 4.9 | 39.4 | 52.2 | 12.1 | 13.2 | 7.1 | 11.0 | 95.6 |
| 2033-10-26 | 1.7 | 4.8 | 3.5 | 40.4 | 50.4 | 12.5 | 13.7 | 7.3 | 11.2 | 95.1 |
| 2034-10-26 | 1.6 | 3.9 | 2.6 | 41.4 | 49.6 | 12.9 | 14.1 | 7.5 | 11.4 | 95.4 |
| 2035-10-26 | 1.4 | 3.4 | 2.1 | 42.5 | 49.4 | 13.3 | 14.5 | 7.7 | 11.6 | 96.5 |
| 2036-10-26 | 1.4 | 3.0 | 1.8 | 43.5 | 49.7 | 13.6 | 14.8 | 7.8 | 11.9 | 97.8 |

## Income and owner cash

| End date | IM PBT | MT PBT | Ortho PBT | Unallocated | EBT | Tax | Net income | D&A | Capex | WC | Other reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 18.7 | 4.6 | 1.3 | 1.6 | 23.0 | 4.4 | 18.6 | 8.3 | 5.1 | 0.4 | 4.6 | 16.8 |
| 2028-10-26 | 18.3 | 4.8 | 1.3 | 1.7 | 22.8 | 4.3 | 18.4 | 8.3 | 5.0 | 0.3 | 4.2 | 17.3 |
| 2029-10-26 | 16.7 | 5.1 | 1.3 | 1.7 | 21.4 | 4.1 | 17.3 | 8.1 | 4.9 | -0.1 | 3.6 | 17.0 |
| 2030-10-26 | 14.8 | 5.2 | 1.3 | 1.6 | 19.7 | 3.8 | 15.8 | 7.7 | 4.7 | -0.4 | 2.5 | 16.7 |
| 2031-10-26 | 12.9 | 5.3 | 1.3 | 1.6 | 17.9 | 3.5 | 14.4 | 7.2 | 4.4 | -0.5 | 1.6 | 16.1 |
| 2032-10-26 | 11.5 | 5.4 | 1.3 | 1.5 | 16.7 | 3.3 | 13.4 | 6.9 | 4.3 | -0.3 | 1.4 | 14.9 |
| 2033-10-26 | 10.8 | 5.5 | 1.3 | 1.5 | 16.2 | 3.2 | 12.9 | 6.7 | 4.3 | -0.1 | 1.4 | 14.0 |
| 2034-10-26 | 10.4 | 5.6 | 1.3 | 1.5 | 15.8 | 3.2 | 12.7 | 6.5 | 4.3 | 0.1 | 1.4 | 13.4 |
| 2035-10-26 | 10.1 | 5.7 | 1.3 | 1.5 | 15.6 | 3.1 | 12.5 | 6.4 | 4.3 | 0.2 | 1.4 | 12.9 |
| 2036-10-26 | 9.9 | 5.8 | 1.4 | 1.6 | 15.5 | 3.1 | 12.4 | 6.3 | 4.4 | 0.2 | 0.0 | 14.1 |

P1 bridge: **$18.6 + $8.3 − $5.1 − $0.4 − $4.6 = $16.8B [D]**. P10 owner-cash margin is 14.4%.

## Operating balance sheet and DCF

| End date | Economic reinvestment | Closing economic IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|
| 2027-10-26 | 6.3 | 125.7 | 1.0919 | 15.4 |
| 2028-10-26 | 6.5 | 132.1 | 1.1922 | 14.5 |
| 2029-10-26 | 6.4 | 138.5 | 1.3018 | 13.1 |
| 2030-10-26 | 6.2 | 144.7 | 1.4214 | 11.8 |
| 2031-10-26 | 6.0 | 150.8 | 1.5521 | 10.4 |
| 2032-10-26 | 5.6 | 156.3 | 1.6947 | 8.8 |
| 2033-10-26 | 5.2 | 161.5 | 1.8505 | 7.5 |
| 2034-10-26 | 5.0 | 166.5 | 2.0205 | 6.6 |
| 2035-10-26 | 4.8 | 171.4 | 2.2062 | 5.8 |
| 2036-10-26 | 5.3 | 176.6 | 2.4090 | 5.8 |

PV explicit owner cash $99.729B + PV terminal $89.604B + excess assets $6.777B = **$196.109B**, or **$80.1/share [D]**.

## Partition tests

| P | Erosion E | Renewal N | N≥E | E>N | Surgery index | OTTAVA suspension | A/E/S index | Ortho separated | Blocks | Retained MT index | Capital | Assigned |
|---|---:|---:|---:|---:|---:|---:|---|---:|---|---:|---:|---:|
| 1 | 5.1 | 4.4 | 0 | 1 | 103 | 0 | 106/106/106 | 1 | 0/0/0 | 104 | 0 | 0 |
| 2 | 7.7 | 6.6 | 0 | 1 | 107 | 0 | 111/111/111 | 1 | 0/0/0 | 109 | 0 | 0 |
| 3 | 10.4 | 8.4 | 0 | 1 | 112 | 0 | 116/116/116 | 1 | 0/0/0 | 114 | 0 | 0 |
| 4 | 15.7 | 9.8 | 0 | 1 | 118 | 0 | 120/120/120 | 1 | 0/0/0 | 118 | 0 | 0 |
| 5 | 19.3 | 10.9 | 0 | 1 | 123 | 0 | 125/125/125 | 1 | 0/0/0 | 123 | 0 | 0 |
| 6 | 24.0 | 11.9 | 0 | 1 | 128 | 0 | 129/129/129 | 1 | 0/0/0 | 128 | 0 | 0 |
| 7 | 26.8 | 12.9 | 0 | 1 | 132 | 0 | 134/134/134 | 1 | 0/0/0 | 132 | 0 | 0 |
| 8 | 28.6 | 13.9 | 0 | 1 | 136 | 0 | 137/137/137 | 1 | 0/0/0 | 136 | 0 | 0 |
| 9 | 29.8 | 14.9 | 0 | 1 | 140 | 0 | 141/141/141 | 1 | 0/0/0 | 139 | 0 | 0 |
| 10 | 30.6 | 16.0 | 0 | 1 | 144 | 0 | 145/145/145 | 1 | 0/0/0 | 143 | 0 | **1** |

# O4 — Platform Dislocation (9%)

The pharma path also satisfies O1’s N≥E tests. This does not overlap under the ordered partition because O4 is tested before O1. FDA had already authorized OTTAVA [S7], so O4 uses a later regulatory, safety or manufacturing suspension exceeding twelve months rather than a no-authorization premise [J].

## Revenue schedule

| End date | First wave | DARZALEX | TREMFYA | Renewal | Innovative Medicine | Cardio | Surgery | Vision | Orthopaedics | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 9.2 | 18.1 | 9.0 | 37.2 | 73.6 | 8.6 | 9.8 | 5.9 | 9.8 | 107.7 |
| 2028-10-26 | 7.0 | 19.6 | 10.3 | 43.2 | 80.0 | 8.0 | 9.4 | 6.0 | 10.1 | 113.6 |
| 2029-10-26 | 5.6 | 18.4 | 11.3 | 48.8 | 84.1 | 7.5 | 9.1 | 6.2 | 10.3 | 117.3 |
| 2030-10-26 | 4.7 | 15.1 | 12.0 | 54.1 | 85.9 | 7.2 | 9.0 | 6.4 | 10.5 | 119.0 |
| 2031-10-26 | 4.1 | 12.4 | 11.0 | 59.0 | 86.5 | 6.9 | 8.9 | 6.5 | 10.8 | 119.5 |
| 2032-10-26 | 3.7 | 10.5 | 8.8 | 63.4 | 86.5 | 6.7 | 8.9 | 6.6 | 11.0 | 119.7 |
| 2033-10-26 | 3.4 | 9.2 | 7.2 | 67.3 | 87.1 | 6.7 | 9.0 | 6.8 | 11.2 | 120.8 |
| 2034-10-26 | 3.2 | 8.3 | 6.2 | 70.3 | 88.0 | 6.8 | 9.1 | 6.9 | 11.4 | 122.2 |
| 2035-10-26 | 3.0 | 7.7 | 5.6 | 72.7 | 89.0 | 6.9 | 9.3 | 7.0 | 11.6 | 123.9 |
| 2036-10-26 | 2.9 | 7.2 | 5.1 | 74.9 | 90.2 | 7.1 | 9.5 | 7.2 | 11.9 | 125.8 |

## Income and owner cash

| End date | IM PBT | MT PBT | Ortho PBT | Unallocated | EBT | Tax | Net income | D&A | Capex | WC | Other reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 23.9 | 3.4 | 1.3 | 2.2 | 26.4 | 5.0 | 21.4 | 8.7 | 5.2 | 1.3 | 3.8 | 19.9 |
| 2028-10-26 | 26.0 | 3.2 | 1.3 | 2.3 | 28.2 | 5.4 | 22.9 | 9.1 | 5.1 | 0.9 | 4.5 | 21.4 |
| 2029-10-26 | 26.9 | 3.0 | 1.3 | 2.3 | 28.9 | 5.5 | 23.4 | 9.1 | 5.0 | 0.6 | 4.7 | 22.2 |
| 2030-10-26 | 27.1 | 2.7 | 1.3 | 2.4 | 28.7 | 5.5 | 23.2 | 9.0 | 5.0 | 0.2 | 4.8 | 22.2 |
| 2031-10-26 | 26.8 | 2.4 | 1.3 | 2.4 | 28.2 | 5.5 | 22.7 | 8.8 | 5.0 | 0.1 | 4.2 | 22.3 |
| 2032-10-26 | 26.4 | 2.4 | 1.3 | 2.2 | 28.0 | 5.5 | 22.5 | 8.6 | 5.1 | 0.0 | 2.8 | 23.2 |
| 2033-10-26 | 26.1 | 2.5 | 1.3 | 2.1 | 27.9 | 5.4 | 22.5 | 8.5 | 5.3 | 0.2 | 2.7 | 22.8 |
| 2034-10-26 | 26.0 | 2.6 | 1.4 | 2.0 | 28.0 | 5.5 | 22.5 | 8.3 | 5.5 | 0.2 | 2.6 | 22.6 |
| 2035-10-26 | 25.8 | 2.7 | 1.4 | 1.9 | 28.1 | 5.5 | 22.6 | 8.2 | 5.7 | 0.2 | 2.5 | 22.4 |
| 2036-10-26 | 25.7 | 2.8 | 1.4 | 1.9 | 28.1 | 5.5 | 22.6 | 8.0 | 5.9 | 0.3 | 5.0 | 19.5 |

P1 bridge: **$21.4 + $8.7 − $5.2 − $1.3 − $3.8 = $19.9B [D]**. P10 owner-cash margin is 15.5%.

## Operating balance sheet and DCF

| End date | Economic reinvestment | Closing economic IC | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|
| 2027-10-26 | 7.5 | 126.9 | 1.0919 | 18.3 |
| 2028-10-26 | 8.0 | 134.9 | 1.1922 | 18.0 |
| 2029-10-26 | 8.3 | 143.2 | 1.3018 | 17.1 |
| 2030-10-26 | 8.3 | 151.5 | 1.4214 | 15.6 |
| 2031-10-26 | 8.3 | 159.8 | 1.5521 | 14.3 |
| 2032-10-26 | 8.7 | 168.5 | 1.6947 | 13.7 |
| 2033-10-26 | 8.5 | 177.0 | 1.8505 | 12.3 |
| 2034-10-26 | 8.4 | 185.4 | 2.0205 | 11.2 |
| 2035-10-26 | 8.4 | 193.8 | 2.2062 | 10.1 |
| 2036-10-26 | 7.3 | 201.1 | 2.4090 | 8.1 |

PV explicit owner cash $138.720B + PV terminal $123.976B + excess assets $6.777B = **$269.473B**, or **$110.1/share [D]**.

## Partition tests

| P | Erosion E | Renewal N | N≥E | E>N | Surgery index | OTTAVA suspension | A/E/S index | Ortho separated | S/C/Sep blocks | Retained MT index | Capital | Assigned |
|---|---:|---:|---:|---:|---:|---:|---|---:|---|---:|---:|---:|
| 1 | 3.6 | 9.6 | 1 | 0 | 95 | 0 | 92/94/103 | 1 | 0/0/0 | 96 | 0 | 0 |
| 2 | 5.8 | 15.6 | 1 | 0 | 91 | 0 | 86/88/105 | 1 | 0/0/0 | 92 | 0 | 0 |
| 3 | 7.2 | 21.2 | 1 | 0 | 88 | 0 | 80/82/107 | 1 | 0/0/0 | 90 | 0 | 0 |
| 4 | 9.3 | 26.6 | 1 | 0 | 87 | 0 | 75/78/109 | 1 | 0/0/0 | 89 | 0 | 0 |
| 5 | 12.7 | 31.5 | 1 | 0 | 86 | **1** | 70/74/110 | 1 | **1/1/0** | 88 | 0 | 0 |
| 6 | 14.9 | 35.9 | 1 | 0 | 86 | 1 | 70/76/112 | 1 | **1/1/0** | **88** | 0 | **1** |
| 7 | 16.9 | 39.7 | 1 | 0 | 87 | 1 | 72/79/114 | 1 | 1/1/0 | 88 | 0 | 1 |
| 8 | 19.0 | 42.7 | 1 | 0 | 88 | 1 | 75/83/116 | 1 | 1/1/0 | 90 | 0 | 1 |
| 9 | 20.5 | 45.2 | 1 | 0 | 90 | 1 | 78/88/118 | 1 | 1/1/0 | 91 | 0 | 1 |
| 10 | 21.5 | 47.4 | 1 | 0 | 92 | 1 | **80/95/120** | 1 | 1/1/0 | 93 | 0 | 1 |

# O5 — Capital Failure (1%)

This path resembles O2 for two years, followed by a compound legal, product and regulatory shock producing a $70B P3 pre-tax loss and capital failure. It receives no terminal value or excess assets [J].

| End date | Revenue | EBT | Tax | Net income | D&A | Capex | WC | Other reinvestment | Owner cash | Closing IC | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-26 | 106.3 | 26.7 | 4.8 | 21.9 | 8.6 | 6.1 | 1.0 | 5.3 | 18.0 | 123.2 | 16.5 |
| 2028-10-26 | 111.6 | 26.1 | 4.7 | 21.4 | 8.9 | 5.6 | 0.8 | 2.2 | 21.7 | 122.9 | 18.2 |
| 2029-10-26 | 22.3 | **-70.0** | 0.0 | **-70.0** | 0.4 | 0.0 | -13.4 | 0.0 | **-56.2** | **0.0** | **-43.1** |
| 2030-10-26 to 2036-10-26 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |

The P3 working-capital release occurs before failure; afterward all assets are assigned to creditors and common recovery is zero [J]. Explicit PV is **-$8.403B**, or **-$3.4/share unfloored [D]**. Limited liability binds, so reported common value is **$0**.

| P | Erosion E | Renewal N | Surgery index | A/E/S index | Ortho separated | Blocks | Capital trigger | Assigned |
|---|---:|---:|---:|---|---:|---|---:|---:|
| 1 | 4.2 | 7.2 | 103 | 106/106/106 | 1 | 0/0/0 | 0 | 0 |
| 2 | 6.6 | 11.4 | 107 | 111/111/111 | 1 | 0/0/0 | 0 | 0 |
| 3 | 29.8 | 0.0 | 21 | 20/20/20 | 1 | 1/1/0 | **1** | **1** |
| 4–10 | 36.8 | 0.0 | 0 | 0/0/0 | 1 | 1/1/0 | 1 | 1 |

# Terminal economics and sensitivities

P10 revenue growth is O1 1.8%, O2 2.6%, O3 1.4% and O4 1.5%, within about two points of terminal growth [D]. DARZALEX and TREMFYA’s time-boxed excess returns have faded by their patent boundaries.

| Item | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| P10 revenue | 143.0 | 119.1 | 97.8 | 125.8 |
| Net-income margin | 18.9% | 16.5% | 12.7% | 18.0% |
| Owner-cash margin | 19.0% | 17.5% | 14.4% | 15.5% |
| D&A | 8.9 | 7.6 | 6.3 | 8.0 |
| Capex | 7.1 | 6.0 | 4.4 | 5.9 |
| WC investment | 0.4 | 0.5 | 0.2 | 0.3 |
| Other reinvestment | 1.1 | 0.0 | 0.0 | 5.0 |
| Cash reinvestment | -0.2 | -1.2 | -1.7 | 3.1 |
| Growth-R&D reclassification | 10.4 | 9.0 | 6.9 | 4.2 |
| Economic earnings | 37.3 | 28.6 | 19.4 | 26.8 |
| Economic reinvestment | 10.2 | 7.8 | 5.3 | 7.3 |
| Reinvestment rate | 27.20% | 27.20% | 27.20% | 27.20% |
| `g / reinvestment rate` | 9.19% | 9.19% | 9.19% | 9.19% |
| Balance-sheet marginal return | 9.19% | 9.19% | 9.19% | 9.19% |
| P10 economic IC | 218.9 | 190.9 | 176.6 | 201.1 |
| Undiscounted terminal value | 416.2 | 319.2 | 215.9 | 298.7 |

The growth-R&D amounts are economic reclassifications, not extra owner-cash deductions. Accounting history cannot provide a clean RONIC comparator because of Kenvue, talc, acquisitions and immediate R&D expensing. The terminal schedules therefore apply the stricter no-structural-moat cap at `r` [J].

| Outcome | 8.19% | 9.19% | 10.19% | P5 ratios held through P10 |
|---|---:|---:|---:|---:|
| O1 | $165.4 | $141.8 | $124.3 | $160.6 |
| O2 | 124.7 | 106.8 | 93.6 | 98.7 |
| O3 | 92.4 | 80.1 | 70.9 | 84.2 |
| O4 | 127.3 | 110.1 | 97.2 | 127.8 |
| O5 | 0.0 | 0.0 | 0.0 | n/a |

The pre-fade sensitivity holds P5 growth, margins, capex, D&A and other-reinvestment ratios through P10, then applies the same 2.5% terminal growth.

# Findings and limitations

- **No probability change:** model-stage research did not contradict any outcome or probability; probabilities sum exactly to 1.00 [D].
- **Overlap finding:** O4 satisfies O1’s pharma cohort tests, but the ordered partition tests O4 first; its two platform blocks and absent P6 MedTech recovery make assignment exclusive.
- **Orthopaedics:** transaction leverage, leakage and distributed share count were not filed. The look-through schedule values retained JNJ and distributed Orthopaedics together [J].
- **P1:** J&J provided no quantitative 2027 GAAP forecast. The $104.9B timing reference is derived, not guidance.
- **Cash stub:** no primary post-September-27 balance sheet exists; zero net excess-cash change through October 27 is a conservative judgment.
- **Legal timing:** talc and other litigation payments can shift annual cash materially. Normal paths absorb them in unallocated expense; only compound capital failure enters O5.
- **Financing:** O1–O4 require no owner funding. O5’s shortfall is the only path inconsistent with continuing refinancing, which is its defining default mechanism.
- **Excess assets:** the $2.149B equity investments enter at carrying amount, as Research specified; no new haircut was introduced.

# Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Model-stage DCF completed; probability unchanged | O1 | 25% → 25% | n/a → $141.8 |
| Model-stage DCF completed; probability unchanged | O2 | 45% → 45% | n/a → $106.8 |
| Model-stage DCF completed; probability unchanged | O3 | 20% → 20% | n/a → $80.1 |
| Model-stage DCF completed; probability unchanged | O4 | 9% → 9% | n/a → $110.1 |
| Capital-failure recovery floored at zero | O5 | 1% → 1% | n/a → $0.0; unfloored -$3.4 |

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Innovation Compounding | 25% | $141.8 |
| O2 | Managed Renewal | 45% | $106.8 |
| O3 | Exclusivity Squeeze | 20% | $80.1 |
| O4 | Platform Dislocation | 9% | $110.1 |
| O5 | Capital Failure | 1% | $0.0 |