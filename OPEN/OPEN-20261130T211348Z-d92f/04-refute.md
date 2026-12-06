# 04 Refute | Opendoor Technologies Inc. (OPEN)

**Corrected probability-weighted value is $0.471784 per share**, down from $0.522626. The two changes that reduce weighted value are charging the interest implied by terminal borrowing and including capitalized software compensation in economic reinvestment. Recognizing the finite benefit of forecast-generated tax losses raises the unfloored values of A and C. Both still floor at zero. The five outcomes and their probabilities stand.

## Findings and independent checks

I rebuilt the model in [04-refute-dcf.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/04-refute-dcf.ps1). It reads the annual driver inputs from the Model script and independently calculates income, investment, funding, owner cash flow, discounting and recovery. Before corrections it reproduced all five values and the four going-concern sensitivities to the reported precision. The script checked the operating balance sheet and cash-flow roll-forward in every forecast year, including the sensitivity runs. All primary sources below were retrieved November 30, 2026.

**Baseline, timing and guidance.** FY2025 plus nine months 2026 less nine months 2025 gives trailing revenue of $3,361 million, gross profit of $253 million, EBIT of −$640 million, net income of −$1,649 million, D&A of $35 million, cash capex of $16 million and expensed SBC of $452 million. The same bridge gives $1,583 million of operating working-capital investment, including $1,585 million in homes. Operating cash flow was −$1,726 million, or −$141 million with the home inventory movement removed. The fiscal and interim cash-flow disclosures also establish $7 million of separately capitalized stock compensation. The Treasury yield of 4.93% and Damodaran adjusted-payout premium of 4.41% give `r = 0.0934` exactly. The five probabilities sum to 1.00. [Opendoor FY2025 Form 10-K, pp. 77 and 80–81][K], [Opendoor September 2026 Form 10-Q, pp. 4 and 8–9][Q], [U.S. Treasury, Daily Par Yield Curve, November 30 row and 10 Yr column][UST], [Aswath Damodaran, Equity Risk Premiums, November 1 entry][ERP]

The model’s $1,050 million Q4 estimate is 42.66% above the filed $736 million comparison, consistent with guidance of at least 40% growth. Its −$77.66 million cash EBITDA proxy is inside the guided adjusted EBITDA loss range of $70–85 million. Inventory-mark adjustments limit comparability between the two measures. Period 1 correctly includes December 2026 and January–November 2027. A, B and C revenue is respectively 13.42% above, 20.15% above and 19.41% below annualized Q3 revenue of $4,088 million. The acquired inventory supports the higher throughput assumed in A and B, while C deliberately cuts principal purchases. The latest weekly dashboard available in the review was dated November 21, and its acquisition contracts omit subsequent cancellations. It cannot establish realized November cash flows. The estimated November cash balance of $672.662 million and $266.462 million excess assets reproduce from the stated assumptions. Those figures remain estimates. [Opendoor Q3 earnings exhibit, Guide Posts and quarterly statements][EARN], [Opendoor September 2026 Form 10-Q, balance sheet and MD&A operating metrics][Q], [Opendoor Accountable, data date and reporting definitions][ACCT]

**Outcomes and funding.** I found no later filing, company release or published Treasury decision through this review that resolves the key outcome split. The last verified capital-market filing was the November 27 ATM, which authorizes sales and provides no settled-proceeds figure. The ROAD Act goes into effect January 7, 2027. The resale exception supports a viable A or B, while unresolved coverage can constrain the business enough to lead to C, D or E. I could verify the statutory text, Treasury proposal and company risk disclosure. The docket attachment remained inaccessible. C remains distinct because brokerage, title and mortgage fees have to carry the ongoing economics. Cash Now, More Later still involves taking title and belongs inside principal resale. D and E are distinct because D requires creditor impairment or control, while E pays creditors and leaves a common residual. At the adopted exit costs, E’s modeled common recovery goes to zero at **89.77% of home carrying value**, with other realizations unchanged. That is a boundary on the existing outcomes. The evidence gives no basis to add a takeover case or change the weights. [Public Law 119-101, §1001][ROAD], [U.S. Treasury, October 23 proposed rule, Background and proposed §36.15][TREAS], [Opendoor September 2026 Form 10-Q, pp. 54–56][Q], [Opendoor November 27 Form 424B5, Plan of Distribution][ATM], [Opendoor Help Center, Cash Now, More Later and List with Opendoor terms][CNML] [Listing terms][LIST], [Zillow FY2022 Form 10-K, Note 3 and Liquidity][Z22]

The $2.45 billion property funding ceiling reproduces from $2.10 billion of senior commitments after the new facilities and $350 million of mezzanine commitments. It is a ceiling subject to collateral eligibility and renewal. The filing states that repaid senior term and mezzanine amounts cannot be redrawn from the same facilities. The forecast therefore depends on replacement commitments. The 2030-A holder put in May 2028 can also accelerate refinancing. None of the reviewed filings establishes the exact November funded balances, a replacement share denominator, or everyday access to consolidated cash at the parent. The 957.829919 million-share proxy, the explicit refinancing assumptions and the no-new-corporate-borrowing sensitivity remain the best available treatment under the Model instructions. [Opendoor September 2026 Form 10-Q, cover and Notes 4–5, 10 and 19][Q], [Opendoor November 27 Form 424B5, The Offering and Dilution][ATM]

**Moats, margins and reinvestment.** B’s barrier is the accumulated dataset linking home condition, repair and actual resale. The 10-K documents about one million assessments and more than 150 distinct data points per assessment on average. Offerpad’s SCOUT and inspection tools show a credible competitive response. They do not establish parity in accumulated observations or realized underwriting performance. The protected activity is large enough in B, where homes provide 99.3% of period-10 revenue. I verified the arithmetic behind NVR’s 18.91% after-tax gross-asset benchmark. NVR’s contracted lot sourcing and homebuilding risk differ from Opendoor’s resale risk, so the benchmark supports a discounted 13% only in the conditional B outcome. With the same B operating margins and `R = r`, corrected B value is **$2.9521**. A and C receive `R = r`. Zillow’s original multiyear exclusivity and the Fannie Mae Title Acceptance pilot, scheduled through November 30, 2027, provide no basis for return premiums beyond period 10. [Opendoor FY2025 Form 10-K, Item 1, Pricing and Data][K], [Offerpad September 2026 Form 10-Q, MD&A, technology and SCOUT][OPAD], [NVR FY2025 Form 10-K, homebuilding profit reconciliation, lot purchase agreements and balance sheets][NVR], [Zillow and Opendoor, August 2022 partnership announcement][ZPART], [Fannie Mae, Pilot Transparency, Title Acceptance row][FANNIE]

The pre-fade sensitivity reproduces by freezing period-6 EBIT, capex, D&A and noncash operating working-capital ratios from period 7 forward. Between periods 6 and 10, each added dollar of revenue earns **−0.46 cents of EBIT in A**, **0.39 cents in B**, and **18.36 cents in C**. A and B therefore allow substantial competitive erosion after their early efficiency gains. C’s larger increment comes from fees replacing gross home sales while fixed platform costs grow more slowly, an assumption that depends on viable independent fee volumes. The reinvestment corrections leave these operating margins intact. In the revised model, period-10 net investment per dollar of added revenue is **17.63% / 33.60% / 55.80%** in A/B/C, compared with **10.96% / 21.19% / 43.09%** in period 11 under the prescribed incremental-return formula. B’s transition relies on growth slowing and continuing access to matched property funding. No period-11 return is inferred from book invested capital. [Opendoor September 2026 Form 10-Q, inventory, unit economics and liquidity][Q], [Offerpad September 2026 Form 10-Q, financing and ancillary products][OPAD], [Independent audit script](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/04-refute-dcf.ps1)

## Corrections applied

**R1 | Reconcile terminal interest with actual opening debt.** The original model correctly computed period-11 owner cash flows of $62.05 million, $401.18 million and $33.06 million in A/B/C, including permitted net borrowing. Its Gordon projection then implicitly grew interest on the period-10 debt balance at 2.5%, even though the borrowings it credited implied a different debt roll-forward. B illustrates the gap. It opens period 11 with $712 million of corporate debt and draws $78.85 million during the year. It therefore opens period 12 with **$790.85 million**, versus **$729.80 million** implied by growing the original opening balance at 2.5%. [Opendoor September 2026 Form 10-Q, Note 5][Q], [Independent audit script](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/04-refute-dcf.ps1)

I keep the prescribed period-11 `L × net investment` and the Gordon component. I reconcile corporate interest through a separate terminal adjustment. With opening debt `D`, initial terminal draw `B₁₁`, corporate rate `i` and normalized tax `t`, the adjustment at the end of period 10 is:

\[
(D-B_{11}/g)\, i(1-t)\left[\frac{1}{r-g}-\frac{1}{r}\right].
\]

The audit verified the expression against 650 years of individually rolled debt, opening-balance interest and discounted cash flows. At this step the adjustment is **−$71.21 million in A, −$507.34 million in B and −$71.72 million in C** at the end of period 10. The same method corrects the no-new-borrowing case, in which carried debt remains flat in the terminal years. It leaves the long-term availability of the model’s prescribed borrowing conditional. [Independent audit script](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/04-refute-dcf.ps1)

**R2 | Include software compensation in economic capex.** The Model forecast uses cash capex and charges expensed SBC in earnings. The company separately capitalized $4 million in FY2025 and $6 million in nine months 2026, compared with $3 million in the prior nine months. Thus the trailing run rate was **$7 million of capitalized SBC on $16 million of cash capex**. With a fixed share count and continued internally developed software investment, treating that component as zero leaves an owner-funded cost out of reinvestment. I add **43.75% of projected cash capex** as an economic capex allowance in periods 1–10, retain aggregate modeled D&A and roll the added investment through assets, corporate borrowing and owner cash flow. Period-10 economic capex becomes **$54.63 million / $96.31 million / $31.63 million**. The allowance is a run-rate judgment, since forecast cash-versus-stock funding is unreported. Historical cash and the pre-valuation cash bridge remain cash measures. The terminal reinvestment formula already sets total economic investment. [Opendoor FY2025 Form 10-K, cash flow supplemental disclosures, p. 80][K], [Opendoor September 2026 Form 10-Q, cash flow supplemental disclosures, p. 8][Q]

**R3 | Value the remaining forecast-generated federal losses as a finite shield.** The original model used these losses during periods 1–10, then assigned zero value to remaining usable losses when both A and C forecast positive income. Section 172 permits the modeled post-2017 loss vintages to carry forward, generally subject to the 80% taxable-income limit. I preserve normalized terminal taxes and discount only the finite cash savings from the forecast-generated pool, using the corrected interest path and the existing tax assumptions. The present value is **$11.11 million in A, zero in B and $25.19 million in C**. Legacy attributes outside the explicit forecast, state carryforwards and credits receive zero additional value. Actual use remains conditional on taxable earnings and continued eligibility. [26 U.S.C. §172(a) and (b)(1)(A)][NOL], [Opendoor FY2025 Form 10-K, Note 14 and Item 1A, ownership-change limitations][K]

After all corrections, period-11 NOPAT remains **$104.80 million / $445.87 million / $42.87 million**. The respective investment amounts of **$28.05 million / $85.74 million / $11.48 million** equal `g / R × NOPAT`. Corrected period-10 net operating assets independently reconcile to debt plus economic equity at **$1,276.321 million** in A, **$1,628.749 million** in B and **$374.324 million** in C. The D and E waterfalls still produce nominal common residuals of **−$160.648 million** at period 1 and **$228.359 million** at period 2. [Independent audit script](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/04-refute-dcf.ps1)

## Findings

Effects are sequential changes to the floored probability-weighted value, in USD per share.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The terminal extrapolation credits the prescribed borrowing while charging an interest path inconsistent with the resulting opening corporate debt. [Model and independent audit](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261130T211348Z-d92f/workings/04-refute-dcf.ps1) | Confirmed, applied | −$0.032532 |
| R2 | Assumption | The cash-capex forecast omits the recurring stock-compensation component of software investment under the fixed-share convention. [FY2025 Form 10-K, p. 80][K], [September 2026 Form 10-Q, p. 8][Q] | Confirmed, applied | −$0.018310 |
| R3 | Assumption | A and C can use remaining modeled post-2017 federal losses after period 10 under the same forecast tax assumptions. [26 U.S.C. §172(a) and (b)][NOL] | Confirmed, applied | +$0.000000 |
| R4 | Calculation error | The objection to the filed baseline, discount inputs, weights, period-1 timing, balance sheets and `g / R` reinvestment did not reproduce. [Treasury November 30 row][UST], [Damodaran November ERP][ERP], [September 2026 Form 10-Q][Q] | Rejected | — |
| R5 | Assumption | The regulatory and financing record does not show a missing outcome, duplicate cause or reason to change a probability. [Public Law 119-101, §1001][ROAD], [Treasury proposed rule][TREAS], [November Form 424B5][ATM] | Rejected | — |
| R6 | Assumption | Comparable evidence does not establish that Offerpad has replicated Opendoor’s historical dataset or invalidate B’s conditional return premium. [Opendoor FY2025 Form 10-K, Pricing and Data][K], [Offerpad Q3 Form 10-Q, SCOUT][OPAD], [NVR FY2025 Form 10-K][NVR] | Rejected | — |
| R7 | Assumption | The latest filings do not establish a superior current diluted denominator, November cash balance or recovery basis. [September 2026 Form 10-Q, cover and Notes 3–5 and 10][Q], [November Form 424B5, The Offering and Dilution][ATM] | Rejected | — |

## Workings

The independent recomputation before corrections reproduces Model. The last column includes all applied findings. Parentheses show an unfloored value where it differs from the floor.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $0.0000 (−$0.0228) | $0.0000 (−$0.1221) |
| B | $3.4177 | $3.0788 |
| C | $0.0000 (−$0.6549) | $0.0000 (−$0.6991) |
| D | $0.0000 (−$0.1534) | $0.0000 (−$0.1534) |
| E | $0.1994 | $0.1994 |

## Sensitivities

USD per share after corrections, with negative unfloored results in parentheses. The no-new-borrowing column removes incremental corporate borrowing while retaining matched operating funding.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $0.0000 (−$0.0476) | $0.0000 (−$0.1810) | $0.0000 (−$0.2210) | $0.3083 |
| B | $3.7610 | $2.5691 | $2.8237 | $4.0819 |
| C | $0.0000 (−$0.6783) | $0.0000 (−$0.7139) | $0.0000 (−$0.7250) | $0.0000 (−$0.8876) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Disciplined Resale | 0.40 | $0.0000 |
| B | Underwriting Advantage | 0.15 | $3.0788 |
| C | Fee Pivot | 0.20 | $0.0000 |
| D | Financial Restructuring | 0.20 | $0.0000 |
| E | Solvent Runoff | 0.05 | $0.1994 |
| | **Probability-weighted value** | **1.00** | **$0.471784** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | A | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$0.02 → −$0.05 |
| R1 | B | 0.15 → 0.15 | $3.42 → $3.20 |
| R1 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$0.65 → −$0.69 |
| R2 | A | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$0.05 → −$0.13 |
| R2 | B | 0.15 → 0.15 | $3.20 → $3.08 |
| R2 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$0.69 → −$0.73 |
| R3 | A | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$0.13 → −$0.12 |
| R3 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$0.73 → −$0.70 |

[K]: https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm
[Q]: https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm
[EARN]: https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm
[UST]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[ERP]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[ACCT]: https://accountable.opendoor.com/
[ROAD]: https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm
[TREAS]: https://www.govinfo.gov/content/pkg/FR-2026-10-23/html/2026-21675.htm
[ATM]: https://www.sec.gov/Archives/edgar/data/1801169/000114036126045884/ny20086551x1_424b5.htm
[CNML]: https://help.opendoor.com/selling/cash-now-more-later/what-is-cash-now-more-later
[LIST]: https://help.opendoor.com/selling/listing-option/how-listing-with-opendoor-works
[Z22]: https://www.sec.gov/Archives/edgar/data/1617640/000161764023000010/z-20221231.htm
[OPAD]: https://www.sec.gov/Archives/edgar/data/1825024/000119312526443850/opad-20260930.htm
[NVR]: https://www.sec.gov/Archives/edgar/data/906163/000090616326000018/nvr-20251231.htm
[ZPART]: https://investor.opendoor.com/news-releases/news-release-details/zillow-opendoor-announce-multi-year-partnership
[FANNIE]: https://www.fanniemae.com/about-us/what-we-do/pilot-transparency
[NOL]: https://www.govinfo.gov/content/pkg/USCODE-2024-title26/html/USCODE-2024-title26-subtitleA-chap1-subchapB-partVI-sec172.htm