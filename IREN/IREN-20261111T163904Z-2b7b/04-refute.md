# IREN Limited — Refute

The corrected probability-weighted scenario value is **$26.06 per ordinary share**, down from **$29.53**. S1 falls from $76.42 to **$68.98** and S2 from $15.36 to **$12.47**; S3 and S4 remain at the $0 equity floor. Probabilities remain 30%, 43%, 20%, and 7%.

Two findings are applied:

1. Terminal reinvestment was incorrectly based on net income instead of NOPAT.
2. The forecast interest path understated the filed opening debt cost and the demonstrated 6%–9% cost of new project financing.

The independently reproduced audit is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261111T163904Z-2b7b/workings/04-refute-audit.ps1). It uses decimal arithmetic, repeated-multiplication discount factors, and does not import the model-stage schedule.

All online evidence was retrieved November 11, 2026 at approximately 11:44 CST. Sourced fact, derived amount, and judgment are identified below. No market quote, consensus estimate, price target, outside probability, desired value, or reverse DCF entered the corrections.

## Findings

### R1 — Terminal reinvestment used the wrong earnings base

**Confirmed calculation error; applied.**

The model computed terminal net investment as:

```text
max(net income, 0) × (g / return on new capital)
```

Return on invested capital must be measured on after-tax operating profit, or NOPAT, before financing. The correct formula is:

```text
max(NOPAT, 0) × (g / return on new capital)
NOPAT = EBIT − tax on EBIT
```

| Outcome | Old reinvestment base | Correct NOPAT | Reinvestment rate | Old net investment | Correct net investment | Value effect |
|---|---:|---:|---:|---:|---:|---:|
| S1 | Net income $3,657.6m | $4,628.6m | 26.6241% | $973.8m | $1,232.3m | **$(0.64)/share** |
| S2 | Net income $918.2m | $1,650.1m | 20.0000% | $183.6m | $330.0m | **$(0.32)/share** |
| S3 | Negative NOPAT; zero growth | $(161.5)m | 0% | $0 | $0 | $0 |
| S4 | No terminal common business | — | — | — | — | $0 |

The weighted effect is **$(0.33)/share**, reproduced to the cent.

### R2 — Interest expense was below the filed debt mix and new-financing evidence

**Partly confirmed assumption finding; applied.**

The original P1 rates were 2.5% in S1/S2 and 3.0% in S3/S4. Applying each instrument’s filed effective rate to its September 30 principal produces an annual interest burden of **$354.974m**, or a **3.4290% lower-bound rate** on the model’s $10.352bn debt balance. This excludes interest on $14m of “other debt” and $311m of finance leases because their rates were not disclosed.

IREN’s demonstrated new-debt terms were:

- approximately **6%** for $3.6bn of Microsoft-related investment-grade financing; and
- approximately **9%** for non-investment-grade GPU financing.

The Q1 filing separately reports effective rates of 7.09%–7.22% on the USPP and DDTL and 10.38%–10.70% on the latest GPU facilities. [IREN FY2026 Results, p. 2 and note 5](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm); [IREN Q1 FY2027 Form 10-Q, Note 19](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer).

The correction therefore uses:

- the filed opening effective-interest burden;
- 7% on new S1/S2 borrowing, derived as two-thirds at 6% and one-third at 9%;
- 9% on new S3/S4 borrowing;
- proportional retirement of interest when debt is repaid; and
- minimum refinancing costs from P7 of 6% in S1/S2 and 7% in S3 as the low-coupon convertibles mature.

The 7% S1/S2 rate is a central judgment, not a contractual blended rate: two-thirds of revenue backlog being investment-grade does not establish the exact future debt mix. The direction of the correction is nevertheless supported because the original P1 rates were below the filed opening mix and the original later rates were below demonstrated new-funding costs.

| Outcome | Interest: P1 / P2 / P7 / P10 / terminal, old | Corrected | Signed reported-value effect |
|---|---|---|---:|
| S1 | 258.8 / 749.0 / 1,659.1 / 1,345.7 / 1,294.6 | 355.0 / 1,243.6 / 1,991.0 / 1,614.8 / 1,553.5 | **$(6.80)/share estimate** |
| S2 | 258.8 / 707.2 / 1,160.2 / 966.8 / 950.6 | 355.0 / 1,044.6 / 1,265.7 / 1,054.7 / 1,037.0 | **$(2.57)/share estimate** |
| S3 | 310.6 / 717.6 / 1,173.1 / 1,125.5 / 1,116.5 | 355.0 / 858.4 / 1,173.1 / 1,125.5 / 1,116.5 | $0 reported; **+$0.15 unfloored estimate** |
| S4 | 310.6 / 1,512.4 before event | 355.0 / 784.4 | $0 reported; **+$1.24 unfloored estimate** |

The weighted reported-value effect is **$(3.15)/share estimate**. S4 improves before its equity floor because the original model charged 10% on all opening and new debt in P2, although the opening convertibles were much cheaper.

### R3 — The model used the post-issuance share count but omitted the related $630m proceeds

**Partly confirmed assumption finding; not applied.**

The model used the October 30 cover-page share count of 424.357m shares but retained the September 30 balance sheet. Note 25 states that after September 30 IREN issued another **17.375m shares for approximately $630m of gross proceeds**. [IREN Q1 FY2027 Form 10-Q, cover page and Note 25](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer).

The proceeds cannot simply disappear while the associated shares remain in the denominator. However, the filing does not give the October 1–November 11 construction, operating-cash, financing-cost, or customer-prepayment bridge. The proceeds may have remained as cash or funded construction already embedded in the capacity path and September-based capex guidance.

If all $630m remained as excess cash, the bound would be **+$1.38/share** in S1 and S2 and **+$1.01/share weighted**; S3/S4 would remain floored at zero. This is not applied because it is a gross-proceeds cash-only bound, not an established valuation-date asset balance.

### R4 — Tax-loss utilization is not explicitly modeled

**Unresolved assumption finding; not applied.**

The 2026 10-K reports:

- $418.331m of deferred tax assets from tax losses;
- $209.386m of valuation allowance;
- $1.7317bn of gross operating-loss carryforwards; and
- indefinite carryforwards for US federal and Australian revenue losses, with Canadian losses expiring from 2043–2046.

[IREN 2026 Form 10-K, Note 21, “Income taxes,” pp. F-59–F-60](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm).

The positive outcomes begin paying modeled tax without an explicit jurisdictional NOL roll-forward. The filing does not disclose enough by entity and jurisdiction to determine which operating profits can use which losses. The undiscounted gross tax-loss DTA gives a nominal maximum of **+$0.92/share** in S1/S2 and **+$0.67/share weighted**; actual value could be zero and would be lower after timing and valuation-allowance risk. It is not combined with the corrected value.

### R5 — The $1bn operating-cash minimum remains unsupported

**Unresolved assumption finding; not applied.**

The model classifies $2.522bn of $3.522bn unrestricted cash as excess by choosing a $1bn operating minimum. The latest company plan instead shows about $15bn of remaining FY2027 capex, with $9bn of cash, committed financing and prepayments and $6bn of targeted sources subject to market conditions. [IREN Q1 FY2027 Results, p. 2 and assumptions 5 and 12](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm).

The policy’s owner-funding convention means planned capex alone does not prove that the cash is unavailable to owners, but the historical cash balance and construction scale do not establish $1bn as the right minimum. If none of the $2.522bn were excess, S1/S2 would each decline by **$5.53/share**, and the weighted reported value would decline by **$4.04/share**. This is a worst-case classification bound, not an applied correction.

### R6 — Fully loaded AI margins remain unverified

**Unresolved assumption finding; not applied.**

The corrected model retains S1/S2 terminal EBITDA margins after SBC of 39% and 42%. IREN reported an 86% AI cash gross margin, but that excludes D&A and does not disclose fully loaded site contribution, segment D&A, refresh capital, or corporate-cost allocation. Q1 consolidated revenue was $228m while SG&A plus R&D was $224m and SBC was $106m. [IREN Q1 FY2027 Results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm); [IREN Q1 FY2027 Form 10-Q, statements of operations and Note 21](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer).

The margins are aggressive judgments, but the primary evidence does not establish an alternative normalized margin. No signed effect can be calculated without inventing a replacement assumption, so this finding remains unapplied.

### R7 — Convertible and contingent ownership claims remain unresolved

**Unresolved assumption finding; not applied.**

The fixed diluted count is 424.357m cover-page shares plus 31.720m potentially dilutive RSUs, or 456.077478m. The filing also discloses 5.051m options, 30m NVIDIA investment rights, and 127.225m shares underlying convertibles. The 2029 and 2030 convertible share-price triggers were met at September 30, but capped calls can offset some settlement and converted debt would no longer remain a creditor claim. [IREN Q1 FY2027 Form 10-Q, cover page and Notes 19, 21 and 22](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer).

Simply adding convertible shares while retaining the associated debt and interest would double count the claim. The required constant-share convention is therefore retained, but the evidence cannot support an exact signed effect without an instrument-by-instrument settlement and capped-call analysis.

## Findings that held up

### Outcomes and partition

The ordered partition remains mutually exclusive and exhaustive:

1. S4 if creditor control occurs.
2. Otherwise S3 for a qualifying unreplaced material reset.
3. Otherwise S1 only if all scale, post-valuation contracting and retention tests pass.
4. S2 as the residual.

S4’s schedule also meets the S3 reset test, but the stated creditor-control precedence eliminates overlap. S1 and S2 are separated by the scale and retention tests. Cross-cutting regulatory, cyber, supplier and macro shocks are assigned according to their economic consequence. No omitted mechanism supported by the evidence requires a fifth outcome.

The probability rationales remain supported by the accepted Horizon 1 deployment, funded current program, customer concentration, financing gap, contract expiry, asset-obsolescence risk, and separate creditor-control test. The four probabilities independently sum to **1.000000000000**. No probability changes.

No SEC filing or company news release later than the November 5 Q1 release was found through the November 11 valuation date. [IREN SEC filing index](https://www.sec.gov/edgar/browse/index.html?cik=1878848); [IREN Investor News](https://www.iren.com/investors/news).

### Competitive advantages

The three research-stage moats remain correctly classified:

- Installed and energized sites are a presently installed cornered resource, attacked by additional rival grid capacity, regulatory repricing, curtailment and site failure.
- Signed customer contracts create time-boxed contractual switching costs and retained demand through expiry or termination.
- Contract-backed project facilities and customer prepayments create a time-boxed structural funding advantage unavailable without the underlying contract and pledged assets.

The 35 GW pipeline, non-energized future power, NVIDIA relationship, Mirantis, vertical integration, backlog, high cash gross margin and market growth remain correctly excluded as moats. The corrected terminal schedule earns no return above `r`: S1’s terminal return on new capital is 9.39%, equal to `r`; S2’s is 7.50%, below `r`; S3 has no growth. No terminal value relies on a non-moat.

### Baseline and arithmetic

The TTM reconstruction was independently reproduced from FY2026 plus Q1 FY2027 less Q1 FY2026:

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 707.007 | 228.000 | 240.000 | **695.007** |
| Net income attributable to common | (702.621) | (263.000) | 385.000 | **(1,350.621)** |
| D&A | 417.729 | 148.000 | 85.000 | **480.729** |
| Capex | 4,440.660 | 4,889.000 | 280.000 | **9,049.660** |
| Working-capital investment | (1,832.518) | (485.000) | (49.000) | **(2,268.518)** |

Sources: [IREN 2026 Form 10-K, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm); [IREN Q1 FY2027 Form 10-Q, consolidated statements and cash flows](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer).

The reproduced TTM owner-cash bridge is:

```text
Net income                                  (1,350.621)
+ D&A                                          480.729
− capex                                     (9,049.660)
− working-capital investment               +2,268.518
− other identified reinvestment              (540.439)
+ net borrowing                              9,484.466
                                             ---------
TTM owner cash                               1,292.993
```

The positive result is financing- and customer-funding-driven, not normalized operating profitability.

### Rate and opening capital

The rate remains correct:

```text
4.98% Treasury yield + 4.41% implied ERP = 9.39%
```

The Treasury term is the November 10, 2026 nominal 10-year par yield from the [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 10 row. The ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied US ERP from [Current Data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

| Opening item | Amount |
|---|---:|
| Total assets | $20,613m |
| Less classified excess assets | $(2,522)m |
| Less operating liabilities | $(5,289)m |
| Invested capital | **$12,802m** |
| Debt plus finance leases | **$10,352m** |
| `L` | **80.8623653%** |
| Diluted shares | **456.077478m** |

The discount-factor test reproduced `1.10² = 1.21`; all discount factors use repeated decimal multiplication.

## Corrected period 1

P1 still covers November 12, 2026 through November 11, 2027. Its four components contain 50, 90, 91, and 134 days, totaling 365. Revenue, capex, D&A and tax assumptions are unchanged; only interest and consequent net income change.

| Line | Guidance/run-rate evidence | S1 | S2 | S3 | S4 |
|---|---|---:|---:|---:|---:|
| Revenue | No GAAP guidance; latest annualized run rate $912m; >$4bn contracted ARR is not GAAP revenue | 4,501.8 | 3,586.5 | 2,408.9 | 1,465.1 |
| EBITDA margin after SBC | No guidance; latest normalized run rate approximately (17.5%); 86% cash gross margin is not comparable | 38% | 38% | 30% | 20% |
| Capex | Approximately $15bn remaining FY2027; Q1 annualized $19,556m | 18,000 | 14,000 | 8,000 | 7,000 |
| D&A | No guidance; Q1 annualized $592m | 1,286.5 | 1,000.8 | 667.5 | 584.1 |
| Tax | No guidance | 0 | 0 | 0 | 0 |
| Corrected interest | Filed opening effective-rate burden | 355.0 | 355.0 | 355.0 | 355.0 |

The original model’s explanations for deviations from the run rate and targets remain applicable. The unresolved October 1–November 11 cash and capex bridge is captured in R3.

## Corrected cash schedules

All amounts are USD millions. Revenue, D&A, capex, working capital, other reinvestment and net borrowing retain the model-stage operating assumptions. Interest, tax, net income, owner cash and present value are recomputed.

Owner cash remains:

```text
net income + D&A − capex − WC investment − other reinvestment + net borrowing
```

### S1 — Repeatable scale

| P | Revenue | D&A | Interest | Tax | Net income | Capex | WC inv. | Other | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,501.8 | 1,286.5 | 355.0 | 0.0 | 69.2 | 18,000.0 | (1,815.0) | 800.0 | 12,694.2 | (2,935.1) | (2,683.2) |
| 2 | 14,400.0 | 3,430.0 | 1,243.6 | 75.9 | 1,442.5 | 12,000.0 | (1,000.0) | 600.0 | 6,606.5 | (121.0) | (101.1) |
| 3 | 22,500.0 | 4,858.7 | 1,706.0 | 454.2 | 3,331.0 | 8,000.0 | 500.0 | 400.0 | 3,267.9 | 2,557.6 | 1,953.9 |
| 4 | 27,000.0 | 5,858.7 | 1,934.8 | 832.8 | 3,793.7 | 6,000.0 | 1,500.0 | 300.0 | 1,569.7 | 3,422.2 | 2,390.0 |
| 5 | 28,900.0 | 6,644.4 | 2,044.7 | 885.9 | 3,141.1 | 5,000.0 | 1,500.0 | 200.0 | 45.0 | 3,130.4 | 1,998.5 |
| 6 | 28,000.0 | 7,322.7 | 2,047.8 | 707.9 | 2,241.6 | 4,500.0 | 1,000.0 | 150.0 | (1,352.6) | 2,561.7 | 1,495.1 |
| 7 | 27,200.0 | 7,929.7 | 1,991.0 | 443.8 | 1,331.5 | 4,000.0 | 1,000.0 | 100.0 | (2,288.1) | 1,873.1 | 999.3 |
| 8 | 26,400.0 | 7,186.5 | 1,853.7 | 512.0 | 1,535.9 | 3,600.0 | 500.0 | 100.0 | (2,415.0) | 2,107.4 | 1,027.8 |
| 9 | 26,730.0 | 5,536.3 | 1,708.8 | 861.7 | 2,585.2 | 3,300.0 | 200.0 | 100.0 | (1,565.7) | 2,955.8 | 1,317.9 |
| 10 | 27,142.5 | 4,564.7 | 1,614.8 | 1,101.5 | 3,304.5 | 3,100.0 | 100.0 | 100.0 | (1,022.7) | 3,546.6 | 1,445.6 |

### S2 — Finite buildout

| P | Revenue | D&A | Interest | Tax | Net income | Capex | WC inv. | Other | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,586.5 | 1,000.8 | 355.0 | 0.0 | 7.1 | 14,000.0 | (1,315.0) | 500.0 | 9,852.4 | (2,324.7) | (2,125.1) |
| 2 | 9,375.0 | 2,287.1 | 1,044.6 | 0.0 | 1,168.2 | 4,000.0 | 0.0 | 300.0 | 1,627.7 | 783.0 | 654.4 |
| 3 | 10,875.0 | 2,715.9 | 1,158.6 | 156.3 | 1,406.7 | 2,000.0 | 1,000.0 | 200.0 | 391.5 | 1,314.1 | 1,003.9 |
| 4 | 10,150.0 | 2,965.9 | 1,186.0 | 108.0 | 612.1 | 1,500.0 | 1,500.0 | 150.0 | 148.9 | 576.9 | 402.9 |
| 5 | 8,775.0 | 3,180.1 | 1,196.4 | 0.0 | (515.5) | 1,500.0 | 1,200.0 | 100.0 | (307.3) | (442.7) | (282.7) |
| 6 | 8,125.0 | 3,379.9 | 1,180.0 | 0.0 | (1,066.1) | 1,300.0 | 800.0 | 80.0 | (970.2) | (836.5) | (488.2) |
| 7 | 7,800.0 | 3,544.0 | 1,265.7 | 0.0 | (1,533.6) | 1,000.0 | 400.0 | 60.0 | (1,685.1) | (1,134.8) | (605.5) |
| 8 | 7,800.0 | 2,672.2 | 1,164.6 | 0.0 | (560.8) | 800.0 | 200.0 | 50.0 | (1,311.8) | (250.4) | (122.1) |
| 9 | 7,800.0 | 1,493.5 | 1,085.9 | 160.2 | 536.4 | 700.0 | 100.0 | 50.0 | (520.3) | 659.6 | 294.1 |
| 10 | 7,800.0 | 1,164.7 | 1,054.7 | 243.0 | 813.6 | 700.0 | 50.0 | 50.0 | (294.9) | 883.4 | 360.1 |

### S3 — Contract reset

| P | Revenue | D&A | Interest | Tax | Net income | Capex | WC inv. | Other | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,408.9 | 667.5 | 355.0 | 0 | (299.8) | 8,000.0 | (815.0) | 400.0 | 5,593.7 | (1,623.6) | (1,484.3) |
| 2 | 4,125.0 | 1,418.1 | 858.4 | 0 | (832.7) | 1,000.0 | 1,500.0 | 150.0 | 996.2 | (1,068.5) | (892.9) |
| 3 | 2,025.0 | 1,543.3 | 948.1 | 0 | (2,086.3) | 500.0 | 2,000.0 | 100.0 | 854.5 | (2,288.6) | (1,748.4) |
| 4 | 2,250.0 | 1,651.6 | 1,025.0 | 0 | (2,114.1) | 800.0 | 700.0 | 100.0 | (41.7) | (2,104.2) | (1,469.5) |
| 5 | 3,250.0 | 1,801.5 | 1,022.6 | 0 | (1,784.1) | 1,000.0 | 300.0 | 80.0 | (340.8) | (1,703.4) | (1,087.5) |
| 6 | 3,500.0 | 1,959.6 | 1,002.9 | 0 | (1,772.6) | 900.0 | 200.0 | 50.0 | (654.7) | (1,617.6) | (944.1) |
| 7 | 3,087.5 | 1,426.1 | 1,173.1 | 0 | (1,673.0) | 700.0 | 100.0 | 40.0 | (473.9) | (1,560.8) | (832.7) |
| 8 | 2,612.5 | 784.1 | 1,140.0 | 0 | (1,218.7) | 600.0 | 50.0 | 40.0 | (76.1) | (1,200.7) | (585.6) |
| 9 | 2,137.5 | 750.6 | 1,134.6 | 0 | (1,329.5) | 500.0 | 50.0 | 40.0 | (129.9) | (1,298.7) | (579.1) |
| 10 | 2,169.0 | 725.4 | 1,125.5 | 0 | (1,287.0) | 500.0 | 25.0 | 40.0 | (129.7) | (1,256.3) | (512.1) |

### S4 — Creditor control

| P | Revenue | D&A | Interest | Net income | Capex | WC inv. | Other | Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,465.1 | 584.1 | 355.0 | (646.1) | 7,000.0 | (815.0) | 300.0 | 4,771.6 | (1,775.4) | (1,623.0) |
| 2 | 2,500.0 | 1,209.7 | 784.4 | (2,244.1) | 500.0 | 4,000.0 | 50.0 | 0 | (5,584.4) | (4,666.8) |

Only the first two periods are valued for S4; subsequent activity belongs to the creditor-controlled structure.

## Corrected terminal economics

| Outcome | Revenue | EBIT | NOPAT | Interest | Net income | Reinvestment rate | Net investment | Capex | Owner cash | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| S1 | 27,821.1 | 6,171.4 | 4,628.6 | 1,553.5 | 3,463.5 | 26.6241% | 1,232.3 | 5,928.6 | 3,227.6 | 19,093.6 |
| S2 | 7,917.0 | 2,143.0 | 1,650.1 | 1,037.0 | 851.6 | 20.0000% | 330.0 | 1,515.9 | 788.5 | 4,073.2 |
| S3 | 2,169.0 | (161.5) | (161.5) | 1,116.5 | (1,277.9) | 0% | 0 | 725.4 | (1,277.9) | (5,547.1) |
| S4 | No terminal common business | — | — | — | — | — | — | — | — | — |

S1’s implied return on new capital is `2.5% / 26.6241% = 9.39%`, equal to `r`. S2’s is `1.5% / 20% = 7.50%`, below `r`.

Holding P7 ratios in the terminal year gives:

| Outcome | Corrected central value | P7-ratio terminal sensitivity |
|---|---:|---:|
| S1 | $68.98 | **$56.66** |
| S2 | $12.47 | **$0.00** |
| S3 | $0.00 | **$0.00** |
| S4 | $0.00 | **$0.00** |

This sensitivity remains material but does not establish that the central fade is wrong.

## Balance-sheet and total checks

For every period and outcome:

- invested capital equals PP&E plus NWC plus other operating assets;
- debt equals opening debt plus policy net borrowing;
- owner cash equals both the full bridge and `net income − net investment + net borrowing`;
- all reproduced maximum balance-sheet, debt-roll and bridge errors were **$0.000000000m**;
- discount factors and terminal values add to the reported equity values; and
- S3/S4 correctly bind at the zero common-equity floor.

Corrected valuation arithmetic:

| Outcome | PV explicit or pre-event cash | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|
| S1 | 9,843.8 | 19,093.6 | 2,522.0 | 31,459.4 | 68.98 | **68.98** |
| S2 | (908.2) | 4,073.2 | 2,522.0 | 5,687.0 | 12.47 | **12.47** |
| S3 | (10,136.1) | (5,547.1) | 2,522.0 | (13,161.2) | (28.86) | **0.00** |
| S4 | (6,289.8) | 0 | 2,522.0 | (3,767.8) | (8.26) | **0.00** |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Terminal reinvestment used net income rather than NOPAT, causing financing expense to reduce the reinvestment required to support operating growth. Correct terminal net investment is $1,232.3m in S1 and $330.0m in S2. Recommendation: use NOPAT for reinvestment and incremental invested-capital returns. | Confirmed | Yes | S1 **$(0.64)**; S2 **$(0.32)**; S3 $0; S4 $0; weighted **$(0.33)**, reproduced calculation effects |
| **R2** | Assumption | P1 interest rates of 2.5%–3.0% were below the filed debt mix’s 3.429% lower-bound effective cost; future 5%–7% rates did not consistently reflect demonstrated 6% investment-grade and 9% non-investment-grade financing. Recommendation: roll debt by cohort using filed opening rates and evidence-based new/refinancing rates. [Q1 10-Q, Note 19](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer); [FY2026 Results, p. 2](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm) | Partly confirmed | Yes | S1 **$(6.80)**; S2 **$(2.57)**; S3 $0 reported/**+$0.15 unfloored**; S4 $0 reported/**+$1.24 unfloored**; weighted **$(3.15)**, estimates |
| **R3** | Assumption | The model used the October 30 share count but omitted approximately $630m of gross proceeds from the related post-quarter ATM issuance. The intervening cash/capex bridge is unavailable. Recommendation: update cash, PP&E and remaining capex together when the next balance sheet is filed. [Q1 10-Q, cover and Note 25](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer) | Partly confirmed | No | S1/S2 **$0 to +$1.38 cash-only bound**; S3/S4 $0 after floors; weighted **$0 to +$1.01 bound** |
| **R4** | Assumption | Positive outcomes do not explicitly roll $1.7317bn of NOLs and $418.331m of tax-loss DTA. Jurisdictional usability and valuation allowances prevent a supported correction. Recommendation: add a jurisdictional tax-attribute schedule when disclosed. [2026 10-K, Note 21](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm) | Unresolved | No | S1/S2 **$0 to +$0.92 nominal bound**; S3/S4 $0; weighted **$0 to +$0.67 bound** |
| **R5** | Assumption | The $1bn minimum operating-cash balance is a judgment not established by historical liquidity or the current $15bn construction plan. Recommendation: revisit after a complete post-construction liquidity cycle. [Q1 FY2027 Results, p. 2](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm) | Unresolved | No | If no cash is excess: S1/S2 **$(5.53) bound**; S3/S4 $0 after floors; weighted **$(4.04) bound** |
| **R6** | Assumption | S1/S2 fully loaded margins remain unsupported by disclosed segment D&A, site contribution, refresh capital and corporate-cost allocation. The reported 86% cash gross margin is not comparable. Recommendation: retain as explicit uncertainty rather than treating it as measured unit economics. | Unresolved | No | Cannot compute without inventing an unsupported replacement margin |
| **R7** | Assumption | The fixed 456.077478m diluted count omits options, NVIDIA rights and convertible shares, but adding them without removing converted debt and reflecting capped calls would double count ownership claims. Recommendation: perform instrument-level settlement analysis when the constant-share policy permits. [Q1 10-Q, Notes 19, 21 and 22](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer) | Unresolved | No | Cannot compute without settlement prices, capped-call treatment and corresponding debt removal |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| S1 — Repeatable scale | $76.42 | **$68.98** |
| S2 — Finite buildout | $15.36 | **$12.47** |
| S3 — Contract reset | $0.00; unfloored $(29.01) | **$0.00; unfloored $(28.86)** |
| S4 — Creditor control | $0.00; unfloored $(9.51) | **$0.00; unfloored $(8.26)** |
| **Probability weighted** | **$29.53** | **$26.06** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | S1 | 30% → 30% | $76.42 → **$75.78** |
| R1 | S2 | 43% → 43% | $15.36 → **$15.04** |
| R1 | S3 | 20% → 20% | $0.00 → **$0.00** |
| R1 | S4 | 7% → 7% | $0.00 → **$0.00** |
| R2 | S1 | 30% → 30% | $75.78 → **$68.98** |
| R2 | S2 | 43% → 43% | $15.04 → **$12.47** |
| R2 | S3 | 20% → 20% | $0.00 → **$0.00**; unfloored $(29.01) → $(28.86) |
| R2 | S4 | 7% → 7% | $0.00 → **$0.00**; unfloored $(9.51) → $(8.26) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **S1** | **Repeatable scale** | **30%** | **$68.98** |
| **S2** | **Finite buildout** | **43%** | **$12.47** |
| **S3** | **Contract reset** | **20%** | **$0.00** |
| **S4** | **Creditor control** | **7%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$26.06** |