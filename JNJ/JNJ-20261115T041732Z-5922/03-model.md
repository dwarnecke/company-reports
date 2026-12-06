Constants — `r = 0.0515 + 0.0441 = 0.0956` (5.15% Treasury, November 13, 2026; 4.41% Damodaran implied U.S. ERP, November 1, 2026); valuation date November 14, 2026; diluted shares 2,446.310266 million; excess assets $9,377 million; legacy-claim reserves deducted $9,900 million; `L = $44,651m debt / ($44,651m debt + $81,529m equity − $9,377m excess assets) = 38.227614%`; schedules are USD millions except per-share values and percentages.

# Johnson & Johnson forward DCF

The probability-weighted scenario value is **$123.43 per share**. No outcome or probability from the weigh stage changed. These are representative-path scenario values, not market-price estimates or statistical expectations; no market quote, consensus estimate, price target, or reverse DCF entered the model.

The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261115T041732Z-5922/workings/03-model-dcf.ps1).

## Evidence and calculation status

- **Sourced fact:** reported directly by the cited primary source.
- **Derived:** reproduced from stated sourced or judgment inputs.
- **Judgment:** a model assumption selected from the primary evidence and outcome mechanism.
- All sources were retrieved November 14, 2026 at approximately 22:57 CST.

| ID | Primary source and precise locator |
|---|---|
| E1 | U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column: 5.15%. |
| E2 | Aswath Damodaran, NYU Stern, [Damodaran Online home page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Equity Risk Premiums,” November 1, 2026: 4.41%, trailing 12 months with adjusted payout. |
| E3 | Johnson & Johnson, [Form 10-Q for September 27, 2026](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm): cover page; financial statements pp. 1–7; debt and tax Notes 4–5, pp. 16–18; segments Note 9, pp. 21–27; acquisitions and litigation Notes 10–11, pp. 28–35; MD&A pp. 37–51. |
| E4 | Johnson & Johnson, [Q3 2026 results](https://www.jnj.com/media-center/press-releases/johnson-johnson-reports-q3-2026-results-raises-2026-guidance), “Overall financial results,” “Segment sales results,” and “Full-year 2026 guidance.” |
| E5 | Johnson & Johnson, [Q3 2026 CEO and CFO prepared remarks](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks), “Notable Items on the P&L,” “Commercial Outlook,” and “Orthopaedics Separation Update.” |
| E6 | Johnson & Johnson, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), MedTech segment pp. 27–29; consolidated financial statements and cash flows; acquisitions Note 18; debt and segment notes. |
| E7 | Johnson & Johnson, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/200406/000020040624000013/jnj-20231231.htm), consolidated statements of earnings and cash flows, including recast continuing operations for 2021–2023. |
| E8 | Johnson & Johnson, [Form 10-Q for June 28, 2026](https://www.sec.gov/Archives/edgar/data/200406/000020040626000153/jnj-20260628.htm), cash-flow statement p. 7 and segment capital additions/D&A table. |
| E9 | Johnson & Johnson, [Jacksonville Vision investment announcement](https://www.jnj.com/media-center/press-releases/johnson-johnson-invests-more-than-1-billion-to-strengthen-u-s-vision-manufacturing-in-jacksonville-florida), June 15, 2026, key takeaways and investment description. |

## Rate, balance sheet, and valuation mechanics

The common equity hurdle is a derived amount:

\[
r=5.15\%+4.41\%=9.56\%
\]

No default spread, beta, debt cost, or company-specific premium is added.

The latest balance sheet reports $8,852 million current debt, $35,799 million long-term debt, and $81,529 million equity. Non-current debt’s weighted effective rate was 3.68%; $5.6 billion of commercial paper cost 3.76%. J&J also reported a $20 billion commercial-paper capacity and a $12.5 billion committed facility. These facts support refinancing but do not support different lender financing shares across outcomes. [E3, balance sheet p. 1; Note 4 p. 17; MD&A pp. 50–51.]

Consequently, all outcomes use the same 38.227614% incremental debt share. Each period:

\[
\begin{aligned}
\text{Net investment}&=\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment}\\
\text{Net borrowing}&=L\times\text{net investment}\\
\text{Owner cash flow}&=\text{normalized NI}+\text{D\&A}-\text{capex}\\
&\quad-\Delta WC-\text{other reinvestment}+\text{net borrowing}
\end{aligned}
\]

A negative net investment produces debt repayment. The zero-borrowing sensitivity holds debt at $44,651 million, charges interest on that debt, and sets every future net-borrowing flow to zero.

Interest is charged on opening debt at 4.2%, 4.5%, 4.7%, 4.9%, 5.0%, 5.1%, and 5.2% thereafter. The rise from current effective rates is a judgment reflecting refinancing in the current long-rate environment. Excess-asset interest income is excluded.

Operating invested capital starts at $116,803 million and rolls as opening invested capital plus net investment. Operating equity equals invested capital less debt. This book-balance proxy is useful for financing and incremental-return checks; it is not substituted for the DCF.

The $9,377 million excess assets are added once. The DCF then deducts:

- $9,000 million: the reported present value of the talc reserve, approximately half current.
- $900 million: remaining opioid settlement payments, carried at reported amount because J&J did not provide a payment schedule sufficient to calculate another present value.

The proposed Sail acquisition option is not a current liability; its possible exercise is encompassed by the model’s other-reinvestment allowance. [E3, Note 11 pp. 30–35 and MD&A p. 51.]

All outcomes remain above zero before the equity floor; the floor does not bind.

## Starting point and period 1

The research-stage TTM bridge was FY2025 plus nine months 2026 less nine months 2025:

| Line | TTM result | Status |
|---|---:|---|
| Revenue | $99,335 | Derived from E3 and E6 |
| Reported net income | $16,095 | Derived; distorted by litigation and other one-offs |
| D&A | $8,091 | Derived |
| Capex | $5,569 | Derived |
| Trade working-capital investment | $(149) | Derived; a release |
| Reported, unnormalized owner cash | $17,979 | Derived |

Period 1 runs from November 15, 2026 through November 14, 2027. J&J’s 2026 fiscal year includes a 53rd week, so the model uses:

- 2026 revenue guidance midpoint: $101,200 million.
- Less reported nine-month revenue: $74,771 million.
- Implied 14-week Q4 revenue: $26,429 million.
- Portion after valuation: `50/98 × $26,429m = $13,484.2m`.
- Plus `315/364` of outcome-specific fiscal-2027 revenue.

The estimated 2026 segment bridge is $65,700 million Innovative Medicine, $25,800 million retained MedTech, and $9,700 million Orthopaedics, reconciling exactly to $101,200 million. “Retained MedTech” excludes Orthopaedics. The model assumes the currently favored spin structure, so existing shareholders retain the economic interest in Orthopaedics after separation; the two shareholder interests are valued together. Management said it was leaning toward a spin targeted for mid-2027, but final terms remain unavailable. [E5, “Orthopaedics Separation Update.”]

### Period-1 comparison

“Margin” below is normalized net margin after gross interest and continuing amortization. J&J’s adjusted margin benchmarks exclude intangible amortization and special items and are therefore higher by construction.

| Outcome / line | Model outcome | Guidance | Latest-quarter annualized run rate | Management target or signed commitment |
|---|---:|---|---:|---|
| O1 Revenue | $107,550.2 | FY2026 $101.0–101.4bn; guided P1 slice $13.484bn | $101,596 | 2027 described as “even better”; no numeric target |
| O1 Margin | 23.17% | 26.83% derived adjusted-NI midpoint | 24.96% adjusted | Firefly/Sail reduce 2027 adjusted EPS by $1.36 |
| O1 Capex | $6,237.9 / 5.80% | None | $5,448 / 5.36% | $55bn U.S. manufacturing/R&D/technology commitment is not solely capex |
| O1 D&A | $8,711.6 / 8.10% | None | $8,468 / 8.33% | None |
| O1 Tax | 18.0% | 17.0–17.5% | Q3 reported rate not meaningful after talc charge | None |
| O2 Revenue | $105,882.6 | Same | $101,596 | Same qualitative statement |
| O2 Margin | 22.33% | 26.83% adjusted | 24.96% adjusted | $(1.36)/share Firefly/Sail effect |
| O2 Capex | $5,823.5 / 5.50% | None | $5,448 / 5.36% | Same broad $55bn commitment |
| O2 D&A | $8,576.5 / 8.10% | None | $8,468 / 8.33% | None |
| O2 Tax | 18.0% | 17.0–17.5% | Not meaningful | None |
| O3 Revenue | $103,869.7 | Same | $101,596 | Same qualitative statement |
| O3 Margin | 19.60% | 26.83% adjusted | 24.96% adjusted | $(1.36)/share Firefly/Sail effect |
| O3 Capex | $5,193.5 / 5.00% | None | $5,448 / 5.36% | Same broad commitment |
| O3 D&A | $8,621.2 / 8.30% | None | $8,468 / 8.33% | None |
| O3 Tax | 19.0% | 17.0–17.5% | Not meaningful | None |
| O4 Revenue | $104,779.7 | Same | $101,596 | Same qualitative statement |
| O4 Margin | 20.95% | 26.83% adjusted | 24.96% adjusted | $(1.36)/share Firefly/Sail effect |
| O4 Capex | $6,286.8 / 6.00% | None | $5,448 / 5.36% | Same broad commitment |
| O4 D&A | $8,591.9 / 8.20% | None | $8,468 / 8.33% | None |
| O4 Tax | 18.5% | 17.0–17.5% | Not meaningful | None |
| O5 Revenue | $100,977.2 | Same | $101,596 | Same qualitative statement |
| O5 Margin | 14.51% | 26.83% adjusted | 24.96% adjusted | $(1.36)/share Firefly/Sail effect |
| O5 Capex | $4,544.0 / 4.50% | None | $5,448 / 5.36% | Same broad commitment |
| O5 D&A | $8,078.2 / 8.00% | None | $8,468 / 8.33% | None |
| O5 Tax | 20.0% | 17.0–17.5% | Not meaningful | None |

Run-rate calculations use Q3 revenue of $25,399 million and adjusted net earnings of $6,339 million. Q3 capex was `9M $3,732m − H1 $2,370m = $1,362m`; D&A was `9M $6,080m − H1 $3,963m = $2,117m`. [E3 pp. 2 and 7; E4 overall results; E8 p. 7.]

### Required deviation explanations

- O1–O4 period-1 revenue is 2.6%–6.3% above the 2026 guidance midpoint because the modeled receipt period is mostly fiscal 2027, not fiscal 2026. O1 and O2 apply the launch and handoff growth mechanisms to 315 days of 2027.
- O2–O5 margins are more than 10% below the adjusted Q3 margin in relative terms because the model retains recurring intangible amortization, removes excess-asset interest, charges interest on gross debt, and includes the $1.36 per-share 2027 Firefly/Sail dilution in operating economics. O3–O5 then add their specific patent, device, or broad capital-retreat mechanisms.
- O1 and O4 capex is over 10% above the latest-quarter run rate. O1 funds accelerated medicine and MedTech capacity; O4 continues OTTAVA, cardiovascular, and manufacturing spending even though device commercialization stalls. O5 capex is more than 10% below run rate because capital retrenchment is part of that outcome.
- O3’s 19% and O5’s 20% tax rates are more than 10% above the 17.25% guidance midpoint in relative terms. These are normalized rates after loss of favorable product/geographic mix and exclude the temporary talc-driven distortion in the reported 2026 rate.
- No numerical 2027 revenue target was available; management planned to provide it at its December 2026 Enterprise Business Review. That missing evidence is a material period-1 limitation.

The latest balance sheet predates valuation by 48 days. No public balance sheet establishes cash or debt movements from September 28 through November 14; those movements are not guessed or added. Period-1 operating receipts begin November 15. The separately deducted claim reserves capture the identifiable legacy cash obligations; refinancing handles scheduled debt maturities. Dividends and acquisitions are not separate forecast items.

## Assumption register

Arrays are periods 1–10. Every percentage is of revenue unless described otherwise.

| Assumption | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| IM growth | O1: 8, 9, 9, 8, 7, 6, 5.5, 4.8, 4, 3.5%; O2: 6, 6, 5, 4, 3, 2, 1, 2, 3, 3%; O3: 3, 2, 0, −4, −4, −2, 0, 1, 2, 2.5%; O4: same as O2; O5: 0, −1, −2, −2, −1, 0, 1, 1.5, 2, 2.5% | As listed | Q3 IM sales grew 7.9% operationally, with launch growth offset by STELARA; management targets oncology sales above $50bn and company double-digit growth near decade-end. O3 applies the DARZALEX/patent mechanism. E3, E4, E5. Judgment remains highly sensitive to approvals and substitution. |
| Retained MedTech growth | O1: 7, 8, 9, 9, 8, 7, 6, 5, 4, 3.5%; O2: 5, 6, 6, 6, 5.5, 5, 4.5, 4, 3.5, 3.2%; O3: 4, 4, 4, 4, then 3%; O4: 1, 1, 0, −1, 0, 1, 2, 2.5, 3, 3%; O5: 0, −2, −2, −1, 0, 1, 1, 2, 2, 2.5% | As listed | Q3 MedTech grew 2.5%; electrophysiology, Shockwave and Vision grew while ABIOMED and Surgery were weak. OTTAVA contribution is expected to build over time. E3 pp. 42–43; E4; E5. |
| Orthopaedics growth | O1: 4.5, 4.5, 4.5, 4, 3.5, 3.5, 3.2, 3, 3, 3%; O2: 3.5, 3.5, 3.5, 3.3, 3.2, then 3%; O3: 2.5% initially, fading to 3%; O4: 1, 1, 0, 0, 1, 2, 2.5, then 3%; O5: −1, −2, −1, 0, 1, 1.5, 2, 2, 2.5, 2.5% | As listed | 2025 sales were $9,258m; 9M26 sales were $7,146m, up 4.8% reported. Spin timing and standalone costs are unresolved. E3 pp. 25–26 and 43; E6 p. 28; E5. |
| EBIT margin | O1: 30.0→31.5→29.5%; O2: 29.0→29.4→27.5%; O3: 26.0→21.2→22.0%; O4: 27.5→24.0%; O5: 20.0→15.0→17.0% | As listed | J&J’s 2025 IM segment pretax margin was 36.9% and MedTech 12.2%; Q3 figures contained Firefly, separation, impairment and litigation effects. Five-year consolidated core operating margins were approximately 23.4%–26.9%. E3 pp. 27 and 44–47; E6; E7. Judgment. |
| Tax | 18% O1/O2; 19% O3; 18.5% O4; 20% O5 | Periods 1–10 | 2026 guidance 17.0%–17.5%; normalized outcome rates remove talc distortion and allow for mix. E5. |
| D&A | O1/O2 8.1% fading to 7.0%; O3 8.3%→7.0%; O4 8.2%→7.2%; O5 8.0%→6.5% | As listed | Filed 2021–2025 range approximately 7.9%–8.5%; Q3 annualized 8.33%. E3, E6–E8. |
| Capex | O1 5.8%→6.2%→4.8%; O2 5.5%→5.7%→4.7%; O3 5.0%→4.2%→4.5%; O4 6.0%→6.2%→5.0%; O5 4.5%→3.5%→4.0% | As listed | Filed 2021–2025 range 4.2%–5.1%; Q3 annualized 5.36%. Announced U.S. investment supports elevated O1/O4 spending, but the $55bn commitment also contains R&D and technology and is not treated wholly as capex. E3, E6–E9. |
| Working-capital investment | O1 0.8%→0.5%; O2/O4 0.5%; O3 0.2% then zero; O5 0.2%, temporary releases, then zero | As listed | Reported annual results range from releases to investment; TTM trade-WC was a $149m release. Judgment normalizes the highly volatile history. E3, E6, E7. |
| Other identified reinvestment | O1 1.5, 2, 2.5, 3, 3.5, 4.5, 5.5, 6.7, 8.0, 9.291%; O2 1.5, 2, 2.5, 3, 3.5, 4.5, 5.5, 6.7, 7.8, 8.876%; O3 1, 1, 1.5, 2, 2.5, 3.5, 4.5, 5.5, 6.5, 7.160%; O4 1, 1.5, 2, 2.5, 3, 4, 5, 6, 6.8, 7.327%; O5 0.5, 0.5, 0.5, 1, 1.5, 2.5, 3.5, 4.3, 4.9, 5.345% | As listed | Represents acquisitions, licences and external innovation needed by the revenue paths. J&J spent $17.5bn on 2025 acquisitions and calls external innovation a capital priority. Terminal amounts are derived to prevent unprotected excess RONIC. E3 Note 10; E6 Note 18. |
| Net borrowing | `38.227614% × net investment` | All | No evidence supports a different lender share in any outcome. O5’s earlier descriptive “2% of revenue” borrowing is replaced by the policy-required lender-capacity method; outcome and probability are unchanged. |
| Terminal growth | O1/O2 3.0%; O3 2.5%; O4 2.75%; O5 2.0% | As listed | Judgment bounded by mature nominal growth and each path’s period-10 growth. |
| Shares | 2,446.310266m, constant | All | 2,407.310266m shares outstanding October 15 plus 39.0m Q3 treasury-stock dilution. E3 cover and EPS Note 8. No buyback accretion. |
| Legacy claims | $(9,900)m after DCF | All | $9.0bn talc reserve is already stated at present value; $0.9bn opioid balance lacks a payment schedule and is carried at amount. E3 Note 11 and p. 51. |

## O1 — Launch flywheel

Innovative Medicine launches, oncology combinations, OTTAVA and cardiovascular platforms reinforce each other. Revenue growth peaks near 9%; consolidated EBIT margin reaches 31.5% before fading. The representative value is **$164.49 per share**, or **$149.02 with net borrowing set to zero**.

### Segment and income schedule

| P / end date | IM | Retained MT | Ortho | Revenue | EBIT % / EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 70,158.3 | 27,327.5 | 10,064.4 | 107,550.2 | 30.0% / 32,265.1 | 1,875.3 | 30,389.7 | 5,470.1 | 24,919.6 |
| 2 / 2028-11-14 | 76,472.5 | 29,513.7 | 10,517.3 | 116,503.5 | 30.5% / 35,533.6 | 2,009.3 | 33,524.3 | 6,034.4 | 27,489.9 |
| 3 / 2029-11-14 | 83,355.1 | 32,169.9 | 10,990.6 | 126,515.6 | 31.0% / 39,219.8 | 2,115.3 | 37,104.5 | 6,678.8 | 30,425.7 |
| 4 / 2030-11-14 | 90,023.5 | 35,065.2 | 11,430.2 | 136,518.9 | 31.5% / 43,003.5 | 2,243.3 | 40,760.2 | 7,336.8 | 33,423.3 |
| 5 / 2031-11-14 | 96,325.1 | 37,870.4 | 11,830.3 | 146,025.8 | 31.5% / 45,998.1 | 2,343.9 | 43,654.3 | 7,857.8 | 35,796.5 |
| 6 / 2032-11-14 | 102,104.6 | 40,521.3 | 12,244.3 | 154,870.3 | 31.2% / 48,319.5 | 2,461.9 | 45,857.6 | 8,254.4 | 37,603.3 |
| 7 / 2033-11-14 | 107,720.4 | 42,952.6 | 12,636.2 | 163,309.2 | 30.9% / 50,462.5 | 2,614.8 | 47,847.7 | 8,612.6 | 39,235.1 |
| 8 / 2034-11-14 | 112,891.0 | 45,100.3 | 13,015.3 | 171,006.5 | 30.5% / 52,157.0 | 2,751.2 | 49,405.8 | 8,893.0 | 40,512.7 |
| 9 / 2035-11-14 | 117,406.6 | 46,904.3 | 13,405.7 | 177,716.6 | 30.0% / 53,315.0 | 2,928.0 | 50,387.0 | 9,069.7 | 41,317.3 |
| 10 / 2036-11-14 | 121,515.8 | 48,545.9 | 13,807.9 | 183,869.6 | 29.5% / 54,241.5 | 3,154.1 | 51,087.5 | 9,195.8 | 41,891.7 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner CF | Opening IC | Ending IC | Ending debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24,919.6 | 8,711.6 | 6,237.9 | 860.4 | 1,613.3 | 0.0 | 24,919.6 | 116,803.0 | 116,803.0 | 44,651.0 | 72,152.0 |
| 2 | 27,489.9 | 9,320.3 | 6,990.2 | 932.0 | 2,330.1 | 356.3 | 26,914.2 | 116,803.0 | 117,735.0 | 45,007.3 | 72,727.7 |
| 3 | 30,425.7 | 9,994.7 | 7,844.0 | 1,012.1 | 3,162.9 | 773.8 | 29,175.3 | 117,735.0 | 119,759.3 | 45,781.1 | 73,978.2 |
| 4 | 33,423.3 | 10,648.5 | 8,464.2 | 955.6 | 4,095.6 | 1,095.9 | 31,652.4 | 119,759.3 | 122,626.2 | 46,877.1 | 75,749.1 |
| 5 | 35,796.5 | 11,244.0 | 8,761.5 | 1,022.2 | 5,110.9 | 1,395.6 | 33,541.4 | 122,626.2 | 126,276.8 | 48,272.6 | 78,004.2 |
| 6 | 37,603.3 | 11,615.3 | 8,982.5 | 929.2 | 6,969.2 | 2,012.9 | 34,350.6 | 126,276.8 | 131,542.4 | 50,285.5 | 81,256.9 |
| 7 | 39,235.1 | 12,084.9 | 8,982.0 | 979.9 | 8,982.0 | 2,622.0 | 34,998.1 | 131,542.4 | 138,401.4 | 52,907.6 | 85,493.8 |
| 8 | 40,512.7 | 12,312.5 | 8,892.3 | 855.0 | 11,457.4 | 3,399.3 | 35,019.7 | 138,401.4 | 147,293.7 | 56,306.9 | 90,986.9 |
| 9 | 41,317.3 | 12,617.9 | 8,885.8 | 888.6 | 14,217.3 | 4,348.0 | 34,291.4 | 147,293.7 | 158,667.6 | 60,654.8 | 98,012.8 |
| 10 | 41,891.7 | 12,870.9 | 8,825.7 | 919.3 | 17,083.3 | 5,335.6 | 33,269.8 | 158,667.6 | 172,625.1 | 65,990.5 | 106,634.7 |

Terminal year: revenue $189,385.7; EBIT margin 29.5%; D&A $13,257.0; capex $9,090.5; WC investment $946.9; other reinvestment $17,595.8; total net investment $14,376.3; net borrowing $5,495.7; owner cash $34,118.0.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 | $194,199.2 |
| PV terminal value | 208,717.8 |
| Excess assets | 9,377.0 |
| Legacy claims | (9,900.0) |
| Equity value | $402,394.0 |
| Per share | **$164.49** |
| `r − 100 bp` | $193.29 |
| `r + 100 bp` | $143.24 |
| Period-5 ratios held thereafter | $192.54 |
| Net borrowing set to zero | $149.02 |

## O2 — Orderly handoff

Launches offset patent erosion without producing the O1 flywheel. IM growth slows through the DARZALEX transition while retained MedTech compounds in the mid-single digits. The representative value is **$126.90**, or **$115.59 with no net borrowing**.

### Segment and income schedule

| P / end date | IM | Retained MT | Ortho | Revenue | EBIT % / EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 69,021.2 | 26,880.9 | 9,980.5 | 105,882.6 | 29.0% / 30,706.0 | 1,875.3 | 28,830.6 | 5,189.5 | 23,641.1 |
| 2 / 2028-11-14 | 73,162.4 | 28,493.8 | 10,329.8 | 111,986.0 | 29.2% / 32,699.9 | 1,998.4 | 30,701.6 | 5,526.3 | 25,175.3 |
| 3 / 2029-11-14 | 76,820.6 | 30,203.4 | 10,691.3 | 117,715.3 | 29.4% / 34,608.3 | 2,089.2 | 32,519.1 | 5,853.4 | 26,665.7 |
| 4 / 2030-11-14 | 79,893.4 | 32,015.6 | 11,044.2 | 122,953.2 | 29.2% / 35,902.3 | 2,195.7 | 33,706.6 | 6,067.2 | 27,639.4 |
| 5 / 2031-11-14 | 82,290.2 | 33,776.5 | 11,397.6 | 127,464.3 | 28.8% / 36,709.7 | 2,273.4 | 34,436.3 | 6,198.5 | 28,237.7 |
| 6 / 2032-11-14 | 83,936.0 | 35,465.3 | 11,739.5 | 131,140.8 | 28.2% / 36,981.7 | 2,363.6 | 34,618.1 | 6,231.3 | 28,386.8 |
| 7 / 2033-11-14 | 84,775.4 | 37,061.2 | 12,091.7 | 133,928.3 | 27.8% / 37,232.1 | 2,483.0 | 34,749.1 | 6,254.8 | 28,494.2 |
| 8 / 2034-11-14 | 86,470.9 | 38,543.7 | 12,454.4 | 137,469.0 | 27.6% / 37,941.4 | 2,581.5 | 35,360.0 | 6,364.8 | 28,995.2 |
| 9 / 2035-11-14 | 89,065.0 | 39,892.7 | 12,828.1 | 141,785.8 | 27.5% / 38,991.1 | 2,715.4 | 36,275.7 | 6,529.6 | 29,746.1 |
| 10 / 2036-11-14 | 91,736.9 | 41,169.3 | 13,212.9 | 146,119.1 | 27.5% / 40,182.8 | 2,884.5 | 37,298.3 | 6,713.7 | 30,584.6 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner CF | Opening IC | Ending IC | Ending debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,641.1 | 8,576.5 | 5,823.5 | 529.4 | 1,588.2 | (242.9) | 24,033.5 | 116,803.0 | 116,167.7 | 44,408.1 | 71,759.6 |
| 2 | 25,175.3 | 8,958.9 | 6,271.2 | 559.9 | 2,239.7 | 42.8 | 25,106.1 | 116,167.7 | 116,279.7 | 44,451.0 | 71,828.7 |
| 3 | 26,665.7 | 9,299.5 | 6,709.8 | 588.6 | 2,942.9 | 360.0 | 26,083.9 | 116,279.7 | 117,221.4 | 44,810.9 | 72,410.5 |
| 4 | 27,639.4 | 9,590.3 | 7,008.3 | 614.8 | 3,688.6 | 658.0 | 26,576.1 | 117,221.4 | 118,942.8 | 45,469.0 | 73,473.8 |
| 5 | 28,237.7 | 9,814.7 | 7,010.5 | 637.3 | 4,461.2 | 877.1 | 26,820.5 | 118,942.8 | 121,237.1 | 46,346.1 | 74,891.1 |
| 6 | 28,386.8 | 9,835.6 | 6,950.5 | 655.7 | 5,901.3 | 1,403.7 | 26,118.6 | 121,237.1 | 124,909.1 | 47,749.8 | 77,159.3 |
| 7 | 28,494.2 | 9,910.7 | 6,830.3 | 669.6 | 7,366.1 | 1,894.3 | 25,433.2 | 124,909.1 | 129,864.4 | 49,644.1 | 80,220.3 |
| 8 | 28,995.2 | 9,897.8 | 6,736.0 | 687.3 | 9,210.4 | 2,575.0 | 24,834.2 | 129,864.4 | 136,600.4 | 52,219.1 | 84,381.3 |
| 9 | 29,746.1 | 10,066.8 | 6,805.7 | 708.9 | 11,059.3 | 3,252.1 | 24,491.0 | 136,600.4 | 145,107.5 | 55,471.1 | 89,636.4 |
| 10 | 30,584.6 | 10,228.3 | 6,867.6 | 730.6 | 12,970.1 | 3,952.7 | 24,197.4 | 145,107.5 | 155,447.4 | 59,423.9 | 96,023.6 |

Terminal year: revenue $150,502.7; EBIT margin 27.5%; D&A $10,535.2; capex $7,073.6; WC investment $752.5; other reinvestment $13,359.2; net investment $10,650.1; net borrowing $4,071.3; owner cash $24,825.7.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 | $159,088.5 |
| PV terminal value | 151,871.9 |
| Excess assets | 9,377.0 |
| Legacy claims | (9,900.0) |
| Equity value | $310,437.4 |
| Per share | **$126.90** |
| `r − 100 bp` | $148.02 |
| `r + 100 bp` | $111.28 |
| Period-5 ratios held thereafter | $147.82 |
| Net borrowing set to zero | $115.59 |

## O3 — Patent squeeze

DARZALEX and other erosion arrive before replacement launches scale. IM revenue contracts in periods 4–6 and consolidated margin falls toward 21%. The representative value is **$82.79**, or **$78.13 with no net borrowing**.

### Segment and income schedule

| P / end date | IM | Retained MT | Ortho | Revenue | EBIT % / EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 67,315.5 | 26,657.7 | 9,896.5 | 103,869.7 | 26.0% / 27,006.1 | 1,875.3 | 25,130.8 | 4,774.9 | 20,355.9 |
| 2 / 2028-11-14 | 68,661.8 | 27,724.0 | 10,144.0 | 106,529.7 | 25.0% / 26,632.4 | 1,971.8 | 24,660.7 | 4,685.5 | 19,975.1 |
| 3 / 2029-11-14 | 68,661.8 | 28,832.9 | 10,397.6 | 107,892.3 | 23.5% / 25,354.7 | 2,017.3 | 23,337.4 | 4,434.1 | 18,903.3 |
| 4 / 2030-11-14 | 65,915.3 | 29,986.3 | 10,657.5 | 106,559.1 | 22.0% / 23,443.0 | 2,060.7 | 21,382.3 | 4,062.6 | 17,319.7 |
| 5 / 2031-11-14 | 63,278.7 | 30,885.8 | 10,923.9 | 105,088.5 | 21.5% / 22,594.0 | 2,068.1 | 20,525.9 | 3,899.9 | 16,626.0 |
| 6 / 2032-11-14 | 62,013.2 | 31,812.4 | 11,229.8 | 105,055.4 | 21.2% / 22,271.7 | 2,087.0 | 20,184.8 | 3,835.1 | 16,349.7 |
| 7 / 2033-11-14 | 62,013.2 | 32,766.8 | 11,566.7 | 106,346.6 | 21.5% / 22,864.5 | 2,130.0 | 20,734.6 | 3,939.6 | 16,795.0 |
| 8 / 2034-11-14 | 62,633.3 | 33,749.8 | 11,913.7 | 108,296.8 | 21.8% / 23,608.7 | 2,159.6 | 21,449.1 | 4,075.3 | 17,373.8 |
| 9 / 2035-11-14 | 63,885.9 | 34,762.3 | 12,271.1 | 110,919.3 | 22.0% / 24,402.3 | 2,217.7 | 22,184.6 | 4,215.1 | 17,969.5 |
| 10 / 2036-11-14 | 65,483.1 | 35,805.2 | 12,639.2 | 113,927.5 | 22.0% / 25,064.0 | 2,303.7 | 22,760.4 | 4,324.5 | 18,435.9 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner CF | Opening IC | Ending IC | Ending debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20,355.9 | 8,621.2 | 5,193.5 | 207.7 | 1,038.7 | (833.8) | 21,703.4 | 116,803.0 | 114,621.7 | 43,817.2 | 70,804.6 |
| 2 | 19,975.1 | 8,735.4 | 5,113.4 | 213.1 | 1,065.3 | (895.9) | 21,422.9 | 114,621.7 | 112,278.1 | 42,921.2 | 69,356.8 |
| 3 | 18,903.3 | 8,739.3 | 4,855.2 | 0.0 | 1,618.4 | (866.1) | 20,302.9 | 112,278.1 | 110,012.3 | 42,055.1 | 67,957.2 |
| 4 | 17,319.7 | 8,524.7 | 4,582.0 | 0.0 | 2,131.2 | (692.5) | 18,438.7 | 110,012.3 | 108,200.8 | 41,362.6 | 66,838.2 |
| 5 | 16,626.0 | 8,196.9 | 4,413.7 | 0.0 | 2,627.2 | (441.9) | 17,340.0 | 108,200.8 | 107,044.9 | 40,920.7 | 66,124.2 |
| 6 | 16,349.7 | 7,984.2 | 4,412.3 | 0.0 | 3,676.9 | 40.2 | 16,284.8 | 107,044.9 | 107,149.9 | 40,960.9 | 66,189.1 |
| 7 | 16,795.0 | 7,869.7 | 4,572.9 | 0.0 | 4,785.6 | 569.2 | 15,875.3 | 107,149.9 | 108,638.8 | 41,530.0 | 67,108.8 |
| 8 | 17,373.8 | 7,797.4 | 4,765.1 | 0.0 | 5,956.3 | 1,117.8 | 15,567.6 | 108,638.8 | 111,562.8 | 42,647.8 | 68,915.0 |
| 9 | 17,969.5 | 7,875.3 | 4,991.4 | 0.0 | 7,209.8 | 1,653.7 | 15,297.3 | 111,562.8 | 115,888.6 | 44,301.5 | 71,587.2 |
| 10 | 18,435.9 | 7,974.9 | 5,126.7 | 0.0 | 8,157.3 | 2,029.5 | 15,156.4 | 115,888.6 | 121,197.7 | 46,331.0 | 74,866.7 |

Terminal year: revenue $116,775.7; EBIT margin 22.0%; D&A $8,174.3; capex $5,254.9; WC investment zero; other reinvestment $8,361.2; net investment $5,441.8; net borrowing $2,080.3; owner cash $15,496.4.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 | $114,979.1 |
| PV terminal value | 88,086.0 |
| Excess assets | 9,377.0 |
| Legacy claims | (9,900.0) |
| Equity value | $202,542.1 |
| Per share | **$82.79** |
| `r − 100 bp` | $94.71 |
| `r + 100 bp` | $73.77 |
| Period-5 ratios held thereafter | $94.35 |
| Net borrowing set to zero | $78.13 |

## O4 — Device stall

The IM path resembles O2, but retained MedTech remains nearly flat through period 5 despite continuing platform and manufacturing investment. The representative value is **$100.27**, or **$92.34 with no net borrowing**.

### Segment and income schedule

| P / end date | IM | Retained MT | Ortho | Revenue | EBIT % / EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 69,021.2 | 25,987.9 | 9,770.6 | 104,779.7 | 27.5% / 28,814.4 | 1,875.3 | 26,939.1 | 4,983.7 | 21,955.3 |
| 2 / 2028-11-14 | 73,162.4 | 26,247.7 | 9,868.3 | 109,278.5 | 27.0% / 29,505.2 | 1,996.7 | 27,508.5 | 5,089.1 | 22,419.4 |
| 3 / 2029-11-14 | 76,820.6 | 26,247.7 | 9,868.3 | 112,936.6 | 26.5% / 29,928.2 | 2,087.4 | 27,840.8 | 5,150.5 | 22,690.3 |
| 4 / 2030-11-14 | 79,893.4 | 25,985.3 | 9,868.3 | 115,747.0 | 25.5% / 29,515.5 | 2,191.0 | 27,324.5 | 5,055.0 | 22,269.4 |
| 5 / 2031-11-14 | 82,290.2 | 25,985.3 | 9,967.0 | 118,242.5 | 24.5% / 28,969.4 | 2,260.1 | 26,709.3 | 4,941.2 | 21,768.1 |
| 6 / 2032-11-14 | 83,936.0 | 26,245.1 | 10,166.4 | 120,347.5 | 24.0% / 28,883.4 | 2,337.5 | 26,545.9 | 4,911.0 | 21,634.9 |
| 7 / 2033-11-14 | 84,775.4 | 26,770.0 | 10,420.5 | 121,965.9 | 24.0% / 29,271.8 | 2,438.4 | 26,833.4 | 4,964.2 | 21,869.2 |
| 8 / 2034-11-14 | 86,470.9 | 27,439.3 | 10,733.1 | 124,643.3 | 24.0% / 29,914.4 | 2,518.4 | 27,396.0 | 5,068.3 | 22,327.7 |
| 9 / 2035-11-14 | 89,065.0 | 28,262.4 | 11,055.1 | 128,382.6 | 24.0% / 30,811.8 | 2,622.5 | 28,189.3 | 5,215.0 | 22,974.3 |
| 10 / 2036-11-14 | 91,736.9 | 29,110.3 | 11,386.8 | 132,234.0 | 24.0% / 31,736.2 | 2,750.1 | 28,986.1 | 5,362.4 | 23,623.7 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner CF | Opening IC | Ending IC | Ending debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21,955.3 | 8,591.9 | 6,286.8 | 523.9 | 1,047.8 | (280.4) | 22,408.4 | 116,803.0 | 116,069.5 | 44,370.6 | 71,698.9 |
| 2 | 22,419.4 | 8,851.6 | 6,775.3 | 546.4 | 1,639.2 | 41.8 | 22,351.9 | 116,069.5 | 116,178.8 | 44,412.4 | 71,766.4 |
| 3 | 22,690.3 | 9,034.9 | 7,002.1 | 564.7 | 2,258.7 | 302.2 | 22,201.9 | 116,178.8 | 116,969.4 | 44,714.6 | 72,254.8 |
| 4 | 22,269.4 | 9,144.0 | 6,944.8 | 578.7 | 2,893.7 | 486.7 | 21,482.9 | 116,969.4 | 118,242.6 | 45,201.3 | 73,041.3 |
| 5 | 21,768.1 | 9,222.9 | 6,739.8 | 591.2 | 3,547.3 | 632.8 | 20,745.5 | 118,242.6 | 119,898.0 | 45,834.1 | 74,063.8 |
| 6 | 21,634.9 | 9,266.8 | 6,619.1 | 601.7 | 4,813.9 | 1,058.1 | 19,925.0 | 119,898.0 | 122,666.0 | 46,892.3 | 75,773.7 |
| 7 | 21,869.2 | 9,147.4 | 6,464.2 | 609.8 | 6,098.3 | 1,538.6 | 19,383.0 | 122,666.0 | 126,690.9 | 48,430.9 | 78,260.0 |
| 8 | 22,327.7 | 9,223.6 | 6,356.8 | 623.2 | 7,478.6 | 2,001.2 | 19,093.9 | 126,690.9 | 131,925.9 | 50,432.1 | 81,493.8 |
| 9 | 22,974.3 | 9,371.9 | 6,419.1 | 641.9 | 8,730.0 | 2,453.9 | 19,009.1 | 131,925.9 | 138,345.0 | 52,886.0 | 85,459.0 |
| 10 | 23,623.7 | 9,520.9 | 6,611.7 | 661.2 | 9,688.2 | 2,844.2 | 19,027.7 | 138,345.0 | 145,785.2 | 55,730.2 | 90,055.0 |

Terminal year: revenue $135,870.5; EBIT margin 24.0%; D&A $9,782.7; capex $6,793.5; WC investment $679.4; other reinvestment $9,954.6; net investment $7,644.8; net borrowing $2,922.4; owner cash $19,492.0.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 | $130,951.2 |
| PV terminal value | 114,865.4 |
| Excess assets | 9,377.0 |
| Legacy claims | (9,900.0) |
| Equity value | $245,293.6 |
| Per share | **$100.27** |
| `r − 100 bp` | $115.95 |
| `r + 100 bp` | $88.54 |
| Period-5 ratios held thereafter | $113.36 |
| Net borrowing set to zero | $92.34 |

## O5 — Capital retreat

Weak commercialization, pricing pressure and poor returns cause broad contraction and lower investment. Revenue declines through period 5, margins bottom at 15%, and lenders still provide only the common evidence-supported financing share. The representative value is **$54.97**, or **$53.17 with no net borrowing**.

### Segment and income schedule

| P / end date | IM | Retained MT | Ortho | Revenue | EBIT % / EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 65,609.8 | 25,764.6 | 9,602.7 | 100,977.2 | 20.0% / 20,195.4 | 1,875.3 | 18,320.1 | 3,664.0 | 14,656.1 |
| 2 / 2028-11-14 | 64,953.7 | 25,249.3 | 9,410.7 | 99,613.7 | 18.0% / 17,930.5 | 1,960.7 | 15,969.8 | 3,194.0 | 12,775.8 |
| 3 / 2029-11-14 | 63,654.7 | 24,744.3 | 9,316.6 | 97,715.6 | 16.0% / 15,634.5 | 1,988.7 | 13,645.8 | 2,729.2 | 10,916.6 |
| 4 / 2030-11-14 | 62,381.6 | 24,496.9 | 9,316.6 | 96,195.0 | 15.0% / 14,429.3 | 2,005.6 | 12,423.6 | 2,484.7 | 9,938.9 |
| 5 / 2031-11-14 | 61,757.7 | 24,496.9 | 9,409.7 | 95,664.4 | 15.0% / 14,349.7 | 1,993.3 | 12,356.4 | 2,471.3 | 9,885.1 |
| 6 / 2032-11-14 | 61,757.7 | 24,741.8 | 9,550.9 | 96,050.5 | 15.5% / 14,887.8 | 1,995.8 | 12,892.0 | 2,578.4 | 10,313.6 |
| 7 / 2033-11-14 | 62,375.3 | 24,989.3 | 9,741.9 | 97,106.5 | 16.0% / 15,537.0 | 2,021.6 | 13,515.5 | 2,703.1 | 10,812.4 |
| 8 / 2034-11-14 | 63,311.0 | 25,489.0 | 9,936.8 | 98,736.7 | 16.5% / 16,291.6 | 2,033.2 | 14,258.4 | 2,851.7 | 11,406.7 |
| 9 / 2035-11-14 | 64,577.2 | 25,998.8 | 10,185.2 | 100,761.2 | 17.0% / 17,129.4 | 2,066.5 | 15,062.9 | 3,012.6 | 12,050.3 |
| 10 / 2036-11-14 | 66,191.6 | 26,648.8 | 10,439.8 | 103,280.2 | 17.0% / 17,557.6 | 2,114.6 | 15,443.0 | 3,088.6 | 12,354.4 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner CF | Opening IC | Ending IC | Ending debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,656.1 | 8,078.2 | 4,544.0 | 202.0 | 504.9 | (1,080.8) | 16,402.6 | 116,803.0 | 113,975.6 | 43,570.2 | 70,405.5 |
| 2 | 12,775.8 | 7,769.9 | 3,984.5 | 0.0 | 498.1 | (1,256.6) | 14,806.5 | 113,975.6 | 110,688.4 | 42,313.5 | 68,374.9 |
| 3 | 10,916.6 | 7,328.7 | 3,420.0 | (195.4) | 488.6 | (1,382.1) | 13,150.0 | 110,688.4 | 107,072.9 | 40,931.4 | 66,141.5 |
| 4 | 9,938.9 | 6,926.0 | 3,366.8 | (192.4) | 962.0 | (1,066.4) | 11,662.1 | 107,072.9 | 104,283.3 | 39,865.0 | 64,418.3 |
| 5 | 9,885.1 | 6,696.5 | 3,348.3 | 0.0 | 1,435.0 | (731.4) | 11,067.0 | 104,283.3 | 102,370.0 | 39,133.6 | 63,236.4 |
| 6 | 10,313.6 | 6,531.4 | 3,457.8 | 0.0 | 2,401.3 | (257.0) | 10,728.9 | 102,370.0 | 101,697.6 | 38,876.6 | 62,821.0 |
| 7 | 10,812.4 | 6,506.1 | 3,690.0 | 0.0 | 3,398.7 | 222.7 | 10,452.5 | 101,697.6 | 102,280.3 | 39,099.3 | 63,181.0 |
| 8 | 11,406.7 | 6,516.6 | 3,949.5 | 0.0 | 4,245.7 | 641.7 | 10,369.9 | 102,280.3 | 103,958.8 | 39,741.0 | 64,217.8 |
| 9 | 12,050.3 | 6,549.5 | 4,030.4 | 0.0 | 4,937.3 | 924.4 | 10,556.5 | 103,958.8 | 106,377.0 | 40,665.4 | 65,711.6 |
| 10 | 12,354.4 | 6,713.2 | 4,131.2 | 0.0 | 5,520.5 | 1,123.3 | 10,539.2 | 106,377.0 | 109,315.6 | 41,788.7 | 67,526.8 |

Terminal year: revenue $105,345.8; EBIT margin 17.0%; D&A $6,847.5; capex $4,213.8; WC investment zero; other reinvestment $5,630.9; net investment $2,997.3; net borrowing $1,145.8; owner cash $10,737.1.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 | $77,997.0 |
| PV terminal value | 56,996.2 |
| Excess assets | 9,377.0 |
| Legacy claims | (9,900.0) |
| Equity value | $134,470.2 |
| Per share | **$54.97** |
| `r − 100 bp` | $62.40 |
| `r + 100 bp` | $49.24 |
| Period-5 ratios held thereafter | $59.71 |
| Net borrowing set to zero | $53.17 |

## Terminal-return discipline

The terminal net-investment ratio is calculated against terminal NOPAT. Other reinvestment is the balancing reinvestment required to prevent the model from assigning protected excess returns after period 10.

| ID | Terminal growth | Terminal revenue | EBIT margin | Net investment | Reinvestment rate | `g / rate` implied RONIC | Balance-sheet incremental RONIC | Hurdle |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.00% | 189,385.7 | 29.5% | 14,376.3 | 31.38% | 9.56% | 9.28% | 9.56% |
| O2 | 3.00% | 150,502.7 | 27.5% | 10,650.1 | 31.38% | 9.56% | 9.28% | 9.56% |
| O3 | 2.50% | 116,775.7 | 22.0% | 5,441.8 | 26.15% | 9.56% | 9.33% | 9.56% |
| O4 | 2.75% | 135,870.5 | 24.0% | 7,644.8 | 28.77% | 9.56% | 9.30% | 9.56% |
| O5 | 2.00% | 105,345.8 | 17.0% | 2,997.3 | 20.92% | 9.56% | 9.37% | 9.56% |

No terminal return exceeds `r`, so no structural moat is invoked beyond period 10. Holding period-5 operating and reinvestment ratios indefinitely would raise values to $192.54, $147.82, $94.35, $113.36 and $59.71 respectively. Those sensitivities demonstrate how much value would otherwise depend on unprotected high returns and insufficient reinvestment.

The continuing need for external innovation is the main reason terminal owner cash does not simply equal net income plus the historical excess of D&A over capex.

## Limitations and unresolved model questions

- J&J had not issued numerical 2027 guidance by the valuation date. Period 1 therefore combines a guided Q4 component with judgment-based 2027 segment paths.
- The DePuy Synthes structure, capital allocation, standalone debt and dis-synergies were not final. The model values the distributed shareholder interest together with remaining J&J; a sale for cash would require replacing that schedule with proceeds and taxes.
- The $9 billion talc reserve is a sourced present value, but mesothelioma, Canadian and securities matters can still produce costs outside the reserve.
- “Other reinvestment” is necessarily normalized because acquisitions and licence payments are lumpy. The model includes them rather than assuming the acquired growth is free.
- Operating invested capital is a transparent book proxy. Purchase-accounting write-ups and future impairment charges can move reported invested capital without changing cash economics.
- Period-1 daily allocation assumes no material seasonality within the 14-week fourth quarter.
- Share count is held constant; SBC remains an expense in net income, and no buyback accretion is credited.
- Acquisitions and dividends are not separately forecast. Owners fund any shortfall at `r`, without assumed share issuance.
- The value remains materially rate-sensitive and terminal-value-dependent, as shown above.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — First forward DCF value established | O1 | 24% → 24% | N/A → $164.49 |
| M2 — First forward DCF value established | O2 | 46% → 46% | N/A → $126.90 |
| M3 — First forward DCF value established | O3 | 18% → 18% | N/A → $82.79 |
| M4 — First forward DCF value established | O4 | 9% → 9% | N/A → $100.27 |
| M5 — First forward DCF value established | O5 | 3% → 3% | N/A → $54.97 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Launch flywheel | 24% | $164.49 |
| O2 | Orderly handoff | 46% | $126.90 |
| O3 | Patent squeeze | 18% | $82.79 |
| O4 | Device stall | 9% | $100.27 |
| O5 | Capital retreat | 3% | $54.97 |
| — | **Probability-weighted scenario value** | **100%** | **$123.43** |