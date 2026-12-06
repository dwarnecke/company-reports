# YUMC — Weigh stage

## Conclusion

Yum China’s most likely future is not full delivery of management’s expansion algorithm, but a **durable core** in which protected brand rights and supply-chain scale preserve cash generation while store productivity, pricing and Pizza Hut returns remain mixed. I assign:

- **33%** to an IP-and-franchise flywheel.
- **41%** to the durable-core residual.
- **15%** to store retrenchment caused principally by weak new-unit economics, cannibalization or lasting demand damage.
- **9%** to delivery-platform economics capturing enough value to cause structural margin compression.
- **2%** to default, coercive restructuring or liquidation.

These are unconditional subjective judgments derived from primary evidence. They sum directly to **1.000000000000** without rescaling. No market quote, consensus forecast, analyst price target or reverse DCF was used.

Labels throughout are **[F] sourced fact**, **[D] derived amount**, and **[J] judgment**.

## Valuation date and security

PowerShell `Get-Date` returned **November 10, 2026** in the America/Chicago time zone. The ten forecast periods therefore run from November 10, 2026 through November 10, 2036.

The security is **Yum China Holdings, Inc. common stock, $0.01 par value**, listed on the NYSE as **YUMC** [F]. The same class is listed on HKEX as 9987; there is no second voting class. [S1], cover.

## Owner-cash baseline

Outcome economics use the policy bridge:

> normalized net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing.

SBC is already an expense and is not added back.

The following historical bridge is mechanical because it starts from reported attributable net income. Future period tests use normalized net income, with any adjustment documented from the filings. FY2021 was reviewed but excluded from this sizing anchor because its reported earnings contained a $628 million remeasurement gain. All figures are US$ millions. [S1], statements and Notes 3 and 10; [S2], pp. 89–91; [S16], consolidated statements.

| Period | Revenue [F] | Attributable NI [F] | D&A [F] | Capex [F] | WC investment [D] | Pre-financing operating owner cash [D] | Margin [D] |
|---|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 9,569 | 442 | 602 | 679 | (203) | 568 | 5.935834% |
| FY2023 | 10,978 | 827 | 453 | 710 | (24) | 594 | 5.410822% |
| FY2024 | 11,303 | 911 | 476 | 705 | 31 | 651 | 5.759533% |
| FY2025 | 11,797 | 929 | 448 | 626 | 109 | 642 | 5.442062% |
| TTM through September 2026 | 12,709 | 1,004 | 473 | 658 | 8 | **811** | **6.381305%** |

The full TTM policy bridge was:

- Pre-financing operating owner cash: **$811 million [D]**.
- Pizza Hut IP acquisition, an identified reinvestment: **$(1,202) million [F]**.
- Net borrowing: **$1,510 million [D]**.
- Full policy owner cash: **$1,119 million [D]**, or **8.804784%** of revenue.

The 8.80% result is not recurring operating economics: acquisition reinvestment and its debt financing largely offset each other. Outcome margins below therefore mean **pre-financing operating owner-cash margin**. Full owner cash subsequently adds net borrowing; each outcome states its financing path.

The reproducible calculations, including a decimal-arithmetic test, probability total and period dates, are in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261110T211345Z-dd7e/workings/02-weigh-outcomes.ps1:1).

## Evidence that determines the outcomes

### Expansion can compound—but the cohort evidence is missing

Yum China had 19,989 stores at September 30, 2026, opened a record 692 net stores in Q3, and raised 2026 guidance to more than 20,500 stores and 2,400 net additions. Franchisees supplied 44% of Q3 openings, although only 19% of the total system was franchised. The company reported 3% system-sales growth but a 3% same-store-sales decline; KFC transactions increased 3% while ticket fell 5%. [S3], Highlights, KFC and Outlook.

Management said more than half of new stores were in new cities, strategic locations or trade zones without existing dine-in or delivery coverage. It nevertheless acknowledged that some sales transfer occurs. It continues to claim two-to-three-year new-store payback, but has not disclosed closure-adjusted cohort cash returns, maturation curves or city-level sales transfer. New Pizza Hut stores take about three years to mature. [S4], pp. 5 and 8–12, 17–18.

This supports both the successful flywheel and store-retrenchment candidates. It does not establish which will occur.

### Pizza Hut ownership improves known economics but does not prove the acquisition return

The $1.2 billion acquisition removed a 3% licence payment. Management estimates the saving at 2.8 percentage points of Pizza Hut restaurant and operating margin after VAT and expects more than 800 Pizza Hut openings in each of 2027 and 2028. [S6], lines 6–12.

The previous twelve months’ licence fees were approximately $62 million net of tax. That is a **5.166667% simple fee yield [D]** on the purchase price and **0.487843% [D]** of current TTM Yum China revenue, before higher growth or incremental brand investment. The bridge loan’s approximate annual interest at the stated 1.9% rate is **$23.788 million [D]** before tax and refinancing effects.

Seven post-closing weeks contributed about 30 basis points to group Q3 margins, and the acquisition added approximately $0.02 to Q3 diluted EPS after interest, financing costs and tax. Management now targets Pizza Hut restaurant margin around 17% or slightly higher by 2028, but expects to reinvest part of the royalty saving in immature stores and Burger Bar modules. [S4], pp. 4 and 12–13.

The transaction therefore has a demonstrated fee-saving mechanism, while its store-growth return remains prospective. A separate “Pizza Hut success” outcome was merged into O1 because the claimed causal chain is the same: IP savings lower store-opening thresholds, franchise capital accelerates expansion, and logistics density spreads fixed costs.

### Platform exposure is material but not yet controlling

Delivery represented approximately 54% of company sales in Q3. Rider cost added more than 150 basis points of pressure in the first half of 2026, moderating to about 30 basis points in Q3. Management expects delivery mix to remain in the mid-50s in 2027. [S3], Highlights; [S4], pp. 10 and 15–17.

The danger is not simply delivery growth. It is that aggregator subsidies, merchant contributions, rider expense and customer access alter who retains the order economics. Management’s own historical account is cautionary: Pizza Hut pursued subsidized sales in 2017 and suffered when subsidies were withdrawn in 2018. It says its present policy is not to “buy sales.” In Q2 2025, about 70% of total sales occurred outside third-party delivery aggregators, providing a meaningful counterweight. [S14], pp. 2 and 7–10.

Effective April 10, 2026, China’s platform-pricing rule prohibited platforms from forcing merchants into promotions or shifting platform-funded subsidy costs to merchants or riders. That mitigates one squeeze mechanism but does not eliminate rider costs, commission bargaining or traffic dependence. [S8], paras. 2–6.

Platform squeeze is therefore retained separately from store retrenchment. One damages economics through the channel; the other through unit density, cohort returns and network capital.

### Competition makes white-space evidence less decisive

Primary competitor records show that:

- McDonald’s exceeded 7,700 mainland restaurants at December 2025 and is pursuing 10,000. [S10], company description; [S11], growth-plan announcement.
- Domino’s China ended 2025 with 1,315 stores, planned approximately 350 openings in 2026, and reported about twelve-month cash payback for recent new-market stores. Its 2025 store-level margin was 13.7%. [S12], pp. 4–9.
- Luckin had 30,888 China stores at year-end 2025, including 10,814 partnership stores, directly contesting coffee, breakfast, snack and delivery occasions. [S13], Item 4 and operating review.

National Bureau of Statistics data show nine-month 2026 catering revenue rising 2.4%, including only 1.3% growth among above-designated-size catering enterprises. [S7], paras. 19–31 and table.

The market can support multiple scaled chains, but these records prevent treating low chain penetration or unserved cities as a Yum China moat. They increase both the probability that chainification creates demand and the probability that rivals contest the same locations and occasions.

### The balance sheet supports refinancing, but the refinancing is unfinished

At September 30, 2026, Yum China reported $535 million cash, $1.132 billion short-term investments and $670 million long-term deposits and notes, against $1.549 billion short-term borrowings. The latter included the $1.252 billion Pizza Hut bridge loan, due within twelve months of issuance. [S1], balance sheet and Notes 9 and 11.

Management is considering long-term financing alternatives and says existing cash, operations and facilities are sufficient for the next twelve months. It also states that acceptable capital-market access is not assured. [S1], MD&A “Liquidity and Capital Resources.”

Unresolved transfer-pricing and Bulletin 7 tax matters are potentially significant but cannot be estimated. [S1], Note 15; [S2], Income Taxes. These exposures are conditions inside operating outcomes unless they cause a payment default or coercive restructuring, in which case O5 applies.

## Moat constraints on the paths

Only the following research-stage moats support growth, margins or terminal returns:

- The exclusive KFC mainland-China licence, initially through October 31, 2066 and thereafter subject to good-standing renewal [F]. [S15], §§2.1–2.3, 3.1–3.2 and 13.1–13.2.
- Owned Pizza Hut mainland-China trademarks and related IP [F]. [S1], Note 3.
- Installed central procurement and logistics density [F/J]. [S2], Business.
- Rolling, generally ten-year franchise agreements and brand-specific franchise investment [F]. [S2], Business.

Store count, digital membership, management execution, menu innovation, small formats and chainification are not treated as moats. Current brand pricing power remains unproved; Q3 ticket declines are contrary evidence. Consequently, O1’s longer-run returns rest on protected IP, logistics cost advantage and contracted franchise economics—not on the mere continuation of rapid openings.

## Candidate dispositions

- **IP savings, franchise acceleration and white-space formats:** merged into O1 because they form one causal chain.
- **Partial execution with retained core economics:** retained as O2, the residual operating outcome.
- **Cannibalization, poor cohort maturation and franchise/site failures:** retained as O3 and broadened to include any lasting demand or operating shock that forces network-capital retrenchment.
- **Aggregator, rider and subsidy economics:** retained separately as O4 because its observable causal mechanism differs from weak store cohorts.
- **Bridge-loan, tax or other payment failure:** retained as the separate O5 restructuring outcome.
- **Emerging-brand breakout:** rejected as a separate outcome. “All Other” generated only $2 million of nine-month 2026 operating profit and includes substantial intersegment delivery activity. It remains an O1/O2 condition. [S1], segment table.
- **Social-insurance enforcement:** rejected as a separate outcome. Management states that full-time contributions already use actual wages; continuing labour inflation remains a cost condition in O2–O4. [S4], pp. 15–17.
- **Buybacks and dividends:** rejected as a business outcome. They affect shares and financing, not the restaurant mechanism.
- **Macro, food-safety, cyber, geopolitical and general regulatory shocks:** cross-cutting conditions assigned by their resulting operating or financing effect under the partition rule.

## Probability judgments

**O1, 33% [J].** Support comes from record openings, 44% franchise participation in Q3 additions, ten consecutive quarters of operating-margin expansion, positive same-store transactions, a contractual Pizza Hut fee saving and management’s evidence that over half of new stores are in nominal white space. Contrary evidence is the 3% Q3 same-store decline, falling tickets, three-year Pizza Hut maturation, absence of disclosed cohort returns and aggressive competing build-outs. The probability rises within the branch if Pizza Hut’s full-year margin approaches 17%, the disclosed new-store payback survives maturation, and franchising adds rather than replaces company development.

**O2, 41% [J].** This is the largest probability because KFC and Pizza Hut IP, logistics scale and positive owner cash provide meaningful durability, while the evidence does not yet support either management’s full flywheel or a structural collapse. The historical mechanical operating owner-cash margin clustered around 5.4%–6.4%. Contrary evidence is the lack of measured pricing power, modest catering growth and persistent price competition.

**O3, 15% [J].** Yum China is adding stores at roughly 13% of the prior year-end base, acknowledges some sales transfer, and is opening many units whose mature returns remain unobserved. The probability is limited by management’s stated two-to-three-year hurdle, more than half of new locations being nominally incremental, low recurring impairment expense to date, and flexible leases/franchising.

**O4, 9% [J].** Delivery mix, 2026 rider-cost pressure, subsidy-sensitive comparisons and the company’s own 2017–2018 Pizza Hut experience support a distinct channel-risk branch. The probability is below O3 because pressure moderated sharply in Q3, management retained most sales outside third-party aggregators in 2025, and the new platform-pricing rule restricts forced merchant participation.

**O5, 2% [J].** The short bridge maturity and unquantified tax exposures make a rupture path non-zero. The probability remains low because financial assets exceeded funded short-term borrowing, the core operation generates cash, the bridge rate is low, and management reports sufficient twelve-month liquidity. O5 is about actual default or restructuring, not merely higher refinancing interest.

## Sources

Primary sources were retrieved November 10, 2026, approximately 15:14–15:44 CST. Outside sources were used only to identify topics; their estimates, ratings and valuation conclusions did not enter the probabilities.

- [S1] — SEC/Yum China, *Form 10-Q for the quarter ended September 30, 2026*, filed November 5, 2026, accession 0001193125-26-448295; cover, statements, Notes 3, 9, 11 and 15, and MD&A “Liquidity and Capital Resources.”
- [S2] — SEC/Yum China, *2025 Form 10-K*, filed February 27, 2026, accession 0001193125-26-082824; Business pp. 1–10, MD&A pp. 66–76, statements pp. 89–91, tax and risk sections.
- [S3] — Yum China, *Yum China Reports Third Quarter 2026 Results*, November 3, 2026; Highlights, KFC, Pizza Hut and 2026 Outlook.
- [S4] — Yum China, *3Q26 Financial Results Earnings Call Transcript*, November 3, 2026; pp. 3–18.
- [S5] — Yum China, *Yum China Unveils “RGM 3.0” Strategy and Three-Year Financial Outlook at 2025 Investor Day*, November 16, 2025; “Delivering Results” targets.
- [S6] — Yum China, *Yum China Completes the Acquisition of Ownership of the Pizza Hut Brand in Mainland China*, August 7, 2026; lines 6–23.
- [S7] — National Bureau of Statistics of China, *Total Retail Sales of Consumer Goods from January to September 2026*, October 20, 2026; paras. 19–31 and catering table.
- [S8] — State Administration for Market Regulation, *Three departments guide platform enterprises in implementing the Internet Platform Pricing Conduct Rules*, April 9, 2026; paras. 2–6.
- [S9] — State Administration for Market Regulation, *Provisions on Online Catering Service Operators’ Implementation of Primary Food-Safety Responsibilities*, Order No. 123, effective June 1, 2026; arts. 1–8.
- [S10] — McDonald’s China, *2026 Lunar New Year campaign and company description*, January 28, 2026; “About McDonald’s China.”
- [S11] — McDonald’s China, *McDonald’s increases its stake in McDonald’s China and advances toward 10,000 restaurants by 2028*, November 20, 2023.
- [S12] — HKEX/DPC Dash, *Annual Report 2025*, April 29, 2026; pp. 4–9, financial highlights and business review.
- [S13] — SEC/Luckin Coffee, *2025 Form 20-F*, accession 0001104659-26-035712; Item 4 and operating review.
- [S14] — Yum China, *2Q25 Financial Results Earnings Call Transcript*, August 5, 2025; pp. 2 and 7–10.
- [S15] — SEC/Yum China and Yum! Brands, *Amended and Restated KFC Master License Agreement*, Exhibit 10.1, 2026; §§2.1–2.3, 3.1–3.2, 13.1–13.2 and 15.4.4.
- [S16] — SEC/Yum China, *2022 Form 10-K*, accession 0000950170-23-005571; consolidated statements, segment tables and special-items reconciliation.
- [X1] — Caixin Global, *China’s Catering Sector Rethinks Growth After Toxic Subsidy-Fueled Boom*, October 9, 2026; outside lead, paras. 1–10, 20–24 and 33–39.
- [X2] — Reuters/MarketScreener, *Chinese e-commerce moves to next phase after delivery price war changes shopping habits*, September 3, 2026; outside lead.
- [X3] — Le Monde, *In China, more and more restaurants push back against the dominance of delivery apps*, October 21, 2026; outside lead.
- [X4] — UOB Kay Hian, *Yum China 3Q26: SSSG Misses But Margin Beat; Store Expansion Target Raised*, November 4, 2026; outside lead only.
- [X5] — Seeking Alpha, *Yum China Q3 2026: Volume-Driven Growth Masks Organic Top-Line Pressure*, November 2026; outside judgment only.

[S1]: https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm
[S2]: https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm
[S3]: https://ir.yumchina.com/news-releases/news-release-details/yum-china-reports-third-quarter-2026-results
[S4]: https://ir.yumchina.com/static-files/6622567f-cc68-4399-8f31-f4e88459b2e8
[S5]: https://ir.yumchina.com/news-releases/news-release-details/yum-china-unveils-rgm-30-strategy-and-three-year-financial/
[S6]: https://ir.yumchina.com/node/18291/pdf
[S7]: https://www.stats.gov.cn/english/PressRelease/202610/t20261020_1965662.html
[S8]: https://www.samr.gov.cn/xw/zj/art/2026/art_c8acc9fcb0c74fc4ad9efb1a226a4f6b.html
[S9]: https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/fgs/art/2026/art_d04d512f5ad8470eb61a652c0061dc3a.html
[S10]: https://www.mcdonalds.com.cn/news/20260128-Zhu-Ni-Jin-Nian-Jin-Gong-Men
[S11]: https://www.mcdonalds.com.cn/news/20231120
[S12]: https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0429/2026042902262.pdf
[S13]: https://www.sec.gov/Archives/edgar/data/1767582/000110465926035712/lk-20251231x20f.htm
[S14]: https://ir.yumchina.com/system/files-encrypted/nasdaq_kms/assets/2025/08/06/0-31-57/YUMC%202Q25%20Earnings%20Call%20Transcript.pdf
[S15]: https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm
[S16]: https://www.sec.gov/Archives/edgar/data/1673358/000095017023005571/yumc-20221231.htm
[X1]: https://www.caixinglobal.com/2026-10-09/in-depth-chinas-catering-sector-rethinks-growth-after-toxic-subsidy-fueled-boom-102491752.html
[X2]: https://ca.marketscreener.com/news/chinese-e-commerce-moves-to-next-phase-after-delivery-price-war-changes-shopping-habits-ce7858d3df8afe2c
[X3]: https://www.lemonde.fr/en/economy/article/2026/10/21/in-china-more-and-more-restaurants-push-back-against-the-dominance-of-delivery-apps_6760591_19.html
[X4]: https://www.uobkh.com.hk/en/research/company-hk-yum-china-holdings-inc-04112026
[X5]: https://seekingalpha.com/article/4962971-yum-china-q3-2026-volume-driven-growth-masks-organic-top-line-pressure-reiterate-neutral

## Partition rule

### Observation dates and measurements

The period ends are:

- P1: November 10, 2027
- P2: November 10, 2028
- P3: November 10, 2029
- P4: November 10, 2030
- P5: November 10, 2031
- P6: November 10, 2032
- P7: November 10, 2033
- P8: November 10, 2034
- P9: November 10, 2035
- P10: November 10, 2036

At every period end, use the latest filed TTM financial information available on that date and the nearest disclosed store count. Normalize attributable net income only for separately identified non-recurring items. Owner-cash margin is normalized attributable NI + D&A − capex − narrow operating-WC investment − other identified reinvestment, divided by revenue, before net borrowing. Full owner cash then adds new funded debt less principal repayments.

### Ordered assignment tests

Apply these tests at P10 to the complete history, in order. Earlier resolution is provisional because a later financial rupture overrides every operating result.

1. **O5 Financial rupture.** Assign O5 immediately if, during P1–P10, Yum China has an uncured payment default, coercive debt exchange, court-supervised insolvency, liquidation, creditor-forced control transfer, or forced loss/sale of the KFC licence or Pizza Hut IP that destroys the going concern. Ordinary refinancing at a higher rate is not O5.

2. **O4 Platform squeeze.** If O5 does not apply, assign O4 when, at two consecutive period ends from P2 onward:

   - Delivery remains at least 50% of company sales; and
   - Filing, regulator or contractual evidence identifies aggregator commissions, merchant-funded promotions, rider expense or platform access terms as a principal cause of deterioration; and
   - Group restaurant margin is no more than 15.0% or normalized pre-financing owner-cash margin is no more than 4.5%.

   A single P10 observation qualifies only if an executed platform contract or enacted rule makes the effect continuing beyond P10. If platform pressure also causes store closures, O4 takes precedence because the channel mechanism is observed first.

3. **O3 Store retrenchment.** If neither prior test applies, assign O3 when weak unit or demand economics cause both a network-retreat signal and weak cash economics at two consecutive period ends from P3 onward.

   A network-retreat signal is any of:

   - Store count at least 5% below its prior high;
   - Net unit growth no greater than 1% together with closures and impairment of at least 0.5% of revenue;
   - A disclosed mature new-store cash payback above four years, abandonment of the two-to-three-year hurdle because of unit returns, or material franchisee failures;
   - A two-period average same-store-sales decline of at least 2% accompanied by a disclosed capital or opening retrenchment.

   Weak cash economics means normalized owner-cash margin no greater than 5.0% or group operating margin no greater than 9.5%. The causal record must identify cannibalization, weak cohorts, site/franchise failures, competitive displacement or lasting demand/brand damage—not primarily platform costs. A one-period P10 result qualifies only if management has announced a permanent network retrenchment.

4. **O1 IP franchise flywheel.** If O3–O5 do not apply, assign O1 if, by P5:

   - Total stores are at least 30,000;
   - P0–P5 constant-currency system-sales CAGR is at least 5%;
   - At least 35% of cumulative P1–P5 net additions were franchise-funded;
   - Group operating margin is at least 11.5% and Pizza Hut restaurant margin is at least 16.5% in at least two of P3–P5; and
   - Average normalized pre-financing owner-cash margin over P3–P5 is at least 7.0%.

   These are joint tests. Meeting only store count or only margin does not qualify. A future that reaches these levels only after P5 remains O2 because it did not produce the timely compounding mechanism defined here.

5. **O2 Durable core.** Assign every remaining future to O2. This includes mixed execution, delayed success, temporary macro/food-safety/cyber shocks that neither cause restructuring nor persistent network retreat, and ordinary refinancing at higher cost.

### Cross-cutting shocks

- A macroeconomic, food-safety, cyber, geopolitical or regulatory shock that causes default is O5.
- A platform rule or contract that satisfies the channel test is O4.
- A shock that causes persistent store closures and weak unit economics is O3.
- A shock that is absorbed without those consequences remains O1 if all success tests are met; otherwise it is O2.
- Tax assessments and cash-transfer restrictions follow the same rule: O5 if they cause restructuring, O3 if they force network retrenchment, otherwise O2 or O1 under the operating tests.

### Pairwise overlap and coverage check

- **O1/O2:** O1 requires all five P5 tests; O2 is the explicit residual.
- **O1/O3:** the O3 retreat and weak-cash tests conflict with O1’s growth and cash tests; if an unusual recovery produces both, O3’s earlier priority decides it.
- **O1/O4:** O4’s persistent owner-cash or restaurant-margin impairment conflicts with O1’s margin tests; O4 has priority regardless.
- **O1/O5:** any rupture overrides O1.
- **O2/O3:** O3 is tested first; a mixed or temporary shortfall that fails O3 remains O2.
- **O2/O4:** O4 is tested first; channel pressure below its persistence or materiality threshold remains a condition inside O2.
- **O2/O5:** any rupture overrides O2.
- **O3/O4:** platform causation is tested first; all other qualifying network retrenchment is O3.
- **O3/O5:** any rupture overrides store retrenchment.
- **O4/O5:** any rupture overrides platform squeeze.

Because the tests are ordered and O2 receives the residual, every possible future is assigned exactly once.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **IP franchise flywheel** | Pizza Hut fee savings lower new-store hurdles; KFC/Pizza Hut formats and side-by-side modules add genuinely incremental occasions; at least 35% of openings use franchise capital; procurement/logistics density spreads fixed costs. Company revenue CAGR is approximately 5%–7% through P5 and 4%–6% in P6–P10 [J], with system sales at least 5%. Pre-financing owner-cash margin reaches 7%–8% by P5 and 7.5%–9% by P10 [J]. Bridge debt is refinanced or repaid by P1; replacement borrowing offsets bridge repayment, so refinance is approximately net-zero borrowing, followed by non-positive net borrowing as debt amortizes. Capital returns do not require incremental debt. | **33% [J]** | Contractual IP, Q3 franchise participation, margin execution and disclosed fee savings support the mechanism. Falling tickets, absent cohort returns, three-year Pizza Hut maturation and competitor expansion keep it below one-third certainty. | Operating evidence decisive at **P5, November 10, 2031**; final classification at P10 because later rupture overrides. |
| O2 | **Durable core** | Protected KFC/Pizza Hut demand and logistics scale preserve cash, but new-store returns, pricing and franchise execution are mixed. Company revenue grows roughly 3%–5% through P5 and 2%–4% thereafter [J]; same-store sales fluctuate around −1% to +1%; operating margin is about 9.5%–11.5%; pre-financing owner-cash margin remains 5%–7% [J]. Bridge debt is refinanced or repaid, shareholder returns flex with cash generation, and later net borrowing is zero or negative. | **41% [J]** | This best matches the positive 5.4%–6.4% historical cash anchor, genuine IP/logistics barriers and lack of demonstrated pricing power or cohort evidence. It includes delayed or incomplete success. | **P10, November 10, 2036**, as the residual after every other test. |
| O3 | **Store retrenchment** | Aggressive density, weak cohorts, franchise/site failures or durable demand damage cause closures, impairments and reduced openings. Revenue grows only 0%–3% before retrenchment and ranges from −2% to +2% during the retreat [J]. Pre-financing owner-cash margin falls to 2%–5%, later recovering toward 4%–6% only after capex and store count are cut [J]. Refinancing succeeds, but buybacks are reduced or suspended; no incremental debt funds expansion. | **15% [J]** | Q3 unit growth materially exceeded system-sales growth; management acknowledges sales transfer and Pizza Hut stores require about three years to mature. White-space openings, low current impairment and the stated payback hurdle are contrary evidence. | Earliest at **P4, November 10, 2030**, after two qualifying observations; otherwise by P10. |
| O4 | **Platform squeeze** | Delivery remains central, while aggregator access, promotions, commission or rider costs capture a larger share of each order. Restaurant margin remains no more than 15% or pre-financing owner-cash margin no more than 4.5%; revenue can still grow 1%–4% because low-margin delivery orders obscure the deterioration [J]. Expansion slows; refinancing occurs only with reduced capital returns, and net borrowing thereafter is zero or negative. | **9% [J]** | Delivery is already 54%; rider pressure reached more than 150 basis points in 1H2026; subsidy withdrawal has previously hurt Pizza Hut. Moderating Q3 cost pressure, direct channels and platform-pricing rules are material counterevidence. | Earliest at **P3, November 10, 2029**, after two qualifying observations; otherwise by P10. |
| O5 | **Financial rupture** | Bridge refinancing, tax, regulatory or another severe shock produces default, coercive restructuring, forced asset/IP sale or liquidation. Pre-financing owner cash may be positive or negative, but equity cash flows and per-share value depend on the restructuring waterfall rather than a going-concern margin. Capital returns stop; emergency borrowing, asset sales and creditor recoveries replace the ordinary financing path. | **2% [J]** | The $1.252 billion bridge is short-dated and permanent financing is not executed; tax exposure is unquantified. Against this, the company has positive operating cash, substantial liquid assets and says twelve-month resources are sufficient. | **Immediately upon the event**, at any P1–P10 observation. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Store expansion versus same-store dilution | Goldman Sachs and CICC Q3 call questions; UOB and Seeking Alpha outside commentary [X4][X5] | Q3 transcript acknowledges some sales transfer, says more than half of openings lack existing dine-in/delivery coverage, and retains a two-to-three-year payback hurdle. Q3 system sales rose 3% while same-store sales fell 3%. [S3][S4], pp. 8–10 and 17–18 | **Drives O1 and O3.** Cohort return disclosure, rather than gross openings, will decide the branch. |
| Pizza Hut system-sales growth and acquisition return | Morgan Stanley Q3 call question; management acquisition announcement | Ownership removes a 3% fee, estimated to add 2.8 points to Pizza Hut margin; management targets about 17% margin and 800 annual openings, while acknowledging three-year maturation. [S4], pp. 12–13; [S6] | **Drives O1; conditions O2 and O3.** The saving is established, but the store-growth return is not. |
| Same-store sales recovery | Bank of America and Jefferies Q3 questions | Management gave no full-year 2026 same-store-sales guidance, cited subsidy and holiday comparisons, and targeted 0%–2% for 2027. [S4], pp. 10–14 | **Conditions O1–O3.** A one-quarter comp is not a distinct outcome; sustained transactions, ticket and store transfer enter the operating tests. |
| Delivery-subsidy and aggregator economics | Goldman Sachs, Bank of America and Jefferies Q&A; Caixin, Reuters and Le Monde outside reporting [X1][X2][X3] | Delivery was 54% of sales; rider pressure exceeded 150 bps in 1H and was about 30 bps in Q3. Management described its 2017–2018 subsidy experience and says it will not buy sales. [S3][S4][S14] | **Drives O4; conditions every other outcome.** The channel mechanism is retained separately because revenue can rise while owner cash falls. |
| Platform-pricing regulation | Regulator announcements and industry reporting | Effective rules prohibit forced merchant participation in promotions and shifting platform subsidies to merchants or riders. [S8] | **Conditions O4**, reducing but not eliminating its probability. Rejected as a standalone regulatory outcome. |
| Social-insurance enforcement | UBS Q3 call question | Management says full-time social-security contributions already use actual wages and therefore expects no incremental compliance effect, while labour cost itself will not decline. [S4], pp. 15–17 | **Conditions O2–O4; rejected as a separate outcome.** Contrary independent payroll evidence was not available. |
| McDonald’s, Domino’s and coffee-chain build-out | News coverage and company announcements | McDonald’s reported more than 7,700 stores and a 10,000-store goal; Domino’s planned about 350 2026 additions; Luckin had 30,888 China stores. [S10][S11][S12][S13] | **Conditions O1–O4.** Competitor entry can both validate chain demand and impair Yum China unit returns; it is not an independent future. |
| Pizza Hut bridge refinancing | Management acquisition announcement and latest filing | $1.252 billion CNH bridge balance, approximately 1.9%, up to twelve months; long-term options remain under evaluation and access is not assured. [S1], Note 9 and Liquidity; [S6] | **Drives O5; conditions financing in O1–O4.** Higher interest alone is not O5; missed or coercively restructured payment is. |
| Capital returns | Management guidance and Q3 announcement | Management targets approximately 100% of annual company-defined FCF after NCI dividends from 2027, but states returns can change with market conditions and capital needs. [S1], MD&A; [S3][S5] | **Rejected as an operating outcome.** It affects share count and financing in the model stage, not restaurant causation. Company-defined FCF is not substituted for the policy owner-cash bridge. |
| Side-by-side modules and emerging brands | Management announcements | KCOFFEE, KPRO and Burger Bar showed rollout and claimed incremental sales; “All Other” produced only $2 million of 9M2026 operating profit and includes delivery activity. [S1], segment table; [S3][S4] | **Conditions O1/O2; rejected as a separate outcome** until independently material cash economics are disclosed. |
| Tax audit and Bulletin 7 | Latest filings and auditor discussion | Transfer-pricing audit remains open; Bulletin 7 allocation could be significant but is neither probable nor estimable from disclosed data. [S1], Note 15; [S2], Income Taxes | **Conditions O2/O3 or drives O5** only if payment causes restructuring. The missing assessment amount prevents further sizing. |
| Food safety, cyber and geopolitical disruption | Management risk disclosures | The 10-Q identifies food safety, IT/data, licence, delivery-partner and China–U.S. risks but reports no current event that supports a separate path. [S1], Risk Factors | **Conditions outcomes under the partition rule; rejected as standalone outcomes.** Their assignment depends on whether they cause platform squeeze, network retrenchment, rupture or are absorbed by the core. |