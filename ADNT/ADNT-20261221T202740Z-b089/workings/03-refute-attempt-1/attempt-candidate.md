# Adient plc (NYSE ADNT) — Refute

**Probability-weighted fair value as of December 21, 2026 is $28.78 per diluted ordinary share, down from $30.71.** The largest change is a five-point reduction in the probability that Adient wins enough modular programs to materially increase its global share. The audit also updates the diluted share and cash estimates, accounts for a completed affiliate transaction, corrects a tax calculation, and adds a joint-venture cash interruption outcome.

Figures are USD millions except per-share values, ratios and percentages. Filed amounts and quotation inputs are sourced, model results and translations are derived, and forward assumptions and probabilities are judgments. Sources were retrieved December 21, 2026.

## Evidence and working

**F1 — Tax calculation.** I rebuilt regional sales, materials, variable and fixed conversion costs, engineering and administration, D&A and capital spending from the FY26 cost disclosures and the model’s driver assumptions. I then rebuilt the common cash flows, operating balance sheets and recovery waterfall independently of the earlier schedules. PowerShell had selected the integer overload for the annual U.S. tax-benefit ceiling. For example, `[math]::Min(24, 2.75)` returned `3`. Using a decimal-capable overload reconciled the rebuilt values to the earlier code with that correction alone to less than $0.000001 per share. Every rebuilt annual operating balance sheet reconciled within $0.000001m. [Adient FY26 Form 10-K, Items 7 and 8, Notes 16–18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261221T202740Z-b089/workings/03-refute-rebuild.ps1)

**F2 — FAWAY closing.** FAWAY’s December 18 notice confirms that its controlled seating JV paid **RMB158.853m** to Adient Asia for Adient’s direct 50% stake in the frames business. The buyer paid **RMB317.706m** for 100%, leaving Adient with 49% indirect exposure through the buyer. At the official December 21 fixing of **RMB6.7083 per dollar**, the gross direct receipt is **$23.68m** and Adient’s economic share of the buyer’s outlay is **$23.21m**. I include the receipt in opening cash and charge the buyer’s outlay against affiliate value. I reduce annual affiliate cash from P2 by **$0.115m**, using the one-point ownership reduction and the equal-weight mean of filed calendar 2025 profit of RMB125.678m and annualized January–May 2026 profit of RMB12.050m. P1 retains the existing dividend-timing estimate. The notices confirm payment and require pre-close settlement of old dividends. They leave the amount and payment dates of those dividends, any actual withholding, and the ultimate location of the cash undisclosed. The model uses gross consideration and the evidenced ownership economics. [FAWAY closing notice 2026-061, §§I–III](https://static.cninfo.com.cn/finalpage/2026-12-18/1225732403.PDF) · [FAWAY transaction notice 2026-048, §§III–V](https://vip.stock.finance.sina.com.cn/corp/view/vCB_AllBulletinDetail.php?id=12631058&stockid=600742) · [Adient FY26 Form 10-K, Note 18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [CFETS, historical central parity, December 21 USD/CNY row](https://www.chinamoney.org.cn/english/bmkcpr/index.html?tab=2)

**F3 — Partner Cash Block.** Adient says it cannot control collections from its unconsolidated JVs. The disclosed KEIPER agreement specified annual payments for 2021–23, and Adient’s FY27 outlook already includes a $35m adverse dividend-timing comparison. Persistent partner action can therefore impair cash to common with the consolidated seating business still operating. A negotiated sale is credible because Adient has completed one with Yanfeng, and the FAWAY transaction shows a current partner-led transfer. Those precedents also argue against assuming a permanent loss of the entire interest. [Adient FY26 Form 10-K, Item 1A and Note 18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [Adient March 2021 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1670541/000119312521078602/d78926d8k.htm) · [Adient FY26 Q4 deck, slides 13 and 17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf#page=17)

- **Operating path:** G follows A through the same production downturn. A partner withholds **45%** of projected affiliate distributions from P3. Adient sells the affected interest in P6 and receives **$195.5m**, or **5.5×** that year’s forgone distribution before the FAWAY adjustment. The remaining affiliates continue to remit cash. The 45% exposure and the multiple are judgments. Adient reports its two key JV holdings and aggregate earnings, with limited entity-level distribution data. FAWAY’s observed price was about **4.1×** the target’s two-period normalized profit under the calculation above. The modeled interest is broader than that single frame business.
- **Resolved by:** A disclosed distribution restriction or contract dispute followed by a binding sale or revised payout agreement by FY32. Continued ordinary distributions through FY32 would weigh against this path. G receives **0.05** from A. Customer transfers, European site closures, an ownership-tax trigger and creditor control retain their own causes.

**F4 — Shares and interim cash.** The latest complete starting count was **78.863047m**, including target awards. Public filings add **987,945** newly granted share-settled units. I deduct **107,105** shares withheld for tax, **82,741** units settled entirely in cash and **11,840** specifically identified remaining cash-only units. Vested shares already represented in the starting award count are counted once. The result is **79.649306m diluted NYSE ordinary shares**, one share per trading unit. The observed settlements and withholding reduce the opening cash estimate by **$3.02m**. Companywide post-September awards, performance adjustment, forfeitures and any later buybacks still limit the precision of the bridge. The December deck showed $435m of remaining authorization, consistent with the September remainder plus the November authorization at the disclosed precision. [Adient FY26 Form 10-K, cover and Note 12](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [SEC Dorlack Form 4, Table I and footnotes](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000133/xslF345X06/wk-form4_1794873842.xml) · [SEC Carlin Form 4, Table I](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000126/xslF345X06/wk-form4_1794863767.xml) · [SEC Huang Form 4, Tables I–II and settlement footnotes](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000134/xslF345X06/wk-form4_1794873887.xml) · [SEC Herberg December 9 Form 4/A](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000151/xslF345X06/wk-form4a_1796850903.xml) · [Adient FY25 proxy, Outstanding Equity Awards table](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000011/adnt-20260120.htm) · [Adient December 9 deck, slide 9](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000150/jpminvestorvisit12-9x26f.htm)

**F5–F6 — Modular economics, competition and the cycle.** Adient’s December presentation identifies an upcoming major launch with a 65% labor-reduction target at launch for **final JIT assembly**. Lear reported 47 innovative or modular seating applications awarded, and Magna showed JITFit, its own modular design for automated assembly. These support customer adoption and challenge the chance that Adient captures the modeled multi-OEM gain. I move five probability points from B to A while retaining B’s conditional economics. The installed-program switching barrier is time-boxed. Customers can direct components or qualify an alternative, and Tesla documented an actual switch to in-house second-row assembly. I found no case for \(R>r\) beyond P10. Historical operating ROIC was 5.1%, 1.0% and 6.8% in FY24–FY26 under the research convention. With \(R=r=9.60\%\) and \(g=2.25\%\), the terminal reinvestment share is **23.4375% of NOPAT**. Core P10 margins still range from **2.93% to 5.06%** across operating paths. [Adient December deck, slides 6–7](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000150/jpminvestorvisit12-9x26f.htm) · [Lear Q3 FY26 call, seating-awards remarks](https://lear.gcs-web.com/static-files/597173e2-9fe4-4e73-a067-fcfa8c100d96#page=4) · [Magna 2026 Investor Day, JITFit Modular Seat](https://www.magna.com/docs/default-source/investor-event-documents/2026/20261108-magna-investor-day---supporting-material.pdf) · [Adient FY26 Form 10-K, Items 1 and 1A, Notes 2 and 17](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [Tesla Q3 2015 Form 10-Q, Item 2, Model X production](https://ir.tesla.com/_flysystem/s3/sec/000156459015009741/tsla-10q_20150930-gen_0.pdf#page=21)

The P3 unit shock remains 16% below the unshocked schedules, close to the pandemic drop in global production. A’s trough operating margin is **−1.89%**, against Adient’s FY20 **−1.71%** on the same ex-affiliate basis. P5 and P10 revenue deviations from Research were A/F/G **−0.9% / −2.1%**, B **+0.1% / −2.7%**, C **+1.7% / +2.0%**, and D **+0.7% / −0.7%**. No deviation exceeds the 25% threshold. Timing of a shock, contract-level pricing, conversion margins and launch cash recoveries remain judgment inputs. [OICA, 2020 production release, p. 1](https://oica.net/wp-content/uploads/OICA-Press-Release-2021-03-24.pdf#page=1) · [Adient FY21 Form 10-K, FY20 comparative statements](https://www.sec.gov/edgar/browse/?CIK=1670541) · [Research size table](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261221T202740Z-b089/01-research.md:139)

**F7–F8 — Rates, financing and the first period.** The latest verified numeric Treasury par input was **4.98% on December 18**. The Treasury page displayed December 21 without an accessible numeric row, and the December 21 traded-note quotes varied. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**, giving **\(r=9.60\%\)**. No subsequent Adient filing affecting an outcome was located at the December 21 cutoff. The model’s **65.35149%** debt share remains a funding convention based on $2,352m of book debt and $3,599m of operating invested capital. At September 30, $857m was undrawn and FY26 core EBIT covered gross interest **1.49×**. The liquidity buffer supports refinancing in the going concerns. The $30m availability in E falls within the springing covenant test. In A, terminal investment implies $74.6m of new borrowing, while growing its P10 debt at \(g\) would add $55.2m. The valuation retains the prescribed terminal borrowing formula and a single Gordon cash-flow convention. It therefore gives the no-new-borrowing sensitivity particular relevance. [Treasury daily par curve, 10 Yr](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [December 18 Treasury numeric capture, 10-year par yield](https://fedgazette.com/ledger/#chart-curve-ledger) · [Federal Reserve H.15, nominal constant maturities](https://www.federalreserve.gov/releases/h15/) · [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Adient FY26 Form 10-K, Item 7 and Note 9](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [Adient ABL agreement, §§1.01 and 10.10](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000118/adient-amendmentno5confo.htm) · [SEC Adient filing index](https://www.sec.gov/edgar/browse/?CIK=1670541)

P1 begins with the **$14,900m** FY27 sales midpoint and replaces **82/92** of the modeled FY27 December quarter with the same fraction of FY28’s. The result is **$14,988.5m**, against **$14,920m** annualized from the latest quarter. P1 capex, interest and cash tax are approximately **$317m, $179m and $116m**. On management’s approximate presentation, P1 produces **$886m adjusted EBITDA and $87m free cash flow**, compared with FY27 guidance of $900–925m and roughly $100m or more. The latest quarterly EBITDA annualizes to $916m. The gaps reflect weaker near-term modeled utilization, collection timing and different period ends. Reported FY26 cash flow also benefited from about $60m of working-capital timing, and the reported $222m of free cash flow preceded $92m of cash distributions to consolidated minority holders. Unreported interim cash movements remain outside the opening cash bridge. [Adient FY26 earnings release, pp. 1 and 3 and FCF reconciliation](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf) · [Adient FY26 Q4 deck, slides 12–17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf#page=17)

## Outside views

- **F9 — StockHub, $56.30 base DCF.** Its December snapshot uses ten years, a 2.5% perpetuity, a beta-based 8–11% base discount rate and an outstanding-share denominator. The issuer-specific rate, start date and share count are unavailable, preventing an exact rebase. Its method takes a median of earnings and cash proxies. Substituting visible Adient data gives an illustrative **$179.25m** starting cash proxy from FY26 common net income, FY27 consensus net income, reported FCF and 60% of operating cash flow. Adient’s own FY27 guidance, the FY26 timing and minority-cash bridge above, and the production downturn undermine treating that source’s smooth compounding as the ordinary path. The comparison uses consensus only to reproduce the screen’s input method. [StockHub, Adient December snapshot](https://stockhubweb.com/stocks/ADNT) · [StockHub, methodology, steps 1–6](https://stockhubweb.com/fair-value)

- **F10 — DYOR, $13 bear case, and Argus, $14 target.** DYOR’s November 20 page gives a 12-month price case based on weak European demand, imported-vehicle competition and an expanding $35m cost headwind. Adient’s later quarterly materials distinguish Middle East conflict costs from sustainable conversion economics and report EMEA volume weakness together with restructuring benefits. The downside mechanisms belong in bid pricing, D’s footprint loss or E’s credit stress according to which event occurs. Argus’s October 28 public excerpt gives a target and describes market position. The underlying cash-flow basis, share count and rate are unavailable for both. These targets cannot be carried into the December 21 ten-year owner-cash valuation. [DYOR HQ, November 20 report, Bear Case and risks](https://dyorhq.ai/reports/adientplc) · [Argus, October 28 public quantitative report excerpt](https://finance.yahoo.com/research/reports/ARGUS_4836_QuantitativeReport_1793145600000) · [Adient FY26 Q4 deck, slides 11–13 and 17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf#page=17)

- **F11 — Kingstown and Pzena.** Kingstown’s post-spin interview offers a substantive upside thesis based on plant proximity, incumbent awards and closing the margin gap with Lear. Its $12–$13 EPS recovery, using Adient’s filed FY17 diluted count of 93.9m as the historical denominator proxy, is equivalent to **$14.15–$15.33** of earnings per current diluted share. It is a historical earnings-multiple thesis with no stated discount rate or ten-year cash schedule. The later EMEA impairment, JV changes and recent margins materially change its earnings basis, while the switching-cost mechanism remains credible. Pzena’s Q4 2025 letter attributes that quarter’s weak outlook to customer production expectations. The current filing also identifies launches and wins, alongside weak mature-market volumes. The letter supplies no company valuation, rate or denominator. Its observation is consistent with A; it provides limited evidence about the later C and D triggers. [Columbia Business School, Graham & Doddsville Issue 29, Kingstown interview, Adient discussion](https://business.columbia.edu/sites/default/files-efs/imce-uploads/Graham%20%20Doddsville_Issue%2029_small_0.pdf#page=11) · [Adient FY17 Form 10-K, diluted shares in earnings-per-share note](https://www.sec.gov/Archives/edgar/data/1670541/000167054117000071/a9302017adientform10k.htm) · [Pzena Q4 2025 letter, p. 26](https://www.pzena.com/wp-content/uploads/2026/01/pzenanewsletter-4q25-distribution.pdf#page=27) · [Adient FY26 Form 10-K, Item 7 and Notes 6 and 18](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm)

## Corrected schedules

Core net income and owner cash exclude equity-accounted affiliates. The schedules charge SBC and common’s economic share of minority earnings. G has A’s core net income and owner cash. The excess cash bridge is $886m less $26m for the debt redemption and premium, plus the FAWAY receipt, less the award-related cash outflow and the $350m operating and $125m unavailable cash allowances. Full regional costs, financing and operating balance sheets are in the reproducible schedules. [Annual schedules](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261221T202740Z-b089/workings/03-refute-annual.csv) · [Terminal schedules](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261221T202740Z-b089/workings/03-refute-terminal.csv)

| P | A/F/G sales | A/F/G EBIT | Net investment | Net borrowing | Core net A / F | Core cash A / F | Affiliate cash A / F / G | G buyout |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,988.5 | 374.6 | 89.9 | 58.7 | −3.6 / −3.6 | −34.7 / −34.7 | 64.0 / 64.0 / 64.0 | 0.0 |
| 2 | 15,297.0 | 385.4 | −62.6 | −40.9 | −2.2 / −2.2 | 19.5 / 19.5 | 72.9 / 72.9 / 72.9 | 0.0 |
| 3 | 12,740.3 | −240.6 | −43.8 | −28.7 | −534.9 / −534.9 | −519.7 / −519.7 | 49.9 / 49.9 / 27.4 | 0.0 |
| 4 | 14,611.5 | 166.6 | −20.1 | −13.1 | −172.8 / −172.8 | −165.9 / −165.9 | 64.9 / 64.9 / 35.6 | 0.0 |
| 5 | 16,357.4 | 470.3 | −5.3 | −3.5 | 63.9 / 63.9 | 65.8 / 65.8 | 73.9 / 73.9 / 40.6 | 0.0 |
| 6 | 17,327.1 | 646.6 | −8.3 | −5.4 | 201.9 / 200.5 | 204.8 / 203.4 | 78.9 / 78.9 / 43.3 | 195.5 |
| 7 | 17,777.4 | 704.9 | 2.6 | 1.7 | 251.4 / 243.3 | 250.6 / 242.5 | 79.9 / 79.9 / 43.9 | 0.0 |
| 8 | 18,214.8 | 730.5 | 24.7 | 16.2 | 265.2 / 257.1 | 256.6 / 248.5 | 80.9 / 80.9 / 44.4 | 0.0 |
| 9 | 18,655.1 | 718.7 | 63.0 | 41.2 | 248.4 / 240.3 | 226.6 / 218.5 | 81.9 / 81.9 / 45.0 | 0.0 |
| 10 | 19,088.6 | 708.0 | 107.6 | 70.3 | 231.0 / 222.9 | 193.7 / 185.6 | 82.9 / 82.9 / 45.5 | 0.0 |

| ID | P | Sales | EBIT | Core net to common | Net investment | Net borrowing | Core owner cash | Affiliate cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| B | 1 | 14,988.5 | 374.6 | −3.6 | 89.9 | 58.7 | −34.7 | 64.0 |
| B | 2 | 15,566.2 | 417.7 | 21.6 | −12.4 | −8.1 | 25.9 | 73.9 |
| B | 3 | 13,217.8 | −208.3 | −511.9 | 3.8 | 2.5 | −513.2 | 50.9 |
| B | 4 | 15,515.3 | 247.5 | −117.7 | 42.1 | 27.5 | −132.3 | 65.9 |
| B | 5 | 18,022.8 | 646.2 | 189.9 | 77.9 | 50.9 | 162.9 | 75.9 |
| B | 6 | 19,747.5 | 914.0 | 397.9 | 55.6 | 36.3 | 378.6 | 80.9 |
| B | 7 | 20,857.2 | 1,048.3 | 493.2 | 51.1 | 33.4 | 475.5 | 82.9 |
| B | 8 | 21,861.3 | 1,137.5 | 533.6 | 69.4 | 45.3 | 509.6 | 84.9 |
| B | 9 | 22,727.3 | 1,176.9 | 552.3 | 120.0 | 78.4 | 510.7 | 86.9 |
| B | 10 | 23,345.9 | 1,181.6 | 545.4 | 185.3 | 121.1 | 481.2 | 87.9 |
| C | 1 | 14,988.5 | 374.6 | −3.6 | 89.9 | 58.7 | −34.7 | 64.0 |
| C | 2 | 14,889.1 | 333.1 | −40.1 | −57.9 | −37.8 | −20.1 | 68.9 |
| C | 3 | 11,832.2 | −308.7 | −587.8 | −43.4 | −28.4 | −572.7 | 43.9 |
| C | 4 | 12,882.8 | 10.3 | −297.0 | −58.1 | −37.9 | −276.9 | 52.9 |
| C | 5 | 13,723.1 | 236.6 | −109.5 | −55.5 | −36.3 | −90.3 | 57.9 |
| C | 6 | 14,026.3 | 367.8 | −1.5 | −40.9 | −26.7 | 12.7 | 60.9 |
| C | 7 | 14,025.4 | 417.5 | 41.3 | −7.1 | −4.6 | 43.7 | 61.9 |
| C | 8 | 14,118.5 | 445.3 | 64.5 | 11.2 | 7.3 | 60.6 | 62.9 |
| C | 9 | 14,453.4 | 444.7 | 62.0 | 38.8 | 25.4 | 48.6 | 63.9 |
| C | 10 | 14,783.5 | 432.5 | 47.9 | 61.4 | 40.2 | 26.6 | 64.9 |
| D | 1 | 14,988.5 | 374.6 | −3.6 | 89.9 | 58.7 | −34.7 | 64.0 |
| D | 2 | 15,132.0 | 374.3 | −10.3 | −49.1 | −32.1 | 6.7 | 71.9 |
| D | 3 | 12,255.8 | −255.5 | −545.0 | −22.6 | −14.8 | −537.2 | 48.9 |
| D | 4 | 13,403.8 | 99.4 | −228.4 | −62.6 | −40.9 | −206.7 | 61.9 |
| D | 5 | 14,097.9 | 412.2 | 17.6 | −106.1 | −69.3 | 54.3 | 68.9 |
| D | 6 | 14,782.4 | 647.7 | 208.8 | −51.4 | −33.6 | 226.6 | 72.9 |
| D | 7 | 15,194.3 | 726.7 | 277.1 | −1.2 | −0.8 | 277.5 | 73.9 |
| D | 8 | 15,592.8 | 765.4 | 301.0 | 29.6 | 19.4 | 290.7 | 74.9 |
| D | 9 | 15,993.6 | 758.5 | 290.0 | 69.4 | 45.3 | 266.0 | 75.9 |
| D | 10 | 16,387.1 | 752.8 | 278.5 | 118.7 | 77.6 | 237.4 | 76.9 |

| ID | P11 EBIT | P11 NOPAT | P11 net investment | P11 core cash | Core annual PV | Core terminal PV | Affiliate PV after acquisition funding | Excess cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 723.9 | 487.2 | 114.2 | 186.4 | 66.5 | 1,013.8 | 836.2 | 405.7 |
| B | 1,208.2 | 839.7 | 196.8 | 477.1 | 741.1 | 2,595.2 | 873.6 | 405.7 |
| C | 442.2 | 282.7 | 66.3 | 19.5 | −641.0 | 106.3 | 676.1 | 405.7 |
| D | 769.7 | 532.1 | 124.7 | 230.7 | 84.9 | 1,255.1 | 784.7 | 405.7 |
| F | 723.9 | 487.2 | 114.2 | 186.4 | 50.7 | 1,013.8 | 836.2 | 405.7 |
| G | 723.9 | 487.2 | 114.2 | 186.4 | 66.5 | 1,013.8 | 615.3 | 405.7 |

| E recovery | Operating value | Cash | Affiliate value | Prior claims | P4 residual | Unfloored PV/share |
|---|---:|---:|---:|---:|---:|---:|
| Creditor Restructuring | 2,205.0 | 350.7 | 196.8 | 3,080.0 | −327.5 | −$2.85 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome covering it or finding |
|---|---|---|---|
| Several OEMs adopt Adient’s modular seat designs and extend awards across platforms. | Modest content gains and continued competitive bidding | Adient’s upcoming major launch and Lear’s commercial awards. [Adient December deck, slides 6–7](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000150/jpminvestorvisit12-9x26f.htm) · [Lear Q3 FY26 call, seating awards](https://lear.gcs-web.com/static-files/597173e2-9fe4-4e73-a067-fcfa8c100d96#page=4) | B, F5 |
| A competitor leaves and scarcity raises renewal prices. | Multiple qualified bidders remain available. | Magna showed a competing modular design and Forvia disclosed Hyundai–Kia seating awards. [Magna 2026 Investor Day, JITFit](https://www.magna.com/docs/default-source/investor-event-documents/2026/20261108-magna-investor-day---supporting-material.pdf) · [Forvia FY25 results, p. 10](https://www.forvia.com/sites/default/files/2026-03/Plaquette_Resultats_annuels_VA_IFRS5_202603041641%20BD.pdf#page=10) | F6 |
| Partner consent delays remittances until Adient sells an interest. | Affiliate earnings reach the parent on a regular timetable. | Contracted KEIPER payments covered a fixed term and the prior Yanfeng sale closed. [Adient March 2021 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1670541/000119312521078602/d78926d8k.htm) | G, F3 |
| A partner transaction moves cash to Adient before year-end. | Opening cash reflects only the note redemption after September. | FAWAY confirmed payment at closing. [FAWAY notice 2026-061, §II](https://static.cninfo.com.cn/finalpage/2026-12-18/1225732403.PDF) | F2 |
| Europe loses permanent factory density. Closures improve loading at survivors. | Existing sites recover with utilization. | Weak EMEA results, impairment and cumulative restructuring. [Adient FY26 Form 10-K, Item 7 and Notes 6 and 15](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) | D |
| OEMs qualify another supplier or insource an installed seat assembly. | The operating line remains captive through the program. | Cancellable contracts, directed sourcing and Tesla’s in-house transfer. [Adient FY26 Form 10-K, Item 1A and Note 2](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [Tesla Q3 2015 Form 10-Q, Item 2](https://ir.tesla.com/_flysystem/s3/sec/000156459015009741/tsla-10q_20150930-gen_0.pdf#page=21) | C |
| Chinese OEMs bring competing suppliers overseas and capture conversion savings at rebid. | Asia growth and cost savings survive pricing pressure. | Adient discloses Chinese OEM margin pressure and wins. Magna demonstrates a competing conversion approach. [Adient FY26 Form 10-K, Item 7, Asia](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) · [Magna 2026 Investor Day, JITFit](https://www.magna.com/docs/default-source/investor-event-documents/2026/20261108-magna-investor-day---supporting-material.pdf) | F8 |
| Tariff and collection stress shrinks collateral into the refinancing window. | Liquidity remains sufficient through scheduled maturities. | Tooling and tariff timing affected reported cash, and the ABL test depends on availability. [Adient FY26 Q4 deck, slide 13](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf#page=13) · [ABL agreement, §10.10](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000118/adient-amendmentno5confo.htm) | E if refinancing fails |
| Ownership change restricts usable U.S. tax benefits. | Tax attributes remain usable as taxable income recovers. | The preservation plan identifies the ownership-change mechanism, with the economic impact dependent on actual taxable income. [Adient November 4 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000115/adnt-20261104.htm) | F |

## Findings

Effects below use successive changes to the weighted value computed from the displayed outcome prices.

| ID | Type | Finding and source | Disposition | Signed effect/share |
|---|---|---|---|---:|
| F1 | Calculation error | Integer coercion rounded fractional U.S. tax benefits. Model `Get-Tax` and the independent rebuild. | Confirmed | −$0.0015 |
| F2 | Assumption | FAWAY confirmed the gross receipt and near-offsetting joint-venture outlay. Notices 2026-061 and 2026-048, with CFETS fixing. Withholding and prior dividend timing are unavailable. | Partly confirmed | −$0.0060 |
| F3 | Assumption | Every going concern relied on recurring JV cash. The FY26 10-K and 2021 8-K support a distinct partner interruption with compensated exit. | Confirmed | −$0.1400 |
| F4 | Assumption | Disclosed grants, share withholding and cash settlements update the September denominator and cash proxy. SEC Forms 4 and 4/A. Full companywide movement is unavailable. | Partly confirmed | −$0.3385 |
| F5 | Assumption | Magna’s design and Lear’s award pipeline weaken the case for a large multi-OEM Adient share gain. Magna and Adient investor decks and Lear Q3 call. | Partly confirmed | −$1.4400 |
| F6 | Assumption | Structural moat, excess terminal return, insufficient cycle depth and material size-mismatch objections fail the filing and rebuild checks. | Rejected | |
| F7 | Assumption | December 21 traded yields do not establish a new official par input. Treasury curve and Federal Reserve H.15. | Rejected | |
| F8 | Assumption | Buyback plans, localization, tariff timing and plant-level savings provide insufficient evidence of another distinct outcome. Adient FY26 filing and December deck. | Rejected | |
| F9 | Outside discrepancy | StockHub’s published method is inspectable, with issuer inputs unavailable. Its mixed cash proxy and smooth growth overstate support for a $56.30 ordinary path. | Rejected | |
| F10 | Outside discrepancy | DYOR gives specific downside mechanisms with a one-year $13 target. Argus gives a $14 target with sparse public detail. The filed facts support existing risks and conditional paths. | Rejected | |
| F11 | Outside discrepancy | Kingstown gives a dated, explicit earnings thesis. Pzena gives contemporaneous portfolio commentary with limited company detail. Neither establishes a new operating cause. | Rejected | |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A Program Renewal | $29.49 | $29.15 |
| B Modular Adoption | $58.57 | $57.95 |
| C Captivity Breaks | $6.99 | $6.87 |
| D European Exit | $32.13 | $31.77 |
| E Creditor Restructuring | $0.00 | $0.00 |
| F Tax Shield Lost | $29.29 | $28.96 |
| G Partner Cash Block | — | $26.38 |

## Consensus

MarketScreener’s FY27–FY29 revenue inputs were **$14,844m / $15,165m / $15,344m** and net income was **$136.5m / $178.2m / $192.7m**. Comparable December-quarter consensus strips were unavailable across all three years, so I use daily fiscal-year interpolation for the 82-day stub, with 366 days in FY28 and 365 in FY29. EPS is rebased from each rolled net income at 79.649306m shares. The model rows add a $72.5m equity-income proxy to core income for comparability and use A for E’s undisclosed P1–P2 operating figures, before the modeled funding failure. These diagnostics have no effect on the forecasts or probabilities. [MarketScreener, Projected Income Statement, annual September columns and EPS table](https://www.marketscreener.com/quote/stock/ADIENT-PLC-31763210/finances/) · [Adient FY26 Q4 deck, slide 17, equity income outlook](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf#page=17)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener consensus, rebased | 14,915.9 | 145.8 | $1.83 |
| P1 | Weighted model, comparable income | 14,988.5 | 68.9 | $0.87 |
| P1 | A, Program Renewal, comparable income | 14,988.5 | 68.9 | $0.87 |
| P2 | MarketScreener consensus, rebased | 15,205.2 | 181.5 | $2.28 |
| P2 | Weighted model, comparable income | 15,259.7 | 67.4 | $0.85 |
| P2 | A, Program Renewal, comparable income | 15,297.0 | 70.3 | $0.88 |

Revenue differences are small. The model carries ongoing restructuring as an operating expense, has a slower near-term operating improvement and uses cash taxes as its normalized tax charge. Consensus also forecasts higher adjusted EBITDA into FY28. MarketScreener’s annual income figures and quarterly panel have differing coverage or adjustments, so the exact accounting bridge cannot be inferred from the published aggregates. [MarketScreener, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/ADIENT-PLC-31763210/finances/) · [Adient FY26 Q4 release, non-GAAP reconciliation definitions and tables](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf)

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $34.09 | $25.33 | $23.99 | $33.18 |
| B | $68.63 | $49.75 | $48.22 | $60.46 |
| C | $8.04 | $5.95 | $4.00 | $9.25 |
| D | $37.42 | $27.41 | $26.26 | $35.22 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $33.88 | $25.14 | $23.79 | $32.98 |
| G | $30.70 | $23.02 | $21.21 | $30.41 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A / B / C / D | 0.45 / 0.20 / 0.15 / 0.10, same | $29.49 → $29.49 / $58.57 → $58.57 / $6.99 → $6.98 / $32.13 → $32.13 |
| F2 | A / B / C / D / F | 0.45 / 0.20 / 0.15 / 0.10 / 0.05, same | $29.49 → $29.48 / $58.57 → $58.57 / $6.98 → $6.98 / $32.13 → $32.12 / $29.29 → $29.28 |
| F3 | A / G | 0.45 → 0.40 / — → 0.05 | $29.48 → $29.48 / — → $26.68 |
| F4 | A / B / C / D / F / G | 0.40 / 0.20 / 0.15 / 0.10 / 0.05 / 0.05, same | $29.48 → $29.15 / $58.57 → $57.95 / $6.98 → $6.87 / $32.12 → $31.77 / $29.28 → $28.96 / $26.68 → $26.38 |
| F5 | A / B | 0.40 → 0.45 / 0.20 → 0.15 | $29.15 → $29.15 / $57.95 → $57.95 |

**Weighted fair value is $28.78 per diluted ordinary share.** The printed probabilities sum to **1.00**. The printed prices produce **$28.7845** before rounding, and the PowerShell check reproduces that result from the JSON. [PowerShell checks and table generation](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261221T202740Z-b089/workings/03-refute-tables.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Program Renewal | 0.45 | $29.15 |
| B | Modular Adoption | 0.15 | $57.95 |
| C | Captivity Breaks | 0.15 | $6.87 |
| D | European Exit | 0.10 | $31.77 |
| E | Creditor Restructuring | 0.05 | $0.00 |
| F | Tax Shield Lost | 0.05 | $28.96 |
| G | Partner Cash Block | 0.05 | $26.38 |

```json
[
  {"name": "Program Renewal", "probability": 0.45, "fair_value": 29.15},
  {"name": "Modular Adoption", "probability": 0.15, "fair_value": 57.95},
  {"name": "Captivity Breaks", "probability": 0.15, "fair_value": 6.87},
  {"name": "European Exit", "probability": 0.10, "fair_value": 31.77},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00},
  {"name": "Tax Shield Lost", "probability": 0.05, "fair_value": 28.96},
  {"name": "Partner Cash Block", "probability": 0.05, "fair_value": 26.38}
]
```