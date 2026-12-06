# FISV — Model

**Valuation date:** 2026-10-29 (America/Chicago, read from the shell). **Security:** Fiserv, Inc. common stock, $0.01 par value, Nasdaq ticker FISV. **Units:** USD millions except per-share values, ratios and dates. Periods are twelve months from the valuation date: P1 ends 2027-10-28 and P10 ends 2036-10-28. Figures labeled “fact” come from filings; “derived” figures are reproduced arithmetic; all forecasts and fair values are judgments.

## Finding

The five representative outcome values are **$149.20, $99.27, $64.65, $19.95 and $0.00 per share**. At Weigh’s unchanged probabilities, the **probability-weighted scenario value is $81.69 per share**. It is a scenario value, not a statistical expectation and not a market-price comparison.

New model evidence does **not** change an outcome or probability, but it exposes a financing contradiction that later review must retain: with debt held at the pro-forma known balance and no net borrowing, the simple debt/(EBIT+D&A) proxy reaches 3.90× in O3 and 8.10× in O4. The filed covenant is not this proxy—it permits non-cash and other adjustments—but O4 in particular may become O5 if refinancing or a non-distress amendment is unavailable. Under the ordered partition, an actual qualifying waiver, coercive exchange, missed payment or restructuring overrides O4 and assigns O5.

Two paths satisfy another outcome’s raw conditions. **O1 also satisfies O2’s P10 repair, growth and cash-margin tests**, but O1 is tested first and therefore controls. **O5 provisionally satisfies O4 before P4**, but distress is absorbing and overrides erosion. These are findings from the schedules, not reasons to relabel or reweight the outcomes.

Terminal normalization makes P10 owner-cash margins in O2/O3 **13.7%/10.2%**, below Weigh’s general 19%–22%/16%–20% sizing ranges. This is not contrary sourced evidence and does not change the outcomes: O2 is within range in P8–P9 and passes its 18% aggregate test; O3 is within range through P7. The later drop is the explicit cost of replacing amortizing assets and normalizing advance/working-capital investment before terminal value, rather than capitalizing pre-fade cash margins forever.

## Evidence and calculation basis

Sources were retrieved 2026-10-29, 19:34–19:43 CDT.

- **S1 — SEC/Fiserv, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm),** Part II, pp. 37–51 and Notes 5, 6, 10, 21 and 24. The cash-flow table reports 2025 D&A of $3,207m, SBC of $357m and net working-capital movement; liquidity discussion reports $1,763m capex and $636m net merchant/settlement advances (HTML lines 1190–1221). The performance-obligation table is at Note 4, HTML lines 2123–2134.
- **S2 — SEC/Fiserv, [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm),** cover; pp. 1–3; Notes 1, 5, 6, 10, 13–15 and 18; MD&A pp. 40–49. The June balance sheet is at HTML lines 211–259; Q2 segment revenue and income at lines 1232–1256; D&A/capex at lines 1440–1455; debt/revolver/covenant at lines 834–915 and 1925–1930; available cash at lines 1951–1957; shares at lines 1155–1166.
- **S3 — SEC/Fiserv, [Q2 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/798354/000079835426000028/fisvq226earningsrelease.htm),** pp. 1–2 and 9–10. It reports Q2 organic revenue −5%, adjusted margin 31.8%, H1 FCF $1.36bn, 2026 organic guidance −1% to 0%, and GAAP-revenue guidance −1.5% to −0.5% (HTML lines 38–62 and 642–653).
- **S4 — SEC/Fiserv, [2026 Investor Day transcript filed as DEFA14A](https://investors.fiserv.com/static-files/af17ec6f-4ca7-4261-804c-2fb24b9d2430),** pp. 18–20 and 29. Management’s forward statements are 2026–2029 adjusted-revenue CAGR 4%–6%, Merchant 6%–8%, Financial 2%–4%, Clover 15%–20%, adjusted margin above 37% by 2029, approximately 90% cash conversion and 2.5× leverage (PDF lines 772–909 and 1274–1280). These are targets, not facts that they will occur.
- **S5 — Fiserv, [Flagstar selects Finxact](https://fiserv.gcs-web.com/news-releases/news-release-details/fiserv-and-flagstar-bank-announce-strategic-core-banking),** 2026-08-17, paras. 1–8; **S6 — Fiserv, [Western Alliance agent-bank partnership](https://fiserv.gcs-web.com/news-releases/news-release-details/fiserv-and-western-alliance-bank-form-strategic-alliance-power),** 2026-03-17, paras. 1–6; **S7 — Fiserv, [Commerce Hub global availability](https://investors.fiserv.com/news-releases/news-release-details/fiserv-simplifies-cross-border-commerce-commerce-hubtm),** 2026-10-19, body. These signed/live items support the O1/O2 drivers but disclose no complete P1 revenue amount.
- **S8 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve),** 2026-10-29 row, 10-year column: 4.98%. **S9 — Aswath Damodaran, [Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm),** newest monthly observation available at the cutoff, 2026-10-01, trailing-12-month adjusted-payout series: 4.20%.
- **S10 — Quartr transcript carried by StockAnalysis, [Fiserv Q2 2026 earnings call](https://stockanalysis.com/stocks/fisv/transcripts/660515-q2-2026/),** prepared remarks and Q&A, especially the Q3/Q4 cadence and delayed-implementation discussion. This is a management-statement transcript, not audited filing evidence; it is used only to time P1, not to prove that the ramp occurs.

No Q3 filing existed at the cutoff; it was scheduled after the valuation date. The last filed balance sheet is therefore 2026-06-30. The model applies only the disclosed 2026-07-01 retirement of $47m face amount for $38m cash: debt becomes **$27,839m derived**; it does not invent the undisclosed Q3 cash/debt roll-forward [S2, Note 10, HTML lines 890–893]. Cash generated or spent between June 30 and October 29 is not counted as a future receipt. The known July payment is reflected only in the pro-forma debt; cash remains non-excess.

The mandated rate, with no intermediate rounding, is:

```text
r = Treasury 10-year decimal + implied ERP decimal
  = 0.0498 + 0.0420
  = 0.0918 = 9.18%
```

PowerShell’s known test returned `2 + 3 = 5`. Each discount factor was built by repeated multiplication by `1.0918`; no power function was used. The reproducible calculation file is [model_calc.ps1](./model_calc.ps1), and its raw output is [model_calc_output.txt](./model_calc_output.txt).

## Common starting point and accounting choices

- **Starting TTM facts/derived amounts:** revenue $20,866m; Merchant $10,105m; Financial $9,352m; Corporate/Other $1,409m; common NI $2,801m; D&A $3,316m; capex $1,905m; working-capital investment $(551)m, a release; other identified reinvestment $(203)m, a release; SBC $377m, already expensed. The mechanical TTM owner-cash margin is 23.80%, but the combined $754m release makes it non-normal. The five-year mean working-capital investment is $499.6m, and FY2025 other advance investment was $636m; using both produces the conservative 14.74% normalized sensitivity. FY2025’s complete bridge was 20.19% [S1–S2].
- **Owner cash:** `common NI + D&A − cash capex − working-capital investment − other identified reinvestment`. SBC is never added back. Equity-method income is excluded because no separately valued affiliate asset is added.
- **Income statement:** revenue is built from Merchant volume×yield, Financial accounts/transactions×price/mix, and Corporate/Other growth. GAAP EBIT equals revenue×the outcome margin. Net interest is fixed at the derived TTM $1,514m; other expense is a $60m judgment; tax is 19.0% in P1, 19.5% in P2 and 20.0% thereafter unless losses eliminate the modeled benefit; $10m NCI is deducted while profitable.
- **Financing:** no acquisition, dividend, debt issuance or repayment is a separate forecast item. Known debt of $27,839m is refinanced at unchanged net principal; fixed interest therefore counts debt once through common NI. Positive owner cash is treated as distributable; negative owner cash is funded by owners at `r`, without new shares, and is discounted like any other flow.
- **Shares and assets:** 532.866721m diluted shares are fixed. This equals 531.766721m cover shares at 2026-07-31 plus 1.1m Q2 common equivalents [S2, cover and Note 15]. Research counted **$0 excess cash** because the $600m minimum operating-balance judgment exceeds both $589m pro-forma total cash after the known July payment and the $245m available balance at June 30. Candidate alliance/equity holdings lack a supported separable fair value and remain excluded rather than counted twice.
- **Operating balance sheet:** the narrow opening invested-capital amount is a derived $52,793m: AR 3,909 + prepaid/other current assets 3,077 + PP&E 3,328 + customer relationships 4,588 + other intangibles 5,124 + goodwill 37,524 + contract costs 1,029 − AP/other current liabilities 4,707 − current contract liabilities 819 − long-term contract liabilities 260. Cash, settlement balances (net to zero), held-for-sale items, investments, debt, deferred taxes and unallocated other long-term items are excluded. Invested capital and book equity roll by `capex − D&A + WC investment + other reinvestment`; opening common equity is the filed $26,904m [S2, pp. 2–3].

## Assumption register

| Assumption | Definition / units | Period and value | Outcomes | Evidence, derivation and uncertainty |
|---|---|---|---|---|
| Segment base | TTM revenue, $m | Merchant 10,105; Financial 9,352; Corporate 1,409 | All | Derived from FY2025 + H1 2026 − H1 2025 [S1–S2]. |
| Merchant driver | Active volume/GPV plus yield/attach | P1 volume/yield: O1 6.5%/1.0%; O2 4.5%/0.5%; O3 1.5%/0%; O4 −2.0%/−0.5%; O5 −3.0%/−0.5%. Full annual values are embedded in the schedules. | By ID | Judgment anchored to H1 Merchant −1%, management’s 6%–8% medium target, Clover’s 15%–20% target and the outcome mechanisms [S2–S4]. Highest uncertainty is attrition versus VAS attach. |
| Financial driver | Accounts/transactions plus price/mix | P1 accounts/price: O1 3.0%/1.0%; O2 2.0%/0.5%; O3 0%/0%; O4 −3.0%/−0.5%; O5 −4.0%/−0.5% | By ID | Judgment anchored to H1 Financial −6% GAAP/−7% organic, company’s 2%–4% medium target and named Finxact/agent-bank wins [S2, S4–S6]. |
| GAAP operating margin | Consolidated EBIT/revenue | P1: 25.0%, 24.0%, 22.5%, 19.5%, 18.5%; outcome schedules fade to 32.5%, 29.0%, 23.5%, 10.5%, or event | By ID | Judgment from 2021–2025 GAAP margins 14.1%–28.7%, TTM 22.3%, Q2 GAAP 19.2%, disclosed transformation costs, and non-GAAP targets [S1–S4]. Adjusted and GAAP margins are not treated as interchangeable. |
| D&A | Total D&A/revenue, including acquisition amortization | P1 15.5%–16.0%; fades to 8.0%–10.0% by P10 | All | Five-year history fell from 20.0% to 15.1%; TTM 15.9%. Acquisition amortization runs off without new acquisitions [S1–S2]. Timing is uncertain. |
| Cash capex | Cash capex/revenue | P1 8.0%–9.5%; P10 6.5%–8.5% | All | Five-year 7.1%–8.3%, TTM 9.1%; Q2 annualized $1,992m. Management expected 2026 stability then leverage [S1–S4]. O5 remediation is higher. |
| Working capital | Annual signed cash investment/revenue | P1 2.4%, 2.4%, 1.5%, 0.5%, 1.0%; outcome-specific fade/release | By ID | Five-year cash investment $495m, $744m, $912m, $338m, $9m; TTM was a $551m release. Forecasts normalize rather than perpetuate the release [S1–S2]. |
| Other reinvestment | Merchant/settlement advances and identified operating reinvestment/revenue | P1 2.5%, 2.5%, 2.5%, 2.5%, 4.0%; P10 3.5%, 4.0%, 4.0%, 4.0%, event | By ID | FY2025 advances were $636m; H1 2026 introduced third-party receivable sales. Presentation and funding can move between operating, investing and financing cash flow, so this is a material judgment [S1; S2 Note 1, HTML lines 418–421]. |
| SBC | Expense/revenue | P1 1.8%; fades to 1.4%–1.5% | All | TTM 1.81%; $515m unrecognized award cost over 1.9 years. It remains inside EBIT/NI and is not added back [S2 Note 13]. |
| Tax | Tax/pre-tax income | 19.0% P1; 19.5% P2; 20.0% P3–P10; no loss benefit in O5 P3–P4 | All | Q2 effective 20.2%; H1 13.2% was reduced by a $293m valuation-allowance release. Investor Day medium adjusted target was 21%–22%, making 20% mildly favorable [S2 Note 14; S4 p.20]. |
| Interest / debt | Net interest, debt, $m | 1,514 annually; 27,839 fixed/refinanced | All going concerns | TTM interest is derived; debt is June carrying debt 27,886 less known July face retirement 47. Exact Q3 refinancing is missing [S2 Note 10]. |
| Terminal growth `g` | Perpetual nominal owner-cash growth | O1 2.2%; O2 2.0%; O3 1.5%; O4 0%; O5 none | By ID | Judgment. Each is within about two points of P10 revenue growth and below management’s medium target. Platform excess growth is not perpetuated. |
| Terminal recovery | Existing common recovery after event | O5 $0 | O5 | Judgment: the P4 path has negative EBIT, $27.839bn senior debt and required owner funding. Processing assets may retain enterprise value, but evidence does not support recovery to existing common after creditors. |
| Discount and shares | Common-equity `r`; diluted shares | 9.18%; 532.866721m fixed | All | Mandated rate from S8–S9; shares from S2. No buyback accretion. |

## Period 1 construction and cross-check

P1 is not a fiscal year. It comprises **64 days from 2026-10-29 through 2026-12-31**, **273 days from 2027-01-01 through 2027-09-30**, and **28 days from 2027-10-01 through 2027-10-28**. The first component applies management’s Q4 mid-single-digit cadence to the TTM daily revenue base; the remaining 301 days apply each outcome’s 2027 drivers [S10]. This is a judgment because no 2027 guidance or quarterly contract-revenue schedule existed.

| Outcome | Remaining 2026 guided stub | 2027 Q1–Q3 | 2027 October stub | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 3,841.6 | 16,488.3 | 1,691.1 | 22,021.0 |
| O2 | 3,841.6 | 16,126.4 | 1,654.0 | 21,622.0 |
| O3 | 3,841.6 | 15,584.9 | 1,598.5 | 21,025.0 |
| O4 | 3,841.6 | 14,916.5 | 1,529.9 | 20,288.0 |
| O5 | 3,841.6 | 14,741.4 | 1,511.9 | 20,095.0 |

Common comparison anchors are: calendar-2026 GAAP-revenue guidance midpoint **$20,981m derived** (`$21,193m FY2025 × 99%`); Q2 revenue annualized **$21,168m** (`$5,292m × 4`); Q2 GAAP margin excluding only the disclosed 3.5-point One Fiserv transformation cost **22.7% derived** (`19.2% + 3.5%`); annualized D&A **$3,480m**; annualized capex **$1,992m**; and Q2 tax **20.2%** [S2–S3]. Management provided no GAAP margin or D&A forecast. The medium targets are adjusted measures and not substituted for GAAP.

Every P1 GAAP margin is more than 10% below the stated >37% adjusted-margin target because the target is for 2029, excludes recurring acquisition amortization and specified charges, and is not a P1 GAAP target. O1/O2 forecast a multi-year ramp toward it; O3–O5 explicitly fail it. This basis-and-date difference is why the table does not force a 37% GAAP margin into P1.

### O1 P1 check

| Metric | Outcome | Guidance | Latest-quarter annualized/run rate excluding disclosed one-off | P1 target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 22,021 | 20,981 midpoint | 21,168 | 4%–6% medium adjusted growth; named Finxact/Commerce Hub clients, no disclosed dollar amount |
| GAAP operating margin | 25.0% | No GAAP guide | 22.7% | >37% adjusted by 2029 |
| Capex | 1,982 / 9.0% | Stable near 2025’s ~8% | 1,992 / 9.4% | Leverage after 2026 |
| D&A | 3,413 / 15.5% | None | 3,480 / 16.4% | None |
| Tax | 19.0% | 19.5% anticipated annual rate | 20.2% | 21%–22% medium adjusted |

O1 revenue is 5.0% above the 2026 guidance midpoint, exceeding the 2% explanation threshold, because the forecast period is mostly 2027 and assumes two live platform engines scale; it is within the 4%–6% first-year equivalent target band. Its margin is 10.1% above the 22.7% ex-transformation run rate (just over the 10% threshold), reflecting volume operating leverage and Elevate; that is an outcome condition, not a sourced fact.

### O2 P1 check

| Metric | Outcome | Guidance | Latest-quarter annualized/run rate excluding disclosed one-off | P1 target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 21,622 | 20,981 midpoint | 21,168 | 4%–6% medium target and delayed contracted implementations; no dollar amount |
| GAAP operating margin | 24.0% | No GAAP guide | 22.7% | >37% adjusted by 2029 |
| Capex | 1,903 / 8.8% | Stable near 2025’s ~8% | 1,992 / 9.4% | Leverage after 2026 |
| D&A | 3,395 / 15.7% | None | 3,480 / 16.4% | None |
| Tax | 19.0% | 19.5% anticipated | 20.2% | 21%–22% medium adjusted |

O2 revenue is 3.1% above the calendar-2026 guide midpoint because 82.5% of P1 falls in 2027 and the mechanism assumes delayed signed work converts. It is only 2.1% above the latest revenue run rate.

### O3 P1 check

| Metric | Outcome | Guidance | Latest-quarter annualized/run rate excluding disclosed one-off | P1 target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 21,025 | 20,981 midpoint | 21,168 | Below 4%–6% medium target |
| GAAP operating margin | 22.5% | No GAAP guide | 22.7% | Below >37% adjusted target |
| Capex | 1,682 / 8.0% | Stable near 2025’s ~8% | 1,992 / 9.4% | Leverage after 2026 |
| D&A | 3,322 / 15.8% | None | 3,480 / 16.4% | None |
| Tax | 19.0% | 19.5% anticipated | 20.2% | 21%–22% medium adjusted |

O3 capex is 15.6% below the annualized Q2 dollar run rate, exceeding the 10% threshold. The cash-harvest mechanism deliberately returns capex to 8.0% of revenue—the 2025 historical level—while accepting low growth; it does not assume the medium revenue target.

### O4 P1 check

| Metric | Outcome | Guidance | Latest-quarter annualized/run rate excluding disclosed one-off | P1 target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 20,288 | 20,981 midpoint | 21,168 | Fails 4%–6% medium target |
| GAAP operating margin | 19.5% | No GAAP guide | 22.7% | Fails >37% adjusted target |
| Capex | 1,826 / 9.0% | Stable near 2025’s ~8% | 1,992 / 9.4% | Required remediation prevents leverage |
| D&A | 3,246 / 16.0% | None | 3,480 / 16.4% | None |
| Tax | 19.0% | 19.5% anticipated | 20.2% | 21%–22% medium adjusted |

O4’s 19.5% margin is 14.1% below the 22.7% ex-transformation run rate, exceeding the 10% threshold. That difference is the outcome’s defining lost high-margin license/data revenue, customer displacement and remediation mechanism; it is not a uniform downside haircut.

### O5 P1 check

| Metric | Outcome | Guidance | Latest-quarter annualized/run rate excluding disclosed one-off | P1 target or signed-contract evidence |
|---|---:|---:|---:|---|
| Revenue | 20,095 | 20,981 midpoint | 21,168 | Fails 4%–6% medium target |
| GAAP operating margin | 18.5% | No GAAP guide | 22.7% | Fails >37% adjusted target |
| Capex | 1,909 / 9.5% | Stable near 2025’s ~8% | 1,992 / 9.4% | Remediation requirement, not target |
| D&A | 3,175 / 15.8% | None | 3,480 / 16.4% | None |
| Tax | 19.0% | 19.5% anticipated | 20.2% | No medium target assumed |

O5’s 18.5% margin is 18.5% below the ex-transformation run rate, while capex at 9.5% of revenue is about 14% above 2025’s approximately 8.3% ratio. The model couples operating loss with required service, cyber and platform remediation; cutting that capex to meet the target would understate the causal route to distress.

## Owner-cash bridges at P1

Rounded rows may differ by $1m from the unrounded calculation.

| ID | Common NI | + D&A | − Capex | − WC investment | − Other reinvestment | = Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,174 | 3,413 | (1,982) | (529) | (551) | 3,527 | 16.0% |
| O2 | 2,918 | 3,395 | (1,903) | (519) | (541) | 3,351 | 15.5% |
| O3 | 2,547 | 3,322 | (1,682) | (315) | (526) | 3,346 | 15.9% |
| O4 | 1,920 | 3,246 | (1,826) | (101) | (507) | 2,731 | 13.5% |
| O5 | 1,726 | 3,175 | (1,909) | (201) | (804) | 1,988 | 9.9% |

## O1 — Platform flywheel (14%): $149.20 per share

The representative path has Merchant volume/attach and Financial account/platform ramps lift revenue to $38.2bn. P8 and P9 organic growth exceed 6%; P8–P10 aggregate owner-cash margin is 22.0%, so the P10 O1 test passes. The P10 decline in margin and normalization of reinvestment explicitly fade outcome-dependent platform excess returns before terminal value.

**Income schedule.** Interest is $1,514m and other expense $60m in every period; tax shown is the modeled provision. Common NI is after both items, tax and NCI.

| P | End | Merchant | Financial | Corp. | Revenue | Growth | EBIT margin | EBIT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-28 | 10,869 | 9,729 | 1,423 | 22,021 | 5.5% | 25.0% | 5,505 | 747 | 3,174 |
| 2 | 2028-10-28 | 11,856 | 10,219 | 1,440 | 23,516 | 6.8% | 28.0% | 6,584 | 977 | 4,023 |
| 3 | 2029-10-28 | 13,053 | 10,837 | 1,462 | 25,352 | 7.8% | 31.0% | 7,859 | 1,257 | 5,018 |
| 4 | 2030-10-28 | 14,304 | 11,493 | 1,484 | 27,281 | 7.6% | 33.0% | 9,003 | 1,486 | 5,933 |
| 5 | 2031-10-28 | 15,500 | 12,106 | 1,506 | 29,112 | 6.7% | 34.5% | 10,044 | 1,694 | 6,766 |
| 6 | 2032-10-28 | 16,639 | 12,691 | 1,524 | 30,855 | 6.0% | 35.5% | 10,953 | 1,876 | 7,493 |
| 7 | 2033-10-28 | 17,743 | 13,278 | 1,542 | 32,564 | 5.5% | 36.0% | 11,723 | 2,030 | 8,109 |
| 8 | 2034-10-28 | 18,902 | 14,121 | 1,561 | 34,583 | 6.2% | 36.5% | 12,623 | 2,210 | 8,829 |
| 9 | 2035-10-28 | 20,098 | 15,016 | 1,576 | 36,691 | 6.1% | 36.0% | 13,209 | 2,327 | 9,298 |
| 10 | 2036-10-28 | 21,005 | 15,589 | 1,592 | 38,186 | 4.1% | 32.5% | 12,410 | 2,167 | 8,659 |

**Owner cash and operating balance sheet.** `Owner fund` is the capital contribution required when owner cash is negative; positive owner cash is distributable. The debt/EBITDA column is a simple risk proxy, not the legal covenant measure.

| P | D&A | Capex | WC inv. | Other inv. | SBC exp. | Owner cash | Margin | Invested capital | Book equity | Owner fund | Debt/EBITDA | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,413 | 1,982 | 529 | 551 | 396 | 3,527 | 16.0% | 52,441 | 26,552 | 0 | 3.12× | 3,230 |
| 2 | 3,410 | 2,116 | 541 | 588 | 423 | 4,188 | 17.8% | 52,276 | 26,387 | 0 | 2.79× | 3,513 |
| 3 | 3,423 | 2,231 | 558 | 583 | 431 | 5,069 | 20.0% | 52,225 | 26,336 | 0 | 2.47× | 3,895 |
| 4 | 3,410 | 2,319 | 573 | 600 | 464 | 5,851 | 21.4% | 52,307 | 26,418 | 0 | 2.24× | 4,118 |
| 5 | 3,348 | 2,387 | 582 | 582 | 466 | 6,562 | 22.5% | 52,511 | 26,622 | 0 | 2.08× | 4,230 |
| 6 | 3,240 | 2,468 | 555 | 555 | 494 | 7,154 | 23.2% | 52,850 | 26,961 | 0 | 1.96× | 4,224 |
| 7 | 3,191 | 2,540 | 521 | 488 | 488 | 7,751 | 23.8% | 53,209 | 27,320 | 0 | 1.87× | 4,191 |
| 8 | 3,182 | 2,698 | 450 | 346 | 519 | 8,518 | 24.6% | 53,520 | 27,631 | 0 | 1.76× | 4,219 |
| 9 | 3,229 | 2,862 | 440 | 367 | 550 | 8,858 | 24.1% | 53,960 | 28,071 | 0 | 1.69× | 4,018 |
| 10 | 3,246 | 3,246 | 573 | 1,337 | 573 | 6,750 | 17.7% | 55,869 | 29,980 | 0 | 1.78× | 2,805 |

**Partition tests.** `M3` is the trailing-three-period aggregate owner-cash margin (uses available periods before P3). Only P10 assigns the final outcome; `pass` shows the O1 economic test at that date’s information set.

| P | D | A | R | E | G | M3 | O1 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | 5.5% | 16.0% | 0 |
| 2 | 0 | 0 | 1 | 0 | 6.8% | 16.9% | 0 |
| 3 | 0 | 1 | 1 | 0 | 7.8% | 18.0% | 0 |
| 4 | 0 | 1 | 1 | 0 | 7.6% | 19.8% | 0 |
| 5 | 0 | 1 | 1 | 0 | 6.7% | 21.4% | 0 |
| 6 | 0 | 1 | 1 | 0 | 6.0% | 22.4% | 1 |
| 7 | 0 | 1 | 1 | 0 | 5.5% | 23.2% | 0 |
| 8 | 0 | 1 | 1 | 0 | 6.2% | 23.9% | 0 |
| 9 | 0 | 1 | 1 | 0 | 6.1% | 24.2% | 1 |
| 10 | 0 | 1 | 1 | 0 | 4.1% | 22.0% | **1** |

**Valuation:** PV of P1–P10 owner cash $38,442.4m + PV of terminal value $41,063.9m = $79,506.3m equity, or **$149.20/share**. The unfloored and reported values are identical. At 8.18%/10.18%, value is **$174.54/$130.15**.

## O2 — Operational repair (40%): $99.27 per share

The representative path converts delayed work and stabilizes service without a broad platform flywheel. Revenue reaches $29.5bn; R is true, P8–P10 growth is above 2% in all three periods and aggregate owner-cash margin is 18.3%. O1 fails because A is false and growth never reaches its threshold.

**Income schedule.** Interest is $1,514m and other expense $60m each period.

| P | End | Merchant | Financial | Corp. | Revenue | Growth | EBIT margin | EBIT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-28 | 10,613 | 9,587 | 1,423 | 21,622 | 3.6% | 24.0% | 5,189 | 687 | 2,918 |
| 2 | 2028-10-28 | 11,210 | 9,885 | 1,437 | 22,533 | 4.2% | 26.0% | 5,858 | 835 | 3,439 |
| 3 | 2029-10-28 | 11,841 | 10,243 | 1,452 | 23,536 | 4.5% | 28.0% | 6,590 | 1,003 | 4,003 |
| 4 | 2030-10-28 | 12,448 | 10,614 | 1,466 | 24,528 | 4.2% | 29.5% | 7,236 | 1,132 | 4,519 |
| 5 | 2031-10-28 | 13,011 | 10,965 | 1,481 | 25,457 | 3.8% | 30.5% | 7,764 | 1,238 | 4,942 |
| 6 | 2032-10-28 | 13,534 | 11,296 | 1,496 | 26,325 | 3.4% | 31.0% | 8,161 | 1,317 | 5,259 |
| 7 | 2033-10-28 | 14,037 | 11,636 | 1,511 | 27,183 | 3.3% | 31.2% | 8,481 | 1,381 | 5,516 |
| 8 | 2034-10-28 | 14,515 | 11,975 | 1,523 | 28,013 | 3.1% | 33.0% | 9,244 | 1,534 | 6,126 |
| 9 | 2035-10-28 | 14,982 | 12,299 | 1,535 | 28,815 | 2.9% | 32.5% | 9,365 | 1,558 | 6,223 |
| 10 | 2036-10-28 | 15,402 | 12,583 | 1,547 | 29,532 | 2.5% | 29.0% | 8,564 | 1,398 | 5,582 |

**Owner cash and operating balance sheet.**

| P | D&A | Capex | WC inv. | Other inv. | SBC exp. | Owner cash | Margin | Invested capital | Book equity | Owner fund | Debt/EBITDA | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,395 | 1,903 | 519 | 541 | 389 | 3,351 | 15.5% | 52,361 | 26,472 | 0 | 3.24× | 3,069 |
| 2 | 3,335 | 1,960 | 518 | 541 | 406 | 3,754 | 16.7% | 52,045 | 26,156 | 0 | 3.03× | 3,150 |
| 3 | 3,248 | 2,001 | 518 | 518 | 400 | 4,215 | 17.9% | 51,833 | 25,944 | 0 | 2.83× | 3,238 |
| 4 | 3,140 | 2,036 | 515 | 491 | 417 | 4,618 | 18.8% | 51,735 | 25,846 | 0 | 2.68× | 3,250 |
| 5 | 3,004 | 2,062 | 509 | 458 | 407 | 4,917 | 19.3% | 51,761 | 25,872 | 0 | 2.59× | 3,169 |
| 6 | 2,843 | 2,106 | 474 | 395 | 421 | 5,128 | 19.5% | 51,892 | 26,003 | 0 | 2.53× | 3,027 |
| 7 | 2,718 | 2,175 | 435 | 326 | 408 | 5,298 | 19.5% | 52,110 | 26,221 | 0 | 2.49× | 2,865 |
| 8 | 2,633 | 2,241 | 364 | 280 | 420 | 5,874 | 21.0% | 52,362 | 26,473 | 0 | 2.34× | 2,909 |
| 9 | 2,565 | 2,305 | 346 | 288 | 432 | 5,848 | 20.3% | 52,736 | 26,847 | 0 | 2.33× | 2,653 |
| 10 | 2,510 | 2,422 | 443 | 1,181 | 443 | 4,047 | 13.7% | 54,272 | 28,383 | 0 | 2.51× | 1,681 |

**Partition tests.**

| P | D | A | R | E | G | M3 | O2 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | 3.6% | 15.5% | 0 |
| 2 | 0 | 0 | 1 | 0 | 4.2% | 16.1% | 0 |
| 3 | 0 | 0 | 1 | 0 | 4.5% | 16.7% | 0 |
| 4 | 0 | 0 | 1 | 0 | 4.2% | 17.8% | 0 |
| 5 | 0 | 0 | 1 | 0 | 3.8% | 18.7% | 1 |
| 6 | 0 | 0 | 1 | 0 | 3.4% | 19.2% | 1 |
| 7 | 0 | 0 | 1 | 0 | 3.3% | 19.4% | 1 |
| 8 | 0 | 0 | 1 | 0 | 3.1% | 20.0% | 1 |
| 9 | 0 | 0 | 1 | 0 | 2.9% | 20.3% | 1 |
| 10 | 0 | 0 | 1 | 0 | 2.5% | 18.3% | **1** |

**Valuation:** PV of P1–P10 cash $29,012.3m + PV terminal $23,885.2m = $52,897.5m, or **$99.27/share**. Rate sensitivity at 8.18%/10.18% is **$114.22/$87.87**.

## O3 — Cash harvest (28%): $64.65 per share

Recurring processing holds revenue near flat while capex and the asset base run down. A, R and E remain false; the path fails the positive-growth tests and is assigned to the explicit residual even though P8–P10 owner-cash margin falls below 15%. E’s required displacement evidence is absent. The debt/EBITDA proxy reaches 3.90× in P10, a warning that a worse refinancing outcome would be O5.

**Income schedule.** Interest is $1,514m and other expense $60m each period.

| P | End | Merchant | Financial | Corp. | Revenue | Growth | EBIT margin | EBIT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-28 | 10,257 | 9,352 | 1,416 | 21,025 | 0.8% | 22.5% | 4,731 | 600 | 2,547 |
| 2 | 2028-10-28 | 10,410 | 9,399 | 1,423 | 21,232 | 1.0% | 23.0% | 4,883 | 645 | 2,654 |
| 3 | 2029-10-28 | 10,535 | 9,474 | 1,430 | 21,440 | 1.0% | 23.5% | 5,038 | 693 | 2,761 |
| 4 | 2030-10-28 | 10,641 | 9,569 | 1,437 | 21,647 | 1.0% | 24.0% | 5,195 | 724 | 2,887 |
| 5 | 2031-10-28 | 10,747 | 9,664 | 1,445 | 21,856 | 1.0% | 24.5% | 5,355 | 756 | 3,015 |
| 6 | 2032-10-28 | 10,855 | 9,761 | 1,452 | 22,067 | 1.0% | 24.8% | 5,473 | 780 | 3,109 |
| 7 | 2033-10-28 | 10,941 | 9,839 | 1,459 | 22,240 | 0.8% | 25.0% | 5,560 | 797 | 3,179 |
| 8 | 2034-10-28 | 11,029 | 9,918 | 1,466 | 22,413 | 0.8% | 24.8% | 5,558 | 797 | 3,178 |
| 9 | 2035-10-28 | 11,095 | 9,967 | 1,474 | 22,536 | 0.5% | 24.5% | 5,521 | 789 | 3,148 |
| 10 | 2036-10-28 | 11,151 | 10,017 | 1,481 | 22,649 | 0.5% | 23.5% | 5,322 | 750 | 2,989 |

**Owner cash and operating balance sheet.**

| P | D&A | Capex | WC inv. | Other inv. | SBC exp. | Owner cash | Margin | Invested capital | Book equity | Owner fund | Debt/EBITDA | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,322 | 1,682 | 315 | 526 | 378 | 3,346 | 15.9% | 51,994 | 26,105 | 0 | 3.46× | 3,064 |
| 2 | 3,185 | 1,656 | 297 | 488 | 382 | 3,397 | 16.0% | 51,251 | 25,362 | 0 | 3.45× | 2,850 |
| 3 | 3,044 | 1,608 | 279 | 450 | 364 | 3,469 | 16.2% | 50,543 | 24,654 | 0 | 3.44× | 2,665 |
| 4 | 2,901 | 1,559 | 260 | 411 | 368 | 3,558 | 16.4% | 49,872 | 23,983 | 0 | 3.44× | 2,504 |
| 5 | 2,754 | 1,530 | 219 | 372 | 350 | 3,648 | 16.7% | 49,239 | 23,350 | 0 | 3.43× | 2,352 |
| 6 | 2,604 | 1,501 | 199 | 353 | 353 | 3,661 | 16.6% | 48,687 | 22,798 | 0 | 3.45× | 2,161 |
| 7 | 2,446 | 1,446 | 178 | 334 | 334 | 3,668 | 16.5% | 48,198 | 22,309 | 0 | 3.48× | 1,983 |
| 8 | 2,286 | 1,457 | 157 | 336 | 336 | 3,514 | 15.7% | 47,861 | 21,972 | 0 | 3.55× | 1,740 |
| 9 | 2,073 | 1,465 | 135 | 338 | 338 | 3,283 | 14.6% | 47,726 | 21,837 | 0 | 3.67× | 1,489 |
| 10 | 1,812 | 1,472 | 113 | 906 | 340 | 2,309 | 10.2% | 48,406 | 22,517 | 0 | 3.90× | 960 |

**Partition tests.** `Residual pass` means no earlier ordered rule passes.

| P | D | A | R | E | G | M3 | Residual pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | 0.8% | 15.9% | 1 |
| 2 | 0 | 0 | 0 | 0 | 1.0% | 16.0% | 1 |
| 3 | 0 | 0 | 0 | 0 | 1.0% | 16.0% | 1 |
| 4 | 0 | 0 | 0 | 0 | 1.0% | 16.2% | 1 |
| 5 | 0 | 0 | 0 | 0 | 1.0% | 16.4% | 1 |
| 6 | 0 | 0 | 0 | 0 | 1.0% | 16.6% | 1 |
| 7 | 0 | 0 | 0 | 0 | 0.8% | 16.6% | 1 |
| 8 | 0 | 0 | 0 | 0 | 0.8% | 16.3% | 1 |
| 9 | 0 | 0 | 0 | 0 | 0.5% | 15.6% | 1 |
| 10 | 0 | 0 | 0 | 0 | 0.5% | 13.5% | **1** |

**Valuation:** PV of P1–P10 cash $21,769.5m + PV terminal $12,681.2m = $34,450.7m, or **$64.65/share**. Rate sensitivity is **$72.67/$58.37**.

## O4 — Franchise erosion (15%): $19.95 per share

Customer displacement overcomes switching costs. Revenue contracts every year, E is true, P6–P10 revenue compounds downward and P8–P10 owner-cash margin is 3.3%; O4 passes. The path’s financing is strained: the simple debt/EBITDA proxy exceeds 3.75× from P1 and reaches 8.10×. This is not automatically D because the filed covenant has broader adjustments, but the representative solvent path requires amendments/refinancing that do not themselves meet Weigh’s distress definition. If they do, O5 overrides and this value is too high.

**Income schedule.** Interest is $1,514m and other expense $60m each period.

| P | End | Merchant | Financial | Corp. | Revenue | Growth | EBIT margin | EBIT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-28 | 9,853 | 9,026 | 1,409 | 20,288 | −2.8% | 19.5% | 3,956 | 453 | 1,920 |
| 2 | 2028-10-28 | 9,559 | 8,667 | 1,409 | 19,635 | −3.2% | 18.0% | 3,534 | 382 | 1,568 |
| 3 | 2029-10-28 | 9,273 | 8,365 | 1,409 | 19,047 | −3.0% | 16.5% | 3,143 | 314 | 1,245 |
| 4 | 2030-10-28 | 9,043 | 8,115 | 1,409 | 18,566 | −2.5% | 15.0% | 2,785 | 242 | 959 |
| 5 | 2031-10-28 | 8,835 | 7,913 | 1,409 | 18,157 | −2.2% | 14.0% | 2,542 | 194 | 764 |
| 6 | 2032-10-28 | 8,659 | 7,716 | 1,409 | 17,784 | −2.1% | 13.0% | 2,312 | 148 | 580 |
| 7 | 2033-10-28 | 8,513 | 7,539 | 1,409 | 17,460 | −1.8% | 12.0% | 2,095 | 104 | 407 |
| 8 | 2034-10-28 | 8,385 | 7,389 | 1,409 | 17,183 | −1.6% | 11.5% | 1,976 | 80 | 312 |
| 9 | 2035-10-28 | 8,277 | 7,263 | 1,409 | 16,949 | −1.4% | 11.0% | 1,864 | 58 | 222 |
| 10 | 2036-10-28 | 8,194 | 7,155 | 1,409 | 16,758 | −1.1% | 10.5% | 1,760 | 37 | 138 |

**Owner cash and operating balance sheet.**

| P | D&A | Capex | WC inv. | Other inv. | SBC exp. | Owner cash | Margin | Invested capital | Book equity | Owner fund | Debt/EBITDA | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,246 | 1,826 | 101 | 507 | 365 | 2,731 | 13.5% | 51,981 | 26,092 | 0 | 3.87× | 2,502 |
| 2 | 3,043 | 1,865 | 39 | 491 | 353 | 2,216 | 11.3% | 51,334 | 25,445 | 0 | 4.23× | 1,859 |
| 3 | 2,857 | 1,809 | 0 | 457 | 324 | 1,835 | 9.6% | 50,743 | 24,854 | 0 | 4.64× | 1,410 |
| 4 | 2,692 | 1,671 | (37) | 408 | 316 | 1,609 | 8.7% | 50,093 | 24,204 | 0 | 5.08× | 1,132 |
| 5 | 2,542 | 1,543 | (54) | 363 | 291 | 1,454 | 8.0% | 49,403 | 23,514 | 0 | 5.48× | 937 |
| 6 | 2,401 | 1,423 | (71) | 320 | 285 | 1,309 | 7.4% | 48,674 | 22,785 | 0 | 5.91× | 773 |
| 7 | 2,183 | 1,310 | (87) | 279 | 262 | 1,088 | 6.2% | 47,993 | 22,104 | 0 | 6.51× | 588 |
| 8 | 1,976 | 1,203 | (86) | 258 | 258 | 913 | 5.3% | 47,392 | 21,503 | 0 | 7.04× | 452 |
| 9 | 1,780 | 1,102 | (85) | 339 | 237 | 646 | 3.8% | 46,968 | 21,079 | 0 | 7.64× | 293 |
| 10 | 1,676 | 1,089 | (84) | 670 | 235 | 138 | 0.8% | 46,968 | 21,079 | 0 | 8.10× | 58 |

**Partition tests.** The P6–P10 erosion test is equivalent in sign to P10 revenue being no higher than P5; it is lower here.

| P | D | A | R | E | G | M3 | O4 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | −2.8% | 13.5% | 0 |
| 2 | 0 | 0 | 0 | 1 | −3.2% | 12.4% | 1 |
| 3 | 0 | 0 | 0 | 1 | −3.0% | 11.5% | 1 |
| 4 | 0 | 0 | 0 | 1 | −2.5% | 9.9% | 1 |
| 5 | 0 | 0 | 0 | 1 | −2.2% | 8.8% | 1 |
| 6 | 0 | 0 | 0 | 1 | −2.1% | 8.0% | 1 |
| 7 | 0 | 0 | 0 | 1 | −1.8% | 7.2% | 1 |
| 8 | 0 | 0 | 0 | 1 | −1.6% | 6.3% | 1 |
| 9 | 0 | 0 | 0 | 1 | −1.4% | 5.1% | 1 |
| 10 | 0 | 0 | 0 | 1 | −1.1% | 3.3% | **1** |

**Valuation:** PV of cash $10,004.6m + PV terminal $626.7m = $10,631.3m, or **$19.95/share**. Rate sensitivity is **$20.85/$19.15**.

## O5 — Capital distress (3%): $0.00 per share

This is valued on the event mechanism, not as a perpetual going concern. Merchant and Financial losses accelerate, owner cash turns negative in P3, and a qualifying restructuring occurs at P4. Common receives no post-event cash and has a **$0 recovery judgment**. Under the policy, owners fund the P3/P4 shortfalls; discounted pre-event flows are negative, so the equity floor binds.

**Pre-event income and post-event receipts.** Interest is $1,514m and other expense $60m in P1–P4; P5–P10 are zero common receipts after restructuring.

| P | End | Merchant | Financial | Corp. | Revenue | Growth | EBIT margin | EBIT | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-28 | 9,753 | 8,933 | 1,409 | 20,095 | −3.7% | 18.5% | 3,718 | 407 | 1,726 |
| 2 | 2028-10-28 | 9,173 | 8,313 | 1,409 | 18,895 | −6.0% | 14.0% | 2,645 | 209 | 852 |
| 3 | 2029-10-28 | 8,312 | 7,370 | 1,409 | 17,091 | −9.5% | 6.0% | 1,025 | 0 | (549) |
| 4 | 2030-10-28 | 7,168 | 6,139 | 1,409 | 14,716 | −13.9% | −5.0% | (736) | 0 | (2,310) |
| 5 | 2031-10-28 | 0 | 0 | 0 | 0 | event | — | 0 | 0 | 0 |
| 6 | 2032-10-28 | 0 | 0 | 0 | 0 | event | — | 0 | 0 | 0 |
| 7 | 2033-10-28 | 0 | 0 | 0 | 0 | event | — | 0 | 0 | 0 |
| 8 | 2034-10-28 | 0 | 0 | 0 | 0 | event | — | 0 | 0 | 0 |
| 9 | 2035-10-28 | 0 | 0 | 0 | 0 | event | — | 0 | 0 | 0 |
| 10 | 2036-10-28 | 0 | 0 | 0 | 0 | event | — | 0 | 0 | 0 |

**Owner cash and operating balance sheet through the event.** Book equity after P4 includes the policy-required owner contributions; it is not a recovery estimate.

| P | D&A | Capex | WC inv. | Other inv. | SBC exp. | Owner cash | Margin | Invested capital | Book equity | Owner fund | Debt/EBITDA | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,175 | 1,909 | 201 | 804 | 362 | 1,988 | 9.9% | 52,532 | 26,643 | 0 | 4.04× | 1,820 |
| 2 | 2,891 | 1,889 | 378 | 1,134 | 340 | 342 | 1.8% | 53,042 | 27,153 | 0 | 5.03× | 287 |
| 3 | 2,564 | 2,051 | 513 | 1,709 | 291 | (2,258) | −13.2% | 54,751 | 28,862 | 2,258 | 7.76× | (1,735) |
| 4 | 2,207 | 2,060 | 736 | 2,207 | 221 | (5,106) | −34.7% | 57,547 | 31,658 | 5,106 | 18.92× | (3,593) |
| 5–10 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | — | 0 | — | 0 |

**Partition tests.** O4 is provisionally met before the event; D at P4 is absorbing and overrides it. This is the one explicit cross-outcome test finding.

| P | D | A | R | E | G | M3 | O5 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | −3.7% | 9.9% | 0 |
| 2 | 0 | 0 | 0 | 1 | −6.0% | 6.0% | 0 |
| 3 | 0 | 0 | 0 | 1 | −9.5% | 0.1% | 0 |
| 4 | 1 | 0 | 0 | 1 | −13.9% | −13.8% | **1** |
| 5 | 1 | 0 | 0 | 1 | event | −23.2% | 1 |
| 6 | 1 | 0 | 0 | 1 | event | −34.7% | 1 |
| 7 | 1 | 0 | 0 | 1 | event | — | 1 |
| 8 | 1 | 0 | 0 | 1 | event | — | 1 |
| 9 | 1 | 0 | 0 | 1 | event | — | 1 |
| 10 | 1 | 0 | 0 | 1 | event | — | **1** |

**Valuation:** discounted pre-event owner flows are **$(3,220.6)m**, or **$(6.04)/share unfloored**. Common recovery is $0; the floor therefore reports **$0.00/share** at all three rates.

## Terminal economics and fade

Terminal value is calculated at the end of P10 as `P10 owner cash × (1 + g) / (r − g)` and discounted ten repeated factors. O1’s P10 growth of 4.1% is 1.9 points above `g`; O2’s 2.5% is 0.5 points above; O3’s 0.5% is 1.0 point below; and O4’s −1.1% is 1.1 points below. Thus each is within about two points of terminal growth by P10. The P10 margin, D&A, capex and reinvestment normalization—not the higher P8/P9 ratios—drives terminal value.

| ID | P10 revenue | EBIT margin | D&A | Capex | WC inv. | Other inv. | NOPAT | Reinvestment | Reinvest. rate | `g` | `g / rate` RONIC | P10 invested capital | NOPAT / IC | P10 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 38,186.0 | 32.5% | 3,245.8 | 3,245.8 | 572.8 | 1,336.5 | 9,928.4 | 1,909.3 | 19.2% | 2.2% | 11.4% | 55,869.4 | 17.8% | 6,749.9 |
| O2 | 29,531.9 | 29.0% | 2,510.2 | 2,421.6 | 443.0 | 1,181.3 | 6,851.4 | 1,535.7 | 22.4% | 2.0% | 8.9% | 54,272.1 | 12.6% | 4,046.5 |
| O3 | 22,648.9 | 23.5% | 1,811.9 | 1,472.2 | 113.2 | 906.0 | 4,258.0 | 679.5 | 16.0% | 1.5% | 9.4% | 48,405.6 | 8.8% | 2,309.3 |
| O4 | 16,758.0 | 10.5% | 1,675.8 | 1,089.3 | (83.8) | 670.3 | 1,407.7 | 0.0 | 0.0% | 0.0% | 0.0% | 46,968.0 | 3.0% | 138.5 |
| O5 | — | — | — | — | — | — | — | — | — | — | — | — | — | — |

The comparable opening/TTM book operating return is **7.1% derived** (`$4,660m EBIT × 80% / $52,793m invested capital`), below `r`. O1’s 11.4% incremental terminal RONIC and O3’s 9.4% are above `r`; they are supported only by Research’s named **structural mission-critical bank/issuer-processing switching-cost moat**. O1 does not perpetuate Clover/network/alliance advantages: its margin falls from 36.0% in P9 to 32.5% in P10 and its other reinvestment rises from 1.0% to 3.5% of revenue. The 17.8% O1 and 12.6% O2 book returns also reflect the accounting run-off of acquired amortizable assets and therefore are not clean returns on new capital; to the extent they are economic, the same named switching-cost moat is the sole above-`r` support. O2’s incremental RONIC is below `r`; O4 has no terminal growth. O3’s 20bp spread to `r` is immaterial relative to the reinvestment uncertainty. No terminal premium is attributed to Clover network effects or alliance distribution, which Research classified as outcome-dependent rather than structural.

The required pre-fade sensitivity holds P9 operating-margin, D&A, capex, WC and other-reinvestment ratios in the terminal cash flow while retaining each `g`:

| ID | Reported value | P9 ratios held | Difference |
|---|---:|---:|---:|
| O1 | $149.20 | $177.98 | $28.78 |
| O2 | $99.27 | $121.19 | $21.92 |
| O3 | $64.65 | $74.92 | $10.27 |
| O4 | $19.95 | $24.08 | $4.13 |
| O5 | $0.00 | $0.00 | $0.00 |

This sensitivity is deliberately higher: it shows the value removed by fading unusually favorable pre-terminal margins/reinvestment rather than treating them as permanent.

## Valuation reconciliation and sensitivities

| ID | PV P1–P10 cash | Terminal value at P10 | PV terminal | Unfloored / share | Floored value / share | `r` − 100bp | `r` + 100bp |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 38,442.4 | 98,830.4 | 41,063.9 | $149.20 | **$149.20** | $174.54 | $130.15 |
| O2 | 29,012.3 | 57,485.8 | 23,885.2 | $99.27 | **$99.27** | $114.22 | $87.87 |
| O3 | 21,769.5 | 30,520.4 | 12,681.2 | $64.65 | **$64.65** | $72.67 | $58.37 |
| O4 | 10,004.6 | 1,508.4 | 626.7 | $19.95 | **$19.95** | $20.85 | $19.15 |
| O5 | (3,220.6) | 0 | 0 | $(6.04) | **$0.00** | $0.00 | $0.00 |

```text
Scenario value
= 0.14($149.20) + 0.40($99.27) + 0.28($64.65)
  + 0.15($19.95) + 0.03($0.00)
= $81.69 per share

Probability check = 0.14 + 0.40 + 0.28 + 0.15 + 0.03 = 1.00
```

## Partition rule and coverage check

At each period end, D is distress, A is evidenced platform scale, R is two consecutive periods of completed repair, E is two consecutive periods of documented displacement, G is organic revenue growth, and M is the trailing-three-period aggregate normalized owner-cash margin. At P10, apply the following order:

1. **O5** if D occurred at any time.
2. **O1** if no D, A is true at P10, at least two of P8–P10 have G ≥6%, and P8–P10 aggregate M ≥22%.
3. **O4** if neither prior rule applies, E is true, and either P6–P10 compounded growth is ≤0% or P8–P10 aggregate M <15%.
4. **O2** if no earlier rule applies, R is true, at least two of P8–P10 have G >2%, and P8–P10 aggregate M ≥18%.
5. **O3** for every residual future.

The schedules assign O1/O2/O3/O4/O5 respectively: P10 pass flags are 1/1/residual-1/1/1. O5 also meets O4 provisionally before distress, but the absorbing first rule resolves the overlap. O3’s M falls below 15%, but E is false, so O4 does not capture it. All other pairwise overlaps are resolved by the ordered rule, and O3 remains exhaustive.

## Limitations that survive the model

- The missing Q3 filing prevents an exact valuation-date cash, debt, working-capital and share roll-forward. No undisclosed pre-valuation cash is counted; this is more transparent but not exact.
- The P1 day-weighted bridge uses management’s cadence and outcome drivers because no quarterly 2027 guidance or contract revenue schedule exists. It is not a claimed company forecast.
- GAAP margins are modeled; management’s revenue/margin/cash targets are adjusted measures. The report never treats the >37% target as a GAAP margin.
- Debt is held at $27,839m and $1,514m interest under sustainable refinancing. O3’s late proxy leverage and O4’s entire path strain that assumption. The legal covenant EBITDA includes adjustments the model cannot forecast from available disclosures.
- Other reinvestment is the largest cash-flow classification uncertainty. Merchant/settlement advances can be funded, sold or presented in different cash-flow sections. The model counts the operating investment once and does not separately add its financing.
- The fixed share count follows the policy. Anti-dilutive RSUs/PSUs are an overhang, not added shares; buyback accretion is excluded.
- Candidate non-operating holdings are omitted because Research could not establish a separable valuation-date amount. Adding book value without removing alliance economics would risk double counting.

## Change log

No new sourced finding or reproduced calculation error changes Weigh’s outcome definitions or probabilities. Model is the first stage to assign values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Scaled-platform representative DCF, with P10 fade and reinvestment normalization | O1 | 0.14 → 0.14 | unset → $149.20 |
| Repair converts contracted work but terminal returns fade below the hurdle | O2 | 0.40 → 0.40 | unset → $99.27 |
| Low-growth harvest preserves cash but creates late refinancing strain | O3 | 0.28 → 0.28 | unset → $64.65 |
| Operating erosion remains cash-positive, but fixed-debt proxy conflicts with easy refinancing | O4 | 0.15 → 0.15 | unset → $19.95 |
| P4 restructuring, negative pre-event receipts and zero common recovery | O5 | 0.03 → 0.03 | unset → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 0.14 | $149.20 |
| O2 | Operational repair | 0.40 | $99.27 |
| O3 | Cash harvest | 0.28 | $64.65 |
| O4 | Franchise erosion | 0.15 | $19.95 |
| O5 | Capital distress | 0.03 | $0.00 |
| **Probability-weighted scenario value** |  | **1.00** | **$81.69** |
