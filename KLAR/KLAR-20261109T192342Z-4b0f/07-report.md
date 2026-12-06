# Klarna Group plc — Equity Valuation Report

**Security:** Klarna Group plc ordinary shares, par value \$0.0001, listed on the New York Stock Exchange under **KLAR**.  
**Valuation date:** November 9, 2026.  
**Quote:** \$13.60 USD, November 6, 2026—the latest completed regular-session close.  
**Currency:** U.S. dollars.

**Constants —** $r=0.0486+0.0441=0.0927$: the 4.86% U.S. Treasury nominal ten-year par yield observed November 6, 2026 ([Treasury, 11/06/2026 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)), plus Damodaran’s 4.41% implied U.S. ERP as of November 1, 2026, trailing 12 months with adjusted payout ([NYU Stern, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)). Diluted shares are 379.360221 million, derived from 379.160066 million ordinary shares at June 30, 2026 plus 0.200155 million incremental Q2 diluted shares ([Klarna H1 2026, Notes 13 and 17](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm)). Excess assets are zero. Corporate debt share $L=21.604938\%$, from \$735 million of corporate debt divided by \$3.402 billion of operating invested capital. Schedules use USD millions except per-share values and stated percentages.

Every outcome uses owner cash flow after SBC expense over ten annual periods plus a terminal value, discounted at $r$. The share count remains constant, and corporate debt is held at $L$ of net investment while deposits and other asset-linked funding are netted against the financial assets they fund.

## 1. Valuation Summary

The probability-weighted fair value is **\$11 per share**.

| Outcome | Probability | Value per share | Resolved by |
|---|---:|---:|---|
| Commerce Network | 15% | \$28 | Leading test on November 9, 2031; final P9–P10 product contribution and P8–P10 owner cash by November 9, 2036 |
| Funded Compounder | 38% | \$17 | Normalized owner cash and facility renewals by November 9, 2031; final P8–P10 owner cash, capital and issuance tests by November 9, 2036 |
| Checkout Utility | 30% | \$0.28 | Residual after the November 9, 2036 tests; direction becomes visible through take rates, partner volume and owner cash by November 9, 2031 |
| Regulated Retrenchment | 14% | \$0 | Any P1–P10 period end when the forced-contraction or two-period owner-cash test is met |
| Capital Break | 3% | \$0 | Immediately upon the absorbing capital event; otherwise ruled out only on November 9, 2036 |

KLAR’s November 6 close of **\$14** lies inside the modeled range of **\$0 to \$28**, above the weighted fair value, below Funded Compounder and Commerce Network, and well above Checkout Utility. The quote is a comparison reference only and did not set outcomes, probabilities or assumptions. [Financial Times/Markit, KLAR historical prices, November 6 row](https://markets.ft.markitdigital.com/data/equities/tearsheet/historical?s=KLAR%3ANYQ).

Value depends primarily on transaction margin after funding and credit losses, the capital required by consumer-receivable growth, deposit and risk-transfer funding, direct-product contribution, and whether regulation or credit stress forces contraction. The central limitation is that Klarna does not disclose full cohort contribution, regulatory-capital attribution, direct-product profit or a current treasury-method diluted count. The valuation also applies a 9.27% equity hurdle, a ten-year explicit horizon, constant shares, no distributable excess bank liquidity, policy-defined funding treatment and a terminal return cap. Those structural conventions can explain a difference between the quote and modeled value without making the quote evidence for changing the model.

## 2. Business Overview

Klarna is a regulated payments and consumer-credit company, not a capital-light software platform. It earns merchant fees for processing and financing purchases, interest on longer-duration consumer credit, consumer-service fees, advertising revenue and gains from selected receivable sales. Its main products are Pay in Full, short-duration Pay Later and interest-bearing Fair Financing. In FY2025, Pay Later represented about 80% of GMV, Fair Financing 9% and Pay in Full 11%. Merchant fees supplied most transaction-and-service revenue; interest income was \$936 million, advertising \$190 million, and reminder fees were a material part of consumer-service revenue. [Klarna 2025 Form 20-F, “Our products,” revenue note and KPI tables](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

The principal owner-cash drivers are GMV and purchase frequency; merchant take rate and product mix; approval, provision and charge-off rates; deposit pricing and funding availability; servicing, fraud and Buyer Protection costs; operating expense; credit-book growth; and the regulatory capital supporting that growth. Receivable-sale gains can improve current earnings without removing the need to fund future originations.

Competition comes from cards, banks, wallets, BNPL specialists and commerce platforms. Merchants and consumers can multi-home, and PSP integrations are generally non-exclusive. No customer exceeded 10% of revenue and no merchant exceeded 10% of major-market GMV, but apparel represented roughly 41% of FY2025 GMV. Germany supplied about 78.5% of FY2025 deposits, while third-party platforms supplied approximately 41%, creating geographic and channel concentration. AWS, Visa, WebBank, PSPs, deposit platforms and institutional receivable purchasers are important counterparties.

Founder Sebastian Siemiatkowski has led Klarna since 2005. Management built global distribution, a banking licence and a deposit franchise, but expansion produced severe losses through 2022. Cost reductions subsequently improved adjusted results. Capital allocation has included the PriceRunner acquisition, the Klarna Checkout disposal, credit-risk transfers and an IPO; no ordinary dividend or material buyback was assumed.

Governance is multi-class and founder-influenced. Class B shares carry ten votes but no ordinary economic entitlement. Relevant legal exposures include UK and EU consumer-credit rules, an FTC Buyer Protection inquiry, prior Swedish supervisory penalties and the appealed PriceRunner judgment.

## 3. Competitive Moat

| Bucket | Moat | Benefit | Barrier | Durability class | End condition |
|---|---|---|---|---|---|
| Regulatory standing | Klarna Bank licence and EEA passport | Legal access to deposits and regulated credit/payment products | Banking authorization, prudential infrastructure and supervisory operating record already installed | Structural | Licence revocation or restriction, regulatory redesign, or rivals attaining equivalent regulated distribution |
| Structural funding advantage | Installed deposit franchise | Funding availability and a modest cost advantage; FY2025 cost was about 2.4% versus 2.5% xIBOR | More than \$13 billion of deposits, direct and platform distribution, and regulated-bank infrastructure | Outcome-dependent | Deposit repricing or flight, platform loss, capital/liquidity constraint, or comparable rival funding |
| Proprietary data and evidence | Longitudinal credit and repayment history | Potentially higher approval at a given loss rate or lower loss at a given approval rate | Roughly 20 years of transaction, repayment, merchant and purchase outcomes | Outcome-dependent | Privacy limits, model drift, product/geographic mix change, underwriting failure, or rival evidence reaching equivalence |

The licence establishes access, not monopoly pricing. Deposit durability is attacked by repricing, German concentration, platform bargaining power and large-bank funding competition. The proprietary-data moat is attacked by model drift, rival data accumulation, regulatory limits on data use and changes in product duration. Klarna reports approximately 3.4 million daily transactions, but it does not quantify its incremental predictive advantage over competitors.

Merchant count, consumer count, GMV, brand, AI, partnerships, card adoption and market growth are not additional moats: they are results, capabilities, product merit or market opportunities. Merchant and consumer multi-homing is direct evidence against switching costs and protected network effects.

No structural moat is established beyond Klarna’s present regulatory standing. The licence, deposit franchise and data support explicit-period Commerce Network and Funded Compounder economics, but R2 removes excess terminal returns; Section 7 shows no outcome with terminal return on new capital above the 9.27% hurdle.

## 4. Financial Analysis

Amounts are USD millions.

| Line | FY2025 | H1 2026 | H1 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 3,509 | 2,054 | 1,524 | **4,039** |
| Net income attributable to ordinary shareholders | (294) | (1) | (153) | **(142)** |
| D&A and impairment | 125 | 44 | 77 | **92** |
| Capex | 30 | 16 | 14 | **32** |
| Operating working-capital investment | 172 | (12) | (165) | **325** |
| SBC, already expensed | 157 | 67 | 85 | **139** |
| Operating income/(loss) | (230) | 44 | (136) | **(50)** |

The TTM calculation is FY2025 plus H1 2026 less H1 2025. The sources are Klarna’s [2025 Form 20-F, profit-and-loss and cash-flow statements](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm) and [H1 2026 interim statements, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

Earnings quality is mixed. TTM operating loss was \$50 million while adjusted operating income was \$192 million. TTM receivable-sale gains were approximately \$199 million, and the D&A line includes impairment for which a fully comparable interim split was unavailable. Adjusted earnings therefore do not measure owner cash.

The policy owner-cash bridge was a \$3.96 billion outflow: common loss of \$142 million, plus \$92 million D&A, less \$32 million capex, \$325 million operating working-capital investment, \$2.17 billion credit-book investment, \$565 million other financial-asset investment and \$820 million net funding repayment. This is not normalized earning power—the deposit outflow was unusually large—but it shows why lending reinvestment cannot be omitted.

Operating working capital is volatile and less important than the financial-asset book. D&A/revenue fell from 8.5% in 2022 to 2.3% TTM, while capex/revenue fell from 5.5% to 0.8%; past restructuring and impairment mean neither decline alone establishes durable leverage. SBC remains expensed and is never added back.

At June 30, cash and debt securities appeared to exceed a \$3 billion operating-liquidity judgment by about \$2 billion, but regulatory liquidity, pledged assets, customer deposits and upstreaming limits prevent treating that amount as distributable. Excess assets are therefore zero. Customer deposits were \$11.67 billion and notes and borrowings \$1.69 billion. Corporate debt is \$735 million for modeling purposes, but R7 leaves \$201 million of financial-institution liabilities unclassified.

FY2026 guidance was \$149–151 billion GMV, \$4.08–4.16 billion revenue, \$1.62–1.65 billion transaction-margin dollars and \$280–300 million adjusted operating income.

## 5. Outcomes

### Partition rule

1. **Capital Break first and absorbing.** Assign Capital Break upon bankruptcy, liquidation, statutory resolution, payment default, coercive exchange, distressed sale, regulatory takeover, formal restoration dilution above 20%, or a CET1 breach not cured within two consecutive quarter-ends.
2. **Regulated Retrenchment second.** If no capital break occurs, assign Regulated Retrenchment when a binding regulatory, credit, funding or partner constraint forces cessation or material restriction of activities representing at least 20% of prior-year revenue or GMV. It also applies when owner-cash margin is at or below negative 5% for two consecutive periods and management responds with material contraction.
3. **Commerce Network third.** If neither earlier condition applies, assign Commerce Network when direct products supply at least 25% of average P9–P10 transaction-margin dollars, P8–P10 owner-cash margin averages at least 5%, and cumulative post-P3 common issuance for ordinary growth does not exceed 10%.
4. **Funded Compounder fourth.** If Commerce Network fails, assign Funded Compounder when P8–P10 owner-cash margin averages at least 4%, CET1 remains at least two percentage points above its requirement at P9 and P10, and post-P3 common issuance remains at or below 10%.
5. **Checkout Utility is the residual.** Every solvent future not assigned above enters Checkout Utility.

Macro, German, regulatory, cyber, fraud, credit and partner shocks enter Capital Break if they cause a capital event, Regulated Retrenchment if they force the defined contraction, and otherwise remain conditions within the three solvent operating outcomes. The PriceRunner judgment is a separate contingent asset and never assigns an outcome.

### Commerce Network — 15%

Card, memberships, advertising, shopping and other direct services become a second material profit pool. Active consumers, repeat use and direct-product contribution rise enough to meet the 25% transaction-margin test, while policy owner-cash margin reaches 11.1% in P10. Evidence includes two million paying members, approximately 6.5 million active card users, increased revenue per consumer, Apple Upgrade and broader PSP distribution.

The strongest contrary evidence is that subscription, card and Apple contribution are undisclosed; Apple adds funding and residual-value exposure; platforms control placement; and no switching-cost or network-effect moat is established. The path uses the standing funding and share conventions. R2 permits existing advantages to operate during the explicit period but caps terminal return at the hurdle.

### Funded Compounder — 38%

Core checkout and consumer credit remain dominant while deposits, banking authorization, short asset duration, proprietary repayment data and renewable risk transfers permit profitable growth without material common-equity issuance. Q2 transaction-margin dollars rose faster than GMV, provision intensity improved, and Klarna had completed several forward-flow and significant-risk-transfer arrangements. Owner-cash margin reaches 8.1% in P10.

Contrary evidence includes German and platform deposit concentration, H1 deposit outflow, Fair Financing’s longer duration, gain recognition from receivable sales and one- to three-year funding commitments. Asset-linked deposits, warehouses and securitizations are operating liabilities rather than corporate debt; only the owner-funded portion of net investment enters owner cash. Terminal return is capped at $r$ under R2.

### Checkout Utility — 30%

Klarna remains a scaled and useful payment option, but merchant multi-homing, partner control, card and wallet substitution and pricing pressure prevent strong owner returns. Revenue continues growing and the business becomes modestly cash generative late in the forecast, but direct-product contribution remains below the Commerce Network threshold and P8–P10 owner-cash margin remains below the Funded Compounder test.

This path is supported by open, non-exclusive distribution and competitors with larger balance sheets or installed wallets. Against it, Klarna’s licence, deposits, underwriting history and improving transaction margin can still support better economics. Corporate debt follows the standing $L$ convention, asset-linked funding is netted against receivables, and the equity floor does not bind.

### Regulated Retrenchment — 14%

Binding regulation, remediation, credit/funding pressure or a material partner loss forces a product or geographic contraction while Klarna remains formally solvent. Revenue falls before stabilizing, operating funding covers less of the asset base, and owners finance the resulting shortfalls.

Supporting evidence includes the FTC draft complaint, Buyer Protection exposure, UK and EU affordability and complaint requirements, a prior Swedish FSA fine, customer-service concerns, German concentration and increasing exposure to longer-duration products. Against it, Klarna is already supervised, had substantial capital and liquidity buffers, and can alter underwriting quickly. Common equity has a negative unfloored value, so the zero floor binds. A formal resolution or distressed sale would instead be Capital Break.

### Capital Break — 3%

Funding withdrawal, credit losses and capital deterioration culminate in default, resolution, coercive recapitalization, distressed sale or liquidation. Common owners fund P1 and P2 shortfalls; a P3 capital event then places operating runoff in the resolution estate. R5 records the impairment needed to reduce common capital to zero.

The nonzero probability reflects bank leverage, deposit confidence, counterparty renewal and correlated credit, fraud and operational risks. Strong liquidity, short-duration assets, underwriting flexibility and executed risk transfers oppose it. This outcome departs from the ordinary DCF convention: it is valued using discounted pre-event owner contributions plus common recovery, not a continuing operating terminal value. Contractual hierarchy places common behind deposits, senior debt, Tier 2 and other creditors, so common recovery is zero and the equity floor binds.

### Decisive questions

| Question | How it was settled, and in which outcome |
|---|---|
| Are mature US and Fair Financing cohorts profitable after full costs and capital? | Not settled. Strong economics support Funded Compounder; modest economics produce Checkout Utility; severe losses can produce Regulated Retrenchment or Capital Break |
| Is the deposit advantage durable? | Current benefit established but durability made outcome-dependent by R2. Renewal and pricing distinguish Funded Compounder from the weaker paths |
| How much bargaining power do merchants and PSPs possess? | Non-exclusive access and multi-homing are established; undisclosed take rates and placement determine Commerce Network, Funded Compounder or Checkout Utility |
| Does proprietary data create measurable underwriting superiority? | Data volume exists, but incremental superiority remains unquantified; it supports explicit-period outcomes but not excess terminal returns |
| What is the cost of UK/EU regulation and the FTC matter? | Unsettled. Manageable costs remain inside solvent paths; material forced contraction is Regulated Retrenchment |
| Is customer service an economic constraint? | Unsettled. Poor retention or remediation conditions Checkout Utility and Regulated Retrenchment |
| Will the PriceRunner judgment create value? | Unsettled and excluded from operating outcomes; C6 retains it as a separate contingent asset |
| What are Apple Upgrade’s economics? | Unsettled. Profitable direct engagement supports Commerce Network; acceptable core economics support Funded Compounder; weak economics remain in Checkout Utility |
| What is customer LTV/CAC and product-level return on capital? | Not disclosed; decisive for the three solvent operating outcomes |
| How much liquidity can legally be upstreamed? | Not established; excess assets remain zero in every outcome |
| What is the valuation-date diluted count? | The 379.360221 million proxy is retained; R6 records the unresolved post-H1 dilution bound |

## 6. Risks and Findings

Principal risks and contrary evidence are:

- Fair Financing and Apple leases extend duration and may recognize provisions before revenue.
- Deposits are concentrated in Germany and materially sourced through third-party platforms.
- UK/EU regulation, the FTC inquiry and Buyer Protection may raise costs or reduce approvals.
- Merchant and consumer multi-homing weaken pricing power and retention.
- Non-exclusive PSP and technology relationships leave distribution partly controlled by partners.
- Multi-class voting, large equity awards and an unresolved diluted count create governance and dilution risk.
- The CFO and CMO transitions coincide with active bank-charter, funding and control initiatives.
- PriceRunner may create value, but appeal risk, sharing, tax and timing remain unknown.

### Findings ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal return disclosure used common NI and equity-funded reinvestment rather than NOPAT and total reinvestment. Correct NOPAT returns were 27.96% for Commerce Network, 27.32% for Funded Compounder, 4.55% for Checkout Utility and 0.81% for Regulated Retrenchment. | Confirmed | Yes | All outcomes and weighted value: \$0.00 exact |
| R2 | Assumption | Approximately 28% terminal returns in the two strongest outcomes lacked a barrier of matching magnitude. Funding cost was only about 10 bp below xIBOR, 41% of deposits used third-party platforms, competition is broad and data superiority is unquantified. Cap terminal RONC at $r$. | Confirmed | Yes | Commerce Network \$(4.56); Funded Compounder \$(2.48); weighted \$(1.63), estimates and included |
| R3 | Assumption | Period-1 quarterly weights were unsupported. Guidance supports about \$625.13 million for the remaining 2026 period, but no 2027 quarterly forecast. Exact quarterly allocation was withdrawn. | Confirmed | Yes | All outcomes and weighted value: \$0.00 exact |
| R4 | Assumption | Deposits and asset-linked funding were described as corporate borrowing. Reclassifying them as operating funding leaves the \$3.96 billion owner-cash total unchanged. | Confirmed | Yes | All outcomes and weighted value: \$0.00 exact |
| R5 | Assumption | Capital Break showed \$2.53 billion of P3 common capital despite zero recovery. A resolution impairment was required to reduce common capital to zero. | Confirmed | Yes | Capital Break and weighted value: \$0.00 exact |
| R6 | Outside discrepancy | October Forms 4 disclosed up to 4.665 million new ordinary equivalents, but exercise-price and issuer-wide dilution data remain incomplete. | Unresolved | No | Fully converted bound: Commerce Network \$(0.34), Funded Compounder \$(0.20), Checkout Utility less than \$(0.01), weighted \$(0.13) |
| R7 | Assumption | Only \$171 million of \$372 million in financial-institution liabilities is explicitly identified as asset-linked credit notes; \$201 million remains unclassified. | Partly confirmed | No | Not computable; changes both corporate debt and operating invested capital |
| C1 | Outside discrepancy | KTH Finance Society’s low-quality educational DCF defines free cash flow as operating profit less tax and omits credit-book, working-capital and fixed-asset reinvestment. | Rejected | No | Not computable from its published cash flows |
| C2 | Outside discrepancy | KTH adds \$5.5 billion of regulated bank liquidity as net cash, although it supports deposits, receivables and liquidity requirements. | Rejected | No | Mechanical effect: approximately +\$15 for every outcome and weighted value |
| C3 | Outside discrepancy | KTH uses an 8.2% WACC instead of the required 9.27% Treasury-plus-ERP hurdle. | Rejected | No | Commerce Network +\$6, Funded Compounder +\$3.11, Checkout Utility +\$0.21, weighted +\$2.09, estimates |
| C4 | Outside discrepancy | Morningstar classifies network effects as a narrow moat, but primary evidence establishes distribution and scale rather than captive demand, exclusivity or a protected feedback loop. | Rejected | No | Terminal-premium proxy: Commerce Network +\$4.56, Funded Compounder +\$2.48, weighted +\$1.63; exact Morningstar effect not computable |
| C5 | Outside discrepancy | Aggregated consensus shows substantially faster net-margin conversion than Funded Compounder despite similar P2 revenue. Primary evidence does not settle the future margin path. | Unresolved | No | Not computable without owner-cash, reinvestment and terminal schedules |
| C6 | Outside discrepancy | Klarna and the Swedish court confirm an approximately \$2.1 billion first-instance PriceRunner award, but appeal, timing, sharing and tax prevent a supported expected value. | Partly confirmed | No | Cannot compute; gross face amount is about \$6 per share, neither a signed expected effect nor a bound |

The review added no V findings.

### Sensitivities

| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing |
|---|---:|---:|---:|
| Commerce Network | Not recorded after R2 | Not recorded after R2 | \$26 |
| Funded Compounder | Not recorded after R2 | Not recorded after R2 | \$16 |
| Checkout Utility | \$0.47 | \$0.14 | \$0 floor |
| Regulated Retrenchment | \$0 | \$0 | \$0 floor |
| Capital Break | \$0 | \$0 | \$0 floor |

The pre-R2 rate sensitivities for the two strongest outcomes are no longer comparable because R2 changed terminal reinvestment. Their corrected plus/minus-100-bp results were not retained, so the gap is disclosed rather than reconstructed.

Open matters remain the exact diluted count under R6, the \$201 million liability classification under R7, PriceRunner’s net expected recovery under C6, product/cohort returns, regulatory-liquidity upstreaming capacity and the unrecorded corrected rate sensitivities.

Current sell-side reports from Morgan Stanley, UBS, JPMorgan and TD Cowen were inaccessible. Available outside work included a low-quality KTH educational DCF, Morningstar’s public landing page and quantitative rating, and lower-quality consensus aggregators. Rebased consensus showed P1 net income of about \$156 million against Funded Compounder’s \$84 million and P2 net income of \$387 million against \$182 million. P2 revenue differed by only about \$23 million, so the principal disagreement is margin conversion rather than scale. C5 remains unresolved because consensus lacks the owner-cash and reinvestment detail needed for valuation.

## 7. Sources and Calculations

### Source register

| Publisher | Document | Locator | Retrieved | Use |
|---|---|---|---|---|
| Klarna Group plc / SEC | [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm) | Cover; competition pp. 9–10; underwriting p. 80; funding pp. 151 and 157; deposits pp. 199–200; share rights p. 220; financial statements pp. F-4, F-8 and F-40–F-41 | Nov. 9, 2026; rechecked 14:48 CST | Security, business, moats, history, funding and creditor hierarchy |
| Klarna Group plc / SEC | [H1 2026 Interim Report](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm) | Balance sheet p. 4; cash flows p. 7; Notes 4–10, 13, 17 and 18 | Nov. 9, 2026 | Baseline, debt, shares, funding, contingencies and post-balance-sheet events |
| Klarna Group plc / SEC | [Q2 2026 Earnings Release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm) | Slides 8–12; “Outlook”; KPI and reconciliation tables | Nov. 9, 2026 | Current performance and FY2026 guidance |
| Klarna Group plc / SEC | [Form F-1/A](https://www.sec.gov/Archives/edgar/data/2003292/000200329225000024/klarnagroupplcf-1a3.htm) | Audited 2022–2024 statements and non-IFRS reconciliations, pp. 169–171 | Nov. 9, 2026 | Four-year history and one-offs |
| U.S. Treasury | [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 6, 2026 row; 10 Yr column | Nov. 9, 2026 | 4.86% risk-free term |
| NYU Stern / Aswath Damodaran | [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 adjusted-payout TTM ERP, line 13 | Nov. 9, 2026 | 4.41% ERP |
| CFPB | [The Buy Now, Pay Later Market](https://files.consumerfinance.gov/f/documents/cfpb_bnpl-market-report_2025-12.pdf) | Executive summary and Tables 1–3 | Nov. 9, 2026 | Industry scale and credit context |
| UK FCA | [Regulating Buy Now Pay Later](https://www.fca.org.uk/firms/regulating-buy-now-pay-later) | Implementation section | Nov. 9, 2026 | UK regulatory change |
| European Union | [Directive (EU) 2023/2225](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=celex%3A32023L2225) | Articles 2 and 48 | Nov. 9, 2026 | EU consumer-credit scope and timing |
| Apple | [Apple Upgrade launches in the United States](https://www.apple.com/newsroom/2026/07/apple-upgrade-launches-in-the-united-states/) | Program terms and footnotes | Nov. 9, 2026 | Apple distribution and duration |
| J.P. Morgan Payments | [Expanding Merchant Services with Klarna](https://www.jpmorgan.com/payments/newsroom/expanding-merchant-services-klarna-bnpl) | Agreement overview | Nov. 9, 2026 | Partner distribution |
| Affirm / SEC | [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1820953/000162828026059279/afrm-20260630.htm) | Key operating metrics | Nov. 9, 2026 | Rival scale |
| PayPal / SEC | [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm) | Item 1 and KPI table | Nov. 9, 2026 | Wallet and merchant-distribution competition |
| Block / SEC | [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1512673/000162828026012254/xyz-20251231.htm) | Note 6 | Nov. 9, 2026 | Afterpay and consumer-credit competition |
| SEC | [Sykes Form 4](https://www.sec.gov/Archives/edgar/data/2003292/000209942826000005/xslF345X06/primary_doc.xml), [Sandström Form 4](https://www.sec.gov/Archives/edgar/data/2003292/000209910726000004/xslF345X06/primary_doc.xml), [Fock Form 4](https://www.sec.gov/Archives/edgar/data/2003292/000209911226000006/xslF345X06/primary_doc.xml), [Siemiatkowski Form 4](https://www.sec.gov/Archives/edgar/data/2003292/000209710726000005/xslF345X06/primary_doc.xml) | Tables I–II | Nov. 9, 2026 | R6 dilution bound |
| KTH Finance Society | [Equity Research: Klarna Group](https://kthfinancesociety.org/wp-content/uploads/2025/10/Equity-Research-KLAR-Q4.pdf) | Valuation section and DCF/WACC appendix | Nov. 9, 2026 | C1–C3 outside-method comparison |
| Morningstar | [IPO Report: Klarna Goes Public at a Discount](https://www.morningstar.com/en-gb/business/insights/research/klarna-ipo-report) | Moat and fair-value discussion | Nov. 9, 2026 | C4 moat disagreement |
| MarketScreener | [KLAR Projected Financial Statements](https://uk.marketscreener.com/quote/stock/KLARNA-GROUP-PLC-194892731/finances/) | Annual and quarterly consensus tables | Nov. 9, 2026 | C5 consensus comparison |
| Stockholm Patent and Market Court | [Google Is to Pay Damages to PriceRunner](https://www.domstol.se/nyheter/2026/07/google-is-to-pay-damages-to-pricerunner/) | Judgment announcement | Nov. 9, 2026 | C6 contingent asset |
| Stripe | [EU BNPL Regulation Update](https://support.stripe.com/questions/eu-buy-now-pay-later-%28bnpl%29-regulation-update-november-20-2026-changes-to-klarna-future-payments?locale=en-GB) | Future-payments changes effective November 20, 2026 | Nov. 9, 2026 | European product reconfiguration |
| Financial Times / Markit | [KLAR Historical Prices](https://markets.ft.markitdigital.com/data/equities/tearsheet/historical?s=KLAR%3ANYQ) | November 6, 2026 row | Nov. 9, 2026 | \$13.60 completed-session quote |

### Valuation bridge

USD billions except per-share values. Capital Break’s first two columns represent discounted pre-event receipts and common recovery rather than explicit and terminal operating value.

| Outcome | PV of P1–P10 | PV of terminal value | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| Commerce Network | 3.62 | 7.04 | 0 | 10.65 | \$28 |
| Funded Compounder | 2.54 | 3.78 | 0 | 6.32 | \$17 |
| Checkout Utility | (0.16) | 0.26 | 0 | 0.10 | \$0.28 |
| Regulated Retrenchment | (2.64) | (0.52) | 0 | (3.17) | \$0 floor; unfloored \$(8) |
| Capital Break | (1.67) pre-event | 0 common recovery | 0 | (1.67) | \$0 floor; unfloored \$(4.40) |

### Terminal economics

| Outcome | Terminal growth | Reinvestment rate | Return on new capital | Moat behind return above hurdle |
|---|---:|---:|---:|---|
| Commerce Network | 3.0% | 32.36% | 9.27% | None above the hurdle; regulatory, funding and data advantages support the explicit period only |
| Funded Compounder | 3.0% | 32.36% | 9.27% | None above the hurdle; regulatory, funding and data advantages support the explicit period only |
| Checkout Utility | 2.5% | 54.96% | 4.55% | None; return is below $r$ |
| Regulated Retrenchment | 1.5% | 185.94% | 0.81% | None; common owner cash remains negative |
| Capital Break | None | Not meaningful | Not meaningful | No continuing business or terminal value |

### Key-year schedules

The present-value row discounts that period’s owner cash. In the terminal column it is the present value of the continuing value. Amounts are USD millions.

#### Commerce Network

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 5,102 | 8,787 | 11,683 | 12,034 |
| Owner-cash margin | (3.8)% | 7.2% | 11.1% | 8.9% |
| Owner cash flow | (196) | 631 | 1,302 | 1,071 |
| Present value | (179) | 405 | 536 | 7,037 |

#### Funded Compounder

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 4,839 | 7,090 | 8,842 | 9,107 |
| Owner-cash margin | (1.7)% | 6.7% | 8.1% | 6.3% |
| Owner cash flow | (81) | 476 | 713 | 576 |
| Present value | (74) | 305 | 294 | 3,782 |

#### Checkout Utility

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 4,279 | 4,845 | 5,302 | 5,435 |
| Owner-cash margin | (1.9)% | (0.9)% | 1.3% | 0.8% |
| Owner cash flow | (82) | (45) | 68 | 44 |
| Present value | (75) | (29) | 28 | 265 |

#### Regulated Retrenchment

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 3,461 | 2,381 | 2,460 | 2,496 |
| Owner-cash margin | (10.8)% | (17.1)% | (2.2)% | (3.9)% |
| Owner cash flow | (374) | (407) | (55) | (98) |
| Present value | (342) | (262) | (23) | (522) |

#### Capital Break

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 3,032 | 0 | 0 | — |
| Owner-cash/common-receipt margin | (37.6)% | Not meaningful | Not meaningful | — |
| Owner cash/common receipt | (1,141) | 0 | 0 | 0 |
| Present value | (1,044) | 0 | 0 | 0 |

### Rate, discount and terminal workings

Owner cash is:

$$
OCF_t=NI_t+\mathrm{D\&A}_t-\mathrm{Capex}_t-\Delta WC_t-I_{\mathrm{other},t}+\Delta Debt_t
$$

SBC remains inside net income. Deposits and asset-linked funding are included in operating assets and liabilities rather than $\Delta Debt_t$.

The hurdle is:

$$
r=y_{10}+\mathrm{ERP}=0.0486+0.0441=0.0927
$$

The period-$t$ discount factor and present value are:

$$
DF_t=(1+r)^t,\qquad PV_t=\frac{OCF_t}{DF_t}
$$

For Commerce Network, the P5 discount factor is $1.557774948$, giving:

$$
PV_5=\frac{630.654}{1.557774948}=404.843
$$

R2 requires terminal reinvestment sufficient to make terminal return on new capital equal the hurdle:

$$
I^*_{11}=\frac{NOPAT_{11}\times g}{r}
$$

Because corporate debt finances the share $L$ of investment, corrected terminal owner cash is:

$$
OCF^*_{11}=OCF_{11,\mathrm{old}}-(1-L)(I^*_{11}-I_{11,\mathrm{old}})
$$

For Commerce Network:

$$
I^*_{11}=\frac{1{,}552.344\times0.03}{0.0927}=502.377
$$

$$
OCF^*_{11}=1{,}333.922-(1-0.216049383)(502.377-166.582)=1{,}070.676
$$

Terminal value and its present value are:

$$
TV_{10}=\frac{OCF^*_{11}}{r-g}
       =\frac{1{,}070.676}{0.0927-0.03}
       =17{,}076.167
$$

$$
PV(TV)=\frac{17{,}076.167}{2.426662790}=7{,}036.893
$$

Adding \$3.617 billion of explicit-period value and dividing total equity value by 379.360221 million shares produces \$28.084777 before presentation rounding.

The weighted value is:

$$
V_{\mathrm{weighted}}=\sum_i p_iV_i
$$

Using the final probabilities and unrounded outcome values gives **\$11 per share** after required presentation rounding. Probabilities total exactly **1.000000000**.

### Recalculation checks

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| Commerce Network | \$28 | \$28 |
| Funded Compounder | \$17 | \$17 |
| Checkout Utility | \$0.28 | \$0.28 |
| Regulated Retrenchment | \$0 | \$0 |
| Capital Break | \$0 | \$0 |

The complete annual schedules for every outcome are part of the valuation model and are not reprinted.