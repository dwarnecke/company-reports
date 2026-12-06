# Adient plc · Review

**Final probability-weighted fair value is $27.56 per NYSE ordinary share as of November 30, 2026.** The five outcome values reproduce to the cent. Compare’s $27.57 used unrounded inputs. Weighting the published outcome values gives $27.564, which rounds to $27.56 under the Review requirement. This is the only correction.

## Recompute and source checks

I reran the original Model drivers with each Refute and Compare change applied in order. The rebuild reproduced Refute’s A–D values of **$36.48, $58.87, $8.55 and $24.61**, then reproduced the Compare values shown below. I checked interest on opening debt, owner cash flow, all 40 annual operating balance sheets, year-end discounting from November 2027 to November 2036, and terminal reinvestment at \(g/R\) times P11 NOPAT. E’s modeled realizations of $2,906.30 million against $5,720.00 million of claims give an unfloored value of −$24.96 per share and a final recovery of zero. The FY2026 baseline reconciles to $15,168 million in sales, $375 million in filed EBIT and a $17 million common loss. The discount rate remains **9.34%**, derived from 4.93% for the November 30 Treasury par yield plus Damodaran’s 4.41% November adjusted-payout premium. [Review PowerShell workings](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261201T022936Z-a510/workings/06-review-adient-recompute.ps1), [Adient FY2026 Form 10-K, consolidated statements and Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [U.S. Treasury, November 30 nominal par curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, Equity Risk Premiums, November adjusted-payout entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text)

- **R1 · Terminal return.** Adient’s OEM sourcing disclosures and Lear’s complete-seat awards and Orion facility support retaining B’s operating improvement and removing its terminal return premium. Reducing B’s \(R\) from 11.00% to 9.34% reproduces the **−$0.2130** weighted effect. [Adient FY2026 Form 10-K, Item 1, OEM sourcing](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Lear Q3 2026 results, Business Highlights](https://www.sec.gov/Archives/edgar/data/842162/000084216226000090/lear-2026oct30_8xkxex991.htm)
- **R2 · Restructuring cash timing.** Adient reported $105 million of FY2026 restructuring cash in its free-cash-flow reconciliation. Management’s FY2027 cash-flow Q&A supports a broadly flat year. Against the original $80 million fiscal run rate, the November splice brings $20.996 million of cash use forward into P1, keeps the P2 closing reserve and reproduces the **−$0.0151** weighted effect. The reserve timing remains a modeling judgment. [Adient FY2026 results, Form 8-K Exhibit 99.1, free-cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm), [Adient November 4 earnings call, Carlin’s restructuring response](https://stockanalysis.com/stocks/adnt/transcripts/708879-q4-2026/)
- **C1 · Required cash.** Management’s $750–800 million cash range supports Compare’s $750 million starting assumption, including the $100 million trapped-cash allowance. The filing confirms $886 million September cash and the subsequent $25 million redemption plus $1 million premium. With the $19.33 million elapsed-cash estimate, excess assets are $90.67 million and \(L\) is \(2{,}352/4{,}131=56.9354\%\). The continued reserve scaled to sales remains a forecast judgment. The weighted effect reproduces at **−$4.7951**. [Adient November 4 earnings call, Oswald’s response to UBS](https://stockanalysis.com/stocks/adnt/transcripts/708879-q4-2026/), [Adient FY2026 Form 10-K, balance sheet and Note 9](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Adient FY2026 Q1 results, comparative cash-flow statements](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000022/a02042026adientform8-kex991.htm)
- **C2 · FAA stake sale.** Faway’s notice confirms the CNY 158,853,159.95 gross seller receipt, the CNY 317,706,319.90 total buyer outlay, and the CNY 318,700,000 income appraisal. Applying Adient’s 49% buyer ownership and the November 30 fixing of CNY 6.7080 per USD reproduces the **−$0.001481 million** P1 adjustment and **−$0.000016** weighted effect. The adjustment remains conditional on closing and before unquantified withholding and synergies. [Changchun Faway announcement 2026-048, §§IV–V](https://vip.stock.finance.sina.com.cn/corp/view/vCB_AllBulletinDetail.php?id=12631058&stockid=600742), [Adient FY2026 Form 10-K, Note 18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), [Beijing Business Today, November 30 publication of the CFETS fixing](https://finance.sina.cn/2026-11-30/detail-inkapiri0038959.d.html?vt=4)

Sources were retrieved November 30, 2026, Central time. The staged outcome changes reconcile to their existing change logs. The probabilities sum exactly to 1.00 in 0.05 steps, all four published sensitivities reproduce for A–D, and the JSON parses with exactly the required fields and matches the table. V1 affects only the weighted total, so there are no new outcome change-log or sensitivity rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Selective Renewal | 0.45 | $31.38 |
| B | Integrated Awards | 0.20 | $53.14 |
| C | Network Erosion | 0.20 | $4.27 |
| D | JV Reset | 0.10 | $19.61 |
| E | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value — $27.56 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s weighted total used unrounded outcome values, while its printed rows sum to $27.564 and round to $27.56. [Compare outcome table](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261201T022936Z-a510/05-compare.md) | Confirmed, applied | −$0.01 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Selective Renewal", "probability": 0.45, "fair_value": 31.38},
  {"name": "Integrated Awards", "probability": 0.20, "fair_value": 53.14},
  {"name": "Network Erosion", "probability": 0.20, "fair_value": 4.27},
  {"name": "JV Reset", "probability": 0.10, "fair_value": 19.61},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```