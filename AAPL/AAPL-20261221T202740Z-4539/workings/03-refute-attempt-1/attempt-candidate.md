# AAPL refutation

**The corrected probability-weighted fair value is $139.44 per diluted common share as of December 21, 2026.** The independent rebuild reproduced all seven original values. The corrections add the expected Siri settlement payment, align license amortization with Apple’s fiscal calendar, and reconcile the weighted value to the published cents. The operating evidence supports keeping the seven outcome probabilities.

The largest vulnerability is financing. The required book-capital formula gives a **99.806669%** debt share on incremental investment. With refinancing and zero net new borrowing, the corrected weighted value is **$121.32**. Carrying the modeled debt path forward and recalculating interest through the terminal years lowers value by **$6.71 per share** as a separate diagnostic. Apple’s November issuance establishes access to debt at the observed scale. It gives limited evidence for the much larger borrowing implied by the perpetuity. [Apple, November note prospectus, cover and note terms](https://d18rn0p25nwr6d.cloudfront.net/CIK-0000320193/6ef74ed5-ee78-461a-9618-c82a1e50009b.html) · [Apple CFO, November earnings call, capital structure Q&A](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/)

## Independent challenge

I recorded the ten-year failure stories before searching and froze the initial findings before reading outside valuations. The rebuild used the raw unit, price, take-rate, expense and financing inputs from the model. It rebuilt cash flow from those drivers and re-keyed reported balances. The original schedules were used only for the subsequent reconciliation. The rebuilt operating balance sheets reconcile in every period. Sources were retrieved December 21, 2026. Operating figures below are USD billions unless specified. [Pre-mortem](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-premortem.md) · [Initial findings](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-own-findings.md) · [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-rebuild.ps1)

- **Timing and near-term economics.** The November CFO guide implies about $50.38bn in operating income at the holiday midpoint, using $156.0bn of sales, 45.5% gross margin and $20.6bn in operating expenses. The latest reported quarter had $114.477bn of sales, $35.631bn of operating income and 47.9% gross margin, including approximately one point from tariff refunds. The forecast holiday sales and Services growth are 8.52% and 8.45%, inside the guided ranges. The full first period has lower demand after the holiday and a 30.04% operating margin versus about 32.4% in FY2026 after identifiable refund effects. Period 5 and 10 revenue differs by at most 2.64% from the research sizes. [Apple, November 2 earnings call, CFO outlook](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) · [Apple, FY2026 Q4 results, release and financial statements](https://www.apple.com/newsroom/2026/11/apple-reports-fourth-quarter-results/) · [IDC, December device forecast, volume and pricing](https://www.idc.com/resource-center/blog/smartphones-and-pcs-forecast-to-drop-by-double-digits-in-2027/)

- **Moats and returns.** Apple Watch’s iPhone requirement provides a concrete switching cost for M1. M2’s billing control and M3’s discovery position depend on remedy implementation and customer behavior. M4’s U.S. Formula 1 rights run through 2030 on current terms. After-tax EBIT divided by average funded debt plus book equity, with cash left in the denominator, was a derived 66.55% in FY2025 and 71.97% in FY2026. These are returns on an existing business whose book capital reflects years of expensed R&D and repurchases. The modeled incremental returns of 13% in A, 15% in B, 12% in C and D, and 11.5% in G are judgments below that history. Damodaran’s lease- and R&D-adjusted telecom services and system software returns were 12.04% and 29.32%, useful bounds for recurring attachment and platform economics. E uses `R = r = 9.60%` and still earns a 26.94% period-10 operating margin. [Apple, Watch compatibility table](https://support.apple.com/en-gb/118490) · [European Commission, DMA annual report, Apple proceedings](https://digital-markets-act.ec.europa.eu/document/download/2f31180c-b9da-49d4-ae36-3a4109cc59a5_en?filename=CELEX_52026DC0247) · [Apple, Formula 1 rights announcement, agreement term](https://www.apple.com/newsroom/2025/10/apple-is-the-exclusive-new-broadcast-partner-for-formula-1-in-the-us/) · [Apple, FY2025 Form 10-K, balance sheets and tax reconciliation](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm) · [Apple, FY2026 Form 10-K, financial statements and Note 8](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) · [Damodaran, U.S. Return on Capital by Sector, adjusted after-tax column](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

- **Outcome boundaries.** B and E turn on who owns the user interface and captures the resulting spending. C turns on enforceable changes to payment and distribution. D turns on Chinese adoption of local platforms while production continues. G turns on loss of qualified supply while Apple remains solvent. F requires creditor control after management uses available liquidity, cuts discretionary outlays and seeks financing. Faster or slower memory relief changes the cycle inside these paths. The new product, court and supplier evidence supports these mechanisms, with limited evidence on their eventual scale. I found no subsequent filing or ruling in the material reviewed that settled an outcome. [Apple, SEC filings](https://investor.apple.com/sec-filings/default.aspx) · [U.S. Supreme Court, Apple v. Epic, docket 25-1311](https://www.supremecourt.gov/docket/docketfiles/html/public/25-1311.html)

## Outside views

The comparison uses this run’s ten annual, year-end owner cash flows, **14.592305bn** fixed diluted shares and **9.60%** equity discount rate. The Treasury input is the December 18 nominal 10-year par observation of 4.98%, the latest numeric observation I could verify for the cutoff from an extract of the Treasury series. Treasury’s December page did not expose a populated December 21 row. The other input is Damodaran’s December 1 trailing-12-month adjusted-payout premium of 4.62%. [U.S. Treasury, December nominal par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202612&type=daily_treasury_yield_curve) · [December 18 curve extract, 10-year column](https://fedgazette.com/treasury-yield-curve/) · [Damodaran, December 1 implied premium, adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

| View | Date, value and basis | What survives the primary-source check |
|---|---|---|
| A.L. Capital Advisory | December 7. **$215.33** pure base DCF and **$314.35** blended base. Five years of forward EPS at a 10.91% cost of equity and 3% terminal growth. No separate share schedule is disclosed. Analyst price targets get 75% of the blended value. | The pure model applies 14% sector-level near-term earnings growth and discounts earnings directly. Apple’s cash-flow statement and license disclosures establish real reinvestment and working-capital costs. The method explains part of the premium to this run without establishing a stronger operating path. [A.L. Capital Advisory, DCF assumptions and blend](https://alcapitaladvisory.com/research/equities/aapl.html) · [Apple, FY2026 Form 10-K, cash flows and Note 6](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) |
| QualiStocks | December 11 recalculation. **$111** bear and **$138** weighted. Ten years of FCF after SBC, 9% WACC, 3% terminal growth and 14.63bn shares. | The flat 20% haircut on after-tax EBIT makes reinvestment particularly important. Its $43.8bn FY2026 net-debt input differs from filed cash and securities of $136.935bn less funded borrowings of $80.111bn, or $56.824bn of net cash before finance leases. The isolated bridge difference is **$6.88 per outside share**. The site supplies no reconciliation for the difference. [QualiStocks, Method v2](https://www.qualistocks.com/en/stocks/apple/) · [Apple, FY2026 Form 10-K, balance sheet](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) |
| TON618 Capital | November 2 valuation basis. **$113.18** bear and **$171.34** weighted. After-SBC FCFE through FY2033, mid-year timing, 14.592bn shares and cost of equity falling from 9.70% to 9.40%. | The call supports the memory and inference pressure behind the bear case. Apple reports $89.7bn of manufacturing purchase obligations but gives no complete memory split. TON618’s terminal returns on new capital of 146%–187% follow from its reinvestment assumptions. They exceed the broad historical return check above. [TON618, valuation table and method](https://ton618capital.com/ton618-research/aapl-q3-update/) · [Apple, FY2026 Form 10-K, Item 7 purchase obligations](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) |
| Filing Notes | December 17. **$220.68** base and **$212.98** weighted. Ten years of unlevered cash flow after SBC at 8.9887% WACC. The model uses a 13.4745bn midpoint divisor after assuming continuing buybacks. | Apple’s filing establishes historic repurchases. In this run, the cash available for those repurchases already belongs to the starting shares, so allowing that same cash to reduce the divisor would count it twice. The separate home-robotics case has a genuine new cause. Apple’s released HomeView is a smart display, and the public evidence does not establish an Apple humanoid launch or the assumed economics. [Filing Notes, states, assumptions and revisions](https://filingnotes.com/aapl) · [Apple, FY2026 Form 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) · [Apple, HomeView launch, product and pricing](https://www.apple.com/newsroom/2026/10/meet-apple-homeview-a-new-way-to-enjoy-entertainment-and-manage-the-home/) |
| Michael Burry | November 30 investor letter. The public excerpt leaves the AAPL cash basis, horizon and share count unavailable. Secondary coverage reports a 15% investment hurdle. | Apple’s statements support treating SBC as a cost and buybacks as distributions. The accessible material provides insufficient evidence for a distinct operating cause or a comparable intrinsic value. [Cassandra Unchained, public excerpt](https://michaeljburry.substack.com/p/big-safe-stocks-ranking-the-stock) · [Benzinga, November 30 coverage](https://www.benzinga.com/trading-ideas/movers/26/11/63728274/michael-burry-shorts-apple-costco-jpmorgan) |

## Applied corrections and schedules

**F2.** The settlement caps Apple’s payment at $250m and calls for an initial transfer of $5.444056m after preliminary approval. The modeled payment is the remaining **$244.555944m gross** in period 1, with any later attorney-fee advance coming from the same cap. This timing is a judgment based on the February 24, 2027 hearing. Final approval, appeals and any Apple tax benefit remain uncertain. I charged the amount once to owner cash flow, with zero associated borrowing or modeled tax benefit. I also reduced the year-3 recovery cash in F. Revised recoverable assets of $157.20bn against $193.57bn of priority claims yield an unfloored **−$1.89** per share and **$0.00** for common. [N.D. Cal., *Landsheft v. Apple*, Dkt. 78-1, §B.2(a)–(d)](https://9to5mac.com/wp-content/uploads/sites/6/2026/05/78-1.pdf#page=8) · [Court-approved settlement administrator, approval and hearing dates](https://smartphoneaisettlement.com/)

**F11.** FY2028 is 53 weeks because it closes September 30, 2028, after the September 25, 2027 close. Apple places the extra week in its first fiscal quarter. I converted the original $156.8bn 13-week sales rate to a 14-week equivalent of $168.862bn and used the actual 87 of 98 days. This preserves period-1 sales. I then allocated Apple’s filed legacy amortization by the actual fiscal-year overlap. Recurring book income is unchanged in period 1, while depreciation, net investment, borrowing and subsequent interest move. [Apple, FY2026 Form 10-K, Notes 1 and 6](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)

The shared period-1 bridge is **$464.079bn sales → $139.406bn operating income → $111.260bn normalized net income**. Net investment is $3.978bn, from $12.776bn capex less $16.107bn D&A, plus $2.782bn working-capital investment and $4.527bn other net reinvestment. Borrowing adds $3.971bn. The legal payment brings owner cash to $111.008bn. Operating capital is $76.721bn, funded by $91.539bn of debt and −$14.817bn of operating book equity. [Revised annual schedules and balance sheets](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-corrected-schedules.csv)

| Period | A owner cash | B | C | D | E | G |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 111.008 | 111.008 | 111.008 | 111.008 | 111.008 | 111.008 |
| 2 | 117.262 | 120.586 | 111.021 | 100.950 | 100.863 | 70.736 |
| 3 | 126.255 | 133.909 | 115.396 | 106.780 | 100.459 | 78.031 |
| 4 | 135.856 | 148.776 | 120.314 | 113.079 | 100.372 | 86.794 |
| 5 | 146.112 | 165.209 | 125.777 | 119.692 | 100.538 | 96.505 |
| 6 | 152.499 | 177.502 | 130.353 | 124.773 | 100.184 | 103.605 |
| 7 | 159.204 | 190.810 | 135.123 | 130.087 | 99.974 | 111.107 |
| 8 | 166.229 | 205.174 | 140.104 | 135.673 | 99.895 | 119.089 |
| 9 | 172.091 | 221.229 | 144.621 | 141.099 | 101.665 | 125.725 |
| 10 | 178.139 | 231.794 | 149.285 | 146.714 | 103.458 | 132.705 |

Add $134.206507bn of modeled excess assets to the two present values in each going concern, then divide by fixed diluted shares. The December cash bridge and diluted count remain estimates, since Apple’s latest filed balance sheet is from September and the basic share observation used is October 23. [Apple, FY2026 Form 10-K, cover, balance sheet and Note 3](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) · [Revised valuation calculations](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-corrected-values.csv)

| ID | P5 sales | P10 sales | P10 closing debt | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|
| A | 561.695 | 681.899 | 120.033 | 879.625 | 1,110.930 |
| B | 664.246 | 889.909 | 189.799 | 1,001.991 | 1,571.232 |
| C | 530.525 | 628.453 | 112.543 | 780.974 | 894.847 |
| D | 494.736 | 597.264 | 118.500 | 746.614 | 879.484 |
| E | 473.898 | 495.422 | 96.906 | 639.022 | 555.181 |
| G | 472.215 | 574.594 | 128.101 | 624.237 | 765.992 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding ID |
|---|---|---|---|
| Siri becomes the default for everyday tasks. Paid usage and hardware renewal reinforce each other. | AI contributes little to recurring revenue or upgrade frequency. | Select iCloud+ plans already offer expanded server-side access. The launch remains uneven by device and region. [Apple, 27.3 release, availability](https://www.apple.com/newsroom/2026/12/apple-expands-siri-ai-to-be-even-more-helpful-with-27-3-software-updates/) | B and F15 |
| Entry-priced Macs recruit users who later buy more Apple services. | Mac share gains require premium pricing. | U.S. Mac shipments rose 8.9%, all from below $700, while the higher-priced cohort fell 19.9%. Omdia gives no paid-retention measure. [Omdia, Q3 U.S. PC tracker, Apple section](https://omdia.tech.informa.com/pr/2026/dec/us-pc-shipments-forecast-to-fall-below-60-million-units-in-2027-following-a-13point6percent-decline-in-3q26) | F5, a condition within A and B |
| A new household device creates an upgrade market separate from phones. | Hardware growth stays centered on existing device categories. | HomeView is shipping as a display. Tesla discloses its own distinct effort to commercialize humanoid robots. [Apple, HomeView launch, product specifications](https://www.apple.com/newsroom/2026/10/meet-apple-homeview-a-new-way-to-enjoy-entertainment-and-manage-the-home/) · [Tesla, Q3 2026 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | F16 for robotics. Existing device mix sits in A and B. |
| Independent agents take transactions and customer attention away from native surfaces. | Native discovery and switching friction protect Apple’s economics. | Gemini’s agent is rolling out across operating systems, including iOS, while Google separately supplies Apple’s assistant. [Google, Gemini agent rollout](https://blog.google/innovation-and-ai/products/gemini-app/new-gemini-agent/) · [Google and Apple, joint statement](https://blog.google/company-news/inside-google/company-announcements/joint-statement-google-apple/) | E |
| Remedies reroute purchases before customer loyalty weakens. | Apple retains enough control of payment routing and default placement. | The Australian orders require local alternatives. The U.S. Google judgment separately restricts covered default arrangements. [Federal Court of Australia, FCA 1552, orders and ¶316](https://www.judgments.fedcourt.gov.au/judgments/Judgments/fca/single/2026/2026fca1552) · [U.S. DOJ, Google final judgment, §III.M](https://www.justice.gov/atr/media/1421546/dl?inline=) | C and F4 |
| A Chinese platform gains scale while Apple’s global factories continue operating. | Chinese users stay in Apple’s ecosystem after the replacement cycle. | Huawei reports over 103m devices across recent HarmonyOS versions, including phones, tablets and PCs. [Huawei, December 2 HarmonyOS milestone, device count](https://www.huawei.com/en/news/2026/12/harmonyos-collective-achievement-award) | D |
| Expensive memory delays upgrades, squeezes margins and ties up inventory. | The replacement and component cycle clears on the forecast timetable. | Apple guided to holiday memory pressure. Its new Micron agreement concerns modem memory with production expected from 2028. [Apple CFO, November call, outlook](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) · [Apple and Micron, December 16, scope and start date](https://www.apple.com/newsroom/2026/12/micron-and-apple-expand-partnership-with-american-made-memory/) | The cycle is in every continuing case. Greater severity belongs within those paths. |
| A loss of qualified capacity disrupts successive launches and may exhaust liquidity. | Apple can substitute supply quickly and fund the recovery. | Apple identifies single-source dependencies. TSMC’s overseas expansion gives a recovery route with a multi-year timetable. [Apple, FY2026 Form 10-K, Item 1A and Note 9](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) · [TSMC, Q3 2026 call, geographic expansion](https://investor.tsmc.com/english/encrypt/files/encrypt_file/reports/2026-10/eba4fac72873bf546b669bd2b5d973df5c93215d/TSMC%203Q26%20Transcript.pdf) | G for solvent recovery. F for creditor control. |
| Financing grows more slowly than investment, or higher interest absorbs the benefit. | Apple can sustain terminal borrowing on the modeled terms. | The prospectus prices current financing. Management assesses cash and debt separately. [Apple, November note prospectus, cover](https://d18rn0p25nwr6d.cloudfront.net/CIK-0000320193/6ef74ed5-ee78-461a-9618-c82a1e50009b.html) · [Apple CFO, November call, capital structure Q&A](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) | F3, sensitivity across the continuing cases |
| Unfulfilled product promises create legal costs and weaken trust. | Delays cause little lasting damage. | The Siri settlement supplies an identifiable payment. Two Watch features remain in beta, with no measured enduring retention effect. [*Landsheft* agreement, §B.2](https://9to5mac.com/wp-content/uploads/sites/6/2026/05/78-1.pdf#page=8) · [Apple, 27.3 release, Watch availability](https://www.apple.com/newsroom/2026/12/apple-expands-siri-ai-to-be-even-more-helpful-with-27-3-software-updates/) | F2 and F15 |

## Findings

Dollar effects are incremental to the preceding published stage. F11 affects the underlying weighted result by less than one cent.

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The original printed values reweight to 139.4570. The published $139.45 used unrounded values. [PowerShell reconciliation](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-tables.ps1) | Confirmed | +$0.01 |
| F2 | Assumption | The forecast omitted the remaining Siri settlement cash payment. [N.D. Cal., Dkt. 78-1, §B.2](https://9to5mac.com/wp-content/uploads/sites/6/2026/05/78-1.pdf#page=8) | Confirmed | −$0.02 |
| F3 | Assumption | Terminal financing and immediate constant-growth interest lack evidence at the implied scale. The prescribed valuation formula governs the base. [Apple, November prospectus, note terms](https://d18rn0p25nwr6d.cloudfront.net/CIK-0000320193/6ef74ed5-ee78-461a-9618-c82a1e50009b.html) | Partly confirmed | — |
| F4 | Assumption | The October 22 Australian distribution and payment remedies were omitted from C’s legal record. The court declined the proposed global relief. [Federal Court of Australia, FCA 1552, orders and ¶316](https://www.judgments.fedcourt.gov.au/judgments/Judgments/fca/single/2026/2026fca1552) | Confirmed | — |
| F5 | Assumption | U.S. Mac share gains coincided with weaker price mix. Global persistence and subsequent paid attachment remain unverified. [Omdia, Apple section](https://omdia.tech.informa.com/pr/2026/dec/us-pc-shipments-forecast-to-fall-below-60-million-units-in-2027-following-a-13point6percent-decline-in-3q26) | Partly confirmed | — |
| F6 | Assumption | Google’s new agent supports E’s existing cause. Durable displacement remains unmeasured. [Google, Gemini rollout](https://blog.google/innovation-and-ai/products/gemini-app/new-gemini-agent/) | Rejected | — |
| F7 | Assumption | The available December 21 Treasury page gives insufficient grounds to replace the verified December 18 series value. [Treasury, December daily nominal curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202612&type=daily_treasury_yield_curve) | Rejected | — |
| F8 | Assumption | The holiday bridge fits guidance, and no period-5 or period-10 variance triggers a size change. [Apple, November call, CFO outlook](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/) · [Rebuild](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-rebuild.ps1) | Rejected | — |
| F9 | Assumption | Physical compatibility survives, while platform and discovery protections have narrower reach. Return premiums remain judgments. [Apple, Watch compatibility](https://support.apple.com/en-gb/118490) · [European Commission, DMA annual report](https://digital-markets-act.ec.europa.eu/document/download/2f31180c-b9da-49d4-ae36-3a4109cc59a5_en?filename=CELEX_52026DC0247) | Partly confirmed | — |
| F10 | Assumption | The sourced $149bn App Store ecosystem digital-sales estimate includes transactions completed elsewhere. Apple’s directly chargeable global base remains unverified. [Analysis Group, 2025 App Store ecosystem report, Table 1 and definitions](https://www.apple.com/newsroom/pdfs/Apples_Global_App_Store_Ecosystem_and_Its_Growth_2025.pdf#page=3) | Partly confirmed | — |
| F11 | Calculation error | The FY2028 holiday quarter has 14 weeks. Filed legacy rights amortization needed actual fiscal-day overlap. [Apple, FY2026 Form 10-K, Notes 1 and 6](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Confirmed | −$0.0009 before rounding |
| F12 | Outside discrepancy | A.L. Capital Advisory discloses its earnings model and target blend. Neither establishes funded cash flow for the proposed higher value. [Original DCF and blend methodology](https://alcapitaladvisory.com/research/equities/aapl.html) | Rejected | — |
| F13 | Outside discrepancy | QualiStocks’ disclosed net-debt input conflicts with the filed comparable balance-sheet amounts. [Original Method v2](https://www.qualistocks.com/en/stocks/apple/) · [Apple, FY2026 Form 10-K, balance sheet](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Confirmed in outside model | — |
| F14 | Outside discrepancy | TON618’s explicit FCFE case identifies genuine memory pressure. Its marginal returns depend on its own capital assumptions. [Original valuation and methodology](https://ton618capital.com/ton618-research/aapl-q3-update/) | Partly confirmed | — |
| F15 | Assumption | Apple’s December release expands Siri functionality and paid access but leaves selected Watch features in beta. Incremental conversion is unreported. [Apple, 27.3 release, availability](https://www.apple.com/newsroom/2026/12/apple-expands-siri-ai-to-be-even-more-helpful-with-27-3-software-updates/) | Confirmed disclosure update | — |
| F16 | Outside discrepancy | Filing Notes discloses a distinct robot scenario and a shrinking divisor. Apple’s published product facts support neither the robot unit economics nor a funded future share schedule. [Original states and revisions](https://filingnotes.com/aapl) · [Apple, HomeView launch](https://www.apple.com/newsroom/2026/10/meet-apple-homeview-a-new-way-to-enjoy-entertainment-and-manage-the-home/) | Rejected | — |
| F17 | Outside discrepancy | Burry’s first-person short case is paywalled beyond the public excerpt. The secondary accounts provide limited information about operating cash flows. [Cassandra Unchained, November 30 excerpt](https://michaeljburry.substack.com/p/big-safe-stocks-ranking-the-stock) | Rejected | — |
| F18 | Assumption | FY2029 brings a new internal-use software capitalization standard. Adoption effects are unquantified, and the underlying cash spending is already charged in the model. [Apple, FY2026 Form 10-K, Item 7, Recent Accounting Pronouncements](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm) | Confirmed disclosure update | — |

## Workings

These are the published model values and the independent reproduction before corrections.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | 145.63 | 145.63 |
| B | 185.56 | 185.56 |
| C | 124.06 | 124.06 |
| D | 120.65 | 120.65 |
| E | 91.05 | 91.05 |
| F | 0.00 | 0.00 |
| G | 104.49 | 104.49 |

## Consensus

P1 ends December 21, 2027 and P2 ends December 21, 2028. I rebased the vendor’s fiscal figures by subtracting 86/91 of the FY2027 holiday quarter and adding 87/98 of FY2028’s for P1. For P2, I subtracted 87/98 of FY2028’s and added 82/91 of FY2029’s. The vendor did not publish FY2029 holiday estimates, so I extended FY2028’s holiday daily rate by the corresponding change in annual daily sales and income. This gives a proxy of $173.45bn revenue and $48.34bn income for that holiday quarter. EPS uses the run’s fixed diluted denominator. The unconditional weighted model assigns zero operating earnings and sales to the creditor-recovery case for this comparison because it has no operating forecast. [MarketScreener, Apple annual and quarterly Net Sales and Net Income tables](https://www.marketscreener.com/quote/stock/APPLE-INC-4849/finances/) · [Apple, FY2026 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Consensus, rebased | 533.88 | 137.94 | 9.45 |
| P1 | Weighted model | 459.44 | 110.15 | 7.55 |
| P1 | A, Replacement Normalizes | 464.08 | 111.26 | 7.62 |
| P2 | Consensus, rebased | 574.44 | 152.14 | 10.43 |
| P2 | Weighted model | 469.55 | 110.39 | 7.57 |
| P2 | A, Replacement Normalizes | 479.35 | 117.26 | 8.04 |

The first holiday sales estimates are close. Most of the gap comes from the model’s weaker demand after the holiday and slower recovery, compounded by memory and inference costs. Consensus embeds stronger fiscal-year growth and higher earnings conversion. Its income series also differs from the model’s normalized income, which excludes excess-cash income. The comparison is a diagnostic of those differences.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | 170.78 | 127.09 | 126.99 | 145.61 |
| B | 222.55 | 159.05 | 157.82 | 185.54 |
| C | 143.96 | 109.20 | 109.12 | 124.04 |
| D | 140.16 | 106.11 | 105.76 | 120.63 |
| E | 102.95 | 81.87 | 82.54 | 99.32 |
| F | 0.00 | 0.00 | 0.00 | 0.00 |
| G | 121.01 | 92.06 | 91.70 | 109.72 |

**Weighted fair value: $139.44 per share.** The final printed probabilities sum to **1.00** and give **$139.4372** before rounding. The schedules, change log and JSON reconcile. [PowerShell tables and reconciliation](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261221T202740Z-4539/workings/03-refute-tables.ps1)

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| F1 | Weighted | — | 139.45 → 139.46 |
| F2 | A | 0.40 → 0.40 | 145.63 → 145.61 |
| F2 | B | 0.20 → 0.20 | 185.56 → 185.54 |
| F2 | C | 0.15 → 0.15 | 124.06 → 124.04 |
| F2 | D | 0.10 → 0.10 | 120.65 → 120.63 |
| F2 | E | 0.09 → 0.09 | 91.05 → 91.04 |
| F2 | G | 0.05 → 0.05 | 104.49 → 104.47 |
| F11 | A, B, C, D, G | Unchanged for each | Down by less than a cent in each, with the displayed values unchanged |
| F11 | E | 0.09 → 0.09 | 91.04 → 91.03 |

## Outcome table

```json
[
  {"name": "Replacement Normalizes", "probability": 0.40, "fair_value": 145.61},
  {"name": "Integrated Assistant Adoption", "probability": 0.20, "fair_value": 185.54},
  {"name": "Platform Toll Reset", "probability": 0.15, "fair_value": 124.04},
  {"name": "China Ecosystem Split", "probability": 0.10, "fair_value": 120.63},
  {"name": "Independent Agents Prevail", "probability": 0.09, "fair_value": 91.03},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Supply Network Fracture", "probability": 0.05, "fair_value": 104.47}
]
```