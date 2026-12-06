# IREN — Review

**Valuation date:** 24 November 2026  
**Final probability-weighted fair value:** **$11.10 per share**  
**Review result:** No error required correction. Probabilities, outcome values, change logs, sensitivities and JSON all reconcile.

Figures are sourced (`S`), derived (`D`) or judgments (`J`). Monetary figures are USD millions unless stated otherwise. Sources were retrieved 24 November 2026.

The review is reproducible in [06-review-validation.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261124T202017Z-d8dd/workings/06-review-validation.ps1:1). It uses `[decimal]` arithmetic, reruns the ten-period forecasts with repeated-multiplication discount factors, and first verifies that `$100 / 1.10 = $90.909090909091`.

## Applied-finding source review

- **R1—derivative assets:** IREN reported `$384m` of capped-call assets and `$26m` of interest-rate swaps. The capped calls reduce conversion dilution or offset conversion payments, supporting their exclusion under a model that already treats the convertibles as debt and fixes the share count. The source supports the amounts and purpose; exclusion is a derived application of the model convention. [IREN Q1 FY2027 Form 10-Q, Note 13, derivative table and “Capped Call Transactions” paragraphs](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R19.htm). Reproduced weighted effect: **−$0.206645**, or **−$0.21 per share**.

- **R2—ATM proceeds:** Note 25 reports 17,374,990 subsequent shares issued for approximately `$630m` gross, confirming the correction from the rounded `$700m` inference. [IREN Q1 FY2027 Form 10-Q, Note 25, “ATM Facility”](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R31.htm). Reproduced weighted effect: **−$0.037670**, or **−$0.04 per share**.

- **R3—discount rate:** Treasury’s 24 November row gives `4.91%` for the nominal ten-year par yield; Damodaran’s 1 November trailing-12-month adjusted-payout ERP is `4.41%`. Therefore `r = 0.0491 + 0.0441 = 0.0932`, without rounding. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 24 November 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” 1 November 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Reproduced weighted effect: **+$0.027476**, or **+$0.03 per share**.

- **R4—O2 revenue timing:** Management states that more than `$4bn` of ARR was targeted to become operational in January 2027 and might extend through February; commissioning, testing and customer acceptance precede recognition, and recognized GAAP revenue may be materially lower than ARR. This supports rejecting a full-period `$4bn` GAAP assumption. The corrected `$3.5bn` AI revenue remains a labeled judgment rather than a company forecast. [IREN, “Reports Q1 FY27 Results,” p. 1 and notes 3–5](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm). O2 remains below the equity floor, so the weighted effect reproduces at **$0.00**.

- **C7—remote-compute rule:** The rule became effective 19 November 2026 and imposes licensing and due-diligence requirements concerning significant remote compute supplied to specified foreign actors. No recorded source identifies an affected IREN customer. Mapping it as a condition within O2 and O4, without changing values or probabilities, remains supported. [U.S. Department of Commerce, BIS, “Addressing Remote Access to Advanced Semiconductors,” 91 FR 74970–74999, effective-date and remote-access provisions](https://www.govinfo.gov/content/pkg/FR-2026-11-19/pdf/2026-23529.pdf).

No applied change rests on an outside target, market price or valuation result.

## Recomputed inputs touched by earlier corrections

| Input | Review value | Classification and evidence |
|---|---:|---|
| Discount rate `r` | 9.32% | D: 4.91% Treasury yield plus 4.41% ERP |
| Excess assets | $3,748 | D/J: `$3,522` unrestricted cash + `$630` ATM proceeds − `$500` minimum operating cash + `$70` held-for-sale assets + `$26` financing swap |
| Diluted shares | 464.564m | D/policy: prior-stage ordinary shares plus included RSUs, held constant |
| O2 period-one revenue | $3,525 | D/J: `$3,500` AI revenue plus `$25` mining revenue |
| O5 corrected gross recovery | $13,289 | D: prior recovery less `$384` capped calls and `$70` ATM correction |

September cash and assets held for sale agree with the [IREN Q1 FY2027 balance sheet](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R2.htm). The `$500m` minimum operating balance remains a judgment.

## Outcome recomputation

No schedule changed, so the ten-period schedules are not reprinted.

| ID | Earlier final value | Review recomputation | Unfloored value | Terminal value | Mechanical checks |
|---|---:|---:|---:|---:|---|
| O1 | $44.40 | $44.403548 | $44.403548 | $44,296.83 | Balance error $0; terminal-reinvestment residual $0 |
| O2 | $0.00 | $0.000000 | $(27.297116) | $(15,722.95) | Balance error $0; terminal-reinvestment residual $0 |
| O3 | $0.00 | $0.000000 | $(30.312477) | $(19,534.61) | Balance error $0; terminal-reinvestment residual $0 |
| O4 | $0.00 | $0.000000 | $(37.264025) | $(24,664.46) | Balance error $0; terminal-reinvestment residual $0 |
| O5 | $0.00 | $0.000000 | $(6.959213) | n/a | Recovery remains below claims; equity floor applied |

The full-precision weighted value is `$11.100887`. Recomputing strictly from the displayed outcome values gives:

`0.25 × $44.40 + 0.40 × $0.00 + 0.20 × $0.00 + 0.10 × $0.00 + 0.05 × $0.00 = $11.10`.

All four earlier sensitivities reproduce to the displayed cent. Every applied R1–R4 and C7 change has one before-and-after change-log entry for each affected outcome.

## Final checks

- Probabilities total exactly `1.00`, within `1e-9`.
- Every probability is in a `0.05` step.
- Every outcome has an ID, name, probability and value.
- All outcomes changed by Refute or Compare appear in their change logs.
- The full-precision and displayed-value weighted calculations both round to `$11.10`.
- The final JSON parses as a bare five-object array, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table.
- No review-stage correction was necessary; therefore there are no V findings, review change-log rows or review sensitivity rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 0.25 | $44.40 |
| O2 | Contract harvest | 0.40 | $0.00 |
| O3 | Funding reset | 0.20 | $0.00 |
| O4 | Customer unwind | 0.10 | $0.00 |
| O5 | Restructuring | 0.05 | $0.00 |

**Weighted fair value: $11.10 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Platform compounding", "probability": 0.25, "fair_value": 44.40},
  {"name": "Contract harvest", "probability": 0.40, "fair_value": 0.00},
  {"name": "Funding reset", "probability": 0.20, "fair_value": 0.00},
  {"name": "Customer unwind", "probability": 0.10, "fair_value": 0.00},
  {"name": "Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```