# CoreWeave, Inc. (Nasdaq: CRWV) — review stage

The corrected model passes the final review without another change. Independent recomputation produces O1 at $185.5813163, O2 at $29.9365636, and O3–O5 at the $0 common-equity floor. The exact probability-weighted value is $34.3636221, or **$34.36 per share**.

No arithmetic, transcription, formula, partition, change-log, or JSON defect required a review-stage ledger entry.

Dollar amounts below are USD millions except per-share values, ratios, GW, and the `$m/MW` revenue driver. Sourced facts are **S**, derived amounts **D**, and judgments **J**.

## Review constants

- Valuation date: **November 10, 2026**.
- Security: CoreWeave, Inc. Class A common stock, Nasdaq ticker **CRWV**.
- Equity hurdle: `r = 0.0498 Treasury + 0.0441 ERP = 0.0939`, or **9.39%**.
- Diluted shares: **616.370916 million**.
- Excess assets: **$2.184 billion**.
- Invested capital: **$48.714 billion**.
- Debt share: `L = 46,873 / 48,714 = 96.220799%`.
- Owner cash: `net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.
- All receipts occur at period end. P1 ends November 10, 2027; P10 ends November 10, 2036.

The independent review calculation, including the decimal smoke test, annual statements, terminal calculations, prior-finding effects, probability total, and JSON checks, is in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261110T211344Z-0b6b/workings/06-review-recompute.ps1).

## Applied-finding verification

| Finding | Evidence reopened and calculation result | Review conclusion |
|---|---|---|
| R1 | SEC accession 0001769628-26-000461 was accepted at 4:05:53 p.m. ET on November 10. Its September statements support the $46.873b debt, $2.184b excess assets, 9M26 results, and September operating balances. Recomputed effects: O1 −$14.521682; O2 −$14.912587; O3/O4/O5 unfloored −$23.778047/−$26.511836/−$4.296196; weighted −$6.357686. ([SEC EDGAR directory, timestamp](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/); [Exhibit 99.1, Consolidated Statements of Operations, Balance Sheets and Cash Flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).) | Confirmed; the source supports the correction and the effects reproduce. |
| R2 | Treasury’s November 10 row reports the nominal ten-year par yield at 4.98%; Damodaran reports a November 1 trailing-twelve-month adjusted-payout ERP of 4.41%. Exact decimal addition gives 9.39%. Recomputed effects: O1 −$3.148783; O2 −$0.665141; weighted −$0.633720. ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).) | Confirmed; the rate and effects reproduce. |
| R3 | The cash-flow statement reports $960m of 9M26 JV/VIE investment and $173m of strategic investment, versus the model’s original 0.5%-of-revenue assumption. The 8%, 6%, 4%, 2%, 1%, then 0.5% fade remains a labeled modeling judgment. Recomputed effects: O1 −$4.962103; O2 −$4.475481; O3 unfloored −$8.855911; weighted −$1.992584. ([SEC Exhibit 99.1, Cash Flows, investing activities](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).) | Confirmed. The source supports rejecting 0.5% as a near-term starting assumption; the exact fade remains uncertain but supportable as the disclosed estimate. |
| R4 | Carrying the remaining NOL into terminal taxes increases O4’s original-path unfloored value by exactly **$0.190352 per share**. The September-start O4 path has negative terminal pretax income, so final reported value remains $0. | Confirmed calculation correction. |
| R5 | Including the P2 owner shortfall before O5’s P2-end default reduces original-path unfloored value by exactly **$9.762968 per share**. Reported common value remains $0. | Confirmed calculation correction. |
| R6 | Q3 cash flows show $9.441b of cash capex, $445m of JV/strategic investment, $7.957b of net debt issuance, and a $500m decline in cash including restricted cash. Contrary evidence includes $3.661b quarterly revenue, positive operating income, $132.5b backlog, and more than 1.7 GW active power. The O2 29%→27%, O3 33%→34%, O5 10%→11% judgment changes weighted value by exactly **−$0.598731**. ([SEC Exhibit 99.1, Financial Highlights and Cash Flows](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).) | Confirmed; the probability change follows sourced adverse and contrary evidence and remains a disclosed subjective judgment. |
| C8 | Management said more than $3b of signed prepayments relate to paid-off existing infrastructure; prior-generation GPU prices rose 30%–50% quarter over quarter; some multi-year commitments extend beyond depreciable lives. Management also said the prospective $4b/$10b renewal ARR is outside backlog and therefore not yet contracted. The O4 14%→13%, O2 27%→28% transfer changes weighted value by exactly **+$0.299366**. ([CoreWeave Q3 call transcript, prepared remarks lines 134–145 and Amit Daryanani Q&A lines 413–429](https://stockanalysis.com/stocks/crwv/transcripts/730325-q3-2026/); [CoreWeave IR, Q3 results and public-call notice](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx).) | Partly confirmed and properly limited to one percentage point; no operating schedule or fair value was changed. |

Sources were reopened November 10, 2026, at approximately 11:16 p.m. CT. The Q3 transcript is a third-party transcription of management’s public call; its relevant passages were consistent across two transcript providers and with the official call announcement.

## Baseline recheck

TTM equals FY2025 plus 9M26 minus 9M25.

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,131 | 8,314 | 3,559 | **9,886** |
| Net income attributable to common, basic | (1,196) | (2,075) | (744) | **(2,527)** |
| D&A | 2,454 | 4,429 | 1,633 | **5,250** |
| Cash capex | 10,309 | 23,558 | 6,249 | **27,618** |
| Working-capital investment; negative is a source | (894) | (1,918) | 34 | **(2,846)** |
| SBC expense | 630 | 478 | 473 | **635** |
| Net borrowing | 8,430 | 19,485 | 4,538 | **23,377** |

The TTM owner-cash bridge before unavailable FY2025 comparable other reinvestment is:

`−2,527 + 5,250 − 27,618 − (−2,846) + 23,377 = 1,328`.

FY2025 inputs were rechecked against CoreWeave’s [2025 Form 10-K, Statements of Operations and Cash Flows, pp. 85 and 89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm). Nine-month inputs were rechecked against the [Q3 Exhibit 99.1 statements](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

The September opening balance independently recomputes to:

- Debt: `9,183 + 1,389 + 32,417 + 3,884 = 46,873`.
- Excess assets: `4,122 cash + 62 securities − 2,000 minimum operating cash = 2,184`.
- Invested capital: `4,025 equity + 46,873 debt − 2,184 excess assets = 48,714`.
- Operating NWC: `4,280 + 937 − 2,928 − 5,641 − 2,269 − 7,733 = −13,354`.
- Other net operating assets: `48,714 − 56,778 − (−13,354) = 5,290`.

## Changed annual schedules

These are the schedules affected by the refute-stage September opening balance, hurdle-rate, reinvestment, terminal-tax, or default-timing corrections. `GW` is period-end active capacity; `$m/MW` is the annual infrastructure-revenue driver; PV is the discounted owner receipt.

### O1 — Platform compounding

| P | End | GW | $m/MW | Platform | Revenue | EBIT margin | Net income | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash | PV | End debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.5 | 10.1 | 4.0% | 22,093.8 | 3.0% | (3,776.7) | 7,732.8 | 35,350.0 | (5,523.4) | 1,767.5 | 22,959.5 | (4,678.5) | (4,276.9) | 69,832.5 |
| 2 | 2028-11-10 | 3.5 | 10.2 | 7.0% | 32,903.2 | 9.0% | (3,303.5) | 11,187.1 | 37,838.7 | (3,290.3) | 1,974.2 | 24,378.0 | (4,261.0) | (3,560.9) | 94,210.5 |
| 3 | 2029-11-10 | 4.8 | 10.3 | 10.0% | 47,494.4 | 15.0% | (887.6) | 15,198.2 | 37,045.7 | (1,424.8) | 1,899.8 | 21,478.8 | (1,731.2) | (1,322.6) | 115,689.3 |
| 4 | 2030-11-10 | 6.2 | 10.4 | 13.0% | 65,431.0 | 21.0% | 4,749.9 | 19,629.3 | 37,950.0 | 0.0 | 1,308.6 | 18,887.5 | 4,008.0 | 2,799.1 | 134,576.8 |
| 5 | 2031-11-10 | 7.4 | 10.4 | 16.0% | 84,190.5 | 26.0% | 9,653.5 | 23,573.3 | 37,043.8 | 841.9 | 841.9 | 14,581.6 | 9,080.8 | 5,797.4 | 149,158.3 |
| 6 | 2032-11-10 | 8.2 | 10.5 | 18.0% | 99,402.4 | 28.0% | 13,965.8 | 26,838.7 | 33,796.8 | 1,491.0 | 497.0 | 8,608.1 | 13,627.7 | 7,953.5 | 157,766.4 |
| 7 | 2033-11-10 | 8.8 | 10.5 | 20.0% | 111,562.5 | 27.0% | 15,905.0 | 29,006.3 | 30,121.9 | 1,673.4 | 557.8 | 3,220.4 | 15,778.5 | 8,418.3 | 160,986.8 |
| 8 | 2034-11-10 | 9.3 | 10.5 | 22.0% | 121,826.9 | 24.0% | 15,076.0 | 30,456.7 | 28,020.2 | 1,218.3 | 609.1 | (586.1) | 15,099.0 | 7,364.2 | 160,400.7 |
| 9 | 2035-11-10 | 9.7 | 10.5 | 24.0% | 130,904.6 | 23.0% | 15,772.7 | 31,417.1 | 28,799.0 | 1,309.0 | 654.5 | (629.8) | 15,797.4 | 7,043.5 | 159,770.9 |
| 10 | 2036-11-10 | 9.6 | 10.5 | 25.0% | 134,750.0 | 22.0% | 15,445.2 | 30,992.5 | 28,971.3 | 1,347.5 | 673.8 | 0.0 | 15,445.2 | 6,295.3 | 159,770.9 |

### O2 — Contracted utility

| P | End | GW | $m/MW | Platform | Revenue | EBIT margin | Net income | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash | PV | End debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.4 | 9.8 | 4.0% | 20,927.1 | 1.0% | (4,452.9) | 7,533.7 | 31,390.6 | (5,231.8) | 1,674.2 | 19,532.1 | (5,220.1) | (4,772.0) | 66,405.1 |
| 2 | 2028-11-10 | 3.3 | 9.7 | 5.0% | 29,100.0 | 7.0% | (4,230.5) | 10,185.0 | 30,555.0 | (2,328.0) | 1,746.0 | 19,040.2 | (4,978.3) | (4,160.3) | 85,445.3 |
| 3 | 2029-11-10 | 4.3 | 9.6 | 6.0% | 38,808.5 | 13.0% | (2,605.8) | 13,194.9 | 27,166.0 | (776.2) | 1,552.3 | 14,189.9 | (3,163.2) | (2,416.5) | 99,635.2 |
| 4 | 2030-11-10 | 5.3 | 9.4 | 7.0% | 48,516.1 | 18.0% | 714.8 | 16,010.3 | 25,228.4 | 0.0 | 970.3 | 9,803.3 | 329.8 | 230.3 | 109,438.5 |
| 5 | 2031-11-10 | 6.2 | 9.2 | 8.0% | 57,500.0 | 22.0% | 4,166.7 | 18,400.0 | 24,150.0 | 287.5 | 575.0 | 6,362.6 | 3,916.8 | 2,500.6 | 115,801.1 |
| 6 | 2032-11-10 | 7.0 | 9.0 | 9.0% | 65,274.7 | 22.0% | 4,844.6 | 20,235.2 | 22,846.2 | 652.7 | 326.4 | 3,454.4 | 4,708.9 | 2,748.2 | 119,255.6 |
| 7 | 2033-11-10 | 7.6 | 8.8 | 10.0% | 71,377.8 | 18.0% | 3,694.7 | 22,127.1 | 22,840.9 | 713.8 | 356.9 | 1,717.0 | 3,627.2 | 1,935.2 | 120,972.6 |
| 8 | 2034-11-10 | 8.0 | 8.7 | 11.0% | 76,247.2 | 17.0% | 3,926.1 | 23,636.6 | 22,111.7 | 762.5 | 381.2 | (366.8) | 3,940.5 | 1,921.9 | 120,605.8 |
| 9 | 2035-11-10 | 8.3 | 8.6 | 11.5% | 78,954.8 | 16.0% | 3,690.9 | 23,686.4 | 22,107.3 | 789.5 | 394.8 | (379.9) | 3,705.8 | 1,652.3 | 120,225.9 |
| 10 | 2036-11-10 | 8.4 | 8.5 | 12.0% | 80,411.9 | 15.0% | 3,270.3 | 24,123.6 | 22,113.3 | 804.1 | 402.1 | (773.7) | 3,300.7 | 1,345.3 | 119,452.2 |

### O3 — Capital treadmill

| P | End | GW | $m/MW | Platform | Revenue | EBIT margin | Net income | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash | PV | End debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.6 | 9.6 | 4.0% | 21,500.0 | 0.0% | (4,902.3) | 7,740.0 | 38,700.0 | (4,300.0) | 1,720.0 | 27,307.5 | (5,974.8) | (5,462.0) | 74,180.5 |
| 2 | 2028-11-10 | 3.8 | 9.5 | 5.0% | 32,000.0 | 6.0% | (5,818.0) | 11,520.0 | 48,000.0 | (1,600.0) | 1,920.0 | 35,409.3 | (7,208.8) | (6,024.3) | 109,589.7 |
| 3 | 2029-11-10 | 5.2 | 9.3 | 6.0% | 44,521.3 | 12.0% | (5,787.7) | 16,472.9 | 48,973.4 | 0.0 | 1,780.9 | 32,985.8 | (7,083.2) | (5,411.3) | 142,575.5 |
| 4 | 2030-11-10 | 6.8 | 9.0 | 7.0% | 58,064.5 | 18.0% | (3,673.7) | 21,483.9 | 49,354.8 | 580.6 | 1,161.3 | 28,493.8 | (4,792.8) | (3,347.2) | 171,069.3 |
| 5 | 2031-11-10 | 8.2 | 8.7 | 8.0% | 70,923.9 | 18.0% | (4,194.5) | 26,241.8 | 46,100.5 | 709.2 | 709.2 | 20,473.1 | (4,998.6) | (3,191.3) | 191,542.4 |
| 6 | 2032-11-10 | 9.5 | 8.4 | 9.0% | 81,692.3 | 20.0% | (2,196.1) | 30,226.2 | 44,930.8 | 816.9 | 408.5 | 15,328.0 | (2,798.2) | (1,633.1) | 206,870.3 |
| 7 | 2033-11-10 | 10.6 | 8.1 | 10.0% | 90,450.0 | 20.0% | (1,432.8) | 33,466.5 | 45,225.0 | 904.5 | 452.3 | 12,619.6 | (1,928.5) | (1,028.9) | 219,489.9 |
| 8 | 2034-11-10 | 11.5 | 7.9 | 11.0% | 98,084.3 | 19.0% | (2,098.9) | 35,310.3 | 46,099.6 | 980.8 | 490.4 | 11,797.2 | (2,562.3) | (1,249.7) | 231,287.1 |
| 9 | 2035-11-10 | 12.2 | 7.7 | 11.5% | 103,101.7 | 19.0% | (2,257.5) | 37,116.6 | 46,395.8 | 1,031.0 | 515.5 | 10,416.6 | (2,666.7) | (1,189.0) | 241,703.7 |
| 10 | 2036-11-10 | 12.6 | 7.5 | 12.0% | 105,639.2 | 19.0% | (2,738.3) | 36,973.7 | 45,424.9 | 1,056.4 | 528.2 | 9,656.5 | (3,117.5) | (1,270.7) | 251,360.1 |

### O4 — Recontracting squeeze

| P | End | GW | $m/MW | Platform | Revenue | EBIT margin | Net income | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash | PV | End debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.4 | 9.5 | 4.0% | 20,286.5 | 0.0% | (4,890.2) | 7,708.9 | 18,257.8 | (4,057.3) | 202.9 | 6,441.5 | (5,143.2) | (4,701.7) | 53,314.5 |
| 2 | 2028-11-10 | 3.2 | 9.5 | 5.0% | 28,000.0 | 4.0% | (5,024.6) | 11,200.0 | 15,400.0 | (1,400.0) | 280.0 | 2,963.6 | (5,141.0) | (4,296.3) | 56,278.1 |
| 3 | 2029-11-10 | 3.8 | 9.2 | 6.0% | 34,255.3 | 5.0% | (5,383.2) | 14,387.2 | 11,989.4 | 685.1 | 342.6 | (1,318.4) | (5,331.4) | (4,072.9) | 54,959.7 |
| 4 | 2030-11-10 | 3.4 | 8.5 | 7.0% | 32,903.2 | 0.0% | (7,473.8) | 14,806.5 | 4,935.5 | 2,632.3 | 658.1 | (6,331.9) | (7,225.1) | (5,045.8) | 48,627.8 |
| 5 | 2031-11-10 | 2.6 | 7.5 | 8.0% | 24,456.5 | 5.0% | (5,829.6) | 12,228.3 | 2,445.7 | 2,445.7 | 489.1 | (6,589.0) | (5,570.8) | (3,556.6) | 42,038.7 |
| 6 | 2032-11-10 | 2.5 | 7.0 | 8.0% | 19,402.2 | 3.0% | (5,497.4) | 9,701.1 | 1,940.2 | 1,164.1 | 388.0 | (5,974.1) | (5,262.7) | (3,071.5) | 36,064.7 |
| 7 | 2033-11-10 | 2.6 | 7.0 | 8.0% | 19,212.0 | −2.0% | (4,904.1) | 8,645.4 | 2,881.8 | 384.2 | 192.1 | (4,991.2) | (4,708.1) | (2,511.9) | 31,073.5 |
| 8 | 2034-11-10 | 2.6 | 7.0 | 8.0% | 19,592.4 | 12.0% | (1,262.9) | 7,837.0 | 4,898.1 | 195.9 | 195.9 | (2,450.8) | (1,166.7) | (569.0) | 28,622.7 |
| 9 | 2035-11-10 | 2.7 | 7.0 | 8.0% | 19,972.8 | 9.5% | (1,164.6) | 7,190.2 | 5,492.5 | 199.7 | 199.7 | (1,249.2) | (1,115.5) | (497.4) | 27,373.5 |
| 10 | 2036-11-10 | 2.7 | 7.0 | 8.0% | 20,239.1 | 8.5% | (1,219.4) | 6,476.5 | 6,071.7 | 202.4 | 202.4 | 0.0 | (1,219.4) | (497.0) | 27,373.5 |

### O5 — Balance-sheet break

| P | End | GW | $m/MW | Platform | Revenue | EBIT margin | Net income | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash | PV | End debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.2 | 8.5 | 4.0% | 17,265.6 | −9.0% | (7,351.3) | 6,906.3 | 6,906.3 | 863.3 | 345.3 | 1,162.9 | (7,397.0) | (6,762.0) | 48,035.9 |
| 2 | 2028-11-10 | 1.0 | 5.0 | 4.0% | 8,333.3 | −30.0% | (11,229.8) | 3,750.0 | 833.3 | 833.3 | 166.7 | 0.0 | (9,313.1) | (7,782.9) | 48,035.9 |

O5’s P2 owner shortfall is included before the qualifying P2-end default. P3–P10 receipts and common recovery are zero under the representative path.

## Terminal and valuation recomputation

| ID | Terminal revenue | NOPAT | D&A | Capex | WC | Other | Net investment | Reinvestment rate | RONIC | Terminal owner cash | Terminal value | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 136,097.5 | 23,054.9 | 31,302.4 | 31,716.2 | 1,361.0 | 680.5 | 2,455.3 | 10.65% | 9.39% | 15,580.7 | 185,705.7 | 75,691.8 |
| O2 | 80,814.0 | 9,334.0 | 24,244.2 | 23,615.4 | 808.1 | 404.1 | 583.4 | 6.25% | 8.00% | 3,333.4 | 37,495.9 | 15,283.0 |
| O3 | 106,167.4 | 15,532.3 | 37,158.6 | 45,273.8 | 1,061.7 | 530.8 | 9,707.7 | 62.50% | 0.80% | (3,879.2) | (43,635.0) | (17,785.2) |
| O4 | 20,239.1 | 1,324.7 | 6,476.5 | 6,071.7 | 202.4 | 202.4 | 0.0 | 0.00% | 0.00% | (1,219.4) | (12,986.4) | (5,293.1) |
| O5 | — | — | — | — | — | — | — | — | — | — | — | — |

| ID | Explicit PV | Terminal PV | Excess assets | Unfloored equity | Earlier value | Recomputed value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 36,511.1 | 75,691.8 | 2,184.0 | 114,386.9 | 185.5813163 | **185.5813163** | <0.0000001 |
| O2 | 985.1 | 15,283.0 | 2,184.0 | 18,452.0 | 29.9365636 | **29.9365636** | <0.0000001 |
| O3 | (29,807.3) | (17,785.2) | 2,184.0 | (45,408.5) | 0.0000000 | **0.0000000** | 0 |
| O4 | (28,820.1) | (5,293.1) | 2,184.0 | (31,929.2) | 0.0000000 | **0.0000000** | 0 |
| O5 | (14,544.9) | — | 2,184.0 | (12,360.9) | 0.0000000 | **0.0000000** | 0 |

Each modeled operating balance sheet reconciles with a maximum identity error of zero at full decimal precision. Discount factors were rebuilt through repeated decimal multiplication.

## Change-log, probability, partition, and JSON checks

All prior applied changes appear in their stage change logs:

- R1 lists O1–O5.
- R2 lists O1, O2, and grouped O3–O5.
- R3 lists O1–O3.
- R4 lists O4.
- R5 lists O5.
- R6 lists O2, O3, and O5.
- C8 lists O2 and O4.

Final probabilities total exactly:

`0.14 + 0.28 + 0.34 + 0.13 + 0.11 = 1.00`.

The partition remains mutually exclusive and exhaustive because it applies an ordered assignment:

1. O5 applies first upon a qualifying default, acceleration, coercive exchange, foreclosure, or restructuring.
2. Absent O5, O4 applies upon the impairment or sustained contraction trigger.
3. Absent O4/O5, O1 applies if its platform, diversification, owner-cash, and repayment tests pass.
4. Absent O1/O4/O5, O2 applies if its P8–P10 owner-cash and cumulative-borrowing tests pass.
5. O3 receives every residual future.

The representative schedules remain consistent with those assignments:

- O1 has 20% platform share and 37% top-two share at P7; P8–P10 owner-cash margins are 12.39%, 12.07%, and 11.46%, with cumulative net repayment of $1.216b.
- O2 fails O1’s platform test but has P8–P10 owner-cash margins of 5.17%, 4.69%, and 4.10%, with cumulative net repayment of $1.520b.
- O3 has negative P8–P10 owner-cash margins and $31.870b of cumulative net borrowing, so it remains the residual.
- O4 assumes a 12% P5 impairment, above its 10% trigger, and is tested before O1–O3.
- O5 has a qualifying P2-end default and is tested first.

The final JSON parses successfully; IDs are unique; probabilities and fair values are numeric; and every value matches the final table to the cent.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | **14%** | **$185.58** |
| O2 | Contracted utility | **28%** | **$29.94** |
| O3 | Capital treadmill | **34%** | **$0.00** |
| O4 | Recontracting squeeze | **13%** | **$0.00** |
| O5 | Balance-sheet break | **11%** | **$0.00** |

**Weighted fair value: $34.36 per share**

## Ledger

No review-stage error required correction, and no larger unsupported problem was identified. Accordingly, no V rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "Platform compounding",
    "description": "Managed inference, Forge, storage, networking and orchestration become a material platform, customer concentration falls, and P8-P10 owner-cash margins remain above the platform-path threshold with net repayment.",
    "probability": 0.14,
    "fair_value": 185.58
  },
  {
    "id": "O2",
    "name": "Contracted utility",
    "description": "Take-or-pay contracts, prepayments, scarce powered sites, asset-level financing and fleet recontracting let infrastructure cohorts amortize and generate modest self-funded owner cash while software remains ancillary.",
    "probability": 0.28,
    "fair_value": 29.94
  },
  {
    "id": "O3",
    "name": "Capital treadmill",
    "description": "Backlog converts and revenue can remain strong, but capex, refresh, leases, interest and deployment costs continue to require debt or equity and common value remains below zero before the floor.",
    "probability": 0.34,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Recontracting squeeze",
    "description": "Customer insourcing, custom silicon, nonrenewals or pricing normalization impair fleet economics, forcing contraction without a qualifying formal restructuring and leaving common value below zero before the floor.",
    "probability": 0.13,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Balance-sheet break",
    "description": "A delivery, customer, funding, covenant or refinancing failure causes a qualifying acceleration, distressed exchange, foreclosure, restructuring or liquidation that leaves no recovery for current common equity.",
    "probability": 0.11,
    "fair_value": 0.00
  }
]
```