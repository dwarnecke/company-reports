# AMD refute | November 30, 2026

The corrected probability-weighted fair value is **$421.58 per share**, down **$5.38** from Model’s $426.96. The largest correction removes the terminal return premium in Merchant Supplier, Financing Bottleneck, and Accelerator Displacement. I also added the separately valued ZT earn-out and corrected interest in note maturity years. The six outcomes, their probabilities, and their operating margins carry forward.

## Findings and independent checks

### Baseline, timing, and valuation arithmetic

I rebuilt the model from the published driver inputs and independently transcribed filing figures. Before corrections, the rebuild reproduced **all six outcome values and all four sensitivities for each going concern**. It reconciled segment revenue to consolidated revenue, checked each annual operating balance sheet, rolled debt and owner contributions forward, and recomputed terminal investment from \(g/R\) times NOPAT. The original and corrected runs are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261130T211345Z-3c1a/workings/04-refute-recompute.ps1).

- **Discount rate and shares.** Treasury’s November 30 nominal 10-year par yield was **4.93%**. Damodaran’s November 1 trailing-12-month adjusted-payout implied ERP was **4.41%**. The exact decimal sum is **0.0934**. The diluted proxy independently sums to **1,681,783,776** from 1,656,317,509 outstanding common shares, 466,267 Taalas closing exchangeable equivalents, and 25 million of quarterly employee dilution. The latter remains a proxy for valuation-date employee dilution. The probabilities sum to **1.00**. [Treasury, November 30 row, 10 Yr column][TSY] · [Damodaran, Equity Risk Premiums, November 1 observation][ERP] · [AMD November 23 Form S-3ASR, Selling Stockholders][S] · [AMD Q3 Form 10-Q, Note 13][Q]
- **Trailing baseline.** FY2025 less 9M2025 plus 9M2026 yields **$45.436 billion revenue, $24.406 billion gross profit, $8.050 billion EBIT, $7.619 billion net income, and $7.725 billion continuing net income**. It also yields **$3.046 billion D&A, $2.067 billion capex, $1.999 billion SBC, $10.058 billion R&D, $0.173 billion net cash acquisitions, and $1.152 billion of long-term investment purchases**. The five signed operating asset and liability changes were **−$3.008, −$4.153, −$1.813, +$3.895, and +$0.915 billion**, yielding **$4.164 billion** of cash investment. The segment revenue check was **$26.419 billion Data Center, $11.993 billion Client, $3.115 billion Gaming, and $3.909 billion Embedded**. Continuing CFO less capex was **$6.760 billion**, a historical cash-flow cross-check. [AMD FY2025 Form 10-K, statements of operations and cash flows and Note 4][K] · [AMD Q3 Form 10-Q, statements of operations and cash flows and Note 4][Q]
- **Period one.** The exact time weights are **26/91** of guided Q4 FY2026 and **339/364** of FY2027. The Q4 guide supports the $17.000 billion starting point and the adjusted gross-margin and expense build. Modeled Q4 EBIT margin of **26.55%** is a step up from Q3’s **21.17%** and depends on achieving the guided sales and mix. Independently reproduced P1 revenues are **$110.243 / $95.742 / $76.255 / $82.062 / $93.321 billion** for A–E. B and E are consistent with the scale of management’s FY2027 outlook. A requires faster conversion, C delays funded projects, and D loses content on funded projects. HPE’s later-weighted Helios contribution raises timing risk for its channel. Its outlook covers a different portion of the delivery chain from AMD’s component shipments. [AMD Q3 Form 10-Q, statements of operations and MD&A][Q] · [AMD Q3 Prepared Remarks, pp. 5–6 and 9][R] · [HPE FY2026 Q4 earnings transcript, CFO outlook, p. 9 and Helios Q&A][HPE]

### Outcomes, margins, and financing

**The causes remain distinct.** A and B turn on repeat qualification versus a buyer’s ability to switch at refresh. C concerns financing and placement. D concerns lost accelerator allocation even when projects are funded. E concerns substitution of the host CPU. Google’s use of EPYC alongside its own TPU confirms why accelerator displacement and host migration deserve separate treatment. Anthropic’s closed financing supports near-term deployment, while its remaining procurement conditions preserve C. NVIDIA’s November 30 Israel buildout reinforces the funded-competition mechanism in D. These items fit the existing probability rationales. The filing and release checks were contemporaneous with the November 30 valuation date. AMD’s next listed conference was December 1, so there was no completed post-valuation-date reporting interval to incorporate. [Google Cloud, TPU 8tx host section][GOOG] · [Anthropic Form 424B4, AMD Agreement and Compute Infrastructure][ANT] · [Anthropic November 20 placement close][AC] · [NVIDIA November 30 Israel AI infrastructure release][N30] · [AMD SEC Filings, Releases and IR Calendar][IR] [Releases][PR] [Calendar][CAL]

**The operating forecasts have substantial execution risk.** Normalized incremental EBIT per dollar of revenue was **21.64%** in FY2025 versus FY2024 and **33.56%** in 9M2026 versus 9M2025 after the identified inventory items and FY2024 restructuring. The P1–P5 model slopes are **49.12%, 43.68%, 51.48%, 39.26%, and 31.38%** for A–E. A and B depend on mix and fixed-cost absorption. C’s highest incremental slope starts from a depressed margin and requires idle costs to recede as projects return. D relies on a rising share of CPU revenue, while E carries more engineering expense against weaker CPU pricing. AMD’s long-term **non-GAAP** margin target gives no direct support for assuming A’s **40.99% after-SBC** P10 margin as a general company result. A remains the conditional case that earns it. HPE’s input-cost comments and Intel’s recovered server sales support competitive fade. Holding the P5 ratios flat independently reproduces the original sensitivity and yields the corrected sensitivity below. [AMD FY2025 Form 10-K, MD&A, cash flows and Note 4][K] · [AMD Q3 Form 10-Q, gross-margin and segment MD&A][Q] · [AMD Financial Analyst Day, Long-Term Growth Targets][FAD] · [HPE FY2026 Q4 transcript, CFO outlook][HPE] · [Intel Q3 2026 Form 10-Q, Intel Products results][INTC]

**Cash conversion and ownership were tested separately.** AMD’s receivables, inventory, and supplier prepayments support an early working-capital build. TTM cash capex was **4.55% of revenue**, versus **3.1%–3.8%** at P10. That fade depends on maturing platform and capacity investment. C’s corrected P1 owner cash flow is **negative $2.73 billion**. The opening debt ratio funds part of its investment and the model discounts the remaining existing-owner contribution at \(r\). The first-year borrowing requirement is within AMD’s disclosed undrawn facility. That facility is evidence of near-term access, while continued refinancing remains an assumption of the solvent cases. Employee SBC stays in earnings. The filed grant-date warrant cost remains a proxy under the fixed-share-count rule. AMD disclosed that the FY2027 accounting update on share-based customer consideration was still under evaluation. Exercisability, ultimate common dilution, and eventual economics remain most material in A and B. The support and lease obligations remain modeled net of offsets, consistent with the filing’s distinct payment triggers. [AMD Q3 Form 10-Q, cash flows and Notes 2, 8–11 and 14][Q] · [AMD November 23 Form S-3ASR, OpenAI and Meta Warrant Shares][S] · [Broadcom Q3 Form 10-Q, AI XPV Platform][AV]

### Moat and return on new capital

**The x86 patent cross-license and Zen reuse do not clear the post-P10 gate in B, C, or D.** The filed agreement is effective November 11, 2009. Sections 1.11 and 1.28 limit the capture window to the fifth anniversary or earlier change of control, and §5.1 ties the term to the last covered patent to expire. A U.S. filing at the ordinary cutoff would have an ordinary expiry around 2034 under the statutory 20-year term. Priority and patent-specific adjustments leave some individual expiry dates uncertain. The public agreement gives no affirmative basis to carry a material patent barrier beyond November 2036. Intel and AMD also collaborate on x86 software support, and Intel documents modular compute and I/O chiplets in Xeon. The evidence supports ongoing AMD design efficiency and x86 demand, with weaker evidence that either mechanism can protect incremental AMD rents from the existing rival past P10. Embedded qualification does pass the duration test for long-life installed designs. Embedded accounts for roughly 4%–7% of projected P10 revenue in B–D, too small to carry the company-wide premium. This corrects the moat persistence assumed in Weigh and applied in Model. CPU volumes and margins stay in their original cases. [AMD–Intel Patent Cross License, §§1.11, 1.28, 3 and 5.1][X86] · [35 U.S.C. §154(a)(2)–(3) and (b)][USC] · [AMD, x86 PyTorch collaboration with Intel][PT] · [Intel, Xeon modular architecture, chiplet configurations][XEON] · [AMD FPGA lifecycle notice, family coverage and exceptions][FPGA]

**A retains a separate, conditional accelerator moat.** Meta’s production use and jointly optimized Instinct workloads evidence work a customer would have to redo when it switches. Oracle’s MI300X-to-MI355X progression and subsequent Helios offering show actual multi-generation use. Parallel NVIDIA deployments and portable software constrain the reach of that barrier. A specifically requires retention of material qualified workloads through later generations, with AI reaching $335.42 billion of $511.15 billion P10 revenue. B covers the outcome where buyers keep switching practical. Broadcom’s **27.53%** annualized return proxy reproduces from the filing. Its unusually strong cycle and infrastructure software make it an upper comparison for A’s **16.00%** assumption, rather than a direct measurement of incremental AMD return. For B–D, the benchmark cannot substitute for the missing moat. E already uses \(R=r\). [AMD, October 27 Meta release, production and software collaboration][META] · [Oracle, Helios portfolio and software sections][OCI] · [NVIDIA, October 27 Meta collaboration release][NM] · [Broadcom Q3 Form 10-Q, balance sheet, operating income and liquidity][AV]

## Corrections applied

1. **ZT earn-out.** AMD books a **$348 million** receivable in other noncurrent assets using its loss-recovery approach. The model left the asset in operating capital and assigned no receipt to either cash flow or excess assets. Sanmina’s audited FY2026 filing provides the other side of the same contract, a **$261 million** fair-value liability as of October 3, including the conditional payment structure. I use that filed fair-value mark for the excess asset and remove the **$348 million carrying amount** from operating capital. This raises net excess assets from **$12.148608 billion to $12.409608 billion** and changes \(L\) from **7.125/61.596** to **7.125/61.248**, or **11.633033%**. The stated cash floor and the estimated **$11.525508 billion** of valuation-date liquidity are unchanged by this classification. In F, even a separate receipt of the contractual maximum would leave proceeds below senior claims. [AMD Q3 Form 10-Q, Note 5, ZT Manufacturing Business Divestiture][Q] · [Sanmina FY2026 Form 10-K, Note 16, contingent consideration reconciliation and Critical Audit Matters][SAN]
2. **Refinancing dates.** Use original coupons until the filed maturity dates and the original case refinancing rates afterward, prorated in each intervening annual window. This applies the refinancing assumption when the obligation actually comes due. For example, B’s 4.319% March 24, 2028 note accrues at that coupon for **114/360** of P2 and at the **5.75%** modeled refinancing rate for the remaining **246/360**. Opening principal and the net-borrowing rule are preserved. [AMD March 2025 and August 2026 prospectus supplements, Description of Notes][DEBT25] [August supplement][DEBT26] · [Xilinx May 2020 Form 8-K, Item 1.01][XL] · [AMD FY2025 Form 10-K, Note 9][K]
3. **Terminal return.** Set **\(R=9.34\%\)** in B, C, and D. A retains **16.00%** and E retains **9.34%**. In the rate sensitivities, cases at \(R=r\) track the changed discount rate. P10 revenue growth remains within two percentage points of each \(g\). The cash-flow rebuild retains the prescribed period-11 constraint even where it requires a material step up from the detailed P10 investment schedule. [AMD–Intel Patent Cross License, §§1.11, 1.28 and 5.1][X86] · [35 U.S.C. §154][USC] · [AMD FPGA lifecycle notice][FPGA]

| ID | P10 detailed net investment | P11 NOPAT | Corrected \(R\) | P11 NOPAT reinvested | Corrected P11 net investment | Corrected PV of P1–10 CF | Corrected PV of terminal |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | $25.90B | $172.55B | 16.00% | 18.750% | $32.35B | $505.27B | $919.62B |
| B | $12.68B | $78.66B | 9.34% | 29.443% | $23.16B | $274.62B | $355.52B |
| C | $4.68B | $36.06B | 9.34% | 26.767% | $9.65B | $121.46B | $161.06B |
| D | $4.80B | $38.57B | 9.34% | 26.767% | $10.33B | $148.46B | $172.88B |
| E | $7.97B | $44.29B | 9.34% | 24.090% | $10.67B | $171.89B | $196.76B |

The historical comparator also changes. Removing both sides of the contract-manufacturer inventory event raises FY2024 normalized EBIT from **$2.086 billion to $2.151 billion** and lowers FY2025 from **$4.134 billion to $4.067 billion**. Using Model’s capital denominators and 18% tax, the corrected ROICs are **3.26% and 5.99%**, respectively. The **10.56%** TTM ROIC check holds because the FY2025 recovery is outside the trailing window. This correction affects the historical comparison and has zero separate valuation effect. F’s independent recovery remains **$21.90 billion of proceeds against $24.75 billion of claims**, or an unfloored **−$1.30 per share** at the P3 date discounted to valuation. [AMD FY2025 Form 10-K, cash flows, segment reconciliation and restructuring note][K] · [AMD Q3 Form 10-Q, cash flows and MD&A][Q]

All external sources were retrieved **November 30, 2026**.

[TSY]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[ERP]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[Q]: https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm
[K]: https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm
[S]: https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/d171551ds3asr.htm
[R]: https://newsroom.amd.com/documents/2026/11/84f4476b-f064-4f0f-957c-fe484853e178.pdf?download=1
[HPE]: https://investors.hpe.com/~/media/Files/H/HP-Enterprise-IR/documents/q4-2026/q4-2026-earnings-transcript.pdf
[GOOG]: https://cloud.google.com/blog/topics/ai-infrastructure/tpu-8tx-and-tpu-8i-max?hl=en
[ANT]: https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm
[AC]: https://www.anthropic.com/news/ipo-close
[N30]: https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Partners-Power-Israels-AI-Infrastructure-Buildout/default.aspx
[IR]: https://ir.amd.com/financial-information/sec-filings
[PR]: https://ir.amd.com/news-events/press-releases
[CAL]: https://ir.amd.com/news-events/ir-calendar
[FAD]: https://ir.amd.com/news-events/press-releases/detail/1266/amd-unveils-strategy-to-lead-the-1-trillion-compute-market-and-accelerate-next-phase-of-growth
[INTC]: https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm
[X86]: https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm
[USC]: https://uscode.house.gov/us/usc/119-120/t35/s154/
[PT]: https://newsroom.amd.com/news/amd-intel-collaborate-simplify-ai-development-on-x86-cpus-pytorch/
[XEON]: https://download.intel.com/newsroom/2023/data-center-hpc/Hot_Chips_23_Granite_Rapids_Sierra_Forest_Xeon_Press_Briefing.pdf#page=5
[FPGA]: https://www.amd.com/en/blogs/2024/amd-supports-new-long-lifecycle-fpga-designs-thro.html
[META]: https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure
[OCI]: https://blogs.oracle.com/cloud-infrastructure/amd-helios-oci-ai-infrastructure
[NM]: https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Meta-to-Expand-Collaboration-on-Muse-and-Muse-Family-of-Models-Amid-Robust-Growth/default.aspx
[AV]: https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm
[SAN]: https://www.sec.gov/Archives/edgar/data/897723/000089772326000048/sanm-20261003.htm
[DEBT25]: https://www.sec.gov/Archives/edgar/data/2488/000119312525052170/d896271d424b5.htm
[DEBT26]: https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-352628/d173126d424b5.htm
[XL]: https://www.sec.gov/Archives/edgar/data/743988/000162828020008031/xilinx8-k5192020.htm

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Model omitted the ZT earn-out from excess assets and left its carrying amount in operating capital. [AMD Note 5][Q] · [Sanmina Note 16][SAN] | Confirmed, applied | **+$0.21** |
| R2 | Assumption | Full-year original coupons in maturity years extended those coupons beyond the filed maturity dates. [AMD debt prospectuses][DEBT25] [August supplement][DEBT26] · [Xilinx Form 8-K][XL] | Confirmed, applied | **−$0.01** |
| R3 | Assumption | The x86 and Zen evidence supports current operating advantages but falls short of a large post-P10 moat for B, C and D. [Cross License][X86] · [Intel Xeon architecture][XEON] · [AMD FPGA lifecycle notice][FPGA] | Partly confirmed, applied | **−$5.58** |
| R4 | Assumption | The FY2024 inventory loss and FY2025 recovery require symmetric treatment in normalized historical comparisons. [AMD FY2025 cash-flow and segment reconciliations][K] | Confirmed, applied | $0.00 |
| R5 | Calculation error | The suspected error in the original rate, baseline, balance rolls, owner cash flows, terminal formula or sensitivities did not reproduce. [Treasury][TSY] · [Damodaran][ERP] · [AMD filed financial statements][Q] | Rejected | $0.00 |
| R6 | Assumption | The proposed rejection of the P1 timing and sales build is unsupported by AMD’s fiscal calendar, Q4 guidance and FY2027 outlook. [AMD fiscal-year policy][K] · [AMD Q3 Prepared Remarks][R] | Rejected | $0.00 |
| R7 | Assumption | Existing production optimization and repeat deployment support keeping A’s qualification moat conditional despite competing supplier deployments. [AMD and Meta][META] · [Oracle][OCI] · [NVIDIA and Meta][NM] | Rejected | $0.00 |
| R8 | Assumption | The proposed merger or reweighting of cases is unsupported because financing, accelerator allocation, host migration and repeat qualification have separate observable triggers. [Anthropic prospectus][ANT] · [Google TPU 8tx][GOOG] · [Oracle Helios portfolio][OCI] | Rejected | $0.00 |
| R9 | Assumption | The filings establish material working-capital and warrant exposure but supply no stronger replacement for the remaining operating cash and fixed-share assumptions. [AMD Q3 cash flows and Notes 2, 11 and 14][Q] · [AMD November shelf][S] | Rejected | $0.00 |

## Workings

The comparison below uses the original assumptions in both columns and isolates whether the earlier calculations reproduce.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A Qualified Platform | $854.37 | $854.37 |
| B Merchant Supplier | $393.28 | $393.28 |
| C Financing Bottleneck | $178.56 | $178.56 |
| D Accelerator Displacement | $205.48 | $205.48 |
| E Host Migration | $226.41 | $226.41 |
| F Credit Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$426.96** | **$426.96** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $1,037.70 | $722.16 | $836.13 | $891.25 |
| B | $441.39 | $335.45 | $370.11 | $412.04 |
| C | $202.12 | $154.29 | $170.88 | $177.59 |
| D | $227.44 | $175.57 | $193.45 | $198.25 |
| E | $259.43 | $200.59 | $221.08 | $240.88 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Platform | 0.25 | $854.63 |
| B | Merchant Supplier | 0.35 | $382.07 |
| C | Financing Bottleneck | 0.15 | $175.37 |
| D | Accelerator Displacement | 0.15 | $198.45 |
| E | Host Migration | 0.08 | $226.58 |
| F | Credit Restructuring | 0.02 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$421.58** |

## Change log

The corrections are applied in order. Signed changes use unrounded values, so a change can round differently from the difference between the displayed endpoints.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.25 → 0.25 | $854.37 → $854.63 **(+$0.26)** |
| R1 | B | 0.35 → 0.35 | $393.28 → $393.49 **(+$0.21)** |
| R1 | C | 0.15 → 0.15 | $178.56 → $178.74 **(+$0.18)** |
| R1 | D | 0.15 → 0.15 | $205.48 → $205.66 **(+$0.18)** |
| R1 | E | 0.08 → 0.08 | $226.41 → $226.59 **(+$0.19)** |
| R2 | A | 0.25 → 0.25 | $854.63 → $854.63 **(−$0.01)** |
| R2 | B | 0.35 → 0.35 | $393.49 → $393.48 **(−$0.01)** |
| R2 | C | 0.15 → 0.15 | $178.74 → $178.72 **(−$0.02)** |
| R2 | D | 0.15 → 0.15 | $205.66 → $205.65 **(−$0.01)** |
| R2 | E | 0.08 → 0.08 | $226.59 → $226.58 **(−$0.01)** |
| R3 | B | 0.35 → 0.35 | $393.48 → $382.07 **(−$11.41)** |
| R3 | C | 0.15 → 0.15 | $178.72 → $175.37 **(−$3.35)** |
| R3 | D | 0.15 → 0.15 | $205.65 → $198.45 **(−$7.20)** |