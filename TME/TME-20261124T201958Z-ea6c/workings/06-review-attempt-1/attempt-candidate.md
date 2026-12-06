# TME Review

## Conclusion

No review error requires correction. The independent decimal reconstruction reproduces all four outcomes, the Refute-stage changes, the reported sensitivities, and the final weighted fair value.

All monetary figures are RMB millions unless stated otherwise. Per-share values are USD per ADS.

The reproducible review is in [06-review-audit.ps1](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/06-review-audit.ps1). It uses `[decimal]` arithmetic and repeated multiplication for discount factors. Its initial check produces `100 / 1.10 = 90.909091`.

## Reconstruction

The review retained:

- Valuation date: November 24, 2026.
- `r = 4.9200% + 4.4100% = 9.3300%`. The components are the November 23, 2026 nominal 10-year Treasury par yield and Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied U.S. equity premium, respectively. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/23/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, “Equity Risk Premiums,” trailing-12-month adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), both retrieved November 24, 2026.
- Diluted shares: 1,579.933851 million ADSs, the latest disclosed diluted weighted-average proxy rather than a point-in-time fully diluted register.
- Excess assets: RMB70,212.5 million.
- Corrected `L = 21,767 / (21,767 + 77,742 + 2,839) = 21.267636%`.
- RMB6.6770/USD, from the Federal Reserve H.10 November 20, 2026 observation, retrieved November 24, 2026.
- Period 1 continues to combine 37 days of the remainder of FY2026 with 328 days of FY2027. Subsequent periods end each November 24 through 2036.

Debt, attributable equity, NCI, operating liabilities and liquid assets were checked against Tencent Music’s September 30, 2026 balance sheet. [Tencent Music Entertainment Group, “Third Quarter 2026 Unaudited Financial Results,” consolidated balance sheets, pp. 9–10, November 17, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), retrieved November 24, 2026.

### Outcome recomputation

| ID | Refute precise value | Review precise value | Explicit-period PV | Terminal-value PV | P11 NOPAT | P11 investment | P11 owner cash flow | Maximum balance error |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ID1 | $20.519893 | $20.519893 | 70,883.804 | 75,372.529 | 16,171.948 | 3,369.156 | 12,561.088 | 0.000000000 |
| ID2 | $16.261412 | $16.261412 | 54,434.341 | 46,898.346 | 10,609.933 | 2,526.175 | 7,815.769 | 0.000000000 |
| ID3 | $11.205367 | $11.205367 | 28,185.165 | 19,810.197 | 5,043.571 | 1,351.439 | 3,301.437 | 0.000000000 |
| ID4 | $2.509485 | $2.509485 | N/A | Recovery valuation | N/A | N/A | N/A | N/A |

ID4’s reconstructed unfloored recovery equity is RMB26,473.110 million. Its 60.578556% assumed liquid-asset recovery rate produces $2.509485 per ADS. The recovery haircuts remain disclosed judgments; no primary source supplies an enforceable severance waterfall.

No schedule changed, so schedules and sensitivities are not reprinted.

## Applied-finding audit

- **R1 confirmed.** The original model calculated terminal reinvestment from NOPAT after deducting the assumed 2.8% NCI share at [03-model-dcf.ps1:206](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:206). Reapplying `g/R` to consolidated NOPAT reproduces a weighted effect of **−$0.029560**, reported as −$0.03.

- **R2 confirmed.** TME reported RMB77,742 million attributable equity and RMB2,839 million NCI, giving RMB80,581 million total equity. Including NCI in invested capital changes `L` from 21.874403% to 21.267636% and reproduces a weighted effect of **−$0.007592**, reported as −$0.01. Source: TME Q3 2026 consolidated balance sheets, pp. 9–10, cited above.

- **R3 confirmed.** The original model included forecast tax and lease liabilities in its balancing operating balance sheet but omitted their changes from working-capital investment and owner cash flow; compare [03-model-dcf.ps1:165](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:165) with [03-model-dcf.ps1:178](/C:/Users/Dylan/projects/company-reports/TME/TME-20261124T201958Z-ea6c/workings/03-model-dcf.ps1:178). Correcting that inconsistency reproduces a weighted effect of **+$0.057087**, reported as +$0.06.

- **R4 confirmed.** SAMR’s 2021 Tencent Music order removed exclusive-copyright and related contracting practices, while its 2026 Ximalaya decision imposed five-year conduct restrictions addressing pricing, free content, exclusive licensing, bundling and host multi-homing. Neither decision separated ADS holders from the operating economics. [SAMR, “市场监管总局依法对腾讯控股有限公司作出责令解除网络音乐独家版权等处罚,” remedy provisions](https://www.samr.gov.cn/xw/zj/art/2023/art_7fe51000dd5c47d993d775b504621805.html); [SAMR, conditional approval of Tencent Music’s Ximalaya acquisition, attached restrictive conditions and five-year term](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html), retrieved November 24, 2026. TME’s filing separately warns that failure of VIE contractual control could make the ADSs decline significantly or become worthless. [Tencent Music Entertainment Group, 2025 Form 20-F, “Our Corporate Structure” and related VIE risk discussion, pp. 1–8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), retrieved November 24, 2026. Narrowing the outcome to ADS Severance was therefore supported and had no numerical effect.

The three numerical Refute corrections reproduce a combined precise effect of **+$0.019935 per ADS**, taking the weighted value from $15.607292 to $15.627227. Compare adopted no findings and consequently changed no outcome.

## Final checks

- Probabilities total exactly `1.0000000000`, within the required `1e-9`.
- Every probability is a multiple of 0.05.
- Every outcome has a unique ID, name, probability and per-share value.
- R1–R4 have the required Refute change-log entries; Compare made no changes.
- Every operating balance sheet has a maximum unrounded imbalance of zero.
- From the printed final values:

  `0.25×20.52 + 0.50×16.26 + 0.20×11.21 + 0.05×2.51 = 15.6275`, which rounds to **$15.63**.

- The unrounded outcome calculation gives $15.627227, which also rounds to $15.63.
- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table in order and value.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| ID1 | Ecosystem Compounds | 0.25 | $20.52 |
| ID2 | Durable Utility | 0.50 | $16.26 |
| ID3 | Moat Erodes | 0.20 | $11.21 |
| ID4 | ADS Severance | 0.05 | $2.51 |

**Weighted fair value: $15.63 per ADS**

No errors were fixed, so there are no V findings, Review change-log entries or Review sensitivity rows.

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
  {"name": "Ecosystem Compounds", "probability": 0.25, "fair_value": 20.52},
  {"name": "Durable Utility", "probability": 0.50, "fair_value": 16.26},
  {"name": "Moat Erodes", "probability": 0.20, "fair_value": 11.21},
  {"name": "ADS Severance", "probability": 0.05, "fair_value": 2.51}
]
```