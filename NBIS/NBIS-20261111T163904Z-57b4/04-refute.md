# NBIS — Stage 4: Refute

## Conclusion

The prior model contained two applied errors:

1. It confused accreted maturity principal with original principal when estimating the August debt exchange and incorrectly reduced invested capital for a debt-for-equity exchange.
2. It assigned O3 Delivery drag a 60% lender share without evidence that lenders would provide that percentage, contrary to the stated modeling rule.

Correcting these raises the probability-weighted scenario value from **$73.17 to $74.86 per share**. Probabilities and outcome definitions remain unchanged.

Several material uncertainties remain unapplied because the evidence does not establish replacement inputs: the November 11 cash/debt position, the scale of O1 partner revenue, the timing of the terminal fade, and the absence of a complete forecast balance sheet.

All monetary figures are USD millions except per-share values.

## Findings

### R1 — The post-exchange debt and invested-capital bridge was wrong

The Model stage said the post-August original principal was $14,991.8 million. That is wrong; the earlier Research estimate was also wrong.

The June 2025 notes were issued with **$500 million original principal in each series**. Their higher June 2026 balances of $587.5 million and $612.5 million are accreted maturity-principal amounts, not original principal. The August exchange removed $400 million of original principal from each $500 million series, or 80% of each series. [Nebius 2025 Form 20-F, Note 12, F-47, lines 4522–4539](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1); [H1 2026 financial statements, Note 12, F-28, lines 1245–1254](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

Correct original principal after the August transactions is therefore:

\[
(500-400)+(500-400)+3{,}162.5+4{,}337.5+5{,}750.0
=\mathbf{13{,}450.0}
\]

The August filing confirms the $400 million exchange from each series, $5.75 billion new original principal, and approximately $5.68 billion net proceeds. [August 19 pricing release, lines 10–19](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm); [August 24 closing release, lines 6–14](https://www.sec.gov/Archives/edgar/data/1513845/000110465926100347/tm2623863d1_ex99-1.htm?output=1).

The model removed only $668.703 million of June carrying debt:

\[
504.1(400/587.5)+498.4(400/612.5)=668.703
\]

The correct removal is:

\[
504.1(400/500)+498.4(400/500)=802.0
\]

Thus, retaining the model’s $5.680 billion net-proceeds convention:

\[
\text{opening debt}=8{,}499.0-802.0+5{,}680.0
=\mathbf{13{,}377.0}
\]

A debt-for-equity exchange changes financing composition but does not destroy operating invested capital: assets are unchanged, debt falls, and equity rises by the corresponding net book amount. Under the model’s retained assumption that the August proceeds had been deployed into operating construction by November 11:

\[
\text{opening invested capital}=10{,}222.6+5{,}680.0
=\mathbf{15{,}902.6}
\]

The model had used $13,510.3 million of debt and $15,187.2 million of invested capital. Correcting both raises the weighted value by **$1.28 per share**.

### R2 — O3’s 60% lender share was unsupported

The policy requires the latest-balance-sheet lender share, `L`, unless evidence establishes what lenders would provide in that outcome. The model expressly described O3’s 60% share as a judgment.

The July facility establishes a $775 million amount, SOFR plus 2.50%, 1.15× debt-service coverage, minimum liquidity and collateral over substantially all borrower assets. It does not establish that lenders would finance 60% of O3 investment. [July facility Form 6-K, lines 59–71](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_6k.htm). The October facility likewise discloses its amount and pricing, not an outcome-specific investment share. [October facility announcement, lines 15–35](https://www.sec.gov/Archives/edgar/data/1513845/000110465926117978/tm2628078d1_ex99-1.htm).

The required share remains:

\[
L=8{,}545.7/10{,}222.6=\mathbf{83.596150\%}
\]

Using `L` changes O3 from $36.92 after R1 to **$39.81**, adding **$0.40** to the weighted value. The corrected O3 owner-cash margins are −7.26% in P1–P5 and 4.97% in P6–P10, still within the Weigh-stage O3 ranges. Its P5 delivery ratio remains 63.2%, so it continues to lock into O3.

### R3 — Valuation-date cash and facility draws remain unknown

The model adds June 30 excess assets of $8,662.6 million while assuming the August proceeds financed pre-valuation construction. There is no November 11 balance sheet showing how much of the June cash, August proceeds, July facility or October facility had been spent or drawn.

That creates possible double counting: pre-valuation construction could have consumed both June cash and new financing. The October facility announcement says the facility provides access to $3.5 billion but does not disclose the valuation-date draw balance. Nebius’s official calendar shows Q3 results were not due until November 12, one day after the valuation date. [Nebius investor events, lines 17–30](https://nebius.com/investor-events).

No adjustment is applied without the missing Q3 balance sheet. Each $1 billion error in separately added excess assets changes every outcome and the weighted value by approximately:

\[
1{,}000/314.955245=\mathbf{\$3.1751\ per\ share}
\]

This excludes correlated changes in operating assets, debt and interest.

### R4 — O1 partner economics are not supported at the modeled scale

O1 assumes partner/software revenue rising from $500 million in P1 to $21 billion in P10 and partner capacity reaching 3,700 MW. Nebius has disclosed the operating structure and “initial arrangements,” but not partner identities, MW, minimum volumes, revenue shares or licensing economics. The announcement lists several possible arrangements—revenue sharing, fees, commissions and committed capacity—rather than contracted economics. [Nebius infrastructure-partner announcement, lines 20–32 and 50–58](https://nebius.com/newsroom/nebius-introduces-business-model-to-scale-ai-cloud-globally-through-infrastructure-partnerships).

A mechanical sensitivity setting that revenue to zero reduces corrected O1 from $132.02 to $92.69, a **−$39.32 O1 / −$7.08 weighted** effect. It is not applied because zero partner revenue would make the forecast fail the O1 definition; it is a sensitivity, not an evidence-supported replacement path.

### R5 — The terminal fade occurs after, rather than within, P1–P10

The model reduces margins abruptly between P10 and the terminal year:

| Outcome | P10 EBIT margin | Terminal EBIT margin |
|---|---:|---:|
| O1 | 31.00% | 8.57% |
| O2 | 20.00% | 12.89% |
| O3 | 11.00% | 7.43% |
| O4 | 12.00% | 12.17% |

Growth reaches the required vicinity of terminal growth, and terminal RONIC is capped at `r`, but the full margin and capex fade is not completed inside the ten explicit periods. Moving it earlier could also change the O1/O2 owner-cash partition tests. No correction is applied because primary evidence does not establish a unique fade path, and inventing one would replace rather than refute the forecast.

### R6 — Aggregate balance identities pass, but a full balance sheet was not modeled

The independent calculation found zero residual in every:

- owner-cash bridge;
- debt roll-forward; and
- aggregate invested-capital roll-forward.

The Model stage did not, however, forecast cash, PP&E, lease assets and liabilities, deferred revenue, other operating assets and liabilities, and common equity as a complete balance sheet. Therefore `assets = liabilities + equity` cannot be checked.

This matters because June disclosures include $12,054.1 million of additional uncommenced leases expected to begin in 2026–2027. [H1 2026 financial statements, Note 8, F-24, line 1103](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm). No valuation adjustment is possible without allocating those future operating assets, liabilities and expenses.

## Corrections and independent checks

### Rate, date, security and constants

- **Security:** Nebius Group N.V. Class A ordinary shares, Nasdaq ticker NBIS.
- **Valuation date:** November 11, 2026.
- **Treasury 10-year:** 4.98% on November 10, 2026, the latest available nominal par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **Implied ERP:** 4.41% on November 1, 2026, trailing 12-month adjusted payout. [Damodaran Online, Equity Risk Premiums, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **Equity hurdle:** `r = 0.0498 + 0.0441 = 0.0939`, or **9.39%**.
- **Diluted shares:** 314.955245 million.
- **Excess assets:** $8,662.6 million, retained pending R3.
- **Latest-balance-sheet `L`:** 83.596150%.
- **Corrected opening carrying debt:** $13,377.0 million.
- **Corrected opening invested capital:** $15,902.6 million.

The independently generated discount factors are 0.914160344 for P1, 0.638427945 for P5 and 0.407590241 for P10.

### Trailing baseline

The three-period arithmetic reproduces the Research baseline. The H1 statement supplies revenue, net income, D&A, working-capital movements and capex on pp. F-3 and F-7. [H1 2026 financial statements, lines 98–133 and 301–343](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

| Line | FY2025 fact | H1 2026 fact | H1 2025 fact | Recomputed TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 529.8 | 981.3 | 156.0 | **1,355.1** |
| Net income, continuing operations | 9.8 | 430.8 | 398.2 | **42.4** |
| D&A | 417.9 | 471.7 | 124.3 | **765.3** |
| Capex | 4,066.0 | 8,130.3 | 1,054.5 | **11,141.8** |
| Working-capital investment | (363.4) | (4,152.6) | 325.6 | **(4,841.6)** |

The mechanical owner-cash bridge also reproduces:

\[
42.4+765.3-11{,}141.8-(-4{,}841.6)-251.6+7{,}499.2
=\mathbf{1{,}755.1}
\]

This remains a mechanical, unnormalized amount: it includes financing and the large deferred-revenue working-capital source. June deferred revenue was $5,975.2 million and RPO was $37,490.6 million. [H1 2026 financial statements, Note 4, F-19, lines 815–822](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

### DCF recomputation

| Outcome | Corrected explicit PV | Corrected terminal owner cash | Corrected terminal PV | Excess assets | Unfloored equity | Corrected value/share |
|---|---:|---:|---:|---:|---:|---:|
| O1 Platform scale | 22,877.1 | 1,376.9 | 10,039.3 | 8,662.6 | 41,579.0 | **$132.02** |
| O2 Contracted scale | 8,298.8 | 1,803.0 | 13,146.4 | 8,662.6 | 30,107.8 | **$95.59** |
| O3 Delivery drag | (768.6) | 842.2 | 4,645.3 | 8,662.6 | 12,539.3 | **$39.81** |
| O4 Competitive squeeze | (1,541.2) | 524.3 | 2,276.0 | 8,662.6 | 9,397.4 | **$29.84** |
| O5 Financing break | (15,741.0) pre-event | — | — | 8,662.6 | (7,078.4) | **$0.00 after floor** |

All figures are derived. O5 improves slightly from the lower opening debt but remains below zero, so the common-equity floor still binds.

### Outcome and partition checks

Probabilities independently total exactly 1.000000000. No evidence supports changing them.

The corrected schedules preserve the ordered partition:

- O5 remains the first continuous distress test.
- O3 still fails the P5 delivery gate at 63.2% delivered versus the 70% threshold.
- O1 passes its platform tests at P5 and every P6–P10 test, including P10.
- O2 passes its contract-backed tests at P5 and every P6–P10 test.
- O4 remains the residual survivor.
- O1 can also satisfy early O2 conditions, but O1’s precedence prevents overlap.
- Every survivor not assigned O3, O1 or O2 falls into O4; joint coverage therefore remains intact.

The Period 1 revenue, margin, capex, D&A and tax calculations were reproduced. Their distance from the Q2 run rate and 2026 guidance reflects disclosed judgments about a predominantly 2027 period, commissioning and front-loaded 2026 capex, rather than a transcription or arithmetic error.

### Competitive advantages

The Research-stage classification survives challenge:

- Signed customer commitments are time-boxed switching costs and contractual lock-in.
- Contracted land, power and interconnection rights are time-boxed scarce resources.
- No present structural moat supports returns beyond P10.
- Partner infrastructure, software performance, NVIDIA access, backlog, scale and liquidity remain contingent mechanisms, product merit, results or cushions—not current structural moats.

The terminal RONIC caps therefore remain appropriate. R4 and R5 identify the unresolved magnitude and timing questions rather than evidence supporting a new moat.

## Source and retrieval record

Primary sources were reopened on November 11, 2026, approximately 11:40–11:52 CST:

- Nebius Group, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1), Note 12, F-47, original principal and accretion.
- Nebius Group, [H1 2026 financial statements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm), F-2, F-3, F-7, Notes 4, 8 and 12.
- Nebius Group, [August 19 note-pricing release](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm), lines 10–30.
- Nebius Group, [August 24 closing release](https://www.sec.gov/Archives/edgar/data/1513845/000110465926100347/tm2623863d1_ex99-1.htm?output=1), lines 6–14.
- Nebius Group, [July asset-backed facility Form 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_6k.htm), lines 59–71.
- Nebius Group, [October Citi facility announcement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926117978/tm2628078d1_ex99-1.htm), lines 15–35.
- Nebius Group, [infrastructure-partner announcement](https://nebius.com/newsroom/nebius-introduces-business-model-to-scale-ai-cloud-globally-through-infrastructure-partnerships), lines 20–32 and 50–58.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row.
- Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), line 13.
- Nebius Group, [Investor Events](https://nebius.com/investor-events), lines 17–30.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model treated accreted maturity principal as original principal in the August exchange, removed only $668.703m instead of $802.0m of carrying debt, and reduced invested capital for a debt-for-equity exchange. Correct opening debt is $13,377.0m, invested capital $15,902.6m, and post-August original principal $13,450.0m. Use the corrected balances. | Confirmed | Yes | O1 **+$1.73**; O2 **+$1.73**; O3 **+$1.40**; O4 **+$0.25**; O5 **+$0.00** after floor; weighted **+$1.28**. |
| R2 | Assumption | O3’s 60% lender share had no lender commitment behind it; the cited facility discloses amount, collateral and covenants, not an investment percentage. Policy therefore requires `L = 83.596150%`. | Confirmed | Yes | O3 **+$2.89 estimate**; O1/O2/O4/O5 $0; weighted **+$0.40 estimate**. |
| R3 | Assumption | June excess assets were combined with assumptions about post-June spending and undrawn facilities without a valuation-date balance sheet. Q3 results were scheduled for November 12. Replace the stub when that filing is available. | Unresolved | No | Total effect cannot be computed because cash, operating assets and debt are linked. Excess-assets-only sensitivity is **±$3.18 per share per $1bn** for every outcome and weighted value. |
| R4 | Assumption | O1’s partner path reaches $21bn revenue and 3,700 MW despite no disclosed partner MW, volume or economics. Obtain contracted economics before treating the path as supported. | Unresolved | No | Mechanical zero-partner-revenue bound: O1 **−$39.32 estimate** and weighted **−$7.08 estimate**; O2–O5 $0. Not a replacement outcome. |
| R5 | Assumption | O1–O3 margins and capex do not complete their terminal fade inside P1–P10; the largest adjustment occurs from P10 to the terminal year. The timing defect is confirmed, but no primary evidence supplies a unique replacement path. | Partly confirmed | No | Cannot be computed without reforecasting margins, capex and partition tests together. |
| R6 | Assumption | Aggregate debt, invested-capital and owner-cash identities balance, but no complete forecast balance sheet was supplied despite $12.054bn of uncommenced leases. Build a full operating balance sheet in the next model revision. | Partly confirmed | No | Cannot be computed without asset, operating-liability and lease roll-forwards. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform scale | $130.28 | **$132.02** |
| O2 Contracted scale | $93.86 | **$95.59** |
| O3 Delivery drag | $35.53 | **$39.81** |
| O4 Competitive squeeze | $29.59 | **$29.84** |
| O5 Financing break | $0.00 | **$0.00** |
| Probability-weighted value | $73.17 | **$74.86** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform scale | 18% | **$132.02** |
| O2 | Contracted scale | 42% | **$95.59** |
| O3 | Delivery drag | 14% | **$39.81** |
| O4 | Competitive squeeze | 18% | **$29.84** |
| O5 | Financing break | 8% | **$0.00** |
| **Total / probability-weighted scenario value** |  | **100%** | **$74.86** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 18% → 18% | $130.28 → **$132.02** |
| R1 | O2 | 42% → 42% | $93.86 → **$95.59** |
| R1 | O3 | 14% → 14% | $35.53 → **$36.92** |
| R1 | O4 | 18% → 18% | $29.59 → **$29.84** |
| R1 | O5 | 8% → 8% | $0.00 → **$0.00** |
| R1 | Weighted | 100% → 100% | $73.17 → **$74.45** |
| R2 | O3 | 14% → 14% | $36.92 → **$39.81** |
| R2 | Weighted | 100% → 100% | $74.45 → **$74.86** |