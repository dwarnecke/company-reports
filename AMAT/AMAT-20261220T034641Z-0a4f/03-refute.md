# Applied Materials (AMAT) — Refute

**Corrected fair value is $257.01 per Nasdaq common share as of December 19, 2026, up $7.22 from the Model.** Most of the increase comes from a PowerShell calculation error that suppressed subscription conversions. The December Besi purchase and a better-supported services revenue mix account for the rest. The evidence supports retaining the eight outcomes and their probabilities.

The rebuild uses a 9.60% equity discount rate, 3.00% terminal growth, 792.127571 million estimated diluted shares, 33.224822% debt funding of net investment where available, and $10.387647 billion of corrected excess assets. The discount rate combines the December 18 Treasury 10-year par yield of 4.98% and Damodaran’s December 1 adjusted-payout implied U.S. premium of 4.62%. All external sources were retrieved December 20, 2026. Dollar schedules are in USD billions unless labeled per share. [U.S. Treasury, December 2026 daily par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202612&type=daily_treasury_yield_curve), [NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), [Applied Materials FY26 Form 10-K, cover and Notes 3 and 8](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm)

## Challenge

The premortem was written before the new source searches. The independent findings were recorded before opening outside valuations. The largest operating risks were a sustained rise or fall in equipment demand per paid workload, a change in Applied’s share of process steps, and a physical or regulatory interruption that spreads from order delays to collections and liquidity. [Premortem](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-prefiling-futures.md), [Independent findings](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-independent-findings.md)

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| Cheaper inference induces enough paid usage to sustain new fab capacity. | Hardware efficiency eventually slows aggregate equipment growth. | Alphabet reports rapidly rising API usage alongside cheaper inference and higher planned capex. Paid usage and workload economics over a full equipment cycle remain uncertain. [Alphabet Q3 2026 call, prepared remarks](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx) | **A.** The same demand mechanism at greater scale is an upside tail of A. |
| Integrated wiring and packaging become repeat production wins with more content per tool installation. | Rival qualifications and competitive bids constrain Applied’s share of new steps. | Besi reported 30 bonders in six jointly installed platforms at one leading logic customer. Subsequent orders broadened. Customer-level pricing and repeat-node exclusivity remain undisclosed. [Besi FY25 annual report, Hybrid Bonding](https://live.euronext.com/sites/default/files/esg_document_files/2026-03/062133_Annual_Report_2025_2026-03-16_15%3A55.pdf), [Besi Q3 2026 release, p. 1](https://live.euronext.com/sites/default/files/company_press_releases/attachments/2026/10/22/Connect_pr-q3-2026.pdf?VersionId=3qVOy6CwpOwplXIyb8n5WCpV#page=1) | **B.** |
| Countries build overlapping leading-edge supply chains, adding tools faster than wafer demand. | New fab locations mainly redistribute spending. | TSMC’s December 17 Texas announcement identifies a $22.6 billion 2-nanometer project and early equipment orders. The release gives total project capex and leaves Applied’s share undisclosed. [TSMC, Texas advanced fab announcement](https://pr.tsmc.com/english/news/3364) | **F6.** Conditions A and the F recovery. |
| Compute returns disappoint, customers defer projects, and weak acceptances tie up cash just as tool margins fall. | Booked projects protect shipment timing and cash conversion. | Alphabet discloses efficiency gains and infrastructure cash demands. Applied’s receivables consumed $3.793 billion of FY26 operating cash, and its backlog can change. Micron’s December outlook supports the near-term countercase. [Alphabet Q1 2026 call, TPU remarks](https://abc.xyz/investor/events/event-details/2026/2026-Q1-Earnings-Call-2026-nW8kCrBAKS/default.aspx), [Applied FY26 Form 10-K, cash flows and Note 6](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [Micron FY27 Q1 results, outlook](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Results-for-the-First-Quarter-of-Fiscal-2027/default.aspx) | **C** for lower equipment intensity and weak returns. **H** if the cash and funding cascade leads to creditor control. |
| Grid constraints delay data centers even while paid compute demand stays strong. | Power availability keeps pace with committed hardware deployments. | PJM asked for curtailment or backup generation and identified the need for new generation and transmission. Alphabet reports substantial gains in compute per unit of energy. [PJM, December 16 reliability update](https://insidelines.pjm.com/we-are-at-a-reliability-crossroads/), [Alphabet, Data Center Energy Strategy Call, efficiency Q&A](https://abc.xyz/investor/events/event-details/2026/Alphabets-AI-Responsibility--Data-Center-Energy-Strategy-Call-2026-99vbPErn-2/default.aspx) | **F4.** Distinct from C. The evidence establishes regional delay risk. It leaves a lasting global fab-order loss unquantified. |
| High-NA removes process steps, rival modules qualify, and some service contracts reopen to bids. | Process content grows and installed sockets retain incumbent economics. | ASML identifies selected logic and DRAM layers where a single exposure replaces multiple exposures and reports an Intel volume insertion. Lam documents competing process and support capabilities. [ASML April 15 call, p. 4](https://ourbrand.asml.com/asset/8e1f7393-33dd-4737-a436-cfe1b68cc577/2026_04_15-ASML-Transcript-investor-call-Q2-2026.pdf#page=4), [ASML July 15 High-NA release](https://investor.asml.com/news-releases/news-release-details/high-na-euv-reaches-new-readiness-milestone), [Lam FY26 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/707549/000070754926000037/lrcx-20260628.htm) | **E.** |
| Licensing and Chinese localization permanently narrow the installed business. | Applied retains access to enough mature-node systems and service demand. | Applied describes local competition and trade restrictions. The introduced MATCH Act targets exports. The House-passed Chip EQUIP text concerns covered U.S. funding and procurement, with waivers. [Applied FY26 Form 10-K, Item 1A and Note 14](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [GovInfo, H.R. 8170 §§2–5](https://www.govinfo.gov/content/pkg/BILLS-119hr8170ih/xhtml/BILLS-119hr8170ih.html), [Congressional Record, H.R. 6207 §2](https://www.govinfo.gov/content/pkg/CREC-2026-12-14/html/CREC-2026-12-14-pt1-PgH7070.htm) | **D.** |
| Taiwan interruption or a company-specific export denial cuts shipments and service, then commitments and weak collections drain liquidity. | Production, access and financing remain available together. | TSMC discloses geographic and facility risks. Applied discloses commitments. BIS can activate a three-year denial and revoke licenses under the order’s terms. [TSMC FY25 annual report, manufacturing footprint and risk factors](https://investor.tsmc.com/static/annualReports/2025/english/index.html), [Applied FY26 Form 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [BIS February 11 order, paragraphs 4–5 and settlement §2(c)](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf) | **F** for a surviving Taiwan disruption, **G** for a surviving denial, **H** if creditors take control. |

### What the rebuild established

**Cash and investments.** Applied disclosed paying approximately €1.2 billion in December to increase the Besi stake. At the December 18 ECB rate of $1.0704 per euro, the payment is $1.284480 billion. The Dutch register shows 7,303,206 shares before the transaction and 16,064,104 after it. The December 18 exchange close of €145.80 values the ending position at $2.507033 billion. I estimated the opening Besi component at $1.155326 billion using Besi’s October 23 repurchase VWAP of €147.79 and the same FX rate. The rest of the filed public-equity portfolio is carried at inferred book value. The resulting adjustment is **+$0.067227 billion**. The opening mark is a judgment and the December purchase consideration is approximate. A subsequent settlement true-up, block-sale proceeds and sale taxes are unverified. [Applied FY26 Form 10-K, Item 7 p. 35 and Note 3](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [AFM April 2025 holdings notice](https://www.afm.nl/en/sector/registers/meldingenregisters/substantiele-deelnemingen/details?id=173500), [AFM October 2026 holdings notice](https://www.afm.nl/en/sector/registers/meldingenregisters/substantiele-deelnemingen/details?id=202113), [Besi October 26 repurchase report](https://www.besi.com/investor-relations/press-releases/share-repurchases/details/share-repurchase-2026-34/), [Euronext, December 18 valuation close](https://live.euronext.com/nb/product/equities/NL0012866412-XAMS), [ECB, December 18 reference rates](https://www.ecb.europa.eu/stats/exchange/eurofxref/shared/pdf/2026/12/20261218.pdf)

**Calculation and subscription mix.** I reconstructed shipments, process content, prices, installed cohorts, operating costs, working capital, depreciation, taxes, debt and owner cash flow from the prior drivers. Reproducing the original numeric behavior matched every original value to the cent. In that implementation, `[math]::Max(0,16.666)` returned `17`. The same overload zeroed positive fractional subscription replacements and disruption SG&A inputs and rounded the taxable-income and tax-credit drivers. The rebuild preserves fractional values and recalculates the tax-credit schedule on sensitivity earnings. Applied separately disclosed that subscriptions were **66% of FY25 AGS revenue**, with roughly 70% targeted for CY30. I used 66% as the starting revenue-mix proxy and assigned the residual to transactions and software at 28% and 6%. Those residual shares and the associated chamber attachment calibration are judgments. The reported renewal and term data constrain the model without revealing chamber-level attachment or contract prices. [Applied Investor Breakfast, p. 72](https://ir.appliedmaterials.com/static-files/2e2e3831-97bb-439c-a469-14b855b6d4f0#page=72), [PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-rebuild.ps1)

**First period and cycle.** Period 1 retains the $11.10 billion midpoint for the 14-week FY27 Q1. It takes the final 43 of 98 days, then $11.40 billion, $12.52 billion and $13.48 billion for the three intervening quarters, followed by 49 of 91 days of modeled FY28 Q1 revenue of $14.02 billion. That gives $49.82 billion and a 34.02% operating margin, versus the last reported quarter’s $10.409 billion and 35.1% GAAP margin. The ramp relies on subsequent shipments and installations. Management identified cleanroom capacity as a constraint and reported more than 20 fab ramps or expansions under tracking for 2027. A and B then lose 14.0% and 11.6% of sales and 5.8 and 5.2 margin points from local peak to trough. C loses 28.2% of sales. D, E, F and G lose 20.8%, 16.1%, 38.1% and 43.4%, respectively, combining cyclical weakness with the outcome’s own shock. The corrected P5 and P10 revenues are within 13.5% of their research anchors. [Applied FY26 results, Fourth Quarter Results and Business Outlook](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied FY26 Q4 earnings deck, pp. 18 and 23](https://ir.appliedmaterials.com/static-files/bbcd46e8-4188-4b4b-918b-f572dcfb232d)

**Moats and terminal returns.** Qualified installed chambers support M1 through the cost of requalification, uptime and field support. Renewal evidence supports durability on qualified chambers while rival service networks and the absence of cohort-level win/loss data limit its scope. M2 remains tied to particular qualification cycles. Besi’s installations evidence customer use, and ASML’s High-NA evidence shows how a process transition can remove steps. These support the B and E mechanisms. Terminal value supplies 46%–54% of equity value across the going concerns. The 10.5% incremental return where M1 persists requires reinvesting 28.57% of terminal NOPAT. E uses 9.6% and reinvests 31.25%, while still earning a 27.77% terminal operating margin. Research’s FY24–26 book ROIC of 48.2%, 48.4% and 53.7% and the 28.40% lease- and R&D-adjusted sector return support room above 9.6%. They measure returns on existing capital and leave the exact incremental premium a judgment. [Applied FY26 Form 10-K, Notes 6 and 14](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [Applied Investor Breakfast, p. 72](https://ir.appliedmaterials.com/static-files/2e2e3831-97bb-439c-a469-14b855b6d4f0#page=72), [Lam FY26 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/707549/000070754926000037/lrcx-20260628.htm), [Damodaran, Semiconductor Equipment industry ROIC row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

**Probability and financing.** A is broad demand adoption and B requires repeat integrated-tool wins. C requires weaker equipment economics, D requires durable loss of Chinese access, and E requires qualified substitution outside China. F, G and H have distinct resolution events. The evidence leaves the current weights defensible. G’s partial recovery during the stressed years requires business outside the covered restrictions, approved relief or workarounds that comply with the order. The actual scope and timing of any activation would determine that recovery. The credit agreement tests adjusted EBITDA against defined net interest at 3×. Modeled trough EBIT to gross interest is about 7× in G, a separate measure. H’s estimated $10.288 billion recoverable assets against $14.300 billion of claims imply **−$3.85 per share unfloored** and **$0.00** common recovery. The revised going-concern securities bridge is immaterial to that shortfall. The filing and regulatory review through December 20 found no new action after the valuation date that warranted a branch change. [Applied FY26 Form 10-K, Items 1A and 7, Notes 8 and 13](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [Applied credit agreement, financial covenant](https://www.sec.gov/Archives/edgar/data/6951/000119312525039328/d830912dex101.htm), [BIS February 11 order, paragraphs 4–5](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf), [SEC issuer filing index](https://www.sec.gov/edgar/browse/?CIK=6951)

## Outside views

- **Argus, November 13.** Its published research puts discounted free cash flow in the high $900s, its blended value in the mid-$700s and its 12-month target at $550. The note provides an earnings and peer-multiple cross-check, but its DCF cash-flow lines, horizon, diluted share count and discount rate are undisclosed. Its strongest operating point is that projects outside China can replace lost Chinese sales. TSMC’s committed activity and Applied’s fab tracker support replacement capacity. Cleanroom limits, project timing and absent order allocation leave the size and duration of the replacement uncertain. A, B and D already give that mechanism different economics. [Argus Market Update, November 13, Applied Materials Investment Thesis and Valuation](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261113&feedID=1463&versionTag=48864MU#page=6), [TSMC Texas release](https://pr.tsmc.com/english/news/3364), [Applied FY26 Q4 deck, p. 18](https://ir.appliedmaterials.com/static-files/bbcd46e8-4188-4b4b-918b-f572dcfb232d#page=18)
- **Frontier, December 15.** The bear case gives $164 on DCF and $175 after a multiples cross-check. It combines an AI capex stall, memory overbuild and tighter China rules. Its bull is $490, with a prolonged shortage and a shallow downturn. The ten-year equity DCF starts with 793.6 million shares, reduces them 2% a year, approximates cash flow at 80% of non-GAAP profit, discounts at 10% and uses 4% terminal growth. The filing supports the receivables drag and the preceding buyback pace. The buyback pace remains discretionary and needs funding. The run explicitly models that cash use through its owner-cash-flow convention and puts the common cycle inside each outcome. The bear combines the C and D mechanisms. Evidence of simultaneous triggers could deepen losses, with H covering the case where liquidity fails. [Frontier, Applied Materials review, §§2 and 5–6](https://frontier.eninvs.com/region/us/article/amat-review-dec-2026?lang=en), [Applied FY26 Form 10-K, Item 5, cash flows and Note 6](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm)
- **GuruFocus, December 14.** The $181.63 cash-flow case starts from $7.756 trailing FCF per share, applies 15.7% growth for ten years and 4% for a second ten-year stage at 11%. The $395.25 earnings case substitutes $12.65 of trailing EPS and 20% growth in the first stage. Both use trailing per-share bases with the exact diluted denominator undisclosed. The filed $6.196 billion of FY26 operating cash less capex validates the order of magnitude of the starting FCF. The historical growth rule leaves future cash conversion and capacity spending unmodeled. The two outputs principally test the cash-flow basis and horizon. [GuruFocus December 14 analysis, DCF inputs](https://www.gurufocus.com/news/9254596/is-amat-undervalued-dcf-says-worth-395), [GuruFocus FCF calculation settings](https://www.gurufocus.com/term/intrinsic-value-dcf-fcf-based/AMAT), [Applied FY26 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm)
- **Guinness Global Innovators, November commentary.** The investor letter identifies a distinct risk from leveraged infrastructure customers, rising finance costs and uncertain returns. It supplies no AMAT valuation, rate, share basis or forecast horizon. Alphabet illustrates the counterweight among the largest buyers. Its Q3 capital spending of $51.4 billion exceeded quarterly operating cash flow of $42.3 billion, while trailing operating cash flow was $179.6 billion and management reported growing paid demand. Financing pressure is evidenced. Broad order cancellations from that cause remain unverified. The short-report search yielded no accessible company-specific report with a stronger sourced operating case. [Guinness Global Investors, November commentary, pp. 1 and 14](https://www.guinnessgi.com/literature/guinness-global-innovators-fund-commentary-2026-11.pdf#page=14), [Alphabet Q3 2026 call, CFO remarks](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)

## Findings

Effects are sequential changes in the weighted value calculated from cent-rounded outcome values.

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The December Besi cash payment and corresponding listed holdings were missing from the excess-assets bridge. [Applied FY26 Form 10-K, Item 7 p. 35 and Note 3](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [AFM holding notice](https://www.afm.nl/en/sector/registers/meldingenregisters/substantiele-deelnemingen/details?id=202113) | Confirmed | +$0.08 |
| F2 | Calculation error | An integer overload suppressed replacement cohorts and disruption SG&A and rounded taxable inputs. [Independent PowerShell reconstruction](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-rebuild.ps1) | Confirmed | +$7.01 |
| F3 | Assumption | Observed subscription mix was 66%, versus a 58% proxy. Actual forward mix and physical attachment remain unobserved. [Applied Investor Breakfast, p. 72](https://ir.appliedmaterials.com/static-files/2e2e3831-97bb-439c-a469-14b855b6d4f0#page=72) | Partly confirmed | +$0.13 |
| F4 | Assumption | A distinct power-delay trigger is visible. Evidence of persistent global tool-order destruction remains insufficient. [PJM, December 16 reliability update](https://insidelines.pjm.com/we-are-at-a-reliability-crossroads/) | Partly confirmed | |
| F5 | Assumption | The objection that the model misses substitution or integrated-tool wins fails against E and B’s existing drivers. [ASML April 15 transcript, p. 4](https://ourbrand.asml.com/asset/8e1f7393-33dd-4737-a436-cfe1b68cc577/2026_04_15-ASML-Transcript-investor-call-Q2-2026.pdf#page=4), [Besi FY25 annual report, Hybrid Bonding](https://live.euronext.com/sites/default/files/esg_document_files/2026-03/062133_Annual_Report_2025_2026-03-16_15%3A55.pdf) | Rejected | |
| F6 | Assumption | Texas confirms a new fab location and early orders. Long-run net industry additions and Applied’s order share remain open. [TSMC December 17 Texas release](https://pr.tsmc.com/english/news/3364) | Partly confirmed | |
| F7 | Assumption | The objection to any terminal return premium fails for qualified services. Its exact size remains a benchmarked judgment. [Applied FY26 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/6951/000162828026078645/amat-20261025.htm), [Damodaran sector ROIC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) | Rejected | |
| F8 | Assumption | The objections to cycle depth, size anchors and separate denial and creditor outcomes fail the independent rebuild and order review. [Applied FY26 deck, p. 18](https://ir.appliedmaterials.com/static-files/bbcd46e8-4188-4b4b-918b-f572dcfb232d#page=18), [BIS order](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf) | Rejected | |
| F9 | Outside discrepancy | Argus’s dated broker research supports geographic replacement as a mechanism. Its high-$900s DCF has limited input disclosure. [Argus, November 13, Valuation](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261113&feedID=1463&versionTag=48864MU#page=6) | Partly confirmed | |
| F10 | Outside discrepancy | Frontier’s disclosed scenario method supports the cash-conversion risk. Its $164 bear DCF bundles causes and its $490 bull depends on a long shortage. [Frontier, December 15, §§2 and 5–6](https://frontier.eninvs.com/region/us/article/amat-review-dec-2026?lang=en) | Partly confirmed | |
| F11 | Outside discrepancy | GuruFocus’s formula is reproducible and has thin operating evidence for its large earnings and FCF valuation gap. [GuruFocus, December 14, DCF inputs](https://www.gurufocus.com/news/9254596/is-amat-undervalued-dcf-says-worth-395) | Rejected | |
| F12 | Outside discrepancy | Guinness’s direct investor letter identifies customer financing exposure, with insufficient primary evidence of broad equipment-order cancellations. [Guinness Global Innovators, November commentary, pp. 1 and 14](https://www.guinnessgi.com/literature/guinness-global-innovators-fund-commentary-2026-11.pdf#page=14) | Partly confirmed | |

## Workings

The recomputed column reproduces the original conventions, including the overload behavior, to isolate the error. Corrected valuations follow the revised schedules.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A Broad Adoption | $260.50 | $260.50 |
| B Integration Capture | $347.87 | $347.87 |
| C Compute Retrenchment | $184.09 | $184.09 |
| D China Displacement | $214.28 | $214.28 |
| E Qualification Erosion | $199.27 | $199.27 |
| F Taiwan Disruption | $178.55 | $178.55 |
| G Export Suspension | $173.60 | $173.60 |
| H Creditor Restructuring | $0.00 | $0.00 |

### Corrected schedules

All periods end December 19, starting in 2027. The common P1 row applies to A–G. Credit receipts shown under grants reduce net investment. Operating capital equals debt plus operating equity at unrounded precision. The full inputs and disaggregated balance-sheet and cash-flow amounts are in the reproducible workings. [Annual schedules](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-schedules.csv), [Valuation calculations](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-valuations.csv)

| ID/P | Systems / AGS / Other | Revenue | COGS / R&D / SG&A | EBIT | Interest / Tax / Net income | Capex / D&A | WC change / Grant | Net investment | Borrowing / Owner CF | Capital / Debt / Equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A–G P1 | 39.45/8.71/1.66 | 49.82 | 24.74/5.75/2.38 | 16.95 | 0.28/2.39/14.27 | 3.65/0.74 | 1.81/0.39 | 4.34 | 1.44/11.38 | 24.94/7.97/16.96 |
| A2 | 45.94/9.68/1.80 | 57.42 | 28.17/6.40/2.74 | 20.11 | 0.38/2.94/16.78 | 3.61/1.03 | 1.34/0.45 | 3.47 | 1.15/14.47 | 28.40/9.12/19.28 |
| A3 | 37.70/9.99/1.70 | 49.39 | 26.36/6.15/2.43 | 14.45 | 0.46/2.11/11.88 | 2.69/1.26 | −0.19/0.45 | 0.79 | 0.26/11.35 | 29.20/9.39/19.81 |
| A4 | 43.47/10.87/1.80 | 56.15 | 28.72/6.45/2.69 | 18.28 | 0.49/2.83/14.97 | 3.23/1.42 | 0.34/0.00 | 2.15 | 0.72/13.53 | 31.35/10.10/21.25 |
| A5 | 47.91/11.87/1.90 | 61.69 | 31.25/6.75/2.93 | 20.76 | 0.55/3.40/16.81 | 3.29/1.60 | 0.48/0.00 | 2.17 | 0.72/15.36 | 33.52/10.82/22.69 |
| A6 | 52.81/12.86/1.90 | 67.57 | 34.54/7.20/3.21 | 22.62 | 0.60/3.89/18.14 | 3.52/1.78 | 1.13/0.00 | 2.86 | 0.95/16.23 | 36.38/11.78/24.61 |
| A7 | 57.67/13.89/2.00 | 73.56 | 38.03/7.60/3.49 | 24.44 | 0.66/4.39/19.39 | 3.74/1.96 | 1.17/0.00 | 2.95 | 0.98/17.42 | 39.33/12.76/26.58 |
| A8 | 62.38/14.97/2.00 | 79.35 | 41.76/8.00/3.77 | 25.82 | 0.73/4.77/20.33 | 3.96/2.14 | 1.18/0.00 | 3.00 | 1.00/18.32 | 42.33/13.75/28.58 |
| A9 | 66.18/16.06/2.00 | 84.24 | 44.94/8.40/4.01 | 26.89 | 0.78/4.96/21.15 | 4.16/2.33 | 0.96/0.00 | 2.79 | 0.93/19.29 | 45.12/14.68/30.44 |
| A10 | 68.85/17.15/2.00 | 88.00 | 47.48/8.75/4.19 | 27.58 | 0.84/5.08/21.66 | 4.34/2.52 | 0.69/0.00 | 2.51 | 0.83/19.98 | 47.63/15.51/32.12 |
| B2 | 49.83/9.84/1.90 | 61.57 | 29.84/6.80/2.93 | 22.01 | 0.38/3.23/18.39 | 3.94/1.04 | 2.64/0.45 | 5.10 | 1.69/14.99 | 30.04/9.67/20.37 |
| B3 | 42.37/10.27/1.80 | 54.44 | 28.54/6.60/2.65 | 16.64 | 0.48/2.45/13.71 | 3.10/1.31 | −0.41/0.45 | 0.93 | 0.31/13.09 | 30.97/9.98/20.99 |
| B4 | 54.06/11.43/1.90 | 67.38 | 32.96/7.60/3.20 | 23.62 | 0.52/3.69/19.41 | 3.86/1.51 | 1.34/0.00 | 3.70 | 1.23/16.94 | 34.67/11.21/23.46 |
| B5 | 63.67/12.71/2.00 | 78.38 | 38.17/8.30/3.72 | 28.20 | 0.61/4.67/22.92 | 4.29/1.75 | 2.17/0.00 | 4.71 | 1.57/19.78 | 39.38/12.77/26.61 |
| B6 | 72.27/14.12/2.00 | 88.40 | 43.45/9.00/4.20 | 31.75 | 0.70/5.51/25.53 | 4.65/2.01 | 1.22/0.00 | 3.85 | 1.28/22.96 | 43.23/14.05/29.18 |
| B7 | 79.72/15.53/2.00 | 97.25 | 48.40/9.80/4.61 | 34.44 | 0.79/6.23/27.43 | 4.98/2.29 | 1.68/0.00 | 4.38 | 1.45/24.50 | 47.61/15.51/32.10 |
| B8 | 86.66/16.97/2.00 | 105.64 | 53.52/10.50/5.01 | 36.60 | 0.88/6.79/28.93 | 5.36/2.57 | 1.66/0.00 | 4.45 | 1.48/25.96 | 52.06/16.99/35.08 |
| B9 | 91.96/18.40/2.00 | 112.36 | 57.81/11.10/5.33 | 38.13 | 0.97/7.06/30.10 | 5.70/2.85 | 1.30/0.00 | 4.15 | 1.38/27.33 | 56.21/18.36/37.85 |
| B10 | 95.66/19.85/2.00 | 117.52 | 61.23/11.70/5.57 | 39.02 | 1.05/7.22/30.76 | 6.01/3.15 | 0.92/0.00 | 3.78 | 1.25/28.24 | 59.98/19.62/40.37 |
| C2 | 41.84/9.37/1.70 | 52.92 | 26.74/5.85/2.55 | 17.78 | 0.38/2.59/14.81 | 2.87/1.01 | 1.11/0.45 | 2.52 | 0.84/13.13 | 27.45/8.81/18.64 |
| C3 | 27.67/9.01/1.30 | 37.98 | 21.47/5.30/1.97 | 9.24 | 0.44/1.34/7.47 | 1.76/1.17 | −0.72/0.45 | −0.58 | −0.19/7.85 | 26.88/8.62/18.26 |
| C4 | 29.31/9.53/1.40 | 40.24 | 21.90/5.00/2.02 | 11.33 | 0.45/1.72/9.16 | 1.91/1.23 | −0.85/0.00 | −0.17 | −0.06/9.27 | 26.70/8.56/18.14 |
| C5 | 32.28/10.17/1.60 | 44.06 | 23.32/5.15/2.15 | 13.44 | 0.46/2.17/10.80 | 2.03/1.30 | 0.00/0.00 | 0.73 | 0.24/10.31 | 27.44/8.80/18.63 |
| C6 | 35.56/10.84/1.75 | 48.15 | 25.58/5.40/2.33 | 14.85 | 0.48/2.51/11.85 | 2.16/1.38 | 0.44/0.00 | 1.22 | 0.41/11.03 | 28.66/9.21/19.45 |
| C7 | 38.81/11.58/1.80 | 52.19 | 27.94/5.70/2.52 | 16.03 | 0.52/2.80/12.72 | 2.30/1.46 | 0.36/0.00 | 1.20 | 0.40/11.92 | 29.85/9.61/20.25 |
| C8 | 41.58/12.33/1.90 | 55.81 | 30.24/6.05/2.69 | 16.83 | 0.55/3.09/13.19 | 2.47/1.55 | 0.68/0.00 | 1.60 | 0.53/12.12 | 31.46/10.14/21.32 |
| C9 | 43.67/13.06/2.00 | 58.73 | 32.15/6.30/2.82 | 17.46 | 0.58/3.21/13.68 | 2.63/1.64 | 0.54/0.00 | 1.53 | 0.51/12.66 | 32.98/10.65/22.34 |
| C10 | 45.43/13.76/2.00 | 61.20 | 33.79/6.55/2.94 | 17.92 | 0.61/3.29/14.03 | 2.78/1.75 | 0.44/0.00 | 1.48 | 0.49/13.04 | 34.46/11.14/23.32 |
| D2 | 43.23/9.34/1.70 | 54.27 | 27.14/6.10/2.60 | 18.43 | 0.38/2.69/15.36 | 3.34/1.02 | 1.33/0.45 | 3.21 | 1.07/13.22 | 28.15/9.04/19.11 |
| D3 | 32.64/8.85/1.50 | 42.99 | 23.44/5.85/2.16 | 11.53 | 0.45/1.68/9.40 | 2.31/1.23 | −0.73/0.45 | −0.10 | −0.03/9.47 | 28.05/9.01/19.04 |
| D4 | 36.56/9.24/1.60 | 47.41 | 25.12/5.75/2.33 | 14.20 | 0.47/2.17/11.56 | 2.50/1.34 | 0.25/0.00 | 1.41 | 0.47/10.62 | 29.46/9.48/19.99 |
| D5 | 40.30/10.05/1.80 | 52.16 | 27.39/5.95/2.53 | 16.29 | 0.51/2.64/13.14 | 2.70/1.46 | 0.06/0.00 | 1.30 | 0.43/12.27 | 30.76/9.91/20.85 |
| D6 | 44.42/10.88/1.90 | 57.20 | 30.06/6.25/2.75 | 18.13 | 0.54/3.09/14.49 | 2.90/1.59 | 0.49/0.00 | 1.80 | 0.60/13.29 | 32.56/10.51/22.06 |
| D7 | 48.05/11.77/2.00 | 61.82 | 32.86/6.55/2.97 | 19.44 | 0.59/3.46/15.39 | 3.09/1.73 | 0.90/0.00 | 2.27 | 0.75/13.88 | 34.83/11.26/23.57 |
| D8 | 51.23/12.69/2.00 | 65.91 | 35.55/6.80/3.17 | 20.39 | 0.64/3.75/16.00 | 3.28/1.87 | 0.82/0.00 | 2.23 | 0.74/14.51 | 37.07/12.00/25.06 |
| D9 | 54.08/13.52/2.00 | 69.60 | 37.98/7.05/3.34 | 21.23 | 0.68/3.90/16.64 | 3.46/2.01 | 0.74/0.00 | 2.18 | 0.72/15.18 | 39.25/12.73/26.52 |
| D10 | 56.26/14.33/2.00 | 72.59 | 40.04/7.25/3.49 | 21.81 | 0.73/4.01/17.08 | 3.62/2.16 | 0.59/0.00 | 2.04 | 0.68/15.72 | 41.29/13.40/27.88 |
| E2 | 44.13/9.49/1.80 | 55.42 | 27.94/6.25/2.66 | 18.57 | 0.38/2.71/15.48 | 3.37/1.02 | 1.07/0.45 | 2.97 | 0.99/13.49 | 27.91/8.96/18.95 |
| E3 | 35.20/9.66/1.65 | 46.51 | 25.32/6.05/2.32 | 12.81 | 0.45/1.87/10.49 | 2.58/1.24 | −0.11/0.45 | 0.79 | 0.26/9.97 | 28.69/9.22/19.47 |
| E4 | 38.59/10.16/1.75 | 50.50 | 26.76/5.95/2.47 | 15.32 | 0.48/2.35/12.50 | 2.71/1.38 | 0.02/0.00 | 1.36 | 0.45/11.59 | 30.05/9.67/20.38 |
| E5 | 40.85/10.68/1.85 | 53.38 | 28.49/6.15/2.60 | 16.14 | 0.52/2.61/13.01 | 2.82/1.51 | 0.14/0.00 | 1.45 | 0.48/12.04 | 31.50/10.15/21.34 |
| E6 | 43.69/11.24/1.90 | 56.83 | 30.84/6.40/2.77 | 16.81 | 0.56/2.85/13.40 | 2.99/1.65 | 0.76/0.00 | 2.11 | 0.70/11.99 | 33.60/10.85/22.75 |
| E7 | 46.76/12.00/2.00 | 60.76 | 33.34/6.65/2.96 | 17.81 | 0.61/3.17/14.04 | 3.12/1.79 | 0.82/0.00 | 2.16 | 0.72/12.60 | 35.76/11.57/24.19 |
| E8 | 49.58/12.86/2.00 | 64.43 | 35.92/6.90/3.14 | 18.48 | 0.66/3.39/14.43 | 3.30/1.92 | 0.22/0.00 | 1.59 | 0.53/13.37 | 37.35/12.10/25.25 |
| E9 | 52.08/13.75/2.00 | 67.84 | 38.31/7.15/3.30 | 19.08 | 0.69/3.49/14.89 | 3.47/2.07 | 0.67/0.00 | 2.08 | 0.69/13.51 | 39.43/12.79/26.64 |
| E10 | 53.65/14.68/2.00 | 70.32 | 40.03/7.35/3.42 | 19.53 | 0.73/3.57/15.23 | 3.57/2.21 | 0.43/0.00 | 1.79 | 0.60/14.03 | 41.23/13.38/27.84 |
| F2 | 27.80/6.77/1.30 | 35.87 | 21.00/5.40/1.94 | 7.53 | 0.46/1.05/6.01 | 2.02/0.99 | 2.53/0.45 | 3.12 | 1.04/3.93 | 28.05/9.01/19.04 |
| F3 | 23.32/6.42/1.10 | 30.83 | 18.65/4.80/1.76 | 5.62 | 0.54/0.78/4.31 | 1.42/1.08 | −1.36/0.45 | −1.46 | −0.49/5.28 | 26.59/8.52/18.07 |
| F4 | 26.63/7.64/1.25 | 35.52 | 20.15/4.70/1.87 | 8.81 | 0.44/1.33/7.04 | 1.71/1.12 | −0.79/0.00 | −0.20 | −0.07/7.17 | 26.39/8.46/17.94 |
| F5 | 30.48/8.77/1.50 | 40.75 | 22.24/4.90/2.04 | 11.56 | 0.46/1.86/9.24 | 2.02/1.19 | −0.17/0.00 | 0.66 | 0.22/8.80 | 27.05/8.68/18.38 |
| F6 | 35.85/9.96/1.75 | 47.56 | 25.36/5.30/2.32 | 14.58 | 0.48/2.47/11.64 | 2.35/1.28 | 0.24/0.00 | 1.32 | 0.44/10.76 | 28.37/9.11/19.26 |
| F7 | 40.64/11.09/1.90 | 53.64 | 28.65/5.70/2.59 | 16.70 | 0.51/2.92/13.27 | 2.68/1.39 | 0.76/0.00 | 2.04 | 0.68/11.90 | 30.42/9.79/20.62 |
| F8 | 44.37/12.20/2.00 | 58.57 | 31.63/6.10/2.81 | 18.03 | 0.56/3.24/14.23 | 2.98/1.53 | 0.44/0.00 | 1.89 | 0.63/12.96 | 32.30/10.42/21.88 |
| F9 | 47.53/13.02/2.00 | 62.55 | 34.09/6.45/3.00 | 19.01 | 0.59/3.47/14.94 | 3.16/1.68 | 0.76/0.00 | 2.24 | 0.75/13.45 | 34.55/11.17/23.38 |
| F10 | 49.45/13.83/2.00 | 65.27 | 35.84/6.75/3.13 | 19.55 | 0.64/3.59/15.32 | 3.31/1.83 | 0.47/0.00 | 1.96 | 0.65/14.02 | 36.50/11.82/24.69 |
| G2 | 23.36/6.03/1.20 | 30.59 | 18.99/5.25/1.78 | 4.57 | 0.54/0.61/3.42 | 1.71/0.98 | 1.39/0.45 | 1.68 | 0.00/1.75 | 26.61/7.97/18.64 |
| G3 | 21.32/5.79/1.10 | 28.21 | 17.78/4.80/1.69 | 3.94 | 0.56/0.52/2.86 | 1.31/1.05 | −0.77/0.45 | −0.95 | 0.00/3.81 | 25.67/7.97/17.69 |
| G4 | 26.45/7.37/1.35 | 35.17 | 19.94/4.90/1.85 | 8.48 | 0.41/1.28/6.79 | 1.75/1.08 | −0.36/0.00 | 0.31 | 0.10/6.58 | 25.98/8.08/17.90 |
| G5 | 31.97/8.90/1.60 | 42.47 | 23.14/5.25/2.12 | 11.96 | 0.44/1.93/9.60 | 2.15/1.16 | −0.06/0.00 | 0.93 | 0.31/8.97 | 26.91/8.39/18.52 |
| G6 | 37.28/10.23/1.80 | 49.30 | 26.25/5.75/2.40 | 14.91 | 0.46/2.53/11.92 | 2.49/1.27 | 0.09/0.00 | 1.31 | 0.44/11.04 | 28.22/8.82/19.40 |
| G7 | 41.47/11.26/1.90 | 54.63 | 29.15/6.20/2.63 | 16.64 | 0.49/2.91/13.23 | 2.80/1.40 | 0.53/0.00 | 1.93 | 0.64/11.95 | 30.15/9.46/20.68 |
| G8 | 44.85/12.08/2.00 | 58.93 | 31.64/6.65/2.83 | 17.81 | 0.54/3.21/14.06 | 3.03/1.54 | 0.78/0.00 | 2.27 | 0.75/12.55 | 32.42/10.22/22.20 |
| G9 | 48.05/12.91/2.00 | 62.96 | 34.02/7.05/3.01 | 18.88 | 0.58/3.42/14.87 | 3.27/1.70 | 0.74/0.00 | 2.31 | 0.77/13.33 | 34.72/10.98/23.74 |
| G10 | 49.98/13.72/2.00 | 65.71 | 35.78/7.40/3.14 | 19.38 | 0.63/3.56/15.19 | 3.42/1.86 | 0.46/0.00 | 2.03 | 0.67/13.84 | 36.75/11.66/25.10 |

| ID | P5 / P10 sales | Terminal margin | Terminal NOPAT / Net income | Terminal investment / Borrowing | Terminal owner CF | Explicit PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 61.69/88.00 | 31.34% | 23.01/22.29 | 6.57/2.18 | 17.90 | 93.92 | 108.46 |
| B | 78.38/117.52 | 33.21% | 32.56/31.65 | 9.30/3.09 | 25.44 | 118.93 | 154.11 |
| C | 44.06/61.20 | 29.29% | 14.95/14.44 | 4.27/1.42 | 11.59 | 69.45 | 70.19 |
| D | 52.16/72.59 | 30.05% | 18.20/17.58 | 5.20/1.73 | 14.11 | 78.57 | 85.48 |
| E | 53.38/70.32 | 27.77% | 16.29/15.67 | 5.09/1.69 | 12.27 | 76.34 | 74.36 |
| F | 40.75/65.27 | 29.95% | 16.31/15.77 | 4.66/1.55 | 12.65 | 58.40 | 76.66 |
| G | 42.47/65.71 | 29.50% | 16.17/15.63 | 4.62/1.54 | 12.55 | 55.02 | 76.03 |

## Consensus

MarketScreener’s U.S. forecast tables showed FY27–29 revenue of $48.170/$58.152/$63.868 billion and net income of $15.164/$19.102/$21.069 billion. The rebase removes 55/98 of FY27 Q1 and adds 49/91 of FY28 Q1 for period 1. Period 2 removes that FY28 Q1 fraction and adds 51/91 of FY29 Q1. FY29 Q1 is estimated using FY28 Q1’s share of annual revenue and net income. Rebased EPS divides net income by the run’s fixed diluted shares. The provider does not reconcile each forward estimate’s adjustments or share basis. H contributes zero to the weighted operating diagnostic because its schedule is a creditor waterfall. [MarketScreener, Projected Income Statement, Annual and Quarterly](https://www.marketscreener.com/quote/stock/APPLIED-MATERIALS-INC-4850/finances/)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | $49.15 | $15.64 | $19.75 |
| 1 | Weighted model | $49.32 | $14.13 | $17.84 |
| 1 | A Broad Adoption | $49.82 | $14.27 | $18.02 |
| 2 | Rebased consensus | $59.19 | $19.46 | $24.57 |
| 2 | Weighted model | $55.52 | $15.89 | $20.05 |
| 2 | A Broad Adoption | $57.42 | $16.78 | $21.18 |

Period 1 weighted revenue is within 0.4% of rebased consensus, while weighted net income is 9.7% lower. The model includes SBC, removes portfolio earnings and uses an explicit operating tax and debt schedule. Period 2 weighted revenue and net income are 6.2% and 18.3% below consensus. The downside branches pull down shipments and absorption. Broad Adoption itself is 3.0% below on sales and 13.8% below on net income, so branch weighting explains only part of the difference. The remainder reflects lower modeled profitability and an unharmonized earnings basis. This is a diagnostic comparison.

## Sensitivities

Peak ratios begin in P2 for A, P5 for B and P1 for C–G. The no-new-borrowing case holds opening debt and removes new borrowing through the terminal year. H remains at zero under the rate and financing sensitivities and has no operating margin schedule.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $314.43 | $234.77 | $249.11 | $287.90 |
| B | $422.51 | $310.15 | $330.25 | $376.25 |
| C | $219.29 | $167.28 | $176.99 | $204.62 |
| D | $256.44 | $193.45 | $204.80 | $234.64 |
| E | $231.30 | $181.70 | $188.18 | $229.08 |
| F | $215.64 | $160.07 | $170.14 | $205.62 |
| G | $210.22 | $155.28 | $165.35 | $205.33 |
| H | $0.00 | $0.00 | $0.00 | — |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | $260.50 → $260.58 |
| F1 | B | 0.20 → 0.20 | $347.87 → $347.96 |
| F1 | C | 0.15 → 0.15 | $184.09 → $184.18 |
| F1 | D | 0.10 → 0.10 | $214.28 → $214.37 |
| F1 | E | 0.10 → 0.10 | $199.27 → $199.36 |
| F1 | F | 0.02 → 0.02 | $178.55 → $178.63 |
| F1 | G | 0.02 → 0.02 | $173.60 → $173.69 |
| F2 | A | 0.40 → 0.40 | $260.58 → $268.47 |
| F2 | B | 0.20 → 0.20 | $347.96 → $357.66 |
| F2 | C | 0.15 → 0.15 | $184.18 → $189.23 |
| F2 | D | 0.10 → 0.10 | $214.37 → $220.11 |
| F2 | E | 0.10 → 0.10 | $199.36 → $203.30 |
| F2 | F | 0.02 → 0.02 | $178.63 → $183.43 |
| F2 | G | 0.02 → 0.02 | $173.69 → $178.40 |
| F3 | A | 0.40 → 0.40 | $268.47 → $268.60 |
| F3 | B | 0.20 → 0.20 | $357.66 → $357.81 |
| F3 | C | 0.15 → 0.15 | $189.23 → $189.40 |
| F3 | D | 0.10 → 0.10 | $220.11 → $220.21 |
| F3 | E | 0.10 → 0.10 | $203.30 → $203.36 |
| F3 | F | 0.02 → 0.02 | $183.43 → $183.62 |
| F3 | G | 0.02 → 0.02 | $178.40 → $178.56 |

## Final outcome table

The probabilities total 1.00. The printed outcome values and JSON both recompute to $257.0126 before final rounding. [PowerShell reconciliation](/C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261220T034641Z-0a4f/workings/03-refute-tables.ps1)

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Broad Adoption | 0.40 | $268.60 |
| B | Integration Capture | 0.20 | $357.81 |
| C | Compute Retrenchment | 0.15 | $189.40 |
| D | China Displacement | 0.10 | $220.21 |
| E | Qualification Erosion | 0.10 | $203.36 |
| F | Taiwan Disruption | 0.02 | $183.62 |
| G | Export Suspension | 0.02 | $178.56 |
| H | Creditor Restructuring | 0.01 | $0.00 |

**Weighted fair value $257.01 per share.**

```json
[
  {"name": "Broad Adoption", "probability": 0.40, "fair_value": 268.60},
  {"name": "Integration Capture", "probability": 0.20, "fair_value": 357.81},
  {"name": "Compute Retrenchment", "probability": 0.15, "fair_value": 189.40},
  {"name": "China Displacement", "probability": 0.10, "fair_value": 220.21},
  {"name": "Qualification Erosion", "probability": 0.10, "fair_value": 203.36},
  {"name": "Taiwan Disruption", "probability": 0.02, "fair_value": 183.62},
  {"name": "Export Suspension", "probability": 0.02, "fair_value": 178.56},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```