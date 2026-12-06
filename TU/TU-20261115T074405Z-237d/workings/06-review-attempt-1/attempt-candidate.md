## Review result

No error required correction. The independent recomputation reproduced all five outcome values within C$0.000001 per share. Consequently:

- No schedules changed, so none are reprinted.
- Probabilities still total exactly 1.00.
- The exact probability-weighted value is C$20.320883891, rounding to C$20.32.
- The final JSON parses, contains exactly five outcomes and the required three fields, and matches the outcome table.
- Compare introduced no applied changes, so there is no Review-stage change log.

Calculations are reproduced in [06-review-telus.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261115T074405Z-237d/workings/06-review-telus.ps1).

## Inputs and checks

All figures below are derived amounts unless identified as sourced facts.

- Corrected debt: C$31,360m − C$920m securitization funding = **C$30,440m**.
- Corrected invested capital: C$42,959m − C$920m = **C$42,039m**.
- Financing share: C$30,440m / C$42,039m = **72.408954%**.
- Diluted shares: 1,592m common shares + 23m RSUs/DSUs = **1,615m**.
- Equity hurdle: **9.56%**; terminal growth: **2.50%**.
- Excess assets: **C$1,331m**.
- Timing: the 46/365 valuation-date stub and periods 1–10 were independently rebuilt from the outcome drivers.
- Every opening and annual invested-capital roll-forward balanced.
- The exact terminal continuation separately discounted the growing and level debt-interest components.

| ID | PV of periods 1–10 | PV terminal | Excess assets | Equity value | Earlier per share | Review per share | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | C$15,461.899m | C$19,125.906m | C$1,331.000m | C$35,918.805m | C$22.240746 | C$22.240746 | < C$0.000001 |
| O2 | C$16,070.325m | C$19,437.067m | C$1,331.000m | C$36,838.392m | C$22.810150 | C$22.810150 | < C$0.000001 |
| O3 | C$17,173.962m | C$21,010.368m | C$1,331.000m | C$39,515.330m | C$24.467697 | C$24.467697 | < C$0.000001 |
| O4 | C$7,542.403m | C$11,973.741m | C$1,331.000m | C$20,847.144m | C$12.908448 | C$12.908448 | < C$0.000001 |
| O5 | −C$7,827.036m | C$0.000m | C$1,331.000m | −C$6,496.036m | C$0.000000 | C$0.000000 | C$0.000000 |

O5’s unfloored common-equity value remains negative C$6,496.036m, so the prescribed zero floor continues to bind.

## Applied-finding verification

| Finding | Verification | Reproduced signed per-share effect |
|---|---|---|
| R1 | **Confirmed.** TELUS identifies a receivables-secured facility of up to C$1.6bn with minimum advances of approximately C$920m. That sourced fact supports treating the C$920m balance as asset-linked operating funding under the policy. [TELUS, Q3 2026 interim financial statements, Note 22, p. 43](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm). | O1 −C$0.015987; O2 −C$0.018847; O3 −C$0.037081; O4 −C$0.020116; O5 C$0; weighted −C$0.019486. |
| R2 | **Confirmed.** Rebuilding terminal debt as period-10 debt plus cumulative `L × investment` reproduced the two-component continuation `G/(r−g) + H/r`. | O1 −C$0.073903; O2 −C$0.144934; O3 −C$0.652735; O4 +C$0.010135; O5 C$0; weighted −C$0.142960. |
| R3 | **Confirmed.** The filing reports 1,592m common shares and 23m equity-settled RSUs/DSUs at October 31, 2026. [TELUS, Q3 2026 MD&A, §7.10, p. 40](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm). | O1 −C$0.028677; O2 −C$0.029411; O3 −C$0.031548; O4 −C$0.016644; O5 C$0; weighted −C$0.026201. |
| R4 | **Confirmed.** Decimal division gives 31,360 / 42,959 = 72.999837%, while the corrected R1 inputs give 30,440 / 42,039 = 72.408954%. | C$0 for every outcome and weighted value; disclosure-only correction. |
| R5 | **Partly confirmed, as previously recorded.** ISED’s 2,500 MHz materials identify 20-year terms ending in 2035 for initial licences, while its 3,500 MHz conditions provide 20-year terms for the 2021 licences. This supports separating time-boxed licences from post-period-10 licences rather than calling all spectrum structural. [ISED, 2,500–2,690 MHz consultation, licence-term discussion](https://ised-isde.canada.ca/site/spectrum-management-telecommunications/en/learn-more/key-documents/consultations/consultation-revisions-2500-2690-mhz-band-plan); [ISED, 3,500 MHz licence conditions, §3 “Term of Licence”](https://www.ised-isde.canada.ca/site/spectrum-management-telecommunications/en/licences-and-certificates/conditions-licence-appendices/l10-35-ghz-spectrum-licences-issued-2021-auction-or-transition-process). | C$0 for every outcome and weighted value; classification-only change. |

Primary sources were re-opened on **2026-11-15 at 04:08 CST**.

The previously disclosed D&A-fade uncertainty and absence of signed TELUS Health sale terms remain inherited limitations. They were neither introduced nor changed by the Refute/Compare edits and therefore are not repeated as new Review-ledger findings.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Asset-led refocus | 36% | C$22.24 |
| O2 | Cost-led repair | 32% | C$22.81 |
| O3 | AI infrastructure scale | 11% | C$24.47 |
| O4 | Competitive erosion | 18% | C$12.91 |
| O5 | Funding restructuring | 3% | C$0.00 |

**Weighted fair value: C$20.32 per share**

**Ledger:** No Review-stage errors or unsupported applied changes were found; no rows added.

```json
[
  {"name": "Asset-led refocus", "probability": 0.36, "fair_value": 22.24},
  {"name": "Cost-led repair", "probability": 0.32, "fair_value": 22.81},
  {"name": "AI infrastructure scale", "probability": 0.11, "fair_value": 24.47},
  {"name": "Competitive erosion", "probability": 0.18, "fair_value": 12.91},
  {"name": "Funding restructuring", "probability": 0.03, "fair_value": 0.00}
]
```