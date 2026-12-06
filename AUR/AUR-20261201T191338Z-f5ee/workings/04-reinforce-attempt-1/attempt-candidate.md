# 04 Reinforce — Aurora Innovation, Inc. (Nasdaq: AUR)

**Revised probability-weighted value is $0.656 per share, down from $0.813.** The change is lower mature Driver as a Service (DaaS) utilization. I revised annual miles per active truck from **230,000 to 215,000** in Protected Platform and from **222,000 to 205,000** in Competitive Supplier. The other four researched inputs remain unsettled at their modeled figures. All four outcome probabilities are unchanged.

The valuation date remains December 1, 2026. I retained the model’s 9.55% discount rate, 2,172.45957575 million diluted shares, $767.333 million estimated excess assets for going concerns, zero funded borrowing, and owner cash-flow convention. All external sources below were retrieved December 1, 2026. [Sensitivity and revaluation script](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T191338Z-f5ee/workings/04-reinforce-sensitivities.ps1), [Original valuation script](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261201T191338Z-f5ee/workings/03-model-dcf.ps1)

## Selection and evidence tests

I reproduced the original value and reran the valuation at both ends of each range, changing one assumption at a time. Where an input applies to several outcomes, I moved it in those outcomes together. For mature operating inputs, I phased in the change after the early operating years. The table records **weighted USD per share at the low and high input**, so the second value is lower for some cost assumptions. The first five rows had the greatest impact. The script records the tests for evidence in both directions before the new-source research.

| Assumption screened | Low to high, A / B / C where applicable | Weighted value, low / high |
|---|---|---:|
| Mature DaaS active trucks | 22,000 / 11,500 to 52,000 / 36,000 | $0.000 / $2.427 |
| DaaS effective fee per mile | $0.75 / $0.40 to $1.10 / $0.85 | $0.000 / $1.690 |
| DaaS variable cost per mile | $0.24 / $0.22 to $0.56 / $0.48 | $1.375 / $0.153 |
| DaaS annual miles per active truck | 150,000 in A and B to 250,000 in both | $0.000 / $1.005 |
| R&D excluding D&A and SBC, $m | 700 / 300 / 15 to 1,550 / 700 / 70 | $1.052 / $0.632 |
| SG&A excluding D&A and SBC, $m | 410 / 125 / 17 to 820 / 265 / 46 | $0.923 / $0.718 |
| SBC, $m | 230 / 85 / 5 to 540 / 210 / 32 | $0.913 / $0.751 |
| Protected return on new capital | 11.00% to 19.27% | $0.742 / $0.857 |
| Fixed direct support, $m | 100 / 45 / 8 to 320 / 145 / 26 | $0.871 / $0.757 |
| Cash capex, $m | 82 / 78 / 40 to 650 / 210 / 75 | $0.892 / $0.788 |
| Long-run nominal growth | 2.2% / 1.8% / 1.8% to 3.4% / 3.2% / 3.2% | $0.769 / $0.840 |
| Net state tax rate | 2% to 6% | $0.843 / $0.784 |
| Recurring D&A, $m | 150 / 80 / 42 to 270 / 145 / 61 | $0.833 / $0.794 |
| Net operating WC / revenue | 2% / 3.5% / 4% to 11% / 12% / 13% | $0.829 / $0.794 |
| TaaS variable cost per mile | $1.35 / $1.42 / $1.25 to $2.05 / $2.16 / $1.82 | $0.827 / $0.797 |
| Early DaaS activation, P2 average trucks | 500 / 350 to 1,250 / 950 | $0.798 / $0.827 |
| TaaS effective fee per mile | $1.95 / $1.90 / $1.95 to $2.55 / $2.45 / $2.55 | $0.796 / $0.821 |
| TaaS active trucks | 200 / 80 / 650 to 500 / 300 / 1,600 | $0.801 / $0.826 |
| TaaS annual miles per truck | 150k / 150k / 145k to 225k / 225k / 205k | $0.806 / $0.816 |
| Minimum operating cash, $m | 60 to 170 | $0.817 / $0.807 |
| Federal R&D credits, $m | 0 to 248 | $0.805 / $0.813 |
| Opening unrestricted cash, $m | 850 to 907 | $0.812 / $0.817 |
| Opening usable federal losses, $m | 2,000 to 3,800 | $0.808 / $0.813 |
| Distress residual cash, $m | 25 to 135 | $0.813 / $0.818 |
| Distress IP proceeds, $m | 0 to 80 | $0.813 / $0.816 |
| Distress staff and vendor claims, $m | 60 to 140 | $0.815 / $0.813 |
| Distress equipment proceeds, $m | 20 to 90 | $0.813 / $0.815 |
| Opening operating WC assets, $m | 17 to 39 | $0.813 / $0.814 |
| Distress lease claims, $m | 25 to 80 | $0.814 / $0.813 |
| Acquired technology subject to amortization, $m | 0 to 617 | $0.813 / $0.813 |
| Distress wind-down cost, $m | 15 to 60 | $0.814 / $0.813 |
| December revenue stub, $m | 0.5 to 1.5 | $0.813 / $0.813 |
| Distress timing, period | 1 to 3 | $0.813 / $0.813 |

The screening ranges are judgments anchored to prior evidence. The fleet range uses the difference between a slower OEM rollout and a meaningful share of Oxford Economics’ 170,000-truck accelerated U.S. case. Fee and unit-cost ranges bracket competitive bidding, customer savings and the additional cost of hardware and field support. For expenses and reinvestment, the lower bounds reflect a narrower operating scope or management’s capital-light plan, and the higher bounds reflect continued platform work or field-equipment needs. The cash, tax and distress ranges use reported balances, cash-use guidance and potential claim and recovery amounts. The discount rate, diluted share count and baseline debt ratio are fixed by the model conventions. The ranges are inputs to the screen and do not represent probability intervals. [Aurora, 2026 Investor Day, slides 22 and 36–45](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm), [Oxford Economics, Economic Impacts of Self-Driving Freight, pp. 6–13](https://assets.ctfassets.net/9i0s3p5vkth9/3hvc1EPUuXzzMgRhbY2vN9/b011328b1f617f709af37bf4b185c36c/Economic_Impacts_of_Self-Driving_Freight_in_the_US.pdf), [PitchBook, Autonomous Trucking Gains Traction, pp. 8–10](https://files.pitchbook.com/website/files/pdf/PitchBook_Analyst_Note_Autonomous_Trucking_Gains_Traction.pdf), [Aurora, September 2026 Form 10-Q, balance sheet, cash flows and liquidity](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), [Aurora, FY2025 Form 10-K, acquired technology and income taxes](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), [FHWA, Spring 2025 VMT forecast, Tables 1 and 3](https://www.fhwa.dot.gov/policyinformation/tables/vmt/2025_vmt_forecast_sum.pdf), [Verisk, FY2025 Form 10-K, statements and investing cash flows](https://www.sec.gov/Archives/edgar/data/1442145/000143774926004452/vrsk20251231_10k.htm), [Embark, merger proxy, Background of the Merger](https://www.sec.gov/Archives/edgar/data/1827980/000110465923074808/tm2318681-3_defm14a.htm)

## Research on the selected assumptions

**N1 — Active DaaS trucks.** Volvo’s DSV announcement confirms that an Aurora-equipped, factory-integrated VNL entered freight operations in a large customer’s logistics network. It gives no minimum purchases or fleet count. The Atlas–Kodiak contract is stronger evidence that customers will commit to equipment: it obligates Atlas to purchase after performance milestones, subject to termination rights and OEM availability. Atlas reported **28** operating driverless trucks at March 2026 and an agreed timetable to reach **100** by mid-2027, in industrial service. On the other side, International’s live factory-integrated PlusAI trial and Roush’s separate commitment to a Kodiak line show competing paths to capacity. The Roush disclosure does not establish that Kodiak takes capacity away from Aurora. I keep **34,700** and **19,250** active P10 trucks as conditional judgments. The new evidence strengthens the case for factory deployment and validates the distinction between contractual demand, accepted equipment and active trucks. It supplies no sound basis to set Aurora’s eventual count higher or lower. [Volvo Group, May 13, 2026 DSV announcement, operating scope](https://www.volvogroup.com/en/news-and-media/news/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-operations.html), [Kodiak and Fountainhead, amended master services agreement, §§2.1–3.1](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [Atlas Energy Solutions, July 31, 2026 operating and delivery update](https://ir.atlas.energy/news-events/press-releases/detail/74/atlas-energy-solutions-expands-ai-enabled-digital), [International, March 31, 2026 Ryder trial](https://news.international.com/2026-03-31-International-Launches-Level-4-Autonomous-Fleet-Trial-on-Live-Freight-Lane), [Roush, Kodiak manufacturing partnership, production-line provisions](https://www.roush.com/newsroom/kodiak-selects-roush-as-manufacturing-partner-to-upfit-kodiak-driver-equipped-trucks/)

**N2 — Effective DaaS fee.** In the filed Atlas contract, license payments begin when a tractor is accepted and the equipment and certain retrofit costs are billed separately. The fee amount and duration are redacted. PlusAI’s filed presentation illustrates **$0.85 per mile paid by a fleet to the OEM** and roughly **$40,000 annually per truck** at the software layer. Its front matter describes the unit economics as illustrative, and slide 22 separates the software layer from the OEM’s services. The executed TRATON agreement for **$25 million** buys development deliverables for a separate Level 2+ program, so it supplies no observed Level 4 per-mile price. This evidence shows how much the quoted rate can depend on the seller and bundle. I keep **$1.00** in A and **$0.595** in B. Neither a binding Aurora rate nor a realized comparable charge for its bundle was available. [Kodiak and Fountainhead, amended master services agreement, §§3.1 and 16.1–16.3](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [PlusAI, filed transaction presentation, Unit Economics disclaimer and slides 15, 21–22](https://www.sec.gov/Archives/edgar/data/2033991/000110465926104858/tm2619716d3_ex99-3.htm), [PlusAI and TRATON, March 26, 2026 Autonomy Acceleration Program Agreement, Articles I–III](https://www.sec.gov/Archives/edgar/data/2086744/000119312526418671/ck0002033991-ex10_22.htm)

**N3 — Variable DaaS cost.** The executed Aurora–Continental agreement allocates kit development, production, warranty support, parts management and other hardware lifecycle services to the supplier. Aurora pays a mileage fee with risk and benefit sharing. The agreement discloses escalation, approval and audit rights. The public copy omits the dollar schedules, including the actual fee and cost breakdown. The later entity amendment preserves the obligations and does not reveal those rates. Supplier-backed maintenance and shared tooling can reduce Aurora’s cost, while per-mile hardware charges and retained safety and operational work keep costs recurring. The fee will also depend on terms after the current agreement. I keep **$0.390** in A and **$0.318** in B. The new contract evidence clarifies which costs belong in the model and cannot quantify the all-in amount. [Aurora and Continental, amended strategic partnership agreement, §§1.2–1.3, 2.7–2.8, 3.4, 5.1–5.2 and 14.4, Appendices G–I](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [Aurora and AUMOVIO, Amendment No. 3, §§1–2](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/a25q4ex1028-strategicpartn.htm)

**N4 — Annual miles per active DaaS truck.** Covenant’s predominantly team-driven Expedited operation averaged **185,340 miles per tractor in 2024** and **177,114 in 2025**. Its filings tie the decline to demand and fleet productivity. International’s factory-integrated Ryder pilot repeatedly serves a **600-mile daily route**. One such run every day yields **219,000 miles** arithmetically, before any missed days. PlusAI separately disclosed **75,000-plus cumulative miles across 125-plus runs**, with a safety driver, and an illustrative **about 240,000 autonomous miles per year** that depends on 7,560 available operating hours, its autonomous-use assumption, and 42 mph. McLane’s Aurora operation reached two daily round trips seven days a week, but McLane supplied neither the average number of trucks running that schedule nor annual miles per truck. The customer and trial evidence supports a gain over team-driver fleets. The sustained fleet evidence supports less confidence that an expanding fleet will average near the high-use illustration. I therefore move P10 to **215,000 in A** and **205,000 in B**, preserving A’s utilization advantage. These are conditional judgments inside the screened range. There is still no published annual cohort measurement for mature Aurora DaaS. [Covenant Logistics, FY2025 Form 10-K, Item 1 Expedited productivity and MD&A](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm), [International, Ryder trial route and objectives](https://news.international.com/2026-03-31-International-Launches-Level-4-Autonomous-Fleet-Trial-on-Live-Freight-Lane), [PlusAI, filed presentation, slides 11 and 15](https://www.sec.gov/Archives/edgar/data/2033991/000110465926104858/tm2619716d3_ex99-3.htm), [McLane, May 6, 2026 Aurora launch, pilot mileage and operating cadence](https://www.mclaneco.com/aurora-and-mclane-company-partner-to-bring-autonomous-trucks-to-u-s-restaurant-supply-chain/)

**N5 — R&D excluding D&A and SBC.** Aurora’s agreement assigns kit design and development to its hardware partner while Aurora retains system architecture, specifications and its safety case. Partner costs can be recovered through the per-mile agreement. The TRATON contract demonstrates that distinct engineering deliverables can be externally funded, though it is a different product and supplies no Aurora reimbursement. Mobileye reported **$1,151 million** of FY2025 net R&D including **$239 million** of R&D SBC, implying **$912 million** excluding that SBC but before removing departmental D&A. Its reported net R&D also reflects **$94 million** of engineering reimbursements. Its wider passenger, silicon and driver-assistance scope prevents direct comparison. The evidence supports a meaningful ongoing engineering cost base alongside some supplier substitution. It does not quantify Aurora’s savings or the cost of maintaining each scenario’s operating domain. I keep A/B/C at **$1,200 million/$413 million/$31 million** before D&A and SBC. C’s amount remains conditional on substantial retrenchment. [Aurora and Continental, agreement §§1.3, 2.1–2.2, 5 and 15.1.2](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [PlusAI and TRATON, Acceleration Agreement, Articles I–III](https://www.sec.gov/Archives/edgar/data/2086744/000119312526418671/ck0002033991-ex10_22.htm), [Mobileye, FY2025 Form 10-K, MD&A expense table and accounting policy for engineering reimbursements](https://www.sec.gov/Archives/edgar/data/1910139/000110465926014300/mbly-20251227x10k.htm)

## Changed schedules

The only changed input paths are annual miles per active DaaS truck. P1 and P2 retain the original mileage inputs. From P3 I phase in the reduction as the commercial fleet broadens beyond its initial routes. TaaS revenue, truck counts, fees, unit costs, expense inputs, recurring D&A and capex retain their modeled paths. Sales-weighted amortization changes slightly from P1 because later sales receive a smaller share of the fixed acquired-technology balance. The P1 and P2 owner cash flows are unchanged.

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A, miles per active truck | 195,000 | 205,000 | 212,897 | 215,696 | 218,397 | 219,078 | 218,750 | 216,500 | 215,000 | 215,000 |
| B, miles per active truck | 175,000 | 186,000 | 192,760 | 196,382 | 198,901 | 201,305 | 203,595 | 204,838 | 205,000 | 205,000 |

Amounts below are USD millions except DaaS miles, which are millions of miles, and margins, which are percentages. Interest, net borrowing and other cash reinvestment are zero.

| ID–P | DaaS miles | DaaS sales | Total sales | Gross profit | EBIT | EBIT % | Cash tax | Net income | D&A | ΔWC | Owner CF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A–1 | 30.4 | 25.5 | 105.7 | −90.4 | −1,210.9 | −1,145.3 | 0.0 | −1,210.9 | 32.5 | 20.2 | −1,343.6 | −1,226.5 |
| A–2 | 184.5 | 158.7 | 332.3 | −11.8 | −1,125.6 | −338.8 | 0.0 | −1,125.6 | 49.8 | 29.8 | −1,260.6 | −1,050.4 |
| A–3 | 702.6 | 618.3 | 821.1 | 256.0 | −960.1 | −116.9 | 0.0 | −960.1 | 75.2 | 35.7 | −1,100.5 | −837.1 |
| A–4 | 1,531.4 | 1,363.0 | 1,575.0 | 699.8 | −615.8 | −39.1 | 0.0 | −615.8 | 111.9 | 48.4 | −762.3 | −529.3 |
| A–5 | 2,882.8 | 2,623.4 | 2,833.7 | 1,493.7 | 61.4 | 2.2 | 6.4 | 54.9 | 166.4 | 80.7 | −129.4 | −82.0 |
| A–6 | 4,272.0 | 4,015.7 | 4,207.4 | 2,381.1 | 782.4 | 18.6 | 44.5 | 737.9 | 226.5 | 110.8 | 523.7 | 303.0 |
| A–7 | 5,556.3 | 5,389.6 | 5,573.2 | 3,276.0 | 1,491.2 | 26.8 | 81.9 | 1,409.3 | 282.5 | 82.0 | 1,219.9 | 644.2 |
| A–8 | 6,581.6 | 6,450.0 | 6,625.2 | 3,871.5 | 1,844.9 | 27.8 | 101.0 | 1,743.9 | 330.1 | 63.1 | 1,565.9 | 754.9 |
| A–9 | 7,310.0 | 7,163.8 | 7,330.3 | 4,135.2 | 1,912.6 | 26.1 | 367.4 | 1,545.2 | 296.1 | 42.3 | 1,309.0 | 576.0 |
| A–10 | 7,460.5 | 7,460.5 | 7,629.8 | 4,254.0 | 1,928.4 | 25.3 | 366.4 | 1,562.0 | 210.0 | 18.0 | 1,244.0 | 499.7 |
| B–1 | 16.8 | 14.1 | 75.6 | −84.0 | −1,179.4 | −1,559.4 | 0.0 | −1,179.4 | 34.0 | 21.3 | −1,301.7 | −1,188.2 |
| B–2 | 120.9 | 96.7 | 228.7 | −37.9 | −1,087.1 | −475.2 | 0.0 | −1,087.1 | 53.1 | 25.9 | −1,204.8 | −1,003.9 |
| B–3 | 366.2 | 271.0 | 434.2 | 45.3 | −995.6 | −229.3 | 0.0 | −995.6 | 74.7 | 21.2 | −1,092.0 | −830.6 |
| B–4 | 765.9 | 528.5 | 699.5 | 176.8 | −815.6 | −116.6 | 0.0 | −815.6 | 104.3 | 31.6 | −894.9 | −621.3 |
| B–5 | 1,352.5 | 892.7 | 1,051.0 | 360.6 | −559.5 | −53.2 | 0.0 | −559.5 | 140.6 | 36.1 | −610.0 | −386.6 |
| B–6 | 2,033.2 | 1,260.6 | 1,395.8 | 539.5 | −308.1 | −22.1 | 0.0 | −308.1 | 175.4 | 34.6 | −327.3 | −189.4 |
| B–7 | 2,870.7 | 1,722.4 | 1,837.4 | 768.4 | −1.9 | −0.1 | 6.0 | −8.0 | 215.7 | 30.9 | 11.8 | 6.2 |
| B–8 | 3,605.1 | 2,127.0 | 2,224.5 | 901.9 | 53.6 | 2.4 | 10.1 | 43.4 | 247.3 | 49.3 | 71.4 | 34.4 |
| B–9 | 3,854.0 | 2,273.9 | 2,351.2 | 927.2 | 111.5 | 4.7 | 10.2 | 101.3 | 195.8 | 10.1 | 112.0 | 49.3 |
| B–10 | 3,946.3 | 2,348.0 | 2,413.3 | 941.3 | 190.1 | 7.9 | 9.6 | 180.5 | 109.0 | 5.0 | 106.5 | 42.8 |

### Operating balance sheet and tax carryforwards

These balances reconcile before rounding. Cash, PP&E and other fixed operating balances use the model’s original schedules. The operating lease liability is $1 million below the lease right-of-use asset. The federal tax columns show year-end modeled attributes, without a separate terminal value for unused amounts.

| ID–P | WC assets / liabilities | Lease ROU | Acquired tech | Total assets | Total liabilities | Book equity | Federal NOL | Federal credits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A–1 | 36.6 / 89.4 | 81.0 | 614.5 | 1,212.8 | 177.4 | 1,035.4 | 4,779.4 | 248.0 |
| A–2 | 58.2 / 81.3 | 81.0 | 606.7 | 1,339.6 | 169.3 | 1,170.4 | 5,897.2 | 248.0 |
| A–3 | 108.3 / 95.7 | 81.0 | 587.5 | 1,494.5 | 183.7 | 1,310.8 | 6,838.1 | 248.0 |
| A–4 | 199.0 / 138.0 | 81.0 | 550.6 | 1,683.3 | 226.0 | 1,457.3 | 7,417.1 | 248.0 |
| A–5 | 368.4 / 226.7 | 81.0 | 484.3 | 1,956.3 | 314.7 | 1,641.6 | 7,314.9 | 244.0 |
| A–6 | 589.0 / 336.6 | 84.1 | 385.8 | 2,283.6 | 427.7 | 1,855.9 | 6,610.2 | 216.2 |
| A–7 | 780.3 / 445.9 | 111.5 | 255.3 | 2,609.6 | 564.3 | 2,045.3 | 5,312.8 | 165.1 |
| A–8 | 927.5 / 530.0 | 132.5 | 100.1 | 2,892.8 | 669.5 | 2,223.3 | 3,712.8 | 102.1 |
| A–9 | 1,026.2 / 586.4 | 146.6 | 0.0 | 3,199.5 | 740.0 | 2,459.5 | 2,102.6 | 38.7 |
| A–10 | 1,068.2 / 610.4 | 152.6 | 0.0 | 3,547.4 | 770.0 | 2,777.5 | 559.9 | 0.0 |
| B–1 | 33.6 / 85.3 | 81.0 | 612.0 | 1,198.2 | 173.3 | 1,024.9 | 4,745.4 | 248.0 |
| B–2 | 50.2 / 76.0 | 81.0 | 596.8 | 1,306.7 | 164.0 | 1,142.7 | 5,817.4 | 248.0 |
| B–3 | 70.1 / 74.7 | 81.0 | 568.1 | 1,401.9 | 162.7 | 1,239.1 | 6,784.2 | 248.0 |
| B–4 | 100.9 / 74.0 | 81.0 | 521.8 | 1,480.4 | 162.0 | 1,318.4 | 7,553.4 | 248.0 |
| B–5 | 147.1 / 84.1 | 81.0 | 452.2 | 1,541.0 | 172.1 | 1,368.9 | 8,043.3 | 248.0 |
| B–6 | 209.4 / 111.7 | 81.0 | 359.8 | 1,587.8 | 199.7 | 1,388.1 | 8,259.0 | 248.0 |
| B–7 | 275.6 / 147.0 | 81.0 | 238.1 | 1,603.4 | 235.0 | 1,368.4 | 8,163.2 | 244.2 |
| B–8 | 355.9 / 178.0 | 81.0 | 90.8 | 1,606.4 | 266.0 | 1,340.4 | 8,002.5 | 237.9 |
| B–9 | 376.2 / 188.1 | 81.0 | 0.0 | 1,605.9 | 276.1 | 1,329.8 | 7,840.7 | 231.5 |
| B–10 | 386.1 / 193.1 | 81.0 | 0.0 | 1,684.8 | 281.1 | 1,403.7 | 7,688.6 | 225.5 |

A’s revised P5/P10 revenues are **$2,833.7 million/$7,629.8 million**, **13.3% above/4.6% below** weigh. B’s are **$1,051.0 million/$2,413.3 million**, **16.8%/0.6% above** weigh. P10 growth remains **4.1%** and **2.6%**, respectively. Peak cumulative owner cash use rises to **$4,596.5 million in A** and **$5,430.7 million in B**, or **$3,829.1 million** and **$4,663.4 million** after applying estimated excess cash. No new financing has been assumed. B reaches positive owner cash flow in P7 and positive reported EBIT in P8.

| ID | P11 revenue | P11 NOPAT and net income | P11 net investment | P11 owner CF | Terminal value | PV terminal | PV P1–10 | Excess assets | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 7,858.7 | 1,489.7 | 297.9 | 1,191.8 | 18,194.8 | 7,308.4 | −947.5 | 767.3 | 7,128.2 |
| B | 2,473.6 | 146.1 | 38.3 | 107.9 | 1,530.1 | 614.6 | −4,087.3 | 767.3 | −2,705.4 |

The model’s terminal \(g/R\) rule still reinvests **20.00%** of P11 NOPAT in A and **26.18%** in B. At projected recurring D&A and working capital, it implies P11 capex of **$500.5 million** and **$145.2 million**. Rolling the P10 operating ratios forward would instead yield P11 net investment of **$322.7 million** and **$75.6 million**. B’s lower operating earnings therefore widen the gap between ratio-based investment and the prescribed return-based terminal investment. I retain the prescribed formula and disclose the gap for later review.

## Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | P10 active DaaS trucks, A/B | A **34,700**, 22,000–52,000. B **19,250**, 11,500–36,000. | **$0.000 / $2.427** | Raise for minimum purchases and sustained multi-OEM deliveries entering active service. Lower for volume options, slower acceptance or limited production. | Volvo’s DSV operation establishes OEM integration. The Atlas contract establishes milestone-dependent ordering. A rival is also using International’s factory integration. [Volvo, DSV operations](https://www.volvogroup.com/en/news-and-media/news/2026/may/volvo-autonomous-solutions-and-dsv-announce-autonomous-freight-operations.html), [Atlas and Kodiak contract, §§2–3](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [International, Ryder trial](https://news.international.com/2026-03-31-International-Launches-Level-4-Autonomous-Fleet-Trial-on-Live-Freight-Lane) | **Kept.** No new volume or activation data establish Aurora’s mature fleet. |
| N2 | P10 DaaS fee per serviced mile, A/B | A **$1.00**, $0.75–$1.10. B **$0.595**, $0.40–$0.85. | **$0.000 / $1.690** | Raise for disclosed equivalent contracted pricing that preserves customer savings. Lower for sustained competitive pricing on the same bundle. | Atlas redacts license pricing and separates equipment. PlusAI’s fleet and software figures describe different layers and are illustrative. [Kodiak contract, §§3.1 and 16](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm), [PlusAI, Unit Economics disclaimer and slides 15 and 21–22](https://www.sec.gov/Archives/edgar/data/2033991/000110465926104858/tm2619716d3_ex99-3.htm) | **Unsettled, kept.** No matched paid Aurora or competitor amount. |
| N3 | P10 variable DaaS cost per mile, A/B | A **$0.390**, $0.24–$0.56. B **$0.318**, $0.22–$0.48. | **$1.375 / $0.153** | Raise for hardware, field support, maintenance or insurance charges exceeding allowances. Lower for costed lifecycle savings or lower observed service cost. | The supplier agreement allocates lifecycle work and specifies mileage billing, without filing the amount or calculation schedule. [Aurora and Continental, §§1–5 and Appendices G–I](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [Aurora and AUMOVIO, Amendment No. 3](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/a25q4ex1028-strategicpartn.htm) | **Unsettled, kept.** Contract terms identify the cost mechanism and leave its size private. |
| N4 | P10 DaaS annual miles per active truck, A/B | A **230,000**, B **222,000**. Both 150,000–250,000. | **$0.000 / $1.005** | Raise for sustained comparable driverless truck-year mileage. Lower where actual route cadence, downtime or fleet mix limits annual utilization. | Covenant measured 177,114–185,340 miles in expedited operations. Ryder’s 600-mile daily pilot implies 219,000 miles with every day operated. McLane shows useful dedicated-lane cadence without a truck-year denominator. [Covenant, FY2025 Form 10-K, Expedited metrics](https://www.sec.gov/Archives/edgar/data/928658/000143774926006086/cvti20251231_10k.htm), [International, Ryder route](https://news.international.com/2026-03-31-International-Launches-Level-4-Autonomous-Fleet-Trial-on-Live-Freight-Lane), [McLane, Aurora pilot](https://www.mclaneco.com/aurora-and-mclane-company-partner-to-bring-autonomous-trucks-to-u-s-restaurant-supply-chain/) | **A 215,000, B 205,000.** Fleetwide judgments above realized team-carrier averages, below the prior mature utilization assumptions. |
| N5 | P10 R&D excluding D&A and SBC, A/B/C | **$1,200m/$413m/$31m**. Ranges **$700–1,550m/$300–700m/$15–70m**. | **$1.052 / $0.632** | Raise for greater recurring validation, computing and multi-OEM development. Lower for quantified reuse or partner work that replaces Aurora spending. | Aurora retains driving architecture and safety validation. The supplier takes kit work. Mobileye’s $912 million excluding R&D SBC still differs in scope, depreciation and reimbursement. [Aurora and Continental, §§2 and 15](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), [Mobileye, FY2025 Form 10-K, R&D and compensation tables](https://www.sec.gov/Archives/edgar/data/1910139/000110465926014300/mbly-20251227x10k.htm) | **Unsettled, kept.** No quantified Aurora program budget distinguishes the modeled cost paths. |

## Sensitivities

USD per share, floored at zero. Parentheses are unfloored values. Borrowing remains zero in both affected outcomes.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $4.332 | $2.526 | $3.281 | $4.021 |
| B | $0.000 (−$1.225) | $0.000 (−$1.253) | $0.000 (−$1.245) | $0.000 (−$1.199) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Platform | 0.20 | **$3.281** |
| B | Competitive Supplier | 0.35 | **$0.000** |
| C | Corridor Operator | 0.20 | **$0.000** |
| D | Distressed Exit | 0.25 | **$0.000** |
| | **Probability-weighted value** | **1.00** | **$0.656** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| N4 | A | 0.20 → 0.20 | **$4.067 → $3.281** |
| N4 | B | 0.35 → 0.35 | **$0.000 → $0.000** floored. **−$1.038 → −$1.245** unfloored. |