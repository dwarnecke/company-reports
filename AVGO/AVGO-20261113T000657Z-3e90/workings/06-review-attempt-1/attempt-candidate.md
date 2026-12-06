# AVGO — Review

No review-stage correction is required. Every refute-corrected outcome value reproduces from the original drivers, and the compare-stage qualitative findings remain supported. No schedule changed, so no schedules are reprinted.

**Conventions:** USD millions unless stated; **S** = sourced fact, **D** = derived amount, **J** = judgment. Calculations are reproduced in [06-review-final-audit.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/06-review-final-audit.ps1:1).

## Recalculation

The review retained `r = 5.10% + 4.41% = 9.51%`, excess assets of $13,975m, opening invested capital of $145,134m and `L = 40.94078576%`. The corrected diluted-share bridge reproduces as:

`4,773.629865m + 121m + 50m = 4,944.629865m shares D`.

The latest filing supports the 4,773.629865m cover count and 121m Q3 dilutive-award effect. Broadcom’s reconciliation identifies another 50m shares excluded from GAAP dilution because future unrecognized SBC is assumed to fund repurchases under the treasury-stock method. That repurchase assumption conflicts with the model’s no-buyback-accretion convention. [Broadcom, Q3 FY2026 Form 10-Q, cover and Note 5, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [Broadcom, Q3 FY2026 results, diluted-share reconciliation and footnote 1](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial). Reopened November 12, 2026, 19:31 CST.

Period 1 ends November 12, 2027; period 10 ends November 12, 2036. Terminal value uses period-11 cash ending November 12, 2037, capitalized at the end of period 10 and discounted by the period-10 factor.

| ID | PV, periods 1–10 | PV, terminal | Excess assets | Equity PV | Exact value/share | Final value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $725,305.4 | $1,206,913.4 | $13,975.0 | $1,946,193.8 | $393.597467 | **$393.60** |
| O2 | $478,457.9 | $386,103.1 | $13,975.0 | $878,536.0 | $177.674776 | **$177.67** |
| O3 | $434,509.5 | $458,579.4 | $13,975.0 | $907,063.8 | $183.444227 | **$183.44** |
| O4 | $109,155.2 | $196,206.1 | $13,975.0 | $319,336.3 | $64.582457 | **$64.58** |
| O5 | — | — | $13,975.0 | $(46,793.6) unfloored | $(9.463522) unfloored | **$0.00** |

O5’s one-period owner cash is $(66,547.71)m. Its negative common value correctly invokes the equity floor.

## Applied-finding checks

- **R1:** The original sensitivity changed only the terminal ratio index and also changed terminal tax and interest. Holding period-3 operating ratios from periods 4–10 and terminal, while retaining the stated tax and financing paths, changes the weighted sensitivity from $236.495263 to $231.533962, or **−$4.961301/share D**. Base outcomes remain unchanged. The finding reproduces from the original terminal formula in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/03-model-dcf.ps1:151).

- **R2:** Exact dilution effects are O1 −$4.020707, O2 −$1.814997, O3 −$1.873934 and O4 −$0.659728 per share, reproducing the ledger’s rounded −$4.02/−$1.81/−$1.87/−$0.66. Subtracting separately rounded O2 and O3 table endpoints produces −$1.82 and −$1.88; that is double-rounding, not an error. The exact weighted effect is **−$2.319110/share D**.

- **C1:** The General Court record confirms Commission Case AT.40924 and describes allegations involving tying or bundling, abusive prices, interoperability limits and unfair terms that increase customer lock-in. It provides no remedy, affected-revenue amount or implementation date; retaining it as an unquantified cross-cutting condition remains appropriate. [General Court, *Broadcom and VMware International v Commission*, Case T-280/26 R, paragraphs 1 and 84–85](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A62026TO0280%2801%29). Reopened November 12, 2026, 19:31 CST.

- **C2:** Marvell’s filing confirms the definitive Lumentum merger agreement, while the joint announcement describes the prospective combined silicon-and-optics portfolio and a first-half-2028 target subject to approvals and closing conditions. It does not establish future Broadcom design losses or economics, so no probability or value change is supported. [Marvell, November 2, 2026 Form 8-K, Item 1.01](https://investor.marvell.com/sec-filings/all-sec-filings/content/0001193125-26-442717/d352474d8k.htm); [Marvell and Lumentum, Form 425 Exhibit 99.1, “Transaction Structure and Terms”](https://investor.marvell.com/sec-filings/all-sec-filings/content/0001193125-26-442723/d81187d425.htm). Reopened November 12, 2026, 19:31 CST.

- **C3:** Anthropic’s prospectus confirms a conditional approximately $1.0bn Broadcom Class N purchase after the offering. At cost, the cash leg is −$0.202239607/share and the separately valued asset is +$0.202239607/share, net **$0.00 D**. An O4-only full-impairment bound is −$0.20/share and −$0.02 weighted, but completion and impairment remain uncertain. [Anthropic, Australian prospectus, §§1.2.3–1.2.4, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072953/anthropicpbc-fwpauswrapcap.htm). Reopened November 12, 2026, 19:31 CST.

All applied findings therefore meet the policy’s change rule. The baseline TTM figures were untouched; the conditional Anthropic transaction had not completed at the valuation date and does not alter the $13,975m excess-asset balance.

The probabilities sum exactly to 1.00. Using unrounded outcome values gives `weighted_fair_value = $227.0236930553`; using the displayed values gives $227.0216. Both round to **$227.02**. The final JSON parses as five objects, contains exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform renewal | 0.30 | $393.60 |
| O2 | Contract harvest | 0.36 | $177.67 |
| O3 | Deployment deferral | 0.21 | $183.44 |
| O4 | Contract impairment | 0.10 | $64.58 |
| O5 | Capital workout | 0.03 | $0.00 |

**Weighted fair value: $227.02**

No review-stage errors required correction, and no larger unsupported applied finding was identified. The ledger therefore has no rows.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name":"Platform renewal","probability":0.30,"fair_value":393.60},
  {"name":"Contract harvest","probability":0.36,"fair_value":177.67},
  {"name":"Deployment deferral","probability":0.21,"fair_value":183.44},
  {"name":"Contract impairment","probability":0.10,"fair_value":64.58},
  {"name":"Capital workout","probability":0.03,"fair_value":0.00}
]
```