# CRWV refutation — corrected model

The corrected probability-weighted scenario value is **$15.79 per share**, versus **$12.47 modeled**. Probabilities and outcome definitions remain unchanged.

Three findings are applied:

- Lease liabilities were omitted from invested capital, overstating it by $16.540 billion: **+$0.45 weighted**.
- The 80% financing share was taken from an explicitly illustrative example rather than an executed lender commitment: **+$3.28 weighted** after reverting to policy-required balance-sheet `L`.
- Zero tax expense during losses contradicted CoreWeave’s reported treatment: **−$0.41 weighted** using the latest reported loss-period rate as an estimate.

One material weakness remains unresolved: the O1 platform-revenue path has no disclosed product-level revenue, retention, margin or reinvestment trajectory from which to derive a replacement.

## Findings

### R1 — Invested capital omitted matching lease liabilities

The model included the $16.595 billion operating-lease ROU asset and finance-leased equipment in assets but excluded $16.319 billion of operating-lease liabilities and $0.221 billion of finance-lease liabilities from operating liabilities. CoreWeave’s balance sheet and lease note report those matching amounts. [SEC, CoreWeave Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), Condensed Consolidated Balance Sheets, p.6, and Note 8, pp.23–24; retrieved 2026-11-09 16:55 CST.

Under the required convention, lease funding that exists because the leased asset exists is an operating liability, while its cost remains in operating margin.

Derived correction, USD billions:

```text
Reported assets                                      77.070
Less excess assets                                   (3.539)
Less previously included operating liabilities      (20.438)
Less operating-lease liabilities                    (16.319)
Less finance-lease liabilities                       (0.221)
Correct invested capital                              36.553
```

Cross-check: debt $35.068 + equity $5.024 − excess assets $3.539 = **$36.553 billion**.

The model used $53.093 billion. Correct June invested capital is $36.553 billion, and valuation-date opening invested capital falls from $66.638 billion to **$50.098 billion**.

This raises O1 and O2 because terminal growth requires less incremental invested capital. It changes the unfloored values of O3–O5 but not their $0 equity floors.

### R2 — The 80% financing share was not supported by an executed facility

The model used an 80% financing share for O1 and O2. The cited presentation calls the 80% loan-to-cost, 6.5% rate and five-year maturity an **illustrative** contract; its disclaimer says actual contract terms and values may vary and are not indications of actual terms. [CoreWeave, March 2026 Investor Presentation](https://s205.q4cdn.com/133937190/files/doc_presentations/2026/Mar/02/March-2026-Investor-Presentation.pdf), disclaimer pp.1–2 and “Unit Economics of an Illustrative 5-Year Customer Contract,” p.5; retrieved 2026-11-09 16:55 CST.

The executed DDTL 5.5 facility establishes a $2.6 billion commitment, SOFR plus 5.50%, a 1.35× debt-service covenant and contract-related default provisions, but does not disclose the financed contracts’ capital cost or an 80% company-wide loan-to-cost ratio. [SEC, CoreWeave Form 8-K dated August 7, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm), Item 1.01; retrieved 2026-11-09 16:55 CST.

The model policy therefore requires balance-sheet `L`:

```text
L = reported debt / corrected invested capital
  = 35.068 / 36.553
  = 95.9374%
```

This is a mechanical application of the specified policy—not a judgment that lenders will actually finance 95.94% of every future project. O4 and O5 retain zero financing after their impairment/restructuring triggers because that financing path is part of their mechanisms.

### R3 — Zero tax on losses contradicted reported accounting

The model set tax expense to zero whenever pretax income was negative. CoreWeave instead reported a $146 million tax provision on a $1.220 billion six-month pretax loss and stated that it recorded tax expense in every presented loss period because limitations on recognizing tax benefits required a valuation allowance. [SEC Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), Statements of Operations p.7 and Note 12 p.37.

Management also said the tax rate should remain broadly consistent during 2026 absent discrete items or changed circumstances. [CoreWeave, Q2 2026 earnings-call transcript](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf), p.8; retrieved 2026-11-09 16:55 CST.

I apply the latest exact loss-period rate as an estimate:

```text
Loss-period tax rate = 0.146 / 1.220 = 11.9672%
Tax expense          = 11.9672% × absolute pretax loss
```

The evidence confirms that zero is wrong for the current loss period; persistence over the full forecast remains uncertain. This correction reduces O1 by $0.74 and O2 by $0.75. It makes O3–O5 more negative before the equity floor.

### R4 — The terminal fade is severe but required, not an error

Holding period-7 ratios through periods 8–10 and terminal value would produce:

| Outcome | Corrected value | No-fade value | Difference |
|---|---:|---:|---:|
| O1 | $60.21 | $155.22 | +$95.01 |
| O2 | $16.90 | $98.45 | +$81.56 |
| Weighted | $15.79 | $62.66 | +$46.87 |

But those no-fade schedules imply terminal balance-sheet returns on invested capital of **41.75% for O1** and **15.28% for O2**, both above the 9.29% hurdle despite research finding no structural moat beyond period 10. The corrected base terminal returns are **8.94%** and **4.83%**, respectively. The fade remains appropriate.

### R5 — O1 platform economics remain insufficiently evidenced

Management reported more than $400 million of ARR from storage, CPU, networking and software and more than $100 million of managed-inference booked ARR, with a $250 million year-end managed-inference target. [CoreWeave Q2 earnings-call transcript](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf), pp.4 and 6.

That does not establish the model’s $3 billion period-1 platform revenue, its rise to $31 billion, product gross margins, retention or capital requirements. Research also classified the software stack as product merit/capability rather than a present moat.

The objection is valid, but no primary source supplies a defensible replacement O1 path. An arbitrary haircut would violate the evidence rule. O1’s $60.21 therefore remains a **conditional model output**, and the signed effect is not computable.

## Corrections and independent checks

### Rate, date and constants

- Valuation date: **2026-11-09**.
- Treasury nominal ten-year par yield: **4.88% on 2026-11-09**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 9 row; retrieved 2026-11-09 16:55 CST.
- Implied ERP: **4.41% on 2026-11-01**, trailing twelve months with adjusted payout. [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), current monthly ERP; retrieved 2026-11-09 16:55 CST.
- `r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**, derived without intermediate rounding.
- Diluted shares: **616,370,916**, unchanged.
- Excess assets: **$3.539 billion**, unchanged.
- Corrected `L`: **95.9374%**.
- Schedule units: **USD billions**, except ratios and per-share values.

CoreWeave scheduled its third-quarter results for November 10, 2026, one day after the valuation date. No later operating filing was therefore available for this review. [CoreWeave, “Announces Date of Third Quarter 2026 Financial Results”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Announces-Date-of-Third-Quarter-2026-Financial-Results-and-Conference-Call/default.aspx), October 27, 2026; retrieved 2026-11-09 16:55 CST.

### Trailing-twelve-month re-derivation

USD millions. Filing-period figures are sourced facts; TTM figures are derived as FY2025 + 6M2026 − 6M2025.

| Line | FY2025 | 6M2026 | 6M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,131 | 4,653 | 2,194 | **7,590** |
| Net loss attributable to common | (1,196) | (1,366) | (634) | **(1,928)** |
| D&A | 2,454 | 2,540 | 1,003 | **3,991** |
| Cash capex | 10,309 | 14,117 | 3,860 | **20,566** |
| Working-capital investment | (632) | (1,483) | 1,231 | **(3,346)** |
| Other identified reinvestment | 156 | 688 | 2 | **842** |
| Net borrowing | 8,430 | 11,528 | 2,821 | **17,137** |
| SBC expense | 630 | 318 | 329 | **619** |

Sources: [SEC, CoreWeave 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Statements of Operations p.85 and Cash Flows p.89; and [SEC Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm), Statements of Operations p.7 and Cash Flows p.11; retrieved 2026-11-09 16:55 CST.

Owner cash independently recomputes to:

```text
Net loss attributable to common                    (1.928)
+ D&A                                                3.991
- capex                                            (20.566)
- working-capital investment                        3.346
- other identified reinvestment                    (0.842)
+ net borrowing                                     17.137
Owner cash                                           1.138
```

The baseline, owner-cash convention and TTM arithmetic therefore hold.

### Period-1 checks after correction

The latest-quarter annualized anchors were revenue $10.300 billion, GAAP operating margin −1.90%, capex $37.600 billion, D&A $5.572 billion and tax provision $0.248 billion. Management’s FY2026 midpoints were revenue $12.8 billion and capex $37.0 billion; exiting ARR midpoint was $19.0 billion. [CoreWeave Q2 2026 Outlook Presentation](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CoreWeave-Q2-26-Earnings-Outlook-Presentation.pdf), p.3; retrieved 2026-11-09 16:55 CST.

| Outcome | Revenue | Operating margin | Capex | D&A | Corrected tax |
|---|---:|---:|---:|---:|---:|
| O1 | 24.340 | 3.0% | 35.000 | 10.000 | 0.341 |
| O2 | 24.270 | 4.0% | 38.000 | 10.000 | 0.313 |
| O3 | 20.820 | 3.0% | 25.000 | 10.000 | 0.354 |
| O4 | 16.438 | (12.0%) | 22.000 | 10.000 | 0.740 |
| O5 | 14.675 | (20.0%) | 18.000 | 10.000 | 0.957 |

O1 and O2 remain more than 10% above the $19 billion exit-ARR target, but period 1 extends through November 2027 rather than ending in 2026. The $103.7 billion RPO—41% expected within 24 months—and more than $25 billion of early-Q3 commitments provide support, although the exact quarterly conversion remains a judgment. The impairment outcomes appropriately depart from guidance because their mechanisms assume guidance-breaking events.

### Corrected annual schedules

All figures below are derived. `Net investment = capex − D&A + working-capital investment + other reinvestment`. Owner cash uses the required bridge.

#### O1 — Platform breakout

| P/end | Revenue | Pretax | Tax | Net income | Net investment | Net borrowing | Owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 24.340 | (2.853) | 0.341 | (3.194) | 23.000 | 22.066 | (4.128) | 73.098 | 64.217 |
| 2 / 2028-11-09 | 37.000 | (1.437) | 0.172 | (1.609) | 13.800 | 13.239 | (2.170) | 86.898 | 77.456 |
| 3 / 2029-11-09 | 49.450 | 1.608 | 0.289 | 1.319 | 5.600 | 5.372 | 1.091 | 92.498 | 82.828 |
| 4 / 2030-11-09 | 61.140 | 5.207 | 1.302 | 3.905 | (1.500) | (1.439) | 3.966 | 90.998 | 81.389 |
| 5 / 2031-11-09 | 71.350 | 8.736 | 2.184 | 6.552 | (7.100) | (6.812) | 6.840 | 83.898 | 74.578 |
| 6 / 2032-11-09 | 78.295 | 11.594 | 2.899 | 8.696 | (8.900) | (8.538) | 9.057 | 74.998 | 66.039 |
| 7 / 2033-11-09 | 81.580 | 10.524 | 2.631 | 7.893 | (8.800) | (8.442) | 8.250 | 66.198 | 57.597 |
| 8 / 2034-11-09 | 83.920 | 8.178 | 2.044 | 6.133 | (7.800) | (7.483) | 6.450 | 58.398 | 50.114 |
| 9 / 2035-11-09 | 85.760 | 5.519 | 1.380 | 4.139 | (6.300) | (6.044) | 4.395 | 52.098 | 44.070 |
| 10 / 2036-11-09 | 87.100 | 3.017 | 0.754 | 2.263 | (4.600) | (4.413) | 2.450 | 47.498 | 39.657 |

The platform partition test resolves in O1 at P7 after two consecutive qualifying observations in P6–P7.

#### O2 — Capacity compounder

| P/end | Revenue | Pretax | Tax | Net income | Net investment | Net borrowing | Owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 24.270 | (2.612) | 0.313 | (2.925) | 26.000 | 24.944 | (3.981) | 76.098 | 67.095 |
| 2 / 2028-11-09 | 38.220 | (1.680) | 0.201 | (1.881) | 24.800 | 23.792 | (2.888) | 100.898 | 90.887 |
| 3 / 2029-11-09 | 54.800 | 0.401 | 0.072 | 0.329 | 17.700 | 16.981 | (0.390) | 118.598 | 107.868 |
| 4 / 2030-11-09 | 71.710 | 3.060 | 0.765 | 2.295 | 8.600 | 8.251 | 1.946 | 127.198 | 116.119 |
| 5 / 2031-11-09 | 84.620 | 5.676 | 1.419 | 4.257 | 1.000 | 0.959 | 4.217 | 128.198 | 117.078 |
| 6 / 2032-11-09 | 93.800 | 6.461 | 1.615 | 4.846 | (5.800) | (5.564) | 5.082 | 122.398 | 111.514 |
| 7 / 2033-11-09 | 100.780 | 5.184 | 1.296 | 3.888 | (9.700) | (9.306) | 4.282 | 112.698 | 102.208 |
| 8 / 2034-11-09 | 105.180 | 3.363 | 0.841 | 2.523 | (10.800) | (10.361) | 2.961 | 101.898 | 91.847 |
| 9 / 2035-11-09 | 107.620 | 1.734 | 0.434 | 1.301 | (9.800) | (9.402) | 1.699 | 92.098 | 82.445 |
| 10 / 2036-11-09 | 108.630 | (0.175) | 0.021 | (0.196) | (7.800) | (7.483) | 0.121 | 84.298 | 74.962 |

O2 passes its complete capacity test at P10.

#### O3 — Contract harvest

| P/end | Revenue | Pretax | Tax | Net income | Net investment | Net borrowing | Owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 20.820 | (2.958) | 0.354 | (3.312) | 13.500 | 12.952 | (3.861) | 63.598 | 55.103 |
| 2 / 2028-11-09 | 26.080 | (2.447) | 0.293 | (2.740) | 3.400 | 3.262 | (2.878) | 66.998 | 58.364 |
| 3 / 2029-11-09 | 27.125 | (1.998) | 0.239 | (2.237) | (3.700) | (3.550) | (2.087) | 63.298 | 54.815 |
| 4 / 2030-11-09 | 25.700 | (2.473) | 0.296 | (2.769) | (6.800) | (6.524) | (2.493) | 56.498 | 48.291 |
| 5 / 2031-11-09 | 22.005 | (2.999) | 0.359 | (3.358) | (6.900) | (6.620) | (3.078) | 49.598 | 41.671 |
| 6 / 2032-11-09 | 17.750 | (3.249) | 0.389 | (3.638) | (5.900) | (5.660) | (3.398) | 43.698 | 36.011 |
| 7 / 2033-11-09 | 13.820 | (3.283) | 0.393 | (3.676) | (4.400) | (4.221) | (3.497) | 39.298 | 31.790 |
| 8 / 2034-11-09 | 10.750 | (3.235) | 0.387 | (3.622) | (3.400) | (3.262) | (3.484) | 35.898 | 28.528 |
| 9 / 2035-11-09 | 8.750 | (3.060) | 0.366 | (3.426) | (2.200) | (2.111) | (3.337) | 33.698 | 26.417 |
| 10 / 2036-11-09 | 7.555 | (2.887) | 0.346 | (3.233) | (1.700) | (1.631) | (3.164) | 31.998 | 24.786 |

O3 satisfies the residual test at P10.

#### O4 — Contract impairment

| P/end | Revenue | Pretax | Tax | Net income | Net investment | Net borrowing | Owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 16.438 | (6.188) | 0.740 | (6.928) | 13.500 | 12.952 | (7.477) | 63.598 | 55.103 |
| 2 / 2028-11-09 | 17.750 | (9.611) | 1.150 | (10.761) | 2.500 | 0.000 | (13.261) | 66.098 | 55.103 |
| 3 / 2029-11-09 | 16.200 | (9.042) | 1.082 | (10.124) | (3.600) | 0.000 | (6.524) | 62.498 | 55.103 |
| 4 / 2030-11-09 | 13.400 | (7.952) | 0.952 | (8.904) | (4.700) | 0.000 | (4.204) | 57.798 | 55.103 |
| 5 / 2031-11-09 | 11.420 | (7.412) | 0.887 | (8.299) | (4.800) | 0.000 | (3.499) | 52.998 | 55.103 |
| 6 / 2032-11-09 | 9.990 | (7.112) | 0.851 | (7.963) | (4.400) | 0.000 | (3.563) | 48.598 | 55.103 |
| 7 / 2033-11-09 | 8.980 | (6.882) | 0.824 | (7.705) | (3.200) | 0.000 | (4.505) | 45.398 | 55.103 |
| 8 / 2034-11-09 | 8.175 | (6.776) | 0.811 | (7.587) | (2.700) | 0.000 | (4.887) | 42.698 | 55.103 |
| 9 / 2035-11-09 | 7.760 | (6.768) | 0.810 | (7.577) | (1.900) | 0.000 | (5.677) | 40.798 | 55.103 |
| 10 / 2036-11-09 | 7.620 | (6.765) | 0.810 | (7.574) | (1.400) | 0.000 | (6.174) | 39.398 | 55.103 |

The impairment trigger occurs in P2. Negative implied owner capital from P5 onward is funded through the negative owner-cash flows, as required by policy.

#### O5 — Capital restructuring

| P/end | Revenue | Pretax | Tax | Net income | Net investment | Net borrowing | Owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 14.675 | (7.993) | 0.957 | (8.950) | 11.000 | 10.553 | (9.397) | 61.098 | 52.704 |
| 2 / 2028-11-09 | 10.300 | (12.026) | 1.439 | (13.465) | (3.000) | 0.000 | (10.465) | 58.098 | 52.704 |
| 3–10 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

The restructuring trigger applies in P2; pre-event receipts are negative and common recovery remains the stated $0 judgment.

### Terminal schedules

| Outcome | Revenue | Net income | Net investment | Net borrowing | Owner cash | Reinvestment rate | Implied RONIC | Balance-sheet ROC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 89.278 | 2.568 | 1.187 | 1.139 | 2.519 | 27.28% | 9.16% | 8.94% |
| O2 | 111.346 | 0.352 | 2.107 | 2.022 | 0.267 | 50.47% | 4.95% | 4.83% |
| O3 | 7.404 | (3.051) | (0.640) | (0.614) | (3.025) | 172.87% | (1.16%) | (1.18%) |
| O4 | 7.620 | (7.574) | 0.000 | 0.000 | (7.574) | n.m. | n.m. | (0.39%) |
| O5 | No terminal value |  |  |  |  |  |  |  |

O1’s terminal RONIC and balance-sheet ROC are both below `r`; no structural moat is being capitalized beyond period 10.

### DCF recomputation

| Outcome | PV explicit owner cash | PV terminal | Excess assets | Unfloored per share | Reported per share |
|---|---:|---:|---:|---:|---:|
| O1 | 18.307 | 15.263 | 3.539 | $60.21 | **$60.21** |
| O2 | 5.258 | 1.616 | 3.539 | $16.90 | **$16.90** |
| O3 | (19.646) | (11.021) | 3.539 | $(44.01) | **$0.00** |
| O4 | (40.135) | (33.537) | 3.539 | $(113.78) | **$0.00** |
| O5 | (17.359) | 0.000 | 3.539 | $(22.42) | **$0.00** |

Repeated-decimal discount factors were used for every period. Probability sums to exactly `1.000000000000`; the maximum reproduced owner-cash bridge and operating-balance-sheet errors were both zero at twelve decimal places.

The partition remains exclusive and exhaustive. Corrected schedules resolve as O1 at P7, O2 at P10, O3 as the P10 residual, O4 by impairment at P2 and O5 by restructuring at P2. O5’s concurrent impairment condition does not overlap because restructuring has first priority.

The reproducible calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261109T213923Z-f6f9/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Invested capital included lease-funded assets but omitted $16.319bn operating-lease and $0.221bn finance-lease liabilities. Correct IC is $36.553bn, not $53.093bn. Correct the operating balance sheet and `L`. | Confirmed | Yes | O1 **+$0.81**; O2 **+$0.81**; O3 **$0.00 floor** (unfloored −$2.29); O4 **$0.00 floor** (unfloored −$1.69); O5 **$0.00 floor** (unfloored +$4.21); weighted **+$0.45**, exact to cents. |
| R2 | Assumption | The 80% financing share was taken from an explicitly illustrative example; executed facilities disclose dollar commitments but no 80% company-wide LTC. Apply corrected balance-sheet `L=95.9374%` under the model policy. | Confirmed | Yes | O1 **+$3.19**; O2 **+$7.02**; O3–O5 **$0.00**; weighted **+$3.28**, estimate. |
| R3 | Assumption | Zero tax during losses contradicts the $146m provision on the latest $1.220bn six-month pretax loss and management’s valuation-allowance explanation. Apply 11.9672% to forecast pretax losses as the best available estimate. | Partly confirmed | Yes | O1 **−$0.74**; O2 **−$0.75**; O3 **$0.00 floor** (unfloored −$5.38); O4 **$0.00 floor** (unfloored −$15.13); O5 **$0.00 floor** (unfloored −$3.37); weighted **−$0.41**, estimate. |
| R4 | Assumption | Challenge that the terminal fade is excessive. Removing it produces unsupported terminal returns above `r`; retain the fade. | Rejected | No | O1 **+$95.01**, O2 **+$81.56**, O3–O5 **$0.00 floors**, weighted **+$46.87**, estimate if the rejected no-fade assumption were used. |
| R5 | Assumption | O1 platform revenue grows from $3bn to $31bn without disclosed product revenue, retention, margins or reinvestment sufficient to derive that path. Obtain product-level evidence; retain the output only as conditional. | Unresolved | No | Cannot be computed without inventing a replacement platform trajectory; no alternative weighted value is presented. |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Platform breakout | $56.94 | **$60.21** |
| O2 Capacity compounder | $9.82 | **$16.90** |
| O3 Contract harvest | $0.00 | **$0.00** |
| O4 Contract impairment | $0.00 | **$0.00** |
| O5 Capital restructuring | $0.00 | **$0.00** |
| Probability-weighted scenario value | $12.47 | **$15.79** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform breakout | 15% | **$60.21** |
| O2 | Capacity compounder | 40% | **$16.90** |
| O3 | Contract harvest | 23% | **$0.00** |
| O4 | Contract impairment | 14% | **$0.00** |
| O5 | Capital restructuring | 8% | **$0.00** |

**Probability total: 100%. Probability-weighted scenario value: $15.79 per share.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 15% → 15% | $56.94 → $57.76 |
| R1 | O2 | 40% → 40% | $9.82 → $10.63 |
| R1 | O3 | 23% → 23% | $0.00 → $0.00 |
| R1 | O4 | 14% → 14% | $0.00 → $0.00 |
| R1 | O5 | 8% → 8% | $0.00 → $0.00 |
| R2 | O1 | 15% → 15% | $57.76 → $60.95 |
| R2 | O2 | 40% → 40% | $10.63 → $17.65 |
| R3 | O1 | 15% → 15% | $60.95 → $60.21 |
| R3 | O2 | 40% → 40% | $17.65 → $16.90 |
| R3 | O3 | 23% → 23% | $0.00 → $0.00 |
| R3 | O4 | 14% → 14% | $0.00 → $0.00 |
| R3 | O5 | 8% → 8% | $0.00 → $0.00 |