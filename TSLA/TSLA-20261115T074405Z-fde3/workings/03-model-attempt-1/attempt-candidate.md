Constants — `r = 5.15% Treasury 10-year par yield (2026-11-13) + 4.41% Damodaran TTM adjusted-payout U.S. ERP (2026-11-01) = 9.56%`; valuation date `2026-11-15`; diluted shares `3,546.014042 million`; excess assets at valuation `33,457`; financing leverage `L = 6,224 / 52,761 = 11.79659218%`; schedules are USD millions except per-share values, percentages, unit prices, vehicle volumes in millions, and energy volumes in GWh. [M1, M2, M3, M9]

# Tesla, Inc. — model stage

All six outcomes and their weigh-stage probabilities are retained. No model-stage evidence contradicted an outcome or justified changing a probability. No market quote, consensus estimate, price target, or reverse DCF entered the model.

Values are derived unless expressly labeled as a fact or judgment. Calculations use unrounded decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261115T074405Z-fde3/workings/03-model-dcf.ps1:1).

## Common opening position

### Hurdle rate

The newest published Treasury observation before the Sunday valuation date was the November 13, 2026 nominal 10-year par yield of 5.15%. Damodaran’s newest monthly TTM adjusted-payout implied U.S. ERP was 4.41% on November 1. Thus:

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

No beta, debt spread, market quote, or other term is included. [M1, November 13 row and “10 Yr” column; M2, “Implied ERP on November 1, 2026”]

### Excess assets and post-balance-sheet cash

| Component | Amount | Classification |
|---|---:|---|
| Cash and short-term investments, September 30 | 45,447 | Fact |
| Less minimum operating cash | (15,000) | Judgment from historical cash levels, global scale and current capex |
| Excess cash | 30,447 | Derived |
| SpaceX investment | 2,865 | Fact |
| Digital assets | 962 | Fact |
| Gross excess assets, September 30 | 34,274 | Derived |
| Estimated owner cash, October 1–November 15 | (817) | Derived estimate |
| **Excess assets at valuation** | **33,457** | Derived |

The prevaluation estimate uses Q3 non-capex owner-cash components of `787 NI + 1,852 D&A − (−2,590 WC investment) + 123 net borrowing = 5,352` per quarter, less the $6,986 minimum Q4 capex necessary to reach $20 billion for 2026, multiplied by `46/92`. Actual October–November cash was not disclosed; this is a timing estimate and a limitation.

Because this is an FCFE model—net income is after interest and net borrowing is in owner cash—debt is not deducted again from excess assets. Interest income, SpaceX gains, and digital-asset gains are excluded from forecast income. Restricted cash is excluded. [M3, balance sheet; Notes 4, 8 and 13; MD&A “Liquidity and Capital Resources”]

### Operating invested capital and leverage

| Opening operating balance, September 30 | Amount |
|---|---:|
| Operating assets, including $15,000 minimum cash | 114,182 |
| Operating liabilities, including asset-backed funding | (61,421) |
| **Invested capital** | **52,761** |
| China facility | 5,966 |
| Other financing debt | 2 |
| Finance leases | 256 |
| **Financing debt** | **6,224** |
| **`L = debt / invested capital`** | **11.79659218%** |

Automotive and energy asset-backed notes of $3,316 are treated as operating funding rather than debt. They fund approximately 33.52% of the identified $9,893 lease-vehicle, energy-system and financing-receivable asset pool. Forecast “other reinvestment” is net of this operating funding share; its financing cost is included in operating margin. [M3, Note 8 debt table and Notes 2–4]

For O1–O5, each period’s net borrowing is exactly:

\[
L \times(\text{capex}-\text{D\&A}+\text{WC investment}+\text{other reinvestment})
\]

O6 has no incremental borrowing because loss of financing is part of its mechanism. Tesla’s facilities require at least $5 billion of liquidity and permit termination and acceleration following default. [M5, Items 1.01–2.03]

## Period 1 construction and comparison

Period 1 runs from November 15, 2026 through November 15, 2027. It contains one-half of Q4 2026 plus 319/365 of fiscal 2027. Only cash after the valuation date is included.

The normalized Q3 run rates remove all three tariff-refund entries:

- Revenue: `(28,046 + 339) × 4 = 113,540`.
- Operating margin: `(718 − 447) / (28,046 + 339) = 0.95%`.
- Capex: `4,732 × 4 = 18,928`.
- D&A: `1,852 × 4 = 7,408`.
- Tax rate: 16%.

Tesla gave no quantitative revenue, margin, D&A, or tax guidance. Its capex guidance was “in excess of $20 billion,” not a midpoint. The $1.0 billion automotive deferred revenue and $4.8 billion energy RPO expected over the following twelve months are included in revenue rather than added separately. [M3, statements of operations; Notes 2 and 10; MD&A]

| Outcome | Line | Outcome | Guidance | Normalized Q3 annualized | Management target or contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 128,969 | None | 113,540 | $1,000 auto deferred revenue and $4,800 energy RPO included |
| O1 | Operating margin | 5.00% | None | 0.95% | No numeric margin target |
| O1 | Capex | 23,516 | 2026 >20,000 | 18,928 | SI, factories and company-operated fleet assets |
| O1 | D&A | 8,959 | None | 7,408 | None |
| O1 | Tax rate | 22.00% | None | 16.00% | None |
| O2 | Revenue | 123,037 | None | 113,540 | Contracts included; no robot revenue contract disclosed |
| O2 | Operating margin | 4.00% | None | 0.95% | No numeric target |
| O2 | Capex | 21,936 | 2026 >20,000 | 18,928 | Compute and robot manufacturing |
| O2 | D&A | 8,544 | None | 7,408 | None |
| O2 | Tax rate | 22.00% | None | 16.00% | None |
| O3 | Revenue | 119,825 | None | 113,540 | Deferred revenue and energy RPO included |
| O3 | Operating margin | 3.50% | None | 0.95% | No numeric target |
| O3 | Capex | 20,337 | 2026 >20,000 | 18,928 | Existing product and infrastructure expansion |
| O3 | D&A | 8,319 | None | 7,408 | None |
| O3 | Tax rate | 22.00% | None | 16.00% | None |
| O4 | Revenue | 112,947 | None | 113,540 | Energy RPO is the principal contractual support |
| O4 | Operating margin | 2.00% | None | 0.95% | No numeric target |
| O4 | Capex | 19,236 | 2026 >20,000 | 18,928 | Megapack and energy deployment capacity |
| O4 | D&A | 7,838 | None | 7,408 | None |
| O4 | Tax rate | 23.00% | None | 16.00% | None |
| O5 | Revenue | 105,626 | None | 113,540 | Backlog conversion is weakened, not eliminated |
| O5 | Operating margin | (1.00%) | None | 0.95% | No numeric target |
| O5 | Capex | 17,154 | 2026 >20,000 | 18,928 | Spending cuts begin after committed projects |
| O5 | D&A | 7,325 | None | 7,408 | None |
| O5 | Tax rate | 20.00% | None | 16.00% | No benefit recognized while pretax income is negative |
| O6 | Revenue | 100,000 | None | 113,540 | Contracts only partly convert before distress |
| O6 | Operating margin | (3.00%) | None | 0.95% | No numeric target |
| O6 | Capex | 20,000 | 2026 >20,000 | 18,928 | Failure mechanism assumes spending initially continues |
| O6 | D&A | 7,000 | None | 7,408 | None |
| O6 | Tax rate | 0.00% | None | 16.00% | No loss tax benefit recognized |

## Assumption register

Arrays run from P1 through P10. The first growth observation constructs fiscal 2027 inside the period-1 blend; later observations grow the prior modeled period.

`Dv` = delivery growth; `AP` = automotive revenue-per-delivery growth; `Ev` = energy GWh growth; `EP` = energy price growth; `Svc` = services/software/robot revenue growth; `OM` = operating margin.

| Assumption | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Q3 driver base | 1.946128m annualized deliveries at $42,258 each; 54.8 GWh at normalized $235.04/kWh; services $18,420 | O1–O5 | Derived from 486,532 deliveries, $20,560 automotive revenue, 13.7 GWh, normalized $3,220 energy revenue and $4,605 services revenue. Quarterly mix and deferred recognition make the unit prices approximate. [M3, M4] |
| O1 drivers | `Dv 8,12,12,10,8,7,6,5,4,2`; `AP 2,2,2,2,2,2,2,2,2,1`; `Ev 20,20,18,16,14,12,10,8,6,3`; `EP 0,-1,-1,-1,0,0,0,0,0,0`; `Svc 35,45,40,35,30,25,20,15,10,4`; all % | O1 | Judgment conditional on paid unsupervised mobility becoming the dominant incremental cash mechanism. Current service, subscriptions and fleet data support feasibility, but no disclosed ride economics support treating this as baseline. [M3, M4] |
| O1 operating/reinvestment | `OM 5,8,12,16,20,23,25,27,29,29`; D&A `7,7.5,8,8.5,9,9,9,9,9,9`; capex `17.5,18,18,17,16,15,14,13,12,11.5`; WC 1; other 1; all % revenue | O1 | Judgment. Company-owned fleet and compute prevent an asset-light software margin. |
| O2 drivers | `Dv 5,6,5,4,4,3.5,3,3,3,2`; `AP 1` each year; `Ev 15,15,14,12,10,9,8,7,5,3`; `EP 0,-1,-1,-1,0…`; `Svc 20,25,35,40,35,30,22,15,10,4` | O2 | Judgment conditional on external paid industrial deployments. No Tesla customer, price, useful life or unit economics are currently disclosed. [M4] |
| O2 operating/reinvestment | `OM 4,5,7,9,12,15,18,20,23,23`; D&A `7,7.2,7.5,7.7,8…`; capex `17,17,16,15,14,13.5,13,12.5,12.5,12.5`; WC 1; other 1 | O2 | Judgment; terminal capital intensity prevents excess returns without a demonstrated robotics moat. |
| O3 drivers | `Dv 4,4,4,3.5,3.5,3,3,3,3,2.5`; `AP 0,1,1,1,1,1,1,1,1,0.5`; `Ev 15,14,12,10,9,8,7,6,5,3`; `EP -1,-1,-1,-1,0…`; `Svc 10,10,9,8,7,6,5,4,3.5,3` | O3 | Judgment anchored to existing vehicle, energy, charging, service and supervised-software businesses. |
| O3 operating/reinvestment | `OM 3.5,5,6,7,8,9,10,10.5,11.5,11.5`; D&A 7; capex `16,15,14,13,12,11,10.5,10,9.5,9.2`; WC 0.5; other 0.5 | O3 | Operating-margin recovery remains below Tesla’s 2022 peak. Capex fades toward historical levels. [M6, financial statements] |
| O4 drivers | `Dv -6,-6,-5,-4,-3,-2,-1,0,1,1`; `AP 0,1,1,1,1,1,1,1,1,1`; `Ev 25,25,22,20,18,15,12,9,6,3`; `EP -1,-1,-1,-1,0…`; `Svc 5,4,4,3,3,3,3,3,3,3` | O4 | Judgment. Energy contracts and capacity support growth; competitive integration and project timing constrain pricing. [M3, Note 2] |
| O4 operating/reinvestment | `OM 2,3,4,5,6,7,8,9,10,10`; D&A 7; capex `16,15,14,13,12,11,10,9.5,9,8.5`; WC 1; other 0.5 | O4 | Hardware- and project-heavy economics; no terminal moat return assumed. |
| O5 drivers | `Dv -10,-8,-6,-5,-4,-3,-2,-1,0,1`; `AP -2,-2,-1,0…`; `Ev 5,5,4,3,3,2,2,2,2,2`; `EP -2,-1,-1,0…`; `Svc 0,0,1,1,2,2,2,2,2,2` | O5 | Judgment reflecting competitive price pressure and failed new-product economics without insolvency. |
| O5 operating/reinvestment | `OM -1,-1,-0.5,0,0.5,1,1.5,2,2.5,2.5`; D&A `7,7.5,8,8,8,8,8,7.5,7,7`; capex `15,14,13,12,11,10,9.5,9,8.5,8`; WC 0.5; other `0.5` through P8 then `0.25` | O5 | Judgment. Project cuts are gradual because committed facilities and assets cannot be exited immediately. |
| Tax | 22% O1–O3; 23% O4; 20% O5 when profitable; zero benefit on losses | O1–O5 | Judgment anchored to the 21% federal rate and Tesla’s multi-jurisdiction history. Q3’s 16% included mix effects; 9M results included a $274 tax benefit. [M3, Note 10] |
| Interest | 3.0%, 4.5%, 5.5%, then 6.0% | O1–O6 | Blends the 2.01%–2.11% China facility into refinancing under SOFR-plus-margin facilities. Asset-backed interest remains in operating margin. [M3, Note 8; M5] |
| Terminal growth | 3% O1–O4; 1% O5 | O1–O5 | Judgment. The 3% rate is below the roughly 3.8% combination of the Fed’s 2% inflation objective and CBO’s 1.8% 2031–2036 real-potential-growth projection. O5 is below inflation because of continuing impairment. [M7, M8] |
| SBC and shares | SBC remains expensed; no addback; shares held at 3,546.014042m | All | The share count is the October 15 cover count less unearned CEO-award shares plus 17m estimated other dilution. No buyback accretion. [M3 cover; M9 CEO award] |
| O6 recovery | Default at P3; no new borrowing; zero common recovery | O6 | Judgment. Priority debt, leases, suppliers, customer obligations and restructuring costs are assumed to exhaust recoverable value after operating shortfalls. |

## O1 — Autonomous Network

Automotive volume and pricing remain relevant, but software, Robotaxi and services become the largest incremental revenue source. Period-10 revenue reaches $409.5 billion and owner cash reaches $75.0 billion.

### Segment drivers

| P / end date | Auto volume | Auto ASP | Auto revenue | Energy GWh | $/kWh | Energy revenue | Services/SI | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2.087 | 42,971 | 89,678 | 65.0 | 233.30 | 15,158 | 24,133 | 128,969 |
| 2 / 2028-11-15 | 2.337 | 43,831 | 102,448 | 78.0 | 230.97 | 18,008 | 34,993 | 155,449 |
| 3 / 2029-11-15 | 2.618 | 44,707 | 117,037 | 92.0 | 228.66 | 21,037 | 48,990 | 187,063 |
| 4 / 2030-11-15 | 2.880 | 45,601 | 131,315 | 106.7 | 226.37 | 24,159 | 66,137 | 221,610 |
| 5 / 2031-11-15 | 3.110 | 46,513 | 144,657 | 121.7 | 226.37 | 27,541 | 85,978 | 258,175 |
| 6 / 2032-11-15 | 3.328 | 47,444 | 157,878 | 136.3 | 226.37 | 30,846 | 107,472 | 296,196 |
| 7 / 2033-11-15 | 3.527 | 48,392 | 170,698 | 149.9 | 226.37 | 33,930 | 128,967 | 333,595 |
| 8 / 2034-11-15 | 3.704 | 49,360 | 182,818 | 161.9 | 226.37 | 36,645 | 148,312 | 367,774 |
| 9 / 2035-11-15 | 3.852 | 50,348 | 193,933 | 171.6 | 226.37 | 38,843 | 163,143 | 395,919 |
| 10 / 2036-11-15 | 3.929 | 50,851 | 199,790 | 176.7 | 226.37 | 40,009 | 169,668 | 409,467 |

### Income, owner cash and operating balance sheet

| P | OM | OI | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | IC | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5.0% | 6,448 | 187 | 1,378 | 4,884 | 8,959 | 23,516 | 1,290 | 1,290 | 2,022 | (10,231) | 69,897 | 8,246 | 61,652 |
| 2 | 8.0% | 12,436 | 371 | 2,654 | 9,411 | 11,659 | 27,981 | 1,554 | 1,554 | 2,292 | (7,728) | 89,328 | 10,538 | 78,791 |
| 3 | 12.0% | 22,448 | 580 | 4,811 | 17,057 | 14,965 | 33,671 | 1,871 | 1,871 | 2,648 | (2,742) | 111,776 | 13,186 | 98,590 |
| 4 | 16.0% | 35,458 | 791 | 7,627 | 27,040 | 18,837 | 37,674 | 2,216 | 2,216 | 2,745 | 6,516 | 135,045 | 15,931 | 119,114 |
| 5 | 20.0% | 51,635 | 956 | 11,149 | 39,530 | 23,236 | 41,308 | 2,582 | 2,582 | 2,741 | 19,035 | 158,281 | 18,672 | 139,609 |
| 6 | 23.0% | 68,125 | 1,120 | 14,741 | 52,264 | 26,658 | 44,429 | 2,962 | 2,962 | 2,795 | 31,363 | 181,977 | 21,467 | 160,510 |
| 7 | 25.0% | 83,399 | 1,288 | 18,064 | 64,046 | 30,024 | 46,703 | 3,336 | 3,336 | 2,755 | 43,449 | 205,328 | 24,222 | 181,107 |
| 8 | 27.0% | 99,299 | 1,453 | 21,526 | 76,320 | 33,100 | 47,811 | 3,678 | 3,678 | 2,603 | 56,856 | 227,395 | 26,825 | 200,570 |
| 9 | 29.0% | 114,816 | 1,609 | 24,906 | 88,301 | 35,633 | 47,510 | 3,959 | 3,959 | 2,335 | 70,841 | 247,191 | 29,160 | 218,031 |
| 10 | 29.0% | 118,745 | 1,750 | 25,739 | 91,257 | 36,852 | 47,089 | 4,095 | 4,095 | 2,174 | 75,004 | 265,617 | 31,334 | 234,283 |

Valuation: explicit owner-cash PV $128,419; period-10 terminal value $1,177,659 and PV $472,606; plus $33,457 excess assets gives $634,483 equity, or **$178.93/share**. With net borrowing set to zero: **$173.32/share**. Rate sensitivity: **$221.01 at 8.56%** and **$148.49 at 10.56%**. Holding P7 ratios through the terminal gives **$140.18/share**.

## O2 — Robotics Scale

Paid industrial robots, associated software and servicing become the dominant incremental source while autonomous mobility does not. The model retains manufacturing and working-capital intensity because no protected robotics economics have been demonstrated.

### Segment drivers

| P / end date | Auto volume | Auto ASP | Auto revenue | Energy GWh | $/kWh | Energy revenue | Services/robots | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2.036 | 42,597 | 86,724 | 62.6 | 233.23 | 14,595 | 21,718 | 123,037 |
| 2 / 2028-11-15 | 2.158 | 43,023 | 92,846 | 72.0 | 230.90 | 16,617 | 27,148 | 136,611 |
| 3 / 2029-11-15 | 2.266 | 43,453 | 98,464 | 82.0 | 228.59 | 18,754 | 36,650 | 153,867 |
| 4 / 2030-11-15 | 2.357 | 43,888 | 103,426 | 91.9 | 226.31 | 20,794 | 51,309 | 175,530 |
| 5 / 2031-11-15 | 2.451 | 44,327 | 108,639 | 101.1 | 226.31 | 22,873 | 69,268 | 200,780 |
| 6 / 2032-11-15 | 2.537 | 44,770 | 113,566 | 110.2 | 226.31 | 24,932 | 90,048 | 228,546 |
| 7 / 2033-11-15 | 2.613 | 45,218 | 118,142 | 119.0 | 226.31 | 26,927 | 109,859 | 254,928 |
| 8 / 2034-11-15 | 2.691 | 45,670 | 122,904 | 127.3 | 226.31 | 28,811 | 126,337 | 278,053 |
| 9 / 2035-11-15 | 2.772 | 46,127 | 127,857 | 133.7 | 226.31 | 30,252 | 138,971 | 297,080 |
| 10 / 2036-11-15 | 2.827 | 46,588 | 131,718 | 137.7 | 226.31 | 31,160 | 144,530 | 307,408 |

### Income, owner cash and operating balance sheet

| P | OM | OI | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | IC | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4.0% | 4,921 | 187 | 1,042 | 3,693 | 8,544 | 21,936 | 1,230 | 1,230 | 1,870 | (10,289) | 68,613 | 8,094 | 60,519 |
| 2 | 5.0% | 6,831 | 364 | 1,423 | 5,044 | 9,836 | 23,224 | 1,366 | 1,366 | 1,902 | (9,175) | 84,734 | 9,996 | 74,738 |
| 3 | 7.0% | 10,771 | 550 | 2,249 | 7,972 | 11,540 | 24,619 | 1,539 | 1,539 | 1,906 | (6,278) | 100,890 | 11,902 | 88,988 |
| 4 | 9.0% | 15,798 | 714 | 3,318 | 11,765 | 13,516 | 26,329 | 1,755 | 1,755 | 1,926 | (2,633) | 117,214 | 13,827 | 103,387 |
| 5 | 12.0% | 24,094 | 830 | 5,118 | 18,146 | 16,062 | 28,109 | 2,008 | 2,008 | 1,895 | 3,978 | 133,276 | 15,722 | 117,554 |
| 6 | 15.0% | 34,282 | 943 | 7,334 | 26,004 | 18,284 | 30,854 | 2,285 | 2,285 | 2,022 | 10,885 | 150,417 | 17,744 | 132,673 |
| 7 | 18.0% | 45,887 | 1,065 | 9,861 | 34,961 | 20,394 | 33,141 | 2,549 | 2,549 | 2,105 | 19,222 | 168,262 | 19,849 | 148,413 |
| 8 | 20.0% | 55,611 | 1,191 | 11,972 | 42,447 | 22,244 | 34,757 | 2,781 | 2,781 | 2,132 | 26,506 | 186,336 | 21,981 | 164,354 |
| 9 | 23.0% | 68,328 | 1,319 | 14,742 | 52,267 | 23,766 | 37,135 | 2,971 | 2,971 | 2,278 | 35,235 | 205,646 | 24,259 | 181,387 |
| 10 | 23.0% | 70,704 | 1,456 | 15,235 | 54,014 | 24,593 | 38,426 | 3,074 | 3,074 | 2,357 | 36,389 | 225,627 | 26,616 | 199,011 |

Valuation: explicit PV $38,186; terminal value $571,355 and PV $229,290; plus excess assets gives $300,933 equity, or **$84.87/share**. No-net-borrowing value: **$79.23/share**. Rate sensitivity: **$105.07 / $70.30**. P7-ratio sensitivity: **$61.15/share**.

## O3 — Industrial Expansion

Existing automotive, energy, charging, service and supervised-software businesses expand without Robotaxi or Optimus becoming the dominant profit pool.

### Segment drivers

| P / end date | Auto volume | Auto ASP | Auto revenue | Energy GWh | $/kWh | Energy revenue | Services/SI | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 2.019 | 42,226 | 85,250 | 62.6 | 231.17 | 14,466 | 20,108 | 119,825 |
| 2 / 2028-11-15 | 2.100 | 42,648 | 89,547 | 71.3 | 228.85 | 16,326 | 22,119 | 127,992 |
| 3 / 2029-11-15 | 2.184 | 43,075 | 94,060 | 79.9 | 226.57 | 18,102 | 24,110 | 136,273 |
| 4 / 2030-11-15 | 2.260 | 43,506 | 98,326 | 87.9 | 224.30 | 19,714 | 26,039 | 144,078 |
| 5 / 2031-11-15 | 2.339 | 43,941 | 102,785 | 95.8 | 224.30 | 21,488 | 27,862 | 152,134 |
| 6 / 2032-11-15 | 2.409 | 44,380 | 106,927 | 103.5 | 224.30 | 23,207 | 29,533 | 159,667 |
| 7 / 2033-11-15 | 2.482 | 44,824 | 111,236 | 110.7 | 224.30 | 24,831 | 31,010 | 167,077 |
| 8 / 2034-11-15 | 2.556 | 45,272 | 115,719 | 117.3 | 224.30 | 26,321 | 32,250 | 174,290 |
| 9 / 2035-11-15 | 2.633 | 45,725 | 120,382 | 123.2 | 224.30 | 27,637 | 33,379 | 181,399 |
| 10 / 2036-11-15 | 2.699 | 45,954 | 124,009 | 126.9 | 224.30 | 28,466 | 34,380 | 186,856 |

### Income, owner cash and operating balance sheet

| P | OM | OI | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | IC | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.5% | 4,194 | 187 | 882 | 3,126 | 8,319 | 20,337 | 599 | 599 | 1,559 | (8,531) | 65,977 | 7,783 | 58,194 |
| 2 | 5.0% | 6,400 | 350 | 1,331 | 4,719 | 8,959 | 19,199 | 640 | 640 | 1,359 | (5,442) | 77,496 | 9,142 | 68,354 |
| 3 | 6.0% | 8,176 | 503 | 1,688 | 5,985 | 9,539 | 19,078 | 681 | 681 | 1,286 | (3,630) | 88,398 | 10,428 | 77,970 |
| 4 | 7.0% | 10,085 | 626 | 2,081 | 7,379 | 10,085 | 18,730 | 720 | 720 | 1,190 | (1,517) | 98,484 | 11,618 | 86,866 |
| 5 | 8.0% | 12,171 | 697 | 2,524 | 8,949 | 10,649 | 18,256 | 761 | 761 | 1,077 | 898 | 107,612 | 12,694 | 94,917 |
| 6 | 9.0% | 14,370 | 762 | 2,994 | 10,615 | 11,177 | 17,563 | 798 | 798 | 942 | 3,573 | 115,595 | 13,636 | 101,959 |
| 7 | 10.0% | 16,708 | 818 | 3,496 | 12,394 | 11,695 | 17,543 | 835 | 835 | 887 | 5,762 | 123,113 | 14,523 | 108,590 |
| 8 | 10.5% | 18,300 | 871 | 3,834 | 13,595 | 12,200 | 17,429 | 871 | 871 | 822 | 7,445 | 130,085 | 15,346 | 114,739 |
| 9 | 11.5% | 20,861 | 921 | 4,387 | 15,553 | 12,698 | 17,233 | 907 | 907 | 749 | 9,953 | 136,434 | 16,095 | 120,339 |
| 10 | 11.5% | 21,488 | 966 | 4,515 | 16,008 | 13,080 | 17,191 | 934 | 934 | 705 | 10,734 | 142,413 | 16,800 | 125,613 |

Valuation: explicit PV $1,812; terminal value $168,532 and PV $67,634; equity $102,903, or **$29.02/share**. No-net-borrowing value: **$26.98/share**. Rate sensitivity: **$34.93 / $24.77**. P7-ratio sensitivity: **$21.33/share**.

## O4 — Energy Pivot

Automotive contracts while storage, grid products and related services become the principal positive mechanism.

### Segment drivers

| P / end date | Auto volume | Auto ASP | Auto revenue | Energy GWh | $/kWh | Energy revenue | Services/SI | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 1.849 | 42,223 | 78,063 | 67.4 | 231.27 | 15,580 | 19,304 | 112,947 |
| 2 / 2028-11-15 | 1.738 | 42,645 | 74,113 | 84.2 | 228.96 | 19,281 | 20,076 | 113,469 |
| 3 / 2029-11-15 | 1.651 | 43,072 | 71,111 | 102.7 | 226.67 | 23,287 | 20,879 | 115,277 |
| 4 / 2030-11-15 | 1.585 | 43,503 | 68,949 | 123.3 | 224.40 | 27,665 | 21,505 | 118,120 |
| 5 / 2031-11-15 | 1.537 | 43,938 | 67,550 | 145.5 | 224.40 | 32,645 | 22,150 | 122,345 |
| 6 / 2032-11-15 | 1.507 | 44,377 | 66,861 | 167.3 | 224.40 | 37,541 | 22,815 | 127,217 |
| 7 / 2033-11-15 | 1.492 | 44,821 | 66,854 | 187.4 | 224.40 | 42,046 | 23,499 | 132,400 |
| 8 / 2034-11-15 | 1.492 | 45,269 | 67,523 | 204.2 | 224.40 | 45,831 | 24,204 | 137,557 |
| 9 / 2035-11-15 | 1.507 | 45,722 | 68,880 | 216.5 | 224.40 | 48,580 | 24,930 | 142,390 |
| 10 / 2036-11-15 | 1.522 | 46,179 | 70,264 | 223.0 | 224.40 | 50,038 | 25,678 | 145,980 |

### Income, owner cash and operating balance sheet

| P | OM | OI | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | IC | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.0% | 2,259 | 187 | 477 | 1,596 | 7,838 | 19,236 | 1,129 | 565 | 1,545 | (9,953) | 65,854 | 7,769 | 58,085 |
| 2 | 3.0% | 3,404 | 350 | 703 | 2,352 | 7,943 | 17,020 | 1,135 | 567 | 1,272 | (7,156) | 76,633 | 9,040 | 67,593 |
| 3 | 4.0% | 4,611 | 497 | 946 | 3,168 | 8,069 | 16,139 | 1,153 | 576 | 1,156 | (5,475) | 86,432 | 10,196 | 76,236 |
| 4 | 5.0% | 5,906 | 612 | 1,218 | 4,077 | 8,268 | 15,356 | 1,181 | 591 | 1,045 | (3,737) | 95,291 | 11,241 | 84,050 |
| 5 | 6.0% | 7,341 | 674 | 1,533 | 5,133 | 8,564 | 14,681 | 1,223 | 612 | 938 | (1,881) | 103,243 | 12,179 | 91,064 |
| 6 | 7.0% | 8,905 | 731 | 1,880 | 6,294 | 8,905 | 13,994 | 1,272 | 636 | 825 | 123 | 110,240 | 13,005 | 97,236 |
| 7 | 8.0% | 10,592 | 780 | 2,257 | 7,555 | 9,268 | 13,240 | 1,324 | 662 | 703 | 2,300 | 116,198 | 13,707 | 102,491 |
| 8 | 9.0% | 12,380 | 822 | 2,658 | 8,899 | 9,629 | 13,068 | 1,376 | 688 | 649 | 4,046 | 121,701 | 14,357 | 107,344 |
| 9 | 10.0% | 14,239 | 861 | 3,077 | 10,301 | 9,967 | 12,815 | 1,424 | 712 | 588 | 5,905 | 126,684 | 14,944 | 111,740 |
| 10 | 10.0% | 14,598 | 897 | 3,151 | 10,550 | 10,219 | 12,408 | 1,460 | 730 | 517 | 6,687 | 131,064 | 15,461 | 115,603 |

Valuation: explicit PV negative $14,481; terminal value $104,998 and PV $42,137; equity $61,113, or **$17.23/share**. No-net-borrowing value: **$15.60/share**. Rate sensitivity: **$20.79 / $14.71**. P7-ratio sensitivity: **$9.81/share**.

## O5 — Capital Impairment

Automotive declines, new products do not earn their capital cost, and Tesla cuts spending gradually while remaining solvent.

### Segment drivers

| P / end date | Auto volume | Auto ASP | Auto revenue | Energy GWh | $/kWh | Energy revenue | Services/SI | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 1.781 | 41,495 | 73,894 | 57.8 | 228.99 | 13,233 | 18,499 | 105,626 |
| 2 / 2028-11-15 | 1.638 | 40,665 | 66,623 | 60.7 | 226.70 | 13,756 | 18,499 | 98,877 |
| 3 / 2029-11-15 | 1.540 | 40,259 | 61,999 | 63.1 | 224.44 | 14,163 | 18,684 | 94,846 |
| 4 / 2030-11-15 | 1.463 | 40,259 | 58,899 | 65.0 | 224.44 | 14,588 | 18,870 | 92,358 |
| 5 / 2031-11-15 | 1.404 | 40,259 | 56,543 | 66.9 | 224.44 | 15,026 | 19,248 | 90,817 |
| 6 / 2032-11-15 | 1.362 | 40,259 | 54,847 | 68.3 | 224.44 | 15,326 | 19,633 | 89,806 |
| 7 / 2033-11-15 | 1.335 | 40,259 | 53,750 | 69.7 | 224.44 | 15,633 | 20,025 | 89,408 |
| 8 / 2034-11-15 | 1.322 | 40,259 | 53,213 | 71.0 | 224.44 | 15,945 | 20,426 | 89,584 |
| 9 / 2035-11-15 | 1.322 | 40,259 | 53,213 | 72.5 | 224.44 | 16,264 | 20,834 | 90,311 |
| 10 / 2036-11-15 | 1.335 | 40,259 | 53,745 | 73.9 | 224.44 | 16,590 | 21,251 | 91,585 |

### Income, owner cash and operating balance sheet

| P | OM | OI | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | IC | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.0%) | (1,056) | 187 | — | (1,243) | 7,325 | 17,154 | 528 | 528 | 1,284 | (10,844) | 63,646 | 7,508 | 56,138 |
| 2 | (1.0%) | (989) | 338 | — | (1,327) | 7,416 | 13,843 | 494 | 494 | 875 | (7,868) | 71,062 | 8,383 | 62,679 |
| 3 | (0.5%) | (474) | 461 | — | (935) | 7,588 | 12,330 | 474 | 474 | 671 | (5,955) | 76,753 | 9,054 | 67,699 |
| 4 | 0.0% | — | 543 | — | (543) | 7,389 | 11,083 | 462 | 462 | 545 | (4,616) | 81,371 | 9,599 | 71,772 |
| 5 | 0.5% | 454 | 576 | — | (122) | 7,265 | 9,990 | 454 | 454 | 429 | (3,326) | 85,003 | 10,028 | 74,976 |
| 6 | 1.0% | 898 | 602 | 59 | 237 | 7,184 | 8,981 | 449 | 449 | 318 | (2,139) | 87,698 | 10,345 | 77,352 |
| 7 | 1.5% | 1,341 | 621 | 144 | 576 | 7,153 | 8,494 | 447 | 447 | 264 | (1,395) | 89,933 | 10,609 | 79,324 |
| 8 | 2.0% | 1,792 | 637 | 231 | 924 | 6,719 | 8,063 | 448 | 448 | 264 | (1,051) | 92,172 | 10,873 | 81,299 |
| 9 | 2.5% | 2,258 | 652 | 321 | 1,284 | 6,322 | 7,676 | 452 | 226 | 240 | (508) | 94,204 | 11,113 | 83,091 |
| 10 | 2.5% | 2,290 | 667 | 325 | 1,298 | 6,411 | 7,327 | 458 | 229 | 189 | (115) | 95,807 | 11,302 | 84,505 |

Valuation: explicit PV negative $29,041; terminal value negative $1,361 and PV negative $546; excess assets leave $3,870 equity, or **$1.09/share**. No-net-borrowing value: **$0.36/share**. Rate sensitivity is **$0.85 at 8.56%** and **$1.32 at 10.56%**; the unusual direction occurs because near-term and terminal owner cash are negative. Holding P7 ratios gives an unfloored negative $0.70/share, reported as **$0**.

## O6 — Funding Failure

This outcome is valued as a restructuring path rather than as a ten-year going concern. No new borrowing is available. Owners fund the pre-event shortfalls, default occurs at the end of P3, and common recovery is zero.

| P / end date | Revenue | OM | OI | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 100,000 | (3.0%) | (3,000) | 187 | — | (3,187) | 7,000 | 20,000 | 1,000 | 2,500 | — | (19,687) |
| 2 / 2028-11-15 | 85,000 | (7.0%) | (5,950) | 280 | — | (6,230) | 6,500 | 15,000 | 500 | 2,000 | — | (17,230) |
| 3 / 2029-11-15 | 65,000 | (12.0%) | (7,800) | 342 | — | (8,142) | 5,500 | 9,000 | (1,000) | 1,000 | — | (11,642) |

Pre-event owner-cash PV is negative $41,176. Adding $33,457 excess assets gives an unfloored negative equity value of $7,719, or **negative $2.18/share**. The common-equity floor therefore binds and the reported value is **$0**. The unfloored rate sensitivities are negative $2.37 and negative $1.99; both remain **$0 after the floor**. Net borrowing is already zero.

## Terminal economics

Terminal value is calculated from P10 owner cash as:

\[
TV_{10}=\frac{OCF_{10}(1+g)}{r-g}
\]

Terminal reinvestment rate is `net investment / NOPAT`; cash-flow RONIC is `g / reinvestment rate`. Balance-sheet RONIC is the P9–P10 incremental NOPAT divided by incremental invested capital.

| ID | P10 revenue growth | Revenue | OM | D&A | Capex | WC | Other | Net investment | Reinvestment rate | Cash RONIC | Balance-sheet RONIC | `g` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.42% | 409,467 | 29.0% | 36,852 | 47,089 | 4,095 | 4,095 | 18,426 | 19.89% | **15.08%** | **16.63%** | 3.0% |
| O2 | 3.48% | 307,408 | 23.0% | 24,593 | 38,426 | 3,074 | 3,074 | 19,981 | 36.23% | 8.28% | 9.27% | 3.0% |
| O3 | 3.01% | 186,856 | 11.5% | 13,080 | 17,191 | 934 | 934 | 5,979 | 35.67% | 8.41% | 8.19% | 3.0% |
| O4 | 2.52% | 145,980 | 10.0% | 10,219 | 12,408 | 1,460 | 730 | 4,379 | 38.96% | 7.70% | 6.31% | 3.0% |
| O5 | 1.41% | 91,585 | 2.5% | 6,411 | 7,327 | 458 | 229 | 1,603 | 87.50% | 1.14% | 1.59% | 1.0% |

Only O1 carries a return above `r` beyond P10. Its justification is the research-stage **Proprietary fleet and subscriber data** moat assigned to Automotive. The present barrier is Tesla’s proprietary feedback from more than 10.2 million cumulative vehicles and 1.74 million FSD subscriptions. O1 is specifically the outcome in which that prospective advantage converts into independently verified autonomous performance and remains active after P10. It ends if rival fleets, synthetic data or alternative sensors match the evidence, or privacy, regulation or safety failures block its use. [M4, operating and FSD slides]

No terminal excess return is assigned to Supercharger coverage, prepaid software or current energy contracts: those research-stage moats are time-boxed to network parity, vehicle/contract life or contract completion.

## Material justifications and limitations

- **Period-1 revenue:** O1 is 13.6% above the normalized Q3 run rate because its mechanism begins with 8% delivery growth, 20% energy-volume growth and 35% services/software growth. O6 is 11.9% below the run rate because operating and financing deterioration starts immediately. Other outcomes are within 10%.

- **Period-1 capex:** O1 and O2 are 24.2% and 15.9% above the Q3 annualized run rate because company-owned autonomous assets, compute and robot manufacturing are central to those outcomes. Tesla’s stated 2026 uses include SI compute, data centers, manufacturing/R&D lines and company-operated SI-enabled assets. [M3, MD&A]

- **Period-1 D&A:** O1–O3 are 20.9%, 15.3% and 12.3% above the Q3 run rate because accelerated 2026–2027 capital formation enters service. The estimate is uncertain because Tesla does not disclose commissioning dates for each facility.

- **Margins:** Every outcome differs materially from the normalized 0.95% Q3 operating margin. Q3 included elevated SI and product R&D, and the outcome definitions determine whether those investments convert into revenue or remain impaired. O1’s 29% terminal operating margin is not inferred from Tesla’s history; it is conditional on autonomous services becoming the dominant mechanism. O2’s 23% is likewise conditional on paid robot scale.

- **Taxes:** Normalized 20%–23% rates replace Q3’s 16%, which was influenced by jurisdictional mix, credits and prior valuation-allowance changes. No loss tax benefit is recognized until an outcome produces positive pretax income. [M3, Note 10]

- **Financing:** The current facilities provide $30 billion of unused commitments, but the term facility’s undrawn commitment declines after 12–18 months and existing China debt matures in 2026–2027. O1–O5 therefore refinance sustainably rather than assuming today’s facilities last indefinitely. O6 reflects the contractual default/acceleration branch. [M3, Note 8; M5]

- **Owner funding:** Negative owner cash is treated as a cash outflow discounted at `r`, with no change in the share count. Excess assets are added once and are therefore not also reserved to cover shortfalls.

- **Segment limitation:** Tesla does not disclose operating income or invested capital by reportable segment. Services/SI is shown separately as a driver but remains inside Tesla’s Automotive & Services and Other reportable segment.

- **Autonomy and robotics limitation:** Tesla has not disclosed representative paid-ride unit economics, robot customer pricing, external robot orders, useful life or warranty costs. O1 and O2 therefore remain explicit conditional judgments rather than extrapolations of reported revenue.

- **Period-1 cash limitation:** Actual October 1–November 15 cash generation was unavailable. The negative $817 adjustment is a filing-based estimate and could materially move excess assets dollar-for-dollar.

## Source register

All sources were accessed or rechecked on **November 15, 2026, 01:45–02:33 CST**.

- **M1 — U.S. Department of the Treasury,** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Locator: table header “10 Yr,” November 13, 2026 row; methodology description below the table.
- **M2 — Aswath Damodaran, NYU Stern,** [Damodaran Online Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Locator: “Equity Risk Premiums,” “Implied ERP on November 1, 2026,” first figure labeled “Trailing 12 month, with adjusted payout.”
- **M3 — Tesla, Inc.,** [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), filed October 22, 2026. Locators: cover page; pp. 4–5 balance sheet and operations; Notes 2, 4, 5, 8, 10, 13 and 17; MD&A pp. 33–39, especially “Liquidity and Capital Resources.”
- **M4 — Tesla, Inc.,** [Q3 2026 Quarterly Update](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm). Locators: slides 3–9, including deliveries, deployments, capacity, FSD subscriptions, Robotaxi and outlook.
- **M5 — Tesla, Inc.,** [September 29, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026063820/tsla-20260929.htm). Locators: Item 1.01, “Use of Proceeds and Pricing,” “Covenants and Events of Default”; Item 2.03.
- **M6 — Tesla, Inc.,** [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm). Locators: financial statements; Notes 2–7, 9, 12, 13, 15 and 18; MD&A.
- **M7 — Federal Reserve,** [Statement on Longer-Run Goals and Monetary Policy Strategy](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm), reaffirmed January 27, 2026. Locator: paragraph specifying the 2% longer-run PCE inflation objective.
- **M8 — Congressional Budget Office,** [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/61882), February 11, 2026. Locator: “Output Growth and the Labor Market,” real potential GDP growth averaging 1.8% in 2031–2036.
- **M9 — Tesla, Inc.,** [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm). Locators: security ownership; 2025 CEO Performance Award, operational milestones and unearned shares.

The probabilities sum to exactly 1.00 without rescaling. The probability-weighted scenario value is **$73.55/share**; it is a scenario value, not a statistical expectation.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Autonomous Network | 30% | **$178.93** |
| O2 | Robotics Scale | 8% | **$84.87** |
| O3 | Industrial Expansion | 37% | **$29.02** |
| O4 | Energy Pivot | 13% | **$17.23** |
| O5 | Capital Impairment | 10% | **$1.09** |
| O6 | Funding Failure | 2% | **$0.00** |