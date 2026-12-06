# SAP refutation

All sources were retrieved on 24 November 2026. The independent recomputation reproduced every original outcome value to the cent, so the model’s owner-cash-flow arithmetic, timing, discount factors, balance-sheet roll-forwards and terminal-value formulas hold. Three base-value assumptions require correction, however, and the ratio-persistence sensitivity used the wrong reference year. The corrected probability-weighted value is **€127.10 per ADS**, down from €127.99. Probabilities and outcome definitions remain unchanged.

## Findings and evidence

### Baseline and arithmetic

The trailing baseline re-derives as follows:

- Revenue: \(€36,800m+€29,703m-€27,116m=€39,387m\).
- Reported EBIT: \(€9,617m+€8,313m-€7,276m=€10,654m\).
- Normalized EBIT: €10,654m + €416m Teradata expense + €19m restructuring = €11,089m.
- D&A €1,279m; capex €701m; working-capital investment €195m; acquisition/other reinvestment €1,831m; SBC €1,543m.
- Applying the model’s 5.5% interest, 29% tax and 1.5% NCI conventions gives normalized common net income of €7,426.2m and trailing owner cash flow of €6,296.4m, including \(L\)-funded net investment.

These inputs agree with [SAP’s Q3 2026 statement, pp. 8–11 and 20–22](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm) and [SAP’s 2025 Integrated Report, pp. 211–215](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf).

The discount rate is also correct: Treasury’s 23 November 2026 10-year par yield was 4.92%, Damodaran’s 1 November adjusted-payout ERP was 4.41%, and their exact sum is 9.33%. Probabilities sum to 1.00. [U.S. Treasury, 11/23/2026 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The independent model rebuilt each annual revenue path, EBIT, common net income, investment, borrowing, owner cash flow, discount factor and terminal value from the stated drivers without calling the model-stage script. It reproduced A €162.72, B €129.28, C €86.50 and D €73.92 exactly. Every operating balance sheet had a zero balance error, and the debt, equity and NOA totals added.

### R1: post-Q3 buybacks were omitted

The model stated that no quantified post-Q3 share or cash movement was available. SAP’s own buyback record contradicts that.

Between 1 October and 20 November 2026, SAP repurchased **2.664645m shares for €521.914m** [D from SAP’s daily table]. The 24 November seventeenth interim notification alone disclosed 1.938163m shares purchased for €373.821m during 16–20 November. [SAP, “Share Buy-Back Program 2026,” Tranche 2 daily table](https://www.sap.com/investors/en/stock/share-buy-back/2026.html); [Deutsche Börse/SAP seventeenth interim notification](https://live.deutsche-boerse.com/news/EQS-CMS-SAP-SE-Release-of-a-capital-market-information-8fdfaadb-002c-4fd3-9b12-2cde8a6e97d0).

I therefore reduce:

- Diluted shares from 1,157m to **1,154.335355m**.
- Excess assets from €16,103m to **€15,581.085721m**.

This is only a partial point-count correction. The 1,157m starting figure is a Q3 weighted average, and SAP has not disclosed post-Q3 employee-award reissuances or an exact valuation-date diluted count. The known repurchases and cash payment nevertheless cannot be ignored. The Q3 debt share remains unchanged because the buyback reduces cash and book equity together and because the model policy sets \(L\) at the latest balance sheet.

Applied alone, this reduces weighted value by €0.1567 per share.

### R2: period 1 used a constant-currency growth rate as an actual-euro rate

The model estimated FY2026 revenue at €40,701m by applying management’s 10.6% constant-currency statement directly to FY2025 actual-euro revenue. SAP explicitly identified the 10.6% comparison as constant currency and disclosed an approximately negative one-percentage-point FY2026 currency effect on cloud and software growth. [SAP Q3 statement, pp. 4 and 12](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

The corrected bridge uses:

- Cloud and software: upper-end €36,800m constant-currency guidance less \(1\%\times€32,538m\) FY2025 revenue = **€36,474.62m actual currency**.
- Services: €3,055m through Q3 plus a Q4 service estimate maintaining the reported 4% decline: \((€4,262m-€3,196m)\times96\%=€1,023.36m\), giving **€4,078.36m**.
- Corrected FY2026 total revenue: **€40,552.98m**.

The resulting period-1 revenues are:

| ID | Original period 1 | Corrected period 1 |
|---|---:|---:|
| A | €45,713.5m | €45,504.5m |
| B | €43,958.4m | €43,755.7m |
| C | €42,387.6m | €42,190.1m |
| D | €38,551.2m | €38,366.8m |

The replacement remains an estimate because SAP did not guide actual-currency services or total revenue. It is nevertheless consistent with the disclosed currency effect and latest category run rates. Applied after R1, it reduces weighted value by €0.5379 per share.

### R3: Outcome C did not pass the terminal-moat size test

The research stage found a structural, company-wide system-of-record barrier but described Outcome C as retaining only a “narrow core transaction” layer after interface and adjacent-application captivity fail. The model then applied \(R=10.5\%\), above \(r=9.33\%\), to all terminal NOPAT.

SAP discloses €18.119bn of 2025 Cloud ERP Suite revenue, but that category includes more than the narrow record and transaction engines assumed to survive under C. Neither SAP’s filings nor the weigh stage quantifies the revenue, NOPAT or invested capital protected after adjacent modules and the interface are lost. [SAP Integrated Report 2025, Five-Year Summary p. 321](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf). Outcome C’s period-10 ATS proxy still represents about 91% of revenue, so it cannot be treated as the measured protected segment.

The terminal rule permits \(R>r\) only where the surviving moat sits in a segment large enough to carry the return. That condition was not established. Outcome C is therefore corrected to **\(R=r=9.33\%\)**. Its period-11 reinvestment rises from about 21.4% to **24.1% of NOPAT**:

\[
€2,248.8m=(2.25\%/9.33\%)\times€9,324.9m.
\]

Applied after R1 and R2, this reduces weighted value by €0.1961 per share.

The A and B gates hold. Research identified mission-critical switching costs across ATS/the whole company, and ATS accounted for €32.847bn of FY2025 segment revenue. A additionally assumes the outcome-dependent integrated-suite/data barrier becomes structural; B credits only the existing systems-of-record and localization barrier. Both protected businesses are large enough to carry the modeled terminal returns. Outcome D already uses \(R=r\).

### R4: the persistence sensitivity used period 3 rather than the pre-fade ratio

The model held period-3 margin, capex, D&A and working-capital ratios from period 4 onward. Period 3 was not a common pre-fade year: those ratios had already changed from period 1 in every outcome. The only consistently identifiable pre-fade forecast level is period 1.

The corrected sensitivity holds each outcome’s period-1 margin, capex, D&A and working-capital ratios through periods 1–10 and the terminal year. SBC and other reinvestment retain their base paths, as the requested test names only those four ratios. This changes sensitivities but not base values or weighted value.

### Outcomes and probabilities

No outcome is missing or improperly duplicated:

- A depends on paid AI/data orchestration creating a durable suite barrier.
- B depends on migration and existing captivity while AI remains competitively neutral.
- C depends on interface and adjacent-suite disintermediation.
- D is a separate going-concern restructuring caused by an acute trust failure.

A, B and C are distinct moat states, not numerical bull/base/bear versions of one cause. D is permitted as a separate restructuring outcome and is not merely a recession tail. The probability rationales contain evidence for and against each state, and no reviewed source contradicts them strongly enough to change the probabilities.

No filing after the valuation date exists as of the same-day retrieval cutoff. SAP’s latest EDGAR filing remained the 26 October Q3 6-K. The material same-day development was the buyback notification applied in R1. Same-day customer and product announcements support demand but do not resolve paid AI economics, retention or terminal moat durability.

### Remaining economic challenges

The following objections were tested and rejected:

- Period-10 margins are not disproved by the cited peers. A’s 31% is approximately Oracle’s 30.6% FY2026 GAAP margin; B’s 29% and C/D’s 25% sit within the disclosed scaled-software range.
- Terminal reinvestment uses \((g/R)\times NOPAT_{11}\), not a balance-sheet return. Corrected amounts are €3,665.2m for A, €2,828.2m for B, €2,248.8m for C and €1,781.4m for D.
- Explicit growth does not omit expensed R&D: R&D already reduces EBIT and owner cash flow. Other reinvestment separately covers acquisitions, bought intangibles and leases.
- SBC remains an expense and is never added back.
- Working-capital investment remains a disclosed judgment. SAP’s advance billing can produce negative NWC, while the TTM period consumed €195m; available evidence does not prove the positive modeled investments wrong.
- D never requires shareholder loss funding in the middle case: its lowest annual owner cash flow remains positive. The no-new-borrowing sensitivity therefore tests financing conservatism rather than solvency.
- The €500m TechWolf reserve, minimum cash and use of FY2025 investment composition remain uncertain, but SAP has not disclosed TechWolf consideration or September investment composition. There is no evidence-supported replacement, so these assumptions are unchanged.

## Corrections

The corrections leave \(r=9.33\%\), \(L=21.975\%\), the four outcomes, and their probabilities unchanged. They change the share denominator, excess assets, FY2026 bridge and Outcome C terminal return. The revised probability-weighted value is:

\[
0.30(€161.96)+0.45(€128.58)+0.20(€84.91)+0.05(€73.34)
=\mathbf{€127.10}.
\]

The exact unrounded weighted movement is €127.9877 to €127.0971, or **−€0.8906 per ADS**.

## Required tables

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | SAP’s valuation-date buyback record shows 2.664645m post-Q3 shares repurchased for €521.914m, contrary to the model’s assumption that no quantified post-Q3 share or cash movement existed ([SAP buyback table](https://www.sap.com/investors/en/stock/share-buy-back/2026.html)). | Partly confirmed—applied | −€0.16 |
| R2 | Assumption | The FY2026 bridge applied 10.6% constant-currency growth as actual-euro growth despite SAP’s disclosed negative one-point FY cloud/software currency effect ([SAP Q3, p. 4](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm)). | Partly confirmed—applied | −€0.54 |
| R3 | Assumption | Outcome C’s \(R>r\) was applied to all terminal NOPAT although the surviving narrow-core moat’s revenue and NOPAT share were never established ([SAP 2025 Integrated Report, p. 321](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf)). | Confirmed—applied | −€0.20 |
| R4 | Calculation error | The persistence sensitivity indexed period 3 even though all four named ratios had already changed from their period-1 pre-fade values. | Confirmed—applied | €0.00 |
| R5 | Calculation error | Independent recomputation found no error in \(r\), probabilities, owner cash flow, timing, repeated discounting, terminal formulas, additions or balance-sheet equality. | Rejected | €0.00 |
| R6 | Assumption | The objection that A–D overlap or omit a supported alternative fails because A–C have different moat causes and D is a separately permitted restructuring cause. | Rejected | €0.00 |
| R7 | Assumption | The objection to A and B’s above-\(r\) returns fails because the existing whole-company/ATS switching barrier and A’s outcome-dependent suite barrier cover economically large segments. | Rejected | €0.00 |
| R8 | Assumption | The objection that period-10 margins exceed durable peer economics fails against Oracle’s 30.6% FY2026 GAAP margin and Salesforce’s 20.5% Q2 FY2027 margin. | Rejected | €0.00 |
| R9 | Assumption | Exact TechWolf consideration, post-Q3 employee share reissuance and September investment composition remain undisclosed, so no evidence proves the remaining excess-asset judgments wrong. | Rejected | €0.00 |

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | €162.72 | €162.72 |
| B | €129.28 | €129.28 |
| C | €86.50 | €86.50 |
| D | €73.92 | €73.92 |

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | €188.80 | €142.12 | €156.70 | €150.49 |
| B | €146.80 | €114.69 | €124.94 | €126.61 |
| C | €94.96 | €76.99 | €81.65 | €90.09 |
| D | €82.19 | €66.36 | €71.28 | €69.22 |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Suite | 0.30 | €161.96 |
| B | Migration Utility | 0.45 | €128.58 |
| C | Open Interface | 0.20 | €84.91 |
| D | Trust Reset | 0.05 | €73.34 |

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.30 → 0.30 | €162.72 → €162.65 |
| R1 | B | 0.45 → 0.45 | €129.28 → €129.12 |
| R1 | C | 0.20 → 0.20 | €86.50 → €86.25 |
| R1 | D | 0.05 → 0.05 | €73.92 → €73.64 |
| R2 | A | 0.30 → 0.30 | €162.65 → €161.96 |
| R2 | B | 0.45 → 0.45 | €129.12 → €128.58 |
| R2 | C | 0.20 → 0.20 | €86.25 → €85.89 |
| R2 | D | 0.05 → 0.05 | €73.64 → €73.34 |
| R3 | C | 0.20 → 0.20 | €85.89 → €84.91 |
| R4 | A | 0.30 → 0.30 | Ratios-held €159.23 → €150.49 |
| R4 | B | 0.45 → 0.45 | Ratios-held €130.28 → €126.61 |
| R4 | C | 0.20 → 0.20 | Ratios-held €84.00 → €90.09 |
| R4 | D | 0.05 → 0.05 | Ratios-held €57.91 → €69.22 |