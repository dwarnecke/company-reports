# TME — research stage

## Scope and evidence convention

**Valuation date:** November 15, 2026, America/Chicago, obtained with PowerShell `Get-Date`.

**Security:** Tencent Music Entertainment Group, a Cayman Islands exempted company. Ticker **TME** identifies its NYSE-listed American depositary shares; each ADS represents **two Class A ordinary shares**. The Class A ordinary shares also trade on HKEX as **1698**. The valuation therefore attaches to the NYSE ADS/Class A economic interest, not the 15-vote Class B shares. [TME, 2025 Form 20-F, cover page and Item 9](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

The latest available financial interim is the six months ended June 30, 2026. Third-quarter results were scheduled for November 17, two days after the valuation date. [TME IR, “Third Quarter 2026 Financial Results on November 17, 2026,” October 13, 2026](https://ir.tencentmusic.com/2026-10-13-Tencent-Music-Entertainment-Group-to-Report-Third-Quarter-2026-Financial-Results-on-November-17%2C-2026).

Unless another time is stated, linked evidence was retrieved November 15, 2026 between 1:42 a.m. and 2:05 a.m. CST. Amounts are RMB millions unless stated otherwise.

- **[F]** means sourced fact.
- **[D]** means derived from stated sourced inputs.
- **[J]** means judgment.
- No market quote, consensus forecast, analyst price target or reverse DCF was used.

The financial history comes from TME’s audited IFRS statements for FY2021–FY2025 and the latest interim statements: [FY2023 Form 20-F, financial statements F-4–F-56](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-20231231.htm), [FY2025 Form 20-F, Item 5 and financial statements F-2–F-59](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), and [H1 2026 condensed interim information, F-2–F-28](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

The calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/01-research-baseline.ps1) and [01-research-industry.ps1](C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/01-research-industry.ps1).

## Principal findings

TME has completed a substantial business-mix change. Online-music revenue rose from RMB11,467 million in 2021 to RMB26,726 million in 2025, while social entertainment and other revenue fell from RMB19,777 million to RMB6,176 million. The derived operating margin before interest and other gains rose from 8.7% to 29.4%. This is strong operating evidence, but size and margin are results rather than moats.

The operating evidence contains a tension that the later weigh stage must resolve. Reported online-music MAU declined from 589 million in 2023 to 547 million in 2025, while paying users rose from 100.9 million to 125.1 million and monthly ARPPU from RMB10.0 to RMB11.8. The filing warns that MAU is not deduplicated across products. [TME 2025 Form 20-F, Item 5, operating metrics table, p.111](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

The main current challenge to retained demand is ByteDance’s free-music distribution loop, not the historical NetEase-only contest. It is not yet possible to verify ByteDance’s economics from audited public filings.

The Ximalaya acquisition materially changed both the business and balance sheet. TME paid approximately RMB8.6 billion in cash plus shares as part of RMB14.0 billion total consideration, recognized approximately RMB9.2 billion of goodwill, and financed the acquisition cycle with substantial new borrowing. Goodwill was therefore **65.71% of consideration [D]**. Ximalaya contributed only RMB407 million of revenue from May 18 through June 30, so the filing does not yet provide a full-period post-acquisition earnings base. [TME H1 2026 interim statements, Note 25, F-25–F-26](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

Only two defensible current competitive barriers were found: the time-limited Tencent ecosystem agreement and the group’s current operating licences. Neither is structural beyond year 10. Content exclusivity, scale, brands, algorithms, data, subscription recurrence and the Ximalaya market position do not meet the stated moat test on present evidence.

## Baseline financial inputs

### Five-year operating history

“Core operating profit” below is gross profit less selling and marketing and G&A. This is preferable for forecasting the operating business because TME’s filed IFRS “operating profit” also contains interest income and other gains—including the RMB2,373 million UMG deemed-disposal gain in 2025.

| Year | Revenue [F] | Gross margin [D] | Core operating margin [D] | Filed IFRS operating margin [D] | Common net margin [D] | D&A/revenue [D] | Capex/revenue [D] | WC investment/revenue [D] | SBC/revenue [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 31,244 | 30.10% | 8.70% | 12.16% | 9.69% | 3.20% | 8.83% | (1.83)% | 2.41% |
| 2022 | 28,339 | 30.96% | 11.35% | 15.68% | 12.98% | 4.09% | 3.72% | (7.84)% | 2.90% |
| 2023 | 27,752 | 35.29% | 17.21% | 21.83% | 17.73% | 3.62% | 4.19% | (2.83)% | 2.41% |
| 2024 | 28,401 | 42.34% | 25.88% | 30.67% | 23.39% | 3.44% | 3.63% | (5.48)% | 2.10% |
| 2025 | 32,902 | 44.18% | 29.41% | 40.62% | 33.60% | 4.18% | 3.61% | 3.14% | 2.03% |

A negative working-capital investment means working capital released cash. The annual movements were derived from the filed changes in receivables, inventory, other operating assets, payables and other operating liabilities. D&A and those movements are in [FY2023 Form 20-F, Note 29, F-55–F-56](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-20231231.htm) and [FY2025 Form 20-F, Note 29, F-55–F-56](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm). Capex includes purchases of PPE, intangible assets and land-use rights. SBC is recognized employee compensation expense, not the cash-flow reconciliation number; it was RMB752/823/670/596/669 million in 2021–2025. SBC is already expensed in common net income and is not added back.

### Mechanical owner-cash bridge

The TTM calculation is FY2025 plus H1 2026 less H1 2025.

| Bridge | RMBm |
|---|---:|
| Reported net income attributable to common [D] | 8,918 |
| Add D&A [D] | 1,465 |
| Less capex [D] | (1,062) |
| Less approximate working-capital investment [D] | (1,164) |
| **Pre-acquisition, pre-borrowing cash bridge** | **8,157** |
| Less net cash paid for business combinations [D] | (7,418) |
| Add net borrowing [D] | 10,584 |
| **Acquisition-cycle cash bridge** | **11,323** |

This is **not yet normalized owner cash flow**. Exact normalization must begin with normalized common net income, but the filing does not allocate the tax and minority-interest effects of every TTM one-off. The RMB11,323 million result is also not recurring: it is elevated by debt raised around the Ximalaya purchase.

Purchases of equity and fair-value investments are excluded from this bridge only because those investments are identified for separate valuation. If a later stage does not separately value them, the corresponding investment cash outflows must be restored as reinvestment.

The H1 working-capital numbers are approximate. The September notes prospectus says H1 2026 cash flow included a RMB665 million decrease in payables/other operating liabilities and a RMB485 million increase in receivables/other operating assets, or RMB1,150 million investment. For H1 2025 it identifies RMB1,019 million of increased receivables/other operating assets but describes the listed movements as the principal rather than exhaustive items. [TME September 2026 notes prospectus, “Operating Activities,” pp. S-20–S-22](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm).

### Normalization candidates and one-offs

All amounts below occur in “other gains, net,” except acquisition cash and the Ximalaya goodwill. Positive numbers increased earnings; parenthesized amounts reduced earnings.

| Period | Item and amount [F] | Line/treatment |
|---|---|---|
| 2021 | Government grants/tax rebates 393; step-up acquisition gain 8; investment fair-value gain 105; equity-investment loss (10); dividends 27; residual other 30 | Other gains, net. Grants recur but are variable; investment income belongs with separately valued assets. |
| 2022 | Grants/rebates 316; step-up acquisition gain 141; fair-value gain 26; equity-investment gain 1; dividends 14; residual 18 | Other gains, net. |
| 2023 | Grants/rebates 195; associate impairment (23); step-up gain 4; equity-investment gain 12; dividends 15; residual 27 | Other gains, net. |
| 2024 | Grants/rebates 90; associate impairment (64); step-up gain 29; investment fair-value gain 12; equity-investment loss (50); dividends 17; residual 131 | Other gains, net. |
| 2025 | UMG deemed-disposal gain 2,373; grants/rebates 59; associate impairment (82); step-up loss (6); fair-value gain 49; equity-investment gain 8; dividends 173; residual 58 | UMG gain is plainly non-recurring and caused much of the gap between core and reported operating profit. |
| TTM | UMG gain 0; dividends 188; grants/rebates 92; acquisition-liability fair-value gain 28; investment fair-value gain 21; equity-investment gain 7; associate impairment (82); step-up loss (6); residual 31; **total 279 [D]** | FY2025 + H1 2026 − H1 2025. The UMG gain cancels because it occurred in H1 2025. |

Sources: [FY2023 Form 20-F, Note 7, F-34](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-20231231.htm), [FY2025 Form 20-F, Note 7, F-33](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), and [H1 2026 interim statements, Note 9, F-11–F-12](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

No separately disclosed material restructuring charge or operating settlement was found in FY2021–FY2025 or H1 2026. The company recorded no goodwill impairment in 2023–2025; associate-investment impairments are listed above. Copyright litigation accruals and settlements were described as immaterial, but the potential range for early-stage cases could not be estimated. [FY2025 Form 20-F, Notes 16–17 and 33, F-42–F-43 and F-59](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

### Current guidance

No quantified FY2026 revenue, profit, margin or capex guidance was provided in the Q2 release or filings. Management gave qualitative priorities around membership, advertising, offline performances and Ximalaya integration. The absence of numerical guidance matters because Q3 results were not yet available on the valuation date. [TME, Q2 2026 results, August 11, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000095010326012141/dp251620_ex9901.htm).

## Balance sheet and excess assets

### June 30, 2026 liquidity

| Item | Amount | Classification |
|---|---:|---|
| Cash and cash equivalents [F] | 23,698 | Liquid |
| Term deposits, current and non-current [F] | 20,401 | Liquid but location/remittance detail incomplete |
| Short-term investments [F] | 123 | Liquid |
| **Total liquidity [D]** | **44,222** | Excludes RMB8m restricted cash |
| Minimum operating balance [J] | (8,000) | Approximately 24% of TTM revenue and more than 2.5 times one-year content commitments |
| **Upper-bound excess liquidity [D]** | **36,222** | Not all proven distributable offshore |
| June bank and note debt [F] | (16,529) | Before September 2026 notes |
| **Net excess after minimum and June debt [D]** | **19,693** | Not a valuation-date balance because subsequent uses and debt changed |

Source: [H1 2026 interim balance sheet and Notes 15, 17, 21 and 22, F-4–F-5 and F-16–F-23](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

The RMB8.0 billion minimum is a judgment, anchored to the RMB8.47 billion year-end 2025 cash balance, the company’s operating scale, RMB2.512 billion of content royalties due within one year, acquisition integration needs and regulatory/remittance uncertainty. It should be revisited when post-acquisition cash needs become visible.

Only RMB8 million was explicitly restricted at June 30. However, “unrestricted” does not mean freely distributable to ADS owners. At December 31, 2025, cash was held by the parent RMB498 million, VIEs RMB1,606 million, WOFEs RMB4,707 million, and other subsidiaries RMB1,659 million. The filing does not provide the same legal-entity split for term deposits. PRC subsidiaries’ ability to remit dividends and VIE cash is subject to statutory reserves, tax, SAFE and contractual restrictions. Accordingly, RMB36,222 million is an upper bound, not a supported distributable excess amount. [FY2025 Form 20-F, pp.7–8 and Item 5 liquidity discussion](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

### Debt and maturities

At June 30, 2026:

- RMB5,973 million of short-term unsecured bank borrowings was due within one year at 1.70%–2.30%. [F]
- Long-term bank principal was RMB7,166 million: RMB24 million within one year, RMB214 million in years 1–2, RMB1,650 million in years 2–5, and RMB5,278 million after five years. [F]
- The 2.0% 2030 senior notes had US$500 million principal and RMB3,390 million carrying value, due September 3, 2030. [F]

[TME H1 2026 interim statements, Notes 21–22, F-22–F-23](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

After the interim date, TME issued:

- US$500 million 5.05% senior unsecured notes due September 10, 2031; and
- US$500 million 5.65% notes due September 10, 2036.

Net proceeds were approximately US$991.9 million, intended for general corporate purposes including refinancing offshore debt and repurchases. [TME, September 2026 notes prospectus, cover and pp. S-7–S-8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm); [TME, closing announcement, September 11, 2026](https://www.sec.gov/Archives/edgar/data/1744676/000119312526388222/d127461dex991.htm).

Because no later balance sheet is available, neither the remaining cash proceeds nor intervening debt repayments and repurchases can be established at November 15. Converting the US-dollar debt into RMB without a valuation-date company balance sheet would create false precision.

### Separately valued investments

At June 30, TME held:

- RMB19,147 million of FVOCI investments, including RMB19,131 million of listed investments principally in Spotify and UMG;
- RMB2,691 million of equity-method investments; and
- RMB1,006 million of other investments.

Total identified non-cash investments were **RMB22,844 million [D]**. They must be separately valued with liquidity, tax, strategic-control and disposal haircuts. Investment income must then be removed from forecast operating earnings to avoid double counting. [TME H1 2026 interim statements, balance sheet and Notes 14–15, F-4 and F-15–F-17](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

## Shares

The latest filed diluted denominator is **3,132,392,396 ordinary shares**, equal to **1,566,196,198 ADS equivalents [D]**, for H1 2026. It comprises 3,104,964,331 weighted-average basic shares plus 27,428,065 dilutive options and RSUs. [TME H1 2026 interim statements, Note 12, F-14](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

This is the best-supported diluted count, but it is not an exact November 15 point-in-time count. At June 30 the company had issued 3,301,604,303 ordinary shares after issuing 153,795,303 Class A shares for Ximalaya. It also repurchased 43,479,650 ADSs for approximately US$400 million in H1. Treasury shares, award-trust holdings, post-June repurchases and the differing time weight of the Ximalaya shares prevent a reliable valuation-date fully diluted reconstruction. [TME H1 2026 interim statements, Note 18, F-18–F-19](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

## Company investigation

### Business model

TME reports only one operating and reportable segment. Its principal products after May 18, 2026 are QQ Music, Kugou Music, Kuwo Music, WeSing and Ximalaya.

The 2025 revenue mix was:

- Online music services: RMB26,726 million, 81.2% of revenue.
- Social entertainment and others: RMB6,176 million, 18.8%.

Online music earns revenue from tiered memberships, including ad-supported, standard and SVIP packages; display and performance advertising; offline performances and artist management; merchandise; content licensing; long-form audio; and digital albums. Advertising prices depend on format, size, sponsorship and content popularity. Social entertainment earns principally from virtual gifts shared with performers or agencies, advertising and premium memberships. [TME FY2025 Form 20-F, Item 5, pp.112–113](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

In H1 2026 TME renamed online music as “music related services” without creating a new reportable segment. Music-related revenue was RMB14,119 million versus RMB12,658 million in H1 2025; social entertainment and other revenue was RMB2,709 million versus RMB3,140 million. Ximalaya contributed RMB407 million after consolidation. [TME H1 2026 interim statements, income statement and Note 8, F-2 and F-10–F-11](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

The principal owner-cash drivers are:

1. paying-user conversion and retention;
2. subscription mix and ARPPU, particularly SVIP;
3. total engagement and traffic acquisition as MAU declines;
4. advertising demand and format yield;
5. content royalties and minimum guarantees;
6. the mix of higher-margin subscriptions versus concerts, merchandise and social entertainment;
7. performer revenue sharing;
8. Ximalaya revenue, content costs, amortization and integration spending; and
9. capital allocation among content investment, acquisitions, repurchases, dividends and debt.

Most customer performance obligations last one year or less. Content agreements with minimum guarantees typically last one to three years, while paying users may cancel at any time. Major-label agreements are non-exclusive, and renewals are not assured. [TME FY2025 Form 20-F, risk factors pp.17–18 and content sourcing pp.72–73](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

### Industry and competitors

SAMR defines online-audio and online-music platforms as separate Chinese markets. In its Ximalaya review, it placed Tencent’s 2024 Chinese online-music-platform share in a **45%–55% range**; the public decision does not disclose the measurement basis. It also estimated the combined entity’s Chinese online-audio share at 45%–55%. [SAMR, Ximalaya acquisition decision, sections III–VI, May 12, 2026](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html).

NetEase Cloud Music is the principal public pure-play rival:

| 2025 metric | TME | NetEase Cloud Music |
|---|---:|---:|
| Total revenue [F] | 32,902 | 7,759 |
| Online-music revenue [F] | 26,726 | 5,994 |
| Gross margin [D] | 44.2% | 35.7% |
| Operating profit before finance income [F] | Not comparable because TME includes interest/other gains | 1,622 |
| TME derived core operating margin / NCM reported operating margin | 29.4% | 20.9% |

TME represented **81.68% [D]** of combined TME-plus-NetEase 2025 online-music revenue. This is explicitly **not market share**: it excludes ByteDance and other services, and company revenue classifications are not identical. NetEase H1 2026 revenue was RMB3,959 million, gross profit RMB1,474 million and operating profit RMB746 million. [NetEase Cloud Music, 2025 Annual Report, pp.4 and 174](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0415/2026041501036.pdf); [NetEase Cloud Music, 2026 Interim Report, p.33](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400333.pdf).

ByteDance’s Soda Music and Tomato Music are the most important emerging threats, but no audited standalone economics were found. TME itself identifies competition not only from music and audio platforms but also short and long video, karaoke, livestreaming, radio, literature and games. Substitution is therefore competition for time as well as for music subscriptions. [TME 2025 Form 20-F, Item 4, “Competition,” p.80](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

The 2021 antitrust order materially changed industry structure. SAMR found that Tencent and China Music Corporation had approximately 30% and 40% shares before combination and that the combined entity held more than 80% of exclusive catalog resources. It ordered Tencent to terminate most exclusive music licences, cease high-advance practices that raised rivals’ costs and stop demanding preferential terms. SAMR explicitly described the remedy as lowering entry barriers and giving rivals more equal access to catalogs. [SAMR, Tencent/CMC penalty announcement, July 24, 2021](https://www.samr.gov.cn/xw/zj/art/2023/art_7fe51000dd5c47d993d775b504621805.html); [SAMR administrative decision, pp.1–7](https://www.samr.gov.cn/cms_files/filemanager/1647978232/attach/20233/P020210724302729586098.pdf).

### Customers, suppliers and bargaining power

The main customers are individual listeners and viewers, advertisers, event attendees and merchandise buyers, and counterparties licensing content. TME did not disclose an external customer representing more than 10% of revenue.

Tencent-related and associated-party revenue was RMB900 million in 2025, or **2.74% of revenue [D]**. Tencent itself is more important as a distribution, payment and service channel than as an end customer. RMB2,249 million of the RMB3,903 million year-end receivable balance—**57.62% [D]**—was from Tencent, but the filing says this principally represented user payments collected through Tencent payment channels. [TME FY2025 Form 20-F, Note 32, F-58–F-59](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

Broader expenses paid to Tencent Group, TME associates and Tencent associates totaled RMB3,605 million, or **15.52% [D]** of cost of revenue plus S&M and G&A. The figure combines content/service cost and advertising/other expense and is not a pure supplier-concentration measure.

Supplier power is material:

- Major labels and other rights owners control necessary catalogs. Agreements are mostly non-exclusive and last one to three years.
- TME had RMB3,152 million of minimum royalty commitments at June 30, including RMB2,512 million within one year.
- Creators and livestreaming performers receive revenue shares.
- Tencent supplies traffic, social-graph access, advertising, payment and technical infrastructure.
- Exact top-label concentration, royalty rates and catalog-level renewal economics are not disclosed.

Consumers have limited contractual lock-in because they may cancel subscriptions at any time. Any retention advantage must therefore come from product preference, ecosystem access or user habits rather than multi-year customer contracts.

### Unit economics

The disclosed subscription unit is monthly ARPPU:

| Metric | 2023 | 2024 | 2025 |
|---|---:|---:|---:|
| Online-music MAU, millions [F] | 589 | 570 | 547 |
| Paying users, millions [F] | 100.9 | 117.6 | 125.1 |
| Paying ratio [F] | 17.1% | 20.6% | 22.9% |
| Monthly ARPPU, RMB [F] | 10.0 | 10.8 | 11.8 |

TME warns these user figures are not deduplicated across products. Fourth-quarter 2025 paying users reached 127.4 million, but quarterly user metrics were not included in the 2026 filings reviewed.

The economic direction is favorable—higher conversion and ARPPU with lower MAU—but the durability is unresolved. TME does not disclose churn, acquisition cost, cohort retention, gross profit per payer, catalog-level cost, app-level profitability or LTV/CAC. A defensible unit return on invested capital therefore cannot be established. Content licenses are largely expensed, capital is reported only for the single segment, and the investment portfolio and recent acquisitions distort group-level invested capital.

Capex fell from 8.83% of revenue in 2021 to 3.61% in 2025, showing that the established platform is not conventionally asset-intensive. That does not make content free: minimum guarantees, content purchases, creator revenue shares and acquisitions are economically important reinvestment outside ordinary PPE capex.

### Management and capital allocation

Executive Chairman Cussion Pang has held that role since April 2021; CEO Zhu Liang has served since April 2021; CFO Min Hu has served as CFO since 2016. Zhu previously ran QQ Music. [TME FY2025 Form 20-F, Item 6, pp.125–126](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

Their operating record includes the shift from social entertainment to paid music, rising conversion and the expansion in core operating margin. It also includes falling MAU and significant capital deployment into content companies and Ximalaya.

Capital allocation:

- The US$1 billion 2021 repurchase program bought approximately 133.8 million ADSs and was completed in 2022.
- A US$500 million 2023 program and US$1 billion 2025 program followed.
- H1 2026 repurchases were 43.48 million ADSs for approximately US$400 million.
- Dividends were approximately US$210 million for FY2023, US$275 million for FY2024 and US$368 million, or US$0.24 per ADS, for FY2025.
- In 2025 TME acquired 92% of a music-content company for RMB1.19 billion fixed consideration plus variable consideration. It recognized RMB806 million goodwill and RMB1,131 million acquired intangibles; the acquired revenue and results were described as insignificant.
- Ximalaya consideration was approximately RMB14.0 billion, comprising roughly RMB8.6 billion cash and shares. Initial issuance was 153.8 million Class A shares, equal to **4.89% [D]** of pre-acquisition issued shares. Another 2.2 million shares were scheduled for the first closing anniversary, plus potential founder-indemnity shares.
- The company also purchased RMB1,841 million of equity-method investments and RMB1,244 million of FVOCI investments in 2025.

Sources: [TME FY2025 Form 20-F, Items 8 and 16E and Notes 28–29](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm); [TME H1 2026 interim information, Notes 18 and 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

The Ximalaya purchase is the central capital-allocation test. Its goodwill reflects anticipated synergies and economies of scale, but SAMR’s remedies restrict several obvious monetization and foreclosure routes.

### Governance and ownership

Tencent beneficially owned 57.2% of ordinary shares and **93.6% of voting power** at March 31, 2026; Spotify owned 9.0% of ordinary shares and 1.1% of votes. Each Class A share has one vote and each Class B share 15 votes, giving Tencent effective control over directors, mergers and other shareholder decisions. [TME FY2025 Form 20-F, Items 3 and 6, pp.54 and 132–133](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

Insider ordinary holdings were modest: Pang 6.3 million shares, Zhu 4.5 million and Hu 4.5 million. Their disclosed outstanding equity awards were 3.3 million, 3.9 million and 2.9 million shares, respectively.

Investors own Cayman holding-company securities, not equity in the operating VIEs. VIEs generated 93.6% of 2025 revenue. The VIE contracts have not been tested in court and could be affected by changes in foreign-investment or internet-content regulation. This is structural governance and legal risk, not a competitive moat. [TME FY2025 Form 20-F, pp.1–3](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

PricewaterhouseCoopers Zhong Tian LLP has audited the company since 2018. It gave unmodified opinions on the 2025 financial statements and internal control; no material weakness or auditor change was disclosed. [TME FY2025 Form 20-F, auditor report F-2–F-3 and Items 15–16F](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm). No reporting or auditor concern was identified in the inspected filings, although absence from those filings cannot prove none exists.

TME follows certain Cayman home-country practices instead of NYSE requirements for a majority-independent board and an entirely independent compensation committee. Combined with Tencent’s voting control, minority holders have limited governance influence.

### Litigation and regulation

NetEase and affiliates sued TME in June 2024 in the Zhejiang Provincial Higher People’s Court, alleging abuse of market dominance in music licensing and seeking “substantial” damages and injunctive relief. TME disputes the claims; the amount and potential loss cannot be estimated. [TME FY2025 Form 20-F, Item 8, pp.136–137](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

At June 30, 2026, copyright claims sought approximately RMB128 million. Accruals including judgments and post-period settlements were described as immaterial, and management did not believe a material loss was reasonably possible, but could not estimate a range for early-stage cases. [TME H1 2026 interim statements, Note 28, F-28–F-29](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

The 2018 Guo arbitration is fully concluded, with no TME liability.

The Ximalaya approval requires the combined entity to:

- avoid unjustified online-audio price increases, service reductions or unreasonable terms;
- maintain the proportion of free and popular free content;
- avoid exclusive online-audio copyright agreements and unwind existing ones;
- avoid tying music/audio services to automakers or foreclosing rival services; and
- avoid restricting creators from multi-homing.

The conditions last at least five years and continue unless SAMR approves their release. [SAMR Ximalaya decision, section VI](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html).

TME’s April 2026 licence table listed several permits whose stated expiration dates had passed by the valuation date: Tencent Music Shenzhen and Shenzhen Lanren publication permits on May 31, Shenzhen Lanren’s ICO licence on September 5, Guangzhou Kugou’s commercial-performance licence on September 30 and radio/TV-program licence on October 21. Renewal status was not found in a later primary source. This does not establish that the businesses are unlicensed—the permits may have been renewed—but current status is a decisive missing fact. Other core VATS, ICO and AVSP licences remain dated through 2027–2031. [TME FY2025 Form 20-F, licence table, pp.81–82](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

### Outside checks

Outside sources were used only to surface questions:

- Caixin, citing QuestMobile, reported June 2026 Soda Music MAU of 167 million and declining users across TME’s major apps. This is a third-party estimate, not a verified company fact. [Caixin, “Tencent Music Leans on Parent Ecosystem as Rivals Surge,” August 11, 2026](https://companies.caixin.com/m/2026-08-11/102473254.html).
- Music Business Worldwide cited QuestMobile estimates of 156 million Soda MAU in March versus 147 million for NetEase, behind Kugou at 205 million and QQ Music at 201 million. These app counts cannot be reconciled with TME’s non-deduplicated group measure. [Music Business Worldwide, “Tencent Music investors see ByteDance’s Soda as a major threat,” 2026](https://www.musicbusinessworldwide.com/tencent-music-investors-see-bytedances-soda-as-a-major-threat-what-is-it-and-why-are-they-so-worried/).
- A practitioner post argued that Q2 growth was flattered by the Ximalaya consolidation and that Kugou was most exposed to Soda. The first point is partly supported by the disclosed RMB407 million Ximalaya contribution; the app-specific conclusion is unverified because TME supplies no app-level revenue, churn or 2026 MAU. [Reddit/Longbridge Dolphin discussion, September 2026](https://www.reddit.com/r/u_Dolphin_research/comments/1vm2blf/tencent_music_is_buying_back_hard_can_that/).

No outside rating, target, consensus estimate or market price entered any conclusion.

## Required summary tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current year-to-date: H1 2026 | Prior-year year-to-date: H1 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue [F/F/F/D] | 32,902 | 16,828 | 15,798 | **33,932** |
| Net income attributable to common [F/F/F/D] | 11,056 | 4,562 | 6,700 | **8,918** |
| D&A [F/F/F/D] | 1,375 | 757 | 667 | **1,465** |
| Capex: PPE + intangibles + land [F/F/F/D] | 1,188 | 432 | 558 | **1,062** |
| Working-capital investment [F/approx./approx./D] | 1,033 | 1,150 | 1,019 | **approximately 1,164** |
| Recognized SBC expense [F/F/F/D] | 669 | 339 | 297 | **711** |
| Net cash paid for business combinations [F/F/F/D] | 1,056 | 7,415 | 1,053 | **7,418** |
| Net borrowing [F/F/F/D] | (2,131) | 12,715 | 0 | **10,584** |

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Whole company — one reportable segment [F] | 32,902 | 28,401 | 13,364 | 8,710 |
| Unallocated costs | None separately disclosed | None separately disclosed | None separately disclosed | None separately disclosed |

The filed operating-income measure contains interest income and other gains. Revenue disaggregation—not reportable segments—was online music RMB26,726/RMB21,742 million and social entertainment and others RMB6,176/RMB6,659 million in 2025/2024.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Contracted Tencent traffic, social graph, technical terms and non-compete | Whole company | Distribution and ecosystem control | Qualitative lower traffic-acquisition friction, access to Tencent users/social graph, and protected technical terms; may aid retained demand. Financial benefit is not separately quantified. | Executed August 14, 2023 Business Cooperation Agreement; Tencent must maintain social-graph assistance, provide specified technical terms and not launch defined independent music/karaoke/copyright businesses while the non-compete applies. Tencent’s 93.6% voting control reinforces cooperation. [SEC Exhibit 4.80, §§2–4](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm) | Earlier mutual termination; Tencent ceasing to have the largest voting block for the non-compete; or five years after execution, approximately August 14, 2028. Settlement term ends June 30, 2028. Erosion channels: ByteDance distribution, regulation limiting data access, and Tencent conflict of interest. | **Time-boxed** |
| Current PRC operating licences | Whole company | Regulatory and reimbursement standing | Legal ability to operate regulated music, audio, internet-culture and audio-video services; blocks unlicensed and some foreign entry. It does not block licensed domestic incumbents. | Issued VATS/ICP, ICO and AVSP licences held by operating entities, together with foreign-investment restrictions that require the VIE structure. | Each permit’s expiry/non-renewal or revocation; regulatory change; VIE invalidation. Core documented expiries fall in 2027–2031, while several ancillary permits had passed their stated dates and require verification. | **Time-boxed** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Largest platform position, 45%–55% regulator share range, user scale and installed base | Result mistaken for cause. TME does not show that scale itself prevents ByteDance or NetEase from acquiring users. | Revenue, traffic-acquisition cost and competitive-outcome assumptions. |
| 44.2% gross margin and 29.4% derived core operating margin | Result mistaken for cause. Mix, social revenue-sharing reductions and subscription growth explain the result; filings do not isolate a rival-inaccessible unit-cost mechanism. | Margin starting point and operating-leverage analysis. |
| Broad catalog and label relationships | Support rivals can obtain. Major-label licences are non-exclusive and the 2021 SAMR remedy deliberately equalized catalog access. | Content-cost, renewal and service-quality assumptions. |
| Individual-artist exclusives and owned/self-produced content | Contingent or unproven. Agreements can be exclusive for no more than three years, but TME does not identify protected titles, revenue or pricing benefit. | Content differentiation and outcome probability. |
| QQ Music, Kugou, Kuwo, WeSing and Ximalaya brands | Product merit. No measured price premium, acquisition-cost advantage or brand-driven retention was disclosed. | User-conversion and retention assumptions. |
| Recommendation algorithms, AI, product features and R&D | Product merit/capability claim. Competitors can develop similar features; no durable cost, quality or yield gap was demonstrated. | Product execution and competitive probability. |
| Listening data and social interaction | Contingent or unproven proprietary-data/network claim. No evidence shows inaccessible data materially improves results, and users can multi-home. | Engagement and retention assumptions. |
| Recurring membership revenue | Cushion/diversification, not lock-in. Users may cancel at any time and most performance obligations are one year or less. | Revenue visibility, churn and working-capital assumptions. |
| Tencent support outside the executed agreement | Support a rival can obtain from its own parent ecosystem; ByteDance is the clearest example. | Competitive probability. |
| Cash, deposits and listed investments | Cushion, not a barrier. | Funding capacity and separately valued assets. |
| Ximalaya’s 45%–55% combined online-audio position | Result mistaken for cause and heavily regulated. SAMR prohibited exclusivity, tying, creator lock-in and unjustified price increases. | Integration, goodwill and regulatory-outcome analysis. |
| Concerts, merchandise, SVIP and fan services | Product merit/market opportunity. Rivals can imitate offerings and attractive markets invite entry. | Revenue mix, reinvestment and execution assumptions. |
| Management experience, culture and R&D spending | Capability claim without an evidenced result competitors cannot match. | Execution probability. |
| Diversified monetization across music, social, advertising and events | Cushion/diversification; it buys resilience but blocks no competitor. | Revenue volatility and funding risk. |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Are the permits whose stated dates passed in May–October 2026 renewed? | The April 2026 licence table shows the dates but no later primary renewal record was found. [TME 2025 Form 20-F, pp.81–82](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm) | Updated regulator licence databases, copies of renewed permits, or the Q3/2026 annual filing. |
| Is falling MAU causing churn or merely shedding low-value users while conversion rises? | MAU fell 589m→547m in 2023–25 while payers and ARPPU rose; TME does not disclose churn or cohorts. | Deduplicated app-level MAU, payer additions/losses, cohort retention and SVIP conversion. |
| How much demand is Soda Music taking from QQ Music, Kugou and Kuwo? | QuestMobile estimates reported by Caixin/MBW indicate rapid Soda growth, but there is no audited ByteDance disclosure or app-level TME economics. | Comparable third-party panel data reconciled to audited subscription revenue, or TME app-level disclosure. |
| What are Ximalaya’s normalized standalone earnings and integration returns? | RMB407m revenue was consolidated for only May 18–June 30; goodwill was RMB9.2bn and pro-forma H1 net profit was said not to differ materially. | Full-year standalone revenue, EBITDA/owner cash, subscriber churn, content cost, integration cost and goodwill sensitivity. |
| Can Ximalaya earn the expected synergies under SAMR’s remedies? | Exclusive audio content, creator lock-in, auto tying and unjustified price increases are prohibited for at least five years. [SAMR decision, section VI](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html) | Disclosed cost synergies, cross-sell retention, regulator compliance reports and post-acquisition margins. |
| What is the real supplier concentration and royalty renewal risk? | RMB3.152bn minimum royalty commitments are disclosed, but no label shares, rates or renewal schedule. | Top-five content suppliers, royalty structure, renewal calendar and catalog-level profitability. |
| Will the Tencent cooperation agreement be renewed after 2028 and on what economics? | Current social-graph, non-compete and technical protections are contractual and time-limited. [SEC Exhibit 4.80, §§2–4](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm) | A new agreement or management disclosure of renewal negotiations and economics. |
| How much June liquidity is actually available to ADS owners? | Only RMB8m was explicitly restricted, but most operations are in PRC entities and term deposits lack a legal-entity split. | Cash and deposits by entity/jurisdiction, statutory reserves, withholding tax, SAFE capacity and planned offshore uses. |
| What is the valuation-date debt and diluted share count? | June figures predate the US$1bn September notes and possible subsequent repurchases; the latest diluted denominator is an H1 weighted average. | Q3 balance sheet, debt roll-forward, treasury-share count and post-June options/RSUs. |
| What remedy and damages are possible in the NetEase dominance suit? | “Substantial” damages and injunctive relief were sought; the amount and loss cannot be estimated. [TME 2025 Form 20-F, Item 8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm) | Court filings, quantified claims, rulings or settlement. |
| What is subscription LTV/CAC and return on content investment? | ARPPU and payer counts are disclosed, but churn, CAC, cohort gross profit and product-level content cost are absent. | Cohort retention, acquisition spending by channel, contribution margin and catalog/content ROI. |