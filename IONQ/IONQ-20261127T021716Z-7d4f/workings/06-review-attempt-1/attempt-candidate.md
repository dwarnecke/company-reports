# IonQ — Review

The corrected model passes the final review. No outcome, probability, value, sensitivity, or prior correction needs fixing. No schedules are reprinted because none changed.

## Recalculation

All five outcomes were recomputed from their drivers, including period-end timing, repeated-decimal discount factors, owner cash flow, terminal reinvestment, terminal value, equity bridge, and diluted shares:

- O1 recomputed to **$12.817791498**, matching refute exactly.
- O2 recomputed to **$4.404067489**, matching refute exactly.
- O3 recomputed to **$7.590351308**, matching refute exactly.
- O4 recomputed to **$3.301503220**, matching refute exactly.
- O5’s period-three recovery recomputed to **$0.611519309**, matching refute exactly.
- Every going-concern operating balance sheet has a zero residual.
- Exact probability-weighted value is **$5.640288361**.
- The calculations and JSON validation are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261127T021716Z-7d4f/workings/06-review-final.ps1).

## Applied-finding source review

The four applied refute findings were reopened and remain supported. All sources were retrieved again on 26 November 2026.

- **R1:** IonQ’s strategic-investment table reports **$249.732 million** at 30 September 2026. The addition to going-concern excess assets reproduces a **+$0.423481** probability-weighted effect. [IonQ Q3 2026 Form 10-Q, Note 9, “Strategic Investments,” table and accompanying fair-value discussion](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm).
- **R2:** DMEA accreditation is relevant but nonexclusive: the official list contains 78 trusted suppliers, including SkyWater and GlobalFoundries, while DMEA provides government access through GlobalFoundries US2. The FTC Chairman characterized the merger concern as short term. GlobalFoundries’ filed figures reproduce the cited **6.491%** ROIC benchmark. O2’s terminal return therefore remains `R = r = 9.26%`, with a **−$0.021851** weighted effect. [DMEA, “Trusted Supplier Program”](https://www.acq.osd.mil/asds/dmea/tapo/trusted-supplier-programs.html); [DMEA, accredited-supplier list, slide 1, current 6 October 2025](https://www.acq.osd.mil/asds/dmea/tapo/docs/tp/AccreditedSuppliers-03NOV2025.pdf); [DMEA, “Foundry Flow”](https://www.acq.osd.mil/asds/dmea/tapo/capabilities/foundry.html); [FTC Chairman Andrew Ferguson, IonQ/SkyWater statement, pp. 2–9](https://www.ftc.gov/system/files/ftc_gov/pdf/ferguson-statement-ionq-skywater.pdf); [GlobalFoundries 2025 Form 20-F, financial statements and debt, lease, cash, and securities notes](https://www.sec.gov/Archives/edgar/data/1709048/000170904826000022/gfs-20251231.htm).
- **R3:** The balance sheet reports **$34.066 million** of noncontrolling interests, and the VIE note confirms that the consolidated amounts include interests not attributable to IonQ common shareholders. Deduction from the going-concern bridge and O5 recovery reproduces a **−$0.062688** weighted effect. [IonQ Q3 2026 Form 10-Q, balance sheet p. 1 and Note 21, “Variable Interest Entity and Related Party Transactions”](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm).
- **R4:** Note 13 reports **$30.533 million** of VIE financing, **$36.581 million** of tool-financing principal, and **$1.504 million** of unamortized issuance costs; the lease note reports **$28.392 million** of finance-lease liabilities. Gross financing obligations remain **$95.506 million**, producing `L = 1.877866%` and a **−$0.002195** weighted effect. [IonQ Q3 2026 Form 10-Q, Note 13, “Debt,” and lease-liability table](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm).

The four effects sum to **+$0.336746**, exactly reconciling the model-stage **$5.303542** weighted value to **$5.640288**. Compare applied no findings, so it introduced nothing further to recheck.

## Final checks

- Probabilities sum to **1.000000000** and each is in a 0.05 step.
- Every outcome has a unique ID, name, probability, and value.
- Every outcome changed by R1–R4 appears in the refute change log.
- Using the rounded values printed below gives `0.20×12.82 + 0.25×4.40 + 0.10×7.59 + 0.35×3.30 + 0.10×0.61 = $5.639`, which rounds to **$5.64**.
- The unrounded schedules give **$5.640288**, also **$5.64** to the cent.
- The final JSON parses, contains exactly `name`, `probability`, and `fair_value`, and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Quantum leadership | 0.20 | $12.82 |
| O2 | Domestic infrastructure | 0.25 | $4.40 |
| O3 | Security pivot | 0.10 | $7.59 |
| O4 | Integration stall | 0.35 | $3.30 |
| O5 | Capital restructuring | 0.10 | $0.61 |

**Weighted fair value: $5.64 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Quantum leadership","probability":0.20,"fair_value":12.82},
  {"name":"Domestic infrastructure","probability":0.25,"fair_value":4.40},
  {"name":"Security pivot","probability":0.10,"fair_value":7.59},
  {"name":"Integration stall","probability":0.35,"fair_value":3.30},
  {"name":"Capital restructuring","probability":0.10,"fair_value":0.61}
]
```