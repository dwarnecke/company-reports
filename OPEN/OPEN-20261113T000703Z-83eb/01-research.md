# Opendoor Technologies Inc. — research stage

## Research conclusion

Opendoor is a leveraged residential-inventory business, not a fee-only software marketplace. It buys homes as principal, records the entire resale price as revenue, and earns a comparatively thin spread after acquisition, renovation, selling, holding and financing costs. Consequently, revenue alone says little about economic value; acquisition quality, inventory velocity, contribution after property financing, fixed operating cost, inventory funding and dilution are the decisive variables.

Two advantages satisfy the policy’s minimum definition of a current moat, but neither is structural:

1. Opendoor’s proprietary home-condition and transaction dataset may reduce underwriting cost and improve offer accuracy relative to firms without comparable closed-loop data.
2. Its purchasing volume and installed trade-partner network may provide repair/material cost advantages over much smaller iBuyers.

Both are classified as outcome-dependent. Neither has produced a consistently positive return after property financing and corporate cost, and both can erode through public-data improvement, rival automation, declining volume, supplier bargaining or another underwriting failure. No switching-cost, network-effect, regulatory, brand, patent or distribution moat is presently evidenced.

The most important new issue is the 21st Century ROAD to Housing Act. Beginning January 7, 2027, it restricts purchases by entities meeting the definition of a “large institutional investor.” Treasury’s proposed rules do not yet resolve how the renovation-for-resale exception applies to Opendoor. The company says an adverse classification could significantly impair home acquisitions and access to GSE-related financing. This is a material operating question, not a remote generic risk.

## Basis and evidence conventions

Valuation date: **November 12, 2026**, based on `Get-Date` at 18:22:33 CST.

Security: **Opendoor Technologies Inc. common stock, $0.0001 par value, traded as OPEN on The Nasdaq Stock Market LLC.** OPEN is the common equity security being investigated. OPENW, OPENL and OPENZ are separately traded warrant classes and are not the valuation security. The company has one outstanding common-stock class rather than a dual-class control structure. ([SEC, Opendoor Q3 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm))

All cited links were last retrieved November 12, 2026 at approximately 18:22 CST.

Labels used below:

- **[S]** sourced fact.
- **[D]** derived amount, with calculation shown.
- **[J]** judgment.
- Unless stated otherwise, financial figures are USD millions and shares are millions.

Primary filings reviewed:

- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm): Item 1 pp. 3–12; MD&A pp. 49–70; financial statements pp. 74–80; Notes 2, 5, 12, 14, 17–20.
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116925000017/open-20241231.htm): MD&A and financial statements.
- [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm): MD&A, financial statements and debt/restructuring notes.
- [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116923000024/open-20221231.htm): MD&A pp. 39–46; financial statements and Notes 2–5.
- [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116922000027/open-20211231.htm): MD&A pp. 36–41; financial statements pp. 59–65 and inventory/impairment notes.
- [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm): cover; financial statements pp. 3–7; Note 5 pp. 15–22; share awards pp. 23–27; MD&A pp. 32–50; controls p. 52; ROAD Act risk pp. 54–55.
- [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm): beneficial ownership p. 72; governance, compensation and related-party sections.
- [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm): operating highlights, Guide Posts and financial tables.

The reproducible decimal calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261113T000703Z-83eb/workings/01-research-baseline.ps1).

## Baseline financial inputs

### Trailing twelve months

TTM is FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025. Annual inputs come from the 2025 10-K, consolidated operations p. 77 and cash flows p. 80; interim inputs come from the Q3 2026 10-Q, statements of operations and cash flows pp. 5–7.

Working-capital investment is the negative of the cash-flow effects from escrow receivables, inventory, other assets, accounts payable/accruals and interest payable. It deliberately includes home inventory because that is Opendoor’s central reinvestment requirement. Lease movements are excluded.

- FY2025 working-capital cash source: `2 + 1,172 − 9 − 7 − 2 = 1,156`; therefore investment was **−1,156** [D].
- 9M2026 cash use: `−10 − 1,703 + 38 − 26 + 5 = −1,696`; therefore investment was **1,696** [D].
- 9M2025 cash source: `−3 + 1,054 − 15 + 4 + 6 = 1,046`; therefore investment was **−1,046** [D].
- TTM investment: `−1,156 + 1,696 − (−1,046) = 1,586` [D].

The unnormalized partial owner-cash bridge is:

`net loss −1,649 + D&A 35 − capex 16 − working-capital investment 1,586 = −3,216`

before normalization, other identified reinvestment and net borrowing [D]. It is not an outcome forecast. SBC is already expensed in net income and is not added back.

TTM SBC was `159 + 347 − 54 = 452`, or **13.45% of TTM revenue** [D]. Of this, approximately `103 + 301 − 14 = 390` was market-condition SBC [D]. It remains compensation expense under the stipulated owner-cash definition.

### Five-year history

All dollar inputs are sourced facts; margins and ratios are derived.

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue | Contribution margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 8,021 | 9.10% | −7.08% | −8.25% | 0.59% | 0.41% | 71.20% | 6.68% | 6.55% |
| 2022 | 15,567 | 4.28% | −5.98% | −8.69% | 0.53% | 0.24% | −6.19% | 1.10% | 3.37% |
| 2023 | 6,946 | 7.01% | −5.56% | −3.96% | 0.94% | 0.53% | −36.96% | 1.81% | −3.71% |
| 2024 | 5,153 | 8.40% | −6.21% | −7.61% | 0.93% | 0.49% | 8.21% | 2.21% | 4.70% |
| 2025 | 4,371 | 8.01% | −6.57% | −29.74% | 1.01% | 0.27% | −26.45% | 3.64% | 3.43% |

Sources: respective annual filings; the latest comparative reconciliation for 2023–2025 is the [2025 10-K, MD&A, pp. 54–57](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm). Contribution profit is management’s non-GAAP measure. It includes direct selling and holding costs but excludes property-financing expense, fixed corporate cost and SBC.

The history demonstrates three important facts:

- Revenue is governed heavily by inventory purchases and sales rather than recurring customer revenue [S].
- A positive contribution margin has not been sufficient to produce operating profitability [S].
- Working capital reverses sharply as inventory is built or liquidated; inventory liquidation creates cash but is not sustainable owner cash flow [J].

### Current company guidance

For Q4 2026, management guided to:

- Revenue growth of at least 40% year over year. Q4 2025 revenue was $736, implying a floor of `736 × 1.40 = 1,030.4` [D].
- Sequentially lower contribution profit dollars than Q3’s $34 [S].
- Adjusted EBITDA loss of $70–$85 [S].
- Approximately $90 of SBC [S].
- A goal of exiting 2026 with positive annualized net income on a trailing basis, while acknowledging that the company was behind its internal path at Q3 [S].

Source: [Opendoor, “Third Quarter 2026 Financial Results,” Guide Posts](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm), pp. 1–3. These are company statements, not research-stage forecast assumptions.

## Non-recurring and unusual items

Inventory valuation adjustments are shown because of their size, but they are not normalized away: they are a recurring manifestation of Opendoor’s principal business risk. SBC likewise remains an owner cost.

| Period | Item and amount [S] | Statement line/source | Research treatment [J] |
|---|---|---|---|
| 2021 | Inventory valuation adjustments $56; long-lived asset impairment $4; legal contingency $14; lease-termination gain $5; initial-RSU payroll tax $5; equity-security fair-value gain $35; derivative/warrant gain $12 | Cost of revenue, operating expense or other income; [2021 10-K, MD&A pp. 39–41 and Notes](https://www.sec.gov/Archives/edgar/data/1801169/000180116922000027/open-20211231.htm) | Inventory adjustment remains operating; legal, lease, impairment and fair-value items are normalization candidates, subject to cash consequences. |
| 2022 | Inventory valuation adjustments $737; restructuring $17; goodwill impairment $60; other long-lived impairment $3; debt-extinguishment loss $25; legal contingency $46; equity-security fair-value loss $35 | Cost of revenue, restructuring, G&A and other expense; [2022 10-K, MD&A pp. 44–46 and Notes](https://www.sec.gov/Archives/edgar/data/1801169/000180116923000024/open-20221231.htm) | The $737 inventory charge is core operating evidence, not a normalization add-back. Restructuring, impairment, debt and mark-to-market items are candidates. |
| 2023 | Inventory valuation adjustments $65; restructuring $14; long-lived impairment $10; debt-extinguishment gain $216; equity-security fair-value loss about $1 | Cost of revenue, restructuring, G&A and other income; [2023 10-K, MD&A and Notes](https://www.sec.gov/Archives/edgar/data/1801169/000180116924000016/open-20231231.htm) | Inventory remains operating. Debt gain and restructuring/impairment are candidates. |
| 2024 | Inventory valuation adjustments $57; restructuring $17; long-lived impairment $7; debt-extinguishment loss $2; legal expense $5; Mainstay deconsolidation gain $14; equity-security fair-value loss $7 | Cost of revenue, operating expense and other income; [2025 10-K comparative financial statements and Notes](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) | Mainstay gain, debt, legal, restructuring and impairment items are candidates; inventory charge remains operating. |
| 2025 | Inventory valuation adjustments $57; restructuring $10; long-lived impairment $4; CEO cash make-whole expense $5; equity-security fair-value loss $3; debt-extinguishment loss $924; market-condition SBC $103 within total SBC of $159 | Cost of revenue, restructuring, G&A, other expense and SBC; [2025 10-K, pp. 57, 64, 77–80 and Notes 2, 5, 12](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) | The $924 debt loss is a normalization candidate for operating earnings, but the financing transaction’s cash/equity consequences cannot be erased. SBC and inventory charges remain owner costs. |
| TTM to 9/30/26 | Debt-extinguishment loss `924 + 1 − (−9) = 934`; restructuring `10 + 3 − 10 = 3`; CEO make-whole `5 + 9 = 14`; inventory adjustments `57 + 76 − 48 = 85`; market-condition SBC `103 + 301 − 14 = 390` [D] | FY2025 plus 9M2026 less 9M2025; [2025 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Debt loss, restructuring and the CEO cash make-whole are candidates. Inventory adjustments and SBC remain operating/owner costs. |

The 2025 debt loss needs special care. Opendoor issued 180.5802 million shares at $6.56, raising approximately $1.184 billion, and used the proceeds to repurchase only $264 million principal of its old convertible notes for approximately $1.2 billion. The November transaction generated a $933 million extinguishment loss; other 2025 debt transactions brought the annual net loss to $924 million. ([2025 10-K, MD&A pp. 64–65 and Note 5](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm)) Normalizing the accounting loss without retaining the associated dilution/premium economics would overstate owner value.

The interim filing does not separately disclose enough quarterly detail to construct an exact TTM impairment total. The last definite annual amount is $4 in 2025; this limitation matters when later normalizing TTM earnings.

The 2022 FTC order required a $62 million payment. The legal-contingency expenses shown above should not be added to that amount a second time. The FTC later distributed nearly $62 million to 54,689 sellers. ([FTC, “Opendoor Refunds,” April 2024](https://www.ftc.gov/enforcement/refunds/opendoor-refunds), refund summary; [final consent order](https://www.ftc.gov/system/files/ftc_gov/pdf/C4777OpendoorFinalConsentPackage.pdf), monetary-relief section)

## Balance sheet, debt and excess assets

At September 30, 2026 [S]:

- Unrestricted cash: **$910**
- Restricted cash: **$98**
- Real-estate inventory: **$2,568**
- Asset-backed debt carrying amount: **$2,364**
- Convertible-note carrying amount: **$698**
- Total debt carrying amount: **$3,062**
- Asset-backed debt/inventory: `2,364 ÷ 2,568 = 92.06%` [D]
- Mainstay equity-method investment: **$48**
- Opendoor Labs net assets subject to regulatory/minimum-net-asset restrictions: **$305**, up from $200 at year-end 2025.

Source: [Q3 2026 10-Q, balance sheet p. 4; Notes 3, 5 and 14; MD&A pp. 47–50](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

### Excess assets

A **$600 minimum operating-cash balance** is a judgment, not company guidance [J]. It is supported by:

- Unrestricted cash of approximately $999 at year-end 2023, $671 at year-end 2024, $962 at year-end 2025 and $910 at September 30, 2026 [S].
- Volatile, leveraged inventory requirements and $620 of contracted home purchases at September 30, 2026 [S].
- Current operating losses and Q4 adjusted-EBITDA-loss guidance [S].
- Facility covenants, restricted-entity net assets and material 2027 funding maturities [S].

Therefore, estimated excess unrestricted cash is `910 − 600 = 310` [D/J]. Restricted cash of $98 is excluded. The $48 Mainstay interest is separately identified and should be valued once; inventory is an operating asset already captured through working capital and must not be added again.

### Debt principal and maturities

| Instrument | Principal at 9/30/26 [S] | Rate at 9/30/26 [S] | Final maturity/withdrawal [S] |
|---|---:|---:|---|
| 2018-3 senior facility | 433 | 6.59% | Dec. 11, 2028 |
| 2019-1 senior facility | 172 | 6.70% | Feb. 18, 2028 |
| 2019-2 senior facility | 432 | 6.56% | Withdrawal Dec. 2, 2026; final Oct. 1, 2027 |
| 2019-3 senior facility | 255 | 6.66% | Apr. 4, 2029 |
| 2021-S1 senior term facility | 100 | 6.43% | Aug. 24, 2027 |
| 2021-S3 senior term facility | 625 | 3.75% | July 31, 2027 |
| 2020-M1 mezzanine facility | 200 | 12.50% | Feb. 25, 2029 |
| 2022-M1 mezzanine facility | 150 | 12.50% | Nov. 1, 2027 |
| 2030-A convertible notes | 62 | 7.00% cash; 9.48% effective | May 15, 2030; holder put May 15, 2028 |
| 2030-B convertible notes | 650 | 0% cash; 0.45% effective | Aug. 15, 2030 |

Source: [Q3 2026 10-Q, Note 5 pp. 15–22 and contractual obligations pp. 49–50](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Senior facilities normally advance about 75%–90% of eligible home cost, while mezzanine facilities can take combined advance rates toward 95%–100%; advance rates decline as inventory ages [S]. Most asset-backed borrowing is held in VIEs and generally non-recourse outside specified guarantees, but the company remains dependent on facility availability and borrowing-base eligibility.

The contractual-obligations table reports $2.795 billion due in less than one year, including estimated revolving-facility interest and $620 of contracted home purchases. Fifty-nine percent of asset-backed debt was floating-rate; management estimated that a one-point benchmark-rate increase would raise annual interest expense by about $14. ([Q3 2026 10-Q, pp. 49–50](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm))

## Share count and dilution

The best-supported research-stage diluted count is **961.834753 million shares** [D/J]:

- 930.238919 common shares outstanding on October 29, 2026 [S].
- 27.591 ordinary RSUs at September 30 [S].
- 2.823 options [S].
- 1.124 ESPP shares [S].
- 0.057834 million RSUs granted to director Michael Alfred on October 29 [S].

Calculation: `930.238919 + 27.591 + 2.823 + 1.124 + 0.057834 = 961.834753`.

The original director-appointment 8-K reported 45,268 RSUs; the November 2 amendment corrected that to **57,834**. The amended figure is used. ([SEC, Opendoor Form 8-K/A, Item 5.02, lines 80–89](https://www.sec.gov/Archives/edgar/data/1801169/000114036126041579/ef20084672_8-ka.htm))

Because a current market quote is excluded by policy, options cannot be treasury-stock-adjusted from a share price; full inclusion is conservative. The count may modestly double-count RSUs that vested between September 30 and the October 29 cover date.

Excluded, but disclosed overhang at September 30 [S]:

- Market-condition RSUs: 107.602
- Warrants: approximately 99.587
- Convertible-note underlying shares: 159.522
- Ordinary RSUs: 27.591
- Options: 2.823
- ESPP: 1.124
- Total potentially anti-dilutive securities: 398.249

Market-condition RSUs are excluded until their hurdles are achieved; warrant shares are contingent on exercise; convertible shares are excluded because the notes are counted as debt and counting both would double count. Source: [Q3 2026 10-Q, Note 10 and diluted-EPS table](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

## Company investigation

### Business model

Opendoor has one reportable segment: residential real-estate products and services. Its principal operation is a balance-sheet iBuyer:

1. A seller requests an offer and provides property information.
2. Opendoor uses automated valuation, proprietary condition information and market data to price the home.
3. After assessment, the seller receives a final offer containing price, service fee and any condition/repair adjustment.
4. Opendoor purchases the home, performs repairs or renovations, and resells it.
5. The full home resale price is revenue; purchase cost, acquisition cost, renovation and inventory valuation adjustments are cost of revenue.

This makes Opendoor economically different from a broker earning a commission on transaction value. A $375,000 home resale creates roughly $375,000 of reported revenue even when the contribution profit is only around $12,000.

Product variants include:

- **Cash Offer:** direct acquisition, historically including a roughly 5% service fee embedded in seller economics.
- **Cash Plus/Cash Now, More Later:** an upfront payment with additional proceeds after resale, net of agreed costs and fees; this requires less Opendoor capital but still exposes the company to pricing and execution.
- **Title and escrow:** attached transaction services. Opendoor reported that its title operations served approximately 80% of Opendoor home transactions in 2025.
- **Mortgage:** launched in 2026; currently too new to establish normalized attach rate or economics.
- Limited brokerage/referral and marketplace services.

Sources: [2025 10-K, Item 1 pp. 3–9](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [Q3 2026 10-Q, business and MD&A](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Transactions are episodic rather than subscriptions. A seller normally transacts once, can compare Opendoor with agents and competing cash buyers, and has no continuing data or contractual dependency after closing. There is therefore no evidenced renewal or switching-cost moat.

The few operating drivers of owner cash flow are:

- homes acquired and sold;
- acquisition discount/offer accuracy;
- resale price and time to sale;
- renovation, direct-selling and holding cost per home;
- inventory write-downs;
- property-financing rates and advance availability;
- fixed technology, marketing and administrative expense;
- title/mortgage attachment and economics;
- SBC and resulting dilution.

### Current operating position

Q3 2026 results [S]:

- Revenue $1,022
- Gross profit $38; gross margin 3.7%
- Net loss $218
- Contribution profit $34; contribution margin 3.3%
- Adjusted EBITDA loss $31
- 2,728 homes sold
- 4,865 homes acquired
- 7,596 homes in inventory with $2,568 carrying value
- 18% of inventory aged more than 120 days, versus 9% in Q2
- Management-estimated acquisition-market share of 0.56%, versus 0.13% a year earlier.

Source: [Q3 2026 earnings release, operating tables and highlights](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

The simultaneous increase in acquisitions and aging inventory is not itself evidence of a future loss, but it means recently acquired cohorts have not yet completed the resale cycle. Q3 acquisition growth therefore does not establish their ultimate unit economics [J].

### Industry and competitors

The U.S. residential transaction industry is fragmented. Zillow reports approximately 4.8 million existing and new homes sold in 2025, more than 300,000 brokerages, more than 70,000 mortgage lenders and more than 500 MLS systems. ([Zillow Group 2025 Form 10-K, Item 1, “Competition”](https://www.sec.gov/Archives/edgar/data/1617640/000161764026000015/z-20251231.htm))

Current market conditions remain difficult for inventory turnover:

- October 2026 existing-home sales were a 3.75 million seasonally adjusted annual rate, down 5.5% sequentially and 8.8% year over year; inventory was 1.59 million homes or 5.1 months’ supply. ([NAR, “Existing-Home Sales Decreased 5.5% in October,” National Snapshot](https://www.nar.realtor/newsroom/existing-home-sales-decreased-5-5-percent-october-nar-report))
- September new-home sales were a 676,000 annual rate, down 5.3% year over year, with 8.4 months’ supply. ([U.S. Census Bureau/HUD, “New Residential Sales, September 2026”](https://www.census.gov/construction/nrs/current/))
- The Freddie Mac 30-year fixed mortgage rate was 7.11% on November 12. ([Federal Reserve Bank of St. Louis, PMMS release table](https://fred.stlouisfed.org/release/tables?eid=147510&rid=190))

These facts affect buyer affordability, turnover and holding cost; they do not determine a forecast outcome.

Main competitive groups:

- **Traditional brokers and MLS listings:** the dominant substitute. Sellers receive broader market exposure but accept uncertain price and timing.
- **Offerpad:** the closest listed principal iBuyer. Q3 2026 revenue was $78.1, gross profit $6.5, net loss $11.5, 210 homes sold and 605 acquired. Fee-based/brokerage channels represented 35% of its 324 total transactions. ([Offerpad Q3 2026 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1825024/000119312526443684/opad-ex99_1.htm))
- **Zillow and Redfin:** important consumer-distribution and data platforms rather than large principal iBuyers; each can influence lead acquisition and customer comparison.
- **Cash investors, local renovators and homebuilders:** compete for specific properties and can specialize locally.
- **Compass and other national brokers:** represent the scale of the agent channel. Compass reported 250,360 transactions and $267 billion of transaction value in 2025, though its method can count both sides and is not directly comparable with Opendoor homes sold. ([Compass 2025 Form 10-K, operating metrics](https://www.sec.gov/Archives/edgar/data/1563190/000156319026000083/a123125compassarsversion.pdf))

Opendoor sold about 13.0 times as many homes as Offerpad in Q3 and acquired about 8.0 times as many [D]. Among these two public direct iBuyers, Opendoor represented 88.9% of combined acquisitions [D], but this is not an overall market share.

Offerpad reported contribution profit after interest of $19,800 per home; Opendoor reported $12,463 of contribution profit per home before property-financing expense. The definitions differ, so the figures do not establish which company has superior normalized economics.

Entry barriers are real but not decisive: operating across jurisdictions requires capital, licenses, local renovation capacity and risk management, but MLS/tax data, contractors, cloud computing and third-party financing are available to entrants. Scale deters some entrants while also increasing loss exposure. Traditional listings remain an easy substitute.

### Customers and suppliers

No individual customer represented 10% or more of revenue in 2023–2025 [S]. Revenue is geographically diversified, although the ten largest markets still generated a majority of 2025 revenue. ([2025 10-K, revenue-recognition and geographic disclosures](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm))

Customer power is substantial [J]:

- Sellers can request competing agent opinions and cash offers.
- Public comparable sales make major pricing discrepancies observable.
- There is little repeat-business lock-in.
- Customers can abandon the process before closing subject to contract terms.
- The product’s main benefit—speed and certainty—must compensate sellers for the offer spread and fees.

The company reports roughly 450 trade partners in its renovation network [S]. It has not disclosed a material single-contractor or building-material supplier concentration. Its more material supplier dependency is capital: warehouse lenders determine eligibility, advance rates, covenants and aging haircuts. MLS/data providers, title underwriters, cloud vendors and lead partners such as Zillow and Redfin are also operational dependencies.

The Zillow relationship included warrants for up to six million shares, of which only approximately 0.3 million had vested at year-end 2025, and has a July 2027 contractual endpoint. This is useful distribution but not exclusive channel control.

### Unit economics and capital return

| Period | Revenue/home [D] | Contribution/home [D] | Contribution/average inventory [D] |
|---|---:|---:|---:|
| 2023 | $374,105 | −$13,895 | −8.28% |
| 2024 | $404,220 | $18,983 | 12.30% |
| 2025 | $370,738 | $12,723 | 9.73% |
| Q3 2026 | $374,633 | $12,463 | Not meaningful for one quarter |

Inputs: annual revenue, homes sold, contribution profit and beginning/ending inventory from the annual filings; Q3 values from the earnings release.

These returns are not ROIC. Contribution excludes property financing, technology and development, G&A, some marketing/operations expense and SBC. In 2025, $150 of contribution less $102 of property-financing expense left only $48 before fixed corporate costs and SBC [D]. In Q3 2026, $34 of contribution less $34 of property-financing expense left approximately zero before fixed expense and SBC [D].

Inventory carrying value per home at September 30, 2026 was `2,568 ÷ 7,596 = $338,073` [D]. With 92% asset-backed debt relative to inventory carrying value, comparatively small errors in offer price or resale proceeds can materially affect common equity.

The evidence does not yet demonstrate a positive economic return after all capital and corporate costs [J].

### Management and capital allocation

Kaz Nejatian became CEO in September 2025 and assumed the president role in October 2026. He previously served as Shopify’s chief operating officer and vice president of product. Christy Schwartz became CFO on January 1, 2026 after serving as interim CFO and chief accounting officer. The current management team therefore has a short public record at Opendoor. ([October 21, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1801169/000114036126040415/ef20084206_8k.htm); [2026 proxy](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm))

Nejatian receives a $1 base salary and no annual cash bonus, plus two 40.886344-million-share performance-RSU awards. Vesting hurdles begin around $6.24 for the first award and range from $9 to $33 for the second, subject to time and performance conditions. He also received a $15 million cash and $15 million RSU make-whole package [S]. The award aligns him with share-price appreciation but creates potentially material dilution.

Operational evidence under the current team is mixed [J]:

- Acquisition volume and management-estimated share rose sharply.
- Marketing and operating cost per acquired home declined.
- Q3 gross margin fell to 3.7%.
- Inventory aged over 120 days doubled sequentially to 18%.
- Management stated it was behind the path to its year-end annualized-net-income goal.

Historical capital allocation:

- Opendoor expanded inventory to $6.096 billion at year-end 2021, then recorded $737 of inventory valuation adjustments and a $1.353 billion net loss in 2022 [S].
- Common shares outstanding rose from about 616 million at year-end 2021 to 957 million at year-end 2025 [S].
- In 2025 it issued 180.5802 million shares for approximately $1.184 billion to repurchase $264 principal of converts for approximately $1.2 billion, recognizing a $933 loss [S].
- In 9M2026 it issued $650 principal of 0% convertible notes, spent $53 on capped calls, repaid $135 of older notes, and repurchased 45.272209 million common shares for $158 plus $3 of transaction cost. The average share price was $3.49 [S].
- It spent $10 net cash acquiring certain Doma subsidiaries and $5 on non-marketable equity investments in 9M2026 [S].
- No cash dividends were paid [S].

Source: [Q3 2026 10-Q, equity Note 9 and cash-flow discussion pp. 44–49](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

The record shows a willingness to use both equity and debt aggressively. Liquidity was preserved, but at the cost of large dilution and a substantial premium to retire old converts. Capital-allocation quality is therefore not established [J].

### Governance, ownership and related parties

The board has an independent chair and a majority of directors classified as independent. Michael Alfred joined as an independent director effective October 29, 2026. There is no dual-class founder control. ([2026 proxy, corporate-governance section](https://www.sec.gov/Archives/edgar/data/1801169/000114036126017460/ny20064714x1_def14a.htm); [November 2, 2026 8-K/A](https://www.sec.gov/Archives/edgar/data/1801169/000114036126041579/ef20084672_8-ka.htm))

Latest material ownership filings include:

- Morgan Stanley: 111.627 million beneficial shares as of June 30, 2026, with 106.466 million shared voting power [S]. ([Morgan Stanley Schedule 13G/A, Aug. 13, 2026](https://www.sec.gov/Archives/edgar/data/895421/000089542126000249/primary_doc.xml))
- BlackRock: 68.482 million beneficial shares as of June 30, 2026 [S]. ([BlackRock Schedule 13G, cover](https://www.sec.gov/Archives/edgar/data/1801169/000201238326002919/xslSCHEDULE_13G_X02/primary_doc.xml))
- Directors and executive officers as a group reported 8.509 million shares, less than 1%, in the March 30 proxy ownership table [S]. This figure predates later executive awards and share changes.

Related-party matters disclosed in the proxy/filings include:

- Kia Nejatian, the CEO’s brother, was employed in homebuilder partnerships, with $200,000 salary, a $30,000 bonus and approximately $57,000 of RSUs.
- Entities associated with Khosla Ventures/Keith Rabois purchased about 5.263 million shares in a $35 million PIPE; founder Eric Wu purchased about 0.752 million shares for $5 million.
- Opendoor retained a $48 million equity-method investment in Mainstay and generated $8 million of nine-month 2026 service revenue from related arrangements.

Deloitte has audited the company since 2015 and issued an unqualified 2025 opinion. Its critical audit matter was real-estate inventory net realizable value. Management concluded disclosure controls were effective at September 30, 2026, and reported no material change in internal control during Q3. ([2025 10-K, auditor’s report pp. 74–75](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 2026 10-Q, p. 52](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm))

### Litigation and regulation

The 2022 FTC final order is the clearest historical regulatory failure. The FTC alleged that Opendoor overstated consumers’ savings and net proceeds and sometimes charged repair deductions inconsistent with actual repair economics. The order required $62 million and bars false or misleading claims concerning savings, costs and seller proceeds. ([FTC final consent order](https://www.ftc.gov/system/files/ftc_gov/pdf/C4777OpendoorFinalConsentPackage.pdf), complaint and order; [FTC refund report](https://www.ftc.gov/enforcement/refunds/opendoor-refunds))

The FTC matter does not prove that present transactions have the same deficiencies, but it is direct evidence against treating brand/trust as an established moat [J].

Previously disclosed securities and derivative litigation associated with the 2022 inventory losses reached settlements funded principally by insurance and accompanied by governance reforms. The latest 10-Q reports no currently disclosed ordinary-course proceeding expected to have a material financial effect, while acknowledging that outcomes cannot be assured. ([2025 10-K, commitments and contingencies note](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 2026 10-Q, Item 1, pp. 53–54](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm))

#### ROAD Act

Public Law 119-101 was enacted July 11, 2026. Effective January 7, 2027, it generally prohibits purchases of single-family homes by a large institutional investor, subject to exceptions. The statutory definition generally uses investment control over at least 350 single-family homes. Penalties may reach the greater of $1 million or three times the relevant purchase price. ([Congress/GPO, Public Law 119-101, section 1001](https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm))

Treasury’s October 23 proposal:

- broadly interprets being in the business of investing in, owning, managing or holding homes;
- provides only a narrow exclusion for temporary and incidental holdings;
- asks specifically how homes held for disposition, redevelopment or resale should be treated;
- does not yet resolve the statutory renovated-home-for-sale exception.

([Department of the Treasury, proposed rule, 91 Fed. Reg. 66799–66827, especially pp. 66800 and 66823](https://www.govinfo.gov/content/pkg/FR-2026-10-23/pdf/2026-21675.pdf))

Opendoor states that adverse classification could significantly affect its ability to acquire and sell homes and use GSE or federal housing programs. ([Q3 2026 10-Q, risk factor pp. 54–55](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm)) The final rule or binding guidance is required before the exposure can be quantified.

Other applicable regulation includes state real-estate, title, escrow, construction and mortgage licensing; RESPA; fair housing and fair lending; TILA; FCRA; privacy and data-security law; advertising rules; MLS requirements; and CFPB supervision. Opendoor reports real-estate brokerage licensing in 44 states and D.C., title licensing in 28 states, escrow licensing in six states, additional title operations in five states, and mortgage licensing that began in Colorado. These licenses are necessary operating permissions, not scarce approvals rivals cannot obtain.

### Outside views and contrary evidence

These sources identify issues but do not determine assumptions, probabilities or outcomes:

- [Trustpilot’s Opendoor page](https://www.trustpilot.com/review/opendoor.com) showed approximately 3.9/5 from roughly 929 reviews, with a polarized distribution: 73% five-star and 19% one-star. Positive reviews emphasize convenience and certainty; negative reviews mention offer reductions, repairs and third-party execution. Reviews are self-selected and the company invites submissions, so they cannot establish representative satisfaction.
- A detailed [Reddit seller account](https://www.reddit.com/r/RealEstate/comments/1ojg2zh/selling_to_opendoor_in_2025/) described a large repair deduction but still valued transaction speed and certainty. It is an unverified anecdote.
- [Glassdoor](https://www.glassdoor.com/Reviews/Opendoor-Reviews-E1021515.htm) displayed about 3.1/5 from roughly 956 employee reviews, below the platform’s stated industry average. It is a culture/execution lead, not primary evidence.
- [HousingWire](https://www.housingwire.com/articles/ibuyers-opendoor-offerpad-losses-struggles/) argued that iBuyers have struggled to generate consistent profitability. The five-year filings independently confirm Opendoor and Offerpad’s losses.
- Sell-side ratings, estimates and price targets were not used.

## Competitive-advantage assessment

No advantage presently qualifies as structural beyond year ten.

The proprietary-data classification is supported by management’s disclosure of approximately one million home assessments, roughly 150 property-specific observations per assessment and feedback from acquisition through resale. However, the filing does not provide an independent comparison of prediction error, offer accuracy or cost against leading competitors. The dataset is therefore a current barrier with an unproven magnitude of economic benefit.

The cost-advantage classification is supported by Opendoor’s approximately 450-partner repair network, centralized procurement and claimed volume discounts. Offerpad’s much smaller scale supports the plausibility of a volume barrier, but no audited purchasing-cost comparison establishes overall cost leadership.

## Required concluding tables

### Baseline

Input columns are sourced facts; TTM is derived as FY2025 + 9M2026 − 9M2025.

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 4,371 | 2,625 | 3,635 | **3,361** |
| Net income attributable to common | −1,300 | −553 | −204 | **−1,649** |
| D&A | 44 | 24 | 33 | **35** |
| Capex | 12 | 13 | 9 | **16** |
| Working-capital investment | −1,156 | 1,696 | −1,046 | **1,586** |

### Segments

The CODM is the CEO and the filing’s segment-profit measure is consolidated net loss. No unallocated costs are reported outside the single segment.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Residential real-estate products and services | 4,371 | 5,153 | −1,300 segment loss | −392 segment loss |
| Unallocated costs | 0 | 0 | 0 | 0 |

Source: [2025 10-K, Note 18, segment information pp. 113–114](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm). The figures shown are the filing’s segment-profit measure, not GAAP operating income.

### Moats

All classifications are judgments based on current evidence.

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Closed-loop home-condition and transaction data | Whole company | Proprietary data and evidence base | Potentially lower underwriting labor and better offer/repair/resale accuracy than firms relying only on public records | Approximately one million assessments with about 150 property observations each, combined with proprietary acquisition, repair, resale and demand feedback unavailable in public MLS records | Comparable rival dataset; public/third-party or computer-vision data close the gap; repeated forecast errors; technology change makes the historical corpus less useful | Outcome-dependent |
| Purchasing volume and integrated repair network | Whole company | Cost advantage | Potentially lower material and repair unit costs and faster variable-capacity deployment | National purchasing volume, centralized procurement and an installed network of roughly 450 trade partners; a much smaller entrant cannot immediately supply equivalent volume | Acquisition volume falls; contractors or suppliers reclaim economics; rival aggregators achieve comparable purchasing power; service-quality failures | Outcome-dependent |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Speed, convenience and transaction certainty | Product merit; competitors and traditional brokers can offer or imitate elements of it | Customer acceptance, acquisition volume and outcome assumptions |
| Cash Now, More Later; mortgage and title integration | Product merit or contingent/unproven offering; no protected exclusivity | Unit economics, attach rates and outcome probability |
| Approximately 0.56% management-estimated acquisition share | Result mistaken for cause | Scale evidence and acquisition assumptions |
| National footprint, cumulative homes purchased and installed customer database | Result mistaken for cause unless tied to protected data or costs; those mechanisms are assessed separately | Scale, marketing efficiency and operating assumptions |
| Approximately 80 NPS/company-reported satisfaction | Result/brand claim without evidenced price premium or captive repeat demand; FTC history is contrary evidence | Conversion, reputation and regulatory risk |
| Patents and trademarks | No evidence that the portfolio blocks core pricing, valuation, purchasing or resale imitation | Legal risk or nowhere unless enforceable claims are identified |
| Brokerage, title, escrow and mortgage licenses | Support rivals can obtain; necessary permission rather than scarce approval | Regulatory compliance and expansion cost |
| Zillow and Redfin partnerships | Support rivals can obtain; not exclusive, and the disclosed Zillow arrangement has a July 2027 endpoint | Lead acquisition, channel concentration and contract-renewal risk |
| Cash and financing facilities | Cushion/funding rather than a barrier; lenders can fund rivals and can withdraw or reprice capacity | Funding and liquidity |
| Automation, culture, management and R&D spending | Capability claim; internal cost improvement is not yet independently shown to be unmatched | Operating-cost and execution assumptions |
| Broad market opportunity and low online penetration | Market opportunity that attracts entrants | Addressable demand and outcome probability |
| Geographic diversification and many homes | Cushion/diversification; does not prevent competition | Inventory and local-market risk |
| Zillow’s withdrawal from principal iBuying or Offerpad’s smaller scale | Rival weakness/head start | Competitive intensity and outcome probability |
| Recurring title attachment or repeat website traffic | Result mistaken for customer captivity; the underlying home transaction is generally one-time | Ancillary revenue and conversion |
| Network effects | Not evidenced: each additional seller or buyer does not demonstrably make the service more valuable to every other participant, and the MLS ecosystem is open to rivals | Nowhere |
| Switching costs | Not evidenced: sellers have no continuing data, retraining or contractual dependency after a one-time sale | Nowhere |
| High capital requirements | Entry deterrence but not demonstrated efficient scale; capital intensity has also destroyed Opendoor value | Funding and downside risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Will final ROAD Act rules treat Opendoor acquisitions as prohibited institutional purchases or excepted renovation-for-sale purchases? | Statute takes effect Jan. 7, 2027; Treasury’s proposal broadly defines covered activity and leaves the relevant resale exception unresolved. [Public Law 119-101](https://www.govinfo.gov/content/pkg/PLAW-119publ101/html/PLAW-119publ101.htm); [91 Fed. Reg. 66799–66827](https://www.govinfo.gov/content/pkg/FR-2026-10-23/pdf/2026-21675.pdf); [Q3 10-Q pp. 54–55](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Final Treasury rule, binding interpretive guidance, or a defensible legal opinion specifically addressing Opendoor’s acquisition/renovation/resale cycle |
| Are the rapidly expanded 2026 acquisition cohorts profitable after inventory write-downs and property financing? | Q3 acquisitions rose to 4,865, while aged inventory increased from 9% to 18%; recently acquired homes have not completed resale. [Q3 earnings release](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm) | Cohort-level acquisition spread, resale proceeds, days held, write-downs, holding expense and property-finance cost after substantially all homes sell |
| Does proprietary data create a measurable pricing advantage? | Opendoor reports roughly one million assessments and extensive condition data, but gives no independent rival-error benchmark. [2025 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) | Independent or audited comparison of offer/resale forecast error, loss tails and underwriting labor against rivals and public-data models |
| Can the company refinance or extend its 2027 inventory facilities on acceptable terms? | Material facilities have withdrawal/final dates in 2026–2027; borrowing bases decline with inventory age and 59% of debt is floating. [Q3 10-Q, Note 5 and pp. 49–50](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Executed extensions, new lender commitments, covenant/advance-rate schedules and disclosed pricing |
| How much demand comes from better conversion versus accepting thinner spreads or different homes? | Management estimates share increased to 0.56%, but does not disclose offer acceptance, acquisition spread or cohort risk mix in enough detail. [Q3 earnings release](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm) | Offer-to-close funnel, final-offer spread, condition-adjustment and expected-margin disclosure by market/cohort |
| What is the fully diluted share count if incentive hurdles or warrant prices are reached? | 398.249 million potentially anti-dilutive securities existed at September 30, including 107.602 million market RSUs, 99.587 million warrants and 159.522 million convert shares. [Q3 10-Q, diluted-EPS and award tables](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Actual vesting, exercise and conversion events, with debt extinguishment and exercise proceeds reconciled to avoid double counting |
| Do current seller outcomes show the repair/marketing problems identified by the FTC have been durably corrected? | The FTC order establishes historical misconduct; current public reviews are mixed but unrepresentative. [FTC order](https://www.ftc.gov/system/files/ftc_gov/pdf/C4777OpendoorFinalConsentPackage.pdf); [Trustpilot](https://www.trustpilot.com/review/opendoor.com) | Representative current net-proceeds comparisons, complaint rates, repair true-ups and regulator data rather than invited or self-selected reviews |
| Can title and mortgage contribute material economics without increasing regulatory and fixed-cost burden? | Title reached high attachment within Opendoor transactions, but mortgage is new and separate profitability is not disclosed. [2025 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm); [Q3 10-Q regulatory risk pp. 54–55](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm) | Attach rates, revenue, contribution after compliance/credit cost, customer-acquisition benefit and state-by-state licensing progress |