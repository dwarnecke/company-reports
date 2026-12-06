Constants — `r = 0.0956 = 0.0515` Treasury 10-year nominal par yield on 2026-11-13 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 0.0441` Damodaran implied U.S. ERP on 2026-11-01, trailing 12-month adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date `2026-11-14`; diluted shares `2.642 billion`; excess assets `$42.449 billion`; `L = 83,669 / 313,606 = 26.68%`; schedules are USD millions except per-share amounts.

# META — Stage 03: Model

## Result

| Outcome | Probability | Per-share value | Net borrowing set to zero | `r − 100 bp` | `r + 100 bp` |
|---|---:|---:|---:|---:|---:|
| O1 AI Platform | 18% | **$648.67** | $605.46 | $777.82 | $554.07 |
| O2 Ad Flywheel | 42% | **$419.31** | $359.55 | $497.33 | $361.99 |
| O3 Compute Treadmill | 27% | **$139.54** | $74.02 | $160.17 | $123.94 |
| O4 Platform Contraction | 11% | **$2.70** | $0.00; unfloored $(25.21) | $0.00 | $4.99 |
| O5 Funding Rupture | 2% | **$0.00**; unfloored $(0.42) | $0.00 | $0.00 | $0.00 |
| Probability-weighted scenario value | 100% | **$330.85** | **$279.98** | **$392.13** | **$285.78** |

The weighted value is a scenario value, not a statistical expectation.

No new evidence contradicted the Weigh-stage outcome definitions or probabilities, so all IDs and probabilities are unchanged. The Model stage initializes their per-share values; there was no earlier valuation to revise.

All linked Model sources were retrieved 2026-11-14 between 22:55 and 23:05 CST. Calculations use decimal arithmetic and repeated decimal discount-factor multiplication. Tables are rounded to the nearest $1 million, while valuation calculations retain precision. The complete reproducible script is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261115T041733Z-155c/workings/03-model-dcf.ps1).

## Common model construction

### Operating balance sheet and leverage

September 30, 2026 invested capital is:

`478,836 total assets − 42,449 excess assets − (206,450 total liabilities − 83,669 debt) = 313,606`

The $40 billion minimum operating-liquidity balance remains inside invested capital; only the Research-stage $42.449 billion excess is removed. Starting operating balances are:

| Component | September 30, 2026 |
|---|---:|
| Minimum operating cash | 40,000 |
| Net PP&E | 253,222 |
| Operating NWC | (20,291) |
| Other operating invested capital | 40,675 |
| Total invested capital | **313,606** |
| Balance-sheet debt | **83,669** |
| `L` | **26.68%** |

Operating NWC is `22,716 receivables + 14,735 prepaid/other current assets − 19,097 payables − (41,392 accrued liabilities − 2,747 current debt) = −20,291`. Other operating invested capital contains goodwill, strategic non-marketable investments, lease assets and liabilities, tax balances, and other operating assets and liabilities.

[Meta, Q3 2026 Form 10-Q, balance sheet p. 6, PP&E Note 6 pp. 18–19, and debt Note 9 p. 20](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

Each operating balance sheet rolls as follows:

- Net PP&E increases by capex less D&A.
- Operating NWC increases by working-capital investment.
- Other operating invested capital increases by other identified reinvestment.
- Operating cash remains $40 billion.
- Debt increases by `L × net investment`, where net investment is `capex − D&A + WC investment + other reinvestment`.

O1–O4 use the filed common `L`. No primary evidence established a different lender-provided share for those individual outcomes. O5 assumes no new borrowing because unavailable financing is its defining mechanism.

### Valuation-date financing and interest

Opening debt for interest is **$108.749 billion (D)**:

`$83.669bn September carrying debt + $15bn November USD notes + €9bn × $1.12 filing translation rate = $108.749bn`

The euro rate is the issuance prospectus’s capitalization-table translation, not a later market quote. Debt proceeds and matching debt claims arose before the valuation date and are treated as net-zero financing for equity value.

Meta’s Q3 interest expense annualized to approximately 4.67% of September debt. The new USD notes carry 5.85%–7.50% coupons and the euro notes 4.30%–6.40%. The modeled blended interest rate starts at 5.05% and moves by 10 bp annually to 5.95% in period 10, with a 6.15% terminal refinancing rate. This assumes existing long-dated notes remain outstanding while incremental borrowing and maturities are financed near the 5.15% Treasury rate plus roughly 100 bp. **J.**

[Meta, Q3 10-Q, Note 9, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm); [Meta, November 5 USD-note Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm); [Meta, November 12 euro-note Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526458525/d177728d8k.htm); [Meta, euro-note prospectus, capitalization table pp. S-13–S-14](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm).

### Preferred stock and forward shares

Net income attributable to common deducts Series A preferred dividends of:

- Period 1: $934.375 million.
- Period 2: $934.375 million.
- Period 3: $700.781 million, representing approximately nine months before mandatory conversion in August 2029.
- Later periods: zero.

The 2.642 billion diluted share count already includes the maximum 23 million common equivalents from mandatory conversion and 46 million forward shares. It is held constant with no buyback accretion.

Expected forward-settlement proceeds of approximately $28.7 billion are a future receipt because Meta had received no proceeds by the valuation date. Settlement is expected five days after period 1 ends; the model conservatively discounts the proceeds to the end of period 2. Their present value is $23.910 billion. [Meta, mandatory-convertible prospectus, cover and pp. S-1, S-31 and S-33](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm); [Meta, forward-sale prospectus, cover and pp. S-14 and S-31–S-34](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436410/d94886d424b5.htm).

The proposed $60 billion ATM is not added to shares or cash because it had not been established. In accordance with the Model rule, any owner funding needed in O1–O4 is represented by negative owner cash discounted at `r`, without additional shares. This conflicts with management’s disclosed expectation of issuing more equity, so the constant-share result should be read together with the zero-net-borrowing sensitivity and the dilution limitation.

### Period 1 timing

Period 1 covers November 15, 2026 through November 14, 2027:

- 47/92 of Q4 2026.
- All of 2027 Q1–Q3.
- 45/92 of Q4 2027.

Q4 2026 uses the $74.5 billion guidance midpoint. The resulting revenue construction is:

| ID | Remaining Q4 2026 | 2027 Q1 | Q2 | Q3 | First 45/92 of Q4 | Period 1 | Full Q4 2027 estimate |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 38,060 | 77,000 | 80,000 | 82,500 | 40,440 | **318,000** | 82,678 |
| O2 | 38,060 | 75,500 | 77,500 | 79,000 | 39,940 | **310,000** | 81,656 |
| O3 | 38,060 | 74,000 | 75,000 | 76,000 | 36,940 | **300,000** | 75,522 |
| O4 | 38,060 | 70,000 | 65,000 | 61,000 | 30,940 | **265,000** | 63,256 |
| O5 | 38,060 | 72,000 | 69,000 | 66,000 | 29,940 | **275,000** | 61,211 |

Cash generated or spent from October 1 through November 14, 2026 is already past and is not counted as a future receipt. Research could not establish a valuation-date pro-forma cash balance after the post-quarter financings, so excess assets remain the sourced September amount.

### Period 1 comparison

The latest-quarter annualized comparators are:

- Revenue: `$64.601bn × 4 = $258.404bn`.
- Operating margin excluding the $9.89 billion Q3 legal charge: `(12.988 + 9.890) / 64.601 = 35.41%`.
- Capex: `$34.91bn × 4 = $139.64bn`.
- D&A: `$6.81bn × 4 = $27.24bn`.
- Effective tax rate: 24%.

Company guidance was Q4 revenue of $73–76 billion, 2026 capex of $135–145 billion, and a Q4 tax rate of 15%–17%. Management also expected an approximately $15 billion Reality Labs loss in 2027. [Meta, Q3 results and CFO Outlook Commentary](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066700/meta-09302026xexhibit991.htm); [Meta, Q3 10-Q, MD&A and segment tables, pp. 34–50](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

| Outcome | Line | Period 1 | Guidance | Latest-quarter annualized run rate | Period-1 target or signed commitment |
|---|---|---:|---|---:|---|
| O1 | Revenue | 318,000 | Q4 midpoint annualized: 298,000 | 258,404 | Muse deployment constrained by capacity; no revenue target |
|  | EBIT margin | 35.90% | No period-1 margin guide | 35.41% ex legal charge | RL loss modeled at 15,000 |
|  | Capex | 152,640 | FY2026: 135,000–145,000 | 139,640 | $121,410 of contracts due in 2027; not all are capex |
|  | D&A | 38,160 | None | 27,240 | No target |
|  | Tax | 16% | Q4 2026: 15%–17% | 24% | No 2027 target |
| O2 | Revenue | 310,000 | 298,000 annualized midpoint | 258,404 | No 2027 revenue target |
|  | EBIT margin | 36.89% | None | 35.41% | RL loss 15,000 |
|  | Capex | 148,800 | 135,000–145,000 | 139,640 | Same commitments |
|  | D&A | 37,200 | None | 27,240 | No target |
|  | Tax | 16% | 15%–17% | 24% | No 2027 target |
| O3 | Revenue | 300,000 | 298,000 annualized midpoint | 258,404 | No 2027 revenue target |
|  | EBIT margin | 35.73% | None | 35.41% | RL loss 15,000 |
|  | Capex | 150,000 | 135,000–145,000 | 139,640 | Same commitments and initial 1GW AMD commitment |
|  | D&A | 36,000 | None | 27,240 | No target |
|  | Tax | 16% | 15%–17% | 24% | No 2027 target |
| O4 | Revenue | 265,000 | 298,000 annualized midpoint | 258,404 | No 2027 revenue target |
|  | EBIT margin | 29.14% | None | 35.41% | RL loss 15,000 |
|  | Capex | 127,200 | 135,000–145,000 | 139,640 | Commitments make rapid cuts difficult |
|  | D&A | 31,800 | None | 27,240 | No target |
|  | Tax | 16% | 15%–17% | 24% | No 2027 target |
| O5 | Revenue | 275,000 | 298,000 annualized midpoint | 258,404 | No 2027 revenue target |
|  | EBIT margin | 24.38% | None | 35.41% | RL loss 15,000 |
|  | Capex | 132,000 | 135,000–145,000 | 139,640 | Commitments remain before rupture |
|  | D&A | 33,000 | None | 27,240 | No target |
|  | Tax | 16% | 15%–17% | 24% | No 2027 target |

Required deviation explanations:

- O1 and O2 period-1 revenue exceeds the annualized guidance midpoint by 6.7% and 4.0%, respectively, and exceeds the Q3 run rate by more than 10%. The guide only covers the first 47 days of the modeled period; Q3 revenue grew 26%, Q4’s midpoint is 15.3% above Q3 sequentially, and O1/O2 retain AI-driven engagement and advertising gains.
- O3 is only 0.7% above the guidance midpoint but 16.1% above the Q3 annualized run rate. The Q4 guide itself already implies a substantially higher annualized level.
- O4’s EBIT margin is 17.7% below the normalized Q3 rate because regulatory/data-signal loss and substitution begin during 2027.
- O5’s EBIT margin is 31.2% below the normalized Q3 rate because operating deterioration precedes the modeled financing rupture.
- Every period-1 D&A figure is more than 10% above the latest-quarter annualized amount. September net PP&E was already $253.222 billion, up $76.822 billion in nine months, while the 2026–2027 capex and contract build has not yet fully entered depreciation.
- The 16% tax assumption is materially below Q3’s 24% but equals the midpoint of management’s Q4 guidance. Q3 was affected by the partially non-deductible legal charge.
- Every outcome models the approximately $15 billion 2027 RL loss management identified.

## Assumption register

### Common assumptions

| Assumption | Definition and value | Applies to | Evidence and uncertainty |
|---|---|---|---|
| Equity hurdle | `r = 9.56%` | All | Exact sum of required Treasury and ERP inputs. |
| Timing | Ten annual periods ending November 14, 2027–2036; end-period cash | O1–O4 | O5 is valued through its period-2 restructuring event. |
| Shares | 2.642bn, constant | All | Research diluted-and-committed count; no buyback accretion. Future ATM dilution is excluded under the constant-share rule. |
| Excess assets | 42,449 | All | Research minimum operating cash judgment of 40,000; restricted cash excluded. |
| Leverage | `L = 26.68%` of net investment | O1–O4 | September debt divided by operating invested capital. O5 has no new borrowing. |
| Interest | 5.05% in P1, rising 10 bp annually to 5.95%; terminal 6.15% | O1–O4 | Filed debt costs, new issue coupons, and sustainable refinancing judgment. |
| Tax | 16% P1, generally fading to 19%–21% | All | Q4 guide 15%–17%; long-run rate includes international, CAMT, and non-deductibility uncertainty. |
| SBC | Included in EBIT and NI; never added back | All | TTM SBC/revenue was 11.15%; $75.59bn of unrecognized RSU expense remained over about three years. [Meta Q3 10-Q, Note 11, pp. 28–29](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) |
| Working capital | Outcome-specific normalized investment; current legal-liability cash payments are included in the net ratio | All | Historical WC ranged from a 4.20% release to a 0.90% investment; current releases are not extrapolated. |
| Other reinvestment | 0%–2% of revenue | All | Captures non-marketable investments and similar identified reinvestment; acquisitions are not separately forecast. |
| Owner shortfall | Negative owner cash funded by owners at `r`, no share change | O1–O4 | Required Model convention; inconsistent with management’s probable external-equity path and therefore a limitation. |
| Terminal growth | O1/O2 3%; O3 2.5%; O4 1%; none for O5 | As shown | September 2026 FOMC longer-run median real GDP growth was 2.0% and inflation 2.0%; CBO projected 1.8% real potential growth for 2031–2036. The modeled rates are below combined nominal economic growth. [Federal Reserve, September 2026 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm); [CBO, 2026–2036 Economic Outlook, Figure 2-3](https://www.cbo.gov/publication/62105/) |

### Outcome-specific inputs

Percent sequences are P1–P10 unless labeled P2–P10.

| ID | Material assumptions | Evidence and uncertainty |
|---|---|---|
| O1 | P1 FoA/RL revenue 315,000/3,000. P2–P10 DAP growth: 3%, 3%, 2.5%, 2.5%, 2%, 2%, 1.5%, 1.5%, 1.5%; ARPP growth: 11%, 9%, 7.5%, 5.5%, 5%, 4%, 4%, 3.5%, 3%. RL growth: 50%, 45%, 40%, 35%, 30%, 25%, 20%, 15%, 10%. FoA EBIT margin: 41%, 42%, 43%, 44%, 44%, 44%, 43%, 42%, 41%, 40%. RL margin: −500%, −267%, −123%, −44%, 0%, 6%, 10%, 12.5%, 14.5%, 15%. Capex: 48%, 42%, 34%, 28%, 24%, 21%, 19%, 18%, 17.5%, 17%; D&A: 12%, 15%, 17%, 18%, 18%, 17%, 16%, 15%, 14%, 13%; WC 1%; other reinvestment 2%; SBC fades 11%→8%. Terminal `g=3%`, FoA margin 40%, RL margin 15%, capex 16.5%, D&A 13%. | Muse adoption, commerce activity, Meta One, business relationships, and AI glasses support the revenue path. No product-level revenue, retention, inference cost, or margin exists, making this the highest-uncertainty operating path. [Meta Q3 call, pp. 1–18](https://s21.q4cdn.com/399680738/files/content_files/META-Q3-2026-Earnings-Call-Transcript.pdf) |
| O2 | P1 FoA/RL 308,000/2,000. P2–P10 DAP growth: 2.5%, 2%, 2%, 1.5%, 1.5%, 1%, 1%, 1%, 1%; ARPP growth: 9.5%, 8%, 6%, 5%, 4.5%, 4%, 3.5%, 3.5%, 3%. RL growth 10%, 8%, 5%, 3%, then 2%. FoA EBIT margin 42%, 43%, 43%, 42%, 41%, 40%, 39%, 38%, 37%, 36%. RL loss fades from 15,000 to about 1,000. Capex 48%, 42%, 36%, 32%, 29%, 27%, 25%, 24%, 23%, 22.5%; D&A 12%, 15%, 17%, 18%, 18%, 17%, 16%, 14.5%, 13%, 12%; WC/other each 1%; SBC 11%→8%. Terminal `g=3%`, FoA margin 36%, RL breakeven, capex 22%, D&A 12%. | Q3 DAP +3%, impressions +10%, price +14%, and quantified recommendation/conversion improvements directly support the mechanism. Margin fade recognizes competition and continuing infrastructure cost. [Meta Q3 10-Q, pp. 34–45](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) |
| O3 | P1 FoA/RL 298,000/2,000. P2–P10 DAP growth declines 2%→0%; ARPP growth 6%→2.8%; RL growth 5%→1%. FoA EBIT margin falls 41%→29%; RL loss remains about 15,000→6,000. Capex 50%, 48%, 45%, 42%, 39%, 36%, 34%, 32%, 30%, 29%; D&A 12%, 15%, 18%, 20%, 21%, 21%, 20%, 18%, 16%, 14%; WC/other each 1%; SBC 11%→9%. Terminal `g=2.5%`, capex 28.5%, D&A 14%. | Supported by the hundreds-of-billions financing need, $454.52bn of contracts, $355.73bn of uncommenced leases, and multi-generation accelerator commitments. The main uncertainty is how much current spending replaces future external compute rather than recurring indefinitely. |
| O4 | P1 FoA/RL 263,500/1,500. P2–P6 DAP falls 2%, 2%, 1.5%, 1%, 0.5%, then stabilizes; ARPP falls 3%, 2%, 1.5%, 1%, then stabilizes before a small recovery. FoA EBIT margin falls 35%→14%; RL loss 15,000→about 2,000. Capex 48%, 45%, 40%, 35%, 30%, 28%, 26%, then 25%; D&A 12%→14%; WC 0%; other 1%; SBC 11%→10%. Terminal `g=1%`, capex 25%, D&A 14%. | Regulation and substitution evidence supports the driver erosion; current record engagement is contrary evidence. The central path remains solvent but produces negative terminal owner cash. |
| O5 | P1 FoA/RL 273,500/1,500; P2 FoA falls approximately 19.9% and RL 20%. FoA margin falls 30%→10%; RL loses 15,000 then about 12,000. Capex 48% then 30%; D&A 12% then 16%; no new debt. Restructuring occurs at P2 end; common recovery is zero **J**. | Zero recovery is supported as a central common-equity judgment by $108.749bn modeled opening debt, $14.375bn preferred liquidation preference, operating leases, and contractual commitments ahead of common. No liquidation appraisal exists, so the recovery is a judgment rather than a sourced fact. |

## O1 — AI Platform

AI and agent products become a second profit pool while FoA supplies distribution and funding. Value is **$648.67 per share**, or **$605.46** with net borrowing set to zero.

Period-1 owner cash bridge:

`90,338 NI + 38,160 D&A − 152,640 capex − 3,180 WC − 6,360 other + 33,088 net borrowing = −593`

| End date | FoA rev. | RL rev. | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | PV owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 315,000 | 3,000 | 318,000 | 114,150 | 5,492 | 17,385 | 90,338 | 38,160 | 152,640 | 3,180 | 6,360 | 33,088 | (593) | (542) | 437,626 | 141,837 |
| 2028-11-14 | 360,140 | 4,500 | 364,640 | 139,244 | 7,305 | 22,430 | 108,575 | 54,696 | 153,149 | 3,646 | 7,293 | 29,185 | 28,368 | 23,634 | 547,018 | 171,022 |
| 2029-11-14 | 404,329 | 6,525 | 410,854 | 165,836 | 8,979 | 28,234 | 127,922 | 69,845 | 139,690 | 4,109 | 8,217 | 21,923 | 67,674 | 51,460 | 629,189 | 192,945 |
| 2030-11-14 | 445,520 | 9,135 | 454,655 | 192,009 | 10,323 | 34,520 | 147,166 | 81,838 | 127,303 | 4,547 | 9,093 | 15,769 | 103,830 | 72,063 | 688,294 | 208,714 |
| 2031-11-14 | 481,774 | 12,332 | 494,106 | 211,980 | 11,375 | 38,115 | 162,490 | 88,939 | 118,585 | 4,941 | 9,882 | 11,864 | 129,885 | 82,281 | 732,763 | 220,579 |
| 2032-11-14 | 515,980 | 16,032 | 532,012 | 227,993 | 12,242 | 40,993 | 174,758 | 90,442 | 111,722 | 5,320 | 10,640 | 9,936 | 147,453 | 85,259 | 770,004 | 230,514 |
| 2033-11-14 | 547,351 | 20,040 | 567,391 | 237,365 | 13,024 | 42,625 | 181,716 | 90,783 | 107,804 | 5,674 | 11,348 | 9,083 | 156,755 | 82,729 | 804,047 | 239,597 |
| 2034-11-14 | 577,784 | 24,048 | 601,832 | 245,675 | 13,777 | 44,061 | 187,838 | 90,275 | 108,330 | 6,018 | 12,037 | 9,634 | 161,362 | 77,729 | 840,157 | 249,231 |
| 2035-11-14 | 606,977 | 27,655 | 634,632 | 252,870 | 14,580 | 45,275 | 193,015 | 88,848 | 111,061 | 6,346 | 12,693 | 11,006 | 162,770 | 71,566 | 881,408 | 260,237 |
| 2036-11-14 | 634,564 | 30,421 | 664,984 | 258,389 | 15,484 | 46,152 | 196,753 | 86,448 | 113,047 | 6,650 | 13,300 | 12,419 | 162,623 | 65,262 | 927,957 | 272,656 |

Operating cash remains 40,000. The balance-sheet sub-ledgers are:

| End date | Net PP&E | Operating NWC | Other operating IC |
|---|---:|---:|---:|
| 2027-11-14 | 367,702 | (17,111) | 47,035 |
| 2028-11-14 | 466,155 | (13,465) | 54,328 |
| 2029-11-14 | 536,000 | (9,356) | 62,545 |
| 2030-11-14 | 581,465 | (4,810) | 71,638 |
| 2031-11-14 | 611,112 | 132 | 81,520 |
| 2032-11-14 | 632,392 | 5,452 | 92,160 |
| 2033-11-14 | 649,414 | 11,126 | 103,508 |
| 2034-11-14 | 667,469 | 17,144 | 115,545 |
| 2035-11-14 | 689,681 | 23,490 | 128,237 |
| 2036-11-14 | 716,280 | 30,140 | 141,537 |

Terminal P11 revenue is 684,934; EBIT margin 38.86%; NI 201,991; D&A 89,041; capex 113,014; WC investment 6,849; other reinvestment 13,699; net borrowing 11,878; owner cash 169,348. Terminal value at P10 is 2,581,532.

The terminal equity-funded reinvestment rate is 16.16%, giving an implied new-equity return of `3% / 16.16% = 18.56%`; the incremental balance-sheet calculation gives 16.05%. Both exceed `r`. The justification is limited to FoA’s structural network effects and proprietary data/evidence base identified in Research. FoA is more than 95% of terminal revenue; no independent RL moat is assumed.

Valuation:

`611,442 PV explicit owner cash + 1,035,994 PV terminal + 23,910 PV forward proceeds + 42,449 excess assets = 1,713,795 equity`

Pre-fade sensitivity—holding P6 growth, margin, capex, D&A, WC, and other ratios through P10—produces **$727.60 per share**.

## O2 — Ad Flywheel

AI is monetized mainly through FoA advertising rather than a separate platform. Value is **$419.31 per share**, or **$359.55** without net borrowing.

Period-1 owner cash bridge:

`90,515 + 37,200 − 148,800 − 3,100 − 3,100 + 31,429 = 4,144`

| End date | FoA rev. | RL rev. | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | PV owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 308,000 | 2,000 | 310,000 | 114,360 | 5,492 | 17,419 | 90,515 | 37,200 | 148,800 | 3,100 | 3,100 | 31,429 | 4,144 | 3,782 | 431,406 | 140,178 |
| 2028-11-14 | 345,692 | 2,200 | 347,892 | 135,645 | 7,219 | 21,832 | 105,659 | 52,184 | 146,114 | 3,479 | 3,479 | 26,917 | 31,688 | 26,399 | 532,295 | 167,094 |
| 2029-11-14 | 380,814 | 2,376 | 383,190 | 152,749 | 8,772 | 25,916 | 117,360 | 65,142 | 137,948 | 3,832 | 3,832 | 21,469 | 58,359 | 44,377 | 612,764 | 188,563 |
| 2030-11-14 | 411,736 | 2,495 | 414,231 | 163,923 | 10,088 | 29,229 | 124,606 | 74,562 | 132,554 | 4,142 | 4,142 | 17,682 | 76,012 | 52,756 | 679,041 | 206,246 |
| 2031-11-14 | 438,807 | 2,570 | 441,377 | 172,922 | 11,240 | 30,719 | 130,962 | 79,448 | 127,999 | 4,414 | 4,414 | 15,309 | 88,891 | 56,312 | 736,420 | 221,554 |
| 2032-11-14 | 465,432 | 2,621 | 468,053 | 181,167 | 12,296 | 32,085 | 136,785 | 79,569 | 126,374 | 4,681 | 4,681 | 14,985 | 95,604 | 55,279 | 792,587 | 236,539 |
| 2033-11-14 | 488,890 | 2,673 | 491,563 | 186,657 | 13,364 | 32,926 | 140,367 | 78,650 | 122,891 | 4,916 | 4,916 | 14,426 | 100,721 | 53,156 | 846,659 | 250,966 |
| 2034-11-14 | 511,061 | 2,727 | 513,788 | 191,204 | 14,431 | 33,587 | 143,186 | 74,499 | 123,309 | 5,138 | 5,138 | 15,764 | 99,864 | 48,105 | 905,744 | 266,729 |
| 2035-11-14 | 534,238 | 2,781 | 537,019 | 195,665 | 15,604 | 34,212 | 145,850 | 69,812 | 123,514 | 5,370 | 5,370 | 17,193 | 98,601 | 43,352 | 970,187 | 283,922 |
| 2036-11-14 | 555,767 | 2,837 | 558,605 | 199,083 | 16,893 | 34,616 | 147,574 | 67,033 | 125,686 | 5,586 | 5,586 | 18,629 | 96,377 | 38,677 | 1,040,012 | 302,552 |

| End date | Net PP&E | Operating NWC | Other operating IC |
|---|---:|---:|---:|
| 2027-11-14 | 364,822 | (17,191) | 43,775 |
| 2028-11-14 | 458,753 | (13,712) | 47,254 |
| 2029-11-14 | 531,559 | (9,880) | 51,086 |
| 2030-11-14 | 589,551 | (5,738) | 55,228 |
| 2031-11-14 | 638,103 | (1,324) | 59,642 |
| 2032-11-14 | 684,908 | 3,356 | 64,322 |
| 2033-11-14 | 729,149 | 8,272 | 69,238 |
| 2034-11-14 | 777,958 | 13,410 | 74,376 |
| 2035-11-14 | 831,660 | 18,780 | 79,746 |
| 2036-11-14 | 890,314 | 24,366 | 85,332 |

Terminal revenue is 575,363; EBIT margin 35.82%; NI 151,852; D&A 69,044; capex 126,580; WC 5,754; other reinvestment 5,754; net borrowing 18,421; owner cash 101,229. Terminal value at P10 is 1,543,126.

The terminal equity reinvestment rate is 33.34%; `g / reinvestment = 9.00%`, while the balance-sheet incremental return is 8.45%. Both are below `r`, so no terminal excess return is attributed to a moat despite FoA’s network and data advantages.

Valuation:

`422,196 + 619,272 + 23,910 + 42,449 = 1,107,826`, or **$419.31 per share**.

The P6-ratio sensitivity is **$477.83**.

## O3 — Compute Treadmill

FoA remains viable, but continued model training, inference, data-center construction, energy, and hardware replacement absorb most incremental economics. Value is **$139.54 per share**, or **$74.02** without net borrowing.

Period-1 owner cash bridge:

`84,484 + 36,000 − 150,000 − 3,000 − 3,000 + 32,016 = −3,501`

| End date | FoA rev. | RL rev. | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | PV owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 298,000 | 2,000 | 300,000 | 107,180 | 5,492 | 16,270 | 84,484 | 36,000 | 150,000 | 3,000 | 3,000 | 32,016 | (3,501) | (3,195) | 433,606 | 140,765 |
| 2028-11-14 | 322,198 | 2,100 | 324,298 | 114,872 | 7,249 | 18,296 | 88,392 | 48,645 | 155,663 | 3,243 | 3,243 | 30,283 | 5,171 | 4,308 | 547,110 | 171,047 |
| 2029-11-14 | 343,382 | 2,184 | 345,566 | 120,924 | 8,980 | 20,150 | 91,093 | 62,202 | 155,505 | 3,456 | 3,456 | 26,737 | 17,616 | 13,395 | 647,324 | 197,784 |
| 2030-11-14 | 360,689 | 2,250 | 362,938 | 121,465 | 10,581 | 21,068 | 89,816 | 72,588 | 152,434 | 3,629 | 3,629 | 23,239 | 25,950 | 18,010 | 734,429 | 221,023 |
| 2031-11-14 | 377,046 | 2,295 | 379,340 | 120,952 | 12,046 | 20,692 | 88,214 | 79,661 | 147,943 | 3,793 | 3,793 | 20,241 | 32,588 | 20,644 | 810,298 | 241,265 |
| 2032-11-14 | 392,194 | 2,340 | 394,534 | 119,430 | 13,390 | 21,208 | 84,832 | 82,852 | 142,032 | 3,945 | 3,945 | 17,894 | 35,656 | 20,617 | 877,368 | 259,159 |
| 2033-11-14 | 407,162 | 2,364 | 409,525 | 121,286 | 14,642 | 21,329 | 85,315 | 81,905 | 139,239 | 4,095 | 4,095 | 17,482 | 37,272 | 19,671 | 942,892 | 276,640 |
| 2034-11-14 | 421,473 | 2,387 | 423,861 | 122,659 | 15,907 | 21,350 | 85,402 | 76,295 | 135,635 | 4,239 | 4,239 | 18,094 | 35,677 | 17,186 | 1,010,710 | 294,734 |
| 2035-11-14 | 434,118 | 2,411 | 436,529 | 123,242 | 17,242 | 21,200 | 84,800 | 69,845 | 130,959 | 4,365 | 4,365 | 18,634 | 33,590 | 14,769 | 1,080,555 | 313,368 |
| 2036-11-14 | 446,273 | 2,435 | 448,708 | 123,428 | 18,645 | 20,957 | 83,826 | 62,819 | 130,125 | 4,487 | 4,487 | 20,351 | 27,897 | 11,195 | 1,156,835 | 333,720 |

| End date | Net PP&E | Operating NWC | Other operating IC |
|---|---:|---:|---:|
| 2027-11-14 | 367,222 | (17,291) | 43,675 |
| 2028-11-14 | 474,240 | (14,048) | 46,918 |
| 2029-11-14 | 567,543 | (10,592) | 50,374 |
| 2030-11-14 | 647,389 | (6,963) | 54,003 |
| 2031-11-14 | 715,671 | (3,170) | 57,796 |
| 2032-11-14 | 774,851 | 776 | 61,742 |
| 2033-11-14 | 832,184 | 4,871 | 65,837 |
| 2034-11-14 | 891,525 | 9,110 | 70,076 |
| 2035-11-14 | 952,639 | 13,475 | 74,441 |
| 2036-11-14 | 1,019,945 | 17,962 | 78,928 |

Terminal revenue is 459,926; EBIT margin 27.51%; NI 84,792; D&A 64,390; capex 131,079; WC 4,599; other 4,599; net borrowing 20,247; owner cash 29,151. Terminal value is 412,900.

Terminal equity reinvestment is 65.62% of NI. The implied new-equity return is 3.81%, and the balance-sheet calculation is 1.74%, both far below `r`. No moat-based excess return is assumed.

Valuation:

`136,600 + 165,701 + 23,910 + 42,449 = 368,659`, or **$139.54 per share**.

The P6-ratio sensitivity is **$165.29**.

## O4 — Platform Contraction

Regulation, signal loss, and substitution reduce revenue and margin while infrastructure commitments remain sticky. Value is **$2.70 per share**. With net borrowing set to zero, unfloored value is **negative $25.21**, so reported common value is zero.

Period-1 owner cash bridge:

`59,321 + 31,800 − 127,200 − 0 − 2,650 + 26,159 = −12,569`

| End date | FoA rev. | RL rev. | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC | Other | Net borrowing | Owner cash | PV owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 263,500 | 1,500 | 265,000 | 77,225 | 5,492 | 11,477 | 59,321 | 31,800 | 127,200 | 0 | 2,650 | 26,159 | (12,569) | (11,472) | 411,656 | 134,908 |
| 2028-11-14 | 250,483 | 1,350 | 251,833 | 61,145 | 6,948 | 9,214 | 44,050 | 40,293 | 113,325 | 0 | 2,518 | 20,156 | (11,344) | (9,450) | 487,206 | 155,065 |
| 2029-11-14 | 240,564 | 1,215 | 241,779 | 48,137 | 8,141 | 7,199 | 32,096 | 45,938 | 96,712 | 0 | 2,418 | 14,191 | (6,904) | (5,250) | 540,397 | 169,256 |
| 2030-11-14 | 233,401 | 1,118 | 234,519 | 41,355 | 9,055 | 6,137 | 26,163 | 46,904 | 82,082 | 0 | 2,345 | 10,011 | (1,349) | (936) | 577,920 | 179,267 |
| 2031-11-14 | 228,756 | 1,062 | 229,818 | 37,755 | 9,770 | 5,317 | 22,668 | 45,964 | 68,946 | 0 | 2,298 | 6,745 | 4,132 | 2,618 | 603,200 | 186,012 |
| 2032-11-14 | 227,613 | 1,062 | 228,675 | 34,970 | 10,324 | 4,929 | 19,717 | 41,161 | 64,029 | 0 | 2,287 | 6,711 | 1,274 | 737 | 628,355 | 192,723 |
| 2033-11-14 | 227,613 | 1,073 | 228,685 | 33,696 | 10,889 | 4,561 | 18,246 | 38,876 | 59,458 | 0 | 2,287 | 6,101 | 1,479 | 780 | 651,223 | 198,824 |
| 2034-11-14 | 229,895 | 1,083 | 230,978 | 32,786 | 11,432 | 4,271 | 17,083 | 36,956 | 57,744 | 0 | 2,310 | 6,162 | 147 | 71 | 674,321 | 204,986 |
| 2035-11-14 | 233,354 | 1,094 | 234,449 | 32,005 | 11,992 | 4,203 | 15,811 | 35,167 | 58,612 | 0 | 2,344 | 6,881 | (3,098) | (1,362) | 700,110 | 211,867 |
| 2036-11-14 | 238,039 | 1,105 | 239,144 | 31,325 | 12,606 | 3,931 | 14,788 | 33,480 | 59,786 | 0 | 2,391 | 7,656 | (6,253) | (2,509) | 728,807 | 219,523 |

| End date | Net PP&E | Operating NWC | Other operating IC |
|---|---:|---:|---:|
| 2027-11-14 | 348,622 | (20,291) | 43,325 |
| 2028-11-14 | 421,654 | (20,291) | 45,843 |
| 2029-11-14 | 472,427 | (20,291) | 48,261 |
| 2030-11-14 | 507,605 | (20,291) | 50,606 |
| 2031-11-14 | 530,587 | (20,291) | 52,904 |
| 2032-11-14 | 553,454 | (20,291) | 55,191 |
| 2033-11-14 | 574,036 | (20,291) | 57,478 |
| 2034-11-14 | 594,824 | (20,291) | 59,788 |
| 2035-11-14 | 618,269 | (20,291) | 62,132 |
| 2036-11-14 | 644,575 | (20,291) | 64,524 |

Terminal revenue is 241,536; EBIT margin 13.10%; NI 14,329; D&A 33,815; capex 60,384; WC zero; other 2,415; net borrowing 7,733; owner cash **negative 6,922**. Capitalizing that owner shortfall produces a negative terminal value of **80,869**.

Terminal equity reinvestment is 148.31% of NI; implied return is 0.67%, and the balance-sheet incremental return is negative 2.16%. No excess return is assumed.

Valuation:

`−26,775 PV explicit cash − 32,454 PV terminal + 23,910 PV forward proceeds + 42,449 excess assets = 7,131`, or **$2.70 per share**.

The P6-ratio sensitivity is $13.56. The rate sensitivity is non-monotonic because the terminal flow is negative: a lower discount rate increases the present value of the perpetual funding shortfall, causing the equity floor to bind.

## O5 — Funding Rupture

The forward contract settles, but no additional debt is available. Infrastructure spending consumes available owner capital, followed by restructuring at the end of period 2. Common recovery is **zero (J)**.

Period-1 owner cash bridge:

`50,774 + 33,000 − 132,000 − 0 − 0 + 0 = −48,226`

| End date | FoA rev. | RL rev. | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | Net borrowing | Owner cash | PV owner cash | IC | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 273,500 | 1,500 | 275,000 | 67,050 | 5,492 | 9,849 | 50,774 | 33,000 | 132,000 | 0 | (48,226) | (44,017) | 412,606 | 108,749 |
| 2028-11-14 | 219,074 | 1,200 | 220,274 | 9,907 | 5,601 | 689 | 2,683 | 35,244 | 66,082 | 0 | (28,155) | (23,456) | 443,444 | 108,749 |

Operating cash remains 40,000; net PP&E reaches 352,222 and 383,060; operating NWC remains negative 20,291; other operating IC remains 40,675.

Valuation before the common-equity floor is:

`−67,473 PV pre-event owner cash + 23,910 PV forward proceeds + 42,449 excess assets + 0 recovery = −1,114`

Unfloored value is **negative $0.42 per share**; reported common value is **$0.00**.

## Terminal and fade checks

| ID | P10 revenue growth | Terminal `g` | P11 owner cash | Equity reinvestment rate | `g / reinvestment` | Balance-sheet incremental return | P6-ratio value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.78% | 3.00% | 169,348 | 16.16% | 18.56% | 16.05% | $727.60 |
| O2 | 4.02% | 3.00% | 101,229 | 33.34% | 9.00% | 8.45% | $477.83 |
| O3 | 2.79% | 2.50% | 29,151 | 65.62% | 3.81% | 1.74% | $165.29 |
| O4 | 2.00% | 1.00% | (6,922) | 148.31% | 0.67% | (2.16%) | $13.56 |
| O5 | Not applicable | None | Not applicable | Not applicable | Not applicable | Not applicable | Not applicable |

Each operating outcome reaches period-10 growth within two percentage points of terminal growth. The P6-ratio sensitivity holds P6 segment growth, margins, capex, D&A, WC, other reinvestment, tax, and SBC ratios through P10 before applying terminal growth.

For historical comparison, reported TTM net income divided by September common operating capital is:

`75,249 / (313,606 − 83,669) = 32.73%`

This is not a normalized return because TTM net income contains legal and tax one-offs. O1’s terminal return remains below that reported historical figure. O2–O4 are below `r`.

## Principal limitations

- Meta’s probable Class C ATM dilution is excluded because the shares must remain fixed at Research’s count. The model therefore values owner shortfalls as if existing owners supplied them at `r`.
- The September excess-asset balance is used exactly as Research established it. Post-quarter financing proceeds are not assumed distributable.
- Forward proceeds are included because the related shares are already in the diluted count; settlement-price adjustments could change the $28.7 billion receipt.
- Legal accrual cash payments are included within normalized working-capital paths. The timing and amount of the New Mexico judgment, IRS dispute, and contingent multistate payment cannot be separately established.
- Reality Labs unit economics and Muse inference costs remain undisclosed. O1 therefore has materially greater model risk than its point estimate suggests.
- Operating leases remain operating assets and liabilities rather than debt. Uncommenced commitments affect capex, margins, and outcome definitions but are not mechanically added to debt.
- Acquisitions and dividends are not separate forecast items. Strategic investments are represented by other reinvestment, while owner cash is distributable before dividends.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Platform | 18% | **$648.67** |
| O2 | Ad Flywheel | 42% | **$419.31** |
| O3 | Compute Treadmill | 27% | **$139.54** |
| O4 | Platform Contraction | 11% | **$2.70** |
| O5 | Funding Rupture | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$330.85** |